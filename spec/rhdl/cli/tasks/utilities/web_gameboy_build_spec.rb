# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/cli/tasks/utilities/web_gameboy_build'
require_relative '../../../../../examples/gameboy/hdl/gameboy'

RSpec.describe RHDL::CLI::Tasks::WebGameBoyBuild do
  it 'uses the same fresh port layout for a Verilator-only rebuild without overwriting Arcilator' do
    Dir.mktmpdir do |dir|
      stub_const("#{described_class}::BUILD_DIR", dir)
      source = File.join(dir, 'gameboy.mlir')
      model = { 'states' => [
        { 'type' => 'input', 'name' => 'reset' },
        { 'type' => 'register', 'name' => 'internal' },
        { 'type' => 'output', 'name' => 'lcd_on' },
        { 'type' => 'register', 'name' => 'gb_core/video_unit/scanline_cell' }
      ] }
      design = double(mlir: 'fresh')
      expect(design).to receive(:register_driver).with('gb_core__video_unit__v_cnt')
        .and_return('gb_core__video_unit__scanline_cell')
      expect(RHDL::Examples::GameBoy::Gameboy).to receive(:to_circt_design)
        .with(top_name: described_class::TOP_MODULE, fresh: true).and_return(design)
      expect(described_class).to receive(:compile_arc).with(source, anything).and_return(model)
      expect(described_class).not_to receive(:build_arc_model)
      expect(described_class).to receive(:build_verilated_model) do |path, dest, ports|
        expect(File.read(path)).to eq('fresh')
        expect(dest).to eq(dir)
        expect(ports.keys).to eq(['reset', 'lcd_on', described_class::LY])
        expect(ports.fetch(described_class::LY).fetch('name')).to eq('gb_core/video_unit/scanline_cell')
      end

      described_class.build_verilator(dest_dir: dir)
    end
  end
end
