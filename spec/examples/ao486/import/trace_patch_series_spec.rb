# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../../examples/ao486/utilities/import/cpu_importer'

RSpec.describe RHDL::Examples::AO486::Import::CpuSources do
  let(:importer) { RHDL::Examples::AO486::Import::CpuImporter }

  it 'maps every unmodified staged line to the original, including CRLF files and the removed observer' do
    Dir.mktmpdir('ao486-stage') do |dir|
      stage = importer.new(output_dir: dir).stage_verilog(workspace: dir)
      files = stage.fetch(:provenance).fetch('files')
      changed = files.select { |_, data| data.fetch('line_map') != [[1, 1]] }
      expect(changed.keys).to match_array(described_class::PATCHED_FILES)
      expect(stage.dig(:provenance, 'excluded_monitors')).to eq(['pipeline.cpu_export_inst'])
      expect(stage.dig(:provenance, 'patches').keys).to contain_exactly('observe.patch', 'ram_defaults.patch')
      files.each do |file, data|
        path = File.join(dir, file)
        expect(Digest::SHA256.file(path).hexdigest).to eq(data.fetch('staged_sha256'))
        unless changed.key?(file)
          expect(data.fetch('source_sha256')).to eq(data.fetch('staged_sha256'))
          next
        end

        original = File.join(importer::DEFAULT_SOURCE_ROOT, file)
        expect(Digest::SHA256.file(original).hexdigest).to eq(data.fetch('source_sha256'))
        source = File.readlines(original, chomp: true)
        ranges = data.fetch('line_map')
        File.foreach(path, chomp: true).with_index(1) do |line, index|
          start, original_line = ranges.reverse_each.find { |first, _| first <= index }
          next if original_line.nil?

          expect(line).to eq(source.fetch(original_line + index - start - 1)), "Bad source mapping at #{file}:#{index}"
        end
      end
      expect(File.read(stage.dig(:staged_module_files_by_name, 'l1_icache'))).to include('.wren(')
    end
  end

  it 'reports patch drift without modifying upstream files or publishing a partial CPU' do
    Dir.mktmpdir do |dir|
      root = File.join(dir, 'rtl')
      FileUtils.cp_r(importer::DEFAULT_SOURCE_ROOT, root)
      path = File.join(root, 'ao486', 'ao486.v')
      File.write(path, "module ao486; endmodule\n")
      out = File.join(dir, 'out')
      result = importer.new(output_dir: out, source_path: path).run
      expect(result).not_to be_success
      expect(result.diagnostics.join).to include('observe.patch', 'failed')
      expect(File.read(path)).to eq("module ao486; endmodule\n")
      expect(File.exist?(out)).to be(false)
    end
  end
end
