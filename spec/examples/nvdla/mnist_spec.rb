# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/nvdla/utilities/source'
require_relative '../../../examples/common/processor/hardware'

RSpec.describe 'NVDLA MNIST classifier' do
  it 'uses the first example of each class in the standard test split' do
    expect(NVDLA::Mnist::INDICES).to eq([3, 2, 1, 18, 4, 8, 11, 0, 61, 7])
    expect(NVDLA::Mnist::IMAGES.size).to eq(10)
    expect(NVDLA::Mnist::IMAGES).to all(have_attributes(size: 28 * 28))
  end

  it 'predicts each held-out digit from its pixels' do
    10.times do |digit|
      scores = NVDLA::Mnist.new(digit).scores
      expect(scores.length).to eq(10)
      expect(scores.index(scores.max)).to eq(digit)
    end
  end

  it 'matches the signed output bytes of the independently quantized model' do
    expect(NVDLA::Mnist.new(7).scores).to eq([-32, -19, 9, 5, -51, -39, -92, 64, -14, 1])
  end

  it 'runs the classifier head through the editable eight-lane MAC in the Ruby demo', timeout: 60 do
    component = Processor::Hardware.new(NVDLA).component
    expect { NVDLA.demo(component) }.to output(
      /MNIST test image #0.*INT8 scores.*-32 -19 9 5 -51 -39 -92 64 -14 1.*Prediction 7/m
    ).to_stdout
  end

  it 'chains each packed feature surface into the next DMA input' do
    stages = NVDLA::Mnist.new(7).stages
    expect(stages.map { |s| s.tensor.size }).to eq([4608, 1936, 1296, 384, 16])
    stages.each_cons(2) do |a, b|
      a.tensor.pack('c*').unpack('Q<*').each_with_index do |word, i|
        expect(b.inputs.fetch(a.dst + 8 * i)).to eq(word)
      end
    end
    expect(stages.last.tensor.last(6)).to eq([0] * 6)
  end

  it 'rejects invalid image indices and incomplete inference' do
    [-1, 10, nil, 1.5].each { |i| expect { NVDLA::Mnist.new(i) }.to raise_error(ArgumentError) }
    expect { NVDLA.validate(['DONE 0 0 0 0 0'], 3, 7) }.to raise_error(/completion/)
  end
end
