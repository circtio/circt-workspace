# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: ctu_clsp_synch_jlcl.v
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

# design/sys/iop/ctu/rtl/ctu_clsp_synch_jlcl.v:29 (fixed configuration)
class CtuClspSynchJlcl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ctu_clsp_synch_jlcl"
  end

  output :update_clkctrl_reg_cl
  output :stop_id_vld_cl
  output :sctag3_ctu_tr_cl
  output :sctag2_ctu_tr_cl
  output :sctag1_ctu_tr_cl
  output :sctag0_ctu_tr_cl
  output :rstctrl_idle_cl
  output :rstctrl_enclk_cl
  output :rstctrl_disclk_cl
  output :rd_clkctrl_reg_cl
  output :jbi_ctu_tr_cl
  output :iob_ctu_tr_cl
  output :iob_ctu_l2_tr_cl
  output :dram_a_grst_cl
  output :dram13_ctu_tr_cl
  output :dram02_ctu_tr_cl
  output :de_grst_cl
  output :de_dbginit_cl
  output :dbgtrig_dly_cnt_val_cl, width: 5
  output :ctu_sparc7_cmp_cken_cg
  output :ctu_sparc6_cmp_cken_cg
  output :ctu_sparc5_cmp_cken_cg
  output :ctu_sparc4_cmp_cken_cg
  output :ctu_sparc3_cmp_cken_cg
  output :ctu_sparc2_cmp_cken_cg
  output :ctu_sparc1_cmp_cken_cg
  output :ctu_sparc0_cmp_cken_cg
  output :ctu_sctag3_cmp_cken_cg
  output :ctu_sctag2_cmp_cken_cg
  output :ctu_sctag1_cmp_cken_cg
  output :ctu_sctag0_cmp_cken_cg
  output :ctu_scdata3_cmp_cken_cg
  output :ctu_scdata2_cmp_cken_cg
  output :ctu_scdata1_cmp_cken_cg
  output :ctu_scdata0_cmp_cken_cg
  output :ctu_misc_cken_pre_jl
  output :ctu_jbusr_cken_pre_jl
  output :ctu_jbusl_cken_pre_jl
  output :ctu_jbi_cmp_cken_cg
  output :ctu_jbi_cken_pre_jl
  output :ctu_iob_cmp_cken_cg
  output :ctu_iob_cken_pre_jl
  output :ctu_io_j_err_jl
  output :ctu_fpu_cmp_cken_cg
  output :ctu_efc_cken_pre_jl
  output :ctu_dram13_cmp_cken_cg
  output :ctu_dram13_cken_pre_jl
  output :ctu_dram02_cmp_cken_cg
  output :ctu_dram02_cken_pre_jl
  output :ctu_dbg_cken_pre_jl
  output :ctu_ccx_cmp_cken_cg
  output :creg_cken_vld_cl
  output :clsp_ctrl_srarm_pre_jl
  output :clkctrl_dn_jl
  output :a_grst_cl
  output :a_dbginit_cl
  output :start_clk_cl
  output :update_shadow_cl
  input :stop_id_vld_jl
  input :sctag3_ctu_tr
  input :sctag2_ctu_tr
  input :sctag1_ctu_tr
  input :sctag0_ctu_tr
  input :rstctrl_idle_jl
  input :rstctrl_enclk_jl
  input :rstctrl_disclk_jl
  input :jbus_tx_sync
  input :jbi_ctu_tr_jl
  input :iob_ctu_tr_jl
  input :iob_ctu_l2_tr_jl
  input :dram_a_grst_jl
  input :dram13_ctu_tr_jl
  input :dram02_ctu_tr_jl
  input :de_grst_jl
  input :de_dbginit_jl
  input :dbgtrig_dly_cnt_val, width: 5
  input :ctu_sparc7_cken_cl
  input :ctu_sparc6_cken_cl
  input :ctu_sparc5_cken_cl
  input :ctu_sparc4_cken_cl
  input :ctu_sparc3_cken_cl
  input :ctu_sparc2_cken_cl
  input :ctu_sparc1_cken_cl
  input :ctu_sparc0_cken_cl
  input :ctu_sctag3_cken_cl
  input :ctu_sctag2_cken_cl
  input :ctu_sctag1_cken_cl
  input :ctu_sctag0_cken_cl
  input :ctu_scdata3_cken_cl
  input :ctu_scdata2_cken_cl
  input :ctu_scdata1_cken_cl
  input :ctu_scdata0_cken_cl
  input :ctu_jbi_cken_cl
  input :ctu_iob_cken_cl
  input :ctu_io_j_err_cl
  input :ctu_fpu_cken_cl
  input :ctu_efc_cken_cl
  input :ctu_dram13_cken_cl
  input :ctu_dram02_cken_cl
  input :ctu_ccx_cken_cl
  input :creg_cken_vld_jl
  input :cmp_clk
  input :clsp_ctrl_srarm_cl
  input :clkctrl_dn_cl
  input :a_grst_jl
  input :a_dbginit_jl
  input :jbus_rx_sync
  input :io_pwron_rst_l
  input :update_shadow_jl
  input :ctu_jbus_rx_sync_cl
  input :ctu_jbusr_cken_cl
  input :ctu_jbusl_cken_cl
  input :ctu_misc_cken_cl
  input :ctu_dbg_cken_cl
  input :update_clkctrl_reg_jl
  input :rd_clkctrl_reg_jl
  input :start_clk_early_jl
  input :jtag_clsp_force_cken_cmp
  input :testmode_l

  wire :sctag0_ctu_tr_ff
  wire :sctag1_ctu_tr_ff
  wire :sctag2_ctu_tr_ff
  wire :sctag3_ctu_tr_ff
  wire :ctu_jbusl_cken_jl_nxt
  wire :ctu_jbusr_cken_jl_nxt
  wire :update_clkctrl_reg_jl_nxt
  wire :rd_clkctrl_reg_jl_nxt
  wire :ctu_misc_cken_jl_nxt
  wire :ctu_dbg_cken_jl_nxt
  wire :start_clk_sync_nxt
  wire :start_clk_tmp_nxt
  wire :start_clk_tmp
  wire :start_clk_dly_nxt
  wire :start_clk_dly1
  wire :start_clk_dly2
  wire :start_clk_dly3
  wire :start_clk_dly4
  wire :start_clk_dly5
  wire :start_clk_dly6
  wire :start_clk_dly7
  wire :update_shadow_cl_nxt
  wire :force_cken
  wire :u_dbgtrig_dly_cnt_val_q, width: 5

  instance :u_start_clk_tmp, DffrlAsyncNs, SIZE: 1
  port :start_clk_tmp_nxt => [:u_start_clk_tmp, :din]
  port :cmp_clk => [:u_start_clk_tmp, :clk]
  port :io_pwron_rst_l => [:u_start_clk_tmp, :rst_l]
  port [:u_start_clk_tmp, :q] => :start_clk_tmp

  instance :u_start_clk_dly1, DffrlAsyncNs, SIZE: 1
  port :start_clk_dly_nxt => [:u_start_clk_dly1, :din]
  port :cmp_clk => [:u_start_clk_dly1, :clk]
  port :io_pwron_rst_l => [:u_start_clk_dly1, :rst_l]
  port [:u_start_clk_dly1, :q] => :start_clk_dly1

  instance :u_start_clk_dly2, DffrlAsyncNs, SIZE: 1
  port :start_clk_dly1 => [:u_start_clk_dly2, :din]
  port :cmp_clk => [:u_start_clk_dly2, :clk]
  port :io_pwron_rst_l => [:u_start_clk_dly2, :rst_l]
  port [:u_start_clk_dly2, :q] => :start_clk_dly2

  instance :u_start_clk_dly3, DffrlAsyncNs, SIZE: 1
  port :start_clk_dly2 => [:u_start_clk_dly3, :din]
  port :cmp_clk => [:u_start_clk_dly3, :clk]
  port :io_pwron_rst_l => [:u_start_clk_dly3, :rst_l]
  port [:u_start_clk_dly3, :q] => :start_clk_dly3

  instance :u_start_clk_dly4, DffrlAsyncNs, SIZE: 1
  port :start_clk_dly3 => [:u_start_clk_dly4, :din]
  port :cmp_clk => [:u_start_clk_dly4, :clk]
  port :io_pwron_rst_l => [:u_start_clk_dly4, :rst_l]
  port [:u_start_clk_dly4, :q] => :start_clk_dly4

  instance :u_start_clk_dly5, DffrlAsyncNs, SIZE: 1
  port :start_clk_dly4 => [:u_start_clk_dly5, :din]
  port :cmp_clk => [:u_start_clk_dly5, :clk]
  port :io_pwron_rst_l => [:u_start_clk_dly5, :rst_l]
  port [:u_start_clk_dly5, :q] => :start_clk_dly5

  instance :u_start_clk_dly6, DffrlAsyncNs, SIZE: 1
  port :start_clk_dly5 => [:u_start_clk_dly6, :din]
  port :cmp_clk => [:u_start_clk_dly6, :clk]
  port :io_pwron_rst_l => [:u_start_clk_dly6, :rst_l]
  port [:u_start_clk_dly6, :q] => :start_clk_dly6

  instance :u_start_clk_dly7, DffrlAsyncNs, SIZE: 1
  port :start_clk_dly6 => [:u_start_clk_dly7, :din]
  port :cmp_clk => [:u_start_clk_dly7, :clk]
  port :io_pwron_rst_l => [:u_start_clk_dly7, :rst_l]
  port [:u_start_clk_dly7, :q] => :start_clk_dly7

  instance :u_start_clk_cl, DffrlAsyncNs, SIZE: 1
  port :start_clk_sync_nxt => [:u_start_clk_cl, :din]
  port :cmp_clk => [:u_start_clk_cl, :clk]
  port :io_pwron_rst_l => [:u_start_clk_cl, :rst_l]
  port [:u_start_clk_cl, :q] => :start_clk_cl

  instance :u_update_shadow_cl, DffrlAsyncNs, SIZE: 1
  port :update_shadow_cl_nxt => [:u_update_shadow_cl, :din]
  port :cmp_clk => [:u_update_shadow_cl, :clk]
  port :io_pwron_rst_l => [:u_update_shadow_cl, :rst_l]
  port [:u_update_shadow_cl, :q] => :update_shadow_cl

  instance :u_ctu_sparc0_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sparc0_cmp_cken_cl, :syncdata] => :ctu_sparc0_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sparc0_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sparc0_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sparc0_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sparc0_cmp_cken_cl, :force_cken]
  port :ctu_sparc0_cken_cl => [:u_ctu_sparc0_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sparc1_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sparc1_cmp_cken_cl, :syncdata] => :ctu_sparc1_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sparc1_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sparc1_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sparc1_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sparc1_cmp_cken_cl, :force_cken]
  port :ctu_sparc1_cken_cl => [:u_ctu_sparc1_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sparc2_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sparc2_cmp_cken_cl, :syncdata] => :ctu_sparc2_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sparc2_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sparc2_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sparc2_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sparc2_cmp_cken_cl, :force_cken]
  port :ctu_sparc2_cken_cl => [:u_ctu_sparc2_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sparc3_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sparc3_cmp_cken_cl, :syncdata] => :ctu_sparc3_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sparc3_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sparc3_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sparc3_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sparc3_cmp_cken_cl, :force_cken]
  port :ctu_sparc3_cken_cl => [:u_ctu_sparc3_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sparc4_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sparc4_cmp_cken_cl, :syncdata] => :ctu_sparc4_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sparc4_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sparc4_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sparc4_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sparc4_cmp_cken_cl, :force_cken]
  port :ctu_sparc4_cken_cl => [:u_ctu_sparc4_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sparc5_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sparc5_cmp_cken_cl, :syncdata] => :ctu_sparc5_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sparc5_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sparc5_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sparc5_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sparc5_cmp_cken_cl, :force_cken]
  port :ctu_sparc5_cken_cl => [:u_ctu_sparc5_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sparc6_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sparc6_cmp_cken_cl, :syncdata] => :ctu_sparc6_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sparc6_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sparc6_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sparc6_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sparc6_cmp_cken_cl, :force_cken]
  port :ctu_sparc6_cken_cl => [:u_ctu_sparc6_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sparc7_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sparc7_cmp_cken_cl, :syncdata] => :ctu_sparc7_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sparc7_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sparc7_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sparc7_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sparc7_cmp_cken_cl, :force_cken]
  port :ctu_sparc7_cken_cl => [:u_ctu_sparc7_cmp_cken_cl, :presyncdata]

  instance :u_ctu_scdata0_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_scdata0_cmp_cken_cl, :syncdata] => :ctu_scdata0_cmp_cken_cg
  port :cmp_clk => [:u_ctu_scdata0_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_scdata0_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_scdata0_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_scdata0_cmp_cken_cl, :force_cken]
  port :ctu_scdata0_cken_cl => [:u_ctu_scdata0_cmp_cken_cl, :presyncdata]

  instance :u_ctu_scdata1_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_scdata1_cmp_cken_cl, :syncdata] => :ctu_scdata1_cmp_cken_cg
  port :cmp_clk => [:u_ctu_scdata1_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_scdata1_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_scdata1_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_scdata1_cmp_cken_cl, :force_cken]
  port :ctu_scdata1_cken_cl => [:u_ctu_scdata1_cmp_cken_cl, :presyncdata]

  instance :u_ctu_scdata2_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_scdata2_cmp_cken_cl, :syncdata] => :ctu_scdata2_cmp_cken_cg
  port :cmp_clk => [:u_ctu_scdata2_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_scdata2_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_scdata2_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_scdata2_cmp_cken_cl, :force_cken]
  port :ctu_scdata2_cken_cl => [:u_ctu_scdata2_cmp_cken_cl, :presyncdata]

  instance :u_ctu_scdata3_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_scdata3_cmp_cken_cl, :syncdata] => :ctu_scdata3_cmp_cken_cg
  port :cmp_clk => [:u_ctu_scdata3_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_scdata3_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_scdata3_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_scdata3_cmp_cken_cl, :force_cken]
  port :ctu_scdata3_cken_cl => [:u_ctu_scdata3_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sctag0_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sctag0_cmp_cken_cl, :syncdata] => :ctu_sctag0_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sctag0_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sctag0_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sctag0_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sctag0_cmp_cken_cl, :force_cken]
  port :ctu_sctag0_cken_cl => [:u_ctu_sctag0_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sctag1_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sctag1_cmp_cken_cl, :syncdata] => :ctu_sctag1_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sctag1_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sctag1_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sctag1_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sctag1_cmp_cken_cl, :force_cken]
  port :ctu_sctag1_cken_cl => [:u_ctu_sctag1_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sctag2_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sctag2_cmp_cken_cl, :syncdata] => :ctu_sctag2_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sctag2_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sctag2_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sctag2_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sctag2_cmp_cken_cl, :force_cken]
  port :ctu_sctag2_cken_cl => [:u_ctu_sctag2_cmp_cken_cl, :presyncdata]

  instance :u_ctu_sctag3_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_sctag3_cmp_cken_cl, :syncdata] => :ctu_sctag3_cmp_cken_cg
  port :cmp_clk => [:u_ctu_sctag3_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_sctag3_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_sctag3_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_sctag3_cmp_cken_cl, :force_cken]
  port :ctu_sctag3_cken_cl => [:u_ctu_sctag3_cmp_cken_cl, :presyncdata]

  instance :u_ctu_ccx_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_ccx_cmp_cken_cl, :syncdata] => :ctu_ccx_cmp_cken_cg
  port :cmp_clk => [:u_ctu_ccx_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_ccx_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_ccx_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_ccx_cmp_cken_cl, :force_cken]
  port :ctu_ccx_cken_cl => [:u_ctu_ccx_cmp_cken_cl, :presyncdata]

  instance :u_ctu_fpu_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_fpu_cmp_cken_cl, :syncdata] => :ctu_fpu_cmp_cken_cg
  port :cmp_clk => [:u_ctu_fpu_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_fpu_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_fpu_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_fpu_cmp_cken_cl, :force_cken]
  port :ctu_fpu_cken_cl => [:u_ctu_fpu_cmp_cken_cl, :presyncdata]

  instance :u_ctu_iob_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_iob_cmp_cken_cl, :syncdata] => :ctu_iob_cmp_cken_cg
  port :cmp_clk => [:u_ctu_iob_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_iob_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_iob_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_iob_cmp_cken_cl, :force_cken]
  port :ctu_iob_cken_cl => [:u_ctu_iob_cmp_cken_cl, :presyncdata]

  instance :u_ctu_jbi_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_jbi_cmp_cken_cl, :syncdata] => :ctu_jbi_cmp_cken_cg
  port :cmp_clk => [:u_ctu_jbi_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_jbi_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_jbi_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_jbi_cmp_cken_cl, :force_cken]
  port :ctu_jbi_cken_cl => [:u_ctu_jbi_cmp_cken_cl, :presyncdata]

  instance :u_ctu_dram02_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_dram02_cmp_cken_cl, :syncdata] => :ctu_dram02_cmp_cken_cg
  port :cmp_clk => [:u_ctu_dram02_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_dram02_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_dram02_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_dram02_cmp_cken_cl, :force_cken]
  port :ctu_dram02_cken_cl => [:u_ctu_dram02_cmp_cken_cl, :presyncdata]

  instance :u_ctu_dram13_cmp_cken_cl, CtuSynchClCg, SIZE: 1
  port [:u_ctu_dram13_cmp_cken_cl, :syncdata] => :ctu_dram13_cmp_cken_cg
  port :cmp_clk => [:u_ctu_dram13_cmp_cken_cl, :cmp_clk]
  port :start_clk_cl => [:u_ctu_dram13_cmp_cken_cl, :start_clk_cl]
  port :io_pwron_rst_l => [:u_ctu_dram13_cmp_cken_cl, :arst_l]
  port :force_cken => [:u_ctu_dram13_cmp_cken_cl, :force_cken]
  port :ctu_dram13_cken_cl => [:u_ctu_dram13_cmp_cken_cl, :presyncdata]

  instance :u_grst_en, DffrleNs28, SIZE: 1
  port :de_grst_jl => [:u_grst_en, :din]
  port :start_clk_cl => [:u_grst_en, :rst_l]
  port :jbus_rx_sync => [:u_grst_en, :en]
  port :cmp_clk => [:u_grst_en, :clk]
  port [:u_grst_en, :q] => :de_grst_cl

  instance :u_grst_dis, DffrleNs28, SIZE: 1
  port :a_grst_jl => [:u_grst_dis, :din]
  port :start_clk_cl => [:u_grst_dis, :rst_l]
  port :jbus_rx_sync => [:u_grst_dis, :en]
  port :cmp_clk => [:u_grst_dis, :clk]
  port [:u_grst_dis, :q] => :a_grst_cl

  instance :u_dram_grst_dis, DffrleNs28, SIZE: 1
  port :dram_a_grst_jl => [:u_dram_grst_dis, :din]
  port :start_clk_cl => [:u_dram_grst_dis, :rst_l]
  port :jbus_rx_sync => [:u_dram_grst_dis, :en]
  port :cmp_clk => [:u_dram_grst_dis, :clk]
  port [:u_dram_grst_dis, :q] => :dram_a_grst_cl

  instance :u_de_dbginit, DffrleNs28, SIZE: 1
  port :de_dbginit_jl => [:u_de_dbginit, :din]
  port :start_clk_cl => [:u_de_dbginit, :rst_l]
  port :jbus_rx_sync => [:u_de_dbginit, :en]
  port :cmp_clk => [:u_de_dbginit, :clk]
  port [:u_de_dbginit, :q] => :de_dbginit_cl

  instance :u_a_dbginit, DffrleNs28, SIZE: 1
  port :a_dbginit_jl => [:u_a_dbginit, :din]
  port :start_clk_cl => [:u_a_dbginit, :rst_l]
  port :jbus_rx_sync => [:u_a_dbginit, :en]
  port :cmp_clk => [:u_a_dbginit, :clk]
  port [:u_a_dbginit, :q] => :a_dbginit_cl

  instance :u_sctag0_ctu_tr_ff, DffrlNs20, SIZE: 1
  port :sctag0_ctu_tr => [:u_sctag0_ctu_tr_ff, :din]
  port :cmp_clk => [:u_sctag0_ctu_tr_ff, :clk]
  port :start_clk_cl => [:u_sctag0_ctu_tr_ff, :rst_l]
  port [:u_sctag0_ctu_tr_ff, :q] => :sctag0_ctu_tr_ff

  instance :u_sctag1_ctu_tr_ff, DffrlNs20, SIZE: 1
  port :sctag1_ctu_tr => [:u_sctag1_ctu_tr_ff, :din]
  port :cmp_clk => [:u_sctag1_ctu_tr_ff, :clk]
  port :start_clk_cl => [:u_sctag1_ctu_tr_ff, :rst_l]
  port [:u_sctag1_ctu_tr_ff, :q] => :sctag1_ctu_tr_ff

  instance :u_sctag2_ctu_tr_ff, DffrlNs20, SIZE: 1
  port :sctag2_ctu_tr => [:u_sctag2_ctu_tr_ff, :din]
  port :cmp_clk => [:u_sctag2_ctu_tr_ff, :clk]
  port :start_clk_cl => [:u_sctag2_ctu_tr_ff, :rst_l]
  port [:u_sctag2_ctu_tr_ff, :q] => :sctag2_ctu_tr_ff

  instance :u_sctag3_ctu_tr_ff, DffrlNs20, SIZE: 1
  port :sctag3_ctu_tr => [:u_sctag3_ctu_tr_ff, :din]
  port :cmp_clk => [:u_sctag3_ctu_tr_ff, :clk]
  port :start_clk_cl => [:u_sctag3_ctu_tr_ff, :rst_l]
  port [:u_sctag3_ctu_tr_ff, :q] => :sctag3_ctu_tr_ff

  instance :u_sctag0_ctu_tr_cl, DffrlNs20, SIZE: 1
  port :sctag0_ctu_tr_ff => [:u_sctag0_ctu_tr_cl, :din]
  port :cmp_clk => [:u_sctag0_ctu_tr_cl, :clk]
  port :start_clk_cl => [:u_sctag0_ctu_tr_cl, :rst_l]
  port [:u_sctag0_ctu_tr_cl, :q] => :sctag0_ctu_tr_cl

  instance :u_sctag1_ctu_tr_cl, DffrlNs20, SIZE: 1
  port :sctag1_ctu_tr_ff => [:u_sctag1_ctu_tr_cl, :din]
  port :cmp_clk => [:u_sctag1_ctu_tr_cl, :clk]
  port :start_clk_cl => [:u_sctag1_ctu_tr_cl, :rst_l]
  port [:u_sctag1_ctu_tr_cl, :q] => :sctag1_ctu_tr_cl

  instance :u_sctag2_ctu_tr_cl, DffrlNs20, SIZE: 1
  port :sctag2_ctu_tr_ff => [:u_sctag2_ctu_tr_cl, :din]
  port :cmp_clk => [:u_sctag2_ctu_tr_cl, :clk]
  port :start_clk_cl => [:u_sctag2_ctu_tr_cl, :rst_l]
  port [:u_sctag2_ctu_tr_cl, :q] => :sctag2_ctu_tr_cl

  instance :u_sctag3_ctu_tr_cl, DffrlNs20, SIZE: 1
  port :sctag3_ctu_tr_ff => [:u_sctag3_ctu_tr_cl, :din]
  port :cmp_clk => [:u_sctag3_ctu_tr_cl, :clk]
  port :start_clk_cl => [:u_sctag3_ctu_tr_cl, :rst_l]
  port [:u_sctag3_ctu_tr_cl, :q] => :sctag3_ctu_tr_cl

  instance :u_creg_cken_vld_cl, DffrleNs28, SIZE: 1
  port :creg_cken_vld_jl => [:u_creg_cken_vld_cl, :din]
  port :start_clk_cl => [:u_creg_cken_vld_cl, :rst_l]
  port :jbus_rx_sync => [:u_creg_cken_vld_cl, :en]
  port :cmp_clk => [:u_creg_cken_vld_cl, :clk]
  port [:u_creg_cken_vld_cl, :q] => :creg_cken_vld_cl

  instance :u_rstctrl_idle_cl, DffrleNs28, SIZE: 1
  port :rstctrl_idle_jl => [:u_rstctrl_idle_cl, :din]
  port :start_clk_cl => [:u_rstctrl_idle_cl, :rst_l]
  port :jbus_rx_sync => [:u_rstctrl_idle_cl, :en]
  port :cmp_clk => [:u_rstctrl_idle_cl, :clk]
  port [:u_rstctrl_idle_cl, :q] => :rstctrl_idle_cl

  instance :u_rstctrl_disclk_cl, DffrleNs28, SIZE: 1
  port :rstctrl_disclk_jl => [:u_rstctrl_disclk_cl, :din]
  port :start_clk_cl => [:u_rstctrl_disclk_cl, :rst_l]
  port :jbus_rx_sync => [:u_rstctrl_disclk_cl, :en]
  port :cmp_clk => [:u_rstctrl_disclk_cl, :clk]
  port [:u_rstctrl_disclk_cl, :q] => :rstctrl_disclk_cl

  instance :u_rstctrl_enclk_cl, DffrleNs28, SIZE: 1
  port :rstctrl_enclk_jl => [:u_rstctrl_enclk_cl, :din]
  port :start_clk_cl => [:u_rstctrl_enclk_cl, :rst_l]
  port :jbus_rx_sync => [:u_rstctrl_enclk_cl, :en]
  port :cmp_clk => [:u_rstctrl_enclk_cl, :clk]
  port [:u_rstctrl_enclk_cl, :q] => :rstctrl_enclk_cl

  instance :u_iob_ctu_tr_cl, DffrleNs28, SIZE: 1
  port :iob_ctu_tr_jl => [:u_iob_ctu_tr_cl, :din]
  port :start_clk_cl => [:u_iob_ctu_tr_cl, :rst_l]
  port :jbus_rx_sync => [:u_iob_ctu_tr_cl, :en]
  port :cmp_clk => [:u_iob_ctu_tr_cl, :clk]
  port [:u_iob_ctu_tr_cl, :q] => :iob_ctu_tr_cl

  instance :u_dram02_ctu_tr_cl, DffrleNs28, SIZE: 1
  port :dram02_ctu_tr_jl => [:u_dram02_ctu_tr_cl, :din]
  port :start_clk_cl => [:u_dram02_ctu_tr_cl, :rst_l]
  port :jbus_rx_sync => [:u_dram02_ctu_tr_cl, :en]
  port :cmp_clk => [:u_dram02_ctu_tr_cl, :clk]
  port [:u_dram02_ctu_tr_cl, :q] => :dram02_ctu_tr_cl

  instance :u_dram13_ctu_tr_cl, DffrleNs28, SIZE: 1
  port :dram13_ctu_tr_jl => [:u_dram13_ctu_tr_cl, :din]
  port :start_clk_cl => [:u_dram13_ctu_tr_cl, :rst_l]
  port :jbus_rx_sync => [:u_dram13_ctu_tr_cl, :en]
  port :cmp_clk => [:u_dram13_ctu_tr_cl, :clk]
  port [:u_dram13_ctu_tr_cl, :q] => :dram13_ctu_tr_cl

  instance :u_jbi_ctu_tr_cl, DffrleNs28, SIZE: 1
  port :jbi_ctu_tr_jl => [:u_jbi_ctu_tr_cl, :din]
  port :start_clk_cl => [:u_jbi_ctu_tr_cl, :rst_l]
  port :jbus_rx_sync => [:u_jbi_ctu_tr_cl, :en]
  port :cmp_clk => [:u_jbi_ctu_tr_cl, :clk]
  port [:u_jbi_ctu_tr_cl, :q] => :jbi_ctu_tr_cl

  instance :u_iob_ctu_l2_tr_cl, DffrleNs28, SIZE: 1
  port :iob_ctu_l2_tr_jl => [:u_iob_ctu_l2_tr_cl, :din]
  port :start_clk_cl => [:u_iob_ctu_l2_tr_cl, :rst_l]
  port :jbus_rx_sync => [:u_iob_ctu_l2_tr_cl, :en]
  port :cmp_clk => [:u_iob_ctu_l2_tr_cl, :clk]
  port [:u_iob_ctu_l2_tr_cl, :q] => :iob_ctu_l2_tr_cl

  instance :u_stop_id_vld_cl, DffrleNs28, SIZE: 1
  port :stop_id_vld_jl => [:u_stop_id_vld_cl, :din]
  port :start_clk_cl => [:u_stop_id_vld_cl, :rst_l]
  port :jbus_rx_sync => [:u_stop_id_vld_cl, :en]
  port :cmp_clk => [:u_stop_id_vld_cl, :clk]
  port [:u_stop_id_vld_cl, :q] => :stop_id_vld_cl

  instance :u_dbgtrig_dly_cnt_val, DffrleNs30, SIZE: 5
  port :dbgtrig_dly_cnt_val => [:u_dbgtrig_dly_cnt_val, :din]
  port :start_clk_cl => [:u_dbgtrig_dly_cnt_val, :rst_l]
  port :jbus_rx_sync => [:u_dbgtrig_dly_cnt_val, :en]
  port :cmp_clk => [:u_dbgtrig_dly_cnt_val, :clk]
  port [:u_dbgtrig_dly_cnt_val, :q] => :u_dbgtrig_dly_cnt_val_q

  instance :u_update_clkctrl_reg_cl, DffrlAsyncNs, SIZE: 1
  port :update_clkctrl_reg_jl_nxt => [:u_update_clkctrl_reg_cl, :din]
  port :cmp_clk => [:u_update_clkctrl_reg_cl, :clk]
  port :io_pwron_rst_l => [:u_update_clkctrl_reg_cl, :rst_l]
  port [:u_update_clkctrl_reg_cl, :q] => :update_clkctrl_reg_cl

  instance :u_rd_clkctrl_reg_jl, DffrlAsyncNs, SIZE: 1
  port :rd_clkctrl_reg_jl_nxt => [:u_rd_clkctrl_reg_jl, :din]
  port :cmp_clk => [:u_rd_clkctrl_reg_jl, :clk]
  port :io_pwron_rst_l => [:u_rd_clkctrl_reg_jl, :rst_l]
  port [:u_rd_clkctrl_reg_jl, :q] => :rd_clkctrl_reg_cl

  instance :u_clkctrl_dn_jl, DffrleNs28, SIZE: 1
  port :clkctrl_dn_cl => [:u_clkctrl_dn_jl, :din]
  port :start_clk_cl => [:u_clkctrl_dn_jl, :rst_l]
  port :jbus_tx_sync => [:u_clkctrl_dn_jl, :en]
  port :cmp_clk => [:u_clkctrl_dn_jl, :clk]
  port [:u_clkctrl_dn_jl, :q] => :clkctrl_dn_jl

  instance :u_ctu_io_j_err_jl, DffrleNs28, SIZE: 1
  port :ctu_io_j_err_cl => [:u_ctu_io_j_err_jl, :din]
  port :start_clk_cl => [:u_ctu_io_j_err_jl, :rst_l]
  port :jbus_tx_sync => [:u_ctu_io_j_err_jl, :en]
  port :cmp_clk => [:u_ctu_io_j_err_jl, :clk]
  port [:u_ctu_io_j_err_jl, :q] => :ctu_io_j_err_jl

  instance :u_ctu_dram02_cken_jl, DffrleNs28, SIZE: 1
  port :ctu_dram02_cken_cl => [:u_ctu_dram02_cken_jl, :din]
  port :start_clk_cl => [:u_ctu_dram02_cken_jl, :rst_l]
  port :jbus_tx_sync => [:u_ctu_dram02_cken_jl, :en]
  port :cmp_clk => [:u_ctu_dram02_cken_jl, :clk]
  port [:u_ctu_dram02_cken_jl, :q] => :ctu_dram02_cken_pre_jl

  instance :u_ctu_dram13_cken_jl, DffrleNs28, SIZE: 1
  port :ctu_dram13_cken_cl => [:u_ctu_dram13_cken_jl, :din]
  port :start_clk_cl => [:u_ctu_dram13_cken_jl, :rst_l]
  port :jbus_tx_sync => [:u_ctu_dram13_cken_jl, :en]
  port :cmp_clk => [:u_ctu_dram13_cken_jl, :clk]
  port [:u_ctu_dram13_cken_jl, :q] => :ctu_dram13_cken_pre_jl

  instance :u_ctu_iob_cken_jl, DffrleNs28, SIZE: 1
  port :ctu_iob_cken_cl => [:u_ctu_iob_cken_jl, :din]
  port :start_clk_cl => [:u_ctu_iob_cken_jl, :rst_l]
  port :jbus_tx_sync => [:u_ctu_iob_cken_jl, :en]
  port :cmp_clk => [:u_ctu_iob_cken_jl, :clk]
  port [:u_ctu_iob_cken_jl, :q] => :ctu_iob_cken_pre_jl

  instance :u_ctu_efc_cken_jl, DffrleNs28, SIZE: 1
  port :ctu_efc_cken_cl => [:u_ctu_efc_cken_jl, :din]
  port :start_clk_cl => [:u_ctu_efc_cken_jl, :rst_l]
  port :jbus_tx_sync => [:u_ctu_efc_cken_jl, :en]
  port :cmp_clk => [:u_ctu_efc_cken_jl, :clk]
  port [:u_ctu_efc_cken_jl, :q] => :ctu_efc_cken_pre_jl

  instance :u_ctu_jbusl_cken_jl, DffslAsyncNs169, SIZE: 1
  port :ctu_jbusl_cken_jl_nxt => [:u_ctu_jbusl_cken_jl, :din]
  port :cmp_clk => [:u_ctu_jbusl_cken_jl, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbusl_cken_jl, :set_l]
  port [:u_ctu_jbusl_cken_jl, :q] => :ctu_jbusl_cken_pre_jl

  instance :u_ctu_jbusr_cken_jl, DffslAsyncNs169, SIZE: 1
  port :ctu_jbusr_cken_jl_nxt => [:u_ctu_jbusr_cken_jl, :din]
  port :cmp_clk => [:u_ctu_jbusr_cken_jl, :clk]
  port :io_pwron_rst_l => [:u_ctu_jbusr_cken_jl, :set_l]
  port [:u_ctu_jbusr_cken_jl, :q] => :ctu_jbusr_cken_pre_jl

  instance :u_ctu_jbi_cken_jl, DffrleNs28, SIZE: 1
  port :ctu_jbi_cken_cl => [:u_ctu_jbi_cken_jl, :din]
  port :start_clk_cl => [:u_ctu_jbi_cken_jl, :rst_l]
  port :jbus_tx_sync => [:u_ctu_jbi_cken_jl, :en]
  port :cmp_clk => [:u_ctu_jbi_cken_jl, :clk]
  port [:u_ctu_jbi_cken_jl, :q] => :ctu_jbi_cken_pre_jl

  instance :u_ctu_dbg_cken_jl, DffslAsyncNs169, SIZE: 1
  port :ctu_dbg_cken_jl_nxt => [:u_ctu_dbg_cken_jl, :din]
  port :cmp_clk => [:u_ctu_dbg_cken_jl, :clk]
  port :io_pwron_rst_l => [:u_ctu_dbg_cken_jl, :set_l]
  port [:u_ctu_dbg_cken_jl, :q] => :ctu_dbg_cken_pre_jl

  instance :u_ctu_misc_cken_jl, DffslAsyncNs169, SIZE: 1
  port :ctu_misc_cken_jl_nxt => [:u_ctu_misc_cken_jl, :din]
  port :cmp_clk => [:u_ctu_misc_cken_jl, :clk]
  port :io_pwron_rst_l => [:u_ctu_misc_cken_jl, :set_l]
  port [:u_ctu_misc_cken_jl, :q] => :ctu_misc_cken_pre_jl

  instance :u_clsp_ctrl_srarm_pre_jl, DffrleNs28, SIZE: 1
  port :clsp_ctrl_srarm_cl => [:u_clsp_ctrl_srarm_pre_jl, :din]
  port :start_clk_cl => [:u_clsp_ctrl_srarm_pre_jl, :rst_l]
  port :jbus_tx_sync => [:u_clsp_ctrl_srarm_pre_jl, :en]
  port :cmp_clk => [:u_clsp_ctrl_srarm_pre_jl, :clk]
  port [:u_clsp_ctrl_srarm_pre_jl, :q] => :clsp_ctrl_srarm_pre_jl

  behavior do
    force_cken <= (jtag_clsp_force_cken_cmp | (~testmode_l))
    start_clk_tmp_nxt <= mux(ctu_jbus_rx_sync_cl, lit(1, width: 1), start_clk_tmp)
    start_clk_dly_nxt <= mux((ctu_jbus_rx_sync_cl & start_clk_tmp), lit(1, width: 1), start_clk_dly1)
    start_clk_sync_nxt <= (mux(jbus_rx_sync, start_clk_early_jl, start_clk_cl) & start_clk_dly7)
    update_shadow_cl_nxt <= (mux(jbus_rx_sync, update_shadow_jl, update_shadow_cl) & start_clk_cl)
    update_clkctrl_reg_jl_nxt <= (mux(jbus_rx_sync, update_clkctrl_reg_jl, update_clkctrl_reg_cl) & start_clk_cl)
    rd_clkctrl_reg_jl_nxt <= (mux(jbus_rx_sync, rd_clkctrl_reg_jl, rd_clkctrl_reg_cl) & start_clk_cl)
    ctu_jbusl_cken_jl_nxt <= mux(start_clk_cl, mux(jbus_rx_sync, ctu_jbusl_cken_cl, ctu_jbusl_cken_pre_jl), lit(1, width: 1))
    ctu_jbusr_cken_jl_nxt <= mux(start_clk_cl, mux(jbus_rx_sync, ctu_jbusr_cken_cl, ctu_jbusr_cken_pre_jl), lit(1, width: 1))
    ctu_dbg_cken_jl_nxt <= mux(start_clk_cl, mux(jbus_rx_sync, ctu_dbg_cken_cl, ctu_dbg_cken_pre_jl), lit(1, width: 1))
    ctu_misc_cken_jl_nxt <= mux(start_clk_cl, mux(jbus_rx_sync, ctu_misc_cken_cl, ctu_misc_cken_pre_jl), lit(1, width: 1))
    dbgtrig_dly_cnt_val_cl <= u_dbgtrig_dly_cnt_val_q
  end
end
