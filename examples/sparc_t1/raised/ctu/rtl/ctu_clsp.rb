# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp.v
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

# design/sys/iop/ctu/rtl/ctu_clsp.v:32 (fixed configuration)
class CtuClsp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp"
  end

  input :physical_accelerate
  input :physical_dram_queue_empty
  output :pll_reset_ref_l
  output :jbus_grst_out_l
  output :jbus_gdbginit_out_l
  output :jbus_gclk_out
  output :jbus_gclk_dup_out
  output :jbus_arst_l
  output :jbus_adbginit_l
  output :dram_grst_out_l
  output :dram_gdbginit_out_l
  output :dram_gclk_out
  output :dram_arst_l
  output :dram_adbginit_l
  output :ctu_tst_pre_grst_l
  output :ctu_spc_const_maskid, width: 8
  output :ctu_sparc7_cmp_cken
  output :ctu_sparc6_cmp_cken
  output :ctu_sparc5_cmp_cken
  output :ctu_sparc4_cmp_cken
  output :ctu_sparc3_cmp_cken
  output :ctu_sparc2_cmp_cken
  output :ctu_sparc1_cmp_cken
  output :ctu_sparc0_cmp_cken
  output :ctu_sctag3_cmp_cken
  output :ctu_sctag2_cmp_cken
  output :ctu_sctag1_cmp_cken
  output :ctu_sctag0_cmp_cken
  output :ctu_scdata3_cmp_cken
  output :ctu_scdata2_cmp_cken
  output :ctu_scdata1_cmp_cken
  output :ctu_scdata0_cmp_cken
  output :ctu_misc_jbus_cken
  output :ctu_jbusr_jbus_cken
  output :ctu_jbusl_jbus_cken
  output :ctu_jbus_tx_sync_out
  output :ctu_jbi_ssiclk
  output :ctu_jbi_jbus_cken
  output :ctu_jbi_cmp_cken
  output :ctu_iob_wake_thr
  output :ctu_iob_resetstat_wr
  output :ctu_iob_resetstat, width: 3
  output :ctu_iob_jbus_cken
  output :ctu_iob_cmp_cken
  output :ctu_io_j_err
  output :ctu_fpu_cmp_cken
  output :ctu_efc_read_start
  output :ctu_efc_jbus_cken
  output :ctu_dram_tx_sync_out
  output :ctu_dram_selfrsh
  output :ctu_dram_rx_sync_out
  output :ctu_dram13_jbus_cken
  output :ctu_dram13_dram_cken
  output :ctu_dram13_cmp_cken
  output :ctu_dram02_jbus_cken
  output :ctu_dram02_dram_cken
  output :ctu_dram02_cmp_cken
  output :ctu_dll3_byp_val, width: 5
  output :ctu_dll3_byp_l
  output :ctu_dll2_byp_val, width: 5
  output :ctu_dll2_byp_l
  output :ctu_dll1_byp_val, width: 5
  output :ctu_dll1_byp_l
  output :ctu_dll0_byp_val, width: 5
  output :ctu_dll0_byp_l
  output :ctu_ddr3_iodll_rst_l
  output :ctu_ddr3_dram_cken
  output :ctu_ddr3_dll_delayctr, width: 3
  output :ctu_ddr2_iodll_rst_l
  output :ctu_ddr2_dram_cken
  output :ctu_ddr2_dll_delayctr, width: 3
  output :ctu_ddr1_iodll_rst_l
  output :ctu_ddr1_dram_cken
  output :ctu_ddr1_dll_delayctr, width: 3
  output :ctu_ddr0_dram_cken
  output :ctu_ddr0_dll_delayctr, width: 3
  output :ctu_dbg_jbus_cken
  output :ctu_ccx_cmp_cken
  output :cmp_grst_out_l
  output :cmp_gdbginit_out_l
  output :cmp_gclk_out
  output :cmp_arst_l
  output :cmp_adbginit_l
  output :clsp_iob_vld
  output :clsp_iob_stall
  output :clsp_iob_data, width: 4
  output :clsp_bist_type
  output :clsp_bist_dobist
  output :clsp_bist_ctrl, width: 6
  output :ctu_ddr0_iodll_rst_l
  output :ctu_jbus_rx_sync_out
  output :start_clk_jl
  output :start_clk_early_jl
  input :testmode_l
  input :se
  input :sctag3_ctu_tr
  input :sctag2_ctu_tr
  input :sctag1_ctu_tr
  input :sctag0_ctu_tr
  input :pll_raw_clk_out
  input :pll_clk_out_pre_l
  input :pll_clk_out_pre
  input :pll_clk_out_l
  input :pll_clk_out
  input :mask_minor_id, width: 4
  input :mask_major_id, width: 4
  input :jtag_nstep_vld
  input :jtag_nstep_domain, width: 3
  input :jtag_nstep_count, width: 4
  input :jtag_clsp_stop_id_vld
  input :jtag_clsp_stop_id, width: 6
  input :jtag_clsp_sel_tck2
  input :jtag_clsp_sel_jbus, width: 3
  input :jtag_clsp_sel_dram, width: 3
  input :jtag_clsp_sel_cpu, width: 3
  input :jtag_clsp_ignore_wrm_rst
  input :jtag_clsp_force_cken_jbus
  input :jtag_clsp_force_cken_dram
  input :jtag_clsp_force_cken_cmp
  input :jtag_clock_dr
  input :jbus_tx_sync
  input :jbus_rx_sync
  input :jbus_rst_l
  input :jbus_gclk
  input :jbus_clk
  input :jbi_ctu_tr
  input :iob_ctu_tr
  input :iob_ctu_l2_tr
  input :iob_clsp_vld
  input :iob_clsp_stall
  input :iob_clsp_data, width: 4
  input :io_tck2
  input :io_pwron_rst_l
  input :io_pll_char_in
  input :io_j_rst_l
  input :io_do_bist
  input :io_clk_stretch
  input :dram_gclk
  input :dram13_ctu_tr
  input :dram02_ctu_tr
  input :dll3_ctu_ctrl, width: 5
  input :dll2_ctu_ctrl, width: 5
  input :dll1_ctu_ctrl, width: 5
  input :dll0_ctu_ctrl, width: 5
  input :dft_wake_thr
  input :dft_clsp_nstep_capture_l
  input :ddr3_ctu_dll_overflow
  input :ddr3_ctu_dll_lock
  input :ddr2_ctu_dll_overflow
  input :ddr2_ctu_dll_lock
  input :ddr1_ctu_dll_overflow
  input :ddr1_ctu_dll_lock
  input :ddr0_ctu_dll_overflow
  input :ddr0_ctu_dll_lock
  input :ctu_dram_tx_sync_early
  input :cmp_gclk
  input :cmp_clk

  wire :a_dbginit_cl
  wire :a_dbginit_dg
  wire :a_dbginit_dl
  wire :a_dbginit_jl
  wire :a_grst_cl
  wire :a_grst_dg
  wire :a_grst_dl
  wire :a_grst_jl
  wire :clk_stretch_cnt_val_6
  wire :clk_stretch_cnt_val_odd
  wire :clk_stretch_trig
  wire :clkctrl_data_in_reg, width: 64
  wire :clkctrl_dn_cl
  wire :clkctrl_dn_jl
  wire :clsp_ctrl_rd_bus_cl, width: 64
  wire :clsp_ctrl_srarm_cl
  wire :clsp_ctrl_srarm_jl
  wire :clsp_ctrl_srarm_pre_jl
  wire :clsp_ucb_buf_id_out, width: 2
  wire :clsp_ucb_data_out, width: 64
  wire :clsp_ucb_rd_ack_vld
  wire :clsp_ucb_rd_nack_vld
  wire :clsp_ucb_thr_id_out, width: 6
  wire :cmp_dbginit_cl_l
  wire :cmp_grst_cl_l
  wire :coin_edge
  wire :creg_cken_vld_cl
  wire :creg_cken_vld_jl
  wire :ctu_ccx_cken_cl
  wire :ctu_ccx_cmp_cken_cg
  wire :ctu_dbg_cken_cl
  wire :ctu_dbg_cken_jl
  wire :ctu_dbg_cken_pre_jl
  wire :ctu_ddr0_cken_cl
  wire :ctu_ddr0_dll_delayctr_jl, width: 3
  wire :ctu_ddr0_dram_cken_dg
  wire :ctu_ddr0_dram_cken_dl
  wire :ctu_ddr0_iodll_rst_jl_l
  wire :ctu_ddr1_cken_cl
  wire :ctu_ddr1_dll_delayctr_jl, width: 3
  wire :ctu_ddr1_dram_cken_dg
  wire :ctu_ddr1_dram_cken_dl
  wire :ctu_ddr1_iodll_rst_jl_l
  wire :ctu_ddr2_cken_cl
  wire :ctu_ddr2_dll_delayctr_jl, width: 3
  wire :ctu_ddr2_dram_cken_dg
  wire :ctu_ddr2_dram_cken_dl
  wire :ctu_ddr2_iodll_rst_jl_l
  wire :ctu_ddr3_cken_cl
  wire :ctu_ddr3_dll_delayctr_jl, width: 3
  wire :ctu_ddr3_dram_cken_dg
  wire :ctu_ddr3_dram_cken_dl
  wire :ctu_ddr3_iodll_rst_jl_l
  wire :ctu_dll0_byp_l_jl
  wire :ctu_dll0_byp_val_jl, width: 5
  wire :ctu_dll1_byp_l_jl
  wire :ctu_dll1_byp_val_jl, width: 5
  wire :ctu_dll2_byp_l_jl
  wire :ctu_dll2_byp_val_jl, width: 5
  wire :ctu_dll3_byp_l_jl
  wire :ctu_dll3_byp_val_jl, width: 5
  wire :ctu_dram02_cken_cl
  wire :ctu_dram02_cken_jl
  wire :ctu_dram02_cken_pre_jl
  wire :ctu_dram02_cmp_cken_cg
  wire :ctu_dram02_dram_cken_dg
  wire :ctu_dram02_dram_cken_dl
  wire :ctu_dram13_cken_cl
  wire :ctu_dram13_cken_jl
  wire :ctu_dram13_cken_pre_jl
  wire :ctu_dram13_cmp_cken_cg
  wire :ctu_dram13_dram_cken_dg
  wire :ctu_dram13_dram_cken_dl
  wire :ctu_dram_rx_sync_cl
  wire :ctu_dram_tx_sync_cl
  wire :ctu_efc_cken_cl
  wire :ctu_efc_cken_jl
  wire :ctu_efc_cken_pre_jl
  wire :ctu_fpu_cken_cl
  wire :ctu_fpu_cmp_cken_cg
  wire :ctu_io_j_err_cl
  wire :ctu_io_j_err_jl
  wire :ctu_iob_cken_cl
  wire :ctu_iob_cken_jl
  wire :ctu_iob_cken_pre_jl
  wire :ctu_iob_cmp_cken_cg
  wire :ctu_jbi_cken_cl
  wire :ctu_jbi_cken_jl
  wire :ctu_jbi_cken_pre_jl
  wire :ctu_jbi_cmp_cken_cg
  wire :ctu_jbus_rx_sync_cl
  wire :ctu_jbus_tx_sync_cl
  wire :ctu_jbusl_cken_cl
  wire :ctu_jbusl_cken_jl
  wire :ctu_jbusl_cken_pre_jl
  wire :ctu_jbusr_cken_cl
  wire :ctu_jbusr_cken_jl
  wire :ctu_jbusr_cken_pre_jl
  wire :ctu_misc_cken_cl
  wire :ctu_misc_cken_jl
  wire :ctu_misc_cken_pre_jl
  wire :ctu_scdata0_cken_cl
  wire :ctu_scdata0_cmp_cken_cg
  wire :ctu_scdata1_cken_cl
  wire :ctu_scdata1_cmp_cken_cg
  wire :ctu_scdata2_cken_cl
  wire :ctu_scdata2_cmp_cken_cg
  wire :ctu_scdata3_cken_cl
  wire :ctu_scdata3_cmp_cken_cg
  wire :ctu_sctag0_cken_cl
  wire :ctu_sctag0_cmp_cken_cg
  wire :ctu_sctag1_cken_cl
  wire :ctu_sctag1_cmp_cken_cg
  wire :ctu_sctag2_cken_cl
  wire :ctu_sctag2_cmp_cken_cg
  wire :ctu_sctag3_cken_cl
  wire :ctu_sctag3_cmp_cken_cg
  wire :ctu_sparc0_cken_cl
  wire :ctu_sparc0_cmp_cken_cg
  wire :ctu_sparc1_cken_cl
  wire :ctu_sparc1_cmp_cken_cg
  wire :ctu_sparc2_cken_cl
  wire :ctu_sparc2_cmp_cken_cg
  wire :ctu_sparc3_cken_cl
  wire :ctu_sparc3_cmp_cken_cg
  wire :ctu_sparc4_cken_cl
  wire :ctu_sparc4_cmp_cken_cg
  wire :ctu_sparc5_cken_cl
  wire :ctu_sparc5_cmp_cken_cg
  wire :ctu_sparc6_cken_cl
  wire :ctu_sparc6_cmp_cken_cg
  wire :ctu_sparc7_cken_cl
  wire :ctu_sparc7_cmp_cken_cg
  wire :dbgtrig_dly_cnt_val, width: 5
  wire :dbgtrig_dly_cnt_val_cl, width: 5
  wire :de_dbginit_cl
  wire :de_dbginit_dsync_edge_dg
  wire :de_dbginit_dsync_edge_dl
  wire :de_dbginit_jl
  wire :de_dbginit_jsync_edge
  wire :de_grst_cl
  wire :de_grst_dsync_edge_dg
  wire :de_grst_dsync_edge_dl
  wire :de_grst_jl
  wire :de_grst_jsync_edge
  wire :dram02_ctu_tr_cl
  wire :dram02_ctu_tr_jl
  wire :dram13_ctu_tr_cl
  wire :dram13_ctu_tr_jl
  wire :dram_a_grst_cl
  wire :dram_a_grst_jl
  wire :dsync_reg_init, width: 5
  wire :dsync_reg_period, width: 5
  wire :dsync_reg_rx0, width: 2
  wire :dsync_reg_rx1, width: 2
  wire :dsync_reg_rx2, width: 2
  wire :dsync_reg_tx0, width: 5
  wire :dsync_reg_tx1, width: 5
  wire :dsync_reg_tx2, width: 5
  wire :frq_chng_pending_jl
  wire :iob_ctu_l2_tr_cl
  wire :iob_ctu_l2_tr_jl
  wire :iob_ctu_tr_cl
  wire :iob_ctu_tr_jl
  wire :jbi_ctu_tr_cl
  wire :jbi_ctu_tr_jl
  wire :jbus_dbginit_jl_l
  wire :jbus_grst_jl_l
  wire :jbus_mult_rst_l
  wire :jsync_reg_init, width: 5
  wire :jsync_reg_period, width: 5
  wire :jsync_reg_rx0, width: 2
  wire :jsync_reg_rx1, width: 2
  wire :jsync_reg_rx2, width: 2
  wire :jsync_reg_tx0, width: 5
  wire :jsync_reg_tx1, width: 5
  wire :jsync_reg_tx2, width: 5
  wire :pll_locked_jl
  wire :pll_reset_ref_dly1_l
  wire :rd_clkctrl_reg_cl
  wire :rd_clkctrl_reg_jl
  wire :reg_cdiv_0
  wire :reg_cdiv_vec, width: 15
  wire :reg_ddiv_0
  wire :reg_ddiv_vec, width: 15
  wire :reg_div_cmult, width: 14
  wire :reg_div_dmult, width: 10
  wire :reg_div_jmult, width: 10
  wire :reg_jdiv_0
  wire :reg_jdiv_vec, width: 15
  wire :rstctrl_disclk_cl
  wire :rstctrl_disclk_jl
  wire :rstctrl_enclk_cl
  wire :rstctrl_enclk_jl
  wire :rstctrl_idle_cl
  wire :rstctrl_idle_jl
  wire :sctag0_ctu_tr_cl
  wire :sctag1_ctu_tr_cl
  wire :sctag2_ctu_tr_cl
  wire :sctag3_ctu_tr_cl
  wire :shadreg_div_dmult, width: 10
  wire :shadreg_div_jmult, width: 10
  wire :ssiclk_enable
  wire :start_2clk_early_jl
  wire :start_clk_cl
  wire :start_clk_dg
  wire :start_clk_dl
  wire :stop_id_decoded, width: 31
  wire :stop_id_vld_cl
  wire :stop_id_vld_jl
  wire :stretch_cnt_vec, width: 15
  wire :tst_rst_ref
  wire :ucb_clsp_addr_in, width: 40
  wire :ucb_clsp_buf_id_in, width: 2
  wire :ucb_clsp_data_in, width: 64
  wire :ucb_clsp_rd_req_vld
  wire :ucb_clsp_thr_id_in, width: 6
  wire :ucb_clsp_wr_req_vld
  wire :update_clkctrl_reg_cl
  wire :update_clkctrl_reg_jl
  wire :update_shadow_cl
  wire :update_shadow_jl
  wire :wrm_rst_fc_ref
  wire :wrm_rst_ref
  wire :u_ctu_clsp_synch_jlcl_dbgtrig_dly_cnt_val_cl, width: 5
  wire :u_ctu_clsp_synch_jldl_ctu_dll3_byp_val, width: 5
  wire :u_ctu_clsp_synch_jldl_ctu_dll2_byp_val, width: 5
  wire :u_ctu_clsp_synch_jldl_ctu_dll1_byp_val, width: 5
  wire :u_ctu_clsp_synch_jldl_ctu_dll0_byp_val, width: 5
  wire :u_ctu_clsp_synch_jldl_ctu_ddr3_dll_delayctr, width: 3
  wire :u_ctu_clsp_synch_jldl_ctu_ddr2_dll_delayctr, width: 3
  wire :u_ctu_clsp_synch_jldl_ctu_ddr1_dll_delayctr, width: 3
  wire :u_ctu_clsp_synch_jldl_ctu_ddr0_dll_delayctr, width: 3
  wire :u_ctu_clsp_ucb_thr_id_in, width: 6
  wire :u_ctu_clsp_ucb_buf_id_in, width: 2
  wire :u_ctu_clsp_ucb_addr_in, width: 40
  wire :u_ctu_clsp_ucb_data_in, width: 64
  wire :u_ctu_clsp_ucb_ucb_iob_data, width: 4
  wire :u_ctu_clsp_ucb_data128
  wire :u_ctu_clsp_ucb_int_vld
  wire :u_ctu_clsp_ucb_int_typ, width: 4
  wire :u_ctu_clsp_ucb_int_thr_id, width: 6
  wire :u_ctu_clsp_ucb_dev_id, width: 9
  wire :u_ctu_clsp_ucb_int_stat, width: 32
  wire :u_ctu_clsp_ucb_int_vec, width: 6
  wire :u_ctu_clsp_creg_reg_cdiv_vec, width: 15
  wire :u_ctu_clsp_creg_reg_ddiv_vec, width: 15
  wire :u_ctu_clsp_creg_reg_jdiv_vec, width: 15
  wire :u_ctu_clsp_creg_stretch_cnt_vec, width: 15
  wire :u_ctu_clsp_creg_reg_div_cmult, width: 14
  wire :u_ctu_clsp_creg_reg_div_dmult, width: 10
  wire :u_ctu_clsp_creg_reg_div_jmult, width: 10
  wire :u_ctu_clsp_creg_dsync_reg_init, width: 5
  wire :u_ctu_clsp_creg_dsync_reg_period, width: 5
  wire :u_ctu_clsp_creg_dsync_reg_rx0, width: 2
  wire :u_ctu_clsp_creg_dsync_reg_rx1, width: 2
  wire :u_ctu_clsp_creg_dsync_reg_rx2, width: 2
  wire :u_ctu_clsp_creg_dsync_reg_tx0, width: 5
  wire :u_ctu_clsp_creg_dsync_reg_tx1, width: 5
  wire :u_ctu_clsp_creg_dsync_reg_tx2, width: 5
  wire :u_ctu_clsp_creg_jsync_reg_init, width: 5
  wire :u_ctu_clsp_creg_jsync_reg_period, width: 5
  wire :u_ctu_clsp_creg_jsync_reg_rx0, width: 2
  wire :u_ctu_clsp_creg_jsync_reg_rx1, width: 2
  wire :u_ctu_clsp_creg_jsync_reg_rx2, width: 2
  wire :u_ctu_clsp_creg_jsync_reg_tx0, width: 5
  wire :u_ctu_clsp_creg_jsync_reg_tx1, width: 5
  wire :u_ctu_clsp_creg_jsync_reg_tx2, width: 5
  wire :u_ctu_clsp_creg_ctu_spc_const_maskid, width: 8
  wire :u_ctu_clsp_creg_ctu_ddr0_dll_delayctr_jl, width: 3
  wire :u_ctu_clsp_creg_ctu_ddr1_dll_delayctr_jl, width: 3
  wire :u_ctu_clsp_creg_ctu_ddr2_dll_delayctr_jl, width: 3
  wire :u_ctu_clsp_creg_ctu_ddr3_dll_delayctr_jl, width: 3
  wire :u_ctu_clsp_creg_clsp_ucb_thr_id_out, width: 6
  wire :u_ctu_clsp_creg_clsp_ucb_buf_id_out, width: 2
  wire :u_ctu_clsp_creg_clsp_ucb_data_out, width: 64
  wire :u_ctu_clsp_creg_dbgtrig_dly_cnt_val, width: 5
  wire :u_ctu_clsp_creg_ctu_dll3_byp_val_jl, width: 5
  wire :u_ctu_clsp_creg_ctu_dll2_byp_val_jl, width: 5
  wire :u_ctu_clsp_creg_ctu_dll1_byp_val_jl, width: 5
  wire :u_ctu_clsp_creg_ctu_dll0_byp_val_jl, width: 5
  wire :u_ctu_clsp_creg_stop_id_decoded, width: 31
  wire :u_ctu_clsp_creg_clkctrl_data_in_reg, width: 64
  wire :u_ctu_clsp_creg_bypclksel
  wire :u_ctu_clsp_clkctrl_clsp_ctrl_rd_bus_cl, width: 64
  wire :u_ctu_clsp_ctrl_clsp_bist_ctrl, width: 6
  wire :u_ctu_clsp_ctrl_ctu_iob_resetstat, width: 3
  wire :u_ctu_clsp_ctrl_bypclksel
  wire :u_ctu_clsp_pllcnt_bypclksel
  wire :u_ctu_clsp_clkgn_shadreg_div_dmult, width: 10
  wire :u_ctu_clsp_clkgn_shadreg_div_jmult, width: 10

  instance :u_ctu_clsp_synch_cljl, CtuClspSynchCljl
  port [:u_ctu_clsp_synch_cljl, :jbi_ctu_tr_jl] => :jbi_ctu_tr_jl
  port [:u_ctu_clsp_synch_cljl, :iob_ctu_tr_jl] => :iob_ctu_tr_jl
  port [:u_ctu_clsp_synch_cljl, :iob_ctu_l2_tr_jl] => :iob_ctu_l2_tr_jl
  port [:u_ctu_clsp_synch_cljl, :dram13_ctu_tr_jl] => :dram13_ctu_tr_jl
  port [:u_ctu_clsp_synch_cljl, :dram02_ctu_tr_jl] => :dram02_ctu_tr_jl
  port [:u_ctu_clsp_synch_cljl, :ctu_misc_cken_jl] => :ctu_misc_cken_jl
  port [:u_ctu_clsp_synch_cljl, :ctu_jbusr_cken_jl] => :ctu_jbusr_cken_jl
  port [:u_ctu_clsp_synch_cljl, :ctu_jbusl_cken_jl] => :ctu_jbusl_cken_jl
  port [:u_ctu_clsp_synch_cljl, :ctu_jbi_cken_jl] => :ctu_jbi_cken_jl
  port [:u_ctu_clsp_synch_cljl, :ctu_iob_cken_jl] => :ctu_iob_cken_jl
  port [:u_ctu_clsp_synch_cljl, :ctu_efc_cken_jl] => :ctu_efc_cken_jl
  port [:u_ctu_clsp_synch_cljl, :ctu_dram13_cken_jl] => :ctu_dram13_cken_jl
  port [:u_ctu_clsp_synch_cljl, :ctu_dram02_cken_jl] => :ctu_dram02_cken_jl
  port [:u_ctu_clsp_synch_cljl, :ctu_dbg_cken_jl] => :ctu_dbg_cken_jl
  port [:u_ctu_clsp_synch_cljl, :clsp_ctrl_srarm_jl] => :clsp_ctrl_srarm_jl
  port :jbus_clk => [:u_ctu_clsp_synch_cljl, :jbus_clk]
  port :jbi_ctu_tr => [:u_ctu_clsp_synch_cljl, :jbi_ctu_tr]
  port :iob_ctu_tr => [:u_ctu_clsp_synch_cljl, :iob_ctu_tr]
  port :iob_ctu_l2_tr => [:u_ctu_clsp_synch_cljl, :iob_ctu_l2_tr]
  port :io_pwron_rst_l => [:u_ctu_clsp_synch_cljl, :io_pwron_rst_l]
  port :dram13_ctu_tr => [:u_ctu_clsp_synch_cljl, :dram13_ctu_tr]
  port :dram02_ctu_tr => [:u_ctu_clsp_synch_cljl, :dram02_ctu_tr]
  port :ctu_jbi_cken_pre_jl => [:u_ctu_clsp_synch_cljl, :ctu_jbi_cken_pre_jl]
  port :ctu_iob_cken_pre_jl => [:u_ctu_clsp_synch_cljl, :ctu_iob_cken_pre_jl]
  port :ctu_efc_cken_pre_jl => [:u_ctu_clsp_synch_cljl, :ctu_efc_cken_pre_jl]
  port :ctu_dram13_cken_pre_jl => [:u_ctu_clsp_synch_cljl, :ctu_dram13_cken_pre_jl]
  port :ctu_dram02_cken_pre_jl => [:u_ctu_clsp_synch_cljl, :ctu_dram02_cken_pre_jl]
  port :clsp_ctrl_srarm_pre_jl => [:u_ctu_clsp_synch_cljl, :clsp_ctrl_srarm_pre_jl]
  port :start_clk_jl => [:u_ctu_clsp_synch_cljl, :start_clk_jl]
  port :ctu_jbusl_cken_pre_jl => [:u_ctu_clsp_synch_cljl, :ctu_jbusl_cken_pre_jl]
  port :ctu_jbusr_cken_pre_jl => [:u_ctu_clsp_synch_cljl, :ctu_jbusr_cken_pre_jl]
  port :ctu_misc_cken_pre_jl => [:u_ctu_clsp_synch_cljl, :ctu_misc_cken_pre_jl]
  port :ctu_dbg_cken_pre_jl => [:u_ctu_clsp_synch_cljl, :ctu_dbg_cken_pre_jl]

  instance :u_ctu_clsp_synch_jlcl, CtuClspSynchJlcl
  port [:u_ctu_clsp_synch_jlcl, :update_clkctrl_reg_cl] => :update_clkctrl_reg_cl
  port [:u_ctu_clsp_synch_jlcl, :stop_id_vld_cl] => :stop_id_vld_cl
  port [:u_ctu_clsp_synch_jlcl, :sctag3_ctu_tr_cl] => :sctag3_ctu_tr_cl
  port [:u_ctu_clsp_synch_jlcl, :sctag2_ctu_tr_cl] => :sctag2_ctu_tr_cl
  port [:u_ctu_clsp_synch_jlcl, :sctag1_ctu_tr_cl] => :sctag1_ctu_tr_cl
  port [:u_ctu_clsp_synch_jlcl, :sctag0_ctu_tr_cl] => :sctag0_ctu_tr_cl
  port [:u_ctu_clsp_synch_jlcl, :rstctrl_idle_cl] => :rstctrl_idle_cl
  port [:u_ctu_clsp_synch_jlcl, :rstctrl_enclk_cl] => :rstctrl_enclk_cl
  port [:u_ctu_clsp_synch_jlcl, :rstctrl_disclk_cl] => :rstctrl_disclk_cl
  port [:u_ctu_clsp_synch_jlcl, :rd_clkctrl_reg_cl] => :rd_clkctrl_reg_cl
  port [:u_ctu_clsp_synch_jlcl, :jbi_ctu_tr_cl] => :jbi_ctu_tr_cl
  port [:u_ctu_clsp_synch_jlcl, :iob_ctu_tr_cl] => :iob_ctu_tr_cl
  port [:u_ctu_clsp_synch_jlcl, :iob_ctu_l2_tr_cl] => :iob_ctu_l2_tr_cl
  port [:u_ctu_clsp_synch_jlcl, :dram_a_grst_cl] => :dram_a_grst_cl
  port [:u_ctu_clsp_synch_jlcl, :dram13_ctu_tr_cl] => :dram13_ctu_tr_cl
  port [:u_ctu_clsp_synch_jlcl, :dram02_ctu_tr_cl] => :dram02_ctu_tr_cl
  port [:u_ctu_clsp_synch_jlcl, :de_grst_cl] => :de_grst_cl
  port [:u_ctu_clsp_synch_jlcl, :de_dbginit_cl] => :de_dbginit_cl
  port [:u_ctu_clsp_synch_jlcl, :dbgtrig_dly_cnt_val_cl] => :u_ctu_clsp_synch_jlcl_dbgtrig_dly_cnt_val_cl
  port [:u_ctu_clsp_synch_jlcl, :ctu_sparc7_cmp_cken_cg] => :ctu_sparc7_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sparc6_cmp_cken_cg] => :ctu_sparc6_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sparc5_cmp_cken_cg] => :ctu_sparc5_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sparc4_cmp_cken_cg] => :ctu_sparc4_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sparc3_cmp_cken_cg] => :ctu_sparc3_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sparc2_cmp_cken_cg] => :ctu_sparc2_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sparc1_cmp_cken_cg] => :ctu_sparc1_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sparc0_cmp_cken_cg] => :ctu_sparc0_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sctag3_cmp_cken_cg] => :ctu_sctag3_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sctag2_cmp_cken_cg] => :ctu_sctag2_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sctag1_cmp_cken_cg] => :ctu_sctag1_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_sctag0_cmp_cken_cg] => :ctu_sctag0_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_scdata3_cmp_cken_cg] => :ctu_scdata3_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_scdata2_cmp_cken_cg] => :ctu_scdata2_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_scdata1_cmp_cken_cg] => :ctu_scdata1_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_scdata0_cmp_cken_cg] => :ctu_scdata0_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_misc_cken_pre_jl] => :ctu_misc_cken_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_jbusr_cken_pre_jl] => :ctu_jbusr_cken_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_jbusl_cken_pre_jl] => :ctu_jbusl_cken_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_jbi_cmp_cken_cg] => :ctu_jbi_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_jbi_cken_pre_jl] => :ctu_jbi_cken_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_iob_cmp_cken_cg] => :ctu_iob_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_iob_cken_pre_jl] => :ctu_iob_cken_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_io_j_err_jl] => :ctu_io_j_err_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_fpu_cmp_cken_cg] => :ctu_fpu_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_efc_cken_pre_jl] => :ctu_efc_cken_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_dram13_cmp_cken_cg] => :ctu_dram13_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_dram13_cken_pre_jl] => :ctu_dram13_cken_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_dram02_cmp_cken_cg] => :ctu_dram02_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :ctu_dram02_cken_pre_jl] => :ctu_dram02_cken_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_dbg_cken_pre_jl] => :ctu_dbg_cken_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :ctu_ccx_cmp_cken_cg] => :ctu_ccx_cmp_cken_cg
  port [:u_ctu_clsp_synch_jlcl, :creg_cken_vld_cl] => :creg_cken_vld_cl
  port [:u_ctu_clsp_synch_jlcl, :clsp_ctrl_srarm_pre_jl] => :clsp_ctrl_srarm_pre_jl
  port [:u_ctu_clsp_synch_jlcl, :clkctrl_dn_jl] => :clkctrl_dn_jl
  port [:u_ctu_clsp_synch_jlcl, :a_grst_cl] => :a_grst_cl
  port [:u_ctu_clsp_synch_jlcl, :a_dbginit_cl] => :a_dbginit_cl
  port [:u_ctu_clsp_synch_jlcl, :start_clk_cl] => :start_clk_cl
  port [:u_ctu_clsp_synch_jlcl, :update_shadow_cl] => :update_shadow_cl
  port :stop_id_vld_jl => [:u_ctu_clsp_synch_jlcl, :stop_id_vld_jl]
  port :sctag3_ctu_tr => [:u_ctu_clsp_synch_jlcl, :sctag3_ctu_tr]
  port :sctag2_ctu_tr => [:u_ctu_clsp_synch_jlcl, :sctag2_ctu_tr]
  port :sctag1_ctu_tr => [:u_ctu_clsp_synch_jlcl, :sctag1_ctu_tr]
  port :sctag0_ctu_tr => [:u_ctu_clsp_synch_jlcl, :sctag0_ctu_tr]
  port :rstctrl_idle_jl => [:u_ctu_clsp_synch_jlcl, :rstctrl_idle_jl]
  port :rstctrl_enclk_jl => [:u_ctu_clsp_synch_jlcl, :rstctrl_enclk_jl]
  port :rstctrl_disclk_jl => [:u_ctu_clsp_synch_jlcl, :rstctrl_disclk_jl]
  port :jbus_tx_sync => [:u_ctu_clsp_synch_jlcl, :jbus_tx_sync]
  port :jbi_ctu_tr_jl => [:u_ctu_clsp_synch_jlcl, :jbi_ctu_tr_jl]
  port :iob_ctu_tr_jl => [:u_ctu_clsp_synch_jlcl, :iob_ctu_tr_jl]
  port :iob_ctu_l2_tr_jl => [:u_ctu_clsp_synch_jlcl, :iob_ctu_l2_tr_jl]
  port :dram_a_grst_jl => [:u_ctu_clsp_synch_jlcl, :dram_a_grst_jl]
  port :dram13_ctu_tr_jl => [:u_ctu_clsp_synch_jlcl, :dram13_ctu_tr_jl]
  port :dram02_ctu_tr_jl => [:u_ctu_clsp_synch_jlcl, :dram02_ctu_tr_jl]
  port :de_grst_jl => [:u_ctu_clsp_synch_jlcl, :de_grst_jl]
  port :de_dbginit_jl => [:u_ctu_clsp_synch_jlcl, :de_dbginit_jl]
  port :dbgtrig_dly_cnt_val => [:u_ctu_clsp_synch_jlcl, :dbgtrig_dly_cnt_val]
  port :ctu_sparc7_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sparc7_cken_cl]
  port :ctu_sparc6_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sparc6_cken_cl]
  port :ctu_sparc5_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sparc5_cken_cl]
  port :ctu_sparc4_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sparc4_cken_cl]
  port :ctu_sparc3_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sparc3_cken_cl]
  port :ctu_sparc2_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sparc2_cken_cl]
  port :ctu_sparc1_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sparc1_cken_cl]
  port :ctu_sparc0_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sparc0_cken_cl]
  port :ctu_sctag3_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sctag3_cken_cl]
  port :ctu_sctag2_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sctag2_cken_cl]
  port :ctu_sctag1_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sctag1_cken_cl]
  port :ctu_sctag0_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_sctag0_cken_cl]
  port :ctu_scdata3_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_scdata3_cken_cl]
  port :ctu_scdata2_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_scdata2_cken_cl]
  port :ctu_scdata1_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_scdata1_cken_cl]
  port :ctu_scdata0_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_scdata0_cken_cl]
  port :ctu_jbi_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_jbi_cken_cl]
  port :ctu_iob_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_iob_cken_cl]
  port :ctu_io_j_err_cl => [:u_ctu_clsp_synch_jlcl, :ctu_io_j_err_cl]
  port :ctu_fpu_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_fpu_cken_cl]
  port :ctu_efc_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_efc_cken_cl]
  port :ctu_dram13_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_dram13_cken_cl]
  port :ctu_dram02_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_dram02_cken_cl]
  port :ctu_ccx_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_ccx_cken_cl]
  port :creg_cken_vld_jl => [:u_ctu_clsp_synch_jlcl, :creg_cken_vld_jl]
  port :cmp_clk => [:u_ctu_clsp_synch_jlcl, :cmp_clk]
  port :clsp_ctrl_srarm_cl => [:u_ctu_clsp_synch_jlcl, :clsp_ctrl_srarm_cl]
  port :clkctrl_dn_cl => [:u_ctu_clsp_synch_jlcl, :clkctrl_dn_cl]
  port :a_grst_jl => [:u_ctu_clsp_synch_jlcl, :a_grst_jl]
  port :a_dbginit_jl => [:u_ctu_clsp_synch_jlcl, :a_dbginit_jl]
  port :jbus_rx_sync => [:u_ctu_clsp_synch_jlcl, :jbus_rx_sync]
  port :io_pwron_rst_l => [:u_ctu_clsp_synch_jlcl, :io_pwron_rst_l]
  port :update_shadow_jl => [:u_ctu_clsp_synch_jlcl, :update_shadow_jl]
  port :ctu_jbus_rx_sync_cl => [:u_ctu_clsp_synch_jlcl, :ctu_jbus_rx_sync_cl]
  port :ctu_jbusr_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_jbusr_cken_cl]
  port :ctu_jbusl_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_jbusl_cken_cl]
  port :ctu_misc_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_misc_cken_cl]
  port :ctu_dbg_cken_cl => [:u_ctu_clsp_synch_jlcl, :ctu_dbg_cken_cl]
  port :update_clkctrl_reg_jl => [:u_ctu_clsp_synch_jlcl, :update_clkctrl_reg_jl]
  port :rd_clkctrl_reg_jl => [:u_ctu_clsp_synch_jlcl, :rd_clkctrl_reg_jl]
  port :start_2clk_early_jl => [:u_ctu_clsp_synch_jlcl, :start_clk_early_jl]
  port :jtag_clsp_force_cken_cmp => [:u_ctu_clsp_synch_jlcl, :jtag_clsp_force_cken_cmp]
  port :testmode_l => [:u_ctu_clsp_synch_jlcl, :testmode_l]

  instance :u_ctu_clsp_synch_dldg, CtuClspSynchDldg
  port [:u_ctu_clsp_synch_dldg, :start_clk_dg] => :start_clk_dg
  port [:u_ctu_clsp_synch_dldg, :ctu_ddr0_dram_cken_dg] => :ctu_ddr0_dram_cken_dg
  port [:u_ctu_clsp_synch_dldg, :ctu_ddr1_dram_cken_dg] => :ctu_ddr1_dram_cken_dg
  port [:u_ctu_clsp_synch_dldg, :ctu_ddr2_dram_cken_dg] => :ctu_ddr2_dram_cken_dg
  port [:u_ctu_clsp_synch_dldg, :ctu_ddr3_dram_cken_dg] => :ctu_ddr3_dram_cken_dg
  port [:u_ctu_clsp_synch_dldg, :ctu_dram02_dram_cken_dg] => :ctu_dram02_dram_cken_dg
  port [:u_ctu_clsp_synch_dldg, :ctu_dram13_dram_cken_dg] => :ctu_dram13_dram_cken_dg
  port [:u_ctu_clsp_synch_dldg, :a_grst_dg] => :a_grst_dg
  port [:u_ctu_clsp_synch_dldg, :a_dbginit_dg] => :a_dbginit_dg
  port [:u_ctu_clsp_synch_dldg, :de_grst_dsync_edge_dg] => :de_grst_dsync_edge_dg
  port [:u_ctu_clsp_synch_dldg, :de_dbginit_dsync_edge_dg] => :de_dbginit_dsync_edge_dg
  port :io_pwron_rst_l => [:u_ctu_clsp_synch_dldg, :io_pwron_rst_l]
  port :cmp_gclk => [:u_ctu_clsp_synch_dldg, :cmp_gclk]
  port :ctu_ddr0_dram_cken_dl => [:u_ctu_clsp_synch_dldg, :ctu_ddr0_dram_cken_dl]
  port :ctu_ddr1_dram_cken_dl => [:u_ctu_clsp_synch_dldg, :ctu_ddr1_dram_cken_dl]
  port :ctu_ddr2_dram_cken_dl => [:u_ctu_clsp_synch_dldg, :ctu_ddr2_dram_cken_dl]
  port :ctu_ddr3_dram_cken_dl => [:u_ctu_clsp_synch_dldg, :ctu_ddr3_dram_cken_dl]
  port :ctu_dram02_dram_cken_dl => [:u_ctu_clsp_synch_dldg, :ctu_dram02_dram_cken_dl]
  port :ctu_dram13_dram_cken_dl => [:u_ctu_clsp_synch_dldg, :ctu_dram13_dram_cken_dl]
  port :start_clk_dl => [:u_ctu_clsp_synch_dldg, :start_clk_dl]
  port :a_grst_dl => [:u_ctu_clsp_synch_dldg, :a_grst_dl]
  port :a_dbginit_dl => [:u_ctu_clsp_synch_dldg, :a_dbginit_dl]
  port :de_grst_dsync_edge_dl => [:u_ctu_clsp_synch_dldg, :de_grst_dsync_edge_dl]
  port :de_dbginit_dsync_edge_dl => [:u_ctu_clsp_synch_dldg, :de_dbginit_dsync_edge_dl]

  instance :u_ctu_clsp_synch_jldl, CtuClspSynchJldl
  port [:u_ctu_clsp_synch_jldl, :ctu_dram13_dram_cken_dl] => :ctu_dram13_dram_cken_dl
  port [:u_ctu_clsp_synch_jldl, :ctu_dram02_dram_cken_dl] => :ctu_dram02_dram_cken_dl
  port [:u_ctu_clsp_synch_jldl, :ctu_dll3_byp_val] => :u_ctu_clsp_synch_jldl_ctu_dll3_byp_val
  port [:u_ctu_clsp_synch_jldl, :ctu_dll3_byp_l] => :ctu_dll3_byp_l
  port [:u_ctu_clsp_synch_jldl, :ctu_dll2_byp_val] => :u_ctu_clsp_synch_jldl_ctu_dll2_byp_val
  port [:u_ctu_clsp_synch_jldl, :ctu_dll2_byp_l] => :ctu_dll2_byp_l
  port [:u_ctu_clsp_synch_jldl, :ctu_dll1_byp_val] => :u_ctu_clsp_synch_jldl_ctu_dll1_byp_val
  port [:u_ctu_clsp_synch_jldl, :ctu_dll1_byp_l] => :ctu_dll1_byp_l
  port [:u_ctu_clsp_synch_jldl, :ctu_dll0_byp_val] => :u_ctu_clsp_synch_jldl_ctu_dll0_byp_val
  port [:u_ctu_clsp_synch_jldl, :ctu_dll0_byp_l] => :ctu_dll0_byp_l
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr3_dram_cken_dl] => :ctu_ddr3_dram_cken_dl
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr3_dll_delayctr] => :u_ctu_clsp_synch_jldl_ctu_ddr3_dll_delayctr
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr2_dram_cken_dl] => :ctu_ddr2_dram_cken_dl
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr2_dll_delayctr] => :u_ctu_clsp_synch_jldl_ctu_ddr2_dll_delayctr
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr1_dram_cken_dl] => :ctu_ddr1_dram_cken_dl
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr1_dll_delayctr] => :u_ctu_clsp_synch_jldl_ctu_ddr1_dll_delayctr
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr0_dram_cken_dl] => :ctu_ddr0_dram_cken_dl
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr0_dll_delayctr] => :u_ctu_clsp_synch_jldl_ctu_ddr0_dll_delayctr
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr0_iodll_rst_l] => :ctu_ddr0_iodll_rst_l
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr1_iodll_rst_l] => :ctu_ddr1_iodll_rst_l
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr2_iodll_rst_l] => :ctu_ddr2_iodll_rst_l
  port [:u_ctu_clsp_synch_jldl, :ctu_ddr3_iodll_rst_l] => :ctu_ddr3_iodll_rst_l
  port [:u_ctu_clsp_synch_jldl, :start_clk_dl] => :start_clk_dl
  port :ctu_dram13_cken_cl => [:u_ctu_clsp_synch_jldl, :ctu_dram13_cken_cl]
  port :ctu_dram02_cken_cl => [:u_ctu_clsp_synch_jldl, :ctu_dram02_cken_cl]
  port :ctu_dll3_byp_val_jl => [:u_ctu_clsp_synch_jldl, :ctu_dll3_byp_val_jl]
  port :ctu_dll3_byp_l_jl => [:u_ctu_clsp_synch_jldl, :ctu_dll3_byp_l_jl]
  port :ctu_dll2_byp_val_jl => [:u_ctu_clsp_synch_jldl, :ctu_dll2_byp_val_jl]
  port :ctu_dll2_byp_l_jl => [:u_ctu_clsp_synch_jldl, :ctu_dll2_byp_l_jl]
  port :ctu_dll1_byp_val_jl => [:u_ctu_clsp_synch_jldl, :ctu_dll1_byp_val_jl]
  port :ctu_dll1_byp_l_jl => [:u_ctu_clsp_synch_jldl, :ctu_dll1_byp_l_jl]
  port :ctu_dll0_byp_val_jl => [:u_ctu_clsp_synch_jldl, :ctu_dll0_byp_val_jl]
  port :ctu_dll0_byp_l_jl => [:u_ctu_clsp_synch_jldl, :ctu_dll0_byp_l_jl]
  port :ctu_ddr3_iodll_rst_jl_l => [:u_ctu_clsp_synch_jldl, :ctu_ddr3_iodll_rst_jl_l]
  port :ctu_ddr3_dll_delayctr_jl => [:u_ctu_clsp_synch_jldl, :ctu_ddr3_dll_delayctr_jl]
  port :ctu_ddr3_cken_cl => [:u_ctu_clsp_synch_jldl, :ctu_ddr3_cken_cl]
  port :ctu_ddr2_iodll_rst_jl_l => [:u_ctu_clsp_synch_jldl, :ctu_ddr2_iodll_rst_jl_l]
  port :ctu_ddr2_dll_delayctr_jl => [:u_ctu_clsp_synch_jldl, :ctu_ddr2_dll_delayctr_jl]
  port :ctu_ddr2_cken_cl => [:u_ctu_clsp_synch_jldl, :ctu_ddr2_cken_cl]
  port :ctu_ddr1_iodll_rst_jl_l => [:u_ctu_clsp_synch_jldl, :ctu_ddr1_iodll_rst_jl_l]
  port :ctu_ddr1_dll_delayctr_jl => [:u_ctu_clsp_synch_jldl, :ctu_ddr1_dll_delayctr_jl]
  port :ctu_ddr1_cken_cl => [:u_ctu_clsp_synch_jldl, :ctu_ddr1_cken_cl]
  port :ctu_ddr0_iodll_rst_jl_l => [:u_ctu_clsp_synch_jldl, :ctu_ddr0_iodll_rst_jl_l]
  port :ctu_ddr0_dll_delayctr_jl => [:u_ctu_clsp_synch_jldl, :ctu_ddr0_dll_delayctr_jl]
  port :ctu_ddr0_cken_cl => [:u_ctu_clsp_synch_jldl, :ctu_ddr0_cken_cl]
  port :coin_edge => [:u_ctu_clsp_synch_jldl, :coin_edge]
  port :cmp_clk => [:u_ctu_clsp_synch_jldl, :cmp_clk]
  port :jbus_rx_sync => [:u_ctu_clsp_synch_jldl, :jbus_rx_sync]
  port :start_clk_cl => [:u_ctu_clsp_synch_jldl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_clsp_synch_jldl, :io_pwron_rst_l]
  port :ctu_dram_tx_sync_early => [:u_ctu_clsp_synch_jldl, :ctu_dram_tx_sync_early]

  instance :u_ctu_clsp_dramgif, CtuClspDramgif
  port [:u_ctu_clsp_dramgif, :dram_grst_out_l] => :dram_grst_out_l
  port [:u_ctu_clsp_dramgif, :dram_arst_l] => :dram_arst_l
  port [:u_ctu_clsp_dramgif, :dram_gdbginit_out_l] => :dram_gdbginit_out_l
  port [:u_ctu_clsp_dramgif, :dram_adbginit_l] => :dram_adbginit_l
  port [:u_ctu_clsp_dramgif, :ctu_dram02_dram_cken] => :ctu_dram02_dram_cken
  port [:u_ctu_clsp_dramgif, :ctu_dram13_dram_cken] => :ctu_dram13_dram_cken
  port [:u_ctu_clsp_dramgif, :ctu_ddr0_dram_cken] => :ctu_ddr0_dram_cken
  port [:u_ctu_clsp_dramgif, :ctu_ddr1_dram_cken] => :ctu_ddr1_dram_cken
  port [:u_ctu_clsp_dramgif, :ctu_ddr2_dram_cken] => :ctu_ddr2_dram_cken
  port [:u_ctu_clsp_dramgif, :ctu_ddr3_dram_cken] => :ctu_ddr3_dram_cken
  port :io_pwron_rst_l => [:u_ctu_clsp_dramgif, :io_pwron_rst_l]
  port :start_clk_early_jl => [:u_ctu_clsp_dramgif, :start_clk_early_jl]
  port :testmode_l => [:u_ctu_clsp_dramgif, :testmode_l]
  port :dram_gclk => [:u_ctu_clsp_dramgif, :dram_gclk]
  port :start_clk_dg => [:u_ctu_clsp_dramgif, :start_clk_dg]
  port :shadreg_div_dmult => [:u_ctu_clsp_dramgif, :shadreg_div_dmult]
  port :de_grst_dsync_edge_dg => [:u_ctu_clsp_dramgif, :de_grst_dsync_edge_dg]
  port :de_dbginit_dsync_edge_dg => [:u_ctu_clsp_dramgif, :de_dbginit_dsync_edge_dg]
  port :a_grst_dg => [:u_ctu_clsp_dramgif, :a_grst_dg]
  port :a_dbginit_dg => [:u_ctu_clsp_dramgif, :a_dbginit_dg]
  port :ctu_dram02_dram_cken_dg => [:u_ctu_clsp_dramgif, :ctu_dram02_dram_cken_dg]
  port :ctu_dram13_dram_cken_dg => [:u_ctu_clsp_dramgif, :ctu_dram13_dram_cken_dg]
  port :ctu_ddr0_dram_cken_dg => [:u_ctu_clsp_dramgif, :ctu_ddr0_dram_cken_dg]
  port :ctu_ddr1_dram_cken_dg => [:u_ctu_clsp_dramgif, :ctu_ddr1_dram_cken_dg]
  port :ctu_ddr2_dram_cken_dg => [:u_ctu_clsp_dramgif, :ctu_ddr2_dram_cken_dg]
  port :ctu_ddr3_dram_cken_dg => [:u_ctu_clsp_dramgif, :ctu_ddr3_dram_cken_dg]
  port :jtag_clsp_force_cken_dram => [:u_ctu_clsp_dramgif, :jtag_clsp_force_cken_dram]

  instance :u_ctu_clsp_jbusgif, CtuClspJbusgif
  port [:u_ctu_clsp_jbusgif, :ctu_dram02_jbus_cken] => :ctu_dram02_jbus_cken
  port [:u_ctu_clsp_jbusgif, :ctu_dram13_jbus_cken] => :ctu_dram13_jbus_cken
  port [:u_ctu_clsp_jbusgif, :ctu_jbi_jbus_cken] => :ctu_jbi_jbus_cken
  port [:u_ctu_clsp_jbusgif, :ctu_iob_jbus_cken] => :ctu_iob_jbus_cken
  port [:u_ctu_clsp_jbusgif, :ctu_jbusl_jbus_cken] => :ctu_jbusl_jbus_cken
  port [:u_ctu_clsp_jbusgif, :ctu_jbusr_jbus_cken] => :ctu_jbusr_jbus_cken
  port [:u_ctu_clsp_jbusgif, :ctu_misc_jbus_cken] => :ctu_misc_jbus_cken
  port [:u_ctu_clsp_jbusgif, :ctu_efc_jbus_cken] => :ctu_efc_jbus_cken
  port [:u_ctu_clsp_jbusgif, :ctu_dbg_jbus_cken] => :ctu_dbg_jbus_cken
  port [:u_ctu_clsp_jbusgif, :jbus_grst_out_l] => :jbus_grst_out_l
  port [:u_ctu_clsp_jbusgif, :jbus_arst_l] => :jbus_arst_l
  port [:u_ctu_clsp_jbusgif, :jbus_gdbginit_out_l] => :jbus_gdbginit_out_l
  port [:u_ctu_clsp_jbusgif, :jbus_adbginit_l] => :jbus_adbginit_l
  port :io_pwron_rst_l => [:u_ctu_clsp_jbusgif, :io_pwron_rst_l]
  port :start_clk_jl => [:u_ctu_clsp_jbusgif, :start_clk_jl]
  port :testmode_l => [:u_ctu_clsp_jbusgif, :testmode_l]
  port :jbus_gclk => [:u_ctu_clsp_jbusgif, :jbus_gclk]
  port :jbus_grst_jl_l => [:u_ctu_clsp_jbusgif, :jbus_grst_jl_l]
  port :jbus_dbginit_jl_l => [:u_ctu_clsp_jbusgif, :jbus_dbginit_jl_l]
  port :ctu_dram02_cken_jl => [:u_ctu_clsp_jbusgif, :ctu_dram02_cken_jl]
  port :ctu_dram13_cken_jl => [:u_ctu_clsp_jbusgif, :ctu_dram13_cken_jl]
  port :ctu_iob_cken_jl => [:u_ctu_clsp_jbusgif, :ctu_iob_cken_jl]
  port :ctu_efc_cken_jl => [:u_ctu_clsp_jbusgif, :ctu_efc_cken_jl]
  port :ctu_dbg_cken_jl => [:u_ctu_clsp_jbusgif, :ctu_dbg_cken_jl]
  port :ctu_jbusl_cken_jl => [:u_ctu_clsp_jbusgif, :ctu_jbusl_cken_jl]
  port :ctu_jbusr_cken_jl => [:u_ctu_clsp_jbusgif, :ctu_jbusr_cken_jl]
  port :ctu_jbi_cken_jl => [:u_ctu_clsp_jbusgif, :ctu_jbi_cken_jl]
  port :ctu_misc_cken_jl => [:u_ctu_clsp_jbusgif, :ctu_misc_cken_jl]
  port :jtag_clsp_force_cken_jbus => [:u_ctu_clsp_jbusgif, :jtag_clsp_force_cken_jbus]

  instance :u_ctu_clsp_cmpgif, CtuClspCmpgif
  port [:u_ctu_clsp_cmpgif, :cmp_grst_out_l] => :cmp_grst_out_l
  port [:u_ctu_clsp_cmpgif, :cmp_arst_l] => :cmp_arst_l
  port [:u_ctu_clsp_cmpgif, :cmp_gdbginit_out_l] => :cmp_gdbginit_out_l
  port [:u_ctu_clsp_cmpgif, :cmp_adbginit_l] => :cmp_adbginit_l
  port [:u_ctu_clsp_cmpgif, :ctu_dram_tx_sync_out] => :ctu_dram_tx_sync_out
  port [:u_ctu_clsp_cmpgif, :ctu_dram_rx_sync_out] => :ctu_dram_rx_sync_out
  port [:u_ctu_clsp_cmpgif, :ctu_jbus_tx_sync_out] => :ctu_jbus_tx_sync_out
  port [:u_ctu_clsp_cmpgif, :ctu_jbus_rx_sync_out] => :ctu_jbus_rx_sync_out
  port [:u_ctu_clsp_cmpgif, :ctu_ccx_cmp_cken] => :ctu_ccx_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_dram02_cmp_cken] => :ctu_dram02_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_dram13_cmp_cken] => :ctu_dram13_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_fpu_cmp_cken] => :ctu_fpu_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_iob_cmp_cken] => :ctu_iob_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_jbi_cmp_cken] => :ctu_jbi_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_scdata0_cmp_cken] => :ctu_scdata0_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_scdata1_cmp_cken] => :ctu_scdata1_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_scdata2_cmp_cken] => :ctu_scdata2_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_scdata3_cmp_cken] => :ctu_scdata3_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sctag0_cmp_cken] => :ctu_sctag0_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sctag1_cmp_cken] => :ctu_sctag1_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sctag2_cmp_cken] => :ctu_sctag2_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sctag3_cmp_cken] => :ctu_sctag3_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sparc0_cmp_cken] => :ctu_sparc0_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sparc1_cmp_cken] => :ctu_sparc1_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sparc2_cmp_cken] => :ctu_sparc2_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sparc3_cmp_cken] => :ctu_sparc3_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sparc4_cmp_cken] => :ctu_sparc4_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sparc5_cmp_cken] => :ctu_sparc5_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sparc6_cmp_cken] => :ctu_sparc6_cmp_cken
  port [:u_ctu_clsp_cmpgif, :ctu_sparc7_cmp_cken] => :ctu_sparc7_cmp_cken
  port :io_pwron_rst_l => [:u_ctu_clsp_cmpgif, :io_pwron_rst_l]
  port :cmp_gclk => [:u_ctu_clsp_cmpgif, :cmp_gclk]
  port :start_clk_cl => [:u_ctu_clsp_cmpgif, :start_clk_cl]
  port :cmp_grst_cl_l => [:u_ctu_clsp_cmpgif, :cmp_grst_cl_l]
  port :cmp_dbginit_cl_l => [:u_ctu_clsp_cmpgif, :cmp_dbginit_cl_l]
  port :ctu_dram_tx_sync_cl => [:u_ctu_clsp_cmpgif, :ctu_dram_tx_sync_cl]
  port :ctu_dram_rx_sync_cl => [:u_ctu_clsp_cmpgif, :ctu_dram_rx_sync_cl]
  port :ctu_jbus_tx_sync_cl => [:u_ctu_clsp_cmpgif, :ctu_jbus_tx_sync_cl]
  port :ctu_jbus_rx_sync_cl => [:u_ctu_clsp_cmpgif, :ctu_jbus_rx_sync_cl]
  port :ctu_ccx_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_ccx_cmp_cken_cg]
  port :ctu_dram02_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_dram02_cmp_cken_cg]
  port :ctu_dram13_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_dram13_cmp_cken_cg]
  port :ctu_fpu_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_fpu_cmp_cken_cg]
  port :ctu_iob_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_iob_cmp_cken_cg]
  port :ctu_jbi_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_jbi_cmp_cken_cg]
  port :ctu_scdata0_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_scdata0_cmp_cken_cg]
  port :ctu_scdata1_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_scdata1_cmp_cken_cg]
  port :ctu_scdata2_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_scdata2_cmp_cken_cg]
  port :ctu_scdata3_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_scdata3_cmp_cken_cg]
  port :ctu_sctag0_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sctag0_cmp_cken_cg]
  port :ctu_sctag1_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sctag1_cmp_cken_cg]
  port :ctu_sctag2_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sctag2_cmp_cken_cg]
  port :ctu_sctag3_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sctag3_cmp_cken_cg]
  port :ctu_sparc0_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sparc0_cmp_cken_cg]
  port :ctu_sparc1_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sparc1_cmp_cken_cg]
  port :ctu_sparc2_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sparc2_cmp_cken_cg]
  port :ctu_sparc3_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sparc3_cmp_cken_cg]
  port :ctu_sparc4_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sparc4_cmp_cken_cg]
  port :ctu_sparc5_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sparc5_cmp_cken_cg]
  port :ctu_sparc6_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sparc6_cmp_cken_cg]
  port :ctu_sparc7_cmp_cken_cg => [:u_ctu_clsp_cmpgif, :ctu_sparc7_cmp_cken_cg]

  instance :u_ctu_clsp_ucb, UcbNoflow
  port [:u_ctu_clsp_ucb, :ucb_iob_stall] => :clsp_iob_stall
  port [:u_ctu_clsp_ucb, :rd_req_vld] => :ucb_clsp_rd_req_vld
  port [:u_ctu_clsp_ucb, :wr_req_vld] => :ucb_clsp_wr_req_vld
  port [:u_ctu_clsp_ucb, :thr_id_in] => :u_ctu_clsp_ucb_thr_id_in
  port [:u_ctu_clsp_ucb, :buf_id_in] => :u_ctu_clsp_ucb_buf_id_in
  port [:u_ctu_clsp_ucb, :addr_in] => :u_ctu_clsp_ucb_addr_in
  port [:u_ctu_clsp_ucb, :data_in] => :u_ctu_clsp_ucb_data_in
  port [:u_ctu_clsp_ucb, :ucb_iob_vld] => :clsp_iob_vld
  port [:u_ctu_clsp_ucb, :ucb_iob_data] => :u_ctu_clsp_ucb_ucb_iob_data
  port :jbus_clk => [:u_ctu_clsp_ucb, :clk]
  port :jbus_rst_l => [:u_ctu_clsp_ucb, :rst_l]
  port :iob_clsp_vld => [:u_ctu_clsp_ucb, :iob_ucb_vld]
  port :iob_clsp_data => [:u_ctu_clsp_ucb, :iob_ucb_data]
  port :clsp_ucb_rd_ack_vld => [:u_ctu_clsp_ucb, :rd_ack_vld]
  port :clsp_ucb_rd_nack_vld => [:u_ctu_clsp_ucb, :rd_nack_vld]
  port :clsp_ucb_thr_id_out => [:u_ctu_clsp_ucb, :thr_id_out]
  port :clsp_ucb_buf_id_out => [:u_ctu_clsp_ucb, :buf_id_out]
  port :u_ctu_clsp_ucb_data128 => [:u_ctu_clsp_ucb, :data128]
  port :clsp_ucb_data_out => [:u_ctu_clsp_ucb, :data_out]
  port :u_ctu_clsp_ucb_int_vld => [:u_ctu_clsp_ucb, :int_vld]
  port :u_ctu_clsp_ucb_int_typ => [:u_ctu_clsp_ucb, :int_typ]
  port :u_ctu_clsp_ucb_int_thr_id => [:u_ctu_clsp_ucb, :int_thr_id]
  port :u_ctu_clsp_ucb_dev_id => [:u_ctu_clsp_ucb, :dev_id]
  port :u_ctu_clsp_ucb_int_stat => [:u_ctu_clsp_ucb, :int_stat]
  port :u_ctu_clsp_ucb_int_vec => [:u_ctu_clsp_ucb, :int_vec]
  port :iob_clsp_stall => [:u_ctu_clsp_ucb, :iob_ucb_stall]

  instance :u_ctu_clsp_creg, CtuClspCreg
  port :physical_accelerate => [:u_ctu_clsp_creg, :physical_accelerate]
  port [:u_ctu_clsp_creg, :reg_cdiv_0] => :reg_cdiv_0
  port [:u_ctu_clsp_creg, :reg_ddiv_0] => :reg_ddiv_0
  port [:u_ctu_clsp_creg, :reg_jdiv_0] => :reg_jdiv_0
  port [:u_ctu_clsp_creg, :reg_cdiv_vec] => :u_ctu_clsp_creg_reg_cdiv_vec
  port [:u_ctu_clsp_creg, :reg_ddiv_vec] => :u_ctu_clsp_creg_reg_ddiv_vec
  port [:u_ctu_clsp_creg, :reg_jdiv_vec] => :u_ctu_clsp_creg_reg_jdiv_vec
  port [:u_ctu_clsp_creg, :stretch_cnt_vec] => :u_ctu_clsp_creg_stretch_cnt_vec
  port [:u_ctu_clsp_creg, :clk_stretch_cnt_val_6] => :clk_stretch_cnt_val_6
  port [:u_ctu_clsp_creg, :clk_stretch_cnt_val_odd] => :clk_stretch_cnt_val_odd
  port [:u_ctu_clsp_creg, :reg_div_cmult] => :u_ctu_clsp_creg_reg_div_cmult
  port [:u_ctu_clsp_creg, :reg_div_dmult] => :u_ctu_clsp_creg_reg_div_dmult
  port [:u_ctu_clsp_creg, :reg_div_jmult] => :u_ctu_clsp_creg_reg_div_jmult
  port [:u_ctu_clsp_creg, :dsync_reg_init] => :u_ctu_clsp_creg_dsync_reg_init
  port [:u_ctu_clsp_creg, :dsync_reg_period] => :u_ctu_clsp_creg_dsync_reg_period
  port [:u_ctu_clsp_creg, :dsync_reg_rx0] => :u_ctu_clsp_creg_dsync_reg_rx0
  port [:u_ctu_clsp_creg, :dsync_reg_rx1] => :u_ctu_clsp_creg_dsync_reg_rx1
  port [:u_ctu_clsp_creg, :dsync_reg_rx2] => :u_ctu_clsp_creg_dsync_reg_rx2
  port [:u_ctu_clsp_creg, :dsync_reg_tx0] => :u_ctu_clsp_creg_dsync_reg_tx0
  port [:u_ctu_clsp_creg, :dsync_reg_tx1] => :u_ctu_clsp_creg_dsync_reg_tx1
  port [:u_ctu_clsp_creg, :dsync_reg_tx2] => :u_ctu_clsp_creg_dsync_reg_tx2
  port [:u_ctu_clsp_creg, :jsync_reg_init] => :u_ctu_clsp_creg_jsync_reg_init
  port [:u_ctu_clsp_creg, :jsync_reg_period] => :u_ctu_clsp_creg_jsync_reg_period
  port [:u_ctu_clsp_creg, :jsync_reg_rx0] => :u_ctu_clsp_creg_jsync_reg_rx0
  port [:u_ctu_clsp_creg, :jsync_reg_rx1] => :u_ctu_clsp_creg_jsync_reg_rx1
  port [:u_ctu_clsp_creg, :jsync_reg_rx2] => :u_ctu_clsp_creg_jsync_reg_rx2
  port [:u_ctu_clsp_creg, :jsync_reg_tx0] => :u_ctu_clsp_creg_jsync_reg_tx0
  port [:u_ctu_clsp_creg, :jsync_reg_tx1] => :u_ctu_clsp_creg_jsync_reg_tx1
  port [:u_ctu_clsp_creg, :jsync_reg_tx2] => :u_ctu_clsp_creg_jsync_reg_tx2
  port [:u_ctu_clsp_creg, :ctu_spc_const_maskid] => :u_ctu_clsp_creg_ctu_spc_const_maskid
  port [:u_ctu_clsp_creg, :frq_chng_pending_jl] => :frq_chng_pending_jl
  port [:u_ctu_clsp_creg, :ctu_ddr0_dll_delayctr_jl] => :u_ctu_clsp_creg_ctu_ddr0_dll_delayctr_jl
  port [:u_ctu_clsp_creg, :ctu_ddr1_dll_delayctr_jl] => :u_ctu_clsp_creg_ctu_ddr1_dll_delayctr_jl
  port [:u_ctu_clsp_creg, :ctu_ddr2_dll_delayctr_jl] => :u_ctu_clsp_creg_ctu_ddr2_dll_delayctr_jl
  port [:u_ctu_clsp_creg, :ctu_ddr3_dll_delayctr_jl] => :u_ctu_clsp_creg_ctu_ddr3_dll_delayctr_jl
  port [:u_ctu_clsp_creg, :de_dbginit_jl] => :de_dbginit_jl
  port [:u_ctu_clsp_creg, :a_dbginit_jl] => :a_dbginit_jl
  port [:u_ctu_clsp_creg, :clsp_ucb_rd_ack_vld] => :clsp_ucb_rd_ack_vld
  port [:u_ctu_clsp_creg, :clsp_ucb_rd_nack_vld] => :clsp_ucb_rd_nack_vld
  port [:u_ctu_clsp_creg, :clsp_ucb_thr_id_out] => :u_ctu_clsp_creg_clsp_ucb_thr_id_out
  port [:u_ctu_clsp_creg, :clsp_ucb_buf_id_out] => :u_ctu_clsp_creg_clsp_ucb_buf_id_out
  port [:u_ctu_clsp_creg, :clsp_ucb_data_out] => :u_ctu_clsp_creg_clsp_ucb_data_out
  port [:u_ctu_clsp_creg, :dbgtrig_dly_cnt_val] => :u_ctu_clsp_creg_dbgtrig_dly_cnt_val
  port [:u_ctu_clsp_creg, :jbus_grst_jl_l] => :jbus_grst_jl_l
  port [:u_ctu_clsp_creg, :jbus_dbginit_jl_l] => :jbus_dbginit_jl_l
  port [:u_ctu_clsp_creg, :clk_stretch_trig] => :clk_stretch_trig
  port [:u_ctu_clsp_creg, :ctu_dll3_byp_val_jl] => :u_ctu_clsp_creg_ctu_dll3_byp_val_jl
  port [:u_ctu_clsp_creg, :ctu_dll2_byp_val_jl] => :u_ctu_clsp_creg_ctu_dll2_byp_val_jl
  port [:u_ctu_clsp_creg, :ctu_dll1_byp_val_jl] => :u_ctu_clsp_creg_ctu_dll1_byp_val_jl
  port [:u_ctu_clsp_creg, :ctu_dll0_byp_val_jl] => :u_ctu_clsp_creg_ctu_dll0_byp_val_jl
  port [:u_ctu_clsp_creg, :ctu_dll3_byp_l_jl] => :ctu_dll3_byp_l_jl
  port [:u_ctu_clsp_creg, :ctu_dll2_byp_l_jl] => :ctu_dll2_byp_l_jl
  port [:u_ctu_clsp_creg, :ctu_dll1_byp_l_jl] => :ctu_dll1_byp_l_jl
  port [:u_ctu_clsp_creg, :ctu_dll0_byp_l_jl] => :ctu_dll0_byp_l_jl
  port [:u_ctu_clsp_creg, :stop_id_vld_jl] => :stop_id_vld_jl
  port [:u_ctu_clsp_creg, :stop_id_decoded] => :u_ctu_clsp_creg_stop_id_decoded
  port [:u_ctu_clsp_creg, :update_clkctrl_reg_jl] => :update_clkctrl_reg_jl
  port [:u_ctu_clsp_creg, :clkctrl_data_in_reg] => :u_ctu_clsp_creg_clkctrl_data_in_reg
  port [:u_ctu_clsp_creg, :rd_clkctrl_reg_jl] => :rd_clkctrl_reg_jl
  port :se => [:u_ctu_clsp_creg, :se]
  port :mask_major_id => [:u_ctu_clsp_creg, :mask_major_id]
  port :mask_minor_id => [:u_ctu_clsp_creg, :mask_minor_id]
  port :ddr0_ctu_dll_lock => [:u_ctu_clsp_creg, :ddr0_ctu_dll_lock]
  port :ddr1_ctu_dll_lock => [:u_ctu_clsp_creg, :ddr1_ctu_dll_lock]
  port :ddr2_ctu_dll_lock => [:u_ctu_clsp_creg, :ddr2_ctu_dll_lock]
  port :ddr3_ctu_dll_lock => [:u_ctu_clsp_creg, :ddr3_ctu_dll_lock]
  port :ddr0_ctu_dll_overflow => [:u_ctu_clsp_creg, :ddr0_ctu_dll_overflow]
  port :ddr1_ctu_dll_overflow => [:u_ctu_clsp_creg, :ddr1_ctu_dll_overflow]
  port :ddr2_ctu_dll_overflow => [:u_ctu_clsp_creg, :ddr2_ctu_dll_overflow]
  port :ddr3_ctu_dll_overflow => [:u_ctu_clsp_creg, :ddr3_ctu_dll_overflow]
  port :jbus_clk => [:u_ctu_clsp_creg, :jbus_clk]
  port :jbus_rst_l => [:u_ctu_clsp_creg, :rst_l]
  port :io_pwron_rst_l => [:u_ctu_clsp_creg, :io_pwron_rst_l]
  port :start_clk_jl => [:u_ctu_clsp_creg, :start_clk_jl]
  port :start_clk_early_jl => [:u_ctu_clsp_creg, :start_clk_early_jl]
  port :a_grst_jl => [:u_ctu_clsp_creg, :a_grst_jl]
  port :io_clk_stretch => [:u_ctu_clsp_creg, :io_clk_stretch]
  port :clsp_ctrl_rd_bus_cl => [:u_ctu_clsp_creg, :clsp_ctrl_rd_bus_cl]
  port :shadreg_div_jmult => [:u_ctu_clsp_creg, :shadreg_div_jmult]
  port :de_grst_jsync_edge => [:u_ctu_clsp_creg, :de_grst_jsync_edge]
  port :de_dbginit_jsync_edge => [:u_ctu_clsp_creg, :de_dbginit_jsync_edge]
  port :ucb_clsp_rd_req_vld => [:u_ctu_clsp_creg, :ucb_clsp_rd_req_vld]
  port :ucb_clsp_wr_req_vld => [:u_ctu_clsp_creg, :ucb_clsp_wr_req_vld]
  port :ucb_clsp_addr_in => [:u_ctu_clsp_creg, :ucb_clsp_addr_in]
  port :ucb_clsp_data_in => [:u_ctu_clsp_creg, :ucb_clsp_data_in]
  port :ucb_clsp_thr_id_in => [:u_ctu_clsp_creg, :ucb_clsp_thr_id_in]
  port :ucb_clsp_buf_id_in => [:u_ctu_clsp_creg, :ucb_clsp_buf_id_in]
  port :u_ctu_clsp_creg_bypclksel => [:u_ctu_clsp_creg, :bypclksel]
  port :jbus_mult_rst_l => [:u_ctu_clsp_creg, :jbus_mult_rst_l]
  port :jtag_clsp_stop_id_vld => [:u_ctu_clsp_creg, :jtag_clsp_stop_id_vld]
  port :jtag_clsp_stop_id => [:u_ctu_clsp_creg, :jtag_clsp_stop_id]
  port :dll3_ctu_ctrl => [:u_ctu_clsp_creg, :dll3_ctu_ctrl]
  port :dll2_ctu_ctrl => [:u_ctu_clsp_creg, :dll2_ctu_ctrl]
  port :dll1_ctu_ctrl => [:u_ctu_clsp_creg, :dll1_ctu_ctrl]
  port :dll0_ctu_ctrl => [:u_ctu_clsp_creg, :dll0_ctu_ctrl]

  instance :u_ctu_clsp_clkctrl, CtuClspClkctrl
  port :physical_accelerate => [:u_ctu_clsp_clkctrl, :physical_accelerate]
  port [:u_ctu_clsp_clkctrl, :clsp_ctrl_rd_bus_cl] => :u_ctu_clsp_clkctrl_clsp_ctrl_rd_bus_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sparc0_cken_cl] => :ctu_sparc0_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sparc1_cken_cl] => :ctu_sparc1_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sparc2_cken_cl] => :ctu_sparc2_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sparc3_cken_cl] => :ctu_sparc3_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sparc4_cken_cl] => :ctu_sparc4_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sparc5_cken_cl] => :ctu_sparc5_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sparc6_cken_cl] => :ctu_sparc6_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sparc7_cken_cl] => :ctu_sparc7_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_scdata0_cken_cl] => :ctu_scdata0_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_scdata1_cken_cl] => :ctu_scdata1_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_scdata2_cken_cl] => :ctu_scdata2_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_scdata3_cken_cl] => :ctu_scdata3_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sctag0_cken_cl] => :ctu_sctag0_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sctag1_cken_cl] => :ctu_sctag1_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sctag2_cken_cl] => :ctu_sctag2_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_sctag3_cken_cl] => :ctu_sctag3_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_dram02_cken_cl] => :ctu_dram02_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_dram13_cken_cl] => :ctu_dram13_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_ccx_cken_cl] => :ctu_ccx_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_fpu_cken_cl] => :ctu_fpu_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_ddr0_cken_cl] => :ctu_ddr0_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_ddr1_cken_cl] => :ctu_ddr1_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_ddr2_cken_cl] => :ctu_ddr2_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_ddr3_cken_cl] => :ctu_ddr3_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_iob_cken_cl] => :ctu_iob_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_efc_cken_cl] => :ctu_efc_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_dbg_cken_cl] => :ctu_dbg_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_jbi_cken_cl] => :ctu_jbi_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_jbusl_cken_cl] => :ctu_jbusl_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_misc_cken_cl] => :ctu_misc_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_jbusr_cken_cl] => :ctu_jbusr_cken_cl
  port [:u_ctu_clsp_clkctrl, :ctu_io_j_err_cl] => :ctu_io_j_err_cl
  port [:u_ctu_clsp_clkctrl, :clkctrl_dn_cl] => :clkctrl_dn_cl
  port [:u_ctu_clsp_clkctrl, :clsp_ctrl_srarm_cl] => :clsp_ctrl_srarm_cl
  port :cmp_clk => [:u_ctu_clsp_clkctrl, :cmp_clk]
  port :io_pwron_rst_l => [:u_ctu_clsp_clkctrl, :io_pwron_rst_l]
  port :creg_cken_vld_cl => [:u_ctu_clsp_clkctrl, :creg_cken_vld_cl]
  port :jbus_tx_sync => [:u_ctu_clsp_clkctrl, :jbus_tx_sync]
  port :start_clk_cl => [:u_ctu_clsp_clkctrl, :start_clk_cl]
  port :rstctrl_idle_cl => [:u_ctu_clsp_clkctrl, :rstctrl_idle_cl]
  port :rstctrl_disclk_cl => [:u_ctu_clsp_clkctrl, :rstctrl_disclk_cl]
  port :rstctrl_enclk_cl => [:u_ctu_clsp_clkctrl, :rstctrl_enclk_cl]
  port :sctag0_ctu_tr_cl => [:u_ctu_clsp_clkctrl, :sctag0_ctu_tr_cl]
  port :sctag1_ctu_tr_cl => [:u_ctu_clsp_clkctrl, :sctag1_ctu_tr_cl]
  port :sctag2_ctu_tr_cl => [:u_ctu_clsp_clkctrl, :sctag2_ctu_tr_cl]
  port :sctag3_ctu_tr_cl => [:u_ctu_clsp_clkctrl, :sctag3_ctu_tr_cl]
  port :iob_ctu_tr_cl => [:u_ctu_clsp_clkctrl, :iob_ctu_tr_cl]
  port :dram02_ctu_tr_cl => [:u_ctu_clsp_clkctrl, :dram02_ctu_tr_cl]
  port :dram13_ctu_tr_cl => [:u_ctu_clsp_clkctrl, :dram13_ctu_tr_cl]
  port :jbi_ctu_tr_cl => [:u_ctu_clsp_clkctrl, :jbi_ctu_tr_cl]
  port :iob_ctu_l2_tr_cl => [:u_ctu_clsp_clkctrl, :iob_ctu_l2_tr_cl]
  port :dbgtrig_dly_cnt_val_cl => [:u_ctu_clsp_clkctrl, :dbgtrig_dly_cnt_val_cl]
  port :update_clkctrl_reg_cl => [:u_ctu_clsp_clkctrl, :update_clkctrl_reg_cl]
  port :clkctrl_data_in_reg => [:u_ctu_clsp_clkctrl, :clkctrl_data_in_reg]
  port :rd_clkctrl_reg_cl => [:u_ctu_clsp_clkctrl, :rd_clkctrl_reg_cl]
  port :stop_id_vld_cl => [:u_ctu_clsp_clkctrl, :stop_id_vld_cl]
  port :stop_id_decoded => [:u_ctu_clsp_clkctrl, :stop_id_decoded]

  instance :u_ctu_clsp_ctrl, CtuClspCtrl
  port :physical_accelerate => [:u_ctu_clsp_ctrl, :physical_accelerate]
  port :physical_dram_queue_empty => [:u_ctu_clsp_ctrl, :physical_dram_queue_empty]
  port [:u_ctu_clsp_ctrl, :start_clk_jl] => :start_clk_jl
  port [:u_ctu_clsp_ctrl, :start_clk_early_jl] => :start_clk_early_jl
  port [:u_ctu_clsp_ctrl, :start_2clk_early_jl] => :start_2clk_early_jl
  port [:u_ctu_clsp_ctrl, :update_shadow_jl] => :update_shadow_jl
  port [:u_ctu_clsp_ctrl, :ctu_dram_selfrsh] => :ctu_dram_selfrsh
  port [:u_ctu_clsp_ctrl, :de_grst_jl] => :de_grst_jl
  port [:u_ctu_clsp_ctrl, :a_grst_jl] => :a_grst_jl
  port [:u_ctu_clsp_ctrl, :dram_a_grst_jl] => :dram_a_grst_jl
  port [:u_ctu_clsp_ctrl, :wrm_rst_ref] => :wrm_rst_ref
  port [:u_ctu_clsp_ctrl, :wrm_rst_fc_ref] => :wrm_rst_fc_ref
  port [:u_ctu_clsp_ctrl, :tst_rst_ref] => :tst_rst_ref
  port [:u_ctu_clsp_ctrl, :ctu_efc_read_start] => :ctu_efc_read_start
  port [:u_ctu_clsp_ctrl, :ctu_iob_wake_thr] => :ctu_iob_wake_thr
  port [:u_ctu_clsp_ctrl, :creg_cken_vld_jl] => :creg_cken_vld_jl
  port [:u_ctu_clsp_ctrl, :ctu_io_j_err] => :ctu_io_j_err
  port [:u_ctu_clsp_ctrl, :ctu_tst_pre_grst_l] => :ctu_tst_pre_grst_l
  port [:u_ctu_clsp_ctrl, :ctu_ddr0_iodll_rst_jl_l] => :ctu_ddr0_iodll_rst_jl_l
  port [:u_ctu_clsp_ctrl, :ctu_ddr1_iodll_rst_jl_l] => :ctu_ddr1_iodll_rst_jl_l
  port [:u_ctu_clsp_ctrl, :ctu_ddr2_iodll_rst_jl_l] => :ctu_ddr2_iodll_rst_jl_l
  port [:u_ctu_clsp_ctrl, :ctu_ddr3_iodll_rst_jl_l] => :ctu_ddr3_iodll_rst_jl_l
  port [:u_ctu_clsp_ctrl, :clsp_bist_dobist] => :clsp_bist_dobist
  port [:u_ctu_clsp_ctrl, :clsp_bist_type] => :clsp_bist_type
  port [:u_ctu_clsp_ctrl, :clsp_bist_ctrl] => :u_ctu_clsp_ctrl_clsp_bist_ctrl
  port [:u_ctu_clsp_ctrl, :rstctrl_disclk_jl] => :rstctrl_disclk_jl
  port [:u_ctu_clsp_ctrl, :rstctrl_enclk_jl] => :rstctrl_enclk_jl
  port [:u_ctu_clsp_ctrl, :rstctrl_idle_jl] => :rstctrl_idle_jl
  port [:u_ctu_clsp_ctrl, :ssiclk_enable] => :ssiclk_enable
  port [:u_ctu_clsp_ctrl, :ctu_iob_resetstat_wr] => :ctu_iob_resetstat_wr
  port [:u_ctu_clsp_ctrl, :ctu_iob_resetstat] => :u_ctu_clsp_ctrl_ctu_iob_resetstat
  port :jbus_clk => [:u_ctu_clsp_ctrl, :jbus_clk]
  port :io_pwron_rst_l => [:u_ctu_clsp_ctrl, :io_pwron_rst_l]
  port :pll_locked_jl => [:u_ctu_clsp_ctrl, :pll_locked_jl]
  port :io_j_rst_l => [:u_ctu_clsp_ctrl, :io_j_rst_l]
  port :frq_chng_pending_jl => [:u_ctu_clsp_ctrl, :frq_chng_pending_jl]
  port :clsp_ctrl_srarm_jl => [:u_ctu_clsp_ctrl, :clsp_ctrl_srarm_jl]
  port :clkctrl_dn_jl => [:u_ctu_clsp_ctrl, :clkctrl_dn_jl]
  port :jbus_grst_jl_l => [:u_ctu_clsp_ctrl, :jbus_grst_jl_l]
  port :io_do_bist => [:u_ctu_clsp_ctrl, :io_do_bist]
  port :io_pll_char_in => [:u_ctu_clsp_ctrl, :io_pll_char_in]
  port :dft_wake_thr => [:u_ctu_clsp_ctrl, :dft_wake_thr]
  port :ctu_ddr0_iodll_rst_l => [:u_ctu_clsp_ctrl, :de_dll_rst_dn]
  port :ctu_io_j_err_jl => [:u_ctu_clsp_ctrl, :ctu_io_j_err_jl]
  port :testmode_l => [:u_ctu_clsp_ctrl, :testmode_l]
  port :u_ctu_clsp_ctrl_bypclksel => [:u_ctu_clsp_ctrl, :bypclksel]
  port :jtag_clsp_ignore_wrm_rst => [:u_ctu_clsp_ctrl, :jtag_clsp_ignore_wrm_rst]

  instance :u_ctu_clsp_pllcnt, CtuClspPllcnt
  port :physical_accelerate => [:u_ctu_clsp_pllcnt, :physical_accelerate]
  port [:u_ctu_clsp_pllcnt, :pll_locked_jl] => :pll_locked_jl
  port [:u_ctu_clsp_pllcnt, :pll_reset_ref_l] => :pll_reset_ref_l
  port [:u_ctu_clsp_pllcnt, :pll_reset_ref_dly1_l] => :pll_reset_ref_dly1_l
  port :pll_raw_clk_out => [:u_ctu_clsp_pllcnt, :pll_raw_clk_out]
  port :io_pwron_rst_l => [:u_ctu_clsp_pllcnt, :io_pwron_rst_l]
  port :testmode_l => [:u_ctu_clsp_pllcnt, :testmode_l]
  port :wrm_rst_ref => [:u_ctu_clsp_pllcnt, :wrm_rst_ref]
  port :wrm_rst_fc_ref => [:u_ctu_clsp_pllcnt, :wrm_rst_fc_ref]
  port :tst_rst_ref => [:u_ctu_clsp_pllcnt, :tst_rst_ref]
  port :u_ctu_clsp_pllcnt_bypclksel => [:u_ctu_clsp_pllcnt, :bypclksel]

  instance :u_ctu_clsp_clkgn, CtuClspClkgn
  port :physical_accelerate => [:u_ctu_clsp_clkgn, :physical_accelerate]
  port [:u_ctu_clsp_clkgn, :jbus_mult_rst_l] => :jbus_mult_rst_l
  port [:u_ctu_clsp_clkgn, :jbus_gclk_dup_out] => :jbus_gclk_dup_out
  port [:u_ctu_clsp_clkgn, :dram_gclk_out] => :dram_gclk_out
  port [:u_ctu_clsp_clkgn, :de_grst_jsync_edge] => :de_grst_jsync_edge
  port [:u_ctu_clsp_clkgn, :de_grst_dsync_edge_dl] => :de_grst_dsync_edge_dl
  port [:u_ctu_clsp_clkgn, :de_dbginit_jsync_edge] => :de_dbginit_jsync_edge
  port [:u_ctu_clsp_clkgn, :de_dbginit_dsync_edge_dl] => :de_dbginit_dsync_edge_dl
  port [:u_ctu_clsp_clkgn, :ctu_jbus_tx_sync_cl] => :ctu_jbus_tx_sync_cl
  port [:u_ctu_clsp_clkgn, :ctu_jbus_rx_sync_cl] => :ctu_jbus_rx_sync_cl
  port [:u_ctu_clsp_clkgn, :ctu_jbi_ssiclk] => :ctu_jbi_ssiclk
  port [:u_ctu_clsp_clkgn, :ctu_dram_tx_sync_cl] => :ctu_dram_tx_sync_cl
  port [:u_ctu_clsp_clkgn, :ctu_dram_rx_sync_cl] => :ctu_dram_rx_sync_cl
  port [:u_ctu_clsp_clkgn, :coin_edge] => :coin_edge
  port [:u_ctu_clsp_clkgn, :cmp_grst_cl_l] => :cmp_grst_cl_l
  port [:u_ctu_clsp_clkgn, :cmp_gclk_out] => :cmp_gclk_out
  port [:u_ctu_clsp_clkgn, :cmp_dbginit_cl_l] => :cmp_dbginit_cl_l
  port [:u_ctu_clsp_clkgn, :a_grst_dl] => :a_grst_dl
  port [:u_ctu_clsp_clkgn, :a_dbginit_dl] => :a_dbginit_dl
  port [:u_ctu_clsp_clkgn, :jbus_gclk_out] => :jbus_gclk_out
  port [:u_ctu_clsp_clkgn, :shadreg_div_dmult] => :u_ctu_clsp_clkgn_shadreg_div_dmult
  port [:u_ctu_clsp_clkgn, :shadreg_div_jmult] => :u_ctu_clsp_clkgn_shadreg_div_jmult
  port :update_shadow_cl => [:u_ctu_clsp_clkgn, :update_shadow_cl]
  port :testmode_l => [:u_ctu_clsp_clkgn, :testmode_l]
  port :stretch_cnt_vec => [:u_ctu_clsp_clkgn, :stretch_cnt_vec]
  port :start_clk_early_jl => [:u_ctu_clsp_clkgn, :start_clk_early_jl]
  port :start_clk_cl => [:u_ctu_clsp_clkgn, :start_clk_cl]
  port :start_2clk_early_jl => [:u_ctu_clsp_clkgn, :start_2clk_early_jl]
  port :ssiclk_enable => [:u_ctu_clsp_clkgn, :ssiclk_enable]
  port :se => [:u_ctu_clsp_clkgn, :se]
  port :reg_jdiv_vec => [:u_ctu_clsp_clkgn, :reg_jdiv_vec]
  port :reg_jdiv_0 => [:u_ctu_clsp_clkgn, :reg_jdiv_0]
  port :reg_div_jmult => [:u_ctu_clsp_clkgn, :reg_div_jmult]
  port :reg_div_dmult => [:u_ctu_clsp_clkgn, :reg_div_dmult]
  port :reg_div_cmult => [:u_ctu_clsp_clkgn, :reg_div_cmult]
  port :reg_ddiv_vec => [:u_ctu_clsp_clkgn, :reg_ddiv_vec]
  port :reg_ddiv_0 => [:u_ctu_clsp_clkgn, :reg_ddiv_0]
  port :reg_cdiv_vec => [:u_ctu_clsp_clkgn, :reg_cdiv_vec]
  port :reg_cdiv_0 => [:u_ctu_clsp_clkgn, :reg_cdiv_0]
  port :pll_reset_ref_dly1_l => [:u_ctu_clsp_clkgn, :pll_reset_ref_dly1_l]
  port :pll_raw_clk_out => [:u_ctu_clsp_clkgn, :pll_raw_clk_out]
  port :pll_clk_out_pre_l => [:u_ctu_clsp_clkgn, :pll_clk_out_pre_l]
  port :pll_clk_out_pre => [:u_ctu_clsp_clkgn, :pll_clk_out_pre]
  port :pll_clk_out_l => [:u_ctu_clsp_clkgn, :pll_clk_out_l]
  port :pll_clk_out => [:u_ctu_clsp_clkgn, :pll_clk_out]
  port :jtag_nstep_vld => [:u_ctu_clsp_clkgn, :jtag_nstep_vld]
  port :jtag_nstep_domain => [:u_ctu_clsp_clkgn, :jtag_nstep_domain]
  port :jtag_nstep_count => [:u_ctu_clsp_clkgn, :jtag_nstep_count]
  port :jtag_clsp_sel_tck2 => [:u_ctu_clsp_clkgn, :jtag_clsp_sel_tck2]
  port :jtag_clsp_sel_jbus => [:u_ctu_clsp_clkgn, :jtag_clsp_sel_jbus]
  port :jtag_clsp_sel_dram => [:u_ctu_clsp_clkgn, :jtag_clsp_sel_dram]
  port :jtag_clsp_sel_cpu => [:u_ctu_clsp_clkgn, :jtag_clsp_sel_cpu]
  port :jtag_clsp_force_cken_jbus => [:u_ctu_clsp_clkgn, :jtag_clsp_force_cken_jbus]
  port :jtag_clsp_force_cken_dram => [:u_ctu_clsp_clkgn, :jtag_clsp_force_cken_dram]
  port :jtag_clsp_force_cken_cmp => [:u_ctu_clsp_clkgn, :jtag_clsp_force_cken_cmp]
  port :jtag_clock_dr => [:u_ctu_clsp_clkgn, :jtag_clock_dr]
  port :jsync_reg_tx2 => [:u_ctu_clsp_clkgn, :jsync_reg_tx2]
  port :jsync_reg_tx1 => [:u_ctu_clsp_clkgn, :jsync_reg_tx1]
  port :jsync_reg_tx0 => [:u_ctu_clsp_clkgn, :jsync_reg_tx0]
  port :jsync_reg_rx2 => [:u_ctu_clsp_clkgn, :jsync_reg_rx2]
  port :jsync_reg_rx1 => [:u_ctu_clsp_clkgn, :jsync_reg_rx1]
  port :jsync_reg_rx0 => [:u_ctu_clsp_clkgn, :jsync_reg_rx0]
  port :jsync_reg_period => [:u_ctu_clsp_clkgn, :jsync_reg_period]
  port :jsync_reg_init => [:u_ctu_clsp_clkgn, :jsync_reg_init]
  port :jbus_tx_sync => [:u_ctu_clsp_clkgn, :jbus_tx_sync]
  port :jbus_clk => [:u_ctu_clsp_clkgn, :jbus_clk]
  port :io_tck2 => [:u_ctu_clsp_clkgn, :io_tck2]
  port :io_pwron_rst_l => [:u_ctu_clsp_clkgn, :io_pwron_rst_l]
  port :dsync_reg_tx2 => [:u_ctu_clsp_clkgn, :dsync_reg_tx2]
  port :dsync_reg_tx1 => [:u_ctu_clsp_clkgn, :dsync_reg_tx1]
  port :dsync_reg_tx0 => [:u_ctu_clsp_clkgn, :dsync_reg_tx0]
  port :dsync_reg_rx2 => [:u_ctu_clsp_clkgn, :dsync_reg_rx2]
  port :dsync_reg_rx1 => [:u_ctu_clsp_clkgn, :dsync_reg_rx1]
  port :dsync_reg_rx0 => [:u_ctu_clsp_clkgn, :dsync_reg_rx0]
  port :dsync_reg_period => [:u_ctu_clsp_clkgn, :dsync_reg_period]
  port :dsync_reg_init => [:u_ctu_clsp_clkgn, :dsync_reg_init]
  port :dram_a_grst_cl => [:u_ctu_clsp_clkgn, :dram_a_grst_cl]
  port :dft_clsp_nstep_capture_l => [:u_ctu_clsp_clkgn, :dft_clsp_nstep_capture_l]
  port :de_grst_cl => [:u_ctu_clsp_clkgn, :de_grst_cl]
  port :de_dbginit_cl => [:u_ctu_clsp_clkgn, :de_dbginit_cl]
  port :ctu_dram_tx_sync_early => [:u_ctu_clsp_clkgn, :ctu_dram_tx_sync_early]
  port :cmp_clk => [:u_ctu_clsp_clkgn, :cmp_clk]
  port :clk_stretch_trig => [:u_ctu_clsp_clkgn, :clk_stretch_trig]
  port :clk_stretch_cnt_val_odd => [:u_ctu_clsp_clkgn, :clk_stretch_cnt_val_odd]
  port :clk_stretch_cnt_val_6 => [:u_ctu_clsp_clkgn, :clk_stretch_cnt_val_6]
  port :a_grst_cl => [:u_ctu_clsp_clkgn, :a_grst_cl]
  port :a_dbginit_cl => [:u_ctu_clsp_clkgn, :a_dbginit_cl]

  behavior do
    dbgtrig_dly_cnt_val_cl <= u_ctu_clsp_synch_jlcl_dbgtrig_dly_cnt_val_cl
    ctu_dll3_byp_val <= u_ctu_clsp_synch_jldl_ctu_dll3_byp_val
    ctu_dll2_byp_val <= u_ctu_clsp_synch_jldl_ctu_dll2_byp_val
    ctu_dll1_byp_val <= u_ctu_clsp_synch_jldl_ctu_dll1_byp_val
    ctu_dll0_byp_val <= u_ctu_clsp_synch_jldl_ctu_dll0_byp_val
    ctu_ddr3_dll_delayctr <= u_ctu_clsp_synch_jldl_ctu_ddr3_dll_delayctr
    ctu_ddr2_dll_delayctr <= u_ctu_clsp_synch_jldl_ctu_ddr2_dll_delayctr
    ctu_ddr1_dll_delayctr <= u_ctu_clsp_synch_jldl_ctu_ddr1_dll_delayctr
    ctu_ddr0_dll_delayctr <= u_ctu_clsp_synch_jldl_ctu_ddr0_dll_delayctr
    ucb_clsp_thr_id_in <= u_ctu_clsp_ucb_thr_id_in
    ucb_clsp_buf_id_in <= u_ctu_clsp_ucb_buf_id_in
    ucb_clsp_addr_in <= u_ctu_clsp_ucb_addr_in
    ucb_clsp_data_in <= u_ctu_clsp_ucb_data_in
    clsp_iob_data <= u_ctu_clsp_ucb_ucb_iob_data
    u_ctu_clsp_ucb_data128 <= lit(0, width: 1)
    u_ctu_clsp_ucb_int_vld <= lit(0, width: 1)
    u_ctu_clsp_ucb_int_typ <= lit(0, width: 4)
    u_ctu_clsp_ucb_int_thr_id <= lit(0, width: 6)
    u_ctu_clsp_ucb_dev_id <= lit(0, width: 9)
    u_ctu_clsp_ucb_int_stat <= lit(0, width: 32)
    u_ctu_clsp_ucb_int_vec <= lit(0, width: 6)
    reg_cdiv_vec <= u_ctu_clsp_creg_reg_cdiv_vec
    reg_ddiv_vec <= u_ctu_clsp_creg_reg_ddiv_vec
    reg_jdiv_vec <= u_ctu_clsp_creg_reg_jdiv_vec
    stretch_cnt_vec <= u_ctu_clsp_creg_stretch_cnt_vec
    reg_div_cmult <= u_ctu_clsp_creg_reg_div_cmult
    reg_div_dmult <= u_ctu_clsp_creg_reg_div_dmult
    reg_div_jmult <= u_ctu_clsp_creg_reg_div_jmult
    dsync_reg_init <= u_ctu_clsp_creg_dsync_reg_init
    dsync_reg_period <= u_ctu_clsp_creg_dsync_reg_period
    dsync_reg_rx0 <= u_ctu_clsp_creg_dsync_reg_rx0
    dsync_reg_rx1 <= u_ctu_clsp_creg_dsync_reg_rx1
    dsync_reg_rx2 <= u_ctu_clsp_creg_dsync_reg_rx2
    dsync_reg_tx0 <= u_ctu_clsp_creg_dsync_reg_tx0
    dsync_reg_tx1 <= u_ctu_clsp_creg_dsync_reg_tx1
    dsync_reg_tx2 <= u_ctu_clsp_creg_dsync_reg_tx2
    jsync_reg_init <= u_ctu_clsp_creg_jsync_reg_init
    jsync_reg_period <= u_ctu_clsp_creg_jsync_reg_period
    jsync_reg_rx0 <= u_ctu_clsp_creg_jsync_reg_rx0
    jsync_reg_rx1 <= u_ctu_clsp_creg_jsync_reg_rx1
    jsync_reg_rx2 <= u_ctu_clsp_creg_jsync_reg_rx2
    jsync_reg_tx0 <= u_ctu_clsp_creg_jsync_reg_tx0
    jsync_reg_tx1 <= u_ctu_clsp_creg_jsync_reg_tx1
    jsync_reg_tx2 <= u_ctu_clsp_creg_jsync_reg_tx2
    ctu_spc_const_maskid <= u_ctu_clsp_creg_ctu_spc_const_maskid
    ctu_ddr0_dll_delayctr_jl <= u_ctu_clsp_creg_ctu_ddr0_dll_delayctr_jl
    ctu_ddr1_dll_delayctr_jl <= u_ctu_clsp_creg_ctu_ddr1_dll_delayctr_jl
    ctu_ddr2_dll_delayctr_jl <= u_ctu_clsp_creg_ctu_ddr2_dll_delayctr_jl
    ctu_ddr3_dll_delayctr_jl <= u_ctu_clsp_creg_ctu_ddr3_dll_delayctr_jl
    clsp_ucb_thr_id_out <= u_ctu_clsp_creg_clsp_ucb_thr_id_out
    clsp_ucb_buf_id_out <= u_ctu_clsp_creg_clsp_ucb_buf_id_out
    clsp_ucb_data_out <= u_ctu_clsp_creg_clsp_ucb_data_out
    dbgtrig_dly_cnt_val <= u_ctu_clsp_creg_dbgtrig_dly_cnt_val
    ctu_dll3_byp_val_jl <= u_ctu_clsp_creg_ctu_dll3_byp_val_jl
    ctu_dll2_byp_val_jl <= u_ctu_clsp_creg_ctu_dll2_byp_val_jl
    ctu_dll1_byp_val_jl <= u_ctu_clsp_creg_ctu_dll1_byp_val_jl
    ctu_dll0_byp_val_jl <= u_ctu_clsp_creg_ctu_dll0_byp_val_jl
    stop_id_decoded <= u_ctu_clsp_creg_stop_id_decoded
    clkctrl_data_in_reg <= u_ctu_clsp_creg_clkctrl_data_in_reg
    u_ctu_clsp_creg_bypclksel <= jtag_clsp_sel_jbus[2]
    clsp_ctrl_rd_bus_cl <= u_ctu_clsp_clkctrl_clsp_ctrl_rd_bus_cl
    clsp_bist_ctrl <= u_ctu_clsp_ctrl_clsp_bist_ctrl
    ctu_iob_resetstat <= u_ctu_clsp_ctrl_ctu_iob_resetstat
    u_ctu_clsp_ctrl_bypclksel <= jtag_clsp_sel_jbus[2]
    u_ctu_clsp_pllcnt_bypclksel <= jtag_clsp_sel_jbus[2]
    shadreg_div_dmult <= u_ctu_clsp_clkgn_shadreg_div_dmult
    shadreg_div_jmult <= u_ctu_clsp_clkgn_shadreg_div_jmult
  end
end
