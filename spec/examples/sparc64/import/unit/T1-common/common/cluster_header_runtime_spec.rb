# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/codegen'

RSpec.describe 'SPARC64 cluster_header', timeout: 480 do
  include Sparc64UnitSupport::RuntimeImportRequirements

  it 'captures reset/debug inputs on the falling edge of rclk in the FPGA reference' do
    expect(RHDL::Sim::Native::IR).not_to receive(:sim_json)
    with_compiled_component('cluster_header') do |sim|
      {
        'cluster_cken' => 1,
        'arst_l' => 1,
        'adbginit_l' => 1,
        'se' => 0,
        'si' => 0
      }.each { |name, value| sim.poke(name, value) }

      # Neither output has an initial value. Establish a known, asymmetric
      # pair on a falling clock edge before checking that rising edges hold.
      sim.poke('gclk', 1)
      sim.poke('grst_l', 1)
      sim.poke('gdbginit_l', 0)
      sim.evaluate
      sim.poke('gclk', 0)
      sim.tick

      expect(sim.peek('rclk')).to eq(0)
      expect(sim.peek('cluster_grst_l')).to eq(1)
      expect(sim.peek('dbginit_l')).to eq(0)
      expect(sim.peek('so')).to eq(0)

      sim.poke('grst_l', 0)
      sim.poke('gdbginit_l', 1)
      sim.poke('gclk', 1)
      sim.tick

      expect(sim.peek('cluster_grst_l')).to eq(1)
      expect(sim.peek('dbginit_l')).to eq(0)
      expect(sim.peek('rclk')).to eq(1)

      sim.poke('gclk', 0)
      sim.tick

      expect(sim.peek('cluster_grst_l')).to eq(0)
      expect(sim.peek('dbginit_l')).to eq(1)
      expect(sim.peek('rclk')).to eq(0)
    end
  end
end
