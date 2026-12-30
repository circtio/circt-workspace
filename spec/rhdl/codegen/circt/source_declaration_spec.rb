# frozen_string_literal: true

require 'spec_helper'
require 'circt/raise'
require 'tmpdir'

RSpec.describe 'SystemVerilog declaration sizing', timeout: 60 do
  def compare(dir, component, top, pins, rows, params = {})
    expected = IcarusTrace.sample(dir, top, ['original.sv'], pins, rows, parameters: params, clocks: [])
    design = component.to_circt_design(top_name: top, parameters: params, fresh: true)
    expect(design.source_map.values.uniq).to eq([:generated])
    File.write(File.join(dir, 'raised.sv'), RHDL::Codegen.verilog(design))
    expect(IcarusTrace.sample(dir, top, ['raised.sv'], pins, rows, clocks: [])).to eq(expected)

    dut = component.new(nil, **params)
    actual = rows.map do |row|
      pins.first.keys.zip(row) { |pin, input| dut.set_input(pin, input) }
      dut.propagate
      pins.last.map { |pin, bits| dut.get_output(pin).to_s(2).rjust(bits, '0') }.join
    end
    expect(actual).to eq(expected)
  end

  it 'applies the net width before shifts and inversion, extending the RHS with its own signedness' do
    source = <<~SV
      module NetInit #(parameter WIDTH=4) (
        input signed [WIDTH-1:0] a, output [3:0] shifted, inverted, sign_ext, zero_ext
      );
        wire [3:0] q = (a << 2) >> 1;
        wire [3:0] r = ~a[WIDTH-1:0];
        wire [3:0] s = a;
        wire signed [3:0] t = a[WIDTH-1:0];
        assign shifted = q;
        assign inverted = r;
        assign sign_ext = s;
        assign zero_ext = t;
      endmodule
    SV
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'original.sv')
      File.write(path, source)
      report = CIRCT::Import.from_source(path, frontend: :verilog, top: 'NetInit')
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'NetInit', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('NetInit')
      outputs = { shifted: 4, inverted: 4, sign_ext: 4, zero_ext: 4 }
      [2, 4, 7].each do |width|
        pins = [{ a: width }, outputs]
        rows = [[0], [1], [1 << (width - 1)], [(1 << width) - 1]]
        compare(dir, component, 'NetInit', pins, rows, WIDTH: width)
      end
    end
  end

  def import_pair(dir, first, second)
    path = File.join(dir, 'original.sv')
    File.write(path, <<~SV)
      module Cell #(parameter W=3)(input signed [W-1:0] a, output [7:0] val, output neg);
        assign val = (W << 8) >> 8;
        assign neg = a < W;
      endmodule
      module Pair(input signed [2:0] a, output [7:0] v0, v1, output n0, n1);
        Cell #(.W(#{first})) p0(a, v0, n0);
        Cell #(.W(#{second})) p1(a, v1, n1);
      endmodule
    SV
    CIRCT::Import.from_source(path, frontend: :verilog, top: 'Pair')
  end

  let(:pair_pins) { [{ a: 3 }, { v0: 8, v1: 8, n0: 1, n1: 1 }] }

  it 'keeps arithmetic on inherited narrow or unsigned parameter types fixed' do
    Dir.mktmpdir do |dir|
      report = import_pair(dir, "3'sd3", "32'd4")
      expect(report.diagnostics.map(&:message)).to be_empty
      cells = report.metadata.fetch('modules').except('Pair').values
      expect(cells.size).to eq(2)
      cells.each do |cell|
        expect(cell.fetch('configuration')).to eq('fixed')
        expect(cell.dig('fixed_reason', 'code')).to eq('typed_parameter')
      end
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Pair')
      compare(dir, component, 'Pair', pair_pins, [[0], [3], [7]])
    end
  end

  it 'rejects sharing a Moore module when equal numeric values have different arithmetic types' do
    Dir.mktmpdir do |dir|
      # A narrow actual loses bits in the shift. An unsigned actual changes the comparison.
      { "3'sd3" => [3, 0, 1, 1], "32'd3" => [3, 3, 1, 0] }.each do |actual, words|
        report = import_pair(dir, '3', actual)
        oracle = IcarusTrace.sample(dir, 'Pair', ['original.sv'], pair_pins, [[7]], clocks: [])
        expect(oracle).to eq([format('%08b%08b%b%b', *words)])
        expect(report).not_to be_success
        expect(report.diagnostics.first.message).to match(/original.sv:7:\d+:.*W.*explicitly typed parameter/)
      end
    end
  end

  it 'shares a width-only specialization across differently sized actuals and forwards its replication count' do
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'original.sv')
      File.write(path, <<~SV)
        module Leaf #(parameter N=3)(input [N-1:0] a, input sel, output [N-1:0] y);
          assign y = a[N-1:0] ^ {N{sel}};
        endmodule
        module Width #(parameter W=3)(input [W-1:0] a, input sel, output [W-1:0] y);
          Leaf #(.N(W)) leaf(a, sel, y);
        endmodule
        module Pair(input [2:0] a, input sel, output [2:0] y0, y1);
          Width #(.W(2'd3)) p0(a, sel, y0);
          Width #(.W(3)) p1(a, sel, y1);
        endmodule
      SV
      report = CIRCT::Import.from_source(path, frontend: :verilog, top: 'Pair')
      expect(report.diagnostics.map(&:message)).to be_empty
      %w[Width Leaf].each do |name|
        expect(report.metadata.dig('modules', name, 'configuration')).to eq('reusable')
      end
      components = CIRCT::Raise.to_components(report, strict: true).components
      compare(dir, components.fetch('Pair'), 'Pair', [{ a: 3, sel: 1 }, { y0: 3, y1: 3 }], [[7, 0], [3, 1]])
      compare(dir, components.fetch('Width'), 'Width', [{ a: 5, sel: 1 }, { y: 5 }], [[31, 0], [9, 1]], W: 5)
    end
  end
end
