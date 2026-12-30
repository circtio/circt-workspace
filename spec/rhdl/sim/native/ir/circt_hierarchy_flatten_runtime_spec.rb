# frozen_string_literal: true

require 'spec_helper'

RSpec.describe 'CIRCT hierarchical runtime flattening' do
  class HierarchicalSequentialChild < RHDL::HDL::SequentialComponent
    include RHDL::DSL::Behavior
    include RHDL::DSL::Sequential

    input :clk
    input :rst
    input :din
    output :y, width: 30
    wire :y_reg, width: 30

    sequential clock: :clk, reset: :rst, reset_values: { y_reg: 0 } do
      y_reg <= mux(din, lit(64, width: 30), lit(0, width: 30))
    end

    behavior do
      y <= y_reg
    end
  end

  class HierarchicalSequentialTop < RHDL::HDL::SequentialComponent
    include RHDL::DSL::Behavior

    input :clk
    input :rst
    input :din
    output :y, width: 30
    wire :child_y, width: 30

    instance :u, HierarchicalSequentialChild

    port :clk => [:u, :clk]
    port :rst => [:u, :rst]
    port :din => [:u, :din]
    port [:u, :y] => :child_y

    behavior do
      y <= child_y
    end
  end

  let(:ir) { RHDL::Codegen::CIRCT::IR }

  def build_hierarchical_package
    child = ir::ModuleOp.new(
      name: 'child',
      ports: [
        ir::Port.new(name: :a, direction: :in, width: 1),
        ir::Port.new(name: :y, direction: :out, width: 1)
      ],
      nets: [],
      regs: [],
      assigns: [
        ir::Assign.new(
          target: :y,
          expr: ir::UnaryOp.new(
            op: :'~',
            operand: ir::Signal.new(name: :a, width: 1),
            width: 1
          )
        )
      ],
      processes: [],
      instances: [],
      memories: [],
      write_ports: [],
      sync_read_ports: [],
      parameters: {}
    )

    top = ir::ModuleOp.new(
      name: 'top',
      ports: [
        ir::Port.new(name: :a, direction: :in, width: 1),
        ir::Port.new(name: :y, direction: :out, width: 1)
      ],
      nets: [],
      regs: [],
      assigns: [],
      processes: [],
      instances: [
        ir::Instance.new(
          name: 'u',
          module_name: 'child',
          connections: [
            ir::PortConnection.new(port_name: :a, signal: :a, direction: :in, width: 1),
            ir::PortConnection.new(port_name: :y, signal: :y, direction: :out, width: 1)
          ],
          parameters: {}
        )
      ],
      memories: [],
      write_ports: [],
      sync_read_ports: [],
      parameters: {}
    )

    ir::Package.new(modules: [top, child])
  end

  def build_flat_jit_sim(nodes_or_package, top:)
    flat = RHDL::Codegen::CIRCT::Flatten.to_flat_module(nodes_or_package, top: top)
    RHDL::Sim::Native::IR::Simulator.new(
      RHDL::Sim::Native::IR.sim_json(flat, backend: :jit),
      backend: :jit
    )
  end

  # Follow each single-result instance through its wire to the corresponding
  # top output. The compiler can legalize names and print wire symbols as SSA.
  def output_bridges(design, top:, child:, names:, width:)
    expect(design.top_name).to eq(top)
    expect(design.definitions.keys).to contain_exactly(top, child)
    instances = design.operations.select { |op| op.name == 'hw.instance' }
    expect(instances.map { |op| op.attributes.fetch('instanceName') }).to match_array(names)
    outputs = design.operations.find { |op| op.name == 'hw.output' }.operands
    expect(outputs.length).to eq(names.length)
    wires = design.operations.select { |op| op.name == 'hw.wire' }
    names.each_with_index.map do |name, index|
      instance = instances.find { |op| op.attributes.fetch('instanceName') == name }
      expect(instance.attributes).to include('moduleName' => child, 'resultNames' => ['y'])
      wire = wires.find { |op| op.results.first.id == outputs.fetch(index) }
      expect(wire).not_to be_nil, "Missing output bridge for #{name}.y in #{top}"
      expect(wire.operands).to eq(instance.results.map(&:id))
      expect(wire.results.map(&:width)).to eq([width])
      wire.attributes.fetch('name')
    end
  end

  it 'preserves shared subexpressions when prefixing each child instance' do
    mlir = <<~MLIR
      hw.module @double_square(in %a: i8, out y: i8) {
        %twice = comb.add %a, %a : i8
        %square = comb.mul %twice, %twice : i8
        hw.output %square : i8
      }
      hw.module @top(in %a: i8, in %b: i8, out left: i8, out right: i8) {
        %sum = comb.add %a, %b : i8
        %first.y = hw.instance "first" @double_square(a: %sum: i8) -> (y: i8)
        %second.y = hw.instance "second" @double_square(a: %b: i8) -> (y: i8)
        hw.output %first.y, %second.y : i8, i8
      }
    MLIR
    raised = RHDL::Codegen.raise_circt_components(mlir, top: 'top', strict: true)
    expect(raised.success?).to be(true), Array(raised.diagnostics).join("\n")
    design = raised.components.fetch('top').to_circt_design(top_name: 'top')
    expect(design.mlir).not_to include('#<RHDL')
    names = %w[first second]
    bridges = output_bridges(design, top: 'top', child: 'double_square', names: names, width: 8)
    expect(bridges.uniq.size).to eq(2)
    flat = design.flat

    assignments = flat.assigns.to_h { |assign| [assign.target.to_s, assign.expr] }
    expect(assignments.size).to eq(flat.assigns.size)
    expect(assignments.fetch('first__a')).to have_attributes(op: :+)
    expect(assignments.fetch('second__a')).to have_attributes(name: 'b')
    names.zip(bridges, %w[left right]).each do |instance, bridge, output|
      expect(assignments.fetch(output).name).to eq(bridge)
      expect(assignments.fetch(bridge).name).to eq("#{instance}__y")
      expr = assignments.fetch("#{instance}__y")
      expect(expr.op).to eq(:*)
      # CIRCT can lower a+a to a left shift. Both copies of the zero-padded
      # value must reuse the same nonconstant slice inside each instance.
      operands = [expr.left, expr.right].map do |value|
        value.is_a?(ir::Concat) ? value.parts.find { |part| !part.is_a?(ir::Literal) } : value
      end
      expect(operands.first).to equal(operands.last)
      expect(operands.first).not_to be_a(ir::Signal)
      expect(ir.references_signal?(operands.first, "#{instance}__a")).to be(true)
    end
  end

  it 'evaluates hierarchical package outputs correctly when flattened for JIT runtime' do
    skip 'IR JIT backend unavailable' unless RHDL::Sim::Native::IR::JIT_AVAILABLE

    sim = build_flat_jit_sim(build_hierarchical_package, top: 'top')

    sim.poke('a', 0)
    sim.evaluate
    expect(sim.peek('y')).to eq(1)
    expect(sim.peek('u__y')).to eq(1)

    sim.poke('a', 1)
    sim.evaluate
    expect(sim.peek('y')).to eq(0)
    expect(sim.peek('u__y')).to eq(0)
  end

  it 'preserves instance-result output bridges after MLIR roundtrip import when flattened for JIT runtime' do
    skip 'IR JIT backend unavailable' unless RHDL::Sim::Native::IR::JIT_AVAILABLE

    package = build_hierarchical_package
    mlir = RHDL::Codegen::CIRCT::MLIR.generate(package)
    imported = RHDL::Codegen.import_circt_mlir(mlir, strict: true, top: 'top')
    expect(imported.success?).to be(true), Array(imported.diagnostics).join("\n")

    imported_top = imported.modules.find { |mod| mod.name.to_s == 'top' }
    bridge = imported_top.instances.fetch(0).connections.find { |port| port.direction == :out }
    expect(bridge.port_name).to eq('y')
    expect(imported_top.nets.map(&:name)).to include(bridge.signal)
    expect(imported_top.assigns.find { |a| a.target == 'y' }.expr.name).to eq(bridge.signal)

    sim = build_flat_jit_sim(imported.modules, top: 'top')

    sim.poke('a', 0)
    sim.evaluate
    expect(sim.peek('y')).to eq(1)
    expect(sim.peek('u__y')).to eq(1)

    sim.poke('a', 1)
    sim.evaluate
    expect(sim.peek('y')).to eq(0)
    expect(sim.peek('u__y')).to eq(0)
  end

  {
    interpret: [:INTERPRETER_AVAILABLE, 'IR interpreter'],
    jit: [:JIT_AVAILABLE, 'IR JIT'],
    compile: [:COMPILER_AVAILABLE, 'IR compiler']
  }.each do |backend, (availability_const, label)|
    it "does not duplicate hierarchical sequential output bridges for #{label}" do
      skip "#{label} unavailable" unless RHDL::Sim::Native::IR.const_get(availability_const)

      top = "hierarchical_seq_top_#{backend}"
      design = HierarchicalSequentialTop.to_circt_design(top_name: top)
      bridges = output_bridges(design, top: top, child: 'hierarchical_sequential_child', names: ['u'], width: 30)
      expect(bridges).to eq(['child_y'])
      flat = design.flat
      bridge_targets = flat.assigns.map { |assign| assign.target.to_s }

      expect(bridge_targets.count('child_y')).to eq(1)
      expect(bridge_targets.count('u__y')).to eq(1)

      sim = RHDL::Sim::Native::IR::Simulator.new(
        RHDL::Sim::Native::IR.compiled_plan(design, backend: backend),
        backend: backend
      )

      sim.reset
      sim.poke('rst', 0)
      [1, 0].each do |din|
        sim.poke('din', din)
        sim.poke('clk', 0)
        sim.evaluate
        sim.poke('clk', 1)
        sim.tick
        sim.poke('clk', 0)
        sim.evaluate

        expect(sim.peek('u__y')).to eq(din * 64)
        expect(sim.peek('child_y')).to eq(din * 64)
        expect(sim.peek('y')).to eq(din * 64)
      end
    ensure
      sim&.close
    end
  end

  it 'materializes backing state for imported sequential output targets on the legacy flat runtime path' do
    skip 'IR JIT unavailable' unless RHDL::Sim::Native::IR::JIT_AVAILABLE

    mlir = <<~MLIR
      hw.module @regwrap(%d: i8, %clk: i1) -> (q: i8) {
        %clock = seq.to_clock %clk
        %q = seq.compreg %d, %clock : i8
        hw.output %q : i8
      }
    MLIR

    raised = RHDL::Codegen.raise_circt_components(mlir, top: 'regwrap', strict: false)
    expect(raised.success?).to be(true), Array(raised.diagnostics).join("\n")

    flat = raised.components.fetch('regwrap').to_flat_circt_nodes(top_name: 'regwrap')
    sim = RHDL::Sim::Native::IR::Simulator.new(
      RHDL::Sim::Native::IR.sim_json(flat, backend: :jit),
      backend: :jit
    )

    sim.poke('d', 7)
    sim.poke('clk', 0)
    sim.evaluate
    expect(sim.peek('q')).to eq(0)

    sim.poke('clk', 1)
    sim.tick
    expect(sim.peek('q')).to eq(7)
  end
end
