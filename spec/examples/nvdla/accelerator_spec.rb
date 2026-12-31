# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/nvdla/utilities/source'

RSpec.describe NVDLA, 'direct convolution' do
  # reference/edges.log from the pinned nv_small RTL with FPGA memories.
  let(:events) { File.readlines(File.join(__dir__, 'fixtures/edges.trace'), chomp: true) }

  it 'accepts a complete cold boot and all 512 bytes from hardware' do
    expect(events.length).to eq(754)
    expect(events.last).to eq('DONE 9672 8453 144 64 512')
    expect { NVDLA.validate(events, 1, 0) }.not_to raise_error
    expect { NVDLA.validate(events, 2, 0) }.to raise_error(/read response/)
  end

  it 'rejects a changed output width even when the data and interrupt were preserved' do
    events.find { |row| row.include?(' P 1 903c ') }.sub!(/7$/, '6')
    expect { NVDLA.validate(events, 1, 0) }.to raise_error(/CSB/)
  end

  it 'matches AXI reads to their engine, address and source data' do
    request = events.find { |row| row.include?(' A 9 400 ') }
    request.sub!(' A 9 ', ' A 8 ')
    expect { NVDLA.validate(events, 1, 0) }.to raise_error(/read request/)
    request.sub!(' A 8 ', ' A 9 ')
    events.find { |row| row.include?(' R 9 400 ') }.sub!(/.$/, 'a')
    expect { NVDLA.validate(events, 1, 0) }.to raise_error(/read response/)
  end

  it 'rejects missing write acknowledgments, duplicate data and a changed signed lane' do
    index = events.index { |row| row.include?(' W 1 800 ') }
    missing = events.dup
    missing.delete_at(index + 1)
    expect { NVDLA.validate(missing, 1, 0) }.to raise_error(/write address/)
    expect { NVDLA.validate(events.dup.insert(index, events[index]), 1, 0) }.to raise_error(/write data/)
    events[index].sub!('da130b53', 'da130b52')
    expect { NVDLA.validate(events, 1, 0) }.to raise_error(/convolution at pixel 0/)
  end

  it 'rejects conflicting summaries and events after the interrupt' do
    expect { NVDLA.validate(events + [events.last], 1, 0) }.to raise_error(/event/)
    events[-1].sub!(/512$/, '511')
    expect { NVDLA.validate(events, 1, 0) }.to raise_error(/completion/)
  end

  it 'preserves the center pixels and the one-pixel input border' do
    result = NVDLA::Layer.new(0, 0).tensor
    expect(result.size).to eq(512)
    expect(result.each_slice(8).map(&:first).take(8)).to eq([8, 8, 8, 48, 48, 8, 8, 8])
    expect(result.each_slice(8).map(&:first).last(8)).to eq([8] * 8)
  end

  it 'clamps overflow at both ends of the signed INT8 range' do
    glyph = NVDLA::Layer.new(1, 0).tensor.each_slice(8).map(&:first)
    expect(glyph.minmax).to eq([-128, 127])
    expect(glyph[3]).to eq(127)
    expect(glyph.last).to eq(8 * 8 - 48 - 8 - 8)
  end

  it 'rejects a premature interrupt even when the summary claims a match' do
    trace = ['TRACE 90 I 0 0 0000000000000001', 'DONE 90 1 180 64 512']
    expect { NVDLA.validate(trace, 1, 0) }.to raise_error(/completion/)
  end

  it 'checks that CSB polled the flush register and each AXI response has an address' do
    expect { NVDLA.validate(['TRACE 80 Q 0 3004 0000000000000000'], 1, 0) }.to raise_error(/flush/)
    expect { NVDLA.validate(['TRACE 80 R 0 0 0000000000000000'], 1, 0) }.to raise_error(/read/)
    expect { NVDLA.validate(['TRACE 80 W 0 800 0000000000000000'], 1, 0) }.to raise_error(/write/)
  end
end
