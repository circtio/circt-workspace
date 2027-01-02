# frozen_string_literal: true

require 'spec_helper'
require 'circt'
require 'circt/sim/arcilator'
require 'open3'
require 'tmpdir'

RSpec.describe 'FIRRTL expression semantics' do
  # Exercise the generator used by real hardware, then drive firtool's
  # SystemVerilog from Icarus with independently calculated expectations.
  def render(inputs, outputs, &logic)
    component = Class.new(CIRCT::Component) do
      inputs.each { |pin, bits| input pin, width: bits }
      outputs.each { |pin, bits| output pin, width: bits }
      behavior(&logic)
    end
    component.export(:firrtl, top_name: 'dut')
  end

  def check(inputs, outputs, vectors, logic)
    fir = render(inputs, outputs, &logic)
    sv, err, status = Open3.capture3('firtool', '--format=fir', '-o', '-', '-', stdin_data: fir)
    expect(status).to be_success, err
    skip 'Icarus Verilog is required' unless HdlToolchain.iverilog_available?

    Dir.mktmpdir do |dir|
      run = NetlistHelper.run_behavior_simulation(
        sv, module_name: 'dut', base_dir: dir, inputs: inputs, outputs: outputs,
        test_vectors: vectors.map { |values| { inputs: inputs.keys.zip(values).to_h } }
      )
      expect(run[:success]).to be(true), run[:error]
      vectors.each_with_index do |args, index|
        expect(run[:results][index]).to eq(yield(*args)), "Unexpected result for #{args.inspect}"
      end
    end
  end

  let(:pairs) { (0...16).to_a.repeated_permutation(2).to_a }

  it 'truncates each intermediate before concatenation, comparison and zero extension' do
    logic = proc do
      sum = a.add_wrap(b)
      diff = a - b
      product = (a * b).resize(4)
      words <= cat(sum, diff, product)
      wrapped <= (sum < a)
      widened <= diff.resize(8)
      sliced <= product.pad(7)[2...7]
    end
    check({ a: 4, b: 4 }, { words: 12, wrapped: 1, widened: 8, sliced: 5 }, pairs, logic) do |x, y|
      s = (x + y) & 15
      d = (x - y) & 15
      p = (x * y) & 15
      { words: (s << 8) | (d << 4) | p, wrapped: s < x ? 1 : 0, widened: d, sliced: p >> 2 }
    end
  end

  it 'respects two’s-complement operands, including signed overflow, remainder and division by zero' do
    logic = proc do
      signed_q <= a.divs(b)
      signed_r <= a.mods(b)
      unsigned_q <= a / b
      unsigned_r <= a % b
      signed_lt <= a.slt(b)
      neg <= -a
    end
    outputs = { signed_q: 4, signed_r: 4, unsigned_q: 4, unsigned_r: 4, signed_lt: 1, neg: 4 }
    check({ a: 4, b: 4 }, outputs, pairs, logic) do |x, y|
      u, v = [x, y].map { |n| n < 8 ? n : n - 16 }
      q = v.zero? ? 0 : (u.to_f / v).truncate
      { signed_q: q & 15, signed_r: v.zero? ? 0 : (u - q * v) & 15,
        unsigned_q: y.zero? ? 0 : x / y, unsigned_r: y.zero? ? 0 : x % y,
        signed_lt: u < v ? 1 : 0, neg: -x & 15 }
    end
  end

  it 'keeps 32-bit and 64-bit left shifts at machine width for WebAssembly' do
    fir = render({ word: 32, double: 64, count: 32 }, { lo: 32, hi: 64 }) do
      lo <= (word << count)
      hi <= (double << count)
    end
    design = CIRCT.compile(fir, frontend: :firrtl, top: 'dut')
    shifts = design.operations.select { |op| op.name == 'comb.shl' }
    expect(shifts.map { |op| op.results.fetch(0).width }).to contain_exactly(32, 64)
    CIRCT::Session.open(design, backend: :arcilator) do |sim|
      sim.poke(:word, 1).poke(:double, 1)
      [0, 31, 32, 63, 64, 0x80000000].each do |n|
        sim.poke(:count, n).evaluate
        sim.expect(:lo, n < 32 ? 1 << n : 0).expect(:hi, n < 64 ? 1 << n : 0)
      end
    end
  end

  it 'preserves overshifts without constructing an exponential-width dshl' do
    logic = proc do
      lsh <= (a << count)
      rsh <= (a >> count)
      ash <= a.shrs(count)
    end
    vectors = [3, 9].product([0, 1, 3, 4, 7, 32, 0x80000000])
    check({ a: 4, count: 32 }, { lsh: 4, rsh: 4, ash: 4 }, vectors, logic) do |x, n|
      amount = [n, 4].min
      { lsh: (x << amount) & 15, rsh: x >> amount, ash: ((x < 8 ? x : x - 16) >> amount) & 15 }
    end
  end

  it 'matches Ruby binary operations in Arcilator at 8-bit boundaries' do
    signed = { shrs: :'>>>', divs: :divs, mods: :mods, slt: :slt, sle: :sle, sgt: :sgt, sge: :sge }
    operators = %i[+ - * / % << >> == != >= <= < > & | ^] + signed.values
    outputs = operators.each_index.to_h { |i| [:"y#{i}", 8] }
    source = render({ a: 8, b: 8 }, outputs) do
      operators.each_with_index do |op, i|
        self[:"y#{i}"] <= a.public_send(signed.key(op) || op, b)
      end
    end
    design = CIRCT.compile(source, frontend: :firrtl, top: 'dut')
    vectors = [0, 1, 2, 7, 8, 9, 127, 128, 129, 254, 255]
    CIRCT::Session.open(design, backend: :arcilator) do |sim|
      vectors.product(vectors).each do |x, y|
        sim.poke(:a, x).poke(:b, y).evaluate
        operators.each_with_index do |op, i|
          u = x < 128 ? x : x - 256
          v = y < 128 ? y : y - 256
          value = case op
                  when :'>>>' then u >> y
                  when :divs then v.zero? ? 0 : (u.to_f / v).truncate
                  when :mods then v.zero? ? 0 : u.remainder(v)
                  when :slt then u < v
                  when :sle then u <= v
                  when :sgt then u > v
                  when :sge then u >= v
                  when :/, :% then y.zero? ? 0 : x.public_send(op, y)
                  else x.public_send(op, y)
                  end
          expected = value.is_a?(Integer) ? value & 255 : (value ? 1 : 0)
          expect(sim.peek("y#{i}")).to eq(expected), "Unexpected result for #{x} #{op} #{y}"
        end
      end
    end
  end

  it 'uses all condition bits for logical not and reductions and preserves case priority' do
    logic = proc do
      decode <= case_expr(a, { [1, 2] => lit(-1, width: 3), [2, 3] => lit(25, width: 5) }, width: 4)
      zero <= !a
      parity <= a.reduce_xor
      any_set <= a.reduce_or
      all_set <= a.reduce_and
    end
    outputs = { decode: 4, zero: 1, parity: 1, any_set: 1, all_set: 1 }
    check({ a: 4 }, outputs, (0...16).map { |x| [x] }, logic) do |x|
      { decode: { 1 => 7, 2 => 7, 3 => 9 }.fetch(x, 0), zero: x.zero? ? 1 : 0,
        parity: x.digits(2).sum & 1, any_set: x.zero? ? 0 : 1, all_set: x == 15 ? 1 : 0 }
    end
  end

  def check_cases(component, expected, **inputs)
    reference = RubyReference.build(component)
    design = CIRCT.compile(component, frontend: :ruby, top: 'CaseCheck', fresh: true)
    CIRCT::Session.open(design, backend: :interpreter) do |sim|
      inputs.each do |name, value|
        reference.set_input(name, value)
        sim.poke(name, value)
      end
      expected.each_with_index do |value, selector|
        reference.set_input(:selector, selector)
        reference.propagate
        sim.poke(:selector, selector).evaluate
        aggregate_failures("selector=#{selector}") do
          expect(reference.get_output(:q)).to eq(value)
          expect(sim.peek(:q)).to eq(value)
        end
      end
    end
  end

  context 'local expressions' do
    def check_locals(expected, &behavior)
      component = Class.new(CIRCT::Component) do
        input :selector, width: 2
        input :data, width: 8
        output :q, width: 20
      end
      component.behavior(&behavior)
      check_cases(component, expected, data: 254)
    end

    it 'uses the expression width for a named local, even when its current value is zero' do
      check_locals([4, 5, 6, 7]) do
        local(:word, selector)
        q <= cat(lit(1, width: 1), word)
      end
    end

    it 'keeps the wider addend and carry for local and literal additions' do
      check_locals((0..3).map { |n| ((254 + n) << 9) | 257 }) do
        word = local(:word, selector, width: 2)
        q <= cat(word + data, lit(3, width: 2) + data)
      end
    end

    it 'wraps shifts before a wider output observes the result' do
      check_locals([6, 4, 0, 0]) do
        word = local(:word, lit(3, width: 2), width: 2)
        q <= (word << selector) + (lit(3, width: 2) << selector)
      end
    end

    it 'resolves a dynamic index into named and literal operands' do
      check_locals([1, 2, 1, 2]) do
        word = local(:word, lit(10, width: 4), width: 4)
        q <= cat(word[selector], lit(5, width: 4)[selector])
      end
    end

    it 'supports both spellings of inclusive comparisons inside an assignment' do
      check_locals([2, 7, 15, 13]) do
        word = local(:word, selector, width: 2)
        q <= cat(word >= 2, lit(1, width: 2) <= word, word.ule(2), word.uge(1))
      end
    end

    it 'uses the integer operand width for multiplication and bitwise operations' do
      check_locals((0..3).map { |n| (1 << 8) | ((n * 2) << 4) | (n | 8) }) do
        word = local(:word, selector, width: 2)
        q <= cat(lit(1, width: 1), word * 2, word | 8)
      end
    end

    it 'keeps local values and slices independent across frames of one definition' do
      component = Class.new(CIRCT::Component) do
        input :d, width: 3
        output :low, width: 2
        output :left, width: 4
        output :right, width: 4
        output :masked, width: 3
        behavior do
          word = local(:word, d, width: 3)
          low <= word[1..0]
          left <= 1 + word
          right <= word + true
          masked <= word & false
        end
      end
      definition = component.elaborate
      first, second = Array.new(2) { component.from_definition(definition) }
      first.poke(:d, 5).evaluate
      8.times { |i| second.poke(:d, i).evaluate }
      expect(%i[low left right masked].map { |key| first.peek(key) }).to eq([1, 6, 6, 0])
      expect(second.peek(:low)).to eq(3)
    end
  end

  it 'keeps unreachable case_select labels from aliasing representable values' do
    component = Class.new(CIRCT::Component) do
      input :selector, width: 2
      output :q, width: 8
      behavior { q <= case_select(selector, { 4 => 51, -1 => 17, [1, 2] => 0, 2 => 7 }, default: 68) }
    end
    check_cases(component, [68, 0, 0, 68])
  end

  it 'keeps the wider operand and carry bit when adding to a case result' do
    component = Class.new(CIRCT::Component) do
      input :selector
      input :data, width: 8
      output :q, width: 10
      behavior do
        decoded = case_select(selector, { 0 => 1 }, default: 0)
        q <= cat(lit(1, width: 1), decoded + data)
      end
    end
    check_cases(component, [763, 762], data: 250)
  end

  it 'supports both inclusive comparisons of a case result inside an output assignment' do
    component = Class.new(CIRCT::Component) do
      input :selector, width: 2
      output :q, width: 2
      behavior do
        decoded = case_select(selector, { 0 => 1, 1 => 2 }, default: 0)
        q <= cat(mux(decoded >= 1, 1, 0), decoded <= 1)
      end
    end
    check_cases(component, [3, 2, 1, 1])
  end

  it 'wraps a shift to the case result width before widening the output' do
    component = Class.new(CIRCT::Component) do
      input :selector, width: 2
      output :q, width: 8
      behavior { q <= (case_select(selector, { 0 => 1, 1 => 3 }, default: 2) << 1) }
    end
    check_cases(component, [2, 2, 0, 0])
  end

  it 'uses a case result both as a dynamically indexed word and as a bit index' do
    component = Class.new(CIRCT::Component) do
      input :selector, width: 2
      input :data, width: 8
      output :q, width: 2
      behavior do
        decoded = case_select(selector, { 0 => 1, 1 => 2 }, default: 8)
        q <= cat(decoded[selector], data[decoded])
      end
    end
    check_cases(component, [3, 2, 0, 2], data: 2)
  end

  it 'wraps each selected branch and default before extending to the case result width' do
    component = Class.new(CIRCT::Component) do
      input :selector, width: 2
      output :q, width: 16
      behavior do
        delta = lit(0, width: 2) - selector
        inferred = case_select(selector, { [1, 2] => delta }, default: lit(0, width: 8))
        explicit = case_expr(selector, { 0 => 0 }, default: delta, width: 8)
        q <= cat(inferred, explicit)
      end
    end
    check_cases(component, [0, 0x0303, 0x0202, 1])
  end

  it 'wraps subtraction to the wider operand before extension or another operation' do
    component = Class.new(CIRCT::Component) do
      input :left, width: 2
      input :right, width: 4
      %i[direct reversed from_case from_local chained compared].each { |name| output name, width: 8 }
      behavior do
        saved = local(:saved_left, left, width: 2)
        selected = case_select(left, { 0 => 0 }, default: left)
        direct <= left - right
        reversed <= right - left
        from_case <= selected - right
        from_local <= saved - right
        chained <= (left - right) + right
        compared <= ((saved - right) > 7)
      end
    end
    reference = RubyReference.build(component)
    design = CIRCT.compile(component, frontend: :ruby, top: 'SubtractCheck', fresh: true)
    CIRCT::Session.open(design, backend: :interpreter) do |sim|
      (0...4).to_a.product((0...16).to_a).each do |left, right|
        reference.set_input(:left, left)
        reference.set_input(:right, right)
        reference.propagate
        sim.poke(:left, left).poke(:right, right).evaluate
        diff = (left - right) & 15
        expected = { direct: diff, reversed: (right - left) & 15, from_case: diff, from_local: diff,
                     chained: diff + right, compared: diff >= 8 ? 1 : 0 }
        aggregate_failures("left=#{left} right=#{right}") do
          expect(expected.keys.to_h { |name| [name, reference.get_output(name)] }).to eq(expected)
          expect(expected.keys.to_h { |name| [name, sim.peek(name)] }).to eq(expected)
        end
      end
    end
  end

  it 'wraps the selector expression to its hardware width without wrapping labels' do
    component = Class.new(CIRCT::Component) do
      input :selector, width: 2
      output :q, width: 4
      behavior do
        index = lit(0, width: 2) - selector
        q <= case_select(index, { -1 => 1, 3 => 7, 2 => 9 }, default: 2)
      end
    end
    check_cases(component, [2, 7, 9, 2])
  end

  it 'uses the first matching grouped case, masks the result and selects the default on a miss' do
    component = Class.new(CIRCT::Component) do
      input :selector, width: 2
      output :q, width: 8
      behavior do
        decoded = case_expr(selector, { [4, 1, -1] => 0x1d, [1, 2] => 0x20 }, default: 0x17, width: 4)
        q <= cat(lit(1, width: 1), decoded)
      end
    end
    check_cases(component, [0x17, 0x1d, 0x10, 0x17])
  end

  it 'preserves case result widths even when all labels are unreachable' do
    component = Class.new(CIRCT::Component) do
      input :selector, width: 2
      output :q, width: 8
      behavior do
        inferred = case_select(selector, { 4 => 7 }, default: 1)
        padded = case_expr(selector, {}, default: 0, width: 2)
        trimmed = case_expr(selector, { [-1, 4] => 3 }, default: 6, width: 2)
        q <= cat(lit(1, width: 1), inferred, padded, trimmed)
      end
    end
    check_cases(component, [0x92] * 4)
  end

  it 'does not wrap grouped case labels to the selector width' do
    source = render({ selector: 2 }, { q: 2 }) do
      q <= case_select(selector, { [4, 1, -1] => 3 }, default: 1)
    end
    design = CIRCT.compile(source, frontend: :firrtl)
    CIRCT::Session.open(design, backend: :interpreter) do |sim|
      [1, 3, 1, 1].each_with_index { |value, i| sim.poke(:selector, i).evaluate.expect(:q, value) }
    end
  end

  it 'shares common subexpressions and does not build exponentially large FIRRTL' do
    fir = render({ a: 4 }, { y: 4 }) do
      y <= 40.times.reduce(a) { |node, _| node.add_wrap(node) }
    end
    expect(fir.scan('add(').length).to eq(40)
    expect(fir.bytesize).to be < 10_000
  end

  it 'shares selectors and results across multi-key case branches' do
    fir = render({ a: 4, b: 4 }, { y: 4 }) do
      selector = a.add_wrap(b)
      value = (a * b).resize(4)
      y <= case_select(selector, { [0, 1, 2] => value, 3 => a }, default: b)
    end
    expect(fir.scan('add(').length).to eq(1)
    expect(fir.scan('mul(').length).to eq(1)
  end

  it 'rejects invalid widths before passing malformed text to firtool' do
    [-1, -8, 'many'].each do |width|
      expect { render({}, { y: width }) { y <= 1 } }.to raise_error(ArgumentError, /width/i)
    end
  end
end
