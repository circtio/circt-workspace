# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'SPARC64 LSU qctl1 request wiring', timeout: 480 do
  include Sparc64UnitSupport::RuntimeImportRequirements

  let(:component) { imported_component('lsu_qctl1') }
  let(:instances) { component._instance_defs.to_h { |inst| [inst[:name], inst] } }
  let(:nodes) { component.to_circt_design(fresh: true).top }
  let(:bindings) { typed_instance_ports(nodes, drivers) }
  let(:drivers) { nodes.assigns.to_h { |assign| [assign.target.to_sym, assign.expr] } }

  def buffer_pins(name)
    instance = instances.fetch(name)
    buffer = instance.fetch(:component_class).new
    [0, 1].each do |value|
      buffer.set_input(:a, value)
      buffer.propagate
      expect(buffer.get_output(:z)).to eq(value)
    end
    instance.fetch(:connections)
  end

  it 'routes the registered PCX request bits and atom flag through their buffers' do
    atom = buffer_pins(:UZfix_spc_pcx_atom_pq_buf1)
    expect(atom.fetch(:a)).to eq(instances.fetch(:ff_spc_pcx_atom_pq)[:connections].fetch(:q))
    atom_buffer = bindings.fetch(:UZfix_spc_pcx_atom_pq_buf1)
    expect(atom_buffer.fetch(:a).name).to eq(bindings.fetch(:ff_spc_pcx_atom_pq).fetch(:q))
    expect(wiring_driver(drivers.fetch(:spc_pcx_atom_pq), drivers).name).to eq(atom_buffer.fetch(:z))

    request = bindings.fetch(:rq_stgpq).fetch(:q)
    bits = wiring_driver(drivers.fetch(:spc_pcx_req_pq), drivers).parts.reverse
    expect(bits.size).to eq(5)
    bits.each_with_index do |bit, index|
      output = :"UZfix_spc_pcx_req_pq#{index}_buf1"
      internal = :"UZsize_spc_pcx_req_pq#{index}_buf2"
      expect(wiring_driver(bit, drivers).name).to eq(bindings.fetch(output).fetch(:z))
      [output, internal].each do |name|
        buffer_pins(name)
        slice = bindings.fetch(name).fetch(:a)
        expect(slice).to be_a(RHDL::Codegen::CIRCT::IR::Slice)
        expect(wiring_driver(slice.base, drivers).name).to eq(request)
        expect(slice.range).to eq(index..index)
      end
    end
  end
end
