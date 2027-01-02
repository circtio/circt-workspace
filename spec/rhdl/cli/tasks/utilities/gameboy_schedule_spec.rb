# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/cli/tasks/utilities/gameboy_schedule/scheduler'

RSpec.describe RHDL::CLI::Tasks::GameBoySchedule do
  let(:logic) { described_class::Logic.new }

  describe 'specialization of Verilator expressions' do
    let(:opcode) { logic.signal('opcode', 8) }
    let(:value) { logic.signal('value', 8) }

    it 'preserves simultaneous reads, unsigned width and shared subexpressions' do
      step = logic.apply(:add, 8, value, logic.literal(8, 1))
      expect(logic.apply(:add, 8, value, logic.literal(8, 1))).to equal(step)
      result = logic.bind({ inc: step, old: value }, value => 255)
      expect(result.transform_values(&:constant)).to eq(inc: 0, old: 255)
      expect(logic.bind({ inc: step }, value => 1)[:inc].constant).to eq(2)
    end

    it 'specializes a hardware condition without replacing a data path that reads the same register' do
      equal = logic.apply(:eq, 1, opcode, logic.literal(8, 0x12))
      path = logic.apply(:cond, 8, equal, opcode, value)
      expect(logic.bind({ bus: path }, equal => 1).fetch(:bus)).to equal(opcode)
      expect(logic.bind({ bus: path }, equal => 0).fetch(:bus)).to equal(value)
    end

    it 'only uses bitwise logical AND when both operands are one bit' do
      expect(logic.apply(:logand, 1, logic.literal(1, 1), logic.literal(1, 0)).constant).to eq(0)
      expect { logic.apply(:logand, 1, opcode, value) }.to raise_error(/one-bit.*LOGAND/)
    end

    it 'folds selectors across concatenations and wraps shifts' do
      pair = logic.apply(:concat, 16, opcode, value)
      expect(logic.apply(:sel, 8, pair, logic.literal(32, 8))).to equal(opcode)
      shifted = logic.apply(:shiftl, 8, logic.literal(8, 0xff), logic.literal(8, 40))
      expect(shifted.constant).to eq(0)
    end

    it 'uses the dynamic selector only to group equivalent control expressions' do
      match = logic.apply(:lt, 1, opcode, logic.literal(8, 0x80))
      bus = logic.apply(:cond, 8, match, opcode, value)
      groups = described_class::Dispatch.new(logic, opcode).groups('bus' => bus)
      expect(groups).to eq({ 'bus' => opcode } => (0...128).to_a, { 'bus' => value } => (128...256).to_a)
    end

    it 'rejects unrecognized operations even when their operands are constants' do
      expect { logic.apply(:unknown, 4, logic.literal(4, 1)) }.to raise_error(/unsupported.*unknown/i)
    end
  end

  describe 'packed Verilator byte registers' do
    let(:bank) { logic.signal('samples', 128) }
    let(:address) { logic.signal('address', 4) }
    let(:write) { logic.signal('write', 1) }
    let(:data) { logic.signal('data', 8) }
    let(:lanes) do
      Array.new(16) do |i|
        selected = if i == 15
                     logic.apply(:redand, 1, address)
                   else
                     logic.apply(:eq, 1, logic.literal(4, i), address)
                   end
        held = logic.apply(:sel, 8, bank, logic.literal(7, i * 8))
        logic.apply(:cond, 8, logic.apply(:and, 1, write, selected), data, held)
      end
    end

    def combined
      lanes.reduce { |low, high| logic.apply(:concat, high.width + low.width, high, low) }
    end

    def decode
      described_class::Design::Write.from_lanes(logic, bank, combined)
    end

    it 'reconstructs a byte write only after checking every enable, data and hold path' do
      memory = decode
      expect(memory.packed).to be(true)
      expect(memory.data).to equal(data)
      expect(memory.enable).to equal(write)
      old = 0xfedcba98765432100123456789abcdef
      16.times do |i|
        [0, 1].each do |enabled|
          bound = logic.bind({ bit: memory.index, original: combined },
                             address => i, bank => old, write => enabled, data => 0x43)
          offset = bound[:bit].constant
          expect(offset).to eq(8 * i)
          stored = (old & ~(0xff << offset)) | (0x43 << offset)
          expect(bound[:original].constant).to eq(enabled == 1 ? stored : old)
        end
      end
    end

    it 'rejects a swapped lane, different data, other guard, or changed old byte' do
      original = lanes.fetch(7)
      gate, payload, held = original.args
      [lanes[6], logic.apply(:cond, 8, gate, logic.literal(8, 13), held),
       logic.apply(:cond, 8, write, payload, held),
       logic.apply(:cond, 8, gate, payload, lanes[8].args.last)].each do |bad|
        lanes[7] = bad
        expect(decode).to be_nil
      end
    end
  end

  describe 'Verilator JSON compatibility' do
    # Projection of Verilator 5.048 --json-only --flatten. No compiler is needed.
    let(:clock) { { 'type' => 'VARREF', 'name' => 'clk_sys', 'dtypep' => 'bit' } }
    let(:q) { clock.merge('name' => 'chip.q') }
    let(:edge) { { 'type' => 'SENITEM', 'sensp' => [clock], 'edgeType' => 'POS' } }
    let(:always) do
      {
        'type' => 'ALWAYS',
        'sentreep' => [{ 'type' => 'SENTREE', 'sensesp' => [edge] }],
        'stmtsp' => [{ 'type' => 'ASSIGNDLY', 'lhsp' => [q],
                       'rhsp' => [{ 'type' => 'NOT', 'lhsp' => [q], 'dtypep' => 'bit' }] }]
      }
    end
    let(:variables) { [clock, q].map { |ref| ref.merge('type' => 'VAR') } }
    let(:blocks) { [always] }
    let(:zero) { { 'type' => 'CONST', 'dtypep' => 'bit', 'name' => "1'h0" } }
    let(:tree) do
      scope = { 'type' => 'SCOPE', 'name' => 'TOP', 'blocksp' => blocks }
      top = { 'type' => 'TOPSCOPE', 'scopep' => [scope] }
      {
        'type' => 'NETLIST', 'modulesp' => [{ 'name' => '$root', 'type' => 'MODULE', 'stmtsp' => variables + [top] }],
        'miscsp' => [{ 'type' => 'TYPETABLE', 'typesp' => [{ 'type' => 'BASICDTYPE', 'addr' => 'bit' }] }]
      }
    end
    let(:design) { described_class::Design.new(tree, 'CData/*0:0*/ chip__DOT__q;') }

    context 'with a Verilator 5.048 continuous assignment' do
      let(:wire) { q.merge('name' => 'selected') }
      let(:bit) { { 'type' => 'SEL', 'dtypep' => 'bit', 'fromp' => [q], 'lsbp' => [zero], 'widthConst' => 1 } }
      let(:assign) { { 'type' => 'ASSIGNW', 'lhsp' => [wire], 'rhsp' => [bit] } }
      let(:block) { { 'type' => 'ALWAYS', 'keyword' => 'cont_assign', 'sentreep' => [], 'stmtsp' => [assign] } }

      before do
        variables.unshift(wire.merge('type' => 'VAR'))
        blocks << block
        always.fetch('stmtsp').first.fetch('rhsp').first['lhsp'] = [wire]
      end

      it 'follows a constant-width select to the previous register value' do
        expect(design.updates.fetch('chip.q').args).to eq([design.signal('chip.q')])
      end

      it 'resolves the clocked update through the public wire without assuming a register suffix' do
        assign['rhsp'] = [q]
        expect(design.register_update('selected')).to equal(design.updates.fetch('chip.q'))
      end

      it 'refuses to treat a computed expression as a storage alias' do
        assign['rhsp'] = [{ 'type' => 'NOT', 'lhsp' => [q], 'dtypep' => 'bit' }]
        expect { design.register_update('selected') }.to raise_error(/Expected register driving selected/)
      end

      it 'checks the select width against its data type' do
        bit['widthConst'] = 2
        expect { design }.to raise_error(/select width/)
      end

      it 'rejects an unexpected sensitivity list' do
        block['sentreep'] = always.fetch('sentreep')
        expect { design }.to raise_error(/continuous assignment/)
      end

      it 'rejects a wire that also has a clocked writer' do
        always.fetch('stmtsp').first['lhsp'] = [wire]
        expect { design }.to raise_error(/Multiple.*writers.*selected/)
      end
    end

    it 'leaves initial blocks and static register presets to the first eval' do
      %w[INITIAL INITIALSTATIC].each do |kind|
        blocks.unshift('type' => kind, 'stmtsp' => [{'type' => 'ASSIGN', 'lhsp' => [q], 'rhsp' => [zero]}])
      end
      expect(design.updates.keys).to eq(['chip.q'])
      expect(design.updates.fetch('chip.q').op).to eq(:not)
    end

    it 'rejects unfamiliar runtime blocks' do
      blocks.unshift('type' => 'UNSUPPORTED')
      expect { design }.to raise_error(/Unsupported Verilator block UNSUPPORTED/)
    end

    it 'preserves a positive-edge register and its old value' do
      expression = design.updates.fetch('chip.q')
      expect(expression.op).to eq(:not)
      expect(expression.args).to eq([design.signal('chip.q')])
    end

    it 'retains the old register on disabled conditional writes in nested clock enables' do
      toggle = always.fetch('stmtsp')
      inner = { 'type' => 'IF', 'condp' => [q], 'thensp' => toggle, 'elsesp' => [] }
      guard = { 'type' => 'VARREF', 'name' => 'joystick', 'dtypep' => 'bit' }
      variables.unshift(guard.merge('type' => 'VAR'))
      always['stmtsp'] = [{ 'type' => 'IF', 'condp' => [guard], 'thensp' => [inner], 'elsesp' => [] }]
      model = described_class::Design.new(tree, 'CData chip__DOT__q; CData joystick;')
      [0, 1].product([0, 1]).each do |old, enable|
        bound = model.logic.bind(model.updates, model.signal('chip.q') => old, model.signal('joystick') => enable)
        expect(bound.fetch('chip.q').constant).to eq(enable == 1 ? 0 : old)
      end
    end

    it 'rejects conflicting assignments in the same conditional branch' do
      writes = always.fetch('stmtsp') * 2
      always['stmtsp'] = [{ 'type' => 'IF', 'condp' => [q], 'thensp' => writes, 'elsesp' => [] }]
      expect { design }.to raise_error(/Multiple.*writers.*chip.q/)
    end

    it 'captures old register values before issuing any clocked writes' do
      emitter = described_class::Emitter.new(design)
      source = design.signal('chip.q')
      stores = emitter.capture('chip.q' => source)
      expect(emitter.lines.join).to include('r.chip__DOT__q')
      expect(stores.join).to match(/r.chip__DOT__q = copy/)
    end

    it 'rejects an unsupported wide data path before invoking the C++ compiler' do
      emitter = described_class::Emitter.new(design)
      wide = design.logic.apply(:extend, 96, design.signal('chip.q'))
      expect { emitter.emit(wide) }.to raise_error(/wide.*96/i)
    end

    it 'accepts a complete 27-bit sprite read from a sixteen-entry table' do
      entries = Array.new(16) { |n| design.logic.local("sprite_#{n}", 27) }
      table = entries.reverse.reduce { |left, right| design.logic.apply(:concat, left.width + 27, left, right) }
      index = design.logic.local('sprite_bit', 9)
      slice = design.logic.apply(:sel, 27, table, index)
      emitter = described_class::Emitter.new(design)
      emitter.emit(slice)
      expect(emitter.lines.join).to include('sprite_0', 'sprite_15', 'sprite_bit', '0x7ffffffU')
    end

    it 'validates and schedules a direct conditional byte write into a packed register' do
      samples = { 'type' => 'VARREF', 'name' => 'chip.samples', 'dtypep' => 'samples' }
      variables.unshift(samples.merge('type' => 'VAR'))
      { 'samples' => '127:0', 'byte' => '7:0', 'offset' => '6:0' }.each do |id, range|
        tree.fetch('miscsp').first.fetch('typesp') << { 'type' => 'BASICDTYPE', 'addr' => id, 'range' => range }
      end
      byte = { 'type' => 'CONST', 'dtypep' => 'byte', 'name' => "8'hab" }
      offset = { 'type' => 'SHIFTL', 'dtypep' => 'offset', 'lhsp' => [q], 'rhsp' => [byte.merge('name' => "8'h3")] }
      dest = { 'type' => 'SEL', 'fromp' => [samples], 'lsbp' => [offset], 'widthConst' => 8 }
      store = { 'type' => 'ASSIGNDLY', 'lhsp' => [dest], 'rhsp' => [byte] }
      condition = { 'type' => 'IF', 'condp' => [q], 'thensp' => [store], 'elsesp' => [] }
      blocks << always.merge('stmtsp' => [condition])
      header = 'CData chip__DOT__q; VlWide<4> chip__DOT__samples;'
      model = described_class::Design.new(tree, header)
      write = described_class::Emitter.new(model).memory_writes.fetch(0)
      expect(write).to include('r.chip__DOT__q', 'r.chip__DOT__samples', '>> 3', '0xabU')
      dest['widthConst'] = 4
      expect { described_class::Design.new(tree, header) }.to raise_error(/packed byte store/)
    end

    it 'rejects absent compiled state and unsupported operators' do
      expect { design.field('chip.not_a_register') }.to raise_error(/Missing compiled/)
      always['stmtsp'].first['rhsp'].first['type'] = 'DPI'
      expect { described_class::Design.new(tree, 'CData chip__DOT__q;') }.to raise_error(/operation dpi/)
    end

    it 'rejects a second clocked RAM writer rather than choosing an arbitrary port' do
      dest = { 'type' => 'ARRAYSEL', 'fromp' => [q], 'bitp' => [clock] }
      store = { 'type' => 'ASSIGNDLY', 'lhsp' => [dest], 'rhsp' => [clock] }
      always['stmtsp'] = [{ 'type' => 'IF', 'condp' => [clock], 'thensp' => [store], 'elsesp' => [] }]
      blocks << always.dup
      expect { design }.to raise_error(/Multiple.*writers.*chip.q/)
    end

    it 'checks a gated register read against its width and hold arm' do
      value = { 'type' => 'NOT', 'lhsp' => [q], 'dtypep' => 'bit' }
      mux = { 'type' => 'COND', 'condp' => [q], 'thenp' => [value], 'elsep' => [q], 'dtypep' => 'bit' }
      always['stmtsp'].first['rhsp'] = [mux]
      expect(design.enabled_source('chip.q', 1).op).to eq(:not)
      expect { design.enabled_source('chip.q', 8) }.to raise_error(/gated 8-bit.*chip.q/)
    end

    it 'rejects a gated read without a register hold' do
      expect { design.enabled_source('chip.q', 1) }.to raise_error(/gated 1-bit.*chip.q/)
    end

    it 'rejects changed or unsupported clocks before emitting an optimized path' do
      edge['edgeType'] = 'NEG'
      expect { design }.to raise_error(/positive edge/i)
    end

    it 'rejects a new behavioral block instead of omitting its state changes' do
      always['type'] = 'ALWAYSPOST'
      expect { design }.to raise_error(/ALWAYSPOST/)
    end

    it 'reports an incompatible Verilator schema in the build step' do
      tree.delete('modulesp')
      expect { design }.to raise_error(/Verilator.*modulesp/)
    end
  end
end
