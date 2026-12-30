# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/cli'
require 'json'
require 'tmpdir'

RSpec.describe RHDL::CLI::Tasks::GatesTask do
  let(:temp_dir) { Dir.mktmpdir('rhdl_gates_test') }

  after do
    FileUtils.rm_rf(temp_dir)
  end

  describe 'initialization' do
    it 'can be instantiated with no options' do
      expect { described_class.new }.not_to raise_error
    end

    it 'can be instantiated with export option' do
      expect { described_class.new(export: true) }.not_to raise_error
    end

    it 'can be instantiated with stats option' do
      expect { described_class.new(stats: true) }.not_to raise_error
    end

    it 'can be instantiated with simcpu option' do
      expect { described_class.new(simcpu: true) }.not_to raise_error
    end

    it 'can be instantiated with clean option' do
      expect { described_class.new(clean: true) }.not_to raise_error
    end
  end

  describe '#run' do
    before do
      allow(RHDL::CLI::Config).to receive(:gates_dir).and_return(temp_dir)
    end

    def use_representative_components
      components = RHDL::CLI::Config.gate_synth_components.slice('gates/not_gate', 'sequential/register')
      allow(RHDL::CLI::Config).to receive(:gate_synth_components).and_return(components)
    end

    def exported_netlist(name)
      JSON.parse(File.read(File.join(temp_dir, "#{name}.json")))
    end

    context 'with clean option' do
      it 'cleans generated gate-level files without error' do
        FileUtils.mkdir_p(temp_dir)
        File.write(File.join(temp_dir, 'test.json'), '{}')

        task = described_class.new(clean: true)
        expect { task.run }.to output(/Cleaned/).to_stdout

        expect(Dir.exist?(temp_dir)).to be false
      end
    end

    context 'with stats option' do
      it 'counts the gates and registers in combinational and sequential designs' do
        use_representative_components
        task = described_class.new(stats: true)
        expect { task.run }.to output(a_string_including(
          'Gate-Level Synthesis Statistics', 'gates/not_gate: 1 gates, 0 DFFs',
          'sequential/register:', 'Total Components: 2', 'Total DFFs: 8'
        )).to_stdout
      end
    end

    context 'with simcpu option' do
      it 'exports the program counter, accumulator, ALU and decoder', timeout: 60 do
        task = described_class.new(simcpu: true)
        expect { task.run }.to output(a_string_including('SimCPU Totals:', 'Total DFFs: 24')).to_stdout
        expect(exported_netlist('cpu/pc').fetch('dffs').size).to eq(16)
        expect(exported_netlist('cpu/acc').fetch('dffs').size).to eq(8)
        expect(exported_netlist('cpu/alu').fetch('gates')).not_to be_empty
        expect(exported_netlist('cpu/decoder').fetch('gates')).not_to be_empty
      end
    end

    context 'with export option' do
      it 'writes gate and register netlists in their category directories' do
        use_representative_components
        task = described_class.new(export: true)
        expect { task.run }.to output(a_string_including(
          'Gate-Level Synthesis Export', 'Exported: 2/2 components', 'Errors: 0'
        )).to_stdout
        expect(exported_netlist('gates/not_gate').fetch('gates')).to contain_exactly(include('type' => 'not'))
        expect(exported_netlist('sequential/register').fetch('dffs').size).to eq(8)
      end

      it 'exports a netlist and summary for every configured component', :slow, timeout: 300 do
        paths = RHDL::CLI::Config.gate_synth_components.keys
        task = described_class.new(export: true)
        expect { task.run }.to output(a_string_including(
          "Exported: #{paths.size}/#{paths.size}", 'Errors: 0'
        )).to_stdout
        expected = paths.flat_map { |name| ["#{name}.json", "#{name}.txt"] }
        expect(Dir.glob('**/*.{json,txt}', base: temp_dir)).to match_array(expected)
      end
    end
  end

  describe '#clean' do
    let(:task) { described_class.new(clean: true) }

    it 'removes the entire gates directory' do
      allow(RHDL::CLI::Config).to receive(:gates_dir).and_return(temp_dir)

      FileUtils.mkdir_p(File.join(temp_dir, 'gates'))
      File.write(File.join(temp_dir, 'gates/test.json'), '{}')

      expect { task.clean }.to output(/Cleaned/).to_stdout

      expect(Dir.exist?(temp_dir)).to be false
    end
  end

  describe 'gate-level lowering' do
    it 'can lower a single component to gate-level IR' do
      component = RHDL::HDL::NotGate.new('test_not')
      ir = RHDL::Codegen::Netlist::Lower.from_components([component], name: 'test_not')

      expect(ir).not_to be_nil
      expect(ir.gates).not_to be_empty
    end
  end
end
