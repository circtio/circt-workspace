# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_tagdp.v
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

# design/sys/iop/sctag/rtl/sctag_tagdp.v:40 (fixed configuration)
class SctagTagdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_tagdp"
  end

  output :tagdp_evict_tag_c4, width: 28
  output :tagdp_diag_data_c7, width: 28
  output :tagdp_lkup_addr_c4, width: 30
  output :lkup_row_addr_dcd_c3, width: 3
  output :lkup_row_addr_icd_c3, width: 3
  output :tagdp_lkup_addr11_c4
  output :mbdata_inst_tecc_c8, width: 6
  output :so
  output :lkup_tag_c1, width: 27
  output :arbdp_tag_idx_px2_buf, width: 10
  output :mbist_l2t_index_buf, width: 10
  output :arbctl_tag_way_px2_buf, width: 12
  output :mbist_l2t_dec_way_buf, width: 12
  output :arbctl_tag_rd_px2_buf
  output :mbist_l2t_read_buf
  output :arbctl_tag_wr_px2_buf
  output :mbist_l2t_write_buf
  output :tag_wrdata_px2_buf, width: 28
  output :mbist_write_data_buf, width: 8
  input :dir_cam_addr_c3, width: 32
  input :arbaddr_idx_c3, width: 10
  input :arbdp_tagdata_px2, width: 22
  input :tag_triad0_c3, width: 28
  input :tag_triad1_c3, width: 28
  input :tag_triad2_c3, width: 28
  input :tag_triad3_c3, width: 28
  input :tag_quad_muxsel_c3, width: 4
  input :arbdp_tag_idx_px2, width: 10
  input :mbist_l2t_index, width: 10
  input :arbctl_tag_way_px2, width: 12
  input :mbist_l2t_dec_way, width: 12
  input :arbctl_tag_rd_px2
  input :mbist_l2t_read
  input :arbctl_tag_wr_px2
  input :mbist_l2t_write
  input :tag_wrdata_px2, width: 28
  input :mbist_write_data, width: 8
  input :arbctl_evict_c3
  input :rclk
  input :si
  input :se
  input :sehold

  wire :tmp_lkup_tag_c1, width: 24
  wire :parity_c1, width: 6
  wire :tag_acc_ecc_c1, width: 6
  wire :tag_acc_ecc_c2, width: 6
  wire :tag_acc_ecc_c3, width: 6
  wire :tag_acc_ecc_c4, width: 6
  wire :tag_acc_ecc_c5, width: 6
  wire :tag_acc_ecc_c6, width: 6
  wire :tag_acc_ecc_c7, width: 6
  wire :tagdp_evict_tag_c3, width: 28
  wire :tagdp_diag_data_c6, width: 28
  wire :evict_addr_c3, width: 32
  wire :lkup_addr_c3, width: 32
  wire :tagdp_lkup_addr_c3, width: 30
  wire :wrdata_tag_c1, width: 22
  wire :clk_1
  wire :clk_buf_tmb_l
  wire :ff_wrdata_tag_c1_q, width: 22
  wire :ff_wrdata_tag_c1_si, width: 22
  wire :tagecc0_din, width: 24
  wire :tagecc0_dout, width: 24
  wire :tagecc0_parity, width: 6
  wire :mux_cam_addr_c3_dout, width: 32
  wire :mux_cam_addr_c3_sel0
  wire :ff_tagdp_lkup_addr_c4_q, width: 30
  wire :ff_tagdp_lkup_addr_c4_si, width: 30
  wire :mux_lru_tag_dout, width: 28
  wire :mux_lru_tag_sel0
  wire :mux_lru_tag_sel1
  wire :mux_lru_tag_sel2
  wire :mux_lru_tag_sel3
  wire :ff_tagdp_evict_tag_c4_q, width: 28
  wire :ff_tagdp_evict_tag_c4_si, width: 28
  wire :ff_tagdp_diag_data_c6_q, width: 28
  wire :ff_tagdp_diag_data_c6_si, width: 28
  wire :ff_tagdp_diag_data_c7_q, width: 28
  wire :ff_tagdp_diag_data_c7_si, width: 28
  wire :ff_ecc_c2_q, width: 6
  wire :ff_ecc_c2_si, width: 6
  wire :ff_ecc_c3_q, width: 6
  wire :ff_ecc_c3_si, width: 6
  wire :ff_ecc_c4_q, width: 6
  wire :ff_ecc_c4_si, width: 6
  wire :ff_ecc_c5_q, width: 6
  wire :ff_ecc_c5_si, width: 6
  wire :ff_ecc_c6_q, width: 6
  wire :ff_ecc_c6_si, width: 6
  wire :ff_ecc_c7_q, width: 6
  wire :ff_ecc_c7_si, width: 6
  wire :ff_ecc_c8_q, width: 6
  wire :ff_ecc_c8_si, width: 6
  wire :ff_addr11_c4_din
  wire :ff_addr11_c4_si
  wire :lkup_tag_c1_4_0, width: 5

  instance :clk_buf, ClkenBuf
  port [:clk_buf, :clk] => :clk_1
  port :rclk => [:clk_buf, :rclk]
  port :sehold => [:clk_buf, :enb_l]
  port :clk_buf_tmb_l => [:clk_buf, :tmb_l]

  instance :ff_wrdata_tag_c1, DffS95, SIZE: 22
  port :arbdp_tagdata_px2 => [:ff_wrdata_tag_c1, :din]
  port :clk_1 => [:ff_wrdata_tag_c1, :clk]
  port [:ff_wrdata_tag_c1, :q] => :ff_wrdata_tag_c1_q
  port :se => [:ff_wrdata_tag_c1, :se]
  port :ff_wrdata_tag_c1_si => [:ff_wrdata_tag_c1, :si]

  instance :tagecc0, ZzeccSctag24bGen
  port :tagecc0_din => [:tagecc0, :din]
  port [:tagecc0, :dout] => :tagecc0_dout
  port [:tagecc0, :parity] => :tagecc0_parity

  instance :mux_cam_addr_c3, Mux2ds75, SIZE: 32
  port [:mux_cam_addr_c3, :dout] => :mux_cam_addr_c3_dout
  port :dir_cam_addr_c3 => [:mux_cam_addr_c3, :in0]
  port :evict_addr_c3 => [:mux_cam_addr_c3, :in1]
  port :mux_cam_addr_c3_sel0 => [:mux_cam_addr_c3, :sel0]
  port :arbctl_evict_c3 => [:mux_cam_addr_c3, :sel1]

  instance :ff_tagdp_lkup_addr_c4, DffS96, SIZE: 30
  port :tagdp_lkup_addr_c3 => [:ff_tagdp_lkup_addr_c4, :din]
  port :rclk => [:ff_tagdp_lkup_addr_c4, :clk]
  port [:ff_tagdp_lkup_addr_c4, :q] => :ff_tagdp_lkup_addr_c4_q
  port :se => [:ff_tagdp_lkup_addr_c4, :se]
  port :ff_tagdp_lkup_addr_c4_si => [:ff_tagdp_lkup_addr_c4, :si]

  instance :mux_lru_tag, Mux4ds97, SIZE: 28
  port [:mux_lru_tag, :dout] => :mux_lru_tag_dout
  port :tag_triad0_c3 => [:mux_lru_tag, :in0]
  port :tag_triad1_c3 => [:mux_lru_tag, :in1]
  port :tag_triad2_c3 => [:mux_lru_tag, :in2]
  port :tag_triad3_c3 => [:mux_lru_tag, :in3]
  port :mux_lru_tag_sel0 => [:mux_lru_tag, :sel0]
  port :mux_lru_tag_sel1 => [:mux_lru_tag, :sel1]
  port :mux_lru_tag_sel2 => [:mux_lru_tag, :sel2]
  port :mux_lru_tag_sel3 => [:mux_lru_tag, :sel3]

  instance :ff_tagdp_evict_tag_c4, DffS89, SIZE: 28
  port :tagdp_evict_tag_c3 => [:ff_tagdp_evict_tag_c4, :din]
  port :rclk => [:ff_tagdp_evict_tag_c4, :clk]
  port [:ff_tagdp_evict_tag_c4, :q] => :ff_tagdp_evict_tag_c4_q
  port :se => [:ff_tagdp_evict_tag_c4, :se]
  port :ff_tagdp_evict_tag_c4_si => [:ff_tagdp_evict_tag_c4, :si]

  instance :ff_tagdp_diag_data_c6, DffS89, SIZE: 28
  port :tagdp_evict_tag_c4 => [:ff_tagdp_diag_data_c6, :din]
  port :rclk => [:ff_tagdp_diag_data_c6, :clk]
  port [:ff_tagdp_diag_data_c6, :q] => :ff_tagdp_diag_data_c6_q
  port :se => [:ff_tagdp_diag_data_c6, :se]
  port :ff_tagdp_diag_data_c6_si => [:ff_tagdp_diag_data_c6, :si]

  instance :ff_tagdp_diag_data_c7, DffS89, SIZE: 28
  port :tagdp_diag_data_c6 => [:ff_tagdp_diag_data_c7, :din]
  port :rclk => [:ff_tagdp_diag_data_c7, :clk]
  port [:ff_tagdp_diag_data_c7, :q] => :ff_tagdp_diag_data_c7_q
  port :se => [:ff_tagdp_diag_data_c7, :se]
  port :ff_tagdp_diag_data_c7_si => [:ff_tagdp_diag_data_c7, :si]

  instance :ff_ecc_c2, DffS98, SIZE: 6
  port :tag_acc_ecc_c1 => [:ff_ecc_c2, :din]
  port :rclk => [:ff_ecc_c2, :clk]
  port [:ff_ecc_c2, :q] => :ff_ecc_c2_q
  port :se => [:ff_ecc_c2, :se]
  port :ff_ecc_c2_si => [:ff_ecc_c2, :si]

  instance :ff_ecc_c3, DffS98, SIZE: 6
  port :tag_acc_ecc_c2 => [:ff_ecc_c3, :din]
  port :rclk => [:ff_ecc_c3, :clk]
  port [:ff_ecc_c3, :q] => :ff_ecc_c3_q
  port :se => [:ff_ecc_c3, :se]
  port :ff_ecc_c3_si => [:ff_ecc_c3, :si]

  instance :ff_ecc_c4, DffS98, SIZE: 6
  port :tag_acc_ecc_c3 => [:ff_ecc_c4, :din]
  port :rclk => [:ff_ecc_c4, :clk]
  port [:ff_ecc_c4, :q] => :ff_ecc_c4_q
  port :se => [:ff_ecc_c4, :se]
  port :ff_ecc_c4_si => [:ff_ecc_c4, :si]

  instance :ff_ecc_c5, DffS98, SIZE: 6
  port :tag_acc_ecc_c4 => [:ff_ecc_c5, :din]
  port :rclk => [:ff_ecc_c5, :clk]
  port [:ff_ecc_c5, :q] => :ff_ecc_c5_q
  port :se => [:ff_ecc_c5, :se]
  port :ff_ecc_c5_si => [:ff_ecc_c5, :si]

  instance :ff_ecc_c6, DffS98, SIZE: 6
  port :tag_acc_ecc_c5 => [:ff_ecc_c6, :din]
  port :rclk => [:ff_ecc_c6, :clk]
  port [:ff_ecc_c6, :q] => :ff_ecc_c6_q
  port :se => [:ff_ecc_c6, :se]
  port :ff_ecc_c6_si => [:ff_ecc_c6, :si]

  instance :ff_ecc_c7, DffS98, SIZE: 6
  port :tag_acc_ecc_c6 => [:ff_ecc_c7, :din]
  port :rclk => [:ff_ecc_c7, :clk]
  port [:ff_ecc_c7, :q] => :ff_ecc_c7_q
  port :se => [:ff_ecc_c7, :se]
  port :ff_ecc_c7_si => [:ff_ecc_c7, :si]

  instance :ff_ecc_c8, DffS98, SIZE: 6
  port :tag_acc_ecc_c7 => [:ff_ecc_c8, :din]
  port :rclk => [:ff_ecc_c8, :clk]
  port [:ff_ecc_c8, :q] => :ff_ecc_c8_q
  port :se => [:ff_ecc_c8, :se]
  port :ff_ecc_c8_si => [:ff_ecc_c8, :si]

  instance :ff_addr11_c4, DffS0, SIZE: 1
  port :ff_addr11_c4_din => [:ff_addr11_c4, :din]
  port :rclk => [:ff_addr11_c4, :clk]
  port [:ff_addr11_c4, :q] => :tagdp_lkup_addr11_c4
  port :se => [:ff_addr11_c4, :se]
  port :ff_addr11_c4_si => [:ff_addr11_c4, :si]

  behavior do
    tag_acc_ecc_c1 <= cat(parity_c1[4..0], parity_c1[5])
    evict_addr_c3 <= cat(tagdp_evict_tag_c3[27..6], arbaddr_idx_c3)
    tagdp_lkup_addr_c3 <= lkup_addr_c3[31..2]
    lkup_row_addr_dcd_c3 <= lkup_addr_c3[2..0]
    lkup_row_addr_icd_c3 <= lkup_addr_c3[2..0]
    arbdp_tag_idx_px2_buf <= arbdp_tag_idx_px2
    arbctl_tag_way_px2_buf <= arbctl_tag_way_px2
    arbctl_tag_rd_px2_buf <= arbctl_tag_rd_px2
    arbctl_tag_wr_px2_buf <= arbctl_tag_wr_px2
    mbist_l2t_index_buf <= mbist_l2t_index
    mbist_l2t_dec_way_buf <= mbist_l2t_dec_way
    mbist_l2t_read_buf <= mbist_l2t_read
    mbist_l2t_write_buf <= mbist_l2t_write
    tag_wrdata_px2_buf <= tag_wrdata_px2
    mbist_write_data_buf <= mbist_write_data
    clk_buf_tmb_l <= (~se)
    wrdata_tag_c1 <= ff_wrdata_tag_c1_q
    ff_wrdata_tag_c1_si <= lit(0, width: 22)
    tagecc0_din <= cat(lit(0, width: 2), wrdata_tag_c1)
    tmp_lkup_tag_c1 <= tagecc0_dout
    parity_c1 <= tagecc0_parity
    lkup_addr_c3 <= mux_cam_addr_c3_dout
    mux_cam_addr_c3_sel0 <= (~arbctl_evict_c3)
    tagdp_lkup_addr_c4 <= ff_tagdp_lkup_addr_c4_q
    ff_tagdp_lkup_addr_c4_si <= lit(0, width: 30)
    tagdp_evict_tag_c3 <= mux_lru_tag_dout
    mux_lru_tag_sel0 <= tag_quad_muxsel_c3[0]
    mux_lru_tag_sel1 <= tag_quad_muxsel_c3[1]
    mux_lru_tag_sel2 <= tag_quad_muxsel_c3[2]
    mux_lru_tag_sel3 <= tag_quad_muxsel_c3[3]
    tagdp_evict_tag_c4 <= ff_tagdp_evict_tag_c4_q
    ff_tagdp_evict_tag_c4_si <= lit(0, width: 28)
    tagdp_diag_data_c6 <= ff_tagdp_diag_data_c6_q
    ff_tagdp_diag_data_c6_si <= lit(0, width: 28)
    tagdp_diag_data_c7 <= ff_tagdp_diag_data_c7_q
    ff_tagdp_diag_data_c7_si <= lit(0, width: 28)
    tag_acc_ecc_c2 <= ff_ecc_c2_q
    ff_ecc_c2_si <= lit(0, width: 6)
    tag_acc_ecc_c3 <= ff_ecc_c3_q
    ff_ecc_c3_si <= lit(0, width: 6)
    tag_acc_ecc_c4 <= ff_ecc_c4_q
    ff_ecc_c4_si <= lit(0, width: 6)
    tag_acc_ecc_c5 <= ff_ecc_c5_q
    ff_ecc_c5_si <= lit(0, width: 6)
    tag_acc_ecc_c6 <= ff_ecc_c6_q
    ff_ecc_c6_si <= lit(0, width: 6)
    tag_acc_ecc_c7 <= ff_ecc_c7_q
    ff_ecc_c7_si <= lit(0, width: 6)
    mbdata_inst_tecc_c8 <= ff_ecc_c8_q
    ff_ecc_c8_si <= lit(0, width: 6)
    ff_addr11_c4_din <= lkup_addr_c3[3]
    ff_addr11_c4_si <= lit(0, width: 1)
    lkup_tag_c1_4_0 <= tag_acc_ecc_c1[5..1]
    lkup_tag_c1 <= cat(wrdata_tag_c1, lkup_tag_c1_4_0)
    so <= lit(0, width: 1)
  end
end
