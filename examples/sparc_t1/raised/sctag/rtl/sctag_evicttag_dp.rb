# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_evicttag_dp.v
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

# design/sys/iop/sctag/rtl/sctag_evicttag_dp.v:29 (fixed configuration)
class SctagEvicttagDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_evicttag_dp"
  end

  output :evicttag_addr_px2, width: 40
  output :so
  output :evict_addr, width: 34
  output :sctag_dram_addr, width: 35
  output :lkup_addr_c1, width: 32
  output :mb_write_addr, width: 40
  output :wb_write_addr, width: 40
  output :vuad_idx_c3, width: 10
  input :wb_read_data, width: 34
  input :rdma_read_data, width: 34
  input :mb_read_data, width: 40
  input :fb_read_data, width: 40
  input :arbdp_cam_addr_px2, width: 40
  input :tagdp_evict_tag_c4, width: 22
  input :wbctl_wr_addr_sel
  input :wb_or_rdma_wr_req_en
  input :mbctl_arb_l2rd_en
  input :mbctl_arb_dramrd_en
  input :fbctl_arb_l2rd_en
  input :mux1_mbsel_px1
  input :arbctl_evict_c4
  input :rclk
  input :si
  input :se
  input :sehold

  wire :mbf_addr_px2, width: 40
  wire :fbf_addr_px2, width: 40
  wire :dram_pick_d2
  wire :evict_rd_data, width: 34
  wire :dram_wr_addr, width: 34
  wire :dram_read_addr, width: 35
  wire :inst_addr_c1, width: 40
  wire :inst_addr_c2, width: 40
  wire :inst_addr_c3, width: 40
  wire :inst_addr_c4, width: 40
  wire :evict_addr_c4, width: 40
  wire :mux1_mbsel_px2_1
  wire :mux1_mbsel_px2_2
  wire :mux1_mbsel_px2_3
  wire :mux1_mbsel_px2_4
  wire :clk_1
  wire :clk_2
  wire :clk_3
  wire :clk_4
  wire :clk_5
  wire :ff_read_mb_tag_reg_q, width: 40
  wire :ff_read_mb_tag_reg_si, width: 40
  wire :clk_buf1_enb_l
  wire :clk_buf1_tmb_l
  wire :ff_read_fb_tag_reg_q, width: 40
  wire :ff_read_fb_tag_reg_si, width: 40
  wire :clk_buf2_enb_l
  wire :clk_buf2_tmb_l
  wire :ff_mux1_mbsel_px2_1_si
  wire :ff_mux1_mbsel_px2_2_si
  wire :ff_mux1_mbsel_px2_3_si
  wire :ff_mux1_mbsel_px2_4_si
  wire :mux_mux1_addr_px2_9_0_dout, width: 10
  wire :mux_mux1_addr_px2_9_0_in0, width: 10
  wire :mux_mux1_addr_px2_9_0_in1, width: 10
  wire :mux_mux1_addr_px2_9_0_sel1
  wire :mux_mux1_addr_px2_19_10_dout, width: 10
  wire :mux_mux1_addr_px2_19_10_in0, width: 10
  wire :mux_mux1_addr_px2_19_10_in1, width: 10
  wire :mux_mux1_addr_px2_19_10_sel1
  wire :mux_mux1_addr_px2_29_20_dout, width: 10
  wire :mux_mux1_addr_px2_29_20_in0, width: 10
  wire :mux_mux1_addr_px2_29_20_in1, width: 10
  wire :mux_mux1_addr_px2_29_20_sel1
  wire :mux_mux1_addr_px2_39_30_dout, width: 10
  wire :mux_mux1_addr_px2_39_30_in0, width: 10
  wire :mux_mux1_addr_px2_39_30_in1, width: 10
  wire :mux_mux1_addr_px2_39_30_sel1
  wire :ff_dram_read_addr_din, width: 35
  wire :ff_dram_read_addr_q, width: 35
  wire :ff_dram_read_addr_si, width: 35
  wire :clk_buf3_enb_l
  wire :clk_buf3_tmb_l
  wire :rdmawb_addr_mux_dout, width: 34
  wire :rdmawb_addr_mux_sel0
  wire :ff_wb_rdma_write_addr_q, width: 34
  wire :ff_wb_rdma_write_addr_si, width: 34
  wire :clk_buf4_enb_l
  wire :clk_buf4_tmb_l
  wire :ff_dram_pick_d2_si
  wire :dram_addr_mux_dout, width: 35
  wire :dram_addr_mux_in1, width: 35
  wire :dram_addr_mux_sel1
  wire :clk_buf5_tmb_l
  wire :ff_lkup_addr_c1_q, width: 40
  wire :ff_lkup_addr_c1_si, width: 40
  wire :ff_inst_addr_c2_q, width: 40
  wire :ff_inst_addr_c2_si, width: 40
  wire :ff_inst_addr_c3_q, width: 40
  wire :ff_inst_addr_c3_si, width: 40
  wire :ff_inst_addr_c4_q, width: 40
  wire :ff_inst_addr_c4_si, width: 40
  wire :mux_wbb_wraddr_c3_dout, width: 40
  wire :mux_wbb_wraddr_c3_sel0
  wire :evict_addr_c4_17_6, width: 12

  instance :ff_read_mb_tag_reg, DffS126, SIZE: 40
  port :mb_read_data => [:ff_read_mb_tag_reg, :din]
  port :clk_1 => [:ff_read_mb_tag_reg, :clk]
  port [:ff_read_mb_tag_reg, :q] => :ff_read_mb_tag_reg_q
  port :se => [:ff_read_mb_tag_reg, :se]
  port :ff_read_mb_tag_reg_si => [:ff_read_mb_tag_reg, :si]

  instance :clk_buf1, ClkenBuf
  port [:clk_buf1, :clk] => :clk_1
  port :rclk => [:clk_buf1, :rclk]
  port :clk_buf1_enb_l => [:clk_buf1, :enb_l]
  port :clk_buf1_tmb_l => [:clk_buf1, :tmb_l]

  instance :ff_read_fb_tag_reg, DffS126, SIZE: 40
  port :fb_read_data => [:ff_read_fb_tag_reg, :din]
  port :clk_2 => [:ff_read_fb_tag_reg, :clk]
  port [:ff_read_fb_tag_reg, :q] => :ff_read_fb_tag_reg_q
  port :se => [:ff_read_fb_tag_reg, :se]
  port :ff_read_fb_tag_reg_si => [:ff_read_fb_tag_reg, :si]

  instance :clk_buf2, ClkenBuf
  port [:clk_buf2, :clk] => :clk_2
  port :rclk => [:clk_buf2, :rclk]
  port :clk_buf2_enb_l => [:clk_buf2, :enb_l]
  port :clk_buf2_tmb_l => [:clk_buf2, :tmb_l]

  instance :ff_mux1_mbsel_px2_1, DffS0, SIZE: 1
  port :mux1_mbsel_px1 => [:ff_mux1_mbsel_px2_1, :din]
  port :rclk => [:ff_mux1_mbsel_px2_1, :clk]
  port [:ff_mux1_mbsel_px2_1, :q] => :mux1_mbsel_px2_1
  port :se => [:ff_mux1_mbsel_px2_1, :se]
  port :ff_mux1_mbsel_px2_1_si => [:ff_mux1_mbsel_px2_1, :si]

  instance :ff_mux1_mbsel_px2_2, DffS0, SIZE: 1
  port :mux1_mbsel_px1 => [:ff_mux1_mbsel_px2_2, :din]
  port :rclk => [:ff_mux1_mbsel_px2_2, :clk]
  port [:ff_mux1_mbsel_px2_2, :q] => :mux1_mbsel_px2_2
  port :se => [:ff_mux1_mbsel_px2_2, :se]
  port :ff_mux1_mbsel_px2_2_si => [:ff_mux1_mbsel_px2_2, :si]

  instance :ff_mux1_mbsel_px2_3, DffS0, SIZE: 1
  port :mux1_mbsel_px1 => [:ff_mux1_mbsel_px2_3, :din]
  port :rclk => [:ff_mux1_mbsel_px2_3, :clk]
  port [:ff_mux1_mbsel_px2_3, :q] => :mux1_mbsel_px2_3
  port :se => [:ff_mux1_mbsel_px2_3, :se]
  port :ff_mux1_mbsel_px2_3_si => [:ff_mux1_mbsel_px2_3, :si]

  instance :ff_mux1_mbsel_px2_4, DffS0, SIZE: 1
  port :mux1_mbsel_px1 => [:ff_mux1_mbsel_px2_4, :din]
  port :rclk => [:ff_mux1_mbsel_px2_4, :clk]
  port [:ff_mux1_mbsel_px2_4, :q] => :mux1_mbsel_px2_4
  port :se => [:ff_mux1_mbsel_px2_4, :se]
  port :ff_mux1_mbsel_px2_4_si => [:ff_mux1_mbsel_px2_4, :si]

  instance :mux_mux1_addr_px2_9_0, Mux2ds84, SIZE: 10
  port [:mux_mux1_addr_px2_9_0, :dout] => :mux_mux1_addr_px2_9_0_dout
  port :mux_mux1_addr_px2_9_0_in0 => [:mux_mux1_addr_px2_9_0, :in0]
  port :mux_mux1_addr_px2_9_0_in1 => [:mux_mux1_addr_px2_9_0, :in1]
  port :mux1_mbsel_px2_1 => [:mux_mux1_addr_px2_9_0, :sel0]
  port :mux_mux1_addr_px2_9_0_sel1 => [:mux_mux1_addr_px2_9_0, :sel1]

  instance :mux_mux1_addr_px2_19_10, Mux2ds84, SIZE: 10
  port [:mux_mux1_addr_px2_19_10, :dout] => :mux_mux1_addr_px2_19_10_dout
  port :mux_mux1_addr_px2_19_10_in0 => [:mux_mux1_addr_px2_19_10, :in0]
  port :mux_mux1_addr_px2_19_10_in1 => [:mux_mux1_addr_px2_19_10, :in1]
  port :mux1_mbsel_px2_2 => [:mux_mux1_addr_px2_19_10, :sel0]
  port :mux_mux1_addr_px2_19_10_sel1 => [:mux_mux1_addr_px2_19_10, :sel1]

  instance :mux_mux1_addr_px2_29_20, Mux2ds84, SIZE: 10
  port [:mux_mux1_addr_px2_29_20, :dout] => :mux_mux1_addr_px2_29_20_dout
  port :mux_mux1_addr_px2_29_20_in0 => [:mux_mux1_addr_px2_29_20, :in0]
  port :mux_mux1_addr_px2_29_20_in1 => [:mux_mux1_addr_px2_29_20, :in1]
  port :mux1_mbsel_px2_3 => [:mux_mux1_addr_px2_29_20, :sel0]
  port :mux_mux1_addr_px2_29_20_sel1 => [:mux_mux1_addr_px2_29_20, :sel1]

  instance :mux_mux1_addr_px2_39_30, Mux2ds84, SIZE: 10
  port [:mux_mux1_addr_px2_39_30, :dout] => :mux_mux1_addr_px2_39_30_dout
  port :mux_mux1_addr_px2_39_30_in0 => [:mux_mux1_addr_px2_39_30, :in0]
  port :mux_mux1_addr_px2_39_30_in1 => [:mux_mux1_addr_px2_39_30, :in1]
  port :mux1_mbsel_px2_4 => [:mux_mux1_addr_px2_39_30, :sel0]
  port :mux_mux1_addr_px2_39_30_sel1 => [:mux_mux1_addr_px2_39_30, :sel1]

  instance :ff_dram_read_addr, DffS163, SIZE: 35
  port :ff_dram_read_addr_din => [:ff_dram_read_addr, :din]
  port :clk_3 => [:ff_dram_read_addr, :clk]
  port [:ff_dram_read_addr, :q] => :ff_dram_read_addr_q
  port :se => [:ff_dram_read_addr, :se]
  port :ff_dram_read_addr_si => [:ff_dram_read_addr, :si]

  instance :clk_buf3, ClkenBuf
  port [:clk_buf3, :clk] => :clk_3
  port :rclk => [:clk_buf3, :rclk]
  port :clk_buf3_enb_l => [:clk_buf3, :enb_l]
  port :clk_buf3_tmb_l => [:clk_buf3, :tmb_l]

  instance :rdmawb_addr_mux, Mux2ds162, SIZE: 34
  port [:rdmawb_addr_mux, :dout] => :rdmawb_addr_mux_dout
  port :rdma_read_data => [:rdmawb_addr_mux, :in0]
  port :wb_read_data => [:rdmawb_addr_mux, :in1]
  port :rdmawb_addr_mux_sel0 => [:rdmawb_addr_mux, :sel0]
  port :wbctl_wr_addr_sel => [:rdmawb_addr_mux, :sel1]

  instance :ff_wb_rdma_write_addr, DffS4, SIZE: 34
  port :evict_rd_data => [:ff_wb_rdma_write_addr, :din]
  port :clk_4 => [:ff_wb_rdma_write_addr, :clk]
  port [:ff_wb_rdma_write_addr, :q] => :ff_wb_rdma_write_addr_q
  port :se => [:ff_wb_rdma_write_addr, :se]
  port :ff_wb_rdma_write_addr_si => [:ff_wb_rdma_write_addr, :si]

  instance :clk_buf4, ClkenBuf
  port [:clk_buf4, :clk] => :clk_4
  port :rclk => [:clk_buf4, :rclk]
  port :clk_buf4_enb_l => [:clk_buf4, :enb_l]
  port :clk_buf4_tmb_l => [:clk_buf4, :tmb_l]

  instance :ff_dram_pick_d2, DffS0, SIZE: 1
  port :mbctl_arb_dramrd_en => [:ff_dram_pick_d2, :din]
  port :rclk => [:ff_dram_pick_d2, :clk]
  port [:ff_dram_pick_d2, :q] => :dram_pick_d2
  port :se => [:ff_dram_pick_d2, :se]
  port :ff_dram_pick_d2_si => [:ff_dram_pick_d2, :si]

  instance :dram_addr_mux, Mux2ds164, SIZE: 35
  port [:dram_addr_mux, :dout] => :dram_addr_mux_dout
  port :dram_read_addr => [:dram_addr_mux, :in0]
  port :dram_addr_mux_in1 => [:dram_addr_mux, :in1]
  port :dram_pick_d2 => [:dram_addr_mux, :sel0]
  port :dram_addr_mux_sel1 => [:dram_addr_mux, :sel1]

  instance :clk_buf5, ClkenBuf
  port [:clk_buf5, :clk] => :clk_5
  port :rclk => [:clk_buf5, :rclk]
  port :sehold => [:clk_buf5, :enb_l]
  port :clk_buf5_tmb_l => [:clk_buf5, :tmb_l]

  instance :ff_lkup_addr_c1, DffS126, SIZE: 40
  port :arbdp_cam_addr_px2 => [:ff_lkup_addr_c1, :din]
  port :clk_5 => [:ff_lkup_addr_c1, :clk]
  port [:ff_lkup_addr_c1, :q] => :ff_lkup_addr_c1_q
  port :se => [:ff_lkup_addr_c1, :se]
  port :ff_lkup_addr_c1_si => [:ff_lkup_addr_c1, :si]

  instance :ff_inst_addr_c2, DffS126, SIZE: 40
  port :inst_addr_c1 => [:ff_inst_addr_c2, :din]
  port :rclk => [:ff_inst_addr_c2, :clk]
  port [:ff_inst_addr_c2, :q] => :ff_inst_addr_c2_q
  port :se => [:ff_inst_addr_c2, :se]
  port :ff_inst_addr_c2_si => [:ff_inst_addr_c2, :si]

  instance :ff_inst_addr_c3, DffS126, SIZE: 40
  port :inst_addr_c2 => [:ff_inst_addr_c3, :din]
  port :rclk => [:ff_inst_addr_c3, :clk]
  port [:ff_inst_addr_c3, :q] => :ff_inst_addr_c3_q
  port :se => [:ff_inst_addr_c3, :se]
  port :ff_inst_addr_c3_si => [:ff_inst_addr_c3, :si]

  instance :ff_inst_addr_c4, DffS126, SIZE: 40
  port :inst_addr_c3 => [:ff_inst_addr_c4, :din]
  port :rclk => [:ff_inst_addr_c4, :clk]
  port [:ff_inst_addr_c4, :q] => :ff_inst_addr_c4_q
  port :se => [:ff_inst_addr_c4, :se]
  port :ff_inst_addr_c4_si => [:ff_inst_addr_c4, :si]

  instance :mux_wbb_wraddr_c3, Mux2ds122, SIZE: 40
  port [:mux_wbb_wraddr_c3, :dout] => :mux_wbb_wraddr_c3_dout
  port :inst_addr_c4 => [:mux_wbb_wraddr_c3, :in0]
  port :evict_addr_c4 => [:mux_wbb_wraddr_c3, :in1]
  port :mux_wbb_wraddr_c3_sel0 => [:mux_wbb_wraddr_c3, :sel0]
  port :arbctl_evict_c4 => [:mux_wbb_wraddr_c3, :sel1]

  behavior do
    evict_addr <= dram_wr_addr
    lkup_addr_c1 <= inst_addr_c1[39..8]
    mb_write_addr <= inst_addr_c2
    vuad_idx_c3 <= inst_addr_c3[17..8]
    mbf_addr_px2 <= ff_read_mb_tag_reg_q
    ff_read_mb_tag_reg_si <= lit(0, width: 40)
    clk_buf1_enb_l <= (~mbctl_arb_l2rd_en)
    clk_buf1_tmb_l <= (~se)
    fbf_addr_px2 <= ff_read_fb_tag_reg_q
    ff_read_fb_tag_reg_si <= lit(0, width: 40)
    clk_buf2_enb_l <= (~fbctl_arb_l2rd_en)
    clk_buf2_tmb_l <= (~se)
    ff_mux1_mbsel_px2_1_si <= lit(0, width: 1)
    ff_mux1_mbsel_px2_2_si <= lit(0, width: 1)
    ff_mux1_mbsel_px2_3_si <= lit(0, width: 1)
    ff_mux1_mbsel_px2_4_si <= lit(0, width: 1)
    mux_mux1_addr_px2_9_0_in0 <= mbf_addr_px2[9..0]
    mux_mux1_addr_px2_9_0_in1 <= fbf_addr_px2[9..0]
    mux_mux1_addr_px2_9_0_sel1 <= (~mux1_mbsel_px2_1)
    mux_mux1_addr_px2_19_10_in0 <= mbf_addr_px2[19..10]
    mux_mux1_addr_px2_19_10_in1 <= fbf_addr_px2[19..10]
    mux_mux1_addr_px2_19_10_sel1 <= (~mux1_mbsel_px2_2)
    mux_mux1_addr_px2_29_20_in0 <= mbf_addr_px2[29..20]
    mux_mux1_addr_px2_29_20_in1 <= fbf_addr_px2[29..20]
    mux_mux1_addr_px2_29_20_sel1 <= (~mux1_mbsel_px2_3)
    mux_mux1_addr_px2_39_30_in0 <= mbf_addr_px2[39..30]
    mux_mux1_addr_px2_39_30_in1 <= fbf_addr_px2[39..30]
    mux_mux1_addr_px2_39_30_sel1 <= (~mux1_mbsel_px2_4)
    ff_dram_read_addr_din <= mb_read_data[39..5]
    dram_read_addr <= ff_dram_read_addr_q
    ff_dram_read_addr_si <= lit(0, width: 35)
    clk_buf3_enb_l <= (~mbctl_arb_dramrd_en)
    clk_buf3_tmb_l <= (~se)
    evict_rd_data <= rdmawb_addr_mux_dout
    rdmawb_addr_mux_sel0 <= (~wbctl_wr_addr_sel)
    dram_wr_addr <= ff_wb_rdma_write_addr_q
    ff_wb_rdma_write_addr_si <= lit(0, width: 34)
    clk_buf4_enb_l <= (~wb_or_rdma_wr_req_en)
    clk_buf4_tmb_l <= (~se)
    ff_dram_pick_d2_si <= lit(0, width: 1)
    sctag_dram_addr <= dram_addr_mux_dout
    dram_addr_mux_in1 <= cat(dram_wr_addr, lit(0, width: 1))
    dram_addr_mux_sel1 <= (~dram_pick_d2)
    clk_buf5_tmb_l <= (~se)
    inst_addr_c1 <= ff_lkup_addr_c1_q
    ff_lkup_addr_c1_si <= lit(0, width: 40)
    inst_addr_c2 <= ff_inst_addr_c2_q
    ff_inst_addr_c2_si <= lit(0, width: 40)
    inst_addr_c3 <= ff_inst_addr_c3_q
    ff_inst_addr_c3_si <= lit(0, width: 40)
    inst_addr_c4 <= ff_inst_addr_c4_q
    ff_inst_addr_c4_si <= lit(0, width: 40)
    wb_write_addr <= mux_wbb_wraddr_c3_dout
    mux_wbb_wraddr_c3_sel0 <= (~arbctl_evict_c4)
    evict_addr_c4_17_6 <= inst_addr_c4[17..6]
    evict_addr_c4 <= cat(tagdp_evict_tag_c4, evict_addr_c4_17_6, lit(0, width: 6))
    evicttag_addr_px2 <= cat(
      mux_mux1_addr_px2_39_30_dout, mux_mux1_addr_px2_29_20_dout, mux_mux1_addr_px2_19_10_dout,
      mux_mux1_addr_px2_9_0_dout
    )
    so <= lit(0, width: 1)
  end
end
