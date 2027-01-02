# frozen_string_literal: true

require 'spec_helper'
require 'circt'
require 'open3'
require 'tmpdir'

RSpec.describe 'Verilog export from Ruby hardware' do
  def simulate(component, bench, **parameters)
    verilog = component.to_verilog(top_name: 'dut', parameters: parameters)
    Dir.mktmpdir do |dir|
      File.write(File.join(dir, 'dut.sv'), verilog + "\n" + bench)
      log, status = Open3.capture2e('iverilog', '-g2012', '-s', 'tb', '-o', 'dut.vvp', 'dut.sv', chdir: dir)
      expect(status).to be_success, log
      log, status = Open3.capture2e('vvp', 'dut.vvp', chdir: dir)
      expect(status).to be_success, log
      log.lines.map { |line| line.split.map { |word| Integer(word) } }
    end
  end

  it 'runs arithmetic, shifts and comparisons for all pairs of four-bit operands' do
    component = Class.new(CIRCT::Component) do
      input :a, width: 4
      input :b, type: uint(4)
      output :total, width: 5
      output :diff, width: 4
      output :product, width: 8
      output :bits, width: 4
      output :shifts, width: 8
      output :flags, width: 4
      behavior do
        total <= a + b
        diff <= a - b
        product <= a * b
        bits <= ~(a ^ b) | (a & b)
        shifts <= (a << b[1..0])[3..0].concat(a >> b[1..0])
        flags <= (a == b).concat(a < b, a > b, a.as_sint < b.as_sint)
      end
    end
    rows = simulate(component, <<~SV)
      module tb;
        reg [3:0] a, b;
        wire [4:0] total;
        wire [3:0] diff, bits, flags;
        wire [7:0] product, shifts;
        dut d(.*);
        integer i;
        initial for (i = 0; i < 256; i = i+1) begin
          {a,b} = i;
          #1 $display("%d %d %d %d %d %d", total, diff, product, bits, shifts, flags);
        end
      endmodule
    SV
    expect(rows).to eq((0...16).to_a.product((0...16).to_a).map do |a, b|
      shift = b & 3
      flags = [a == b, a < b, a > b, (a ^ 8) < (b ^ 8)].reduce(0) { |v, bit| v * 2 + (bit ? 1 : 0) }
      [a + b, (a - b) & 15, a * b, (~(a ^ b) | (a & b)) & 15, (a << shift & 15) * 16 + (a >> shift), flags]
    end)
  end

  it 'specializes widths, unrolls Ruby loops and selects the default case' do
    component = Class.new(CIRCT::Component) do
      parameter :bits, default: 2
      input :x, width: :bits
      input :sel, width: 2
      wire :reversed, width: :bits
      output :y, width: :bits
      behavior do
        reversed <= cat(*bits.times.map { |i| x[i] })
        y <= case_select(sel, { 0 => reversed, 1 => x[0].replicate(bits), 2 => ~x }, default: x)
      end
    end
    rows = simulate(component, <<~SV, bits: 6)
      module tb;
        reg [5:0] x;
        reg [1:0] sel;
        wire [5:0] y;
        dut d(.*);
        integer i;
        initial for (i = 0; i < 256; i = i+1) begin
          {x,sel} = i;
          #1 $display("%d", y);
        end
      endmodule
    SV
    expect(rows.flatten).to eq((0...64).flat_map do |value|
      [value.to_s(2).rjust(6, '0').reverse.to_i(2), value.odd? ? 63 : 0, 63 - value, value]
    end)
  end

  it 'connects a parameterized child with active-low reset, clock enable and state retention' do
    register = Class.new(CIRCT::SequentialComponent) do
      parameter :bits, default: 2
      input :clk
      input :reset_n
      input :en
      input :d, width: :bits
      output :q, width: :bits
      sequential clock: :clk, reset: :reset_n, reset_values: { q: 1 } do
        q <= mux(en, d, q)
      end
    end
    parent = Class.new(CIRCT::Component) do
      input :clk
      input :rst_n
      input :enable
      input :data, width: 8
      output :result, width: 8
      instance :r, register, bits: 8
      port :clk => [:r, :clk]
      port :rst_n => [:r, :reset_n]
      port :enable => [:r, :en]
      port :data => [:r, :d]
      port [:r, :q] => :result
    end
    rows = simulate(parent, <<~SV)
      module tb;
        reg clk = 0, rst_n = 1, enable = 1;
        reg [7:0] data = 171;
        wire [7:0] result;
        dut d(.*);
        initial begin
          #1 clk = 1; #1 $display("%d", result);
          clk = 0; enable = 0; data = 16;
          #1 clk = 1; #1 $display("%d", result);
          rst_n = 0; #1 $display("%d", result);
          rst_n = 1; #1 $display("%d", result);
          clk = 0; enable = 1;
          #1 clk = 1; #1 $display("%d", result);
        end
      endmodule
    SV
    expect(rows.flatten).to eq([171, 171, 1, 1, 16])
  end
end
