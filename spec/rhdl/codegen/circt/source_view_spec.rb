# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/codegen/circt/host'

RSpec.describe RHDL::Codegen::CIRCT::Host, 'source inspection' do
  def translate(text, tool, *args)
    bin = RHDL::Codegen::CIRCT::Verifier.require_tool!(tool)
    result, error, status = Open3.capture3(bin, *args, stdin_data: text, binmode: true)
    raise error unless status.success?

    result
  end

  let(:firrtl) do
    source = <<~FIR
      FIRRTL version 5.1.0
      circuit Top :
        public module Top :
          input clk : Clock
          input addr : UInt<2>
          output y : { flip valid : UInt<1>, bits: SInt<81>[2] }
          cmem words : SInt<81>[4]
          read mport r = words[addr], clk
          when y.valid :
            connect y.bits[0], r @[Demo.scala 23:7]
          else :
            connect y.bits[0], SInt<81>(-1208925819614629174706175)
          connect y.bits[1], SInt<81>(23)
    FIR
    translate(source, 'firtool', '--format=fir', '--parse-only', '--mlir-print-debuginfo')
  end

  let(:moore) do
    source = <<~SV
      module unit #(parameter N=4)(input logic [N-1:0] a, output logic [N-1:0] y);
        assign y = a + 1;
      endmodule
      module top(input logic clk, input logic rst, input logic [7:0] a, output logic [7:0] y);
        logic [7:0] w;
        unit #(.N(8)) u (.a(a), .y(w));
        always_ff @(posedge clk or negedge rst)
          if (!rst) y <= 0; else y <= w;
      endmodule
    SV
    translate(source, 'circt-verilog', '--format=sv', '--ir-moore', '--mlir-print-debuginfo', '--top=top', '-')
  end

  it 'keeps CHIRRTL, typed aggregate arguments, signed constants, regions and source info before lowering' do
    root = described_class.inspect_source(firrtl)
    ops = described_class.source_operations(root).to_a
    expect(root[:name]).to eq('builtin.module')
    expect(ops.map { |op| op[:name] }).to include('chirrtl.combmem', 'firrtl.when')
    mod = ops.find { |op| op[:name] == 'firrtl.module' }
    expect(mod[:attributes]['portDirections']).to eq([0, 0, 1])
    expect(mod[:ports].map { |port| port.values_at(:name, :direction, :width) })
      .to eq([['clk', 'in', 1], ['addr', 'in', 2], ['y', 'out', 163]])
    args = mod[:regions][0][:blocks][0][:arguments]
    expect(args[2][:type_info]).to eq(mod[:ports][2][:type_info])
    valid, bits = args[2].fetch(:type_info).fetch(:fields)
    expect(valid).to include(name: 'valid', flip: true)
    expect(bits).to include(name: 'bits', flip: false)
    expect(bits[:type_info]).to include(kind: :vector, count: 2)
    expect(bits[:type_info][:element]).to include(kind: :sint, width: 81)
    expect(ops.find { |op| op[:name] == 'firrtl.subfield' }[:operands]).to eq([args[2][:id]])
    expect(ops.filter_map { |op| op[:attributes]['value'] }).to include(23, -1208925819614629174706175)
    conditional = ops.find { |op| op[:name] == 'firrtl.when' }
    expect(conditional[:regions].size).to eq(2)
    expect(conditional[:regions][0][:blocks][0][:operations].last[:origins])
      .to include(hash_including(file: 'Demo.scala', line: 23))
    expect(described_class.inspect_source_modules(firrtl)).to eq(described_class.source_modules(root))
  end

  it 'recovers Moore block identities, event regions, control flow and source origins from bytecode' do
    bytes = translate(moore, 'circt-opt', '--emit-bytecode')
    root = described_class.inspect_source(bytes)
    procedure = described_class.source_operations(root).find { |op| op[:name] == 'moore.procedure' }
    blocks = procedure[:regions].first.fetch(:blocks)
    branch = blocks.first[:operations].last
    expect(branch[:name]).to eq('cf.cond_br')
    expect(branch[:successors]).to eq(blocks[1..2].map { |b| b[:id] })
    expect(branch[:attributes]['operandSegmentSizes']).to eq([1, 0, 0])
    definitions = described_class.source_modules(root)
    top = definitions.fetch('top')
    expect(top[:ports].last).to include(name: 'y', direction: 'out', width: 8)
    expect(top[:instances].first).to include(name: 'u', module: 'unit')
    process = top[:processes].fetch(0)
    expect(process[:kind]).to eq('always_ff')
    expect(process[:events].map { |event| event[:edge] }).to eq(%w[posedge negedge])
    expect(process[:writes].map { |write| write[:kind] }).to eq(%w[nonblocking_assign nonblocking_assign])
    expect(process[:writes].first[:origins].first[:line]).to eq(8)
    expect(described_class.inspect_source_modules(bytes)).to eq(definitions)
  end

  it 'preserves forward references and widths for Moore bidirectional ports and packed arrays' do
    sv = <<~SV
      module Pins(inout wire [8:0] bus, input logic [1:0][7:0] lanes, output logic [7:0] y);
        assign y = lanes[1];
      endmodule
    SV
    source = translate(sv, 'circt-verilog', '--format=sv', '--ir-moore', '-')
    root = described_class.inspect_source(source)
    ops = described_class.source_operations(root).to_a
    mod = ops.find { |op| op[:name] == 'moore.module' }
    expect(mod[:ports].map { |port| port.values_at(:name, :direction, :width) })
      .to eq([['bus', 'inout', 9], ['lanes', 'in', 16], ['y', 'out', 8]])
    assigned = ops.find { |op| op[:name] == 'moore.assigned_variable' }
    read = ops.find { |op| op[:name] == 'moore.read' }
    expect(assigned[:operands]).to eq([read[:results].first[:id]])
    expect(described_class.inspect_source_modules(source)).to eq(described_class.source_modules(root))
  end

  it 'distinguishes unresolved FIRRTL widths from valid zero-width fields' do
    source = translate(<<~FIR, 'firtool', '--format=fir', '--parse-only')
      FIRRTL version 5.1.0
      circuit Empty :
        public module Empty :
          input a : UInt<0>
          wire b : UInt
          connect b, a
    FIR
    root = described_class.inspect_source(source)
    wire = described_class.source_operations(root).find { |item| item[:name] == 'firrtl.wire' }
    expect(described_class.source_modules(root).fetch('Empty')[:ports].first[:width]).to eq(0)
    expect(wire[:results].first[:width]).to be_nil
  end

  it 'verifies source input before walking it' do
    expect { described_class.inspect_source('not MLIR') }.to raise_error(ArgumentError, /inspect-source failed/)
  end
end
