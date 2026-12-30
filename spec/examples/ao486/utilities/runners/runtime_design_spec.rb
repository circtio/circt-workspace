# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../../../examples/ao486/utilities/runners/headless_runner'

RSpec.describe RHDL::Examples::AO486::RuntimeDesign do
  def write_package(root, value)
    File.write(File.join(root, 'import_report.json'), JSON.generate(
      'top' => 'ao486', 'modules' => { 'ao486' => {}, 'child' => {} }
    ))
    File.write(File.join(root, 'ao486.rb'), <<~RUBY)
      class Ao486 < RHDL::Sim::Component
        input :a, width: 8
        output :y, width: 8
        instance :u, Child
        port :a => [:u, :a]
        port [:u, :y] => :y
      end
    RUBY
    File.write(File.join(root, 'child.rb'), <<~RUBY)
      class Child < RHDL::Sim::Component
        def self.verilog_module_name = "child"
        input :a, width: 8
        output :y, width: 8
        behavior do
          y <= a ^ #{value}
        end
      end
    RUBY
  end

  it 'loads only the saved Ruby package, recompiles edits and shares the same FIRRTL design across backends', timeout: 60 do
    Dir.mktmpdir do |root|
      expect(CIRCT::Import).not_to receive(:from_source)
      expect(RHDL::Codegen::CIRCT::Design).not_to receive(:from_mlir)
      write_package(root, 1)
      first = described_class.load(root: root)
      expect(described_class.load(root: root)).to equal(first)
      expect(first.design.provenance).to include('frontend' => 'ruby', 'lowering' => 'firrtl')
      expect(File.binread(first.mlir_path)).to eq(first.design.mlir)
      expect(File.read(first.verilog_path)).to include('module ao486')
      write_package(root, 2)
      second = described_class.load(root: root)
      expect(first.digest).not_to eq(second.digest)
      expect(first.design.mlir).not_to eq(second.design.mlir)
      expect(File.read(first.verilog_path)).not_to eq(File.read(second.verilog_path))
      File.unlink(File.join(root, 'child.rb'))
      expect { described_class.load(root: root) }.to raise_error(/child.rb/)
    end
  end

  it 'rejects low-level board entry points' do
    [RHDL::Examples::AO486::HeadlessRunner, RHDL::Examples::AO486::IrRunner,
     RHDL::Examples::AO486::VerilatorRunner, RHDL::Examples::AO486::ArcilatorRunner].each do |runner|
      expect(runner).not_to respond_to(:build_from_cleaned_mlir)
    end
  end
end

RSpec.describe RHDL::Examples::AO486::HdlModel do
  it 'maps trace history through public CPU pins after FIRRTL optimization' do
    source = described_class.verilator_source
    expect(source).not_to include('rootp', '__DOT__')
    described_class::HISTORY_PINS.each do |name, pin|
      expect(described_class::OUTPUTS).to have_key(pin)
      expect(source).to include(name, "return dut->#{pin};")
    end
  end
end
