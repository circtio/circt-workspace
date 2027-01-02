# frozen_string_literal: true

require 'spec_helper'
require 'circt'

RSpec.describe 'Legacy helper compilation' do
  def compare(klass, vectors, signal)
    expected = CIRCT::Test.check(RubyReference.build(klass), vectors)
    design = CIRCT.compile(klass, top: 'Helper', frontend: :ruby, fresh: true)
    CIRCT::Session.open(design, backend: :interpreter) do |sim|
      expect(CIRCT::Test.check(sim, vectors)).to eq(expected)
    end
    expect(design.debug_map.resolve(signal).map { |s| File.basename(s.file) }).to include(File.basename(__FILE__))
    design
  end

  it 'uses the last matching lookup row, per-field defaults and implicit zeros' do
    decoder = Class.new(CIRCT::Component) do
      include CIRCT::DSL::Memory
      input :opcode, width: 2
      output :bytes, width: 3
      output :valid
      lookup_table :formats do |t|
        t.input :opcode, width: 2
        t.output :bytes, width: 3
        t.output :valid
        t.entry 0, bytes: 2, valid: 1
        t.add_entries(1 => { valid: 1 }, 2 => { bytes: 5, valid: 1 })
        t.entry 2, bytes: 6
        t.default bytes: 4
      end
    end
    vectors = [[2, 1], [4, 1], [6, 0], [4, 0]].each_with_index.map do |(bytes, valid), op|
      { inputs: { opcode: op }, outputs: { bytes: bytes, valid: valid } }
    end
    compare(decoder, vectors, :bytes)
  end

  it 'synthesizes priority transitions, hold, timeout, sparse state codes and immediate reset' do
    controller = Class.new(CIRCT::SequentialComponent) do
      include CIRCT::DSL::StateMachine
      input :clk
      input :rst
      input :start
      input :skip
      output :phase, width: 3
      output :grant, width: 3
      state_machine clock: :clk, reset: :rst do
        state :idle, value: 1 do
          output grant: 0
          transition to: :active, when_cond: :start
          transition to: :waiting, when_cond: :skip
        end
        state :active, value: 3 do
          output grant: 6
          transition to: :waiting
        end
        state :waiting, value: 5 do
          output grant: 2
          transition to: :idle, after: 2
        end
        initial_state :idle
        output_state :phase
      end
    end
    steps = [
      [0, 1, 0, 0, 1, 0], [1, 0, 0, 0, 1, 0], [0, 0, 1, 1, 1, 0], [1, 0, 1, 1, 3, 6],
      [0, 0, 0, 0, 3, 6], [1, 0, 0, 0, 5, 2], [0, 0, 0, 0, 5, 2], [1, 0, 0, 0, 5, 2],
      [0, 0, 0, 0, 5, 2], [1, 0, 0, 0, 1, 0], [0, 0, 0, 1, 1, 0], [1, 0, 0, 1, 5, 2],
      [0, 1, 0, 0, 1, 0]
    ]
    compare(controller, steps.map do |clk, rst, start, skip, phase, grant|
      { inputs: { clk: clk, rst: rst, start: start, skip: skip },
        commit: clk == 1, outputs: { phase: phase, grant: grant } }
    end, :grant)
  end

  it 'retains omitted state outputs and nonzero startup without a reset or visible state' do
    controller = Class.new(CIRCT::SequentialComponent) do
      include CIRCT::DSL::StateMachine
      input :clk
      output :busy
      state_machine clock: :clk do
        state :low, value: 0 do
          output busy: 0
          transition to: :first
        end
        state :first, value: 2 do
          output busy: 1
          transition to: :last
        end
        state(:last, value: 3) { transition to: :low }
        initial_state :first
      end
    end
    vectors = [1, 1, 1, 0, 0, 1].each_with_index.map do |busy, i|
      { inputs: { clk: i % 2 }, commit: i.odd?, outputs: { busy: busy } }
    end
    compare(controller, vectors, :busy)
  end

  it 'keeps arbitrary Ruby predicates available to the interpreter and rejects them during compilation' do
    controller = Class.new(CIRCT::SequentialComponent) do
      include CIRCT::DSL::StateMachine
      input :clk
      input :go
      output :phase
      state_machine clock: :clk do
        state(:idle, value: 0) { transition to: :run, when_cond: proc { in_val(:go) == 1 } }
        state :run, value: 1
        initial_state :idle
        output_state :phase
      end
    end
    model = controller.new('dut')
    expect(model.backend).to eq(:ruby)
    CIRCT::Test.check(model, [
      { inputs: { clk: 0, go: 0 }, outputs: { phase: 0 } },
      { inputs: { clk: 1, go: 1 }, commit: true, outputs: { phase: 1 } }
    ])
    expect { CIRCT.compile(controller, top: 'Opaque', frontend: :ruby) }
      .to raise_error(CIRCT::Typed::Unsupported, /when_cond.*Ruby.*idle/)
  end
end
