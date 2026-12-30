# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../support/icarus_trace'
require_relative 'sun_warm'
require_relative '../../../../examples/sparc_t1/utilities/diagnostics'
require_relative '../../../../examples/sparc_t1/utilities/l2'

RSpec.describe SparcT1::L2 do
  def image(addresses)
    SparcT1::Diagnostics::Memory.new(addresses.map.with_index do |pa, i|
      data = Array.new(8) { |j| format('%016x', (i << 48) | (j << 24) | (0x51 + i)) }
      format("@%016x\n", pa) + data.each_slice(4).map { |row| row.join(' ') + "\n" }.join
    end.join)
  end

  it 'matches independent Sun PLI writes across every SRAM, bank, VUAD column and way' do
    addresses = [0, 0x55, 0x2aa, 0x3ff].product((0..3).to_a, (0..11).to_a).map do |set, bank, tag|
      (tag << 18) | (set << 8) | (bank << 6)
    end
    memory = image(addresses + [0xfff0000000])
    table = described_class.warm(memory)
    expect(table.size).to eq(304)
    expect(table.transform_values { |entry| entry[:width] }).to eq(described_class.layout)
    expect(SunWarm.compare!(memory, table)).to eq(2048 + 5 * addresses.size)
    expect(table.fetch('sctag3.tag.subbankab.way1')[:width]).to eq(28)
    expect(table.fetch('sctag3.subarray_15.inq_ary')[:width]).to eq(108)
    expect(table.fetch('scdata3.subbank_3.data_array_2.mem_1.way1_decc')[:width]).to eq(156)
  end

  it 'matches Icarus on the original ECC generators for single-bit inputs and random words' do
    rng = Random.new(101)
    file = File.join(SparcT1::Source::ROOT, 'lib/m1/m1.behV')
    Dir.mktmpdir do |dir|
      [[:zzecc_sctag_24b_gen, 22, 6], [:zzecc_sctag_pgen_32b, 32, 7]].each do |top, width, ecc_width|
        words = [0, (1 << width) - 1] + Array.new(width) { |i| 1 << i } + Array.new(512) { rng.rand(1 << width) }
        ports = [{ din: width == 22 ? 24 : 32 }, { parity: ecc_width }]
        result = IcarusTrace.sample(dir, top, [file], ports, words.zip, clocks: [])
        expected = result.map { |s| Integer(width == 22 ? s[1..] + s[0] : s, 2) }
        actual = words.map { |word| width == 22 ? described_class.tag_ecc(word) : described_class.data_ecc(word) }
        expect(actual).to eq(expected)
      end
    end
  end

  it 'rejects an overflowing set instead of replacing an existing preload' do
    expect { described_class.warm(image(Array.new(13) { |i| i << 18 })) }.to raise_error(ArgumentError, /12 ways/)
  end

  it 'decodes only the requested physical bytes and rejects eviction and corrupted observations' do
    pa = 0x11700000c0
    memory = image([pa, pa + (1 << 18)])
    preload = described_class.warm(memory)
    selected = [pa, pa + 7, pa + 8, pa + 63]
    watch = described_class.watch(preload, selected)
    expect(watch.size).to eq(4)
    expect(described_class.readback(watch, selected)).to eq(selected.to_h { |a| [a, memory.fetch(a)] })
    expect(described_class.decode(watch, pa)).to contain_exactly(
      include(bank: 3, set: 0, way: 0, tag: pa >> 18, valid: true, dirty: false, ecc_ok: true, parity_ok: true)
    )
    {
      'sctag3.tag.subbank01.way0' => [1, 64],
      'sctag3.subarray_8.inq_ary' => [1 << 52, 1 << 100, 1],
      'scdata3.subbank_3.data_array_0.mem_0.way0_decc' => [1 << 117, 1 << 140]
    }.each do |path, masks|
      masks.each do |mask|
        watch.fetch(path).fetch(:rows)[0] ^= mask
        expect { described_class.readback(watch, selected) }.to raise_error(ArgumentError)
        watch.fetch(path).fetch(:rows)[0] ^= mask
      end
    end
    expect(described_class.readback(preload, [])).to eq({})
  end

  it 'checks the live owner of a moved sector and rejects an ambiguous valid tag' do
    pa = 0x1170000000
    memory = image([pa, pa + (1 << 18)])
    table = described_class.warm(memory)
    moved = described_class.witnesses([pa + 7])
    moved.each do |path, entry|
      entry[:rows].each_key { |i| entry[:rows][i] = table.dig(path, :rows, i) || 0 }
    end
    tags = 2.times.map { |way| moved.fetch("sctag0.tag.subbank01.way#{way}")[:rows] }
    tags[1][0] = tags[0][0]
    expect { described_class.readback(moved, [pa + 7]) }.to raise_error(ArgumentError, /ambiguous/)

    tags[0][0] = 0
    expect(described_class.readback(moved, [pa + 7])).to eq(pa + 7 => memory.fetch(pa + (1 << 18) + 7))
  end

  SparcT1::Diagnostics::PROFILES.each_key do |name|
    it "checks all preloaded rows and the witness locations for #{name}", :slow, timeout: 120 do
      Dir.mktmpdir do |dir|
        diag = SparcT1::Diagnostics.build(name, out_dir: dir)
        table = described_class.warm(diag.memory)
        count = diag.memory.each_line.count { |pa, _| pa < 1 << 37 }
        expect(SunWarm.compare!(diag.memory, table)).to eq(2048 + count * 5)
        bytes = diag.expected_bytes.keys
        watch = described_class.watch(table, bytes)
        expect(described_class.readback(watch, bytes)).to eq(bytes.to_h { |pa| [pa, diag.memory.fetch(pa)] })
      end
    end
  end
end
