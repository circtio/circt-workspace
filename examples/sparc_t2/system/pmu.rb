# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: pmu.v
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

# design/sys/iop/spc/pmu/rtl/pmu.v:35 (fixed configuration)
class Pmu < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pmu"
  end

  input :in_rngl_cdbus, width: 65
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_bclk
  input :spc_aclk
  input :tcu_scan_en
  input :lsu_pmu_pmen
  input :lsu_asi_clken
  output :scan_out
  output :pmu_rngl_cdbus, width: 65
  input :dec_pmu_instr0_type_d, width: 13
  input :dec_pmu_instr1_type_d, width: 13
  input :lsu_pmu_mem_type_b, width: 6
  input :dec_br_taken_e, width: 2
  input :dec_lsu_sel0_d
  input :mmu_pmu_l2ret
  input :mmu_pmu_l2miss
  input :mmu_pmu_dtlb
  input :mmu_pmu_tid, width: 3
  input :l15_pmu_xbar_optype, width: 7
  input :spu_pmu_cwq_busy, width: 5
  input :spu_pmu_cwq_tid, width: 3
  input :spu_pmu_ma_busy, width: 4
  input :tlu_pmu_pstate_priv, width: 8
  input :tlu_pmu_hpstate_hpriv, width: 8
  input :tlu_pmu_trap_taken, width: 8
  input :tlu_pmu_trap_mask_e, width: 2
  input :dec_valid_e, width: 2
  input :dec_flush_m, width: 2
  input :dec_flush_b, width: 2
  input :tlu_flush_pmu_b, width: 2
  input :tlu_flush_pmu_w, width: 2
  output :pmu_tlu_trap_m, width: 8
  output :pmu_tlu_debug_event, width: 8
  output :pmu_lsu_dcmiss_trap_m
  output :pmu_lsu_dtmiss_trap_m
  output :pmu_lsu_l2dmiss_trap_m, width: 8

  wire :pmu_pdp_dp_scanin
  wire :pmu_pdp_dp_scanout
  wire :pmu_pct_ctl_scanin
  wire :pmu_pct_ctl_scanout
  wire :pct_rd_pic, width: 8
  wire :pct_rd_a_pic
  wire :pct_rd_pic_pcr
  wire :pct_bypass_asi
  wire :pct_pcr_data, width: 32
  wire :pct_exception
  wire :pct_pic_clken, width: 8
  wire :pct_pic07_w2_clken
  wire :pct_wr_pic_w2, width: 8
  wire :pct_incr_pic_w1, width: 7
  wire :pct_incr_asi_w1
  wire :pct_pich07_add_w2, width: 4
  wire :pct_picl07_add_w2, width: 4
  wire :pmu_asi_clken
  wire :pdp_asi_din_to_pctl, width: 32
  wire :pdp_asi_ctlin_to_pctl_15_8, width: 8
  wire :pdp_asi_ctlin_to_pctl_4_0, width: 5
  wire :pdp_pich_cout07
  wire :pdp_picl_cout07
  wire :pdp_pich_wrap, width: 8
  wire :pdp_picl_wrap, width: 8
  wire :pmu_pdp_dp_in_rngl_cdbus, width: 64
  wire :pmu_pdp_dp_pmu_rngl_cdbus, width: 64
  wire :pmu_pdp_dp_pdp_asi_din_to_pctl, width: 32
  wire :pmu_pdp_dp_pdp_asi_ctlin_to_pctl_15_8, width: 8
  wire :pmu_pdp_dp_pdp_asi_ctlin_to_pctl_4_0, width: 5
  wire :pmu_pdp_dp_pdp_pich_wrap, width: 8
  wire :pmu_pdp_dp_pdp_picl_wrap, width: 8
  wire :pmu_pct_ctl_in_rngl_cdbus_ctl_ndata
  wire :pmu_pct_ctl_pmu_tlu_trap_m, width: 8
  wire :pmu_pct_ctl_pmu_tlu_debug_event, width: 8
  wire :pmu_pct_ctl_pct_pich07_add_w2, width: 4
  wire :pmu_pct_ctl_pct_picl07_add_w2, width: 4
  wire :pmu_pct_ctl_pmu_lsu_l2dmiss_trap_m, width: 8
  wire :pmu_pct_ctl_pct_rd_pic, width: 8
  wire :pmu_pct_ctl_pct_pcr_data, width: 32
  wire :pmu_pct_ctl_pct_rngl_cdbus_ctl_ndata
  wire :pmu_pct_ctl_pct_wr_pic_w2, width: 8
  wire :pmu_pct_ctl_pct_incr_pic_w1, width: 7
  wire :pmu_pct_ctl_pct_pic_clken, width: 8

  instance :pmu_pdp_dp, PmuPdpDp
  port :l2clk => [:pmu_pdp_dp, :l2clk]
  port :pmu_pdp_dp_scanin => [:pmu_pdp_dp, :scan_in]
  port :tcu_pce_ov => [:pmu_pdp_dp, :tcu_pce_ov]
  port :spc_aclk => [:pmu_pdp_dp, :spc_aclk]
  port :spc_bclk => [:pmu_pdp_dp, :spc_bclk]
  port :tcu_scan_en => [:pmu_pdp_dp, :tcu_scan_en]
  port [:pmu_pdp_dp, :scan_out] => :pmu_pdp_dp_scanout
  port :pmu_pdp_dp_in_rngl_cdbus => [:pmu_pdp_dp, :in_rngl_cdbus]
  port :pct_rd_pic => [:pmu_pdp_dp, :pct_rd_pic]
  port :pct_rd_a_pic => [:pmu_pdp_dp, :pct_rd_a_pic]
  port :pct_rd_pic_pcr => [:pmu_pdp_dp, :pct_rd_pic_pcr]
  port :pct_bypass_asi => [:pmu_pdp_dp, :pct_bypass_asi]
  port :pct_pcr_data => [:pmu_pdp_dp, :pct_pcr_data]
  port :pct_exception => [:pmu_pdp_dp, :pct_exception]
  port :pct_pic_clken => [:pmu_pdp_dp, :pct_pic_clken]
  port :pct_pic07_w2_clken => [:pmu_pdp_dp, :pct_pic07_w2_clken]
  port :pct_wr_pic_w2 => [:pmu_pdp_dp, :pct_wr_pic_w2]
  port :pct_incr_pic_w1 => [:pmu_pdp_dp, :pct_incr_pic_w1]
  port :pct_incr_asi_w1 => [:pmu_pdp_dp, :pct_incr_asi_w1]
  port :pct_pich07_add_w2 => [:pmu_pdp_dp, :pct_pich07_add_w2]
  port :pct_picl07_add_w2 => [:pmu_pdp_dp, :pct_picl07_add_w2]
  port :pmu_asi_clken => [:pmu_pdp_dp, :pmu_asi_clken]
  port [:pmu_pdp_dp, :pmu_rngl_cdbus] => :pmu_pdp_dp_pmu_rngl_cdbus
  port [:pmu_pdp_dp, :pdp_asi_din_to_pctl] => :pmu_pdp_dp_pdp_asi_din_to_pctl
  port [:pmu_pdp_dp, :pdp_asi_ctlin_to_pctl_15_8] => :pmu_pdp_dp_pdp_asi_ctlin_to_pctl_15_8
  port [:pmu_pdp_dp, :pdp_asi_ctlin_to_pctl_4_0] => :pmu_pdp_dp_pdp_asi_ctlin_to_pctl_4_0
  port [:pmu_pdp_dp, :pdp_pich_cout07] => :pdp_pich_cout07
  port [:pmu_pdp_dp, :pdp_picl_cout07] => :pdp_picl_cout07
  port [:pmu_pdp_dp, :pdp_pich_wrap] => :pmu_pdp_dp_pdp_pich_wrap
  port [:pmu_pdp_dp, :pdp_picl_wrap] => :pmu_pdp_dp_pdp_picl_wrap

  instance :pmu_pct_ctl, PmuPctCtl
  port :l2clk => [:pmu_pct_ctl, :l2clk]
  port :pmu_pct_ctl_scanin => [:pmu_pct_ctl, :scan_in]
  port :tcu_pce_ov => [:pmu_pct_ctl, :tcu_pce_ov]
  port :spc_aclk => [:pmu_pct_ctl, :spc_aclk]
  port :spc_bclk => [:pmu_pct_ctl, :spc_bclk]
  port :tcu_scan_en => [:pmu_pct_ctl, :tcu_scan_en]
  port [:pmu_pct_ctl, :scan_out] => :pmu_pct_ctl_scanout
  port :lsu_asi_clken => [:pmu_pct_ctl, :lsu_asi_clken]
  port :lsu_pmu_pmen => [:pmu_pct_ctl, :lsu_pmu_pmen]
  port :dec_pmu_instr0_type_d => [:pmu_pct_ctl, :dec_pmu_instr0_type_d]
  port :dec_pmu_instr1_type_d => [:pmu_pct_ctl, :dec_pmu_instr1_type_d]
  port :dec_br_taken_e => [:pmu_pct_ctl, :dec_br_taken_e]
  port :lsu_pmu_mem_type_b => [:pmu_pct_ctl, :lsu_pmu_mem_type_b]
  port :dec_lsu_sel0_d => [:pmu_pct_ctl, :dec_lsu_sel0_d]
  port :mmu_pmu_l2ret => [:pmu_pct_ctl, :mmu_pmu_l2ret]
  port :mmu_pmu_l2miss => [:pmu_pct_ctl, :mmu_pmu_l2miss]
  port :mmu_pmu_dtlb => [:pmu_pct_ctl, :mmu_pmu_dtlb]
  port :mmu_pmu_tid => [:pmu_pct_ctl, :mmu_pmu_tid]
  port :l15_pmu_xbar_optype => [:pmu_pct_ctl, :l15_pmu_xbar_optype]
  port :spu_pmu_cwq_busy => [:pmu_pct_ctl, :spu_pmu_cwq_busy]
  port :spu_pmu_cwq_tid => [:pmu_pct_ctl, :spu_pmu_cwq_tid]
  port :spu_pmu_ma_busy => [:pmu_pct_ctl, :spu_pmu_ma_busy]
  port :tlu_pmu_pstate_priv => [:pmu_pct_ctl, :tlu_pmu_pstate_priv]
  port :tlu_pmu_hpstate_hpriv => [:pmu_pct_ctl, :tlu_pmu_hpstate_hpriv]
  port :tlu_pmu_trap_taken => [:pmu_pct_ctl, :tlu_pmu_trap_taken]
  port :tlu_pmu_trap_mask_e => [:pmu_pct_ctl, :tlu_pmu_trap_mask_e]
  port :tlu_flush_pmu_b => [:pmu_pct_ctl, :tlu_flush_pmu_b]
  port :tlu_flush_pmu_w => [:pmu_pct_ctl, :tlu_flush_pmu_w]
  port :dec_valid_e => [:pmu_pct_ctl, :dec_valid_e]
  port :dec_flush_m => [:pmu_pct_ctl, :dec_flush_m]
  port :dec_flush_b => [:pmu_pct_ctl, :dec_flush_b]
  port :pdp_pich_cout07 => [:pmu_pct_ctl, :pdp_pich_cout07]
  port :pdp_picl_cout07 => [:pmu_pct_ctl, :pdp_picl_cout07]
  port :pdp_pich_wrap => [:pmu_pct_ctl, :pdp_pich_wrap]
  port :pdp_picl_wrap => [:pmu_pct_ctl, :pdp_picl_wrap]
  port :pmu_pct_ctl_in_rngl_cdbus_ctl_ndata => [:pmu_pct_ctl, :in_rngl_cdbus_ctl_ndata]
  port :pdp_asi_ctlin_to_pctl_15_8 => [:pmu_pct_ctl, :pdp_asi_ctlin_to_pctl_15_8]
  port :pdp_asi_ctlin_to_pctl_4_0 => [:pmu_pct_ctl, :pdp_asi_ctlin_to_pctl_4_0]
  port :pdp_asi_din_to_pctl => [:pmu_pct_ctl, :pdp_asi_din_to_pctl]
  port [:pmu_pct_ctl, :pmu_tlu_trap_m] => :pmu_pct_ctl_pmu_tlu_trap_m
  port [:pmu_pct_ctl, :pmu_tlu_debug_event] => :pmu_pct_ctl_pmu_tlu_debug_event
  port [:pmu_pct_ctl, :pct_pich07_add_w2] => :pmu_pct_ctl_pct_pich07_add_w2
  port [:pmu_pct_ctl, :pct_picl07_add_w2] => :pmu_pct_ctl_pct_picl07_add_w2
  port [:pmu_pct_ctl, :pmu_lsu_dcmiss_trap_m] => :pmu_lsu_dcmiss_trap_m
  port [:pmu_pct_ctl, :pmu_lsu_dtmiss_trap_m] => :pmu_lsu_dtmiss_trap_m
  port [:pmu_pct_ctl, :pmu_lsu_l2dmiss_trap_m] => :pmu_pct_ctl_pmu_lsu_l2dmiss_trap_m
  port [:pmu_pct_ctl, :pct_rd_pic] => :pmu_pct_ctl_pct_rd_pic
  port [:pmu_pct_ctl, :pct_rd_a_pic] => :pct_rd_a_pic
  port [:pmu_pct_ctl, :pct_rd_pic_pcr] => :pct_rd_pic_pcr
  port [:pmu_pct_ctl, :pct_bypass_asi] => :pct_bypass_asi
  port [:pmu_pct_ctl, :pct_pcr_data] => :pmu_pct_ctl_pct_pcr_data
  port [:pmu_pct_ctl, :pct_rngl_cdbus_ctl_ndata] => :pmu_pct_ctl_pct_rngl_cdbus_ctl_ndata
  port [:pmu_pct_ctl, :pct_exception] => :pct_exception
  port [:pmu_pct_ctl, :pct_wr_pic_w2] => :pmu_pct_ctl_pct_wr_pic_w2
  port [:pmu_pct_ctl, :pct_incr_pic_w1] => :pmu_pct_ctl_pct_incr_pic_w1
  port [:pmu_pct_ctl, :pct_incr_asi_w1] => :pct_incr_asi_w1
  port [:pmu_pct_ctl, :pct_pic_clken] => :pmu_pct_ctl_pct_pic_clken
  port [:pmu_pct_ctl, :pct_pic07_w2_clken] => :pct_pic07_w2_clken
  port [:pmu_pct_ctl, :pmu_asi_clken] => :pmu_asi_clken

  behavior do
    pmu_pdp_dp_scanin <= scan_in
    pmu_pct_ctl_scanin <= pmu_pdp_dp_scanout
    scan_out <= pmu_pct_ctl_scanout
    pmu_pdp_dp_in_rngl_cdbus <= in_rngl_cdbus[63..0]
    pdp_asi_din_to_pctl <= pmu_pdp_dp_pdp_asi_din_to_pctl
    pdp_asi_ctlin_to_pctl_15_8 <= pmu_pdp_dp_pdp_asi_ctlin_to_pctl_15_8
    pdp_asi_ctlin_to_pctl_4_0 <= pmu_pdp_dp_pdp_asi_ctlin_to_pctl_4_0
    pdp_pich_wrap <= pmu_pdp_dp_pdp_pich_wrap
    pdp_picl_wrap <= pmu_pdp_dp_pdp_picl_wrap
    pmu_pct_ctl_in_rngl_cdbus_ctl_ndata <= in_rngl_cdbus[64]
    pmu_tlu_trap_m <= pmu_pct_ctl_pmu_tlu_trap_m
    pmu_tlu_debug_event <= pmu_pct_ctl_pmu_tlu_debug_event
    pct_pich07_add_w2 <= pmu_pct_ctl_pct_pich07_add_w2
    pct_picl07_add_w2 <= pmu_pct_ctl_pct_picl07_add_w2
    pmu_lsu_l2dmiss_trap_m <= pmu_pct_ctl_pmu_lsu_l2dmiss_trap_m
    pct_rd_pic <= pmu_pct_ctl_pct_rd_pic
    pct_pcr_data <= pmu_pct_ctl_pct_pcr_data
    pct_wr_pic_w2 <= pmu_pct_ctl_pct_wr_pic_w2
    pct_incr_pic_w1 <= pmu_pct_ctl_pct_incr_pic_w1
    pct_pic_clken <= pmu_pct_ctl_pct_pic_clken
    pmu_rngl_cdbus <= cat(pmu_pct_ctl_pct_rngl_cdbus_ctl_ndata, pmu_pdp_dp_pmu_rngl_cdbus)
  end
end
