# frozen_string_literal: true

require 'circt/raise'
require 'rhdl/codegen'
require 'tmpdir'
require 'open3'
require_relative '../../../../examples/sparc_t1/utilities/stage'

module SparcT1
  # The baseline is always Sun's unmodified simulation RTL. The candidate
  # always passes through an editable Ruby class and a fresh FIRRTL compile.
  module ProcessorParity
    def self.included(group)
      group.before(:context) do
        @source = SparcT1::Source.new
        @directory = Dir.mktmpdir('t1-processor')
        @stage = SparcT1::Stage.new(source: @source).build(out_dir: @directory, profile: :raised)
      end
      group.after(:context) { FileUtils.remove_entry(@directory) if @directory }
    end

    def simulate_source(paths, bench, modes: [])
      options = @source.defines.map { |name, value| "-D#{name}=#{value}" }
      options += @source.includes.map { |dir| "-I#{@source.abs(dir)}" }
      simulate(['-g2005', '-gno-xtypes', *options, *paths.map { |path| @source.abs(path) }], bench, modes: modes)
    end

    def compare_sram(top, bench, extra: [], source_file: top)
      paths = ["design/sys/iop/srams/rtl/#{source_file}.v", 'design/sys/iop/common/rtl/swrvr_clib.v', *extra]
      original = simulate_source(paths, bench)
      generated = raise_verilog(top, paths)
      # The original JBI array's "do" port is reserved in SystemVerilog.
      expect(simulate(['-g2012', generated], bench.sub('.do(', '.sun_do('))).to eq(original)
    end

    def raise_verilog(top, paths, wrapper: '', simulator: :iverilog)
      unit = File.join(@directory, "#{top}_unit.sv")
      File.write(unit, "`timescale 1ps/1ps\n" + paths.map { |path| %(`include "#{path}"\n) }.join + wrapper)
      report = ::CIRCT::Import.from_source(unit, frontend: :verilog, top: top, source_root: @directory,
                                           defines: @stage.defines, include_dirs: @stage.include_dirs,
                                           bindings: SparcT1::Processor.bindings)
      expect(report).to be_success, report.diagnostics.map(&:message).join("\n")
      result = ::CIRCT::Raise.to_components(report, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      design = result.components.fetch(top).to_circt_design(top_name: top, fresh: true)
      expect(design.source_map.values.uniq).to eq([:generated])
      expect(design.provenance.fetch('lowering')).to eq('firrtl')
      design.executable!
      args = []
      if simulator == :iverilog
        # Icarus 12 aborts on packed assignment patterns in the cache
        # valid bits and MBIST ROM. Verilator uses the normal export.
        options = RHDL::Codegen::CIRCT::Tooling::DEFAULT_FIRTOOL_LOWERING_OPTIONS
        args << "--lowering-options=#{options},disallowPackedArrays"
      end
      File.join(@directory, "#{top}.sv").tap do |file|
        File.write(file, RHDL::Codegen.verilog_from_mlir(design.mlir, extra_args: args))
      end
    end

    def simulate(options, bench, modes: [])
      testbench = File.join(@directory, 'test.v')
      exe = File.join(@directory, 'sim')
      File.write(testbench, "`timescale 1ps/1ps\nmodule test;\n#{bench}\nendmodule\n")
      log, status = Open3.capture2e('iverilog', '-s', 'test', '-o', exe, *options, testbench)
      expect(status.success?).to be(true), log
      return simulation_trace(exe) if modes.empty?

      # Reuse the compiled image, starting a fresh board for each configuration.
      modes.to_h { |mode| [mode, simulation_trace(exe, "+#{mode}")] }
    end

    def simulation_trace(exe, *plusargs)
      log, status = Open3.capture2e('vvp', exe, *plusargs)
      expect(status.success?).to be(true), log
      # Icarus can finish with exit status 0 after a Verilog $error.
      expect(log).not_to match(/^\s*(?:ERROR|FATAL):/), log
      trace = log.lines.grep(/^sample /)
      expect(trace).not_to be_empty, log
      expect(trace.join).not_to match(/[xz]/i), log
      trace
    end
    private :simulation_trace
  end
end
