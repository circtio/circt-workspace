# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../examples/sparc_t1/utilities/diagnostics'

RSpec.describe SparcT1::Diagnostics do
  it 'defaults to two boot checks and reserves the TLB and floating-point programs for explicit selection' do
    expect(described_class::DEFAULTS).to eq(%w[red_pcr_pic:chip8_mini tso_fs8cvs:chip8])
    expect(described_class::PROFILES.keys - described_class::DEFAULTS).to match_array(
      %w[red_tlb:chip8_mini fitod_rnd_near:chip8_full fitos_rnd_near:chip8_full]
    )
  end

  describe SparcT1::Diagnostics::Memory do
    it 'reads sparse physical lines as big endian, including explicit zero runs and a split word group' do
      memory = described_class.new(<<~IMAGE)
        @0000001170000038 // Section '.MAIN', segment 'data'
        0123456789abcdef 89abcdef01234567
        // zero_bytes 32
        @000000fff0000020
        0000000100000000
      IMAGE
      expect(memory.read(0x117000003c, 8)).to eq(0x89abcdef89abcdef)
      expect(memory.fetch(0x1170000067)).to eq(0)
      expect { memory.fetch(0x1170000068) }.to raise_error(KeyError)
      expect(memory.each_line.map { |pa, _| pa }).to eq([0x1170000000, 0x1170000040, 0xfff0000000])
      expect(memory.each_line.first.last).to eq(("\0" * 56).b + [0x0123456789abcdef].pack('Q>'))
    end

    it 'rejects malformed, overlapping or out-of-range image data instead of rounding or truncating' do
      header = "@0000000000040020\n"
      word = "0000000000000001\n"
      [word, header, header + '0000', header + '000000000000000x', header + '// zero_bytes -1',
       header + '// zero_bytes 99999999999', header + word + header + word,
       "@0000010000000000\n" + word, "@000000fffffffff8\n" + word * 2].each do |text|
        expect { described_class.new(text) }.to raise_error(ArgumentError)
      end
    end
  end

  it 'rejects unregistered names before accessing Midas or creating an output' do
    Dir.mktmpdir do |dir|
      out = File.join(dir, 'output')
      expect { described_class.build('tso_fs8cvs:chip8_mini', out_dir: out) }.to raise_error(ArgumentError, /unknown/)
      expect(File.exist?(out)).to be(false)
    end
  end

  it 'leaves existing content and symlink destinations untouched' do
    Dir.mktmpdir do |dir|
      file = File.join(dir, 'notes')
      File.write(file, 'keep')
      link = File.join(dir, 'alias')
      File.symlink(dir, link)
      [file, dir, link].each do |path|
        expect { described_class.build('red_pcr_pic:chip8_mini', out_dir: path) }.to raise_error(ArgumentError, /output/)
      end
      expect(File.read(file)).to eq('keep')
    end
  end
end
