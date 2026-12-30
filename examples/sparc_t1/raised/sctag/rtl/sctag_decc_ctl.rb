# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_decc_ctl.v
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

# design/sys/iop/sctag/rtl/sctag_decc_ctl.v:21 (fixed configuration)
class SctagDeccCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_decc_ctl"
  end

  output :decc_bscd_corr_err_c8
  output :decc_bscd_uncorr_err_c8
  output :decc_spcd_corr_err_c8
  output :decc_spcd_uncorr_err_c8
  output :decc_scrd_corr_err_c8
  output :decc_scrd_uncorr_err_c8
  output :decc_spcfb_corr_err_c8
  output :decc_spcfb_uncorr_err_c8
  output :decc_uncorr_err_c8
  output :sel_higher_word_c7
  output :sel_higher_dword_c7
  output :dword_sel_c7
  output :retdp_err_c8, width: 3
  output :so
  input :tagctl_decc_addr3_c7
  input :arbctl_inst_l2data_vld_c6
  input :data_ecc_active_c3
  input :bist_data_enable_c1
  input :bist_data_waddr_c1, width: 2
  input :arbdp_addr22_c7
  input :arbdp_waddr_c6, width: 2
  input :error_ceen
  input :error_nceen
  input :tagctl_spc_rd_vld_c7
  input :tagctl_bsc_rd_vld_c7
  input :tagctl_scrub_rd_vld_c7
  input :fbctl_spc_corr_err_c7
  input :fbctl_spc_uncorr_err_c7
  input :fbctl_spc_rd_vld_c7
  input :rclk
  input :si
  input :se
  input :check0_c7, width: 6
  input :check1_c7, width: 6
  input :check2_c7, width: 6
  input :check3_c7, width: 6
  input :parity0_c7
  input :parity1_c7
  input :parity2_c7
  input :parity3_c7

  wire :corr_err_c7, width: 4
  wire :uncorr_err_c7, width: 4
  wire :data_corr_err_c7
  wire :data_uncorr_err_c7
  wire :bist_data_waddr_c2, width: 2
  wire :bist_data_waddr_c3, width: 2
  wire :bist_data_waddr_c4, width: 2
  wire :bist_data_waddr_c5, width: 2
  wire :bist_data_waddr_c6, width: 2
  wire :bist_data_enable_c2
  wire :bist_data_enable_c3
  wire :bist_data_enable_c4
  wire :bist_data_enable_c5
  wire :bist_data_enable_c6
  wire :scr_data_corr_err_c7
  wire :scr_data_uncorr_err_c7
  wire :retdp_err_c7, width: 3
  wire :error_ceen_d1
  wire :error_nceen_d1
  wire :waddr_c7, width: 2
  wire :diag_addr_c7, width: 2
  wire :sel_higher_word_c6
  wire :sel_higher_dword_c6
  wire :sel_bist_c6
  wire :sel_diag_c7
  wire :sel_def_c6
  wire :data_corr_err_c8
  wire :fbctl_spc_rd_vld_c8
  wire :fbctl_spc_corr_err_c8
  wire :spc_rd_vld_c8
  wire :bsc_rd_vld_c8
  wire :fbctl_spc_uncorr_err_c8
  wire :data_ecc_active_c4
  wire :data_ecc_active_c5
  wire :data_ecc_active_c6
  wire :data_ecc_active_c7
  wire :diag_data_vld_c7
  wire :ff_bist_en_c2_si
  wire :ff_bist_en_c3_si
  wire :ff_bist_en_c4_si
  wire :ff_bist_en_c5_si
  wire :ff_bist_en_c6_si
  wire :ff_bist_waddr_c2_q, width: 2
  wire :ff_bist_waddr_c2_si, width: 2
  wire :ff_bist_waddr_c3_q, width: 2
  wire :ff_bist_waddr_c3_si, width: 2
  wire :ff_bist_waddr_c4_q, width: 2
  wire :ff_bist_waddr_c4_si, width: 2
  wire :ff_bist_waddr_c5_q, width: 2
  wire :ff_bist_waddr_c5_si, width: 2
  wire :ff_bist_waddr_c6_q, width: 2
  wire :ff_bist_waddr_c6_si, width: 2
  wire :ff_decc_uncorr_err_c8_si
  wire :ff_data_corr_err_c8_si
  wire :ff_spc_rd_vld_c8_si
  wire :ff_decc_scrd_corr_err_c8_si
  wire :ff_decc_scrd_uncorr_err_c8_si
  wire :ff_fbctl_spc_rd_vld_c8_si
  wire :ff_fbctl_spc_corr_err_c8_si
  wire :ff_fbctl_spc_uncorr_err_c8_si
  wire :ff_bsc_rd_vld_c8_si
  wire :ff_error_ceen_d1_si
  wire :ff_error_nceen_d1_si
  wire :ff_retdp_err_c8_q, width: 3
  wire :ff_retdp_err_c8_si, width: 3
  wire :ff_waddr_c7_q, width: 2
  wire :ff_waddr_c7_si, width: 2
  wire :ff_decc_active_c4_si
  wire :ff_decc_active_c5_si
  wire :ff_decc_active_c6_si
  wire :ff_decc_active_c7_si
  wire :ff_diag_data_vld_c7_si
  wire :ff_sel_higher_word_c7_si
  wire :ff_sel_higher_dword_c7_si
  wire :uncorr_err_c7_0_0
  wire :uncorr_err_c7_1_1
  wire :uncorr_err_c7_2_2
  wire :uncorr_err_c7_3_3
  wire :retdp_err_c7_0_0
  wire :retdp_err_c7_1_1

  instance :ff_bist_en_c2, DffS0, SIZE: 1
  port :bist_data_enable_c1 => [:ff_bist_en_c2, :din]
  port :rclk => [:ff_bist_en_c2, :clk]
  port [:ff_bist_en_c2, :q] => :bist_data_enable_c2
  port :se => [:ff_bist_en_c2, :se]
  port :ff_bist_en_c2_si => [:ff_bist_en_c2, :si]

  instance :ff_bist_en_c3, DffS0, SIZE: 1
  port :bist_data_enable_c2 => [:ff_bist_en_c3, :din]
  port :rclk => [:ff_bist_en_c3, :clk]
  port [:ff_bist_en_c3, :q] => :bist_data_enable_c3
  port :se => [:ff_bist_en_c3, :se]
  port :ff_bist_en_c3_si => [:ff_bist_en_c3, :si]

  instance :ff_bist_en_c4, DffS0, SIZE: 1
  port :bist_data_enable_c3 => [:ff_bist_en_c4, :din]
  port :rclk => [:ff_bist_en_c4, :clk]
  port [:ff_bist_en_c4, :q] => :bist_data_enable_c4
  port :se => [:ff_bist_en_c4, :se]
  port :ff_bist_en_c4_si => [:ff_bist_en_c4, :si]

  instance :ff_bist_en_c5, DffS0, SIZE: 1
  port :bist_data_enable_c4 => [:ff_bist_en_c5, :din]
  port :rclk => [:ff_bist_en_c5, :clk]
  port [:ff_bist_en_c5, :q] => :bist_data_enable_c5
  port :se => [:ff_bist_en_c5, :se]
  port :ff_bist_en_c5_si => [:ff_bist_en_c5, :si]

  instance :ff_bist_en_c6, DffS0, SIZE: 1
  port :bist_data_enable_c5 => [:ff_bist_en_c6, :din]
  port :rclk => [:ff_bist_en_c6, :clk]
  port [:ff_bist_en_c6, :q] => :bist_data_enable_c6
  port :se => [:ff_bist_en_c6, :se]
  port :ff_bist_en_c6_si => [:ff_bist_en_c6, :si]

  instance :ff_bist_waddr_c2, DffS76, SIZE: 2
  port :bist_data_waddr_c1 => [:ff_bist_waddr_c2, :din]
  port :rclk => [:ff_bist_waddr_c2, :clk]
  port [:ff_bist_waddr_c2, :q] => :ff_bist_waddr_c2_q
  port :se => [:ff_bist_waddr_c2, :se]
  port :ff_bist_waddr_c2_si => [:ff_bist_waddr_c2, :si]

  instance :ff_bist_waddr_c3, DffS76, SIZE: 2
  port :bist_data_waddr_c2 => [:ff_bist_waddr_c3, :din]
  port :rclk => [:ff_bist_waddr_c3, :clk]
  port [:ff_bist_waddr_c3, :q] => :ff_bist_waddr_c3_q
  port :se => [:ff_bist_waddr_c3, :se]
  port :ff_bist_waddr_c3_si => [:ff_bist_waddr_c3, :si]

  instance :ff_bist_waddr_c4, DffS76, SIZE: 2
  port :bist_data_waddr_c3 => [:ff_bist_waddr_c4, :din]
  port :rclk => [:ff_bist_waddr_c4, :clk]
  port [:ff_bist_waddr_c4, :q] => :ff_bist_waddr_c4_q
  port :se => [:ff_bist_waddr_c4, :se]
  port :ff_bist_waddr_c4_si => [:ff_bist_waddr_c4, :si]

  instance :ff_bist_waddr_c5, DffS76, SIZE: 2
  port :bist_data_waddr_c4 => [:ff_bist_waddr_c5, :din]
  port :rclk => [:ff_bist_waddr_c5, :clk]
  port [:ff_bist_waddr_c5, :q] => :ff_bist_waddr_c5_q
  port :se => [:ff_bist_waddr_c5, :se]
  port :ff_bist_waddr_c5_si => [:ff_bist_waddr_c5, :si]

  instance :ff_bist_waddr_c6, DffS76, SIZE: 2
  port :bist_data_waddr_c5 => [:ff_bist_waddr_c6, :din]
  port :rclk => [:ff_bist_waddr_c6, :clk]
  port [:ff_bist_waddr_c6, :q] => :ff_bist_waddr_c6_q
  port :se => [:ff_bist_waddr_c6, :se]
  port :ff_bist_waddr_c6_si => [:ff_bist_waddr_c6, :si]

  instance :ff_decc_uncorr_err_c8, DffS0, SIZE: 1
  port :data_uncorr_err_c7 => [:ff_decc_uncorr_err_c8, :din]
  port :rclk => [:ff_decc_uncorr_err_c8, :clk]
  port [:ff_decc_uncorr_err_c8, :q] => :decc_uncorr_err_c8
  port :se => [:ff_decc_uncorr_err_c8, :se]
  port :ff_decc_uncorr_err_c8_si => [:ff_decc_uncorr_err_c8, :si]

  instance :ff_data_corr_err_c8, DffS0, SIZE: 1
  port :data_corr_err_c7 => [:ff_data_corr_err_c8, :din]
  port :rclk => [:ff_data_corr_err_c8, :clk]
  port [:ff_data_corr_err_c8, :q] => :data_corr_err_c8
  port :se => [:ff_data_corr_err_c8, :se]
  port :ff_data_corr_err_c8_si => [:ff_data_corr_err_c8, :si]

  instance :ff_spc_rd_vld_c8, DffS0, SIZE: 1
  port :tagctl_spc_rd_vld_c7 => [:ff_spc_rd_vld_c8, :din]
  port :rclk => [:ff_spc_rd_vld_c8, :clk]
  port [:ff_spc_rd_vld_c8, :q] => :spc_rd_vld_c8
  port :se => [:ff_spc_rd_vld_c8, :se]
  port :ff_spc_rd_vld_c8_si => [:ff_spc_rd_vld_c8, :si]

  instance :ff_decc_scrd_corr_err_c8, DffS0, SIZE: 1
  port :scr_data_corr_err_c7 => [:ff_decc_scrd_corr_err_c8, :din]
  port :rclk => [:ff_decc_scrd_corr_err_c8, :clk]
  port [:ff_decc_scrd_corr_err_c8, :q] => :decc_scrd_corr_err_c8
  port :se => [:ff_decc_scrd_corr_err_c8, :se]
  port :ff_decc_scrd_corr_err_c8_si => [:ff_decc_scrd_corr_err_c8, :si]

  instance :ff_decc_scrd_uncorr_err_c8, DffS0, SIZE: 1
  port :scr_data_uncorr_err_c7 => [:ff_decc_scrd_uncorr_err_c8, :din]
  port :rclk => [:ff_decc_scrd_uncorr_err_c8, :clk]
  port [:ff_decc_scrd_uncorr_err_c8, :q] => :decc_scrd_uncorr_err_c8
  port :se => [:ff_decc_scrd_uncorr_err_c8, :se]
  port :ff_decc_scrd_uncorr_err_c8_si => [:ff_decc_scrd_uncorr_err_c8, :si]

  instance :ff_fbctl_spc_rd_vld_c8, DffS0, SIZE: 1
  port :fbctl_spc_rd_vld_c7 => [:ff_fbctl_spc_rd_vld_c8, :din]
  port :rclk => [:ff_fbctl_spc_rd_vld_c8, :clk]
  port [:ff_fbctl_spc_rd_vld_c8, :q] => :fbctl_spc_rd_vld_c8
  port :se => [:ff_fbctl_spc_rd_vld_c8, :se]
  port :ff_fbctl_spc_rd_vld_c8_si => [:ff_fbctl_spc_rd_vld_c8, :si]

  instance :ff_fbctl_spc_corr_err_c8, DffS0, SIZE: 1
  port :fbctl_spc_corr_err_c7 => [:ff_fbctl_spc_corr_err_c8, :din]
  port :rclk => [:ff_fbctl_spc_corr_err_c8, :clk]
  port [:ff_fbctl_spc_corr_err_c8, :q] => :fbctl_spc_corr_err_c8
  port :se => [:ff_fbctl_spc_corr_err_c8, :se]
  port :ff_fbctl_spc_corr_err_c8_si => [:ff_fbctl_spc_corr_err_c8, :si]

  instance :ff_fbctl_spc_uncorr_err_c8, DffS0, SIZE: 1
  port :fbctl_spc_uncorr_err_c7 => [:ff_fbctl_spc_uncorr_err_c8, :din]
  port :rclk => [:ff_fbctl_spc_uncorr_err_c8, :clk]
  port [:ff_fbctl_spc_uncorr_err_c8, :q] => :fbctl_spc_uncorr_err_c8
  port :se => [:ff_fbctl_spc_uncorr_err_c8, :se]
  port :ff_fbctl_spc_uncorr_err_c8_si => [:ff_fbctl_spc_uncorr_err_c8, :si]

  instance :ff_bsc_rd_vld_c8, DffS0, SIZE: 1
  port :tagctl_bsc_rd_vld_c7 => [:ff_bsc_rd_vld_c8, :din]
  port :rclk => [:ff_bsc_rd_vld_c8, :clk]
  port [:ff_bsc_rd_vld_c8, :q] => :bsc_rd_vld_c8
  port :se => [:ff_bsc_rd_vld_c8, :se]
  port :ff_bsc_rd_vld_c8_si => [:ff_bsc_rd_vld_c8, :si]

  instance :ff_error_ceen_d1, DffS0, SIZE: 1
  port :error_ceen => [:ff_error_ceen_d1, :din]
  port :rclk => [:ff_error_ceen_d1, :clk]
  port [:ff_error_ceen_d1, :q] => :error_ceen_d1
  port :se => [:ff_error_ceen_d1, :se]
  port :ff_error_ceen_d1_si => [:ff_error_ceen_d1, :si]

  instance :ff_error_nceen_d1, DffS0, SIZE: 1
  port :error_nceen => [:ff_error_nceen_d1, :din]
  port :rclk => [:ff_error_nceen_d1, :clk]
  port [:ff_error_nceen_d1, :q] => :error_nceen_d1
  port :se => [:ff_error_nceen_d1, :se]
  port :ff_error_nceen_d1_si => [:ff_error_nceen_d1, :si]

  instance :ff_retdp_err_c8, DffS67, SIZE: 3
  port :retdp_err_c7 => [:ff_retdp_err_c8, :din]
  port :rclk => [:ff_retdp_err_c8, :clk]
  port [:ff_retdp_err_c8, :q] => :ff_retdp_err_c8_q
  port :se => [:ff_retdp_err_c8, :se]
  port :ff_retdp_err_c8_si => [:ff_retdp_err_c8, :si]

  instance :ff_waddr_c7, DffS76, SIZE: 2
  port :arbdp_waddr_c6 => [:ff_waddr_c7, :din]
  port :rclk => [:ff_waddr_c7, :clk]
  port [:ff_waddr_c7, :q] => :ff_waddr_c7_q
  port :se => [:ff_waddr_c7, :se]
  port :ff_waddr_c7_si => [:ff_waddr_c7, :si]

  instance :ff_decc_active_c4, DffS0, SIZE: 1
  port :data_ecc_active_c3 => [:ff_decc_active_c4, :din]
  port :rclk => [:ff_decc_active_c4, :clk]
  port [:ff_decc_active_c4, :q] => :data_ecc_active_c4
  port :se => [:ff_decc_active_c4, :se]
  port :ff_decc_active_c4_si => [:ff_decc_active_c4, :si]

  instance :ff_decc_active_c5, DffS0, SIZE: 1
  port :data_ecc_active_c4 => [:ff_decc_active_c5, :din]
  port :rclk => [:ff_decc_active_c5, :clk]
  port [:ff_decc_active_c5, :q] => :data_ecc_active_c5
  port :se => [:ff_decc_active_c5, :se]
  port :ff_decc_active_c5_si => [:ff_decc_active_c5, :si]

  instance :ff_decc_active_c6, DffS0, SIZE: 1
  port :data_ecc_active_c5 => [:ff_decc_active_c6, :din]
  port :rclk => [:ff_decc_active_c6, :clk]
  port [:ff_decc_active_c6, :q] => :data_ecc_active_c6
  port :se => [:ff_decc_active_c6, :se]
  port :ff_decc_active_c6_si => [:ff_decc_active_c6, :si]

  instance :ff_decc_active_c7, DffS0, SIZE: 1
  port :data_ecc_active_c6 => [:ff_decc_active_c7, :din]
  port :rclk => [:ff_decc_active_c7, :clk]
  port [:ff_decc_active_c7, :q] => :data_ecc_active_c7
  port :se => [:ff_decc_active_c7, :se]
  port :ff_decc_active_c7_si => [:ff_decc_active_c7, :si]

  instance :ff_diag_data_vld_c7, DffS0, SIZE: 1
  port :arbctl_inst_l2data_vld_c6 => [:ff_diag_data_vld_c7, :din]
  port :rclk => [:ff_diag_data_vld_c7, :clk]
  port [:ff_diag_data_vld_c7, :q] => :diag_data_vld_c7
  port :se => [:ff_diag_data_vld_c7, :se]
  port :ff_diag_data_vld_c7_si => [:ff_diag_data_vld_c7, :si]

  instance :ff_sel_higher_word_c7, DffS0, SIZE: 1
  port :sel_higher_word_c6 => [:ff_sel_higher_word_c7, :din]
  port :rclk => [:ff_sel_higher_word_c7, :clk]
  port [:ff_sel_higher_word_c7, :q] => :sel_higher_word_c7
  port :se => [:ff_sel_higher_word_c7, :se]
  port :ff_sel_higher_word_c7_si => [:ff_sel_higher_word_c7, :si]

  instance :ff_sel_higher_dword_c7, DffS0, SIZE: 1
  port :sel_higher_dword_c6 => [:ff_sel_higher_dword_c7, :din]
  port :rclk => [:ff_sel_higher_dword_c7, :clk]
  port [:ff_sel_higher_dword_c7, :q] => :sel_higher_dword_c7
  port :se => [:ff_sel_higher_dword_c7, :se]
  port :ff_sel_higher_dword_c7_si => [:ff_sel_higher_dword_c7, :si]

  behavior do
    data_corr_err_c7 <= reduce_or(corr_err_c7)
    data_uncorr_err_c7 <= reduce_or(uncorr_err_c7)
    decc_spcd_corr_err_c8 <= (data_corr_err_c8 & spc_rd_vld_c8)
    decc_spcd_uncorr_err_c8 <= (decc_uncorr_err_c8 & spc_rd_vld_c8)
    _scr_data_corr_err_c7_1 = (((parity3_c7 | parity2_c7) & (~tagctl_decc_addr3_c7)) | ((parity1_c7 | parity0_c7) & tagctl_decc_addr3_c7))
    scr_data_corr_err_c7 <= (_scr_data_corr_err_c7_1 & tagctl_scrub_rd_vld_c7)
    _scr_data_uncorr_err_c7_2 = (((uncorr_err_c7_3_3 | uncorr_err_c7_2_2) & (~tagctl_decc_addr3_c7)) | ((uncorr_err_c7_1_1 | uncorr_err_c7_0_0) & tagctl_decc_addr3_c7))
    scr_data_uncorr_err_c7 <= (_scr_data_uncorr_err_c7_2 & tagctl_scrub_rd_vld_c7)
    decc_spcfb_corr_err_c8 <= ((data_corr_err_c8 & fbctl_spc_rd_vld_c8) | fbctl_spc_corr_err_c8)
    decc_spcfb_uncorr_err_c8 <= ((decc_uncorr_err_c8 & fbctl_spc_rd_vld_c8) | fbctl_spc_uncorr_err_c8)
    decc_bscd_corr_err_c8 <= (data_corr_err_c8 & bsc_rd_vld_c8)
    decc_bscd_uncorr_err_c8 <= (decc_uncorr_err_c8 & bsc_rd_vld_c8)
    diag_addr_c7 <= cat(waddr_c7[1], arbdp_addr22_c7)
    dword_sel_c7 <= ((diag_addr_c7[1] & (~data_ecc_active_c7)) | tagctl_decc_addr3_c7)
    sel_bist_c6 <= bist_data_enable_c6
    sel_diag_c7 <= (diag_data_vld_c7 & (~bist_data_enable_c6))
    sel_def_c6 <= ((~diag_data_vld_c7) & (~bist_data_enable_c6))
    sel_higher_word_c6 <= (((diag_addr_c7[0] & sel_diag_c7) | (bist_data_waddr_c6[0] & sel_bist_c6)) | (arbdp_waddr_c6[0] & sel_def_c6))
    sel_higher_dword_c6 <= (((diag_addr_c7[1] & sel_diag_c7) | (bist_data_waddr_c6[1] & sel_bist_c6)) | (arbdp_waddr_c6[1] & sel_def_c6))
    ff_bist_en_c2_si <= lit(0, width: 1)
    ff_bist_en_c3_si <= lit(0, width: 1)
    ff_bist_en_c4_si <= lit(0, width: 1)
    ff_bist_en_c5_si <= lit(0, width: 1)
    ff_bist_en_c6_si <= lit(0, width: 1)
    bist_data_waddr_c2 <= ff_bist_waddr_c2_q
    ff_bist_waddr_c2_si <= lit(0, width: 2)
    bist_data_waddr_c3 <= ff_bist_waddr_c3_q
    ff_bist_waddr_c3_si <= lit(0, width: 2)
    bist_data_waddr_c4 <= ff_bist_waddr_c4_q
    ff_bist_waddr_c4_si <= lit(0, width: 2)
    bist_data_waddr_c5 <= ff_bist_waddr_c5_q
    ff_bist_waddr_c5_si <= lit(0, width: 2)
    bist_data_waddr_c6 <= ff_bist_waddr_c6_q
    ff_bist_waddr_c6_si <= lit(0, width: 2)
    ff_decc_uncorr_err_c8_si <= lit(0, width: 1)
    ff_data_corr_err_c8_si <= lit(0, width: 1)
    ff_spc_rd_vld_c8_si <= lit(0, width: 1)
    ff_decc_scrd_corr_err_c8_si <= lit(0, width: 1)
    ff_decc_scrd_uncorr_err_c8_si <= lit(0, width: 1)
    ff_fbctl_spc_rd_vld_c8_si <= lit(0, width: 1)
    ff_fbctl_spc_corr_err_c8_si <= lit(0, width: 1)
    ff_fbctl_spc_uncorr_err_c8_si <= lit(0, width: 1)
    ff_bsc_rd_vld_c8_si <= lit(0, width: 1)
    ff_error_ceen_d1_si <= lit(0, width: 1)
    ff_error_nceen_d1_si <= lit(0, width: 1)
    retdp_err_c8 <= ff_retdp_err_c8_q
    ff_retdp_err_c8_si <= lit(0, width: 3)
    waddr_c7 <= ff_waddr_c7_q
    ff_waddr_c7_si <= lit(0, width: 2)
    ff_decc_active_c4_si <= lit(0, width: 1)
    ff_decc_active_c5_si <= lit(0, width: 1)
    ff_decc_active_c6_si <= lit(0, width: 1)
    ff_decc_active_c7_si <= lit(0, width: 1)
    ff_diag_data_vld_c7_si <= lit(0, width: 1)
    ff_sel_higher_word_c7_si <= lit(0, width: 1)
    ff_sel_higher_dword_c7_si <= lit(0, width: 1)
    corr_err_c7 <= cat(parity3_c7, parity2_c7, parity1_c7, parity0_c7)
    uncorr_err_c7_0_0 <= (reduce_or(check0_c7) & (~parity0_c7))
    uncorr_err_c7_1_1 <= (reduce_or(check1_c7) & (~parity1_c7))
    uncorr_err_c7_2_2 <= (reduce_or(check2_c7) & (~parity2_c7))
    uncorr_err_c7_3_3 <= (reduce_or(check3_c7) & (~parity3_c7))
    uncorr_err_c7 <= cat(uncorr_err_c7_3_3, uncorr_err_c7_2_2, uncorr_err_c7_1_1, uncorr_err_c7_0_0)
    retdp_err_c7_0_0 <= ((data_corr_err_c7 | fbctl_spc_corr_err_c7) & (((tagctl_spc_rd_vld_c7 | fbctl_spc_rd_vld_c7) | fbctl_spc_corr_err_c7) & error_ceen_d1))
    retdp_err_c7_1_1 <= ((data_uncorr_err_c7 | fbctl_spc_uncorr_err_c7) & (((tagctl_spc_rd_vld_c7 | fbctl_spc_rd_vld_c7) | fbctl_spc_uncorr_err_c7) & error_nceen_d1))
    retdp_err_c7 <= cat(lit(0, width: 1), retdp_err_c7_1_1, retdp_err_c7_0_0)
    so <= lit(0, width: 1)
  end
end
