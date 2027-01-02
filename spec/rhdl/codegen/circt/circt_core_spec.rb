require 'spec_helper'
require 'json'
require 'fileutils'

module RHDL
  module SpecFixtures
    class CIRCTAdder < RHDL::Sim::Component
      input :a, width: 8
      input :b, width: 8
      output :y, width: 8

      behavior do
        y <= a + b
      end
    end

    class CIRCTWireChild < RHDL::Sim::Component
      input :a, width: 8
      output :y, width: 8

      behavior do
        y <= a
      end
    end

    class CIRCTHierTop < RHDL::Sim::Component
      input :a, width: 8
      output :y, width: 8

      instance :u, CIRCTWireChild
      port :a => [:u, :a]
      port [:u, :y] => :y
    end

    class CIRCTDefaultChild < RHDL::Sim::Component
      parameter :bits, default: 4
      parameter :offset, default: 1
      input :data, width: :bits, default: ->(width, params) { (1 << width) - params.fetch(:offset) }
      input :enable, default: 1
    end

    class CIRCTDefaultTop < RHDL::Sim::Component
      input :enable
      instance :u, CIRCTDefaultChild, bits: 6, offset: 3
      port :enable => [:u, :enable]
    end

    class CIRCTSharedChildTop < RHDL::Sim::Component
      input :a, width: 8
      output :y0, width: 8
      output :y1, width: 8

      instance :u0, CIRCTWireChild
      instance :u1, CIRCTWireChild
      port :a => [:u0, :a]
      port :a => [:u1, :a]
      port [:u0, :y] => :y0
      port [:u1, :y] => :y1
    end
  end
end

