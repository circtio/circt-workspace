# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../../examples/sparc_t1/utilities/diagnostics'
require_relative '../../../../examples/sparc_t1/utilities/execution'

RSpec.describe SparcT1::Diagnostics, :slow, timeout: 120 do
  around { |example| Dir.mktmpdir { |dir| @root = dir; example.run } }

  def generate(name)
    output = File.join(@root, name.split(':').first)
    diagnostic = described_class.build(name, out_dir: output)
    expect(described_class.load(output).name).to eq(name)
    expect(diagnostic.rtl_timeout).to eq(50_000)
    expect(diagnostic.memory.read(0x40020, 4)).to be_positive
    expect(diagnostic.good_traps).to include(0x82000)
    expect(diagnostic.bad_traps).to include(0x82020)
    expect(diagnostic.witness).not_to equal(diagnostic.witness)
    reset, extended = { 'red_pcr_pic:chip8_mini' => [0x164, 0x403ec], 'red_tlb:chip8_mini' => [0x144, 0x403cc],
                        'fitod_rnd_near:chip8_full' => [0x144, 0x403cc], 'fitos_rnd_near:chip8_full' => [0x144, 0x403cc],
                        'tso_fs8cvs:chip8' => [0x144, 0x40650] }.fetch(name)
    expect(diagnostic.event_addresses).to eq(
      0x82000 => 0x82000, 0x82020 => 0x82020,
      0x122000 => 0x1000122000, 0x122020 => 0x1000122020,
      (0xfffff0000000 | reset) => (0xfff0000000 | reset), extended => extended,
      0x1834144 => 0x1101834144, 0x183414c => 0x110183414c
    )
    expect(diagnostic.event_addresses).to be_frozen
    expect { diagnostic.event_addresses.fetch(0x1000122000) }.to raise_error(KeyError)
    diagnostic
  end

  # Expand the straight-line blocks in the pinned images. Use the
  # actual displacements here, independently of the witness's label map.
  def reset_path(strand, strands)
    path = (0..28).step(4).map { |offset| ['.RED_EXT_SEC.Power_On_Reset', offset] }
    return path if strands == 1

    # Strand 0 falls through all dispatches. The others take brnz after
    # the delay slot and join it at skip_start_th.
    (0..(strand.zero? ? 0x260 : 0x5c)).step(4) do |offset|
      path << ['.RED_EXT_SEC.HRedmode_Reset_Handler', offset]
    end
    # Stop at the STB. All strands reach it before any can leave the barrier.
    (0..0x40).step(4) { |offset| path << ['.RED_EXT_SEC.skip_start_th', offset] }
    path
  end

  # A fault or fetch bypass can expose different physical PC bits.
  def pc_pair(diag, label, offset, observed_pa)
    va, pa = diag.symbols.fetch(label).values_at(:va, :pa)
    [va + offset.to_i, observed_pa || pa + offset.to_i]
  end

  # Construct a synthetic trace from actual Midas symbols. Then hide one
  # checkpoint, keeping trap PCs, order, counts and memory intact.
  def check_trace(diag, hide:, expected:)
    n = diag.finish_mask.bit_length
    records = []
    index = nil
    boots = n.times.map { |strand| reset_path(strand, n) }
    bodies = n.times.map { |strand| yield(strand) }
    [boots, bodies].each do |phase|
      phase.each_with_index do |path, strand|
        path.each do |label, offset, observed_pa|
          index = records.size if label == hide && offset.to_i.zero?
          va, pa = pc_pair(diag, label, offset, observed_pa)
          records << format("%d\t%d\t%x\t%x\n", records.size + 1, strand, va, pa)
        end
      end
    end
    trace = File.join(@root, 'retire.tsv')
    cycles = records.size + (n == 1 ? 0 : 128)
    File.write(File.join(@root, 'cycles.txt'), "#{cycles} #{records.size}\n")
    File.write(trace, records.join)
    run = -> { SparcT1::Simulator.check_trace(@root, diag, diag.expected_bytes) }
    expect(run.call.fetch('program')).to eq('strands' => n, 'checkpoints' => expected)
    expect(index).not_to be_nil
    records[index] = "#{index + 1}\t#{n - 1}\t44444\t44444\n"
    File.write(trace, records.join)
    expect { run.call }.to raise_error(ArgumentError, /expected #{Regexp.escape(hide)}/)
  end

  it 'assembles the original red-mode PCR/PIC smoke test with only strand 0 active' do
    diag = generate('red_pcr_pic:chip8_mini')
    expect(diag.finish_mask).to eq(1)
    expect(diag.max_cycle).to eq(100_000)
    expect(diag.memory.read(3_008_000, 8)).to eq(0x5aaaaaaa5aaaaaaa)
    expect(diag.expected_bytes).to be_empty
    # wr %pcr, wr %pic, brnz and bne to bad_end.
    expect(diag.memory.read(0x2dde58, 4)).to eq(0xa1800001)
    expect(diag.memory.read(0x2dde5c, 4)).to eq(0xa3800001)
    expect(diag.memory.read(0x2ddeb8, 4)).to eq(0x0acec008)
    expect(diag.memory.read(0x2ddec4, 4)).to eq(0x12800005)
    points = { 'Power_On_Reset' => 1, 'check' => 1, 'read_pic' => 1, 'set_red' => 1,
               'RED_Mode_Other_Reset' => 1, 'pcr' => 1, 'pic' => 1, 'good_trap' => 1 }
    check_trace(diag, hide: '.RED_SEC0.read_pic', expected: points) do
      path = (0..0x3c).step(4).map { |offset| ['.RED_SEC0.check', offset] }
      path << '.RED_SEC0.read_pic'
      (0..16).step(4) { |offset| path << ['.RED_SEC0.set_red', offset] }
      (0..32).step(4) { |offset| path << ['.RED_EXT_SEC.RED_Mode_Other_Reset', offset] }
      (0..40).step(4) { |offset| path << ['.RED_SEC0.pcr', offset] }
      path << '.HTRAPS.good_trap'
    end
  end

  it 'assembles red_tlb and checks all 64 ITLB and DTLB entries before accepting its good trap' do
    diag = generate('red_tlb:chip8_mini')
    expect(diag.finish_mask).to eq(1)
    expect(diag.max_cycle).to eq(500_000)
    expect(diag.expected_bytes).to be_empty
    # The two loop counts and the ASI 0x55 and 0x5d stores and loads
    # distinguish this diagnostic from the single-strand PCR/PIC test.
    expect([0x3006018, 0x300607c].map { |pa| diag.memory.read(pa, 4) }).to eq([0x8e102040] * 2)
    expect([0x300601c, 0x3006020, 0x3006080, 0x3006098].map { |pa| diag.memory.read(pa, 4) })
      .to eq([0xc0f04aa0, 0xc0f08ba0, 0xc6d84aa0, 0xc8d88ba0])
    expected = { 'Power_On_Reset' => 1, 'check' => 1, 'wr_tlbs' => 1, 'write_itlb' => 64, 'write_dtlb' => 64,
                 'set_red' => 1, 'RED_Mode_Other_Reset' => 1, 'red_tlb' => 1, 'read_itlb' => 64,
                 'check_itlb' => 64, 'read_dtlb' => 64, 'check_dtlb' => 64, 'good_trap' => 1 }
    check_trace(diag, hide: '.RED_SEC0.tlb_data_access_loop', expected: expected) do
      block = ->(label, a, b) { (a..b).step(4).map { |i| [label, i] } }
      start = block.call('.RED_SEC0.check', 0, 24)
      write = block.call('.RED_SEC0.tlb_data_access_loop_wr', 0, 24)
      trap = block.call('.RED_SEC0.check', 0x38, 0x4c)
      vector = block.call('.RED_EXT_SEC.RED_Mode_Other_Reset', 0, 28)
      read = block.call('.RED_SEC0.tlb_data_access_loop', 0, 0x40)
      path = start + write * 64 + trap + vector + block.call('.RED_SEC0.red_tlb', 0, 8) +
             read * 64 + block.call('.RED_SEC0.red_tlb', 0x50, 0x58) + ['.HTRAPS.good_trap']
      expect(path.size + 8).to eq(1572)
      path
    end
  end

  # Independently check all of Sun's expected conversion and exception
  # constants. The guest's unqualified bne,a checks only the low 32 bits.
  def check_conversions(diag, op, cases)
    format = op == 'fitod' ? 'G' : 'g'
    input, output, flags = %w[source1 result cexc_flag].map { |label| diag.symbols.fetch(".MAIN.#{label}").fetch(:pa) }
    cases.times do |i|
      value = [diag.memory.read(input + 4 * i, 4)].pack('N').unpack1('l>')
      bits = [value].pack(format)
      expect(diag.memory.read(output + bits.bytesize * i, bits.bytesize)).to eq(bits.unpack1('H*').hex)
      expect(diag.memory.read(flags + 8 * i, 8)).to eq(bits.unpack1(format) == value ? 0 : 1)
    end
  end

  def observe_conversion(diag, path)
    witness = diag.witness
    (reset_path(0, 1) + path).each do |label, offset, observed_pa|
      va, pa = pc_pair(diag, label, offset, observed_pa)
      witness.observe(strand: 0, va: va, pa: pa)
    end
    witness.validate!
  end

  {
    'fitod' => [7, 0x89a01900, 0xc93de000, 0x1170000098, 0xc1e0000000000000],
    'fitos' => [45, 0x89a01880, 0xc925e000, 0x11700002e0, 0xcf00000000000000]
  }.each do |op, (cases, opcode, store, scratch, result)|
    it "checks the original #{op} conversions, both failure branches and the final L2 bytes" do
      diag = generate("#{op}_rnd_near:chip8_full")
      expect([diag.finish_mask, diag.max_cycle]).to eq([1, 500_000])
      check_conversions(diag, op, cases)
      # Verify the count, FP instruction, two stores, result and FSR
      # comparisons, annulled branches, loop back edge and trap words.
      locations = [0xac, 0xc4, 0xc8, 0xcc, 0x11c, 0x120, 0x128, 0x12c, 0x13c, 0x144, 0x148]
      expect(locations.map { |offset| diag.memory.read(0x1130000000 + offset, 4) })
        .to eq([0x82102000 | cases, opcode, store, 0xc32de008, 0x80a10006, 0x3280000a,
                0x80a14007, 0x32800007, 0x32bfffde, 0x91d02000, 0x91d02001])

      bytes = (scratch...scratch + 16).zip([result, 0].pack('Q>2').bytes).to_h
      expect(diag.expected_bytes).to eq(bytes)
      [scratch, scratch + 15].each do |pa|
        bad = bytes.merge(pa => bytes.fetch(pa) ^ 1)
        traps = [{ cycle: 10, strand: 0, pc: 0x1000122000 }]
        expect { diag.validate!(traps: traps, memory: bad, cycles: 10) }.to raise_error(ArgumentError, /memory mismatch/)
      end

      expected = { 'Power_On_Reset' => 1, 'HRedmode_Reset_Handler' => 1, 'entry_fault' => 1,
                   'ITLB_miss' => 1, 'iretry' => 1, 'main' => 1, 'fsr_fault' => 1,
                   'DTLB_miss' => 1, 'retry' => 1, op => cases, 'store_result' => cases, 'store_fsr' => cases,
                   'check_result' => cases, 'check_fsr' => cases, 'test_pass' => 1, 'good_trap' => 1 }
      # Work from instruction offsets in the original .MAIN section.
      block = ->(label, bytes) { bytes.step(4).map { |offset| [label, offset] } }
      body = block.call('.MAIN.main', 0xb4..0x140).reject { |_, offset| [0x124, 0x130].include?(offset) }
      # The IFU can bypass the ITLB on sequential paired instructions.
      body.each { |step| step << (0x20000000 + step[1]) if [0xbc, 0x104, 0x13c].include?(step[1]) }
      path = block.call('.RED_EXT_SEC.HRedmode_Reset_Handler', 0..0x38) + [['.MAIN.main', 0, 0]] +
             block.call('.HTRAPS.HT0_Fast_Instr_Access_MMU_Miss_0x64', 0..32) +
             block.call('.HTRAPS.immu_trap_done', 0..68) +
             block.call('.MAIN.main', 0..0xb0) + [['.MAIN.main', 0xb4, 0x200000b4]] +
             block.call('.HTRAPS.HT0_Fast_Data_Access_MMU_Miss_0x68', 0..32) +
             block.call('.HTRAPS.dmmu_trap_done', 0..64) + (body * cases)[0...-1] +
             ['.MAIN.test_pass', '.TRAPS.good_trap']
      check_trace(diag, hide: '.MAIN.test_pass', expected: expected) { path }

      # Removing a conversion, comparison branch, or the loop delay slot
      # must invalidate a trace even when the final trap and bytes agree.
      [0xc4, 0x120, 0x12c, 0x140].each do |offset|
        altered = path.dup
        altered.delete_at(altered.index(['.MAIN.main', offset]))
        expect { observe_conversion(diag, altered) }.to raise_error(ArgumentError, /expected \.MAIN\.#{op}_loop/)
      end
      # Neither the retry nor the instruction after the annulled delay
      # slot can reuse a preceding fetch.
      [0xb4, 0x134].each do |offset|
        altered = path.dup
        altered[altered.index(['.MAIN.main', offset])] = ['.MAIN.main', offset, 0x20000000 + offset]
        expect { observe_conversion(diag, altered) }.to raise_error(ArgumentError, /VA\/PA disagreement/)
      end
    end
  end

  it 'assembles the original false-sharing test with one independent witness word per strand' do
    diag = generate('tso_fs8cvs:chip8')
    expect(diag.finish_mask).to eq(0xffff_ffff)
    expect(diag.max_cycle).to eq(3_000_000)
    # brnz %g3,skip_start_th and the CIOP mov tid / stx %g1,[%g3]
    # pairs in macros.m4. Verify the witness PCs really are those words.
    expect(diag.memory.read(0x40118, 4)).to eq(0x0ac8c083)
    (1..31).each do |i|
      start = diag.symbols.fetch(".RED_EXT_SEC.start_th_#{i}").fetch(:pa)
      expect(diag.memory.read(start, 4)).to eq(0x82102000 | i)
      expect(diag.memory.read(start + 12, 4)).to eq(0xc270c000)
    end
    # Barrier lock, publish, poll and the store / load / subcc / bne / ta.
    expect(diag.memory.read(0x40350, 4)).to eq(0xe26c0000)
    expect(diag.memory.read(0x40364, 4)).to eq(0xe22c0000)
    expect(diag.memory.read(0x40368, 4)).to eq(0xe20c0000)
    expect(diag.memory.read(0x1130000334, 4)).to eq(0xf2224000)
    expect(diag.memory.read(0x113000034c, 4)).to eq(0xe2024000)
    expect(diag.memory.read(0x1130000350, 4)).to eq(0xa2a44019)
    expect(diag.memory.read(0x1130000354, 4)).to eq(0x12800008)
    expect(diag.memory.read(0x1130000370, 4)).to eq(0x91d02000)
    points = { 'Power_On_Reset' => 32, 'HRedmode_Reset_Handler' => 32, 'coreavail' => 32,
               'brnz' => 32, 'INT_VEC_DIS' => 31, 'skip_start_th' => 32,
               'barrier_stb' => 32, 'barrier_exit' => 32,
               'loop1_fault' => 32, 'DTLB_miss' => 32, 'retry' => 32,
               'th_main' => 32, 'loop1' => 128, 'check_done' => 32, 'good_trap' => 32 }
    miss = (0..32).step(4).map { |offset| ['.HTRAPS.HT0_Fast_Data_Access_MMU_Miss_0x68', offset] }
    retry_path = (0..64).step(4).map { |offset| ['.HTRAPS.dmmu_trap_done', offset] }
    setup = (0..32).step(4).map { |offset| ['.MAIN.go', offset] }
    store_loop = (0..16).step(4).map { |offset| ['.MAIN.loop1', offset] }
    finish = (20..48).step(4).map { |offset| ['.MAIN.loop1', offset] }
    wait = (0x44..0x54).step(4).map { |offset| ['.RED_EXT_SEC.skip_start_th', offset] }
    check_trace(diag, hide: '.MAIN.th_main_31', expected: points) do |i|
      entry = (0..8).step(4).map { |offset| [".MAIN.th_main_#{i}", offset] }
      [*wait, *entry, *setup, ['.MAIN.loop1', 0, 0x20000334], *miss, *retry_path,
       *(store_loop * 4), *finish, '.MAIN.good_end', '.TRAPS.good_trap']
    end
    expect(diag.memory.read(0x1170000000, 4)).to eq(0xbeef)
    words = 32.times.map do |strand|
      Array.new(4) { |i| diag.expected_bytes.fetch(0x1170000000 + strand * 4 + i) }.pack('C*').unpack1('N')
    end
    expect(words).to eq(Array.new(32) { |i| 0x60000003 + i * 8 })
  end

  it 'requires physical trap events in order and the full strand mask plus final coherent bytes' do
    diag = generate('tso_fs8cvs:chip8')
    traps = Array.new(32) { |i| { strand: i, cycle: 100 + i, pc: 0x1000122000 } }
    validate = ->(rows, bytes = diag.expected_bytes, cycles = 132) { diag.validate!(traps: rows, memory: bytes, cycles: cycles) }
    expect(validate.call(traps)).to be(true)
    expect(validate.call(traps.map { |row| row.merge(va: 0x122000) })).to be(true)
    [0x82000, 0x122020, 0x122004, 0x1000000122000, nil].each do |invalid|
      expect { validate.call([traps.first.merge(va: invalid)] + traps.drop(1)) }.to raise_error(ArgumentError, /virtual/)
    end
    expect(validate.call(traps + [traps.last.merge(cycle: 132)])).to be(true)
    expect { validate.call(traps.take(31) + [traps[30]]) }.to raise_error(ArgumentError, /mask/)
    expect { validate.call(traps.reverse) }.to raise_error(ArgumentError, /event/)
    expect { validate.call(traps, {}, 3_000_001) }.to raise_error(ArgumentError, /cycle count/)
    expect { validate.call(traps, diag.expected_bytes.except(0x4c540)) }.to raise_error(ArgumentError, /4c540/)
    expect { validate.call(traps, diag.expected_bytes.merge(0x117000007f => 0)) }.to raise_error(ArgumentError, /117000007f/)
    [0x82020, 0x1000122020, 0x122000, *diag.forbidden_pcs].each do |pc|
      expect { validate.call(traps + [traps.last.merge(pc: pc, cycle: 132)]) }.to raise_error(ArgumentError)
    end
  end

  it 'reproduces identical inputs via the CLI and detects altered inputs even with refreshed hashes' do
    original = generate('red_pcr_pic:chip8_mini')
    out = File.join(@root, 'fresh test')
    cli = File.expand_path('../../../../examples/sparc_t1/bin/diagnostics', __dir__)
    stdout, err, status = Open3.capture3(cli, original.name, '--out', out)
    expect(status.success?).to be(true), err
    expect(JSON.parse(stdout)).to eq(original.metadata)
    expect(Open3.capture3(cli, '--check', out).last.success?).to be(true)
    manifest = File.join(out, 'diagnostic.json')
    File.write(manifest, JSON.generate(original.metadata.merge('finish_mask' => 0)))
    expect { described_class.load(out) }.to raise_error(ArgumentError, /inconsistent/)
    {
      'diag.ev' => ["trig_pc_d (1,0x0000000000040020) -> warmrst()\n", /unsupported/],
      'symbol.tbl' => [".MAIN.main\t0000000020000000 0130000000 1130000000\n", /duplicate/],
      'mem.image' => ["@0000000000800000\n0000000000000000\n", /input mismatch/]
    }.each do |file, (suffix, message)|
      path = File.join(out, file)
      contents = File.binread(path)
      File.binwrite(path, contents + suffix)
      info = JSON.parse(stdout)
      info['sha256'][file] = Digest::SHA256.file(path).hexdigest
      File.write(manifest, JSON.generate(info))
      expect { described_class.load(out) }.to raise_error(ArgumentError, message)
      File.binwrite(path, contents)
    end
  end
end
