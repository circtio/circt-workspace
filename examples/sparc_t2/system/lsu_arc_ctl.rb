# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_arc_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_arc_ctl.v:35 (fixed configuration)
class LsuArcCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_arc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :ard_retl_ctl_1f
  input :ard_retl_vld_1f
  input :ard_retl_rd_1f
  input :ard_retl_tid_1f, width: 3
  input :ard_retl_ack_1f
  input :ard_retl_exc_1f, width: 2
  input :ard_retf_ctl_1f
  input :ard_retf_vld_1f
  input :ard_retf_rd_1f
  input :ard_retf_tid_1f, width: 3
  input :ard_retf_ack_1f
  input :ard_retf_exc_1f, width: 2
  input :lsu_asi_clken
  input :tlu_rngf_cdbus_error
  output :arc_retl_vld_2f
  output :arc_retf_vld_2f
  output :arc_sel_fast
  output :arc_pid_ctl_2f, width: 7
  output :lsu_priv_action_g
  output :lsu_tid_g, width: 3

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk_pm1
  wire :arcl_retl_vld_1
  wire :arcl_retl_exc_1, width: 2
  wire :rngl_stg2_reg_scanin
  wire :rngl_stg2_reg_scanout
  wire :arcl_retl_exc_2f, width: 2
  wire :arcl_retl_rd_2f
  wire :arcl_retl_tid_2f, width: 3
  wire :arcl_pidl_ctl_2, width: 7
  wire :clr_local
  wire :arcl_pidl_ctl_3f, width: 7
  wire :rngl_stg3_reg_scanin
  wire :rngl_stg3_reg_scanout
  wire :arcl_retf_vld_1
  wire :arcl_retf_exc_1, width: 2
  wire :rngf_stg2_reg_scanin
  wire :rngf_stg2_reg_scanout
  wire :arcl_retf_exc_2f, width: 2
  wire :arcl_retf_rd_2f
  wire :arcl_retf_tid_2f, width: 3
  wire :rngf_error_2f
  wire :arcl_pidf_ctl_2, width: 7
  wire :clr_fast
  wire :arcl_pidf_ctl_3f, width: 7
  wire :rngf_stg3_reg_scanin
  wire :rngf_stg3_reg_scanout
  wire :arc_sel_fast_2f
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :rngl_stg2_reg_din, width: 7
  wire :rngl_stg2_reg_dout, width: 7
  wire :rngl_stg3_reg_dout, width: 7
  wire :rngf_stg2_reg_din, width: 8
  wire :rngf_stg2_reg_dout, width: 8
  wire :rngf_stg3_reg_dout, width: 7

  instance :clkgen, LsuArcCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :lsu_asi_clken => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk_pm1

  instance :rngl_stg2_reg, LsuArcCtlMsffCtlMacroWidth7
  port :rngl_stg2_reg_din => [:rngl_stg2_reg, :din]
  port :l1clk_pm1 => [:rngl_stg2_reg, :l1clk]
  port :rngl_stg2_reg_scanin => [:rngl_stg2_reg, :scan_in]
  port :siclk => [:rngl_stg2_reg, :siclk]
  port :soclk => [:rngl_stg2_reg, :soclk]
  port [:rngl_stg2_reg, :dout] => :rngl_stg2_reg_dout
  port [:rngl_stg2_reg, :scan_out] => :rngl_stg2_reg_scanout

  instance :rngl_stg3_reg, LsuArcCtlMsffCtlMacroWidth7
  port :arcl_pidl_ctl_2 => [:rngl_stg3_reg, :din]
  port :l1clk_pm1 => [:rngl_stg3_reg, :l1clk]
  port :rngl_stg3_reg_scanin => [:rngl_stg3_reg, :scan_in]
  port :siclk => [:rngl_stg3_reg, :siclk]
  port :soclk => [:rngl_stg3_reg, :soclk]
  port [:rngl_stg3_reg, :dout] => :rngl_stg3_reg_dout
  port [:rngl_stg3_reg, :scan_out] => :rngl_stg3_reg_scanout

  instance :rngf_stg2_reg, LsuArcCtlMsffCtlMacroWidth8
  port :rngf_stg2_reg_din => [:rngf_stg2_reg, :din]
  port :l1clk_pm1 => [:rngf_stg2_reg, :l1clk]
  port :rngf_stg2_reg_scanin => [:rngf_stg2_reg, :scan_in]
  port :siclk => [:rngf_stg2_reg, :siclk]
  port :soclk => [:rngf_stg2_reg, :soclk]
  port [:rngf_stg2_reg, :dout] => :rngf_stg2_reg_dout
  port [:rngf_stg2_reg, :scan_out] => :rngf_stg2_reg_scanout

  instance :rngf_stg3_reg, LsuArcCtlMsffCtlMacroWidth7
  port :arcl_pidf_ctl_2 => [:rngf_stg3_reg, :din]
  port :l1clk_pm1 => [:rngf_stg3_reg, :l1clk]
  port :rngf_stg3_reg_scanin => [:rngf_stg3_reg, :scan_in]
  port :siclk => [:rngf_stg3_reg, :siclk]
  port :soclk => [:rngf_stg3_reg, :soclk]
  port [:rngf_stg3_reg, :dout] => :rngf_stg3_reg_dout
  port [:rngf_stg3_reg, :scan_out] => :rngf_stg3_reg_scanout

  instance :spares, LsuArcCtlSpareCtlMacro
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
    arcl_retl_vld_1 <= (ard_retl_ctl_1f & ard_retl_vld_1f)
    arcl_retl_exc_1 <= cat((ard_retl_ack_1f & ard_retl_exc_1f[1]), (ard_retl_ack_1f & ard_retl_exc_1f[0]))
    _arcl_pidl_ctl_2_1 = (arc_retl_vld_2f.replicate(7) & cat(arc_retl_vld_2f, arcl_retl_exc_2f, arcl_retl_rd_2f, arcl_retl_tid_2f))
    arcl_pidl_ctl_2 <= (_arcl_pidl_ctl_2_1 | (((~arc_retl_vld_2f) & (~clr_local)).replicate(7) & arcl_pidl_ctl_3f))
    arcl_retf_vld_1 <= (ard_retf_ctl_1f & ard_retf_vld_1f)
    arcl_retf_exc_1 <= cat((ard_retf_ack_1f & ard_retf_exc_1f[1]), (ard_retf_ack_1f & ard_retf_exc_1f[0]))
    _arcl_pidf_ctl_2_2 = cat(
      arc_retf_vld_2f, arcl_retf_exc_2f[1], (arcl_retf_exc_2f[0] | rngf_error_2f), arcl_retf_rd_2f,
      arcl_retf_tid_2f
    )
    arcl_pidf_ctl_2 <= ((arc_retf_vld_2f.replicate(7) & _arcl_pidf_ctl_2_2) | (((~arc_retf_vld_2f) & (~clr_fast)).replicate(7) & arcl_pidf_ctl_3f))
    arc_sel_fast_2f <= arcl_pidf_ctl_2[6]
    arc_pid_ctl_2f <= mux(arc_sel_fast_2f, arcl_pidf_ctl_2, arcl_pidl_ctl_2)
    arc_sel_fast <= arcl_pidf_ctl_3f[6]
    clr_fast <= arc_sel_fast
    clr_local <= ((~arc_sel_fast) & arcl_pidl_ctl_3f[6])
    lsu_priv_action_g <= ((arc_pid_ctl_2f[6] & arc_pid_ctl_2f[5]) & (~arc_pid_ctl_2f[4]))
    lsu_tid_g <= arc_pid_ctl_2f[2..0]
    rngl_stg2_reg_scanin <= scan_in
    rngl_stg3_reg_scanin <= rngl_stg2_reg_scanout
    rngf_stg2_reg_scanin <= rngl_stg3_reg_scanout
    rngf_stg3_reg_scanin <= rngf_stg2_reg_scanout
    spares_scanin <= rngf_stg3_reg_scanout
    scan_out <= spares_scanout
    rngl_stg2_reg_din <= cat(arcl_retl_vld_1, arcl_retl_exc_1, ard_retl_rd_1f, ard_retl_tid_1f)
    arcl_retl_tid_2f <= rngl_stg2_reg_dout[2..0]
    arcl_retl_rd_2f <= rngl_stg2_reg_dout[3]
    arcl_retl_exc_2f <= rngl_stg2_reg_dout[5..4]
    arc_retl_vld_2f <= rngl_stg2_reg_dout[6]
    arcl_pidl_ctl_3f <= rngl_stg3_reg_dout
    rngf_stg2_reg_din <= cat(arcl_retf_vld_1, arcl_retf_exc_1, ard_retf_rd_1f, ard_retf_tid_1f, tlu_rngf_cdbus_error)
    rngf_error_2f <= rngf_stg2_reg_dout[0]
    arcl_retf_tid_2f <= rngf_stg2_reg_dout[3..1]
    arcl_retf_rd_2f <= rngf_stg2_reg_dout[4]
    arcl_retf_exc_2f <= rngf_stg2_reg_dout[6..5]
    arc_retf_vld_2f <= rngf_stg2_reg_dout[7]
    arcl_pidf_ctl_3f <= rngf_stg3_reg_dout
  end
end
