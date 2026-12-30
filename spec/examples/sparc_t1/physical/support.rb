# frozen_string_literal: true

require 'spec_helper'
require 'circt/raise'
require 'open3'
require 'tmpdir'
require_relative '../../../../examples/sparc_t1/utilities/physical'

module T1PhysicalSupport
  ROOT = File.expand_path('../../../../examples/sparc_t1', __dir__)
  SOURCE = File.join(ROOT, 'reference/OpenSPARCT1.1.7')
  IOP = File.join(SOURCE, 'design/sys/iop')
  INCLUDES = File.join(IOP, 'include')

  def sun(path)
    File.read(File.join(IOP, path)).gsub("\r\n", "\n")
  end

  def stage(path, profile: :raised)
    records = []
    result = SparcT1::Physical.prepare("design/sys/iop/#{path}", sun(path),
                                       ->(kind, reason) { records << [kind, reason] }, profile: profile)
    expect(records).not_to be_empty if result != sun(path)
    result
  end

  def command(*args, **opts)
    out, err, status = Open3.capture3(*args, **opts)
    expect(status).to be_success, "#{args.join(' ')}\n#{out}\n#{err}"
    out
  end

  def raised_sv(top, rtl)
    Dir.mktmpdir('t1-physical') do |dir|
      path = File.join(dir, 'source.sv')
      File.write(path, rtl)
      report = CIRCT::Import.from_source(path, frontend: :verilog, top: top, include_dirs: [INCLUDES])
      diagnostics = report.diagnostics.map(&:message)
      expect(diagnostics).to be_empty, diagnostics.join("\n")
      klass = CIRCT::Raise.to_components(report, strict: true).components.fetch(top)
      design = klass.to_circt_design(top_name: top, fresh: true)
      expect(design.source_map.values.uniq).to eq([:generated])
      RHDL::Codegen.verilog(design)
    end
  end

  def run_icarus(*rtl, args: [])
    Dir.mktmpdir('t1-physical') do |dir|
      files = rtl.each_with_index.map do |text, i|
        path = File.join(dir, "test#{i}.v")
        File.write(path, "`timescale 1ps/1ps\n#{text}")
        path
      end
      exe = File.join(dir, 'tb')
      command('iverilog', '-g2012', '-I', INCLUDES, '-I', File.join(IOP, 'ctu/include'), '-s', 'tb', '-o', exe, *files)
      command('vvp', exe, *args, chdir: dir)
    end
  end
end
