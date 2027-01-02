# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/codegen'

RSpec.describe 'IR compiler runtime tick lowering' do
  def runtime_tick
    Class.new(CIRCT::SequentialComponent) do
      input :clk
      input :rst_n
      input :enable
      output :state_o, width: 32
      wire :rst_local
      wire :fire
      wire :next_state, width: 32

      behavior do
        rst_local <= rst_n
        fire <= rst_local & enable
        next_state <= mux(~rst_local, lit(0xFFF0, width: 32), mux(fire, state_o.add_wrap(1), state_o))
      end

      sequential(clock: :clk) { state_o <= next_state }
    end.to_circt_design(top_name: 'compiler_runtime_tick')
  end

  def create_sim
    skip 'IR compiler backend unavailable' unless RHDL::Sim::Native::IR::COMPILER_AVAILABLE

    runtime_json = RHDL::Sim::Native::IR.sim_json(runtime_tick, backend: :compiler)
    RHDL::Sim::Native::IR::Simulator.new(runtime_json, backend: :compiler)
  end

  it 'keeps nested sequential next-state expressions correct on the compiler backend' do
    sim = create_sim
    sim.reset

    sim.poke('enable', 0)
    sim.poke('clk', 0)
    sim.poke('rst_n', 0)
    sim.evaluate
    sim.poke('clk', 1)
    sim.tick

    expect(sim.peek('state_o')).to eq(0xFFF0)

    sim.poke('clk', 0)
    sim.poke('rst_n', 1)
    sim.poke('enable', 0)
    sim.evaluate
    sim.poke('clk', 1)
    sim.tick

    expect(sim.peek('state_o')).to eq(0xFFF0)

    sim.poke('clk', 0)
    sim.poke('rst_n', 1)
    sim.poke('enable', 1)
    sim.evaluate
    sim.poke('clk', 1)
    sim.tick

    expect(sim.peek('state_o')).to eq(0xFFF1)
  end
end
