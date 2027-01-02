# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../support/icarus_trace'
require_relative 'array_rtl'

RSpec.describe SparcT1::L2::Arrays, timeout: 60 do
  include T1ArrayRTL

  # Drive rclk and fuse clocks explicitly, including changes between edges.
  # The only accepted X bits after startup are listed with each stimulus.
  def compare(files, inputs, outputs, rows, top: files.first, startup: 0, invalid: {}, memories: {})
    sun = files.map { |file| read(file, :sun) }.join("\n")
    staged = files.map { |file| read(file, :raised) }.join("\n")
    generated = generate(top, files)
    memories.each do |leaf, (width, depth)|
      expect(generated).to match(/\b#{leaf}_ext\s*\(/)
      expect(generated).to match(/reg\s+\[#{width - 1}:0\]\s+Memory\[0:#{depth - 1}\]/)
    end

    state = inputs.transform_values { 0 }
    vectors = rows.map { |row| state.merge!(row).values }
    Dir.mktmpdir do |dir|
      sample = lambda do |text|
        file = File.join(dir, 'device.sv')
        File.write(file, text)
        IcarusTrace.sample(dir, top, [file], [inputs, outputs], vectors, clocks: [])
      end
      expected = sample.call(sun)
      actual = [sample.call(staged), sample.call(generated)]
      expected.each_with_index.map do |bits, i|
        next if i < startup

        mask = Integer(bits.tr('01x', '001'), 2)
        expect(mask).to eq(invalid.fetch(i, 0)), "#{top} invalid payload at phase #{i} #{rows[i]} #{bits}"
        valid = bits.tr('x', '0')
        actual.each_with_index do |trace, index|
          expect(trace[i]).to eq(valid), "#{top} #{index.zero? ? 'stage' : 'generated'} mismatch at phase #{i} #{rows[i]} #{trace[i]} vs #{valid}"
        end
        Integer(valid, 2)
      end
    end
  end

  it 'preserves interleaved VUAD lanes, disabled reads, both read addresses, scan hold and conflicts' do
    pins = { rclk: 1, reset_l: 1, sehold: 1, rst_tri_en: 1, sel_rdaddr1: 1, rd_adr1: 5, rd_adr2: 5,
             wr_adr: 5, wr_en: 1, read_en: 1, word_wen: 4, din: 108 }
    rows = [{}, { rclk: 1 }, { rclk: 0, reset_l: 1 }]
    all = (1 << 108) - 1
    lanes = ('5' * 27).hex
    [
      { wr_en: 1, word_wen: 15, wr_adr: 0, din: all },
      { wr_adr: 31, din: 0 },
      { rd_adr2: 0, read_en: 1, word_wen: 5, din: all },
      { sel_rdaddr1: 1, rd_adr1: 31, wr_en: 0 },
      { sehold: 1, rd_adr1: 0 },
      { sehold: 0, rst_tri_en: 1, wr_en: 1, din: 0 },
      { rst_tri_en: 0, wr_en: 0 },
      { wr_en: 1, wr_adr: 0, din: lanes, word_wen: 5 },
      { wr_en: 0, rst_tri_en: 1 },
      { read_en: 0, rd_adr1: 31 },
      { read_en: 1 }
    ].each { |pins| rows << pins << { rclk: 1 } << { rclk: 0 } }
    data = compare(['bw_r_rf32x108'], pins, { dout: 108 }, rows, invalid: { 25 => lanes, 26 => lanes, 27 => lanes },
                   memories: { inq_ary: [108, 32] })
    expect(data.values_at(10, 13, 16, 19, 22, 28, 31, 34)).to eq([all, lanes, lanes, all, all, all, all, lanes])
  end

  it 'preserves 39-bit payload and ECC masks, a one-cycle interlock and wired OR across both data cells' do
    files = %w[bw_r_l2d bw_r_l2d_rep_top bw_r_l2d_rep_bot bw_r_l2d_32k]
    pins = { rclk: 1, arst_l: 1, sehold: 1, mem_write_disable: 1, wr_en: 1, word_en: 4, way_sel: 12, set: 10,
             col_offset: 1, decc_in: 156, decc_read_in: 156 }
    rows = [{}, { rclk: 1 }, { rclk: 0, arst_l: 1 }, { rclk: 1 }, { rclk: 0 }]
    invalid = {}
    results = {}
    all = (1 << 156) - 1
    [8, 9, 10, 11].each do |way|
      old = way.even? ? 0 : all
      rows << { way_sel: 1 << way, set: way.even? ? 0 : 1023, wr_en: 1, word_en: 15, col_offset: 1,
                decc_in: old, decc_read_in: 0 } << { rclk: 1 } << { rclk: 0 }
      16.times do |mask|
        value = (way * 0x4f2f79af + mask) * ((1 << 117) | (1 << 78) | (1 << 39) | 1)
        # First rising edge is interlocked. The following write must merge only enabled words.
        rows << { wr_en: 1, word_en: 15, decc_in: all ^ old, decc_read_in: 0 } << { rclk: 1 } << { rclk: 0 }
        rows << { word_en: mask, decc_in: value } << { rclk: 1 } << { rclk: 0 }
        enable = 4.times.sum { |i| mask[i] * (((1 << 39) - 1) << (39 * i)) }
        old = (value & enable) | (old & ~enable)
        rows << { wr_en: 0 } << { rclk: 1 } << { rclk: 0 }
        rows << { sehold: 1, way_sel: 0, set: 31, wr_en: 1 } << { rclk: 1 } << { rclk: 0 }
        invalid[rows.size - 2] = all
        invalid[rows.size - 1] = all
        invalid[rows.size] = all
        rows << { sehold: 0, way_sel: 1 << way, set: way.even? ? 0 : 1023, wr_en: 0 }
        rows << { rclk: 1 } << { rclk: 0, decc_read_in: 0x77 }
        results[rows.size - 2] = old
        results[rows.size - 1] = old | 0x77
        # Interlock the attempted write on the next access.
        rows << { mem_write_disable: 1, wr_en: 1, word_en: 15, decc_in: 0 } << { rclk: 1 } << { rclk: 0 }
        rows << { mem_write_disable: 0, word_en: 0 } << { rclk: 1 } << { rclk: 0 }
      end
      rows << { col_offset: 0, way_sel: 0 } << { rclk: 1 } << { rclk: 0 }
    end
    data = compare(files, pins, { decc_out: 156 }, rows, startup: 3, invalid: invalid,
                   memories: { way0_decc: [156, 1024], way1_decc: [156, 1024] })
    results.each { |index, expected| expect(data.fetch(index)).to eq(expected), "phase #{index}" }
  end

  it 'preserves all 12 tag ways, lookup ignoring bit zero, hold, BIST and two kinds of fuse writes' do
    pins = { rclk: 1, arst_l: 1, rst_tri_en: 1, sehold: 1, index: 10, rd_en: 1, wr_en: 1, way: 12,
             bist_index: 10, bist_rd_en: 1, bist_wr_en: 1, bist_way: 12, bist_wrdata0: 8, bist_wrdata1: 8,
             wrdata0: 28, wrdata1: 28, lkup_tag_d1: 27, fuse_l2t_rid: 6, fuse_l2t_wren: 1,
             fuse_l2t_repair_value: 7, fuse_l2t_repair_en: 2, efc_sctag_fuse_clk1: 1 }
    tags = 12.times.to_h { |n| [:"tag_way#{n}", 28] }
    outputs = { way_sel: 12, way_sel_1: 12, **tags, l2t_fuse_repair_en: 2, l2t_fuse_repair_value: 7 }
    rows = [{ arst_l: 1 }, { arst_l: 0 }, { rclk: 1 }, { rclk: 0 }, { rclk: 1 }, { rclk: 0 }]
    rows << { fuse_l2t_wren: 1, fuse_l2t_rid: 2, fuse_l2t_repair_value: 0x63, fuse_l2t_repair_en: 1 }
    rows << { arst_l: 1 } << { fuse_l2t_rid: 4, fuse_l2t_repair_value: 0x57, fuse_l2t_repair_en: 3 }
    rows << { efc_sctag_fuse_clk1: 1 } << { efc_sctag_fuse_clk1: 0 } << { fuse_l2t_rid: 2, fuse_l2t_wren: 0 }
    rows << { arst_l: 0 } << { arst_l: 1 }
    words = 12.times.map do |way|
      word = 0x45011 + way * 2
      rows << { wr_en: 1, index: 1023, way: 1 << way, wrdata0: word, wrdata1: word + 0x100 }
      rows << { rclk: 1 } << { wrdata0: 0, wrdata1: 0 } << { rclk: 0 }
      way[1].zero? ? word : word + 0x100
    end
    rows << { rst_tri_en: 1, wrdata1: 0 } << { rclk: 1 } << { rclk: 0 }
    rows << { rst_tri_en: 0, wr_en: 0, bist_wr_en: 1, bist_way: 2, bist_index: 1023, bist_wrdata0: 0x5a }
    rows << { rclk: 1 } << { rclk: 0 }
    words[1] = 0xa5a5a5a
    rows << { bist_wr_en: 0, bist_rd_en: 1, index: 0 } << { rclk: 1 } << { rclk: 0 }
    reads = []
    words.each do |word|
      rows << { sehold: 1, bist_rd_en: 0, lkup_tag_d1: word >> 1 } << { rclk: 1 } << { rclk: 0 }
      reads << rows.size - 1
    end
    data = compare(['bw_r_l2t'], pins, outputs, rows, startup: 4, memories: { way0: [28, 1024], way1: [28, 1024] })
    expect(data.values_at(7, 9, 11, 12)).to eq([0xe3, 0x197, 0xe3, 0])
    reads.each_with_index do |index, way|
      hit = (1 << (way + 12)) | (1 << way)
      expect(data[index] >> 9).to eq(words.reduce(hit) { |bus, word| (bus << 28) | word })
    end
  end

  it 'samples the tag payload and write inhibit on the falling local clock edge' do
    pins = { rclk: 1, arst_l: 1, rst_tri_en: 1, sehold: 1, index: 10, rd_en: 1, wr_en: 1, way: 2,
             bist_wr_en: 1, bist_rd_en: 1, wd_b_l: 28, lkuptag: 27 }
    rows = [{}, { rclk: 1 }, { rclk: 0 }, { rclk: 1 }, { rclk: 0 },
            { index: 777, wr_en: 1, way: 1, wd_b_l: 0x123 }, { rclk: 1 }, { wd_b_l: 0x456 }, { rclk: 0 },
            { wd_b_l: 0x789 }, { rclk: 1 }, { rst_tri_en: 1 }, { rclk: 0 },
            { rst_tri_en: 0, wr_en: 0, rd_en: 1 }, { rclk: 1 }, { rclk: 0 }, { rclk: 1 }]
    data = compare(['bw_r_l2t'], pins, { tag_way0: 28 }, rows, top: 'bw_r_l2t_subbank', startup: 3)
    expect(data.last).to eq(0xfffffff ^ 0x456)
  end

  it 'shifts all 54 fuse bits through nonoverlapping transparent master and slave phases' do
    pins = { rclk: 1, arst_l: 1, fuse_clk1: 1, fuse_clk2: 1, fuse_l2d_wren: 1, fuse_l2d_rden: 1,
             fuse_l2d_rid: 3, fuse_l2d_data_in: 1, fuse_read_data_in: 1 }
    rows = [{ fuse_l2d_rden: 1 }, { fuse_clk2: 1 }, { fuse_clk2: 0 }, { arst_l: 1 }]
    input = Array.new(128) { |i| ((i * 11) % 17)[2] }
    reads = []
    input.each do |bit|
      rows << { fuse_clk1: 1, fuse_read_data_in: bit ^ 1 } << { fuse_read_data_in: bit }
      rows << { fuse_clk1: 0 } << { fuse_clk2: 1 } << { fuse_clk2: 0 }
      reads << rows.size - 1
    end
    [5, 3, 2, 4, 1, 0].each do |rid|
      9.times do |bit|
        rows << { fuse_l2d_wren: 1, fuse_l2d_rid: rid, fuse_l2d_data_in: (rid + bit) & 1 }
        rows << { fuse_clk1: 1 } << { fuse_clk1: 0 } << { fuse_clk2: 1 } << { fuse_clk2: 0 }
      end
    end
    54.times do
      rows << { fuse_l2d_wren: 0 } << { fuse_clk1: 1 } << { fuse_clk1: 0 } << { fuse_clk2: 1 } << { fuse_clk2: 0 }
    end
    data = compare(['bw_r_l2d_32k'], pins, { l2d_fuse_data_out: 1 }, rows, startup: 1)
    expect(data.values_at(*reads)).to eq(Array.new(53, 0) + input.take(75))

    # Also run the checked-in editable leaf and its newly compiled design.
    # FIRRTL may turn a latch's RID case tree into an indexed data selection.
    path = File.expand_path('../../../../examples/sparc_t1/raised/srams/rtl/bw_r_l2d_32k.rb', __dir__)
    scope = Module.new
    scope.module_eval(File.binread(path), path, 1)
    component = scope.const_get(:BwRL2d32k, false)
    ruby = RubyReference.build(component)
    design = component.to_circt_design(fresh: true)
    expect(design.provenance.fetch('construction')).to eq('circt.construction.v2')
    CIRCT::Session.open(design, backend: :interpreter) do |native|
      rows.each_with_index do |row, index|
        row.each do |pin, value|
          ruby.set_input(pin, value)
          native.poke(pin, value)
        end
        ruby.propagate
        native.evaluate
        next if data[index].nil?

        actual = [ruby.get_output(:l2d_fuse_data_out), native.peek(:l2d_fuse_data_out)]
        expect(actual).to eq([data[index]] * 2), "Fuse phase #{index} #{row}, expected #{data[index]}, Ruby/native #{actual}"
      end
    end
  end
end
