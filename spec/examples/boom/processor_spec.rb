# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/boom/utilities/source'

RSpec.describe Boom, 'tile traces' do
  def commits(iterations)
    words = %w[00100093 01f09093 0000a203 00000293] +
            %w[004282b3 fff20213 fe021ce3] * iterations +
            %w[0050a423 0080a303 00130313 100203b7 0053a023 0330000f 0063a223]
    words.each_with_index.map { |word, i| "TRACE #{30 + i} C #{i.to_s(16)} #{word}" }
  end

  let(:trace) do
    ['TRACE 1 A 6 0 6 0 80000000 ff', 'TRACE 6 D 5 0 2', 'TRACE 16 E 0',
     'TRACE 22 B 1 0 0 0 0', 'TRACE 23 B 0 0 0 1 1', 'TRACE 28 B 1 0 0 0 0',
     *commits(2), 'TRACE 61 W 10020000 3', 'TRACE 90 W 10020004 4', 'DONE 95 17 1']
  end

  it 'verifies the architectural stream and catches an extra wrong-path instruction' do
    expect { Boom.validate(trace, 2, 5) }.not_to raise_error
    trace.insert(13, 'TRACE 36 C 6 0050a423')
    expect { Boom.validate(trace, 2, 5) }.to raise_error(/retirement/)
  end

  it 'checks the TileLink cold fill data and latency' do
    expect { Boom.validate(trace, 2, 4) }.to raise_error(/TileLink/)
    trace[1] = 'TRACE 6 D 5 0 3'
    expect { Boom.validate(trace, 2, 5) }.to raise_error(/TileLink/)
  end

  it 'requires recovery from a misprediction' do
    trace[4] = 'TRACE 23 B 0 0 0 1 0'
    expect { Boom.validate(trace, 2, 5) }.to raise_error(/recovery/)
  end

  it 'checks the one-iteration loop with no taken branch and no recovery' do
    once = ['TRACE 1 A 6 0 6 0 80000000 ff', 'TRACE 6 D 5 0 1', 'TRACE 16 E 0',
            'TRACE 22 B 1 0 0 0 0', 'TRACE 23 B 0 1 0 1 0',
            *commits(1), 'TRACE 61 W 10020000 1', 'TRACE 90 W 10020004 2', 'DONE 95 14 0']
    expect { Boom.validate(once, 1, 5) }.not_to raise_error
    once[4] = 'TRACE 23 B 0 1 0 1 1'
    expect { Boom.validate(once, 1, 5) }.to raise_error(/recovery/)
    once.delete_at(4)
    expect { Boom.validate(once, 1, 5) }.to raise_error(/resolution/)
  end

  it 'rejects a missing store' do
    trace.delete_at(-2)
    expect { Boom.validate(trace, 2, 5) }.to raise_error(/stores/)
  end
end
