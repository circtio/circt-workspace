# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require 'circt/import'
require 'circt/raise'
require 'fileutils'

module RHDL
  module SpecFixtures
    class CIRCTToolingAdder < RHDL::Sim::Component
      input :a, width: 8
      input :b, width: 8
      output :y, width: 8

      behavior do
        y <= a + b
      end
    end

    class CIRCTPortOrderChild < RHDL::Sim::Component
      input :first
      input :second
      output :foo
      output :unused
      output :bar

      behavior do
        foo <= first
        unused <= first & second
        bar <= second
      end
    end

    class CIRCTPortOrderTop < RHDL::Sim::Component
      input :a
      input :b
      output :x
      output :y

      instance :u, CIRCTPortOrderChild
      port :b => [:u, :second]
      port :a => [:u, :first]
      port [:u, :bar] => :y
      port [:u, :foo] => :x
    end
  end
end

RSpec.describe 'RHDL::Codegen CIRCT APIs' do
  let(:mlir) do
    <<~MLIR
      hw.module @top(in %a: i8, in %b: i8, out y: i8) {
        %sum = comb.add %a, %b : i8
        hw.output %sum : i8
      }
    MLIR
  end

  it 'emits all instance ports in child declaration order regardless of connection order' do
    hierarchy = RHDL::SpecFixtures::CIRCTPortOrderTop.to_mlir_hierarchy
    instance = hierarchy.lines.find { |line| line.include?('hw.instance') }
    expect(instance).to include('(first: %a: i1, second: %b: i1) -> (foo: i1, unused: i1, bar: i1)')
    results = instance.split(' = ').first.strip.split(', ')
    expect(results.size).to eq(3)
    expect(hierarchy).to include("hw.output #{results.first}, #{results.last} : i1, i1")
  end

  describe '.import_circt_mlir' do
    it 'projects verified assembly and bytecode through the same typed report' do
      source = <<~MLIR
        hw.module @capture(in %clock: !seq.clock, in %d: i8, out q: i8) {
          %reg = seq.compreg %d, %clock : i8 loc("test.sv":4:5)
          hw.output %reg : i8
        }
      MLIR
      unit = RHDL::Codegen::CIRCT::Design.from_mlir(source)
      [source, unit.bytecode].each do |input|
        report = RHDL::Codegen.import_circt_mlir(input, strict: true)
        expect(report).to be_success
        expect(report.modules.first.name).to eq('capture')
        expect(report.modules.first.processes.map(&:clock)).to eq(['clock'])
        expect(report.op_census.fetch('seq.compreg')).to eq(1)
      end
    end

    it 'inspects and raises independent library roots without selecting an executable top' do
      source = <<~MLIR
        hw.module @first(in %a: i1, out y: i1) { hw.output %a : i1 }
        hw.module @second(in %b: i4, out y: i4) { hw.output %b : i4 }
      MLIR
      circt = RHDL::Codegen::CIRCT
      [source, circt::Verifier.compile(source).bytecode].each do |input|
        report = RHDL::Codegen.import_circt_mlir(input, strict: true)
        expect(report).to be_success
        expect(report.modules.map(&:name)).to eq(%w[first second])
        expect(report.op_census.fetch('hw.output')).to eq(2)
        inspection, design = circt::Design.import_mlir(input)
        expect(inspection).to be_success
        expect(design).to be_nil
        expect(RHDL::Codegen.raise_circt_sources(input).sources.keys).to match_array(%w[first second])
        expect { circt::Design.from_mlir(input) }.to raise_error(ArgumentError, /Expected a single top/)
      end
    end

    it 'retains verified modules for missing-top diagnostics without retrying an assembly reader' do
      source = "hw.module @found(in %a: i4, out y: i4) { hw.output %a : i4 }"
      circt = RHDL::Codegen::CIRCT
      [source, circt::Verifier.compile(source).bytecode].each do |input|
        report, design = circt::Design.import_mlir(input, top: 'absent')
        expect(design).to be_nil
        [report, RHDL::Codegen.import_circt_mlir(input, top: 'absent')].each do |result|
          expect(result).not_to be_success
          expect(result.modules.map(&:name)).to eq(['found'])
          expect(result.diagnostics.map(&:op)).to eq(['import.closure'])
        end
        raised = RHDL::Codegen.raise_circt_sources(input, top: 'absent')
        expect(raised.sources.keys).to eq(['found'])
        expect(raised.diagnostics.map(&:message)).to eq(["Top module 'absent' not found in CIRCT package"])
        expect { circt::Design.from_mlir(input, top: 'absent') }.to raise_error(ArgumentError, /Unknown CIRCT top/)
      end
    end

    it 'rejects invalid signatures even when valid external declarations are present' do
      invalid = <<~MLIR
        hw.module.extern @child(in %a: i8, out y: i8)
        hw.module @broken(in %a: i8, out y: i4) { hw.output %a : i8 }
      MLIR
      report = RHDL::Codegen.import_circt_mlir(invalid, strict: true)
      expect(report).not_to be_success
      expect(report.modules).to be_empty
      expect(report.diagnostics.map(&:op)).to eq(['import.verify'])
    end

    it 'imports MLIR into CIRCT modules with diagnostics' do
      result = RHDL::Codegen.import_circt_mlir(mlir)
      expect(result).to be_a(RHDL::Codegen::CIRCT::ImportResult)
      expect(result.success?).to be(true)
      expect(result.modules.map(&:name)).to eq(['top'])
    end

    it 'accepts hw.module private headers produced by moore-to-core lowering' do
      private_mlir = <<~MLIR
        hw.module @top(in %a: i1, out y: i1) {
          %child_y = hw.instance "u_child" @child(a: %a: i1) -> (y: i1)
          hw.output %child_y : i1
        }

        hw.module private @child(in %a: i1, out y: i1) {
          hw.output %a : i1
        }
      MLIR

      result = RHDL::Codegen.import_circt_mlir(private_mlir, strict: true, top: 'top')
      expect(result.success?).to be(true)
      expect(result.modules.map(&:name)).to include('top', 'child')
    end

    it 'supports strict mode for no-skip import contracts' do
      strict_mlir = <<~MLIR
        hw.module @strict_top(in %a: i8, out y: i8) {
          comb.unknown %a : i8
          hw.output %a : i8
        }
      MLIR

      result = RHDL::Codegen.import_circt_mlir(strict_mlir, strict: true)
      expect(result.success?).to be(false)
      expect(result.diagnostics.any? { |d| d.op == 'import.verify' && d.severity.to_s == 'error' }).to be(true)
    end

    it 'requires actual port signatures for external dependencies' do
      unit = <<~MLIR
        hw.module @top(in %a: i1, out y: i1) {
          %child_y = hw.instance "u_child" @child(a: %a: i1) -> (y: i1)
          hw.output %child_y : i1
        }
      MLIR
      missing = CIRCT::Import.from_mlir(unit, strict: true, top: 'top')
      expect(missing).not_to be_success
      expect(missing.modules).to be_empty
      signature = "hw.module.extern @child(in %a: i1, out y: i1)\n"
      complete = CIRCT::Import.from_mlir(signature + unit, strict: true, top: 'top')
      expect(complete).to be_success
      expect(complete.modules.map(&:name)).to include('top')
      wrong_width = signature.sub('out y: i1', 'out y: i8')
      expect(CIRCT::Import.from_mlir(wrong_width + unit, top: 'top')).not_to be_success
    end
  end

  # Consume the real Moore/LLHD lowering through the toolchain. The previous
  # assembly reader accepted fictitious operations and unverified regions.
  describe 'verified control flow and packed storage' do
    def raise_design(system_verilog)
      Dir.mktmpdir do |directory|
        path = File.join(directory, 'top.sv')
        File.write(path, system_verilog)
        design = CIRCT.compile(path, top: 'top', frontend: :systemverilog)
        result = CIRCT::Raise.to_components(design, strict: true)
        expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
        definition = result.components.fetch('top').elaborate
        rebuilt = CIRCT.compile(definition, frontend: :ruby, fresh: true)
        expect_typed_ruby_design(rebuilt)
        yield definition.klass.from_definition(definition, backend: :ruby), rebuilt
      end
    end

    it 'raises branches, bit reversal and loop-carried combinational values' do
      source = <<~SV
        module top(input logic [7:0] d, input logic sel,
                   output logic [7:0] q, output logic [3:0] count);
          always_comb begin
            count = 0;
            q = d;
            for (int i = 0; i < 8; i++) begin
              if (d[i]) count = count + 1;
              if (sel) q[i] = d[7-i];
            end
          end
        endmodule
      SV
      raise_design(source) do |ruby, rebuilt|
        CIRCT::Session.open(rebuilt, backend: :interpreter) do |native|
          [0, 1].product([0, 1, 3, 18, 45, 128, 255]).each do |sel, d|
            expected = sel.zero? ? d : format('%08b', d).reverse.to_i(2)
            [ruby, native].each do |dut|
              dut.poke(:d, d).poke(:sel, sel).evaluate
              expect([dut.peek(:q), dut.peek(:count)]).to eq([expected, d.digits(2).sum])
            end
          end
        end
      end
    end

    it 'keeps conditional writes to indexed array elements and reads the live stored value' do
      source = <<~SV
        module top(input logic clk, input logic en, input logic addr,
                   input logic [7:0] d, output logic [7:0] q);
          logic [1:0][7:0] words;
          always_ff @(posedge clk) begin
            if (en) words[addr] <= d;
          end
          assign q = words[addr];
        endmodule
      SV
      raise_design(source) do |ruby, rebuilt|
        expect(rebuilt.mlir).to include('seq.')
        CIRCT::Session.open(rebuilt, backend: :interpreter) do |native|
          [[1, 0, 42, 42], [1, 1, 77, 77], [0, 0, 9, 42], [0, 1, 10, 77]].each do |en, addr, data, q|
            [ruby, native].each do |dut|
              dut.poke(:en, en).poke(:addr, addr).poke(:d, data)
              dut.poke(:clk, 0).evaluate
              dut.poke(:clk, 1).commit
              expect(dut.peek(:q)).to eq(q)
            end
          end
        end
      end
    end
  end

  describe '.raise_circt_sources' do
    it 'raises nodes/MLIR into in-memory ruby sources' do
      result = RHDL::Codegen.raise_circt_sources(mlir, top: 'top')
      expect(result).to be_a(RHDL::Codegen::CIRCT::SourceResult)
      expect(result.success?).to be(true)
      expect(result.sources.keys).to include('top')
      expect(result.sources['top']).to include('class Top')
    end

    it 'emits sequential Ruby for a verified conditional update' do
      clocked = <<~MLIR
        hw.module @top(in %clk: i1, in %sel: i1, in %d: i1, out y: i1) {
          %clock = seq.to_clock %clk
          %data = comb.mux %sel, %d, %q : i1
          %q = seq.compreg %data, %clock : i1
          hw.output %q : i1
        }
      MLIR
      result = RHDL::Codegen.raise_circt_sources(clocked, top: 'top', strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      expect(result.sources.fetch('top')).to include('sequential', 'mux(')
    end
  end

  describe '.raise_circt' do
    it 'writes raised DSL files to disk' do
      Dir.mktmpdir('rhdl_codegen_api_spec') do |dir|
        result = RHDL::Codegen.raise_circt(mlir, out_dir: dir, top: 'top')
        expect(result.success?).to be(true)
        expect(result.files_written).to include(File.join(dir, 'top.rb'))
        expect(File.read(File.join(dir, 'top.rb'))).to include('behavior do')
      end
    end
  end

  describe '.raise_circt_components' do
    it 'loads raised DSL classes into a namespace module' do
      namespace = Module.new
      result = RHDL::Codegen.raise_circt_components(mlir, namespace: namespace, top: 'top')
      expect(result.success?).to be(true)
      expect(result.components.keys).to include('top')
      expect(result.components['top']).to be < RHDL::Sim::Component
      expect(namespace.const_defined?(:Top, false)).to be(true)
    end
  end

  describe '.verilog_from_mlir' do
    it 'exports MLIR to Verilog through external tooling wrapper' do
      allow(RHDL::Codegen::CIRCT::Tooling).to receive(:circt_mlir_to_verilog) do |kwargs|
        File.write(kwargs[:out_path], "module top(input [7:0] a, input [7:0] b, output [7:0] y);\nendmodule\n")
        {
          success: true,
          command: "#{RHDL::Codegen::CIRCT::Tooling::DEFAULT_VERILOG_EXPORT_TOOL} input.mlir --verilog -o output.v",
          stdout: '',
          stderr: ''
        }
      end

      verilog = RHDL::Codegen.verilog_from_mlir(mlir)
      expect(verilog).to include('module top')
      expect(verilog).to include('output [7:0] y')
    end

    it 'raises a descriptive error when tooling export fails' do
      allow(RHDL::Codegen::CIRCT::Tooling).to receive(:circt_mlir_to_verilog).and_return(
        {
          success: false,
          command: "#{RHDL::Codegen::CIRCT::Tooling::DEFAULT_VERILOG_EXPORT_TOOL} input.mlir --verilog -o output.v",
          stdout: '',
          stderr: 'export failed'
        }
      )

      expect { RHDL::Codegen.verilog_from_mlir(mlir) }.to raise_error(RuntimeError, /CIRCT MLIR->Verilog conversion failed/)
    end
  end

  describe '.verilog_via_circt' do
    it 'exports a component via MLIR + external tooling path' do
      allow(RHDL::Codegen::CIRCT::Tooling).to receive(:circt_mlir_to_verilog) do |kwargs|
        File.write(kwargs[:out_path], "module spec_fixtures_circt_tooling_adder;\nendmodule\n")
        {
          success: true,
          command: "#{RHDL::Codegen::CIRCT::Tooling::DEFAULT_VERILOG_EXPORT_TOOL} input.mlir --verilog -o output.v",
          stdout: '',
          stderr: ''
        }
      end

      verilog = RHDL::Codegen.verilog_via_circt(RHDL::SpecFixtures::CIRCTToolingAdder)
      expect(verilog).to include('module spec_fixtures_circt_tooling_adder')
    end
  end
end
