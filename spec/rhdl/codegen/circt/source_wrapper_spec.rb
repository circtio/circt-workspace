# frozen_string_literal: true

require 'spec_helper'
require 'circt/raise'
require_relative '../../../support/icarus_trace'

RSpec.describe 'Reusable SystemVerilog wrappers', timeout: 60 do
  def import(dir, body, width: nil, leaf: '~d', declaration: 'N=2')
    path = File.join(dir, 'counter.sv')
    File.write(path, <<~SV)
      module Leaf #(parameter #{declaration}) (input [N-1:0] d, output [N-1:0] q);
        assign q = #{leaf};
      endmodule
      module Counter #(parameter WIDTH=4) (input [WIDTH-1:0] x, output [WIDTH-1:0] y);
        #{body}
      endmodule
    SV
    report = CIRCT::Import.from_source(path, top: 'Counter', frontend: :verilog,
                                       parameters: width ? { WIDTH: width } : {})
    expect(report.diagnostics.map(&:message)).to be_empty
    report
  end

  it 'passes an overridden width by name and position without freezing full-width connections' do
    Dir.mktmpdir do |dir|
      report = import(dir, <<~SV, width: 3)
        wire [WIDTH-1:0] intermediate;
        Leaf #(.N(WIDTH)) u(.d(x[WIDTH-1:0]), .q(intermediate[WIDTH-1:0]));
        Leaf #(WIDTH) v(.d(intermediate), .q(y));
      SV
      expect(report.metadata.dig('modules', 'Counter')).to include(
        'configuration' => 'reusable', 'parameters' => { 'WIDTH' => 3 }, 'declared_defaults' => { 'WIDTH' => 4 }
      )
      klass = CIRCT::Raise.to_components(report, strict: true).components.fetch('Counter')
      expect(klass._instance_defs.map { |child| child.fetch(:parameters) }).to eq([{ N: :WIDTH }] * 2)
      expect(klass.new.inputs.fetch(:x).width).to eq(3)
      [1, 5, 67].each do |width|
        pins = [{ x: width }, { y: width }]
        rows = [[0], [(1 << width) - 1], [1 << (width - 1)]]
        values = { WIDTH: width }
        oracle = IcarusTrace.sample(dir, 'Counter', ['counter.sv'], pins, rows, parameters: values, clocks: [])
        design = klass.to_circt_design(top_name: 'Counter', parameters: values, fresh: true)
        expect(design.source_map.values.uniq).to eq([:generated])
        expect(design.top.instances.map { |i| i.parameters.fetch(:N) }).to eq([width, width])
        File.write(File.join(dir, 'fresh.sv'), RHDL::Codegen.verilog(design))
        expect(IcarusTrace.sample(dir, 'Counter', ['fresh.sv'], pins, rows, clocks: [])).to eq(oracle)
        ruby = RubyReference.build(klass, **values)
        rows.each_with_index do |(x), i|
          ruby.set_input(:x, x)
          ruby.propagate
          expect(ruby.get_output(:y)).to eq(oracle[i].to_i(2))
        end
      end
    end
  end

  it 'keeps non-identical bindings fixed even at matching concrete widths' do
    examples = [
      ['Leaf #(4) u(x,y);'],
      ['Leaf #(WIDTH+0) u(x,y);'],
      ["Leaf #(int'(WIDTH)) u(x,y);"],
      ['Leaf #(WIDTH) u(x,y);', { declaration: 'int N=4' }],
      ['Leaf #(WIDTH) u(x,y);', { leaf: "{N{d[0]}}" }],
      ['Leaf #(WIDTH) u(~x,y);'],
      ["Leaf #(WIDTH) u(4'(x),y);"],
      ['wire [3:0] t=x; Leaf #(WIDTH) u(t,y);'],
      ['wire [3:0] t; Leaf #(WIDTH) u(x,t); assign y=t;'],
      ['wire [2:0] t=x; Leaf #(WIDTH) u(t,y);'],
      ['if (WIDTH>1) begin : wide Leaf #(WIDTH) u(x,y); end else assign y=x;'],
      ['wire [WIDTH-1:0] t; Leaf #(WIDTH) u(x,t); Leaf #(4) v(t,y);']
    ]
    Dir.mktmpdir do |dir|
      examples.each do |body, options|
        report = import(dir, body, **(options || {}))
        expect(report.metadata.dig('modules', 'Counter', 'configuration')).to eq('fixed'), body
        expect(report.sources.fetch('Counter')).not_to include('N: :WIDTH')
      end
    end
  end
end
