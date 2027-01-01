# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/cli'
require 'rhdl/codegen'

RSpec.describe RHDL::CLI::Tasks::WebGenerateTask do
  it 'selects a model-specific Verilator build for each hardware preset' do
    task = described_class.new
    task.send(:runner_configs).each do |runner|
      id = runner[:id] == 'riscv_linux' ? 'riscv' : runner[:id]
      preset = runner.fetch(:preset)
      expect(preset['preferredBackend']).to eq('verilator')
      expect(preset['verilatorWasmPath']).to eq("./assets/pkg/#{id}_verilator.wasm")
      expect(described_class::AUXILIARY_WASM).to include("#{id}_verilator.wasm")
    end
    expect(described_class::AUXILIARY_WASM).not_to include('cpu_arcilator.wasm', 'mos6502_arcilator.wasm')
  end

  it 'packages the handwritten Game Boy runner with its DMG boot and Prince of Persia cartridge' do
    preset = described_class.new.send(:runner_configs).find { |config| config[:id] == 'gameboy' }.fetch(:preset)
    expect(preset['preferredBackend']).to eq('verilator')
    %w[arcilator verilator].each do |backend|
      binary = "gameboy_#{backend}.wasm"
      expect(preset["#{backend}WasmPath"]).to eq("./assets/pkg/#{binary}")
      expect(described_class::AUXILIARY_WASM).to include(binary)
    end
    expect(preset.dig('io', 'api')).to eq('gameboy')
    expect(preset.dig('io', 'display', 'mode')).to eq('gameboy')
    expect(preset.dig('io', 'keyboard', 'mode')).to eq('joypad')
    paths = [preset.dig('defaultBin', 'path'), preset.dig('io', 'rom', 'path')]
    %w[dmg_boot.bin pop.gb].zip(paths).each do |name, path|
      expect(path).to eq("./assets/fixtures/gameboy/roms/#{name}")
      source = File.join(described_class::PROJECT_ROOT, 'examples/gameboy/software/roms', name)
      expect(File).to exist(source)
      expect(described_class::DEFAULT_BIN_ASSETS).to include(
        src: source, dst: File.expand_path(path, described_class::WEB_ROOT)
      )
    end
  end

  it 'ships a verified binary plan independently from the inspection metadata and schematic' do
    expect(RHDL::Codegen::CIRCT::RuntimeJSON).not_to receive(:dump)
    expect(RHDL::Codegen::CIRCT::RuntimeJSON).not_to receive(:dump_to_io)
    expect(RHDL::Codegen::CIRCT::RuntimeJSON).not_to receive(:serialize_module)
    expect(RHDL::Codegen::CIRCT::RuntimeJSON).not_to receive(:normalize_modules_for_runtime)
    Dir.mktmpdir do |dir|
      stub_const("#{described_class}::WEB_ROOT", dir)
      design = RHDL::HDL::BitwiseNot.to_circt_design
      file = File.join(dir, 'assets', 'fixtures', 'tiny', 'ir', 'tiny.json')
      task = described_class.new
      view = task.send(:write_model, design, file)
      meta = JSON.parse(File.read(file))
      expect(meta.fetch('ports').map { |port| port.fetch('name') }).to eq(%w[a y])
      expect(meta.keys & %w[modules assigns exprs circt_json_version]).to be_empty
      descriptor = meta.fetch('rhdl_model')
      expect(descriptor.fetch('path')).to eq('./assets/fixtures/tiny/ir/tiny.rhdp')
      expect(descriptor).to include('frontend' => 'ruby', 'construction' => 'circt.construction.v2', 'lowering' => 'firrtl')
      bytes = File.binread(File.join(dir, descriptor.fetch('path')))
      expect(Digest::SHA256.hexdigest(bytes)).to eq(descriptor.fetch('sha256'))
      plan = RHDL::Sim::Native::IR::Plan.load(bytes, model_id: descriptor.fetch('model_id'))
      expect(plan.bytes).to start_with('RHDP')
      schematic = RHDL::Codegen::Schematic.bundle(design: design, sim_ir: view)
      expect(schematic.fetch(:components)).not_to be_empty
    end
  end

  it 'requires fresh typed Ruby construction before publishing any browser model' do
    task = described_class.new
    component = double
    design = double(provenance: { 'frontend' => 'ruby', 'lowering' => 'firrtl' })
    expect(component).to receive(:to_circt_design).with(top_name: 'cpu', fresh: true).and_return(design)
    expect { task.send(:runner_design, component, top_name: 'cpu') }.to raise_error(/typed Ruby/)
  end

  describe '#run' do
    it 'generates the current runner assets before building missing wasm' do
      task = described_class.new
      runner_exports = [{ id: 'cpu' }, { id: 'apple2' }]
      runner_configs = [{ id: 'cpu' }, { id: 'apple2' }]

      allow(task).to receive(:wasm_backends_built?).and_return(false)
      allow(task).to receive(:ensure_dir)
      allow(task).to receive(:runner_exports).and_return(runner_exports)
      allow(task).to receive(:runner_configs).and_return(runner_configs)
      allow(task).to receive(:generate_runner_assets)
      allow(task).to receive(:write_runner_preset_module)
      allow(task).to receive(:generate_apple2_memory_assets)
      allow(task).to receive(:generate_runner_default_bin_assets)
      allow(task).to receive(:write_memory_dump_asset_module)
      allow(task).to receive(:run_build)

      expect(task).to receive(:ensure_dir).with(described_class::SCRIPT_DIR)
      runner_exports.each do |runner|
        expect(task).to receive(:generate_runner_assets).with(runner).ordered
      end
      expect(task).to receive(:run_build).with(regenerate: false).ordered
      expect(task).to receive(:write_runner_preset_module).with(runner_configs)
      expect(task).to receive(:generate_apple2_memory_assets)
      expect(task).to receive(:generate_runner_default_bin_assets)
      expect(task).to receive(:write_memory_dump_asset_module)

      expect { task.run }.to output(/Web artifact generation complete/).to_stdout
    end

    it 'skips wasm build when artifacts are already present' do
      task = described_class.new

      allow(task).to receive(:wasm_backends_built?).and_return(true)
      allow(task).to receive(:ensure_dir)
      allow(task).to receive(:runner_exports).and_return([])
      allow(task).to receive(:runner_configs).and_return([])
      allow(task).to receive(:write_runner_preset_module)
      allow(task).to receive(:generate_apple2_memory_assets)
      allow(task).to receive(:generate_runner_default_bin_assets)
      allow(task).to receive(:write_memory_dump_asset_module)

      expect(task).not_to receive(:run_build)

      task.run
    end
  end

  describe '#run_build' do
    it 'builds wasm artifacts and reports completion' do
      task = described_class.new

      expect(task).to receive(:ensure_aot_ir_inputs).ordered
      inputs = { 'design/cpu' => 'current' }
      expect(task).to receive(:wasm_inputs).ordered.and_return(inputs)
      expect(task).to receive(:build_wasm_backends).ordered
      expect(task).to receive(:wasm_inputs).ordered.and_return(inputs)
      expect(task).to receive(:mark_wasm_build_complete!).with(inputs).ordered

      expect { task.run_build }.to output(/Web WASM build complete/).to_stdout
    end
  end

  describe 'WASM freshness' do
    let(:task) { described_class.new }

    it 'records the verified project pin without invoking the compiler for prebuilt binaries' do
      stub_const("#{described_class}::AOT_INPUTS", {})
      allow(task).to receive(:runner_exports).and_return([])
      expect(RHDL::Codegen::Verilog::Toolchain).not_to receive(:check!)
      expect(task.send(:wasm_inputs)['verilator']).to eq('5.048')
    end

    it 'rejects a browser pin that disagrees with the SDK' do
      Dir.mktmpdir do |dir|
        stub_const("#{described_class}::WEB_ROOT", dir)
        stub_const("#{described_class}::AOT_INPUTS", {})
        FileUtils.mkdir_p(File.join(dir, 'tools'))
        File.write(File.join(dir, 'tools/verilator.version'), "5.032\n")
        allow(task).to receive(:runner_exports).and_return([])
        expect { task.send(:wasm_inputs) }.to raise_error(/5\.032.*5\.048/)
      end
    end

    it 'keeps native source keys relative when the workspace is opened through a symlink' do
      Dir.mktmpdir do |dir|
        root = File.join(dir, 'checkout')
        link = File.join(dir, 'linked')
        FileUtils.mkdir_p(File.join(root, 'packages', 'core'))
        File.symlink(root, link)
        header = File.join(root, 'packages', 'core', 'arc.h')
        File.write(header, 'test header')
        stub_const("#{described_class}::PROJECT_ROOT", link)
        stub_const("#{described_class}::SIM_DIR", root)
        stub_const("#{described_class}::AOT_INPUTS", {})
        stub_const('RHDL::Codegen::CIRCT::Tooling::ARC_SOURCES', [File.realpath(header)])
        allow(task).to receive(:runner_exports).and_return([])
        inputs = task.send(:wasm_inputs)
        expect(inputs).to include('packages/core/arc.h' => Digest::SHA256.file(header).hexdigest)
        stub_const("#{described_class}::PROJECT_ROOT", root)
        expect(task.send(:wasm_inputs)).to eq(inputs)
      end
    end

    it 'detects changed Rust, CIRCT host, design and binary bytes regardless of mtime' do
      Dir.mktmpdir do |dir|
        stub_const("#{described_class}::PKG_DIR", dir)
        stub_const("#{described_class}::SIM_DIR", dir)
        stub_const("#{described_class}::PROJECT_ROOT", dir)
        header = File.join(dir, 'arc_presets.h')
        stub_const('RHDL::Codegen::CIRCT::Tooling::ARC_SOURCES', [header])
        stub_const("#{described_class}::WASM_BUILD_STAMP_PATH", File.join(dir, '.stamp'))
        design = File.join(dir, 'test.json')
        stub_const("#{described_class}::AOT_INPUTS", { 'cpu' => [design, 'test.wasm'] })
        common = File.join(dir, 'common', 'runtime_frontend.rs')
        FileUtils.mkdir_p(File.dirname(common))
        binary = File.join(dir, 'test.wasm')
        aux = described_class::AUXILIARY_WASM.map { |name| File.join(dir, name) }
        allow(task).to receive(:runner_exports).and_return([])
        [common, header, design, binary, *aux, File.join(dir, 'ir_interpreter.wasm')].each do |path|
          File.write(path, 'original')
        end
        task.send(:mark_wasm_build_complete!, task.send(:wasm_inputs))
        [common, header, design, binary, *aux].each do |path|
          expect(task.send(:wasm_backends_built?)).to be(true)
          File.write(path, 'changed')
          File.utime(0, 0, path)
          expect(task.send(:wasm_backends_built?)).to be(false)
          File.write(path, 'original')
        end
        File.unlink(binary)
        expect(task.send(:wasm_backends_built?)).to be(false)
      end
    end

    it 'does not certify a build when the design or Rust inputs change during compilation' do
      allow(task).to receive(:ensure_aot_ir_inputs)
      allow(task).to receive(:wasm_inputs).and_return({ 'design/cpu' => 'before' }, { 'design/cpu' => 'after' })
      allow(task).to receive(:build_wasm_backends)
      expect(task).not_to receive(:mark_wasm_build_complete!)
      expect { task.run_build }.to raise_error(/WASM inputs changed/)
    end

    it 'rejects a skipped auxiliary build even if an old artifact exists' do
      allow(task).to receive(:build_apple2_arcilator_wasm).and_return(false)
      expect { task.send(:build_arcilator_wasm) }.to raise_error(/apple2_arcilator/)
    end

    it 'never signs old outputs when a required build fails' do
      allow(task).to receive(:ensure_aot_ir_inputs)
      allow(task).to receive(:wasm_inputs).and_return({})
      allow(task).to receive(:copy_ghostty_web_assets)
      allow(task).to receive(:run_rustup_target_add!).and_return(true)
      allow(task).to receive(:run_command).and_return(false)
      expect(task).not_to receive(:mark_wasm_build_complete!)
      expect { task.run_build }.to raise_error(/ir_interpreter/)
    end
  end

  describe '#run_mruby' do
    it 'builds the optional terminal and its worker independently of the simulators' do
      task = described_class.new
      expect(task).to receive(:build_mruby_wasm).ordered.and_return(true)
      expect(task).to receive(:build_mirb_worker_asset).ordered.and_return(true)
      expect(task).not_to receive(:build_wasm_backends)
      task.run_mruby
    end

    it 'fails if the optional cross-compiler is missing' do
      task = described_class.new
      allow(task).to receive(:command_available?).with('emcc').and_return(false)
      expect(task).not_to receive(:build_mirb_worker_asset)
      expect { task.run_mruby }.to raise_error(RuntimeError, /emcc/)
    end
  end

  describe '#write_mruby_emscripten_config' do
    it 'fails before linking if a required interpreter source is missing' do
      stub_const("#{described_class}::MRUBY_SOURCES", { 'circt-sim-ruby' => %w[circt/sim/missing.rb] })
      expect { described_class.new.send(:mruby_sources) }.to raise_error(/circt-sim-ruby.*circt\/sim\/missing.rb/)
    end

    it 'requires the browser require shim before linking' do
      stub_const("#{described_class}::MRUBY_REQUIRE_SHIM_GEM_PATH", '/missing-require-shim')
      expect { described_class.new.send(:write_mruby_emscripten_config, '/tmp') }
        .to raise_error(/missing mruby require shim/i)
    end

    it 'embeds only the standalone interpreter, frontend and compatibility entrypoints' do
      task = described_class.new
      source_dir = '/tmp/mruby-src'
      mruby_require_shim_path = described_class::MRUBY_REQUIRE_SHIM_GEM_PATH
      config_path = File.join(source_dir, described_class::MRUBY_EMSCRIPTEN_CONFIG_RELATIVE_PATH)

      allow(File).to receive(:file?).and_call_original
      allow(File).to receive(:file?).with(File.join(mruby_require_shim_path, 'mrbgem.rake')).and_return(true)

      expect(File).to receive(:write) do |path, content|
        expect(path).to eq(config_path)
        expect(content).to include("MRuby::CrossBuild.new('emscripten')")
        expect(content).to include("conf.gembox 'stdlib'")
        expect(content).to include("conf.gembox 'stdlib-ext'")
        expect(content).to include("conf.gembox 'stdlib-io'")
        expect(content).to include("conf.gembox 'math'")
        expect(content).to include("conf.gembox 'metaprog'")
        expect(content).to include("conf.gem :core => 'mruby-bin-mirb'")
        expect(content).to include("conf.gem :core => 'mruby-bin-mruby'")
        expect(content).to include("conf.gem #{mruby_require_shim_path.inspect}")
        expect(content).to include("conf.linker.flags << '-sFORCE_FILESYSTEM=1'")
        expect(content).not_to include('ASYNCIFY')
        expect(content).to include("conf.linker.flags << %q{-sEXPORTED_RUNTIME_METHODS=['callMain']}")
        expect(content).to include("conf.linker.flags << '--embed-file'")
        # The terminal runs without the checkout's load path or RubyGems.
        expect(content).to include('/circt-rb/gems/circt/lib/rhdl.rb@/rhdl.rb')
        expect(content).to include('@/circt.rb', '@/circt/namespace.rb', '@/circt/dsl.rb')
        expect(content).to include('@/circt/support.rb', '@/rhdl/sim/component.rb', '@/rhdl/sim.rb')
        expect(content).to include('/circt-sim-ruby/lib/circt/sim/ruby.rb@/circt/sim/ruby.rb')
        expect(content.scan(%r{/circt-rb/gems/([^/]+)/lib/}).flatten.uniq)
          .to match_array(%w[circt circt-support circt-dsl circt-sim-ruby])
        expect(content).not_to include('@/circt/core.rb', '@/circt/typed/', '@/rhdl/synth', '@/rhdl/dsl/codegen',
                                       '@/rhdl/codegen', '@/rhdl/sim/native/', '@/rhdl/sim/session.rb')
        destinations = content.scan(%r{@/([^"]+\.rb)"}).flatten
        expect(destinations.uniq).to eq(destinations)
        expect(content).not_to include('lib/rhdl@/rhdl')
        expect(content).not_to include('/target/')
      end

      returned_path = task.send(:write_mruby_emscripten_config, source_dir)
      expect(returned_path).to eq(config_path)
    end
  end

  describe '#build_source_bundle' do
    it 'exports the exact linked Verilog module for each specialization without recompiling its class' do
      top = stub_const('SourceBundleTop', Class.new(RHDL::Sim::Component))
      [4, 8].each do |width|
        top.input :"in#{width}", width: width
        top.output :"out#{width}", width: width
        top.instance :"invert#{width}", RHDL::HDL::BitwiseNot, width: width
        top.port :"in#{width}" => [:"invert#{width}", :a]
        top.port [:"invert#{width}", :y] => :"out#{width}"
      end
      design = top.to_circt_design
      expect(top).not_to receive(:to_circt_design)
      expect(RHDL::HDL::BitwiseNot).not_to receive(:to_verilog)
      bundle = described_class.new.send(:build_source_bundle, top, 'test-runner', design: design)

      entries = bundle.fetch(:components).to_h { |entry| [entry.fetch(:module_name), entry] }
      expect(entries.keys).to match_array(design.modules.map(&:name))
      design.top.instances.each do |inst|
        width = inst.name.to_s.delete_prefix('invert').to_i
        entry = entries.fetch(inst.module_name)
        expect(entry.fetch(:component_class)).to eq('RHDL::HDL::BitwiseNot')
        expect(entry.fetch(:verilog_source)).to include("module #{inst.module_name}", "[#{width - 1}:0]")
        expect(bundle.fetch(:top).fetch(:verilog_source)).to include(inst.module_name)
      end
    end

    it 'builds a source bundle with rhdl and verilog content' do
      task = described_class.new
      bundle = task.send(:build_source_bundle, RHDL::HDL::AndGate, 'test-runner')

      expect(bundle[:format]).to eq('rhdl.web.component_sources.v1')
      expect(bundle[:runner]).to eq('test-runner')
      expect(bundle[:top_component_class]).to eq('RHDL::HDL::AndGate')
      expect(bundle[:components]).not_to be_empty

      and_gate = bundle[:components].find { |entry| entry[:component_class] == 'RHDL::HDL::AndGate' }
      expect(and_gate).not_to be_nil
      expect(and_gate[:rhdl_source]).to include('class AndGate')
      expect(and_gate[:verilog_source]).to include('module')
    end
  end

  describe '#normalize_component_slug' do
    it 'normalizes symbols and falls back on empty input' do
      task = described_class.new
      expect(task.send(:normalize_component_slug, 'RHDL::Examples::Apple2::CPU6502')).to eq('rhdl_examples_apple2_cpu6502')
      expect(task.send(:normalize_component_slug, '   ', 'fallback_name')).to eq('fallback_name')
    end
  end

  describe '#build_wasm_backends' do
    it 'accepts a pre-installed standalone WASM standard library when rustup is absent' do
      task = described_class.new
      allow(task).to receive(:command_available?).with('rustup').and_return(false)
      expect(task).not_to receive(:run_command)
      Dir.mktmpdir do |dir|
        rustc = %w[rustc --print target-libdir --target wasm32-unknown-unknown]
        allow(Open3).to receive(:capture2).with(*rustc).and_return([dir, double(success?: true)])
        expect(task.send(:run_rustup_target_add!)).to be(false)
        File.write(File.join(dir, 'libstd-example.rlib'), 'target')
        expect(task.send(:run_rustup_target_add!)).to be(true)
      end
    end

    it 'builds dedicated compiler AOT artifacts for apple2, cpu8bit, mos6502, gameboy, and riscv' do
      task = described_class.new

      allow(task).to receive(:ensure_dir)
      allow(task).to receive(:copy_ghostty_web_assets)
      allow(task).to receive(:ensure_aot_ir_inputs)
      allow(task).to receive(:run_rustup_target_add!).and_return(true)
      allow(task).to receive(:build_wasm_backend)
      allow(task).to receive(:build_arcilator_wasm)
      allow(task).to receive(:build_verilator_wasm)
      allow(File).to receive(:write)

      expect(task).to receive(:copy_ghostty_web_assets)
      expect(task).to receive(:build_compiler_aot_wasm).with(
        ir_path: described_class::APPLE2_AOT_IR_PATH,
        artifact: 'ir_compiler.wasm'
      )
      expect(task).to receive(:build_compiler_aot_wasm).with(
        ir_path: described_class::CPU8BIT_AOT_IR_PATH,
        artifact: 'ir_compiler_cpu.wasm'
      )
      expect(task).to receive(:build_compiler_aot_wasm).with(
        ir_path: described_class::MOS6502_AOT_IR_PATH,
        artifact: 'ir_compiler_mos6502.wasm'
      )
      expect(task).to receive(:build_compiler_aot_wasm).with(
        ir_path: described_class::GAMEBOY_AOT_IR_PATH,
        artifact: 'ir_compiler_gameboy.wasm'
      )
      expect(task).to receive(:build_compiler_aot_wasm).with(
        ir_path: described_class::RISCV_AOT_IR_PATH,
        artifact: 'ir_compiler_riscv.wasm'
      )
      expect(task).to receive(:build_arcilator_wasm)
      expect(task).to receive(:build_verilator_wasm)
      expect(task).to receive(:build_gameboy_wasm).and_return(true)

      task.send(:build_wasm_backends)
    end
  end

  describe '#build_verilator_wasm' do
    it 'builds both byte CPUs, Apple II and RISC-V Verilator artifacts' do
      task = described_class.new

      expect(task).to receive(:build_byte_cpu_verilator_wasm).ordered.and_return(true)
      expect(task).to receive(:build_apple2_verilator_wasm).ordered.and_return(true)
      expect(task).to receive(:build_riscv_verilator_wasm).ordered.and_return(true)

      task.send(:build_verilator_wasm)
    end
  end

  describe 'DEFAULT_BIN_ASSETS' do
    it 'includes mos6502 snapshot asset copied from apple2 fixtures' do
      assets = described_class::DEFAULT_BIN_ASSETS
      snapshot_asset = assets.find do |entry|
        entry[:dst].to_s.end_with?('/mos6502/memory/karateka_mem.rhdlsnap')
      end

      expect(snapshot_asset).not_to be_nil
      expect(snapshot_asset[:src]).to eq(described_class::MOS6502_DEFAULT_SNAPSHOT_SOURCE)
    end
  end

  describe 'RUNNER_CONFIG_PATHS' do
    it 'includes the dedicated riscv linux web config' do
      expect(described_class::RUNNER_CONFIG_PATHS).to include(
        File.join(described_class::PROJECT_ROOT, 'examples', 'riscv', 'config_linux.json')
      )
    end
  end
end
