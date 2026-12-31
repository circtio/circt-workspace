# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_asd_dp.v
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

# design/sys/iop/spc/lsu/rtl/lsu_asd_dp.v:35 (fixed configuration)
class LsuAsdDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_asd_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :pid_asi_pkt, width: 128
  input :asc_ring_ctl
  input :asc_ring_data
  input :asc_ring_local
  input :asc_ring_fast
  input :lsu_asi_clken
  input :lsu_ring_ctl
  output :asd_p2a_vld
  output :asd_p2a_fast
  output :lsu_rngf_cdbus, width: 65
  output :lsu_rngl_cdbus, width: 65
  output :lsu_ifu_ctxt_data, width: 13
  output :asd_ring_ctl, width: 8
  output :asd_ring_asi, width: 8
  output :asd_ring_addr, width: 6

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :i_pid_pkt_d2_reg_scanin
  wire :i_pid_pkt_d2_reg_scanout
  wire :asdl_data_2f, width: 64
  wire :asdl_rngl_b63
  wire :asdl_rngf_b63
  wire :asdl_ring_pkt, width: 63
  wire :i_rng_pkt_reg_scanin
  wire :i_rng_pkt_reg_scanout
  wire :asd_rngl_b63
  wire :asd_rngf_b63
  wire :asd_ring_pkt, width: 63
  wire :lsu_rngl_cdbus_b63
  wire :lsu_rngf_cdbus_b63
  wire :lsu_ring_cdbus, width: 63
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :i_pid_pkt_d2_reg_din, width: 64
  wire :i_pid_pkt_d2_reg_dout, width: 64
  wire :i_rng_pkt_mux_din0, width: 65
  wire :i_rng_pkt_mux_din1, width: 65
  wire :i_rng_pkt_mux_dout, width: 65
  wire :i_rng_pkt_reg_din, width: 65
  wire :i_rng_pkt_reg_dout, width: 65
  wire :ifu_rngf_buf_din, width: 13
  wire :ifu_rngf_buf_dout, width: 13
  wire :ring_buf_din, width: 65
  wire :ring_buf_dout, width: 65
  wire :rngf_buf_din, width: 65
  wire :rngf_buf_dout, width: 65
  wire :rngl_buf_din, width: 65
  wire :rngl_buf_dout, width: 65

  instance :test_rep0, LsuAsdDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :i_pid_pkt_d2_reg, LsuAsdDpMsffMacroStack66cWidth64
  port :i_pid_pkt_d2_reg_din => [:i_pid_pkt_d2_reg, :din]
  port :l2clk => [:i_pid_pkt_d2_reg, :clk]
  port :lsu_asi_clken => [:i_pid_pkt_d2_reg, :en]
  port :se => [:i_pid_pkt_d2_reg, :se]
  port :i_pid_pkt_d2_reg_scanin => [:i_pid_pkt_d2_reg, :scan_in]
  port :siclk => [:i_pid_pkt_d2_reg, :siclk]
  port :soclk => [:i_pid_pkt_d2_reg, :soclk]
  port :pce_ov => [:i_pid_pkt_d2_reg, :pce_ov]
  port :stop => [:i_pid_pkt_d2_reg, :stop]
  port [:i_pid_pkt_d2_reg, :dout] => :i_pid_pkt_d2_reg_dout
  port [:i_pid_pkt_d2_reg, :scan_out] => :i_pid_pkt_d2_reg_scanout

  instance :i_rng_pkt_mux, LsuAsdDpMuxMacroMuxAonpePorts2Stack66cWidth65
  port :i_rng_pkt_mux_din0 => [:i_rng_pkt_mux, :din0]
  port :asc_ring_ctl => [:i_rng_pkt_mux, :sel0]
  port :i_rng_pkt_mux_din1 => [:i_rng_pkt_mux, :din1]
  port :asc_ring_data => [:i_rng_pkt_mux, :sel1]
  port [:i_rng_pkt_mux, :dout] => :i_rng_pkt_mux_dout

  instance :i_rng_pkt_reg, LsuAsdDpMsffMacroStack66cWidth65
  port :i_rng_pkt_reg_din => [:i_rng_pkt_reg, :din]
  port :l2clk => [:i_rng_pkt_reg, :clk]
  port :lsu_asi_clken => [:i_rng_pkt_reg, :en]
  port :se => [:i_rng_pkt_reg, :se]
  port :i_rng_pkt_reg_scanin => [:i_rng_pkt_reg, :scan_in]
  port :siclk => [:i_rng_pkt_reg, :siclk]
  port :soclk => [:i_rng_pkt_reg, :soclk]
  port :pce_ov => [:i_rng_pkt_reg, :pce_ov]
  port :stop => [:i_rng_pkt_reg, :stop]
  port [:i_rng_pkt_reg, :dout] => :i_rng_pkt_reg_dout
  port [:i_rng_pkt_reg, :scan_out] => :i_rng_pkt_reg_scanout

  instance :ifu_rngf_buf, LsuAsdDpBuffMacroDbuff16xRep1Stack66cWidth13
  port :ifu_rngf_buf_din => [:ifu_rngf_buf, :din]
  port [:ifu_rngf_buf, :dout] => :ifu_rngf_buf_dout

  instance :ring_buf, LsuAsdDpBuffMacroDbuff16xRep1Stack66cWidth65
  port :ring_buf_din => [:ring_buf, :din]
  port [:ring_buf, :dout] => :ring_buf_dout

  instance :rngf_buf, LsuAsdDpBuffMacroDbuff32xRep1StackNoneWidth65
  port :rngf_buf_din => [:rngf_buf, :din]
  port [:rngf_buf, :dout] => :rngf_buf_dout

  instance :rngl_buf, LsuAsdDpBuffMacroDbuff16xRep1StackNoneWidth65
  port :rngl_buf_din => [:rngl_buf, :din]
  port [:rngl_buf, :dout] => :rngl_buf_dout

  behavior do
    stop <= lit(0, width: 1)
    asd_p2a_vld <= pid_asi_pkt[127]
    asd_p2a_fast <= pid_asi_pkt[126]
    asd_ring_ctl <= cat(asd_rngf_b63, asd_ring_pkt[62..56])
    asd_ring_asi <= asd_ring_pkt[55..48]
    asd_ring_addr <= asd_ring_pkt[8..3]
    i_pid_pkt_d2_reg_scanin <= scan_in
    i_rng_pkt_reg_scanin <= i_pid_pkt_d2_reg_scanout
    scan_out <= i_rng_pkt_reg_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    i_pid_pkt_d2_reg_din <= pid_asi_pkt[63..0]
    asdl_data_2f <= i_pid_pkt_d2_reg_dout
    i_rng_pkt_mux_din0 <= cat(asc_ring_local, asc_ring_fast, lit(0, width: 1), pid_asi_pkt[125..64])
    i_rng_pkt_mux_din1 <= cat(asdl_data_2f[63], asdl_data_2f[63], asdl_data_2f[62..0])
    asdl_ring_pkt <= i_rng_pkt_mux_dout[62..0]
    asdl_rngf_b63 <= i_rng_pkt_mux_dout[63]
    asdl_rngl_b63 <= i_rng_pkt_mux_dout[64]
    i_rng_pkt_reg_din <= cat(asdl_rngl_b63, asdl_rngf_b63, asdl_ring_pkt)
    asd_ring_pkt <= i_rng_pkt_reg_dout[62..0]
    asd_rngf_b63 <= i_rng_pkt_reg_dout[63]
    asd_rngl_b63 <= i_rng_pkt_reg_dout[64]
    ifu_rngf_buf_din <= asd_ring_pkt[12..0]
    lsu_ifu_ctxt_data <= ifu_rngf_buf_dout
    ring_buf_din <= cat(asd_rngl_b63, asd_rngf_b63, asd_ring_pkt)
    lsu_ring_cdbus <= ring_buf_dout[62..0]
    lsu_rngf_cdbus_b63 <= ring_buf_dout[63]
    lsu_rngl_cdbus_b63 <= ring_buf_dout[64]
    rngf_buf_din <= cat(lsu_ring_ctl, lsu_rngf_cdbus_b63, lsu_ring_cdbus)
    lsu_rngf_cdbus <= rngf_buf_dout
    rngl_buf_din <= cat(lsu_ring_ctl, lsu_rngl_cdbus_b63, lsu_ring_cdbus)
    lsu_rngl_cdbus <= rngl_buf_dout
  end
end
