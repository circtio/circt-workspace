# frozen_string_literal: true

# Compare the same FIRRTL rewrites in both the staged component checks
# and the full mixed-source roundtrip.
module GameBoyImportExpressions
  # Sign extension can leave either a literal zero or an extract of the
  # zero prefix above the address.
  def self.zero?(expr)
    ir = RHDL::Codegen::CIRCT::IR
    return expr.value.zero? if expr.is_a?(ir::Literal)
    return false unless expr.is_a?(ir::Slice) && expr.base.is_a?(ir::Concat)

    high = expr.base.parts.first
    high.is_a?(ir::Literal) && high.value.zero? && expr.range.min >= expr.base.width - high.width
  end

  # The staged address calculation can use unsigned division (GHDL 4)
  # or signed division (GHDL 5). With a zero-extended address and a positive
  # power of two, both select the same bits even if FIRRTL widens the quotient.
  def self.quotient_slice(slice, quotient)
    ir = RHDL::Codegen::CIRCT::IR
    return unless quotient.is_a?(ir::BinaryOp) && %i[divs /].include?(quotient.op)
    return unless quotient.left.is_a?(ir::Concat) && quotient.left.parts.length >= 2
    return unless quotient.right.is_a?(ir::Literal)

    *padding, address = quotient.left.parts
    return unless padding.all? { |part| part.width.positive? && zero?(part) }

    divisor = quotient.right.value
    return unless divisor.positive? && divisor.bit_length < quotient.right.width && (divisor & (divisor - 1)).zero?

    shift = divisor.bit_length - 1
    low = slice.range.min + shift
    high = slice.range.max + shift
    return if high >= address.width

    ir::Slice.new(base: address, range: low..high, width: slice.width)
  end

  # In the low-byte arm of a two-state selector, the very same bit
  # XOR one is true. Equal widths alone cannot establish that identity.
  def self.low_byte(selector, branch)
    ir = RHDL::Codegen::CIRCT::IR
    return branch unless selector.is_a?(ir::Slice) && selector.width == 1 && selector.base.is_a?(ir::Signal)
    return branch unless branch.is_a?(ir::Mux) && branch.width == branch.when_true.width

    inverse = branch.condition
    return branch unless inverse.is_a?(ir::BinaryOp) && inverse.op == :^ && inverse.width == 1

    literal, bit = inverse.left, inverse.right
    literal, bit = bit, literal unless literal.is_a?(ir::Literal)
    return branch unless literal.is_a?(ir::Literal) && literal.width == 1 && literal.value == 1
    return branch unless bit.is_a?(ir::Slice) && bit.range == selector.range && bit.base.is_a?(ir::Signal)
    return branch unless bit.base.name == selector.base.name && bit.base.width == selector.base.width

    branch.when_true
  end

  def simplify_expr(expr, memo)
    key = expr.object_id
    return memo[key] if memo.key?(key)

    simplified = case expr
                 when RHDL::Codegen::CIRCT::IR::Literal
                   RHDL::Codegen::CIRCT::IR::Literal.new(
                     value: normalize_const(expr.value, expr.width),
                     width: expr.width
                   )
                 when RHDL::Codegen::CIRCT::IR::Signal
                   expr
                 when RHDL::Codegen::CIRCT::IR::UnaryOp
                   operand = simplify_expr(expr.operand, memo)
                   if operand.is_a?(RHDL::Codegen::CIRCT::IR::Literal)
                     value = evaluate_unary_literal(op: expr.op, operand: operand, width: expr.width)
                     if value.nil?
                       RHDL::Codegen::CIRCT::IR::UnaryOp.new(op: expr.op, operand: operand, width: expr.width)
                     else
                       RHDL::Codegen::CIRCT::IR::Literal.new(value: value, width: expr.width)
                     end
                   else
                     RHDL::Codegen::CIRCT::IR::UnaryOp.new(op: expr.op, operand: operand, width: expr.width)
                   end
                when RHDL::Codegen::CIRCT::IR::BinaryOp
                  left = simplify_expr(expr.left, memo)
                  right = simplify_expr(expr.right, memo)
                  if expr.op.to_s == '|'
                    collapsed = collapse_associative_binary(
                      op: :'|',
                      width: expr.width,
                      exprs: [left, right]
                    )
                    return memo[key] = collapsed if collapsed
                  end
                  if expr.op.to_s == '^' && expr.width.to_i == 1
                    one_literal_left = left.is_a?(RHDL::Codegen::CIRCT::IR::Literal) && left.width.to_i == 1 && left.value.to_i == 1
                    one_literal_right = right.is_a?(RHDL::Codegen::CIRCT::IR::Literal) && right.width.to_i == 1 && right.value.to_i == 1
                    other = one_literal_left ? right : (one_literal_right ? left : nil)
                    if other.is_a?(RHDL::Codegen::CIRCT::IR::BinaryOp)
                      case other.op.to_s
                      when '=='
                        return simplify_expr(
                          RHDL::Codegen::CIRCT::IR::BinaryOp.new(
                            op: :'!=',
                            left: other.left,
                            right: other.right,
                            width: 1
                          ),
                          memo
                        )
                      when '!='
                        return simplify_expr(
                          RHDL::Codegen::CIRCT::IR::BinaryOp.new(
                            op: :'==',
                            left: other.left,
                            right: other.right,
                            width: 1
                          ),
                          memo
                        )
                      end
                    end
                  end
                  if left.is_a?(RHDL::Codegen::CIRCT::IR::Literal) && right.is_a?(RHDL::Codegen::CIRCT::IR::Literal)
                    value = evaluate_binary_literal(
                      op: expr.op,
                      left: left.value,
                      right: right.value,
                      width: expr.width,
                      left_width: left.width,
                      right_width: right.width
                    )
                    if value.nil?
                      RHDL::Codegen::CIRCT::IR::BinaryOp.new(op: expr.op, left: left, right: right, width: expr.width)
                    else
                      RHDL::Codegen::CIRCT::IR::Literal.new(value: value, width: expr.width)
                    end
                  else
                    RHDL::Codegen::CIRCT::IR::BinaryOp.new(op: expr.op, left: left, right: right, width: expr.width)
                  end
                 when RHDL::Codegen::CIRCT::IR::Mux
                   cond = simplify_expr(expr.condition, memo)
                   when_true = simplify_expr(expr.when_true, memo)
                   when_false = simplify_expr(expr.when_false, memo)
                   when_false = GameBoyImportExpressions.low_byte(cond, when_false)
                   if expr.width.to_i == 1 &&
                      when_true.is_a?(RHDL::Codegen::CIRCT::IR::Literal) &&
                      when_false.is_a?(RHDL::Codegen::CIRCT::IR::Literal)
                     t = when_true.value.to_i.zero? ? 0 : 1
                     f = when_false.value.to_i.zero? ? 0 : 1
                     if t == f
                       when_true
                     elsif t == 1 && f == 0
                       cond
                     elsif t == 0 && f == 1
                       simplify_expr(
                         RHDL::Codegen::CIRCT::IR::UnaryOp.new(op: :'~', operand: cond, width: 1),
                         memo
                       )
                     else
                       RHDL::Codegen::CIRCT::IR::Mux.new(
                         condition: cond,
                         when_true: when_true,
                         when_false: when_false,
                         width: expr.width
                       )
                     end
                   elsif expr.width.to_i == 1 &&
                         when_true.is_a?(RHDL::Codegen::CIRCT::IR::Literal) &&
                         when_true.value.to_i == 1
                     simplify_expr(
                       RHDL::Codegen::CIRCT::IR::BinaryOp.new(
                         op: :'|',
                         left: cond,
                         right: when_false,
                         width: 1
                       ),
                       memo
                     )
                   elsif expr.width.to_i == 1 &&
                         when_false.is_a?(RHDL::Codegen::CIRCT::IR::Literal) &&
                         when_false.value.to_i.zero?
                     simplify_expr(
                       RHDL::Codegen::CIRCT::IR::BinaryOp.new(
                         op: :'&',
                         left: cond,
                         right: when_true,
                         width: 1
                       ),
                       memo
                     )
                   elsif expr_structurally_equal?(when_true, when_false)
                     when_true
                   elsif cond.is_a?(RHDL::Codegen::CIRCT::IR::Literal)
                     cond.value.to_i.zero? ? when_false : when_true
                   else
                     mux_expr = RHDL::Codegen::CIRCT::IR::Mux.new(
                       condition: cond,
                       when_true: when_true,
                       when_false: when_false,
                       width: expr.width
                     )
                     canonicalize_small_selector_mux(mux_expr) || mux_expr
                   end
                 when RHDL::Codegen::CIRCT::IR::Concat
                   parts = flatten_concat_parts(expr.parts.map { |part| simplify_expr(part, memo) })
                   if parts.all? { |part| part.is_a?(RHDL::Codegen::CIRCT::IR::Literal) }
                     acc = 0
                     parts.each do |part|
                       acc = (acc << part.width.to_i) | (part.value.to_i % (1 << part.width.to_i))
                     end
                     RHDL::Codegen::CIRCT::IR::Literal.new(value: normalize_const(acc, expr.width), width: expr.width)
                   elsif parts.length == 1 && parts.first.width.to_i == expr.width.to_i
                     parts.first
                   else
                     RHDL::Codegen::CIRCT::IR::Concat.new(parts: parts, width: expr.width)
                   end
                 when RHDL::Codegen::CIRCT::IR::Slice
                   base = simplify_expr(expr.base, memo)
                   if (address = GameBoyImportExpressions.quotient_slice(expr, base))
                     address
                   elsif base.is_a?(RHDL::Codegen::CIRCT::IR::Literal)
                     low = [expr.range.begin.to_i, expr.range.end.to_i].min
                     value = ((base.value.to_i % (1 << base.width.to_i)) >> low) & ((1 << expr.width.to_i) - 1)
                     RHDL::Codegen::CIRCT::IR::Literal.new(
                       value: normalize_const(value, expr.width),
                       width: expr.width
                     )
                   elsif base.is_a?(RHDL::Codegen::CIRCT::IR::Slice)
                     inner_low = [base.range.begin.to_i, base.range.end.to_i].min
                     outer_low = [expr.range.begin.to_i, expr.range.end.to_i].min
                     rebased = RHDL::Codegen::CIRCT::IR::Slice.new(
                       base: base.base,
                       range: (inner_low + outer_low)..(inner_low + outer_low + expr.width.to_i - 1),
                       width: expr.width
                     )
                     simplify_expr(rebased, memo)
                   elsif base.is_a?(RHDL::Codegen::CIRCT::IR::Mux)
                     true_slice = simplify_expr(
                       RHDL::Codegen::CIRCT::IR::Slice.new(base: base.when_true, range: expr.range, width: expr.width),
                       memo
                     )
                     false_slice = simplify_expr(
                       RHDL::Codegen::CIRCT::IR::Slice.new(base: base.when_false, range: expr.range, width: expr.width),
                       memo
                     )
                     simplify_expr(
                       RHDL::Codegen::CIRCT::IR::Mux.new(
                         condition: base.condition,
                         when_true: true_slice,
                         when_false: false_slice,
                         width: expr.width
                       ),
                       memo
                     )
                   else
                     RHDL::Codegen::CIRCT::IR::Slice.new(base: base, range: expr.range, width: expr.width)
                   end
                 when RHDL::Codegen::CIRCT::IR::Resize
                   resized = simplify_expr(expr.expr, memo)
                   if resized.is_a?(RHDL::Codegen::CIRCT::IR::Literal)
                     RHDL::Codegen::CIRCT::IR::Literal.new(
                       value: normalize_const(resized.value, expr.width),
                       width: expr.width
                     )
                   else
                     RHDL::Codegen::CIRCT::IR::Resize.new(expr: resized, width: expr.width)
                   end
                 when RHDL::Codegen::CIRCT::IR::Case
                   selector = simplify_expr(expr.selector, memo)
                   cases = expr.cases.transform_values { |value| simplify_expr(value, memo) }
                   default = simplify_expr(expr.default, memo)
                   if selector.is_a?(RHDL::Codegen::CIRCT::IR::Literal)
                     hit = cases[selector.value] || default
                     hit || RHDL::Codegen::CIRCT::IR::Literal.new(value: 0, width: expr.width)
                   else
                     RHDL::Codegen::CIRCT::IR::Case.new(
                       selector: selector,
                       cases: cases,
                       default: default,
                       width: expr.width
                     )
                   end
                 when RHDL::Codegen::CIRCT::IR::MemoryRead
                   RHDL::Codegen::CIRCT::IR::MemoryRead.new(
                     memory: expr.memory,
                     addr: simplify_expr(expr.addr, memo),
                     width: expr.width
                   )
                 else
                   expr
                 end

    memo[key] = simplified
  end
end
