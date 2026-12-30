# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_tlbdp.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_tlbdp.v:24 (fixed configuration)
class LsuTlbdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_tlbdp"
  end

  output :so
  output :lsu_tlb_rd_data, width: 64
  output :tlb_pgnum_buf, width: 30
  output :tlb_pgnum_buf2, width: 3
  output :tlb_rd_tte_data_ie_buf
  output :stb_cam_vld
  output :tte_data_parity_error
  output :tte_tag_parity_error
  output :cache_way_hit_buf1, width: 4
  output :cache_way_hit_buf2, width: 4
  output :lsu_tlu_tte_pg_sz_g, width: 3
  input :rclk
  input :si
  input :se
  input :tlb_rd_tte_tag, width: 59
  input :tlb_rd_tte_data, width: 43
  input :lsu_tlb_data_rd_vld_g
  input :tlb_pgnum, width: 30
  input :asi_internal_m
  input :lsu_alt_space_m
  input :tlb_cam_hit
  input :ifu_lsu_ld_inst_e
  input :lsu_dtlb_bypass_e
  input :tlb_rd_tte_data_parity
  input :tlb_rd_tte_tag_parity
  input :cache_way_hit, width: 4

  wire :tlb_rd_tte_data_27_22_sel_buf
  wire :tlb_rd_tte_data_21_16_sel_buf
  wire :tlb_rd_tte_data_15_13_sel_buf
  wire :lsu_tte_pg_sz_b2
  wire :lsu_tte_pg_sz_b1
  wire :lsu_tte_pg_sz_b0
  wire :pg_sz_b0
  wire :pg_sz_b1
  wire :pg_sz_b2
  wire :tlb_tte_data_mx_sel2
  wire :tlb_tte_data_mx_sel1
  wire :tlb_tte_data_mx_sel0
  wire :clk
  wire :dtlb_bypass_m
  wire :ld_inst_vld_m
  wire :tlb_rd_tte_tag_buf, width: 59
  wire :tlb_rd_tte_data_buf, width: 43
  wire :lsu_tte_pg_sz_b1_buf
  wire :lsu_tte_pg_sz_b0_buf
  wire :lsu_tte_pg_sz_b2_buf
  wire :tlb_pgnum_l, width: 30
  wire :formatted_tte_tag, width: 64
  wire :formatted_tte_data, width: 64
  wire :lsu_rd_tte_data_parity
  wire :lsu_rd_tte_tag_parity
  wire :dtlb_bypass_stgm_si
  wire :ld_inst_vld_stgm_si

  instance :dtlb_bypass_stgm, DffS0, SIZE: 1
  port :lsu_dtlb_bypass_e => [:dtlb_bypass_stgm, :din]
  port :clk => [:dtlb_bypass_stgm, :clk]
  port [:dtlb_bypass_stgm, :q] => :dtlb_bypass_m
  port :se => [:dtlb_bypass_stgm, :se]
  port :dtlb_bypass_stgm_si => [:dtlb_bypass_stgm, :si]

  instance :ld_inst_vld_stgm, DffS0, SIZE: 1
  port :ifu_lsu_ld_inst_e => [:ld_inst_vld_stgm, :din]
  port :clk => [:ld_inst_vld_stgm, :clk]
  port [:ld_inst_vld_stgm, :q] => :ld_inst_vld_m
  port :se => [:ld_inst_vld_stgm, :se]
  port :ld_inst_vld_stgm_si => [:ld_inst_vld_stgm, :si]

  behavior do
    tlb_tte_data_mx_sel2 <= tlb_rd_tte_data_27_22_sel_buf
    tlb_tte_data_mx_sel1 <= tlb_rd_tte_data_21_16_sel_buf
    tlb_tte_data_mx_sel0 <= tlb_rd_tte_data_15_13_sel_buf
    pg_sz_b0 <= tlb_tte_data_mx_sel0
    pg_sz_b1 <= (((~tlb_tte_data_mx_sel2) & tlb_tte_data_mx_sel1) & tlb_tte_data_mx_sel0)
    pg_sz_b2 <= ((tlb_tte_data_mx_sel2 & tlb_tte_data_mx_sel1) & tlb_tte_data_mx_sel0)
    lsu_tte_pg_sz_b2 <= pg_sz_b2
    lsu_tte_pg_sz_b1 <= pg_sz_b1
    lsu_tte_pg_sz_b0 <= pg_sz_b0
    lsu_tlu_tte_pg_sz_g <= cat(pg_sz_b2, pg_sz_b1, pg_sz_b0)
    clk <= rclk
    stb_cam_vld <= ((ld_inst_vld_m & (tlb_cam_hit | dtlb_bypass_m)) & (~(asi_internal_m & lsu_alt_space_m)))
    tlb_rd_tte_tag_buf <= tlb_rd_tte_tag
    lsu_tte_pg_sz_b1_buf <= lsu_tte_pg_sz_b1
    lsu_tte_pg_sz_b0_buf <= lsu_tte_pg_sz_b0
    lsu_tte_pg_sz_b2_buf <= lsu_tte_pg_sz_b2
    tlb_pgnum_l <= (~tlb_pgnum)
    tlb_pgnum_buf <= (~tlb_pgnum_l)
    tlb_pgnum_buf2 <= (~tlb_pgnum_l[29..27])
    tlb_rd_tte_data_buf <= tlb_rd_tte_data
    tlb_rd_tte_data_ie_buf <= tlb_rd_tte_data_buf[9]
    tlb_rd_tte_data_27_22_sel_buf <= tlb_rd_tte_data_buf[23]
    tlb_rd_tte_data_21_16_sel_buf <= tlb_rd_tte_data_buf[16]
    tlb_rd_tte_data_15_13_sel_buf <= tlb_rd_tte_data_buf[12]
    formatted_tte_tag <= cat(
      tlb_rd_tte_tag_buf[58..56], tlb_rd_tte_tag_buf[55], tlb_rd_tte_tag_buf[54],
      tlb_rd_tte_tag_buf[27], tlb_rd_tte_tag_buf[17], tlb_rd_tte_tag_buf[13],
      tlb_rd_tte_tag_buf[53].replicate(8), tlb_rd_tte_tag_buf[53..34], tlb_rd_tte_tag_buf[33..28],
      tlb_rd_tte_tag_buf[23..18], tlb_rd_tte_tag_buf[16..14], tlb_rd_tte_tag_buf[12..0]
    )
    formatted_tte_data <= cat(
      tlb_rd_tte_tag_buf[26], lsu_tte_pg_sz_b1_buf, lsu_tte_pg_sz_b0_buf, tlb_rd_tte_data_buf[10],
      tlb_rd_tte_data_buf[9], lit(0, width: 9), lit(0, width: 1), lsu_tte_pg_sz_b2_buf,
      tlb_rd_tte_tag_buf[24], tlb_rd_tte_data_buf[42], tlb_rd_tte_data_buf[23],
      tlb_rd_tte_data_buf[16], tlb_rd_tte_data_buf[12], lit(0, width: 2), lit(0, width: 1),
      tlb_rd_tte_data_buf[41..30], tlb_rd_tte_data_buf[29..24], tlb_rd_tte_data_buf[22..17],
      tlb_rd_tte_data_buf[15..13], lit(0, width: 6), tlb_rd_tte_data_buf[8], tlb_rd_tte_data_buf[7],
      tlb_rd_tte_data_buf[6], tlb_rd_tte_data_buf[5], tlb_rd_tte_data_buf[4], tlb_rd_tte_data_buf[3],
      lit(0, width: 1)
    )
    lsu_tlb_rd_data <= mux(lsu_tlb_data_rd_vld_g, formatted_tte_data, formatted_tte_tag)
    lsu_rd_tte_data_parity <= reduce_xor(tlb_rd_tte_data_buf[41..0])
    _lsu_rd_tte_tag_parity_1 = cat(
      tlb_rd_tte_tag_buf[58..55], tlb_rd_tte_tag_buf[53..27], tlb_rd_tte_tag_buf[25],
      tlb_rd_tte_tag_buf[23..0]
    )
    lsu_rd_tte_tag_parity <= reduce_xor(_lsu_rd_tte_tag_parity_1)
    tte_data_parity_error <= (tlb_rd_tte_data_parity ^ lsu_rd_tte_data_parity)
    tte_tag_parity_error <= (tlb_rd_tte_tag_parity ^ lsu_rd_tte_tag_parity)
    cache_way_hit_buf1 <= cache_way_hit
    cache_way_hit_buf2 <= cache_way_hit
    dtlb_bypass_stgm_si <= lit(0, width: 1)
    ld_inst_vld_stgm_si <= lit(0, width: 1)
    so <= lit(0, width: 1)
  end
end
