# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require_relative '../../../examples/a2o/utilities/source'
require_relative '../../../examples/common/processor/hardware'

RSpec.describe A2O do
  let(:dut) { Processor::Hardware.new(A2O).component.new('tags') }

  it 'runs the imported demo with UTF-8 source notices under an ASCII locale' do
    env = { 'LC_ALL' => 'C', 'PATH' => '/nonexistent', 'RUBYOPT' => nil, 'RUBYLIB' => nil }
    demo = File.join(A2O::ROOT, 'bin', 'a2o')
    output, status = Open3.capture2e(env, RbConfig.ruby, '--disable-gems', '-EUS-ASCII', demo, 'demo')
    expect(status).to be_success, output
    expect(output).to include('Dispatch mask')
  end

  it 'counts occupied lanes and toggles the generation bit at both ring boundaries' do
    encode = ->(idx) { (idx & 31) | ((idx & 32) << 1) }
    64.times do |i|
      4.times do |mask|
        step = mask[0] + mask[1]
        first = encode.call(i)
        second = encode.call(i + 1)
        expect(A2O.tags(dut, first, second, mask)).to eq([encode.call(i + step), encode.call(i + step + 1), 0])
      end
    end
  end

  it 'compares across a wrap and treats an equal tag as newer or equal' do
    expect(A2O.tags(dut, 64, 31, 0).last).to eq(1)
    expect(A2O.tags(dut, 0, 95, 0).last).to eq(1)
    expect(A2O.tags(dut, 6, 6, 0).last).to eq(1)
  end
end
