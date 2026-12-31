# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/nvdla/utilities/source'
require_relative '../../../examples/common/processor/hardware'

RSpec.describe NVDLA do
  let(:mac) { NVDLA::Mac.new(Processor::Hardware.new(described_class).component) }
  let(:min) { Array.new(8, -128) }
  let(:max) { Array.new(8, 127) }

  it 'sign extends all eight products, including the most negative inputs' do
    expect(mac.step(min, min)).to be_nil
    expect(mac.step(min, max)).to be_nil
    expect(mac.step(max, max)).to eq(131_072)
    expect(mac.step).to eq(-130_048)
    expect(mac.step).to eq(129_032)
    expect(mac.step).to be_nil
  end

  it 'gates products by both nonzero masks and keeps invalid slots in the pipeline' do
    mac.step((1..8).to_a, Array.new(8, -1), data_mask: 0x55, weight_mask: 0x0f)
    mac.step
    expect(mac.step(max, max, data_mask: 0)).to eq(-4)
    expect(mac.step).to be_nil
    expect(mac.step).to eq(0)
  end

  it 'rejects incomplete vectors and out-of-range input' do
    expect { mac.step([1], max) }.to raise_error(ArgumentError, /eight signed/)
    expect { mac.step(min, [128] * 8) }.to raise_error(ArgumentError, /eight signed/)
    expect { mac.step(min, min, data_mask: 256) }.to raise_error(ArgumentError, /mask/)
    expect { mac.step(min, min, weight_mask: 0.5) }.to raise_error(ArgumentError, /mask/)
    expect { mac.step(false, nil) }.to raise_error(ArgumentError, /eight signed/)
  end

  it 'preserves attribution in all three exported hardware formats and ships the license' do
    Dir.mktmpdir do |dir|
      Processor::Hardware.new(described_class).export(dir)
      %w[fir mlir sv].each do |ext|
        data = File.readlines(File.join(dir, "#{NVDLA::BLOCK}.#{ext}"))
        expect(data.take(3).join).to include('Modified by circtio', 'NVIDIA Corporation')
      end
      expect(FileUtils.compare_file(File.join(dir, 'LICENSE'), File.join(NVDLA::ROOT, 'LICENSE'))).to be(true)
    end
  end
end
