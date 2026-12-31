# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ccx_srq_ctl.v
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

# design/sys/iop/ccx/rtl/ccx_srq_ctl.v:391 (fixed configuration)
class CcxSrqCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ccx_srq_ctl"
  end

  output :qfull_a
  output :qfullbar_a
  output :qsel0_a
  output :qsel1_a
  output :shift_a
  output :q0_holdbar_a
  output :atom_x
  input :req_a
  input :atom_a
  input :grant_a
  input :l1clk
  input :scan_in
  input :ccx_aclk
  input :ccx_bclk
  output :scan_out

  wire :siclk
  wire :soclk
  wire :dff_grant_x_scanin
  wire :dff_grant_x_scanout
  wire :grant_x
  wire :atom_rq_a
  wire :atom_rq_x
  wire :dff_atom_rq_x_scanin
  wire :dff_atom_rq_x_scanout
  wire :dff_qfull_a_scanin
  wire :dff_qfull_a_scanout
  wire :qfull
  wire :req_new
  wire :v0_in
  wire :v0
  wire :v1
  wire :v1_in
  wire :qfullbar
  wire :dff_v0_scanin
  wire :dff_v0_scanout
  wire :dff_v1_scanin
  wire :dff_v1_scanout
  wire :dff_qfullbar_a_scanin
  wire :dff_qfullbar_a_scanout
  wire :av0_in
  wire :av0
  wire :av1
  wire :av1_in
  wire :aqsel0_a
  wire :aqsel1_a
  wire :ashift_a
  wire :dff_av0_scanin
  wire :dff_av0_scanout
  wire :dff_av1_scanin
  wire :dff_av1_scanout
  wire :atom1_in
  wire :atom1
  wire :dff_atom1_scanin
  wire :dff_atom1_scanout
  wire :atom0_in
  wire :atom0
  wire :dff_atom0_scanin
  wire :dff_atom0_scanout

  instance :dff_grant_x, MsffCtlMacro
  port :grant_a => [:dff_grant_x, :din]
  port :l1clk => [:dff_grant_x, :l1clk]
  port :dff_grant_x_scanin => [:dff_grant_x, :scan_in]
  port :siclk => [:dff_grant_x, :siclk]
  port :soclk => [:dff_grant_x, :soclk]
  port [:dff_grant_x, :dout] => :grant_x
  port [:dff_grant_x, :scan_out] => :dff_grant_x_scanout

  instance :dff_atom_rq_x, MsffCtlMacro
  port :atom_rq_a => [:dff_atom_rq_x, :din]
  port :l1clk => [:dff_atom_rq_x, :l1clk]
  port :dff_atom_rq_x_scanin => [:dff_atom_rq_x, :scan_in]
  port :siclk => [:dff_atom_rq_x, :siclk]
  port :soclk => [:dff_atom_rq_x, :soclk]
  port [:dff_atom_rq_x, :dout] => :atom_rq_x
  port [:dff_atom_rq_x, :scan_out] => :dff_atom_rq_x_scanout

  instance :dff_qfull_a, MsffCtlMacro
  port :qfull => [:dff_qfull_a, :din]
  port :l1clk => [:dff_qfull_a, :l1clk]
  port :dff_qfull_a_scanin => [:dff_qfull_a, :scan_in]
  port :siclk => [:dff_qfull_a, :siclk]
  port :soclk => [:dff_qfull_a, :soclk]
  port [:dff_qfull_a, :dout] => :qfull_a
  port [:dff_qfull_a, :scan_out] => :dff_qfull_a_scanout

  instance :dff_v0, MsffCtlMacro
  port :v0_in => [:dff_v0, :din]
  port :l1clk => [:dff_v0, :l1clk]
  port :dff_v0_scanin => [:dff_v0, :scan_in]
  port :siclk => [:dff_v0, :siclk]
  port :soclk => [:dff_v0, :soclk]
  port [:dff_v0, :dout] => :v0
  port [:dff_v0, :scan_out] => :dff_v0_scanout

  instance :dff_v1, MsffCtlMacro
  port :v1_in => [:dff_v1, :din]
  port :l1clk => [:dff_v1, :l1clk]
  port :dff_v1_scanin => [:dff_v1, :scan_in]
  port :siclk => [:dff_v1, :siclk]
  port :soclk => [:dff_v1, :soclk]
  port [:dff_v1, :dout] => :v1
  port [:dff_v1, :scan_out] => :dff_v1_scanout

  instance :dff_qfullbar_a, MsffCtlMacro
  port :qfullbar => [:dff_qfullbar_a, :din]
  port :l1clk => [:dff_qfullbar_a, :l1clk]
  port :dff_qfullbar_a_scanin => [:dff_qfullbar_a, :scan_in]
  port :siclk => [:dff_qfullbar_a, :siclk]
  port :soclk => [:dff_qfullbar_a, :soclk]
  port [:dff_qfullbar_a, :dout] => :qfullbar_a
  port [:dff_qfullbar_a, :scan_out] => :dff_qfullbar_a_scanout

  instance :dff_av0, MsffCtlMacro
  port :av0_in => [:dff_av0, :din]
  port :l1clk => [:dff_av0, :l1clk]
  port :dff_av0_scanin => [:dff_av0, :scan_in]
  port :siclk => [:dff_av0, :siclk]
  port :soclk => [:dff_av0, :soclk]
  port [:dff_av0, :dout] => :av0
  port [:dff_av0, :scan_out] => :dff_av0_scanout

  instance :dff_av1, MsffCtlMacro
  port :av1_in => [:dff_av1, :din]
  port :l1clk => [:dff_av1, :l1clk]
  port :dff_av1_scanin => [:dff_av1, :scan_in]
  port :siclk => [:dff_av1, :siclk]
  port :soclk => [:dff_av1, :soclk]
  port [:dff_av1, :dout] => :av1
  port [:dff_av1, :scan_out] => :dff_av1_scanout

  instance :dff_atom1, MsffCtlMacro
  port :atom1_in => [:dff_atom1, :din]
  port :l1clk => [:dff_atom1, :l1clk]
  port :dff_atom1_scanin => [:dff_atom1, :scan_in]
  port :siclk => [:dff_atom1, :siclk]
  port :soclk => [:dff_atom1, :soclk]
  port [:dff_atom1, :dout] => :atom1
  port [:dff_atom1, :scan_out] => :dff_atom1_scanout

  instance :dff_atom0, MsffCtlMacro
  port :atom0_in => [:dff_atom0, :din]
  port :l1clk => [:dff_atom0, :l1clk]
  port :dff_atom0_scanin => [:dff_atom0, :scan_in]
  port :siclk => [:dff_atom0, :siclk]
  port :soclk => [:dff_atom0, :soclk]
  port [:dff_atom0, :dout] => :atom0
  port [:dff_atom0, :scan_out] => :dff_atom0_scanout

  behavior do
    siclk <= ccx_aclk
    soclk <= ccx_bclk
    atom_rq_a <= (((atom_a & req_a) & (~qfull_a)) | (atom_rq_x & qfull_a))
    req_new <= ((atom_rq_x | req_a) & (~qfull_a))
    v0_in <= (((((~v0) & req_new) | ((v0 & req_new) & grant_x)) | (v1 & grant_x)) | (v0 & (~grant_x)))
    v1_in <= (((v0 & req_new) & (~grant_x)) | (v1 & (~grant_x)))
    qsel0_a <= (req_new & ((~v0) | grant_x))
    shift_a <= (v1 & grant_x)
    q0_holdbar_a <= (~((~qsel0_a) & (~shift_a)))
    qsel1_a <= ((v0 & req_new) & (~grant_x))
    qfull <= v1_in
    qfullbar <= (~v1_in)
    _av0_in_1 = (((((~av0) & req_new) & (~grant_a)) | (((av0 & (~av1)) & req_new) & grant_a)) | (av1 & grant_a))
    av0_in <= (_av0_in_1 | (av0 & (~grant_a)))
    av1_in <= (((av0 & req_new) & (~grant_a)) | (av1 & (~grant_a)))
    aqsel0_a <= ((req_new & (~av0)) | (((req_new & av0) & (~av1)) & grant_a))
    aqsel1_a <= ((req_new & av0) & (~grant_a))
    ashift_a <= (av1 & grant_a)
    atom1_in <= ((aqsel1_a & atom_a) | ((~aqsel1_a) & atom1))
    atom0_in <= (((aqsel0_a & atom_a) | (ashift_a & atom1)) | (((~aqsel0_a) & (~ashift_a)) & atom0))
    atom_x <= atom0
    dff_grant_x_scanin <= scan_in
    dff_atom_rq_x_scanin <= dff_grant_x_scanout
    dff_qfull_a_scanin <= dff_atom_rq_x_scanout
    dff_v0_scanin <= dff_qfull_a_scanout
    dff_v1_scanin <= dff_v0_scanout
    dff_qfullbar_a_scanin <= dff_v1_scanout
    dff_av0_scanin <= dff_qfullbar_a_scanout
    dff_av1_scanin <= dff_av0_scanout
    dff_atom1_scanin <= dff_av1_scanout
    dff_atom0_scanin <= dff_atom1_scanout
    scan_out <= dff_atom0_scanout
  end
end
