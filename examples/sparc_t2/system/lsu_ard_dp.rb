# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_ard_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_ard_dp.v:35 (fixed configuration)
class LsuArdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_ard_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :rngl_lsu_cdbus, width: 65
  input :tlu_rngf_cdbus, width: 65
  input :arc_retl_vld_2f
  input :arc_retf_vld_2f
  input :arc_sel_fast
  input :lsu_asi_clken
  output :ard_retl_ctl_1f
  output :ard_retl_vld_1f
  output :ard_retl_rd_1f
  output :ard_retl_tid_1f, width: 3
  output :ard_retl_ack_1f
  output :ard_retl_exc_1f, width: 2
  output :ard_retf_ctl_1f
  output :ard_retf_vld_1f
  output :ard_retf_rd_1f
  output :ard_retf_tid_1f, width: 3
  output :ard_retf_ack_1f
  output :ard_retf_exc_1f, width: 2
  output :ard_pid_data, width: 64

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :i_rngl_stg1_reg_scanin
  wire :i_rngl_stg1_reg_scanout
  wire :ardl_retl_pkt_1f, width: 65
  wire :i_rngl_stg2_reg_scanin
  wire :i_rngl_stg2_reg_scanout
  wire :ardl_retl_pkt_2f, width: 64
  wire :i_rngf_stg1_reg_scanin
  wire :i_rngf_stg1_reg_scanout
  wire :ardl_retf_pkt_1f, width: 65
  wire :i_rngf_stg2_reg_scanin
  wire :i_rngf_stg2_reg_scanout
  wire :ardl_retf_pkt_2f, width: 64
  wire :ardl_pid_data, width: 64
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :i_rngl_stg1_reg_dout, width: 65
  wire :i_rngl_stg2_reg_din, width: 64
  wire :i_rngl_stg2_reg_dout, width: 64
  wire :i_rngf_stg1_reg_dout, width: 65
  wire :i_rngf_stg2_reg_din, width: 64
  wire :i_rngf_stg2_reg_dout, width: 64
  wire :i_ret_pkt_mux_dout, width: 64
  wire :pid_data_buf_dout, width: 64

  instance :test_rep0, LsuArdDpBuffMacroDbuff16xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :i_rngl_stg1_reg, LsuArdDpMsffMacroStack66cWidth65
  port :rngl_lsu_cdbus => [:i_rngl_stg1_reg, :din]
  port :l2clk => [:i_rngl_stg1_reg, :clk]
  port :lsu_asi_clken => [:i_rngl_stg1_reg, :en]
  port :se => [:i_rngl_stg1_reg, :se]
  port :i_rngl_stg1_reg_scanin => [:i_rngl_stg1_reg, :scan_in]
  port :siclk => [:i_rngl_stg1_reg, :siclk]
  port :soclk => [:i_rngl_stg1_reg, :soclk]
  port :pce_ov => [:i_rngl_stg1_reg, :pce_ov]
  port :stop => [:i_rngl_stg1_reg, :stop]
  port [:i_rngl_stg1_reg, :dout] => :i_rngl_stg1_reg_dout
  port [:i_rngl_stg1_reg, :scan_out] => :i_rngl_stg1_reg_scanout

  instance :i_rngl_stg2_reg, LsuArdDpMsffMacroStack66cWidth64
  port :i_rngl_stg2_reg_din => [:i_rngl_stg2_reg, :din]
  port :l2clk => [:i_rngl_stg2_reg, :clk]
  port :arc_retl_vld_2f => [:i_rngl_stg2_reg, :en]
  port :se => [:i_rngl_stg2_reg, :se]
  port :i_rngl_stg2_reg_scanin => [:i_rngl_stg2_reg, :scan_in]
  port :siclk => [:i_rngl_stg2_reg, :siclk]
  port :soclk => [:i_rngl_stg2_reg, :soclk]
  port :pce_ov => [:i_rngl_stg2_reg, :pce_ov]
  port :stop => [:i_rngl_stg2_reg, :stop]
  port [:i_rngl_stg2_reg, :dout] => :i_rngl_stg2_reg_dout
  port [:i_rngl_stg2_reg, :scan_out] => :i_rngl_stg2_reg_scanout

  instance :i_rngf_stg1_reg, LsuArdDpMsffMacroStack66cWidth65
  port :tlu_rngf_cdbus => [:i_rngf_stg1_reg, :din]
  port :l2clk => [:i_rngf_stg1_reg, :clk]
  port :lsu_asi_clken => [:i_rngf_stg1_reg, :en]
  port :se => [:i_rngf_stg1_reg, :se]
  port :i_rngf_stg1_reg_scanin => [:i_rngf_stg1_reg, :scan_in]
  port :siclk => [:i_rngf_stg1_reg, :siclk]
  port :soclk => [:i_rngf_stg1_reg, :soclk]
  port :pce_ov => [:i_rngf_stg1_reg, :pce_ov]
  port :stop => [:i_rngf_stg1_reg, :stop]
  port [:i_rngf_stg1_reg, :dout] => :i_rngf_stg1_reg_dout
  port [:i_rngf_stg1_reg, :scan_out] => :i_rngf_stg1_reg_scanout

  instance :i_rngf_stg2_reg, LsuArdDpMsffMacroStack66cWidth64
  port :i_rngf_stg2_reg_din => [:i_rngf_stg2_reg, :din]
  port :l2clk => [:i_rngf_stg2_reg, :clk]
  port :arc_retf_vld_2f => [:i_rngf_stg2_reg, :en]
  port :se => [:i_rngf_stg2_reg, :se]
  port :i_rngf_stg2_reg_scanin => [:i_rngf_stg2_reg, :scan_in]
  port :siclk => [:i_rngf_stg2_reg, :siclk]
  port :soclk => [:i_rngf_stg2_reg, :soclk]
  port :pce_ov => [:i_rngf_stg2_reg, :pce_ov]
  port :stop => [:i_rngf_stg2_reg, :stop]
  port [:i_rngf_stg2_reg, :dout] => :i_rngf_stg2_reg_dout
  port [:i_rngf_stg2_reg, :scan_out] => :i_rngf_stg2_reg_scanout

  instance :i_ret_pkt_mux, LsuArdDpMuxMacroMuxAopePorts2Stack66cWidth64
  port :ardl_retf_pkt_2f => [:i_ret_pkt_mux, :din0]
  port :ardl_retl_pkt_2f => [:i_ret_pkt_mux, :din1]
  port :arc_sel_fast => [:i_ret_pkt_mux, :sel0]
  port [:i_ret_pkt_mux, :dout] => :i_ret_pkt_mux_dout

  instance :pid_data_buf, LsuArdDpBuffMacroDbuff32xStack66cWidth64
  port :ardl_pid_data => [:pid_data_buf, :din]
  port [:pid_data_buf, :dout] => :pid_data_buf_dout

  behavior do
    stop <= lit(0, width: 1)
    ard_retl_ctl_1f <= ardl_retl_pkt_1f[64]
    ard_retl_vld_1f <= ardl_retl_pkt_1f[63]
    ard_retl_rd_1f <= ardl_retl_pkt_1f[59]
    ard_retl_tid_1f <= ardl_retl_pkt_1f[58..56]
    ard_retl_ack_1f <= ardl_retl_pkt_1f[62]
    ard_retl_exc_1f <= ardl_retl_pkt_1f[49..48]
    ard_retf_ctl_1f <= ardl_retf_pkt_1f[64]
    ard_retf_vld_1f <= ardl_retf_pkt_1f[63]
    ard_retf_rd_1f <= ardl_retf_pkt_1f[59]
    ard_retf_tid_1f <= ardl_retf_pkt_1f[58..56]
    ard_retf_ack_1f <= ardl_retf_pkt_1f[62]
    ard_retf_exc_1f <= ardl_retf_pkt_1f[49..48]
    i_rngl_stg1_reg_scanin <= scan_in
    i_rngl_stg2_reg_scanin <= i_rngl_stg1_reg_scanout
    i_rngf_stg1_reg_scanin <= i_rngl_stg2_reg_scanout
    i_rngf_stg2_reg_scanin <= i_rngf_stg1_reg_scanout
    scan_out <= i_rngf_stg2_reg_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    ardl_retl_pkt_1f <= i_rngl_stg1_reg_dout
    i_rngl_stg2_reg_din <= ardl_retl_pkt_1f[63..0]
    ardl_retl_pkt_2f <= i_rngl_stg2_reg_dout
    ardl_retf_pkt_1f <= i_rngf_stg1_reg_dout
    i_rngf_stg2_reg_din <= ardl_retf_pkt_1f[63..0]
    ardl_retf_pkt_2f <= i_rngf_stg2_reg_dout
    ardl_pid_data <= i_ret_pkt_mux_dout
    ard_pid_data <= pid_data_buf_dout
  end
end
