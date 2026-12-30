# frozen_string_literal: true

require 'spec_helper'

require_relative '../../../../examples/sparc64/utilities/runners/verilator_runner'

RSpec.describe RHDL::Examples::SPARC64::VerilatorRunner do
  let(:mock_sim) do
    Class.new do
      attr_reader :rom_loads, :memory_loads, :memory_writes

      def initialize
        @memory = Hash.new(0)
        @rom_loads = []
        @memory_loads = []
        @memory_writes = []
        @signals = {}
      end

      def runner_supported?
        true
      end

      def runner_kind
        :sparc64
      end

      def reset
        true
      end

      def close; end

      def runner_run_cycles(n)
        { cycles_run: n }
      end

      def runner_load_rom(data, offset)
        bytes = data.is_a?(String) ? data.bytes : Array(data)
        @rom_loads << [offset, bytes]
        true
      end

      def runner_load_memory(data, offset, _is_rom)
        bytes = data.is_a?(String) ? data.bytes : Array(data)
        bytes.each_with_index { |byte, index| @memory[offset + index] = byte & 0xFF }
        @memory_loads << [offset, bytes]
        true
      end

      def runner_read_memory(offset, length, mapped:)
        Array.new(length) { |index| @memory[offset + index] || 0 }
      end

      def runner_write_memory(offset, data, mapped:)
        bytes = data.is_a?(String) ? data.bytes : Array(data)
        bytes.each_with_index { |byte, index| @memory[offset + index] = byte & 0xFF }
        @memory_writes << [offset, bytes]
        bytes.length
      end

      def runner_sparc64_wishbone_trace
        []
      end

      def runner_sparc64_unmapped_accesses
        []
      end

      def set_signal(name, value)
        @signals[name] = value
      end

      def has_signal?(name)
        @signals.key?(name)
      end

      def peek(name)
        @signals.fetch(name)
      end
    end.new
  end

  def build_runner_with_mock_sim(sim)
    runner = described_class.allocate
    runner.instance_variable_set(:@source_bundle, nil)
    runner.instance_variable_set(:@top_module, 's1_top')
    runner.instance_variable_set(:@verilator_prefix, 'Vs1_top')
    runner.instance_variable_set(:@clock_count, 0)
    runner.instance_variable_set(:@sim, sim)
    runner
  end

  it 'exposes the standard-ABI public metadata' do
    runner = build_runner_with_mock_sim(mock_sim)

    expect(runner.native?).to eq(true)
    expect(runner.simulator_type).to eq(:hdl_verilator)
    expect(runner.backend).to eq(:verilator)
  end

  %i[staged_verilog rhdl_verilog].each do |kind|
    it "selects probe visibility for #{kind} before compiling the RTL" do
      Dir.mktmpdir do |dir|
        if kind == :staged_verilog
          top = File.join(dir, 's1_top.sv')
          bundle = RHDL::Examples::SPARC64::Integration::StagedVerilogBundle::Result.new(
            top_module: 's1_top', top_file: top, build_dir: dir, source_files: [], verilator_args: []
          )
          runner = described_class.new(source_kind: kind, source_bundle: bundle, compile_now: false)
        else
          # Enter through production elaboration. A pre-exported bundle
          # is legal for web wrapper generation only.
          component = double('S1Top', verilog_module_name: 's1_top')
          design = double('fresh CIRCT hierarchy')
          expect(component).to receive(:to_circt_design).with(top_name: 's1_top', fresh: true).and_return(design)
          expect(RHDL::Codegen).to receive(:verilog).with(design).and_return('module s1_top; endmodule')
          allow(ENV).to receive(:fetch).and_call_original
          allow(ENV).to receive(:fetch).with('CIRCT_SPARC64_VERILATOR_CACHE', anything).and_return(dir)
          runner = described_class.new(component_class: component, compile_now: false)
        end
        expect(runner.source_kind).to eq(kind)
        backend = RHDL::Codegen::Verilog::VerilogSimulator
        sim = instance_double(
          backend,
          ensure_backend_available!: true, prepare_build_dirs!: nil,
          verilog_dir: dir, shared_library_path: File.join(dir, 'model.so')
        )
        allow(backend).to receive(:new) do |**options|
          expect(options.fetch(:x_assign)).to eq('0')
          expect(options.fetch(:extra_verilator_flags).include?('--public-flat-rw')).to eq(kind == :rhdl_verilog)
          sim
        end
        expect(sim).to receive(:compile_cached) do |verilog_files:, **|
          if kind == :staged_verilog
            expect(verilog_files).to eq([described_class::STAGED_PROBES, top])
            config = File.read(verilog_files.first)
            expect(config).to include('public_flat_rd -module "os2wb_dual" -var "state"',
                                      'public_flat_rd -module "sparc_ifu_thrfsm" -var "thr_state"')
            expect(config).not_to include('public_flat_rw')
          else
            expect(verilog_files.length).to eq(1)
            expect(File.read(verilog_files.first)).to eq('module s1_top; endmodule')
          end
        end
        allow(runner).to receive(:load_shared_library)
        runner.send(:build_and_load)
      end
    end
  end

  it 'delegates run_cycles and load_images through the standard-ABI sim' do
    runner = build_runner_with_mock_sim(mock_sim)
    runner.load_images(boot_image: [0xAA], program_image: [0xBB, 0xCC])

    expect(mock_sim.rom_loads).to eq(
      [
        [RHDL::Examples::SPARC64::Integration::FLASH_BOOT_BASE, [0xAA]],
        [0xFF_F000_0000, [0xAA]]
      ]
    )
    expect(mock_sim.memory_loads).to include(
      [0, [0xAA]],
      [RHDL::Examples::SPARC64::Integration::BOOT_PROM_ALIAS_BASE, [0xAA]],
      [RHDL::Examples::SPARC64::Integration::PROGRAM_BASE, [0xBB, 0xCC]]
    )

    result = runner.run_cycles(12)
    expect(result).to be_a(Hash)
    expect(result[:cycles_run]).to eq(12)
    expect(runner.clock_count).to eq(12)
  end

  it 'keeps a complete Verilog source visible to an active compiler during regeneration' do
    Dir.mktmpdir do |dir|
      path = File.join(dir, 's1_top.v')
      previous = "module s1_top; wire old; endmodule\n"
      generated = "module s1_top; wire current; endmodule\n"
      runner = described_class.allocate
      File.write(path, previous)
      File.open(path) do |reader|
        runner.send(:write_file_if_changed, path, generated)
        expect(reader.read).to eq(previous)
        expect(File.read(path)).to eq(generated)
      end
      File.open(path) do |reader|
        runner.send(:write_file_if_changed, path, generated)
        expect(File.stat(path).ino).to eq(reader.stat.ino)
      end
    end
  end

  it 'uses the editable CPU by default and isolates different Verilog builds after an edit' do
    component = double('S1Top', verilog_module_name: 's1_top')
    design = double('FIRRTL hierarchy')
    allow(component).to receive(:to_circt_design).with(top_name: 's1_top', fresh: true).and_return(design)
    allow(RHDL::Codegen).to receive(:verilog).with(design).and_return(
      'module s1_top; wire first; endmodule', 'module s1_top; wire second; endmodule'
    )
    expect(RHDL::Examples::SPARC64::Integration::StagedVerilogBundle).not_to receive(:new)
    Dir.mktmpdir do |dir|
      allow(ENV).to receive(:fetch).and_call_original
      allow(ENV).to receive(:fetch).with('CIRCT_SPARC64_VERILATOR_CACHE', anything).and_return(dir)
      first, second = Array.new(2) do
        runner = described_class.new(component_class: component, compile_now: false)
        expect(runner.source_kind).to eq(:rhdl_verilog)
        runner.instance_variable_get(:@source_bundle)
      end
      expect(first.build_dir).to start_with("#{dir}/")
      expect(second.build_dir).not_to eq(first.build_dir)
      expect(File.read(first.top_file)).to include('wire first')
      expect(File.read(second.top_file)).to include('wire second')
    end
  end

  it 'can prepare RHDL-generated Verilog sources without compiling immediately' do
    component_class = Class.new do
      def self.verilog_module_name
        's1_top'
      end
    end
    design = double('fresh CIRCT hierarchy')
    expect(component_class).to receive(:to_circt_design).with(top_name: 's1_top', fresh: true).and_return(design)
    expect(RHDL::Codegen).to receive(:verilog).with(design).and_return("module s1_top;\nendmodule\n")

    runner = described_class.new(
      source_kind: :rhdl_verilog,
      component_class: component_class,
      compile_now: false
    )
    source_bundle = runner.instance_variable_get(:@source_bundle)

    expect(runner.source_kind).to eq(:rhdl_verilog)
    expect(source_bundle.top_module).to eq('s1_top')
    expect(File).to exist(source_bundle.top_file)
    expect(File.read(source_bundle.top_file)).to include('module s1_top;')

    Dir.mktmpdir do |dir|
      wrapper = File.join(dir, 'wrapper.cpp')
      runner.send(:write_std_abi_wrapper, wrapper, File.join(dir, 'wrapper.h'))
      cpp = File.read(wrapper)
      # FIRRTL preserves the original register names in os2wb_dual.
      %w[state cpu pcx_req_d].each do |signal|
        expect(cpp).to include("root->s1_top__DOT__os2wb_inst__DOT__#{signal})")
      end
      expect(cpp).to include('thrfsm3__DOT__schedule', 'thr_sched__DOT__req_vec')
      expect(cpp).not_to include('swl__DOT__resum_thread', 'swl__DOT__retr_thr_wakeup')
    end
  end

  it 'rejects mislabeled source bundles before even preparing a wrapper' do
    staged = RHDL::Examples::SPARC64::Integration::StagedVerilogBundle::Result.new(top_module: 's1_top')
    generated = described_class::GeneratedSourceBundle.new(top_module: 's1_top')
    expect { described_class.new(source_bundle: staged, compile_now: false) }
      .to raise_error(ArgumentError, /source_bundle.*rhdl_verilog/)
    expect { described_class.new(source_bundle: generated, source_kind: :staged_verilog, compile_now: false) }
      .to raise_error(ArgumentError, /source_bundle.*staged_verilog/)
  end

  it 'requires editable Ruby for native compilation even when an injected bundle claims to be generated' do
    bundle = described_class::GeneratedSourceBundle.new(top_module: 's1_top', top_file: 'original.sv')
    expect(RHDL::Codegen::Verilog::VerilogSimulator).not_to receive(:new)
    expect { described_class.new(source_bundle: bundle) }
      .to raise_error(ArgumentError, /source_bundle.*wrapper/)
    wrapper = described_class.new(source_kind: :rhdl_verilog, source_bundle: bundle, compile_now: false)
    expect { wrapper.send(:build_and_load) }.to raise_error(ArgumentError, /source_bundle.*wrapper/)
  end

  it 'can publish split browser samples without changing the native ABI' do
    bundle = described_class::GeneratedSourceBundle.new(top_module: 's1_top')
    runner = described_class.new(source_bundle: bundle, source_kind: :rhdl_verilog, compile_now: false)
    Dir.mktmpdir do |dir|
      cpp = File.join(dir, 'wrapper.cpp')
      header = File.join(dir, 'wrapper.h')
      runner.send(:write_std_abi_wrapper, cpp, header,
                  inputs: { 'sys_clock_i' => 1 }, outputs: { 'wbm_cycle_o' => 1 },
                  debug_signals: { 'wbm_data_i_hi' => 32 }, trace_inputs: %w[sys_clock_i wbm_data_i_hi]) do |name|
        expect(name).to eq('wbm_data_i_hi')
        'ctx->dut->wbm_data_i >> 32'
      end
      expect(File.read(cpp)).to include('k_input_names_csv[] = "sys_clock_i,wbm_data_i_hi"',
                                         'k_output_names_csv[] = "wbm_cycle_o"', 'ctx->dut->wbm_data_i >> 32')
      runner.send(:write_std_abi_wrapper, cpp, header)
      native = File.read(cpp)
      expect(native).not_to include('wbm_data_i_hi')
      expect(native).to include('os2wb_inst__cpu', 'wbm_data_i')
    end
  end

  it 'caches the emitted wrapper and included RTL independently of Ruby staging code', timeout: 60 do
    Dir.mktmpdir do |dir|
      top = File.join(dir, 's1_top.sv')
      probes = File.join(dir, 'staged_probes.vlt')
      FileUtils.cp(described_class::STAGED_PROBES, probes)
      stub_const("#{described_class}::STAGED_PROBES", probes)
      dependency = File.join(dir, 'child.v')
      File.write(top, '`include "child.v"')
      File.write(dependency, 'module child; endmodule')
      bundle = RHDL::Examples::SPARC64::Integration::StagedVerilogBundle::Result.new(
        build_dir: dir, top_module: 's1_top', top_file: top, source_files: [dependency], verilator_args: []
      )
      runner = described_class.new(source_kind: :staged_verilog, source_bundle: bundle, compile_now: false)
      expect(runner.source_kind).to eq(:staged_verilog)
      simulator = RHDL::Codegen::Verilog::VerilogSimulator.new(
        backend: :verilator, build_dir: dir, library_basename: 'sparc_cache', top_module: 's1_top'
      )
      allow(runner).to receive(:verilog_simulator).and_return(simulator)
      allow(runner).to receive(:load_shared_library)
      # Exercise the real receipt without requiring a Verilator install
      # for a build whose compiler is a stand-in.
      tools = RHDL::Codegen::Verilog::Toolchain
      allow(tools).to receive(:check!).and_return(tools::Installation.new("Verilator #{tools::VERSION}", dir))
      allow(simulator).to receive(:compile_backend) { File.write(simulator.shared_library_path, 'compiled') }

      2.times { runner.send(:build_and_load) }
      expect(simulator).to have_received(:compile_backend).once
      manifest = JSON.parse(File.read(File.join(dir, '.sparc_cache.build.json')))
      inputs = manifest.fetch('inputs').map { |path, _digest| File.basename(path) }
      expect(inputs).to include('s1_top.sv', 'child.v', 'staged_probes.vlt',
                                'std_abi_wrapper_s1_top.cpp', 'std_abi_wrapper_s1_top.h')
      expect(inputs).not_to include('verilator_runner.rb', 'staged_verilog_bundle.rb', 'constants.rb')

      File.write(dependency, 'module child; wire extra; endmodule')
      runner.send(:build_and_load)
      expect(simulator).to have_received(:compile_backend).twice

      File.open(probes, 'a') { |io| io.puts('public_flat_rd -module "child" -var "extra"') }
      2.times { runner.send(:build_and_load) }
      expect(simulator).to have_received(:compile_backend).exactly(3).times
    end
  end

  it 'exposes VerilatorRunner as the primary class' do
    expect(RHDL::Examples::SPARC64::VerilatorRunner).to eq(described_class)
  end

  it 'captures a structured debug snapshot from the underlying simulator' do
    mock_sim.set_signal('os2wb_inst__state', 7)
    mock_sim.set_signal('sparc_0__ifu__swl__thrfsm0__thr_state', 3)
    mock_sim.set_signal('sparc_0__ifu__swl__thrfsm1__thr_state', 0)
    mock_sim.set_signal('sparc_0__ifu__fcl__rune_ff__q', 1)
    mock_sim.set_signal('sparc_0__ifu__fcl__rund_ff__q', 1)
    mock_sim.set_signal('sparc_0__ifu__fcl__runm_ff__q', 0)
    mock_sim.set_signal('sparc_0__ifu__fcl__runw_ff__q', 0)
    mock_sim.set_signal('sparc_1__ifu__swl__thrfsm0__thr_state', 4)
    mock_sim.set_signal('sparc_1__ifu__swl__thrfsm1__thr_state', 4)
    mock_sim.set_signal('sparc_1__ifu__fcl__rune_ff__q', 0)
    mock_sim.set_signal('sparc_1__ifu__fcl__rund_ff__q', 0)
    mock_sim.set_signal('sparc_1__ifu__fcl__runm_ff__q', 0)
    mock_sim.set_signal('sparc_1__ifu__fcl__runw_ff__q', 0)

    runner = build_runner_with_mock_sim(mock_sim)
    runner.run_cycles(12)

    expect(runner.debug_snapshot).to include(
      reset: {
        cycle_counter: 12,
        mailbox_status: 0,
        mailbox_value: 0
      },
      bridge: include(
        state: 7
      ),
      thread0: include(
        thread_states: [3, 0],
        run_flags: {
          rune: true,
          rund: true,
          runm: false,
          runw: false
        }
      ),
      thread1: include(
        thread_states: [4, 4],
        run_flags: {
          rune: false,
          rund: false,
          runm: false,
          runw: false
        }
      )
    )
  end
end
