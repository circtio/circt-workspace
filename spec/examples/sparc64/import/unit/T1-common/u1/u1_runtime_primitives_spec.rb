# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/codegen'

RSpec.describe 'SPARC64 U1 runtime primitives', timeout: 480 do
  include Sparc64UnitSupport::RuntimeImportRequirements

  {
    'bw_u1_inv_10x' => [%w[a], ->(a) { 1 ^ a }],
    'bw_u1_buf_10x' => [%w[a], ->(a) { a }],
    'bw_u1_minbuf_5x' => [%w[a], ->(a) { a }],
    'bw_u1_nand2_10x' => [%w[a b], ->(a, b) { 1 ^ (a & b) }],
    'bw_u1_nand3_4x' => [%w[a b c], ->(a, b, c) { 1 ^ (a & b & c) }],
    'bw_u1_nor3_8x' => [%w[a b c], ->(a, b, c) { 1 ^ (a | b | c) }],
    'bw_u1_aoi21_4x' => [%w[a b1 b2], ->(a, b1, b2) { 1 ^ (a | (b1 & b2)) }],
    'bw_u1_aoi22_2x' => [%w[a1 a2 b1 b2], ->(a1, a2, b1, b2) { 1 ^ ((a1 & a2) | (b1 & b2)) }],
    'bw_u1_muxi21_2x' => [%w[s d0 d1], ->(s, d0, d1) { 1 ^ (s.zero? ? d0 : d1) }]
  }.each do |name, (pins, truth)|
    it "matches every input combination of #{name} on the compiler backend" do
      with_compiled_component(name) do |sim|
        [0, 1].repeated_permutation(pins.size) do |values|
          pins.zip(values).each { |pin, bit| sim.poke(pin, bit) }
          sim.evaluate
          expect(sim.peek('z')).to eq(truth.call(*values)), "#{name} inputs #{pins.zip(values).to_h.inspect}"
        end
      end
    end
  end

  it 'samples scan data or the selected input on each rising edge' do
    with_compiled_component('bw_u1_soffm2_4x') do |sim|
      [0, 1].repeated_permutation(5) do |se, sd, s, d0, d1|
        sim.poke('ck', 0)
        sim.poke('se', se)
        sim.poke('sd', sd)
        sim.poke('s', s)
        sim.poke('d0', d0)
        sim.poke('d1', d1)
        sim.evaluate
        sim.poke('ck', 1)
        sim.tick
        expected = se.zero? ? [d0, d1].fetch(s) : sd
        expect(sim.peek('q')).to eq(expected)
        expect(sim.peek('so')).to eq(expected)
      end
    end
  end
end
