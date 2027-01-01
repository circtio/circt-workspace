# frozen_string_literal: true

require 'digest'
require 'json'

module Processor
  # Build from the editable hierarchy and bind the two files used by browser
  # packaging to that compilation. A stale export must not inherit a new label.
  module RubyExport
    module_function

    def compile(component, top)
      design = component.to_circt_design(top_name: top, fresh: true)
      unless design.provenance.values_at('frontend', 'construction', 'lowering') == %w[ruby circt.construction.v2 firrtl] &&
             design.source_map.values.uniq == [:generated]
        raise 'Expected fresh typed Ruby hardware through FIRRTL for every module'
      end

      design.executable!
      design
    end

    def write(dir, design, notice: nil)
      top = design.top_name
      base = File.join(dir, top)
      header = notice ? "// #{notice}\n" : ''
      firrtl = notice ? design.firrtl.sub("\n", "\n; #{notice}\n") : design.firrtl
      File.write("#{base}.fir", firrtl)
      File.write("#{base}.mlir", header + design.mlir)
      File.write("#{base}.sv", header + RHDL::Codegen.verilog(design))

      record = design.provenance.slice('frontend', 'construction', 'lowering')
      record['design'] = top
      record['rtl'] = %w[fir sv].to_h do |ext|
        ["#{top}.#{ext}", Digest::SHA256.file("#{base}.#{ext}").hexdigest]
      end
      File.write(File.join(dir, 'provenance.json'), JSON.pretty_generate(record) + "\n")
      "#{base}.sv"
    end
  end
end
