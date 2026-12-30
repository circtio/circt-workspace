# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_csr_ctl.v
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

# design/sys/iop/sctag/rtl/sctag_csr_ctl.v:43 (fixed configuration)
class SctagCsrCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_csr_ctl"
  end

  output :fbctl_decc_scrd_corr_err_c8
  output :fbctl_decc_scrd_uncorr_err_c8
  output :mbctl_decc_spcfb_corr_err_c8
  output :mbctl_decc_spcd_corr_err_c8
  output :fbctl_decc_bscd_corr_err_c8
  output :fbctl_decc_bscd_uncorr_err_c8
  output :arbctl_data_ecc_active_c3
  output :decc_data_ecc_active_c3
  output :tagdp_l2_dir_map_on
  output :mbctl_l2_dir_map_on
  output :fbctl_l2_dir_map_on
  output :arbctl_dbginit_l
  output :mbctl_dbginit_l
  output :fbctl_dbginit_l
  output :tagctl_dbginit_l
  output :tagdp_ctl_dbginit_l
  output :csr_dbginit_l
  output :wbctl_dbginit_l
  output :so
  output :csr_ctl_wr_en_c8
  output :csr_erren_wr_en_c8
  output :csr_errstate_wr_en_c8
  output :csr_errinj_wr_en_c8
  output :err_state_in_rw
  output :err_state_in_mec
  output :err_state_in_meu
  output :err_state_in, width: 19
  output :csr_synd_wr_en
  output :mux1_synd_sel, width: 2
  output :mux2_synd_sel, width: 2
  output :wr_enable_tid_c9
  output :csr_tid_wr_en
  output :csr_async_wr_en
  output :set_async_c9
  output :error_rw_en
  output :diag_wr_en
  output :mux1_addr_sel, width: 4
  output :mux2_addr_sel, width: 3
  output :csr_addr_wr_en
  output :csr_rd_mux1_sel_c7, width: 4
  output :csr_rd_mux2_sel_c7
  output :csr_rd_mux3_sel_c7, width: 2
  output :sctag_por_req
  output :csr_bist_wr_en_c8
  input :arbctl_csr_wr_en_c7
  input :arbdp_word_addr_c6, width: 3
  input :rclk
  input :si
  input :se
  input :rst_tri_en
  input :vuad_error_c8
  input :dir_error_c8
  input :decc_spcd_corr_err_c8
  input :decc_spcd_uncorr_err_c8
  input :decc_scrd_corr_err_c8
  input :decc_scrd_uncorr_err_c8
  input :decc_spcfb_corr_err_c8
  input :decc_spcfb_uncorr_err_c8
  input :decc_bscd_corr_err_c8
  input :decc_bscd_uncorr_err_c8
  input :tag_error_c8
  input :data_ecc_active_c3
  input :l2_dir_map_on
  input :dbginit_l
  input :dram_scb_secc_err_d1
  input :dram_scb_mecc_err_d1
  input :fbctl_uncorr_err_c8
  input :fbctl_corr_err_c8
  input :fbctl_bsc_corr_err_c12
  input :fbctl_ld64_fb_hit_c12
  input :ev_uerr_r6
  input :ev_cerr_r6
  input :rdmard_uerr_c12
  input :rdmard_cerr_c12
  input :error_status_vec
  input :error_status_veu
  input :store_err_c8
  input :arbdp_async_bit_c8
  input :str_ld_hit_c7

  wire :control_reg_write_en
  wire :control_reg_write_en_d1
  wire :erren_reg_write_en
  wire :erren_reg_write_en_d1
  wire :errst_reg_write_en
  wire :errst_reg_write_en_d1
  wire :erraddr_reg_write_en
  wire :erraddr_reg_write_en_d1
  wire :errinj_reg_write_en
  wire :errinj_reg_write_en_d1
  wire :word_addr_c7, width: 3
  wire :mux1_sel_c6, width: 3
  wire :mux1_sel_c7, width: 3
  wire :err_status_in, width: 64
  wire :err_state_new_c9, width: 64
  wire :err_state_new_c8, width: 64
  wire :new_uerr_vec_c9, width: 8
  wire :wr_uerr_vec_c9, width: 8
  wire :new_cerr_vec_c9, width: 7
  wire :wr_cerr_vec_c9, width: 7
  wire :rdma_pst_err_c9
  wire :store_error_c9
  wire :rdmard_uerr_c13
  wire :rdmard_cerr_c13
  wire :str_ld_hit_c8
  wire :str_ld_hit_c9
  wire :err_sel
  wire :new_err_sel
  wire :rdmard_addr_sel_c13
  wire :bsc_corr_err_c13
  wire :en_por_c7
  wire :en_por_c7_d1
  wire :bist_reg_write_en
  wire :bist_reg_write_en_d1
  wire :mux1_addr_sel_tmp, width: 4
  wire :mux2_addr_sel_tmp, width: 3
  wire :pipe_addr_sel
  wire :bscd_uncorr_err_c9
  wire :bscd_corr_err_c9
  wire :csr_erraddr_wr_en_c8
  wire :async_bit_c9
  wire :wr_enable_async_c9
  wire :error_spc
  wire :error_bsc
  wire :ff_word_addr_c7_q, width: 3
  wire :ff_word_addr_c7_si, width: 3
  wire :ff_bist_reg_write_en_d1_si
  wire :ff_control_reg_write_en_d1_si
  wire :ff_erren_reg_write_en_d1_si
  wire :ff_errst_reg_write_en_d1_si
  wire :ff_erraddr_reg_write_en_d1_si
  wire :ff_errinj_reg_write_en_d1_si
  wire :ff_mux1_sel_c7_q, width: 3
  wire :ff_mux1_sel_c7_si, width: 3
  wire :ff_err_state_new_c9_lvu_din
  wire :ff_err_state_new_c9_lvu_q
  wire :ff_err_state_new_c9_lvu_si
  wire :ff_err_state_new_c9_lru_din
  wire :ff_err_state_new_c9_lru_q
  wire :ff_err_state_new_c9_lru_si
  wire :ff_err_state_new_c9_ldsu_din
  wire :ff_err_state_new_c9_ldsu_q
  wire :ff_err_state_new_c9_ldsu_si
  wire :ff_err_state_new_c9_ldau_din
  wire :ff_err_state_new_c9_ldau_q
  wire :ff_err_state_new_c9_ldau_si
  wire :ff_err_state_new_c9_ldwu_din
  wire :ff_err_state_new_c9_ldwu_q
  wire :ff_err_state_new_c9_ldwu_si
  wire :ff_err_state_new_c9_ldru_din
  wire :ff_err_state_new_c9_ldru_q
  wire :ff_err_state_new_c9_ldru_si
  wire :ff_err_state_new_c9_dru_din
  wire :ff_err_state_new_c9_dru_q
  wire :ff_err_state_new_c9_dru_si
  wire :ff_err_state_new_c9_dau_din
  wire :ff_err_state_new_c9_dau_q
  wire :ff_err_state_new_c9_dau_si
  wire :ff_err_state_new_c9_dsu_din
  wire :ff_err_state_new_c9_dsu_q
  wire :ff_err_state_new_c9_dsu_si
  wire :ff_err_state_new_c9_ltc_din
  wire :ff_err_state_new_c9_ltc_q
  wire :ff_err_state_new_c9_ltc_si
  wire :ff_err_state_new_c9_ldsc_din
  wire :ff_err_state_new_c9_ldsc_q
  wire :ff_err_state_new_c9_ldsc_si
  wire :ff_err_state_new_c9_ldac_din
  wire :ff_err_state_new_c9_ldac_q
  wire :ff_err_state_new_c9_ldac_si
  wire :ff_err_state_new_c9_ldwc_din
  wire :ff_err_state_new_c9_ldwc_q
  wire :ff_err_state_new_c9_ldwc_si
  wire :ff_err_state_new_c9_ldrc_din
  wire :ff_err_state_new_c9_ldrc_q
  wire :ff_err_state_new_c9_ldrc_si
  wire :ff_err_state_new_c9_drc_din
  wire :ff_err_state_new_c9_drc_q
  wire :ff_err_state_new_c9_drc_si
  wire :ff_err_state_new_c9_dac_din
  wire :ff_err_state_new_c9_dac_q
  wire :ff_err_state_new_c9_dac_si
  wire :ff_err_state_new_c9_dsc_din
  wire :ff_err_state_new_c9_dsc_q
  wire :ff_err_state_new_c9_dsc_si
  wire :ff_store_error_c9_si
  wire :ff_rdmard_uerr_c13_se
  wire :ff_rdmard_uerr_c13_si
  wire :ff_rdmard_cerr_c13_se
  wire :ff_rdmard_cerr_c13_si
  wire :ff_str_ld_hit_c8_se
  wire :ff_str_ld_hit_c8_si
  wire :ff_str_ld_hit_c9_se
  wire :ff_str_ld_hit_c9_si
  wire :ff_async_bit_c9_si
  wire :ff_bscd_uncorr_err_c9_si
  wire :ff_bscd_corr_err_c9_si
  wire :ff_bsc_corr_err_c13_se
  wire :ff_bsc_corr_err_c13_si
  wire :ff_en_por_c7_d1_se
  wire :ff_en_por_c7_d1_si
  wire :mux1_sel_c6_0_0
  wire :mux1_sel_c6_1_1
  wire :mux1_sel_c6_2_2
  wire :csr_rd_mux1_sel_c7_0_0
  wire :csr_rd_mux1_sel_c7_1_1
  wire :csr_rd_mux1_sel_c7_2_2
  wire :csr_rd_mux1_sel_c7_3_3
  wire :csr_rd_mux3_sel_c7_0_0
  wire :csr_rd_mux3_sel_c7_1_1
  wire :err_state_new_c8_39_39
  wire :err_state_new_c8_41_41
  wire :err_state_new_c8_42_42
  wire :err_state_new_c8_48_48
  wire :err_state_new_c8_49_49
  wire :err_status_in_35_35
  wire :err_status_in_36_36
  wire :err_status_in_37_37
  wire :err_status_in_38_38
  wire :err_status_in_39_39
  wire :err_status_in_40_40
  wire :err_status_in_41_41
  wire :err_status_in_42_42
  wire :err_status_in_43_43
  wire :err_status_in_44_44
  wire :err_status_in_45_45
  wire :err_status_in_46_46
  wire :err_status_in_47_47
  wire :err_status_in_48_48
  wire :err_status_in_49_49
  wire :err_status_in_50_50
  wire :err_status_in_51_51
  wire :err_status_in_52_52
  wire :err_status_in_53_53
  wire :err_status_in_61_61
  wire :err_status_in_62_62
  wire :err_status_in_63_63
  wire :mux1_synd_sel_0_0
  wire :mux1_synd_sel_1_1
  wire :mux2_synd_sel_0_0
  wire :mux2_synd_sel_1_1
  wire :mux1_addr_sel_tmp_0_0
  wire :mux1_addr_sel_tmp_1_1
  wire :mux1_addr_sel_tmp_2_2
  wire :mux1_addr_sel_tmp_3_3
  wire :mux1_addr_sel_0_0
  wire :mux1_addr_sel_1_1
  wire :mux1_addr_sel_2_2
  wire :mux1_addr_sel_3_3
  wire :mux2_addr_sel_tmp_0_0
  wire :mux2_addr_sel_tmp_1_1
  wire :mux2_addr_sel_tmp_2_2
  wire :mux2_addr_sel_0_0
  wire :mux2_addr_sel_1_1
  wire :mux2_addr_sel_2_2

  instance :ff_word_addr_c7, DffS67, SIZE: 3
  port :arbdp_word_addr_c6 => [:ff_word_addr_c7, :din]
  port :rclk => [:ff_word_addr_c7, :clk]
  port [:ff_word_addr_c7, :q] => :ff_word_addr_c7_q
  port :se => [:ff_word_addr_c7, :se]
  port :ff_word_addr_c7_si => [:ff_word_addr_c7, :si]

  instance :ff_bist_reg_write_en_d1, DffS0, SIZE: 1
  port :bist_reg_write_en => [:ff_bist_reg_write_en_d1, :din]
  port :rclk => [:ff_bist_reg_write_en_d1, :clk]
  port [:ff_bist_reg_write_en_d1, :q] => :bist_reg_write_en_d1
  port :se => [:ff_bist_reg_write_en_d1, :se]
  port :ff_bist_reg_write_en_d1_si => [:ff_bist_reg_write_en_d1, :si]

  instance :ff_control_reg_write_en_d1, DffS0, SIZE: 1
  port :control_reg_write_en => [:ff_control_reg_write_en_d1, :din]
  port :rclk => [:ff_control_reg_write_en_d1, :clk]
  port [:ff_control_reg_write_en_d1, :q] => :control_reg_write_en_d1
  port :se => [:ff_control_reg_write_en_d1, :se]
  port :ff_control_reg_write_en_d1_si => [:ff_control_reg_write_en_d1, :si]

  instance :ff_erren_reg_write_en_d1, DffS0, SIZE: 1
  port :erren_reg_write_en => [:ff_erren_reg_write_en_d1, :din]
  port :rclk => [:ff_erren_reg_write_en_d1, :clk]
  port [:ff_erren_reg_write_en_d1, :q] => :erren_reg_write_en_d1
  port :se => [:ff_erren_reg_write_en_d1, :se]
  port :ff_erren_reg_write_en_d1_si => [:ff_erren_reg_write_en_d1, :si]

  instance :ff_errst_reg_write_en_d1, DffS0, SIZE: 1
  port :errst_reg_write_en => [:ff_errst_reg_write_en_d1, :din]
  port :rclk => [:ff_errst_reg_write_en_d1, :clk]
  port [:ff_errst_reg_write_en_d1, :q] => :errst_reg_write_en_d1
  port :se => [:ff_errst_reg_write_en_d1, :se]
  port :ff_errst_reg_write_en_d1_si => [:ff_errst_reg_write_en_d1, :si]

  instance :ff_erraddr_reg_write_en_d1, DffS0, SIZE: 1
  port :erraddr_reg_write_en => [:ff_erraddr_reg_write_en_d1, :din]
  port :rclk => [:ff_erraddr_reg_write_en_d1, :clk]
  port [:ff_erraddr_reg_write_en_d1, :q] => :erraddr_reg_write_en_d1
  port :se => [:ff_erraddr_reg_write_en_d1, :se]
  port :ff_erraddr_reg_write_en_d1_si => [:ff_erraddr_reg_write_en_d1, :si]

  instance :ff_errinj_reg_write_en_d1, DffS0, SIZE: 1
  port :errinj_reg_write_en => [:ff_errinj_reg_write_en_d1, :din]
  port :rclk => [:ff_errinj_reg_write_en_d1, :clk]
  port [:ff_errinj_reg_write_en_d1, :q] => :errinj_reg_write_en_d1
  port :se => [:ff_errinj_reg_write_en_d1, :se]
  port :ff_errinj_reg_write_en_d1_si => [:ff_errinj_reg_write_en_d1, :si]

  instance :ff_mux1_sel_c7, DffS67, SIZE: 3
  port :mux1_sel_c6 => [:ff_mux1_sel_c7, :din]
  port :rclk => [:ff_mux1_sel_c7, :clk]
  port [:ff_mux1_sel_c7, :q] => :ff_mux1_sel_c7_q
  port :se => [:ff_mux1_sel_c7, :se]
  port :ff_mux1_sel_c7_si => [:ff_mux1_sel_c7, :si]

  instance :ff_err_state_new_c9_lvu, DffS0, SIZE: 1
  port :ff_err_state_new_c9_lvu_din => [:ff_err_state_new_c9_lvu, :din]
  port :rclk => [:ff_err_state_new_c9_lvu, :clk]
  port [:ff_err_state_new_c9_lvu, :q] => :ff_err_state_new_c9_lvu_q
  port :se => [:ff_err_state_new_c9_lvu, :se]
  port :ff_err_state_new_c9_lvu_si => [:ff_err_state_new_c9_lvu, :si]

  instance :ff_err_state_new_c9_lru, DffS0, SIZE: 1
  port :ff_err_state_new_c9_lru_din => [:ff_err_state_new_c9_lru, :din]
  port :rclk => [:ff_err_state_new_c9_lru, :clk]
  port [:ff_err_state_new_c9_lru, :q] => :ff_err_state_new_c9_lru_q
  port :se => [:ff_err_state_new_c9_lru, :se]
  port :ff_err_state_new_c9_lru_si => [:ff_err_state_new_c9_lru, :si]

  instance :ff_err_state_new_c9_ldsu, DffS0, SIZE: 1
  port :ff_err_state_new_c9_ldsu_din => [:ff_err_state_new_c9_ldsu, :din]
  port :rclk => [:ff_err_state_new_c9_ldsu, :clk]
  port [:ff_err_state_new_c9_ldsu, :q] => :ff_err_state_new_c9_ldsu_q
  port :se => [:ff_err_state_new_c9_ldsu, :se]
  port :ff_err_state_new_c9_ldsu_si => [:ff_err_state_new_c9_ldsu, :si]

  instance :ff_err_state_new_c9_ldau, DffS0, SIZE: 1
  port :ff_err_state_new_c9_ldau_din => [:ff_err_state_new_c9_ldau, :din]
  port :rclk => [:ff_err_state_new_c9_ldau, :clk]
  port [:ff_err_state_new_c9_ldau, :q] => :ff_err_state_new_c9_ldau_q
  port :se => [:ff_err_state_new_c9_ldau, :se]
  port :ff_err_state_new_c9_ldau_si => [:ff_err_state_new_c9_ldau, :si]

  instance :ff_err_state_new_c9_ldwu, DffS0, SIZE: 1
  port :ff_err_state_new_c9_ldwu_din => [:ff_err_state_new_c9_ldwu, :din]
  port :rclk => [:ff_err_state_new_c9_ldwu, :clk]
  port [:ff_err_state_new_c9_ldwu, :q] => :ff_err_state_new_c9_ldwu_q
  port :se => [:ff_err_state_new_c9_ldwu, :se]
  port :ff_err_state_new_c9_ldwu_si => [:ff_err_state_new_c9_ldwu, :si]

  instance :ff_err_state_new_c9_ldru, DffS0, SIZE: 1
  port :ff_err_state_new_c9_ldru_din => [:ff_err_state_new_c9_ldru, :din]
  port :rclk => [:ff_err_state_new_c9_ldru, :clk]
  port [:ff_err_state_new_c9_ldru, :q] => :ff_err_state_new_c9_ldru_q
  port :se => [:ff_err_state_new_c9_ldru, :se]
  port :ff_err_state_new_c9_ldru_si => [:ff_err_state_new_c9_ldru, :si]

  instance :ff_err_state_new_c9_dru, DffS0, SIZE: 1
  port :ff_err_state_new_c9_dru_din => [:ff_err_state_new_c9_dru, :din]
  port :rclk => [:ff_err_state_new_c9_dru, :clk]
  port [:ff_err_state_new_c9_dru, :q] => :ff_err_state_new_c9_dru_q
  port :se => [:ff_err_state_new_c9_dru, :se]
  port :ff_err_state_new_c9_dru_si => [:ff_err_state_new_c9_dru, :si]

  instance :ff_err_state_new_c9_dau, DffS0, SIZE: 1
  port :ff_err_state_new_c9_dau_din => [:ff_err_state_new_c9_dau, :din]
  port :rclk => [:ff_err_state_new_c9_dau, :clk]
  port [:ff_err_state_new_c9_dau, :q] => :ff_err_state_new_c9_dau_q
  port :se => [:ff_err_state_new_c9_dau, :se]
  port :ff_err_state_new_c9_dau_si => [:ff_err_state_new_c9_dau, :si]

  instance :ff_err_state_new_c9_dsu, DffS0, SIZE: 1
  port :ff_err_state_new_c9_dsu_din => [:ff_err_state_new_c9_dsu, :din]
  port :rclk => [:ff_err_state_new_c9_dsu, :clk]
  port [:ff_err_state_new_c9_dsu, :q] => :ff_err_state_new_c9_dsu_q
  port :se => [:ff_err_state_new_c9_dsu, :se]
  port :ff_err_state_new_c9_dsu_si => [:ff_err_state_new_c9_dsu, :si]

  instance :ff_err_state_new_c9_ltc, DffS0, SIZE: 1
  port :ff_err_state_new_c9_ltc_din => [:ff_err_state_new_c9_ltc, :din]
  port :rclk => [:ff_err_state_new_c9_ltc, :clk]
  port [:ff_err_state_new_c9_ltc, :q] => :ff_err_state_new_c9_ltc_q
  port :se => [:ff_err_state_new_c9_ltc, :se]
  port :ff_err_state_new_c9_ltc_si => [:ff_err_state_new_c9_ltc, :si]

  instance :ff_err_state_new_c9_ldsc, DffS0, SIZE: 1
  port :ff_err_state_new_c9_ldsc_din => [:ff_err_state_new_c9_ldsc, :din]
  port :rclk => [:ff_err_state_new_c9_ldsc, :clk]
  port [:ff_err_state_new_c9_ldsc, :q] => :ff_err_state_new_c9_ldsc_q
  port :se => [:ff_err_state_new_c9_ldsc, :se]
  port :ff_err_state_new_c9_ldsc_si => [:ff_err_state_new_c9_ldsc, :si]

  instance :ff_err_state_new_c9_ldac, DffS0, SIZE: 1
  port :ff_err_state_new_c9_ldac_din => [:ff_err_state_new_c9_ldac, :din]
  port :rclk => [:ff_err_state_new_c9_ldac, :clk]
  port [:ff_err_state_new_c9_ldac, :q] => :ff_err_state_new_c9_ldac_q
  port :se => [:ff_err_state_new_c9_ldac, :se]
  port :ff_err_state_new_c9_ldac_si => [:ff_err_state_new_c9_ldac, :si]

  instance :ff_err_state_new_c9_ldwc, DffS0, SIZE: 1
  port :ff_err_state_new_c9_ldwc_din => [:ff_err_state_new_c9_ldwc, :din]
  port :rclk => [:ff_err_state_new_c9_ldwc, :clk]
  port [:ff_err_state_new_c9_ldwc, :q] => :ff_err_state_new_c9_ldwc_q
  port :se => [:ff_err_state_new_c9_ldwc, :se]
  port :ff_err_state_new_c9_ldwc_si => [:ff_err_state_new_c9_ldwc, :si]

  instance :ff_err_state_new_c9_ldrc, DffS0, SIZE: 1
  port :ff_err_state_new_c9_ldrc_din => [:ff_err_state_new_c9_ldrc, :din]
  port :rclk => [:ff_err_state_new_c9_ldrc, :clk]
  port [:ff_err_state_new_c9_ldrc, :q] => :ff_err_state_new_c9_ldrc_q
  port :se => [:ff_err_state_new_c9_ldrc, :se]
  port :ff_err_state_new_c9_ldrc_si => [:ff_err_state_new_c9_ldrc, :si]

  instance :ff_err_state_new_c9_drc, DffS0, SIZE: 1
  port :ff_err_state_new_c9_drc_din => [:ff_err_state_new_c9_drc, :din]
  port :rclk => [:ff_err_state_new_c9_drc, :clk]
  port [:ff_err_state_new_c9_drc, :q] => :ff_err_state_new_c9_drc_q
  port :se => [:ff_err_state_new_c9_drc, :se]
  port :ff_err_state_new_c9_drc_si => [:ff_err_state_new_c9_drc, :si]

  instance :ff_err_state_new_c9_dac, DffS0, SIZE: 1
  port :ff_err_state_new_c9_dac_din => [:ff_err_state_new_c9_dac, :din]
  port :rclk => [:ff_err_state_new_c9_dac, :clk]
  port [:ff_err_state_new_c9_dac, :q] => :ff_err_state_new_c9_dac_q
  port :se => [:ff_err_state_new_c9_dac, :se]
  port :ff_err_state_new_c9_dac_si => [:ff_err_state_new_c9_dac, :si]

  instance :ff_err_state_new_c9_dsc, DffS0, SIZE: 1
  port :ff_err_state_new_c9_dsc_din => [:ff_err_state_new_c9_dsc, :din]
  port :rclk => [:ff_err_state_new_c9_dsc, :clk]
  port [:ff_err_state_new_c9_dsc, :q] => :ff_err_state_new_c9_dsc_q
  port :se => [:ff_err_state_new_c9_dsc, :se]
  port :ff_err_state_new_c9_dsc_si => [:ff_err_state_new_c9_dsc, :si]

  instance :ff_store_error_c9, DffS0, SIZE: 1
  port :store_err_c8 => [:ff_store_error_c9, :din]
  port :rclk => [:ff_store_error_c9, :clk]
  port [:ff_store_error_c9, :q] => :store_error_c9
  port :se => [:ff_store_error_c9, :se]
  port :ff_store_error_c9_si => [:ff_store_error_c9, :si]

  instance :ff_rdmard_uerr_c13, DffS0, SIZE: 1
  port :rdmard_uerr_c12 => [:ff_rdmard_uerr_c13, :din]
  port :rclk => [:ff_rdmard_uerr_c13, :clk]
  port [:ff_rdmard_uerr_c13, :q] => :rdmard_uerr_c13
  port :ff_rdmard_uerr_c13_se => [:ff_rdmard_uerr_c13, :se]
  port :ff_rdmard_uerr_c13_si => [:ff_rdmard_uerr_c13, :si]

  instance :ff_rdmard_cerr_c13, DffS0, SIZE: 1
  port :rdmard_cerr_c12 => [:ff_rdmard_cerr_c13, :din]
  port :rclk => [:ff_rdmard_cerr_c13, :clk]
  port [:ff_rdmard_cerr_c13, :q] => :rdmard_cerr_c13
  port :ff_rdmard_cerr_c13_se => [:ff_rdmard_cerr_c13, :se]
  port :ff_rdmard_cerr_c13_si => [:ff_rdmard_cerr_c13, :si]

  instance :ff_str_ld_hit_c8, DffS0, SIZE: 1
  port :str_ld_hit_c7 => [:ff_str_ld_hit_c8, :din]
  port :rclk => [:ff_str_ld_hit_c8, :clk]
  port [:ff_str_ld_hit_c8, :q] => :str_ld_hit_c8
  port :ff_str_ld_hit_c8_se => [:ff_str_ld_hit_c8, :se]
  port :ff_str_ld_hit_c8_si => [:ff_str_ld_hit_c8, :si]

  instance :ff_str_ld_hit_c9, DffS0, SIZE: 1
  port :str_ld_hit_c8 => [:ff_str_ld_hit_c9, :din]
  port :rclk => [:ff_str_ld_hit_c9, :clk]
  port [:ff_str_ld_hit_c9, :q] => :str_ld_hit_c9
  port :ff_str_ld_hit_c9_se => [:ff_str_ld_hit_c9, :se]
  port :ff_str_ld_hit_c9_si => [:ff_str_ld_hit_c9, :si]

  instance :ff_async_bit_c9, DffS0, SIZE: 1
  port :arbdp_async_bit_c8 => [:ff_async_bit_c9, :din]
  port :rclk => [:ff_async_bit_c9, :clk]
  port [:ff_async_bit_c9, :q] => :async_bit_c9
  port :se => [:ff_async_bit_c9, :se]
  port :ff_async_bit_c9_si => [:ff_async_bit_c9, :si]

  instance :ff_bscd_uncorr_err_c9, DffS0, SIZE: 1
  port :decc_bscd_uncorr_err_c8 => [:ff_bscd_uncorr_err_c9, :din]
  port :rclk => [:ff_bscd_uncorr_err_c9, :clk]
  port [:ff_bscd_uncorr_err_c9, :q] => :bscd_uncorr_err_c9
  port :se => [:ff_bscd_uncorr_err_c9, :se]
  port :ff_bscd_uncorr_err_c9_si => [:ff_bscd_uncorr_err_c9, :si]

  instance :ff_bscd_corr_err_c9, DffS0, SIZE: 1
  port :decc_bscd_corr_err_c8 => [:ff_bscd_corr_err_c9, :din]
  port :rclk => [:ff_bscd_corr_err_c9, :clk]
  port [:ff_bscd_corr_err_c9, :q] => :bscd_corr_err_c9
  port :se => [:ff_bscd_corr_err_c9, :se]
  port :ff_bscd_corr_err_c9_si => [:ff_bscd_corr_err_c9, :si]

  instance :ff_bsc_corr_err_c13, DffS0, SIZE: 1
  port :fbctl_bsc_corr_err_c12 => [:ff_bsc_corr_err_c13, :din]
  port :rclk => [:ff_bsc_corr_err_c13, :clk]
  port [:ff_bsc_corr_err_c13, :q] => :bsc_corr_err_c13
  port :ff_bsc_corr_err_c13_se => [:ff_bsc_corr_err_c13, :se]
  port :ff_bsc_corr_err_c13_si => [:ff_bsc_corr_err_c13, :si]

  instance :ff_en_por_c7_d1, DffS0, SIZE: 1
  port :en_por_c7 => [:ff_en_por_c7_d1, :din]
  port :rclk => [:ff_en_por_c7_d1, :clk]
  port [:ff_en_por_c7_d1, :q] => :en_por_c7_d1
  port :ff_en_por_c7_d1_se => [:ff_en_por_c7_d1, :se]
  port :ff_en_por_c7_d1_si => [:ff_en_por_c7_d1, :si]

  behavior do
    arbctl_dbginit_l <= dbginit_l
    mbctl_dbginit_l <= dbginit_l
    fbctl_dbginit_l <= dbginit_l
    wbctl_dbginit_l <= dbginit_l
    csr_dbginit_l <= dbginit_l
    tagctl_dbginit_l <= dbginit_l
    tagdp_ctl_dbginit_l <= dbginit_l
    fbctl_decc_scrd_corr_err_c8 <= decc_scrd_corr_err_c8
    fbctl_decc_scrd_uncorr_err_c8 <= decc_scrd_uncorr_err_c8
    fbctl_decc_bscd_corr_err_c8 <= decc_bscd_corr_err_c8
    fbctl_decc_bscd_uncorr_err_c8 <= decc_bscd_uncorr_err_c8
    mbctl_decc_spcd_corr_err_c8 <= decc_spcd_corr_err_c8
    mbctl_decc_spcfb_corr_err_c8 <= decc_spcfb_corr_err_c8
    arbctl_data_ecc_active_c3 <= data_ecc_active_c3
    decc_data_ecc_active_c3 <= data_ecc_active_c3
    tagdp_l2_dir_map_on <= l2_dir_map_on
    mbctl_l2_dir_map_on <= l2_dir_map_on
    fbctl_l2_dir_map_on <= l2_dir_map_on
    bist_reg_write_en <= (arbctl_csr_wr_en_c7 & (word_addr_c7 == lit(0, width: 3)))
    csr_bist_wr_en_c8 <= bist_reg_write_en_d1
    control_reg_write_en <= (arbctl_csr_wr_en_c7 & (word_addr_c7 == lit(1, width: 3)))
    csr_ctl_wr_en_c8 <= control_reg_write_en_d1
    erren_reg_write_en <= (arbctl_csr_wr_en_c7 & (word_addr_c7 == lit(2, width: 3)))
    csr_erren_wr_en_c8 <= erren_reg_write_en_d1
    errst_reg_write_en <= (arbctl_csr_wr_en_c7 & (word_addr_c7 == lit(3, width: 3)))
    csr_errstate_wr_en_c8 <= errst_reg_write_en_d1
    erraddr_reg_write_en <= (arbctl_csr_wr_en_c7 & (word_addr_c7 == lit(4, width: 3)))
    csr_erraddr_wr_en_c8 <= erraddr_reg_write_en_d1
    errinj_reg_write_en <= (arbctl_csr_wr_en_c7 & (word_addr_c7 == lit(5, width: 3)))
    csr_errinj_wr_en_c8 <= errinj_reg_write_en_d1
    csr_rd_mux2_sel_c7 <= ((~(mux1_sel_c7[0] | mux1_sel_c7[1])) | rst_tri_en)
    new_uerr_vec_c9 <= cat(
      ff_err_state_new_c9_ldau_q, ff_err_state_new_c9_ldwu_q, ff_err_state_new_c9_ldru_q,
      ff_err_state_new_c9_ldsu_q, ff_err_state_new_c9_lru_q, ff_err_state_new_c9_lvu_q,
      ff_err_state_new_c9_dau_q, ff_err_state_new_c9_dru_q
    )
    wr_uerr_vec_c9 <= cat(
      err_status_in_52_52, err_status_in_50_50, err_status_in_48_48, err_status_in_46_46,
      err_status_in_44_44, err_status_in_43_43, err_status_in_41_41, err_status_in_39_39
    )
    wr_cerr_vec_c9 <= cat(
      err_status_in_45_45, err_status_in_53_53, err_status_in_49_49, err_status_in_51_51,
      err_status_in_47_47, err_status_in_42_42, err_status_in_40_40
    )
    new_cerr_vec_c9 <= cat(
      ff_err_state_new_c9_ltc_q, ff_err_state_new_c9_ldac_q, ff_err_state_new_c9_ldrc_q,
      ff_err_state_new_c9_ldwc_q, ff_err_state_new_c9_ldsc_q, ff_err_state_new_c9_dac_q,
      ff_err_state_new_c9_drc_q
    )
    rdma_pst_err_c9 <= (bscd_uncorr_err_c9 | bscd_corr_err_c9)
    error_spc <= (((err_status_in_52_52 | err_status_in_53_53) | err_status_in_41_41) | err_status_in_42_42)
    error_bsc <= (((err_status_in_48_48 | err_status_in_49_49) | err_status_in_39_39) | err_status_in_40_40)
    error_rw_en <= ((error_spc | error_bsc) | diag_wr_en)
    err_state_in_mec <= err_status_in_62_62
    err_state_in_meu <= err_status_in_63_63
    err_state_in_rw <= err_status_in_61_61
    err_state_in <= cat(
      err_status_in_53_53, err_status_in_52_52, err_status_in_51_51, err_status_in_50_50,
      err_status_in_49_49, err_status_in_48_48, err_status_in_47_47, err_status_in_46_46,
      err_status_in_45_45, err_status_in_44_44, err_status_in_43_43, err_status_in_42_42,
      err_status_in_41_41, err_status_in_40_40, err_status_in_39_39, err_status_in_38_38,
      err_status_in_37_37, err_status_in_36_36, err_status_in_35_35
    )
    csr_synd_wr_en <= (diag_wr_en | (new_err_sel & (mux1_synd_sel_0_0 | mux2_synd_sel_0_0)))
    wr_enable_tid_c9 <= (((err_status_in_53_53 | err_status_in_52_52) | err_status_in_42_42) | err_status_in_41_41)
    csr_tid_wr_en <= (wr_enable_tid_c9 | diag_wr_en)
    wr_enable_async_c9 <= (((err_status_in_53_53 | err_status_in_42_42) | err_status_in_41_41) | err_status_in_52_52)
    set_async_c9 <= (str_ld_hit_c9 & async_bit_c9)
    csr_async_wr_en <= (wr_enable_async_c9 | diag_wr_en)
    err_sel <= (err_status_in_36_36 | err_status_in_35_35)
    diag_wr_en <= (csr_errstate_wr_en_c8 & (~err_sel))
    _rdmard_addr_sel_c13_1 = ((ff_err_state_new_c9_ldru_q | ff_err_state_new_c9_dru_q) | ((ff_err_state_new_c9_ldrc_q | ff_err_state_new_c9_drc_q) & (~err_status_in_35_35)))
    rdmard_addr_sel_c13 <= (_rdmard_addr_sel_c13_1 & ((rdmard_uerr_c13 | rdmard_cerr_c13) | bsc_corr_err_c13))
    _pipe_addr_sel_2 = ((((~ff_err_state_new_c9_lru_q) & (~ff_err_state_new_c9_ldwu_q)) & bscd_uncorr_err_c9) & (~rdmard_uerr_c13))
    _pipe_addr_sel_3 = ((ff_err_state_new_c9_lvu_q | ((~ff_err_state_new_c9_lru_q) & ff_err_state_new_c9_ldau_q)) | _pipe_addr_sel_2)
    _pipe_addr_sel_4 = (((bscd_corr_err_c9 & (~ff_err_state_new_c9_ldwc_q)) & (~rdmard_cerr_c13)) & (~bsc_corr_err_c13))
    _pipe_addr_sel_5 = ((~err_status_in_35_35) & ((ff_err_state_new_c9_ltc_q | ff_err_state_new_c9_ldac_q) | _pipe_addr_sel_4))
    pipe_addr_sel <= (_pipe_addr_sel_3 | _pipe_addr_sel_5)
    new_err_sel <= (reduce_or(wr_uerr_vec_c9) | reduce_or(wr_cerr_vec_c9))
    csr_addr_wr_en <= ((csr_erraddr_wr_en_c8 & (~err_sel)) | new_err_sel)
    en_por_c7 <= (ff_err_state_new_c9_lvu_q | ff_err_state_new_c9_lru_q)
    sctag_por_req <= en_por_c7_d1
    word_addr_c7 <= ff_word_addr_c7_q
    ff_word_addr_c7_si <= lit(0, width: 3)
    ff_bist_reg_write_en_d1_si <= lit(0, width: 1)
    ff_control_reg_write_en_d1_si <= lit(0, width: 1)
    ff_erren_reg_write_en_d1_si <= lit(0, width: 1)
    ff_errst_reg_write_en_d1_si <= lit(0, width: 1)
    ff_erraddr_reg_write_en_d1_si <= lit(0, width: 1)
    ff_errinj_reg_write_en_d1_si <= lit(0, width: 1)
    mux1_sel_c7 <= ff_mux1_sel_c7_q
    ff_mux1_sel_c7_si <= lit(0, width: 3)
    ff_err_state_new_c9_lvu_din <= vuad_error_c8
    ff_err_state_new_c9_lvu_si <= lit(0, width: 1)
    ff_err_state_new_c9_lru_din <= dir_error_c8
    ff_err_state_new_c9_lru_si <= lit(0, width: 1)
    ff_err_state_new_c9_ldsu_din <= decc_scrd_uncorr_err_c8
    ff_err_state_new_c9_ldsu_si <= lit(0, width: 1)
    ff_err_state_new_c9_ldau_din <= decc_spcd_uncorr_err_c8
    ff_err_state_new_c9_ldau_si <= lit(0, width: 1)
    ff_err_state_new_c9_ldwu_din <= ev_uerr_r6
    ff_err_state_new_c9_ldwu_si <= lit(0, width: 1)
    ff_err_state_new_c9_ldru_din <= err_state_new_c8_48_48
    ff_err_state_new_c9_ldru_si <= lit(0, width: 1)
    ff_err_state_new_c9_dru_din <= err_state_new_c8_39_39
    ff_err_state_new_c9_dru_si <= lit(0, width: 1)
    ff_err_state_new_c9_dau_din <= err_state_new_c8_41_41
    ff_err_state_new_c9_dau_si <= lit(0, width: 1)
    ff_err_state_new_c9_dsu_din <= dram_scb_mecc_err_d1
    ff_err_state_new_c9_dsu_si <= lit(0, width: 1)
    ff_err_state_new_c9_ltc_din <= tag_error_c8
    ff_err_state_new_c9_ltc_si <= lit(0, width: 1)
    ff_err_state_new_c9_ldsc_din <= decc_scrd_corr_err_c8
    ff_err_state_new_c9_ldsc_si <= lit(0, width: 1)
    ff_err_state_new_c9_ldac_din <= decc_spcd_corr_err_c8
    ff_err_state_new_c9_ldac_si <= lit(0, width: 1)
    ff_err_state_new_c9_ldwc_din <= ev_cerr_r6
    ff_err_state_new_c9_ldwc_si <= lit(0, width: 1)
    ff_err_state_new_c9_ldrc_din <= err_state_new_c8_49_49
    ff_err_state_new_c9_ldrc_si <= lit(0, width: 1)
    ff_err_state_new_c9_drc_din <= fbctl_bsc_corr_err_c12
    ff_err_state_new_c9_drc_si <= lit(0, width: 1)
    ff_err_state_new_c9_dac_din <= err_state_new_c8_42_42
    ff_err_state_new_c9_dac_si <= lit(0, width: 1)
    ff_err_state_new_c9_dsc_din <= dram_scb_secc_err_d1
    ff_err_state_new_c9_dsc_si <= lit(0, width: 1)
    ff_store_error_c9_si <= lit(0, width: 1)
    ff_rdmard_uerr_c13_se <= lit(0, width: 1)
    ff_rdmard_uerr_c13_si <= lit(0, width: 1)
    ff_rdmard_cerr_c13_se <= lit(0, width: 1)
    ff_rdmard_cerr_c13_si <= lit(0, width: 1)
    ff_str_ld_hit_c8_se <= lit(0, width: 1)
    ff_str_ld_hit_c8_si <= lit(0, width: 1)
    ff_str_ld_hit_c9_se <= lit(0, width: 1)
    ff_str_ld_hit_c9_si <= lit(0, width: 1)
    ff_async_bit_c9_si <= lit(0, width: 1)
    ff_bscd_uncorr_err_c9_si <= lit(0, width: 1)
    ff_bscd_corr_err_c9_si <= lit(0, width: 1)
    ff_bsc_corr_err_c13_se <= lit(0, width: 1)
    ff_bsc_corr_err_c13_si <= lit(0, width: 1)
    ff_en_por_c7_d1_se <= lit(0, width: 1)
    ff_en_por_c7_d1_si <= lit(0, width: 1)
    mux1_sel_c6_0_0 <= (arbdp_word_addr_c6[1..0] == lit(0, width: 2))
    mux1_sel_c6_1_1 <= (arbdp_word_addr_c6[1..0] == lit(1, width: 2))
    mux1_sel_c6_2_2 <= (arbdp_word_addr_c6[1..0] == lit(2, width: 2))
    mux1_sel_c6 <= cat(mux1_sel_c6_2_2, mux1_sel_c6_1_1, mux1_sel_c6_0_0)
    csr_rd_mux1_sel_c7_0_0 <= (mux1_sel_c7[0] & (~rst_tri_en))
    csr_rd_mux1_sel_c7_1_1 <= (mux1_sel_c7[1] & (~rst_tri_en))
    csr_rd_mux1_sel_c7_2_2 <= (mux1_sel_c7[2] & (~rst_tri_en))
    csr_rd_mux1_sel_c7_3_3 <= ((~reduce_or(mux1_sel_c7)) | rst_tri_en)
    csr_rd_mux1_sel_c7 <= cat(
      csr_rd_mux1_sel_c7_3_3, csr_rd_mux1_sel_c7_2_2, csr_rd_mux1_sel_c7_1_1, csr_rd_mux1_sel_c7_0_0
    )
    csr_rd_mux3_sel_c7_0_0 <= (~word_addr_c7[2])
    csr_rd_mux3_sel_c7_1_1 <= word_addr_c7[2]
    csr_rd_mux3_sel_c7 <= cat(csr_rd_mux3_sel_c7_1_1, csr_rd_mux3_sel_c7_0_0)
    err_state_new_c8_39_39 <= (rdmard_uerr_c12 & fbctl_ld64_fb_hit_c12)
    err_state_new_c8_41_41 <= (decc_spcfb_uncorr_err_c8 | fbctl_uncorr_err_c8)
    err_state_new_c8_42_42 <= (decc_spcfb_corr_err_c8 | fbctl_corr_err_c8)
    err_state_new_c8_48_48 <= (decc_bscd_uncorr_err_c8 | (rdmard_uerr_c12 & (~fbctl_ld64_fb_hit_c12)))
    err_state_new_c8_49_49 <= (decc_bscd_corr_err_c8 | (rdmard_cerr_c12 & (~fbctl_ld64_fb_hit_c12)))
    err_state_new_c8 <= cat(
      lit(0, width: 10), decc_spcd_corr_err_c8, decc_spcd_uncorr_err_c8, ev_cerr_r6, ev_uerr_r6,
      err_state_new_c8_49_49, err_state_new_c8_48_48, decc_scrd_corr_err_c8, decc_scrd_uncorr_err_c8,
      tag_error_c8, dir_error_c8, vuad_error_c8, err_state_new_c8_42_42, err_state_new_c8_41_41,
      fbctl_bsc_corr_err_c12, err_state_new_c8_39_39, dram_scb_secc_err_d1, dram_scb_mecc_err_d1,
      lit(0, width: 37)
    )
    err_status_in_35_35 <= reduce_or(new_uerr_vec_c9)
    err_status_in_36_36 <= reduce_or(new_cerr_vec_c9)
    err_status_in_37_37 <= ff_err_state_new_c9_dsu_q
    err_status_in_38_38 <= ff_err_state_new_c9_dsc_q
    _err_status_in_39_39_6 = (((ff_err_state_new_c9_lvu_q | ff_err_state_new_c9_lru_q) | ff_err_state_new_c9_ldau_q) | ff_err_state_new_c9_ldru_q)
    _err_status_in_39_39_7 = (((_err_status_in_39_39_6 | ff_err_state_new_c9_ldsu_q) | ff_err_state_new_c9_ldru_q) | ff_err_state_new_c9_ldwu_q)
    err_status_in_39_39 <= ((~(_err_status_in_39_39_7 | error_status_veu)) & ff_err_state_new_c9_dru_q)
    _err_status_in_40_40_8 = ((((err_status_in_35_35 | error_status_veu) | error_status_vec) | ff_err_state_new_c9_ltc_q) | ff_err_state_new_c9_ldsc_q)
    _err_status_in_40_40_9 = (((_err_status_in_40_40_8 | ff_err_state_new_c9_ldac_q) | ff_err_state_new_c9_ldwc_q) | ff_err_state_new_c9_ldrc_q)
    err_status_in_40_40 <= ((~_err_status_in_40_40_9) & ff_err_state_new_c9_drc_q)
    err_status_in_41_41 <= ((~((_err_status_in_39_39_7 | ff_err_state_new_c9_dru_q) | error_status_veu)) & ff_err_state_new_c9_dau_q)
    err_status_in_42_42 <= ((~(_err_status_in_40_40_9 | ff_err_state_new_c9_drc_q)) & ff_err_state_new_c9_dac_q)
    err_status_in_43_43 <= ((~error_status_veu) & ff_err_state_new_c9_lvu_q)
    err_status_in_44_44 <= ((~(ff_err_state_new_c9_lvu_q | error_status_veu)) & ff_err_state_new_c9_lru_q)
    err_status_in_45_45 <= ((~((err_status_in_35_35 | reduce_and(error_status_veu)) | error_status_vec)) & ff_err_state_new_c9_ltc_q)
    err_status_in_46_46 <= ((~((ff_err_state_new_c9_lvu_q | ff_err_state_new_c9_lru_q) | error_status_veu)) & ff_err_state_new_c9_ldsu_q)
    err_status_in_47_47 <= ((~(((err_status_in_35_35 | error_status_veu) | error_status_vec) | ff_err_state_new_c9_ltc_q)) & ff_err_state_new_c9_ldsc_q)
    _err_status_in_48_48_10 = (((ff_err_state_new_c9_lvu_q | ff_err_state_new_c9_lru_q) | ff_err_state_new_c9_ldau_q) | ff_err_state_new_c9_ldsu_q)
    err_status_in_48_48 <= ((~((_err_status_in_48_48_10 | ff_err_state_new_c9_ldwu_q) | error_status_veu)) & ff_err_state_new_c9_ldru_q)
    err_status_in_49_49 <= ((~((_err_status_in_40_40_8 | ff_err_state_new_c9_ldwc_q) | ff_err_state_new_c9_ldac_q)) & ff_err_state_new_c9_ldrc_q)
    err_status_in_50_50 <= ((~(_err_status_in_48_48_10 | error_status_veu)) & ff_err_state_new_c9_ldwu_q)
    err_status_in_51_51 <= ((~(_err_status_in_40_40_8 | ff_err_state_new_c9_ldac_q)) & ff_err_state_new_c9_ldwc_q)
    err_status_in_52_52 <= ((~((ff_err_state_new_c9_lvu_q | ff_err_state_new_c9_lru_q) | error_status_veu)) & ff_err_state_new_c9_ldau_q)
    err_status_in_53_53 <= ((~(((err_status_in_35_35 | error_status_veu) | error_status_vec) | ff_err_state_new_c9_ltc_q)) & ff_err_state_new_c9_ldac_q)
    err_status_in_61_61 <= ((store_error_c9 & error_spc) | ((rdma_pst_err_c9 & error_bsc) & (~(rdmard_uerr_c13 | rdmard_cerr_c13))))
    err_status_in_62_62 <= (reduce_or(((~wr_cerr_vec_c9) & new_cerr_vec_c9)) | (err_status_in_35_35 & error_status_vec))
    err_status_in_63_63 <= reduce_or(((~wr_uerr_vec_c9) & new_uerr_vec_c9))
    err_status_in <= cat(
      err_status_in_63_63, err_status_in_62_62, err_status_in_61_61, lit(0, width: 7),
      err_status_in_53_53, err_status_in_52_52, err_status_in_51_51, err_status_in_50_50,
      err_status_in_49_49, err_status_in_48_48, err_status_in_47_47, err_status_in_46_46,
      err_status_in_45_45, err_status_in_44_44, err_status_in_43_43, err_status_in_42_42,
      err_status_in_41_41, err_status_in_40_40, err_status_in_39_39, err_status_in_38_38,
      err_status_in_37_37, err_status_in_36_36, err_status_in_35_35, lit(0, width: 35)
    )
    mux1_synd_sel_0_0 <= err_status_in_43_43
    mux1_synd_sel_1_1 <= (~err_status_in_43_43)
    mux1_synd_sel <= cat(mux1_synd_sel_1_1, mux1_synd_sel_0_0)
    _mux2_synd_sel_0_0_11 = ((ff_err_state_new_c9_ldru_q | ff_err_state_new_c9_ldrc_q) & (~(rdmard_uerr_c13 | rdmard_cerr_c13)))
    mux2_synd_sel_0_0 <= ((ff_err_state_new_c9_ldau_q | ff_err_state_new_c9_ldac_q) | _mux2_synd_sel_0_0_11)
    mux2_synd_sel_1_1 <= (~mux2_synd_sel_0_0)
    mux2_synd_sel <= cat(mux2_synd_sel_1_1, mux2_synd_sel_0_0)
    mux1_addr_sel_tmp_0_0 <= ff_err_state_new_c9_lru_q
    mux1_addr_sel_tmp_1_1 <= ((ff_err_state_new_c9_ldsu_q & (~ff_err_state_new_c9_lru_q)) | (ff_err_state_new_c9_ldsc_q & (~err_status_in_35_35)))
    mux1_addr_sel_tmp_2_2 <= (((ff_err_state_new_c9_ldwu_q & (~ff_err_state_new_c9_ldsu_q)) & (~ff_err_state_new_c9_lru_q)) | ((ff_err_state_new_c9_ldwc_q & (~err_status_in_35_35)) & (~ff_err_state_new_c9_ldsc_q)))
    mux1_addr_sel_tmp_3_3 <= (~reduce_or(cat(mux1_addr_sel_tmp_2_2, mux1_addr_sel_tmp_1_1, mux1_addr_sel_tmp_0_0)))
    mux1_addr_sel_tmp <= cat(mux1_addr_sel_tmp_3_3, mux1_addr_sel_tmp_2_2, mux1_addr_sel_tmp_1_1, mux1_addr_sel_tmp_0_0)
    mux1_addr_sel_0_0 <= (mux1_addr_sel_tmp_0_0 & (~rst_tri_en))
    mux1_addr_sel_1_1 <= (mux1_addr_sel_tmp_1_1 & (~rst_tri_en))
    mux1_addr_sel_2_2 <= (mux1_addr_sel_tmp_2_2 & (~rst_tri_en))
    mux1_addr_sel_3_3 <= (mux1_addr_sel_tmp_3_3 | rst_tri_en)
    mux1_addr_sel <= cat(mux1_addr_sel_3_3, mux1_addr_sel_2_2, mux1_addr_sel_1_1, mux1_addr_sel_0_0)
    _mux2_addr_sel_tmp_0_0_12 = (rdmard_addr_sel_c13 | reduce_or(cat(mux1_addr_sel_tmp_2_2, mux1_addr_sel_tmp_1_1, mux1_addr_sel_tmp_0_0)))
    mux2_addr_sel_tmp_0_0 <= (_mux2_addr_sel_tmp_0_0_12 & (~pipe_addr_sel))
    mux2_addr_sel_tmp_1_1 <= (err_sel & (~mux2_addr_sel_tmp_0_0))
    mux2_addr_sel_tmp_2_2 <= (~(mux2_addr_sel_tmp_1_1 | mux2_addr_sel_tmp_0_0))
    mux2_addr_sel_tmp <= cat(mux2_addr_sel_tmp_2_2, mux2_addr_sel_tmp_1_1, mux2_addr_sel_tmp_0_0)
    mux2_addr_sel_0_0 <= (mux2_addr_sel_tmp_0_0 & (~rst_tri_en))
    mux2_addr_sel_1_1 <= (mux2_addr_sel_tmp_1_1 & (~rst_tri_en))
    mux2_addr_sel_2_2 <= (mux2_addr_sel_tmp_2_2 | rst_tri_en)
    mux2_addr_sel <= cat(mux2_addr_sel_2_2, mux2_addr_sel_1_1, mux2_addr_sel_0_0)
    err_state_new_c9 <= cat(
      lit(0, width: 10), ff_err_state_new_c9_ldac_q, ff_err_state_new_c9_ldau_q,
      ff_err_state_new_c9_ldwc_q, ff_err_state_new_c9_ldwu_q, ff_err_state_new_c9_ldrc_q,
      ff_err_state_new_c9_ldru_q, ff_err_state_new_c9_ldsc_q, ff_err_state_new_c9_ldsu_q,
      ff_err_state_new_c9_ltc_q, ff_err_state_new_c9_lru_q, ff_err_state_new_c9_lvu_q,
      ff_err_state_new_c9_dac_q, ff_err_state_new_c9_dau_q, ff_err_state_new_c9_drc_q,
      ff_err_state_new_c9_dru_q, ff_err_state_new_c9_dsc_q, ff_err_state_new_c9_dsu_q,
      lit(0, width: 37)
    )
    so <= lit(0, width: 1)
  end
end
