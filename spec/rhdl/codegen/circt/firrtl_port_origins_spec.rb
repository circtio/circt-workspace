# frozen_string_literal: true

require 'spec_helper'
require 'circt'

RSpec.describe 'FIRRTL port source locations' do
  def compile_ports
    firrtl = <<~FIR
      FIRRTL version 7.0.0
      circuit Bridge:
        public module Bridge:
          input request: { data: UInt<4>, flip ready: UInt<1> }
          output response: { data: UInt<4>[2], flip ready: UInt<1> }
          input enable: UInt<1>
          output valid: UInt<1> @[bridge.rb 14:3]
          connect response.data[0], request.data @[bridge.rb 11:3]
          connect response.data[1], not(request.data) @[bridge.rb 12:3]
          connect request.ready, response.ready @[bridge.rb 13:3]
          connect valid, enable @[bridge.rb 14:3]
    FIR
    CIRCT.compile(firrtl, frontend: :firrtl)
  end

  it 'preserves flipped bundle and vector leaf drivers after scalarization and bytecode replay' do
    design = compile_ports
    [design, CIRCT::Design.from_mlir(design.bytecode)].each do |model|
      %w[response_data_0 response_data_1 request_ready].each_with_index do |pin, i|
        spans = model.debug_map.resolve(pin).select { |s| s.file == 'bridge.rb' }
        expect(spans.map(&:line)).to eq([11 + i]), pin
      end
    end
  end

  it 'keeps whole-vector assignments on every leaf without relabeling similarly named pins' do
    design = CIRCT.compile(<<~FIR, frontend: :firrtl)
      FIRRTL version 7.0.0
      circuit Lanes:
        public module Lanes:
          input data: UInt<3>[2]
          output out: UInt<3>[2]
          output out_more: UInt<3> @[bulk.rb 9:2]
          connect out, data @[bulk.rb 7:2]
          connect out_more, not(data[0]) @[bulk.rb 9:2]
    FIR
    expect(design.debug_map.resolve('out_0').map(&:line)).to eq([7])
    expect(design.debug_map.resolve('out_1').map(&:line)).to eq([7])
    expect(design.debug_map.resolve('out_more').map(&:line)).to eq([9])
  end

  it 'records a passthrough output even when its input has no producing operation' do
    design = compile_ports
    expect(design.debug_map.resolve('valid').map(&:line)).to eq([14])
  end
end
