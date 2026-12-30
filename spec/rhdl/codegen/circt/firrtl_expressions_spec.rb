# frozen_string_literal: true

require 'spec_helper'
require 'circt'
require 'circt/sim/arcilator'
require 'open3'
require 'tmpdir'

RSpec.describe RHDL::Codegen::CIRCT::FIRRTL do
  let(:ir) { RHDL::Codegen::CIRCT::IR }

  def render(inputs, outputs)
    ports = inputs.map { |n, w| ir::Port.new(name: n, direction: :in, width: w) }
    outputs.each { |n, v| ports << ir::Port.new(name: n, direction: :out, width: v.width) }
    assigns = outputs.map { |n, v| ir::Assign.new(target: n, expr: v) }
    mod = ir::ModuleOp.new(name: 'dut', ports: ports, nets: [], regs: [], assigns: assigns, processes: [])
    described_class.generate(mod)
  end

  def check(inputs, outputs, vectors)
    fir = render(inputs, outputs)
    sv, err, status = Open3.capture3('firtool', '--format=fir', '-o', '-', '-', stdin_data: fir)
    expect(status).to be_success, err
    skip 'Icarus Verilog is required' unless HdlToolchain.iverilog_available?

    Dir.mktmpdir do |dir|
      run = NetlistHelper.run_behavior_simulation(
        sv, module_name: 'dut', base_dir: dir, inputs: inputs, outputs: outputs.transform_values(&:width),
        test_vectors: vectors.map { |values| { inputs: inputs.keys.zip(values).to_h } }
      )
      expect(run[:success]).to be(true), run[:error]
      vectors.each_with_index do |args, index|
        expect(run[:results][index]).to eq(yield(*args)), "Unexpected result for #{args.inspect}"
      end
    end
  end

  def bin(op, lhs, rhs, width)
    ir::BinaryOp.new(op: op, left: lhs, right: rhs, width: width)
  end

  let(:a) { ir::Signal.new(name: :a, width: 4) }
  let(:b) { ir::Signal.new(name: :b, width: 4) }
  let(:pairs) { (0...16).to_a.repeated_permutation(2).to_a }

  it 'truncates each intermediate before concatenation, comparison and zero extension' do
    sum = bin(:+, a, b, 4)
    diff = bin(:-, a, b, 4)
    product = bin(:*, a, b, 4)
    outputs = {
      words: ir::Concat.new(parts: [sum, diff, product], width: 12),
      wrapped: bin(:<, sum, a, 1),
      widened: ir::Resize.new(expr: diff, width: 8),
      sliced: ir::Slice.new(base: product, range: 2...7, width: 5)
    }
    check({ a: 4, b: 4 }, outputs, pairs) do |x, y|
      s = (x + y) & 15
      d = (x - y) & 15
      p = (x * y) & 15
      { words: (s << 8) | (d << 4) | p, wrapped: s < x ? 1 : 0, widened: d, sliced: p >> 2 }
    end
  end

  it 'respects two’s-complement operands, including signed overflow, remainder and division by zero' do
    outputs = {
      signed_q: bin(:divs, a, b, 4), signed_r: bin(:mods, a, b, 4),
      unsigned_q: bin(:/, a, b, 4), unsigned_r: bin(:%, a, b, 4),
      signed_lt: bin(:slt, a, b, 1),
      neg: ir::UnaryOp.new(op: :-, operand: a, width: 4)
    }
    check({ a: 4, b: 4 }, outputs, pairs) do |x, y|
      u, v = [x, y].map { |n| n < 8 ? n : n - 16 }
      q = v.zero? ? 0 : (u.to_f / v).truncate
      { signed_q: q & 15, signed_r: v.zero? ? 0 : (u - q * v) & 15,
        unsigned_q: y.zero? ? 0 : x / y, unsigned_r: y.zero? ? 0 : x % y,
        signed_lt: u < v ? 1 : 0, neg: -x & 15 }
    end
  end

  it 'keeps 32-bit and 64-bit left shifts at machine width for WebAssembly' do
    word = ir::Signal.new(name: :word, width: 32)
    double = ir::Signal.new(name: :double, width: 64)
    count = ir::Signal.new(name: :count, width: 32)
    outputs = { lo: bin(:<<, word, count, 32), hi: bin(:<<, double, count, 64) }
    fir = render({ word: 32, double: 64, count: 32 }, outputs)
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
    count = ir::Signal.new(name: :count, width: 32)
    outputs = { lsh: bin(:<<, a, count, 4), rsh: bin(:>>, a, count, 4), ash: bin(:'>>>', a, count, 4) }
    check({ a: 4, count: 32 }, outputs, [3, 9].product([0, 1, 3, 4, 7, 32, 0x80000000])) do |x, n|
      amount = [n, 4].min
      { lsh: (x << amount) & 15, rsh: x >> amount, ash: ((x < 8 ? x : x - 16) >> amount) & 15 }
    end
  end

  it 'matches Ruby binary operations in Arcilator at 8-bit boundaries' do
    left = ir::Signal.new(name: :a, width: 8)
    right = ir::Signal.new(name: :b, width: 8)
    signed = RHDL::DSL::Signed
    operators = %i[+ - * / % << >> == != >= <= < > & | ^] + signed::OPS
    outputs = operators.each_with_index.to_h { |op, i| ["y#{i}", bin(op, left, right, 8)] }
    design = CIRCT.compile(render({ a: 8, b: 8 }, outputs), frontend: :firrtl, top: 'dut')
    vectors = [0, 1, 2, 7, 8, 9, 127, 128, 129, 254, 255]
    CIRCT::Session.open(design, backend: :arcilator) do |sim|
      vectors.product(vectors).each do |x, y|
        sim.poke(:a, x).poke(:b, y).evaluate
        operators.each_with_index do |op, i|
          value = if signed::OPS.include?(op)
                    signed.evaluate(op, x, y, 8) || 0
                  elsif y.zero? && %i[/ %].include?(op)
                    0
                  else
                    x.public_send(op, y)
                  end
          expected = value.is_a?(Integer) ? value & 255 : (value ? 1 : 0)
          expect(sim.peek("y#{i}")).to eq(expected), "Unexpected result for #{x} #{op} #{y}"
        end
      end
    end
  end

  it 'uses all condition bits for logical not and reductions and preserves case priority' do
    decode = ir::Case.new(selector: a, cases: { [1, 2] => ir::Literal.new(value: -1, width: 3),
                                              [2, 3] => ir::Literal.new(value: 25, width: 5) },
                          default: nil, width: 4)
    outputs = { decode: decode, zero: ir::UnaryOp.new(op: :!, operand: a, width: 1),
                parity: ir::UnaryOp.new(op: :reduce_xor, operand: a, width: 1),
                any_set: ir::UnaryOp.new(op: :reduce_or, operand: a, width: 1),
                all_set: ir::UnaryOp.new(op: :reduce_and, operand: a, width: 1) }
    check({ a: 4 }, outputs, (0...16).map { |x| [x] }) do |x|
      { decode: { 1 => 7, 2 => 7, 3 => 9 }.fetch(x, 0), zero: x.zero? ? 1 : 0,
        parity: x.digits(2).sum & 1, any_set: x.zero? ? 0 : 1, all_set: x == 15 ? 1 : 0 }
    end
  end

  def check_cases(component, expected, **inputs)
    reference = component.new('reference')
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

    it 'keeps named values and slices independent of pooled expressions across evaluations' do
      context = RHDL::Sim::BehaviorContext.new(CIRCT::Component.new('reference'))
      original = slice = values = nil
      context.evaluate do
        original = local(:word, lit(5, width: 3), width: 3)
        slice = word[1..0]
        values = [(1 + word).to_i, (word + true).to_i, (word & false).to_i]
      end
      context.evaluate do
        local(:word, lit(0, width: 3), width: 3)
        8.times { (word + 1)[1..0] }
      end
      expect(values).to eq([6, 6, 0])
      expect([original.name, original.value, original.width]).to eq([:word, 5, 3])
      expect([slice.name, slice.value, slice.width]).to eq(['word[1..0]', 1, 2])
      expect(context.word.value).to eq(0)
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
    reference = component.new('reference')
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

  it 'does not wrap grouped IR case labels to the selector width' do
    selector = ir::Signal.new(name: :selector, width: 2)
    decode = ir::Case.new(selector: selector, cases: { [4, 1, -1] => ir::Literal.new(value: 3, width: 2) },
                          default: ir::Literal.new(value: 1, width: 2), width: 2)
    design = CIRCT.compile(render({ selector: 2 }, { q: decode }), frontend: :firrtl)
    CIRCT::Session.open(design, backend: :interpreter) do |sim|
      [1, 3, 1, 1].each_with_index { |value, i| sim.poke(:selector, i).evaluate.expect(:q, value) }
    end
  end

  it 'shares common subexpressions and does not build exponentially large FIRRTL' do
    tree = 40.times.reduce(a) { |node, _| bin(:+, node, node, 4) }
    fir = render({ a: 4 }, { y: tree })
    expect(fir.scan('add(').length).to eq(40)
    expect(fir.bytesize).to be < 10_000
  end

  it 'shares selectors and results across multi-key case branches' do
    selector = bin(:+, a, b, 4)
    value = bin(:*, a, b, 4)
    decode = ir::Case.new(selector: selector, cases: { [0, 1, 2] => value, 3 => a }, default: b, width: 4)
    fir = render({ a: 4, b: 4 }, { y: decode })
    expect(fir.scan('add(').length).to eq(1)
    expect(fir.scan('mul(').length).to eq(1)
  end

  it 'rejects invalid widths before passing malformed text to firtool' do
    [nil, 0, -1].each do |width|
      invalid = ir::Literal.new(value: 1, width: width)
      expect { render({}, { y: invalid }) }.to raise_error(ArgumentError, /width/)
    end
  end
end
