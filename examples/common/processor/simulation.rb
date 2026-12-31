# frozen_string_literal: true

require 'digest'
require 'fileutils'
require 'json'
require 'open3'

module Processor
  class Simulation
    def initialize(hardware, output)
      @hardware = hardware
      @project = hardware.project
      @out = output
    end

    def self.compare_events!(name, expected, actual)
      mismatch = (0...[expected.size, actual.size].max).find { |i| expected[i] != actual[i] }
      return unless mismatch

      raise "#{name} differs at event #{mismatch + 1}: #{expected[mismatch].inspect} vs #{actual[mismatch].inspect}"
    end

    def compile(source, jobs, compare:)
      version, ok = Open3.capture2('verilator', '--version')
      raise 'Install Verilator 5.048 with bundle exec rake deps:verilator' unless ok.success? && version.start_with?('Verilator 5.048 ')

      @project.prepare(source) if @project.respond_to?(:prepare)
      binaries = { 'reference' => build(source, 'reference', jobs) }
      report = identity.merge('verilator' => version.strip)
      if compare
        rtl = @hardware.export(@out)
        report['substitution'] = {
          'mode' => @hardware.system_model ? 'system' : 'unit',
          'block' => @hardware.top, 'rtl_sha256' => Digest::SHA256.file(rtl).hexdigest
        }
        if @hardware.system_model
          report['substitution']['modules'] = @hardware.system_model::COUNT
          binaries['ruby'] = build(@out, 'ruby', jobs, rtl: rtl)
        else
          @project.install(source, rtl)
          binaries['ruby'] = build(source, 'ruby', jobs)
        end
      end
      report['binary_sha256'] = binaries.transform_values { |file| Digest::SHA256.file(file).hexdigest }
      exercise(binaries, report, @project::CASES)
    end

    # Only replay builds from a trusted source. These hashes detect accidental
    # edits or an incomplete copy. They do not authenticate a downloaded build.
    def replay(root, sweep: false)
      report = JSON.parse(File.read(File.join(root, 'summary.json')))
      expected = identity
      unless report.is_a?(Hash) && report.slice(*expected.keys) == expected
        raise 'This build uses a different processor, source revision or harness'
      end
      sub = report['substitution']
      tops = { 'system' => @project::System::TOP, 'unit' => @project::BLOCK }
      unless sub.is_a?(Hash) && tops.key?(sub['mode']) && tops[sub['mode']] == sub['block']
        raise 'Replay needs a successful comparison with two binaries'
      end
      runs = report['runs']
      unless runs.is_a?(Hash) && @project::CASES.all? { |key, args| runs[key].is_a?(Hash) && runs[key]['arguments'] == args }
        raise 'Missing or incompatible default runs in comparison'
      end

      binaries = %w[reference ruby].to_h do |role|
        [role, File.expand_path(File.join(role, "V#{@project::MODEL}"), root)]
      end
      programs = @project::CASES.dup
      if sweep
        @project::SWEEP.each do |args|
          programs["case_#{args.join('_')}"] = args unless @project::CASES.value?(args)
        end
      end
      exercise(binaries, report, programs)
    end

    private

    def harness
      File.join(@project::ROOT, 'simulation', 'main.cpp')
    end

    def identity
      result = { 'processor' => @project::COMMAND, 'revision' => @project::REVISION, 'top' => @project::MODEL,
                 'harness_sha256' => Digest::SHA256.file(harness).hexdigest }
      if @project.const_defined?(:DRIVER_HEADERS, false)
        result['header_sha256'] = @project::DRIVER_HEADERS.to_h do |name|
          [name, Digest::SHA256.file(File.join(File.dirname(harness), name)).hexdigest]
        end
      end
      result
    end

    def verify_binaries(binaries, hashes)
      unless hashes.is_a?(Hash) && hashes.keys.sort == binaries.keys.sort && hashes.values.uniq.size == binaries.size
        raise 'Expected distinct hashes for the processor binaries'
      end
      binaries.each do |role, path|
        unless File.file?(path) && File.executable?(path) && Digest::SHA256.file(path).hexdigest == hashes.fetch(role)
          raise "Missing or changed #{role} binary at #{path}"
        end
      end
    end

    def exercise(binaries, report, programs)
      verify_binaries(binaries, report['binary_sha256'])
      binaries.each_key { |role| FileUtils.mkdir_p(File.join(@out, role)) }
      previous = report.fetch('runs', {})
      report['runs'] = programs.to_h do |name, args|
        events = run(binaries, 'reference', name, args)
        if binaries.key?('ruby')
          result = run(binaries, 'ruby', name, args)
          self.class.compare_events!(name, events, result)
          puts "#{name}: #{result.length} matching events"
        end
        trace = { 'arguments' => args, 'events' => events.length, 'done' => events.last,
                  'trace_sha256' => Digest::SHA256.hexdigest(events.join("\n") + "\n") }
        raise "#{name} differs from the original comparison" if previous.key?(name) && previous[name] != trace

        [name, trace]
      end
      verify_binaries(binaries, report['binary_sha256'])
      File.write(File.join(@out, 'summary.json'), JSON.pretty_generate(report) + "\n")
    end

    def build(source, name, jobs, rtl: nil)
      dir = File.join(@out, name)
      Dir.mkdir(dir)
      log = File.join(dir, 'build.log')
      args = rtl ? @hardware.system_model.build_args(rtl, dir) : @project.build_args(source, dir)
      command = ['verilator', '--cc', '--exe', '--top-module', @project::MODEL, '--Mdir', dir,
                 '--no-timing', '-Wno-fatal', '--output-split', '12000', '--output-split-cfuncs', '400', *args, harness]
      puts "Building #{name} in #{dir}"
      unless system(*command, chdir: source, out: log, err: [:child, :out]) &&
             system('make', '-C', dir, '-f', "V#{@project::MODEL}.mk", "-j#{jobs}", 'OPT_FAST=-O0', 'OPT_SLOW=-O0',
                    out: [log, 'a'], err: [:child, :out])
        raise "Build failed. See #{log}"
      end
      File.join(dir, "V#{@project::MODEL}")
    end

    def run(binaries, role, name, args)
      dir = File.join(@out, role)
      log = File.join(dir, "#{name}.log")
      unless system(binaries.fetch(role), *args.map(&:to_s), chdir: dir, out: log, err: [:child, :out])
        raise "#{name} failed. See #{log}"
      end
      events = File.foreach(log).grep(/\A(?:TRACE|PICK|DONE) /).map(&:strip)
      @project.validate(events, *args)
      puts "#{name}: #{events.last}" if role == 'reference'
      events
    end
  end
end
