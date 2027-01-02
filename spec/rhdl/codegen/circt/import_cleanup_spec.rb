# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require 'circt/import'

RSpec.describe RHDL::Codegen::CIRCT::Compiler, '.normalize' do
  def normalize(source, **options)
    Dir.mktmpdir('circt-normalize') do |dir|
      path = File.join(dir, 'input.mlir')
      File.binwrite(path, source)
      begin
        described_class.normalize(path, **options)
      ensure
        expect(File.binread(path)).to eq(source.b)
      end
    end
  end

  def run(source, **options, &block)
    text, passes = normalize(source, **options)
    expect(text).not_to include('llhd.')
    expect(passes).not_to be_empty
    design = CIRCT::Design.from_mlir(text)
    CIRCT::Session.open(design, backend: :interpreter, &block)
  end

  it 'removes the LLHD signal overlay from an imported register wrapper module' do
    mlir = <<~MLIR
      hw.module private @eReg_SavestateV__vhdl_c2a6c3cbd0d4(in %clk : i1, in %BUS_Din : i64, in %BUS_Adr : i10, in %BUS_wren : i1, in %BUS_rst : i1, in %Din : i61, out BUS_Dout : i64, out Dout : i61) {
        %c0_i3 = hw.constant 0 : i3
        %0 = llhd.constant_time <0ns, 0d, 1e>
        %c9_i10 = hw.constant 9 : i10
        %c0_i61 = hw.constant 0 : i61
        %dout_buffer = llhd.sig %c0_i61 : <i61>
        %n324 = llhd.sig %c0_i61 : <i61>
        %1 = llhd.prb %dout_buffer : i61
        %2 = llhd.prb %n324 : i61
        llhd.drv %dout_buffer, %2 after %0 : i61
        llhd.drv %dout_buffer, %c0_i61 after %0 : i61
        %3 = comb.icmp eq %BUS_Adr, %c9_i10 : i10
        %4 = comb.and %BUS_wren, %3 : i1
        %5 = comb.extract %BUS_Din from 0 : (i64) -> i61
        %6 = comb.mux %4, %5, %1 : i61
        %7 = comb.mux %BUS_rst, %c0_i61, %6 : i61
        %8 = seq.to_clock %clk
        %n324_0 = seq.firreg %7 clock %8 : i61
        llhd.drv %n324, %n324_0 after %0 : i61
        llhd.drv %n324, %c0_i61 after %0 : i61
        %9 = comb.concat %c0_i3, %1 : i3, i61
        hw.output %9, %1 : i64, i61
      }
    MLIR

    run(mlir) do |sim|
      sim.poke(:BUS_rst, 1).step(:clk).expect(:Dout, 0)
      sim.poke(:BUS_rst, 0).poke(:BUS_wren, 1).poke(:BUS_Adr, 9).poke(:BUS_Din, (1 << 63) | 11)
      sim.step(:clk).expect(:BUS_Dout, 11).expect(:Dout, 11)
      sim.poke(:BUS_Adr, 8).poke(:BUS_Din, 21).step(:clk).expect(:Dout, 11)
    end
  end

  it 'preserves live register reads when the LLHD overlay initializer is non-zero' do
    mlir = <<~MLIR
      hw.module @overlay_nonzero(in %clk : i1, in %din : i8, in %rst : i1, out dout : i8) {
        %t0 = llhd.constant_time <0ns, 0d, 1e>
        %c5_i8 = hw.constant 5 : i8
        %overlay = llhd.sig %c5_i8 : <i8>
        %state = llhd.sig %c5_i8 : <i8>
        %0 = llhd.prb %overlay : i8
        %1 = llhd.prb %state : i8
        llhd.drv %overlay, %1 after %t0 : i8
        llhd.drv %overlay, %c5_i8 after %t0 : i8
        %clk_0 = seq.to_clock %clk
        %2 = comb.mux %rst, %c5_i8, %din : i8
        %state_0 = seq.firreg %2 clock %clk_0 : i8
        llhd.drv %state, %state_0 after %t0 : i8
        llhd.drv %state, %c5_i8 after %t0 : i8
        hw.output %0 : i8
      }
    MLIR

    run(mlir) do |sim|
      sim.evaluate.expect(:dout, 5)
      sim.poke(:din, 92).step(:clk).expect(:dout, 92)
      sim.poke(:rst, 1).step(:clk).expect(:dout, 5)
    end
  end

  it 'preserves a gated array write holding the shared probe on a falling edge' do
    mlir = <<~MLIR
      hw.module @arrmem(in %clk : i1, in %idx : i2, in %din : i8, in %we : i1, out dout : i8) {
        %init = hw.aggregate_constant [0 : i8, 0 : i8, 0 : i8, 0 : i8] : !hw.array<4xi8>
        %t0 = llhd.constant_time <0ns, 0d, 1e>
        %clk_c = seq.to_clock %clk
        %clk_n = seq.clock_inv %clk_c
        %mem = llhd.sig %init : <!hw.array<4xi8>>
        llhd.drv %mem, %init after %t0 : !hw.array<4xi8>
        %probe = llhd.prb %mem : !hw.array<4xi8>
        %old = hw.array_get %probe[%idx] : !hw.array<4xi8>, i2
        %next_arr = hw.array_inject %probe[%idx], %din : !hw.array<4xi8>, i2
        %selected = comb.mux %we, %next_arr, %probe : !hw.array<4xi8>
        %mem_next = seq.firreg %selected clock %clk_n : !hw.array<4xi8>
        llhd.drv %mem, %mem_next after %t0 : !hw.array<4xi8>
        hw.output %old : i8
      }
    MLIR

    run(mlir) do |sim|
      sim.poke(:clk, 0).poke(:idx, 1).poke(:we, 1).poke(:din, 42).evaluate
      sim.poke(:clk, 1).commit.expect(:dout, 0)
      sim.poke(:clk, 0).commit.expect(:dout, 42)
      sim.poke(:we, 0).poke(:din, 71).step(:clk).poke(:clk, 0).commit.expect(:dout, 42)
      sim.poke(:idx, 0).evaluate.expect(:dout, 0)
    end
  end

  it 'preserves explicit hw.instance output widths when selectively cleaning an LLHD parent module' do
    mlir = <<~MLIR
      hw.module @child(in %clk : i1, in %din : i61, out bus_dout : i64, out dout : i61) {
        %pad = hw.constant 0 : i3
        %bus = comb.concat %pad, %din : i3, i61
        hw.output %bus, %din : i64, i61
      }

      hw.module @parent(in %clk : i1, out out_bit : i1, out out_word : i61) {
        %c0_i61 = hw.constant 0 : i61
        %t0 = llhd.constant_time <0s, 1d, 0e>
        %state = llhd.sig %c0_i61 : <i61>
        %state_q = llhd.prb %state : i61
        %child_bus, %child_dout = hw.instance "u_child" @child(clk: %clk : i1, din: %c0_i61 : i61) -> (bus_dout: i64, dout: i61)
        llhd.drv %state, %child_dout after %t0 : i61
        %bit0 = comb.extract %state_q from 0 : (i61) -> i1
        hw.output %bit0, %state_q : i1, i61
      }
    MLIR

    text, = normalize(mlir)
    expect(text).not_to include('llhd.')
    design = CIRCT::Design.from_mlir(text, top: 'parent')
    instance = design.operations.find { |op| op.name == 'hw.instance' }
    expect(instance.results.map(&:width)).to eq([64, 61])
  end

  it 'cleans async-reset firregs that feed resultful LLHD process drives' do
    mlir = <<~MLIR
      hw.module @async_result_proc(in %clk : i1, in %rst : i1, in %req : i1, out gnt : i1) {
        %false = hw.constant false
        %true = hw.constant true
        %t0 = llhd.constant_time <0ns, 0d, 1e>
        %c0_i1 = hw.constant 0 : i1
        %next_state = llhd.sig %c0_i1 : <i1>
        %next_state_q = llhd.prb %next_state : i1
        %clk_c = seq.to_clock %clk
        %state = seq.firreg %next_state_q clock %clk_c reset async %rst, %c0_i1 : i1
        %proc:2 = llhd.process -> i1, i1 {
          cf.br ^bb1(%c0_i1, %false : i1, i1)
        ^bb1(%value: i1, %enable: i1):
          llhd.wait yield (%value, %enable : i1, i1), (%state, %req : i1, i1), ^bb2
        ^bb2:
          cf.cond_br %req, ^bb1(%true, %true : i1, i1), ^bb1(%state, %true : i1, i1)
        }
        llhd.drv %next_state, %proc#0 after %t0 if %proc#1 : i1
        hw.output %state : i1
      }
    MLIR

    run(mlir) do |sim|
      sim.poke(:rst, 1).evaluate.expect(:gnt, 0)
      sim.poke(:rst, 0).poke(:req, 1).step(:clk).expect(:gnt, 1)
      sim.poke(:req, 0).step(:clk).expect(:gnt, 1)
      sim.poke(:rst, 1).evaluate.expect(:gnt, 0)
    end
  end

  it 'binds resultful LLHD drive outputs to yielded values instead of sampled wait inputs' do
    mlir = <<~MLIR
      hw.module @result_yield_bind(in %din : i1, in %clk : i1, in %rst_l : i1, in %se : i1, in %si : i1, out q : i1) {
        %t0 = llhd.constant_time <0ns, 1d, 0e>
        %true = hw.constant true
        %false = hw.constant false
        %q_sig = llhd.sig %false : <i1>
        %proc:2 = llhd.process -> i1, i1 {
          cf.br ^bb1(%clk, %rst_l, %false, %false : i1, i1, i1, i1)
        ^bb1(%prev_clk: i1, %prev_rst_l: i1, %value: i1, %enable: i1):
          llhd.wait yield (%value, %enable : i1, i1), (%clk, %rst_l : i1, i1), ^bb2(%prev_clk, %prev_rst_l : i1, i1)
        ^bb2(%seen_clk: i1, %seen_rst_l: i1):
          %edge_clk = comb.xor bin %seen_clk, %true : i1
          %posedge_clk = comb.and bin %edge_clk, %clk : i1
          %rst_low = comb.xor bin %rst_l, %true : i1
          %negedge_rst_l = comb.and bin %seen_rst_l, %rst_low : i1
          %trigger = comb.or bin %posedge_clk, %negedge_rst_l : i1
          cf.cond_br %trigger, ^bb3, ^bb1(%clk, %rst_l, %false, %false : i1, i1, i1, i1)
        ^bb3:
          %selected = comb.mux %se, %si, %din : i1
          %next_q = comb.and %rst_l, %selected : i1
          cf.br ^bb1(%clk, %rst_l, %next_q, %true : i1, i1, i1, i1)
        }
        llhd.drv %q_sig, %proc#0 after %t0 if %proc#1 : i1
        %q_value = llhd.prb %q_sig : i1
        hw.output %q_value : i1
      }
    MLIR

    run(mlir) do |sim|
      sim.poke(:rst_l, 0).evaluate.expect(:q, 0)
      sim.poke(:rst_l, 1).poke(:din, 1).poke(:se, 0).poke(:si, 0).step(:clk).expect(:q, 1)
      sim.poke(:se, 1).step(:clk).expect(:q, 0)
      sim.poke(:si, 1).step(:clk).expect(:q, 1)
      sim.poke(:rst_l, 0).evaluate.expect(:q, 0)
    end
  end

  it 'binds LLHD results by explicit yield order when a constant precedes a packed register' do
    mlir = <<~MLIR
      hw.module @reordered(in %clk : i1, in %din : i8, out y : i8) {
        %t0 = llhd.constant_time <0ns, 0d, 1e>
        %true = hw.constant true
        %false = hw.constant false
        %init = hw.aggregate_constant [0 : i8, 0 : i8] : !hw.array<2xi8>
        %arr = llhd.sig %init : <!hw.array<2xi8>>
        %proc:3 = llhd.process -> i1, !hw.array<2xi8>, i1 {
          cf.br ^bb1(%init, %false : !hw.array<2xi8>, i1)
        ^bb1(%data: !hw.array<2xi8>, %en: i1):
          llhd.wait yield (%false, %data, %en : i1, !hw.array<2xi8>, i1), (%clk : i1), ^bb2(%clk : i1)
        ^bb2(%prev: i1):
          %low = comb.xor bin %prev, %true : i1
          %rise = comb.and bin %low, %clk : i1
          cf.cond_br %rise, ^bb3, ^bb1(%init, %false : !hw.array<2xi8>, i1)
        ^bb3:
          %pair = hw.array_create %din, %din : i8
          cf.br ^bb1(%pair, %true : !hw.array<2xi8>, i1)
        }
        llhd.drv %arr, %proc#1 after %t0 if %proc#2 : !hw.array<2xi8>
        %q = llhd.prb %arr : !hw.array<2xi8>
        %read = hw.array_get %q[%true] : !hw.array<2xi8>, i1
        hw.output %read : i8
      }
    MLIR

    run(mlir) do |sim|
      [0, 23, 254, 17].each { |data| sim.poke(:din, data).step(:clk).expect(:y, data) }
    end
  end

  it 'cleans resultful LLHD array-copy loops through arg-less helper blocks without zeroing yielded state' do
    mlir = <<~MLIR
      hw.module @shadow_loop(in %clk : i1, in %din : i8, out y : i8) {
        %t0 = llhd.constant_time <0ns, 0d, 1e>
        %c0_i32 = hw.constant 0 : i32
        %c1_i32 = hw.constant 1 : i32
        %c2_i32 = hw.constant 2 : i32
        %c0_i8 = hw.constant 0 : i8
        %true = hw.constant true
        %false = hw.constant false
        %zero_arr = hw.aggregate_constant [0 : i8, 0 : i8] : !hw.array<2xi8>
        %state = llhd.sig %c0_i8 : <i8>
        %arr = llhd.sig %zero_arr : <!hw.array<2xi8>>
        %probe_arr = llhd.prb %arr : !hw.array<2xi8>
        %proc:4 = llhd.process -> i8, i1, !hw.array<2xi8>, i1 {
          cf.br ^bb1(%clk, %c0_i8, %false, %zero_arr, %false : i1, i8, i1, !hw.array<2xi8>, i1)
        ^bb1(%prev_clk: i1, %data: i8, %en: i1, %acc: !hw.array<2xi8>, %done: i1):
          llhd.wait yield (%data, %en, %acc, %done : i8, i1, !hw.array<2xi8>, i1), (%clk : i1), ^bb2(%prev_clk : i1)
        ^bb2(%seen_clk: i1):
          %edge = comb.xor bin %seen_clk, %true : i1
          %posedge = comb.and bin %edge, %clk : i1
          cf.cond_br %posedge, ^bb3(%c0_i32, %probe_arr, %false : i32, !hw.array<2xi8>, i1), ^bb1(%clk, %c0_i8, %false, %probe_arr, %false : i1, i8, i1, !hw.array<2xi8>, i1)
        ^bb3(%i: i32, %loop_acc: !hw.array<2xi8>, %loop_done: i1):
          %lt = comb.icmp slt %i, %c2_i32 : i32
          cf.cond_br %lt, ^bb4, ^bb1(%clk, %din, %true, %loop_acc, %loop_done : i1, i8, i1, !hw.array<2xi8>, i1)
        ^bb4:
          %bit = comb.extract %i from 0 : (i32) -> i1
          %next_arr = hw.array_inject %loop_acc[%bit], %din : !hw.array<2xi8>, i1
          %next_idx = comb.add %i, %c1_i32 : i32
          cf.br ^bb3(%next_idx, %next_arr, %true : i32, !hw.array<2xi8>, i1)
        }
        llhd.drv %state, %proc#0 after %t0 if %proc#1 : i8
        llhd.drv %arr, %proc#2 after %t0 if %proc#3 : !hw.array<2xi8>
        %read = hw.array_get %probe_arr[%false] : !hw.array<2xi8>, i1
        hw.output %read : i8
      }
    MLIR

    run(mlir) do |sim|
      [0, 23, 254, 17].each { |data| sim.poke(:din, data).step(:clk).expect(:y, data) }
    end
  end

  it 'preserves branch order in nested resultful LLHD successor ladders' do
    mlir = <<~MLIR
      hw.module @mini_ladder(in %clk : i1, in %sel0 : i1, in %sel1 : i1, in %state_in : i1, out y : i1) {
        %t0 = llhd.constant_time <0ns, 1d, 0e>
        %true = hw.constant true
        %false = hw.constant false
        %y_sig = llhd.sig %false : <i1>
        %proc:2 = llhd.process -> i1, i1 {
          cf.br ^bb1(%clk, %false, %false : i1, i1, i1)
        ^bb1(%prev_clk: i1, %value: i1, %enable: i1):
          llhd.wait yield (%value, %enable : i1, i1), (%clk : i1), ^bb2(%prev_clk : i1)
        ^bb2(%seen_clk: i1):
          %edge = comb.xor bin %seen_clk, %true : i1
          %posedge = comb.and bin %edge, %clk : i1
          cf.cond_br %posedge, ^bb3, ^bb1(%clk, %state_in, %false : i1, i1, i1)
        ^bb3:
          cf.cond_br %sel0, ^bb4, ^bb5
        ^bb4:
          cf.br ^bb1(%clk, %true, %true : i1, i1, i1)
        ^bb5:
          cf.cond_br %sel1, ^bb6, ^bb7
        ^bb6:
          cf.br ^bb1(%clk, %false, %true : i1, i1, i1)
        ^bb7:
          cf.br ^bb1(%clk, %state_in, %true : i1, i1, i1)
        }
        llhd.drv %y_sig, %proc#0 after %t0 if %proc#1 : i1
        %y_q = llhd.prb %y_sig : i1
        hw.output %y_q : i1
      }
    MLIR

    run(mlir) do |sim|
      [0, 1].repeated_permutation(3) do |first, second, state|
        sim.poke(:sel0, first).poke(:sel1, second).poke(:state_in, state)
        sim.step(:clk).expect(:y, first | (state & (1 - second)))
      end
    end
    invalid = mlir.sub('^bb1(%clk, %state_in, %false', '^bb1(%clk, %state_in, %true')
    expect { normalize(invalid) }.to raise_error(ArgumentError, /drive without a matching clock edge/)
  end

  it 'preserves dual-port memories as seq.firmem through imported cleanup' do
    skip 'circt-verilog not available' unless HdlToolchain.which('circt-verilog')

    Dir.mktmpdir('dual_port_import_cleanup') do |dir|
      verilog_path = File.join(dir, 'simple_dpram.v')
      mlir_path = File.join(dir, 'simple_dpram.mlir')
      File.write(verilog_path, <<~VERILOG)
        module simple_dpram(
          input clock0,
          input clock1,
          input clocken0,
          input clocken1,
          input [4:0] address_a,
          input [4:0] address_b,
          input [7:0] data_a,
          input [7:0] data_b,
          input wren_a,
          input wren_b,
          output reg [7:0] q_a,
          output reg [7:0] q_b
        );
          reg [7:0] mem [0:31];
          always @(posedge clock0) begin
            if (clocken0) begin
              if (wren_a) mem[address_a] <= data_a;
              q_a <= mem[address_a];
            end
          end
          always @(posedge clock1) begin
            if (clocken1) begin
              if (wren_b) mem[address_b] <= data_b;
              q_b <= mem[address_b];
            end
          end
        endmodule
      VERILOG

      expect(system('circt-verilog', '--detect-memories', '--ir-hw', '--top=simple_dpram', verilog_path,
                    out: mlir_path)).to be(true)
      text, = normalize(File.binread(mlir_path))
      design = CIRCT::Design.from_mlir(text)
      expect(design.operations.count { |op| op.name == 'seq.firmem' }).to eq(1)
      expect(design.operations.count { |op| op.name == 'seq.firmem.read_port' }).to eq(2)
      expect(design.top.write_ports.map(&:clock)).to contain_exactly('clock0', 'clock1')
    end
  end

  it 'leaves aggregate-only core modules untouched when no LLHD overlay is present' do
    mlir = <<~MLIR
      hw.module @codes_like(in %idx : i2, out y : i8) {
        %init = hw.aggregate_constant [1 : i8, 2 : i8, 3 : i8, 4 : i8] : !hw.array<4xi8>
        %selected = hw.array_get %init[%idx] : !hw.array<4xi8>, i2
        hw.output %selected : i8
      }
    MLIR

    expect(normalize(mlir)).to eq([mlir, []])
    compiled = CIRCT::Design.from_mlir(mlir)
    text, = normalize(compiled.bytecode)
    CIRCT::Session.open(CIRCT::Design.from_mlir(text), backend: :interpreter) do |sim|
      [4, 3, 2, 1].each_with_index { |word, idx| sim.poke(:idx, idx).evaluate.expect(:y, word) }
    end
  end

  it 'stubs selected clean core modules even when no LLHD overlay is present' do
    mlir = <<~MLIR
      hw.module @child(in %reset_in : i1, in %din : i8, out reset_out : i1, out dout : i8) {
        %false = hw.constant false
        %c1_i8 = hw.constant 1 : i8
        hw.output %false, %c1_i8 : i1, i8
      }

      hw.module @top(in %reset_in : i1, in %din : i8, out reset_out : i1, out dout : i8) {
        %child_reset, %child_dout = hw.instance "u_child" @child(reset_in: %reset_in : i1, din: %din : i8) -> (reset_out: i1, dout: i8)
        hw.output %child_reset, %child_dout : i1, i8
      }
    MLIR

    stubs = [{ name: 'child', outputs: { reset_out: { signal: 'reset_in' }, dout: { value: 5 } } }]
    run(mlir, stub_modules: stubs) do |sim|
      [0, 1].each { |reset| sim.poke(:reset_in, reset).poke(:din, 11).evaluate.expect(:reset_out, reset).expect(:dout, 5) }
    end
    expect { normalize(mlir, stub_modules: ['missing_child']) }.to raise_error(ArgumentError, /missing_child/)
    expect { normalize(mlir, stub_modules: [{ name: 'child', outputs: { dout: 'reset_in' } }]) }
      .to raise_error(ArgumentError, /type mismatch/)
  end

  it 'requires explicit wired OR resolution for multiple real drivers' do
    mlir = <<~MLIR
      hw.module @bus(in %a: i4, in %b: i4, out y: i4) {
        %t = llhd.constant_time <0ns, 0d, 1e>
        %zero = hw.constant 0 : i4
        %shared = llhd.sig %zero : <i4>
        llhd.drv %shared, %a after %t : i4
        llhd.drv %shared, %b after %t : i4
        %q = llhd.prb %shared : i4
        hw.output %q : i4
      }
    MLIR
    expect { normalize(mlir) }.to raise_error(ArgumentError, /multiple drivers/)
    run(mlir, wired_or: ['bus.shared']) do |sim|
      sim.poke(:a, 5).poke(:b, 8).evaluate.expect(:y, 13)
    end
  end
end
