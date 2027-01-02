# frozen_string_literal: true

require_relative '../spec_helper'

RSpec.describe RHDL::Examples::MOS6502::ControlUnit do
  let(:cu) { described_class.new('test_cu') }

  let(:design) { CIRCT.compile(described_class, frontend: :ruby, fresh: true) }
  let(:vectors) do
    idle = cu.inputs.keys.to_h { |pin| [pin, 0] }.except(:clk)
    idle.merge!(rdy: 1, mem_ready: 1, instr_type: described_class::TYPE_NOP)
    # The helpers drive one rising edge per row. Stall once during reset.
    [{ rst: 1 }, {}, { rdy: 0 }, *Array.new(8) { {} }].map { |row| { inputs: idle.merge(row) } }
  end

  let(:expected) do
    reset = described_class::STATE_RESET
    fetch = described_class::STATE_FETCH
    states = [reset] * 7 + [fetch, described_class::STATE_DECODE, described_class::STATE_EXECUTE, fetch]
    states.zip([0, 1, 1, 2, 3, 4, 5, 6, 7, 8, 9]).map do |state, cycle|
      fetching = state == fetch ? 1 : 0
      { state: state, cycle_count: cycle, reset_step: cycle <= 6 ? cycle : 0,
        pc_inc: fetching, load_opcode: fetching, done: fetching,
        mem_read: [reset, fetch].include?(state) ? 1 : 0, mem_write: 0 }
    end
  end

  def check_trace(result)
    expect(result[:success]).to be(true), result[:error]
    expect(result[:results].map { |row| row.slice(*expected.first.keys) }).to eq(expected)
  end

  describe 'simulation' do
    it 'holds during a stall and steps through reset, fetch, decode and an implied NOP' do
      actual = vectors.map do |vector|
        cu.set_input(:clk, 0)
        vector[:inputs].each { |pin, value| cu.set_input(pin, value) }
        cu.propagate
        cu.set_input(:clk, 1)
        cu.propagate
        expected.first.keys.to_h { |pin| [pin, cu.get_output(pin)] }
      end
      expect(actual).to eq(expected)
    end

    it 'executes the same control sequence after fresh FIRRTL compilation' do
      CIRCT::Session.open(design, backend: :interpreter) do |sim|
        vectors.zip(expected).each do |vector, outputs|
          vector[:inputs].each { |pin, value| sim.poke(pin, value) }
          sim.step(:clk)
          outputs.each { |pin, value| sim.expect(pin, value) }
        end
      end
    end
  end

  describe 'synthesis' do
    it 'exports the freshly compiled circuit through both the class and public batch APIs' do
      expect(design.top_name).to eq('mos6502_control_unit')
      expect(design.provenance.fetch('lowering')).to eq('firrtl')
      exported = described_class.to_verilog
      expect(CIRCT::Codegen.export_verilog([described_class]).fetch(described_class)).to eq(exported)
      # The class emits SystemVerilog. The simulator export additionally
      # lowers local temporaries for Icarus. Both must expose the same pins.
      [exported, CIRCT::Codegen.verilog(design)].each do |rtl|
        expect(CirctHelper.extract_verilog_ports(rtl, top: design.top_name)).to eq(
          inputs: cu.inputs.transform_keys(&:to_s).transform_values(&:width),
          outputs: cu.outputs.transform_keys(&:to_s).transform_values(&:width)
        )
      end
    end

    it 'supports a caller-specified top for the control unit' do
      expect(described_class.to_verilog(top_name: 'ControlTop')).to include('module ControlTop')
    end

    it 'generates valid CIRCT MLIR' do
      expect_circt_interface(described_class, 'mos6502_control_unit')
    end

    context 'CIRCT firtool validation', if: HdlToolchain.firtool_available? do
      it 'firtool can compile FIRRTL to Verilog' do
        result = CirctHelper.validate_firrtl_syntax(
          described_class,
          base_dir: 'tmp/circt_test/mos6502_control_unit'
        )

        expect(result[:success]).to be(true), result[:error]
      end
    end

    context 'when iverilog is available', if: HdlToolchain.iverilog_available? do
      it 'runs the complete reset and NOP sequence in exported Verilog' do
        result = NetlistHelper.run_behavior_simulation(
          CIRCT::Codegen.verilog(design), module_name: 'mos6502_control_unit',
          inputs: cu.inputs.transform_values(&:width), outputs: cu.outputs.transform_values(&:width),
          test_vectors: vectors, base_dir: 'tmp/behavior_test/mos6502_control_unit', has_clock: true
        )
        check_trace(result)
      end
    end
  end

  describe 'gate-level netlist' do
    let(:component) { described_class.new('mos6502_control_unit') }
    let(:ir) { RHDL::Codegen::Netlist::Lower.from_components([component], name: 'mos6502_control_unit') }

    it 'generates correct IR structure' do
      expect(ir.inputs.keys).to include('mos6502_control_unit.clk', 'mos6502_control_unit.rst')
      expect(ir.inputs.keys).to include('mos6502_control_unit.addr_mode', 'mos6502_control_unit.instr_type')
      expect(ir.outputs.keys).to include('mos6502_control_unit.state', 'mos6502_control_unit.done')
    end

    it 'generates gates for state machine logic' do
      expect(ir.dffs).not_to be_empty
      expect(ir.gates.length).to be > 100
    end

    it 'generates valid structure Verilog' do
      verilog = NetlistHelper.ir_to_structure_verilog(ir)
      expect(verilog).to include('module mos6502_control_unit')
      expect(verilog).to include('input clk')
      expect(verilog).to include('input rst')
      expect(verilog).to include('output [7:0] state')
    end

    context 'when iverilog is available', if: HdlToolchain.iverilog_available? do
      it 'runs the complete reset and NOP sequence in gate-level Verilog' do
        result = NetlistHelper.run_structure_simulation(ir, vectors, base_dir: 'tmp/netlist_test/mos6502_control_unit')
        check_trace(result)
      end
    end
  end
end
