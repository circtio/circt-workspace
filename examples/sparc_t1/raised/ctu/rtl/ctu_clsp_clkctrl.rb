# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_clkctrl.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_clkctrl.v:31 (fixed configuration)
class CtuClspClkctrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_clkctrl"
  end

  input :physical_accelerate
  output :clsp_ctrl_rd_bus_cl, width: 64
  output :ctu_sparc0_cken_cl
  output :ctu_sparc1_cken_cl
  output :ctu_sparc2_cken_cl
  output :ctu_sparc3_cken_cl
  output :ctu_sparc4_cken_cl
  output :ctu_sparc5_cken_cl
  output :ctu_sparc6_cken_cl
  output :ctu_sparc7_cken_cl
  output :ctu_scdata0_cken_cl
  output :ctu_scdata1_cken_cl
  output :ctu_scdata2_cken_cl
  output :ctu_scdata3_cken_cl
  output :ctu_sctag0_cken_cl
  output :ctu_sctag1_cken_cl
  output :ctu_sctag2_cken_cl
  output :ctu_sctag3_cken_cl
  output :ctu_dram02_cken_cl
  output :ctu_dram13_cken_cl
  output :ctu_ccx_cken_cl
  output :ctu_fpu_cken_cl
  output :ctu_ddr0_cken_cl
  output :ctu_ddr1_cken_cl
  output :ctu_ddr2_cken_cl
  output :ctu_ddr3_cken_cl
  output :ctu_iob_cken_cl
  output :ctu_efc_cken_cl
  output :ctu_dbg_cken_cl
  output :ctu_jbi_cken_cl
  output :ctu_jbusl_cken_cl
  output :ctu_misc_cken_cl
  output :ctu_jbusr_cken_cl
  output :ctu_io_j_err_cl
  output :clkctrl_dn_cl
  output :clsp_ctrl_srarm_cl
  input :cmp_clk
  input :io_pwron_rst_l
  input :creg_cken_vld_cl
  input :jbus_tx_sync
  input :start_clk_cl
  input :rstctrl_idle_cl
  input :rstctrl_disclk_cl
  input :rstctrl_enclk_cl
  input :sctag0_ctu_tr_cl
  input :sctag1_ctu_tr_cl
  input :sctag2_ctu_tr_cl
  input :sctag3_ctu_tr_cl
  input :iob_ctu_tr_cl
  input :dram02_ctu_tr_cl
  input :dram13_ctu_tr_cl
  input :jbi_ctu_tr_cl
  input :iob_ctu_l2_tr_cl
  input :dbgtrig_dly_cnt_val_cl, width: 5
  input :update_clkctrl_reg_cl
  input :clkctrl_data_in_reg, width: 64
  input :rd_clkctrl_reg_cl
  input :stop_id_vld_cl
  input :stop_id_decoded, width: 31

  wire :stop_id_decoded_cl, width: 31
  wire :stop_id_decoded_cl_nxt, width: 31
  wire :dummy_unused
  wire :clsp_ctrl_misc_en_cl
  wire :clsp_ctrl_iob_en_cl
  wire :clsp_ctrl_jbusr_en_cl
  wire :clsp_ctrl_jbusl_en_cl
  wire :clsp_ctrl_jbi_en_cl
  wire :clsp_ctrl_ddr_en_cl, width: 4
  wire :clsp_ctrl_fpu_en_cl
  wire :clsp_ctrl_ccx_en_cl
  wire :clsp_ctrl_efc_en_cl
  wire :clsp_ctrl_dbg_en_cl
  wire :clsp_ctrl_dram_en_cl, width: 2
  wire :clsp_ctrl_sctag_en_cl, width: 4
  wire :clsp_ctrl_scdata_en_cl, width: 4
  wire :clsp_ctrl_sparc_en_cl, width: 8
  wire :clsp_ctrl_ossdis_cl
  wire :clsp_ctrl_clkdis_cl
  wire :clsp_ctrl_misc_en_nxt
  wire :clsp_ctrl_iob_en_nxt
  wire :clsp_ctrl_jbusr_en_nxt
  wire :clsp_ctrl_jbusl_en_nxt
  wire :clsp_ctrl_jbi_en_nxt
  wire :clsp_ctrl_ddr_en_nxt, width: 4
  wire :clsp_ctrl_fpu_en_nxt
  wire :clsp_ctrl_ccx_en_nxt
  wire :clsp_ctrl_efc_en_nxt
  wire :clsp_ctrl_dbg_en_nxt
  wire :clsp_ctrl_dram_en_nxt, width: 2
  wire :clsp_ctrl_sctag_en_nxt, width: 4
  wire :clsp_ctrl_scdata_en_nxt, width: 4
  wire :clsp_ctrl_sparc_en_nxt, width: 8
  wire :clsp_ctrl_ossdis_nxt
  wire :clsp_ctrl_clkdis_nxt
  wire :clsp_ctrl_srarm_nxt
  wire :clsp_ctrl_clkstop_dly_nxt, width: 7
  wire :clsp_ctrl_clkstop_dly_cl, width: 7
  wire :rstctrl_disclk_cl_dly_l
  wire :rstctrl_disclk_tr
  wire :rstctrl_enclk_cl_dly_l
  wire :rstctrl_enclk_cl_dly
  wire :rstctrl_enclk_tr
  wire :wr_state_pending_nxt
  wire :wr_state_pending
  wire :clk_dcnt_dn
  wire :clk_dcnt_dn_nxt
  wire :clk_dcnt_nxt, width: 7
  wire :clk_dcnt, width: 7
  wire :cluster_cnt_nxt, width: 5
  wire :cluster_cnt, width: 5
  wire :clk_start_seq_nxt
  wire :clk_start_seq
  wire :clk_stop_seq_nxt
  wire :clk_stop_seq
  wire :clk_stop_nxt
  wire :clk_stop
  wire :cctrl_state_ld
  wire :nxt_cctrl_start_state, width: 31
  wire :cctrl_start_state, width: 31
  wire :nxt_cctrlsm, width: 31
  wire :cctrlsm, width: 31
  wire :seq_dn
  wire :clkctrl_dn_cl_nxt
  wire :cctrl_enable_dly
  wire :cctrl_enable_nxt
  wire :cctrl_enable
  wire :cctrl_enable_1st_sht
  wire :stop_id_vld_cl_dly_l
  wire :stop_id_vld_1sht
  wire :stop_id_vld_1sht_dly
  wire :stop_id_vld_1sht_dly2
  wire :dbg_trig_nxt
  wire :dbg_trig
  wire :clsp_ctrl_rd_bus_nxt, width: 64
  wire :rd_clkctrl_reg_1sht
  wire :rd_clkctrl_reg_cl_dly_l
  wire :ctu_sparc0_cken_nxt
  wire :ctu_sparc1_cken_nxt
  wire :ctu_sparc2_cken_nxt
  wire :ctu_sparc3_cken_nxt
  wire :ctu_sparc4_cken_nxt
  wire :ctu_sparc5_cken_nxt
  wire :ctu_sparc6_cken_nxt
  wire :ctu_sparc7_cken_nxt
  wire :ctu_scdata0_cken_nxt
  wire :ctu_scdata1_cken_nxt
  wire :ctu_scdata2_cken_nxt
  wire :ctu_scdata3_cken_nxt
  wire :ctu_sctag0_cken_nxt
  wire :ctu_sctag1_cken_nxt
  wire :ctu_sctag2_cken_nxt
  wire :ctu_sctag3_cken_nxt
  wire :ctu_dram02_cken_nxt
  wire :ctu_dram13_cken_nxt
  wire :ctu_ccx_cken_nxt
  wire :ctu_fpu_cken_nxt
  wire :ctu_iob_cken_nxt
  wire :ctu_efc_cken_nxt
  wire :ctu_dbg_cken_nxt
  wire :ctu_jbi_cken_nxt
  wire :ctu_ddr2_cken_nxt
  wire :ctu_jbusl_cken_nxt
  wire :ctu_ddr0_cken_nxt
  wire :ctu_ddr1_cken_nxt
  wire :ctu_ddr3_cken_nxt
  wire :ctu_misc_cken_nxt
  wire :ctu_jbusr_cken_nxt
  wire :ctu_jbusr_cken_cl_nxt
  wire :ctu_jbusl_cken_cl_nxt
  wire :ctu_misc_cken_cl_nxt
  wire :ctu_dbg_cken_cl_nxt
  wire :dbg_trig_stop_clk_nxt
  wire :dbg_trig_stop_clk
  wire :dbg_trig_1sht
  wire :dbg_trig_cnt_nxt, width: 5
  wire :dbg_trig_cnt, width: 5
  wire :dbg_trig_dly_l
  wire :clk_start_cnt_dn
  wire :clk_stop_cnt_dn
  wire :dbg_trig_en
  wire :dbg_trig_en_nxt
  wire :eco6526_dbg_trig_nxt
  wire :seq_dn_nxt
  wire :u_rstctrl_disclk_dly_din
  wire :u_rstctrl_enclk_dly_l_din
  wire :u_stop_id_vld_1sht_din
  wire :u_dbg_trig_dly_din
  wire :u_dbg_trig_cnt_q, width: 5
  wire :u_cctrl_start_state_30_1_din, width: 30
  wire :u_cctrl_start_state_30_1_q, width: 30
  wire :u_cctrl_start_state_0_din
  wire :u_cctrl_start_state_0_q
  wire :u_rd_clkctrl_reg_1sht_din
  wire :clsp_ctrl_ddr_en_nxt_0_0
  wire :clsp_ctrl_ddr_en_nxt_1_1
  wire :clsp_ctrl_ddr_en_nxt_2_2
  wire :clsp_ctrl_ddr_en_nxt_3_3
  wire :clsp_ctrl_dram_en_nxt_0_0
  wire :clsp_ctrl_dram_en_nxt_1_1
  wire :clsp_ctrl_sctag_en_nxt_0_0
  wire :clsp_ctrl_sctag_en_nxt_1_1
  wire :clsp_ctrl_sctag_en_nxt_2_2
  wire :clsp_ctrl_sctag_en_nxt_3_3
  wire :clsp_ctrl_scdata_en_nxt_0_0
  wire :clsp_ctrl_scdata_en_nxt_1_1
  wire :clsp_ctrl_scdata_en_nxt_2_2
  wire :clsp_ctrl_scdata_en_nxt_3_3
  wire :clsp_ctrl_sparc_en_nxt_0_0
  wire :clsp_ctrl_sparc_en_nxt_1_1
  wire :clsp_ctrl_sparc_en_nxt_2_2
  wire :clsp_ctrl_sparc_en_nxt_3_3
  wire :clsp_ctrl_sparc_en_nxt_4_4
  wire :clsp_ctrl_sparc_en_nxt_5_5
  wire :clsp_ctrl_sparc_en_nxt_6_6
  wire :clsp_ctrl_sparc_en_nxt_7_7

  instance :u_rstctrl_disclk_dly, DffNs, SIZE: 1
  port :u_rstctrl_disclk_dly_din => [:u_rstctrl_disclk_dly, :din]
  port :cmp_clk => [:u_rstctrl_disclk_dly, :clk]
  port [:u_rstctrl_disclk_dly, :q] => :rstctrl_disclk_cl_dly_l

  instance :u_rstctrl_enclk_dly, DffNs, SIZE: 1
  port :rstctrl_enclk_cl => [:u_rstctrl_enclk_dly, :din]
  port :cmp_clk => [:u_rstctrl_enclk_dly, :clk]
  port [:u_rstctrl_enclk_dly, :q] => :rstctrl_enclk_cl_dly

  instance :u_rstctrl_enclk_dly_l, DffNs, SIZE: 1
  port :u_rstctrl_enclk_dly_l_din => [:u_rstctrl_enclk_dly_l, :din]
  port :cmp_clk => [:u_rstctrl_enclk_dly_l, :clk]
  port [:u_rstctrl_enclk_dly_l, :q] => :rstctrl_enclk_cl_dly_l

  instance :u_stop_id_vld_1sht, DffNs, SIZE: 1
  port :u_stop_id_vld_1sht_din => [:u_stop_id_vld_1sht, :din]
  port :cmp_clk => [:u_stop_id_vld_1sht, :clk]
  port [:u_stop_id_vld_1sht, :q] => :stop_id_vld_cl_dly_l

  instance :u_stop_id_vld_1sht_dly, DffNs, SIZE: 1
  port :stop_id_vld_1sht => [:u_stop_id_vld_1sht_dly, :din]
  port :cmp_clk => [:u_stop_id_vld_1sht_dly, :clk]
  port [:u_stop_id_vld_1sht_dly, :q] => :stop_id_vld_1sht_dly

  instance :u_stop_id_vld_1sht_dly2, DffNs, SIZE: 1
  port :stop_id_vld_1sht_dly => [:u_stop_id_vld_1sht_dly2, :din]
  port :cmp_clk => [:u_stop_id_vld_1sht_dly2, :clk]
  port [:u_stop_id_vld_1sht_dly2, :q] => :stop_id_vld_1sht_dly2

  instance :u_stop_id_decoded_cl, DffrlAsyncNs186, SIZE: 31
  port :stop_id_decoded_cl_nxt => [:u_stop_id_decoded_cl, :din]
  port :cmp_clk => [:u_stop_id_decoded_cl, :clk]
  port :io_pwron_rst_l => [:u_stop_id_decoded_cl, :rst_l]
  port [:u_stop_id_decoded_cl, :q] => :stop_id_decoded_cl

  instance :u_wr_state_pending, DffrlAsyncNs, SIZE: 1
  port :wr_state_pending_nxt => [:u_wr_state_pending, :din]
  port :cmp_clk => [:u_wr_state_pending, :clk]
  port :io_pwron_rst_l => [:u_wr_state_pending, :rst_l]
  port [:u_wr_state_pending, :q] => :wr_state_pending

  instance :u_ctu_io_j_err_cl, DffNs, SIZE: 1
  port :eco6526_dbg_trig_nxt => [:u_ctu_io_j_err_cl, :din]
  port :cmp_clk => [:u_ctu_io_j_err_cl, :clk]
  port [:u_ctu_io_j_err_cl, :q] => :dbg_trig

  instance :u_dbg_trig_dly, DffNs, SIZE: 1
  port :u_dbg_trig_dly_din => [:u_dbg_trig_dly, :din]
  port :cmp_clk => [:u_dbg_trig_dly, :clk]
  port [:u_dbg_trig_dly, :q] => :dbg_trig_dly_l

  instance :u_clk_dcnt_dn, DffrlNs20, SIZE: 1
  port :clk_dcnt_dn_nxt => [:u_clk_dcnt_dn, :din]
  port :cmp_clk => [:u_clk_dcnt_dn, :clk]
  port :start_clk_cl => [:u_clk_dcnt_dn, :rst_l]
  port [:u_clk_dcnt_dn, :q] => :clk_dcnt_dn

  instance :u_clk_dcnt, DffrlNs187, SIZE: 7
  port :clk_dcnt_nxt => [:u_clk_dcnt, :din]
  port :cmp_clk => [:u_clk_dcnt, :clk]
  port :start_clk_cl => [:u_clk_dcnt, :rst_l]
  port [:u_clk_dcnt, :q] => :clk_dcnt

  instance :u_dbg_trig_en, DffrlNs20, SIZE: 1
  port :dbg_trig_en_nxt => [:u_dbg_trig_en, :din]
  port :cmp_clk => [:u_dbg_trig_en, :clk]
  port :start_clk_cl => [:u_dbg_trig_en, :rst_l]
  port [:u_dbg_trig_en, :q] => :dbg_trig_en

  instance :u_dbg_trig_stop_clk, DffrlNs20, SIZE: 1
  port :dbg_trig_stop_clk_nxt => [:u_dbg_trig_stop_clk, :din]
  port :cmp_clk => [:u_dbg_trig_stop_clk, :clk]
  port :start_clk_cl => [:u_dbg_trig_stop_clk, :rst_l]
  port [:u_dbg_trig_stop_clk, :q] => :dbg_trig_stop_clk

  instance :u_dbg_trig_cnt, DffrlNs188, SIZE: 5
  port :dbg_trig_cnt_nxt => [:u_dbg_trig_cnt, :din]
  port :cmp_clk => [:u_dbg_trig_cnt, :clk]
  port :start_clk_cl => [:u_dbg_trig_cnt, :rst_l]
  port [:u_dbg_trig_cnt, :q] => :u_dbg_trig_cnt_q

  instance :u_seq_dn, DffrlNs20, SIZE: 1
  port :seq_dn_nxt => [:u_seq_dn, :din]
  port :cmp_clk => [:u_seq_dn, :clk]
  port :start_clk_cl => [:u_seq_dn, :rst_l]
  port [:u_seq_dn, :q] => :seq_dn

  instance :u_cluster_cnt, DffrlNs188, SIZE: 5
  port :cluster_cnt_nxt => [:u_cluster_cnt, :din]
  port :cmp_clk => [:u_cluster_cnt, :clk]
  port :start_clk_cl => [:u_cluster_cnt, :rst_l]
  port [:u_cluster_cnt, :q] => :cluster_cnt

  instance :u_clk_start_seq, DffrlNs20, SIZE: 1
  port :clk_start_seq_nxt => [:u_clk_start_seq, :din]
  port :cmp_clk => [:u_clk_start_seq, :clk]
  port :start_clk_cl => [:u_clk_start_seq, :rst_l]
  port [:u_clk_start_seq, :q] => :clk_start_seq

  instance :u_clk_stop_seq, DffrlNs20, SIZE: 1
  port :clk_stop_seq_nxt => [:u_clk_stop_seq, :din]
  port :cmp_clk => [:u_clk_stop_seq, :clk]
  port :start_clk_cl => [:u_clk_stop_seq, :rst_l]
  port [:u_clk_stop_seq, :q] => :clk_stop_seq

  instance :u_clk_stop, DffNs, SIZE: 1
  port :clk_stop_nxt => [:u_clk_stop, :din]
  port :cmp_clk => [:u_clk_stop, :clk]
  port [:u_clk_stop, :q] => :clk_stop

  instance :u_cctrl_start_state_30_1, DffrlNs189, SIZE: 30
  port :u_cctrl_start_state_30_1_din => [:u_cctrl_start_state_30_1, :din]
  port :cmp_clk => [:u_cctrl_start_state_30_1, :clk]
  port :start_clk_cl => [:u_cctrl_start_state_30_1, :rst_l]
  port [:u_cctrl_start_state_30_1, :q] => :u_cctrl_start_state_30_1_q

  instance :u_cctrl_start_state_0, DffslNs, SIZE: 1
  port :u_cctrl_start_state_0_din => [:u_cctrl_start_state_0, :din]
  port :cmp_clk => [:u_cctrl_start_state_0, :clk]
  port :start_clk_cl => [:u_cctrl_start_state_0, :set_l]
  port [:u_cctrl_start_state_0, :q] => :u_cctrl_start_state_0_q

  instance :u_cctrlsm, DffrlNs190, SIZE: 31
  port :nxt_cctrlsm => [:u_cctrlsm, :din]
  port :cmp_clk => [:u_cctrlsm, :clk]
  port :start_clk_cl => [:u_cctrlsm, :rst_l]
  port [:u_cctrlsm, :q] => :cctrlsm

  instance :u_ctu_sparc0_cken, DffrlNs20, SIZE: 1
  port :ctu_sparc0_cken_nxt => [:u_ctu_sparc0_cken, :din]
  port :cmp_clk => [:u_ctu_sparc0_cken, :clk]
  port :start_clk_cl => [:u_ctu_sparc0_cken, :rst_l]
  port [:u_ctu_sparc0_cken, :q] => :ctu_sparc0_cken_cl

  instance :u_ctu_sparc1_cken, DffrlNs20, SIZE: 1
  port :ctu_sparc1_cken_nxt => [:u_ctu_sparc1_cken, :din]
  port :cmp_clk => [:u_ctu_sparc1_cken, :clk]
  port :start_clk_cl => [:u_ctu_sparc1_cken, :rst_l]
  port [:u_ctu_sparc1_cken, :q] => :ctu_sparc1_cken_cl

  instance :u_ctu_sparc2_cken, DffrlNs20, SIZE: 1
  port :ctu_sparc2_cken_nxt => [:u_ctu_sparc2_cken, :din]
  port :cmp_clk => [:u_ctu_sparc2_cken, :clk]
  port :start_clk_cl => [:u_ctu_sparc2_cken, :rst_l]
  port [:u_ctu_sparc2_cken, :q] => :ctu_sparc2_cken_cl

  instance :u_ctu_sparc3_cken, DffrlNs20, SIZE: 1
  port :ctu_sparc3_cken_nxt => [:u_ctu_sparc3_cken, :din]
  port :cmp_clk => [:u_ctu_sparc3_cken, :clk]
  port :start_clk_cl => [:u_ctu_sparc3_cken, :rst_l]
  port [:u_ctu_sparc3_cken, :q] => :ctu_sparc3_cken_cl

  instance :u_ctu_sparc4_cken, DffrlNs20, SIZE: 1
  port :ctu_sparc4_cken_nxt => [:u_ctu_sparc4_cken, :din]
  port :cmp_clk => [:u_ctu_sparc4_cken, :clk]
  port :start_clk_cl => [:u_ctu_sparc4_cken, :rst_l]
  port [:u_ctu_sparc4_cken, :q] => :ctu_sparc4_cken_cl

  instance :u_ctu_sparc5_cken, DffrlNs20, SIZE: 1
  port :ctu_sparc5_cken_nxt => [:u_ctu_sparc5_cken, :din]
  port :cmp_clk => [:u_ctu_sparc5_cken, :clk]
  port :start_clk_cl => [:u_ctu_sparc5_cken, :rst_l]
  port [:u_ctu_sparc5_cken, :q] => :ctu_sparc5_cken_cl

  instance :u_ctu_sparc6_cken, DffrlNs20, SIZE: 1
  port :ctu_sparc6_cken_nxt => [:u_ctu_sparc6_cken, :din]
  port :cmp_clk => [:u_ctu_sparc6_cken, :clk]
  port :start_clk_cl => [:u_ctu_sparc6_cken, :rst_l]
  port [:u_ctu_sparc6_cken, :q] => :ctu_sparc6_cken_cl

  instance :u_ctu_sparc7_cken, DffrlNs20, SIZE: 1
  port :ctu_sparc7_cken_nxt => [:u_ctu_sparc7_cken, :din]
  port :cmp_clk => [:u_ctu_sparc7_cken, :clk]
  port :start_clk_cl => [:u_ctu_sparc7_cken, :rst_l]
  port [:u_ctu_sparc7_cken, :q] => :ctu_sparc7_cken_cl

  instance :u_ctu_scdata0_cken, DffrlNs20, SIZE: 1
  port :ctu_scdata0_cken_nxt => [:u_ctu_scdata0_cken, :din]
  port :cmp_clk => [:u_ctu_scdata0_cken, :clk]
  port :start_clk_cl => [:u_ctu_scdata0_cken, :rst_l]
  port [:u_ctu_scdata0_cken, :q] => :ctu_scdata0_cken_cl

  instance :u_ctu_scdata1_cken, DffrlNs20, SIZE: 1
  port :ctu_scdata1_cken_nxt => [:u_ctu_scdata1_cken, :din]
  port :cmp_clk => [:u_ctu_scdata1_cken, :clk]
  port :start_clk_cl => [:u_ctu_scdata1_cken, :rst_l]
  port [:u_ctu_scdata1_cken, :q] => :ctu_scdata1_cken_cl

  instance :u_ctu_scdata2_cken, DffrlNs20, SIZE: 1
  port :ctu_scdata2_cken_nxt => [:u_ctu_scdata2_cken, :din]
  port :cmp_clk => [:u_ctu_scdata2_cken, :clk]
  port :start_clk_cl => [:u_ctu_scdata2_cken, :rst_l]
  port [:u_ctu_scdata2_cken, :q] => :ctu_scdata2_cken_cl

  instance :u_ctu_scdata3_cken, DffrlNs20, SIZE: 1
  port :ctu_scdata3_cken_nxt => [:u_ctu_scdata3_cken, :din]
  port :cmp_clk => [:u_ctu_scdata3_cken, :clk]
  port :start_clk_cl => [:u_ctu_scdata3_cken, :rst_l]
  port [:u_ctu_scdata3_cken, :q] => :ctu_scdata3_cken_cl

  instance :u_ctu_sctag0_cken, DffrlNs20, SIZE: 1
  port :ctu_sctag0_cken_nxt => [:u_ctu_sctag0_cken, :din]
  port :cmp_clk => [:u_ctu_sctag0_cken, :clk]
  port :start_clk_cl => [:u_ctu_sctag0_cken, :rst_l]
  port [:u_ctu_sctag0_cken, :q] => :ctu_sctag0_cken_cl

  instance :u_ctu_sctag1_cken, DffrlNs20, SIZE: 1
  port :ctu_sctag1_cken_nxt => [:u_ctu_sctag1_cken, :din]
  port :cmp_clk => [:u_ctu_sctag1_cken, :clk]
  port :start_clk_cl => [:u_ctu_sctag1_cken, :rst_l]
  port [:u_ctu_sctag1_cken, :q] => :ctu_sctag1_cken_cl

  instance :u_ctu_sctag2_cken, DffrlNs20, SIZE: 1
  port :ctu_sctag2_cken_nxt => [:u_ctu_sctag2_cken, :din]
  port :cmp_clk => [:u_ctu_sctag2_cken, :clk]
  port :start_clk_cl => [:u_ctu_sctag2_cken, :rst_l]
  port [:u_ctu_sctag2_cken, :q] => :ctu_sctag2_cken_cl

  instance :u_ctu_sctag3_cken, DffrlNs20, SIZE: 1
  port :ctu_sctag3_cken_nxt => [:u_ctu_sctag3_cken, :din]
  port :cmp_clk => [:u_ctu_sctag3_cken, :clk]
  port :start_clk_cl => [:u_ctu_sctag3_cken, :rst_l]
  port [:u_ctu_sctag3_cken, :q] => :ctu_sctag3_cken_cl

  instance :u_ctu_dram02_cken, DffrlNs20, SIZE: 1
  port :ctu_dram02_cken_nxt => [:u_ctu_dram02_cken, :din]
  port :cmp_clk => [:u_ctu_dram02_cken, :clk]
  port :start_clk_cl => [:u_ctu_dram02_cken, :rst_l]
  port [:u_ctu_dram02_cken, :q] => :ctu_dram02_cken_cl

  instance :u_ctu_dram13_cken, DffrlNs20, SIZE: 1
  port :ctu_dram13_cken_nxt => [:u_ctu_dram13_cken, :din]
  port :cmp_clk => [:u_ctu_dram13_cken, :clk]
  port :start_clk_cl => [:u_ctu_dram13_cken, :rst_l]
  port [:u_ctu_dram13_cken, :q] => :ctu_dram13_cken_cl

  instance :u_ctu_ccx_cken, DffrlNs20, SIZE: 1
  port :ctu_ccx_cken_nxt => [:u_ctu_ccx_cken, :din]
  port :cmp_clk => [:u_ctu_ccx_cken, :clk]
  port :start_clk_cl => [:u_ctu_ccx_cken, :rst_l]
  port [:u_ctu_ccx_cken, :q] => :ctu_ccx_cken_cl

  instance :u_ctu_fpu_cken, DffrlNs20, SIZE: 1
  port :ctu_fpu_cken_nxt => [:u_ctu_fpu_cken, :din]
  port :cmp_clk => [:u_ctu_fpu_cken, :clk]
  port :start_clk_cl => [:u_ctu_fpu_cken, :rst_l]
  port [:u_ctu_fpu_cken, :q] => :ctu_fpu_cken_cl

  instance :u_ctu_ddr0_cken, DffrlNs20, SIZE: 1
  port :ctu_ddr0_cken_nxt => [:u_ctu_ddr0_cken, :din]
  port :cmp_clk => [:u_ctu_ddr0_cken, :clk]
  port :start_clk_cl => [:u_ctu_ddr0_cken, :rst_l]
  port [:u_ctu_ddr0_cken, :q] => :ctu_ddr0_cken_cl

  instance :u_ctu_ddr1_cken, DffrlNs20, SIZE: 1
  port :ctu_ddr1_cken_nxt => [:u_ctu_ddr1_cken, :din]
  port :cmp_clk => [:u_ctu_ddr1_cken, :clk]
  port :start_clk_cl => [:u_ctu_ddr1_cken, :rst_l]
  port [:u_ctu_ddr1_cken, :q] => :ctu_ddr1_cken_cl

  instance :u_ctu_ddr2_cken, DffrlNs20, SIZE: 1
  port :ctu_ddr2_cken_nxt => [:u_ctu_ddr2_cken, :din]
  port :cmp_clk => [:u_ctu_ddr2_cken, :clk]
  port :start_clk_cl => [:u_ctu_ddr2_cken, :rst_l]
  port [:u_ctu_ddr2_cken, :q] => :ctu_ddr2_cken_cl

  instance :u_ctu_ddr3_cken, DffrlNs20, SIZE: 1
  port :ctu_ddr3_cken_nxt => [:u_ctu_ddr3_cken, :din]
  port :cmp_clk => [:u_ctu_ddr3_cken, :clk]
  port :start_clk_cl => [:u_ctu_ddr3_cken, :rst_l]
  port [:u_ctu_ddr3_cken, :q] => :ctu_ddr3_cken_cl

  instance :u_ctu_jbi_cken, DffrlNs20, SIZE: 1
  port :ctu_jbi_cken_nxt => [:u_ctu_jbi_cken, :din]
  port :cmp_clk => [:u_ctu_jbi_cken, :clk]
  port :start_clk_cl => [:u_ctu_jbi_cken, :rst_l]
  port [:u_ctu_jbi_cken, :q] => :ctu_jbi_cken_cl

  instance :u_ctu_jbusr_cken, DffslAsyncNs169, SIZE: 1
  port :ctu_jbusr_cken_cl_nxt => [:u_ctu_jbusr_cken, :din]
  port :cmp_clk => [:u_ctu_jbusr_cken, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbusr_cken, :set_l]
  port [:u_ctu_jbusr_cken, :q] => :ctu_jbusr_cken_cl

  instance :u_ctu_jbusl_cken, DffslAsyncNs169, SIZE: 1
  port :ctu_jbusl_cken_cl_nxt => [:u_ctu_jbusl_cken, :din]
  port :cmp_clk => [:u_ctu_jbusl_cken, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbusl_cken, :set_l]
  port [:u_ctu_jbusl_cken, :q] => :ctu_jbusl_cken_cl

  instance :u_ctu_iob_cken, DffrlNs20, SIZE: 1
  port :ctu_iob_cken_nxt => [:u_ctu_iob_cken, :din]
  port :cmp_clk => [:u_ctu_iob_cken, :clk]
  port :start_clk_cl => [:u_ctu_iob_cken, :rst_l]
  port [:u_ctu_iob_cken, :q] => :ctu_iob_cken_cl

  instance :u_ctu_efc_cken, DffrlNs20, SIZE: 1
  port :ctu_efc_cken_nxt => [:u_ctu_efc_cken, :din]
  port :cmp_clk => [:u_ctu_efc_cken, :clk]
  port :start_clk_cl => [:u_ctu_efc_cken, :rst_l]
  port [:u_ctu_efc_cken, :q] => :ctu_efc_cken_cl

  instance :u_ctu_dbg_cken, DffslAsyncNs169, SIZE: 1
  port :ctu_dbg_cken_cl_nxt => [:u_ctu_dbg_cken, :din]
  port :cmp_clk => [:u_ctu_dbg_cken, :clk]
  port :io_pwron_rst_l => [:u_ctu_dbg_cken, :set_l]
  port [:u_ctu_dbg_cken, :q] => :ctu_dbg_cken_cl

  instance :u_ctu_misc_cken, DffslAsyncNs169, SIZE: 1
  port :ctu_misc_cken_cl_nxt => [:u_ctu_misc_cken, :din]
  port :cmp_clk => [:u_ctu_misc_cken, :clk]
  port :io_pwron_rst_l => [:u_ctu_misc_cken, :set_l]
  port [:u_ctu_misc_cken, :q] => :ctu_misc_cken_cl

  instance :u_clkctrl_dn_cl, DffrlNs20, SIZE: 1
  port :clkctrl_dn_cl_nxt => [:u_clkctrl_dn_cl, :din]
  port :cmp_clk => [:u_clkctrl_dn_cl, :clk]
  port :start_clk_cl => [:u_clkctrl_dn_cl, :rst_l]
  port [:u_clkctrl_dn_cl, :q] => :clkctrl_dn_cl

  instance :u_cctrl_enable, DffrlNs20, SIZE: 1
  port :cctrl_enable_nxt => [:u_cctrl_enable, :din]
  port :cmp_clk => [:u_cctrl_enable, :clk]
  port :start_clk_cl => [:u_cctrl_enable, :rst_l]
  port [:u_cctrl_enable, :q] => :cctrl_enable

  instance :u_cctrl_enable_dly, DffNs, SIZE: 1
  port :cctrl_enable => [:u_cctrl_enable_dly, :din]
  port :cmp_clk => [:u_cctrl_enable_dly, :clk]
  port [:u_cctrl_enable_dly, :q] => :cctrl_enable_dly

  instance :u_clsp_ctrl_ossdis_cl_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_ossdis_nxt => [:u_clsp_ctrl_ossdis_cl_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_ossdis_cl_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_ossdis_cl_ff, :set_l]
  port [:u_clsp_ctrl_ossdis_cl_ff, :q] => :clsp_ctrl_ossdis_cl

  instance :u_clsp_ctrl_clkdis_cl_ff, DffrlAsyncNs, SIZE: 1
  port :clsp_ctrl_clkdis_nxt => [:u_clsp_ctrl_clkdis_cl_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_clkdis_cl_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_clkdis_cl_ff, :rst_l]
  port [:u_clsp_ctrl_clkdis_cl_ff, :q] => :clsp_ctrl_clkdis_cl

  instance :u_clsp_ctrl_srarm_cl_ff, DffrlAsyncNs, SIZE: 1
  port :clsp_ctrl_srarm_nxt => [:u_clsp_ctrl_srarm_cl_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_srarm_cl_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_srarm_cl_ff, :rst_l]
  port [:u_clsp_ctrl_srarm_cl_ff, :q] => :clsp_ctrl_srarm_cl

  instance :u_clsp_ctrl_clkstop_dly, DffslAsyncNs191, SIZE: 7
  port :clsp_ctrl_clkstop_dly_nxt => [:u_clsp_ctrl_clkstop_dly, :din]
  port :cmp_clk => [:u_clsp_ctrl_clkstop_dly, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_clkstop_dly, :set_l]
  port [:u_clsp_ctrl_clkstop_dly, :q] => :clsp_ctrl_clkstop_dly_cl

  instance :u_clsp_ctrl_misc_en_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_misc_en_nxt => [:u_clsp_ctrl_misc_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_misc_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_misc_en_ff, :set_l]
  port [:u_clsp_ctrl_misc_en_ff, :q] => :clsp_ctrl_misc_en_cl

  instance :u_clsp_ctrl_efc_en_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_efc_en_nxt => [:u_clsp_ctrl_efc_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_efc_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_efc_en_ff, :set_l]
  port [:u_clsp_ctrl_efc_en_ff, :q] => :clsp_ctrl_efc_en_cl

  instance :u_clsp_ctrl_dbg_en_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_dbg_en_nxt => [:u_clsp_ctrl_dbg_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_dbg_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_dbg_en_ff, :set_l]
  port [:u_clsp_ctrl_dbg_en_ff, :q] => :clsp_ctrl_dbg_en_cl

  instance :u_clsp_ctrl_iob_en_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_iob_en_nxt => [:u_clsp_ctrl_iob_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_iob_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_iob_en_ff, :set_l]
  port [:u_clsp_ctrl_iob_en_ff, :q] => :clsp_ctrl_iob_en_cl

  instance :u_clsp_ctrl_jbusr_en_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_jbusr_en_nxt => [:u_clsp_ctrl_jbusr_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_jbusr_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_jbusr_en_ff, :set_l]
  port [:u_clsp_ctrl_jbusr_en_ff, :q] => :clsp_ctrl_jbusr_en_cl

  instance :u_clsp_ctrl_jbusl_en_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_jbusl_en_nxt => [:u_clsp_ctrl_jbusl_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_jbusl_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_jbusl_en_ff, :set_l]
  port [:u_clsp_ctrl_jbusl_en_ff, :q] => :clsp_ctrl_jbusl_en_cl

  instance :u_clsp_ctrl_jbi_en_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_jbi_en_nxt => [:u_clsp_ctrl_jbi_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_jbi_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_jbi_en_ff, :set_l]
  port [:u_clsp_ctrl_jbi_en_ff, :q] => :clsp_ctrl_jbi_en_cl

  instance :u_clsp_ctrl_ddr_en_ff, DffslAsyncNs192, SIZE: 4
  port :clsp_ctrl_ddr_en_nxt => [:u_clsp_ctrl_ddr_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_ddr_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_ddr_en_ff, :set_l]
  port [:u_clsp_ctrl_ddr_en_ff, :q] => :clsp_ctrl_ddr_en_cl

  instance :u_clsp_ctrl_fpu_en_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_fpu_en_nxt => [:u_clsp_ctrl_fpu_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_fpu_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_fpu_en_ff, :set_l]
  port [:u_clsp_ctrl_fpu_en_ff, :q] => :clsp_ctrl_fpu_en_cl

  instance :u_clsp_ctrl_ccx_en_ff, DffslAsyncNs169, SIZE: 1
  port :clsp_ctrl_ccx_en_nxt => [:u_clsp_ctrl_ccx_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_ccx_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_ccx_en_ff, :set_l]
  port [:u_clsp_ctrl_ccx_en_ff, :q] => :clsp_ctrl_ccx_en_cl

  instance :u_clsp_ctrl_dram_en_ff, DffslAsyncNs184, SIZE: 2
  port :clsp_ctrl_dram_en_nxt => [:u_clsp_ctrl_dram_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_dram_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_dram_en_ff, :set_l]
  port [:u_clsp_ctrl_dram_en_ff, :q] => :clsp_ctrl_dram_en_cl

  instance :u_clsp_ctrl_sctag_en_ff, DffslAsyncNs192, SIZE: 4
  port :clsp_ctrl_sctag_en_nxt => [:u_clsp_ctrl_sctag_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_sctag_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_sctag_en_ff, :set_l]
  port [:u_clsp_ctrl_sctag_en_ff, :q] => :clsp_ctrl_sctag_en_cl

  instance :u_clsp_ctrl_scdata_en_ff, DffslAsyncNs192, SIZE: 4
  port :clsp_ctrl_scdata_en_nxt => [:u_clsp_ctrl_scdata_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_scdata_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_scdata_en_ff, :set_l]
  port [:u_clsp_ctrl_scdata_en_ff, :q] => :clsp_ctrl_scdata_en_cl

  instance :u_clsp_ctrl_sparc_en_ff, DffslAsyncNs193, SIZE: 8
  port :clsp_ctrl_sparc_en_nxt => [:u_clsp_ctrl_sparc_en_ff, :din]
  port :cmp_clk => [:u_clsp_ctrl_sparc_en_ff, :clk]
  port :io_pwron_rst_l => [:u_clsp_ctrl_sparc_en_ff, :set_l]
  port [:u_clsp_ctrl_sparc_en_ff, :q] => :clsp_ctrl_sparc_en_cl

  instance :u_rd_clkctrl_reg_1sht, DffNs, SIZE: 1
  port :u_rd_clkctrl_reg_1sht_din => [:u_rd_clkctrl_reg_1sht, :din]
  port :cmp_clk => [:u_rd_clkctrl_reg_1sht, :clk]
  port [:u_rd_clkctrl_reg_1sht, :q] => :rd_clkctrl_reg_cl_dly_l

  instance :u_clsp_ctrl_rd_bus, DffrleNs194, SIZE: 64
  port :clsp_ctrl_rd_bus_nxt => [:u_clsp_ctrl_rd_bus, :din]
  port :start_clk_cl => [:u_clsp_ctrl_rd_bus, :rst_l]
  port :rd_clkctrl_reg_1sht => [:u_clsp_ctrl_rd_bus, :en]
  port :cmp_clk => [:u_clsp_ctrl_rd_bus, :clk]
  port [:u_clsp_ctrl_rd_bus, :q] => :clsp_ctrl_rd_bus_cl

  behavior do
    rstctrl_disclk_tr <= (rstctrl_disclk_cl & rstctrl_disclk_cl_dly_l)
    rstctrl_enclk_tr <= (rstctrl_enclk_cl_dly & rstctrl_enclk_cl_dly_l)
    stop_id_vld_1sht <= (stop_id_vld_cl & stop_id_vld_cl_dly_l)
    stop_id_decoded_cl_nxt <= mux(stop_id_vld_1sht_dly, stop_id_decoded, stop_id_decoded_cl)
    _wr_state_pending_nxt_1 = mux((stop_id_vld_1sht & cctrl_enable), lit(1, width: 1), mux((~cctrl_enable), lit(0, width: 1), wr_state_pending))
    wr_state_pending_nxt <= (_wr_state_pending_nxt_1 & start_clk_cl)
    _dbg_trig_nxt_2 = ((((sctag0_ctu_tr_cl | sctag1_ctu_tr_cl) | sctag2_ctu_tr_cl) | sctag3_ctu_tr_cl) | dram02_ctu_tr_cl)
    dbg_trig_nxt <= (((((_dbg_trig_nxt_2 | dram13_ctu_tr_cl) | iob_ctu_l2_tr_cl) | iob_ctu_tr_cl) | jbi_ctu_tr_cl) & start_clk_cl)
    eco6526_dbg_trig_nxt <= (dbg_trig_nxt | (dbg_trig & (~jbus_tx_sync)))
    dbg_trig_1sht <= ((dbg_trig & dbg_trig_dly_l) & clsp_ctrl_clkdis_cl)
    ctu_io_j_err_cl <= dbg_trig
    clk_start_cnt_dn <= (clk_dcnt == lit(126, width: 7))
    clk_stop_cnt_dn <= (clk_dcnt == clsp_ctrl_clkstop_dly_cl)
    clk_dcnt_dn_nxt <= mux(clk_stop_seq, clk_stop_cnt_dn, clk_start_cnt_dn)
    _clk_dcnt_nxt_3 = mux((cctrl_enable_dly & reduce_or(cluster_cnt)), (clk_dcnt + lit(1, width: 7)).resize(7), clk_dcnt)
    clk_dcnt_nxt <= mux((physical_accelerate & (clk_dcnt == lit(1, width: 7))), lit(126, width: 7), mux(clk_dcnt_dn, lit(0, width: 7), _clk_dcnt_nxt_3))
    dbg_trig_en_nxt <= mux(((~clsp_ctrl_clkdis_cl) | dbg_trig_stop_clk_nxt), lit(0, width: 1), mux(dbg_trig_1sht, lit(1, width: 1), dbg_trig_en))
    dbg_trig_cnt_nxt <= mux(dbg_trig_en, (dbg_trig_cnt + lit(1, width: 5)).resize(5), mux(dbg_trig_1sht, lit(0, width: 5), dbg_trig_cnt))
    dbg_trig_stop_clk_nxt <= (((dbg_trig_cnt == dbgtrig_dly_cnt_val_cl) & clsp_ctrl_clkdis_cl) & dbg_trig_en)
    cluster_cnt_nxt <= mux(cctrl_enable_1st_sht, lit(30, width: 5), mux((reduce_or(cluster_cnt) & clk_dcnt_dn), (cluster_cnt - lit(1, width: 5)), cluster_cnt))
    seq_dn_nxt <= ((~reduce_or(cluster_cnt[4..1])) & clk_dcnt_dn)
    clk_start_seq_nxt <= mux(rstctrl_enclk_tr, lit(1, width: 1), mux(seq_dn, lit(0, width: 1), clk_start_seq))
    clk_stop_seq_nxt <= mux(((dbg_trig_stop_clk & (~clsp_ctrl_ossdis_cl)) | rstctrl_disclk_tr), lit(1, width: 1), mux(seq_dn, lit(0, width: 1), clk_stop_seq))
    clk_stop_nxt <= ((dbg_trig_stop_clk & clsp_ctrl_ossdis_cl) & (~rstctrl_disclk_cl))
    cctrl_state_ld <= ((wr_state_pending | stop_id_vld_1sht_dly2) & (~cctrl_enable_dly))
    nxt_cctrl_start_state <= mux(cctrl_state_ld, stop_id_decoded_cl, cctrl_start_state)
    _nxt_cctrlsm_4 = mux(((~seq_dn) & clk_dcnt_dn), (cctrlsm | cat(cctrlsm[29..0], cctrlsm[30])), mux(seq_dn, lit(0, width: 31), cctrlsm))
    nxt_cctrlsm <= mux(cctrl_enable_1st_sht, cctrl_start_state, _nxt_cctrlsm_4)
    _ctu_sparc0_cken_nxt_5 = (((clk_start_seq & clsp_ctrl_sparc_en_cl[0]) & cctrlsm[0]) | (clsp_ctrl_sparc_en_cl[0] & creg_cken_vld_cl))
    _ctu_sparc0_cken_nxt_6 = (((clk_stop_seq & cctrlsm[0]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sparc_en_cl[0]) & creg_cken_vld_cl))
    ctu_sparc0_cken_nxt <= mux(_ctu_sparc0_cken_nxt_5, lit(1, width: 1), mux(_ctu_sparc0_cken_nxt_6, lit(0, width: 1), ctu_sparc0_cken_cl))
    _ctu_sparc1_cken_nxt_7 = (((clk_start_seq & clsp_ctrl_sparc_en_cl[1]) & cctrlsm[1]) | (clsp_ctrl_sparc_en_cl[1] & creg_cken_vld_cl))
    _ctu_sparc1_cken_nxt_8 = (((clk_stop_seq & cctrlsm[1]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sparc_en_cl[1]) & creg_cken_vld_cl))
    ctu_sparc1_cken_nxt <= mux(_ctu_sparc1_cken_nxt_7, lit(1, width: 1), mux(_ctu_sparc1_cken_nxt_8, lit(0, width: 1), ctu_sparc1_cken_cl))
    _ctu_sparc2_cken_nxt_9 = (((clk_start_seq & clsp_ctrl_sparc_en_cl[2]) & cctrlsm[2]) | (clsp_ctrl_sparc_en_cl[2] & creg_cken_vld_cl))
    _ctu_sparc2_cken_nxt_10 = (((clk_stop_seq & cctrlsm[2]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sparc_en_cl[2]) & creg_cken_vld_cl))
    ctu_sparc2_cken_nxt <= mux(_ctu_sparc2_cken_nxt_9, lit(1, width: 1), mux(_ctu_sparc2_cken_nxt_10, lit(0, width: 1), ctu_sparc2_cken_cl))
    _ctu_sparc3_cken_nxt_11 = (((clk_start_seq & clsp_ctrl_sparc_en_cl[3]) & cctrlsm[3]) | (clsp_ctrl_sparc_en_cl[3] & creg_cken_vld_cl))
    _ctu_sparc3_cken_nxt_12 = (((clk_stop_seq & cctrlsm[3]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sparc_en_cl[3]) & creg_cken_vld_cl))
    ctu_sparc3_cken_nxt <= mux(_ctu_sparc3_cken_nxt_11, lit(1, width: 1), mux(_ctu_sparc3_cken_nxt_12, lit(0, width: 1), ctu_sparc3_cken_cl))
    _ctu_sparc4_cken_nxt_13 = (((clk_start_seq & clsp_ctrl_sparc_en_cl[4]) & cctrlsm[4]) | (clsp_ctrl_sparc_en_cl[4] & creg_cken_vld_cl))
    _ctu_sparc4_cken_nxt_14 = (((clk_stop_seq & cctrlsm[4]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sparc_en_cl[4]) & creg_cken_vld_cl))
    ctu_sparc4_cken_nxt <= mux(_ctu_sparc4_cken_nxt_13, lit(1, width: 1), mux(_ctu_sparc4_cken_nxt_14, lit(0, width: 1), ctu_sparc4_cken_cl))
    _ctu_sparc5_cken_nxt_15 = (((clk_start_seq & clsp_ctrl_sparc_en_cl[5]) & cctrlsm[5]) | (clsp_ctrl_sparc_en_cl[5] & creg_cken_vld_cl))
    _ctu_sparc5_cken_nxt_16 = (((clk_stop_seq & cctrlsm[5]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sparc_en_cl[5]) & creg_cken_vld_cl))
    ctu_sparc5_cken_nxt <= mux(_ctu_sparc5_cken_nxt_15, lit(1, width: 1), mux(_ctu_sparc5_cken_nxt_16, lit(0, width: 1), ctu_sparc5_cken_cl))
    _ctu_sparc6_cken_nxt_17 = (((clk_start_seq & clsp_ctrl_sparc_en_cl[6]) & cctrlsm[6]) | (clsp_ctrl_sparc_en_cl[6] & creg_cken_vld_cl))
    _ctu_sparc6_cken_nxt_18 = (((clk_stop_seq & cctrlsm[6]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sparc_en_cl[6]) & creg_cken_vld_cl))
    ctu_sparc6_cken_nxt <= mux(_ctu_sparc6_cken_nxt_17, lit(1, width: 1), mux(_ctu_sparc6_cken_nxt_18, lit(0, width: 1), ctu_sparc6_cken_cl))
    _ctu_sparc7_cken_nxt_19 = (((clk_start_seq & clsp_ctrl_sparc_en_cl[7]) & cctrlsm[7]) | (clsp_ctrl_sparc_en_cl[7] & creg_cken_vld_cl))
    _ctu_sparc7_cken_nxt_20 = (((clk_stop_seq & cctrlsm[7]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sparc_en_cl[7]) & creg_cken_vld_cl))
    ctu_sparc7_cken_nxt <= mux(_ctu_sparc7_cken_nxt_19, lit(1, width: 1), mux(_ctu_sparc7_cken_nxt_20, lit(0, width: 1), ctu_sparc7_cken_cl))
    _ctu_scdata0_cken_nxt_21 = (((clk_start_seq & clsp_ctrl_scdata_en_cl[0]) & cctrlsm[8]) | (clsp_ctrl_scdata_en_cl[0] & creg_cken_vld_cl))
    _ctu_scdata0_cken_nxt_22 = (((clk_stop_seq & cctrlsm[8]) & rstctrl_disclk_cl) | ((~clsp_ctrl_scdata_en_cl[0]) & creg_cken_vld_cl))
    ctu_scdata0_cken_nxt <= mux(_ctu_scdata0_cken_nxt_21, lit(1, width: 1), mux(_ctu_scdata0_cken_nxt_22, lit(0, width: 1), ctu_scdata0_cken_cl))
    _ctu_scdata1_cken_nxt_23 = (((clk_start_seq & clsp_ctrl_scdata_en_cl[1]) & cctrlsm[9]) | (clsp_ctrl_scdata_en_cl[1] & creg_cken_vld_cl))
    _ctu_scdata1_cken_nxt_24 = (((clk_stop_seq & cctrlsm[9]) & rstctrl_disclk_cl) | ((~clsp_ctrl_scdata_en_cl[1]) & creg_cken_vld_cl))
    ctu_scdata1_cken_nxt <= mux(_ctu_scdata1_cken_nxt_23, lit(1, width: 1), mux(_ctu_scdata1_cken_nxt_24, lit(0, width: 1), ctu_scdata1_cken_cl))
    _ctu_scdata2_cken_nxt_25 = (((clk_start_seq & clsp_ctrl_scdata_en_cl[2]) & cctrlsm[10]) | (clsp_ctrl_scdata_en_cl[2] & creg_cken_vld_cl))
    _ctu_scdata2_cken_nxt_26 = (((clk_stop_seq & cctrlsm[10]) & rstctrl_disclk_cl) | ((~clsp_ctrl_scdata_en_cl[2]) & creg_cken_vld_cl))
    ctu_scdata2_cken_nxt <= mux(_ctu_scdata2_cken_nxt_25, lit(1, width: 1), mux(_ctu_scdata2_cken_nxt_26, lit(0, width: 1), ctu_scdata2_cken_cl))
    _ctu_scdata3_cken_nxt_27 = (((clk_start_seq & clsp_ctrl_scdata_en_cl[3]) & cctrlsm[11]) | (clsp_ctrl_scdata_en_cl[3] & creg_cken_vld_cl))
    _ctu_scdata3_cken_nxt_28 = (((clk_stop_seq & cctrlsm[11]) & rstctrl_disclk_cl) | ((~clsp_ctrl_scdata_en_cl[3]) & creg_cken_vld_cl))
    ctu_scdata3_cken_nxt <= mux(_ctu_scdata3_cken_nxt_27, lit(1, width: 1), mux(_ctu_scdata3_cken_nxt_28, lit(0, width: 1), ctu_scdata3_cken_cl))
    _ctu_sctag0_cken_nxt_29 = (((clk_start_seq & clsp_ctrl_sctag_en_cl[0]) & cctrlsm[12]) | (clsp_ctrl_sctag_en_cl[0] & creg_cken_vld_cl))
    _ctu_sctag0_cken_nxt_30 = (((clk_stop_seq & cctrlsm[12]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sctag_en_cl[0]) & creg_cken_vld_cl))
    ctu_sctag0_cken_nxt <= mux(_ctu_sctag0_cken_nxt_29, lit(1, width: 1), mux(_ctu_sctag0_cken_nxt_30, lit(0, width: 1), ctu_sctag0_cken_cl))
    _ctu_sctag1_cken_nxt_31 = (((clk_start_seq & clsp_ctrl_sctag_en_cl[1]) & cctrlsm[13]) | (clsp_ctrl_sctag_en_cl[1] & creg_cken_vld_cl))
    _ctu_sctag1_cken_nxt_32 = (((clk_stop_seq & cctrlsm[13]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sctag_en_cl[1]) & creg_cken_vld_cl))
    ctu_sctag1_cken_nxt <= mux(_ctu_sctag1_cken_nxt_31, lit(1, width: 1), mux(_ctu_sctag1_cken_nxt_32, lit(0, width: 1), ctu_sctag1_cken_cl))
    _ctu_sctag2_cken_nxt_33 = (((clk_start_seq & clsp_ctrl_sctag_en_cl[2]) & cctrlsm[14]) | (clsp_ctrl_sctag_en_cl[2] & creg_cken_vld_cl))
    _ctu_sctag2_cken_nxt_34 = (((clk_stop_seq & cctrlsm[14]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sctag_en_cl[2]) & creg_cken_vld_cl))
    ctu_sctag2_cken_nxt <= mux(_ctu_sctag2_cken_nxt_33, lit(1, width: 1), mux(_ctu_sctag2_cken_nxt_34, lit(0, width: 1), ctu_sctag2_cken_cl))
    _ctu_sctag3_cken_nxt_35 = (((clk_start_seq & clsp_ctrl_sctag_en_cl[3]) & cctrlsm[15]) | (clsp_ctrl_sctag_en_cl[3] & creg_cken_vld_cl))
    _ctu_sctag3_cken_nxt_36 = (((clk_stop_seq & cctrlsm[15]) & rstctrl_disclk_cl) | ((~clsp_ctrl_sctag_en_cl[3]) & creg_cken_vld_cl))
    ctu_sctag3_cken_nxt <= mux(_ctu_sctag3_cken_nxt_35, lit(1, width: 1), mux(_ctu_sctag3_cken_nxt_36, lit(0, width: 1), ctu_sctag3_cken_cl))
    _ctu_dram02_cken_nxt_37 = (((clk_start_seq & clsp_ctrl_dram_en_cl[0]) & cctrlsm[16]) | (clsp_ctrl_dram_en_cl[0] & creg_cken_vld_cl))
    _ctu_dram02_cken_nxt_38 = (((clk_stop_seq & cctrlsm[16]) & rstctrl_disclk_cl) | ((~clsp_ctrl_dram_en_cl[0]) & creg_cken_vld_cl))
    ctu_dram02_cken_nxt <= mux(_ctu_dram02_cken_nxt_37, lit(1, width: 1), mux(_ctu_dram02_cken_nxt_38, lit(0, width: 1), ctu_dram02_cken_cl))
    _ctu_dram13_cken_nxt_39 = (((clk_start_seq & clsp_ctrl_dram_en_cl[1]) & cctrlsm[17]) | (clsp_ctrl_dram_en_cl[1] & creg_cken_vld_cl))
    _ctu_dram13_cken_nxt_40 = (((clk_stop_seq & cctrlsm[17]) & rstctrl_disclk_cl) | ((~clsp_ctrl_dram_en_cl[1]) & creg_cken_vld_cl))
    ctu_dram13_cken_nxt <= mux(_ctu_dram13_cken_nxt_39, lit(1, width: 1), mux(_ctu_dram13_cken_nxt_40, lit(0, width: 1), ctu_dram13_cken_cl))
    _ctu_ccx_cken_nxt_41 = (((clk_start_seq & clsp_ctrl_ccx_en_cl) & cctrlsm[18]) | (clsp_ctrl_ccx_en_cl & creg_cken_vld_cl))
    _ctu_ccx_cken_nxt_42 = (((clk_stop_seq & cctrlsm[18]) & rstctrl_disclk_cl) | ((~clsp_ctrl_ccx_en_cl) & creg_cken_vld_cl))
    ctu_ccx_cken_nxt <= mux(_ctu_ccx_cken_nxt_41, lit(1, width: 1), mux(_ctu_ccx_cken_nxt_42, lit(0, width: 1), ctu_ccx_cken_cl))
    _ctu_fpu_cken_nxt_43 = (((clk_start_seq & clsp_ctrl_fpu_en_cl) & cctrlsm[19]) | (clsp_ctrl_fpu_en_cl & creg_cken_vld_cl))
    _ctu_fpu_cken_nxt_44 = (((clk_stop_seq & cctrlsm[19]) & rstctrl_disclk_cl) | ((~clsp_ctrl_fpu_en_cl) & creg_cken_vld_cl))
    ctu_fpu_cken_nxt <= mux(_ctu_fpu_cken_nxt_43, lit(1, width: 1), mux(_ctu_fpu_cken_nxt_44, lit(0, width: 1), ctu_fpu_cken_cl))
    _ctu_ddr0_cken_nxt_45 = (((clk_start_seq & clsp_ctrl_ddr_en_cl[0]) & cctrlsm[20]) | (clsp_ctrl_ddr_en_cl[0] & creg_cken_vld_cl))
    _ctu_ddr0_cken_nxt_46 = (((clk_stop_seq & cctrlsm[20]) & rstctrl_disclk_cl) | ((~clsp_ctrl_ddr_en_cl[0]) & creg_cken_vld_cl))
    ctu_ddr0_cken_nxt <= mux(_ctu_ddr0_cken_nxt_45, lit(1, width: 1), mux(_ctu_ddr0_cken_nxt_46, lit(0, width: 1), ctu_ddr0_cken_cl))
    _ctu_ddr1_cken_nxt_47 = (((clk_start_seq & clsp_ctrl_ddr_en_cl[1]) & cctrlsm[21]) | (clsp_ctrl_ddr_en_cl[1] & creg_cken_vld_cl))
    _ctu_ddr1_cken_nxt_48 = (((clk_stop_seq & cctrlsm[21]) & rstctrl_disclk_cl) | ((~clsp_ctrl_ddr_en_cl[1]) & creg_cken_vld_cl))
    ctu_ddr1_cken_nxt <= mux(_ctu_ddr1_cken_nxt_47, lit(1, width: 1), mux(_ctu_ddr1_cken_nxt_48, lit(0, width: 1), ctu_ddr1_cken_cl))
    _ctu_ddr2_cken_nxt_49 = (((clk_start_seq & clsp_ctrl_ddr_en_cl[2]) & cctrlsm[22]) | (clsp_ctrl_ddr_en_cl[2] & creg_cken_vld_cl))
    _ctu_ddr2_cken_nxt_50 = (((clk_stop_seq & cctrlsm[22]) & rstctrl_disclk_cl) | ((~clsp_ctrl_ddr_en_cl[2]) & creg_cken_vld_cl))
    ctu_ddr2_cken_nxt <= mux(_ctu_ddr2_cken_nxt_49, lit(1, width: 1), mux(_ctu_ddr2_cken_nxt_50, lit(0, width: 1), ctu_ddr2_cken_cl))
    _ctu_ddr3_cken_nxt_51 = (((clk_start_seq & clsp_ctrl_ddr_en_cl[3]) & cctrlsm[23]) | (clsp_ctrl_ddr_en_cl[3] & creg_cken_vld_cl))
    _ctu_ddr3_cken_nxt_52 = (((clk_stop_seq & cctrlsm[23]) & rstctrl_disclk_cl) | ((~clsp_ctrl_ddr_en_cl[3]) & creg_cken_vld_cl))
    ctu_ddr3_cken_nxt <= mux(_ctu_ddr3_cken_nxt_51, lit(1, width: 1), mux(_ctu_ddr3_cken_nxt_52, lit(0, width: 1), ctu_ddr3_cken_cl))
    _ctu_jbi_cken_nxt_53 = (((clk_start_seq & clsp_ctrl_jbi_en_cl) & cctrlsm[24]) | (clsp_ctrl_jbi_en_cl & creg_cken_vld_cl))
    _ctu_jbi_cken_nxt_54 = (((clk_stop_seq & cctrlsm[24]) & rstctrl_disclk_cl) | ((~clsp_ctrl_jbi_en_cl) & creg_cken_vld_cl))
    ctu_jbi_cken_nxt <= mux(_ctu_jbi_cken_nxt_53, lit(1, width: 1), mux(_ctu_jbi_cken_nxt_54, lit(0, width: 1), ctu_jbi_cken_cl))
    ctu_jbusr_cken_nxt <= mux((clsp_ctrl_jbusr_en_cl & creg_cken_vld_cl), lit(1, width: 1), mux(((~clsp_ctrl_jbusr_en_cl) & creg_cken_vld_cl), lit(0, width: 1), ctu_jbusr_cken_cl))
    ctu_jbusl_cken_nxt <= mux((clsp_ctrl_jbusl_en_cl & creg_cken_vld_cl), lit(1, width: 1), mux(((~clsp_ctrl_jbusl_en_cl) & creg_cken_vld_cl), lit(0, width: 1), ctu_jbusl_cken_cl))
    _ctu_iob_cken_nxt_55 = (((clk_start_seq & clsp_ctrl_iob_en_cl) & cctrlsm[27]) | (clsp_ctrl_iob_en_cl & creg_cken_vld_cl))
    _ctu_iob_cken_nxt_56 = (((clk_stop_seq & cctrlsm[27]) & rstctrl_disclk_cl) | ((~clsp_ctrl_iob_en_cl) & creg_cken_vld_cl))
    ctu_iob_cken_nxt <= mux(_ctu_iob_cken_nxt_55, lit(1, width: 1), mux(_ctu_iob_cken_nxt_56, lit(0, width: 1), ctu_iob_cken_cl))
    _ctu_efc_cken_nxt_57 = (((clk_start_seq & clsp_ctrl_efc_en_cl) & cctrlsm[28]) | (clsp_ctrl_efc_en_cl & creg_cken_vld_cl))
    _ctu_efc_cken_nxt_58 = (((clk_stop_seq & cctrlsm[28]) & rstctrl_disclk_cl) | ((~clsp_ctrl_efc_en_cl) & creg_cken_vld_cl))
    ctu_efc_cken_nxt <= mux(_ctu_efc_cken_nxt_57, lit(1, width: 1), mux(_ctu_efc_cken_nxt_58, lit(0, width: 1), ctu_efc_cken_cl))
    ctu_dbg_cken_nxt <= mux((clsp_ctrl_dbg_en_cl & creg_cken_vld_cl), lit(1, width: 1), mux(((~clsp_ctrl_dbg_en_cl) & creg_cken_vld_cl), lit(0, width: 1), ctu_dbg_cken_cl))
    ctu_misc_cken_nxt <= mux((clsp_ctrl_misc_en_cl & creg_cken_vld_cl), lit(1, width: 1), mux(((~clsp_ctrl_misc_en_cl) & creg_cken_vld_cl), lit(0, width: 1), ctu_misc_cken_cl))
    ctu_jbusr_cken_cl_nxt <= mux(start_clk_cl, ctu_jbusr_cken_nxt, lit(1, width: 1))
    ctu_jbusl_cken_cl_nxt <= mux(start_clk_cl, ctu_jbusl_cken_nxt, lit(1, width: 1))
    ctu_dbg_cken_cl_nxt <= mux(start_clk_cl, ctu_dbg_cken_nxt, lit(1, width: 1))
    ctu_misc_cken_cl_nxt <= mux(start_clk_cl, ctu_misc_cken_nxt, lit(1, width: 1))
    clkctrl_dn_cl_nxt <= mux((seq_dn | clk_stop), lit(1, width: 1), mux(rstctrl_idle_cl, lit(0, width: 1), clkctrl_dn_cl))
    cctrl_enable_nxt <= mux(seq_dn, lit(0, width: 1), mux(((clk_start_seq | clk_stop_seq) & (~cctrl_enable)), lit(1, width: 1), cctrl_enable))
    cctrl_enable_1st_sht <= (cctrl_enable & (~cctrl_enable_dly))
    clsp_ctrl_ossdis_nxt <= mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[63], clsp_ctrl_ossdis_cl)
    clsp_ctrl_clkdis_nxt <= mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[62], clsp_ctrl_clkdis_cl)
    clsp_ctrl_srarm_nxt <= mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[61], clsp_ctrl_srarm_cl)
    clsp_ctrl_clkstop_dly_nxt <= mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[54..48], clsp_ctrl_clkstop_dly_cl)
    _clsp_ctrl_misc_en_nxt_59 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[30]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_misc_en_nxt_60 = mux(_clsp_ctrl_misc_en_nxt_59, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[34], clsp_ctrl_misc_en_cl))
    clsp_ctrl_misc_en_nxt <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_misc_en_nxt_60)
    _clsp_ctrl_efc_en_nxt_61 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[28]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_efc_en_nxt_62 = mux(_clsp_ctrl_efc_en_nxt_61, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[32], clsp_ctrl_efc_en_cl))
    clsp_ctrl_efc_en_nxt <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_efc_en_nxt_62)
    _clsp_ctrl_dbg_en_nxt_63 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[29]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_dbg_en_nxt_64 = mux(_clsp_ctrl_dbg_en_nxt_63, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[33], clsp_ctrl_dbg_en_cl))
    clsp_ctrl_dbg_en_nxt <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_dbg_en_nxt_64)
    _clsp_ctrl_iob_en_nxt_65 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[27]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_iob_en_nxt_66 = mux(_clsp_ctrl_iob_en_nxt_65, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[31], clsp_ctrl_iob_en_cl))
    clsp_ctrl_iob_en_nxt <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_iob_en_nxt_66)
    _clsp_ctrl_jbusr_en_nxt_67 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[26]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_jbusr_en_nxt_68 = mux(_clsp_ctrl_jbusr_en_nxt_67, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[30], clsp_ctrl_jbusr_en_cl))
    clsp_ctrl_jbusr_en_nxt <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_jbusr_en_nxt_68)
    _clsp_ctrl_jbusl_en_nxt_69 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[25]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_jbusl_en_nxt_70 = mux(_clsp_ctrl_jbusl_en_nxt_69, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[29], clsp_ctrl_jbusl_en_cl))
    clsp_ctrl_jbusl_en_nxt <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_jbusl_en_nxt_70)
    _clsp_ctrl_jbi_en_nxt_71 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[24]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_jbi_en_nxt_72 = mux(_clsp_ctrl_jbi_en_nxt_71, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[27], clsp_ctrl_jbi_en_cl))
    clsp_ctrl_jbi_en_nxt <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_jbi_en_nxt_72)
    _clsp_ctrl_fpu_en_nxt_73 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[19]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_fpu_en_nxt_74 = mux(_clsp_ctrl_fpu_en_nxt_73, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[19], clsp_ctrl_fpu_en_cl))
    clsp_ctrl_fpu_en_nxt <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_fpu_en_nxt_74)
    _clsp_ctrl_ccx_en_nxt_75 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[18]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_ccx_en_nxt_76 = mux(_clsp_ctrl_ccx_en_nxt_75, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[18], clsp_ctrl_ccx_en_cl))
    clsp_ctrl_ccx_en_nxt <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_ccx_en_nxt_76)
    rd_clkctrl_reg_1sht <= (rd_clkctrl_reg_cl & rd_clkctrl_reg_cl_dly_l)
    clsp_ctrl_rd_bus_nxt <= cat(
      clsp_ctrl_ossdis_cl, clsp_ctrl_clkdis_cl, clsp_ctrl_srarm_cl, lit(0, width: 6),
      clsp_ctrl_clkstop_dly_cl, lit(0, width: 13), clsp_ctrl_misc_en_cl, clsp_ctrl_dbg_en_cl,
      clsp_ctrl_efc_en_cl, clsp_ctrl_iob_en_cl, clsp_ctrl_jbusr_en_cl, clsp_ctrl_jbusl_en_cl,
      lit(0, width: 1), clsp_ctrl_jbi_en_cl, lit(0, width: 3), clsp_ctrl_ddr_en_cl,
      clsp_ctrl_fpu_en_cl, clsp_ctrl_ccx_en_cl, clsp_ctrl_dram_en_cl, clsp_ctrl_sctag_en_cl,
      clsp_ctrl_scdata_en_cl, clsp_ctrl_sparc_en_cl
    )
    dummy_unused <= reduce_and(cat(clkctrl_data_in_reg[60..55], clkctrl_data_in_reg[47..24]))
    u_rstctrl_disclk_dly_din <= (~rstctrl_disclk_cl)
    u_rstctrl_enclk_dly_l_din <= (~rstctrl_enclk_cl_dly)
    u_stop_id_vld_1sht_din <= (~stop_id_vld_cl)
    u_dbg_trig_dly_din <= (~dbg_trig)
    dbg_trig_cnt <= u_dbg_trig_cnt_q
    u_cctrl_start_state_30_1_din <= nxt_cctrl_start_state[30..1]
    u_cctrl_start_state_0_din <= nxt_cctrl_start_state[0]
    u_rd_clkctrl_reg_1sht_din <= (~rd_clkctrl_reg_cl)
    _clsp_ctrl_ddr_en_nxt_0_0_77 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[20]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_ddr_en_nxt_0_0_78 = mux(_clsp_ctrl_ddr_en_nxt_0_0_77, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[20], clsp_ctrl_ddr_en_cl[0]))
    clsp_ctrl_ddr_en_nxt_0_0 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_ddr_en_nxt_0_0_78)
    _clsp_ctrl_ddr_en_nxt_1_1_79 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[21]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_ddr_en_nxt_1_1_80 = mux(_clsp_ctrl_ddr_en_nxt_1_1_79, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[21], clsp_ctrl_ddr_en_cl[1]))
    clsp_ctrl_ddr_en_nxt_1_1 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_ddr_en_nxt_1_1_80)
    _clsp_ctrl_ddr_en_nxt_2_2_81 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[22]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_ddr_en_nxt_2_2_82 = mux(_clsp_ctrl_ddr_en_nxt_2_2_81, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[22], clsp_ctrl_ddr_en_cl[2]))
    clsp_ctrl_ddr_en_nxt_2_2 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_ddr_en_nxt_2_2_82)
    _clsp_ctrl_ddr_en_nxt_3_3_83 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[23]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_ddr_en_nxt_3_3_84 = mux(_clsp_ctrl_ddr_en_nxt_3_3_83, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[23], clsp_ctrl_ddr_en_cl[3]))
    clsp_ctrl_ddr_en_nxt_3_3 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_ddr_en_nxt_3_3_84)
    clsp_ctrl_ddr_en_nxt <= cat(
      clsp_ctrl_ddr_en_nxt_3_3, clsp_ctrl_ddr_en_nxt_2_2, clsp_ctrl_ddr_en_nxt_1_1,
      clsp_ctrl_ddr_en_nxt_0_0
    )
    _clsp_ctrl_dram_en_nxt_0_0_85 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[16]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_dram_en_nxt_0_0_86 = mux(_clsp_ctrl_dram_en_nxt_0_0_85, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[16], clsp_ctrl_dram_en_cl[0]))
    clsp_ctrl_dram_en_nxt_0_0 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_dram_en_nxt_0_0_86)
    _clsp_ctrl_dram_en_nxt_1_1_87 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[17]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_dram_en_nxt_1_1_88 = mux(_clsp_ctrl_dram_en_nxt_1_1_87, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[17], clsp_ctrl_dram_en_cl[1]))
    clsp_ctrl_dram_en_nxt_1_1 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_dram_en_nxt_1_1_88)
    clsp_ctrl_dram_en_nxt <= cat(clsp_ctrl_dram_en_nxt_1_1, clsp_ctrl_dram_en_nxt_0_0)
    _clsp_ctrl_sctag_en_nxt_0_0_89 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[12]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sctag_en_nxt_0_0_90 = mux(_clsp_ctrl_sctag_en_nxt_0_0_89, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[12], clsp_ctrl_sctag_en_cl[0]))
    clsp_ctrl_sctag_en_nxt_0_0 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sctag_en_nxt_0_0_90)
    _clsp_ctrl_sctag_en_nxt_1_1_91 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[13]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sctag_en_nxt_1_1_92 = mux(_clsp_ctrl_sctag_en_nxt_1_1_91, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[13], clsp_ctrl_sctag_en_cl[1]))
    clsp_ctrl_sctag_en_nxt_1_1 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sctag_en_nxt_1_1_92)
    _clsp_ctrl_sctag_en_nxt_2_2_93 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[14]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sctag_en_nxt_2_2_94 = mux(_clsp_ctrl_sctag_en_nxt_2_2_93, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[14], clsp_ctrl_sctag_en_cl[2]))
    clsp_ctrl_sctag_en_nxt_2_2 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sctag_en_nxt_2_2_94)
    _clsp_ctrl_sctag_en_nxt_3_3_95 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[15]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sctag_en_nxt_3_3_96 = mux(_clsp_ctrl_sctag_en_nxt_3_3_95, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[15], clsp_ctrl_sctag_en_cl[3]))
    clsp_ctrl_sctag_en_nxt_3_3 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sctag_en_nxt_3_3_96)
    clsp_ctrl_sctag_en_nxt <= cat(
      clsp_ctrl_sctag_en_nxt_3_3, clsp_ctrl_sctag_en_nxt_2_2, clsp_ctrl_sctag_en_nxt_1_1,
      clsp_ctrl_sctag_en_nxt_0_0
    )
    _clsp_ctrl_scdata_en_nxt_0_0_97 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[8]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_scdata_en_nxt_0_0_98 = mux(_clsp_ctrl_scdata_en_nxt_0_0_97, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[8], clsp_ctrl_scdata_en_cl[0]))
    clsp_ctrl_scdata_en_nxt_0_0 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_scdata_en_nxt_0_0_98)
    _clsp_ctrl_scdata_en_nxt_1_1_99 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[9]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_scdata_en_nxt_1_1_100 = mux(_clsp_ctrl_scdata_en_nxt_1_1_99, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[9], clsp_ctrl_scdata_en_cl[1]))
    clsp_ctrl_scdata_en_nxt_1_1 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_scdata_en_nxt_1_1_100)
    _clsp_ctrl_scdata_en_nxt_2_2_101 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[10]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_scdata_en_nxt_2_2_102 = mux(_clsp_ctrl_scdata_en_nxt_2_2_101, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[10], clsp_ctrl_scdata_en_cl[2]))
    clsp_ctrl_scdata_en_nxt_2_2 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_scdata_en_nxt_2_2_102)
    _clsp_ctrl_scdata_en_nxt_3_3_103 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[11]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_scdata_en_nxt_3_3_104 = mux(_clsp_ctrl_scdata_en_nxt_3_3_103, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[11], clsp_ctrl_scdata_en_cl[3]))
    clsp_ctrl_scdata_en_nxt_3_3 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_scdata_en_nxt_3_3_104)
    clsp_ctrl_scdata_en_nxt <= cat(
      clsp_ctrl_scdata_en_nxt_3_3, clsp_ctrl_scdata_en_nxt_2_2, clsp_ctrl_scdata_en_nxt_1_1,
      clsp_ctrl_scdata_en_nxt_0_0
    )
    _clsp_ctrl_sparc_en_nxt_0_0_105 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[0]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sparc_en_nxt_0_0_106 = mux(_clsp_ctrl_sparc_en_nxt_0_0_105, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[0], clsp_ctrl_sparc_en_cl[0]))
    clsp_ctrl_sparc_en_nxt_0_0 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sparc_en_nxt_0_0_106)
    _clsp_ctrl_sparc_en_nxt_1_1_107 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[1]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sparc_en_nxt_1_1_108 = mux(_clsp_ctrl_sparc_en_nxt_1_1_107, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[1], clsp_ctrl_sparc_en_cl[1]))
    clsp_ctrl_sparc_en_nxt_1_1 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sparc_en_nxt_1_1_108)
    _clsp_ctrl_sparc_en_nxt_2_2_109 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[2]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sparc_en_nxt_2_2_110 = mux(_clsp_ctrl_sparc_en_nxt_2_2_109, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[2], clsp_ctrl_sparc_en_cl[2]))
    clsp_ctrl_sparc_en_nxt_2_2 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sparc_en_nxt_2_2_110)
    _clsp_ctrl_sparc_en_nxt_3_3_111 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[3]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sparc_en_nxt_3_3_112 = mux(_clsp_ctrl_sparc_en_nxt_3_3_111, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[3], clsp_ctrl_sparc_en_cl[3]))
    clsp_ctrl_sparc_en_nxt_3_3 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sparc_en_nxt_3_3_112)
    _clsp_ctrl_sparc_en_nxt_4_4_113 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[4]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sparc_en_nxt_4_4_114 = mux(_clsp_ctrl_sparc_en_nxt_4_4_113, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[4], clsp_ctrl_sparc_en_cl[4]))
    clsp_ctrl_sparc_en_nxt_4_4 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sparc_en_nxt_4_4_114)
    _clsp_ctrl_sparc_en_nxt_5_5_115 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[5]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sparc_en_nxt_5_5_116 = mux(_clsp_ctrl_sparc_en_nxt_5_5_115, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[5], clsp_ctrl_sparc_en_cl[5]))
    clsp_ctrl_sparc_en_nxt_5_5 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sparc_en_nxt_5_5_116)
    _clsp_ctrl_sparc_en_nxt_6_6_117 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[6]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sparc_en_nxt_6_6_118 = mux(_clsp_ctrl_sparc_en_nxt_6_6_117, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[6], clsp_ctrl_sparc_en_cl[6]))
    clsp_ctrl_sparc_en_nxt_6_6 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sparc_en_nxt_6_6_118)
    _clsp_ctrl_sparc_en_nxt_7_7_119 = (((clk_stop_seq & (~rstctrl_disclk_cl)) & cctrlsm[7]) | (dbg_trig_stop_clk & clsp_ctrl_ossdis_cl))
    _clsp_ctrl_sparc_en_nxt_7_7_120 = mux(_clsp_ctrl_sparc_en_nxt_7_7_119, lit(0, width: 1), mux(update_clkctrl_reg_cl, clkctrl_data_in_reg[7], clsp_ctrl_sparc_en_cl[7]))
    clsp_ctrl_sparc_en_nxt_7_7 <= mux((~start_clk_cl), lit(1, width: 1), _clsp_ctrl_sparc_en_nxt_7_7_120)
    clsp_ctrl_sparc_en_nxt <= cat(
      clsp_ctrl_sparc_en_nxt_7_7, clsp_ctrl_sparc_en_nxt_6_6, clsp_ctrl_sparc_en_nxt_5_5,
      clsp_ctrl_sparc_en_nxt_4_4, clsp_ctrl_sparc_en_nxt_3_3, clsp_ctrl_sparc_en_nxt_2_2,
      clsp_ctrl_sparc_en_nxt_1_1, clsp_ctrl_sparc_en_nxt_0_0
    )
    cctrl_start_state <= cat(u_cctrl_start_state_30_1_q, u_cctrl_start_state_0_q)
  end
end
