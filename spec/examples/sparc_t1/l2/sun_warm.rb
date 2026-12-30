# frozen_string_literal: true

require 'open3'
require 'tmpdir'
require_relative '../../../../examples/sparc_t1/utilities/source'

# Run the original C++ warm routines against private in-memory PLI slots.
# No simulator headers or proprietary PLI library are needed.
module SunWarm
  module_function

  def compare!(memory, table)
    inputs = %w[tools/pli/iop/l2warm.cc tools/pli/iop/l2warm.h verif/env/cmp/l2warm.v]
    root = SparcT1::Source::ROOT
    SparcT1::Source.verify_files!(root, inputs)
    cpp, _, verilog = inputs.map { |file| File.read(File.join(root, file)) }
    args = verilog.split('$l2_warm(', 2).last.split(');', 2).first
    paths = args.scan(/`(SCD?PATH)([0-3])\.([\w.]+)/).map do |prefix, bank, suffix|
      "#{prefix == 'SCPATH' ? 'sctag' : 'scdata'}#{bank}.#{suffix}"
    end
    raise 'unexpected PLI argument count' unless paths.size == 304

    Dir.mktmpdir do |dir|
      # Retain the upstream copyright, constructor, PLI argument binding
      # and every method from l2_clear_vuad through slam, as written.
      header = cpp[/\A.*?^void l2warm::set\(\).*?^}/m]
      functions = cpp[/^void l2warm::l2_clear_vuad.*?^bool l2warm::slam\(.*?^}/m]
      File.write(File.join(dir, 'warm.inc'), header + "\n" + functions)
      source = File.join(__dir__, 'sun_warm.cc')
      _, err, status = Open3.capture3('c++', '-std=c++20', '-ftrivial-auto-var-init=zero', '-I.',
                                      "-I#{root}/tools/pli/iop", source, '-o', 'sun-warm', chdir: dir)
      raise err unless status.success?

      data = memory.each_line.map { |pa, bytes| "#{pa.to_s(16)} #{bytes.unpack1('H*')}\n" }.join
      output, err, status = Open3.capture3('./sun-warm', chdir: dir, stdin_data: data)
      raise "Sun l2warm failed: #{status} #{err}" unless status.success?

      checked = 0
      output.each_line do |line|
        index, row, hex = line.split
        path = paths.fetch(Integer(index))
        actual = table.fetch(path).fetch(:rows).fetch(Integer(row))
        raise "#{path}[#{row}] expected #{hex}, got #{actual.to_s(16)}" unless actual == hex.hex

        checked += 1
      end
      raise 'incomplete PLI comparison' unless checked == table.values.sum { |entry| entry[:rows].size }

      checked
    end
  end
end
