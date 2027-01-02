# frozen_string_literal: true

require 'spec_helper'
require 'circt/import'

RSpec.describe 'CIRCT assignment round trip' do
  def source(name, expression)
    <<~MLIR
      hw.module @#{name}(in %a: i8, in %b: i8, out y: i8) {
        #{expression}
        %value = hw.wire %result name "#{name}_res" : i8
        hw.output %value : i8
      }
    MLIR
  end

  {
    'decode' => ['%result = comb.and %a, %b : i8', ->(a, b) { a & b }],
    'execute' => ['%result = comb.xor %a, %b : i8', ->(a, b) { a ^ b }],
    'execute_divide' => ['%result = comb.divu %a, %b : i8', ->(a, b) { b.zero? ? 0 : a / b }],
    'l1_icache' => [<<~MLIR, ->(a, b) { (a & b & 15) * 17 }],
      %anded = comb.and %a, %b : i8
      %slice = comb.extract %anded from 0 : (i8) -> i4
      %result = comb.concat %slice, %slice : i4, i4
    MLIR
    'memory' => [<<~MLIR, ->(a, b) { ((b & 15) << 4) | (a & 15) }]
      %low = comb.extract %a from 0 : (i8) -> i4
      %high = comb.extract %b from 0 : (i8) -> i4
      %result = comb.concat %high, %low : i4, i4
    MLIR
  }.each do |name, (expression, expected)|
    it "preserves the named #{name} assignment through verified input, editable Ruby and fresh FIRRTL" do
      design = CIRCT::Design.from_mlir(source(name, expression))
      raised = RHDL::Codegen.raise_circt_components(design, namespace: Module.new, top: name, strict: true)
      expect(raised).to be_success, raised.diagnostics.map(&:message).join("\n")
      source_result = RHDL::Codegen::CIRCT::Raise.to_sources(design, top: name, strict: true)
      expect(source_result.sources.fetch(name)).to include("#{name}_res <=", "y <= #{name}_res")
      component = raised.components.fetch(name)
      dut = component.new
      rebuilt = component.to_circt_design(fresh: true)
      expect(rebuilt.provenance.fetch('construction')).to eq('circt.construction.v2')
      CIRCT::Session.open(design, backend: :interpreter) do |original|
        CIRCT::Session.open(rebuilt, backend: :interpreter) do |fresh|
          [0, 1, 42, 128, 255].product([0, 1, 7, 128, 255]).each do |a, b|
            answer = expected.call(a, b)
            original.poke(:a, a).poke(:b, b).evaluate.expect(:y, answer)
            fresh.poke(:a, a).poke(:b, b).evaluate.expect(:y, answer)
            dut.set_input(:a, a)
            dut.set_input(:b, b)
            dut.propagate
            expect(dut.get_output(:y)).to eq(answer)
          end
        end
      end
    end
  end

  it 'rejects an attempted LLHD drive of a plain HW input without fabricating assignments' do
    report = CIRCT::Import.from_mlir(<<~MLIR, strict: false)
      hw.module @bad(in %a: i1, out y: i1) {
        %t = llhd.constant_time <0ns, 0d, 1e>
        %one = hw.constant true
        llhd.drv %a, %one after %t : i1
        hw.output %a : i1
      }
    MLIR
    expect(report).not_to be_success
    expect(report.modules).to be_empty
    expect(report.diagnostics.map(&:op)).to include('import.verify')
  end
end
