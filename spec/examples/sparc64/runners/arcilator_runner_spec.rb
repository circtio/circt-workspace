# frozen_string_literal: true

require 'spec_helper'
require 'fileutils'
require 'json'
require 'tmpdir'

require_relative '../../../../examples/sparc64/utilities/runners/arcilator_runner'

RSpec.describe RHDL::Examples::SPARC64::ArcilatorRunner do
  around do |example|
    Dir.mktmpdir('sparc64_arcilator_runner_spec') do |dir|
      @tmp_dir = dir
      example.run
    end
  end

  def write_import_tree(top: 's1_top', normalized: true)
    import_dir = File.join(@tmp_dir, 'import')
    FileUtils.mkdir_p(File.join(import_dir, '.mixed_import'))
    mlir_path = File.join(import_dir, '.mixed_import', "#{top}.core.mlir")
    File.write(mlir_path, "hw.module @#{top}() {\n  hw.output\n}\n")
    normalized_path = File.join(import_dir, '.mixed_import', "#{top}.normalized.core.mlir")
    File.write(normalized_path, "hw.module @#{top}() {\n  hw.output\n}\n") if normalized
    File.write(
      File.join(import_dir, 'import_report.json'),
      JSON.generate(
        success: true,
        top: top,
        artifacts: {
          core_mlir_path: mlir_path,
          normalized_core_mlir_path: (normalized ? normalized_path : nil)
        }
      )
    )
    if normalized
      File.write(File.join(import_dir, 's1_top.rb'), <<~RUBY)
        class S1Top < RHDL::Sim::Component
          include RHDL::DSL::Behavior
          def self.verilog_module_name
            "s1_top"
          end
          input :req
          output :ack
          behavior do
            ack <= req
          end
        end
      RUBY
    end
    [import_dir, mlir_path, normalized_path]
  end

  it 'serializes cache validation and loading for concurrent full-chip builds' do
    import_dir, = write_import_tree
    runner = described_class.new(import_dir: import_dir, build_dir: @tmp_dir, compile_now: false)
    allow(runner).to receive(:check_tools_available!)
    File.open(File.join(@tmp_dir, '.build.lock'), 'a') do |other|
      expect(RHDL::Codegen::BuildManifest).to receive(:build) do
        expect(other.flock(File::LOCK_EX | File::LOCK_NB)).to be(false)
        false
      end
      expect(runner).to receive(:load_shared_library) do
        expect(other.flock(File::LOCK_EX | File::LOCK_NB)).to be(false)
      end
      runner.send(:build_and_load)
      expect(other.flock(File::LOCK_EX | File::LOCK_NB)).to eq(0)
    end
  end

  let(:mock_sim) do
    Class.new do
      attr_reader :rom_loads, :memory_loads, :memory_writes

      def initialize
        @memory = Hash.new(0)
        @rom_loads = []
        @memory_loads = []
        @memory_writes = []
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
        [
          {
            cycle: 7,
            op: :write,
            addr: RHDL::Examples::SPARC64::Integration::MAILBOX_STATUS |
                  (1 << RHDL::Examples::SPARC64::Integration::REQUESTER_TAG_SHIFT),
            sel: 0x0F,
            write_data: 0xA0,
            read_data: nil
          }
        ]
      end

      def runner_sparc64_unmapped_accesses
        []
      end
    end.new
  end

  def build_runner_with_mock_sim(sim, import_dir: nil, jit: false)
    id, = write_import_tree unless import_dir
    import_dir ||= id

    runner = described_class.new(
      import_dir: import_dir,
      build_dir: File.join(@tmp_dir, 'build'),
      compile_now: false,
      jit: jit
    )
    runner.instance_variable_set(:@sim, sim)
    runner
  end

  it 'exposes backend metadata and reports uncompiled state with compile_now: false' do
    import_dir, = write_import_tree

    runner = described_class.new(
      import_dir: import_dir,
      build_dir: File.join(@tmp_dir, 'build'),
      compile_now: false
    )

    expect(runner.backend).to eq(:arcilator)
    expect(runner.simulator_type).to eq(:hdl_arcilator)
    expect(runner.native?).to eq(true)
    expect(runner.compiled?).to eq(false)
    expect(runner.build_dir).to eq(File.join(@tmp_dir, 'build'))
  end

  it 'binds Wishbone ports by direction even when internal wires have the same name' do
    import_dir, = write_import_tree
    runner = described_class.new(import_dir: import_dir, build_dir: @tmp_dir, compile_now: false)
    states = []
    { 'input' => described_class::INPUT_SIGNAL_WIDTHS, 'output' => described_class::OUTPUT_SIGNAL_WIDTHS }.each do |direction, ports|
      ports.each do |name, width|
        ['wire', direction].each do |type|
          states << { name: name, numBits: width, type: type, offset: states.size * 8 }
        end
      end
    end
    path = File.join(@tmp_dir, 'state.json')
    write_state = -> { File.write(path, JSON.generate([{ name: 's1_top', numStateBytes: 256, states: states }])) }
    write_state.call
    signals = runner.send(:parse_state_file!, path).fetch(:signals)
    expect(signals.fetch(:wbm_cycle_o).map { |entry| entry[:type] }).to eq(['output'])
    expect(signals.fetch(:sys_clock_i).map { |entry| entry[:type] }).to eq(['input'])

    states.reject! { |entry| entry[:type] == 'output' && entry[:name] == 'wbm_cycle_o' }
    write_state.call
    expect { runner.send(:parse_state_file!, path) }.to raise_error(/wbm_cycle_o/)
  end

  it 'recompiles the raised Ruby after edits and ignores stale MLIR and report paths' do
    import_dir, raw, normalized = write_import_tree
    ruby = File.join(import_dir, 's1_top.rb')
    build = File.join(@tmp_dir, 'build')
    run = lambda do
      runner = described_class.new(import_dir: import_dir, build_dir: build, compile_now: false)
      path = runner.send(:resolve_source_mlir_input!)
      expect(path).to start_with(build)
      expect(runner.send(:dependency_paths)).to include(ruby)
      expect(runner.send(:dependency_paths)).not_to include(raw, normalized)
      File.read(path)
    end
    original = run.call
    expect(original).to include('s1_top', 'req', 'ack')
    File.write(ruby, File.read(ruby).sub('ack <= req', 'ack <= ~req'))
    File.write(File.join(import_dir, 'import_report.json'), '{')
    expect(run.call).not_to eq(original)
  end

  it 'requires Ruby sources even if both old MLIR artifacts are available' do
    import_dir, = write_import_tree
    FileUtils.rm(File.join(import_dir, 's1_top.rb'))
    expect do
      described_class.new(import_dir: import_dir, source_kind: :rhdl_mlir, compile_now: false)
    end.to raise_error(ArgumentError, /missing raised SPARC64 Ruby/i)
  end

  it 'rejects a direct Verilog path for the Ruby Arcilator runner' do
    expect { described_class.new(source_kind: :staged_verilog, compile_now: false) }
      .to raise_error(ArgumentError, /Use :rhdl_mlir/)
  end

  it 'keeps generated LLVM and state artifacts out of the source tree' do
    import_dir, = write_import_tree
    build = File.join(@tmp_dir, 'build')
    runner = described_class.new(import_dir: import_dir, compile_now: false, build_dir: build)
    expect(runner.send(:llvm_ir_path)).to eq(File.join(build, '10.s1_top.arc.ll'))
    expect(runner.send(:state_file_path)).to eq(File.join(build, '11.s1_top.state.json'))
    expect(runner.send(:object_file_path)).to eq(File.join(build, '13.s1_top.arc.o'))
    expect(runner.send(:dependency_paths)).to include(File.join(import_dir, 's1_top.rb'))
  end

  it 'tracks the Ruby and native compiler independently of Ruby import tooling' do
    runner = build_runner_with_mock_sim(mock_sim)
    inputs = runner.send(:dependency_paths).map { |path| File.realpath(path) }
    root = File.expand_path('../../../../lib/rhdl', __dir__)
    frontend = File.dirname(File.realpath(File.join(root, 'dsl.rb')), 2)
    core = File.dirname(File.realpath(File.join(root, 'codegen/circt/design.rb')))
    expect(inputs).to include(
      File.join(frontend, 'rhdl/dsl/behavior.rb'),
      File.join(frontend, 'circt/typed/definition.rb'),
      File.join(frontend, 'circt/typed/value.rb'),
      File.realpath(File.join(root, 'support/signed.rb')),
      File.realpath(File.join(root, 'codegen/source/component_tree.rb')),
      File.join(core, 'native_builder.rb'),
      File.realpath(File.join(core, 'native/crates/circt-builder/src/typed/batch.rs')),
      File.realpath(File.join(core, 'native/crates/circt-builder/src/typed/emit.rs')),
      File.realpath(File.join(core, 'native/crates/circt-backends/src/tools.rs'))
    )
    expect(inputs.grep(%r{/gems/circt-(?:import|raise|sim-ruby)/})).to be_empty
  end

  it 'uses CIRCT llc on Apple Silicon even when system clang is available' do
    runner = described_class.allocate
    allow(runner).to receive(:darwin_host?).and_return(true)
    allow(runner).to receive(:command_available?).and_return(true)
    allow(runner).to receive(:llc_target_triple).and_return('arm64-apple-macosx')
    expect(runner).to receive(:system).with(a_string_matching(/\Allc .* -mtriple=arm64-apple-macosx /)).and_return(true)

    runner.send(:compile_llvm_ir_object!, ll_path: 's1.ll', obj_path: 's1.o')
  end

  it 'can be configured for JIT mode' do
    import_dir, = write_import_tree

    runner = described_class.new(
      import_dir: import_dir,
      build_dir: File.join(@tmp_dir, 'build'),
      compile_now: false,
      jit: true
    )

    expect(runner.jit?).to eq(true)
    expect(runner.runtime_contract_ready?).to eq(true)
  end

  it 'delegates run_cycles through the standard-ABI sim and returns a hash' do
    runner = build_runner_with_mock_sim(mock_sim)

    result = runner.run_cycles(12)

    expect(result).to be_a(Hash)
    expect(result[:cycles_run]).to eq(12)
    expect(runner.clock_count).to eq(12)
  end

  it 'clears the previous program and stack before a shorter image can prefetch stale words' do
    runner = build_runner_with_mock_sim(mock_sim)
    config = RHDL::Examples::SPARC64::Integration
    # The Mandelbrot instruction fetch includes the word at program+0x138
    # just past its image. This used to return bytes from the sieve benchmark.
    runner.load_images(boot_image: [0], program_image: "\xCA".b * 0x140)
    runner.write_u64(config::STACK_TOP - 8, 17)
    runner.reset!
    expect(runner.read_u64(config::PROGRAM_BASE + 0x138)).to eq(0xCACA_CACA_CACA_CACA)
    runner.load_images(boot_image: [0], program_image: "\x52".b * 0x138)
    expect(runner.read_u64(config::PROGRAM_BASE + 0x130)).to eq(0x5252_5252_5252_5252)
    expect(runner.read_u64(config::PROGRAM_BASE + 0x138)).to eq(0)
    expect(runner.read_u64(config::STACK_TOP - 8)).to eq(0)
  end

  it 'keeps only external Wishbone pins observable by the Arcilator ABI' do
    expect(described_class::ARC_FLAGS.grep(/^--observe-/)).to eq(['--observe-ports'])
  end

  it 'delegates load_images through the standard-ABI sim' do
    runner = build_runner_with_mock_sim(mock_sim)

    runner.load_images(boot_image: [1, 2], program_image: [3, 4])

    expect(mock_sim.rom_loads).to eq(
      [
        [RHDL::Examples::SPARC64::Integration::FLASH_BOOT_BASE, [1, 2]],
        [0xFF_F000_0000, [1, 2]]
      ]
    )
    expect(mock_sim.memory_loads).to include(
      [0, [1, 2]],
      [RHDL::Examples::SPARC64::Integration::BOOT_PROM_ALIAS_BASE, [1, 2]],
      [RHDL::Examples::SPARC64::Integration::PROGRAM_BASE, [3, 4]]
    )
  end

  it 'returns normalized WishboneEvent structs from wishbone_trace' do
    runner = build_runner_with_mock_sim(mock_sim)

    trace = runner.wishbone_trace

    expect(trace).to eq(
      [
        RHDL::Examples::SPARC64::Integration::WishboneEvent.new(
          cycle: 7,
          op: :write,
          addr: RHDL::Examples::SPARC64::Integration::MAILBOX_STATUS,
          sel: 0x0F,
          write_data: 0xA0,
          read_data: nil
        )
      ]
    )
  end

  it 'returns an array from unmapped_accesses' do
    runner = build_runner_with_mock_sim(mock_sim)

    expect(runner.unmapped_accesses).to eq([])
  end

  it 'reports compiled? as true when @sim is present' do
    runner = build_runner_with_mock_sim(mock_sim)

    expect(runner.compiled?).to eq(true)
  end

  it 'returns an empty hash from debug_snapshot' do
    runner = build_runner_with_mock_sim(mock_sim)

    expect(runner.debug_snapshot).to eq({})
  end

  it 'can compile the imported s1_top MLIR with arcilator', slow: true, timeout: 3600 do
    skip 'circt-opt not available' unless HdlToolchain.which('circt-opt')
    skip 'arcilator not available' unless HdlToolchain.which('arcilator')
    skip 'clang not available' unless HdlToolchain.which('clang') || HdlToolchain.which('llc')

    import_dir = RHDL::Examples::SPARC64::Integration::ImportLoader.source_import_dir
    runner = described_class.new(import_dir: import_dir, compile_now: true)

    expect(runner.compiled?).to eq(true)
    expect(runner.sim).not_to be_nil
    expect(File).to exist(runner.build_dir)
  end
end
