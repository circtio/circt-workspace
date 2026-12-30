# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../../examples/ao486/utilities/import/system_importer'

RSpec.describe RHDL::Examples::AO486::Import::SystemImporter do
  it 'requires an explicit output location and the matching board top' do
    expect { described_class.new(output_dir: '') }.to raise_error(ArgumentError, /output_dir/)
    expect { described_class.new(output_dir: 'unused', top: 'ao486') }.to raise_error(ArgumentError, /Expected top system/)
  end

  it 'rejects unknown device bindings and extra CPU model overrides' do
    [described_class, RHDL::Examples::AO486::Import::CpuImporter].each do |project|
      expect { project.new(output_dir: 'unused', models: { bogus: '/unused' }) }
        .to raise_error(ArgumentError, /Unknown .*bogus/)
    end
  end

  it 'requires every VHDL entity to be bound, without inferring directions or stubs' do
    Dir.mktmpdir do |dir|
      expect(CIRCT::Import).not_to receive(:from_source)
      result = described_class.new(output_dir: dir, models: { dpram: 'one.sv' }).run
      expect(result).not_to be_success
      expect(result.diagnostics.join).to include('dpram_difclk', 'gh_uart_16550')
      expect(Dir.children(dir)).to be_empty
    end
  end

  it 'stages the separate SoC and each explicitly supplied source only once' do
    Dir.mktmpdir do |dir|
      file = File.join(dir, 'user_models.sv')
      # Exercise staging only. Port and behavior checks belong to elaboration.
      File.write(file, described_class::SYSTEM_MODELS.map { |name| "module #{name}; endmodule" }.join("\n"))
      models = described_class::SYSTEM_MODELS.to_h { |name| [name, file] }
      workspace = File.join(dir, 'board')
      stage = described_class.new(output_dir: dir, models: models).stage_verilog(workspace: workspace)
      wrapper = File.read(stage.fetch(:wrapper_path))
      expect(wrapper).to include('ao486_sources.sv', 'soc/uart/uart.v', 'system.v', 'models/device_0.sv')
      expect(wrapper.scan('models/device_').size).to eq(1)
      expect(File.binread(File.join(workspace, 'system.v'))).to eq(File.binread(described_class::DEFAULT_SOURCE_PATH))
      expect(stage.fetch(:provenance)).to include(
        'project' => 'system_with_external_models', 'system_models' => models.transform_values { Digest::SHA256.file(file).hexdigest }
      )
    end
  end
end
