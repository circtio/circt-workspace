# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../examples/sparc_t1/utilities/diagnostics'

RSpec.describe SparcT1::Diagnostics::Witness do
  # Small stand-in symbol tables keep the negative controls independent of
  # a toolchain, a simulator, and the external Sun source checkout.
  let(:red) do
    symbols = %w[check read_pic set_red pcr pic].zip([0x10, 0x50, 0x54, 0x8c, 0xa0]).to_h do |name, address|
      [".RED_SEC0.#{name}", { va: address, pa: address }]
    end
    symbols['.RED_EXT_SEC.Power_On_Reset'] = { va: 0x40020, pa: 0x40020 }
    symbols['.RED_EXT_SEC.RED_Mode_Other_Reset'] = { va: 0x400a0, pa: 0x400a0 }
    symbols['.HTRAPS.good_trap'] = { va: 0x82000, pa: 0x82000 }
    described_class.new(symbols: symbols, name: 'red_pcr_pic:chip8_mini')
  end

  let(:tso) do
    symbols = 32.times.to_h do |strand|
      pc = 0x190 + strand * 12
      [".MAIN.th_main_#{strand}", { va: pc, pa: 0x1000 + pc }]
    end
    # Relocate the bootstrap and give it a nonidentity translation.
    symbols['.RED_EXT_SEC.Power_On_Reset'] = { va: 0x7000, pa: 0x8000 }
    symbols['.RED_EXT_SEC.HRedmode_Reset_Handler'] = { va: 0x7100, pa: 0x8100 }
    (1..31).each do |i|
      pc = 0x7174 + 16 * (i - 1)
      symbols[".RED_EXT_SEC.start_th_#{i}"] = { va: pc, pa: pc + 0x1000 }
    end
    symbols['.RED_EXT_SEC.skip_start_th'] = { va: 0x7364, pa: 0x8364 }
    symbols['.RED_EXT_SEC.sync_thr_wait_for_inc'] = { va: 0x7390, pa: 0x8390 }
    symbols['.RED_EXT_SEC.sync_thr_wait_for_all'] = { va: 0x73a8, pa: 0x83a8 }
    symbols['.HTRAPS.HT0_Fast_Data_Access_MMU_Miss_0x68'] = { va: 0x80d00, pa: 0x80d00 }
    symbols['.HTRAPS.dmmu_trap_done'] = { va: 0x84368, pa: 0x84368 }
    symbols['.MAIN.go'] = { va: 0x310, pa: 0x1310 }
    symbols['.MAIN.loop1'] = { va: 0x334, pa: 0x1334 }
    symbols['.MAIN.check_done'] = { va: 0x35c, pa: 0x135c }
    symbols['.MAIN.good_end'] = { va: 0x370, pa: 0x1370 }
    symbols['.TRAPS.good_trap'] = { va: 0x122000, pa: 0x1000122000 }
    described_class.new(symbols: symbols, name: 'tso_fs8cvs:chip8')
  end

  def retire_red(*addresses)
    addresses.each { |pc| red.observe(strand: 0, va: pc, pa: pc) }
  end

  def start_tso(strand, through: nil)
    boot_words(strand, 0x7000, 0x701c)
    boot_words(strand, 0x7100, through || (strand.zero? ? 0x7360 : 0x715c))
    boot_words(strand, 0x7364, 0x73a4) unless through
  end

  def start_all
    32.times { |strand| start_tso(strand) }
    32.times { |strand| boot_words(strand, 0x73a8, 0x73b8) }
  end

  def boot_words(strand, first, last)
    first.step(last, 4) { |va| tso.observe(strand: strand, va: va, pa: va + 0x1000) }
  end

  def retire_handler(strand)
    (0x80d00..0x80d20).step(4) { |pc| tso.observe(strand: strand, va: pc, pa: pc) }
    (0x84368..0x843a8).step(4) { |pc| tso.observe(strand: strand, va: pc, pa: pc) }
  end

  def enter_tso(strand)
    boot_words(strand, 0x190 + 12 * strand, 0x198 + 12 * strand)
    boot_words(strand, 0x310, 0x330)
  end

  def retire_tso(strand, stores, omit: nil)
    enter_tso(strand)
    tso.observe(strand: strand, va: 0x334, pa: 0x334)
    retire_handler(strand)
    path = (0x334..0x344).step(4).to_a * stores + (0x348..0x364).step(4).to_a + [0x370]
    path.each do |va|
      next if va == omit

      paired = [0x33c, 0x344, 0x34c, 0x354].include?(va) && strand.odd?
      tso.observe(strand: strand, va: va, pa: paired ? va : va + 0x1000)
    end
    tso.observe(strand: strand, va: 0x122000, pa: 0x1000122000)
  end

  let(:reset) { (0x40020..0x4003c).step(4).to_a }
  let(:red_prefix) { reset + (0x10..0x64).step(4).to_a }
  let(:red_body) { red_prefix + (0x400a0..0x400c0).step(4).to_a + (0x8c..0xb4).step(4).to_a + [0x82000] }

  it 'requires the reset transfer and RED-mode trap before checking PCR/PIC' do
    expect(red_body.size).to eq(51)
    retire_red(*red_body)
    expect(red.validate!).to eq('strands' => 1, 'checkpoints' => {
      'Power_On_Reset' => 1, 'set_red' => 1, 'RED_Mode_Other_Reset' => 1,
      'check' => 1, 'read_pic' => 1, 'pcr' => 1, 'pic' => 1, 'good_trap' => 1
    })
  end

  it 'rejects a missing jump delay slot, a wrong reset target or a bypassed RED trap' do
    expect { retire_red(0x10) }.to raise_error(ArgumentError, /Power_On_Reset/)
    retire_red(*reset.take(7))
    expect { retire_red(0x10) }.to raise_error(ArgumentError, /Power_On_Reset/)
    retire_red(reset.last)
    expect { retire_red(0x48) }.to raise_error(ArgumentError, /check/)
    retire_red(*red_prefix.drop(8))
    expect { retire_red(0x8c) }.to raise_error(ArgumentError, /RED_Mode_Other_Reset/)
  end

  it 'rejects skipped or repeated labels and unanticipated strands' do
    retire_red(*reset)
    expect { retire_red(0x82000) }.to raise_error(ArgumentError, /check/)
    expect { red.observe(strand: 1, va: 0x40020, pa: 0x40020) }.to raise_error(ArgumentError, /strand/)
    retire_red(*red_body.drop(8).take_while { |va| va != 0x8c })
    expect { retire_red(0x50) }.to raise_error(ArgumentError, /pcr/)
    expect { red.validate! }.to raise_error(ArgumentError, /strand 0/)
  end

  [0x38, 0x3c, 0x400a4, 0x98, 0xa4, 0xb4].each do |pc|
    it "rejects RED with missing instruction at 0x#{pc.to_s(16)} even if the final trap is good" do
      expect { retire_red(*(red_body - [pc])) }.to raise_error(ArgumentError, /expected/)
    end
  end

  it 'only admits each peer after its own INT_VEC_DIS store, including interleaved launches' do
    start_tso(0, through: 0x717c)
    expect { start_tso(1) }.to raise_error(ArgumentError, /INT_VEC_DIS/)
    expect { boot_words(0, 0x7184, 0x7184) }.to raise_error(ArgumentError, /start_th_1/)
    boot_words(0, 0x7180, 0x7180)
    start_tso(1)
    expect { start_tso(2) }.to raise_error(ArgumentError, /INT_VEC_DIS/)
    boot_words(0, 0x7184, 0x7190)
    start_tso(2)
    expect { boot_words(1, 0x7180, 0x7180) }.to raise_error(ArgumentError, /sync_thr_wait_for_all/)
  end

  it 'requires only the bootstrap strand to fall through after brnz and its delay slot' do
    start_tso(0, through: 0x7154)
    expect { boot_words(0, 0x715c, 0x715c) }.to raise_error(ArgumentError, /HRedmode/)
    boot_words(0, 0x7158, 0x715c)
    expect { boot_words(0, 0x7364, 0x7364) }.to raise_error(ArgumentError, /HRedmode/)
    boot_words(0, 0x7160, 0x7180)
    start_tso(1, through: 0x7158)
    expect { boot_words(1, 0x7364, 0x7364) }.to raise_error(ArgumentError, /HRedmode/)
    boot_words(1, 0x715c, 0x715c)
    expect { boot_words(1, 0x7160, 0x7160) }.to raise_error(ArgumentError, /skip_start_th/)
  end

  it 'checks the original virtual and translated physical PC and the correct thread entry' do
    expect { tso.observe(strand: 0, va: 0x7000, pa: 0x8004) }.to raise_error(ArgumentError, /VA\/PA/)
    start_all
    expect { tso.observe(strand: 8, va: 0x1f0, pa: 0x1f0) }.to raise_error(ArgumentError, /VA\/PA/)
    expect { tso.observe(strand: 8, va: 0x800, pa: 0x11f0) }.to raise_error(ArgumentError, /VA\/PA/)
    expect { tso.observe(strand: 8, va: 0x1fc, pa: 0x11fc) }.to raise_error(ArgumentError, /th_main_8/)
    expect { tso.observe(strand: -1, va: 0, pa: 0) }.to raise_error(ArgumentError, /strand/)
    expect { tso.observe(strand: 32, va: 0, pa: 0) }.to raise_error(ArgumentError, /strand/)
    expect { tso.observe(strand: 0, va: nil, pa: 0) }.to raise_error(ArgumentError)
    expect { tso.observe(strand: 0, va: 0, pa: 1 << 40) }.to raise_error(ArgumentError)
    expect { tso.observe(strand: 0, va: 0x40022, pa: 0x40020) }.to raise_error(ArgumentError, /invalid VA\/PA/)
    expect { tso.observe(strand: 0, va: 0x40020, pa: 0x40022) }.to raise_error(ArgumentError, /invalid VA\/PA/)
  end

  it 'requires all 32 independent paths with exactly four stores each' do
    start_all
    expect { retire_tso(3, 3) }.to raise_error(ArgumentError, /loop1/)
    expect { retire_tso(8, 5) }.to raise_error(ArgumentError, /loop1/)
    expect { tso.validate! }.to raise_error(ArgumentError, /strand 0/)
  end

  it 'separates the first fault from mapped stores and requires the DTLB handler and retry' do
    start_all
    retire_handler(0) # A separate kernel miss precedes the test body.
    enter_tso(0)
    expect { tso.observe(strand: 0, va: 0x334, pa: 0x1334) }.to raise_error(ArgumentError, /VA\/PA/)
    tso.observe(strand: 0, va: 0x334, pa: 0x334)
    expect { tso.observe(strand: 0, va: 0x334, pa: 0x1334) }.to raise_error(ArgumentError, /MMU_Miss/)
    expect { tso.observe(strand: 0, va: 0x80d00, pa: 0x80d04) }.to raise_error(ArgumentError, /VA\/PA/)
    retire_handler(0)
    expect { tso.observe(strand: 0, va: 0x338, pa: 0x1338) }.to raise_error(ArgumentError, /loop1/)
    expect { tso.observe(strand: 0, va: 0x334, pa: 0x334) }.to raise_error(ArgumentError, /VA\/PA/)
    tso.observe(strand: 0, va: 0x334, pa: 0x1334)
    expect { retire_handler(0) }.to raise_error(ArgumentError, /loop1/)
  end

  [0x338, 0x344, 0x34c, 0x350, 0x354, 0x358, 0x364, 0x370].each do |pc|
    it "rejects TSO omitting 0x#{pc.to_s(16)} with all stores and the good trap still present" do
      start_all
      expect { retire_tso(0, 4, omit: pc) }.to raise_error(ArgumentError, /expected/)
    end
  end

  it 'permits a next-instruction bypass only with the exact VA in eligible slots' do
    start_all
    # Identical th_main_N code, different alignment. The delay slot of
    # th_main_1 can use the paired word. That of th_main_0 is a fresh fetch.
    boot_words(1, 0x19c, 0x1a0)
    tso.observe(strand: 1, va: 0x1a4, pa: 0x1a4)
    boot_words(0, 0x190, 0x194)
    expect { tso.observe(strand: 0, va: 0x198, pa: 0x198) }.to raise_error(ArgumentError, /VA\/PA/)
    boot_words(0, 0x198, 0x198)
    boot_words(0, 0x310, 0x310)
    expect { tso.observe(strand: 0, va: 0x314, pa: 0x2314) }.to raise_error(ArgumentError, /VA\/PA/)
    tso.observe(strand: 0, va: 0x314, pa: 0x314)
    expect { tso.observe(strand: 0, va: 0x318, pa: 0x318) }.to raise_error(ArgumentError, /VA\/PA/)
  end

  it 'permits complete synchronization retries but rejects a skipped barrier write or partial spin' do
    start_tso(0, through: 0x739c)
    3.times { boot_words(0, 0x7390, 0x739c) }
    boot_words(0, 0x73a0, 0x73a0)
    expect { boot_words(0, 0x73a8, 0x73a8) }.to raise_error(ArgumentError, /sync_thr_wait_for_inc/)
    boot_words(0, 0x73a4, 0x73b4)
    boot_words(0, 0x73a8, 0x73ac)
    expect { boot_words(0, 0x73b8, 0x73b8) }.to raise_error(ArgumentError, /sync_thr_wait_for_all/)
    (1..31).each { |strand| start_tso(strand) }
    boot_words(0, 0x73b0, 0x73b8)
    retire_tso(0, 4)
  end

  it 'keeps peers at the barrier until all 32 strands publish their increments' do
    31.times { |strand| start_tso(strand) }
    2.times { boot_words(1, 0x73a8, 0x73b4) }
    expect { boot_words(1, 0x73b8, 0x73b8) }.to raise_error(ArgumentError, /barrier.*31/)
    start_tso(31)
    boot_words(1, 0x73a8, 0x73b8)
    retire_tso(1, 4)
  end

  it 'counts each completed strand once, permits the good loop during drain and rejects re-entry' do
    start_all
    31.downto(1) { |i| retire_tso(i, 4) }
    expect { tso.validate! }.to raise_error(ArgumentError, /strand 0/)
    expect { tso.observe(strand: 1, va: 0x122008, pa: 0x1000122008) }.to raise_error(ArgumentError, /after good trap/)
    [4, 8, 12, 16, 0].each do |offset|
      tso.observe(strand: 1, va: 0x122000 + offset, pa: 0x1000122000 + offset)
    end
    retire_tso(0, 4)
    expect(tso.validate!).to eq('strands' => 32, 'checkpoints' => {
      'Power_On_Reset' => 32, 'HRedmode_Reset_Handler' => 32, 'coreavail' => 32,
      'brnz' => 32, 'INT_VEC_DIS' => 31, 'skip_start_th' => 32,
      'barrier_stb' => 32, 'barrier_exit' => 32,
      'loop1_fault' => 32, 'DTLB_miss' => 32, 'retry' => 32,
      'th_main' => 32, 'loop1' => 128, 'check_done' => 32, 'good_trap' => 32
    })
    [[0, 0x1000], [0x888, 0x888], [0x122004, 0x1000122008], [0x122014, 0x1000122014]].each do |va, pa|
      expect { tso.observe(strand: 0, va: va, pa: pa) }.to raise_error(ArgumentError, /after good trap/)
    end
  end
end
