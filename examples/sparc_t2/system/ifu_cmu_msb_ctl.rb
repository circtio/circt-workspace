# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_cmu_msb_ctl.v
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

# design/sys/iop/spc/ifu/rtl/ifu_cmu_msb_ctl.v:35 (fixed configuration)
class IfuCmuMsbCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_cmu_msb_ctl"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :lsu_ifu_cmu_pmen
  input :l15_spc_cpkt, width: 3
  input :ftu_fetch_f, width: 8
  input :ftu_cmiss, width: 8
  input :ftu_inv_req, width: 8
  input :ftu_redirect, width: 8
  input :cmu_req_st, width: 8
  input :cmu_canleave_st, width: 8
  input :lsc_l15_valid, width: 8
  input :cmu_data_ready, width: 8
  input :lsc_fill_rtn2
  input :mdp_mbhit_q, width: 8
  output :mct_early_req
  output :mct_real_wom, width: 8
  output :mct_upd_addr, width: 8
  output :cmu_has_dup_miss, width: 8
  output :mct_rst_dupmiss, width: 8
  output :mct_fill_complete, width: 8
  output :mct_ignore_cmiss
  output :mct_clken, width: 8
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk
  wire :pmen_lat_scanin
  wire :pmen_lat_scanout
  wire :ftu_fetch_c, width: 8
  wire :ifu_pmen
  wire :cmu_has_dup_miss_din, width: 8
  wire :mct_e0_wom, width: 8
  wire :mct_e1_wom, width: 8
  wire :mct_e2_wom, width: 8
  wire :mct_e3_wom, width: 8
  wire :mct_e4_wom, width: 8
  wire :mct_e5_wom, width: 8
  wire :mct_e6_wom, width: 8
  wire :mct_e7_wom, width: 8
  wire :dup_miss_lat_scanin
  wire :dup_miss_lat_scanout
  wire :mct_real_miss, width: 8
  wire :cmu_mbhit_c
  wire :redirect_reg_scanin
  wire :redirect_reg_scanout
  wire :ftu_redirect_lat, width: 8
  wire :csm_rmwbit_reset, width: 8
  wire :set_e0wom_bit0
  wire :mdp_e0_wom, width: 8
  wire :reset_e0wom_bit0
  wire :next_e0wom_bit0
  wire :set_e1wom_bit0
  wire :mdp_e1_wom, width: 8
  wire :reset_e1wom_bit0
  wire :next_e1wom_bit0
  wire :set_e2wom_bit0
  wire :mdp_e2_wom, width: 8
  wire :reset_e2wom_bit0
  wire :next_e2wom_bit0
  wire :set_e3wom_bit0
  wire :mdp_e3_wom, width: 8
  wire :reset_e3wom_bit0
  wire :next_e3wom_bit0
  wire :set_e4wom_bit0
  wire :mdp_e4_wom, width: 8
  wire :reset_e4wom_bit0
  wire :next_e4wom_bit0
  wire :set_e5wom_bit0
  wire :mdp_e5_wom, width: 8
  wire :reset_e5wom_bit0
  wire :next_e5wom_bit0
  wire :set_e6wom_bit0
  wire :mdp_e6_wom, width: 8
  wire :reset_e6wom_bit0
  wire :next_e6wom_bit0
  wire :set_e7wom_bit0
  wire :mdp_e7_wom, width: 8
  wire :reset_e7wom_bit0
  wire :next_e7wom_bit0
  wire :set_e0wom_bit1
  wire :reset_e0wom_bit1
  wire :next_e0wom_bit1
  wire :set_e1wom_bit1
  wire :reset_e1wom_bit1
  wire :next_e1wom_bit1
  wire :set_e2wom_bit1
  wire :reset_e2wom_bit1
  wire :next_e2wom_bit1
  wire :set_e3wom_bit1
  wire :reset_e3wom_bit1
  wire :next_e3wom_bit1
  wire :set_e4wom_bit1
  wire :reset_e4wom_bit1
  wire :next_e4wom_bit1
  wire :set_e5wom_bit1
  wire :reset_e5wom_bit1
  wire :next_e5wom_bit1
  wire :set_e6wom_bit1
  wire :reset_e6wom_bit1
  wire :next_e6wom_bit1
  wire :set_e7wom_bit1
  wire :reset_e7wom_bit1
  wire :next_e7wom_bit1
  wire :set_e0wom_bit2
  wire :reset_e0wom_bit2
  wire :next_e0wom_bit2
  wire :set_e1wom_bit2
  wire :reset_e1wom_bit2
  wire :next_e1wom_bit2
  wire :set_e2wom_bit2
  wire :reset_e2wom_bit2
  wire :next_e2wom_bit2
  wire :set_e3wom_bit2
  wire :reset_e3wom_bit2
  wire :next_e3wom_bit2
  wire :set_e4wom_bit2
  wire :reset_e4wom_bit2
  wire :next_e4wom_bit2
  wire :set_e5wom_bit2
  wire :reset_e5wom_bit2
  wire :next_e5wom_bit2
  wire :set_e6wom_bit2
  wire :reset_e6wom_bit2
  wire :next_e6wom_bit2
  wire :set_e7wom_bit2
  wire :reset_e7wom_bit2
  wire :next_e7wom_bit2
  wire :set_e0wom_bit3
  wire :reset_e0wom_bit3
  wire :next_e0wom_bit3
  wire :set_e1wom_bit3
  wire :reset_e1wom_bit3
  wire :next_e1wom_bit3
  wire :set_e2wom_bit3
  wire :reset_e2wom_bit3
  wire :next_e2wom_bit3
  wire :set_e3wom_bit3
  wire :reset_e3wom_bit3
  wire :next_e3wom_bit3
  wire :set_e4wom_bit3
  wire :reset_e4wom_bit3
  wire :next_e4wom_bit3
  wire :set_e5wom_bit3
  wire :reset_e5wom_bit3
  wire :next_e5wom_bit3
  wire :set_e6wom_bit3
  wire :reset_e6wom_bit3
  wire :next_e6wom_bit3
  wire :set_e7wom_bit3
  wire :reset_e7wom_bit3
  wire :next_e7wom_bit3
  wire :set_e0wom_bit4
  wire :reset_e0wom_bit4
  wire :next_e0wom_bit4
  wire :set_e1wom_bit4
  wire :reset_e1wom_bit4
  wire :next_e1wom_bit4
  wire :set_e2wom_bit4
  wire :reset_e2wom_bit4
  wire :next_e2wom_bit4
  wire :set_e3wom_bit4
  wire :reset_e3wom_bit4
  wire :next_e3wom_bit4
  wire :set_e4wom_bit4
  wire :reset_e4wom_bit4
  wire :next_e4wom_bit4
  wire :set_e5wom_bit4
  wire :reset_e5wom_bit4
  wire :next_e5wom_bit4
  wire :set_e6wom_bit4
  wire :reset_e6wom_bit4
  wire :next_e6wom_bit4
  wire :set_e7wom_bit4
  wire :reset_e7wom_bit4
  wire :next_e7wom_bit4
  wire :set_e0wom_bit5
  wire :reset_e0wom_bit5
  wire :next_e0wom_bit5
  wire :set_e1wom_bit5
  wire :reset_e1wom_bit5
  wire :next_e1wom_bit5
  wire :set_e2wom_bit5
  wire :reset_e2wom_bit5
  wire :next_e2wom_bit5
  wire :set_e3wom_bit5
  wire :reset_e3wom_bit5
  wire :next_e3wom_bit5
  wire :set_e4wom_bit5
  wire :reset_e4wom_bit5
  wire :next_e4wom_bit5
  wire :set_e5wom_bit5
  wire :reset_e5wom_bit5
  wire :next_e5wom_bit5
  wire :set_e6wom_bit5
  wire :reset_e6wom_bit5
  wire :next_e6wom_bit5
  wire :set_e7wom_bit5
  wire :reset_e7wom_bit5
  wire :next_e7wom_bit5
  wire :set_e0wom_bit6
  wire :reset_e0wom_bit6
  wire :next_e0wom_bit6
  wire :set_e1wom_bit6
  wire :reset_e1wom_bit6
  wire :next_e1wom_bit6
  wire :set_e2wom_bit6
  wire :reset_e2wom_bit6
  wire :next_e2wom_bit6
  wire :set_e3wom_bit6
  wire :reset_e3wom_bit6
  wire :next_e3wom_bit6
  wire :set_e4wom_bit6
  wire :reset_e4wom_bit6
  wire :next_e4wom_bit6
  wire :set_e5wom_bit6
  wire :reset_e5wom_bit6
  wire :next_e5wom_bit6
  wire :set_e6wom_bit6
  wire :reset_e6wom_bit6
  wire :next_e6wom_bit6
  wire :set_e7wom_bit6
  wire :reset_e7wom_bit6
  wire :next_e7wom_bit6
  wire :set_e0wom_bit7
  wire :reset_e0wom_bit7
  wire :next_e0wom_bit7
  wire :set_e1wom_bit7
  wire :reset_e1wom_bit7
  wire :next_e1wom_bit7
  wire :set_e2wom_bit7
  wire :reset_e2wom_bit7
  wire :next_e2wom_bit7
  wire :set_e3wom_bit7
  wire :reset_e3wom_bit7
  wire :next_e3wom_bit7
  wire :set_e4wom_bit7
  wire :reset_e4wom_bit7
  wire :next_e4wom_bit7
  wire :set_e5wom_bit7
  wire :reset_e5wom_bit7
  wire :next_e5wom_bit7
  wire :set_e6wom_bit7
  wire :reset_e6wom_bit7
  wire :next_e6wom_bit7
  wire :set_e7wom_bit7
  wire :reset_e7wom_bit7
  wire :next_e7wom_bit7
  wire :e0_wom_reg_f_scanin
  wire :e0_wom_reg_f_scanout
  wire :e1_wom_reg_f_scanin
  wire :e1_wom_reg_f_scanout
  wire :e2_wom_reg_f_scanin
  wire :e2_wom_reg_f_scanout
  wire :e3_wom_reg_f_scanin
  wire :e3_wom_reg_f_scanout
  wire :e4_wom_reg_f_scanin
  wire :e4_wom_reg_f_scanout
  wire :e5_wom_reg_f_scanin
  wire :e5_wom_reg_f_scanout
  wire :e6_wom_reg_f_scanin
  wire :e6_wom_reg_f_scanout
  wire :e7_wom_reg_f_scanin
  wire :e7_wom_reg_f_scanout
  wire :cmu_fill_wom, width: 8
  wire :data_ready_bf, width: 8
  wire :data_ready_reg_f_scanin
  wire :data_ready_reg_f_scanout
  wire :data_ready_f, width: 8
  wire :data_ready_reg_c_scanin
  wire :data_ready_reg_c_scanout
  wire :data_ready_c, width: 8
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :clkgen_l1en
  wire :pmen_lat_din, width: 9
  wire :pmen_lat_dout, width: 9
  wire :dup_miss_lat_dout, width: 8
  wire :redirect_reg_dout, width: 8
  wire :e0_wom_reg_f_dout, width: 8
  wire :e1_wom_reg_f_dout, width: 8
  wire :e2_wom_reg_f_dout, width: 8
  wire :e3_wom_reg_f_dout, width: 8
  wire :e4_wom_reg_f_dout, width: 8
  wire :e5_wom_reg_f_dout, width: 8
  wire :e6_wom_reg_f_dout, width: 8
  wire :e7_wom_reg_f_dout, width: 8
  wire :data_ready_reg_f_dout, width: 8
  wire :data_ready_reg_c_dout, width: 8
  wire :cmu_has_dup_miss_din_0_0
  wire :cmu_has_dup_miss_din_1_1
  wire :cmu_has_dup_miss_din_2_2
  wire :cmu_has_dup_miss_din_3_3
  wire :cmu_has_dup_miss_din_4_4
  wire :cmu_has_dup_miss_din_5_5
  wire :cmu_has_dup_miss_din_6_6
  wire :cmu_has_dup_miss_din_7_7

  instance :clkgen, IfuCmuMsbCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clkgen_l1en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :pmen_lat, IfuCmuMsbCtlMsffCtlMacroWidth9
  port :pmen_lat_din => [:pmen_lat, :din]
  port :l1clk => [:pmen_lat, :l1clk]
  port :pmen_lat_scanin => [:pmen_lat, :scan_in]
  port :siclk => [:pmen_lat, :siclk]
  port :soclk => [:pmen_lat, :soclk]
  port [:pmen_lat, :dout] => :pmen_lat_dout
  port [:pmen_lat, :scan_out] => :pmen_lat_scanout

  instance :dup_miss_lat, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :cmu_has_dup_miss_din => [:dup_miss_lat, :din]
  port :l1clk => [:dup_miss_lat, :l1clk]
  port :dup_miss_lat_scanin => [:dup_miss_lat, :scan_in]
  port :siclk => [:dup_miss_lat, :siclk]
  port :soclk => [:dup_miss_lat, :soclk]
  port [:dup_miss_lat, :dout] => :dup_miss_lat_dout
  port [:dup_miss_lat, :scan_out] => :dup_miss_lat_scanout

  instance :redirect_reg, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :ftu_redirect => [:redirect_reg, :din]
  port :l1clk => [:redirect_reg, :l1clk]
  port :redirect_reg_scanin => [:redirect_reg, :scan_in]
  port :siclk => [:redirect_reg, :siclk]
  port :soclk => [:redirect_reg, :soclk]
  port [:redirect_reg, :dout] => :redirect_reg_dout
  port [:redirect_reg, :scan_out] => :redirect_reg_scanout

  instance :e0_wom_reg_f, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :mct_e0_wom => [:e0_wom_reg_f, :din]
  port :l1clk => [:e0_wom_reg_f, :l1clk]
  port :e0_wom_reg_f_scanin => [:e0_wom_reg_f, :scan_in]
  port :siclk => [:e0_wom_reg_f, :siclk]
  port :soclk => [:e0_wom_reg_f, :soclk]
  port [:e0_wom_reg_f, :dout] => :e0_wom_reg_f_dout
  port [:e0_wom_reg_f, :scan_out] => :e0_wom_reg_f_scanout

  instance :e1_wom_reg_f, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :mct_e1_wom => [:e1_wom_reg_f, :din]
  port :l1clk => [:e1_wom_reg_f, :l1clk]
  port :e1_wom_reg_f_scanin => [:e1_wom_reg_f, :scan_in]
  port :siclk => [:e1_wom_reg_f, :siclk]
  port :soclk => [:e1_wom_reg_f, :soclk]
  port [:e1_wom_reg_f, :dout] => :e1_wom_reg_f_dout
  port [:e1_wom_reg_f, :scan_out] => :e1_wom_reg_f_scanout

  instance :e2_wom_reg_f, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :mct_e2_wom => [:e2_wom_reg_f, :din]
  port :l1clk => [:e2_wom_reg_f, :l1clk]
  port :e2_wom_reg_f_scanin => [:e2_wom_reg_f, :scan_in]
  port :siclk => [:e2_wom_reg_f, :siclk]
  port :soclk => [:e2_wom_reg_f, :soclk]
  port [:e2_wom_reg_f, :dout] => :e2_wom_reg_f_dout
  port [:e2_wom_reg_f, :scan_out] => :e2_wom_reg_f_scanout

  instance :e3_wom_reg_f, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :mct_e3_wom => [:e3_wom_reg_f, :din]
  port :l1clk => [:e3_wom_reg_f, :l1clk]
  port :e3_wom_reg_f_scanin => [:e3_wom_reg_f, :scan_in]
  port :siclk => [:e3_wom_reg_f, :siclk]
  port :soclk => [:e3_wom_reg_f, :soclk]
  port [:e3_wom_reg_f, :dout] => :e3_wom_reg_f_dout
  port [:e3_wom_reg_f, :scan_out] => :e3_wom_reg_f_scanout

  instance :e4_wom_reg_f, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :mct_e4_wom => [:e4_wom_reg_f, :din]
  port :l1clk => [:e4_wom_reg_f, :l1clk]
  port :e4_wom_reg_f_scanin => [:e4_wom_reg_f, :scan_in]
  port :siclk => [:e4_wom_reg_f, :siclk]
  port :soclk => [:e4_wom_reg_f, :soclk]
  port [:e4_wom_reg_f, :dout] => :e4_wom_reg_f_dout
  port [:e4_wom_reg_f, :scan_out] => :e4_wom_reg_f_scanout

  instance :e5_wom_reg_f, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :mct_e5_wom => [:e5_wom_reg_f, :din]
  port :l1clk => [:e5_wom_reg_f, :l1clk]
  port :e5_wom_reg_f_scanin => [:e5_wom_reg_f, :scan_in]
  port :siclk => [:e5_wom_reg_f, :siclk]
  port :soclk => [:e5_wom_reg_f, :soclk]
  port [:e5_wom_reg_f, :dout] => :e5_wom_reg_f_dout
  port [:e5_wom_reg_f, :scan_out] => :e5_wom_reg_f_scanout

  instance :e6_wom_reg_f, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :mct_e6_wom => [:e6_wom_reg_f, :din]
  port :l1clk => [:e6_wom_reg_f, :l1clk]
  port :e6_wom_reg_f_scanin => [:e6_wom_reg_f, :scan_in]
  port :siclk => [:e6_wom_reg_f, :siclk]
  port :soclk => [:e6_wom_reg_f, :soclk]
  port [:e6_wom_reg_f, :dout] => :e6_wom_reg_f_dout
  port [:e6_wom_reg_f, :scan_out] => :e6_wom_reg_f_scanout

  instance :e7_wom_reg_f, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :mct_e7_wom => [:e7_wom_reg_f, :din]
  port :l1clk => [:e7_wom_reg_f, :l1clk]
  port :e7_wom_reg_f_scanin => [:e7_wom_reg_f, :scan_in]
  port :siclk => [:e7_wom_reg_f, :siclk]
  port :soclk => [:e7_wom_reg_f, :soclk]
  port [:e7_wom_reg_f, :dout] => :e7_wom_reg_f_dout
  port [:e7_wom_reg_f, :scan_out] => :e7_wom_reg_f_scanout

  instance :data_ready_reg_f, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :data_ready_bf => [:data_ready_reg_f, :din]
  port :l1clk => [:data_ready_reg_f, :l1clk]
  port :data_ready_reg_f_scanin => [:data_ready_reg_f, :scan_in]
  port :siclk => [:data_ready_reg_f, :siclk]
  port :soclk => [:data_ready_reg_f, :soclk]
  port [:data_ready_reg_f, :dout] => :data_ready_reg_f_dout
  port [:data_ready_reg_f, :scan_out] => :data_ready_reg_f_scanout

  instance :data_ready_reg_c, IfuCmuMsbCtlMsffCtlMacroWidth8
  port :data_ready_f => [:data_ready_reg_c, :din]
  port :l1clk => [:data_ready_reg_c, :l1clk]
  port :data_ready_reg_c_scanin => [:data_ready_reg_c, :scan_in]
  port :siclk => [:data_ready_reg_c, :siclk]
  port :soclk => [:data_ready_reg_c, :soclk]
  port [:data_ready_reg_c, :dout] => :data_ready_reg_c_dout
  port [:data_ready_reg_c, :scan_out] => :data_ready_reg_c_scanout

  instance :spares, IfuCmuMsbCtlSpareCtlMacroNum2
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    mct_clken <= (ftu_fetch_c | (~ifu_pmen.replicate(8)))
    mct_upd_addr <= (ftu_cmiss | ftu_inv_req)
    mct_real_miss <= (ftu_cmiss & (~cmu_mbhit_c).replicate(8))
    _cmu_mbhit_c_1 = (((((mdp_mbhit_q[0] | mdp_mbhit_q[1]) | mdp_mbhit_q[2]) | mdp_mbhit_q[3]) | mdp_mbhit_q[4]) | mdp_mbhit_q[5])
    cmu_mbhit_c <= ((_cmu_mbhit_c_1 | mdp_mbhit_q[6]) | mdp_mbhit_q[7])
    mct_early_req <= (reduce_or(ftu_cmiss) & (~cmu_mbhit_c))
    _csm_rmwbit_reset_2 = (((((cmu_req_st & ftu_redirect_lat) & (~lsc_l15_valid)) & (~cmu_has_dup_miss)) & (~mdp_mbhit_q)) | (((cmu_canleave_st & (~lsc_l15_valid)) & (~cmu_has_dup_miss)) & (~mdp_mbhit_q)))
    csm_rmwbit_reset <= (_csm_rmwbit_reset_2 | mct_fill_complete)
    set_e0wom_bit0 <= (mdp_e0_wom[0] | mct_real_miss[0])
    reset_e0wom_bit0 <= csm_rmwbit_reset[0]
    next_e0wom_bit0 <= (set_e0wom_bit0 & (~reset_e0wom_bit0))
    set_e1wom_bit0 <= (mdp_e1_wom[0] | (ftu_cmiss[0] & mdp_mbhit_q[1]))
    reset_e1wom_bit0 <= (ftu_redirect[0] | mct_fill_complete[1])
    next_e1wom_bit0 <= (set_e1wom_bit0 & (~reset_e1wom_bit0))
    set_e2wom_bit0 <= (mdp_e2_wom[0] | (ftu_cmiss[0] & mdp_mbhit_q[2]))
    reset_e2wom_bit0 <= (ftu_redirect[0] | mct_fill_complete[2])
    next_e2wom_bit0 <= (set_e2wom_bit0 & (~reset_e2wom_bit0))
    set_e3wom_bit0 <= (mdp_e3_wom[0] | (ftu_cmiss[0] & mdp_mbhit_q[3]))
    reset_e3wom_bit0 <= (ftu_redirect[0] | mct_fill_complete[3])
    next_e3wom_bit0 <= (set_e3wom_bit0 & (~reset_e3wom_bit0))
    set_e4wom_bit0 <= (mdp_e4_wom[0] | (ftu_cmiss[0] & mdp_mbhit_q[4]))
    reset_e4wom_bit0 <= (ftu_redirect[0] | mct_fill_complete[4])
    next_e4wom_bit0 <= (set_e4wom_bit0 & (~reset_e4wom_bit0))
    set_e5wom_bit0 <= (mdp_e5_wom[0] | (ftu_cmiss[0] & mdp_mbhit_q[5]))
    reset_e5wom_bit0 <= (ftu_redirect[0] | mct_fill_complete[5])
    next_e5wom_bit0 <= (set_e5wom_bit0 & (~reset_e5wom_bit0))
    set_e6wom_bit0 <= (mdp_e6_wom[0] | (ftu_cmiss[0] & mdp_mbhit_q[6]))
    reset_e6wom_bit0 <= (ftu_redirect[0] | mct_fill_complete[6])
    next_e6wom_bit0 <= (set_e6wom_bit0 & (~reset_e6wom_bit0))
    set_e7wom_bit0 <= (mdp_e7_wom[0] | (ftu_cmiss[0] & mdp_mbhit_q[7]))
    reset_e7wom_bit0 <= (ftu_redirect[0] | mct_fill_complete[7])
    next_e7wom_bit0 <= (set_e7wom_bit0 & (~reset_e7wom_bit0))
    set_e0wom_bit1 <= (mdp_e0_wom[1] | (ftu_cmiss[1] & mdp_mbhit_q[0]))
    reset_e0wom_bit1 <= (ftu_redirect[1] | mct_fill_complete[0])
    next_e0wom_bit1 <= (set_e0wom_bit1 & (~reset_e0wom_bit1))
    set_e1wom_bit1 <= (mdp_e1_wom[1] | mct_real_miss[1])
    reset_e1wom_bit1 <= csm_rmwbit_reset[1]
    next_e1wom_bit1 <= (set_e1wom_bit1 & (~reset_e1wom_bit1))
    set_e2wom_bit1 <= (mdp_e2_wom[1] | (ftu_cmiss[1] & mdp_mbhit_q[2]))
    reset_e2wom_bit1 <= (ftu_redirect[1] | mct_fill_complete[2])
    next_e2wom_bit1 <= (set_e2wom_bit1 & (~reset_e2wom_bit1))
    set_e3wom_bit1 <= (mdp_e3_wom[1] | (ftu_cmiss[1] & mdp_mbhit_q[3]))
    reset_e3wom_bit1 <= (ftu_redirect[1] | mct_fill_complete[3])
    next_e3wom_bit1 <= (set_e3wom_bit1 & (~reset_e3wom_bit1))
    set_e4wom_bit1 <= (mdp_e4_wom[1] | (ftu_cmiss[1] & mdp_mbhit_q[4]))
    reset_e4wom_bit1 <= (ftu_redirect[1] | mct_fill_complete[4])
    next_e4wom_bit1 <= (set_e4wom_bit1 & (~reset_e4wom_bit1))
    set_e5wom_bit1 <= (mdp_e5_wom[1] | (ftu_cmiss[1] & mdp_mbhit_q[5]))
    reset_e5wom_bit1 <= (ftu_redirect[1] | mct_fill_complete[5])
    next_e5wom_bit1 <= (set_e5wom_bit1 & (~reset_e5wom_bit1))
    set_e6wom_bit1 <= (mdp_e6_wom[1] | (ftu_cmiss[1] & mdp_mbhit_q[6]))
    reset_e6wom_bit1 <= (ftu_redirect[1] | mct_fill_complete[6])
    next_e6wom_bit1 <= (set_e6wom_bit1 & (~reset_e6wom_bit1))
    set_e7wom_bit1 <= (mdp_e7_wom[1] | (ftu_cmiss[1] & mdp_mbhit_q[7]))
    reset_e7wom_bit1 <= (ftu_redirect[1] | mct_fill_complete[7])
    next_e7wom_bit1 <= (set_e7wom_bit1 & (~reset_e7wom_bit1))
    set_e0wom_bit2 <= (mdp_e0_wom[2] | (ftu_cmiss[2] & mdp_mbhit_q[0]))
    reset_e0wom_bit2 <= (ftu_redirect[2] | mct_fill_complete[0])
    next_e0wom_bit2 <= (set_e0wom_bit2 & (~reset_e0wom_bit2))
    set_e1wom_bit2 <= (mdp_e1_wom[2] | (ftu_cmiss[2] & mdp_mbhit_q[1]))
    reset_e1wom_bit2 <= (ftu_redirect[2] | mct_fill_complete[1])
    next_e1wom_bit2 <= (set_e1wom_bit2 & (~reset_e1wom_bit2))
    set_e2wom_bit2 <= (mdp_e2_wom[2] | mct_real_miss[2])
    reset_e2wom_bit2 <= csm_rmwbit_reset[2]
    next_e2wom_bit2 <= (set_e2wom_bit2 & (~reset_e2wom_bit2))
    set_e3wom_bit2 <= (mdp_e3_wom[2] | (ftu_cmiss[2] & mdp_mbhit_q[3]))
    reset_e3wom_bit2 <= (ftu_redirect[2] | mct_fill_complete[3])
    next_e3wom_bit2 <= (set_e3wom_bit2 & (~reset_e3wom_bit2))
    set_e4wom_bit2 <= (mdp_e4_wom[2] | (ftu_cmiss[2] & mdp_mbhit_q[4]))
    reset_e4wom_bit2 <= (ftu_redirect[2] | mct_fill_complete[4])
    next_e4wom_bit2 <= (set_e4wom_bit2 & (~reset_e4wom_bit2))
    set_e5wom_bit2 <= (mdp_e5_wom[2] | (ftu_cmiss[2] & mdp_mbhit_q[5]))
    reset_e5wom_bit2 <= (ftu_redirect[2] | mct_fill_complete[5])
    next_e5wom_bit2 <= (set_e5wom_bit2 & (~reset_e5wom_bit2))
    set_e6wom_bit2 <= (mdp_e6_wom[2] | (ftu_cmiss[2] & mdp_mbhit_q[6]))
    reset_e6wom_bit2 <= (ftu_redirect[2] | mct_fill_complete[6])
    next_e6wom_bit2 <= (set_e6wom_bit2 & (~reset_e6wom_bit2))
    set_e7wom_bit2 <= (mdp_e7_wom[2] | (ftu_cmiss[2] & mdp_mbhit_q[7]))
    reset_e7wom_bit2 <= (ftu_redirect[2] | mct_fill_complete[7])
    next_e7wom_bit2 <= (set_e7wom_bit2 & (~reset_e7wom_bit2))
    set_e0wom_bit3 <= (mdp_e0_wom[3] | (ftu_cmiss[3] & mdp_mbhit_q[0]))
    reset_e0wom_bit3 <= (ftu_redirect[3] | mct_fill_complete[0])
    next_e0wom_bit3 <= (set_e0wom_bit3 & (~reset_e0wom_bit3))
    set_e1wom_bit3 <= (mdp_e1_wom[3] | (ftu_cmiss[3] & mdp_mbhit_q[1]))
    reset_e1wom_bit3 <= (ftu_redirect[3] | mct_fill_complete[1])
    next_e1wom_bit3 <= (set_e1wom_bit3 & (~reset_e1wom_bit3))
    set_e2wom_bit3 <= (mdp_e2_wom[3] | (ftu_cmiss[3] & mdp_mbhit_q[2]))
    reset_e2wom_bit3 <= (ftu_redirect[3] | mct_fill_complete[2])
    next_e2wom_bit3 <= (set_e2wom_bit3 & (~reset_e2wom_bit3))
    set_e3wom_bit3 <= (mdp_e3_wom[3] | mct_real_miss[3])
    reset_e3wom_bit3 <= csm_rmwbit_reset[3]
    next_e3wom_bit3 <= (set_e3wom_bit3 & (~reset_e3wom_bit3))
    set_e4wom_bit3 <= (mdp_e4_wom[3] | (ftu_cmiss[3] & mdp_mbhit_q[4]))
    reset_e4wom_bit3 <= (ftu_redirect[3] | mct_fill_complete[4])
    next_e4wom_bit3 <= (set_e4wom_bit3 & (~reset_e4wom_bit3))
    set_e5wom_bit3 <= (mdp_e5_wom[3] | (ftu_cmiss[3] & mdp_mbhit_q[5]))
    reset_e5wom_bit3 <= (ftu_redirect[3] | mct_fill_complete[5])
    next_e5wom_bit3 <= (set_e5wom_bit3 & (~reset_e5wom_bit3))
    set_e6wom_bit3 <= (mdp_e6_wom[3] | (ftu_cmiss[3] & mdp_mbhit_q[6]))
    reset_e6wom_bit3 <= (ftu_redirect[3] | mct_fill_complete[6])
    next_e6wom_bit3 <= (set_e6wom_bit3 & (~reset_e6wom_bit3))
    set_e7wom_bit3 <= (mdp_e7_wom[3] | (ftu_cmiss[3] & mdp_mbhit_q[7]))
    reset_e7wom_bit3 <= (ftu_redirect[3] | mct_fill_complete[7])
    next_e7wom_bit3 <= (set_e7wom_bit3 & (~reset_e7wom_bit3))
    set_e0wom_bit4 <= (mdp_e0_wom[4] | (ftu_cmiss[4] & mdp_mbhit_q[0]))
    reset_e0wom_bit4 <= (ftu_redirect[4] | mct_fill_complete[0])
    next_e0wom_bit4 <= (set_e0wom_bit4 & (~reset_e0wom_bit4))
    set_e1wom_bit4 <= (mdp_e1_wom[4] | (ftu_cmiss[4] & mdp_mbhit_q[1]))
    reset_e1wom_bit4 <= (ftu_redirect[4] | mct_fill_complete[1])
    next_e1wom_bit4 <= (set_e1wom_bit4 & (~reset_e1wom_bit4))
    set_e2wom_bit4 <= (mdp_e2_wom[4] | (ftu_cmiss[4] & mdp_mbhit_q[2]))
    reset_e2wom_bit4 <= (ftu_redirect[4] | mct_fill_complete[2])
    next_e2wom_bit4 <= (set_e2wom_bit4 & (~reset_e2wom_bit4))
    set_e3wom_bit4 <= (mdp_e3_wom[4] | (ftu_cmiss[4] & mdp_mbhit_q[3]))
    reset_e3wom_bit4 <= (ftu_redirect[4] | mct_fill_complete[3])
    next_e3wom_bit4 <= (set_e3wom_bit4 & (~reset_e3wom_bit4))
    set_e4wom_bit4 <= (mdp_e4_wom[4] | mct_real_miss[4])
    reset_e4wom_bit4 <= csm_rmwbit_reset[4]
    next_e4wom_bit4 <= (set_e4wom_bit4 & (~reset_e4wom_bit4))
    set_e5wom_bit4 <= (mdp_e5_wom[4] | (ftu_cmiss[4] & mdp_mbhit_q[5]))
    reset_e5wom_bit4 <= (ftu_redirect[4] | mct_fill_complete[5])
    next_e5wom_bit4 <= (set_e5wom_bit4 & (~reset_e5wom_bit4))
    set_e6wom_bit4 <= (mdp_e6_wom[4] | (ftu_cmiss[4] & mdp_mbhit_q[6]))
    reset_e6wom_bit4 <= (ftu_redirect[4] | mct_fill_complete[6])
    next_e6wom_bit4 <= (set_e6wom_bit4 & (~reset_e6wom_bit4))
    set_e7wom_bit4 <= (mdp_e7_wom[4] | (ftu_cmiss[4] & mdp_mbhit_q[7]))
    reset_e7wom_bit4 <= (ftu_redirect[4] | mct_fill_complete[7])
    next_e7wom_bit4 <= (set_e7wom_bit4 & (~reset_e7wom_bit4))
    set_e0wom_bit5 <= (mdp_e0_wom[5] | (ftu_cmiss[5] & mdp_mbhit_q[0]))
    reset_e0wom_bit5 <= (ftu_redirect[5] | mct_fill_complete[0])
    next_e0wom_bit5 <= (set_e0wom_bit5 & (~reset_e0wom_bit5))
    set_e1wom_bit5 <= (mdp_e1_wom[5] | (ftu_cmiss[5] & mdp_mbhit_q[1]))
    reset_e1wom_bit5 <= (ftu_redirect[5] | mct_fill_complete[1])
    next_e1wom_bit5 <= (set_e1wom_bit5 & (~reset_e1wom_bit5))
    set_e2wom_bit5 <= (mdp_e2_wom[5] | (ftu_cmiss[5] & mdp_mbhit_q[2]))
    reset_e2wom_bit5 <= (ftu_redirect[5] | mct_fill_complete[2])
    next_e2wom_bit5 <= (set_e2wom_bit5 & (~reset_e2wom_bit5))
    set_e3wom_bit5 <= (mdp_e3_wom[5] | (ftu_cmiss[5] & mdp_mbhit_q[3]))
    reset_e3wom_bit5 <= (ftu_redirect[5] | mct_fill_complete[3])
    next_e3wom_bit5 <= (set_e3wom_bit5 & (~reset_e3wom_bit5))
    set_e4wom_bit5 <= (mdp_e4_wom[5] | (ftu_cmiss[5] & mdp_mbhit_q[4]))
    reset_e4wom_bit5 <= (ftu_redirect[5] | mct_fill_complete[4])
    next_e4wom_bit5 <= (set_e4wom_bit5 & (~reset_e4wom_bit5))
    set_e5wom_bit5 <= (mdp_e5_wom[5] | mct_real_miss[5])
    reset_e5wom_bit5 <= csm_rmwbit_reset[5]
    next_e5wom_bit5 <= (set_e5wom_bit5 & (~reset_e5wom_bit5))
    set_e6wom_bit5 <= (mdp_e6_wom[5] | (ftu_cmiss[5] & mdp_mbhit_q[6]))
    reset_e6wom_bit5 <= (ftu_redirect[5] | mct_fill_complete[6])
    next_e6wom_bit5 <= (set_e6wom_bit5 & (~reset_e6wom_bit5))
    set_e7wom_bit5 <= (mdp_e7_wom[5] | (ftu_cmiss[5] & mdp_mbhit_q[7]))
    reset_e7wom_bit5 <= (ftu_redirect[5] | mct_fill_complete[7])
    next_e7wom_bit5 <= (set_e7wom_bit5 & (~reset_e7wom_bit5))
    set_e0wom_bit6 <= (mdp_e0_wom[6] | (ftu_cmiss[6] & mdp_mbhit_q[0]))
    reset_e0wom_bit6 <= (ftu_redirect[6] | mct_fill_complete[0])
    next_e0wom_bit6 <= (set_e0wom_bit6 & (~reset_e0wom_bit6))
    set_e1wom_bit6 <= (mdp_e1_wom[6] | (ftu_cmiss[6] & mdp_mbhit_q[1]))
    reset_e1wom_bit6 <= (ftu_redirect[6] | mct_fill_complete[1])
    next_e1wom_bit6 <= (set_e1wom_bit6 & (~reset_e1wom_bit6))
    set_e2wom_bit6 <= (mdp_e2_wom[6] | (ftu_cmiss[6] & mdp_mbhit_q[2]))
    reset_e2wom_bit6 <= (ftu_redirect[6] | mct_fill_complete[2])
    next_e2wom_bit6 <= (set_e2wom_bit6 & (~reset_e2wom_bit6))
    set_e3wom_bit6 <= (mdp_e3_wom[6] | (ftu_cmiss[6] & mdp_mbhit_q[3]))
    reset_e3wom_bit6 <= (ftu_redirect[6] | mct_fill_complete[3])
    next_e3wom_bit6 <= (set_e3wom_bit6 & (~reset_e3wom_bit6))
    set_e4wom_bit6 <= (mdp_e4_wom[6] | (ftu_cmiss[6] & mdp_mbhit_q[4]))
    reset_e4wom_bit6 <= (ftu_redirect[6] | mct_fill_complete[4])
    next_e4wom_bit6 <= (set_e4wom_bit6 & (~reset_e4wom_bit6))
    set_e5wom_bit6 <= (mdp_e5_wom[6] | (ftu_cmiss[6] & mdp_mbhit_q[5]))
    reset_e5wom_bit6 <= (ftu_redirect[6] | mct_fill_complete[5])
    next_e5wom_bit6 <= (set_e5wom_bit6 & (~reset_e5wom_bit6))
    set_e6wom_bit6 <= (mdp_e6_wom[6] | mct_real_miss[6])
    reset_e6wom_bit6 <= csm_rmwbit_reset[6]
    next_e6wom_bit6 <= (set_e6wom_bit6 & (~reset_e6wom_bit6))
    set_e7wom_bit6 <= (mdp_e7_wom[6] | (ftu_cmiss[6] & mdp_mbhit_q[7]))
    reset_e7wom_bit6 <= (ftu_redirect[6] | mct_fill_complete[7])
    next_e7wom_bit6 <= (set_e7wom_bit6 & (~reset_e7wom_bit6))
    set_e0wom_bit7 <= (mdp_e0_wom[7] | (ftu_cmiss[7] & mdp_mbhit_q[0]))
    reset_e0wom_bit7 <= (ftu_redirect[7] | mct_fill_complete[0])
    next_e0wom_bit7 <= (set_e0wom_bit7 & (~reset_e0wom_bit7))
    set_e1wom_bit7 <= (mdp_e1_wom[7] | (ftu_cmiss[7] & mdp_mbhit_q[1]))
    reset_e1wom_bit7 <= (ftu_redirect[7] | mct_fill_complete[1])
    next_e1wom_bit7 <= (set_e1wom_bit7 & (~reset_e1wom_bit7))
    set_e2wom_bit7 <= (mdp_e2_wom[7] | (ftu_cmiss[7] & mdp_mbhit_q[2]))
    reset_e2wom_bit7 <= (ftu_redirect[7] | mct_fill_complete[2])
    next_e2wom_bit7 <= (set_e2wom_bit7 & (~reset_e2wom_bit7))
    set_e3wom_bit7 <= (mdp_e3_wom[7] | (ftu_cmiss[7] & mdp_mbhit_q[3]))
    reset_e3wom_bit7 <= (ftu_redirect[7] | mct_fill_complete[3])
    next_e3wom_bit7 <= (set_e3wom_bit7 & (~reset_e3wom_bit7))
    set_e4wom_bit7 <= (mdp_e4_wom[7] | (ftu_cmiss[7] & mdp_mbhit_q[4]))
    reset_e4wom_bit7 <= (ftu_redirect[7] | mct_fill_complete[4])
    next_e4wom_bit7 <= (set_e4wom_bit7 & (~reset_e4wom_bit7))
    set_e5wom_bit7 <= (mdp_e5_wom[7] | (ftu_cmiss[7] & mdp_mbhit_q[5]))
    reset_e5wom_bit7 <= (ftu_redirect[7] | mct_fill_complete[5])
    next_e5wom_bit7 <= (set_e5wom_bit7 & (~reset_e5wom_bit7))
    set_e6wom_bit7 <= (mdp_e6_wom[7] | (ftu_cmiss[7] & mdp_mbhit_q[6]))
    reset_e6wom_bit7 <= (ftu_redirect[7] | mct_fill_complete[6])
    next_e6wom_bit7 <= (set_e6wom_bit7 & (~reset_e6wom_bit7))
    set_e7wom_bit7 <= (mdp_e7_wom[7] | mct_real_miss[7])
    reset_e7wom_bit7 <= csm_rmwbit_reset[7]
    next_e7wom_bit7 <= (set_e7wom_bit7 & (~reset_e7wom_bit7))
    mct_e0_wom <= cat(
      next_e0wom_bit7, next_e0wom_bit6, next_e0wom_bit5, next_e0wom_bit4, next_e0wom_bit3,
      next_e0wom_bit2, next_e0wom_bit1, next_e0wom_bit0
    )
    mct_e1_wom <= cat(
      next_e1wom_bit7, next_e1wom_bit6, next_e1wom_bit5, next_e1wom_bit4, next_e1wom_bit3,
      next_e1wom_bit2, next_e1wom_bit1, next_e1wom_bit0
    )
    mct_e2_wom <= cat(
      next_e2wom_bit7, next_e2wom_bit6, next_e2wom_bit5, next_e2wom_bit4, next_e2wom_bit3,
      next_e2wom_bit2, next_e2wom_bit1, next_e2wom_bit0
    )
    mct_e3_wom <= cat(
      next_e3wom_bit7, next_e3wom_bit6, next_e3wom_bit5, next_e3wom_bit4, next_e3wom_bit3,
      next_e3wom_bit2, next_e3wom_bit1, next_e3wom_bit0
    )
    mct_e4_wom <= cat(
      next_e4wom_bit7, next_e4wom_bit6, next_e4wom_bit5, next_e4wom_bit4, next_e4wom_bit3,
      next_e4wom_bit2, next_e4wom_bit1, next_e4wom_bit0
    )
    mct_e5_wom <= cat(
      next_e5wom_bit7, next_e5wom_bit6, next_e5wom_bit5, next_e5wom_bit4, next_e5wom_bit3,
      next_e5wom_bit2, next_e5wom_bit1, next_e5wom_bit0
    )
    mct_e6_wom <= cat(
      next_e6wom_bit7, next_e6wom_bit6, next_e6wom_bit5, next_e6wom_bit4, next_e6wom_bit3,
      next_e6wom_bit2, next_e6wom_bit1, next_e6wom_bit0
    )
    mct_e7_wom <= cat(
      next_e7wom_bit7, next_e7wom_bit6, next_e7wom_bit5, next_e7wom_bit4, next_e7wom_bit3,
      next_e7wom_bit2, next_e7wom_bit1, next_e7wom_bit0
    )
    mct_real_wom <= cat(
      mdp_e7_wom[7], mdp_e6_wom[6], mdp_e5_wom[5], mdp_e4_wom[4], mdp_e3_wom[3], mdp_e2_wom[2],
      mdp_e1_wom[1], mdp_e0_wom[0]
    )
    _cmu_fill_wom_3 = (((((~l15_spc_cpkt[2]) & (~l15_spc_cpkt[1])) & (~l15_spc_cpkt[0])).replicate(8) & mdp_e0_wom) | ((((~l15_spc_cpkt[2]) & (~l15_spc_cpkt[1])) & l15_spc_cpkt[0]).replicate(8) & mdp_e1_wom))
    _cmu_fill_wom_4 = (_cmu_fill_wom_3 | ((((~l15_spc_cpkt[2]) & l15_spc_cpkt[1]) & (~l15_spc_cpkt[0])).replicate(8) & mdp_e2_wom))
    _cmu_fill_wom_5 = (_cmu_fill_wom_4 | ((((~l15_spc_cpkt[2]) & l15_spc_cpkt[1]) & l15_spc_cpkt[0]).replicate(8) & mdp_e3_wom))
    _cmu_fill_wom_6 = (_cmu_fill_wom_5 | (((l15_spc_cpkt[2] & (~l15_spc_cpkt[1])) & (~l15_spc_cpkt[0])).replicate(8) & mdp_e4_wom))
    _cmu_fill_wom_7 = (_cmu_fill_wom_6 | (((l15_spc_cpkt[2] & (~l15_spc_cpkt[1])) & l15_spc_cpkt[0]).replicate(8) & mdp_e5_wom))
    _cmu_fill_wom_8 = (_cmu_fill_wom_7 | (((l15_spc_cpkt[2] & l15_spc_cpkt[1]) & (~l15_spc_cpkt[0])).replicate(8) & mdp_e6_wom))
    cmu_fill_wom <= (_cmu_fill_wom_8 | (((l15_spc_cpkt[2] & l15_spc_cpkt[1]) & l15_spc_cpkt[0]).replicate(8) & mdp_e7_wom))
    mct_rst_dupmiss <= (cmu_fill_wom & lsc_fill_rtn2.replicate(8))
    data_ready_bf <= cmu_data_ready
    _mct_ignore_cmiss_9 = ((mdp_mbhit_q[0] & ((data_ready_bf[0] | data_ready_f[0]) | data_ready_c[0])) | (mdp_mbhit_q[1] & ((data_ready_bf[1] | data_ready_f[1]) | data_ready_c[1])))
    _mct_ignore_cmiss_10 = (_mct_ignore_cmiss_9 | (mdp_mbhit_q[2] & ((data_ready_bf[2] | data_ready_f[2]) | data_ready_c[2])))
    _mct_ignore_cmiss_11 = (_mct_ignore_cmiss_10 | (mdp_mbhit_q[3] & ((data_ready_bf[3] | data_ready_f[3]) | data_ready_c[3])))
    _mct_ignore_cmiss_12 = (_mct_ignore_cmiss_11 | (mdp_mbhit_q[4] & ((data_ready_bf[4] | data_ready_f[4]) | data_ready_c[4])))
    _mct_ignore_cmiss_13 = (_mct_ignore_cmiss_12 | (mdp_mbhit_q[5] & ((data_ready_bf[5] | data_ready_f[5]) | data_ready_c[5])))
    _mct_ignore_cmiss_14 = (_mct_ignore_cmiss_13 | (mdp_mbhit_q[6] & ((data_ready_bf[6] | data_ready_f[6]) | data_ready_c[6])))
    mct_ignore_cmiss <= (_mct_ignore_cmiss_14 | (mdp_mbhit_q[7] & ((data_ready_bf[7] | data_ready_f[7]) | data_ready_c[7])))
    mct_fill_complete <= data_ready_c
    pmen_lat_scanin <= scan_in
    dup_miss_lat_scanin <= pmen_lat_scanout
    redirect_reg_scanin <= dup_miss_lat_scanout
    e0_wom_reg_f_scanin <= redirect_reg_scanout
    e1_wom_reg_f_scanin <= e0_wom_reg_f_scanout
    e2_wom_reg_f_scanin <= e1_wom_reg_f_scanout
    e3_wom_reg_f_scanin <= e2_wom_reg_f_scanout
    e4_wom_reg_f_scanin <= e3_wom_reg_f_scanout
    e5_wom_reg_f_scanin <= e4_wom_reg_f_scanout
    e6_wom_reg_f_scanin <= e5_wom_reg_f_scanout
    e7_wom_reg_f_scanin <= e6_wom_reg_f_scanout
    data_ready_reg_f_scanin <= e7_wom_reg_f_scanout
    data_ready_reg_c_scanin <= data_ready_reg_f_scanout
    spares_scanin <= data_ready_reg_c_scanout
    scan_out <= spares_scanout
    clkgen_l1en <= lit(1, width: 1)
    pmen_lat_din <= cat(ftu_fetch_f, lsu_ifu_cmu_pmen)
    ifu_pmen <= pmen_lat_dout[0]
    ftu_fetch_c <= pmen_lat_dout[8..1]
    cmu_has_dup_miss <= dup_miss_lat_dout
    ftu_redirect_lat <= redirect_reg_dout
    mdp_e0_wom <= e0_wom_reg_f_dout
    mdp_e1_wom <= e1_wom_reg_f_dout
    mdp_e2_wom <= e2_wom_reg_f_dout
    mdp_e3_wom <= e3_wom_reg_f_dout
    mdp_e4_wom <= e4_wom_reg_f_dout
    mdp_e5_wom <= e5_wom_reg_f_dout
    mdp_e6_wom <= e6_wom_reg_f_dout
    mdp_e7_wom <= e7_wom_reg_f_dout
    data_ready_f <= data_ready_reg_f_dout
    data_ready_c <= data_ready_reg_c_dout
    _cmu_has_dup_miss_din_0_0_15 = (((((next_e0wom_bit7 | next_e0wom_bit6) | next_e0wom_bit5) | next_e0wom_bit4) | next_e0wom_bit3) | next_e0wom_bit2)
    cmu_has_dup_miss_din_0_0 <= (_cmu_has_dup_miss_din_0_0_15 | next_e0wom_bit1)
    _cmu_has_dup_miss_din_1_1_16 = (((((next_e1wom_bit7 | next_e1wom_bit6) | next_e1wom_bit5) | next_e1wom_bit4) | next_e1wom_bit3) | next_e1wom_bit2)
    cmu_has_dup_miss_din_1_1 <= (_cmu_has_dup_miss_din_1_1_16 | next_e1wom_bit0)
    _cmu_has_dup_miss_din_2_2_17 = (((((next_e2wom_bit7 | next_e2wom_bit6) | next_e2wom_bit5) | next_e2wom_bit4) | next_e2wom_bit3) | next_e2wom_bit1)
    cmu_has_dup_miss_din_2_2 <= (_cmu_has_dup_miss_din_2_2_17 | next_e2wom_bit0)
    _cmu_has_dup_miss_din_3_3_18 = (((((next_e3wom_bit7 | next_e3wom_bit6) | next_e3wom_bit5) | next_e3wom_bit4) | next_e3wom_bit2) | next_e3wom_bit1)
    cmu_has_dup_miss_din_3_3 <= (_cmu_has_dup_miss_din_3_3_18 | next_e3wom_bit0)
    _cmu_has_dup_miss_din_4_4_19 = (((((next_e4wom_bit7 | next_e4wom_bit6) | next_e4wom_bit5) | next_e4wom_bit3) | next_e4wom_bit2) | next_e4wom_bit1)
    cmu_has_dup_miss_din_4_4 <= (_cmu_has_dup_miss_din_4_4_19 | next_e4wom_bit0)
    _cmu_has_dup_miss_din_5_5_20 = (((((next_e5wom_bit7 | next_e5wom_bit6) | next_e5wom_bit4) | next_e5wom_bit3) | next_e5wom_bit2) | next_e5wom_bit1)
    cmu_has_dup_miss_din_5_5 <= (_cmu_has_dup_miss_din_5_5_20 | next_e5wom_bit0)
    _cmu_has_dup_miss_din_6_6_21 = (((((next_e6wom_bit7 | next_e6wom_bit5) | next_e6wom_bit4) | next_e6wom_bit3) | next_e6wom_bit2) | next_e6wom_bit1)
    cmu_has_dup_miss_din_6_6 <= (_cmu_has_dup_miss_din_6_6_21 | next_e6wom_bit0)
    _cmu_has_dup_miss_din_7_7_22 = (((((next_e7wom_bit6 | next_e7wom_bit5) | next_e7wom_bit4) | next_e7wom_bit3) | next_e7wom_bit2) | next_e7wom_bit1)
    cmu_has_dup_miss_din_7_7 <= (_cmu_has_dup_miss_din_7_7_22 | next_e7wom_bit0)
    cmu_has_dup_miss_din <= cat(
      cmu_has_dup_miss_din_7_7, cmu_has_dup_miss_din_6_6, cmu_has_dup_miss_din_5_5,
      cmu_has_dup_miss_din_4_4, cmu_has_dup_miss_din_3_3, cmu_has_dup_miss_din_2_2,
      cmu_has_dup_miss_din_1_1, cmu_has_dup_miss_din_0_0
    )
  end
end
