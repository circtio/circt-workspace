# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_arbaddrdp.v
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

# design/sys/iop/sctag/rtl/sctag_arbaddrdp.v:58 (fixed configuration)
class SctagArbaddrdp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_arbaddrdp"
  end

  output :tagdp_evict_tag_c4_buf, width: 22
  output :so
  output :arbdp_tag_idx_px2, width: 10
  output :arbdp_vuad_idx1_px2, width: 10
  output :arbdp_vuad_idx2_px2, width: 10
  output :arbdp_tagdata_px2, width: 22
  output :arbdp_cam_addr_px2, width: 40
  output :arbdp_new_addr5to4_px2, width: 2
  output :arbdp_addr_c1c2comp_c1
  output :arbdp_addr_c1c3comp_c1
  output :idx_c1c2comp_c1
  output :idx_c1c3comp_c1
  output :idx_c1c4comp_c1
  output :idx_c1c5comp_c1
  output :arbdp_word_addr_c1, width: 2
  output :arbdp_ioaddr_c1, width: 8
  output :arbdp_addr5to4_c1, width: 2
  output :arbdp_addr3to2_c1, width: 2
  output :arbdp_diag_wr_way_c2, width: 4
  output :sctag_scdata_set_c2, width: 10
  output :arbaddr_addr22_c2
  output :arbdp_addr5to4_c2, width: 2
  output :arbdp_addr_start_c2
  output :arbaddr_idx_c3, width: 10
  output :dir_cam_addr_c3, width: 32
  output :arbdp_dir_wr_par_c3
  output :arbdp_addr11to8_c3, width: 4
  output :arbdp_addr5to4_c3, width: 2
  output :arbdp_dbg_addr_c3, width: 4
  output :c1_addr_eq_wb_c4
  output :arbdp_rdmatctl_addr_c6, width: 4
  output :arbdp_waddr_c6, width: 2
  output :arbdp_word_addr_c6, width: 3
  output :arbdp_byte_addr_c6, width: 2
  output :arbdp_addr22_c7
  output :arbdp_csr_addr_c9, width: 36
  output :rdmard_addr_c12, width: 34
  output :arbdp_line_addr_c7, width: 2
  output :arbdp_inst_byte_addr_c7, width: 3
  output :arbdp_oqdp_l1_index_c7, width: 6
  output :arbaddrdp_addr2_c8
  output :data_ecc_idx, width: 10
  output :tag_wrdata_px2, width: 28
  input :iq_arbdp_addr_px2, width: 40
  input :snpq_arbdp_addr_px2, width: 40
  input :evicttag_addr_px2, width: 40
  input :arbdata_wr_data_c2, width: 28
  input :tagdp_evict_tag_c4, width: 28
  input :csr_wr_dirpinj_en
  input :mux2_snpsel_px2
  input :mux3_bufsel_px2
  input :mux4_c1sel_px2
  input :inc_tag_ecc_cnt_c3_n
  input :data_ecc_idx_reset
  input :data_ecc_idx_en
  input :sel_vuad_bist_px2
  input :sel_decc_or_bist_idx
  input :sel_diag_addr_px2
  input :sel_tecc_addr_px2
  input :sel_decc_addr_px2
  input :sel_diag_tag_addr_px2
  input :sel_lkup_stalled_tag_px2
  input :arbctl_imiss_hit_c10
  input :tagctl_rd64_complete_c11
  input :arbctl_imiss_hit_c4
  input :sel_c2_stall_idx_c1
  input :bist_data_set_c1, width: 10
  input :bist_data_enable_c1
  input :bist_vuad_idx_px1, width: 10
  input :rclk
  input :si
  input :se
  input :diag_or_tecc_write_px2
  input :sel_way_px2

  wire :tag_diag_wr_data_c2, width: 40
  wire :err_tag_c4, width: 30
  wire :cbit_err
  wire :tecc_corr_tag_c1, width: 30
  wire :tecc_corr_tag_c2, width: 28
  wire :par_err_tag_c4
  wire :tag_ecc_idx, width: 10
  wire :mux2_addr_px2, width: 40
  wire :mux3_addr_px2, width: 40
  wire :mux4_addr_px2, width: 40
  wire :data_ecc_idx_plus1, width: 10
  wire :tag_acc_idx_px2, width: 10
  wire :mux_idx2_px2, width: 10
  wire :tag_acc_data_px2, width: 28
  wire :mux2_tagdata_px2, width: 28
  wire :corr_bit, width: 5
  wire :arbdp_addr_c1, width: 40
  wire :arbdp_addr_c2, width: 40
  wire :arbdp_addr_c3, width: 40
  wire :arbdp_addr_c4, width: 40
  wire :arbdp_addr_c5, width: 40
  wire :arbdp_addr_c6, width: 40
  wire :arbdp_addr_c7, width: 40
  wire :arbdp_addr_c8, width: 40
  wire :arbdp_addr_c9, width: 40
  wire :arbdp_addr_c10, width: 40
  wire :arbdp_addr_c11, width: 40
  wire :data_idx_px2, width: 10
  wire :data_idx_c1, width: 10
  wire :data_bist_idx_c2, width: 10
  wire :data_bist_idx_c1, width: 10
  wire :stall_idx_c1, width: 10
  wire :evict_addr_c4, width: 32
  wire :vuad_acc_idx_px2, width: 10
  wire :vuad_idx2_px2, width: 10
  wire :bist_vuad_idx, width: 10
  wire :clk_data_ecc_idx
  wire :clk_idx_hold
  wire :clk_addr_c12
  wire :ecc_corr_din, width: 24
  wire :ecc_corr_parity, width: 5
  wire :ecc_corr_dout, width: 24
  wire :ecc_corr_corrected_bit, width: 5
  wire :par_bit_d, width: 32
  wire :ff_tecc_corr_tag_c2_din, width: 28
  wire :ff_tecc_corr_tag_c2_q, width: 28
  wire :ff_tecc_corr_tag_c2_si, width: 28
  wire :mux_mux2_instr_px2_dout, width: 40
  wire :mux_mux2_instr_px2_sel1
  wire :mux_mux3_instr_px2_dout, width: 40
  wire :mux_mux3_instr_px2_sel1
  wire :mux_mux4_instr_px2_dout, width: 40
  wire :mux_mux4_instr_px2_sel0
  wire :ckbuf_data_ecc_idx_enb_l
  wire :ckbuf_data_ecc_idx_tmb_l
  wire :ff_data_ecc_idx_q, width: 10
  wire :ff_data_ecc_idx_si, width: 10
  wire :ff_bist_vuad_idx_px2_q, width: 10
  wire :ff_bist_vuad_idx_px2_si, width: 10
  wire :mux_vuad_acc_idx_px2_dout, width: 10
  wire :mux_vuad_acc_idx_px2_sel0
  wire :mux_vuad_idx2_px2_dout, width: 10
  wire :mux_vuad_idx2_px2_in1, width: 10
  wire :mux_vuad_idx2_px2_sel1
  wire :ckbuf_idx_hold_enb_l
  wire :ckbuf_idx_hold_tmb_l
  wire :ff_idx_hold_c2_din, width: 10
  wire :ff_idx_hold_c2_q, width: 10
  wire :ff_idx_hold_c2_si, width: 10
  wire :mux_tag_idx_px_dout, width: 10
  wire :mux_tag_idx_px_in2, width: 10
  wire :mux_mux_idx2_px2_dout, width: 10
  wire :mux_mux_idx2_px2_in1, width: 10
  wire :mux_mux_idx2_px2_sel1
  wire :mux_data_idx_px2_dout, width: 10
  wire :mux_data_idx_px2_in1, width: 10
  wire :mux_data_idx_px2_sel1
  wire :ff_scdata_idx_c1_q, width: 10
  wire :ff_scdata_idx_c1_si, width: 10
  wire :mux_c2stall_dout, width: 10
  wire :mux_c2stall_sel0
  wire :mux_data_idx_c1_dout, width: 10
  wire :mux_data_idx_c1_sel0
  wire :ff_scdata_idx_c2_q, width: 10
  wire :ff_scdata_idx_c2_si, width: 10
  wire :mux_tag_acc_data_px2_dout, width: 28
  wire :mux_tag_acc_data_px2_in1, width: 28
  wire :mux_tag_acc_data_px2_sel0
  wire :mux_tag_stalled_data_dout, width: 28
  wire :mux_tag_stalled_data_in1, width: 28
  wire :mux_tag_stalled_data_sel1
  wire :mux_tag_wrdata_px2_dout, width: 28
  wire :mux_tag_wrdata_px2_in1, width: 28
  wire :mux_tag_wrdata_px2_sel0
  wire :mux_arbdp_tagdata_px2_dout, width: 22
  wire :mux_arbdp_tagdata_px2_in0, width: 22
  wire :mux_arbdp_tagdata_px2_in1, width: 22
  wire :mux_arbdp_tagdata_px2_sel1
  wire :ff_inst_addr_c1_q, width: 40
  wire :ff_inst_addr_c1_si, width: 40
  wire :ff_addr_c2_q, width: 40
  wire :ff_addr_c2_si, width: 40
  wire :ff_addr_c3_q, width: 40
  wire :ff_addr_c3_si, width: 40
  wire :ff_addr_c4_q, width: 40
  wire :ff_addr_c4_si, width: 40
  wire :mux_tmp_cam_addr_c3_dout, width: 32
  wire :mux_tmp_cam_addr_c3_in0, width: 32
  wire :mux_tmp_cam_addr_c3_in1, width: 32
  wire :mux_tmp_cam_addr_c3_sel0
  wire :ff_addr_c5_q, width: 40
  wire :ff_addr_c5_si, width: 40
  wire :ff_addr_c6_q, width: 40
  wire :ff_addr_c6_si, width: 40
  wire :ff_addr_c7_q, width: 40
  wire :ff_addr_c7_si, width: 40
  wire :ff_addr_c8_q, width: 40
  wire :ff_addr_c8_si, width: 40
  wire :ff_addr_c9_q, width: 40
  wire :ff_addr_c9_si, width: 40
  wire :ff_addr_c10_q, width: 40
  wire :ff_addr_c10_si, width: 40
  wire :ff_addr_c11_q, width: 40
  wire :ff_addr_c11_si, width: 40
  wire :mux_arbdp_csr_addr_c9_dout, width: 36
  wire :mux_arbdp_csr_addr_c9_in0, width: 36
  wire :mux_arbdp_csr_addr_c9_in1, width: 36
  wire :mux_arbdp_csr_addr_c9_sel0
  wire :ckbuf_addr_c12_enb_l
  wire :ckbuf_addr_c12_tmb_l
  wire :ff_arbdp_addr_c12_din, width: 34
  wire :ff_arbdp_addr_c12_q, width: 34
  wire :ff_arbdp_addr_c12_si, width: 34
  wire :tecc_corr_tag_c1_0_0
  wire :tecc_corr_tag_c1_1_1
  wire :tecc_corr_tag_c1_2_2
  wire :tecc_corr_tag_c1_3_3
  wire :tecc_corr_tag_c1_4_4
  wire :tecc_corr_tag_c1_5_5
  wire :tag_diag_wr_data_c2_5_0, width: 6
  wire :tag_diag_wr_data_c2_39_18, width: 22
  wire :evict_addr_c4_9_0, width: 10
  wire :evict_addr_c4_31_10, width: 22

  instance :ecc_corr, ZzeccSctag30bCor
  port :ecc_corr_din => [:ecc_corr, :din]
  port :ecc_corr_parity => [:ecc_corr, :parity]
  port [:ecc_corr, :dout] => :ecc_corr_dout
  port [:ecc_corr, :corrected_bit] => :ecc_corr_corrected_bit

  instance :par_bit, Zzpar32
  port [:par_bit, :z] => :par_err_tag_c4
  port :par_bit_d => [:par_bit, :d]

  instance :ff_tecc_corr_tag_c2, DffS89, SIZE: 28
  port :ff_tecc_corr_tag_c2_din => [:ff_tecc_corr_tag_c2, :din]
  port :rclk => [:ff_tecc_corr_tag_c2, :clk]
  port [:ff_tecc_corr_tag_c2, :q] => :ff_tecc_corr_tag_c2_q
  port :se => [:ff_tecc_corr_tag_c2, :se]
  port :ff_tecc_corr_tag_c2_si => [:ff_tecc_corr_tag_c2, :si]

  instance :mux_mux2_instr_px2, Mux2ds122, SIZE: 40
  port [:mux_mux2_instr_px2, :dout] => :mux_mux2_instr_px2_dout
  port :snpq_arbdp_addr_px2 => [:mux_mux2_instr_px2, :in0]
  port :evicttag_addr_px2 => [:mux_mux2_instr_px2, :in1]
  port :mux2_snpsel_px2 => [:mux_mux2_instr_px2, :sel0]
  port :mux_mux2_instr_px2_sel1 => [:mux_mux2_instr_px2, :sel1]

  instance :mux_mux3_instr_px2, Mux2ds122, SIZE: 40
  port [:mux_mux3_instr_px2, :dout] => :mux_mux3_instr_px2_dout
  port :mux2_addr_px2 => [:mux_mux3_instr_px2, :in0]
  port :iq_arbdp_addr_px2 => [:mux_mux3_instr_px2, :in1]
  port :mux3_bufsel_px2 => [:mux_mux3_instr_px2, :sel0]
  port :mux_mux3_instr_px2_sel1 => [:mux_mux3_instr_px2, :sel1]

  instance :mux_mux4_instr_px2, Mux2ds122, SIZE: 40
  port [:mux_mux4_instr_px2, :dout] => :mux_mux4_instr_px2_dout
  port :mux3_addr_px2 => [:mux_mux4_instr_px2, :in0]
  port :arbdp_addr_c1 => [:mux_mux4_instr_px2, :in1]
  port :mux_mux4_instr_px2_sel0 => [:mux_mux4_instr_px2, :sel0]
  port :mux4_c1sel_px2 => [:mux_mux4_instr_px2, :sel1]

  instance :ckbuf_data_ecc_idx, ClkenBuf
  port [:ckbuf_data_ecc_idx, :clk] => :clk_data_ecc_idx
  port :rclk => [:ckbuf_data_ecc_idx, :rclk]
  port :ckbuf_data_ecc_idx_enb_l => [:ckbuf_data_ecc_idx, :enb_l]
  port :ckbuf_data_ecc_idx_tmb_l => [:ckbuf_data_ecc_idx, :tmb_l]

  instance :ff_data_ecc_idx, DffrS, SIZE: 10
  port :data_ecc_idx_plus1 => [:ff_data_ecc_idx, :din]
  port :clk_data_ecc_idx => [:ff_data_ecc_idx, :clk]
  port :data_ecc_idx_reset => [:ff_data_ecc_idx, :rst]
  port [:ff_data_ecc_idx, :q] => :ff_data_ecc_idx_q
  port :se => [:ff_data_ecc_idx, :se]
  port :ff_data_ecc_idx_si => [:ff_data_ecc_idx, :si]

  instance :ff_bist_vuad_idx_px2, DffS80, SIZE: 10
  port :bist_vuad_idx_px1 => [:ff_bist_vuad_idx_px2, :din]
  port :rclk => [:ff_bist_vuad_idx_px2, :clk]
  port [:ff_bist_vuad_idx_px2, :q] => :ff_bist_vuad_idx_px2_q
  port :se => [:ff_bist_vuad_idx_px2, :se]
  port :ff_bist_vuad_idx_px2_si => [:ff_bist_vuad_idx_px2, :si]

  instance :mux_vuad_acc_idx_px2, Mux2ds84, SIZE: 10
  port [:mux_vuad_acc_idx_px2, :dout] => :mux_vuad_acc_idx_px2_dout
  port :data_ecc_idx => [:mux_vuad_acc_idx_px2, :in0]
  port :bist_vuad_idx => [:mux_vuad_acc_idx_px2, :in1]
  port :mux_vuad_acc_idx_px2_sel0 => [:mux_vuad_acc_idx_px2, :sel0]
  port :sel_vuad_bist_px2 => [:mux_vuad_acc_idx_px2, :sel1]

  instance :mux_vuad_idx2_px2, Mux2ds84, SIZE: 10
  port [:mux_vuad_idx2_px2, :dout] => :mux_vuad_idx2_px2_dout
  port :vuad_acc_idx_px2 => [:mux_vuad_idx2_px2, :in0]
  port :mux_vuad_idx2_px2_in1 => [:mux_vuad_idx2_px2, :in1]
  port :sel_decc_or_bist_idx => [:mux_vuad_idx2_px2, :sel0]
  port :mux_vuad_idx2_px2_sel1 => [:mux_vuad_idx2_px2, :sel1]

  instance :ckbuf_idx_hold, ClkenBuf
  port [:ckbuf_idx_hold, :clk] => :clk_idx_hold
  port :rclk => [:ckbuf_idx_hold, :rclk]
  port :ckbuf_idx_hold_enb_l => [:ckbuf_idx_hold, :enb_l]
  port :ckbuf_idx_hold_tmb_l => [:ckbuf_idx_hold, :tmb_l]

  instance :ff_idx_hold_c2, DffS80, SIZE: 10
  port :ff_idx_hold_c2_din => [:ff_idx_hold_c2, :din]
  port :clk_idx_hold => [:ff_idx_hold_c2, :clk]
  port [:ff_idx_hold_c2, :q] => :ff_idx_hold_c2_q
  port :se => [:ff_idx_hold_c2, :se]
  port :ff_idx_hold_c2_si => [:ff_idx_hold_c2, :si]

  instance :mux_tag_idx_px, Mux3ds123, SIZE: 10
  port [:mux_tag_idx_px, :dout] => :mux_tag_idx_px_dout
  port :data_ecc_idx => [:mux_tag_idx_px, :in0]
  port :tag_ecc_idx => [:mux_tag_idx_px, :in1]
  port :mux_tag_idx_px_in2 => [:mux_tag_idx_px, :in2]
  port :sel_decc_addr_px2 => [:mux_tag_idx_px, :sel0]
  port :sel_tecc_addr_px2 => [:mux_tag_idx_px, :sel1]
  port :sel_diag_addr_px2 => [:mux_tag_idx_px, :sel2]

  instance :mux_mux_idx2_px2, Mux2ds84, SIZE: 10
  port [:mux_mux_idx2_px2, :dout] => :mux_mux_idx2_px2_dout
  port :tag_acc_idx_px2 => [:mux_mux_idx2_px2, :in0]
  port :mux_mux_idx2_px2_in1 => [:mux_mux_idx2_px2, :in1]
  port :sel_diag_tag_addr_px2 => [:mux_mux_idx2_px2, :sel0]
  port :mux_mux_idx2_px2_sel1 => [:mux_mux_idx2_px2, :sel1]

  instance :mux_data_idx_px2, Mux2ds84, SIZE: 10
  port [:mux_data_idx_px2, :dout] => :mux_data_idx_px2_dout
  port :mux_idx2_px2 => [:mux_data_idx_px2, :in0]
  port :mux_data_idx_px2_in1 => [:mux_data_idx_px2, :in1]
  port :sel_lkup_stalled_tag_px2 => [:mux_data_idx_px2, :sel0]
  port :mux_data_idx_px2_sel1 => [:mux_data_idx_px2, :sel1]

  instance :ff_scdata_idx_c1, DffS80, SIZE: 10
  port :data_idx_px2 => [:ff_scdata_idx_c1, :din]
  port :rclk => [:ff_scdata_idx_c1, :clk]
  port [:ff_scdata_idx_c1, :q] => :ff_scdata_idx_c1_q
  port :se => [:ff_scdata_idx_c1, :se]
  port :ff_scdata_idx_c1_si => [:ff_scdata_idx_c1, :si]

  instance :mux_c2stall, Mux2ds84, SIZE: 10
  port [:mux_c2stall, :dout] => :mux_c2stall_dout
  port :data_idx_c1 => [:mux_c2stall, :in0]
  port :data_bist_idx_c2 => [:mux_c2stall, :in1]
  port :mux_c2stall_sel0 => [:mux_c2stall, :sel0]
  port :sel_c2_stall_idx_c1 => [:mux_c2stall, :sel1]

  instance :mux_data_idx_c1, Mux2ds84, SIZE: 10
  port [:mux_data_idx_c1, :dout] => :mux_data_idx_c1_dout
  port :stall_idx_c1 => [:mux_data_idx_c1, :in0]
  port :bist_data_set_c1 => [:mux_data_idx_c1, :in1]
  port :mux_data_idx_c1_sel0 => [:mux_data_idx_c1, :sel0]
  port :bist_data_enable_c1 => [:mux_data_idx_c1, :sel1]

  instance :ff_scdata_idx_c2, DffS80, SIZE: 10
  port :data_bist_idx_c1 => [:ff_scdata_idx_c2, :din]
  port :rclk => [:ff_scdata_idx_c2, :clk]
  port [:ff_scdata_idx_c2, :q] => :ff_scdata_idx_c2_q
  port :se => [:ff_scdata_idx_c2, :se]
  port :ff_scdata_idx_c2_si => [:ff_scdata_idx_c2, :si]

  instance :mux_tag_acc_data_px2, Mux2ds124, SIZE: 28
  port [:mux_tag_acc_data_px2, :dout] => :mux_tag_acc_data_px2_dout
  port :tecc_corr_tag_c2 => [:mux_tag_acc_data_px2, :in0]
  port :mux_tag_acc_data_px2_in1 => [:mux_tag_acc_data_px2, :in1]
  port :mux_tag_acc_data_px2_sel0 => [:mux_tag_acc_data_px2, :sel0]
  port :inc_tag_ecc_cnt_c3_n => [:mux_tag_acc_data_px2, :sel1]

  instance :mux_tag_stalled_data, Mux2ds124, SIZE: 28
  port [:mux_tag_stalled_data, :dout] => :mux_tag_stalled_data_dout
  port :tag_acc_data_px2 => [:mux_tag_stalled_data, :in0]
  port :mux_tag_stalled_data_in1 => [:mux_tag_stalled_data, :in1]
  port :diag_or_tecc_write_px2 => [:mux_tag_stalled_data, :sel0]
  port :mux_tag_stalled_data_sel1 => [:mux_tag_stalled_data, :sel1]

  instance :mux_tag_wrdata_px2, Mux2ds124, SIZE: 28
  port [:mux_tag_wrdata_px2, :dout] => :mux_tag_wrdata_px2_dout
  port :mux2_tagdata_px2 => [:mux_tag_wrdata_px2, :in0]
  port :mux_tag_wrdata_px2_in1 => [:mux_tag_wrdata_px2, :in1]
  port :mux_tag_wrdata_px2_sel0 => [:mux_tag_wrdata_px2, :sel0]
  port :sel_way_px2 => [:mux_tag_wrdata_px2, :sel1]

  instance :mux_arbdp_tagdata_px2, Mux2ds125, SIZE: 22
  port [:mux_arbdp_tagdata_px2, :dout] => :mux_arbdp_tagdata_px2_dout
  port :mux_arbdp_tagdata_px2_in0 => [:mux_arbdp_tagdata_px2, :in0]
  port :mux_arbdp_tagdata_px2_in1 => [:mux_arbdp_tagdata_px2, :in1]
  port :sel_lkup_stalled_tag_px2 => [:mux_arbdp_tagdata_px2, :sel0]
  port :mux_arbdp_tagdata_px2_sel1 => [:mux_arbdp_tagdata_px2, :sel1]

  instance :ff_inst_addr_c1, DffS126, SIZE: 40
  port :mux4_addr_px2 => [:ff_inst_addr_c1, :din]
  port :rclk => [:ff_inst_addr_c1, :clk]
  port [:ff_inst_addr_c1, :q] => :ff_inst_addr_c1_q
  port :se => [:ff_inst_addr_c1, :se]
  port :ff_inst_addr_c1_si => [:ff_inst_addr_c1, :si]

  instance :ff_addr_c2, DffS126, SIZE: 40
  port :arbdp_addr_c1 => [:ff_addr_c2, :din]
  port :rclk => [:ff_addr_c2, :clk]
  port [:ff_addr_c2, :q] => :ff_addr_c2_q
  port :se => [:ff_addr_c2, :se]
  port :ff_addr_c2_si => [:ff_addr_c2, :si]

  instance :ff_addr_c3, DffS126, SIZE: 40
  port :arbdp_addr_c2 => [:ff_addr_c3, :din]
  port :rclk => [:ff_addr_c3, :clk]
  port [:ff_addr_c3, :q] => :ff_addr_c3_q
  port :se => [:ff_addr_c3, :se]
  port :ff_addr_c3_si => [:ff_addr_c3, :si]

  instance :ff_addr_c4, DffS126, SIZE: 40
  port :arbdp_addr_c3 => [:ff_addr_c4, :din]
  port :rclk => [:ff_addr_c4, :clk]
  port [:ff_addr_c4, :q] => :ff_addr_c4_q
  port :se => [:ff_addr_c4, :se]
  port :ff_addr_c4_si => [:ff_addr_c4, :si]

  instance :mux_tmp_cam_addr_c3, Mux2ds75, SIZE: 32
  port [:mux_tmp_cam_addr_c3, :dout] => :mux_tmp_cam_addr_c3_dout
  port :mux_tmp_cam_addr_c3_in0 => [:mux_tmp_cam_addr_c3, :in0]
  port :mux_tmp_cam_addr_c3_in1 => [:mux_tmp_cam_addr_c3, :in1]
  port :mux_tmp_cam_addr_c3_sel0 => [:mux_tmp_cam_addr_c3, :sel0]
  port :arbctl_imiss_hit_c4 => [:mux_tmp_cam_addr_c3, :sel1]

  instance :ff_addr_c5, DffS126, SIZE: 40
  port :arbdp_addr_c4 => [:ff_addr_c5, :din]
  port :rclk => [:ff_addr_c5, :clk]
  port [:ff_addr_c5, :q] => :ff_addr_c5_q
  port :se => [:ff_addr_c5, :se]
  port :ff_addr_c5_si => [:ff_addr_c5, :si]

  instance :ff_addr_c6, DffS126, SIZE: 40
  port :arbdp_addr_c5 => [:ff_addr_c6, :din]
  port :rclk => [:ff_addr_c6, :clk]
  port [:ff_addr_c6, :q] => :ff_addr_c6_q
  port :se => [:ff_addr_c6, :se]
  port :ff_addr_c6_si => [:ff_addr_c6, :si]

  instance :ff_addr_c7, DffS126, SIZE: 40
  port :arbdp_addr_c6 => [:ff_addr_c7, :din]
  port :rclk => [:ff_addr_c7, :clk]
  port [:ff_addr_c7, :q] => :ff_addr_c7_q
  port :se => [:ff_addr_c7, :se]
  port :ff_addr_c7_si => [:ff_addr_c7, :si]

  instance :ff_addr_c8, DffS126, SIZE: 40
  port :arbdp_addr_c7 => [:ff_addr_c8, :din]
  port :rclk => [:ff_addr_c8, :clk]
  port [:ff_addr_c8, :q] => :ff_addr_c8_q
  port :se => [:ff_addr_c8, :se]
  port :ff_addr_c8_si => [:ff_addr_c8, :si]

  instance :ff_addr_c9, DffS126, SIZE: 40
  port :arbdp_addr_c8 => [:ff_addr_c9, :din]
  port :rclk => [:ff_addr_c9, :clk]
  port [:ff_addr_c9, :q] => :ff_addr_c9_q
  port :se => [:ff_addr_c9, :se]
  port :ff_addr_c9_si => [:ff_addr_c9, :si]

  instance :ff_addr_c10, DffS126, SIZE: 40
  port :arbdp_addr_c9 => [:ff_addr_c10, :din]
  port :rclk => [:ff_addr_c10, :clk]
  port [:ff_addr_c10, :q] => :ff_addr_c10_q
  port :se => [:ff_addr_c10, :se]
  port :ff_addr_c10_si => [:ff_addr_c10, :si]

  instance :ff_addr_c11, DffS126, SIZE: 40
  port :arbdp_addr_c10 => [:ff_addr_c11, :din]
  port :rclk => [:ff_addr_c11, :clk]
  port [:ff_addr_c11, :q] => :ff_addr_c11_q
  port :se => [:ff_addr_c11, :se]
  port :ff_addr_c11_si => [:ff_addr_c11, :si]

  instance :mux_arbdp_csr_addr_c9, Mux2ds127, SIZE: 36
  port [:mux_arbdp_csr_addr_c9, :dout] => :mux_arbdp_csr_addr_c9_dout
  port :mux_arbdp_csr_addr_c9_in0 => [:mux_arbdp_csr_addr_c9, :in0]
  port :mux_arbdp_csr_addr_c9_in1 => [:mux_arbdp_csr_addr_c9, :in1]
  port :mux_arbdp_csr_addr_c9_sel0 => [:mux_arbdp_csr_addr_c9, :sel0]
  port :arbctl_imiss_hit_c10 => [:mux_arbdp_csr_addr_c9, :sel1]

  instance :ckbuf_addr_c12, ClkenBuf
  port [:ckbuf_addr_c12, :clk] => :clk_addr_c12
  port :rclk => [:ckbuf_addr_c12, :rclk]
  port :ckbuf_addr_c12_enb_l => [:ckbuf_addr_c12, :enb_l]
  port :ckbuf_addr_c12_tmb_l => [:ckbuf_addr_c12, :tmb_l]

  instance :ff_arbdp_addr_c12, DffS4, SIZE: 34
  port :ff_arbdp_addr_c12_din => [:ff_arbdp_addr_c12, :din]
  port :clk_addr_c12 => [:ff_arbdp_addr_c12, :clk]
  port [:ff_arbdp_addr_c12, :q] => :ff_arbdp_addr_c12_q
  port :se => [:ff_arbdp_addr_c12, :se]
  port :ff_arbdp_addr_c12_si => [:ff_arbdp_addr_c12, :si]

  behavior do
    err_tag_c4 <= cat(lit(0, width: 2), tagdp_evict_tag_c4)
    cbit_err <= reduce_or(corr_bit)
    arbdp_new_addr5to4_px2 <= mux3_addr_px2[5..4]
    arbdp_cam_addr_px2 <= mux4_addr_px2
    data_ecc_idx_plus1 <= (data_ecc_idx + lit(1, width: 10)).resize(10)
    arbdp_vuad_idx1_px2 <= mux3_addr_px2[17..8]
    arbdp_vuad_idx2_px2 <= vuad_idx2_px2
    arbdp_tag_idx_px2 <= data_idx_px2
    sctag_scdata_set_c2 <= data_bist_idx_c2
    arbdp_addr5to4_c1 <= arbdp_addr_c1[5..4]
    arbdp_addr3to2_c1 <= arbdp_addr_c1[3..2]
    arbdp_ioaddr_c1 <= arbdp_addr_c1[39..32]
    arbdp_word_addr_c1 <= arbdp_addr_c1[1..0]
    arbaddr_addr22_c2 <= arbdp_addr_c2[22]
    arbdp_addr5to4_c2 <= arbdp_addr_c2[5..4]
    arbdp_diag_wr_way_c2 <= arbdp_addr_c2[21..18]
    arbdp_addr_start_c2 <= (arbdp_addr_c2[5..0] == lit(0, width: 6))
    arbdp_addr5to4_c3 <= arbdp_addr_c3[5..4]
    arbaddr_idx_c3 <= arbdp_addr_c3[17..8]
    arbdp_addr11to8_c3 <= arbdp_addr_c3[11..8]
    arbdp_dbg_addr_c3 <= arbdp_addr_c3[5..2]
    arbdp_dir_wr_par_c3 <= (reduce_xor(arbdp_addr_c3[39..10]) ^ csr_wr_dirpinj_en)
    arbdp_word_addr_c6 <= arbdp_addr_c6[34..32]
    arbdp_waddr_c6 <= arbdp_addr_c6[3..2]
    arbdp_rdmatctl_addr_c6 <= arbdp_addr_c6[5..2]
    arbdp_oqdp_l1_index_c7 <= arbdp_addr_c7[11..6]
    arbdp_byte_addr_c6 <= arbdp_addr_c6[1..0]
    arbdp_inst_byte_addr_c7 <= arbdp_addr_c7[2..0]
    arbdp_addr22_c7 <= arbdp_addr_c7[22]
    arbdp_line_addr_c7 <= arbdp_addr_c7[5..4]
    arbaddrdp_addr2_c8 <= arbdp_addr_c8[2]
    arbdp_addr_c1c2comp_c1 <= (arbdp_addr_c1[39..8] == arbdp_addr_c2[39..8])
    arbdp_addr_c1c3comp_c1 <= (arbdp_addr_c1[39..8] == arbdp_addr_c3[39..8])
    idx_c1c2comp_c1 <= (arbdp_addr_c1[17..8] == arbdp_addr_c2[17..8])
    idx_c1c3comp_c1 <= (arbdp_addr_c1[17..8] == arbdp_addr_c3[17..8])
    idx_c1c4comp_c1 <= (arbdp_addr_c1[17..8] == arbdp_addr_c4[17..8])
    idx_c1c5comp_c1 <= (arbdp_addr_c1[17..8] == arbdp_addr_c5[17..8])
    c1_addr_eq_wb_c4 <= (evict_addr_c4 == arbdp_addr_c1[39..8])
    tagdp_evict_tag_c4_buf <= tagdp_evict_tag_c4[27..6]
    ecc_corr_din <= err_tag_c4[29..6]
    ecc_corr_parity <= err_tag_c4[5..1]
    corr_bit <= ecc_corr_corrected_bit
    par_bit_d <= cat(err_tag_c4, lit(0, width: 2))
    ff_tecc_corr_tag_c2_din <= cat(
      ecc_corr_dout[21..0], tecc_corr_tag_c1_5_5, tecc_corr_tag_c1_4_4, tecc_corr_tag_c1_3_3,
      tecc_corr_tag_c1_2_2, tecc_corr_tag_c1_1_1, tecc_corr_tag_c1_0_0
    )
    tecc_corr_tag_c2 <= ff_tecc_corr_tag_c2_q
    ff_tecc_corr_tag_c2_si <= lit(0, width: 28)
    mux2_addr_px2 <= mux_mux2_instr_px2_dout
    mux_mux2_instr_px2_sel1 <= (~mux2_snpsel_px2)
    mux3_addr_px2 <= mux_mux3_instr_px2_dout
    mux_mux3_instr_px2_sel1 <= (~mux3_bufsel_px2)
    mux4_addr_px2 <= mux_mux4_instr_px2_dout
    mux_mux4_instr_px2_sel0 <= (~mux4_c1sel_px2)
    ckbuf_data_ecc_idx_enb_l <= (~data_ecc_idx_en)
    ckbuf_data_ecc_idx_tmb_l <= (~se)
    data_ecc_idx <= ff_data_ecc_idx_q
    ff_data_ecc_idx_si <= lit(0, width: 10)
    bist_vuad_idx <= ff_bist_vuad_idx_px2_q
    ff_bist_vuad_idx_px2_si <= lit(0, width: 10)
    vuad_acc_idx_px2 <= mux_vuad_acc_idx_px2_dout
    mux_vuad_acc_idx_px2_sel0 <= (~sel_vuad_bist_px2)
    vuad_idx2_px2 <= mux_vuad_idx2_px2_dout
    mux_vuad_idx2_px2_in1 <= arbdp_addr_c1[17..8]
    mux_vuad_idx2_px2_sel1 <= (~sel_decc_or_bist_idx)
    ckbuf_idx_hold_enb_l <= (~inc_tag_ecc_cnt_c3_n)
    ckbuf_idx_hold_tmb_l <= (~se)
    ff_idx_hold_c2_din <= arbdp_addr_c2[17..8]
    tag_ecc_idx <= ff_idx_hold_c2_q
    ff_idx_hold_c2_si <= lit(0, width: 10)
    tag_acc_idx_px2 <= mux_tag_idx_px_dout
    mux_tag_idx_px_in2 <= arbdp_addr_c2[17..8]
    mux_idx2_px2 <= mux_mux_idx2_px2_dout
    mux_mux_idx2_px2_in1 <= arbdp_addr_c1[17..8]
    mux_mux_idx2_px2_sel1 <= (~sel_diag_tag_addr_px2)
    data_idx_px2 <= mux_data_idx_px2_dout
    mux_data_idx_px2_in1 <= mux3_addr_px2[17..8]
    mux_data_idx_px2_sel1 <= (~sel_lkup_stalled_tag_px2)
    data_idx_c1 <= ff_scdata_idx_c1_q
    ff_scdata_idx_c1_si <= lit(0, width: 10)
    stall_idx_c1 <= mux_c2stall_dout
    mux_c2stall_sel0 <= (~sel_c2_stall_idx_c1)
    data_bist_idx_c1 <= mux_data_idx_c1_dout
    mux_data_idx_c1_sel0 <= (~bist_data_enable_c1)
    data_bist_idx_c2 <= ff_scdata_idx_c2_q
    ff_scdata_idx_c2_si <= lit(0, width: 10)
    tag_acc_data_px2 <= mux_tag_acc_data_px2_dout
    mux_tag_acc_data_px2_in1 <= cat(tag_diag_wr_data_c2_39_18, tag_diag_wr_data_c2_5_0)
    mux_tag_acc_data_px2_sel0 <= (~inc_tag_ecc_cnt_c3_n)
    mux2_tagdata_px2 <= mux_tag_stalled_data_dout
    mux_tag_stalled_data_in1 <= cat(arbdp_addr_c1[39..18], arbdp_addr_c1[5..0])
    mux_tag_stalled_data_sel1 <= (~diag_or_tecc_write_px2)
    tag_wrdata_px2 <= mux_tag_wrdata_px2_dout
    mux_tag_wrdata_px2_in1 <= cat(evicttag_addr_px2[39..18], evicttag_addr_px2[5..0])
    mux_tag_wrdata_px2_sel0 <= (~sel_way_px2)
    arbdp_tagdata_px2 <= mux_arbdp_tagdata_px2_dout
    mux_arbdp_tagdata_px2_in0 <= arbdp_addr_c1[39..18]
    mux_arbdp_tagdata_px2_in1 <= mux3_addr_px2[39..18]
    mux_arbdp_tagdata_px2_sel1 <= (~sel_lkup_stalled_tag_px2)
    arbdp_addr_c1 <= ff_inst_addr_c1_q
    ff_inst_addr_c1_si <= lit(0, width: 40)
    arbdp_addr_c2 <= ff_addr_c2_q
    ff_addr_c2_si <= lit(0, width: 40)
    arbdp_addr_c3 <= ff_addr_c3_q
    ff_addr_c3_si <= lit(0, width: 40)
    arbdp_addr_c4 <= ff_addr_c4_q
    ff_addr_c4_si <= lit(0, width: 40)
    dir_cam_addr_c3 <= mux_tmp_cam_addr_c3_dout
    mux_tmp_cam_addr_c3_in0 <= arbdp_addr_c3[39..8]
    mux_tmp_cam_addr_c3_in1 <= arbdp_addr_c4[39..8]
    mux_tmp_cam_addr_c3_sel0 <= (~arbctl_imiss_hit_c4)
    arbdp_addr_c5 <= ff_addr_c5_q
    ff_addr_c5_si <= lit(0, width: 40)
    arbdp_addr_c6 <= ff_addr_c6_q
    ff_addr_c6_si <= lit(0, width: 40)
    arbdp_addr_c7 <= ff_addr_c7_q
    ff_addr_c7_si <= lit(0, width: 40)
    arbdp_addr_c8 <= ff_addr_c8_q
    ff_addr_c8_si <= lit(0, width: 40)
    arbdp_addr_c9 <= ff_addr_c9_q
    ff_addr_c9_si <= lit(0, width: 40)
    arbdp_addr_c10 <= ff_addr_c10_q
    ff_addr_c10_si <= lit(0, width: 40)
    arbdp_addr_c11 <= ff_addr_c11_q
    ff_addr_c11_si <= lit(0, width: 40)
    arbdp_csr_addr_c9 <= mux_arbdp_csr_addr_c9_dout
    mux_arbdp_csr_addr_c9_in0 <= arbdp_addr_c9[39..4]
    mux_arbdp_csr_addr_c9_in1 <= arbdp_addr_c10[39..4]
    mux_arbdp_csr_addr_c9_sel0 <= (~arbctl_imiss_hit_c10)
    ckbuf_addr_c12_enb_l <= (~tagctl_rd64_complete_c11)
    ckbuf_addr_c12_tmb_l <= (~se)
    ff_arbdp_addr_c12_din <= arbdp_addr_c11[39..6]
    rdmard_addr_c12 <= ff_arbdp_addr_c12_q
    ff_arbdp_addr_c12_si <= lit(0, width: 34)
    tecc_corr_tag_c1_0_0 <= ((par_err_tag_c4 & (~cbit_err)) ^ err_tag_c4[0])
    tecc_corr_tag_c1_1_1 <= (err_tag_c4[1] ^ (corr_bit == lit(1, width: 5)))
    tecc_corr_tag_c1_2_2 <= (err_tag_c4[2] ^ (corr_bit == lit(2, width: 5)))
    tecc_corr_tag_c1_3_3 <= (err_tag_c4[3] ^ (corr_bit == lit(4, width: 5)))
    tecc_corr_tag_c1_4_4 <= (err_tag_c4[4] ^ (corr_bit == lit(8, width: 5)))
    tecc_corr_tag_c1_5_5 <= (err_tag_c4[5] ^ (corr_bit == lit(16, width: 5)))
    tecc_corr_tag_c1 <= cat(
      ecc_corr_dout, tecc_corr_tag_c1_5_5, tecc_corr_tag_c1_4_4, tecc_corr_tag_c1_3_3,
      tecc_corr_tag_c1_2_2, tecc_corr_tag_c1_1_1, tecc_corr_tag_c1_0_0
    )
    tag_diag_wr_data_c2_5_0 <= arbdata_wr_data_c2[5..0]
    tag_diag_wr_data_c2_39_18 <= arbdata_wr_data_c2[27..6]
    tag_diag_wr_data_c2 <= cat(tag_diag_wr_data_c2_39_18, lit(0, width: 12), tag_diag_wr_data_c2_5_0)
    evict_addr_c4_9_0 <= arbdp_addr_c4[17..8]
    evict_addr_c4_31_10 <= tagdp_evict_tag_c4[27..6]
    evict_addr_c4 <= cat(evict_addr_c4_31_10, evict_addr_c4_9_0)
    so <= lit(0, width: 1)
  end
end
