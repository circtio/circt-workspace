# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ccx_arc_ctl.v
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

# design/sys/iop/ccx/rtl/ccx_arc_ctl.v:1487 (fixed configuration)
class CcxArcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_arc_ctl"
  end

  input :grant_a, width: 9
  input :req_pkt_empty_a
  output :direction
  output :write_fifo_a, width: 18
  output :fifo_rptr_a, width: 3
  output :fifo_read_select, width: 2
  output :input_req_sel_a
  output :input_req_sel_a_
  output :fifo_req_sel_a
  output :qfullbar_a, width: 9
  output :atom_x, width: 9
  output :arb_qsel0_a, width: 9
  output :arb_qsel1_a, width: 9
  output :arb_shift_a, width: 9
  output :arb_q0_holdbar_a, width: 9
  input :atom_a, width: 9
  input :req_a, width: 9
  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :ccx_aclk
  input :ccx_bclk
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :input_req_a, width: 9
  wire :qfull_a, width: 9
  wire :inreg_req_vld_a
  wire :wr_en_a
  wire :fifo_empty_a
  wire :wptr_eq17
  wire :wptr_a, width: 5
  wire :wptr_next, width: 5
  wire :dff_wptr_scanin
  wire :dff_wptr_scanout
  wire :rd_en_a
  wire :rptr_eq17
  wire :rptr_a, width: 5
  wire :rptr_next, width: 5
  wire :dff_rptr_scanin
  wire :dff_rptr_scanout
  wire :fifo_bypass_a
  wire :wptr_dcd_a, width: 18
  wire :input_req_sel_q
  wire :input_req_sel_q_
  wire :dff_inreg_select_scanin
  wire :dff_inreg_select_scanout
  wire :dff_inreg_select__scanin
  wire :dff_inreg_select__scanout
  wire :direction_in
  wire :dff_dir_scanin
  wire :dff_dir_scanout
  wire :q0_scanin
  wire :q0_scanout
  wire :q1_scanin
  wire :q1_scanout
  wire :q2_scanin
  wire :q2_scanout
  wire :q3_scanin
  wire :q3_scanout
  wire :q4_scanin
  wire :q4_scanout
  wire :q5_scanin
  wire :q5_scanout
  wire :q6_scanin
  wire :q6_scanout
  wire :q7_scanin
  wire :q7_scanout
  wire :q8_scanin
  wire :q8_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :clkgen_l1en
  wire :dff_wptr_dout, width: 5
  wire :dff_rptr_dout, width: 5
  wire :q0_qfull_a
  wire :q0_qfullbar_a
  wire :q0_qsel0_a
  wire :q0_qsel1_a
  wire :q0_shift_a
  wire :q0_q0_holdbar_a
  wire :q0_atom_x
  wire :q0_req_a
  wire :q0_atom_a
  wire :q0_grant_a
  wire :q1_qfull_a
  wire :q1_qfullbar_a
  wire :q1_qsel0_a
  wire :q1_qsel1_a
  wire :q1_shift_a
  wire :q1_q0_holdbar_a
  wire :q1_atom_x
  wire :q1_req_a
  wire :q1_atom_a
  wire :q1_grant_a
  wire :q2_qfull_a
  wire :q2_qfullbar_a
  wire :q2_qsel0_a
  wire :q2_qsel1_a
  wire :q2_shift_a
  wire :q2_q0_holdbar_a
  wire :q2_atom_x
  wire :q2_req_a
  wire :q2_atom_a
  wire :q2_grant_a
  wire :q3_qfull_a
  wire :q3_qfullbar_a
  wire :q3_qsel0_a
  wire :q3_qsel1_a
  wire :q3_shift_a
  wire :q3_q0_holdbar_a
  wire :q3_atom_x
  wire :q3_req_a
  wire :q3_atom_a
  wire :q3_grant_a
  wire :q4_qfull_a
  wire :q4_qfullbar_a
  wire :q4_qsel0_a
  wire :q4_qsel1_a
  wire :q4_shift_a
  wire :q4_q0_holdbar_a
  wire :q4_atom_x
  wire :q4_req_a
  wire :q4_atom_a
  wire :q4_grant_a
  wire :q5_qfull_a
  wire :q5_qfullbar_a
  wire :q5_qsel0_a
  wire :q5_qsel1_a
  wire :q5_shift_a
  wire :q5_q0_holdbar_a
  wire :q5_atom_x
  wire :q5_req_a
  wire :q5_atom_a
  wire :q5_grant_a
  wire :q6_qfull_a
  wire :q6_qfullbar_a
  wire :q6_qsel0_a
  wire :q6_qsel1_a
  wire :q6_shift_a
  wire :q6_q0_holdbar_a
  wire :q6_atom_x
  wire :q6_req_a
  wire :q6_atom_a
  wire :q6_grant_a
  wire :q7_qfull_a
  wire :q7_qfullbar_a
  wire :q7_qsel0_a
  wire :q7_qsel1_a
  wire :q7_shift_a
  wire :q7_q0_holdbar_a
  wire :q7_atom_x
  wire :q7_req_a
  wire :q7_atom_a
  wire :q7_grant_a
  wire :q8_qfull_a
  wire :q8_qfullbar_a
  wire :q8_qsel0_a
  wire :q8_qsel1_a
  wire :q8_shift_a
  wire :q8_q0_holdbar_a
  wire :q8_atom_x
  wire :q8_req_a
  wire :q8_atom_a
  wire :q8_grant_a
  wire :wptr_dcd_a_0_0
  wire :wptr_dcd_a_1_1
  wire :wptr_dcd_a_2_2
  wire :wptr_dcd_a_3_3
  wire :wptr_dcd_a_4_4
  wire :wptr_dcd_a_5_5
  wire :wptr_dcd_a_6_6
  wire :wptr_dcd_a_7_7
  wire :wptr_dcd_a_8_8
  wire :wptr_dcd_a_9_9
  wire :wptr_dcd_a_10_10
  wire :wptr_dcd_a_11_11
  wire :wptr_dcd_a_12_12
  wire :wptr_dcd_a_13_13
  wire :wptr_dcd_a_14_14
  wire :wptr_dcd_a_15_15
  wire :wptr_dcd_a_16_16
  wire :wptr_dcd_a_17_17

  instance :clkgen, L1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :dff_wptr, MsffCtlMacroWidth5
  port :wptr_next => [:dff_wptr, :din]
  port :l1clk => [:dff_wptr, :l1clk]
  port :dff_wptr_scanin => [:dff_wptr, :scan_in]
  port :siclk => [:dff_wptr, :siclk]
  port :soclk => [:dff_wptr, :soclk]
  port [:dff_wptr, :dout] => :dff_wptr_dout
  port [:dff_wptr, :scan_out] => :dff_wptr_scanout

  instance :dff_rptr, MsffCtlMacroWidth5
  port :rptr_next => [:dff_rptr, :din]
  port :l1clk => [:dff_rptr, :l1clk]
  port :dff_rptr_scanin => [:dff_rptr, :scan_in]
  port :siclk => [:dff_rptr, :siclk]
  port :soclk => [:dff_rptr, :soclk]
  port [:dff_rptr, :dout] => :dff_rptr_dout
  port [:dff_rptr, :scan_out] => :dff_rptr_scanout

  instance :dff_inreg_select, MsffCtlMacro
  port :input_req_sel_q => [:dff_inreg_select, :din]
  port :l1clk => [:dff_inreg_select, :l1clk]
  port :dff_inreg_select_scanin => [:dff_inreg_select, :scan_in]
  port :siclk => [:dff_inreg_select, :siclk]
  port :soclk => [:dff_inreg_select, :soclk]
  port [:dff_inreg_select, :dout] => :input_req_sel_a
  port [:dff_inreg_select, :scan_out] => :dff_inreg_select_scanout

  instance :dff_inreg_select_x, MsffCtlMacro
  port :input_req_sel_q_ => [:dff_inreg_select_x, :din]
  port :l1clk => [:dff_inreg_select_x, :l1clk]
  port :dff_inreg_select__scanin => [:dff_inreg_select_x, :scan_in]
  port :siclk => [:dff_inreg_select_x, :siclk]
  port :soclk => [:dff_inreg_select_x, :soclk]
  port [:dff_inreg_select_x, :dout] => :input_req_sel_a_
  port [:dff_inreg_select_x, :scan_out] => :dff_inreg_select__scanout

  instance :dff_dir, MsffCtlMacro
  port :direction_in => [:dff_dir, :din]
  port :l1clk => [:dff_dir, :l1clk]
  port :dff_dir_scanin => [:dff_dir, :scan_in]
  port :siclk => [:dff_dir, :siclk]
  port :soclk => [:dff_dir, :soclk]
  port [:dff_dir, :dout] => :direction
  port [:dff_dir, :scan_out] => :dff_dir_scanout

  instance :q0, CcxSrqCtl
  port [:q0, :qfull_a] => :q0_qfull_a
  port [:q0, :qfullbar_a] => :q0_qfullbar_a
  port [:q0, :qsel0_a] => :q0_qsel0_a
  port [:q0, :qsel1_a] => :q0_qsel1_a
  port [:q0, :shift_a] => :q0_shift_a
  port [:q0, :q0_holdbar_a] => :q0_q0_holdbar_a
  port [:q0, :atom_x] => :q0_atom_x
  port :q0_req_a => [:q0, :req_a]
  port :q0_atom_a => [:q0, :atom_a]
  port :q0_grant_a => [:q0, :grant_a]
  port :l1clk => [:q0, :l1clk]
  port :q0_scanin => [:q0, :scan_in]
  port :ccx_aclk => [:q0, :ccx_aclk]
  port :ccx_bclk => [:q0, :ccx_bclk]
  port [:q0, :scan_out] => :q0_scanout

  instance :q1, CcxSrqCtl
  port [:q1, :qfull_a] => :q1_qfull_a
  port [:q1, :qfullbar_a] => :q1_qfullbar_a
  port [:q1, :qsel0_a] => :q1_qsel0_a
  port [:q1, :qsel1_a] => :q1_qsel1_a
  port [:q1, :shift_a] => :q1_shift_a
  port [:q1, :q0_holdbar_a] => :q1_q0_holdbar_a
  port [:q1, :atom_x] => :q1_atom_x
  port :q1_req_a => [:q1, :req_a]
  port :q1_atom_a => [:q1, :atom_a]
  port :q1_grant_a => [:q1, :grant_a]
  port :l1clk => [:q1, :l1clk]
  port :q1_scanin => [:q1, :scan_in]
  port :ccx_aclk => [:q1, :ccx_aclk]
  port :ccx_bclk => [:q1, :ccx_bclk]
  port [:q1, :scan_out] => :q1_scanout

  instance :q2, CcxSrqCtl
  port [:q2, :qfull_a] => :q2_qfull_a
  port [:q2, :qfullbar_a] => :q2_qfullbar_a
  port [:q2, :qsel0_a] => :q2_qsel0_a
  port [:q2, :qsel1_a] => :q2_qsel1_a
  port [:q2, :shift_a] => :q2_shift_a
  port [:q2, :q0_holdbar_a] => :q2_q0_holdbar_a
  port [:q2, :atom_x] => :q2_atom_x
  port :q2_req_a => [:q2, :req_a]
  port :q2_atom_a => [:q2, :atom_a]
  port :q2_grant_a => [:q2, :grant_a]
  port :l1clk => [:q2, :l1clk]
  port :q2_scanin => [:q2, :scan_in]
  port :ccx_aclk => [:q2, :ccx_aclk]
  port :ccx_bclk => [:q2, :ccx_bclk]
  port [:q2, :scan_out] => :q2_scanout

  instance :q3, CcxSrqCtl
  port [:q3, :qfull_a] => :q3_qfull_a
  port [:q3, :qfullbar_a] => :q3_qfullbar_a
  port [:q3, :qsel0_a] => :q3_qsel0_a
  port [:q3, :qsel1_a] => :q3_qsel1_a
  port [:q3, :shift_a] => :q3_shift_a
  port [:q3, :q0_holdbar_a] => :q3_q0_holdbar_a
  port [:q3, :atom_x] => :q3_atom_x
  port :q3_req_a => [:q3, :req_a]
  port :q3_atom_a => [:q3, :atom_a]
  port :q3_grant_a => [:q3, :grant_a]
  port :l1clk => [:q3, :l1clk]
  port :q3_scanin => [:q3, :scan_in]
  port :ccx_aclk => [:q3, :ccx_aclk]
  port :ccx_bclk => [:q3, :ccx_bclk]
  port [:q3, :scan_out] => :q3_scanout

  instance :q4, CcxSrqCtl
  port [:q4, :qfull_a] => :q4_qfull_a
  port [:q4, :qfullbar_a] => :q4_qfullbar_a
  port [:q4, :qsel0_a] => :q4_qsel0_a
  port [:q4, :qsel1_a] => :q4_qsel1_a
  port [:q4, :shift_a] => :q4_shift_a
  port [:q4, :q0_holdbar_a] => :q4_q0_holdbar_a
  port [:q4, :atom_x] => :q4_atom_x
  port :q4_req_a => [:q4, :req_a]
  port :q4_atom_a => [:q4, :atom_a]
  port :q4_grant_a => [:q4, :grant_a]
  port :l1clk => [:q4, :l1clk]
  port :q4_scanin => [:q4, :scan_in]
  port :ccx_aclk => [:q4, :ccx_aclk]
  port :ccx_bclk => [:q4, :ccx_bclk]
  port [:q4, :scan_out] => :q4_scanout

  instance :q5, CcxSrqCtl
  port [:q5, :qfull_a] => :q5_qfull_a
  port [:q5, :qfullbar_a] => :q5_qfullbar_a
  port [:q5, :qsel0_a] => :q5_qsel0_a
  port [:q5, :qsel1_a] => :q5_qsel1_a
  port [:q5, :shift_a] => :q5_shift_a
  port [:q5, :q0_holdbar_a] => :q5_q0_holdbar_a
  port [:q5, :atom_x] => :q5_atom_x
  port :q5_req_a => [:q5, :req_a]
  port :q5_atom_a => [:q5, :atom_a]
  port :q5_grant_a => [:q5, :grant_a]
  port :l1clk => [:q5, :l1clk]
  port :q5_scanin => [:q5, :scan_in]
  port :ccx_aclk => [:q5, :ccx_aclk]
  port :ccx_bclk => [:q5, :ccx_bclk]
  port [:q5, :scan_out] => :q5_scanout

  instance :q6, CcxSrqCtl
  port [:q6, :qfull_a] => :q6_qfull_a
  port [:q6, :qfullbar_a] => :q6_qfullbar_a
  port [:q6, :qsel0_a] => :q6_qsel0_a
  port [:q6, :qsel1_a] => :q6_qsel1_a
  port [:q6, :shift_a] => :q6_shift_a
  port [:q6, :q0_holdbar_a] => :q6_q0_holdbar_a
  port [:q6, :atom_x] => :q6_atom_x
  port :q6_req_a => [:q6, :req_a]
  port :q6_atom_a => [:q6, :atom_a]
  port :q6_grant_a => [:q6, :grant_a]
  port :l1clk => [:q6, :l1clk]
  port :q6_scanin => [:q6, :scan_in]
  port :ccx_aclk => [:q6, :ccx_aclk]
  port :ccx_bclk => [:q6, :ccx_bclk]
  port [:q6, :scan_out] => :q6_scanout

  instance :q7, CcxSrqCtl
  port [:q7, :qfull_a] => :q7_qfull_a
  port [:q7, :qfullbar_a] => :q7_qfullbar_a
  port [:q7, :qsel0_a] => :q7_qsel0_a
  port [:q7, :qsel1_a] => :q7_qsel1_a
  port [:q7, :shift_a] => :q7_shift_a
  port [:q7, :q0_holdbar_a] => :q7_q0_holdbar_a
  port [:q7, :atom_x] => :q7_atom_x
  port :q7_req_a => [:q7, :req_a]
  port :q7_atom_a => [:q7, :atom_a]
  port :q7_grant_a => [:q7, :grant_a]
  port :l1clk => [:q7, :l1clk]
  port :q7_scanin => [:q7, :scan_in]
  port :ccx_aclk => [:q7, :ccx_aclk]
  port :ccx_bclk => [:q7, :ccx_bclk]
  port [:q7, :scan_out] => :q7_scanout

  instance :q8, CcxSrqCtl
  port [:q8, :qfull_a] => :q8_qfull_a
  port [:q8, :qfullbar_a] => :q8_qfullbar_a
  port [:q8, :qsel0_a] => :q8_qsel0_a
  port [:q8, :qsel1_a] => :q8_qsel1_a
  port [:q8, :shift_a] => :q8_shift_a
  port [:q8, :q0_holdbar_a] => :q8_q0_holdbar_a
  port [:q8, :atom_x] => :q8_atom_x
  port :q8_req_a => [:q8, :req_a]
  port :q8_atom_a => [:q8, :atom_a]
  port :q8_grant_a => [:q8, :grant_a]
  port :l1clk => [:q8, :l1clk]
  port :q8_scanin => [:q8, :scan_in]
  port :ccx_aclk => [:q8, :ccx_aclk]
  port :ccx_bclk => [:q8, :ccx_bclk]
  port [:q8, :scan_out] => :q8_scanout

  instance :spares, SpareCtlMacroNum10
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= ccx_aclk
    soclk <= ccx_bclk
    se <= tcu_scan_en
    input_req_a <= (req_a & (~qfull_a))
    inreg_req_vld_a <= reduce_or(input_req_a)
    wr_en_a <= (((~input_req_sel_a) & inreg_req_vld_a) & ((~req_pkt_empty_a) | (~fifo_empty_a)))
    wptr_eq17 <= (wptr_a == lit(17, width: 5))
    wptr_next <= mux(wr_en_a, mux(wptr_eq17, lit(0, width: 5), (wptr_a + lit(1, width: 5)).resize(5)), wptr_a)
    rd_en_a <= (req_pkt_empty_a & (~fifo_empty_a))
    rptr_eq17 <= (rptr_a == lit(17, width: 5))
    rptr_next <= mux(rd_en_a, mux(rptr_eq17, lit(0, width: 5), (rptr_a + lit(1, width: 5)).resize(5)), rptr_a)
    fifo_rptr_a <= rptr_a[2..0]
    fifo_read_select <= (rptr_a[4..3] | fifo_bypass_a.replicate(2))
    fifo_empty_a <= (rptr_a == wptr_a)
    fifo_bypass_a <= (fifo_empty_a & inreg_req_vld_a)
    write_fifo_a <= wptr_dcd_a
    input_req_sel_q <= (((req_pkt_empty_a & fifo_empty_a) & (~inreg_req_vld_a)) | (req_pkt_empty_a & input_req_sel_a))
    fifo_req_sel_a <= (req_pkt_empty_a & ((~fifo_empty_a) | (inreg_req_vld_a & (~input_req_sel_a))))
    input_req_sel_q_ <= (~input_req_sel_q)
    direction_in <= (~direction)
    dff_wptr_scanin <= scan_in
    dff_rptr_scanin <= dff_wptr_scanout
    dff_inreg_select_scanin <= dff_rptr_scanout
    dff_inreg_select__scanin <= dff_inreg_select_scanout
    dff_dir_scanin <= dff_inreg_select__scanout
    q0_scanin <= dff_dir_scanout
    q1_scanin <= q0_scanout
    q2_scanin <= q1_scanout
    q3_scanin <= q2_scanout
    q4_scanin <= q3_scanout
    q5_scanin <= q4_scanout
    q6_scanin <= q5_scanout
    q7_scanin <= q6_scanout
    q8_scanin <= q7_scanout
    spares_scanin <= q8_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    wptr_a <= dff_wptr_dout
    rptr_a <= dff_rptr_dout
    q0_req_a <= req_a[0]
    q0_atom_a <= atom_a[0]
    q0_grant_a <= grant_a[0]
    q1_req_a <= req_a[1]
    q1_atom_a <= atom_a[1]
    q1_grant_a <= grant_a[1]
    q2_req_a <= req_a[2]
    q2_atom_a <= atom_a[2]
    q2_grant_a <= grant_a[2]
    q3_req_a <= req_a[3]
    q3_atom_a <= atom_a[3]
    q3_grant_a <= grant_a[3]
    q4_req_a <= req_a[4]
    q4_atom_a <= atom_a[4]
    q4_grant_a <= grant_a[4]
    q5_req_a <= req_a[5]
    q5_atom_a <= atom_a[5]
    q5_grant_a <= grant_a[5]
    q6_req_a <= req_a[6]
    q6_atom_a <= atom_a[6]
    q6_grant_a <= grant_a[6]
    q7_req_a <= req_a[7]
    q7_atom_a <= atom_a[7]
    q7_grant_a <= grant_a[7]
    q8_req_a <= req_a[8]
    q8_atom_a <= atom_a[8]
    q8_grant_a <= grant_a[8]
    wptr_dcd_a_0_0 <= (((((~wptr_a[4]) & (~wptr_a[3])) & (~wptr_a[2])) & (~wptr_a[1])) & (~wptr_a[0]))
    wptr_dcd_a_1_1 <= (((((~wptr_a[4]) & (~wptr_a[3])) & (~wptr_a[2])) & (~wptr_a[1])) & wptr_a[0])
    wptr_dcd_a_2_2 <= (((((~wptr_a[4]) & (~wptr_a[3])) & (~wptr_a[2])) & wptr_a[1]) & (~wptr_a[0]))
    wptr_dcd_a_3_3 <= (((((~wptr_a[4]) & (~wptr_a[3])) & (~wptr_a[2])) & wptr_a[1]) & wptr_a[0])
    wptr_dcd_a_4_4 <= (((((~wptr_a[4]) & (~wptr_a[3])) & wptr_a[2]) & (~wptr_a[1])) & (~wptr_a[0]))
    wptr_dcd_a_5_5 <= (((((~wptr_a[4]) & (~wptr_a[3])) & wptr_a[2]) & (~wptr_a[1])) & wptr_a[0])
    wptr_dcd_a_6_6 <= (((((~wptr_a[4]) & (~wptr_a[3])) & wptr_a[2]) & wptr_a[1]) & (~wptr_a[0]))
    wptr_dcd_a_7_7 <= (((((~wptr_a[4]) & (~wptr_a[3])) & wptr_a[2]) & wptr_a[1]) & wptr_a[0])
    wptr_dcd_a_8_8 <= (((((~wptr_a[4]) & wptr_a[3]) & (~wptr_a[2])) & (~wptr_a[1])) & (~wptr_a[0]))
    wptr_dcd_a_9_9 <= (((((~wptr_a[4]) & wptr_a[3]) & (~wptr_a[2])) & (~wptr_a[1])) & wptr_a[0])
    wptr_dcd_a_10_10 <= (((((~wptr_a[4]) & wptr_a[3]) & (~wptr_a[2])) & wptr_a[1]) & (~wptr_a[0]))
    wptr_dcd_a_11_11 <= (((((~wptr_a[4]) & wptr_a[3]) & (~wptr_a[2])) & wptr_a[1]) & wptr_a[0])
    wptr_dcd_a_12_12 <= (((((~wptr_a[4]) & wptr_a[3]) & wptr_a[2]) & (~wptr_a[1])) & (~wptr_a[0]))
    wptr_dcd_a_13_13 <= (((((~wptr_a[4]) & wptr_a[3]) & wptr_a[2]) & (~wptr_a[1])) & wptr_a[0])
    wptr_dcd_a_14_14 <= (((((~wptr_a[4]) & wptr_a[3]) & wptr_a[2]) & wptr_a[1]) & (~wptr_a[0]))
    wptr_dcd_a_15_15 <= (((((~wptr_a[4]) & wptr_a[3]) & wptr_a[2]) & wptr_a[1]) & wptr_a[0])
    wptr_dcd_a_16_16 <= ((((wptr_a[4] & (~wptr_a[3])) & (~wptr_a[2])) & (~wptr_a[1])) & (~wptr_a[0]))
    wptr_dcd_a_17_17 <= ((((wptr_a[4] & (~wptr_a[3])) & (~wptr_a[2])) & (~wptr_a[1])) & wptr_a[0])
    wptr_dcd_a <= cat(
      wptr_dcd_a_17_17, wptr_dcd_a_16_16, wptr_dcd_a_15_15, wptr_dcd_a_14_14, wptr_dcd_a_13_13,
      wptr_dcd_a_12_12, wptr_dcd_a_11_11, wptr_dcd_a_10_10, wptr_dcd_a_9_9, wptr_dcd_a_8_8,
      wptr_dcd_a_7_7, wptr_dcd_a_6_6, wptr_dcd_a_5_5, wptr_dcd_a_4_4, wptr_dcd_a_3_3, wptr_dcd_a_2_2,
      wptr_dcd_a_1_1, wptr_dcd_a_0_0
    )
    qfull_a <= cat(
      q8_qfull_a, q7_qfull_a, q6_qfull_a, q5_qfull_a, q4_qfull_a, q3_qfull_a, q2_qfull_a, q1_qfull_a,
      q0_qfull_a
    )
    qfullbar_a <= cat(
      q8_qfullbar_a, q7_qfullbar_a, q6_qfullbar_a, q5_qfullbar_a, q4_qfullbar_a, q3_qfullbar_a,
      q2_qfullbar_a, q1_qfullbar_a, q0_qfullbar_a
    )
    arb_qsel0_a <= cat(
      q8_qsel0_a, q7_qsel0_a, q6_qsel0_a, q5_qsel0_a, q4_qsel0_a, q3_qsel0_a, q2_qsel0_a, q1_qsel0_a,
      q0_qsel0_a
    )
    arb_qsel1_a <= cat(
      q8_qsel1_a, q7_qsel1_a, q6_qsel1_a, q5_qsel1_a, q4_qsel1_a, q3_qsel1_a, q2_qsel1_a, q1_qsel1_a,
      q0_qsel1_a
    )
    arb_shift_a <= cat(
      q8_shift_a, q7_shift_a, q6_shift_a, q5_shift_a, q4_shift_a, q3_shift_a, q2_shift_a, q1_shift_a,
      q0_shift_a
    )
    arb_q0_holdbar_a <= cat(
      q8_q0_holdbar_a, q7_q0_holdbar_a, q6_q0_holdbar_a, q5_q0_holdbar_a, q4_q0_holdbar_a,
      q3_q0_holdbar_a, q2_q0_holdbar_a, q1_q0_holdbar_a, q0_q0_holdbar_a
    )
    atom_x <= cat(
      q8_atom_x, q7_atom_x, q6_atom_x, q5_atom_x, q4_atom_x, q3_atom_x, q2_atom_x, q1_atom_x,
      q0_atom_x
    )
  end
end
