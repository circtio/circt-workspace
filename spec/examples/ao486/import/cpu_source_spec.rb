# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../../examples/ao486/utilities/import/cpu_importer'
require_relative 'unit/coverage_manifest'

RSpec.describe RHDL::Examples::AO486::Import::CpuImporter do
  it 'stages the complete named source closure with observers and no dummy modules' do
    Dir.mktmpdir do |dir|
      prepared = described_class.new(output_dir: dir).stage_verilog(workspace: dir)
      expect(prepared.fetch(:stub_modules)).to be_empty
      expect(prepared.fetch(:closure_modules)).to match_array(
        RHDL::Examples::AO486::Unit::COVERED_SOURCE_FILES.values.flatten + %w[altdpram altsyncram]
      )
      expect(File.read(prepared.fetch(:wrapper_path))).not_to include('stubs.', 'ao486/defines.v', 'ao486/autogen/', dir)
      staged = prepared.fetch(:staged_module_files_by_name)
      expect(File.read(staged.fetch('pipeline'))).not_to include('cpu_export', 'parity.mlir')
      expect(File.read(staged.fetch('ao486'))).to include('trace_arch_eip', 'trace_wr_ready')
      expect(File.read(staged.fetch('write'))).to include('trace_wr_hlt_in_progress', 'wr_finished')
      expect(File.binread(staged.fetch('prefetch'))).to eq(File.binread(prepared.fetch(:module_files_by_name).fetch('prefetch')))
    end
  end
end

