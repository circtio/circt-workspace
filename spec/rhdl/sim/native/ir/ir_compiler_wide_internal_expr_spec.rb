# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/codegen'

RSpec.describe 'IR compiler wide internal expression lowering' do
  def packed_bus
    Class.new(CIRCT::Component) do
      input :choose
      input :a, width: 64
      input :sel8, width: 8
      input :c, width: 64
      input :we
      input :cab
      input :cyc
      input :stb
      output :adr, width: 64
      output :byte_sel, width: 8
      output :data_o, width: 64
      output :cyc_o
      output :stb_o
      wire :bus_mux, width: 140

      behavior do
        bus0 = cat(a, sel8, c, we, cab, cyc, stb)
        bus1 = cat(c, sel8, a, cab, we, stb, cyc)
        bus_mux <= mux(choose, bus1, bus0)
        adr <= bus_mux[139..76]
        byte_sel <= bus_mux[75..68]
        data_o <= bus_mux[67..4]
        cyc_o <= bus_mux[1]
        stb_o <= bus_mux[0]
      end
    end.to_circt_design(top_name: 'compiler_wide_internal_expr')
  end

  def create_sim
    skip 'IR compiler backend unavailable' unless RHDL::Sim::Native::IR::COMPILER_AVAILABLE

    runtime_json = RHDL::Sim::Native::IR.sim_json(packed_bus, backend: :compiler)
    RHDL::Sim::Native::IR::Simulator.new(runtime_json, backend: :compiler)
  end

  it 'preserves slices above bit 63 when they come from a wide internal packed bus' do
    sim = create_sim
    sim.reset

    sim.poke('a', 0xFEDC_BA98_7654_3210)
    sim.poke('c', 0x0123_4567_89AB_CDEF)
    sim.poke('sel8', 0xA5)
    sim.poke('we', 1)
    sim.poke('cab', 0)
    sim.poke('cyc', 1)
    sim.poke('stb', 0)

    sim.poke('choose', 0)
    sim.evaluate

    aggregate_failures 'choose=0' do
      expect(sim.peek('adr')).to eq(0xFEDC_BA98_7654_3210)
      expect(sim.peek('byte_sel')).to eq(0xA5)
      expect(sim.peek('data_o')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('cyc_o')).to eq(1)
      expect(sim.peek('stb_o')).to eq(0)
    end

    sim.poke('choose', 1)
    sim.evaluate

    aggregate_failures 'choose=1' do
      expect(sim.peek('adr')).to eq(0x0123_4567_89AB_CDEF)
      expect(sim.peek('byte_sel')).to eq(0xA5)
      expect(sim.peek('data_o')).to eq(0xFEDC_BA98_7654_3210)
      expect(sim.peek('cyc_o')).to eq(0)
      expect(sim.peek('stb_o')).to eq(1)
    end
  end
end
