# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'tmpdir'
require_relative '../../../../examples/sparc_t1/utilities/diagnostics'

RSpec.describe 'OpenSPARC chip8 Sun DDR2 memory model', :slow, timeout: 120 do
  def compile_pli(dir)
    root = SparcT1::Source::ROOT
    file = 'tools/pli/mem/mem.c'
    SparcT1::Source.verify_files!(root, [file])
    # Keep the copyright and the three routines intact. The rest of the
    # PLI library needs commercial simulator headers and registration.
    source = File.binread(File.join(root, file))
    header = source.split('#ifndef _MEM_H_', 2).first
    functions = %w[hamming addr_parity cal_4channel].map do |name|
      source[/^(?:void|long long) #{name}\(.*?^}/m] || raise("missing Sun #{name}")
    end
    File.write(File.join(dir, 'sun_dram.inc'), header + functions.join("\n\n"))
    driver = File.join(__dir__, 'sun_dram.cc')
    log, status = Open3.capture2e('c++', '-std=c++17', '-I.', "-I#{File.dirname(root, 2)}",
                                 driver, '-o', 'sun-dram', chdir: dir)
    expect(status).to be_success, log
  end

  it 'agrees with Sun on addresses, DQ and CB for every DRAM beat of every registered diagnostic' do
    Dir.mktmpdir do |dir|
      compile_pli(dir)
      # Pin the sizes so a truncated image or skipped high rank fails.
      counts = { 'red_pcr_pic:chip8_mini' => [8416, 0, 5376, 0],
                 'red_tlb:chip8_mini' => [8408, 0, 5376, 0],
                 'fitod_rnd_near:chip8_full' => [8392, 0, 5408, 0],
                 'fitos_rnd_near:chip8_full' => [8392, 0, 5444, 0],
                 'tso_fs8cvs:chip8' => [8432, 0, 5688, 0] }
      expect(counts.keys).to match_array(SparcT1::Diagnostics::PROFILES.keys)
      counts.each do |name, beats|
        diag = SparcT1::Diagnostics.build(name, out_dir: File.join(dir, name.split(':').first))
        data = diag.memory.each_line.map { |pa, bytes| "#{pa.to_s(16)} #{bytes.unpack('H16' * 8).join(' ')}\n" }.join
        log, status = Open3.capture2e('./sun-dram', chdir: dir, stdin_data: data)
        expect(status).to be_success, "#{name} #{log}"
        expect(log).to eq("#{beats.join(' ')}\n"), "#{name} #{log}"
      end
    end
  end
end
