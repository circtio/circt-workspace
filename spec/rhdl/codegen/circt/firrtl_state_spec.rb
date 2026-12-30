# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'tmpdir'

RSpec.describe 'FIRRTL sequential state' do
  let(:circt) { RHDL::Codegen::CIRCT }
  let(:ir) { circt::IR }

  def firrtl(mod)
    circt::FIRRTL.generate(mod)
  end

  def firtool(source, *options)
    result, error, status = Open3.capture3('firtool', '--format=fir', *options, '-o', '-', '-', stdin_data: source)
    expect(status).to be_success, error
    result
  end

  def check_verilog(mod, bench)
    source = firtool(firrtl(mod), '--disable-all-randomization')
    Dir.mktmpdir do |dir|
      File.write(File.join(dir, 'dut.sv'), source + "\n" + bench)
      log, status = Open3.capture2e('iverilog', '-g2012', '-s', 'tb', '-o', 'dut.vvp', 'dut.sv', chdir: dir)
      expect(status).to be_success, log
      log, status = Open3.capture2e('vvp', 'dut.vvp', chdir: dir)
      expect(status).to be_success, log
      log.lines.map { |line| line.split.map { |word| Integer(word) } }
    end
  end

  %i[DFlipFlopAsync Register Counter ShiftRegister].each do |component|
    it "preserves asynchronous reset in #{component} before HW lowering" do
      mod = RHDL::HDL.const_get(component).build_circt_module(top_name: 'dut')
      source = firrtl(mod)
      expect(source).to include('regreset', 'asAsyncReset')
      expect(firtool(source, '--ir-hw')).to match(/seq\.firreg .*reset async/)
    end
  end

  it 'keeps active-low asynchronous and synchronous reset timing independent across clocks' do
    component = Class.new(RHDL::Sim::SequentialComponent) do
      include RHDL::DSL::Sequential

      %i[clk_a clk_b rst_n clear en].each { |pin| input pin }
      input :d, width: 8
      output :a, width: 8
      output :b, width: 8

      sequential clock: :clk_a, reset: :rst_n, reset_active_low: true, reset_values: { a: 0xfe } do
        a <= mux(en, d, a)
      end
      sequential clock: :clk_b, reset: :clear, reset_kind: :sync, reset_values: { b: 3 } do
        b <= d
      end
    end
    trace = check_verilog(component.build_circt_module(top_name: 'dut'), <<~SV)
      module tb;
        reg clk_a = 0, clk_b = 0, rst_n = 1, clear = 0, en = 1;
        reg [7:0] d = 17;
        wire [7:0] a, b;
        dut u(.*);
        initial begin
          #1; clk_a = 1; clk_b = 1; #1; $display("%d %d", a, b);
          clk_a = 0; clk_b = 0; rst_n = 0; clear = 1; #1; $display("%d %d", a, b);
          clk_b = 1; #1; $display("%d %d", a, b);
          rst_n = 1; en = 0; d = 42; #1; clk_a = 1; #1; $display("%d %d", a, b);
          clk_a = 0; en = 1; #1; clk_a = 1; #1; $display("%d %d", a, b);
        end
      endmodule
    SV
    expect(trace).to eq([[17, 17], [254, 17], [254, 3], [254, 3], [42, 3]])
  end

  it 'preserves assignment priority, earlier branch defaults and old state reads across updates' do
    ports = %i[clk en sel].map { |pin| ir::Port.new(name: pin, width: 1, direction: :in) }
    ports.concat(%i[a b].map { |pin| ir::Port.new(name: pin, width: 4, direction: :out) })
    assign = ->(value) { ir::SeqAssign.new(target: :a, expr: ir::Literal.new(value: value, width: 8)) }
    choose = ir::If.new(condition: ir::Signal.new(name: :sel, width: 1), then_statements: [assign.call(0x1e)])
    enable = ir::If.new(condition: ir::Signal.new(name: :en, width: 1), then_statements: [assign.call(2), choose])
    copy = ir::SeqAssign.new(target: :b, expr: ir::Signal.new(name: :a, width: 4))
    process = ir::Process.new(name: :capture, clocked: true, clock: :clk, statements: [assign.call(7), enable, copy])
    mod = ir::ModuleOp.new(name: 'dut', ports: ports, nets: [], regs: [], assigns: [], processes: [process])
    trace = check_verilog(mod, <<~SV)
      module tb;
        reg clk = 0, en = 0, sel = 0;
        wire [3:0] a, b;
        dut u(.*);
        initial begin
          #1; clk = 1; #1; clk = 0;
          en = 1; #1; clk = 1; #1; $display("%d %d", a, b);
          clk = 0; sel = 1; #1; clk = 1; #1; $display("%d %d", a, b);
          clk = 0; en = 0; #1; clk = 1; #1; $display("%d %d", a, b);
        end
      endmodule
    SV
    expect(trace).to eq([[2, 7], [14, 2], [7, 14]])
  end

  it 'keeps explicit power-on data separate from logical reset across FIRRTL serialization' do
    component = Class.new(RHDL::Sim::SequentialComponent) do
      include RHDL::DSL::Sequential

      input :clk
      input :rst
      input :d, width: 8
      output :q, width: 8
      output :z, width: 8
      sequential clock: :clk, reset: :rst, reset_values: { q: 3 }, initial_values: { q: 165, z: 0 } do
        q <= d
        z <= lit(7, width: 8)
      end
    end
    source = firrtl(component.build_circt_module(top_name: 'dut'))
    design = CIRCT.compile(source, frontend: :firrtl, top: 'dut')
    expect(design.top.regs.map(&:initial_value)).to contain_exactly(165, 0)
    expect(design.top.regs.map(&:reset_value).compact).to eq([3])
  end

  it 'keeps an uninitialized register distinct from a constant wire before its first edge' do
    component = Class.new(RHDL::Sim::SequentialComponent) do
      include RHDL::DSL::Sequential

      input :clk
      output :q, width: 8
      sequential(clock: :clk) { q <= lit(17, width: 8) }
    end
    design = CIRCT.compile(component, frontend: :ruby, fresh: true, top: 'dut')
    expect(design.top.regs).to contain_exactly(have_attributes(initial_value: nil))
    expect(design.top.processes.first.clock.to_s).to eq('clk')
  end

  it 'accepts a generated clock and asynchronous reset driven by later registers' do
    component = Class.new(RHDL::Sim::SequentialComponent) do
      include RHDL::DSL::Sequential

      %i[clk rise clear].each { |pin| input pin }
      input :d, width: 8
      output :q, width: 8
      output :sample
      output :hold
      sequential(clock: :sample, reset: :hold, reset_values: { q: 5 }) { q <= d }
      sequential clock: :clk do
        sample <= rise
        hold <= clear
      end
    end
    trace = check_verilog(component.build_circt_module(top_name: 'dut'), <<~SV)
      module tb;
        reg clk = 0, rise = 0, clear = 0;
        reg [7:0] d = 17;
        wire [7:0] q;
        wire sample, hold;
        dut u(.*);
        initial begin
          #1; clk = 1; #1; clk = 0;
          rise = 1; #1; clk = 1; #1; $display("%d", q);
          clk = 0; clear = 1; #1; clk = 1; #1; $display("%d", q);
        end
      endmodule
    SV
    expect(trace).to eq([[17], [5]])
  end

  it 'retains specialized bindings and wide register presets on both FIRRTL and bytecode replay' do
    mask = (1 << 256) | (1 << 134) | 0x85
    child = stub_const('FirrtlChildBinding', Class.new(RHDL::Sim::SequentialComponent))
    child.include RHDL::DSL::Sequential
    child.parameter :n_bits, default: 4
    child.parameter :enabled, default: true
    child.parameter :mask, default: mask
    child.input :clk
    child.input :data, width: :n_bits
    child.output :q, width: :n_bits
    child.sequential(clock: :clk, initial_values: { q: mask }) { q <= data }
    parent = stub_const('FirrtlParentBinding', Class.new(RHDL::Sim::Component))
    parent.parameter :size, default: 257
    parent.input :clk
    parent.input :d, width: :size
    parent.output :y, width: :size
    parent.instance :stage, child, n_bits: :size
    parent.port :clk => [:stage, :clk]
    parent.port :d => [:stage, :data]
    parent.port [:stage, :q] => :y

    built = CIRCT.compile(parent, frontend: :ruby, fresh: true)
    { firrtl: built.firrtl, mlir: built.bytecode }.each do |frontend, payload|
      replay = CIRCT.compile(payload, frontend: frontend)
      expect(replay.bytecode).to eq(built.bytecode)
      expect(replay.top.parameters).to eq(size: 257)
      expect(replay.modules.first.parameters).to eq(n_bits: 257, enabled: 1, mask: mask)
      expect(replay.top.instances.first.parameters).to eq(replay.modules.first.parameters)
      expect(replay.modules.first.regs.map(&:initial_value)).to eq([mask])
    end
  end
end
