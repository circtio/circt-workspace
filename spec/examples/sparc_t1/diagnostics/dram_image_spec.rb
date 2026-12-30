# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../support/icarus_trace'
require_relative '../../../../examples/sparc_t1/utilities/source'

RSpec.describe 'OpenSPARC chip8 DDR2 image' do
  def vectors
    random = Random.new(0x5a8c)
    data = { 0x40020 => 0x0500000003000b77_8410a00082106230 }
    128.times { |i| data[i * 16] = 1 << i }
    (4..36).each { |bit| data[(1 << bit) ^ 0x3f0000] = random.rand(1 << 128) }
    256.times { data[random.rand(1 << 33) << 4] = random.rand(1 << 128) }
    data
  end

  it 'matches Sun address, bank hash and ECC RTL at each pin for independent beats and all PA bits' do
    root = SparcT1::Source::ROOT
    inputs = %w[dram_addr_gen dram_ecc_gen].map { |name| "design/sys/iop/dram/rtl/#{name}.v" }
    SparcT1::Source.verify_files!(root, inputs)
    address, ecc = inputs.map { |file| File.join(root, file) }
    data = vectors
    Dir.mktmpdir do |dir|
      binary = File.join(dir, 'ddr')
      code = File.join(__dir__, 'dram_image.cc')
      output, status = Open3.capture2e('c++', '-std=c++17', "-I#{File.dirname(root, 2)}", code, '-o', binary)
      expect(status).to be_success, output

      ports = [{ addr_in: 36, config_reg: 9, rank1_present: 1, eight_bank_mode: 1, two_channel_mode: 1 },
               { addr_err: 1, rank_adr: 1, stack_adr: 1, bank_adr: 3, ras_adr: 15, cas_adr: 14, addr_parity: 1 }]
      rows = data.keys.map { |pa| [pa >> 4, 0x1f7, 1, 1, 0] }
      geometry = IcarusTrace.sample(dir, 'dram_addr_gen', [address], ports, rows, clocks: [])
      codes = IcarusTrace.sample(dir, 'dram_ecc_gen', [ecc], [{ data: 128 }, { ecc: 16 }],
                                data.values.map { |value| [value] }, clocks: [])
      text = data.each_with_index.map do |(pa, word), i|
        bits = geometry.fetch(i)
        expect(bits).to match(/\A0[01]+\z/)
        expect(codes.fetch(i)).to match(/\A[01]+\z/)
        cas = bits[21, 14].to_i(2)
        column = ((cas >> 1) & 0x400) | (cas & 0x3ff) # Skip the auto-precharge pin.
        cb = codes[i].to_i(2) ^ (bits.end_with?('1') ? 0xffff : 0)
        [pa, word >> 64, word & ((1 << 64) - 1), (pa >> 6) & 3, bits[1, 2].to_i(2), bits[3, 3].to_i(2),
         bits[6, 15].to_i(2), column, cb].map { |number| number.to_s(16) }.join(' ')
      end
      output, status = Open3.capture2e(binary, stdin_data: text.join("\n"))
      expect(status).to be_success, output
      expect(output).to eq("#{data.size}\n")
    end
  end
end
