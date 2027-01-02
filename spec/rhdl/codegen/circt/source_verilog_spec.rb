# frozen_string_literal: true

require 'spec_helper'
require 'circt/raise'
require 'tmpdir'

RSpec.describe 'Editable SystemVerilog imports', timeout: 60 do
  def with_source(rtl, top: 'Counter', **options)
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'source.sv')
      File.write(path, rtl)
      yield CIRCT::Import.from_source(path, frontend: :verilog, top: top, **options)
    end
  end

  it 'regenerates a parameterized, clocked counter from source, with priority and the original source spans' do
    with_source(<<~SV) do |report|
      module Counter #(parameter WIDTH = 5) (
        input logic clk, rst, en, output logic [WIDTH-1:0] count
      );
        always_ff @(posedge clk) begin
          if (rst) count <= 0;
          else if (en) count <= count + 1'b1;
        end
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to eq([])
      expect(report.metadata.fetch('modules').fetch('Counter')).to include('configuration' => 'reusable')
      expect(report.metadata.fetch('modules').fetch('Counter')).not_to have_key('fixed_reason')
      expect(report.sources.fetch('Counter')).to include('parameter :WIDTH', 'width: :WIDTH', 'sequential')
      expect(report.sources.fetch('Counter')).not_to include('imported_circt', 'to_circt_design', 'eval(')
      raised = CIRCT::Raise.to_components(report, top: 'Counter', strict: true)
      expect(raised.diagnostics.map(&:message)).to eq([])
      component = raised.components.fetch('Counter')
      [2, 7].each do |width|
        counter = component.new(nil, WIDTH: width)
        expect(counter.outputs.fetch(:count).width).to eq(width)
        counter.set_input(:clk, 0)
        counter.set_input(:en, 1)
        counter.set_input(:rst, 1)
        counter.propagate
        (0..6).each do |n|
          counter.set_input(:clk, 1)
          counter.propagate
          expect(counter.get_output(:count)).to eq(n % (1 << width))
          counter.set_input(:clk, 0)
          counter.set_input(:rst, 0)
          counter.propagate
        end
      end
    end
  end

  it 'rejects an incomplete sensitivity list instead of losing clock phase or hidden inputs' do
    { 'always @(clk) y <= clk ? 0 : a;' => 'a',
      'always @(a[1:0]) y = a[2];' => 'a',
      'always @(clk or en) y = f(en);' => 'a',
      'always @(en) y = mem[en];' => 'mem' }.each do |process, name|
      with_source(<<~SV) do |report|
        module Counter(input logic clk, en, input logic [2:0] a, output logic y);
          logic mem [0:1];
          always @(posedge clk) mem[en] <= a[2];
          function automatic logic f(input logic b);
            f = (b & a[2]);
          endfunction
          #{process}
        endmodule
      SV
        expect(report.diagnostics.map(&:message).join).to match(/incomplete sensitivity list.*\b#{name}\b/i)
      end
    end
  end

  it 'accepts a sensitivity list covering every consumed slice with a blocking temporary' do
    with_source(<<~SV) do |report|
      module Counter(input logic [1:4] bits, input logic b, output logic y);
        logic tmp;
        always @(bits[1] or bits[2:3] or b) begin
          tmp = bits[1] & b;
          y = tmp | ^bits[2:3];
        end
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      klass = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      object = klass.new('event_logic')
      32.times do |i|
        object.set_input(:bits, i / 2)
        object.set_input(:b, i & 1)
        object.propagate
        expect(object.get_output(:y)).to eq((i[4] & i[0]) | (i[3] ^ i[2]))
      end
    end
  end

  it 'lowers explicit sensitivity lists and negative edges without turning them into rising edges' do
    with_source(<<~SV) do |report|
      module Counter(input logic clk, a, b, output logic y);
        logic d;
        always @(a or b) d = a ^ b;
        always @(negedge clk) y <= d;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.sources['Counter']).to include('(~clk)', '(a ^ b)')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      design = component.to_circt_design(top_name: 'Counter', fresh: true)
      expect(design.source_map.values.uniq).to eq([:generated])
    end
  end

  it 'preserves partial reset and initial assignments, including the reset guard on unreset registers' do
    with_source(<<~SV) do |report|
      module Counter(input clk, reset_n, d, output reg a, b, c);
        initial b = 0;
        always @(posedge clk or negedge reset_n) begin
          if (!reset_n) a <= 0;
          else begin a <= d; b <= a; end
        end
        always @(posedge clk or negedge reset_n)
          c <= !reset_n ? 1'b1 : b;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.sources['Counter']).to include('reset_active_low: true', 'initial_values: { b: 0 }')
      expect(report.metadata.dig('modules', 'Counter', 'startup_unknown')).to eq(%w[a c])
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      expect(component.to_circt_design(top_name: 'Counter', fresh: true).provenance['lowering']).to eq('firrtl')
    end
  end

  it 'requires a declared two-state binding for an omitted input and reports the selected value' do
    rtl = <<~SV
      module BitCell(input d, scan, output y); assign y = scan ^ d; endmodule
      module Counter(input d, output y); BitCell bitcell(.d(d), .y(y)); endmodule
    SV
    with_source(rtl) { |report| expect(report.diagnostics.first.message).to include('Open input bitcell.scan') }
    with_source(rtl, bindings: { 'BitCell.scan' => 1 }) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'bindings')).to eq('bitcell.scan' => 1)
      expect(report.sources['Counter']).to include('bitcell_scan <= lit(1, width: 1)')
    end
  end

  it 'keeps reads of driven slices independent when later assignments use the same bus' do
    with_source(<<~SV) do |report|
      module Counter(input [1:0] d, output wire [3:0] y);
        assign y[1:0] = d;
        assign y[2] = y[0] & ~y[1];
        assign y[3] = ~|y[2:1];
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      design = component.to_circt_design(top_name: 'Counter', fresh: true)
      expect(design.source_map.values.uniq).to eq([:generated])
    end
  end

  it 'rejects floating outputs and holes in used ranges' do
    [
      'module Counter(input d, output wire y); endmodule',
      'module Counter(input d, output wire [3:0] y); assign y[1] = d; endmodule'
    ].each do |rtl|
      with_source(rtl) do |report|
        expect(report.diagnostics.first.message).to match(/undriven/i)
        expect(report.sources).to be_empty
      end
    end
  end

  it 'preserves ascending indexed part selects for every byte position' do
    with_source(<<~SV) do |report|
      module Counter(input logic [1:0] index, input logic [0:6] enable, output logic [3:0] y);
        assign y = enable[index +: 4];
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter').new
      128.times do |word|
        4.times do |index|
          component.set_input(:enable, word)
          component.set_input(:index, index)
          component.propagate
          expect(component.get_output(:y)).to eq((word >> (3 - index)) & 15)
        end
      end
    end
  end

  it 'recovers full-width selections, replication and one-hot case arms as a reusable register' do
    with_source(<<~SV, parameters: { SIZE: 3 }) do |report|
      module Counter #(parameter SIZE=1)(input clk, reset, a, b, input [SIZE-1:0] lhs, rhs,
                                         output reg [SIZE-1:0] q);
        reg [SIZE-1:0] word;
        always @(lhs or rhs or a or b)
          case ({a,b})
            2'b10: word = lhs;
            2'b01: word = rhs;
            default: word = {SIZE{1'b0}};
          endcase
        always @(posedge clk or posedge reset)
          if (reset) q[SIZE-1:0] <= {SIZE{1'b0}};
          else q[SIZE-1:0] <= word[SIZE-1:0];
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      expect(report.sources['Counter']).to include('parameter :SIZE, default: 3', 'case_expr(', 'wire :word, width: :SIZE')
      klass = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      expect(klass.new.outputs[:q].width).to eq(3)
      component = klass.new(nil, SIZE: 12)
      expect(component.outputs[:q].width).to eq(12)
      component.set_input(:lhs, 0xabc)
      component.set_input(:rhs, 0x345)
      [0, 0x345, 0xabc, 0].each_with_index do |expected, selection|
        component.set_input(:a, selection[1])
        component.set_input(:b, selection[0])
        component.set_input(:clk, 0)
        component.propagate
        component.set_input(:clk, 1)
        component.propagate
        expect(component.get_output(:q)).to eq(expected)
      end
    end
  end

  it 'explains the first constraint on changing an elaborated parameter at its source location' do
    with_source(<<~SV) do |report|
      module Cell #(parameter W = 4)(input [W-1:0] d, output b);
        assign b = d[1];
      endmodule
      module Mask #(parameter W = 1+3)(input [W-1:0] d, output [W-1:0] q);
        assign q = ~d;
      endmodule
      module Counter(input [3:0] d, output b);
        wire [3:0] q;
        Mask mask(.d(d), .q(q));
        Cell c(.d(q), .b(b));
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      modules = report.metadata.fetch('modules')
      expect(modules.dig('Cell', 'fixed_reason')).to include(
        'code' => 'bit_select', 'source' => 'source.sv', 'line' => 2, 'column' => 14
      )
      expect(modules.dig('Mask', 'fixed_reason')).to include(
        'code' => 'nondecimal_default', 'source' => 'source.sv', 'line' => 4
      )
      expect(modules.fetch('Counter')).not_to have_key('fixed_reason')
    end
  end

  it 'does not make a generator claim for an elaborated conditional hierarchy' do
    with_source(<<~SV) do |report|
      module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] d, output y);
        generate
          if (WIDTH > 1) assign y = d[1];
          else assign y = d[0];
        endgenerate
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter')).to include(
        'configuration' => 'fixed', 'parameters' => { 'WIDTH' => 4 }
      )
      expect(report.metadata.dig('modules', 'Counter', 'fixed_reason')).to include(
        'code' => 'generate', 'source' => 'source.sv', 'line' => 3
      )
      expect(report.sources['Counter']).to include('y <= d[1]')
    end
  end

  it 'shares one editable body across elaborated widths while keeping the exact Moore classes' do
    with_source(<<~SV) do |report|
      // Copyright (c) 2026 Example RTL
      // Licensed under an example license.
      module Cell #(parameter W=8)(input clk, input [W-1:0] din, output reg [W-1:0] q);
        always @(posedge clk) q <= din;
      endmodule
      module Counter(input clk, input [7:0] d, output [7:0] q);
        Cell #(.W(3)) lo(clk, d[2:0], q[2:0]);
        Cell #(.W(5)) hi(clk, d[7:3], q[7:3]);
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      bodies = report.sources.values.grep(/q <= din/)
      expect(bodies.size).to eq(1)
      expect(bodies.first).to include('Copyright (c) 2026 Example RTL', 'Licensed under an example license.')
      expect(report.sources.size).to eq(3)
      cells = CIRCT::Raise.to_components(report, strict: true).components.except('Counter')
      expect(cells.values.map { |cell| cell.new.outputs[:q].width }.sort).to eq([3, 5])
      require 'rhdl/codegen/source/component_tree'
      Dir.mktmpdir do |dir|
        result = CIRCT::Raise.to_dsl(report, out_dir: dir, strict: true)
        file = result.files_written.find { |path| File.read(path).include?('q <= din') }
        File.write(file, File.read(file).sub('q <= din', 'q <= ~din'))
        classes = RHDL::Codegen::Source::ComponentTree.load(dir)
        cells.values.each do |cell|
          instance = classes.const_get(cell.name.split('::').last, false).new
          instance.set_input(:din, 1)
          [0, 1].each { |clk| instance.set_input(:clk, clk); instance.propagate }
          expect(instance.get_output(:q)).to eq((1 << instance.outputs[:q].width) - 2)
        end
        expect(classes::Counter.to_circt_design(top_name: 'Counter', fresh: true).source_map.values.uniq).to eq([:generated])
      end
    end
  end

  it 'diagnoses X or Z even when Slang folds the expression to a known constant' do
    ["1'bx === 1'bx", "1'bz !== 1'b0", "$isunknown(1'bx)"].each do |expression|
      with_source("module Counter(output logic y);\n  assign y = #{expression};\nendmodule") do |report|
        expect(report.sources).to be_empty
        expect(report.diagnostics.first.message).to match(/four.state|X.Z/i)
        expect(report.diagnostics.first.line).to eq(2)
        expect(report.diagnostics.first.column).to be_positive
      end
    end
  end

  {
    'a folded local parameter' => "localparam bit BAD = 1'bx === 1'bx; assign y = BAD;",
    'a folded constant function' => "function automatic logic flag(); flag = 1'bz === 1'bz; endfunction " \
                                    "localparam logic F = flag(); assign y = F;",
    'a folded enumeration member' => "typedef enum logic { BAD = 1'bz !== 1'b0 } code_t; assign y = BAD;",
    'a generate function call' => "function automatic logic flag(); flag = 1'bz === 1'bz; endfunction " \
                                  "if (flag()) assign y = 1; else assign y = 0;",
    'a generate enum condition' => "typedef enum logic { BAD = 1'bx === 1'bx } code_t; " \
                                   "if (BAD) assign y = 1; else assign y = 0;",
    'an elaborated generate condition' => "if (1'bx === 1'bx) assign y = 1; else assign y = 0;",
    'an elaborated generate case' => "case (1'b0) 1'bz: assign y = 1; default: assign y = 0; endcase",
    'a generate loop bound' => "for (genvar i = 0; i < ('x === 'x); i++) assign y = 1;",
    'a generate system call' => "if ($isunknown(1'b0)) assign y = 1; else assign y = 0;"
  }.each do |kind, body|
    it "rejects X/Z hidden in #{kind}" do
      with_source("module Counter(output wire y);\n  #{body}\nendmodule") do |report|
        expect(report.sources).to be_empty
        expect(report.diagnostics.first.message).to match(/four.state|X.Z/i)
        expect(report.diagnostics.first.line).to eq(2)
        expect(report.diagnostics.first.column).to be_positive
      end
    end
  end

  it 'checks the selected function without matching another function with the same name' do
    with_source(<<~SV) do |report|
      package Flags;
        function automatic logic flag(); flag = 1'b1; endfunction
      endpackage
      module Counter(output wire y);
        function automatic logic flag(); flag = 1'bz === 1'bz; endfunction
        if (Flags::flag()) assign y = 1; else assign y = 0;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to eq([])
      expect(report.sources.fetch('Counter')).to include('y <=')
    end
  end

  it 'checks each instance even if two actual expressions select the same specialization' do
    with_source(<<~SV) do |report|
      module Pass #(parameter X=1)(output wire y); assign y=X; endmodule
      module Counter(output wire y,z);
        Pass #(.X(1'b1)) p(.y(y));
        Pass #(.X(1'bx === 1'bx)) q(.y(z));
      endmodule
    SV
      expect(report.sources).to be_empty
      expect(report.diagnostics.first.message).to match(/four.state|X.Z/i)
      expect(report.diagnostics.first.line).to eq(4)
    end
  end

  it 'checks the selected parameter value and ignores logic in uninstantiated branches' do
    with_source(<<~SV, parameters: { 'ENABLED' => 1 }) do |report|
      module Counter #(parameter ENABLED = 1'bx === 1'b1) (output wire y);
        if (ENABLED) assign y = 1;
        else assign y = 1'bx;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to eq([])
      expect(report.sources.fetch('Counter')).to include('y <=')
    end
  end

  it 'keeps a small indexed RAM as one memory and applies late initializers to register state' do
    with_source(<<~SV) do |report|
      module Counter(input clk, we, input [1:0] addr, input [7:0] d, output [7:0] q, output reg valid);
        reg [7:0] words [0:3];
        always @(posedge clk) begin
          if (we) words[addr] <= d;
          valid <= we;
        end
        assign q = words[addr];
        initial valid = 1;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.sources.fetch('Counter')).to include('memory :words, depth: 4, width: 8',
                                                        'sync_write :words', 'initial_values: { valid: 1 }')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      expect(component.to_circt_design(top_name: 'Counter', fresh: true).source_map.values.uniq).to eq([:generated])
      instance = component.new
      instance.set_input(:clk, 0)
      instance.propagate
      expect(instance.get_output(:valid)).to eq(1)
      [1, 0].each do |we|
        4.times do |addr|
          instance.set_input(:addr, addr)
          instance.set_input(:d, we == 1 ? 90 + addr : 0)
          instance.set_input(:we, we)
          [0, 1, 0].each do |clk|
            instance.set_input(:clk, clk)
            instance.propagate
          end
          expect(instance.get_output(:q)).to eq(90 + addr)
          expect(instance.get_output(:valid)).to eq(we)
        end
      end
    end
  end

  it 'does not collapse two distinct Verilog names into one Ruby pin' do
    with_source('module Counter(input in, _in, output y); assign y = in ^ _in; endmodule') do |report|
      raised = CIRCT::Raise.to_sources(report, strict: true)
      expect(raised).not_to be_success
      expect(raised.sources).to be_empty
      expect(raised.diagnostics.first.message).to include('in', '_in', 'Ruby')
    end
  end

  it 'uses signed extension and comparison at the Verilog operand widths' do
    with_source(<<~SV) do |report|
      module Counter(input signed [3:0] a, input signed [2:0] b, output [7:0] extended,
                     output lt, output [5:0] sum, output [3:0] shifted);
        assign extended = a;
        assign lt = a < b;
        assign sum = a + b;
        assign shifted = a >>> 1;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter').new
      (-8..7).each do |a|
        (-4..3).each do |b|
          component.set_input(:a, a & 15)
          component.set_input(:b, b & 7)
          component.propagate
          expect(component.get_output(:extended)).to eq(a & 255)
          expect(component.get_output(:lt)).to eq(a < b ? 1 : 0)
          expect(component.get_output(:sum)).to eq((a + b) & 63)
          expect(component.get_output(:shifted)).to eq((a >> 1) & 15)
        end
      end
    end
  end

  it 'rebuilds an explicit transparent latch, including its unknown startup and closed phase' do
    with_source(<<~SV) do |report|
      module Counter(input gate, input [4:0] d, output reg [4:0] q);
        always_latch if (gate) q <= d;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter')).to include(
        'level_sensitive' => ['q'], 'startup_unknown' => ['q']
      )
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      design = component.to_circt_design(top_name: 'Counter', fresh: true)
      sim = RHDL::Sim::Native::IR::Simulator.new(design, backend: :interpreter)
      trace = [[1, 7], [1, 21], [0, 2], [0, 31], [1, 3], [0, 0]].map do |gate, d|
        sim.poke('gate', gate)
        sim.poke('d', d)
        sim.evaluate
        sim.peek('q')
      end
      expect(trace).to eq([7, 21, 21, 21, 3, 3])
    ensure
      sim&.close
    end
  end

  it 'rejects partial and initialized holds regardless of the order of initial and latch processes' do
    ['always_latch if (gate) q[0] = d[0];',
     'initial q = 0; always_latch if (gate) q = d;',
     'always_latch if (gate) q = d; initial q = 0;'].each do |body|
      with_source("module Counter(input gate, input [1:0] d, output reg [1:0] q); #{body} endmodule") do |report|
        expect(report).not_to be_success, body
        expect(report.sources).to be_empty
        expect(report.diagnostics.map(&:message).join).to match(/latch|driver|initial/i)
      end
    end
  end

  it 'retains the low phase of an explicit clock-enable latch' do
    with_source(<<~SV) do |report|
      module Counter(input clk, enable, output gated);
        reg open_latch;
        always_latch if (!clk) open_latch = enable;
        assign gated = open_latch & clk;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      design = component.to_circt_design(top_name: 'Counter', fresh: true)
      sim = RHDL::Sim::Native::IR::Simulator.new(design, backend: :interpreter)
      trace = [[0, 1], [1, 1], [1, 0], [0, 0], [1, 0], [1, 1], [0, 1], [1, 1]].map do |clk, enable|
        sim.poke('clk', clk)
        sim.poke('enable', enable)
        sim.evaluate
        sim.peek('gated')
      end
      expect(trace).to eq([0, 1, 1, 0, 0, 0, 0, 1])
    ensure
      sim&.close
    end
  end

  [257, 8193].each do |size|
    it "imports a #{size}-entry lookup table without recursing through the case arms" do
      last = size - 1
      width = last.bit_length
      missing = (1 << width) - 1
      entries = (0..last).map { |i| "#{width}'d#{i}: y = #{width}'d#{last - i};" }.join("\n")
      with_source(<<~SV) do |report|
        module Counter(input logic [#{width - 1}:0] address, output logic [#{width - 1}:0] y);
          always_comb case (address)
            #{entries}
            default: y = #{width}'d#{missing};
          endcase
        endmodule
      SV
        expect(report.diagnostics.map(&:message)).to be_empty
        rom = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter').new('rom')
        [0, 1, 127, 255, 256, 257, 511, last / 2, last - 1, last, size, missing].uniq.each do |index|
          rom.set_input(:address, index)
          rom.propagate
          expect(rom.get_output(:y)).to eq(index > last ? missing : last - index)
        end
      end
    end
  end

  it 'preserves priority and fixed wildcard positions on two-state case selectors' do
    with_source(<<~SV) do |report|
      module Counter(input [3:0] sel, output reg [2:0] y, z);
        localparam [1:0] HI = 2'b10;
        always @* casex (sel)
          {HI, 2'bxx}: y = 3'd1;
          4'b1?0z:     y = 3'd3;
          4'b001?, 4'b11x1: y = 3'd5;
          default: y = 3'd7;
        endcase
        always @* casez (sel)
          4'b?00z: z = 3'd2;
          4'b11??: z = 3'd4;
          default: z = 3'd6;
        endcase
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      design = component.to_circt_design(top_name: 'Counter', fresh: true)
      sim = RHDL::Sim::Native::IR::Simulator.new(design, backend: :interpreter)
      values = 16.times.map do |sel|
        sim.poke('sel', sel)
        sim.evaluate
        [sim.peek('y'), sim.peek('z')]
      end
      expect(values.transpose).to eq([
        [7, 7, 5, 5, 7, 7, 7, 7, 1, 1, 1, 1, 3, 3, 7, 5],
        [2, 2, 6, 6, 6, 6, 6, 6, 2, 2, 6, 6, 4, 4, 4, 4]
      ])
    ensure
      sim&.close
    end
  end

  it 'keeps X/Z out of selector behavior, casez X bits and case outputs' do
    ["casez (sel) 2'bx0: y = 1;",
     "casex ({sel[1], 1'bx}) 2'b01: y = 1;",
     "casex (sel) 2'bx0: y = 1'bz;",
     "casex (sel) (2'bxx & 2'b10): y = 1;"].each do |body|
      with_source(<<~SV) do |report|
        module Counter(input [1:0] sel, output reg y);
          always @* #{body} default: y = 0; endcase
        endmodule
      SV
        expect(report).not_to be_success
        expect(report.sources).to be_empty
      end
    end
  end

  it 'rejects primitive delay, drive strength and high impedance logic' do
    ['buf #1 (q, a);', 'buf (strong0, weak1) (q, a);', 'bufif0 (q, a, b);'].each do |gate|
      with_source("module Counter(input a, b, output q); #{gate} endmodule") do |report|
        expect(report).not_to be_success
        expect(report.sources).to be_empty
      end
    end
  end

  it 'keeps each assigned slice at its declared position across multiple floating gaps' do
    with_source(<<~SV) do |report|
      module Counter(input [5:0] d, output [5:0] y);
        wire [25:0] csr;
        assign csr[1:0] = d[5:4];
        assign csr[15:14] = d[1:0];
        assign csr[23:22] = d[3:2];
        assign y = {csr[1:0], csr[23:22], csr[15:14]};
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'unused_bits', 'csr')).to eq([[13, 2], [21, 16], [25, 24]])
      klass = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      c = klass.new
      64.times do |i|
        c.set_input(:d, i)
        c.propagate
        expect(c.get_output(:y)).to eq(i)
      end
    end
  end

  it 'preserves replicated asynchronous set values at new widths' do
    with_source(<<~SV) do |report|
      module Counter #(parameter SIZE = 1) (input clk, set_l, input [SIZE-1:0] d, output reg [SIZE-1:0] q);
        always @(posedge clk or negedge set_l)
          q[SIZE-1:0] <= ~set_l ? {SIZE{1'b1}} : ({SIZE{~set_l}} | d[SIZE-1:0]);
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      klass = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      c = klass.new(nil, SIZE: 11)
      c.set_input(:d, 7)
      c.set_input(:clk, 0)
      c.set_input(:set_l, 0)
      c.propagate
      expect(c.get_output(:q)).to eq(2047)
      c.set_input(:set_l, 1)
      c.propagate
      c.set_input(:clk, 1)
      c.propagate
      expect(c.get_output(:q)).to eq(7)
      c.set_input(:set_l, 0)
      c.propagate
      expect(c.get_output(:q)).to eq(2047)
      expect(klass.to_circt_design(top_name: 'Counter', fresh: true).top_name).to eq('Counter')
    end
  end

  it 'rejects delays and implicit storage with no partial component output' do
    [
      'assign #2 y = d;',
      'wire #2 x = d; assign y = x;',
      'always @(posedge clk) y <= #1 d;',
      'always @(*) if (clk) y = d;'
    ].each do |body|
      output = body.start_with?('always') ? 'output reg' : 'output wire'
      with_source("module Counter(input clk, d, #{output} y); #{body} endmodule") do |report|
        expect(report).not_to be_success
        expect(report.diagnostics.first.message).to match(/delay|timing|latch/i)
        expect(report.sources).to be_empty
      end
    end
  end

  it 'retains named state encodings across reset, transitions and case arms' do
    with_source(<<~SV) do |report|
      module Counter(input clk, rst, en, output reg [1:0] state);
        localparam [1:0] IDLE = 2'b01, BUSY = 2'b10;
        always @(posedge clk or posedge rst)
          if (rst) state <= IDLE;
          else case (state)
            IDLE: if (en) state <= BUSY;
            BUSY: state <= IDLE;
            default: state <= 2'b00;
          endcase
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      source = report.sources.fetch('Counter')
      expect(source).to include('IDLE = 1', 'BUSY = 2', 'reset_values: { state: IDLE }', 'lit(BUSY, width: 2)',
                                'case_expr(state', 'IDLE =>', 'BUSY =>')
      original = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      edited = Module.new
      edited.module_eval(source.sub('BUSY = 2', 'BUSY = 3'))
      [original, edited::Counter].zip([2, 3]).each do |klass, active|
        machine = klass.new
        machine.set_input(:rst, 1)
        machine.propagate
        expect(machine.get_output(:state)).to eq(1)
        machine.set_input(:rst, 0)
        machine.set_input(:en, 1)
        [active, 1, active].each do |state|
          [0, 1].each do |clk|
            machine.set_input(:clk, clk)
            machine.propagate
          end
          expect(machine.get_output(:state)).to eq(state)
        end
      end
    end
  end

  it 'pairs distinct clocked processes inside a generate block by their source locations' do
    with_source(<<~SV) do |report|
      module Counter(input clk, d, output reg a, b);
        generate if (1) begin: gates
          always @(posedge clk) a <= d;
          always @(negedge clk) b <= a;
        end endgenerate
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to eq([])
      component = CIRCT::Raise.to_components(report, top: 'Counter', strict: true).components.fetch('Counter')
      dut = component.new
      dut.set_input(:d, 1)
      [0, 1].each do |clock|
        dut.set_input(:clk, clock)
        2.times { dut.propagate }
      end
      expect(dut.get_output(:a)).to eq(1)
      expect(dut.get_output(:b)).to eq(0)
      dut.set_input(:clk, 0)
      2.times { dut.propagate }
      expect(dut.get_output(:b)).to eq(1)
    end
  end

  it 'joins independent procedural slices in a nested generate, preserving blocking priority' do
    source = <<~SV
      module Counter(input [3:0] a, b, input sel, output reg [0:1][1:0] q);
        for (genvar i = 0; i < 2; i++) begin: lane
          if (1) begin: active
            always @(a or b or sel) begin
              q[i] = a[2*i+:2];
              if (sel) q[i][0] = b[i] ^ q[i][1];
            end
          end
        end
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to eq([])
      component = CIRCT::Raise.to_components(report, top: 'Counter', strict: true).components.fetch('Counter')
      vectors = (0..15).to_a.product([0, 1, 2, 3], [0, 1])
      compare_combinational(component, source, nil, [{ a: 4, b: 4, sel: 1 }, { q: 4 }], vectors, ruby_parameters: {})
    end
  end

  it 'reads lanes owned by a different process after a blocking partial write' do
    source = <<~SV
      module Counter(input a, b, output reg [2:0] q);
        always @* q[2] = a;
        always @* begin
          q[0] = b;
          q[1] = q[2] ^ q[0];
        end
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to eq([])
      component = CIRCT::Raise.to_components(report, top: 'Counter', strict: true).components.fetch('Counter')
      compare_width(component, source, nil, [{ a: 1, b: 1 }, { q: 3 }],
                    [0, 1].product([0, 1]), ruby_parameters: {}, clocks: [])
    end
  end

  it 'rejects missing, overlapping and conditionally driven bits across combinational processes' do
    ['always @* q[0] = a;',
     'always @* q[0] = a; always @* q[0] = b;',
     'always @* begin q[0] = a; if (en) q[1] = b; end always @* q[1] = b;'].each do |logic|
      with_source("module Counter(input a,b,en, output reg [1:0] q); #{logic} endmodule") do |report|
        expect(report).not_to be_success
        expect(report.sources).to be_empty
        expect(report.diagnostics.map(&:message).join).to match(/latch|overlap|driver|undriven/i)
      end
    end
  end

  it 'folds integral division in loop bounds and guards, truncating signed quotients toward zero' do
    source = <<~SV
      module Counter(input [3:0] d, output reg [3:0] q);
        integer i;
        always @* begin
          q = 0;
          for (i = 0; i < 16 / 4; i = i + 1)
            if (i <= (8 - 1) / 4 && (-7 / 4 == -1) && (-7 % 4 == -3))
              q[i] = d[i] ^ d[1-i];
        end
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to eq([])
      component = CIRCT::Raise.to_components(report, top: 'Counter', strict: true).components.fetch('Counter')
      compare_combinational(component, source, nil, [{ d: 4 }, { q: 4 }], (0..15).map { |n| [n] }, ruby_parameters: {})
    end
  end

  it 'keeps named concatenations editable when reading a slice cannot create feedback' do
    with_source(<<~SV) do |report|
      module Counter(input a, b, output q);
        wire [1:0] pair = {a, ~b};
        assign q = pair[0];
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to eq([])
      expect(report.sources.fetch('Counter')).to include('q <= pair[0]')
    end
  end

  it 'preserves a named concatenation on a feedback path through a clocked child' do
    with_source(<<~SV) do |report|
      module Flop(input clk, d, output reg q);
        always @(posedge clk) q <= d;
      endmodule
      module Counter(input a, clk, output q, output y);
        wire [1:0] pair = {a, ~q};
        assign y = pair[0];
        Flop state(.clk(clk), .d(y), .q(q));
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to eq([])
      expect(report.sources.fetch('Counter')).to include('y <= pair[0]')
    end
  end

  it 'keeps a serial chain acyclic when a concatenation feeds independent input lanes' do
    source = <<~SV
      module Pass(input d, output q);
        assign q = !d;
      endmodule
      module Counter(input a, b, output [1:0] y);
        wire [0:1] chain;
        assign chain = {a, y[1]};
        Pass first(.d(chain[0]), .q(y[1]));
        Pass second(.d(chain[1] ^ b), .q(y[0]));
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to eq([])
      component = CIRCT::Raise.to_components(report, top: 'Counter', strict: true).components.fetch('Counter')
      compare_width(component, source, nil, [{ a: 1, b: 1 }, { y: 2 }],
                    [0, 1].product([0, 1]), ruby_parameters: {}, clocks: [])
    end
  end

  it 'does not pair a generate block with events outside the procedure span' do
    core = RHDL::Codegen::CIRCT::NativeCore
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'source.sv')
      File.write(path, <<~SV)
        module Counter(input clk, d, output reg q);
          generate if (1) begin: gated
            always @(posedge clk) q <= d;
          end endgenerate
        endmodule
      SV
      facts = core.request('import.verilog_facts', path: path, top: 'Counter')
      expect(core.request('raise.verilog', facts).dig('modules', 'Counter', 'sequential', 0, 'clock')).to eq('clk')
      process = facts.fetch('moore').fetch('Counter').fetch('processes').first
      event = process.fetch('events').first
      [[File.join(dir, 'different.svh'), 3, 22], [path, 3, 1], [path, 4, 22]].each do |file, line, column|
        event['origins'] = [{ 'file' => file, 'line' => line, 'column' => column }]
        expect { core.request('raise.verilog', facts) }.to raise_error(ArgumentError, /source.sv:3:5:.*Moore process/)
      end
    end
  end

  it 'requires the two source readers to agree on the file owning each clocked process' do
    core = RHDL::Codegen::CIRCT::NativeCore
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'source.sv')
      File.write(path, "module Counter(input clk, d, output reg q);\n  always @(posedge clk) q <= d;\nendmodule")
      facts = core.request('import.verilog_facts', path: path, top: 'Counter')
      expect(core.request('raise.verilog', facts).dig('modules', 'Counter', 'sequential', 0, 'clock')).to eq('clk')

      # A second include can have exactly the same line and column.
      origins = facts.fetch('moore').fetch('Counter').fetch('processes').first.fetch('origins')
      origins.each { |origin| origin['file'] = File.join(dir, 'different.svh') }
      expect { core.request('raise.verilog', facts) }.to raise_error(ArgumentError, /source.sv:2:3:.*Moore process/)
    end
  end

  def compare_width(component, source, width, pins, rows, ruby_parameters: { WIDTH: width }, **options)
    Dir.mktmpdir do |dir|
      design = component.to_circt_design(top_name: 'Counter', parameters: ruby_parameters, fresh: true)
      expect(design.source_map.values.uniq).to eq([:generated])
      File.write(File.join(dir, 'original.sv'), source)
      File.write(File.join(dir, 'raised.sv'), RHDL::Codegen.verilog(design))
      parameters = width ? { WIDTH: width } : {}
      original = IcarusTrace.sample(dir, 'Counter', ['original.sv'], pins, rows, parameters: parameters, **options)
      raised = IcarusTrace.sample(dir, 'Counter', ['raised.sv'], pins, rows, **options)
      raised.each_index do |i|
        row = rows[options[:both_phases] ? i / 2 : i]
        expect(raised[i]).to eq(original[i]), "WIDTH=#{width}, #{row} produced #{raised[i]}, expected #{original[i]}"
      end
      raised
    end
  end

  def compare_combinational(component, source, width, pins, rows, ruby_parameters: { WIDTH: width })
    expected = compare_width(component, source, width, pins, rows, ruby_parameters: ruby_parameters, clocks: [])
    dut = RubyReference.build(component, **ruby_parameters)
    rows.each_with_index do |row, i|
      pins.first.keys.zip(row) { |name, value| dut.set_input(name, value) }
      dut.propagate
      bits = pins.last.map { |name, size| dut.get_output(name).to_s(2).rjust(size, '0') }.join
      expect(bits).to eq(expected[i]), "Ruby WIDTH=#{width}, #{row} produced #{bits}, expected #{expected[i]}"
    end
  end

  it 'resizes standalone pre/post increments and decrements with their target word' do
    source = <<~SV
      module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a,
        output logic [WIDTH-1:0] pre_inc, post_inc, pre_dec, post_dec);
        always_comb begin
          logic [WIDTH-1:0] word;
          word = a; ++word; pre_inc = word;
          post_inc = a; post_inc++;
          pre_dec = a;  --pre_dec;
          post_dec = a; post_dec--;
        end
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [1, 4, 8, 65].each do |width|
        outputs = %i[pre_inc post_inc pre_dec post_dec].to_h { |name| [name, width] }
        mask = (1 << width) - 1
        rows = [0, 1, 15 & mask, 1 << (width - 1), mask].uniq.map { |a| [a] }
        compare_combinational(component, source, width, [{ a: width }, outputs], rows)
      end
    end
  end

  it 'keeps case comparisons fixed when a selector or item changes the comparison width' do
    [['a', "'1"], ["'1", 'a'], ["WIDTH'(b)", "'1"]].each do |selector, item|
      source = <<~SV
        module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a, input [7:0] b, output logic y);
          always_comb case (#{selector})
            #{item}: y = 1;
            default: y = 0;
          endcase
        endmodule
      SV
      with_source(source, parameters: { WIDTH: 8 }) do |report|
        expect(report.diagnostics.map(&:message)).to be_empty
        meta = report.metadata.dig('modules', 'Counter')
        expect(meta).to include('configuration' => 'fixed', 'parameters' => { 'WIDTH' => 8 })
        expect(meta.fetch('fixed_reason')).to include('code' => 'case_width', 'source' => 'source.sv')
        component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
        rows = [[0x0f, 0xff], [0xff, 0x0f], [0xff, 0xff], [0, 0]]
        compare_combinational(component, source, 8, [{ a: 8, b: 8 }, { y: 1 }], rows, ruby_parameters: {})
      end
    end
  end

  it 'resizes block-local temporary words including their automatic initializers' do
    source = <<~SV
      module automatic Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a, output logic [WIDTH-1:0] y);
        always_comb begin
          logic [WIDTH-1:0] mask = '1;
          logic [WIDTH-1:0] word;
          word = a ^ mask;
          word++;
          y = word;
        end
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [2, 8, 65].each do |width|
        rows = [[0], [1], [(1 << width) - 1]]
        compare_combinational(component, source, width, [{ a: width }, { y: width }], rows)
      end
    end
  end

  it 'rejects implicit and explicit static block initializers that would reset on every edge' do
    ['', 'static '].each do |lifetime|
      with_source(<<~SV) do |report|
        module Counter #(parameter WIDTH=4)(input clk, output logic [WIDTH-1:0] y);
          always @(posedge clk) begin
            #{lifetime}logic [WIDTH-1:0] word = '0;
            word++;
            y <= word;
          end
        endmodule
      SV
        expect(report.sources).to be_empty
        expect(report.diagnostics.map(&:message).join).to match(/source.sv:3:.*static.*module scope/i)
      end
    end
  end

  it 'keeps a derived block-local temporary width fixed at the selected elaboration' do
    source = <<~SV
      module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a, output logic [WIDTH-1:0] y);
        always_comb begin
          logic [WIDTH:0] word;
          word = a + 1'b1;
          y = word >> 1;
        end
      endmodule
    SV
    with_source(source, parameters: { WIDTH: 8 }) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      meta = report.metadata.dig('modules', 'Counter')
      expect(meta).to include('configuration' => 'fixed', 'parameters' => { 'WIDTH' => 8 })
      expect(meta.fetch('fixed_reason')).to include('code' => 'derived_dimension', 'line' => 3)
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      compare_combinational(component, source, 8, [{ a: 8 }, { y: 8 }], [[0], [15], [255]], ruby_parameters: {})
    end
  end

  it 'sizes arithmetic inside a size cast and re-elaborates parameter casts at each width' do
    source = <<~SV
      module Counter #(parameter WIDTH=4)(
        input signed [WIDTH-1:0] a, input signed [3:0] b, input [WIDTH-1:0] u,
        output [15:0] doubled, copied, narrowed, mixed, shifted, negative, positive, filled, widened
      );
        assign doubled = 8'(a + a);
        assign copied = WIDTH'(u);
        assign narrowed = WIDTH'(b);
        assign mixed = WIDTH'(a + b);
        assign shifted = WIDTH'(b >>> 1);
        assign negative = signed'(WIDTH'(u));
        assign positive = WIDTH'($unsigned(b));
        assign filled = WIDTH'('1);
        assign widened = 8'(unsigned'(a));
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [2, 4, 6, 11].each do |width|
        high = 1 << (width - 1)
        rows = [0, 1, high - 1, high, high * 2 - 1].uniq.product([0, 1, 3, 8, 15]).map { |a, b| [a, b, a] }
        outputs = %i[doubled copied narrowed mixed shifted negative positive filled widened].to_h { |name| [name, 16] }
        compare_combinational(component, source, width, [{ a: width, b: 4, u: width }, outputs], rows)
      end
    end
  end

  ["types::WIDTH'(a)", "(WIDTH+1)'(a)", "WIDTH'(8'(a+a))"].each do |expression|
    it "keeps an unresolved or folded size cast fixed for #{expression}" do
      with_source(<<~SV) do |report|
        package types;
          parameter WIDTH = 4;
        endpackage
        module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a, output [15:0] y);
          assign y = #{expression};
        endmodule
      SV
        expect(report.diagnostics.map(&:message)).to be_empty
        expect(report.metadata.dig('modules', 'Counter', 'fixed_reason')).to include(
          'code' => 'derived_cast_width', 'line' => 5
        )
      end
    end
  end

  it 'keeps narrow and packed parameter declarations fixed when an override would truncate' do
    with_source(<<~SV) do |report|
      typedef logic signed [2:0] tiny_t;
      module Packed #(parameter [2:0] WIDTH=3)(input [WIDTH-1:0] a, output [WIDTH-1:0] y);
        assign y = ~a;
      endmodule
      module Alias #(parameter tiny_t WIDTH=3)(input [WIDTH-1:0] a, output [WIDTH-1:0] y);
        assign y = ~a;
      endmodule
      module Narrow #(parameter byte WIDTH=3)(input [WIDTH-1:0] a, output [WIDTH-1:0] y);
        assign y = ~a;
      endmodule
      module Counter(input a, output p, t, n);
        Packed #(9) p0(a,p);
        Alias #(9) t0(a,t);
        Narrow #(257) n0(a,n);
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      %w[Packed Alias Narrow].each do |name|
        meta = report.metadata.fetch('modules').values.find { |m| m['definition'] == name }
        expect(meta).to include('configuration' => 'fixed', 'parameters' => { 'WIDTH' => 1 })
        expect(meta.fetch('fixed_reason')).to include('code' => 'typed_parameter')
      end
    end
  end

  it 'preserves signed and unsigned integer width parameters for ordinary positive widths' do
    with_source(<<~SV) do |report|
      module Counter #(parameter int signed N=4, parameter int unsigned M=4,
                       parameter integer signed R=4, parameter integer unsigned S=4)
        (input [N-1:0] a, input [M-1:0] b, output [R-1:0] y, output [S-1:0] z);
        assign y = a;
        assign z = b;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      dut = component.new(nil, N: 5, M: 67, R: 5, S: 67)
      dut.set_input(:a, 31)
      dut.set_input(:b, 1 << 66)
      dut.propagate
      expect([dut.get_output(:y), dut.get_output(:z)]).to eq([31, 1 << 66])
    end
  end

  it 'follows local typedef chains for parameterized wires and variables when the width changes' do
    source = <<~SV
      module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a, output [WIDTH-1:0] y);
        typedef logic [WIDTH-1:0] word_t;
        typedef word_t value_t;
        wire word_t net;
        value_t tmp;
        assign net = a;
        assign tmp = net;
        assign y = tmp;
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [8, 2, 4, 65].each do |width|
        high = 1 << (width - 1)
        rows = [0, 1, high, high | 1, 0xa5 % (high * 2), high * 2 - 1].uniq.product
        compare_combinational(component, source, width, [{ a: width }, { y: width }], rows)
      end
    end
  end

  it 'keeps a type reference fixed when a local alias hides a parameter-dependent width' do
    with_source(<<~SV) do |report|
      module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a, output [WIDTH-1:0] y);
        typedef type(a) word_t;
        word_t tmp;
        assign tmp = ~a;
        assign y = tmp;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'fixed_reason')).to include(
        'code' => 'named_type', 'line' => 3
      )
    end
  end

  it 'does not bind a package typedef to an unrelated module width parameter' do
    with_source(<<~SV) do |report|
      package types;
        parameter WIDTH = 4;
        typedef logic [WIDTH-1:0] word_t;
      endpackage
      module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a, output [WIDTH-1:0] y);
        types::word_t tmp;
        assign tmp = a;
        assign y = tmp;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'fixed_reason')).to include(
        'code' => 'named_type', 'line' => 6
      )
    end
  end

  it 'keeps a package constant distinct from a parameter with the same name' do
    source = <<~SV
      package types;
        parameter WIDTH = 4;
      endpackage
      module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a, output [WIDTH-1:0] y);
        assign y = a + types::WIDTH;
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [2, 8].each do |width|
        compare_combinational(component, source, width, [{ a: width }, { y: width }], [[0], [1], [3]])
      end
    end
  end

  it 'does not reuse a module parameter for a package replication count' do
    with_source(<<~SV) do |report|
      package types;
        parameter WIDTH = 4;
      endpackage
      module Counter #(parameter WIDTH=4)(input b, output [WIDTH-1:0] y);
        assign y = {types::WIDTH{b}};
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'fixed_reason')).to include(
        'code' => 'replication', 'line' => 5
      )
    end
  end

  it 'marks a typedef with additional packed dimensions as fixed' do
    with_source(<<~SV) do |report|
      module Counter #(parameter WIDTH=4)(input [WIDTH-1:0] a, output [WIDTH-1:0] y);
        typedef logic [WIDTH-1:0] word_t;
        word_t [0:0] tmp;
        assign tmp = a;
        assign y = tmp;
      endmodule
    SV
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'fixed_reason')).to include(
        'code' => 'named_type', 'line' => 3
      )
    end
  end

  it 'propagates wider operand widths through enclosing binary and conditional operations' do
    source = <<~SV
      module Counter #(parameter WIDTH=4)(
        input signed [WIDTH-1:0] a, input [3:0] v, input sel,
        output [WIDTH-1:0] masked, sum, chosen, numerator, nested,
        output [WIDTH-1:0] amount, output result, same_parity, output [3:0] shifted
      );
        assign masked = ((~a) >>> 1) & v;
        assign sum = ((~a) >> 1) + v;
        assign chosen = sel ? ((~a) >>> 1) : v;
        assign numerator = (~a / 2'b10) | v;
        assign nested = sel ? (((~a) >> 1) ^ a) : v;
        assign amount = ((~a) >> 1) << v;
        assign result = |(sel ? ((~a) >>> 1) : v);
        assign same_parity = ~^(sel ? a : v);
        assign shifted = v >> (sel ? v : a);
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      # A single Ruby local sizes all expressions sharing this maximum.
      expect(report.sources.fetch('Counter').scan('[param(:WIDTH), 4].max').size).to eq(1)
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [2, 4, 7, 65].each do |width|
        high = 1 << (width - 1)
        rows = [0, 1, high - 1, high, high * 2 - 1].uniq.product([0, 1, 3, 8, 15], [0, 1])
        outputs = %i[masked sum chosen numerator nested amount].to_h { |name| [name, width] }
        outputs.merge!(result: 1, same_parity: 1, shifted: 4)
        compare_combinational(component, source, width, [{ a: width, v: 4, sel: 1 }, outputs], rows)
      end
    end
  end

  it 'sizes signed and unsigned operands before unary arithmetic when the destination width changes' do
    source = <<~SV
      module Counter #(parameter WIDTH=4) (
        input signed [3:0] a, input [3:0] u, input sel,
        output [WIDTH-1:0] copied, positive, negative, inverted, chosen, mixed, wide_shift,
        output signed [WIDTH-1:0] signed_negative, signed_inverted
      );
        assign copied = a;
        assign positive = +a;
        assign negative = -a;
        assign inverted = ~u;
        assign chosen = sel ? ~u : ~a;
        assign mixed = ~a + u;
        assign wide_shift = (-a) >>> 1;
        assign signed_negative = -a;
        assign signed_inverted = ~a;
      endmodule
    SV
    with_source(source) do |report|
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      rows = [0, 1, 7, 8, 15].product([0, 1, 8, 15], [0, 1])
      [2, 4, 9, 65].each do |width|
        outputs = %i[copied positive negative inverted chosen mixed wide_shift signed_negative signed_inverted]
        pins = [{ a: 4, u: 4, sel: 1 }, outputs.to_h { |output| [output, width] }]
        compare_combinational(component, source, width, pins, rows)
      end
    end
  end

  it 'keeps a full unsigned shift count on narrow arithmetic right shifts' do
    source = <<~SV
      module Counter #(parameter WIDTH=4) (
        input signed [WIDTH-1:0] a, input [7:0] amount,
        output [WIDTH-1:0] arith, logical, output nonzero
      );
        assign arith = a >>> amount;
        assign logical = a >> amount;
        assign nonzero = (a + a) >>> amount ? 1 : 0;
      endmodule
    SV
    with_source(source) do |report|
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [2, 3, 9].each do |width|
        pins = [{ a: width, amount: 8 }, { arith: width, logical: width, nonzero: 1 }]
        rows = [0, 1, (1 << (width - 1)), (1 << width) - 2].product([0, 1, width, 8, 16, 255])
        compare_combinational(component, source, width, pins, rows)
      end
    end
  end

  it 'keeps reduction results one bit when they feed a wider expression' do
    source = <<~SV
      module Counter #(parameter WIDTH=4) (
        input [WIDTH-1:0] a, output [7:0] any_bit, all_bits, parity, none, even
      );
        assign any_bit = |a;
        assign all_bits = &a;
        assign parity = ^a;
        assign none = ~(|a);
        assign even = ~^a;
      endmodule
    SV
    with_source(source) do |report|
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [3, 8, 35].each do |width|
        pins = [{ a: width }, { any_bit: 8, all_bits: 8, parity: 8, none: 8, even: 8 }]
        compare_combinational(component, source, width, pins, [[0], [1], [3], [(1 << width) - 1]])
      end
    end
  end

  it 'casts the self-determined operand before signed or unsigned extension' do
    source = <<~SV
      module Counter #(parameter WIDTH=4) (
        input signed [WIDTH-1:0] a, input [WIDTH-1:0] u,
        output [7:0] zero_extended, sign_extended, wrapped, shifted, output negative
      );
        assign zero_extended = $unsigned(a);
        assign sign_extended = $signed(u);
        assign wrapped = $signed(u + u);
        assign shifted = $signed(u) >>> 1;
        assign negative = $signed(u) < 0;
      endmodule
    SV
    with_source(source) do |report|
      expect(report).to be_success, report.diagnostics.map(&:message).join("\n")
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [3, 4, 8, 11].each do |width|
        values = [0, 1, (1 << (width - 1)), (1 << width) - 1]
        pins = [{ a: width, u: width }, { zero_extended: 8, sign_extended: 8, wrapped: 8, shifted: 8, negative: 1 }]
        compare_combinational(component, source, width, pins, values.product(values))
      end
    end
  end

  it 'recomputes the width of a unary expression inside a fixed assignment or reduction' do
    source = <<~SV
      module Counter #(parameter WIDTH=4) (
        input signed [WIDTH-1:0] a, input [WIDTH-1:0] u,
        output [3:0] fixed_inv, fixed_neg, fixed_copy, output [7:0] widened, output inv_parity, add_parity
      );
        assign fixed_inv = ~u;
        assign fixed_neg = -a;
        assign fixed_copy = a;
        assign widened = a;
        assign inv_parity = ^(~u);
        assign add_parity = ^(u + 1'b1);
      endmodule
    SV
    with_source(source) do |report|
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [2, 4, 9, 35].each do |width|
        mask = (1 << width) - 1
        rows = [0, 1, mask >> 1, mask, mask - 1].product([0, 1, mask >> 1, mask])
        pins = [{ a: width, u: width }, { fixed_inv: 4, fixed_neg: 4, fixed_copy: 4, widened: 8,
                                        inv_parity: 1, add_parity: 1 }]
        compare_combinational(component, source, width, pins, rows)
      end
    end
  end

  it 'recomputes literal and expression widths when a word grows beyond 32 bits' do
    source = <<~SV
      module Counter #(parameter WIDTH=5) (
        input [WIDTH-1:0] a, b, output zero, ones, below, eq, output [WIDTH-1:0] sum, sub, shifted
      );
        assign zero = a == 0;
        assign ones = a == '1;
        assign below = a < 17;
        assign eq = a == b;
        assign sum = a + 1;
        assign sub = a - b;
        assign shifted = (a + 1) >> 2;
      endmodule
    SV
    with_source(source) do |report|
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, top: 'Counter').components.fetch('Counter')
      [3, 5, 37, 65].each do |width|
        mask = (1 << width) - 1
        rows = [0, 1, 16, 17, 31, 1 << 32, mask - 1, mask].product([0, 1, mask]).map do |row|
          row.map { |word| word & mask }
        end
        pins = [{ a: width, b: width }, { zero: 1, ones: 1, below: 1, eq: 1, sum: width, sub: width, shifted: width }]
        compare_width(component, source, width, pins, rows, clocks: [])
      end
    end
  end

  it 'protects implicit Ruby block arguments and method hooks on imported pins' do
    with_source('module Counter(input it, singleton_method_added, output y); assign y = it ^ singleton_method_added; endmodule') do |report|
      expect(report.sources.fetch('Counter')).to include('input :sv_it', 'input :sv_singleton_method_added')
      device = CIRCT::Raise.to_components(report, top: 'Counter').components.fetch('Counter').new
      device.set_input(:sv_singleton_method_added, 1)
      device.set_input(:sv_it, 0)
      expect(device.get_output(:y)).to eq(1)
    end
  end

  it 'finds an asynchronous reset before the clock and resizes all-ones resets with the register' do
    source = <<~SV
      module Counter #(parameter WIDTH=4) (
        input logic clk, reset_n, input logic [WIDTH-1:0] d, output logic [WIDTH-1:0] q, p
      );
        always_ff @(negedge reset_n or posedge clk)
          if (!reset_n) q <= '1;
          else q <= d;
        always_ff @(negedge reset_n or posedge clk)
          p <= !reset_n ? '0 : d;
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('reusable')
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [2, 4, 39].each do |width|
        pins = [{ reset_n: 1, d: width }, { q: width, p: width }]
        rows = [[0, 1], [1, 3], [1, 2], [0, 2], [1, 1]]
        raised = compare_width(component, source, width, pins, rows, both_phases: true)
        expect(raised.first).to eq('1' * width + '0' * width)
      end
    end
  end

  it 'preserves the initial value of a variable output and a separate initial block at any width' do
    source = <<~SV
      module Counter #(parameter WIDTH=4) (
        input logic clk, input logic [WIDTH-1:0] d, output logic [WIDTH-1:0] q = '1, r
      );
        initial r = '1;
        always @(posedge clk) begin q <= d; r <= q; end
      endmodule
    SV
    with_source(source) do |report|
      expect(report.diagnostics.map(&:message)).to be_empty
      expect(report.metadata.dig('modules', 'Counter', 'startup_unknown')).to eq([])
      component = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      [2, 4, 39].each do |width|
        child = component.new(nil, WIDTH: width)
        expect(child.get_output(:q)).to eq((1 << width) - 1)
        expect(child.get_output(:r)).to eq((1 << width) - 1)
        child.set_input(:clk, 0)
        child.set_input(:d, 1)
        child.propagate
        child.set_input(:clk, 1)
        child.propagate
        expect(child.get_output(:q)).to eq(1)
        expect(child.get_output(:r)).to eq((1 << width) - 1)
        pins = [{ d: width }, { q: width, r: width }]
        compare_width(component, source, width, pins, [[1], [3], [0]], both_phases: true)
      end
    end
  end

  it 'diagnoses four-state tests instead of replacing unknowns with zero' do
    with_source("module Counter(input logic d, output logic y); assign y = (d === 1'bx); endmodule") do |report|
      expect(report).not_to be_success
      expect(report.diagnostics.first.message).to match(/four.state|X.Z/i)
      expect(report.sources).to be_empty
    end
  end
end