RSpec.describe 'AO486 source regeneration' do
  let(:cpu_importer) { RHDL::Examples::AO486::Import::CpuImporter }
  let(:report_class) { RHDL::Codegen::CIRCT::Source::Report }

  it 'routes staged sources through strict source raising and saves relocatable metadata alongside the Ruby files' do
    Dir.mktmpdir do |dir|
      stage = File.join(dir, 'work')
      out = File.join(dir, 'ruby')
      names = RHDL::Examples::AO486::Unit::COVERED_SOURCE_FILES.values.flatten + %w[altdpram altsyncram]
      expected = names.map { |name| "#{CIRCT::Raise.underscore(name)}.rb" }
      expect(CIRCT::Import).to receive(:from_source).with(
        File.join(stage, 'ao486_sources.sv'), frontend: :verilog, top: 'ao486',
        include_dirs: [stage, File.join(stage, 'ao486')], defines: {}, parameters: {}, source_root: stage
      ) do
        modules = names.to_h do |name|
          [name, { 'definition' => name, 'source' => File.join(stage, "ao486/#{name}.v"), 'configuration' => 'fixed' }]
        end
        report_class.new(top: 'ao486', metadata: { 'modules' => modules, 'top' => 'ao486' },
                         sources: names.to_h { |name| [name, "# #{name}\n"] })
      end
      expect(CIRCT::Raise).to receive(:to_dsl).with(an_instance_of(report_class), out_dir: anything, strict: true).and_call_original
      result = cpu_importer.new(output_dir: out, workspace_dir: stage).run
      expect(result).to be_success
      expect(result.files_written.map { |path| File.basename(path) }).to match_array(expected)
      json = File.read(File.join(out, 'import_report.json'))
      expect(json).not_to include(dir)
      metadata = JSON.parse(json)
      expect(metadata.dig('modules', 'ao486', 'source')).to eq('ao486/ao486.v')
      expect(metadata.dig('ao486', 'memory_models')).to contain_exactly('altdpram.v', 'altsyncram.v')
      expect(metadata.dig('ao486', 'files', 'ao486/ao486.v', 'line_map')).not_to be_empty
      expect(Dir.children(out)).to match_array(expected + ['import_report.json'])
    end
  end

  def successful_report
    names = RHDL::Examples::AO486::Unit::COVERED_SOURCE_FILES.values.flatten + %w[altdpram altsyncram]
    modules = names.to_h { |name| [name, { 'definition' => name, 'source' => "#{name}.v" }] }
    report_class.new(top: 'ao486', metadata: { 'modules' => modules, 'top' => 'ao486' },
                     sources: names.to_h { |name| [name, "# #{name}\n"] })
  end

  it 'keeps a handwritten destination intact and publishes no siblings on a name collision' do
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'simple_mult.rb')
      File.write(path, '# handwritten')
      allow(CIRCT::Import).to receive(:from_source).and_return(successful_report)
      result = cpu_importer.new(output_dir: dir).run
      expect(result).not_to be_success
      expect(result.diagnostics.join).to include('simple_mult.rb')
      expect(File.read(path)).to eq('# handwritten')
      expect(Dir.children(dir)).to eq(['simple_mult.rb'])
    end
  end

  it 'allows a clean regeneration in place without deleting unrelated files' do
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'manual.rb')
      File.write(path, '# handwritten')
      allow(CIRCT::Import).to receive(:from_source).and_return(successful_report)
      project = cpu_importer.new(output_dir: dir)
      2.times do
        result = project.run
        expect(result).to be_success, result.diagnostics.join("\n")
      end
      expect(File.read(path)).to eq('# handwritten')
    end
  end

  %w[ao486.rb import_report.json .].each do |name|
    it "rejects a symlink at the output #{name}" do
      Dir.mktmpdir do |dir|
        out = File.join(dir, 'out')
        target = File.join(dir, 'target')
        if name == '.'
          Dir.mkdir(target)
          File.symlink(target, out)
        else
          Dir.mkdir(out)
          File.write(target, '# unrelated')
          File.symlink(target, File.join(out, name))
        end
        allow(CIRCT::Import).to receive(:from_source).and_return(successful_report)
        result = cpu_importer.new(output_dir: out).run
        expect(result).not_to be_success
        expect(result.diagnostics.join).to match(/symlink/i)
        if name == '.'
          expect(Dir.children(target)).to be_empty
        else
          expect(File.read(target)).to eq('# unrelated')
        end
      end
    end
  end

  it 'does not overwrite an unrelated RTL file in a retained workspace' do
    Dir.mktmpdir do |dir|
      FileUtils.mkdir_p(File.join(dir, 'common'))
      target = File.join(dir, 'common/simple_mult.v')
      File.write(target, '// my design')
      project = cpu_importer.new(output_dir: File.join(dir, 'out'))
      expect { project.stage_verilog(workspace: dir) }.to raise_error(ArgumentError, /simple_mult.v/)
      expect(File.read(target)).to eq('// my design')
    end
  end

  it 'allows a second import using the original retained workspace' do
    Dir.mktmpdir do |dir|
      project = cpu_importer.new(output_dir: File.join(dir, 'out'))
      a = project.stage_verilog(workspace: dir)
      b = project.stage_verilog(workspace: dir)
      expect(a).to eq(b)
    end
  end

  it 'rejects symlinks inside a retained staging workspace before writing source files' do
    Dir.mktmpdir do |dir|
      target = File.join(dir, 'target')
      Dir.mkdir(target)
      File.symlink(target, File.join(dir, 'ao486'))
      project = cpu_importer.new(output_dir: File.join(dir, 'out'))
      expect { project.stage_verilog(workspace: dir) }.to raise_error(ArgumentError, /symlink/i)
      expect(Dir.children(target)).to be_empty
    end
  end

  it 'rejects an apparently successful top-only report with missing child logic' do
    Dir.mktmpdir do |dir|
      modules = { 'ao486' => { 'definition' => 'ao486', 'source' => 'ao486/ao486.v' } }
      report = report_class.new(top: 'ao486', metadata: { 'modules' => modules, 'top' => 'ao486' },
                                sources: { 'ao486' => "class Ao486; end\n" })
      expect(CIRCT::Import).to receive(:from_source).once.and_return(report)
      result = cpu_importer.new(output_dir: dir).run
      expect(result).not_to be_success
      expect(result.diagnostics.join).to include('Missing', 'pipeline', 'simple_mult', 'altsyncram')
      expect(Dir.children(dir)).to be_empty
    end
  end

  it 'does not publish partial output or disturb an earlier generation when source import fails' do
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'ao486.rb')
      File.write(path, '# existing design')
      failed = report_class.failure('ao486', :verilog, ArgumentError.new('unsupported port direction'))
      expect(CIRCT::Import).to receive(:from_source).once.and_return(failed)
      expect(CIRCT::Raise).not_to receive(:to_dsl)
      result = cpu_importer.new(output_dir: dir).run
      expect(result).not_to be_success
      expect(result.diagnostics.join).to include('unsupported port direction')
      expect(File.read(path)).to eq('# existing design')
    end
  end

  it 'requires explicit mixed-language device bindings for system.v' do
    Dir.mktmpdir do |dir|
      expect(CIRCT::Import).not_to receive(:from_source)
      result = RHDL::Examples::AO486::Import::SystemImporter.new(output_dir: dir).run
      expect(result).not_to be_success
      expect(result.diagnostics.join).to include('dpram', 'dpram_difclk', 'gh_uart_16550')
    end
  end
end
