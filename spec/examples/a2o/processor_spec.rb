# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/a2o/utilities/source'

RSpec.describe A2O, 'processor traces' do
  let(:trace) do
    # Five loop iterations put the second branch-to-self at tag 64.
    pcs = (0..11).to_a + [12, 13, 14] * 5 + [15, 16, 17, 18, 19, 19]
    completions = pcs.each_with_index.map do |word, index|
      format('TRACE %d C%d %x %x', 10 + index / 2, index % 2, word * 4, index == 32 ? 64 : index)
    end
    [*completions.first(28), 'TRACE 23 W 1000 f', 'TRACE 23 R 1000 f',
     *completions.drop(28), 'TRACE 27 W 1040 10', 'DONE 28 33 16']
  end

  it 'requires a valid ordered instruction stream including the wrap bit' do
    expect { A2O.validate(trace, 5) }.not_to raise_error
    trace[-3] = 'TRACE 26 C0 4c 20'
    expect { A2O.validate(trace, 5) }.to raise_error(/tag/)
  end

  it 'detects a mispredicted path that commits despite correct final stores' do
    trace[13] = 'TRACE 16 C1 3c d'
    expect { A2O.validate(trace, 5) }.to raise_error(/instruction/)
  end

  it 'requires a read of the expected sum between both stores' do
    trace.delete('TRACE 23 R 1000 f')
    expect { A2O.validate(trace, 5) }.to raise_error(/memory/)
  end

  it 'requires the reported dual completions to match the observed lanes' do
    trace[-1] = 'DONE 28 33 0'
    expect { A2O.validate(trace, 5) }.to raise_error(/completion/)
  end
end
