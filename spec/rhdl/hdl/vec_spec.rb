require 'spec_helper'

# Component using internal Vec
class TestVecInternal < RHDL::HDL::Component
  parameter :depth, default: 4
  parameter :width, default: 8

  input :write_idx, width: 2
  input :write_data, width: :width
  input :write_enable
  input :read_idx, width: 2
  output :read_data, width: :width

  vec :regs, count: :depth, width: :width
  behavior do
    regs.each.with_index do |lane, i|
      lane <= mux((write_idx == i) & write_enable, write_data, i)
    end
    read_data <= regs[read_idx]
  end
end

# Component using input Vec
class TestVecInput < RHDL::HDL::Component
  input_vec :data_in, count: 4, width: 8
  input :sel, width: 2
  output :data_out, width: 8

  behavior do
    data_out <= data_in[sel]
  end
end

# Component using output Vec
class TestVecOutput < RHDL::HDL::Component
  input :data_in, width: 8
  input :sel, width: 2
  input :enable
  output_vec :data_out, count: 4, width: 8

  behavior do
    # Only set the selected output
    data_out_0 <= mux(sel == 0, data_in, 0)
    data_out_1 <= mux(sel == 1, data_in, 0)
    data_out_2 <= mux(sel == 2, data_in, 0)
    data_out_3 <= mux(sel == 3, data_in, 0)
  end
end

# Component demonstrating hardware-indexed Vec read
# Note: Vec name cannot be 'inputs' as it conflicts with @inputs hash
class TestVecMux < RHDL::HDL::Component
  parameter :depth, default: 8

  input_vec :data_inputs, count: 8, width: 8
  input :sel, width: 3
  output :result, width: 8

  behavior do
    result <= data_inputs[sel]
  end
end

# Component with parameterized Vec
class TestVecParam < RHDL::HDL::Component
  parameter :depth, default: 16
  parameter :width, default: 32

  input :read_addr, width: 4
  output :read_data, width: :width

  vec :memory, count: :depth, width: :width
  behavior do
    memory.each.with_index { |lane, i| lane <= i }
    read_data <= memory[read_addr]
  end
end

RSpec.describe 'internal vectors' do
  it 'constructs a typed vector with mutable inputs and a hardware-selected lane' do
    definition = TestVecInternal.elaborate
    lanes = definition[:regs].type
    expect(lanes.kind).to eq(:vec)
    expect(lanes.length).to eq(4)
    expect(lanes.element.width).to eq(8)
    ruby = TestVecInternal.from_definition(definition, backend: :ruby)
    CIRCT::Session.open(definition.compile, backend: :interpreter) do |native|
      [ruby, native].each do |dut|
        dut.poke(:write_data, 0x65).poke(:write_idx, 2).poke(:write_enable, 1)
        4.times { |i| dut.poke(:read_idx, i).evaluate.expect(:read_data, i == 2 ? 0x65 : i) }
        dut.poke(:write_enable, 0).poke(:read_idx, 2).evaluate.expect(:read_data, 2)
      end
    end
  end
end

RSpec.describe 'input_vec' do
  let(:component) { TestVecInput.new('vec_input') }

  it 'creates flattened input ports' do
    expect(component.inputs.keys).to include(:data_in_0)
    expect(component.inputs.keys).to include(:data_in_1)
    expect(component.inputs.keys).to include(:data_in_2)
    expect(component.inputs.keys).to include(:data_in_3)
  end

  it 'supports hardware-indexed read' do
    component.set_input(:data_in_0, 0x10)
    component.set_input(:data_in_1, 0x20)
    component.set_input(:data_in_2, 0x30)
    component.set_input(:data_in_3, 0x40)

    component.set_input(:sel, 0)
    component.propagate
    expect(component.get_output(:data_out)).to eq(0x10)

    component.set_input(:sel, 1)
    component.propagate
    expect(component.get_output(:data_out)).to eq(0x20)

    component.set_input(:sel, 2)
    component.propagate
    expect(component.get_output(:data_out)).to eq(0x30)

    component.set_input(:sel, 3)
    component.propagate
    expect(component.get_output(:data_out)).to eq(0x40)
  end

  it 'generates valid Verilog with individual ports' do
    verilog = TestVecInput.to_verilog
    expect(verilog).to include('module test_vec_input')
    ports = CirctHelper.extract_verilog_ports(verilog)
    expect(ports[:inputs]).to include('data_in_0' => 8, 'data_in_1' => 8, 'data_in_2' => 8, 'data_in_3' => 8)
  end
