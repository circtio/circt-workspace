# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require_relative 'array_rtl'
require_relative '../../../../examples/sparc_t1/utilities/diagnostics'
require_relative '../../../../examples/sparc_t1/utilities/l2/preload'

RSpec.describe SparcT1::L2::Preload do
  include T1ArrayRTL

  def diagnostic
    # Last set and last VUAD row. Dirty/valid and data/ECC patterns cross
    # the 32-bit boundaries of the Verilator backing arrays.
    pa = 0x117003ffc0
    image = format("@%016x\n", pa) + (["a55a001100223344 5566778899aabbcc\n"] * 4).join
    memory = SparcT1::Diagnostics::Memory.new(image)
    Struct.new(:memory, :expected_bytes).new(memory, 64.times.to_h { |i| [pa + i, memory.fetch(pa + i)] })
  end

  it 'lays out the 304 Sun arrays and watches selected sectors across all ways' do
    layout = SparcT1::L2.layout
    expect(layout.values.tally).to eq(28 => 48, 108 => 64, 156 => 192)
    rows = SparcT1::L2.witnesses(diagnostic.expected_bytes.keys)
    expect(rows.size).to eq(61) # one VUAD, twelve tags, four data sectors per way
    expect(rows.fetch('sctag3.subarray_15.inq_ary')).to eq(width: 108, rows: { 31 => nil })
    expect(rows.fetch('scdata3.subbank_3.data_array_2.mem_1.way1_decc')).to eq(width: 156, rows: { 1023 => nil })
  end

  def build(profile, dir)
    files = [%w[bw_r_l2t], %w[bw_r_rf32x108], %w[bw_r_l2d bw_r_l2d_rep_top bw_r_l2d_rep_bot bw_r_l2d_32k]]
    rtl = files.map do |group|
      profile == :reference ? group.map { |name| read(name, :reference) }.join("\n") : generate(group.first, group)
    end
    File.write(File.join(dir, 'arrays.sv'), rtl.join("\n") + "\n" + harness)
    command = ['verilator', '--cc', '--build', '--exe', '--timing', '-j', '1', '-Wno-fatal', '-Wno-PINMISSING',
               '--prefix', 'VT1', '--top-module', 'OpenSPARCT1', '--x-assign', '0', '-MAKEFLAGS', 'OPT_FAST=-O0',
               *described_class.options(profile: profile),
               'arrays.sv', File.join(__dir__, 'verilator.cc')]
    _out, err, status = Open3.capture3(*command, chdir: dir)
    expect(status.success?).to be(true), err
    File.join(dir, 'obj_dir/VT1')
  end

  # Instantiate real Sun SRAM cells in the same four-level hierarchy as
  # the chip. Read the last set of bank 3 and write its high 39-bit lane
  # through the RTL interface. No test code touches the backing arrays.
  def harness
    <<~SV
      module TagTest(input rclk, enable, output [27:0] tag_data, output valid);
        wire [107:0] vuad;
        assign valid = vuad[55];
        bw_r_l2t tag(.rclk(rclk), .rd_en(enable), .index(10'd1023), .tag_way0(tag_data), .arst_l(1'b1));
        #{16.times.map { |i| "bw_r_rf32x108 subarray_#{i}(.rclk(rclk), .reset_l(1'b1), .read_en(enable), .rd_adr2(5'd31), .dout(#{'vuad' if i == 15}));" }.join("\n")}
      endmodule
      module SectorTest(input rclk, enable, wr, output [31:0] word);
        wire [155:0] data;
        assign word = data[155:124];
        bw_r_l2d data_array_0(.rclk(rclk), .arst_l(1'b1), .set(10'd1023), .way_sel(12'h100),
                              .col_offset(enable), .wr_en(wr), .word_en(4'b1000), .decc_in(156'b0), .decc_out(data));
        bw_r_l2d data_array_1(.rclk(rclk));
        bw_r_l2d data_array_2(.rclk(rclk));
      endmodule
      module DataTest(input rclk, enable, wr, output [31:0] word);
        #{3.times.map { |i| "SectorTest subbank_#{i}(rclk,1'b0,1'b0,);" }.join("\n")}
        SectorTest subbank_3(rclk, enable, wr, word);
      endmodule
      module OpenSPARCT1(input rclk, enable, wr, output [31:0] word, output [27:0] tag_data, output valid);
        #{3.times.map { |i| "TagTest sctag#{i}(rclk,1'b0,,); DataTest scdata#{i}(rclk,1'b0,1'b0,);" }.join("\n")}
        TagTest sctag3(rclk, enable, tag_data, valid);
        DataTest scdata3(rclk, enable, wr, word);
      endmodule
    SV
  end

  %i[reference raised].each do |profile|
    it "verifies the full #{profile} layout, DUT reads, lane writes and live readback", :slow, timeout: 300 do
      Dir.mktmpdir do |dir|
        diag = diagnostic
        load_path = File.join(dir, 'warm')
        dump_path = File.join(dir, 'dump')
        described_class.write(load_path, diag, profile: profile)
        binary = build(profile, dir)
        out, err, status = Open3.capture3(binary, load_path, dump_path)
        expect(status.success?).to be(true), "#{out}#{err}"
        pa = diag.expected_bytes.keys.min
        expect(out.split.map(&:hex)).to eq([1, pa >> 18, 0xa55a0011])
        bytes = described_class.readback(dump_path, diag)
        expect(bytes).to eq(diag.expected_bytes.merge(4.times.to_h { |i| [pa + i, 0] }))

        dump = File.read(dump_path)
        [dump.lines[0...-1].join, dump + dump, dump.sub('way0_decc', 'way7_decc')].each do |bad|
          File.write(dump_path, bad)
          expect { described_class.readback(dump_path, diag) }.to raise_error(ArgumentError)
        end
        input = File.read(load_path)
        # A wrong width must fail on the binding itself, before parsing
        # any payload using the wrong width or writing a row.
        {
          input.sub('way0_decc', 'bad') => 'missing or inaccessible L2 SRAM',
          input.sub(' 156 ', ' 108 ') => 'invalid L2 SRAM layout',
          input.sub("\n1023 ", "\n1024 ") => 'invalid L2 row',
          input.lines[0...-1].join => 'L2',
          input + 'trailing' => 'L2'
        }.each do |bad, reason|
          expect(bad).not_to eq(input)
          File.write(load_path, bad)
          _out, err, status = Open3.capture3(binary, load_path, dump_path)
          expect(status.success?).to be(false)
          expect(err).to include(reason)
        end
      end
    end
  end
end
