require 'spec_helper'
require 'circt/components'
require 'tmpdir'

RSpec.describe RHDL::Codegen do
  # Define test components for export testing
  before(:all) do
    Object.send(:remove_const, :ExportTestAdder) if defined?(ExportTestAdder)
    Object.send(:remove_const, :ExportTestCounter) if defined?(ExportTestCounter)

    class ExportTestAdder < CIRCT::Component
      parameter :bits, default: 8
      input :a, width: :bits
      input :b, width: :bits
      output :sum, width: :bits
      output :carry, width: 1

      wire :internal_sum, width: -> { @bits + 1 }
      behavior do
        internal_sum <= a + b
        sum <= internal_sum[(bits - 1)..0]
        carry <= internal_sum[bits]
      end
    end

    class ExportTestCounter < CIRCT::SequentialComponent
      input :clk, width: 1
      input :rst, width: 1
      input :enable, width: 1
      output :count, width: 8

      sequential clock: :clk, reset: :rst, reset_values: { count: 0 } do
        count <= mux(enable, count + 1, count)
      end
    end
  end

  describe '.discover_components' do
    it 'finds named components with hardware definitions' do
      components = RHDL::Codegen.discover_components
      expect(components).to include(ExportTestAdder)
      expect(components).to include(ExportTestCounter)
    end

    it 'includes memory, sequential and structural designs without a behavior block' do
      board = stub_const('ExportTestBoard', Class.new(RHDL::HDL::Component))
      board.input :a
      board.output :y
      board.instance :inv, RHDL::HDL::NotGate
      board.port :a => [:inv, :a]
      board.port [:inv, :y] => :y

      classes = described_class.list_components.map { |entry| entry.fetch(:class) }
      expect(classes).to include(
        board, RHDL::HDL::RAM, RHDL::HDL::ROM, RHDL::HDL::DualPortRAM, RHDL::HDL::RegisterFile,
        RHDL::HDL::Register, RHDL::HDL::RegisterLoad, RHDL::HDL::ProgramCounter
      )
    end

    it 'excludes RHDL::Component base class' do
      components = RHDL::Codegen.discover_components
      expect(components).not_to include(RHDL::Component)
    end
  end

  describe '.to_verilog' do
    it 'routes normal export through the CIRCT tooling path' do
      allow(RHDL::Codegen).to receive(:verilog_via_circt).and_return("module not_gate;\nendmodule\n")

      verilog = RHDL::Codegen.to_verilog(RHDL::HDL::NotGate)

      expect(RHDL::Codegen).to have_received(:verilog_via_circt).with(RHDL::HDL::NotGate, top_name: nil)
      expect(verilog).to include('module not_gate')
    end

    it 'exports a single component to Verilog' do
      verilog = RHDL::Codegen.to_verilog(RHDL::HDL::NotGate)
      expect(verilog).to include('module not_gate')
      expect(verilog).to include('endmodule')
    end
  end

  describe '.verilog' do
    it 'rejects _ports-only components without CIRCT generation support' do
      legacy_like_component = Class.new do
        def self._ports
          []
        end
      end

      expect do
        RHDL::Codegen.verilog(legacy_like_component)
      end.to raise_error(CIRCT::FrontendError, /derived from CIRCT::Component/)
    end
  end

  describe '.export_verilog' do
    it 'exports the selected hardware without instantiating unrelated generators' do
      expect(CIRCT::IP::PRNG).not_to receive(:elaborate)
      results = described_class.export_verilog([ExportTestAdder, ExportTestCounter])
      expect(results.keys).to eq([ExportTestAdder, ExportTestCounter])
      expect(results[ExportTestAdder]).to include('module export_test_adder')
      expect(results[ExportTestCounter]).to include('module export_test_counter')
    end

    it 'exports specific components to Verilog' do
      results = RHDL::Codegen.export_verilog([ExportTestCounter])
      expect(results.keys).to eq([ExportTestCounter])
      expect(results[ExportTestCounter]).to include('module export_test_counter')
    end
  end

  describe '.export_to_files' do
    it 'keeps same-named IP and classic generators in separate output files' do
      Dir.mktmpdir do |dir|
        counters = [RHDL::HDL::Counter, CIRCT::IP::Counter]
        files = described_class.export_to_files(counters, dir).fetch(:verilog)
        expect(files.values.uniq.size).to eq(2)
        counters.each do |klass|
          expect(File.read(files.fetch(klass))).to eq(klass.to_verilog)
        end
      end
    end

    it 'exports specific components to Verilog files' do
      Dir.mktmpdir do |dir|
        results = RHDL::Codegen.export_to_files([ExportTestCounter], dir)

        expect(results[:verilog][ExportTestCounter]).to end_with('export_test_counter.v')
        expect(File.exist?(File.join(dir, 'export_test_counter.v'))).to be true

        content = File.read(File.join(dir, 'export_test_counter.v'))
        expect(content).to include('module export_test_counter')
      end
    end

    it 'rejects colliding relative paths before writing any outputs' do
      other = stub_const('RHDL::HDL::ExportTestAdder', Class.new(ExportTestAdder))
      Dir.mktmpdir do |dir|
        expect { described_class.export_to_files([ExportTestAdder, other], dir) }
          .to raise_error(ArgumentError, /export_test_adder\.v/)
        expect(Dir.children(dir)).to be_empty
      end
    end

    it 'creates the output directory if it does not exist' do
      Dir.mktmpdir do |base_dir|
        new_dir = File.join(base_dir, 'nested', 'output')
        expect(File.exist?(new_dir)).to be false

        described_class.export_to_files([ExportTestAdder], new_dir)

        expect(File.exist?(new_dir)).to be true
      end
    end
  end

  describe '.list_components' do
    it 'lists all exportable components with their info' do
      list = RHDL::Codegen.list_components

      adder_info = list.find { |c| c[:class] == ExportTestAdder }
      expect(adder_info).not_to be_nil
      expect(adder_info[:name]).to eq('export_test_adder')
      expect(adder_info[:ports]).to eq(4)
      expect(adder_info[:signals]).to eq(1)
      expect(adder_info[:parameters]).to eq(1)

      counter_info = list.find { |c| c[:class] == ExportTestCounter }
      expect(counter_info).not_to be_nil
      expect(counter_info[:name]).to eq('export_test_counter')
      expect(counter_info[:ports]).to eq(4)
      expect(counter_info[:parameters]).to eq(0)
    end
  end

  describe 'Verilog output' do
    it 'generates correct port names' do
      verilog = RHDL::Codegen.to_verilog(RHDL::HDL::NotGate)

      expect(verilog).to include('a')
      expect(verilog).to include('y')
    end

    it 'generates expected output assignments' do
      verilog = RHDL::Codegen.to_verilog(RHDL::HDL::NotGate)

      expect(verilog).to include('assign y')
    end
  end
end
