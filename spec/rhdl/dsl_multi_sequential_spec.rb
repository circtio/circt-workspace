require 'spec_helper'

RSpec.describe 'RHDL DSL multiple sequential blocks' do
  def clock_cycle(component)
    component.set_input(:clk, 0)
    component.propagate
    component.set_input(:clk, 1)
    component.propagate
  end

  let(:multi_seq_fixture) do
    stub_const('MultiSequentialFixture', Class.new(RHDL::Sim::SequentialComponent) do
      include RHDL::DSL::Sequential

      input :clk
      input :a
      input :b
      output :q
      output :r

      sequential clock: :clk do
        q <= a
      end

      sequential clock: :clk do
        r <= b
      end
    end)
  end

  let(:reset_child_fixture) do
    stub_const('ResetChildFixture', Class.new(RHDL::Sim::SequentialComponent) do
      include RHDL::DSL::Sequential

      input :clk
      input :rst_l
      input :d
      output :q

      sequential clock: :clk, reset: :rst_l, reset_values: { q: 0 } do
        q <= d
      end
    end)
  end

  let(:reset_parent_fixture) do
    reset_child_fixture
    stub_const('ResetParentFixture', Class.new(RHDL::Sim::Component) do
      input :clk
      input :rst_l
      input :d
      output :q

      instance :child, ResetChildFixture
      port :clk => [:child, :clk]
      port :rst_l => [:child, :rst_l]
      port :d => [:child, :d]
      port [:child, :q] => :q
    end)
  end

  it 'updates all sequential assignments during simulation' do
    component = multi_seq_fixture.new

    component.set_input(:a, 1)
    component.set_input(:b, 0)
    clock_cycle(component)
    expect(component.get_output(:q)).to eq(1)
    expect(component.get_output(:r)).to eq(0)

    component.set_input(:a, 0)
    component.set_input(:b, 1)
    clock_cycle(component)
    expect(component.get_output(:q)).to eq(0)
    expect(component.get_output(:r)).to eq(1)
  end

  it 'emits one CIRCT process per sequential block' do
    ir = multi_seq_fixture.to_circt_design.top

    expect(ir.processes.length).to eq(2)

    targets = ir.processes.flat_map do |process|
      Array(process.statements).map(&:target)
    end.compact.map(&:to_sym)
    drivers = ir.assigns.to_h { |a| [a.target.to_sym, a.expr.name.to_sym] }
    expect(drivers.keys).to include(:q, :r)
    expect(targets).to contain_exactly(*drivers.values_at(:q, :r))
    expect(ir.processes.map { |p| p.statements.first.expr.name.to_s }).to contain_exactly('a', 'b')
  end

  it 'samples a derived falling-edge clock and asynchronous reset from the current inputs' do
    fixture = Class.new(RHDL::Sim::SequentialComponent) do
      include RHDL::DSL::Behavior
      include RHDL::DSL::Sequential

      input :clk
      input :reset_n
      input :d
      wire :inverted_clk
      wire :clear
      output :q

      sequential clock: :inverted_clk, reset: :clear, reset_values: { q: 0 } do
        q <= d
      end

      behavior do
        inverted_clk <= (clk ^ lit(1, width: 1))
        clear <= (reset_n ^ lit(1, width: 1))
      end
    end

    component = fixture.new('derived_clock')
    component.set_input(:reset_n, 1)
    component.set_input(:d, 1)
    clock_cycle(component)
    expect(component.get_output(:q)).to eq(0)
    component.set_input(:clk, 0)
    component.propagate
    expect(component.get_output(:q)).to eq(1)
    component.set_input(:reset_n, 0)
    component.propagate
    expect(component.get_output(:q)).to eq(0)
  end

  it 'preserves reset metadata when flattening child sequential processes' do
    design = reset_parent_fixture.to_circt_design
    ir = design.flat
    storage = design.register_driver('child__q')
    expect(ir.regs.count { |reg| reg.name.to_s == storage }).to eq(1)
    expect(ir.assigns.map(&:target)).not_to include(storage)
    process = ir.processes.find { |entry| entry.statements.any? { |s| s.target.to_s == storage } }

    expect(process).not_to be_nil
    expect(process.reset.to_s).to eq('child__rst_l')
    expect(process.reset_active_low).to eq(true)
    expect(process.reset_values).to eq(storage => 0)
  end

  it 'shares one input and one typed signal table across 24 blocks' do
    klass = Class.new(RHDL::HDL::Component) do
      include RHDL::DSL::Sequential
      input :clk
      input :data, width: 8
      24.times do |i|
        wire :"word_#{i}", width: 8
        sequential clock: :clk do
          public_send(:"word_#{i}") <= data
        end
      end
    end
    definition = klass.elaborate
    expect(definition.state_registers.keys).to eq(Array.new(24) { |i| :"word_#{i}" })
    sources = definition.state_registers.values.map do |reg|
      definition.drivers.fetch(reg.id).fetch(0).fetch(2)
    end
    expect(sources).to eq([definition[:data].id] * 24)
    expect(definition.items.count { |i| i[:op] == :reg }).to eq(24)
  end

  it 'keeps dynamic signals, locals, writes and resets specific to a block and parameter binding' do
    captured = []
    klass = Class.new(RHDL::HDL::Component) do
      include RHDL::DSL::Sequential
      parameter :bits, default: 8
      input :clk1
      input :clk2
      input :rst_n
      input :'data-bus', width: :bits
      wire :stage, width: :bits
      output :first_q, width: :bits
      output :second_q, width: :bits
      sequential clock: :clk1, reset: :rst_n, reset_values: { first_q: 0 } do
        captured << first_q
        local(:stage, public_send('data-bus'), width: param(:bits))
        first_q <= stage
      end
      sequential clock: :clk2 do
        captured << first_q
        stage <= first_q
        second_q <= stage
      end
    end
    [5, 12].each do |width|
      definition = klass.elaborate(bits: width)
      expect(captured.last(2).map(&:owner)).to all(equal(definition))
      expect(captured.last(2).map(&:id).uniq).to eq([definition[:first_q].id])
      # The Ruby evaluator can call methods whose names are not hardware identifiers.
      dut = klass.from_definition(definition, backend: :ruby)
      word = (1 << width) - 3
      dut.poke(:rst_n, 1).poke(:'data-bus', word)
      dut.poke(:clk1, 1).commit.expect(:first_q, word)
      dut.poke(:clk2, 1).commit.expect(:second_q, 0)
      dut.poke(:clk2, 0).evaluate
      dut.poke(:clk2, 1).commit.expect(:second_q, word)
      dut.poke(:rst_n, 0).evaluate.expect(:first_q, 0).expect(:second_q, word)
    end
  end

  it 'exposes unread names to sequential branches and gives signal readers precedence over helpers' do
    observed = []
    klass = Class.new(RHDL::HDL::Component) do
      include RHDL::DSL::Sequential
      input :clk
      input :enable
      input :hash, width: 7
      wire :pending_word, width: 7
      output :q, width: 7
      sequential clock: :clk do
        q <= public_send(:hash)
      end
      sequential clock: :clk do
        observed << [respond_to?(:pending_word), respond_to?(:undefined_signal), pending_word.width]
        pending_word <= if_chain(width: 7).when_cond(enable, 19).else_val(q)
      end
    end
    dut = klass.new
    expect(observed).to eq([[true, false, 7]])
    dut.poke(:hash, 43).poke(:enable, 1).poke(:clk, 1).commit.expect(:q, 43)
    expect(dut.read_reg(:pending_word)).to eq(19)
    dut.poke(:clk, 0).evaluate
    dut.poke(:hash, 7).poke(:enable, 0).poke(:clk, 1).commit.expect(:q, 7)
    expect(dut.read_reg(:pending_word)).to eq(43)
  end

  it 'preserves unusual names including evaluator setup methods' do
    sources = [:extend, :initialize, :class, :pending?, :'data-from-x']
    klass = Class.new(RHDL::HDL::Component) do
      include RHDL::DSL::Sequential

      input :clk
      sources.each_with_index do |source, index|
        input source, width: 9
        wire :"result_#{index}", width: 9
        sequential clock: :clk do
          __send__(:"result_#{index}") <= __send__(source)
        end
      end
    end
    dut = RubyReference.build(klass)
    sources.each_with_index { |pin, i| dut.poke(pin, 0x100 + i) }
    dut.poke(:clk, 1).commit
    expect(sources.each_index.map { |i| dut.read_reg(:"result_#{i}") }).to eq((256..260).to_a)
  end
end
