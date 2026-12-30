# frozen_string_literal: true

require 'tmpdir'
require 'circt/raise'
require 'rhdl/codegen'
require_relative '../../../../examples/sparc_t1/utilities/source'
require_relative '../../../../examples/sparc_t1/utilities/l2/arrays'

module T1ArrayRTL
  def read(name, profile)
    path = "design/sys/iop/srams/rtl/#{name}.v"
    sun = File.binread(File.join(SparcT1::Source::ROOT, path)).gsub("\r\n", "\n")
    return sun if profile == :sun

    changes = []
    text = SparcT1::L2::Arrays.prepare(path, sun, ->(kind, reason) { changes << [kind, reason] }, profile: profile)
    if profile == :reference
      # The independent model changes only diagnostic comparisons against X.
      expected = sun.gsub(/==(?=\s*\d+'bx\b)/, '===')
      expect(text).to eq(expected)
    end
    expect(changes).not_to be_empty if text != sun
    text
  end

  def generate(name, files)
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'arrays.sv')
      File.write(path, files.map { |file| read(file, :raised) }.join("\n"))
      report = CIRCT::Import.from_source(path, frontend: :verilog, top: name, bindings: SparcT1::L2::Arrays.bindings)
      expect(report).to be_success, report.diagnostics.map(&:message).join("\n")
      result = CIRCT::Raise.to_components(report, strict: true)
      expect(result).to be_success, result.diagnostics.map(&:message).join("\n")
      design = result.components.fetch(name).to_circt_design(top_name: name, fresh: true)
      expect(design.source_map.values.uniq).to eq([:generated])
      RHDL::Codegen.verilog_from_mlir(design.mlir)
    end
  end
end