RSpec.describe 'CIRCT core IR pipeline' do
  describe 'DSL lowering contracts' do
    it 'compiles the same adder through the public and component APIs' do
      component = RHDL::SpecFixtures::CIRCTAdder
      unit = CIRCT.compile(component, frontend: :ruby, fresh: true)
      expect(unit.mlir).to eq(component.to_mlir_hierarchy)
      expect(unit.mlir).to include('hw.module @spec_fixtures_circt_adder', 'hw.output')
      expect(unit.provenance).to include('construction' => 'circt.construction.v2')
      expect(unit.typed_modules.first).to be_a(RHDL::Codegen::CIRCT::IR::ModuleOp)
      expect(unit.flat).to be_a(RHDL::Codegen::CIRCT::IR::ModuleOp)
    end

    it 'serializes the verified design at the runtime boundary' do
      unit = RHDL::SpecFixtures::CIRCTAdder.to_circt_design
      parsed = JSON.parse(unit.runtime_json)
      expect(parsed['circt_json_version']).to eq(1)
      expect(parsed.fetch('modules').first.fetch('name')).to eq(unit.top_name)
    end

    it 'elaborates one shared child definition for identical instances' do
      top = RHDL::SpecFixtures::CIRCTSharedChildTop
      graph = top.elaborate.native_graph
      child, parent = graph.fetch(:modules)
      expect(graph.fetch(:modules).size).to eq(2)
      children = parent.fetch(:items).select { |item| item.fetch(:op) == :instance }
      expect(children.map { |item| item.fetch(:module) }).to eq([child.fetch(:name)] * 2)
      unit = top.to_circt_design
      expect(unit.top_instances).to eq('u0' => child.fetch(:name), 'u1' => child.fetch(:name))
      CIRCT::Session.open(unit, backend: :interpreter) do |sim|
        sim.poke(:a, 0x55).evaluate.expect(:y0, 0x55).expect(:y1, 0x55)
      end
    end

    it 'uses the child instance width and parameters to evaluate default inputs' do
      fir = RHDL::SpecFixtures::CIRCTDefaultTop.to_circt_design.firrtl
      expect(fir).to include('connect u.data, UInt<6>(61)', 'connect u.enable, enable')
      expect(fir.scan('connect u.enable,').size).to eq(1)
    end

    it 'serializes instance connections with structured expression payloads' do
      ir = RHDL::Codegen::CIRCT::IR
      mod = ir::ModuleOp.new(
        name: 'top',
        ports: [
          ir::Port.new(name: :a, direction: :in, width: 8),
          ir::Port.new(name: :y, direction: :out, width: 8)
        ],
        nets: [ir::Net.new(name: 'u__y', width: 8)],
        regs: [],
        assigns: [ir::Assign.new(target: :y, expr: ir::Signal.new(name: 'u__y', width: 8))],
        processes: [],
        instances: [
          ir::Instance.new(
            name: 'u',
            module_name: 'child',
            connections: [
              ir::PortConnection.new(
                port_name: :a,
                signal: ir::Signal.new(name: :a, width: 8),
                direction: :in
              ),
              ir::PortConnection.new(
                port_name: :y,
                signal: 'u__y',
                direction: :out
              )
            ],
            parameters: { width: 8 }
          )
        ],
        memories: [],
        write_ports: [],
        sync_read_ports: [],
        parameters: {}
      )

      parsed = JSON.parse(RHDL::Codegen::CIRCT::RuntimeJSON.dump(mod))
      inst = parsed['modules'].first['instances'].first
      expect(inst['module_name']).to eq('child')
      expect(inst['parameters']).to eq({ 'width' => 8 })
      expect(inst['connections'].first['signal']['kind']).to eq('signal')
      expect(inst['connections'].first['signal']['name']).to eq('a')
      expect(inst['connections'].last['signal']).to eq('u__y')
    end

    it 'exports Verilog from the typed hierarchy' do
      verilog = RHDL::SpecFixtures::CIRCTAdder.to_verilog
      expect(verilog).to include('module spec_fixtures_circt_adder')
    end

    it 'emits hw.instance for hierarchical components' do
      mlir = RHDL::SpecFixtures::CIRCTHierTop.to_mlir_hierarchy
      unit = RHDL::Codegen::CIRCT::Design.from_mlir(mlir)
      expect(unit.definitions.fetch(unit.top_name).instances.map(&:attributes)).to contain_exactly(
        include('instanceName' => 'u', 'moduleName' => 'spec_fixtures_circt_wire_child')
      )
    end
  end

  describe 'CIRCT import and raise' do
    let(:mlir) do
      <<~MLIR
        hw.module @simple_adder(in %a: i8, in %b: i8, out y: i8) {
          %sum = comb.add %a, %b : i8
          hw.output %sum : i8
        }
      MLIR
    end

    it 'imports MLIR into CIRCT nodes' do
      result = CIRCT::Import.from_mlir(mlir)
      expect(result.success?).to be(true)
      expect(result.modules.length).to eq(1)
      expect(result.modules.first.name).to eq('simple_adder')
    end

    it 'raises CIRCT MLIR to Ruby DSL source files' do
      out_dir = File.join('tmp', 'circt_raise_spec')
      FileUtils.rm_rf(out_dir)

      result = RHDL::Codegen::CIRCT::Raise.to_dsl(mlir, out_dir: out_dir, top: 'simple_adder')
      expect(result.files_written).not_to be_empty
      expect(result.success?).to be(true)

      generated = File.read(result.files_written.first)
      expect(generated).to include('class SimpleAdder')
      expect(generated).to include('behavior do')
    end

    it 'raises module parameters into DSL parameter declarations' do
      mlir = <<~MLIR
        hw.module @param_adder<WIDTH: i32 = 8>(in %a: i8, in %b: i8, out y: i8) {
          %sum = comb.add %a, %b : i8
          hw.output %sum : i8
        }
      MLIR

      result = RHDL::Codegen.raise_circt_sources(mlir, top: 'param_adder')
      expect(result.success?).to be(true)
      expect(result.sources['param_adder']).to include('parameter :WIDTH, default: 8')
      expect(result.diagnostics.any? { |d| d.op == 'raise.module_params' }).to be(false)
    end

    it 'round-trips hierarchical MLIR into loaded component classes' do
      mlir = RHDL::SpecFixtures::CIRCTHierTop.to_mlir_hierarchy
      namespace = Module.new

      result = RHDL::Codegen.raise_circt_components(mlir, namespace: namespace, top: 'spec_fixtures_circt_hier_top')
      expect(result.success?).to be(true)
      expect(result.components.keys).to include('spec_fixtures_circt_wire_child', 'spec_fixtures_circt_hier_top')
      expect(namespace.const_defined?(:SpecFixturesCirctWireChild, false)).to be(true)
      expect(namespace.const_defined?(:SpecFixturesCirctHierTop, false)).to be(true)
      top_class = namespace.const_get(:SpecFixturesCirctHierTop, false)
      expect(top_class.respond_to?(:_instance_defs)).to be(true)
      expect(top_class._instance_defs.map { |d| d[:name] }).to include(:u)
    end
  end
end
