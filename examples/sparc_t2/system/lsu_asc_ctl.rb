# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_asc_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_asc_ctl.v:35 (fixed configuration)
class LsuAscCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_asc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :asd_p2a_vld
  input :asd_p2a_fast
  input :asd_ring_ctl, width: 8
  input :asd_ring_asi, width: 8
  input :asd_ring_addr, width: 6
  input :lsu_asi_clken
  input :sbc_pid_kill_store_p4_
  input :pic_st_asi_p4
  output :asc_ring_ctl
  output :asc_ring_data
  output :asc_ring_local
  output :asc_ring_fast
  output :asc_wr_p0ctxt, width: 8
  output :asc_wr_p1ctxt, width: 8
  output :asc_wr_s0ctxt, width: 8
  output :asc_wr_s1ctxt, width: 8
  output :asc_wr_pid, width: 8
  output :asc_wrasi, width: 8
  output :asc_pid_ack
  output :lsu_ring_ctl
  output :lsu_ifu_tid_w, width: 3
  output :lsu_ifu_wr_p0ctxt
  output :lsu_ifu_wr_p1ctxt
  output :lsu_ifu_wr_pid

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk_pm1
  wire :pid_ackl_c
  wire :ascl_vld_1f
  wire :hole_pend_f
  wire :pid_ackf_c
  wire :hole_vld_c
  wire :ascl_vld_c
  wire :ascl_vld_1_scanin
  wire :ascl_vld_1_scanout
  wire :asc_rngl_ctl_c
  wire :asc_rngf_ctl_c
  wire :asc_ring_ctl_c
  wire :pid_ack_scanin
  wire :pid_ack_scanout
  wire :rngf_ctl
  wire :rngl_ctl
  wire :count_c, width: 4
  wire :count_f, width: 4
  wire :hole_count_scanin
  wire :hole_count_scanout
  wire :hole_pend_c
  wire :create_tlb_hole
  wire :hole_pend_state_scanin
  wire :hole_pend_state_scanout
  wire :rngf_unused
  wire :asi_write
  wire :asr_write
  wire :asi_p0ctxt_wr
  wire :asi_p1ctxt_wr
  wire :asi_s0ctxt_wr
  wire :asi_s1ctxt_wr
  wire :asi_pid_wr
  wire :wrasi
  wire :dff_asr_wr_scanin
  wire :dff_asr_wr_scanout
  wire :asr_wr_tid_2, width: 3
  wire :asi_p0ctxt_wr_2
  wire :asi_p1ctxt_wr_2
  wire :asi_s0ctxt_wr_2
  wire :asi_s1ctxt_wr_2
  wire :asi_pid_wr_2
  wire :wrasi_2
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :pid_ack_din, width: 3
  wire :pid_ack_dout, width: 3
  wire :hole_count_dout, width: 4
  wire :dff_asr_wr_din, width: 9
  wire :dff_asr_wr_dout, width: 9
  wire :asc_wr_p0ctxt_0_0
  wire :asc_wr_p0ctxt_1_1
  wire :asc_wr_p0ctxt_2_2
  wire :asc_wr_p0ctxt_3_3
  wire :asc_wr_p0ctxt_4_4
  wire :asc_wr_p0ctxt_5_5
  wire :asc_wr_p0ctxt_6_6
  wire :asc_wr_p0ctxt_7_7
  wire :asc_wr_p1ctxt_0_0
  wire :asc_wr_p1ctxt_1_1
  wire :asc_wr_p1ctxt_2_2
  wire :asc_wr_p1ctxt_3_3
  wire :asc_wr_p1ctxt_4_4
  wire :asc_wr_p1ctxt_5_5
  wire :asc_wr_p1ctxt_6_6
  wire :asc_wr_p1ctxt_7_7
  wire :asc_wr_s0ctxt_0_0
  wire :asc_wr_s0ctxt_1_1
  wire :asc_wr_s0ctxt_2_2
  wire :asc_wr_s0ctxt_3_3
  wire :asc_wr_s0ctxt_4_4
  wire :asc_wr_s0ctxt_5_5
  wire :asc_wr_s0ctxt_6_6
  wire :asc_wr_s0ctxt_7_7
  wire :asc_wr_s1ctxt_0_0
  wire :asc_wr_s1ctxt_1_1
  wire :asc_wr_s1ctxt_2_2
  wire :asc_wr_s1ctxt_3_3
  wire :asc_wr_s1ctxt_4_4
  wire :asc_wr_s1ctxt_5_5
  wire :asc_wr_s1ctxt_6_6
  wire :asc_wr_s1ctxt_7_7
  wire :asc_wr_pid_0_0
  wire :asc_wr_pid_1_1
  wire :asc_wr_pid_2_2
  wire :asc_wr_pid_3_3
  wire :asc_wr_pid_4_4
  wire :asc_wr_pid_5_5
  wire :asc_wr_pid_6_6
  wire :asc_wr_pid_7_7
  wire :asc_wrasi_0_0
  wire :asc_wrasi_1_1
  wire :asc_wrasi_2_2
  wire :asc_wrasi_3_3
  wire :asc_wrasi_4_4
  wire :asc_wrasi_5_5
  wire :asc_wrasi_6_6
  wire :asc_wrasi_7_7

  instance :clkgen, LsuAscCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :lsu_asi_clken => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk_pm1

  instance :ascl_vld_1, LsuAscCtlMsffCtlMacroWidth1
  port :ascl_vld_c => [:ascl_vld_1, :din]
  port :l1clk_pm1 => [:ascl_vld_1, :l1clk]
  port :ascl_vld_1_scanin => [:ascl_vld_1, :scan_in]
  port :siclk => [:ascl_vld_1, :siclk]
  port :soclk => [:ascl_vld_1, :soclk]
  port [:ascl_vld_1, :dout] => :ascl_vld_1f
  port [:ascl_vld_1, :scan_out] => :ascl_vld_1_scanout

  instance :pid_ack, LsuAscCtlMsffCtlMacroWidth3
  port :pid_ack_din => [:pid_ack, :din]
  port :l1clk_pm1 => [:pid_ack, :l1clk]
  port :pid_ack_scanin => [:pid_ack, :scan_in]
  port :siclk => [:pid_ack, :siclk]
  port :soclk => [:pid_ack, :soclk]
  port [:pid_ack, :dout] => :pid_ack_dout
  port [:pid_ack, :scan_out] => :pid_ack_scanout

  instance :hole_count, LsuAscCtlMsffCtlMacroWidth4
  port :count_c => [:hole_count, :din]
  port :l1clk_pm1 => [:hole_count, :l1clk]
  port :hole_count_scanin => [:hole_count, :scan_in]
  port :siclk => [:hole_count, :siclk]
  port :soclk => [:hole_count, :soclk]
  port [:hole_count, :dout] => :hole_count_dout
  port [:hole_count, :scan_out] => :hole_count_scanout

  instance :hole_pend_state, LsuAscCtlMsffCtlMacroWidth1
  port :hole_pend_c => [:hole_pend_state, :din]
  port :l1clk_pm1 => [:hole_pend_state, :l1clk]
  port :hole_pend_state_scanin => [:hole_pend_state, :scan_in]
  port :siclk => [:hole_pend_state, :siclk]
  port :soclk => [:hole_pend_state, :soclk]
  port [:hole_pend_state, :dout] => :hole_pend_f
  port [:hole_pend_state, :scan_out] => :hole_pend_state_scanout

  instance :dff_asr_wr, LsuAscCtlMsffCtlMacroWidth9
  port :dff_asr_wr_din => [:dff_asr_wr, :din]
  port :l1clk_pm1 => [:dff_asr_wr, :l1clk]
  port :dff_asr_wr_scanin => [:dff_asr_wr, :scan_in]
  port :siclk => [:dff_asr_wr, :siclk]
  port :soclk => [:dff_asr_wr, :soclk]
  port [:dff_asr_wr, :dout] => :dff_asr_wr_dout
  port [:dff_asr_wr, :scan_out] => :dff_asr_wr_scanout

  instance :spares, LsuAscCtlSpareCtlMacro
  port :l1clk_pm1 => [:spares, :l1clk]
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
    pid_ackl_c <= (((asd_p2a_vld & (~asd_p2a_fast)) & (~ascl_vld_1f)) & (~hole_pend_f))
    pid_ackf_c <= (((asd_p2a_vld & asd_p2a_fast) & (~ascl_vld_1f)) & (~hole_pend_f))
    hole_vld_c <= ((~(pid_ackl_c | pid_ackf_c)) & (~ascl_vld_1f))
    ascl_vld_c <= (~ascl_vld_1f)
    lsu_ring_ctl <= ascl_vld_1f
    asc_pid_ack <= (pid_ackl_c | pid_ackf_c)
    asc_rngl_ctl_c <= (ascl_vld_c & pid_ackl_c)
    asc_rngf_ctl_c <= (ascl_vld_c & pid_ackf_c)
    asc_ring_ctl_c <= (ascl_vld_c & (pid_ackf_c | pid_ackl_c))
    asc_ring_ctl <= asc_ring_ctl_c
    asc_ring_local <= ((asc_rngl_ctl_c | rngl_ctl) & (sbc_pid_kill_store_p4_ | (~pic_st_asi_p4)))
    asc_ring_fast <= ((asc_rngf_ctl_c | rngf_ctl) & (sbc_pid_kill_store_p4_ | (~pic_st_asi_p4)))
    count_c <= (count_f + lit(1, width: 4)).resize(4)
    hole_pend_c <= ((((count_f == lit(0, width: 4)) | hole_pend_f) | create_tlb_hole) & (~hole_vld_c))
    _create_tlb_hole_1 = ((((rngf_ctl & asd_ring_ctl[7]) & (~asd_ring_ctl[5])) & (~asd_ring_ctl[4])) & (~asd_ring_ctl[3]))
    _create_tlb_hole_2 = (((asd_ring_asi == lit(92, width: 8)) | (asd_ring_asi == lit(93, width: 8))) | (asd_ring_asi == lit(95, width: 8)))
    create_tlb_hole <= (_create_tlb_hole_1 & _create_tlb_hole_2)
    rngf_unused <= asd_ring_ctl[6]
    asi_write <= _create_tlb_hole_1
    asr_write <= ((((rngf_ctl & asd_ring_ctl[7]) & (~asd_ring_ctl[5])) & asd_ring_ctl[4]) & (~asd_ring_ctl[3]))
    asi_p0ctxt_wr <= ((asi_write & (asd_ring_asi == lit(33, width: 8))) & (asd_ring_addr == lit(1, width: 6)))
    asi_p1ctxt_wr <= ((asi_write & (asd_ring_asi == lit(33, width: 8))) & (asd_ring_addr[4..0] == lit(1, width: 5)))
    asi_s0ctxt_wr <= ((asi_write & (asd_ring_asi == lit(33, width: 8))) & (asd_ring_addr == lit(2, width: 6)))
    asi_s1ctxt_wr <= ((asi_write & (asd_ring_asi == lit(33, width: 8))) & (asd_ring_addr[4..0] == lit(2, width: 5)))
    asi_pid_wr <= ((asi_write & (asd_ring_asi == lit(88, width: 8))) & asd_ring_addr[4])
    wrasi <= (asr_write & (asd_ring_asi[4..0] == lit(3, width: 5)))
    lsu_ifu_tid_w <= asr_wr_tid_2
    lsu_ifu_wr_p0ctxt <= asi_p0ctxt_wr_2
    lsu_ifu_wr_p1ctxt <= asi_p1ctxt_wr_2
    lsu_ifu_wr_pid <= asi_pid_wr_2
    ascl_vld_1_scanin <= scan_in
    pid_ack_scanin <= ascl_vld_1_scanout
    hole_count_scanin <= pid_ack_scanout
    hole_pend_state_scanin <= hole_count_scanout
    dff_asr_wr_scanin <= hole_pend_state_scanout
    spares_scanin <= dff_asr_wr_scanout
    scan_out <= spares_scanout
    pid_ack_din <= cat(asc_ring_ctl_c, asc_rngf_ctl_c, asc_rngl_ctl_c)
    rngl_ctl <= pid_ack_dout[0]
    rngf_ctl <= pid_ack_dout[1]
    asc_ring_data <= pid_ack_dout[2]
    count_f <= hole_count_dout
    dff_asr_wr_din <= cat(
      asd_ring_ctl[2..0], asi_p0ctxt_wr, asi_p1ctxt_wr, asi_s0ctxt_wr, asi_s1ctxt_wr, asi_pid_wr,
      wrasi
    )
    wrasi_2 <= dff_asr_wr_dout[0]
    asi_pid_wr_2 <= dff_asr_wr_dout[1]
    asi_s1ctxt_wr_2 <= dff_asr_wr_dout[2]
    asi_s0ctxt_wr_2 <= dff_asr_wr_dout[3]
    asi_p1ctxt_wr_2 <= dff_asr_wr_dout[4]
    asi_p0ctxt_wr_2 <= dff_asr_wr_dout[5]
    asr_wr_tid_2 <= dff_asr_wr_dout[8..6]
    asc_wr_p0ctxt_0_0 <= (asi_p0ctxt_wr_2 & (asr_wr_tid_2 == lit(0, width: 3)))
    asc_wr_p0ctxt_1_1 <= (asi_p0ctxt_wr_2 & (asr_wr_tid_2 == lit(1, width: 3)))
    asc_wr_p0ctxt_2_2 <= (asi_p0ctxt_wr_2 & (asr_wr_tid_2 == lit(2, width: 3)))
    asc_wr_p0ctxt_3_3 <= (asi_p0ctxt_wr_2 & (asr_wr_tid_2 == lit(3, width: 3)))
    asc_wr_p0ctxt_4_4 <= (asi_p0ctxt_wr_2 & (asr_wr_tid_2 == lit(4, width: 3)))
    asc_wr_p0ctxt_5_5 <= (asi_p0ctxt_wr_2 & (asr_wr_tid_2 == lit(5, width: 3)))
    asc_wr_p0ctxt_6_6 <= (asi_p0ctxt_wr_2 & (asr_wr_tid_2 == lit(6, width: 3)))
    asc_wr_p0ctxt_7_7 <= (asi_p0ctxt_wr_2 & (asr_wr_tid_2 == lit(7, width: 3)))
    asc_wr_p0ctxt <= cat(
      asc_wr_p0ctxt_7_7, asc_wr_p0ctxt_6_6, asc_wr_p0ctxt_5_5, asc_wr_p0ctxt_4_4, asc_wr_p0ctxt_3_3,
      asc_wr_p0ctxt_2_2, asc_wr_p0ctxt_1_1, asc_wr_p0ctxt_0_0
    )
    asc_wr_p1ctxt_0_0 <= (asi_p1ctxt_wr_2 & (asr_wr_tid_2 == lit(0, width: 3)))
    asc_wr_p1ctxt_1_1 <= (asi_p1ctxt_wr_2 & (asr_wr_tid_2 == lit(1, width: 3)))
    asc_wr_p1ctxt_2_2 <= (asi_p1ctxt_wr_2 & (asr_wr_tid_2 == lit(2, width: 3)))
    asc_wr_p1ctxt_3_3 <= (asi_p1ctxt_wr_2 & (asr_wr_tid_2 == lit(3, width: 3)))
    asc_wr_p1ctxt_4_4 <= (asi_p1ctxt_wr_2 & (asr_wr_tid_2 == lit(4, width: 3)))
    asc_wr_p1ctxt_5_5 <= (asi_p1ctxt_wr_2 & (asr_wr_tid_2 == lit(5, width: 3)))
    asc_wr_p1ctxt_6_6 <= (asi_p1ctxt_wr_2 & (asr_wr_tid_2 == lit(6, width: 3)))
    asc_wr_p1ctxt_7_7 <= (asi_p1ctxt_wr_2 & (asr_wr_tid_2 == lit(7, width: 3)))
    asc_wr_p1ctxt <= cat(
      asc_wr_p1ctxt_7_7, asc_wr_p1ctxt_6_6, asc_wr_p1ctxt_5_5, asc_wr_p1ctxt_4_4, asc_wr_p1ctxt_3_3,
      asc_wr_p1ctxt_2_2, asc_wr_p1ctxt_1_1, asc_wr_p1ctxt_0_0
    )
    asc_wr_s0ctxt_0_0 <= (asi_s0ctxt_wr_2 & (asr_wr_tid_2 == lit(0, width: 3)))
    asc_wr_s0ctxt_1_1 <= (asi_s0ctxt_wr_2 & (asr_wr_tid_2 == lit(1, width: 3)))
    asc_wr_s0ctxt_2_2 <= (asi_s0ctxt_wr_2 & (asr_wr_tid_2 == lit(2, width: 3)))
    asc_wr_s0ctxt_3_3 <= (asi_s0ctxt_wr_2 & (asr_wr_tid_2 == lit(3, width: 3)))
    asc_wr_s0ctxt_4_4 <= (asi_s0ctxt_wr_2 & (asr_wr_tid_2 == lit(4, width: 3)))
    asc_wr_s0ctxt_5_5 <= (asi_s0ctxt_wr_2 & (asr_wr_tid_2 == lit(5, width: 3)))
    asc_wr_s0ctxt_6_6 <= (asi_s0ctxt_wr_2 & (asr_wr_tid_2 == lit(6, width: 3)))
    asc_wr_s0ctxt_7_7 <= (asi_s0ctxt_wr_2 & (asr_wr_tid_2 == lit(7, width: 3)))
    asc_wr_s0ctxt <= cat(
      asc_wr_s0ctxt_7_7, asc_wr_s0ctxt_6_6, asc_wr_s0ctxt_5_5, asc_wr_s0ctxt_4_4, asc_wr_s0ctxt_3_3,
      asc_wr_s0ctxt_2_2, asc_wr_s0ctxt_1_1, asc_wr_s0ctxt_0_0
    )
    asc_wr_s1ctxt_0_0 <= (asi_s1ctxt_wr_2 & (asr_wr_tid_2 == lit(0, width: 3)))
    asc_wr_s1ctxt_1_1 <= (asi_s1ctxt_wr_2 & (asr_wr_tid_2 == lit(1, width: 3)))
    asc_wr_s1ctxt_2_2 <= (asi_s1ctxt_wr_2 & (asr_wr_tid_2 == lit(2, width: 3)))
    asc_wr_s1ctxt_3_3 <= (asi_s1ctxt_wr_2 & (asr_wr_tid_2 == lit(3, width: 3)))
    asc_wr_s1ctxt_4_4 <= (asi_s1ctxt_wr_2 & (asr_wr_tid_2 == lit(4, width: 3)))
    asc_wr_s1ctxt_5_5 <= (asi_s1ctxt_wr_2 & (asr_wr_tid_2 == lit(5, width: 3)))
    asc_wr_s1ctxt_6_6 <= (asi_s1ctxt_wr_2 & (asr_wr_tid_2 == lit(6, width: 3)))
    asc_wr_s1ctxt_7_7 <= (asi_s1ctxt_wr_2 & (asr_wr_tid_2 == lit(7, width: 3)))
    asc_wr_s1ctxt <= cat(
      asc_wr_s1ctxt_7_7, asc_wr_s1ctxt_6_6, asc_wr_s1ctxt_5_5, asc_wr_s1ctxt_4_4, asc_wr_s1ctxt_3_3,
      asc_wr_s1ctxt_2_2, asc_wr_s1ctxt_1_1, asc_wr_s1ctxt_0_0
    )
    asc_wr_pid_0_0 <= (asi_pid_wr_2 & (asr_wr_tid_2 == lit(0, width: 3)))
    asc_wr_pid_1_1 <= (asi_pid_wr_2 & (asr_wr_tid_2 == lit(1, width: 3)))
    asc_wr_pid_2_2 <= (asi_pid_wr_2 & (asr_wr_tid_2 == lit(2, width: 3)))
    asc_wr_pid_3_3 <= (asi_pid_wr_2 & (asr_wr_tid_2 == lit(3, width: 3)))
    asc_wr_pid_4_4 <= (asi_pid_wr_2 & (asr_wr_tid_2 == lit(4, width: 3)))
    asc_wr_pid_5_5 <= (asi_pid_wr_2 & (asr_wr_tid_2 == lit(5, width: 3)))
    asc_wr_pid_6_6 <= (asi_pid_wr_2 & (asr_wr_tid_2 == lit(6, width: 3)))
    asc_wr_pid_7_7 <= (asi_pid_wr_2 & (asr_wr_tid_2 == lit(7, width: 3)))
    asc_wr_pid <= cat(
      asc_wr_pid_7_7, asc_wr_pid_6_6, asc_wr_pid_5_5, asc_wr_pid_4_4, asc_wr_pid_3_3, asc_wr_pid_2_2,
      asc_wr_pid_1_1, asc_wr_pid_0_0
    )
    asc_wrasi_0_0 <= (wrasi_2 & (asr_wr_tid_2 == lit(0, width: 3)))
    asc_wrasi_1_1 <= (wrasi_2 & (asr_wr_tid_2 == lit(1, width: 3)))
    asc_wrasi_2_2 <= (wrasi_2 & (asr_wr_tid_2 == lit(2, width: 3)))
    asc_wrasi_3_3 <= (wrasi_2 & (asr_wr_tid_2 == lit(3, width: 3)))
    asc_wrasi_4_4 <= (wrasi_2 & (asr_wr_tid_2 == lit(4, width: 3)))
    asc_wrasi_5_5 <= (wrasi_2 & (asr_wr_tid_2 == lit(5, width: 3)))
    asc_wrasi_6_6 <= (wrasi_2 & (asr_wr_tid_2 == lit(6, width: 3)))
    asc_wrasi_7_7 <= (wrasi_2 & (asr_wr_tid_2 == lit(7, width: 3)))
    asc_wrasi <= cat(
      asc_wrasi_7_7, asc_wrasi_6_6, asc_wrasi_5_5, asc_wrasi_4_4, asc_wrasi_3_3, asc_wrasi_2_2,
      asc_wrasi_1_1, asc_wrasi_0_0
    )
  end
end