end

RSpec.describe 'output_vec' do
  let(:component) { TestVecOutput.new('vec_output') }

  it 'creates flattened output ports' do
    expect(component.outputs.keys).to include(:data_out_0)
    expect(component.outputs.keys).to include(:data_out_1)
    expect(component.outputs.keys).to include(:data_out_2)
    expect(component.outputs.keys).to include(:data_out_3)
  end

  it 'drives selected output' do
    component.set_input(:data_in, 0xAB)
    component.set_input(:enable, 1)

    component.set_input(:sel, 0)
    component.propagate
    expect(component.get_output(:data_out_0)).to eq(0xAB)
    expect(component.get_output(:data_out_1)).to eq(0)

    component.set_input(:sel, 2)
    component.propagate
    expect(component.get_output(:data_out_2)).to eq(0xAB)
    expect(component.get_output(:data_out_0)).to eq(0)
  end
end

RSpec.describe 'Vec mux (hardware indexing)' do
  let(:component) { TestVecMux.new('vec_mux') }

  it 'creates correct number of input ports' do
    expect(component.inputs.keys.count { |k| k.to_s.start_with?('data_inputs_') }).to eq(8)
  end

  it 'selects correct input based on sel' do
    # Set all inputs with different values
    8.times do |i|
      component.set_input("data_inputs_#{i}".to_sym, i * 0x10 + i)
    end

    8.times do |i|
      component.set_input(:sel, i)
      component.propagate
      expect(component.get_output(:result)).to eq(i * 0x10 + i),
        "Expected result=#{i * 0x10 + i} for sel=#{i}, got #{component.get_output(:result)}"
    end
  end
end

RSpec.describe 'Parameterized Vec' do
  it 'binds aggregate pins from each instance without changing class defaults' do
    group = Class.new(RHDL::Sim::Component) do
      parameter :lanes, default: 1
      parameter :bits, default: -> { @lanes * 2 }
      input :enabled
      input_vec :word, count: :lanes, width: :bits
      output_vec :result, count: :lanes, width: :bits
      behavior { param(:lanes).times { |i| result[i] <= mux(enabled, word[i], 0) } }
    end

    expanded = group.new('wide', lanes: 3)
    expect(expanded.parameter_values).to eq(lanes: 3, bits: 6)
    expect(expanded.inputs.keys).to eq(%i[enabled word_0 word_1 word_2])
    expect(expanded.outputs.keys).to eq(%i[result_0 result_1 result_2])
    expect(expanded.inputs.fetch(:word_2).width).to eq(6)
    expect(expanded.outputs.fetch(:result_1).width).to eq(6)

    standard = group.new('default')
    expect(standard.parameter_values).to eq(lanes: 1, bits: 2)
    expect(standard.inputs.keys).to eq(%i[enabled word_0])
    expect(standard.outputs.keys).to eq(%i[result_0])
  end

  it 'resolves dimensions and enumerates the lanes for each specialization' do
    [{}, { depth: 8, width: 16 }].each do |params|
      dut = TestVecParam.new(**params)
      vector = dut.definition[:memory]
      expect(vector.type.length).to eq(params.fetch(:depth, 16))
      expect(vector.type.element.width).to eq(params.fetch(:width, 32))
      vector.type.length.times { |i| dut.poke(:read_addr, i).evaluate.expect(:read_data, i) }
    end
  end

  it 'reads and writes aggregates alongside their flattened public pins' do
    dut = TestVecInput.new
    dut.poke(:data_in, [8, 6, 4, 2])
    4.times { |i| dut.poke(:sel, i).evaluate.expect(:data_out, 8 - 2 * i) }
    dut.poke(:data_in_2, 13).poke(:sel, 2).evaluate.expect(:data_out, 13)
  end
end
