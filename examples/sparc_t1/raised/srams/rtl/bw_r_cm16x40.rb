# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_r_cm16x40.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/srams/rtl/bw_r_cm16x40.v:22 (fixed configuration)
class BwRCm16x40 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "bw_r_cm16x40"
  end

  output :dout, width: 40
  output :match, width: 16
  output :match_idx, width: 16
  output :so
  input :adr_w, width: 16
  input :din, width: 40
  input :write_en
  input :rst_tri_en
  input :adr_r, width: 16
  input :read_en
  input :lookup_en
  input :key, width: 32
  input :rclk
  input :sehold
  input :se
  input :si
  input :rst_l

  wire :key_d1, width: 32
  wire :lookup_en_d1
  wire :tmp_addr, width: 40
  wire :tmp_addr0, width: 40
  wire :tmp_addr1, width: 40
  wire :tmp_addr2, width: 40
  wire :tmp_addr3, width: 40
  wire :tmp_addr4, width: 40
  wire :tmp_addr5, width: 40
  wire :tmp_addr6, width: 40
  wire :tmp_addr7, width: 40
  wire :tmp_addr8, width: 40
  wire :tmp_addr9, width: 40
  wire :tmp_addr10, width: 40
  wire :tmp_addr11, width: 40
  wire :tmp_addr12, width: 40
  wire :tmp_addr13, width: 40
  wire :tmp_addr14, width: 40
  wire :tmp_addr15, width: 40
  wire :adr_w_d1, width: 16
  wire :adr_r_d1, width: 16
  wire :mb_wen_d1
  wire :mb_ren_d1
  wire :din_d1, width: 40
  wire :match_p, width: 16
  wire :match_idx_p, width: 16
  wire :rst_l_d1
  wire :rst_tri_en_d1
  wire :i, width: 32
  wire :write_lines, width: 16
  wire :read_lines, width: 16
  wire :write_payload, width: 40
  wire :writing
  wire :reading
  wire :write_row, width: 4
  wire :read_row, width: 4
  wire :selected_write
  wire :selected_read
  wire :tag_hits, width: 16
  wire :index_hits, width: 16
  wire :compare_enable, width: 16
  wire :mb_cam_data_write_en
  wire :tag_hits_0_0
  wire :tag_hits_1_1
  wire :tag_hits_2_2
  wire :tag_hits_3_3
  wire :tag_hits_4_4
  wire :tag_hits_5_5
  wire :tag_hits_6_6
  wire :tag_hits_7_7
  wire :tag_hits_8_8
  wire :tag_hits_9_9
  wire :tag_hits_10_10
  wire :tag_hits_11_11
  wire :tag_hits_12_12
  wire :tag_hits_13_13
  wire :tag_hits_14_14
  wire :tag_hits_15_15
  wire :index_hits_0_0
  wire :index_hits_1_1
  wire :index_hits_2_2
  wire :index_hits_3_3
  wire :index_hits_4_4
  wire :index_hits_5_5
  wire :index_hits_6_6
  wire :index_hits_7_7
  wire :index_hits_8_8
  wire :index_hits_9_9
  wire :index_hits_10_10
  wire :index_hits_11_11
  wire :index_hits_12_12
  wire :index_hits_13_13
  wire :index_hits_14_14
  wire :index_hits_15_15

  memory :mb_cam_data, depth: 16, width: 40
  sync_write :mb_cam_data, clock: :rclk, enable: :mb_cam_data_write_en,
             addr: :write_row, data: :write_payload

  sequential clock: :rclk do
    adr_w_d1 <= mux(sehold, adr_w_d1, adr_w)
    adr_r_d1 <= mux(sehold, adr_r_d1, adr_r)
    din_d1 <= mux(sehold, din_d1, din)
    mb_wen_d1 <= mux(sehold, mb_wen_d1, write_en)
    mb_ren_d1 <= mux(sehold, mb_ren_d1, read_en)
    lookup_en_d1 <= mux(sehold, lookup_en_d1, lookup_en)
    key_d1 <= mux(sehold, key_d1, key)
    rst_l_d1 <= rst_l
    rst_tri_en_d1 <= rst_tri_en
  end

  sequential clock: :rclk, reset: :rst_l, reset_active_low: true,
             reset_values: { dout: 0 } do
    _dout_1 = mux((writing & (read_lines == write_lines)), lit(0, width: 40), mux(selected_read, mem_read_expr(:mb_cam_data, read_row, width: 40), dout))
    _dout_2 = mux(rst_tri_en, lit(0xffffffffff, width: 40), mux((~reduce_or(read_lines)), lit(0xffffffffff, width: 40), _dout_1))
    dout <= mux(reading, _dout_2, dout)
  end

  behavior do
    match <= match_p
    match_idx <= match_idx_p
    write_lines <= mux(sehold, adr_w_d1, adr_w)
    read_lines <= mux(sehold, adr_r_d1, adr_r)
    write_payload <= mux(sehold, din_d1, din)
    writing <= (mux(sehold, mb_wen_d1, write_en) & (~rst_tri_en))
    reading <= mux(sehold, mb_ren_d1, read_en)
    write_row <= cat(
      reduce_or((write_lines & lit(0xff00, width: 16))),
      reduce_or((write_lines & lit(0xf0f0, width: 16))),
      reduce_or((write_lines & lit(0xcccc, width: 16))),
      reduce_or((write_lines & lit(0xaaaa, width: 16)))
    )
    read_row <= cat(
      reduce_or((read_lines & lit(0xff00, width: 16))),
      reduce_or((read_lines & lit(0xf0f0, width: 16))),
      reduce_or((read_lines & lit(0xcccc, width: 16))),
      reduce_or((read_lines & lit(0xaaaa, width: 16)))
    )
    selected_write <= (reduce_or(write_lines) & (~reduce_or((write_lines & (write_lines - lit(1, width: 16))))))
    selected_read <= (reduce_or(read_lines) & (~reduce_or((read_lines & (read_lines - lit(1, width: 16))))))
    mb_cam_data_write_en <= ((rst_l & writing) & selected_write)
    compare_enable <= ((rst_l & lookup_en_d1).replicate(16) & (~(adr_w_d1 & mb_wen_d1.replicate(16))))
    match_p <= (compare_enable & tag_hits)
    match_idx_p <= (compare_enable & index_hits)
    tag_hits_0_0 <= (mem_read_expr(:mb_cam_data, lit(0, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_1_1 <= (mem_read_expr(:mb_cam_data, lit(1, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_2_2 <= (mem_read_expr(:mb_cam_data, lit(2, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_3_3 <= (mem_read_expr(:mb_cam_data, lit(3, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_4_4 <= (mem_read_expr(:mb_cam_data, lit(4, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_5_5 <= (mem_read_expr(:mb_cam_data, lit(5, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_6_6 <= (mem_read_expr(:mb_cam_data, lit(6, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_7_7 <= (mem_read_expr(:mb_cam_data, lit(7, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_8_8 <= (mem_read_expr(:mb_cam_data, lit(8, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_9_9 <= (mem_read_expr(:mb_cam_data, lit(9, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_10_10 <= (mem_read_expr(:mb_cam_data, lit(10, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_11_11 <= (mem_read_expr(:mb_cam_data, lit(11, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_12_12 <= (mem_read_expr(:mb_cam_data, lit(12, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_13_13 <= (mem_read_expr(:mb_cam_data, lit(13, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_14_14 <= (mem_read_expr(:mb_cam_data, lit(14, width: 32), width: 40)[39..8] == key_d1)
    tag_hits_15_15 <= (mem_read_expr(:mb_cam_data, lit(15, width: 32), width: 40)[39..8] == key_d1)
    tag_hits <= cat(
      tag_hits_15_15, tag_hits_14_14, tag_hits_13_13, tag_hits_12_12, tag_hits_11_11, tag_hits_10_10,
      tag_hits_9_9, tag_hits_8_8, tag_hits_7_7, tag_hits_6_6, tag_hits_5_5, tag_hits_4_4,
      tag_hits_3_3, tag_hits_2_2, tag_hits_1_1, tag_hits_0_0
    )
    index_hits_0_0 <= (mem_read_expr(:mb_cam_data, lit(0, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_1_1 <= (mem_read_expr(:mb_cam_data, lit(1, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_2_2 <= (mem_read_expr(:mb_cam_data, lit(2, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_3_3 <= (mem_read_expr(:mb_cam_data, lit(3, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_4_4 <= (mem_read_expr(:mb_cam_data, lit(4, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_5_5 <= (mem_read_expr(:mb_cam_data, lit(5, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_6_6 <= (mem_read_expr(:mb_cam_data, lit(6, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_7_7 <= (mem_read_expr(:mb_cam_data, lit(7, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_8_8 <= (mem_read_expr(:mb_cam_data, lit(8, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_9_9 <= (mem_read_expr(:mb_cam_data, lit(9, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_10_10 <= (mem_read_expr(:mb_cam_data, lit(10, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_11_11 <= (mem_read_expr(:mb_cam_data, lit(11, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_12_12 <= (mem_read_expr(:mb_cam_data, lit(12, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_13_13 <= (mem_read_expr(:mb_cam_data, lit(13, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_14_14 <= (mem_read_expr(:mb_cam_data, lit(14, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits_15_15 <= (mem_read_expr(:mb_cam_data, lit(15, width: 32), width: 40)[17..8] == key_d1[9..0])
    index_hits <= cat(
      index_hits_15_15, index_hits_14_14, index_hits_13_13, index_hits_12_12, index_hits_11_11,
      index_hits_10_10, index_hits_9_9, index_hits_8_8, index_hits_7_7, index_hits_6_6,
      index_hits_5_5, index_hits_4_4, index_hits_3_3, index_hits_2_2, index_hits_1_1, index_hits_0_0
    )
    so <= lit(0, width: 1)
  end
end
