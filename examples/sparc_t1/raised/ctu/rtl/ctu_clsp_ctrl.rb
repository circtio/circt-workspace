# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_ctrl.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_ctrl.v:35 (fixed configuration)
class CtuClspCtrl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_ctrl"
  end

  input :physical_accelerate
  input :physical_dram_queue_empty
  output :start_clk_jl
  output :start_clk_early_jl
  output :start_2clk_early_jl
  output :update_shadow_jl
  output :ctu_dram_selfrsh
  output :de_grst_jl
  output :a_grst_jl
  output :dram_a_grst_jl
  output :wrm_rst_ref
  output :wrm_rst_fc_ref
  output :tst_rst_ref
  output :ctu_efc_read_start
  output :ctu_iob_wake_thr
  output :creg_cken_vld_jl
  output :ctu_io_j_err
  output :ctu_tst_pre_grst_l
  output :ctu_ddr0_iodll_rst_jl_l
  output :ctu_ddr1_iodll_rst_jl_l
  output :ctu_ddr2_iodll_rst_jl_l
  output :ctu_ddr3_iodll_rst_jl_l
  output :clsp_bist_dobist
  output :clsp_bist_type
  output :clsp_bist_ctrl, width: 6
  output :rstctrl_disclk_jl
  output :rstctrl_enclk_jl
  output :rstctrl_idle_jl
  output :ssiclk_enable
  output :ctu_iob_resetstat_wr
  output :ctu_iob_resetstat, width: 3
  input :jbus_clk
  input :io_pwron_rst_l
  input :pll_locked_jl
  input :io_j_rst_l
  input :frq_chng_pending_jl
  input :clsp_ctrl_srarm_jl
  input :clkctrl_dn_jl
  input :jbus_grst_jl_l
  input :io_do_bist
  input :io_pll_char_in
  input :dft_wake_thr
  input :de_dll_rst_dn
  input :ctu_io_j_err_jl
  input :testmode_l
  input :bypclksel
  input :jtag_clsp_ignore_wrm_rst

  wire :wrm_rst_jl
  wire :wrm_rst_fc_jl
  wire :tst_rst_jl
  wire :jtag_clsp_ignore_wrm_rst_jl
  wire :frq_change
  wire :frq_change_nxt
  wire :j_rst_l
  wire :j_rst_l_dly_l
  wire :j_rst_l_1sht
  wire :j_rst_l_1sht_dly
  wire :ssiclk_enable_nxt
  wire :pll_char_in_jl
  wire :wrm_rst_nxt
  wire :wrm_rst_fc_nxt
  wire :tst_rst_nxt
  wire :start_clk_cnt_dn
  wire :start_clk_cnt_en
  wire :start_clk_cnt_nxt, width: 4
  wire :start_clk_cnt, width: 4
  wire :dram_grst_cnt_dn
  wire :dram_grst_cnt_en
  wire :dram_grst_cnt_nxt, width: 12
  wire :dram_grst_cnt, width: 12
  wire :efc_rd_cnt_en
  wire :efc_rd_cnt_dn
  wire :efc_rd_cnt_nxt, width: 13
  wire :efc_rd_cnt, width: 13
  wire :ctu_efc_read_start_nxt
  wire :nxt_ctrlsm, width: 14
  wire :nxt_ctrlsm_gated, width: 14
  wire :ctrlsm, width: 14
  wire :dll_rst_l
  wire :dll_rst_l_nxt
  wire :start_clk_early_jl_nxt
  wire :a_grst_jl_nxt
  wire :freq_change_stat_nxt
  wire :freq_change_stat
  wire :powron_stat_nxt
  wire :powron_stat
  wire :wrmrst_stat_nxt
  wire :wrmrst_stat
  wire :tst_stat_nxt
  wire :tst_stat
  wire :ctu_dram_selfrsh_nxt
  wire :update_shadow_jl_nxt
  wire :dram_a_grst_jl_nxt
  wire :ctu_iob_resetstat_wr_nxt
  wire :do_bist_pin_ff
  wire :do_bist_pin_jl
  wire :do_bist_type_jl
  wire :clsp_bist_dobist_nxt
  wire :ctu_iob_wake_thr_nxt
  wire :jbus_grst_jl_l_dly1
  wire :jbus_grst_jl_l_dly2
  wire :creg_cken_vld_jl_nxt
  wire :ctu_tst_pre_grst_l_nxt
  wire :start_clk_jl_nxt
  wire :rstctrl_idle_jl_nxt
  wire :de_dll_rst_dn_ff
  wire :do_bist_cnt_enable_nxt
  wire :do_bist_cnt_enable
  wire :do_bist_cnt_dn
  wire :do_bist_cnt_nxt, width: 3
  wire :do_bist_cnt, width: 3
  wire :bypclksel_sync
  wire :clkctrl_dn
  wire :do_bist_cnt_6
  wire :do_bist_cnt_5
  wire :do_bist_cnt_4
  wire :do_bist_cnt_3
  wire :do_bist_cnt_2
  wire :do_bist_cnt_1
  wire :u_j_rst_l_1sht_din
  wire :u_do_bist_ctrl_5_q
  wire :u_do_bist_ctrl_4_q
  wire :u_do_bist_ctrl_3_q
  wire :u_do_bist_ctrl_2_q
  wire :u_do_bist_ctrl_1_q
  wire :u_do_bist_ctrl_0_q
  wire :u_ctrlsm_13_1_din, width: 13
  wire :u_ctrlsm_13_1_q, width: 13
  wire :u_ctrlsm_0_din
  wire :u_ctrlsm_0_q
  wire :u_start_early_2clk_jl_din
  wire :u_creg_cken_vld_jl_din
  wire :u_ssiclk_enable_din
  wire :u_ctu_efc_read_start_nxt_din
  wire :u_ctu_iob_wake_thr_din
  wire :u_clsp_bist_dobist_din
  wire :u_update_shadow_jl_din
  wire :u_dll_rst_l_din
  wire :u_a_grst_jl_din
  wire :u_dram_a_grst_jl_din
  wire :u_rstctrl_idle_jl_din
  wire :u_tst_stat_din
  wire :u_ctu_iob_resetstat_wr_nxt_din
  wire :nxt_ctrlsm_gated_0_0
  wire :nxt_ctrlsm_gated_13_1, width: 13

  instance :u_pll_char_in, CtuSynchronizer177
  port [:u_pll_char_in, :syncdata] => :pll_char_in_jl
  port :jbus_clk => [:u_pll_char_in, :clk]
  port :io_pll_char_in => [:u_pll_char_in, :presyncdata]

  instance :u_jtag_clsp_ignore_wrm_rst, CtuSynchronizer177
  port [:u_jtag_clsp_ignore_wrm_rst, :syncdata] => :jtag_clsp_ignore_wrm_rst_jl
  port :jbus_clk => [:u_jtag_clsp_ignore_wrm_rst, :clk]
  port :jtag_clsp_ignore_wrm_rst => [:u_jtag_clsp_ignore_wrm_rst, :presyncdata]

  instance :u_bypclksel, CtuSynchronizer177
  port [:u_bypclksel, :syncdata] => :bypclksel_sync
  port :jbus_clk => [:u_bypclksel, :clk]
  port :bypclksel => [:u_bypclksel, :presyncdata]

  instance :u_wrm_rst_sync, CtuSynchJlRef
  port [:u_wrm_rst_sync, :syncdata] => :wrm_rst_ref
  port :jbus_clk => [:u_wrm_rst_sync, :jbus_clk]
  port :wrm_rst_jl => [:u_wrm_rst_sync, :presyncdata]

  instance :u_wrm_rst_fc_sync, CtuSynchJlRef
  port [:u_wrm_rst_fc_sync, :syncdata] => :wrm_rst_fc_ref
  port :jbus_clk => [:u_wrm_rst_fc_sync, :jbus_clk]
  port :wrm_rst_fc_jl => [:u_wrm_rst_fc_sync, :presyncdata]

  instance :u_tst_rst_sync, CtuSynchJlRef
  port [:u_tst_rst_sync, :syncdata] => :tst_rst_ref
  port :jbus_clk => [:u_tst_rst_sync, :jbus_clk]
  port :tst_rst_jl => [:u_tst_rst_sync, :presyncdata]

  instance :u_de_dll_rst_dn, DffrlNs20, SIZE: 1
  port :de_dll_rst_dn => [:u_de_dll_rst_dn, :din]
  port :jbus_clk => [:u_de_dll_rst_dn, :clk]
  port :start_clk_jl => [:u_de_dll_rst_dn, :rst_l]
  port [:u_de_dll_rst_dn, :q] => :de_dll_rst_dn_ff

  instance :u_do_bist_pin_ff, DffrlNs20, SIZE: 1
  port :io_do_bist => [:u_do_bist_pin_ff, :din]
  port :jbus_clk => [:u_do_bist_pin_ff, :clk]
  port :start_clk_jl => [:u_do_bist_pin_ff, :rst_l]
  port [:u_do_bist_pin_ff, :q] => :do_bist_pin_ff

  instance :u_j_rst_l, DffrlAsyncNs, SIZE: 1
  port :io_j_rst_l => [:u_j_rst_l, :din]
  port :jbus_clk => [:u_j_rst_l, :clk]
  port :io_pwron_rst_l => [:u_j_rst_l, :rst_l]
  port [:u_j_rst_l, :q] => :j_rst_l

  instance :u_clkctrl_dn_jl, DffNs, SIZE: 1
  port :clkctrl_dn_jl => [:u_clkctrl_dn_jl, :din]
  port :jbus_clk => [:u_clkctrl_dn_jl, :clk]
  port [:u_clkctrl_dn_jl, :q] => :clkctrl_dn

  instance :u_ctu_io_j_err_jl, DffNs, SIZE: 1
  port :ctu_io_j_err_jl => [:u_ctu_io_j_err_jl, :din]
  port :jbus_clk => [:u_ctu_io_j_err_jl, :clk]
  port [:u_ctu_io_j_err_jl, :q] => :ctu_io_j_err

  instance :u_j_rst_l_1sht, DffrlAsyncNs, SIZE: 1
  port :u_j_rst_l_1sht_din => [:u_j_rst_l_1sht, :din]
  port :jbus_clk => [:u_j_rst_l_1sht, :clk]
  port :io_pwron_rst_l => [:u_j_rst_l_1sht, :rst_l]
  port [:u_j_rst_l_1sht, :q] => :j_rst_l_dly_l

  instance :u_j_rst_l_1sht_dly, DffrlAsyncNs, SIZE: 1
  port :j_rst_l_1sht => [:u_j_rst_l_1sht_dly, :din]
  port :jbus_clk => [:u_j_rst_l_1sht_dly, :clk]
  port :io_pwron_rst_l => [:u_j_rst_l_1sht_dly, :rst_l]
  port [:u_j_rst_l_1sht_dly, :q] => :j_rst_l_1sht_dly

  instance :u_do_bist_pin, DffrleNs28, SIZE: 1
  port :do_bist_pin_ff => [:u_do_bist_pin, :din]
  port :start_clk_jl => [:u_do_bist_pin, :rst_l]
  port :j_rst_l_1sht => [:u_do_bist_pin, :en]
  port :jbus_clk => [:u_do_bist_pin, :clk]
  port [:u_do_bist_pin, :q] => :do_bist_pin_jl

  instance :u_do_bist_type, DffrleNs28, SIZE: 1
  port :do_bist_pin_ff => [:u_do_bist_type, :din]
  port :start_clk_jl => [:u_do_bist_type, :rst_l]
  port :j_rst_l_1sht_dly => [:u_do_bist_type, :en]
  port :jbus_clk => [:u_do_bist_type, :clk]
  port [:u_do_bist_type, :q] => :do_bist_type_jl

  instance :u_do_bist_cnt_enable, DffrlNs20, SIZE: 1
  port :do_bist_cnt_enable_nxt => [:u_do_bist_cnt_enable, :din]
  port :jbus_clk => [:u_do_bist_cnt_enable, :clk]
  port :start_clk_jl => [:u_do_bist_cnt_enable, :rst_l]
  port [:u_do_bist_cnt_enable, :q] => :do_bist_cnt_enable

  instance :u_do_bist_ctrl_5, DffrleNs28, SIZE: 1
  port :do_bist_pin_ff => [:u_do_bist_ctrl_5, :din]
  port :start_clk_jl => [:u_do_bist_ctrl_5, :rst_l]
  port :do_bist_cnt_6 => [:u_do_bist_ctrl_5, :en]
  port :jbus_clk => [:u_do_bist_ctrl_5, :clk]
  port [:u_do_bist_ctrl_5, :q] => :u_do_bist_ctrl_5_q

  instance :u_do_bist_ctrl_4, DffrleNs28, SIZE: 1
  port :do_bist_pin_ff => [:u_do_bist_ctrl_4, :din]
  port :start_clk_jl => [:u_do_bist_ctrl_4, :rst_l]
  port :do_bist_cnt_5 => [:u_do_bist_ctrl_4, :en]
  port :jbus_clk => [:u_do_bist_ctrl_4, :clk]
  port [:u_do_bist_ctrl_4, :q] => :u_do_bist_ctrl_4_q

  instance :u_do_bist_ctrl_3, DffrleNs28, SIZE: 1
  port :do_bist_pin_ff => [:u_do_bist_ctrl_3, :din]
  port :start_clk_jl => [:u_do_bist_ctrl_3, :rst_l]
  port :do_bist_cnt_4 => [:u_do_bist_ctrl_3, :en]
  port :jbus_clk => [:u_do_bist_ctrl_3, :clk]
  port [:u_do_bist_ctrl_3, :q] => :u_do_bist_ctrl_3_q

  instance :u_do_bist_ctrl_2, DffrleNs28, SIZE: 1
  port :do_bist_pin_ff => [:u_do_bist_ctrl_2, :din]
  port :start_clk_jl => [:u_do_bist_ctrl_2, :rst_l]
  port :do_bist_cnt_3 => [:u_do_bist_ctrl_2, :en]
  port :jbus_clk => [:u_do_bist_ctrl_2, :clk]
  port [:u_do_bist_ctrl_2, :q] => :u_do_bist_ctrl_2_q

  instance :u_do_bist_ctrl_1, DffrleNs28, SIZE: 1
  port :do_bist_pin_ff => [:u_do_bist_ctrl_1, :din]
  port :start_clk_jl => [:u_do_bist_ctrl_1, :rst_l]
  port :do_bist_cnt_2 => [:u_do_bist_ctrl_1, :en]
  port :jbus_clk => [:u_do_bist_ctrl_1, :clk]
  port [:u_do_bist_ctrl_1, :q] => :u_do_bist_ctrl_1_q

  instance :u_do_bist_ctrl_0, DffrleNs28, SIZE: 1
  port :do_bist_pin_ff => [:u_do_bist_ctrl_0, :din]
  port :start_clk_jl => [:u_do_bist_ctrl_0, :rst_l]
  port :do_bist_cnt_1 => [:u_do_bist_ctrl_0, :en]
  port :jbus_clk => [:u_do_bist_ctrl_0, :clk]
  port [:u_do_bist_ctrl_0, :q] => :u_do_bist_ctrl_0_q

  instance :u_do_bist_cnt, DffrlNs9, SIZE: 3
  port :do_bist_cnt_nxt => [:u_do_bist_cnt, :din]
  port :jbus_clk => [:u_do_bist_cnt, :clk]
  port :start_clk_jl => [:u_do_bist_cnt, :rst_l]
  port [:u_do_bist_cnt, :q] => :do_bist_cnt

  instance :u_dram_rstcnt, DffrlNs195, SIZE: 12
  port :dram_grst_cnt_nxt => [:u_dram_rstcnt, :din]
  port :jbus_clk => [:u_dram_rstcnt, :clk]
  port :start_clk_jl => [:u_dram_rstcnt, :rst_l]
  port [:u_dram_rstcnt, :q] => :dram_grst_cnt

  instance :u_startclk_cnt, DffrlNs, SIZE: 4
  port :start_clk_cnt_nxt => [:u_startclk_cnt, :din]
  port :jbus_clk => [:u_startclk_cnt, :clk]
  port :start_clk_jl => [:u_startclk_cnt, :rst_l]
  port [:u_startclk_cnt, :q] => :start_clk_cnt

  instance :u_efc_rdcnt, DffrlNs196, SIZE: 13
  port :efc_rd_cnt_nxt => [:u_efc_rdcnt, :din]
  port :jbus_clk => [:u_efc_rdcnt, :clk]
  port :start_clk_jl => [:u_efc_rdcnt, :rst_l]
  port [:u_efc_rdcnt, :q] => :efc_rd_cnt

  instance :u_ctrlsm_13_1, DffrlAsyncNs197, SIZE: 13
  port :u_ctrlsm_13_1_din => [:u_ctrlsm_13_1, :din]
  port :jbus_clk => [:u_ctrlsm_13_1, :clk]
  port :io_pwron_rst_l => [:u_ctrlsm_13_1, :rst_l]
  port [:u_ctrlsm_13_1, :q] => :u_ctrlsm_13_1_q

  instance :u_ctrlsm_0, DffslAsyncNs169, SIZE: 1
  port :u_ctrlsm_0_din => [:u_ctrlsm_0, :din]
  port :jbus_clk => [:u_ctrlsm_0, :clk]
  port :io_pwron_rst_l => [:u_ctrlsm_0, :set_l]
  port [:u_ctrlsm_0, :q] => :u_ctrlsm_0_q

  instance :u_start_early_2clk_jl, DffrlAsyncNs, SIZE: 1
  port :u_start_early_2clk_jl_din => [:u_start_early_2clk_jl, :din]
  port :jbus_clk => [:u_start_early_2clk_jl, :clk]
  port :io_pwron_rst_l => [:u_start_early_2clk_jl, :rst_l]
  port [:u_start_early_2clk_jl, :q] => :start_2clk_early_jl

  instance :u_start_early_clk_jl, DffrlAsyncNs, SIZE: 1
  port :start_2clk_early_jl => [:u_start_early_clk_jl, :din]
  port :jbus_clk => [:u_start_early_clk_jl, :clk]
  port :io_pwron_rst_l => [:u_start_early_clk_jl, :rst_l]
  port [:u_start_early_clk_jl, :q] => :start_clk_early_jl_nxt

  instance :u_start_clk_jl, DffrlAsyncNs, SIZE: 1
  port :start_clk_early_jl => [:u_start_clk_jl, :din]
  port :jbus_clk => [:u_start_clk_jl, :clk]
  port :io_pwron_rst_l => [:u_start_clk_jl, :rst_l]
  port [:u_start_clk_jl, :q] => :start_clk_jl

  instance :u_creg_cken_vld_jl, DffrlAsyncNs, SIZE: 1
  port :u_creg_cken_vld_jl_din => [:u_creg_cken_vld_jl, :din]
  port :jbus_clk => [:u_creg_cken_vld_jl, :clk]
  port :io_pwron_rst_l => [:u_creg_cken_vld_jl, :rst_l]
  port [:u_creg_cken_vld_jl, :q] => :creg_cken_vld_jl

  instance :u_ssiclk_enable, DffrlAsyncNs, SIZE: 1
  port :u_ssiclk_enable_din => [:u_ssiclk_enable, :din]
  port :jbus_clk => [:u_ssiclk_enable, :clk]
  port :io_pwron_rst_l => [:u_ssiclk_enable, :rst_l]
  port [:u_ssiclk_enable, :q] => :ssiclk_enable

  instance :u_wrm_rst, DffrlAsyncNs, SIZE: 1
  port :wrm_rst_nxt => [:u_wrm_rst, :din]
  port :jbus_clk => [:u_wrm_rst, :clk]
  port :io_pwron_rst_l => [:u_wrm_rst, :rst_l]
  port [:u_wrm_rst, :q] => :wrm_rst_jl

  instance :u_tst_rst, DffrlAsyncNs, SIZE: 1
  port :tst_rst_nxt => [:u_tst_rst, :din]
  port :jbus_clk => [:u_tst_rst, :clk]
  port :io_pwron_rst_l => [:u_tst_rst, :rst_l]
  port [:u_tst_rst, :q] => :tst_rst_jl

  instance :u_wrm_rst_fc, DffrlAsyncNs, SIZE: 1
  port :wrm_rst_fc_nxt => [:u_wrm_rst_fc, :din]
  port :jbus_clk => [:u_wrm_rst_fc, :clk]
  port :io_pwron_rst_l => [:u_wrm_rst_fc, :rst_l]
  port [:u_wrm_rst_fc, :q] => :wrm_rst_fc_jl

  instance :u_ctu_efc_read_start_nxt, DffNs, SIZE: 1
  port :u_ctu_efc_read_start_nxt_din => [:u_ctu_efc_read_start_nxt, :din]
  port :jbus_clk => [:u_ctu_efc_read_start_nxt, :clk]
  port [:u_ctu_efc_read_start_nxt, :q] => :ctu_efc_read_start

  instance :u_ctu_iob_wake_thr, DffNs, SIZE: 1
  port :u_ctu_iob_wake_thr_din => [:u_ctu_iob_wake_thr, :din]
  port :jbus_clk => [:u_ctu_iob_wake_thr, :clk]
  port [:u_ctu_iob_wake_thr, :q] => :ctu_iob_wake_thr

  instance :u_jbus_grst_jl_l_dly1, DffNs, SIZE: 1
  port :jbus_grst_jl_l => [:u_jbus_grst_jl_l_dly1, :din]
  port :jbus_clk => [:u_jbus_grst_jl_l_dly1, :clk]
  port [:u_jbus_grst_jl_l_dly1, :q] => :jbus_grst_jl_l_dly1

  instance :u_jbus_grst_jl_l_dly2, DffNs, SIZE: 1
  port :jbus_grst_jl_l_dly1 => [:u_jbus_grst_jl_l_dly2, :din]
  port :jbus_clk => [:u_jbus_grst_jl_l_dly2, :clk]
  port [:u_jbus_grst_jl_l_dly2, :q] => :jbus_grst_jl_l_dly2

  instance :u_clsp_bist_dobist, DffrlAsyncNs, SIZE: 1
  port :u_clsp_bist_dobist_din => [:u_clsp_bist_dobist, :din]
  port :jbus_clk => [:u_clsp_bist_dobist, :clk]
  port :io_pwron_rst_l => [:u_clsp_bist_dobist, :rst_l]
  port [:u_clsp_bist_dobist, :q] => :clsp_bist_dobist

  instance :u_update_shadow_jl, DffrlAsyncNs, SIZE: 1
  port :u_update_shadow_jl_din => [:u_update_shadow_jl, :din]
  port :jbus_clk => [:u_update_shadow_jl, :clk]
  port :io_pwron_rst_l => [:u_update_shadow_jl, :rst_l]
  port [:u_update_shadow_jl, :q] => :update_shadow_jl

  instance :u_dll_rst_l, DffrlAsyncNs, SIZE: 1
  port :u_dll_rst_l_din => [:u_dll_rst_l, :din]
  port :jbus_clk => [:u_dll_rst_l, :clk]
  port :io_pwron_rst_l => [:u_dll_rst_l, :rst_l]
  port [:u_dll_rst_l, :q] => :dll_rst_l

  instance :u_ctu_tst_pre_grst_l, DffrlAsyncNs, SIZE: 1
  port :ctu_tst_pre_grst_l_nxt => [:u_ctu_tst_pre_grst_l, :din]
  port :jbus_clk => [:u_ctu_tst_pre_grst_l, :clk]
  port :io_pwron_rst_l => [:u_ctu_tst_pre_grst_l, :rst_l]
  port [:u_ctu_tst_pre_grst_l, :q] => :ctu_tst_pre_grst_l

  instance :u_a_grst_jl, DffrlAsyncNs, SIZE: 1
  port :u_a_grst_jl_din => [:u_a_grst_jl, :din]
  port :jbus_clk => [:u_a_grst_jl, :clk]
  port :io_pwron_rst_l => [:u_a_grst_jl, :rst_l]
  port [:u_a_grst_jl, :q] => :a_grst_jl

  instance :u_dram_a_grst_jl, DffrlAsyncNs, SIZE: 1
  port :u_dram_a_grst_jl_din => [:u_dram_a_grst_jl, :din]
  port :jbus_clk => [:u_dram_a_grst_jl, :clk]
  port :io_pwron_rst_l => [:u_dram_a_grst_jl, :rst_l]
  port [:u_dram_a_grst_jl, :q] => :dram_a_grst_jl

  instance :u_rstctrl_idle_jl, DffrlAsyncNs, SIZE: 1
  port :u_rstctrl_idle_jl_din => [:u_rstctrl_idle_jl, :din]
  port :jbus_clk => [:u_rstctrl_idle_jl, :clk]
  port :io_pwron_rst_l => [:u_rstctrl_idle_jl, :rst_l]
  port [:u_rstctrl_idle_jl, :q] => :rstctrl_idle_jl

  instance :u_frq_change, DffrlAsyncNs, SIZE: 1
  port :frq_change_nxt => [:u_frq_change, :din]
  port :jbus_clk => [:u_frq_change, :clk]
  port :io_pwron_rst_l => [:u_frq_change, :rst_l]
  port [:u_frq_change, :q] => :frq_change

  instance :u_freq_change_stat, DffrlAsyncNs, SIZE: 1
  port :freq_change_stat_nxt => [:u_freq_change_stat, :din]
  port :jbus_clk => [:u_freq_change_stat, :clk]
  port :io_pwron_rst_l => [:u_freq_change_stat, :rst_l]
  port [:u_freq_change_stat, :q] => :freq_change_stat

  instance :u_tst_stat, DffrlAsyncNs, SIZE: 1
  port :u_tst_stat_din => [:u_tst_stat, :din]
  port :jbus_clk => [:u_tst_stat, :clk]
  port :io_pwron_rst_l => [:u_tst_stat, :rst_l]
  port [:u_tst_stat, :q] => :tst_stat

  instance :u_wrmrst_stat, DffrlAsyncNs, SIZE: 1
  port :wrmrst_stat_nxt => [:u_wrmrst_stat, :din]
  port :jbus_clk => [:u_wrmrst_stat, :clk]
  port :io_pwron_rst_l => [:u_wrmrst_stat, :rst_l]
  port [:u_wrmrst_stat, :q] => :wrmrst_stat

  instance :u_powron_stat, DffslAsyncNs169, SIZE: 1
  port :powron_stat_nxt => [:u_powron_stat, :din]
  port :jbus_clk => [:u_powron_stat, :clk]
  port :io_pwron_rst_l => [:u_powron_stat, :set_l]
  port [:u_powron_stat, :q] => :powron_stat

  instance :u_ctu_iob_resetstat_wr_nxt, DffrlAsyncNs, SIZE: 1
  port :u_ctu_iob_resetstat_wr_nxt_din => [:u_ctu_iob_resetstat_wr_nxt, :din]
  port :jbus_clk => [:u_ctu_iob_resetstat_wr_nxt, :clk]
  port :io_pwron_rst_l => [:u_ctu_iob_resetstat_wr_nxt, :rst_l]
  port [:u_ctu_iob_resetstat_wr_nxt, :q] => :ctu_iob_resetstat_wr

  instance :u_ctu_dram_selfrsh_jl, DffrlAsyncNs, SIZE: 1
  port :ctu_dram_selfrsh_nxt => [:u_ctu_dram_selfrsh_jl, :din]
  port :jbus_clk => [:u_ctu_dram_selfrsh_jl, :clk]
  port :io_pwron_rst_l => [:u_ctu_dram_selfrsh_jl, :rst_l]
  port [:u_ctu_dram_selfrsh_jl, :q] => :ctu_dram_selfrsh

  behavior do
    j_rst_l_1sht <= (j_rst_l_dly_l & j_rst_l)
    do_bist_cnt_enable_nxt <= mux(do_bist_cnt_dn, lit(0, width: 1), mux(j_rst_l_1sht_dly, lit(1, width: 1), do_bist_cnt_enable))
    do_bist_cnt_6 <= (do_bist_cnt == lit(6, width: 3))
    do_bist_cnt_5 <= (do_bist_cnt == lit(5, width: 3))
    do_bist_cnt_4 <= (do_bist_cnt == lit(4, width: 3))
    do_bist_cnt_3 <= (do_bist_cnt == lit(3, width: 3))
    do_bist_cnt_2 <= (do_bist_cnt == lit(2, width: 3))
    do_bist_cnt_1 <= (do_bist_cnt == lit(1, width: 3))
    do_bist_cnt_dn <= (do_bist_cnt == lit(1, width: 3))
    do_bist_cnt_nxt <= mux(j_rst_l_1sht_dly, lit(6, width: 3), mux(do_bist_cnt_enable, (do_bist_cnt - lit(1, width: 3)), do_bist_cnt))
    dram_grst_cnt_en <= (u_ctrlsm_13_1_q[8] & clsp_ctrl_srarm_jl)
    dram_grst_cnt_dn <= (dram_grst_cnt == lit(0x640, width: 12))
    _dram_grst_cnt_nxt_1 = ((dram_grst_cnt == lit(15, width: 12)) | ((dram_grst_cnt == lit(0x62c, width: 12)) & (~physical_dram_queue_empty)))
    dram_grst_cnt_nxt <= mux((physical_accelerate & _dram_grst_cnt_nxt_1), lit(0x62c, width: 12), mux(dram_grst_cnt_en, (dram_grst_cnt + lit(1, width: 12)).resize(12), dram_grst_cnt))
    start_clk_cnt_en <= (u_ctrlsm_13_1_q[0] & bypclksel_sync)
    start_clk_cnt_dn <= (start_clk_cnt == lit(15, width: 4))
    start_clk_cnt_nxt <= mux(start_clk_cnt_en, (start_clk_cnt + lit(1, width: 4)).resize(4), start_clk_cnt)
    efc_rd_cnt_en <= u_ctrlsm_13_1_q[5]
    efc_rd_cnt_dn <= (efc_rd_cnt == lit(0x1f40, width: 13))
    efc_rd_cnt_nxt <= mux((physical_accelerate & (efc_rd_cnt == lit(29, width: 13))), lit(0x1ed5, width: 13), mux(efc_rd_cnt_en, (efc_rd_cnt + lit(1, width: 13)).resize(13), efc_rd_cnt))
    _nxt_ctrlsm_2 = mux(((start_clk_jl & (~bypclksel_sync)) | (bypclksel_sync & start_clk_cnt_dn)), lit(4, width: 14), lit(2, width: 14))
    _nxt_ctrlsm_3 = mux(powron_stat, lit(64, width: 14), mux(do_bist_pin_jl, lit(128, width: 14), lit(0x100, width: 14)))
    _nxt_ctrlsm_4 = mux(efc_rd_cnt_dn, mux(do_bist_pin_jl, lit(128, width: 14), lit(0x100, width: 14)), lit(64, width: 14))
    _nxt_ctrlsm_5 = mux(clsp_ctrl_srarm_jl, mux(dram_grst_cnt_dn, lit(0x400, width: 14), lit(0x200, width: 14)), lit(0x800, width: 14))
    _nxt_ctrlsm_6 = mux(clkctrl_dn, mux(frq_change, lit(0x1000, width: 14), lit(0x2000, width: 14)), lit(0x800, width: 14))
    _nxt_ctrlsm_7 = mux((lit(1, width: 1) == u_ctrlsm_13_1_q[12]), mux((~pll_locked_jl), lit(1, width: 14), lit(0x2000, width: 14)), lit(1, width: 14))
    _nxt_ctrlsm_8 = mux((lit(1, width: 1) == u_ctrlsm_13_1_q[10]), _nxt_ctrlsm_6, mux((lit(1, width: 1) == u_ctrlsm_13_1_q[11]), lit(0x2000, width: 14), _nxt_ctrlsm_7))
    _nxt_ctrlsm_9 = mux((lit(1, width: 1) == u_ctrlsm_13_1_q[8]), _nxt_ctrlsm_5, mux((lit(1, width: 1) == u_ctrlsm_13_1_q[9]), lit(0x800, width: 14), _nxt_ctrlsm_8))
    _nxt_ctrlsm_10 = mux((lit(1, width: 1) == u_ctrlsm_13_1_q[7]), mux((jtag_clsp_ignore_wrm_rst_jl | j_rst_l), lit(0x100, width: 14), lit(0x200, width: 14)), _nxt_ctrlsm_9)
    _nxt_ctrlsm_11 = mux((lit(1, width: 1) == u_ctrlsm_13_1_q[6]), mux(dft_wake_thr, lit(0x100, width: 14), lit(128, width: 14)), _nxt_ctrlsm_10)
    _nxt_ctrlsm_12 = mux((lit(1, width: 1) == u_ctrlsm_13_1_q[4]), mux(jbus_grst_jl_l_dly2, _nxt_ctrlsm_3, lit(32, width: 14)), mux((lit(1, width: 1) == u_ctrlsm_13_1_q[5]), _nxt_ctrlsm_4, _nxt_ctrlsm_11))
    _nxt_ctrlsm_13 = mux((lit(1, width: 1) == u_ctrlsm_13_1_q[3]), mux(de_dll_rst_dn_ff, lit(32, width: 14), lit(16, width: 14)), _nxt_ctrlsm_12)
    _nxt_ctrlsm_14 = mux((lit(1, width: 1) == u_ctrlsm_13_1_q[2]), mux(j_rst_l, lit(16, width: 14), lit(8, width: 14)), _nxt_ctrlsm_13)
    _nxt_ctrlsm_15 = mux((lit(1, width: 1) == u_ctrlsm_13_1_q[1]), mux(clkctrl_dn, lit(8, width: 14), lit(4, width: 14)), _nxt_ctrlsm_14)
    nxt_ctrlsm <= mux((lit(1, width: 1) == u_ctrlsm_0_q), mux((pll_locked_jl & (~j_rst_l)), lit(2, width: 14), lit(1, width: 14)), mux((lit(1, width: 1) == u_ctrlsm_13_1_q[0]), _nxt_ctrlsm_2, _nxt_ctrlsm_15))
    start_clk_jl_nxt <= reduce_or(nxt_ctrlsm[12..1])
    start_clk_early_jl <= mux(testmode_l, start_clk_early_jl_nxt, lit(1, width: 1))
    creg_cken_vld_jl_nxt <= reduce_or(nxt_ctrlsm[9..3])
    ssiclk_enable_nxt <= reduce_or(nxt_ctrlsm[10..2])
    _wrm_rst_nxt_16 = ((((u_ctrlsm_13_1_q[12] & pll_locked_jl) & (~j_rst_l)) & (~pll_char_in_jl)) & (~freq_change_stat))
    wrm_rst_nxt <= mux(_wrm_rst_nxt_16, lit(1, width: 1), mux(u_ctrlsm_13_1_q[7], lit(0, width: 1), wrm_rst_jl))
    tst_rst_nxt <= mux((((u_ctrlsm_13_1_q[12] & (~j_rst_l)) & pll_char_in_jl) & pll_locked_jl), lit(1, width: 1), mux(u_ctrlsm_13_1_q[7], lit(0, width: 1), tst_rst_jl))
    _wrm_rst_fc_nxt_17 = ((((u_ctrlsm_13_1_q[10] & nxt_ctrlsm[12]) & (~j_rst_l)) & (~pll_char_in_jl)) & freq_change_stat)
    wrm_rst_fc_nxt <= mux((_wrm_rst_fc_nxt_17 & pll_locked_jl), lit(1, width: 1), mux(u_ctrlsm_13_1_q[7], lit(0, width: 1), wrm_rst_fc_jl))
    ctu_efc_read_start_nxt <= (nxt_ctrlsm[6] & u_ctrlsm_13_1_q[4])
    ctu_iob_wake_thr_nxt <= (((u_ctrlsm_13_1_q[5] & nxt_ctrlsm[8]) | (u_ctrlsm_13_1_q[6] & nxt_ctrlsm[8])) | (u_ctrlsm_13_1_q[4] & nxt_ctrlsm[8]))
    clsp_bist_dobist_nxt <= (((u_ctrlsm_13_1_q[5] & nxt_ctrlsm[7]) | (u_ctrlsm_13_1_q[4] & nxt_ctrlsm[7])) & do_bist_pin_jl)
    clsp_bist_type <= do_bist_type_jl
    update_shadow_jl_nxt <= u_ctrlsm_13_1_q[11]
    ctu_ddr0_iodll_rst_jl_l <= dll_rst_l
    ctu_ddr1_iodll_rst_jl_l <= dll_rst_l
    ctu_ddr2_iodll_rst_jl_l <= dll_rst_l
    ctu_ddr3_iodll_rst_jl_l <= dll_rst_l
    dll_rst_l_nxt <= reduce_or(u_ctrlsm_13_1_q[8..3])
    ctu_tst_pre_grst_l_nxt <= mux((u_ctrlsm_13_1_q[3] & powron_stat), lit(1, width: 1), ctu_tst_pre_grst_l)
    de_grst_jl <= u_ctrlsm_13_1_q[4]
    a_grst_jl_nxt <= (nxt_ctrlsm[9] & u_ctrlsm_13_1_q[7])
    _dram_a_grst_jl_nxt_18 = ((nxt_ctrlsm[10] | u_ctrlsm_13_1_q[9]) | ((nxt_ctrlsm[9] & u_ctrlsm_13_1_q[7]) & (~clsp_ctrl_srarm_jl)))
    dram_a_grst_jl_nxt <= ((_dram_a_grst_jl_nxt_18 | (u_ctrlsm_13_1_q[8] & (~clsp_ctrl_srarm_jl))) | u_ctrlsm_13_1_q[10])
    rstctrl_disclk_jl <= u_ctrlsm_13_1_q[10]
    rstctrl_enclk_jl <= u_ctrlsm_13_1_q[1]
    rstctrl_idle_jl_nxt <= (nxt_ctrlsm[8] | nxt_ctrlsm[13])
    frq_change_nxt <= mux(((u_ctrlsm_13_1_q[7] & frq_chng_pending_jl) & pll_locked_jl), lit(1, width: 1), mux(u_ctrlsm_13_1_q[7], lit(0, width: 1), frq_change))
    freq_change_stat_nxt <= mux(((frq_change & u_ctrlsm_13_1_q[8]) & pll_locked_jl), lit(1, width: 1), mux(ctu_iob_resetstat_wr, lit(0, width: 1), freq_change_stat))
    tst_stat_nxt <= mux(((nxt_ctrlsm[9] & pll_char_in_jl) & pll_locked_jl), lit(1, width: 1), mux(ctu_iob_resetstat_wr, lit(0, width: 1), tst_stat))
    wrmrst_stat_nxt <= mux(((~frq_change) & u_ctrlsm_13_1_q[8]), lit(1, width: 1), mux(ctu_iob_resetstat_wr, lit(0, width: 1), wrmrst_stat))
    powron_stat_nxt <= mux(ctu_iob_resetstat_wr, lit(0, width: 1), powron_stat)
    ctu_iob_resetstat <= cat(freq_change_stat, powron_stat, wrmrst_stat)
    ctu_iob_resetstat_wr_nxt <= (((nxt_ctrlsm[8] & u_ctrlsm_13_1_q[5]) | (nxt_ctrlsm[8] & u_ctrlsm_13_1_q[6])) | (nxt_ctrlsm[8] & u_ctrlsm_13_1_q[4]))
    _ctu_dram_selfrsh_nxt_19 = ((((clsp_ctrl_srarm_jl & u_ctrlsm_13_1_q[7]) & nxt_ctrlsm[9]) & (~pll_char_in_jl)) & pll_locked_jl)
    _ctu_dram_selfrsh_nxt_20 = mux(((nxt_ctrlsm[7] & u_ctrlsm_13_1_q[4]) | ((nxt_ctrlsm[8] & u_ctrlsm_13_1_q[4]) & pll_locked_jl)), lit(0, width: 1), ctu_dram_selfrsh)
    ctu_dram_selfrsh_nxt <= mux(_ctu_dram_selfrsh_nxt_19, lit(1, width: 1), _ctu_dram_selfrsh_nxt_20)
    u_j_rst_l_1sht_din <= (~j_rst_l)
    u_ctrlsm_13_1_din <= nxt_ctrlsm_gated_13_1
    u_ctrlsm_0_din <= nxt_ctrlsm_gated_0_0
    u_start_early_2clk_jl_din <= (start_clk_jl_nxt & pll_locked_jl)
    u_creg_cken_vld_jl_din <= (creg_cken_vld_jl_nxt & pll_locked_jl)
    u_ssiclk_enable_din <= (ssiclk_enable_nxt & pll_locked_jl)
    u_ctu_efc_read_start_nxt_din <= (ctu_efc_read_start_nxt & pll_locked_jl)
    u_ctu_iob_wake_thr_din <= (ctu_iob_wake_thr_nxt & pll_locked_jl)
    u_clsp_bist_dobist_din <= (clsp_bist_dobist_nxt & pll_locked_jl)
    u_update_shadow_jl_din <= (update_shadow_jl_nxt & (pll_locked_jl | bypclksel_sync))
    u_dll_rst_l_din <= (dll_rst_l_nxt & pll_locked_jl)
    u_a_grst_jl_din <= (a_grst_jl_nxt & pll_locked_jl)
    u_dram_a_grst_jl_din <= (dram_a_grst_jl_nxt & pll_locked_jl)
    u_rstctrl_idle_jl_din <= (rstctrl_idle_jl_nxt & pll_locked_jl)
    u_tst_stat_din <= (tst_stat_nxt & pll_locked_jl)
    u_ctu_iob_resetstat_wr_nxt_din <= (ctu_iob_resetstat_wr_nxt & pll_locked_jl)
    nxt_ctrlsm_gated_0_0 <= ((~pll_locked_jl) | nxt_ctrlsm[0])
    nxt_ctrlsm_gated_13_1 <= (pll_locked_jl.replicate(13) & nxt_ctrlsm[13..1])
    nxt_ctrlsm_gated <= cat(nxt_ctrlsm_gated_13_1, nxt_ctrlsm_gated_0_0)
    clsp_bist_ctrl <= cat(
      u_do_bist_ctrl_5_q, u_do_bist_ctrl_4_q, u_do_bist_ctrl_3_q, u_do_bist_ctrl_2_q,
      u_do_bist_ctrl_1_q, u_do_bist_ctrl_0_q
    )
    ctrlsm <= cat(u_ctrlsm_13_1_q, u_ctrlsm_0_q)
  end
end
