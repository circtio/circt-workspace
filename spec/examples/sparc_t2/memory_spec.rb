# frozen_string_literal: true

require 'spec_helper'
require 'circt/raise'
require 'rhdl/codegen/source/component_tree'
require_relative '../../../examples/sparc_t2/utilities/source'

RSpec.describe SparcT2, 'store-buffer memory' do
  # Isolate one of the real SRAMs from the full hierarchy. The board
  # writes on the falling edge and reads on the next rising edge.
  let(:memory) do
    name = 'n2_com_dp_64x84_cust_n2_com_array_macro__rows_64__width_84__z_array'
    Dir.mktmpdir do |dir|
      FileUtils.cp(File.join(SparcT2::ROOT, 'system', "#{name}.rb"), dir)
      scope = RHDL::Codegen::Source::ComponentTree.load(dir)
      scope.const_get(CIRCT::Raise.camelize(name), false).new
    end
  end

  def step(clk, write: 0, read: 0, address: 2, data: 0)
    { rclk: clk, wclk: clk, rd_adr: address, wr_adr: address, wr_en: write, rd_en: read, din: data }.each do |pin, value|
      memory.set_input(pin, value)
    end
    3.times { memory.propagate }
    memory.get_output(:dout)
  end

  it 'captures all 84 bits and keeps the read result until the next rising edge' do
    word = (1 << 83) | 0xb41
    disabled = (1 << 84) - 1
    [0, 1, 0].each { |clk| step(clk, write: 1, data: word) }
    expect(step(0, read: 1)).to eq(disabled)
    expect(step(1, read: 1)).to eq(word)
    expect(step(1)).to eq(word)
    expect(step(0)).to eq(word)
    expect(step(1)).to eq(disabled)
  end
end
