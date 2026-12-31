# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_sbs_ctl.v
# // Copyright (C) 1995-2007 Sun Microsystems, Inc. All Rights Reserved
# // 4150 Network Circle, Santa Clara, California 95054, U.S.A.
# //
# // * DO NOT ALTER OR REMOVE COPYRIGHT NOTICES OR THIS FILE HEADER.
# //
# // This program is free software; you can redistribute it and/or modify
# // it under the terms of the GNU General Public License as published by
# // the Free Software Foundation; version 2 of the License.
# //
# // This program is distributed in the hope that it will be useful,
# // but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# // GNU General Public License for more details.
# //
# // You should have received a copy of the GNU General Public License
# // along with this program; if not, write to the Free Software
# // Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
# //
# // For the avoidance of doubt, and except that if any non-GPL license
# // choice is available it will apply instead, Sun elects to use only
# // the General Public License version 2 (GPLv2) at this time for any
# // software where a choice of GPL license versions is made
# // available with the language indicating that GPLv2 or any later version
# // may be used, or where a choice of which version of the GPL is applied is
# // otherwise unspecified.
# //
# // Please contact Sun Microsystems, Inc., 4150 Network Circle, Santa Clara,
# // CA 95054 USA or visit www.sun.com if you need additional information or
# // have any questions.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/spc/lsu/rtl/lsu_sbs_ctl.v:35 (fixed configuration)
class LsuSbsCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_sbs_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :sbc_cam_wvld_m
  input :sbc_st_sel_p3
  input :sbc_bst_sel
  input :sbc_rmo_st_b
  input :sbc_st_addr_new
  input :sbc_bst_b
  input :sbc_bst_in_prog_b
  input :sbc_fgu_ecc_b
  input :sbc_bst_rd_err
  input :sbc_sbs_kill_store_p4_
  input :sbc_tte_vld_b
  input :sbc_blk_inst_b
  input :dec_flush_lm
  input :dec_flush_lb
  input :tlu_flush_lsu_b
  input :spd_st_line_match
  input :dcc_asi_store_b
  input :dcc_asi_iomap_b
  input :dcc_asi_rngf_b
  input :dcc_asi_indet_b
  input :dcc_sync_inst_w
  input :dcc_casa_inst_b
  input :dcc_pst_asi_b
  input :dcc_st_rq_type_w, width: 2
  input :dcc_exception_flush_b
  input :tlb_tte_ie_b
  input :cic_st_ack
  input :cic_st_dequeue
  input :cic_rmo_dequeue
  input :pic_st_sel_p3
  input :dcc_asi_rtn_vld
  input :dcc_asi_rtn_excp
  input :dcc_asi_rtn_rd
  input :lsu_lsu_pmen_
  output :sbs_stb_wptr_m, width: 3
  output :sbs_stb_rptr, width: 3
  output :sbs_pcx_rq_vld
  output :sbs_atm_rq_vld
  output :sbs_asi_rq_vld
  output :sbs_state_vld, width: 8
  output :sbs_state_ced, width: 8
  output :sbs_state_asi_rngf
  output :sbs_pcx_pst_ie_p4
  output :sbs_all_commited
  output :sbs_stb_empty
  output :sbs_stb_full
  output :sbs_bst_req
  output :sbs_sync
  output :sbs_asi_indet_req
  output :sbs_asi_indet_retire
  output :sbs_rmo_st_p4
  output :sbs_blk_st_p4
  output :sbs_st_type, width: 2
  output :lsu_stb_alloc
  output :lsu_stb_dealloc
  output :lsu_block_store_kill
  output :lsu_stb_empty

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :sbs_clken
  wire :stb_cam_wvld_b
  wire :stb_alloc_w
  wire :bst_pend
  wire :l1clk
  wire :l1clk_pm1
  wire :dff_flush_b_scanin
  wire :dff_flush_b_scanout
  wire :pipe_flush_b
  wire :flush_b
  wire :dff_flush_w_scanin
  wire :dff_flush_w_scanout
  wire :flush_w
  wire :dff_cam_wvld_b_scanin
  wire :dff_cam_wvld_b_scanout
  wire :kill_store_p4
  wire :st_commit_p4
  wire :dff_st_dq_scanin
  wire :dff_st_dq_scanout
  wire :block_store_kill
  wire :st_dequeue_d1
  wire :kill_store_p5
  wire :dec_rptr_pcx, width: 8
  wire :dec_stb_rptr, width: 8
  wire :stb_state_vld, width: 8
  wire :stb_state_ced, width: 8
  wire :stb_state_ack, width: 8
  wire :stb_state_mem, width: 8
  wire :stb_state_rmo, width: 8
  wire :stb_state_asi, width: 8
  wire :dec_dqptr, width: 8
  wire :rmo_count, width: 5
  wire :sbs_rmo_st
  wire :bst_err
  wire :stb_state_cas, width: 8
  wire :stb_rptr_inc, width: 4
  wire :stb_rptr, width: 4
  wire :stb_rptr_in, width: 4
  wire :stb_commit_entry
  wire :flush_bst_inst
  wire :bst_kill
  wire :dff_rptr_scanin
  wire :dff_rptr_scanout
  wire :stb_wptr_incr, width: 4
  wire :stb_wptr, width: 4
  wire :flush_st_w
  wire :stb_wptr_decr, width: 4
  wire :stb_wptr_in, width: 4
  wire :dff_wptr_scanin
  wire :dff_wptr_scanout
  wire :dff_wptr_b_scanin
  wire :dff_wptr_b_scanout
  wire :stb_wptr_b, width: 3
  wire :dec_wptr_b, width: 8
  wire :dff_wptr_w_scanin
  wire :dff_wptr_w_scanout
  wire :stb_wptr_w, width: 3
  wire :dec_wptr_w, width: 8
  wire :stb_empty
  wire :rmo_st_commit_p4
  wire :sbs_last_entry
  wire :stb_flush_state
  wire :dqptr_in, width: 3
  wire :stb_flush_done
  wire :dqptr, width: 3
  wire :dff_dqptr_scanin
  wire :dff_dqptr_scanout
  wire :stb_state_rst, width: 8
  wire :rmo_st_commit_p3
  wire :set_valid_b
  wire :stb_state_vld_set, width: 8
  wire :stb_state_vld_din, width: 8
  wire :dff_stb_vld_scanin
  wire :dff_stb_vld_scanout
  wire :stb_state_vld_out, width: 8
  wire :set_valid_w
  wire :misc_state_wr, width: 8
  wire :stb_alloc_b
  wire :dff_stb_alloc_w_scanin
  wire :dff_stb_alloc_w_scanout
  wire :st_commit_p3
  wire :dff_st_commit_p4_scanin
  wire :dff_st_commit_p4_scanout
  wire :stb_state_ced_set, width: 8
  wire :stb_state_ced_din, width: 8
  wire :dff_stb_ced_scanin
  wire :dff_stb_ced_scanout
  wire :ackptr_in, width: 3
  wire :ackptr, width: 3
  wire :dff_ackptr_scanin
  wire :dff_ackptr_scanout
  wire :dec_ackptr, width: 8
  wire :stb_state_ack_set, width: 8
  wire :pipe_store_w
  wire :stb_state_ack_rst, width: 8
  wire :stb_state_ack_din, width: 8
  wire :dff_stb_ack_scanin
  wire :dff_stb_ack_scanout
  wire :dff_asi_w_scanin
  wire :dff_asi_w_scanout
  wire :asi_store_w
  wire :asi_rngf_w
  wire :rmo_st_w
  wire :last_st_asi
  wire :last_st_asi_d1
  wire :last_asi_ring
  wire :last_asi_ring_d1
  wire :last_st_rmo
  wire :last_st_rmo_d1
  wire :dff_asi_pipe_scanin
  wire :dff_asi_pipe_scanout
  wire :pipe_store_b
  wire :sbs_state_in, width: 3
  wire :stb_state_0_din, width: 3
  wire :sbs_state_0, width: 3
  wire :stb_state_1_din, width: 3
  wire :sbs_state_1, width: 3
  wire :stb_state_2_din, width: 3
  wire :sbs_state_2, width: 3
  wire :stb_state_3_din, width: 3
  wire :sbs_state_3, width: 3
  wire :stb_state_4_din, width: 3
  wire :sbs_state_4, width: 3
  wire :stb_state_5_din, width: 3
  wire :sbs_state_5, width: 3
  wire :stb_state_6_din, width: 3
  wire :sbs_state_6, width: 3
  wire :stb_state_7_din, width: 3
  wire :sbs_state_7, width: 3
  wire :dff_state_0_scanin
  wire :dff_state_0_scanout
  wire :dff_state_1_scanin
  wire :dff_state_1_scanout
  wire :dff_state_2_scanin
  wire :dff_state_2_scanout
  wire :dff_state_3_scanin
  wire :dff_state_3_scanout
  wire :dff_state_4_scanin
  wire :dff_state_4_scanout
  wire :dff_state_5_scanin
  wire :dff_state_5_scanout
  wire :dff_state_6_scanin
  wire :dff_state_6_scanout
  wire :dff_state_7_scanin
  wire :dff_state_7_scanout
  wire :sbs_blk_st
  wire :stb_state_indet, width: 8
  wire :asi_error
  wire :sync_state
  wire :sync_state_out
  wire :sync_state_rst
  wire :sync_state_in
  wire :dff_sync_state_scanin
  wire :dff_sync_state_scanout
  wire :trap_sync
  wire :dff_sbs_sync_scanin
  wire :dff_sbs_sync_scanout
  wire :bst_pend_in
  wire :bst_w
  wire :dff_bst_pend_scanin
  wire :dff_bst_pend_scanout
  wire :bst_pend_out
  wire :blk_inst_w
  wire :dff_bst_err_scanin
  wire :dff_bst_err_scanout
  wire :bst_err_next
  wire :rmo_count_dec, width: 5
  wire :rmo_count_in, width: 5
  wire :blk_st_commit_p3
  wire :dff_rmo_count_scanin
  wire :dff_rmo_count_scanout
  wire :rmo_count_out, width: 5
  wire :blk_st_commit_p4
  wire :dff_rmo_commit_scanin
  wire :dff_rmo_commit_scanout
  wire :rmo_st_commit_p5
  wire :rmo_commit_p5
  wire :pst_ie_b
  wire :dff_pst_ie_scanin
  wire :dff_pst_ie_scanout
  wire :pst_ie_in
  wire :pst_ie_w
  wire :pst_ie
  wire :st_type_in, width: 2
  wire :st_type, width: 2
  wire :dff_st_type_scanin
  wire :dff_st_type_scanout
  wire :stb_flush_set
  wire :stb_flush_clr
  wire :stb_flush_in
  wire :dff_stb_flush_scanin
  wire :dff_stb_flush_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :dff_st_dq_din, width: 3
  wire :dff_st_dq_dout, width: 3
  wire :dff_rptr_dout, width: 4
  wire :dff_wptr_dout, width: 4
  wire :dff_wptr_b_din, width: 3
  wire :dff_wptr_b_dout, width: 3
  wire :dff_wptr_w_dout, width: 3
  wire :dff_dqptr_dout, width: 3
  wire :dff_stb_vld_din, width: 9
  wire :dff_stb_vld_dout, width: 9
  wire :dff_stb_ced_dout, width: 8
  wire :dff_ackptr_dout, width: 3
  wire :dff_stb_ack_dout, width: 8
  wire :dff_asi_w_din, width: 3
  wire :dff_asi_w_dout, width: 3
  wire :dff_asi_pipe_din, width: 4
  wire :dff_asi_pipe_dout, width: 4
  wire :dff_state_0_dout, width: 3
  wire :dff_state_1_dout, width: 3
  wire :dff_state_2_dout, width: 3
  wire :dff_state_3_dout, width: 3
  wire :dff_state_4_dout, width: 3
  wire :dff_state_5_dout, width: 3
  wire :dff_state_6_dout, width: 3
  wire :dff_state_7_dout, width: 3
  wire :dff_bst_pend_din, width: 3
  wire :dff_bst_pend_dout, width: 3
  wire :dff_rmo_count_din, width: 7
  wire :dff_rmo_count_dout, width: 7
  wire :dff_pst_ie_din, width: 2
  wire :dff_pst_ie_dout, width: 2
  wire :dff_st_type_dout, width: 2
  wire :dff_stb_flush_din, width: 2
  wire :dff_stb_flush_dout, width: 2
  wire :stb_rptr_in_2_0, width: 3
  wire :stb_rptr_in_3_3
  wire :dec_stb_rptr_0_0
  wire :dec_stb_rptr_1_1
  wire :dec_stb_rptr_2_2
  wire :dec_stb_rptr_3_3
  wire :dec_stb_rptr_4_4
  wire :dec_stb_rptr_5_5
  wire :dec_stb_rptr_6_6
  wire :dec_stb_rptr_7_7
  wire :dec_wptr_b_0_0
  wire :dec_wptr_b_1_1
  wire :dec_wptr_b_2_2
  wire :dec_wptr_b_3_3
  wire :dec_wptr_b_4_4
  wire :dec_wptr_b_5_5
  wire :dec_wptr_b_6_6
  wire :dec_wptr_b_7_7
  wire :dec_wptr_w_0_0
  wire :dec_wptr_w_1_1
  wire :dec_wptr_w_2_2
  wire :dec_wptr_w_3_3
  wire :dec_wptr_w_4_4
  wire :dec_wptr_w_5_5
  wire :dec_wptr_w_6_6
  wire :dec_wptr_w_7_7
  wire :dec_dqptr_0_0
  wire :dec_dqptr_1_1
  wire :dec_dqptr_2_2
  wire :dec_dqptr_3_3
  wire :dec_dqptr_4_4
  wire :dec_dqptr_5_5
  wire :dec_dqptr_6_6
  wire :dec_dqptr_7_7
  wire :dec_ackptr_0_0
  wire :dec_ackptr_1_1
  wire :dec_ackptr_2_2
  wire :dec_ackptr_3_3
  wire :dec_ackptr_4_4
  wire :dec_ackptr_5_5
  wire :dec_ackptr_6_6
  wire :dec_ackptr_7_7

  instance :clkgen, LsuSbsCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :clkgenpm, LsuSbsCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgenpm, :l2clk]
  port :sbs_clken => [:clkgenpm, :l1en]
  port :pce_ov => [:clkgenpm, :pce_ov]
  port :stop => [:clkgenpm, :stop]
  port :se => [:clkgenpm, :se]
  port [:clkgenpm, :l1clk] => :l1clk_pm1

  instance :dff_flush_b, LsuSbsCtlMsffCtlMacroWidth1
  port :dec_flush_lm => [:dff_flush_b, :din]
  port :l1clk => [:dff_flush_b, :l1clk]
  port :dff_flush_b_scanin => [:dff_flush_b, :scan_in]
  port :siclk => [:dff_flush_b, :siclk]
  port :soclk => [:dff_flush_b, :soclk]
  port [:dff_flush_b, :dout] => :pipe_flush_b
  port [:dff_flush_b, :scan_out] => :dff_flush_b_scanout

  instance :dff_flush_w, LsuSbsCtlMsffCtlMacroWidth1
  port :flush_b => [:dff_flush_w, :din]
  port :l1clk => [:dff_flush_w, :l1clk]
  port :dff_flush_w_scanin => [:dff_flush_w, :scan_in]
  port :siclk => [:dff_flush_w, :siclk]
  port :soclk => [:dff_flush_w, :soclk]
  port [:dff_flush_w, :dout] => :flush_w
  port [:dff_flush_w, :scan_out] => :dff_flush_w_scanout

  instance :dff_cam_wvld_b, LsuSbsCtlMsffCtlMacroWidth1
  port :sbc_cam_wvld_m => [:dff_cam_wvld_b, :din]
  port :l1clk_pm1 => [:dff_cam_wvld_b, :l1clk]
  port :dff_cam_wvld_b_scanin => [:dff_cam_wvld_b, :scan_in]
  port :siclk => [:dff_cam_wvld_b, :siclk]
  port :soclk => [:dff_cam_wvld_b, :soclk]
  port [:dff_cam_wvld_b, :dout] => :stb_cam_wvld_b
  port [:dff_cam_wvld_b, :scan_out] => :dff_cam_wvld_b_scanout

  instance :dff_st_dq, LsuSbsCtlMsffCtlMacroWidth3
  port :dff_st_dq_din => [:dff_st_dq, :din]
  port :l1clk => [:dff_st_dq, :l1clk]
  port :dff_st_dq_scanin => [:dff_st_dq, :scan_in]
  port :siclk => [:dff_st_dq, :siclk]
  port :soclk => [:dff_st_dq, :soclk]
  port [:dff_st_dq, :dout] => :dff_st_dq_dout
  port [:dff_st_dq, :scan_out] => :dff_st_dq_scanout

  instance :dff_rptr, LsuSbsCtlMsffCtlMacroWidth4
  port :stb_rptr_in => [:dff_rptr, :din]
  port :l1clk_pm1 => [:dff_rptr, :l1clk]
  port :dff_rptr_scanin => [:dff_rptr, :scan_in]
  port :siclk => [:dff_rptr, :siclk]
  port :soclk => [:dff_rptr, :soclk]
  port [:dff_rptr, :dout] => :dff_rptr_dout
  port [:dff_rptr, :scan_out] => :dff_rptr_scanout

  instance :dff_wptr, LsuSbsCtlMsffCtlMacroWidth4
  port :stb_wptr_in => [:dff_wptr, :din]
  port :l1clk_pm1 => [:dff_wptr, :l1clk]
  port :dff_wptr_scanin => [:dff_wptr, :scan_in]
  port :siclk => [:dff_wptr, :siclk]
  port :soclk => [:dff_wptr, :soclk]
  port [:dff_wptr, :dout] => :dff_wptr_dout
  port [:dff_wptr, :scan_out] => :dff_wptr_scanout

  instance :dff_wptr_b, LsuSbsCtlMsffCtlMacroWidth3
  port :dff_wptr_b_din => [:dff_wptr_b, :din]
  port :l1clk_pm1 => [:dff_wptr_b, :l1clk]
  port :dff_wptr_b_scanin => [:dff_wptr_b, :scan_in]
  port :siclk => [:dff_wptr_b, :siclk]
  port :soclk => [:dff_wptr_b, :soclk]
  port [:dff_wptr_b, :dout] => :dff_wptr_b_dout
  port [:dff_wptr_b, :scan_out] => :dff_wptr_b_scanout

  instance :dff_wptr_w, LsuSbsCtlMsffCtlMacroWidth3
  port :stb_wptr_b => [:dff_wptr_w, :din]
  port :l1clk_pm1 => [:dff_wptr_w, :l1clk]
  port :dff_wptr_w_scanin => [:dff_wptr_w, :scan_in]
  port :siclk => [:dff_wptr_w, :siclk]
  port :soclk => [:dff_wptr_w, :soclk]
  port [:dff_wptr_w, :dout] => :dff_wptr_w_dout
  port [:dff_wptr_w, :scan_out] => :dff_wptr_w_scanout

  instance :dff_dqptr, LsuSbsCtlMsffCtlMacroWidth3
  port :dqptr_in => [:dff_dqptr, :din]
  port :l1clk => [:dff_dqptr, :l1clk]
  port :dff_dqptr_scanin => [:dff_dqptr, :scan_in]
  port :siclk => [:dff_dqptr, :siclk]
  port :soclk => [:dff_dqptr, :soclk]
  port [:dff_dqptr, :dout] => :dff_dqptr_dout
  port [:dff_dqptr, :scan_out] => :dff_dqptr_scanout

  instance :dff_stb_vld, LsuSbsCtlMsffCtlMacroWidth9
  port :dff_stb_vld_din => [:dff_stb_vld, :din]
  port :l1clk_pm1 => [:dff_stb_vld, :l1clk]
  port :dff_stb_vld_scanin => [:dff_stb_vld, :scan_in]
  port :siclk => [:dff_stb_vld, :siclk]
  port :soclk => [:dff_stb_vld, :soclk]
  port [:dff_stb_vld, :dout] => :dff_stb_vld_dout
  port [:dff_stb_vld, :scan_out] => :dff_stb_vld_scanout

  instance :dff_stb_alloc_w, LsuSbsCtlMsffCtlMacroWidth1
  port :stb_alloc_b => [:dff_stb_alloc_w, :din]
  port :l1clk_pm1 => [:dff_stb_alloc_w, :l1clk]
  port :dff_stb_alloc_w_scanin => [:dff_stb_alloc_w, :scan_in]
  port :siclk => [:dff_stb_alloc_w, :siclk]
  port :soclk => [:dff_stb_alloc_w, :soclk]
  port [:dff_stb_alloc_w, :dout] => :stb_alloc_w
  port [:dff_stb_alloc_w, :scan_out] => :dff_stb_alloc_w_scanout

  instance :dff_st_commit_p4, LsuSbsCtlMsffCtlMacroWidth1
  port :st_commit_p3 => [:dff_st_commit_p4, :din]
  port :l1clk_pm1 => [:dff_st_commit_p4, :l1clk]
  port :dff_st_commit_p4_scanin => [:dff_st_commit_p4, :scan_in]
  port :siclk => [:dff_st_commit_p4, :siclk]
  port :soclk => [:dff_st_commit_p4, :soclk]
  port [:dff_st_commit_p4, :dout] => :st_commit_p4
  port [:dff_st_commit_p4, :scan_out] => :dff_st_commit_p4_scanout

  instance :dff_stb_ced, LsuSbsCtlMsffCtlMacroWidth8
  port :stb_state_ced_din => [:dff_stb_ced, :din]
  port :l1clk_pm1 => [:dff_stb_ced, :l1clk]
  port :dff_stb_ced_scanin => [:dff_stb_ced, :scan_in]
  port :siclk => [:dff_stb_ced, :siclk]
  port :soclk => [:dff_stb_ced, :soclk]
  port [:dff_stb_ced, :dout] => :dff_stb_ced_dout
  port [:dff_stb_ced, :scan_out] => :dff_stb_ced_scanout

  instance :dff_ackptr, LsuSbsCtlMsffCtlMacroWidth3
  port :ackptr_in => [:dff_ackptr, :din]
  port :l1clk => [:dff_ackptr, :l1clk]
  port :dff_ackptr_scanin => [:dff_ackptr, :scan_in]
  port :siclk => [:dff_ackptr, :siclk]
  port :soclk => [:dff_ackptr, :soclk]
  port [:dff_ackptr, :dout] => :dff_ackptr_dout
  port [:dff_ackptr, :scan_out] => :dff_ackptr_scanout

  instance :dff_stb_ack, LsuSbsCtlMsffCtlMacroWidth8
  port :stb_state_ack_din => [:dff_stb_ack, :din]
  port :l1clk_pm1 => [:dff_stb_ack, :l1clk]
  port :dff_stb_ack_scanin => [:dff_stb_ack, :scan_in]
  port :siclk => [:dff_stb_ack, :siclk]
  port :soclk => [:dff_stb_ack, :soclk]
  port [:dff_stb_ack, :dout] => :dff_stb_ack_dout
  port [:dff_stb_ack, :scan_out] => :dff_stb_ack_scanout

  instance :dff_asi_w, LsuSbsCtlMsffCtlMacroWidth3
  port :dff_asi_w_din => [:dff_asi_w, :din]
  port :l1clk_pm1 => [:dff_asi_w, :l1clk]
  port :dff_asi_w_scanin => [:dff_asi_w, :scan_in]
  port :siclk => [:dff_asi_w, :siclk]
  port :soclk => [:dff_asi_w, :soclk]
  port [:dff_asi_w, :dout] => :dff_asi_w_dout
  port [:dff_asi_w, :scan_out] => :dff_asi_w_scanout

  instance :dff_asi_pipe, LsuSbsCtlMsffCtlMacroWidth4
  port :dff_asi_pipe_din => [:dff_asi_pipe, :din]
  port :l1clk_pm1 => [:dff_asi_pipe, :l1clk]
  port :dff_asi_pipe_scanin => [:dff_asi_pipe, :scan_in]
  port :siclk => [:dff_asi_pipe, :siclk]
  port :soclk => [:dff_asi_pipe, :soclk]
  port [:dff_asi_pipe, :dout] => :dff_asi_pipe_dout
  port [:dff_asi_pipe, :scan_out] => :dff_asi_pipe_scanout

  instance :dff_state_0, LsuSbsCtlMsffCtlMacroWidth3
  port :stb_state_0_din => [:dff_state_0, :din]
  port :l1clk_pm1 => [:dff_state_0, :l1clk]
  port :dff_state_0_scanin => [:dff_state_0, :scan_in]
  port :siclk => [:dff_state_0, :siclk]
  port :soclk => [:dff_state_0, :soclk]
  port [:dff_state_0, :dout] => :dff_state_0_dout
  port [:dff_state_0, :scan_out] => :dff_state_0_scanout

  instance :dff_state_1, LsuSbsCtlMsffCtlMacroWidth3
  port :stb_state_1_din => [:dff_state_1, :din]
  port :l1clk_pm1 => [:dff_state_1, :l1clk]
  port :dff_state_1_scanin => [:dff_state_1, :scan_in]
  port :siclk => [:dff_state_1, :siclk]
  port :soclk => [:dff_state_1, :soclk]
  port [:dff_state_1, :dout] => :dff_state_1_dout
  port [:dff_state_1, :scan_out] => :dff_state_1_scanout

  instance :dff_state_2, LsuSbsCtlMsffCtlMacroWidth3
  port :stb_state_2_din => [:dff_state_2, :din]
  port :l1clk_pm1 => [:dff_state_2, :l1clk]
  port :dff_state_2_scanin => [:dff_state_2, :scan_in]
  port :siclk => [:dff_state_2, :siclk]
  port :soclk => [:dff_state_2, :soclk]
  port [:dff_state_2, :dout] => :dff_state_2_dout
  port [:dff_state_2, :scan_out] => :dff_state_2_scanout

  instance :dff_state_3, LsuSbsCtlMsffCtlMacroWidth3
  port :stb_state_3_din => [:dff_state_3, :din]
  port :l1clk_pm1 => [:dff_state_3, :l1clk]
  port :dff_state_3_scanin => [:dff_state_3, :scan_in]
  port :siclk => [:dff_state_3, :siclk]
  port :soclk => [:dff_state_3, :soclk]
  port [:dff_state_3, :dout] => :dff_state_3_dout
  port [:dff_state_3, :scan_out] => :dff_state_3_scanout

  instance :dff_state_4, LsuSbsCtlMsffCtlMacroWidth3
  port :stb_state_4_din => [:dff_state_4, :din]
  port :l1clk_pm1 => [:dff_state_4, :l1clk]
  port :dff_state_4_scanin => [:dff_state_4, :scan_in]
  port :siclk => [:dff_state_4, :siclk]
  port :soclk => [:dff_state_4, :soclk]
  port [:dff_state_4, :dout] => :dff_state_4_dout
  port [:dff_state_4, :scan_out] => :dff_state_4_scanout

  instance :dff_state_5, LsuSbsCtlMsffCtlMacroWidth3
  port :stb_state_5_din => [:dff_state_5, :din]
  port :l1clk_pm1 => [:dff_state_5, :l1clk]
  port :dff_state_5_scanin => [:dff_state_5, :scan_in]
  port :siclk => [:dff_state_5, :siclk]
  port :soclk => [:dff_state_5, :soclk]
  port [:dff_state_5, :dout] => :dff_state_5_dout
  port [:dff_state_5, :scan_out] => :dff_state_5_scanout

  instance :dff_state_6, LsuSbsCtlMsffCtlMacroWidth3
  port :stb_state_6_din => [:dff_state_6, :din]
  port :l1clk_pm1 => [:dff_state_6, :l1clk]
  port :dff_state_6_scanin => [:dff_state_6, :scan_in]
  port :siclk => [:dff_state_6, :siclk]
  port :soclk => [:dff_state_6, :soclk]
  port [:dff_state_6, :dout] => :dff_state_6_dout
  port [:dff_state_6, :scan_out] => :dff_state_6_scanout

  instance :dff_state_7, LsuSbsCtlMsffCtlMacroWidth3
  port :stb_state_7_din => [:dff_state_7, :din]
  port :l1clk_pm1 => [:dff_state_7, :l1clk]
  port :dff_state_7_scanin => [:dff_state_7, :scan_in]
  port :siclk => [:dff_state_7, :siclk]
  port :soclk => [:dff_state_7, :soclk]
  port [:dff_state_7, :dout] => :dff_state_7_dout
  port [:dff_state_7, :scan_out] => :dff_state_7_scanout

  instance :dff_sync_state, LsuSbsCtlMsffCtlMacroWidth1
  port :sync_state_in => [:dff_sync_state, :din]
  port :l1clk => [:dff_sync_state, :l1clk]
  port :dff_sync_state_scanin => [:dff_sync_state, :scan_in]
  port :siclk => [:dff_sync_state, :siclk]
  port :soclk => [:dff_sync_state, :soclk]
  port [:dff_sync_state, :dout] => :sync_state_out
  port [:dff_sync_state, :scan_out] => :dff_sync_state_scanout

  instance :dff_sbs_sync, LsuSbsCtlMsffCtlMacroWidth1
  port :trap_sync => [:dff_sbs_sync, :din]
  port :l1clk => [:dff_sbs_sync, :l1clk]
  port :dff_sbs_sync_scanin => [:dff_sbs_sync, :scan_in]
  port :siclk => [:dff_sbs_sync, :siclk]
  port :soclk => [:dff_sbs_sync, :soclk]
  port [:dff_sbs_sync, :dout] => :sbs_sync
  port [:dff_sbs_sync, :scan_out] => :dff_sbs_sync_scanout

  instance :dff_bst_pend, LsuSbsCtlMsffCtlMacroWidth3
  port :dff_bst_pend_din => [:dff_bst_pend, :din]
  port :l1clk_pm1 => [:dff_bst_pend, :l1clk]
  port :dff_bst_pend_scanin => [:dff_bst_pend, :scan_in]
  port :siclk => [:dff_bst_pend, :siclk]
  port :soclk => [:dff_bst_pend, :soclk]
  port [:dff_bst_pend, :dout] => :dff_bst_pend_dout
  port [:dff_bst_pend, :scan_out] => :dff_bst_pend_scanout

  instance :dff_bst_err, LsuSbsCtlMsffCtlMacroWidth1
  port :bst_err_next => [:dff_bst_err, :din]
  port :l1clk_pm1 => [:dff_bst_err, :l1clk]
  port :dff_bst_err_scanin => [:dff_bst_err, :scan_in]
  port :siclk => [:dff_bst_err, :siclk]
  port :soclk => [:dff_bst_err, :soclk]
  port [:dff_bst_err, :dout] => :bst_err
  port [:dff_bst_err, :scan_out] => :dff_bst_err_scanout

  instance :dff_rmo_count, LsuSbsCtlMsffCtlMacroWidth7
  port :dff_rmo_count_din => [:dff_rmo_count, :din]
  port :l1clk_pm1 => [:dff_rmo_count, :l1clk]
  port :dff_rmo_count_scanin => [:dff_rmo_count, :scan_in]
  port :siclk => [:dff_rmo_count, :siclk]
  port :soclk => [:dff_rmo_count, :soclk]
  port [:dff_rmo_count, :dout] => :dff_rmo_count_dout
  port [:dff_rmo_count, :scan_out] => :dff_rmo_count_scanout

  instance :dff_rmo_commit, LsuSbsCtlMsffCtlMacroWidth1
  port :rmo_st_commit_p4 => [:dff_rmo_commit, :din]
  port :l1clk => [:dff_rmo_commit, :l1clk]
  port :dff_rmo_commit_scanin => [:dff_rmo_commit, :scan_in]
  port :siclk => [:dff_rmo_commit, :siclk]
  port :soclk => [:dff_rmo_commit, :soclk]
  port [:dff_rmo_commit, :dout] => :rmo_st_commit_p5
  port [:dff_rmo_commit, :scan_out] => :dff_rmo_commit_scanout

  instance :dff_pst_ie, LsuSbsCtlMsffCtlMacroWidth2
  port :dff_pst_ie_din => [:dff_pst_ie, :din]
  port :l1clk_pm1 => [:dff_pst_ie, :l1clk]
  port :dff_pst_ie_scanin => [:dff_pst_ie, :scan_in]
  port :siclk => [:dff_pst_ie, :siclk]
  port :soclk => [:dff_pst_ie, :soclk]
  port [:dff_pst_ie, :dout] => :dff_pst_ie_dout
  port [:dff_pst_ie, :scan_out] => :dff_pst_ie_scanout

  instance :dff_st_type, LsuSbsCtlMsffCtlMacroWidth2
  port :st_type_in => [:dff_st_type, :din]
  port :l1clk_pm1 => [:dff_st_type, :l1clk]
  port :dff_st_type_scanin => [:dff_st_type, :scan_in]
  port :siclk => [:dff_st_type, :siclk]
  port :soclk => [:dff_st_type, :soclk]
  port [:dff_st_type, :dout] => :dff_st_type_dout
  port [:dff_st_type, :scan_out] => :dff_st_type_scanout

  instance :dff_stb_flush, LsuSbsCtlMsffCtlMacroWidth2
  port :dff_stb_flush_din => [:dff_stb_flush, :din]
  port :l1clk => [:dff_stb_flush, :l1clk]
  port :dff_stb_flush_scanin => [:dff_stb_flush, :scan_in]
  port :siclk => [:dff_stb_flush, :siclk]
  port :soclk => [:dff_stb_flush, :soclk]
  port [:dff_stb_flush, :dout] => :dff_stb_flush_dout
  port [:dff_stb_flush, :scan_out] => :dff_stb_flush_scanout

  instance :spares, LsuSbsCtlSpareCtlMacroNum3
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    sbs_clken <= (((((sbc_cam_wvld_m | stb_cam_wvld_b) | stb_alloc_w) | bst_pend) | (~sbs_stb_empty)) | lsu_lsu_pmen_)
    flush_b <= (((tlu_flush_lsu_b | dec_flush_lb) | pipe_flush_b) | dcc_exception_flush_b)
    kill_store_p4 <= (st_commit_p4 & (~sbc_sbs_kill_store_p4_))
    _dec_rptr_pcx_1 = ((cat(stb_state_vld[6..0], stb_state_vld[7]) & cat(stb_state_ack[6..0], stb_state_ack[7])) & (stb_state_mem & (~stb_state_rmo)))
    _dec_rptr_pcx_2 = ((~cat(stb_state_vld[6..0], stb_state_vld[7])) | (_dec_rptr_pcx_1 | (stb_state_asi & cat(stb_state_asi[6..0], stb_state_asi[7]))))
    dec_rptr_pcx <= (((dec_stb_rptr & stb_state_vld) & (~stb_state_ced)) & (_dec_rptr_pcx_2 | dec_dqptr))
    sbs_pcx_rq_vld <= ((reduce_or((dec_rptr_pcx & stb_state_mem)) & (~(rmo_count[4] & sbs_rmo_st))) & (~bst_err))
    sbs_atm_rq_vld <= reduce_or((dec_rptr_pcx & stb_state_cas))
    sbs_asi_rq_vld <= reduce_or((dec_rptr_pcx & stb_state_asi))
    stb_rptr_inc <= (stb_rptr + lit(1, width: 4)).resize(4)
    sbs_stb_rptr <= stb_rptr[2..0]
    stb_wptr_incr <= (stb_wptr + cat(lit(0, width: 3), (~flush_st_w))).resize(4)
    stb_wptr_decr <= (stb_wptr - cat(lit(0, width: 3), flush_st_w))
    stb_wptr_in <= mux(sbc_cam_wvld_m, stb_wptr_incr, stb_wptr_decr)
    sbs_stb_wptr_m <= stb_wptr[2..0]
    stb_empty <= (((~reduce_or(stb_state_vld)) & (rmo_count == lit(0, width: 5))) & (~rmo_st_commit_p4))
    sbs_stb_empty <= ((stb_empty & (~bst_pend)) & (~((sbc_cam_wvld_m | stb_cam_wvld_b) | stb_alloc_w)))
    lsu_stb_empty <= (stb_empty & (~bst_pend))
    sbs_last_entry <= (stb_wptr == stb_rptr)
    sbs_stb_full <= reduce_and(stb_state_vld)
    lsu_stb_dealloc <= (st_dequeue_d1 | (rmo_st_commit_p4 & (~stb_flush_state)))
    dqptr_in <= mux(stb_flush_done, stb_wptr[2..0], (dqptr + cat(lit(0, width: 2), lsu_stb_dealloc)).resize(3))
    _stb_state_rst_3 = cat(
      dec_stb_rptr_7_7, dec_stb_rptr_6_6, dec_stb_rptr_5_5, dec_stb_rptr_4_4, dec_stb_rptr_3_3,
      dec_stb_rptr_2_2, dec_stb_rptr_1_1
    )
    _stb_state_rst_4 = (((st_dequeue_d1.replicate(8) & dec_dqptr) | (rmo_st_commit_p3.replicate(8) & dec_stb_rptr)) | (cat(dec_stb_rptr_0_0, _stb_state_rst_3) & kill_store_p5.replicate(8)))
    stb_state_rst <= ((_stb_state_rst_4 | (dec_wptr_w & flush_st_w.replicate(8))) | bst_kill.replicate(8))
    set_valid_b <= (stb_cam_wvld_b & (~sbc_blk_inst_b))
    stb_state_vld_set <= (dec_wptr_b & set_valid_b.replicate(8))
    stb_state_vld_din <= (stb_state_vld_set | ((~stb_state_rst) & stb_state_vld))
    stb_state_vld <= (stb_state_vld_out & (~(flush_st_w.replicate(8) & dec_wptr_w)))
    sbs_state_vld <= (stb_state_mem | (misc_state_wr & (~dcc_asi_store_b).replicate(8)))
    stb_alloc_b <= stb_cam_wvld_b
    lsu_stb_alloc <= (stb_alloc_w & (~flush_w))
    flush_st_w <= (stb_alloc_w & flush_w)
    flush_bst_inst <= (((bst_pend & stb_flush_state) & stb_empty) & (~((sbc_cam_wvld_m | stb_cam_wvld_b) | stb_alloc_w)))
    stb_commit_entry <= ((sbc_st_sel_p3 & pic_st_sel_p3) | sbc_bst_sel)
    st_commit_p3 <= (sbc_st_sel_p3 & pic_st_sel_p3)
    stb_state_ced_set <= (dec_stb_rptr & stb_commit_entry.replicate(8))
    stb_state_ced_din <= ((~stb_state_rst) & (stb_state_ced_set | stb_state_ced))
    sbs_state_ced <= stb_state_ced
    sbs_all_commited <= reduce_and(((~stb_state_vld) | stb_state_ced))
    _ackptr_in_5 = cat(
      lit(0, width: 2),
      (((cic_st_ack | (dcc_asi_rtn_vld & (~dcc_asi_rtn_rd))) | sbc_bst_sel) | rmo_st_commit_p4)
    )
    ackptr_in <= mux(stb_flush_done, stb_wptr[2..0], (ackptr + _ackptr_in_5).resize(3))
    _stb_state_ack_set_6 = cat(
      dec_wptr_w_7_7, dec_wptr_w_6_6, dec_wptr_w_5_5, dec_wptr_w_4_4, dec_wptr_w_3_3, dec_wptr_w_2_2,
      dec_wptr_w_1_1
    )
    _stb_state_ack_set_7 = (cat(dec_wptr_w_0_0, _stb_state_ack_set_6) & ((pipe_store_w & set_valid_w) & (~flush_w)).replicate(8))
    stb_state_ack_set <= ((dec_ackptr & (cic_st_ack | (dcc_asi_rtn_vld & (~dcc_asi_rtn_rd))).replicate(8)) | _stb_state_ack_set_7)
    stb_state_ack_rst <= (stb_state_rst | (dec_wptr_b & stb_cam_wvld_b.replicate(8)))
    stb_state_ack_din <= ((~stb_state_ack_rst) & (stb_state_ack_set | stb_state_ack))
    last_st_asi <= mux(sbc_st_addr_new, asi_store_w, last_st_asi_d1)
    last_asi_ring <= mux(sbc_st_addr_new, asi_rngf_w, last_asi_ring_d1)
    last_st_rmo <= mux(sbc_st_addr_new, rmo_st_w, last_st_rmo_d1)
    _pipe_store_b_8 = ((((~(dcc_asi_store_b ^ last_st_asi)) & (~(sbc_rmo_st_b ^ last_st_rmo))) & (~dcc_asi_indet_b)) & (~dcc_asi_iomap_b))
    _pipe_store_b_9 = (((~dcc_asi_store_b) & spd_st_line_match) | (dcc_asi_store_b & (~(last_asi_ring ^ dcc_asi_rngf_b))))
    pipe_store_b <= (_pipe_store_b_8 & _pipe_store_b_9)
    misc_state_wr <= (dec_wptr_b & (stb_cam_wvld_b & (~sbc_blk_inst_b)).replicate(8))
    sbs_state_in <= mux((dcc_asi_store_b & (~dcc_asi_iomap_b)), cat(lit(0, width: 1), dcc_asi_indet_b, dcc_asi_rngf_b), cat(lit(1, width: 1), (dcc_casa_inst_b | sbc_bst_b), sbc_rmo_st_b))
    stb_state_0_din <= ((~stb_state_rst[0]).replicate(3) & mux(misc_state_wr[0], sbs_state_in, sbs_state_0))
    stb_state_1_din <= ((~stb_state_rst[1]).replicate(3) & mux(misc_state_wr[1], sbs_state_in, sbs_state_1))
    stb_state_2_din <= ((~stb_state_rst[2]).replicate(3) & mux(misc_state_wr[2], sbs_state_in, sbs_state_2))
    stb_state_3_din <= ((~stb_state_rst[3]).replicate(3) & mux(misc_state_wr[3], sbs_state_in, sbs_state_3))
    stb_state_4_din <= ((~stb_state_rst[4]).replicate(3) & mux(misc_state_wr[4], sbs_state_in, sbs_state_4))
    stb_state_5_din <= ((~stb_state_rst[5]).replicate(3) & mux(misc_state_wr[5], sbs_state_in, sbs_state_5))
    stb_state_6_din <= ((~stb_state_rst[6]).replicate(3) & mux(misc_state_wr[6], sbs_state_in, sbs_state_6))
    stb_state_7_din <= ((~stb_state_rst[7]).replicate(3) & mux(misc_state_wr[7], sbs_state_in, sbs_state_7))
    stb_state_mem <= cat(
      sbs_state_7[2], sbs_state_6[2], sbs_state_5[2], sbs_state_4[2], sbs_state_3[2], sbs_state_2[2],
      sbs_state_1[2], sbs_state_0[2]
    )
    stb_state_asi <= (~stb_state_mem)
    _sbs_state_asi_rngf_10 = (((dec_stb_rptr_0_0 & sbs_state_0[0]) | (dec_stb_rptr_1_1 & sbs_state_1[0])) | (dec_stb_rptr_2_2 & sbs_state_2[0]))
    _sbs_state_asi_rngf_11 = ((_sbs_state_asi_rngf_10 | (dec_stb_rptr_3_3 & sbs_state_3[0])) | (dec_stb_rptr_4_4 & sbs_state_4[0]))
    _sbs_state_asi_rngf_12 = ((_sbs_state_asi_rngf_11 | (dec_stb_rptr_5_5 & sbs_state_5[0])) | (dec_stb_rptr_6_6 & sbs_state_6[0]))
    sbs_state_asi_rngf <= (_sbs_state_asi_rngf_12 | (dec_stb_rptr_7_7 & sbs_state_7[0]))
    _sbs_rmo_st_13 = (((dec_stb_rptr_0_0 & sbs_state_0[2]) & sbs_state_0[0]) | ((dec_stb_rptr_1_1 & sbs_state_1[2]) & sbs_state_1[0]))
    _sbs_rmo_st_14 = ((_sbs_rmo_st_13 | ((dec_stb_rptr_2_2 & sbs_state_2[2]) & sbs_state_2[0])) | ((dec_stb_rptr_3_3 & sbs_state_3[2]) & sbs_state_3[0]))
    _sbs_rmo_st_15 = ((_sbs_rmo_st_14 | ((dec_stb_rptr_4_4 & sbs_state_4[2]) & sbs_state_4[0])) | ((dec_stb_rptr_5_5 & sbs_state_5[2]) & sbs_state_5[0]))
    sbs_rmo_st <= ((_sbs_rmo_st_15 | ((dec_stb_rptr_6_6 & sbs_state_6[2]) & sbs_state_6[0])) | ((dec_stb_rptr_7_7 & sbs_state_7[2]) & sbs_state_7[0]))
    stb_state_rmo <= cat(
      sbs_state_7[0], sbs_state_6[0], sbs_state_5[0], sbs_state_4[0], sbs_state_3[0], sbs_state_2[0],
      sbs_state_1[0], sbs_state_0[0]
    )
    _sbs_blk_st_16 = ((((dec_stb_rptr_0_0 & sbs_state_0[2]) & sbs_state_0[1]) & sbs_state_0[0]) | (((dec_stb_rptr_1_1 & sbs_state_1[2]) & sbs_state_1[1]) & sbs_state_1[0]))
    _sbs_blk_st_17 = ((_sbs_blk_st_16 | (((dec_stb_rptr_2_2 & sbs_state_2[2]) & sbs_state_2[1]) & sbs_state_2[0])) | (((dec_stb_rptr_3_3 & sbs_state_3[2]) & sbs_state_3[1]) & sbs_state_3[0]))
    _sbs_blk_st_18 = ((_sbs_blk_st_17 | (((dec_stb_rptr_4_4 & sbs_state_4[2]) & sbs_state_4[1]) & sbs_state_4[0])) | (((dec_stb_rptr_5_5 & sbs_state_5[2]) & sbs_state_5[1]) & sbs_state_5[0]))
    sbs_blk_st <= ((_sbs_blk_st_18 | (((dec_stb_rptr_6_6 & sbs_state_6[2]) & sbs_state_6[1]) & sbs_state_6[0])) | (((dec_stb_rptr_7_7 & sbs_state_7[2]) & sbs_state_7[1]) & sbs_state_7[0]))
    stb_state_indet <= cat(
      (sbs_state_7[1] & stb_state_asi[7]), (sbs_state_6[1] & stb_state_asi[6]),
      (sbs_state_5[1] & stb_state_asi[5]), (sbs_state_4[1] & stb_state_asi[4]),
      (sbs_state_3[1] & stb_state_asi[3]), (sbs_state_2[1] & stb_state_asi[2]),
      (sbs_state_1[1] & stb_state_asi[1]), (sbs_state_0[1] & stb_state_asi[0])
    )
    sbs_asi_indet_req <= reduce_or((stb_state_indet & dec_stb_rptr))
    sbs_asi_indet_retire <= (reduce_or((stb_state_indet & dec_dqptr)) & st_dequeue_d1)
    stb_state_cas <= cat(
      (sbs_state_7[1] & (~sbs_state_7[0])), (sbs_state_6[1] & (~sbs_state_6[0])),
      (sbs_state_5[1] & (~sbs_state_5[0])), (sbs_state_4[1] & (~sbs_state_4[0])),
      (sbs_state_3[1] & (~sbs_state_3[0])), (sbs_state_2[1] & (~sbs_state_2[0])),
      (sbs_state_1[1] & (~sbs_state_1[0])), (sbs_state_0[1] & (~sbs_state_0[0]))
    )
    asi_error <= (dcc_asi_rtn_vld & dcc_asi_rtn_excp)
    sync_state <= (dcc_sync_inst_w | sync_state_out)
    sync_state_rst <= ((sync_state & sbs_stb_empty) | asi_error)
    sync_state_in <= ((dcc_sync_inst_w | sync_state_out) & (~sync_state_rst))
    trap_sync <= (sync_state_rst & (~asi_error))
    bst_pend_in <= ((bst_pend & (~(bst_w & (~sbc_bst_b)))) & (~flush_bst_inst))
    bst_pend <= (((stb_alloc_w & blk_inst_w) & (~flush_w)) | bst_pend_out)
    sbs_bst_req <= ((bst_pend & (~bst_w)) & (~reduce_or(stb_state_vld)))
    bst_err_next <= (sbc_bst_b & ((bst_err | sbc_fgu_ecc_b) | sbc_bst_rd_err))
    bst_kill <= ((bst_w & (~sbc_bst_in_prog_b)) & bst_err)
    rmo_count_dec <= (rmo_count - lit(1, width: 5))
    rmo_st_commit_p3 <= (sbs_rmo_st & (sbc_st_sel_p3 & pic_st_sel_p3))
    rmo_count_in <= mux(cic_rmo_dequeue, rmo_count_dec, rmo_count)
    blk_st_commit_p3 <= (sbs_blk_st & (sbc_st_sel_p3 & pic_st_sel_p3))
    rmo_commit_p5 <= (rmo_st_commit_p5 & (~kill_store_p5))
    rmo_count <= (rmo_count_out + cat(lit(0, width: 4), rmo_commit_p5)).resize(5)
    sbs_rmo_st_p4 <= rmo_st_commit_p4
    sbs_blk_st_p4 <= blk_st_commit_p4
    pst_ie_b <= (((dcc_pst_asi_b & stb_cam_wvld_b) & tlb_tte_ie_b) & sbc_tte_vld_b)
    pst_ie_in <= ((pst_ie_w & (~flush_w)) | (pst_ie & (~sbs_pcx_pst_ie_p4)))
    sbs_pcx_pst_ie_p4 <= ((pst_ie & sbs_last_entry) & st_commit_p4)
    st_type_in <= mux(lsu_stb_alloc, dcc_st_rq_type_w, st_type)
    sbs_st_type <= (st_type & sbs_last_entry.replicate(2))
    stb_flush_set <= kill_store_p5
    stb_flush_clr <= ((stb_empty & (~bst_pend)) & (~((sbc_cam_wvld_m | stb_cam_wvld_b) | stb_alloc_w)))
    stb_flush_in <= ((stb_flush_set | stb_flush_state) & (~stb_flush_clr))
    block_store_kill <= (bst_kill | stb_flush_done)
    dff_flush_b_scanin <= scan_in
    dff_flush_w_scanin <= dff_flush_b_scanout
    dff_cam_wvld_b_scanin <= dff_flush_w_scanout
    dff_st_dq_scanin <= dff_cam_wvld_b_scanout
    dff_rptr_scanin <= dff_st_dq_scanout
    dff_wptr_scanin <= dff_rptr_scanout
    dff_wptr_b_scanin <= dff_wptr_scanout
    dff_wptr_w_scanin <= dff_wptr_b_scanout
    dff_dqptr_scanin <= dff_wptr_w_scanout
    dff_stb_vld_scanin <= dff_dqptr_scanout
    dff_stb_alloc_w_scanin <= dff_stb_vld_scanout
    dff_st_commit_p4_scanin <= dff_stb_alloc_w_scanout
    dff_stb_ced_scanin <= dff_st_commit_p4_scanout
    dff_ackptr_scanin <= dff_stb_ced_scanout
    dff_stb_ack_scanin <= dff_ackptr_scanout
    dff_asi_w_scanin <= dff_stb_ack_scanout
    dff_asi_pipe_scanin <= dff_asi_w_scanout
    dff_state_0_scanin <= dff_asi_pipe_scanout
    dff_state_1_scanin <= dff_state_0_scanout
    dff_state_2_scanin <= dff_state_1_scanout
    dff_state_3_scanin <= dff_state_2_scanout
    dff_state_4_scanin <= dff_state_3_scanout
    dff_state_5_scanin <= dff_state_4_scanout
    dff_state_6_scanin <= dff_state_5_scanout
    dff_state_7_scanin <= dff_state_6_scanout
    dff_sync_state_scanin <= dff_state_7_scanout
    dff_sbs_sync_scanin <= dff_sync_state_scanout
    dff_bst_pend_scanin <= dff_sbs_sync_scanout
    dff_bst_err_scanin <= dff_bst_pend_scanout
    dff_rmo_count_scanin <= dff_bst_err_scanout
    dff_rmo_commit_scanin <= dff_rmo_count_scanout
    dff_pst_ie_scanin <= dff_rmo_commit_scanout
    dff_st_type_scanin <= dff_pst_ie_scanout
    dff_stb_flush_scanin <= dff_st_type_scanout
    spares_scanin <= dff_stb_flush_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    dff_st_dq_din <= cat((cic_st_dequeue | (dcc_asi_rtn_vld & (~dcc_asi_rtn_rd))), kill_store_p4, block_store_kill)
    lsu_block_store_kill <= dff_st_dq_dout[0]
    kill_store_p5 <= dff_st_dq_dout[1]
    st_dequeue_d1 <= dff_st_dq_dout[2]
    stb_rptr <= dff_rptr_dout
    stb_wptr <= dff_wptr_dout
    dff_wptr_b_din <= stb_wptr[2..0]
    stb_wptr_b <= dff_wptr_b_dout
    stb_wptr_w <= dff_wptr_w_dout
    dqptr <= dff_dqptr_dout
    dff_stb_vld_din <= cat(stb_state_vld_din, set_valid_b)
    set_valid_w <= dff_stb_vld_dout[0]
    stb_state_vld_out <= dff_stb_vld_dout[8..1]
    stb_state_ced <= dff_stb_ced_dout
    ackptr <= dff_ackptr_dout
    stb_state_ack <= dff_stb_ack_dout
    dff_asi_w_din <= cat(dcc_asi_store_b, dcc_asi_rngf_b, sbc_rmo_st_b)
    rmo_st_w <= dff_asi_w_dout[0]
    asi_rngf_w <= dff_asi_w_dout[1]
    asi_store_w <= dff_asi_w_dout[2]
    dff_asi_pipe_din <= cat(last_st_asi, last_asi_ring, last_st_rmo, pipe_store_b)
    pipe_store_w <= dff_asi_pipe_dout[0]
    last_st_rmo_d1 <= dff_asi_pipe_dout[1]
    last_asi_ring_d1 <= dff_asi_pipe_dout[2]
    last_st_asi_d1 <= dff_asi_pipe_dout[3]
    sbs_state_0 <= dff_state_0_dout
    sbs_state_1 <= dff_state_1_dout
    sbs_state_2 <= dff_state_2_dout
    sbs_state_3 <= dff_state_3_dout
    sbs_state_4 <= dff_state_4_dout
    sbs_state_5 <= dff_state_5_dout
    sbs_state_6 <= dff_state_6_dout
    sbs_state_7 <= dff_state_7_dout
    dff_bst_pend_din <= cat(bst_pend_in, sbc_bst_b, sbc_blk_inst_b)
    blk_inst_w <= dff_bst_pend_dout[0]
    bst_w <= dff_bst_pend_dout[1]
    bst_pend_out <= dff_bst_pend_dout[2]
    dff_rmo_count_din <= cat(rmo_count_in, rmo_st_commit_p3, blk_st_commit_p3)
    blk_st_commit_p4 <= dff_rmo_count_dout[0]
    rmo_st_commit_p4 <= dff_rmo_count_dout[1]
    rmo_count_out <= dff_rmo_count_dout[6..2]
    dff_pst_ie_din <= cat(pst_ie_b, pst_ie_in)
    pst_ie <= dff_pst_ie_dout[0]
    pst_ie_w <= dff_pst_ie_dout[1]
    st_type <= dff_st_type_dout
    dff_stb_flush_din <= cat(stb_flush_in, ((stb_flush_state | stb_flush_set) & stb_flush_clr))
    stb_flush_done <= dff_stb_flush_dout[0]
    stb_flush_state <= dff_stb_flush_dout[1]
    stb_rptr_in_2_0 <= mux((stb_commit_entry | flush_bst_inst), stb_rptr_inc[2..0], stb_rptr[2..0])
    stb_rptr_in_3_3 <= (mux((stb_commit_entry | flush_bst_inst), stb_rptr_inc[3], stb_rptr[3]) ^ bst_kill)
    stb_rptr_in <= cat(stb_rptr_in_3_3, stb_rptr_in_2_0)
    dec_stb_rptr_0_0 <= (((~stb_rptr[2]) & (~stb_rptr[1])) & (~stb_rptr[0]))
    dec_stb_rptr_1_1 <= (((~stb_rptr[2]) & (~stb_rptr[1])) & stb_rptr[0])
    dec_stb_rptr_2_2 <= (((~stb_rptr[2]) & stb_rptr[1]) & (~stb_rptr[0]))
    dec_stb_rptr_3_3 <= (((~stb_rptr[2]) & stb_rptr[1]) & stb_rptr[0])
    dec_stb_rptr_4_4 <= ((stb_rptr[2] & (~stb_rptr[1])) & (~stb_rptr[0]))
    dec_stb_rptr_5_5 <= ((stb_rptr[2] & (~stb_rptr[1])) & stb_rptr[0])
    dec_stb_rptr_6_6 <= ((stb_rptr[2] & stb_rptr[1]) & (~stb_rptr[0]))
    dec_stb_rptr_7_7 <= ((stb_rptr[2] & stb_rptr[1]) & stb_rptr[0])
    dec_stb_rptr <= cat(
      dec_stb_rptr_7_7, dec_stb_rptr_6_6, dec_stb_rptr_5_5, dec_stb_rptr_4_4, dec_stb_rptr_3_3,
      dec_stb_rptr_2_2, dec_stb_rptr_1_1, dec_stb_rptr_0_0
    )
    dec_wptr_b_0_0 <= (((~stb_wptr_b[2]) & (~stb_wptr_b[1])) & (~stb_wptr_b[0]))
    dec_wptr_b_1_1 <= (((~stb_wptr_b[2]) & (~stb_wptr_b[1])) & stb_wptr_b[0])
    dec_wptr_b_2_2 <= (((~stb_wptr_b[2]) & stb_wptr_b[1]) & (~stb_wptr_b[0]))
    dec_wptr_b_3_3 <= (((~stb_wptr_b[2]) & stb_wptr_b[1]) & stb_wptr_b[0])
    dec_wptr_b_4_4 <= ((stb_wptr_b[2] & (~stb_wptr_b[1])) & (~stb_wptr_b[0]))
    dec_wptr_b_5_5 <= ((stb_wptr_b[2] & (~stb_wptr_b[1])) & stb_wptr_b[0])
    dec_wptr_b_6_6 <= ((stb_wptr_b[2] & stb_wptr_b[1]) & (~stb_wptr_b[0]))
    dec_wptr_b_7_7 <= ((stb_wptr_b[2] & stb_wptr_b[1]) & stb_wptr_b[0])
    dec_wptr_b <= cat(
      dec_wptr_b_7_7, dec_wptr_b_6_6, dec_wptr_b_5_5, dec_wptr_b_4_4, dec_wptr_b_3_3, dec_wptr_b_2_2,
      dec_wptr_b_1_1, dec_wptr_b_0_0
    )
    dec_wptr_w_0_0 <= (((~stb_wptr_w[2]) & (~stb_wptr_w[1])) & (~stb_wptr_w[0]))
    dec_wptr_w_1_1 <= (((~stb_wptr_w[2]) & (~stb_wptr_w[1])) & stb_wptr_w[0])
    dec_wptr_w_2_2 <= (((~stb_wptr_w[2]) & stb_wptr_w[1]) & (~stb_wptr_w[0]))
    dec_wptr_w_3_3 <= (((~stb_wptr_w[2]) & stb_wptr_w[1]) & stb_wptr_w[0])
    dec_wptr_w_4_4 <= ((stb_wptr_w[2] & (~stb_wptr_w[1])) & (~stb_wptr_w[0]))
    dec_wptr_w_5_5 <= ((stb_wptr_w[2] & (~stb_wptr_w[1])) & stb_wptr_w[0])
    dec_wptr_w_6_6 <= ((stb_wptr_w[2] & stb_wptr_w[1]) & (~stb_wptr_w[0]))
    dec_wptr_w_7_7 <= ((stb_wptr_w[2] & stb_wptr_w[1]) & stb_wptr_w[0])
    dec_wptr_w <= cat(
      dec_wptr_w_7_7, dec_wptr_w_6_6, dec_wptr_w_5_5, dec_wptr_w_4_4, dec_wptr_w_3_3, dec_wptr_w_2_2,
      dec_wptr_w_1_1, dec_wptr_w_0_0
    )
    dec_dqptr_0_0 <= (((~dqptr[2]) & (~dqptr[1])) & (~dqptr[0]))
    dec_dqptr_1_1 <= (((~dqptr[2]) & (~dqptr[1])) & dqptr[0])
    dec_dqptr_2_2 <= (((~dqptr[2]) & dqptr[1]) & (~dqptr[0]))
    dec_dqptr_3_3 <= (((~dqptr[2]) & dqptr[1]) & dqptr[0])
    dec_dqptr_4_4 <= ((dqptr[2] & (~dqptr[1])) & (~dqptr[0]))
    dec_dqptr_5_5 <= ((dqptr[2] & (~dqptr[1])) & dqptr[0])
    dec_dqptr_6_6 <= ((dqptr[2] & dqptr[1]) & (~dqptr[0]))
    dec_dqptr_7_7 <= ((dqptr[2] & dqptr[1]) & dqptr[0])
    dec_dqptr <= cat(
      dec_dqptr_7_7, dec_dqptr_6_6, dec_dqptr_5_5, dec_dqptr_4_4, dec_dqptr_3_3, dec_dqptr_2_2,
      dec_dqptr_1_1, dec_dqptr_0_0
    )
    dec_ackptr_0_0 <= (((~ackptr[2]) & (~ackptr[1])) & (~ackptr[0]))
    dec_ackptr_1_1 <= (((~ackptr[2]) & (~ackptr[1])) & ackptr[0])
    dec_ackptr_2_2 <= (((~ackptr[2]) & ackptr[1]) & (~ackptr[0]))
    dec_ackptr_3_3 <= (((~ackptr[2]) & ackptr[1]) & ackptr[0])
    dec_ackptr_4_4 <= ((ackptr[2] & (~ackptr[1])) & (~ackptr[0]))
    dec_ackptr_5_5 <= ((ackptr[2] & (~ackptr[1])) & ackptr[0])
    dec_ackptr_6_6 <= ((ackptr[2] & ackptr[1]) & (~ackptr[0]))
    dec_ackptr_7_7 <= ((ackptr[2] & ackptr[1]) & ackptr[0])
    dec_ackptr <= cat(
      dec_ackptr_7_7, dec_ackptr_6_6, dec_ackptr_5_5, dec_ackptr_4_4, dec_ackptr_3_3, dec_ackptr_2_2,
      dec_ackptr_1_1, dec_ackptr_0_0
    )
  end
end
