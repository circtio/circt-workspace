# frozen_string_literal: true

require 'spec_helper'
require 'circt/raise'
require 'tmpdir'

RSpec.describe 'Packed SystemVerilog selections', timeout: 60 do
  def compare(rtl, inputs, outputs, rows, clocks: [], reference: rtl)
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'source.sv')
      File.write(path, rtl)
      result = CIRCT::Import.from_source(path, frontend: :verilog, top: 'Packed')
      expect(result.diagnostics.map(&:message)).to be_empty
      klass = CIRCT::Raise.to_components(result, strict: true).components.fetch('Packed')
      design = klass.to_circt_design(top_name: 'Packed', fresh: true)
      expect(design.source_map.values.uniq).to eq([:generated])
      File.write(File.join(dir, 'raised.sv'), RHDL::Codegen.verilog(design))
      File.write(File.join(dir, 'reference.sv'), reference)
      expected, raised = %w[reference.sv raised.sv].map do |name|
        IcarusTrace.sample(dir, 'Packed', [name], [inputs, outputs], rows, clocks: clocks)
      end
      expect(expected.join).not_to match(/[xz]/)
      expect(raised).to eq(expected)

      device = klass.new
      rows.each_with_index do |row, i|
        inputs.keys.zip(row).each { |pin, value| device.set_input(pin, value) }
        [0, 1].each do |level|
          clocks.each { |clk| device.set_input(clk, level) }
          device.propagate
        end
        actual = outputs.map { |pin, size| device.get_output(pin).to_s(2).rjust(size, '0') }.join
        expect(actual).to eq(expected[i]), "Ruby mismatch at #{row.inspect}"
      end
      result.sources.fetch('Packed')
    end
  end

  it 'wraps long concatenations at argument boundaries and preserves their bit order in one call' do
    # The largest OpenSPARC T1 cache concatenation has 624 inputs. Use
    # distinct slices so a dropped, duplicated or reversed input is visible.
    bits = (0...624).map { |i| "data[#{i}]" }
    rtl = <<~SV
      module Packed(input logic [623:0] data, output logic [623:0] reversed, output logic [1:0] pair);
        assign reversed = {#{bits.join(', ')}};
        assign pair = {data[0], data[1]};
      endmodule
    SV
    rows = Array.new(10) { |i| [624.times.sum { |bit| bit[i] << bit }] }
    source = compare(rtl, { data: 624 }, { reversed: 624, pair: 2 }, rows)
    expect(source).to include('pair <= cat(data[0], data[1])')
    expect(source.scan('cat(').size).to eq(2)
    expect(source).to include("reversed <= cat(\n      data[0], ", "data[623]\n    )")
    expect(source.lines.map(&:size).max).to be <= 110

    # A debugger must still land at the assignment and at the next
    # signal after the multi-line expression in the editable source.
    require 'rhdl/codegen/source/component_tree'
    Dir.mktmpdir do |dir|
      File.write(File.join(dir, 'packed.rb'), source)
      tree = RHDL::Codegen::Source::ComponentTree.load(dir)
      design = tree.const_get(:Packed, false).to_circt_design(top_name: 'Packed', fresh: true)
      %w[reversed pair].each do |pin|
        line = source.lines.index { |text| text.strip.start_with?("#{pin} <= ") } + 1
        origins = design.debug_map.resolve(pin)
        expect(origins.map { |origin| [origin.file, origin.line] }).to include(['packed.rb', line])
      end
    end
  end

  it 'preserves a deliberately initialized zero image through a writable memory' do
    rtl = <<~SV
      module Packed(input clk, we, input [1:0] addr, input [7:0] d, output [7:0] q);
        reg [7:0] words [0:3];
        initial begin
          words[0] = 0; words[1] = 0; words[2] = 0; words[3] = 0;
        end
        always @(posedge clk) if (we) words[addr] <= d;
        assign q = words[addr];
      endmodule
    SV
    rows = [[0, 3, 21], [0, 2, 3], [1, 2, 43], [0, 2, 21], [0, 0, 0], [1, 2, 0]]
    compare(rtl, { we: 1, addr: 2, d: 8 }, { q: 8 }, rows, clocks: [:clk])
  end

  it 'keeps blocking assignment order after an asynchronous clear' do
    rtl = <<~SV
      module Packed(input clk, reset_n, en, input [4:0] d, output reg [4:0] q, step);
        always @(posedge clk or negedge reset_n) begin
          if (!reset_n) begin
            q = 0;
            step = 0;
          end else begin
            if (en) step = d + 1;
            q = step + 2;
          end
        end
      endmodule
    SV
    rows = [[0, 1, 18], [1, 1, 2], [1, 0, 0], [1, 1, 29], [0, 0, 7], [1, 0, 15]]
    compare(rtl, { reset_n: 1, en: 1, d: 5 }, { q: 5, step: 5 }, rows, clocks: [:clk])
  end

  it 'forwards preceding blocking writes in order only within the active process' do
    rtl = <<~SV
      module Packed(input clk, en0, en1, input [1:0] a, b, r, input [7:0] d0, d1,
                    output reg [7:0] early, between, late, delayed);
        reg [7:0] words [0:3], nb [0:3];
        initial begin
          words[0] = 10; words[1] = 11; words[2] = 12; words[3] = 13;
          nb[0] = 10; nb[1] = 11; nb[2] = 12; nb[3] = 13;
        end
        always @(posedge clk) begin
          early <= words[r];
          if (en0) words[a] = d0;
          between <= words[r];
          if (en1) words[b] = d1;
          late <= words[r];
          if (en0) nb[a] <= d0;
          delayed <= nb[r];
        end
      endmodule
    SV
    rows = [[1, 1, 1, 1, 1, 23, 87], [1, 0, 2, 1, 1, 13, 56], [0, 1, 2, 3, 3, 34, 42],
            [1, 1, 2, 1, 2, 7, 51], [0, 0, 0, 0, 1, 1, 2], [0, 0, 0, 1, 3, 1, 2]]
    compare(rtl, { en0: 1, en1: 1, a: 2, b: 2, r: 2, d0: 8, d1: 8 },
            { early: 8, between: 8, late: 8, delayed: 8 }, rows, clocks: [:clk])
  end

  it 'indexes ascending and descending packed elements, ranges and inner bits' do
    rtl = <<~SV
      module Packed(input [3:0][7:0] lanes, input [0:3][0:7] rev,
                    input [1:0] idx, input [2:0] bit_idx,
                    output [7:0] fixed_lane, selected, mirrored, output bit_at,
                    output [15:0] middle, descending);
        assign fixed_lane = lanes[2];
        assign selected = lanes[idx];
        assign mirrored = rev[idx];
        assign bit_at = rev[2][bit_idx];
        assign middle = rev[1:2];
        assign descending = lanes[2:1];
      endmodule
    SV
    rows = (0..3).to_a.product((0..7).to_a).map { |idx, bit| [0x12345678, 0xabcdef12, idx, bit] }
    compare(rtl, { lanes: 32, rev: 32, idx: 2, bit_idx: 3 },
            { fixed_lane: 8, selected: 8, mirrored: 8, bit_at: 1, middle: 16, descending: 16 }, rows)
  end

  it 'updates constant and dynamic packed slices without overwriting adjacent lanes' do
    rtl = <<~SV
      module Packed(input clk, input [1:0] idx, input [7:0] word, input [15:0] pair,
                    output logic [3:0][7:0] lanes, output logic [0:3][7:0] state,
                    output [3:0][7:0] wired);
        assign wired[3:2] = pair;
        assign wired[1] = word;
        assign wired[0] = 8'h99;
        always_comb begin
          lanes = 32'h12345678;
          lanes[idx] = word;
          lanes[2][idx] = 1'b1;
        end
        always @(posedge clk) begin
          state <= 32'h9584fa12;
          state[0] <= 8'hbc;
          state[3] <= 8'hde;
          state[idx] <= word;
        end
      endmodule
    SV
    rows = (0..3).map { |idx| [idx, 0xa0 + idx, 0x1234 + idx] }
    compare(rtl, { idx: 2, word: 8, pair: 16 }, { lanes: 32, state: 32, wired: 32 }, rows, clocks: [:clk])
  end

  it 'computes indexed range offsets in elements before scaling by a non-power-of-two stride' do
    rtl = <<~SV
      module Packed(input [5:2][2:0] a, input [2:5][2:0] b, input [2:0] lo, hi,
                    input [5:0] d, output [5:0] x, y, output logic [5:2][2:0] q, output logic [2:5][2:0] r);
        assign x = a[hi -: 2];
        assign y = b[lo +: 2];
        always_comb begin
          q = a;
          r = b;
          q[hi -: 2] = d;
          r[lo +: 2] = d;
        end
      endmodule
    SV
    # Icarus aborts on an indexed range of packed words. Spell the
    # independent reference in ordinary bit coordinates instead.
    reference = <<~SV
      module Packed(input [11:0] a, b, input [2:0] lo, hi,
                    input [5:0] d, output [5:0] x, y, output logic [11:0] q, r);
        assign x = a[3 * (hi - 3) +: 6];
        assign y = b[3 * (4 - lo) +: 6];
        always_comb begin
          q = a;
          r = b;
          q[3 * (hi - 3) +: 6] = d;
          r[3 * (4 - lo) +: 6] = d;
        end
      endmodule
    SV
    rows = (2..4).map { |i| [0xabc, 0x123, i, i + 1, 0x30 + i] }
    compare(rtl, { a: 12, b: 12, lo: 3, hi: 3, d: 6 }, { x: 6, y: 6, q: 12, r: 12 }, rows, reference: reference)
  end

  it 'retains named bounds even when the high bound is folded into a slice width' do
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'slice.sv')
      File.write(path, <<~SV)
        module Packed(input [3:0][7:0] lanes, output [15:0] middle);
          localparam UPPER = 2;
          localparam LOWER = 1;
          assign middle = lanes[UPPER:LOWER];
        endmodule
      SV
      report = CIRCT::Import.from_source(path, frontend: :verilog, top: 'Packed')
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.sources.fetch('Packed')).to include('UPPER = 2', 'LOWER = 1', 'lanes[23..8]')
    end
  end

  it 'rejects out-of-range elements and dynamic continuous assignments with a source location' do
    ['assign y = a[2];', 'assign y[idx] = a[0];'].each do |body|
      Dir.mktmpdir do |dir|
        path = File.join(dir, 'source.sv')
        File.write(path, "module Packed(input [1:0][3:0] a, input idx, output [1:0][3:0] y);\n  #{body}\nendmodule")
        result = CIRCT::Import.from_source(path, frontend: :verilog, top: 'Packed')
        expect(result.sources).to be_empty
        expect(result.diagnostics.first.message).to match(/source.sv:2:.*(index-oob|out.of.range|non-constant)/i)
      end
    end
  end

  it 'checks both operands of a range for four-state expressions before using its folded width' do
    ["(1'bx === 1'bx):0", "1 +: ((1'bz === 1'bz) + 1)"].each do |range|
      Dir.mktmpdir do |dir|
        path = File.join(dir, 'source.sv')
        File.write(path, <<~SV)
          module Packed(input [3:0][7:0] lanes, output [15:0] y);
            assign y = lanes[#{range}];
          endmodule
        SV
        result = CIRCT::Import.from_source(path, frontend: :verilog, top: 'Packed')
        expect(result.sources).to be_empty
        expect(result.diagnostics.first.message).to match(%r{source.sv:2:.*X/Z})
      end
    end
  end
end
