# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'SPARC64 IFU fcl primitive wiring', timeout: 480 do
  include Sparc64UnitSupport::RuntimeImportRequirements

  let(:component) { imported_component('sparc_ifu_fcl') }
  let(:instances) { component._instance_defs.to_h { |inst| [inst[:name], inst] } }
  let(:nodes) { component.to_circt_design(fresh: true).top }
  let(:drivers) { nodes.assigns.to_h { |assign| [assign.target.to_sym, assign.expr] } }
  let(:bindings) { typed_instance_ports(nodes, drivers) }

  def pins(name)
    instances.fetch(name).fetch(:connections)
  end

  def expect_bit(input, source, bit)
    expect(input).to be_a(RHDL::Codegen::CIRCT::IR::Slice)
    expect(input.range).to eq(bit..bit)
    expect(wiring_driver(input.base, drivers).name).to eq(source)
  end

  def bit_drivers(vector)
    value = wiring_driver(drivers.fetch(vector), drivers)
    expect(value).to be_a(RHDL::Codegen::CIRCT::IR::Concat)
    expect(value.parts.map(&:width)).to eq([1, 1, 1, 1])
    # Concat stores the most significant bit first.
    value.parts.reverse.map { |part| wiring_driver(part, drivers).name }
  end

  it 'routes fetch and branch control through the buffer and mux chains' do
    expect(pins(:UZsize_swbuf).fetch(:a)).to eq(:dtu_fcl_ntr_s)
    expect(pins(:UZsize_tmne30).fetch(:a)).to eq(pins(:UZsize_tmne10).fetch(:z))
    expect(pins(:UZsize_bcmux)).to include(d0: :dcl_fcl_bcregz0_e, d1: :dcl_fcl_bcregz1_e, s: :exu_ifu_regz_e)
    expect(pins(:UZsize_bcinv).fetch(:a)).to eq(pins(:UZsize_bcmux).fetch(:z))

    # The scalar adapters for vector pins can have distinct names. Trace
    # each lane back to its register and through the mux and inverter.
    current = bit_drivers(:thr_f)
    inverted = bit_drivers(:nextthr_final_bf_l)
    selected = bit_drivers(:nextthr_final_bf)
    4.times do |bit|
      buffer = bindings.fetch(:"UZsize_tfncr#{bit}")
      mux = bindings.fetch(:"UZfix_ntfmux#{bit}")
      inverter = bindings.fetch(:"UZsize_ntfin_buf#{bit}")
      expect_bit(buffer.fetch(:a), bindings.fetch(:thrf_reg).fetch(:q), bit)
      expect(current.fetch(bit)).to eq(buffer.fetch(:z))
      expect(mux.fetch(:d0).name).to eq(current.fetch(bit))
      expect_bit(mux.fetch(:d1), 'dtu_fcl_nextthr_bf', bit)
      expect(mux.fetch(:s).name).to eq(bindings.fetch(:UZsize_swbuf).fetch(:z))
      expect(inverted.fetch(bit)).to eq(mux.fetch(:z))
      expect(inverter.fetch(:a).name).to eq(inverted.fetch(bit))
      expect(selected.fetch(bit)).to eq(inverter.fetch(:z))
    end

    # Check the imported drivers, including both values of their data inputs.
    [0, 1].each do |bit|
      buffer = instances.fetch(:UZsize_swbuf).fetch(:component_class).new
      buffer.set_input(:a, bit)
      buffer.propagate
      expect(buffer.get_output(:z)).to eq(bit)

      %i[UZsize_bcmux UZfix_ntfmux0].each do |name|
        mux = instances.fetch(name).fetch(:component_class).new
        mux.set_input(:d0, 0)
        mux.set_input(:d1, 1)
        mux.set_input(:s, bit)
        mux.propagate
        expect(mux.get_output(:z)).to eq(1 - bit)
      end
    end
  end
end
