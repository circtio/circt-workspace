# frozen_string_literal: true

require_relative 'importer'
require_relative 'execution'
require_relative 'build'
require 'shellwords'

module SparcT1
  # Both builds have the same external pins, board and L2 preload interface.
  # Use Verilator's timing scheduler only for delays in the original RTL.
  module Simulator
    ROOT = File.expand_path('..', __dir__)
    MAIN = File.join(ROOT, 'simulation/main.cpp')
    module_function

    def verilate(profile:, out_dir:, verilog: nil)
      dir = Output.create(out_dir)
      options = ['verilator', '--cc', '--exe', '--prefix', 'VT1', '--top-module', Source::TOP, '--Mdir', dir,
                 '--x-assign', '0', '--x-initial', '0', '--timescale', '1ps/1ps', '-Wno-fatal',
                 '-Wno-UNOPTFLAT', '--output-split', '10000', '--output-split-cfuncs', '2000',
                 *L2::Preload.options(profile: profile)]
      case profile
      when :reference
        raise 'Unexpected Verilog override for reference build' if verilog

        rtl = Stage.new.build(out_dir: File.join(dir, 'chip8'), profile: profile)
        sources = staged_reference(dir)
        options.concat(['--timing', '-CFLAGS', '-DT1_TIMED_REF', *rtl.options, rtl.path])
      when :raised
        raise 'Missing Ruby export' unless verilog && File.file?(verilog)

        export_dir = File.join(File.dirname(dir), 'export')
        expected = File.join(export_dir, "#{Source::TOP}.sv")
        raise "Expected Ruby export #{expected}" unless File.expand_path(verilog) == expected

        sources = exported_sources(export_dir)
        options << expected
      else
        raise "Unknown profile #{profile.inspect}"
      end
      if block_given?
        yield "Verilating #{profile} in #{dir}"
        if profile == :raised && sources != exported_sources(export_dir)
          raise 'Chip8 Ruby export changed before Verilation'
        end
      end
      require 'rhdl/codegen/verilog/toolchain'
      RHDL::Codegen::Verilog::Toolchain.check!
      options << MAIN
      run_tool(File.join(dir, 'verilate.log'), options)
      sources
    end

    def run_tool(path, args)
      File.open(path, 'w') do |log|
        log.puts Shellwords.join(args)
        log.flush
        next if system(*args, out: log, err: [:child, :out])

        raise "#{args.first} failed, see #{path}"
      end
    end

    def make(dir, jobs: 2)
      raise ArgumentError, 'jobs must be a positive integer' unless jobs.is_a?(Integer) && jobs.positive?

      cmd = ['make', '-C', dir, '-f', 'VT1.mk', "-j#{jobs}", 'OBJCACHE=', 'OPT_FAST=-O1', 'OPT_SLOW=-O0']
      run_tool(File.join(dir, 'make.log'), cmd)
      binary = File.join(dir, 'VT1')
      raise "Missing simulator #{binary}" unless File.executable?(binary)

      binary
    end

    def build(out_dir:, input_dir: Model::ROOT, jobs: 2, &progress)
      root = Output.create(out_dir)
      inputs = build_inputs(input_dir)
      compiled = {}
      ROLES.each do |profile|
        dir = File.join(root, profile.to_s)
        verilog = nil
        if profile == :raised
          progress&.call('Exporting fresh FIRRTL, HW and SystemVerilog from editable Ruby')
          verilog = Model.export(input_dir: input_dir, out_dir: File.join(root, 'export'))
        end
        compiled.merge!(verilate(profile: profile, out_dir: dir, verilog: verilog, &progress))
        progress&.call("Building #{profile} with #{jobs} C++ compiler workers")
        compiled[profile.to_s] = Digest::SHA256.file(make(dir, jobs: jobs)).hexdigest
      end
      raise 'Chip8 Ruby sources or harness changed during the build' unless inputs == build_inputs(input_dir)

      record_build(root, inputs, compiled)
    end

    def build_and_compare(names:, out_dir:, input_dir: Model::ROOT, jobs: 2, &progress)
      root = Output.check(out_dir)
      run_suite(names, File.join(root, 'runs'), progress) do
        build(out_dir: File.join(root, 'build'), input_dir: input_dir, jobs: jobs, &progress)
      end
    end

    def replay(binaries:, names:, out_dir:, &progress)
      run_suite(names, out_dir, progress) { binaries }
    end

    # A missing tool or a stale Sun image should fail before the expensive
    # native build. Each simulator runs from the same in-memory image.
    def run_suite(names, out_dir, progress)
      unless names.is_a?(Array) && names.any? && names == names.uniq
        raise ArgumentError, 'Choose one or more distinct Sun diagnostics'
      end
      names.each { |name| Diagnostics.profile(name) }
      dir = Output.create(out_dir)
      images = names.to_h do |name|
        progress&.call("Building Sun diagnostic #{name}")
        base = name.split(':').first
        [name, Diagnostics.build(name, out_dir: File.join(dir, "#{base}-image"))]
      end
      binaries = yield
      images.to_h do |name, diag|
        run = File.join(dir, name.split(':').first)
        [name, compare(binaries: binaries, diag: diag, out_dir: run, &progress)]
      end
    end
    private_class_method :run_suite
  end
end
