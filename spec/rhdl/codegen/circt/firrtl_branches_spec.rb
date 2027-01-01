# frozen_string_literal: true

require 'spec_helper'
require 'circt'

RSpec.describe 'Legacy combinational behavior helpers' do
  def compare(component, top, vectors, *outputs)
    design = CIRCT.compile(component, frontend: :ruby, top: top, fresh: true)
    reference = CIRCT::Test.check(component.new('reference'), vectors)
    CIRCT::Session.open(design, backend: :interpreter) do |session|
      expect(CIRCT::Test.check(session, vectors)).to eq(reference)
    end
    outputs.each do |name|
      sites = design.debug_map.resolve(name)
      expect(sites.map { |site| File.basename(site.file) }).to include(File.basename(__FILE__))
    end
  end

  [false, true].each do |explicit_behavior|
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
