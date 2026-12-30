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

  it 'requires the two source readers to agree on the file owning each clocked process' do
    host = RHDL::Codegen::CIRCT::Host
    allow(host).to receive(:inspect_source_modules).and_wrap_original do |reader, data|
      modules = reader.call(data)
      # A second include can have exactly the same line and column.
      modules.fetch('Counter').fetch(:processes).first[:origins] = [{ file: 'different.svh', line: 2, column: 3 }]
      modules
    end
    with_source("module Counter(input clk, d, output reg q);\n  always @(posedge clk) q <= d;\nendmodule") do |report|
      expect(report).not_to be_success
      expect(report.sources).to be_empty
      expect(report.diagnostics.first.message).to match(/source.sv:2:3:.*Moore process/)
    end
  end

  def compare_width(component, source, width, pins, rows, **options)
    Dir.mktmpdir do |dir|
      design = component.to_circt_design(top_name: 'Counter', parameters: { WIDTH: width }, fresh: true)
      expect(design.source_map.values.uniq).to eq([:generated])
      File.write(File.join(dir, 'original.sv'), source)
      File.write(File.join(dir, 'raised.sv'), RHDL::Codegen.verilog(design))
      original = IcarusTrace.sample(dir, 'Counter', ['original.sv'], pins, rows, parameters: { WIDTH: width }, **options)
      raised = IcarusTrace.sample(dir, 'Counter', ['raised.sv'], pins, rows, **options)
      raised.each_index do |i|
        row = rows[options[:both_phases] ? i / 2 : i]
        expect(raised[i]).to eq(original[i]), "WIDTH=#{width}, #{row} produced #{raised[i]}, expected #{original[i]}"
      end
      raised
    end
  end

  def compare_combinational(component, source, width, pins, rows)
    expected = compare_width(component, source, width, pins, rows, clocks: [])
    dut = component.new(nil, WIDTH: width)
    rows.each_with_index do |row, i|
      pins.first.keys.zip(row) { |name, value| dut.set_input(name, value) }
      dut.propagate
      bits = pins.last.map { |name, size| dut.get_output(name).to_s(2).rjust(size, '0') }.join
      expect(bits).to eq(expected[i]), "Ruby WIDTH=#{width}, #{row} produced #{bits}, expected #{expected[i]}"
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
