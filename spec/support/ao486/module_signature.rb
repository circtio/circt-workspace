# frozen_string_literal: true

require_relative '../sparc64/parity_helper'

module AO486UnitSupport
  # Compare the logic that reaches each output, register, memory and child
  # input. The generated MLIR may insert named probes or inline a shared
  # write-enable net. Trace its driver instead of counting temporary wires.
  class ModuleSignature < Sparc64ParityHelper::ModuleSignature
    IR = RHDL::Codegen::CIRCT::IR

    def signature(mod)
      @expressions.clear
      @widths = (mod.ports + mod.nets + mod.regs).to_h { |signal| [signal.name.to_s, signal.width] }
      @drivers = {}
      @instance_outputs = {}
      instances = {}
      mod.instances.each do |inst|
        # Ruby identifiers encode the generated scope in gcache_0.ram.
        name = instance_name(inst)
        raise "Ambiguous instance #{name}" if instances.key?(name)

        instances[name] = true
        inst.connections.each do |conn|
          next unless conn.direction == :out

          @instance_outputs[conn.signal.to_s] = [name, conn.port_name.to_s]
        end
      end
      @active = {}
      mod.assigns.each do |assign|
        name = assign.target.to_s
        raise "Multiple drivers of #{mod.name}.#{name}" if @drivers.key?(name)

        @drivers[name] = assign.expr
      end

      outputs = mod.ports.select { |port| port.direction == :out }
      {
        parameters: stable_sort((mod.parameters || {}).map { |key, value| [key.to_s, value] }),
        ports: stable_sort(mod.ports.map { |p| [p.name.to_s, p.direction.to_s, p.width] }),
        regs: stable_sort(mod.regs.map { |r| [r.name.to_s, r.width, r.reset_value, r.initial_value] }),
        outputs: outputs.to_h { |p| [p.name.to_s, signal_signature(p.name, p.width)] },
        processes: stable_sort(mod.processes.map { |proc| process_signature(proc) }),
        instances: stable_sort(mod.instances.map { |inst| instance_signature(inst) }),
        memories: stable_sort(mod.memories.map do |memory|
          # The Ruby DSL materializes the default two-state image.
          [memory.name.to_s, memory.depth, memory.width, memory.initial_data || Array.new(memory.depth, 0)]
        end),
        # Keep the original order. A later write can take priority on a collision.
        write_ports: mod.write_ports.map do |port|
          [port.memory.to_s, port.clock.to_s, expr_signature(port.addr), expr_signature(port.data), expr_signature(port.enable)]
        end,
        sync_read_ports: mod.sync_read_ports.map do |port|
          [port.memory.to_s, port.clock.to_s, expr_signature(port.addr), port.data.to_s, port.enable && expr_signature(port.enable)]
        end
      }
    end

    private

    def signal_signature(name, width)
      expr_signature(IR::Signal.new(name: name, width: width))
    end

    def process_signature(process)
      # An absent reset has no sensitivity, regardless of the DSL default.
      [process.clock&.to_s, process.reset&.to_s, process.reset && process.reset_kind, process.reset_active_low,
       process.reset_values.sort, super]
    end

    def statement_signature(stmt)
      stmt = conditional_update(stmt) if stmt.is_a?(IR::If)
      stmt.is_a?(IR::SeqAssign) ? [stmt.target.to_s, super] : super
    end

    # The typed register reader uses a mux. The Ruby DSL can spell the
    # same update as two assignments. Keep the guard and both values.
    def conditional_update(stmt)
      branches = [stmt.then_statements, stmt.else_statements]
      return stmt unless branches.all?(&:one?)

      taken, other = branches.map(&:first)
      return stmt unless same_destination?(taken, other)

      value = IR::Mux.new(condition: stmt.condition, when_true: taken.expr, when_false: other.expr,
                          width: taken.expr.width)
      IR::SeqAssign.new(target: taken.target, expr: value)
    end

    def same_destination?(left, right)
      left.is_a?(IR::SeqAssign) && right.is_a?(IR::SeqAssign) &&
        left.target.to_s == right.target.to_s && left.expr.width == right.expr.width
    end

    def instance_name(inst)
      inst.name.to_s.tr('.', '_')
    end

    def instance_signature(inst)
      connections = inst.connections.map do |conn|
        # Before lowering, a connection names the bound wire. In verified
        # HW, the connection carries a typed SSA value.
        width = conn.width || @widths.fetch(conn.signal.to_s)
        if conn.direction == :in
          source = conn.signal.is_a?(IR::Expr) ? expr_signature(conn.signal) : signal_signature(conn.signal, width)
        end
        [conn.port_name.to_s, conn.direction.to_s, width, source]
      end
      [instance_name(inst), inst.module_name.to_s, stable_sort((inst.parameters || {}).to_a), stable_sort(connections)]
    end

    def driver_of(expr)
      return expr unless expr.is_a?(IR::Signal) && (driver = @drivers[expr.name.to_s])

      raise "Width mismatch at #{expr.name}" unless driver.width == expr.width

      driver
    end

    def expr_signature(expr)
      if expr.is_a?(IR::Signal) && @drivers.key?(expr.name.to_s)
        name = expr.name.to_s
        raise "Combinational cycle at #{name}" if @active[name]

        @active[name] = true
        result = expr_signature(driver_of(expr))
        @active.delete(name)
        return result
      end
      if expr.is_a?(IR::Slice) && (base = driver_of(expr.base)).is_a?(IR::Concat)
        # A whole selected member is a signal in its own right. Resolve
        # its driver and instance identity before taking the digest.
        return @expressions[expr] ||= expr_signature(slice_parts(base, slice_range(expr)))
      end
      super
    end

    def slice_range(expr)
      stop = expr.range.end - (expr.range.exclude_end? ? 1 : 0)
      low, high = [expr.range.begin, stop].minmax
      low..high
    end

    def expr_fields(expr)
      case expr
      when IR::Signal
        return [:signal, @instance_outputs.fetch(expr.name.to_s, expr.name.to_s), expr.width]
      when IR::UnaryOp
        if expr.op == :~ && expr.operand.width == expr.width
          ones = IR::Literal.new(value: (1 << expr.width) - 1, width: expr.width)
          expr = IR::BinaryOp.new(op: :^, left: expr.operand, right: ones, width: expr.width)
        end
      when IR::Slice
        range = slice_range(expr)
        base = driver_of(expr.base)
        # The DSL can take the low bits of an already truncated sum or
        # difference. Retain the truncation unless both operands fit.
        if range.begin.zero? && base.is_a?(IR::Slice) && slice_range(base).begin.zero? &&
           base.base.is_a?(IR::BinaryOp) && %i[+ -].include?(base.base.op)
          reduced = reduced_slice_signature(IR::Slice.new(base: base.base, range: range, width: expr.width))
          return reduced if reduced
        end
        expr = IR::Slice.new(base: expr.base, range: range, width: expr.width)
      end
      super(expand_comparison(expr))
    end

    def maybe_unpadded_operand_signature(expr, width)
      super(driver_of(expr), width)
    end

    # comb.extract can address a repeated word or its expanded concat.
    # Take just the overlapping bits, retaining most-significant-first order.
    def slice_parts(base, range)
      offset = base.width
      parts = base.parts.filter_map do |part|
        offset -= part.width
        first = [0, range.begin - offset].max
        last = [part.width - 1, range.end - offset].min
        next if first > last
        next part if first.zero? && last == part.width - 1

        IR::Slice.new(base: part, range: first..last, width: last - first + 1)
      end
      parts.one? ? parts.first : IR::Concat.new(parts: parts, width: range.size)
    end

    # Raised DSL uses strict comparison OR equality for inclusive
    # comparisons because <= also assigns to an output proxy.
    def expand_comparison(expr)
      binary = RHDL::Codegen::CIRCT::IR::BinaryOp
      return expr unless expr.is_a?(binary) && %i[<= >=].include?(expr.op)

      strict = expr.op == :<= ? :< : :>
      comparison = binary.new(op: strict, left: expr.left, right: expr.right, width: 1)
      equality = binary.new(op: :==, left: expr.left, right: expr.right, width: 1)
      binary.new(op: :|, left: comparison, right: equality, width: expr.width)
    end
  end

  # FIRRTL may reassociate Boolean logic and swap a mux's arms when
  # negating its condition. Compare every hardware boundary after lowering,
  # and check every observable output with the simulator.
  class CompiledLayout < ModuleSignature
    private

    def expr_signature(expr)
      expr.width
    end
  end
end
