# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/codegen'

RSpec.describe 'SPARC64 bw_u1_buf_30x', timeout: 480 do
  include Sparc64UnitSupport::RuntimeImportRequirements

  it 'drives z from a on the compiler backend' do
    with_compiled_component('bw_u1_buf_30x') do |sim|
      [0, 1].each do |a|
        sim.poke('a', a)
        sim.evaluate
        expect(sim.peek('z')).to eq(a)
      end
    end
  end
end
