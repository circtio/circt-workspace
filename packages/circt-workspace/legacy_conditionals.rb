# frozen_string_literal: true

# The short spec samples this same clocked generator. The installed SDK
# matrix checks every byte, both selectors and both clock phases.
require 'circt/dsl'

module LegacyConditionals
  module_function

  def clocked
    Class.new(CIRCT::SequentialComponent) do
      include CIRCT::DSL::Sequential

      input :clk
      input :flag
      input :sel
      input :a, width: 8
      %i[joined other table integer_case sized negative mask].each { |name| output name, width: 9 }
      %i[raw guarded computed incremented sized_mask].each { |name| output name, width: 8 }
      sequential clock: :clk do
        joined <= cat(flag, mux(sel, 1, a))
        other <= cat(flag, if_else(sel, 1, a))
        table <= cat(flag, case_select(sel, { 1 => lit(1, width: 1) }, default: a))
        integer_case <= cat(flag, case_select(sel, { 1 => 1 }, default: 0))
        sized <= cat(flag, mux(sel, lit(1, width: 8), a))
        negative <= cat(flag, mux(sel, -1, a))
        mask <= cat(flag, mux(sel, lit(-1, width: 8), a))
        raw <= -1
        guarded <= a.when_true(sel).otherwise(-1)
        computed <= (a ^ 1).when_true(sel).otherwise(-1)
        incremented <= (a + lit(1, width: 8)).when_true(sel).otherwise(-1)
        sized_mask <= lit(-1, width: 8)
      end
    end
  end

  def clocked_vectors
    # Alternate the selector at each edge, then hold it fixed while sweeping
    # the byte. A misplaced concatenation flag exposes an incorrect width.
    bytes = (0..255).to_a
    alternating = bytes.product([0, 1]).map { |a, sel| [0, sel, a] }
    sweep = [1, 0].product([0, 1], bytes)
    before = {}
    (alternating + sweep).flat_map do |flag, sel, a|
      arm = sel.zero? ? a : 1
      bit = (flag << 1) | (arm & 1)
      prefix = flag << 8
      # Bare -1 is one bit wide in clocked expressions. A sized -1 fills
      # its declared width. The low clock phase must retain the prior row.
      expected = {
        joined: bit, other: bit, table: bit, integer_case: prefix | sel,
        sized: prefix | arm, negative: bit, mask: prefix | (sel.zero? ? a : 255),
        raw: 1, guarded: sel.zero? ? 1 : a, computed: sel.zero? ? 1 : a ^ 1,
        incremented: sel.zero? ? 1 : (a + 1) & 255, sized_mask: 255
      }
      low = { inputs: { clk: 0, flag: flag, sel: sel, a: a }, outputs: before }
      before = expected
      [low, { inputs: { clk: 1 }, commit: true, outputs: expected }]
    end
  end

  def combinational(explicit:)
    Class.new(CIRCT::Component) do
      include CIRCT::DSL::Behavior if explicit
      input :sel, width: 2
      input :narrow, width: 3
      input :wide, width: 12
      output :picked, width: 12
      output :selected, width: 12
      output :nibble, width: 4
      output :forwarded, width: 12
      behavior do
        picked <= mux(sel == 0, narrow, wide)
        selected <= case_select(sel, { 0 => narrow, 1 => wide, 2 => -2 }, default: 0xa55)
        case_of sel do |arms|
          arms.when([0, 1]) do
            nibble <= wide
            nibble <= nibble + narrow
            forwarded <= nibble
          end
          arms.when(2) do
            nibble <= -3
            forwarded <= nibble
          end
          arms.default do
            nibble <= narrow
            forwarded <= narrow
          end
        end
      end
    end
  end

  def combinational_vectors
    boundaries = [0, 1, 7, 15, 16, 0x7ff, 0x800, 0xfff]
    (0..3).to_a.product((0..7).to_a, boundaries).map do |sel, narrow, wide|
      sum = (wide + narrow) & 15
      nibble = [sum, sum, 13, narrow].fetch(sel)
      { inputs: { sel: sel, narrow: narrow, wide: wide },
        outputs: { picked: sel.zero? ? narrow : wide, selected: [narrow, wide, 0xffe, 0xa55].fetch(sel),
                   nibble: nibble, forwarded: nibble } }
    end
  end

  def each
    yield 'ClockedChoices', clocked, clocked_vectors
    vectors = combinational_vectors
    yield 'DefaultBehavior', combinational(explicit: false), vectors
    yield 'ExplicitBehavior', combinational(explicit: true), vectors
  end
end
