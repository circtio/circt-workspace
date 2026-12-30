# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'SPARC64 IFU ifqctl primitive wiring', timeout: 480 do
  include Sparc64UnitSupport::RuntimeImportRequirements

  let(:component) { imported_component('sparc_ifu_ifqctl') }
  let(:instances) { component._instance_defs.to_h { |inst| [inst[:name], inst] } }
  let(:nodes) { component.to_circt_design(fresh: true).top }
  let(:drivers) { nodes.assigns.to_h { |assign| [assign.target.to_sym, assign.expr] } }
  let(:bindings) { typed_instance_ports(nodes, drivers) }

  it 'inverts the fetched thread ID and drives queue advance through a NAND gate' do
    %i[UZsize_ftid_bf0 UZsize_ftid_bf1].each_with_index do |name, bit|
      gate = instances.fetch(name)
      input = bindings.fetch(name).fetch(:a)
      expect(input).to be_a(RHDL::Codegen::CIRCT::IR::Slice)
      expect(input.range).to eq(bit..bit)
      mux = wiring_driver(input.base, drivers)
      expect(mux).to be_a(RHDL::Codegen::CIRCT::IR::Mux)
      child = bindings.fetch(:milchldd_reg).fetch(:q)
      select = wiring_driver(mux.condition, drivers)
      thread = wiring_driver(mux.when_true, drivers)
      expect(wiring_driver(select.base, drivers).name).to eq(child)
      expect(select.range).to eq(2..2)
      expect(wiring_driver(thread.base, drivers).name).to eq(child)
      expect(thread.range).to eq(0..1)
      expect(wiring_driver(mux.when_false, drivers).name).to eq(bindings.fetch(:cpxthr_reg).fetch(:q))
      expect(gate[:connections].fetch(:z)).to be_a(Symbol)
      inverter = gate.fetch(:component_class).new
      [0, 1].each do |value|
        inverter.set_input(:a, value)
        inverter.propagate
        expect(inverter.get_output(:z)).to eq(1 - value)
      end
    end

    gate = instances.fetch(:UZsize_acc_n2)
    expect(instances.fetch(:qadv_ff)[:connections].fetch(:din)).to eq(gate[:connections].fetch(:z))
    expect(bindings.fetch(:qadv_ff).fetch(:din).name).to eq(bindings.fetch(:UZsize_acc_n2).fetch(:z))
    %i[a b].each do |pin|
      expect(bindings.fetch(:UZsize_acc_n2).fetch(pin)).to be_a(RHDL::Codegen::CIRCT::IR::BinaryOp)
    end
    nand = gate.fetch(:component_class).new
    [0, 1].repeated_permutation(2) do |a, b|
      nand.set_input(:a, a)
      nand.set_input(:b, b)
      nand.propagate
      expect(nand.get_output(:z)).to eq(1 ^ (a & b))
    end
  end
end
