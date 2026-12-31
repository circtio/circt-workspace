# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/sparc_t2/utilities/source'
require_relative '../../../examples/common/processor/hardware'

RSpec.describe SparcT2 do
  let(:hardware) { Processor::Hardware.new(described_class) }
  let(:group) { SparcT2::Group.new(hardware.component) }

  it 'cycles through the four strands in age order' do
    expect(Array.new(8) { group.step(ready: 15) }).to eq([1, 2, 4, 8] * 2)
  end

  it 'does not age cancelled picks, and gates normal and speculative requests with IFU validity' do
    expect(group.step(ready: 15, cancel: true)).to eq(1)
    expect(group.step(ready: 15)).to eq(1)
    expect(group.step(ready: 8, speculative: 7)).to eq(8)
    expect(group.step(ready: 8, speculative: 7, valid: 6)).to eq(2)
    expect(group.step(ready: 7, speculative: 7, valid: 8)).to eq(0)
  end

  it 'compares accepted picks with an age queue over changing workloads' do
    random = Random.new(82)
    queue = [1, 2, 4, 8]
    64.times do
      ready, speculative, valid = Array.new(3) { random.rand(16) }
      cancel = random.rand(4).zero?
      normal = ready & valid
      mask = normal.zero? ? speculative & valid : normal
      expected = queue.find { |bit| (mask & bit).positive? } || 0
      expect(group.step(ready: ready, speculative: speculative, valid: valid, cancel: cancel)).to eq(expected)
      queue << queue.delete(expected) unless cancel || expected.zero?
    end
  end

  it 'rejects missing strands, wrong guest results and lack of dual issue' do
    records = ['TRACE 500 W 0 1000 6', 'TRACE 504 W 4 1020 a', 'TRACE 590 W 0 1040 7', 'TRACE 600 W 4 1060 b']
    expect { SparcT2.validate(['PICK 400 11'] + records + ['DONE 600 11 1'], 3, 17) }.not_to raise_error
    expect { SparcT2.validate(records.drop(1), 3, 17) }.to raise_error(/store/)
    expect { SparcT2.validate(records, 4, 17) }.to raise_error(/store/)
    expect { SparcT2.validate(['PICK 400 1', 'PICK 401 10'] + records + ['DONE 600 11 0'], 3, 17) }.to raise_error(/simultaneous/)
  end
end
