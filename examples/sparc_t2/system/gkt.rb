# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: gkt.v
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

# design/sys/iop/spc/gkt/rtl/gkt.v:35 (fixed configuration)
class Gkt < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "gkt"
  end

  input :tcu_scan_en
  input :tcu_se_scancollar_out
  input :lbist_run
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :core_isolate
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :slow_cmp_sync_en
  input :const_cpuid, width: 3
  input :lsu_gkt_pmen
  input :ifu_l15_valid
  input :mmu_l15_valid
  input :lsu_l15_valid
  input :spu_l15_valid
  input :lsu_l15_lock
  input :ifu_l15_addr, width: 40
  input :mmu_l15_addr, width: 36
  input :lsu_l15_addr, width: 40
  input :spu_l15_addr, width: 36
  input :ifu_l15_cpkt, width: 8
  input :mmu_l15_cpkt, width: 5
  input :lsu_l15_cpkt, width: 26
  input :spu_l15_cpkt, width: 13
  input :lsu_l15_data, width: 64
  input :spu_l15_data, width: 64
  input :ncu_spc_pm
  input :ncu_spc_ba01
  input :ncu_spc_ba23
  input :ncu_spc_ba45
  input :ncu_spc_ba67
  input :ncu_spc_l2_idx_hash_en
  input :cpx_spc_data_cx, width: 146
  input :pcx_spc_grant_px, width: 9
  output :l15_spc_cpkt, width: 18
  output :l15_spc_data1, width: 128
  output :cpx_spc_data_cx_rep0, width: 146
  output :l15_mmu_valid
  output :l15_spu_valid
  output :l15_ifu_grant
  output :l15_mmu_grant
  output :l15_lsu_grant
  output :l15_spu_grant
  output :gkt_ifu_legal, width: 4
  output :gkt_ifu_flip_parity, width: 4
  output :l15_pmu_xbar_optype, width: 7
  output :spc_pcx_req_pq, width: 9
  output :spc_pcx_atm_pq, width: 9
  output :spc_pcx_data_pa, width: 130

  wire :ipc_v0_ifu_new
  wire :ipc_v0_ifu_shft
  wire :ipc_v0_ifu_hold
  wire :ipc_v1_ifu_new
  wire :ipc_v1_ifu_hold
  wire :ipc_v0_mmu_new
  wire :ipc_v0_mmu_shft
  wire :ipc_v0_mmu_hold
  wire :ipc_v1_mmu_new
  wire :ipc_v1_mmu_hold
  wire :ipc_v0_lsu_new
  wire :ipc_v0_lsu_shft
  wire :ipc_v0_lsu_hold
  wire :ipc_v1_lsu_new
  wire :ipc_v1_lsu_hold
  wire :ipc_v0_spu_new
  wire :ipc_v0_spu_shft
  wire :ipc_v0_spu_hold
  wire :ipc_v1_spu_new
  wire :ipc_v1_spu_hold
  wire :ipc_dropreg_wen, width: 4
  wire :ipc_pq_clken
  wire :ipc_scanin
  wire :ipc_scanout
  wire :pcx_spc_grant_px_buf, width: 9
  wire :ipd_optype, width: 9
  wire :ipd_scanin
  wire :ipd_scanout
  wire :ncu_pm_ff
  wire :ncu_ba01_ff
  wire :ncu_ba23_ff
  wire :ncu_ba45_ff
  wire :ncu_ba67_ff
  wire :ipc_sel_ndrop_ifu_l1
  wire :ipc_sel_ndrop_mmu_l1
  wire :ipc_sel_ndrop_lsu_l1
  wire :ipc_sel_ndrop_spu_l1
  wire :ipc_sel_drop_ifu_l1
  wire :ipc_sel_drop_mmu_l1
  wire :ipc_sel_drop_lsu_l1
  wire :ipc_sel_drop_spu_l1
  wire :ipc_op_req_li, width: 9
  wire :ipc_atm_req_li, width: 9
  wire :ipc_ifu_l15_addr39_37, width: 3
  wire :ipc_ifu_l15_addr8_6, width: 3
  wire :ipc_mmu_l15_addr39_37, width: 3
  wire :ipc_mmu_l15_addr8_6, width: 3
  wire :ipc_lsu_l15_addr39_37, width: 3
  wire :ipc_lsu_l15_addr8_6, width: 3
  wire :ipc_spu_l15_addr39_37, width: 3
  wire :ipc_spu_l15_addr8_6, width: 3
  wire :ipc_ipc_dropreg_wen, width: 4
  wire :ipc_ipc_op_req_li, width: 9
  wire :ipc_ipc_atm_req_li, width: 9
  wire :ipc_l15_pmu_xbar_optype, width: 7
  wire :ipd_spc_pcx_data_pa, width: 130
  wire :ipd_spc_pcx_req_pq, width: 9
  wire :ipd_spc_pcx_atm_pq, width: 9
  wire :ipd_l15_spc_data1, width: 128
  wire :ipd_cpx_spc_data_cx_rep0, width: 146
  wire :ipd_l15_spc_cpkt, width: 18
  wire :ipd_ipd_optype, width: 9
  wire :ipd_pcx_spc_grant_px_buf, width: 9
  wire :leg0_instr, width: 32
  wire :leg0_legal
  wire :leg0_flip_parity
  wire :leg1_instr, width: 32
  wire :leg1_legal
  wire :leg1_flip_parity
  wire :leg2_instr, width: 32
  wire :leg2_legal
  wire :leg2_flip_parity
  wire :leg3_instr, width: 32
  wire :leg3_legal
  wire :leg3_flip_parity

  instance :ipc, GktIpcCtl
  port :tcu_scan_en => [:ipc, :tcu_scan_en]
  port :l2clk => [:ipc, :l2clk]
  port :lbist_run => [:ipc, :lbist_run]
  port :ipc_scanin => [:ipc, :scan_in]
  port :tcu_pce_ov => [:ipc, :tcu_pce_ov]
  port :spc_aclk => [:ipc, :spc_aclk]
  port :spc_bclk => [:ipc, :spc_bclk]
  port [:ipc, :scan_out] => :ipc_scanout
  port :lsu_gkt_pmen => [:ipc, :lsu_gkt_pmen]
  port :ifu_l15_valid => [:ipc, :ifu_l15_valid]
  port :mmu_l15_valid => [:ipc, :mmu_l15_valid]
  port :lsu_l15_valid => [:ipc, :lsu_l15_valid]
  port :spu_l15_valid => [:ipc, :spu_l15_valid]
  port :ipc_ifu_l15_addr39_37 => [:ipc, :ifu_l15_addr39_37]
  port :ipc_ifu_l15_addr8_6 => [:ipc, :ifu_l15_addr8_6]
  port :ipc_mmu_l15_addr39_37 => [:ipc, :mmu_l15_addr39_37]
  port :ipc_mmu_l15_addr8_6 => [:ipc, :mmu_l15_addr8_6]
  port :ipc_lsu_l15_addr39_37 => [:ipc, :lsu_l15_addr39_37]
  port :ipc_lsu_l15_addr8_6 => [:ipc, :lsu_l15_addr8_6]
  port :ipc_spu_l15_addr39_37 => [:ipc, :spu_l15_addr39_37]
  port :ipc_spu_l15_addr8_6 => [:ipc, :spu_l15_addr8_6]
  port :lsu_l15_lock => [:ipc, :lsu_l15_lock]
  port :pcx_spc_grant_px_buf => [:ipc, :pcx_grant]
  port :ipd_optype => [:ipc, :ipd_optype]
  port :ncu_pm_ff => [:ipc, :ncu_pm_ff]
  port :ncu_ba01_ff => [:ipc, :ncu_ba01_ff]
  port :ncu_ba23_ff => [:ipc, :ncu_ba23_ff]
  port :ncu_ba45_ff => [:ipc, :ncu_ba45_ff]
  port :ncu_ba67_ff => [:ipc, :ncu_ba67_ff]
  port [:ipc, :ipc_v0_ifu_new] => :ipc_v0_ifu_new
  port [:ipc, :ipc_v0_ifu_shft] => :ipc_v0_ifu_shft
  port [:ipc, :ipc_v0_ifu_hold] => :ipc_v0_ifu_hold
  port [:ipc, :ipc_v1_ifu_new] => :ipc_v1_ifu_new
  port [:ipc, :ipc_v1_ifu_hold] => :ipc_v1_ifu_hold
  port [:ipc, :ipc_v0_mmu_new] => :ipc_v0_mmu_new
  port [:ipc, :ipc_v0_mmu_shft] => :ipc_v0_mmu_shft
  port [:ipc, :ipc_v0_mmu_hold] => :ipc_v0_mmu_hold
  port [:ipc, :ipc_v1_mmu_new] => :ipc_v1_mmu_new
  port [:ipc, :ipc_v1_mmu_hold] => :ipc_v1_mmu_hold
  port [:ipc, :ipc_v0_lsu_new] => :ipc_v0_lsu_new
  port [:ipc, :ipc_v0_lsu_shft] => :ipc_v0_lsu_shft
  port [:ipc, :ipc_v0_lsu_hold] => :ipc_v0_lsu_hold
  port [:ipc, :ipc_v1_lsu_new] => :ipc_v1_lsu_new
  port [:ipc, :ipc_v1_lsu_hold] => :ipc_v1_lsu_hold
  port [:ipc, :ipc_v0_spu_new] => :ipc_v0_spu_new
  port [:ipc, :ipc_v0_spu_shft] => :ipc_v0_spu_shft
  port [:ipc, :ipc_v0_spu_hold] => :ipc_v0_spu_hold
  port [:ipc, :ipc_v1_spu_new] => :ipc_v1_spu_new
  port [:ipc, :ipc_v1_spu_hold] => :ipc_v1_spu_hold
  port [:ipc, :l15_ifu_grant] => :l15_ifu_grant
  port [:ipc, :l15_mmu_grant] => :l15_mmu_grant
  port [:ipc, :l15_lsu_grant] => :l15_lsu_grant
  port [:ipc, :l15_spu_grant] => :l15_spu_grant
  port [:ipc, :ipc_sel_ndrop_ifu_l1] => :ipc_sel_ndrop_ifu_l1
  port [:ipc, :ipc_sel_ndrop_mmu_l1] => :ipc_sel_ndrop_mmu_l1
  port [:ipc, :ipc_sel_ndrop_lsu_l1] => :ipc_sel_ndrop_lsu_l1
  port [:ipc, :ipc_sel_ndrop_spu_l1] => :ipc_sel_ndrop_spu_l1
  port [:ipc, :ipc_sel_drop_ifu_l1] => :ipc_sel_drop_ifu_l1
  port [:ipc, :ipc_sel_drop_mmu_l1] => :ipc_sel_drop_mmu_l1
  port [:ipc, :ipc_sel_drop_lsu_l1] => :ipc_sel_drop_lsu_l1
  port [:ipc, :ipc_sel_drop_spu_l1] => :ipc_sel_drop_spu_l1
  port [:ipc, :ipc_dropreg_wen] => :ipc_ipc_dropreg_wen
  port [:ipc, :ipc_pq_clken] => :ipc_pq_clken
  port [:ipc, :ipc_op_req_li] => :ipc_ipc_op_req_li
  port [:ipc, :ipc_atm_req_li] => :ipc_ipc_atm_req_li
  port [:ipc, :l15_pmu_xbar_optype] => :ipc_l15_pmu_xbar_optype

  instance :ipd, GktIpdDp
  port :tcu_scan_en => [:ipd, :tcu_scan_en]
  port :tcu_se_scancollar_out => [:ipd, :tcu_se_scancollar_out]
  port :l2clk => [:ipd, :l2clk]
  port :ipd_scanin => [:ipd, :scan_in]
  port :tcu_pce_ov => [:ipd, :tcu_pce_ov]
  port :core_isolate => [:ipd, :core_isolate]
  port :spc_aclk => [:ipd, :spc_aclk]
  port :spc_bclk => [:ipd, :spc_bclk]
  port [:ipd, :scan_out] => :ipd_scanout
  port :slow_cmp_sync_en => [:ipd, :slow_cmp_sync_en]
  port :const_cpuid => [:ipd, :const_cpuid]
  port :ncu_spc_pm => [:ipd, :ncu_spc_pm]
  port :ncu_spc_ba01 => [:ipd, :ncu_spc_ba01]
  port :ncu_spc_ba23 => [:ipd, :ncu_spc_ba23]
  port :ncu_spc_ba45 => [:ipd, :ncu_spc_ba45]
  port :ncu_spc_ba67 => [:ipd, :ncu_spc_ba67]
  port [:ipd, :ncu_pm_ff] => :ncu_pm_ff
  port [:ipd, :ncu_ba01_ff] => :ncu_ba01_ff
  port [:ipd, :ncu_ba23_ff] => :ncu_ba23_ff
  port [:ipd, :ncu_ba45_ff] => :ncu_ba45_ff
  port [:ipd, :ncu_ba67_ff] => :ncu_ba67_ff
  port [:ipd, :spc_pcx_data_pa] => :ipd_spc_pcx_data_pa
  port [:ipd, :spc_pcx_req_pq] => :ipd_spc_pcx_req_pq
  port [:ipd, :spc_pcx_atm_pq] => :ipd_spc_pcx_atm_pq
  port [:ipd, :l15_spc_data1] => :ipd_l15_spc_data1
  port [:ipd, :cpx_spc_data_cx_rep0] => :ipd_cpx_spc_data_cx_rep0
  port [:ipd, :l15_spc_cpkt] => :ipd_l15_spc_cpkt
  port [:ipd, :l15_mmu_valid] => :l15_mmu_valid
  port [:ipd, :l15_spu_valid] => :l15_spu_valid
  port [:ipd, :ipd_optype] => :ipd_ipd_optype
  port [:ipd, :pcx_spc_grant_px_buf] => :ipd_pcx_spc_grant_px_buf
  port :cpx_spc_data_cx => [:ipd, :cpx_spc_data_cx]
  port :pcx_spc_grant_px => [:ipd, :pcx_spc_grant_px]
  port :ifu_l15_addr => [:ipd, :ifu_l15_addr]
  port :mmu_l15_addr => [:ipd, :mmu_l15_addr]
  port :lsu_l15_addr => [:ipd, :lsu_l15_addr]
  port :spu_l15_addr => [:ipd, :spu_l15_addr]
  port :ifu_l15_valid => [:ipd, :ifu_l15_valid]
  port :mmu_l15_valid => [:ipd, :mmu_l15_valid]
  port :spu_l15_valid => [:ipd, :spu_l15_valid]
  port :ifu_l15_cpkt => [:ipd, :ifu_l15_cpkt]
  port :mmu_l15_cpkt => [:ipd, :mmu_l15_cpkt]
  port :lsu_l15_cpkt => [:ipd, :lsu_l15_cpkt]
  port :spu_l15_cpkt => [:ipd, :spu_l15_cpkt]
  port :lsu_l15_data => [:ipd, :lsu_l15_data]
  port :spu_l15_data => [:ipd, :spu_l15_data]
  port :ipc_v0_ifu_new => [:ipd, :ipc_v0_ifu_new]
  port :ipc_v0_ifu_shft => [:ipd, :ipc_v0_ifu_shft]
  port :ipc_v0_ifu_hold => [:ipd, :ipc_v0_ifu_hold]
  port :ipc_v1_ifu_new => [:ipd, :ipc_v1_ifu_new]
  port :ipc_v1_ifu_hold => [:ipd, :ipc_v1_ifu_hold]
  port :ipc_v0_mmu_new => [:ipd, :ipc_v0_mmu_new]
  port :ipc_v0_mmu_shft => [:ipd, :ipc_v0_mmu_shft]
  port :ipc_v0_mmu_hold => [:ipd, :ipc_v0_mmu_hold]
  port :ipc_v1_mmu_new => [:ipd, :ipc_v1_mmu_new]
  port :ipc_v1_mmu_hold => [:ipd, :ipc_v1_mmu_hold]
  port :ipc_v0_lsu_new => [:ipd, :ipc_v0_lsu_new]
  port :ipc_v0_lsu_shft => [:ipd, :ipc_v0_lsu_shft]
  port :ipc_v0_lsu_hold => [:ipd, :ipc_v0_lsu_hold]
  port :ipc_v1_lsu_new => [:ipd, :ipc_v1_lsu_new]
  port :ipc_v1_lsu_hold => [:ipd, :ipc_v1_lsu_hold]
  port :ipc_v0_spu_new => [:ipd, :ipc_v0_spu_new]
  port :ipc_v0_spu_shft => [:ipd, :ipc_v0_spu_shft]
  port :ipc_v0_spu_hold => [:ipd, :ipc_v0_spu_hold]
  port :ipc_v1_spu_new => [:ipd, :ipc_v1_spu_new]
  port :ipc_v1_spu_hold => [:ipd, :ipc_v1_spu_hold]
  port :ipc_sel_ndrop_ifu_l1 => [:ipd, :ipc_sel_ndrop_ifu_l1]
  port :ipc_sel_ndrop_mmu_l1 => [:ipd, :ipc_sel_ndrop_mmu_l1]
  port :ipc_sel_ndrop_lsu_l1 => [:ipd, :ipc_sel_ndrop_lsu_l1]
  port :ipc_sel_ndrop_spu_l1 => [:ipd, :ipc_sel_ndrop_spu_l1]
  port :ipc_sel_drop_ifu_l1 => [:ipd, :ipc_sel_drop_ifu_l1]
  port :ipc_sel_drop_mmu_l1 => [:ipd, :ipc_sel_drop_mmu_l1]
  port :ipc_sel_drop_lsu_l1 => [:ipd, :ipc_sel_drop_lsu_l1]
  port :ipc_sel_drop_spu_l1 => [:ipd, :ipc_sel_drop_spu_l1]
  port :ipc_pq_clken => [:ipd, :ipc_pq_clken]
  port :ipc_dropreg_wen => [:ipd, :ipc_dropreg_wen]
  port :ipc_op_req_li => [:ipd, :ipc_op_req_li]
  port :ipc_atm_req_li => [:ipd, :ipc_atm_req_li]
  port :ncu_spc_l2_idx_hash_en => [:ipd, :ncu_spc_l2_idx_hash_en]

  instance :leg0, GktLegCtl
  port :leg0_instr => [:leg0, :instr]
  port [:leg0, :legal] => :leg0_legal
  port [:leg0, :flip_parity] => :leg0_flip_parity

  instance :leg1, GktLegCtl
  port :leg1_instr => [:leg1, :instr]
  port [:leg1, :legal] => :leg1_legal
  port [:leg1, :flip_parity] => :leg1_flip_parity

  instance :leg2, GktLegCtl
  port :leg2_instr => [:leg2, :instr]
  port [:leg2, :legal] => :leg2_legal
  port [:leg2, :flip_parity] => :leg2_flip_parity

  instance :leg3, GktLegCtl
  port :leg3_instr => [:leg3, :instr]
  port [:leg3, :legal] => :leg3_legal
  port [:leg3, :flip_parity] => :leg3_flip_parity

  behavior do
    ipc_scanin <= scan_in
    ipd_scanin <= ipc_scanout
    scan_out <= ipd_scanout
    ipc_ifu_l15_addr39_37 <= ifu_l15_addr[39..37]
    ipc_ifu_l15_addr8_6 <= ifu_l15_addr[8..6]
    ipc_mmu_l15_addr39_37 <= mmu_l15_addr[35..33]
    ipc_mmu_l15_addr8_6 <= mmu_l15_addr[4..2]
    ipc_lsu_l15_addr39_37 <= lsu_l15_addr[39..37]
    ipc_lsu_l15_addr8_6 <= lsu_l15_addr[8..6]
    ipc_spu_l15_addr39_37 <= cat(lit(0, width: 1), spu_l15_addr[35..34])
    ipc_spu_l15_addr8_6 <= spu_l15_addr[5..3]
    ipc_dropreg_wen <= ipc_ipc_dropreg_wen
    ipc_op_req_li <= ipc_ipc_op_req_li
    ipc_atm_req_li <= ipc_ipc_atm_req_li
    l15_pmu_xbar_optype <= ipc_l15_pmu_xbar_optype
    spc_pcx_data_pa <= ipd_spc_pcx_data_pa
    spc_pcx_req_pq <= ipd_spc_pcx_req_pq
    spc_pcx_atm_pq <= ipd_spc_pcx_atm_pq
    l15_spc_data1 <= ipd_l15_spc_data1
    cpx_spc_data_cx_rep0 <= ipd_cpx_spc_data_cx_rep0
    l15_spc_cpkt <= ipd_l15_spc_cpkt
    ipd_optype <= ipd_ipd_optype
    pcx_spc_grant_px_buf <= ipd_pcx_spc_grant_px_buf
    leg0_instr <= l15_spc_data1[31..0]
    leg1_instr <= l15_spc_data1[63..32]
    leg2_instr <= l15_spc_data1[95..64]
    leg3_instr <= l15_spc_data1[127..96]
    gkt_ifu_legal <= cat(leg3_legal, leg2_legal, leg1_legal, leg0_legal)
    gkt_ifu_flip_parity <= cat(leg3_flip_parity, leg2_flip_parity, leg1_flip_parity, leg0_flip_parity)
  end
end
