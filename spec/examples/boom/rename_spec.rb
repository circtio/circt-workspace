# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/boom/utilities/source'
require_relative '../../../examples/common/processor/hardware'

RSpec.describe Boom do
  let(:rename) { Boom::Rename.new(Processor::Hardware.new(described_class).component) }

  it 'fills all eight checkpoints, resolves one, reuses its tag and flushes' do
    8.times { |i| expect(rename.step(branch: 1)[:mask]).to eq((2 << i) - 1) }
    expect(rename.step(branch: 1)).to include(mask: 255, full: 1)
    expect(rename.step(resolved: 16)).to include(mask: 239, tag: 4, full: 0)
    expect(rename.step(branch: 1)).to include(mask: 255)
    expect(rename.step(flush: 1)).to include(mask: 0, tag: 0)
  end

  it 'frees only younger allocations on rollback, keeping the older branch' do
    expect(rename.step(branch: 1)).to include(tag: 1, dest: 1)
    expect(rename.step(request: 1)).to include(dest: 2)
    rename.step(branch: 1)
    rename.step(request: 1)
    expect(rename.step(request: 1)).to include(dest: 4)
    expect(rename.step(recover: 1, bad_tag: 1, keep: 1, resolved: 2)).to include(mask: 1)
    expect(rename.step(request: 1)).to include(dest: 2)
    expect(rename.step(request: 1)).to include(dest: 3)
  end

  it 'tracks read dependencies, all three writebacks and physical register zero' do
    rename.step(request: 1)
    rename.step(request: 1)
    expect(rename.step(request: 1, src1: 1, src2: 3)).to include(busy1: 1, busy2: 1)
    expect(rename.step(writeback: 7, wb0: 1, wb1: 2, wb2: 3, src1: 1, src2: 3)).to include(busy1: 0, busy2: 0)
    expect(rename.step(src1: 2, src2: 0)).to include(busy1: 0, busy2: 0)
  end
end
