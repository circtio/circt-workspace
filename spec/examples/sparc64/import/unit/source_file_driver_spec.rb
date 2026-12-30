# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'

RSpec.describe RHDL::Examples::SPARC64::Unit::SourceFileDriver do
  it 'checks every dependency and catches a staged edit even if its manifest was also updated' do
    Dir.mktmpdir('sparc-dependencies') do |root|
      original, staged, independent = %w[original staged independent].map do |name|
        FileUtils.mkdir_p(File.join(root, name)).first
      end
      files = %w[top.v dependency.v].to_h do |file|
        text = "module #{File.basename(file, '.v')}; endmodule\n"
        [original, staged, independent].each { |dir| File.write(File.join(dir, file), text) }
        hash = Digest::SHA256.hexdigest(text)
        [file, { 'source_sha256' => hash, 'staged_sha256' => hash }]
      end
      report = { 'provenance' => { 'files' => files },
                 'source_import' => { 'modules' => { 'top' => { 'source' => 'top.v' } } } }
      session = instance_double(Sparc64UnitSupport::RuntimeImportSession,
                                temp_root: root, reference_root: original, report_data: report,
                                dependency_verilog_files_for_source: [File.join(original, 'dependency.v')],
                                reference_bundle: { staged_root: independent },
                                staged_path_for_source: File.join(staged, 'dependency.v'))
      check = lambda do
        described_class.source_report_cache.clear
        described_class.staged_verilog_report_for(
          session: session, source_relative_path: 'top.v', source_path: File.join(original, 'top.v'),
          staged_source_path: File.join(staged, 'top.v'), module_names: %w[top]
        )
      end
      expect(check.call.fetch(:match)).to be(true)
      text = "module dependency; wire bad = 1; endmodule\n"
      File.write(File.join(staged, 'dependency.v'), text)
      files.fetch('dependency.v')['staged_sha256'] = Digest::SHA256.hexdigest(text)
      expect(check.call.fetch(:match)).to be(false)
    end
  end
end
