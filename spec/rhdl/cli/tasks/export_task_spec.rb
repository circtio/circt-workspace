# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/cli'
require 'tmpdir'

module RHDL
  module SpecFixtures
    class ExportTaskDummy < RHDL::Sim::Component
      input :a
      output :y

      behavior do
        y <= a
      end
    end
  end
end

RSpec.describe RHDL::CLI::Tasks::ExportTask do
  let(:temp_dir) { Dir.mktmpdir('rhdl_export_test') }
  let(:firrtl_dir) { File.join(temp_dir, 'export/firrtl') }
  let(:export_tool) { RHDL::Codegen::CIRCT::Tooling::DEFAULT_VERILOG_EXPORT_TOOL }

  before do
    allow(RHDL::CLI::Config).to receive(:firrtl_dir).and_return(firrtl_dir)
    # Keep batch exports independent of the other DSL classes loaded by RSpec.
    allow(RHDL::Codegen).to receive(:discover_components).and_return([RHDL::HDL::NotGate, RHDL::HDL::AndGate])
  end

  after do
    FileUtils.rm_rf(temp_dir)
  end

  describe 'initialization' do
    it 'can be instantiated with no options' do
      expect { described_class.new }.not_to raise_error
    end

    it 'can be instantiated with clean option' do
      expect { described_class.new(clean: true) }.not_to raise_error
    end

    it 'can be instantiated with all option' do
      expect { described_class.new(all: true) }.not_to raise_error
    end

    it 'can be instantiated with scope option (lib)' do
      expect { described_class.new(all: true, scope: 'lib') }.not_to raise_error
    end

    it 'can be instantiated with scope option (examples)' do
      expect { described_class.new(all: true, scope: 'examples') }.not_to raise_error
    end

    it 'can be instantiated with scope option (all)' do
      expect { described_class.new(all: true, scope: 'all') }.not_to raise_error
    end

    it 'can be instantiated with component option' do
      expect { described_class.new(component: 'RHDL::HDL::NotGate') }.not_to raise_error
    end

    it 'can be instantiated with lang option' do
      expect { described_class.new(component: 'RHDL::HDL::NotGate', lang: 'verilog') }.not_to raise_error
    end

    it 'can be instantiated with out option' do
      expect { described_class.new(component: 'RHDL::HDL::NotGate', lang: 'verilog', out: '/tmp') }.not_to raise_error
    end

    it 'can be instantiated with top option' do
      expect { described_class.new(component: 'RHDL::HDL::NotGate', lang: 'verilog', out: '/tmp', top: 'my_module') }.not_to raise_error
    end

    it 'can be instantiated with tool options' do
      expect do
        described_class.new(
          component: 'RHDL::HDL::NotGate',
          lang: 'verilog',
          out: '/tmp',
          tool: export_tool,
          tool_args: ['--lowering-options=disallowPackedArrays']
        )
      end.not_to raise_error
    end
  end

  describe '#run' do
    context 'with clean option' do
      it 'cleans generated Verilog files' do
        test_subdir = File.join(temp_dir, 'gates')
        FileUtils.mkdir_p(test_subdir)
        File.write(File.join(test_subdir, 'test.v'), 'module test; endmodule')

        allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(temp_dir)

        task = described_class.new(clean: true)
        expect { task.run }.to output(/Cleaned/).to_stdout

        expect(File.exist?(File.join(test_subdir, 'test.v'))).to be false
      end
    end

    context 'with all option and lib scope' do
      it 'starts export without error' do
        allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(temp_dir)

        task = described_class.new(all: true, scope: 'lib')

        expect { task.run }.to output(/Exporting lib\/ components/).to_stdout
      end
    end
  end

  describe '#export_all' do
    it 'writes fresh FIRRTL to its own default tree for both library and example components' do
      allow(RHDL::CLI::Config).to receive(:example_components).and_return(
        'cpu/core' => ['unused', 'RHDL::SpecFixtures::ExportTaskDummy']
      )
      expect(RHDL::Codegen).not_to receive(:verilog_via_circt)
      expect(RHDL::HDL::NotGate).to receive(:to_circt_design).with(top_name: nil, fresh: true).and_call_original

      task = described_class.new(all: true, lang: 'firrtl')
      expect { task.run }.to output(/Exported 3 components/).to_stdout
      expect(Dir.glob('**/*.fir', base: firrtl_dir)).to contain_exactly('and_gate.fir', 'not_gate.fir', 'cpu/core.fir')
      expect(File.read(File.join(firrtl_dir, 'cpu/core.fir'))).to include('circuit spec_fixtures_export_task_dummy:')
    end

    it 'honors the examples scope and an explicit batch directory for FIRRTL' do
      allow(RHDL::CLI::Config).to receive(:example_components).and_return(
        'cpu/core' => ['unused', 'RHDL::SpecFixtures::ExportTaskDummy']
      )
      expect(RHDL::Codegen).not_to receive(:list_components)
      task = described_class.new(all: true, lang: 'firrtl', scope: 'examples', out: temp_dir)
      expect { task.run }.to output(/Exported 1 components/).to_stdout
      expect(Dir.glob('**/*.fir', base: temp_dir)).to eq(['cpu/core.fir'])
    end

    it 'reports one failed FIRRTL compiler preflight before exporting' do
      allow(RHDL::Codegen::CIRCT::Verifier).to receive(:require_tool!).with('firtool').and_raise('firtool missing')
      task = described_class.new(all: true, lang: 'firrtl', scope: 'lib')
      expect { task.run }.to raise_error(RuntimeError, /FIRRTL export failed.*Exported 0 components.*firtool missing/)
      expect(File.exist?(firrtl_dir)).to be(false)
    end

    it 'rejects a shared top override for a FIRRTL batch' do
      task = described_class.new(all: true, lang: 'firrtl', scope: 'lib', top: 'OneName')
      expect { task.run }.to raise_error(ArgumentError, /--top.*single component/)
    end

    it 'retains successful FIRRTL outputs and reports each failed component' do
      allow(RHDL::HDL::AndGate).to receive(:to_circt_design).and_raise('invalid logic')
      task = described_class.new(all: true, lang: 'firrtl', scope: 'lib')
      expect { task.run }.to raise_error(RuntimeError, /FIRRTL export failed for 1 component.*AndGate: invalid logic/m)
      expect(Dir.children(firrtl_dir)).to eq(['not_gate.fir'])
    end

    it 'excludes loaded examples and imported classes from the library scope' do
      example_component = stub_const('RHDL::Examples::ExportFixture', Class.new(RHDL::Sim::Component))
      allow(RHDL::Codegen).to receive(:list_components).and_return([
        { class: RHDL::HDL::NotGate, relative_path: 'not_gate' },
        { class: example_component, relative_path: 'examples/export_fixture' },
        { class: RHDL::HDL::CPU::CPU, relative_path: 'cpu/cpu' },
        { class: RHDL::SpecFixtures::ExportTaskDummy, relative_path: 'export_task_dummy' }
      ])
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(temp_dir)
      allow(RHDL::Codegen).to receive(:verilog_via_circt).and_return("module not_gate; endmodule")

      described_class.new(all: true, scope: 'lib').run

      expect(Dir.glob('**/*.v', base: temp_dir)).to eq(['not_gate.v'])
    end

    it 'rejects the wrong language before generating any modules' do
      task = described_class.new(all: true, scope: 'lib', out: temp_dir, lang: 'vhdl')
      expect(RHDL::Codegen).not_to receive(:verilog_via_circt)
      expect { task.run }.to raise_error(ArgumentError, /Unknown language/)
    end

    it 'reports an unavailable firtool once before compiling the batch' do
      task = described_class.new(all: true, scope: 'lib', out: temp_dir, tool: File.join(temp_dir, 'firtool'))
      expect(RHDL::Codegen).not_to receive(:verilog_via_circt)
      expect { task.run }.to raise_error(RuntimeError, /Exported 0 components.*firtool/)
    end

    it 'writes a library batch under the explicit output directory' do
      fallback = File.join(temp_dir, 'default')
      requested = File.join(temp_dir, 'requested')
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(fallback)
      allow(RHDL::Codegen).to receive(:verilog_via_circt).and_return("module generated; endmodule")
      described_class.new(all: true, scope: 'lib', out: requested).run

      expect(Dir.glob('**/*.v', base: requested)).to contain_exactly('and_gate.v', 'not_gate.v')
      expect(Dir.exist?(fallback)).to be(false)
    end

    it 'exports the 8-bit CPU with the examples under the same paths used by a full batch' do
      fallback = File.join(temp_dir, 'default')
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(fallback)
      allow(RHDL::Codegen).to receive(:verilog_via_circt).and_return("module generated; endmodule")
      described_class.new(all: true, scope: 'examples', out: temp_dir).run
      expect(Dir.glob('cpu/*.v', base: temp_dir)).to contain_exactly(
        'cpu/cpu.v', 'cpu/control_unit.v', 'cpu/instruction_decoder.v'
      )
      expect(Dir.exist?(fallback)).to be(false)
    end

    it 'exports lib components when scope includes lib' do
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(temp_dir)

      task = described_class.new(all: true, scope: 'lib')
      expect { task.export_all }.to output(/Exporting lib/).to_stdout
    end

    it 'reports exported component count' do
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(temp_dir)

      task = described_class.new(all: true, scope: 'lib')
      expect { task.export_all }.to output(/Exported 2 components/).to_stdout
    end

    it 'exports via circt tooling for batch export' do
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(temp_dir)
      allow(RHDL::Codegen).to receive(:list_components).and_return(
        [{ class: RHDL::HDL::NotGate, relative_path: 'gates/not_gate' }]
      )
      allow(RHDL::Codegen).to receive(:verilog_via_circt).and_return("module not_gate;\nendmodule\n")

      task = described_class.new(all: true, scope: 'lib', tool: export_tool, tool_args: ['--foo'])
      expect { task.export_all }.to output(/Exported 1 components/).to_stdout

      expect(RHDL::Codegen).to have_received(:verilog_via_circt).with(
        RHDL::HDL::NotGate,
        top_name: nil,
        tool: export_tool,
        extra_args: ['--foo']
      )
      expect(File.exist?(File.join(temp_dir, 'gates/not_gate.v'))).to be(true)
    end
  end

  describe '#export_single' do
    it 'uses the default top and .fir for class references' do
      task = described_class.new(component: 'CIRCT::HDL::NotGate', lang: 'firrtl', out: temp_dir)
      expect { task.run }.to output(/Wrote firrtl/).to_stdout
      expect(File.read(File.join(temp_dir, 'not_gate.fir'))).to include('circuit not_gate:')
    end

    it 'rejects Verilog exporter arguments before a FIRRTL export' do
      task = described_class.new(component: 'CIRCT::HDL::NotGate', lang: 'firrtl', out: temp_dir, tool_args: ['--foo'])
      expect { task.run }.to raise_error(ArgumentError, /--tool-arg.*Verilog/)
      expect(Dir.children(temp_dir)).to be_empty
    end

    it 'exports via circt tooling for single exports' do
      allow(RHDL::Codegen).to receive(:verilog_via_circt).and_return("module not_gate;\nendmodule\n")

      task = described_class.new(
        component: 'RHDL::SpecFixtures::ExportTaskDummy',
        lang: 'verilog',
        out: temp_dir,
        tool: export_tool,
        tool_args: ['--bar']
      )

      expect { task.export_single }.to output(/Wrote verilog/).to_stdout
      expect(RHDL::Codegen).to have_received(:verilog_via_circt).with(
        RHDL::SpecFixtures::ExportTaskDummy,
        top_name: nil,
        tool: export_tool,
        extra_args: ['--bar']
      )
    end

    it 'raises for legacy backend' do
      task = described_class.new(
        component: 'RHDL::SpecFixtures::ExportTaskDummy',
        lang: 'verilog',
        out: temp_dir,
        backend: 'legacy'
      )

      expect { task.export_single }.to raise_error(ArgumentError, /Unknown export backend/)
    end
  end

  describe '#clean' do
    let(:task) { described_class.new(clean: true) }

    it 'cleans only generated extensions under their default trees' do
      verilog_dir = File.join(temp_dir, 'export/verilog')
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(verilog_dir)
      %w[export/verilog/output.v export/verilog/source.fir export/firrtl/cpu/core.fir
         export/firrtl/manual.v export/firrtl/notes.txt elsewhere/input.fir].each do |file|
        path = File.join(temp_dir, file)
        FileUtils.mkdir_p(File.dirname(path))
        File.write(path, 'test')
      end
      task.run
      expect(Dir.children(verilog_dir)).to eq(['source.fir'])
      expect(Dir.children(firrtl_dir)).to contain_exactly('manual.v', 'notes.txt')
      expect(File.read(File.join(temp_dir, 'elsewhere/input.fir'))).to eq('test')
    end

    it 'limits language-specific cleanup to the requested tree and leaves linked files alone' do
      verilog_dir = File.join(temp_dir, 'export/verilog')
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(verilog_dir)
      FileUtils.mkdir_p([firrtl_dir, verilog_dir])
      verilog = File.join(verilog_dir, 'source.v')
      File.write(verilog, 'keep')
      File.symlink(verilog, File.join(firrtl_dir, 'link.fir'))
      File.write(File.join(firrtl_dir, 'actual.fir'), 'remove')
      described_class.new(clean: true, lang: 'firrtl').run
      expect(Dir.children(firrtl_dir)).to eq(['link.fir'])
      expect(File.read(verilog)).to eq('keep')
    end

    it 'removes all Verilog files' do
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(temp_dir)

      test_file = File.join(temp_dir, 'test.v')
      File.write(test_file, 'module test; endmodule')

      expect { task.clean }.to output(/Cleaned/).to_stdout

      expect(File.exist?(test_file)).to be false
    end

    it 'removes empty subdirectories' do
      allow(RHDL::CLI::Config).to receive(:verilog_dir).and_return(temp_dir)

      test_subdir = File.join(temp_dir, 'gates')
      FileUtils.mkdir_p(test_subdir)
      test_file = File.join(test_subdir, 'test.v')
      File.write(test_file, 'module test; endmodule')

      task.clean

      expect(Dir.exist?(test_subdir)).to be false
    end
  end
end
