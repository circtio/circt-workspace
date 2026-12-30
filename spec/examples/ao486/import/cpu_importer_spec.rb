# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../../examples/ao486/utilities/import/cpu_importer'
require_relative 'unit/coverage_manifest'

RSpec.describe RHDL::Examples::AO486::Import::CpuImporter, slow: true do
  include AO486UnitSupport::RuntimeImportRequirements

  it 'regenerates the entire editable CPU and its source map in a clean workspace', timeout: 480 do
    require_reference_tree!
    require_import_tool!
    Dir.mktmpdir('ao486-source') do |dir|
      out = File.join(dir, 'ruby')
      result = described_class.new(output_dir: out).run
      expect(result).to be_success, result.diagnostics.join("\n")
      expect(result.workspace).to be_nil
      expect(result.metadata).to include('top' => 'ao486', 'frontend' => 'verilog', 'dialect' => 'moore',
                                         'semantics' => 'two-state')
      modules = result.metadata.fetch('modules')
      expected = RHDL::Examples::AO486::Unit::COVERED_SOURCE_FILES.values.flatten + %w[altdpram altsyncram]
      expect(modules.values.map { |entry| entry.fetch('definition') }.uniq).to match_array(expected)
      expect(modules.fetch('simple_mult')).to include(
        'configuration' => 'reusable', 'parameters' => { 'widtha' => 33, 'widthb' => 33, 'widthp' => 66 },
        'source' => 'common/simple_mult.v', 'startup_unknown' => include('a_reg', 'b_reg', 'out_1')
      )
      expect(modules.fetch('ao486')).to include('configuration' => 'fixed', 'source' => 'ao486/ao486.v')
      expect(modules.values.count { |entry| entry['definition'] == 'simple_fifo_mlab' }).to eq(2)
      expect(modules.values.count { |entry| entry['definition'] == 'altdpram' }).to eq(5)
      expect(result.files_written).to match_array(Dir.glob(File.join(out, '*.rb')))
      tracked = RHDL::Examples::AO486::RuntimeDesign::ROOT
      expect(Dir.children(out)).to match_array(Dir.children(tracked))
      Dir.children(out).each do |file|
        actual = Digest::SHA256.file(File.join(out, file)).hexdigest
        expected_hash = Digest::SHA256.file(File.join(tracked, file)).hexdigest
        expect(actual).to eq(expected_hash), "#{file} differs from a fresh AO486 source import"
      end
    end
  end
end
