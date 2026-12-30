# frozen_string_literal: true

require 'spec_helper'
require 'circt/core'
require 'circt/sim/arcilator'

RSpec.describe 'Arcilator hierarchical models' do
  it 'executes each public child and clocks its state without flattening the user design', timeout: 60 do
    design = CIRCT.compile(<<~FIR, frontend: :firrtl, top: 'Top')
      FIRRTL version 5.1.0
      circuit Top :
        public module Delay :
          input clock : Clock
          input d : UInt<8>
          output q : UInt<8>
          reg r : UInt<8>, clock
          connect r, d
          connect q, r
        public module Top :
          input clock : Clock
          input d : UInt<8>
          output q : UInt<8>
          inst first of Delay
          inst second of Delay
          connect first.clock, clock
          connect first.d, d
          connect second.clock, clock
          connect second.d, first.q
          connect q, second.q
    FIR
    expect(design.hierarchy.keys).to contain_exactly('Top', 'Delay')
    CIRCT::Session.open(design, backend: :arcilator) do |sim|
      sim.poke(:d, 13).step(:clock)
      sim.poke(:d, 42).step(:clock).expect(:q, 13)
      sim.poke(:d, 1).step(:clock).expect(:q, 42)
    end
    expect(design.mlir.scan('hw.instance').size).to eq(2)
  end
end
