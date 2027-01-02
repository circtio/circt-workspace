# frozen_string_literal: true

require 'spec_helper'
require 'circt'

RSpec.describe 'Legacy combinational behavior helpers' do
  def compare(component, top, vectors, *outputs)
    design = CIRCT.compile(component, frontend: :ruby, top: top, fresh: true)
    reference = CIRCT::Test.check(RubyReference.build(component), vectors)
    CIRCT::Session.open(design, backend: :interpreter) do |session|
      expect(CIRCT::Test.check(session, vectors)).to eq(reference)
    end
    outputs.each do |name|
      sites = design.debug_map.resolve(name)
      expect(sites.map { |site| File.basename(site.file) }).to include(File.basename(__FILE__))
    end
    design
  end

  def expect_source(design, sink, pin, assignment)
    index = File.readlines(__FILE__).index { |line| line.strip == assignment }
    driver = design.firrtl.lines.find { |line| line.strip.start_with?("connect #{sink}, ") }
    expect(driver).to include("#{File.basename(__FILE__)} #{index + 1}:1]")
    locations = design.debug_map.resolve(pin).map { |site| [File.basename(site.file), site.line] }
    expect(locations).to include([File.basename(__FILE__), index + 1])
  end

  it 'maps dotted and flipped bundle fields to their public pins' do
    stream = Class.new(CIRCT::Sim::Bundle) do
      field :data, width: 4, direction: :output
      field :valid, direction: :output
      field :ready, direction: :input
    end
    bridge = Class.new(CIRCT::Component) do
      input_bundle :tx, stream
      output_bundle :rx, stream
      output :echo, width: 4
      behavior do
        raise 'Missing bundle field' unless tx.field?(:data) && rx.respond_to?(:data)
        raise 'Wrong flipped direction' unless tx.field_direction(:data) == :output && rx.field_direction(:ready) == :output

        tx.data <= ~rx.data
        tx.valid <= rx.to_h.fetch(:valid)
        rx.ready <= tx.ready
        echo <= tx.to_h.fetch(:data)
      end
    end
    vectors = [0, 7, 15].product([0, 1], [0, 1]).map do |data, valid, ready|
      { inputs: { rx_data: data, rx_valid: valid, tx_ready: ready },
        outputs: { tx_data: data ^ 15, tx_valid: valid, rx_ready: ready, echo: data ^ 15 } }
    end
    design = compare(bridge, 'BundleBridge', vectors, :echo)
    expect_source(design, 'tx.data', :tx_data, 'tx.data <= ~rx.data')
    expect_source(design, 'tx.valid', :tx_valid, 'tx.valid <= rx.to_h.fetch(:valid)')
    expect_source(design, 'rx.ready', :rx_ready, 'rx.ready <= tx.ready')
  end

  it 'iterates lanes, applies indexed writes over defaults, and clamps out of range addresses' do
    scatter = Class.new(CIRCT::Component) do
      parameter :lanes, default: 3
      input_vec :words, count: :lanes, width: 4
      input :index, width: 2
      input :override, width: 4
      output_vec :result, count: :lanes, width: 4
      output :checksum, width: 4
      output :before_override, width: 4
      behavior do
        raise 'Invalid vector dimensions' unless words.length == result.count && words.element_width == 4

        words.each_with_index { |word, i| result[i] = word + 1 }
        before_override <= result[index]
        result[index] = override
        parity = lit(0, width: 4)
        words.each { |word| parity = parity ^ word }
        checksum <= parity ^ words[-1] ^ words[4]
      end
    end

    vectors = (0..3).to_a.product([0, 7, 15]).map do |index, value|
      outputs = { result_0: 0, result_1: 4, result_2: 6, checksum: 3 }
      lane = :"result_#{[index, 2].min}"
      outputs[:before_override] = outputs.fetch(lane)
      outputs[lane] = value
      { inputs: { words_0: 15, words_1: 3, words_2: 5, index: index, override: value }, outputs: outputs }
    end
    design = compare(scatter, 'ArrayScatter', vectors, :checksum)
    expect_source(design, 'before_override', :before_override, 'before_override <= result[index]')
    3.times { |i| expect_source(design, "result[#{i}]", :"result_#{i}", 'result[index] = override') }
  end

  it 'rejects storage implied by partial writes to a combinational vector' do
    latch = Class.new(CIRCT::Component) do
      input :index
      input :data
      output_vec :result, count: 2
      behavior { result[index] = data }
    end
    expect { latch.to_circt_design(top_name: 'IncompleteScatter') }
      .to raise_error(ArgumentError, /combinational default for result_0/)
  end

  it 'preserves default lanes inside a conditional vector update' do
    route = Class.new(CIRCT::Component) do
      input :enabled
      input :index
      input :data, width: 4
      output_vec :dest, count: 2, width: 4
      behavior do
        case_of enabled do |c|
          c.when(1) do
            dest[0] = 1
            dest[1] = 2
            dest[index] = data
          end
          c.default do
            dest[0] = 0
            dest[1] = 0
          end
        end
      end
    end
    vectors = [0, 1].product([0, 1], [0, 7, 15]).map do |enabled, index, data|
      outputs = { dest_0: enabled, dest_1: enabled * 2 }
      outputs[:"dest_#{index}"] = data if enabled == 1
      { inputs: { enabled: enabled, index: index, data: data }, outputs: outputs }
    end
    compare(route, 'ConditionalUpdate', vectors)
  end

  it 'reads internal vector assignments within one combinational evaluation' do
    select = Class.new(CIRCT::Component) do
      input :index, width: 2
      input :a, width: 4
      vec :stages, count: 3, width: 4
      output :y, width: 4
      behavior do
        stages.count.times { |i| stages[i] = a + i + 1 }
        y <= stages[index]
      end
    end
    vectors = (0..3).to_a.product([0, 3, 15]).map do |index, a|
      { inputs: { index: index, a: a }, outputs: { y: (a + [index, 2].min + 1) & 15 } }
    end
    compare(select, 'ArraySelect', vectors, :y)
  end

  [false, true].each do |explicit_behavior|
    it "keeps arm priority, nested writes and user origins with #{explicit_behavior ? 'explicit' : 'built-in'} behavior" do
      decoder = Class.new(CIRCT::Component) do
        include CIRCT::DSL::Behavior if explicit_behavior
        input :sel, width: 2
        output :priority, width: 8
        output :nested, width: 8
        output :rebound, width: 8
        behavior do
          if_chain do |arms|
            arms.when_cond(sel < 2) { priority <= 1 }
            arms.when_cond(sel < 3) { priority <= 0xac }
            arms.else_do { priority <= 0xcd }
          end

          case_of sel do |outer|
            outer.default { nested <= 0x83 }
            outer.when([0, 1]) do
              if_chain do |inner|
                inner.when_cond(sel == 0) { nested <= 0x11 }
                inner.else_do { nested <= 0x92 }
              end
            end
          end

          selected = sel == 1
          if_chain do
            when_cond(selected) do
              rebound <= 0x108
              rebound <= rebound + 2
            end
            else_do { rebound <= -2 }
          end
        end
      end
      vectors = [0, 1, 2, 3, 1].map do |sel|
        { inputs: { sel: sel },
          outputs: { priority: [1, 1, 0xac, 0xcd].fetch(sel), nested: [0x11, 0x92, 0x83, 0x83].fetch(sel),
                     rebound: sel == 1 ? 10 : 254 } }
      end
      design = compare(decoder, 'NestedDecoder', vectors)
      origins = { priority: 'arms.else_do { priority <= 0xcd }', nested: 'inner.else_do { nested <= 0x92 }',
                  rebound: 'else_do { rebound <= -2 }' }
      origins.each { |name, statement| expect_source(design, name, name, statement) }
      next unless explicit_behavior

      definition = decoder.elaborate
      origins.each do |name, statement|
        port = definition.ports.fetch(name)
        file, line = definition.drivers.fetch(port.id).last.last
        expect(File.basename(file)).to eq(File.basename(__FILE__))
        expect(File.readlines(file).fetch(line - 1).strip).to eq(statement)
      end
    end

    it "uses one result width for both arms with #{explicit_behavior ? 'explicit' : 'built-in'} behavior" do
      selector = Class.new(CIRCT::Component) do
        include CIRCT::DSL::Behavior if explicit_behavior
        input :sel
        output :joined, width: 9
        output :sized, width: 8
        output :negative, width: 8
        output :fallback, width: 8
        output :guarded, width: 8
        output :decoded, width: 9
        output :masked, width: 4
        behavior do
          joined <= cat(lit(1, width: 1), mux(sel, 1, 0xcf))
          sized <= mux(sel, lit(-1, width: 4), 0xcf)
          negative <= mux(sel, -1, 0xcf)
          fallback <= if_else(sel, 0xcf, -2)
          guarded <= lit(0xcf, width: 8).when_true(sel).otherwise(-1)
          decoded <= cat(lit(1, width: 1), case_select(sel, { 1 => lit(1, width: 1) }, default: 0xcf))
          masked <= case_expr(sel, { 1 => -2 }, default: 0xcf, width: 8)
        end
      end
      vectors = [
        { inputs: { sel: 0 }, outputs: { joined: 0x1cf, sized: 0xcf, negative: 0xcf, fallback: 254,
                                        guarded: 255, decoded: 0x1cf, masked: 15 } },
        { inputs: { sel: 1 }, outputs: { joined: 0x101, sized: 15, negative: 255, fallback: 0xcf,
                                        guarded: 0xcf, decoded: 0x101, masked: 14 } }
      ]
      compare(selector, 'MuxSizing', vectors, :joined, :sized, :negative, :decoded)
    end

    it "preserves grouped cases, output defaults and priority with #{explicit_behavior ? 'explicit' : 'built-in'} behavior" do
      decoder = Class.new(CIRCT::Component) do
        include CIRCT::DSL::Behavior if explicit_behavior
        input :sel, width: 2
        input :a, width: 4
        output :value, width: 4
        output :valid
        output :choice, width: 4
        output :flag
        behavior do
          shifted = local(:shifted, a[2..0].concat(lit(0, width: 1)), width: 4)
          case_of sel do |branches|
            branches.when(5) { value <= 7 }
            branches.when([0, 1]) do
              value <= shifted
              valid <= 1
            end
            branches.when(1) { value <= 15 }
            branches.when(2) { value <= ~a }
            branches.default do
              value <= 0
              valid <= 0
            end
          end

          if_chain do |branches|
            branches.when_cond(a == 0) { choice <= 13 }
            branches.when_cond(sel < 2) do
              choice <= a
              flag <= 1
            end
            branches.else_do { choice <= a + 1 }
          end
        end
      end

      vectors = (0..3).to_a.product([0, 6, 10, 15]).map do |sel, a|
        value = [(a << 1) & 15, (a << 1) & 15, 15 ^ a, 0].fetch(sel)
        choice = a.zero? ? 13 : (sel < 2 ? a : (a + 1) & 15)
        valid = sel < 2 ? 1 : 0
        { inputs: { sel: sel, a: a }, outputs: { value: value, valid: valid, choice: choice, flag: valid } }
      end
      compare(decoder, 'BranchDecoder', vectors, :value, :choice)
    end

    it "compiles literal-left and conditional expressions with #{explicit_behavior ? 'explicit' : 'built-in'} behavior" do
      mapper = Class.new(CIRCT::Component) do
        include CIRCT::DSL::Behavior if explicit_behavior
        input :a, width: 4
        input :enable
        output :y, width: 5
        output :gated, width: 4
        4.times { |i| output :"bit_#{i}" }
        behavior do
          sum = 3 + a
          y <= sum.when_true(enable).otherwise(1)
          gated <= a.when_true(enable)
          each_bit(a) do |bit, i|
            output_set("bit_#{i}", bit ^ input_val(:enable))
          end
        end
      end

      vectors = [0, 1].product([0, 6, 15]).map do |enable, a|
        outputs = { y: enable.zero? ? 1 : a + 3, gated: enable.zero? ? 0 : a }
        4.times { |i| outputs[:"bit_#{i}"] = a[i] ^ enable }
        { inputs: { a: a, enable: enable }, outputs: outputs }
      end
      compare(mapper, 'ConditionalBits', vectors, :bit_3)
    end
  end
end
