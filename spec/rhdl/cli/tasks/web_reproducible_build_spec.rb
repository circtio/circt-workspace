# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../lib/rhdl/cli/tasks/utilities/web_apple2_arcilator_build'
require_relative '../../../../lib/rhdl/cli/tasks/utilities/web_riscv_arcilator_build'
require_relative '../../../../lib/rhdl/cli/tasks/utilities/web_apple2_verilator_build'
require_relative '../../../../lib/rhdl/cli/tasks/utilities/web_riscv_verilator_build'
require_relative '../../../../lib/rhdl/cli/tasks/utilities/web_compiler_build'
require_relative '../../../../lib/rhdl/cli/tasks/utilities/web_byte_cpu_verilator_build'

RSpec.describe 'Web simulator build inputs' do
  tasks = RHDL::CLI::Tasks
  [tasks::WebApple2ArcilatorBuild, tasks::WebRiscvArcilatorBuild].each do |builder|
    it "makes #{builder} independent of Arc model enumeration order" do
      globals = %w[a b].map do |name|
        "@_arc_mod_name_#{name} = internal constant [1 x i8] c\"#{name}\"\n" \
          "@arcRuntimeModel_#{name} = global ptr @_arc_mod_name_#{name}\n"
      end
      code = "@other = global i64 0\ndefine void @eval() {\n  ret void\n}\n"
      wasm = builder.rewrite_llvm_ir_for_wasm32(globals.join + code)
      expect(wasm).to eq(builder.rewrite_llvm_ir_for_wasm32(globals.reverse.join + code))
      expect(wasm.lines.sort).to eq((globals.join + code).lines.sort)
      expect(wasm).to end_with(code)
    end
  end

  let(:probe_board) do
    counter = Class.new(RHDL::Sim::SequentialComponent) do
      input :clk
      input :d
      output :pc
      output :q
      sequential clock: :clk do
        pc <= d
        q <= ~d
      end
    end
    stub_const('ProbeCounter', counter)
    Class.new(RHDL::Sim::Component) do
      input :clk
      input :a
      output :y
      instance :pc_reg, counter
      port :clk => [:pc_reg, :clk]
      port :a => [:pc_reg, :d]
      port [:pc_reg, :q] => :y
    end.tap { |board| stub_const('ProbeBoard', board) }
  end

  [tasks::WebApple2VerilatorBuild, tasks::WebRiscvVerilatorBuild, tasks::WebRiscvPipelineVerilatorBuild,
   tasks::WebCpu8VerilatorBuild, tasks::WebMos6502VerilatorBuild].each do |builder|
    it "emits #{builder} RTL and signal fields from one elaboration" do
      Dir.mktmpdir do |dir|
        rtl = File.join(dir, 'board.sv')
        wrapper = File.join(dir, 'signals.cpp')
        stub_const("#{builder}::VERILOG_FILE", rtl)
        stub_const("#{builder}::WRAPPER_SOURCE", wrapper)
        allow(builder).to receive(:top_class).and_return(probe_board)
        expect(probe_board).to receive(:elaborate).once.and_call_original
        builder.generate_model_sources
        expect(File.read(rtl)).to match(/\bmodule #{builder::TOP_MODULE}\b/)
        expect(File.read(wrapper)).to include('ctx->dut->a', 'ctx->dut->y')
      end
    end

    it "excludes checkout and tool paths from #{builder} diagnostics" do
      allow(builder).to receive(:check_verilator!)
      allow(builder).to receive(:resolved_verilator_root).and_return('/opt/test/verilator')
      expect(builder).to receive(:system) do |tool, *args|
        expect(tool).to eq('verilator')
        expect(args).to include(File.basename(builder::VERILOG_FILE), chdir: builder::VERILOG_DIR)
        true
      end
      expect(builder).to receive(:system) do |tool, *args|
        expect(tool).to eq('em++')
        expect(args).to include('-ffile-prefix-map=/opt/test/verilator=verilator',
                                "-ffile-prefix-map=#{builder::PROJECT_ROOT}=rhdl")
        true
      end
      builder.generate_verilator_cpp('objects')
      builder.compile_cpp_to_obj('source.cpp', 'out.o')
    end
  end

  it 'remaps the logical Cargo output and the physical source path in a linked workspace' do
    Dir.mktmpdir do |dir|
      checkout = File.expand_path('../../../..', __dir__)
      link = File.join(dir, 'linked checkout')
      File.symlink(checkout, link)
      env = { 'CIRCT_WORKSPACE_ROOT' => link, 'CARGO_ENCODED_RUSTFLAGS' => "-C\x1fopt-level=3" }
      flags = RHDL::CLI::Tasks::WebCompilerBuild.wasm_environment(env).fetch('CARGO_ENCODED_RUSTFLAGS').split("\x1f")

      expect(flags.first(2)).to eq(['-C', 'opt-level=3'])
      expect(flags).to include("--remap-path-prefix=#{link}=rhdl", "--remap-path-prefix=#{checkout}=rhdl")
      expect(flags.uniq).to eq(flags)
    end
  end

  it 'remaps Cargo paths without discarding flags or splitting paths at spaces' do
    env = { 'CARGO_HOME' => '/path to/cargo', 'RUSTFLAGS' => '-C opt-level=2' }
    flags = RHDL::CLI::Tasks::WebCompilerBuild.wasm_environment(env).fetch('CARGO_ENCODED_RUSTFLAGS')
    expect(flags.split("\x1f")).to include('-C', 'opt-level=2', '--remap-path-prefix=/path to/cargo=cargo')
  end
end
