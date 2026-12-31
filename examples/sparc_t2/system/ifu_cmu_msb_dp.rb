# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: ifu_cmu_msb_dp.v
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

# design/sys/iop/spc/ifu/rtl/ifu_cmu_msb_dp.v:35 (fixed configuration)
class IfuCmuMsbDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ifu_cmu_msb_dp"
  end

  input :tcu_scan_en
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :mct_clken, width: 8
  input :l15_spc_cpkt, width: 3
  input :ftu_paddr, width: 40
  input :ftu_rep_way, width: 3
  input :ftu_inv_req, width: 8
  input :ftu_thrx_un_cacheable
  input :lsc_pending_req
  input :lsc_req_sel, width: 8
  input :mct_upd_addr, width: 8
  input :mct_real_wom, width: 8
  output :mdp_mbhit_q, width: 8
  output :mdp_lsi_rway, width: 3
  output :ifu_l15_addr, width: 40
  output :mdp_lsi_nc_bit
  output :mdp_lsi_inv_bit
  output :cmu_fill_wrway, width: 3
  output :cmu_fill_paddr, width: 40
  output :scan_out

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :ftu_thrx_un_cacheable_buf
  wire :ftu_rep_way_buf, width: 3
  wire :ftu_paddr_buf, width: 40
  wire :e0_misc_dout, width: 45
  wire :e0_misc_din, width: 45
  wire :e1_misc_dout, width: 45
  wire :e1_misc_din, width: 45
  wire :e2_misc_dout, width: 45
  wire :e2_misc_din, width: 45
  wire :e3_misc_dout, width: 45
  wire :e3_misc_din, width: 45
  wire :e4_misc_dout, width: 45
  wire :e4_misc_din, width: 45
  wire :e5_misc_dout, width: 45
  wire :e5_misc_din, width: 45
  wire :e6_misc_dout, width: 45
  wire :e6_misc_din, width: 45
  wire :e7_misc_dout, width: 45
  wire :e7_misc_din, width: 45
  wire :e0_phyaddr_reg_scanin
  wire :e0_phyaddr_reg_scanout
  wire :e1_phyaddr_reg_scanin
  wire :e1_phyaddr_reg_scanout
  wire :e2_phyaddr_reg_scanin
  wire :e2_phyaddr_reg_scanout
  wire :e3_phyaddr_reg_scanin
  wire :e3_phyaddr_reg_scanout
  wire :e4_phyaddr_reg_scanin
  wire :e4_phyaddr_reg_scanout
  wire :e5_phyaddr_reg_scanin
  wire :e5_phyaddr_reg_scanout
  wire :e6_phyaddr_reg_scanin
  wire :e6_phyaddr_reg_scanout
  wire :e7_phyaddr_reg_scanin
  wire :e7_phyaddr_reg_scanout
  wire :cmp1_hit, width: 8
  wire :cmp2_hit, width: 8
  wire :cmu_fill_wrway_prebuf, width: 3
  wire :cmu_fill_paddr_prebuf, width: 40
  wire :mdp_lsi_nc_bit_prebuf
  wire :mdp_lsi_inv_bit_prebuf
  wire :mdp_lsi_rway_prebuf, width: 3
  wire :ifu_l15_addr_din, width: 40
  wire :ifu_l15_addr_mux, width: 40
  wire :ifu_l15_addr_muxbuf
  wire :ifu_l15_addr_mux_bit4_0, width: 5
  wire :ifu_l15_addr_mux_minbuf, width: 34
  wire :ifu_l15_lat0_scanin
  wire :ifu_l15_lat0_scanout
  wire :ifu_l15_addr_prebuf, width: 40
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :ftu_data_din, width: 44
  wire :ftu_data_dout, width: 44
  wire :addr_upd_mux0_din0, width: 45
  wire :addr_upd_mux0_sel0
  wire :addr_upd_mux0_dout, width: 45
  wire :addr_upd_mux1_din0, width: 45
  wire :addr_upd_mux1_sel0
  wire :addr_upd_mux1_dout, width: 45
  wire :addr_upd_mux2_din0, width: 45
  wire :addr_upd_mux2_sel0
  wire :addr_upd_mux2_dout, width: 45
  wire :addr_upd_mux3_din0, width: 45
  wire :addr_upd_mux3_sel0
  wire :addr_upd_mux3_dout, width: 45
  wire :addr_upd_mux4_din0, width: 45
  wire :addr_upd_mux4_sel0
  wire :addr_upd_mux4_dout, width: 45
  wire :addr_upd_mux5_din0, width: 45
  wire :addr_upd_mux5_sel0
  wire :addr_upd_mux5_dout, width: 45
  wire :addr_upd_mux6_din0, width: 45
  wire :addr_upd_mux6_sel0
  wire :addr_upd_mux6_dout, width: 45
  wire :addr_upd_mux7_din0, width: 45
  wire :addr_upd_mux7_sel0
  wire :addr_upd_mux7_dout, width: 45
  wire :e0_phyaddr_reg_en
  wire :e0_phyaddr_reg_dout, width: 45
  wire :e1_phyaddr_reg_en
  wire :e1_phyaddr_reg_dout, width: 45
  wire :e2_phyaddr_reg_en
  wire :e2_phyaddr_reg_dout, width: 45
  wire :e3_phyaddr_reg_en
  wire :e3_phyaddr_reg_dout, width: 45
  wire :e4_phyaddr_reg_en
  wire :e4_phyaddr_reg_dout, width: 45
  wire :e5_phyaddr_reg_en
  wire :e5_phyaddr_reg_dout, width: 45
  wire :e6_phyaddr_reg_en
  wire :e6_phyaddr_reg_dout, width: 45
  wire :e7_phyaddr_reg_en
  wire :e7_phyaddr_reg_dout, width: 45
  wire :e0_addrhit_cmp1_din0, width: 32
  wire :e0_addrhit_cmp1_din1, width: 32
  wire :e0_addrhit_cmp1_dout
  wire :e1_addrhit_cmp1_din0, width: 32
  wire :e1_addrhit_cmp1_din1, width: 32
  wire :e1_addrhit_cmp1_dout
  wire :e2_addrhit_cmp1_din0, width: 32
  wire :e2_addrhit_cmp1_din1, width: 32
  wire :e2_addrhit_cmp1_dout
  wire :e3_addrhit_cmp1_din0, width: 32
  wire :e3_addrhit_cmp1_din1, width: 32
  wire :e3_addrhit_cmp1_dout
  wire :e4_addrhit_cmp1_din0, width: 32
  wire :e4_addrhit_cmp1_din1, width: 32
  wire :e4_addrhit_cmp1_dout
  wire :e5_addrhit_cmp1_din0, width: 32
  wire :e5_addrhit_cmp1_din1, width: 32
  wire :e5_addrhit_cmp1_dout
  wire :e6_addrhit_cmp1_din0, width: 32
  wire :e6_addrhit_cmp1_din1, width: 32
  wire :e6_addrhit_cmp1_dout
  wire :e7_addrhit_cmp1_din0, width: 32
  wire :e7_addrhit_cmp1_din1, width: 32
  wire :e7_addrhit_cmp1_dout
  wire :e0_addrhit_cmp2_din0, width: 8
  wire :e0_addrhit_cmp2_din1, width: 8
  wire :e0_addrhit_cmp2_dout
  wire :e1_addrhit_cmp2_din0, width: 8
  wire :e1_addrhit_cmp2_din1, width: 8
  wire :e1_addrhit_cmp2_dout
  wire :e2_addrhit_cmp2_din0, width: 8
  wire :e2_addrhit_cmp2_din1, width: 8
  wire :e2_addrhit_cmp2_dout
  wire :e3_addrhit_cmp2_din0, width: 8
  wire :e3_addrhit_cmp2_din1, width: 8
  wire :e3_addrhit_cmp2_dout
  wire :e4_addrhit_cmp2_din0, width: 8
  wire :e4_addrhit_cmp2_din1, width: 8
  wire :e4_addrhit_cmp2_dout
  wire :e5_addrhit_cmp2_din0, width: 8
  wire :e5_addrhit_cmp2_din1, width: 8
  wire :e5_addrhit_cmp2_dout
  wire :e6_addrhit_cmp2_din0, width: 8
  wire :e6_addrhit_cmp2_din1, width: 8
  wire :e6_addrhit_cmp2_dout
  wire :e7_addrhit_cmp2_din0, width: 8
  wire :e7_addrhit_cmp2_din1, width: 8
  wire :e7_addrhit_cmp2_dout
  wire :and0_din0
  wire :and0_din1
  wire :and0_din2
  wire :and0_dout
  wire :and1_din0
  wire :and1_din1
  wire :and1_din2
  wire :and1_dout
  wire :and2_din0
  wire :and2_din1
  wire :and2_din2
  wire :and2_dout
  wire :and3_din0
  wire :and3_din1
  wire :and3_din2
  wire :and3_dout
  wire :and4_din0
  wire :and4_din1
  wire :and4_din2
  wire :and4_dout
  wire :and5_din0
  wire :and5_din1
  wire :and5_din2
  wire :and5_dout
  wire :and6_din0
  wire :and6_din1
  wire :and6_din2
  wire :and6_dout
  wire :and7_din0
  wire :and7_din1
  wire :and7_din2
  wire :and7_dout
  wire :fillwait_data_mux2_din0, width: 43
  wire :fillwait_data_mux2_din1, width: 43
  wire :fillwait_data_mux2_din2, width: 43
  wire :fillwait_data_mux2_din3, width: 43
  wire :fillwait_data_mux2_din4, width: 43
  wire :fillwait_data_mux2_din5, width: 43
  wire :fillwait_data_mux2_din6, width: 43
  wire :fillwait_data_mux2_din7, width: 43
  wire :fillwait_data_mux2_dout, width: 43
  wire :fillwait_data_buf2_din, width: 43
  wire :fillwait_data_buf2_dout, width: 43
  wire :cmu_data_mux1_sel0
  wire :cmu_data_mux1_sel1
  wire :cmu_data_mux1_sel2
  wire :cmu_data_mux1_sel3
  wire :cmu_data_mux1_sel4
  wire :cmu_data_mux1_sel5
  wire :cmu_data_mux1_sel6
  wire :cmu_data_mux1_sel7
  wire :cmu_data_mux1_dout, width: 45
  wire :ifu_l15_mux0_dout, width: 40
  wire :ifu_l15_and_4_0_din0, width: 5
  wire :ifu_l15_and_4_0_din1, width: 5
  wire :ifu_l15_and_4_0_dout, width: 5
  wire :ifu_l15_minbuf_din, width: 34
  wire :ifu_l15_minbuf_dout, width: 34
  wire :ifu_l15_lat0_din, width: 40
  wire :ifu_l15_lat0_en
  wire :ifu_l15_lat0_dout, width: 40
  wire :ifu_l15_buf0_din, width: 46
  wire :ifu_l15_buf0_dout, width: 46

  instance :test_rep0, IfuCmuMsbDpBuffMacroDbuff32xRep1StackNoneWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :ftu_data, IfuCmuMsbDpBuffMacroStack60cWidth44
  port :ftu_data_din => [:ftu_data, :din]
  port [:ftu_data, :dout] => :ftu_data_dout

  instance :addr_upd_mux0, IfuCmuMsbDpMuxMacroMuxAopePorts2Stack60cWidth45
  port :addr_upd_mux0_din0 => [:addr_upd_mux0, :din0]
  port :e0_misc_dout => [:addr_upd_mux0, :din1]
  port :addr_upd_mux0_sel0 => [:addr_upd_mux0, :sel0]
  port [:addr_upd_mux0, :dout] => :addr_upd_mux0_dout

  instance :addr_upd_mux1, IfuCmuMsbDpMuxMacroMuxAopePorts2Stack60cWidth45
  port :addr_upd_mux1_din0 => [:addr_upd_mux1, :din0]
  port :e1_misc_dout => [:addr_upd_mux1, :din1]
  port :addr_upd_mux1_sel0 => [:addr_upd_mux1, :sel0]
  port [:addr_upd_mux1, :dout] => :addr_upd_mux1_dout

  instance :addr_upd_mux2, IfuCmuMsbDpMuxMacroMuxAopePorts2Stack60cWidth45
  port :addr_upd_mux2_din0 => [:addr_upd_mux2, :din0]
  port :e2_misc_dout => [:addr_upd_mux2, :din1]
  port :addr_upd_mux2_sel0 => [:addr_upd_mux2, :sel0]
  port [:addr_upd_mux2, :dout] => :addr_upd_mux2_dout

  instance :addr_upd_mux3, IfuCmuMsbDpMuxMacroMuxAopePorts2Stack60cWidth45
  port :addr_upd_mux3_din0 => [:addr_upd_mux3, :din0]
  port :e3_misc_dout => [:addr_upd_mux3, :din1]
  port :addr_upd_mux3_sel0 => [:addr_upd_mux3, :sel0]
  port [:addr_upd_mux3, :dout] => :addr_upd_mux3_dout

  instance :addr_upd_mux4, IfuCmuMsbDpMuxMacroMuxAopePorts2Stack60cWidth45
  port :addr_upd_mux4_din0 => [:addr_upd_mux4, :din0]
  port :e4_misc_dout => [:addr_upd_mux4, :din1]
  port :addr_upd_mux4_sel0 => [:addr_upd_mux4, :sel0]
  port [:addr_upd_mux4, :dout] => :addr_upd_mux4_dout

  instance :addr_upd_mux5, IfuCmuMsbDpMuxMacroMuxAopePorts2Stack60cWidth45
  port :addr_upd_mux5_din0 => [:addr_upd_mux5, :din0]
  port :e5_misc_dout => [:addr_upd_mux5, :din1]
  port :addr_upd_mux5_sel0 => [:addr_upd_mux5, :sel0]
  port [:addr_upd_mux5, :dout] => :addr_upd_mux5_dout

  instance :addr_upd_mux6, IfuCmuMsbDpMuxMacroMuxAopePorts2Stack60cWidth45
  port :addr_upd_mux6_din0 => [:addr_upd_mux6, :din0]
  port :e6_misc_dout => [:addr_upd_mux6, :din1]
  port :addr_upd_mux6_sel0 => [:addr_upd_mux6, :sel0]
  port [:addr_upd_mux6, :dout] => :addr_upd_mux6_dout

  instance :addr_upd_mux7, IfuCmuMsbDpMuxMacroMuxAopePorts2Stack60cWidth45
  port :addr_upd_mux7_din0 => [:addr_upd_mux7, :din0]
  port :e7_misc_dout => [:addr_upd_mux7, :din1]
  port :addr_upd_mux7_sel0 => [:addr_upd_mux7, :sel0]
  port [:addr_upd_mux7, :dout] => :addr_upd_mux7_dout

  instance :e0_phyaddr_reg, IfuCmuMsbDpMsffMacroStack60cWidth45
  port :e0_misc_din => [:e0_phyaddr_reg, :din]
  port :l2clk => [:e0_phyaddr_reg, :clk]
  port :e0_phyaddr_reg_en => [:e0_phyaddr_reg, :en]
  port :se => [:e0_phyaddr_reg, :se]
  port :e0_phyaddr_reg_scanin => [:e0_phyaddr_reg, :scan_in]
  port :siclk => [:e0_phyaddr_reg, :siclk]
  port :soclk => [:e0_phyaddr_reg, :soclk]
  port :pce_ov => [:e0_phyaddr_reg, :pce_ov]
  port :stop => [:e0_phyaddr_reg, :stop]
  port [:e0_phyaddr_reg, :dout] => :e0_phyaddr_reg_dout
  port [:e0_phyaddr_reg, :scan_out] => :e0_phyaddr_reg_scanout

  instance :e1_phyaddr_reg, IfuCmuMsbDpMsffMacroStack60cWidth45
  port :e1_misc_din => [:e1_phyaddr_reg, :din]
  port :l2clk => [:e1_phyaddr_reg, :clk]
  port :e1_phyaddr_reg_en => [:e1_phyaddr_reg, :en]
  port :se => [:e1_phyaddr_reg, :se]
  port :e1_phyaddr_reg_scanin => [:e1_phyaddr_reg, :scan_in]
  port :siclk => [:e1_phyaddr_reg, :siclk]
  port :soclk => [:e1_phyaddr_reg, :soclk]
  port :pce_ov => [:e1_phyaddr_reg, :pce_ov]
  port :stop => [:e1_phyaddr_reg, :stop]
  port [:e1_phyaddr_reg, :dout] => :e1_phyaddr_reg_dout
  port [:e1_phyaddr_reg, :scan_out] => :e1_phyaddr_reg_scanout

  instance :e2_phyaddr_reg, IfuCmuMsbDpMsffMacroStack60cWidth45
  port :e2_misc_din => [:e2_phyaddr_reg, :din]
  port :l2clk => [:e2_phyaddr_reg, :clk]
  port :e2_phyaddr_reg_en => [:e2_phyaddr_reg, :en]
  port :se => [:e2_phyaddr_reg, :se]
  port :e2_phyaddr_reg_scanin => [:e2_phyaddr_reg, :scan_in]
  port :siclk => [:e2_phyaddr_reg, :siclk]
  port :soclk => [:e2_phyaddr_reg, :soclk]
  port :pce_ov => [:e2_phyaddr_reg, :pce_ov]
  port :stop => [:e2_phyaddr_reg, :stop]
  port [:e2_phyaddr_reg, :dout] => :e2_phyaddr_reg_dout
  port [:e2_phyaddr_reg, :scan_out] => :e2_phyaddr_reg_scanout

  instance :e3_phyaddr_reg, IfuCmuMsbDpMsffMacroStack60cWidth45
  port :e3_misc_din => [:e3_phyaddr_reg, :din]
  port :l2clk => [:e3_phyaddr_reg, :clk]
  port :e3_phyaddr_reg_en => [:e3_phyaddr_reg, :en]
  port :se => [:e3_phyaddr_reg, :se]
  port :e3_phyaddr_reg_scanin => [:e3_phyaddr_reg, :scan_in]
  port :siclk => [:e3_phyaddr_reg, :siclk]
  port :soclk => [:e3_phyaddr_reg, :soclk]
  port :pce_ov => [:e3_phyaddr_reg, :pce_ov]
  port :stop => [:e3_phyaddr_reg, :stop]
  port [:e3_phyaddr_reg, :dout] => :e3_phyaddr_reg_dout
  port [:e3_phyaddr_reg, :scan_out] => :e3_phyaddr_reg_scanout

  instance :e4_phyaddr_reg, IfuCmuMsbDpMsffMacroStack60cWidth45
  port :e4_misc_din => [:e4_phyaddr_reg, :din]
  port :l2clk => [:e4_phyaddr_reg, :clk]
  port :e4_phyaddr_reg_en => [:e4_phyaddr_reg, :en]
  port :se => [:e4_phyaddr_reg, :se]
  port :e4_phyaddr_reg_scanin => [:e4_phyaddr_reg, :scan_in]
  port :siclk => [:e4_phyaddr_reg, :siclk]
  port :soclk => [:e4_phyaddr_reg, :soclk]
  port :pce_ov => [:e4_phyaddr_reg, :pce_ov]
  port :stop => [:e4_phyaddr_reg, :stop]
  port [:e4_phyaddr_reg, :dout] => :e4_phyaddr_reg_dout
  port [:e4_phyaddr_reg, :scan_out] => :e4_phyaddr_reg_scanout

  instance :e5_phyaddr_reg, IfuCmuMsbDpMsffMacroStack60cWidth45
  port :e5_misc_din => [:e5_phyaddr_reg, :din]
  port :l2clk => [:e5_phyaddr_reg, :clk]
  port :e5_phyaddr_reg_en => [:e5_phyaddr_reg, :en]
  port :se => [:e5_phyaddr_reg, :se]
  port :e5_phyaddr_reg_scanin => [:e5_phyaddr_reg, :scan_in]
  port :siclk => [:e5_phyaddr_reg, :siclk]
  port :soclk => [:e5_phyaddr_reg, :soclk]
  port :pce_ov => [:e5_phyaddr_reg, :pce_ov]
  port :stop => [:e5_phyaddr_reg, :stop]
  port [:e5_phyaddr_reg, :dout] => :e5_phyaddr_reg_dout
  port [:e5_phyaddr_reg, :scan_out] => :e5_phyaddr_reg_scanout

  instance :e6_phyaddr_reg, IfuCmuMsbDpMsffMacroStack60cWidth45
  port :e6_misc_din => [:e6_phyaddr_reg, :din]
  port :l2clk => [:e6_phyaddr_reg, :clk]
  port :e6_phyaddr_reg_en => [:e6_phyaddr_reg, :en]
  port :se => [:e6_phyaddr_reg, :se]
  port :e6_phyaddr_reg_scanin => [:e6_phyaddr_reg, :scan_in]
  port :siclk => [:e6_phyaddr_reg, :siclk]
  port :soclk => [:e6_phyaddr_reg, :soclk]
  port :pce_ov => [:e6_phyaddr_reg, :pce_ov]
  port :stop => [:e6_phyaddr_reg, :stop]
  port [:e6_phyaddr_reg, :dout] => :e6_phyaddr_reg_dout
  port [:e6_phyaddr_reg, :scan_out] => :e6_phyaddr_reg_scanout

  instance :e7_phyaddr_reg, IfuCmuMsbDpMsffMacroStack60cWidth45
  port :e7_misc_din => [:e7_phyaddr_reg, :din]
  port :l2clk => [:e7_phyaddr_reg, :clk]
  port :e7_phyaddr_reg_en => [:e7_phyaddr_reg, :en]
  port :se => [:e7_phyaddr_reg, :se]
  port :e7_phyaddr_reg_scanin => [:e7_phyaddr_reg, :scan_in]
  port :siclk => [:e7_phyaddr_reg, :siclk]
  port :soclk => [:e7_phyaddr_reg, :soclk]
  port :pce_ov => [:e7_phyaddr_reg, :pce_ov]
  port :stop => [:e7_phyaddr_reg, :stop]
  port [:e7_phyaddr_reg, :dout] => :e7_phyaddr_reg_dout
  port [:e7_phyaddr_reg, :scan_out] => :e7_phyaddr_reg_scanout

  instance :e0_addrhit_cmp1, IfuCmuMsbDpCmpMacroDcmp8xWidth32
  port :e0_addrhit_cmp1_din0 => [:e0_addrhit_cmp1, :din0]
  port :e0_addrhit_cmp1_din1 => [:e0_addrhit_cmp1, :din1]
  port [:e0_addrhit_cmp1, :dout] => :e0_addrhit_cmp1_dout

  instance :e1_addrhit_cmp1, IfuCmuMsbDpCmpMacroDcmp8xWidth32
  port :e1_addrhit_cmp1_din0 => [:e1_addrhit_cmp1, :din0]
  port :e1_addrhit_cmp1_din1 => [:e1_addrhit_cmp1, :din1]
  port [:e1_addrhit_cmp1, :dout] => :e1_addrhit_cmp1_dout

  instance :e2_addrhit_cmp1, IfuCmuMsbDpCmpMacroDcmp8xWidth32
  port :e2_addrhit_cmp1_din0 => [:e2_addrhit_cmp1, :din0]
  port :e2_addrhit_cmp1_din1 => [:e2_addrhit_cmp1, :din1]
  port [:e2_addrhit_cmp1, :dout] => :e2_addrhit_cmp1_dout

  instance :e3_addrhit_cmp1, IfuCmuMsbDpCmpMacroDcmp8xWidth32
  port :e3_addrhit_cmp1_din0 => [:e3_addrhit_cmp1, :din0]
  port :e3_addrhit_cmp1_din1 => [:e3_addrhit_cmp1, :din1]
  port [:e3_addrhit_cmp1, :dout] => :e3_addrhit_cmp1_dout

  instance :e4_addrhit_cmp1, IfuCmuMsbDpCmpMacroDcmp8xWidth32
  port :e4_addrhit_cmp1_din0 => [:e4_addrhit_cmp1, :din0]
  port :e4_addrhit_cmp1_din1 => [:e4_addrhit_cmp1, :din1]
  port [:e4_addrhit_cmp1, :dout] => :e4_addrhit_cmp1_dout

  instance :e5_addrhit_cmp1, IfuCmuMsbDpCmpMacroDcmp8xWidth32
  port :e5_addrhit_cmp1_din0 => [:e5_addrhit_cmp1, :din0]
  port :e5_addrhit_cmp1_din1 => [:e5_addrhit_cmp1, :din1]
  port [:e5_addrhit_cmp1, :dout] => :e5_addrhit_cmp1_dout

  instance :e6_addrhit_cmp1, IfuCmuMsbDpCmpMacroDcmp8xWidth32
  port :e6_addrhit_cmp1_din0 => [:e6_addrhit_cmp1, :din0]
  port :e6_addrhit_cmp1_din1 => [:e6_addrhit_cmp1, :din1]
  port [:e6_addrhit_cmp1, :dout] => :e6_addrhit_cmp1_dout

  instance :e7_addrhit_cmp1, IfuCmuMsbDpCmpMacroDcmp8xWidth32
  port :e7_addrhit_cmp1_din0 => [:e7_addrhit_cmp1, :din0]
  port :e7_addrhit_cmp1_din1 => [:e7_addrhit_cmp1, :din1]
  port [:e7_addrhit_cmp1, :dout] => :e7_addrhit_cmp1_dout

  instance :e0_addrhit_cmp2, IfuCmuMsbDpCmpMacroDcmp8xWidth8
  port :e0_addrhit_cmp2_din0 => [:e0_addrhit_cmp2, :din0]
  port :e0_addrhit_cmp2_din1 => [:e0_addrhit_cmp2, :din1]
  port [:e0_addrhit_cmp2, :dout] => :e0_addrhit_cmp2_dout

  instance :e1_addrhit_cmp2, IfuCmuMsbDpCmpMacroDcmp8xWidth8
  port :e1_addrhit_cmp2_din0 => [:e1_addrhit_cmp2, :din0]
  port :e1_addrhit_cmp2_din1 => [:e1_addrhit_cmp2, :din1]
  port [:e1_addrhit_cmp2, :dout] => :e1_addrhit_cmp2_dout

  instance :e2_addrhit_cmp2, IfuCmuMsbDpCmpMacroDcmp8xWidth8
  port :e2_addrhit_cmp2_din0 => [:e2_addrhit_cmp2, :din0]
  port :e2_addrhit_cmp2_din1 => [:e2_addrhit_cmp2, :din1]
  port [:e2_addrhit_cmp2, :dout] => :e2_addrhit_cmp2_dout

  instance :e3_addrhit_cmp2, IfuCmuMsbDpCmpMacroDcmp8xWidth8
  port :e3_addrhit_cmp2_din0 => [:e3_addrhit_cmp2, :din0]
  port :e3_addrhit_cmp2_din1 => [:e3_addrhit_cmp2, :din1]
  port [:e3_addrhit_cmp2, :dout] => :e3_addrhit_cmp2_dout

  instance :e4_addrhit_cmp2, IfuCmuMsbDpCmpMacroDcmp8xWidth8
  port :e4_addrhit_cmp2_din0 => [:e4_addrhit_cmp2, :din0]
  port :e4_addrhit_cmp2_din1 => [:e4_addrhit_cmp2, :din1]
  port [:e4_addrhit_cmp2, :dout] => :e4_addrhit_cmp2_dout

  instance :e5_addrhit_cmp2, IfuCmuMsbDpCmpMacroDcmp8xWidth8
  port :e5_addrhit_cmp2_din0 => [:e5_addrhit_cmp2, :din0]
  port :e5_addrhit_cmp2_din1 => [:e5_addrhit_cmp2, :din1]
  port [:e5_addrhit_cmp2, :dout] => :e5_addrhit_cmp2_dout

  instance :e6_addrhit_cmp2, IfuCmuMsbDpCmpMacroDcmp8xWidth8
  port :e6_addrhit_cmp2_din0 => [:e6_addrhit_cmp2, :din0]
  port :e6_addrhit_cmp2_din1 => [:e6_addrhit_cmp2, :din1]
  port [:e6_addrhit_cmp2, :dout] => :e6_addrhit_cmp2_dout

  instance :e7_addrhit_cmp2, IfuCmuMsbDpCmpMacroDcmp8xWidth8
  port :e7_addrhit_cmp2_din0 => [:e7_addrhit_cmp2, :din0]
  port :e7_addrhit_cmp2_din1 => [:e7_addrhit_cmp2, :din1]
  port [:e7_addrhit_cmp2, :dout] => :e7_addrhit_cmp2_dout

  instance :and0, IfuCmuMsbDpAndMacroPorts3Stack2lWidth1
  port :and0_din0 => [:and0, :din0]
  port :and0_din1 => [:and0, :din1]
  port :and0_din2 => [:and0, :din2]
  port [:and0, :dout] => :and0_dout

  instance :and1, IfuCmuMsbDpAndMacroPorts3Stack2lWidth1
  port :and1_din0 => [:and1, :din0]
  port :and1_din1 => [:and1, :din1]
  port :and1_din2 => [:and1, :din2]
  port [:and1, :dout] => :and1_dout

  instance :and2, IfuCmuMsbDpAndMacroPorts3Stack2lWidth1
  port :and2_din0 => [:and2, :din0]
  port :and2_din1 => [:and2, :din1]
  port :and2_din2 => [:and2, :din2]
  port [:and2, :dout] => :and2_dout

  instance :and3, IfuCmuMsbDpAndMacroPorts3Stack2lWidth1
  port :and3_din0 => [:and3, :din0]
  port :and3_din1 => [:and3, :din1]
  port :and3_din2 => [:and3, :din2]
  port [:and3, :dout] => :and3_dout

  instance :and4, IfuCmuMsbDpAndMacroPorts3Stack2lWidth1
  port :and4_din0 => [:and4, :din0]
  port :and4_din1 => [:and4, :din1]
  port :and4_din2 => [:and4, :din2]
  port [:and4, :dout] => :and4_dout

  instance :and5, IfuCmuMsbDpAndMacroPorts3Stack2lWidth1
  port :and5_din0 => [:and5, :din0]
  port :and5_din1 => [:and5, :din1]
  port :and5_din2 => [:and5, :din2]
  port [:and5, :dout] => :and5_dout

  instance :and6, IfuCmuMsbDpAndMacroPorts3Stack2lWidth1
  port :and6_din0 => [:and6, :din0]
  port :and6_din1 => [:and6, :din1]
  port :and6_din2 => [:and6, :din2]
  port [:and6, :dout] => :and6_dout

  instance :and7, IfuCmuMsbDpAndMacroPorts3Stack2lWidth1
  port :and7_din0 => [:and7, :din0]
  port :and7_din1 => [:and7, :din1]
  port :and7_din2 => [:and7, :din2]
  port [:and7, :dout] => :and7_dout

  instance :fillwait_data_mux2, IfuCmuMsbDpMuxMacroMuxAodecPorts8Stack60cWidth43
  port :fillwait_data_mux2_din0 => [:fillwait_data_mux2, :din0]
  port :fillwait_data_mux2_din1 => [:fillwait_data_mux2, :din1]
  port :fillwait_data_mux2_din2 => [:fillwait_data_mux2, :din2]
  port :fillwait_data_mux2_din3 => [:fillwait_data_mux2, :din3]
  port :fillwait_data_mux2_din4 => [:fillwait_data_mux2, :din4]
  port :fillwait_data_mux2_din5 => [:fillwait_data_mux2, :din5]
  port :fillwait_data_mux2_din6 => [:fillwait_data_mux2, :din6]
  port :fillwait_data_mux2_din7 => [:fillwait_data_mux2, :din7]
  port :l15_spc_cpkt => [:fillwait_data_mux2, :sel]
  port [:fillwait_data_mux2, :dout] => :fillwait_data_mux2_dout

  instance :fillwait_data_buf2, IfuCmuMsbDpBuffMacroStack60cWidth43
  port :fillwait_data_buf2_din => [:fillwait_data_buf2, :din]
  port [:fillwait_data_buf2, :dout] => :fillwait_data_buf2_dout

  instance :cmu_data_mux1, IfuCmuMsbDpMuxMacroMuxAonpePorts8Stack60cWidth45
  port :e0_misc_dout => [:cmu_data_mux1, :din0]
  port :cmu_data_mux1_sel0 => [:cmu_data_mux1, :sel0]
  port :e1_misc_dout => [:cmu_data_mux1, :din1]
  port :cmu_data_mux1_sel1 => [:cmu_data_mux1, :sel1]
  port :e2_misc_dout => [:cmu_data_mux1, :din2]
  port :cmu_data_mux1_sel2 => [:cmu_data_mux1, :sel2]
  port :e3_misc_dout => [:cmu_data_mux1, :din3]
  port :cmu_data_mux1_sel3 => [:cmu_data_mux1, :sel3]
  port :e4_misc_dout => [:cmu_data_mux1, :din4]
  port :cmu_data_mux1_sel4 => [:cmu_data_mux1, :sel4]
  port :e5_misc_dout => [:cmu_data_mux1, :din5]
  port :cmu_data_mux1_sel5 => [:cmu_data_mux1, :sel5]
  port :e6_misc_dout => [:cmu_data_mux1, :din6]
  port :cmu_data_mux1_sel6 => [:cmu_data_mux1, :sel6]
  port :e7_misc_dout => [:cmu_data_mux1, :din7]
  port :cmu_data_mux1_sel7 => [:cmu_data_mux1, :sel7]
  port [:cmu_data_mux1, :dout] => :cmu_data_mux1_dout

  instance :ifu_l15_mux0, IfuCmuMsbDpMuxMacroMuxAopePorts2Stack60cWidth40
  port :ifu_l15_addr_din => [:ifu_l15_mux0, :din0]
  port :ftu_paddr_buf => [:ifu_l15_mux0, :din1]
  port :lsc_pending_req => [:ifu_l15_mux0, :sel0]
  port [:ifu_l15_mux0, :dout] => :ifu_l15_mux0_dout

  instance :ifu_l15_and_4_0, IfuCmuMsbDpAndMacroPorts2Stack60cWidth5
  port :ifu_l15_and_4_0_din0 => [:ifu_l15_and_4_0, :din0]
  port :ifu_l15_and_4_0_din1 => [:ifu_l15_and_4_0, :din1]
  port [:ifu_l15_and_4_0, :dout] => :ifu_l15_and_4_0_dout

  instance :ifu_l15_minbuf, IfuCmuMsbDpBuffMacroMinbuff1Stack60cWidth34
  port :ifu_l15_minbuf_din => [:ifu_l15_minbuf, :din]
  port [:ifu_l15_minbuf, :dout] => :ifu_l15_minbuf_dout

  instance :ifu_l15_lat0, IfuCmuMsbDpMsffMacroStack60cWidth40
  port :ifu_l15_lat0_din => [:ifu_l15_lat0, :din]
  port :l2clk => [:ifu_l15_lat0, :clk]
  port :ifu_l15_lat0_en => [:ifu_l15_lat0, :en]
  port :se => [:ifu_l15_lat0, :se]
  port :ifu_l15_lat0_scanin => [:ifu_l15_lat0, :scan_in]
  port :siclk => [:ifu_l15_lat0, :siclk]
  port :soclk => [:ifu_l15_lat0, :soclk]
  port :pce_ov => [:ifu_l15_lat0, :pce_ov]
  port :stop => [:ifu_l15_lat0, :stop]
  port [:ifu_l15_lat0, :dout] => :ifu_l15_lat0_dout
  port [:ifu_l15_lat0, :scan_out] => :ifu_l15_lat0_scanout

  instance :ifu_l15_buf0, IfuCmuMsbDpBuffMacroStack60cWidth46
  port :ifu_l15_buf0_din => [:ifu_l15_buf0, :din]
  port [:ifu_l15_buf0, :dout] => :ifu_l15_buf0_dout

  behavior do
    stop <= lit(0, width: 1)
    e0_phyaddr_reg_scanin <= scan_in
    e1_phyaddr_reg_scanin <= e0_phyaddr_reg_scanout
    e2_phyaddr_reg_scanin <= e1_phyaddr_reg_scanout
    e3_phyaddr_reg_scanin <= e2_phyaddr_reg_scanout
    e4_phyaddr_reg_scanin <= e3_phyaddr_reg_scanout
    e5_phyaddr_reg_scanin <= e4_phyaddr_reg_scanout
    e6_phyaddr_reg_scanin <= e5_phyaddr_reg_scanout
    e7_phyaddr_reg_scanin <= e6_phyaddr_reg_scanout
    ifu_l15_lat0_scanin <= e7_phyaddr_reg_scanout
    scan_out <= ifu_l15_lat0_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    ftu_data_din <= cat(ftu_thrx_un_cacheable, ftu_rep_way, ftu_paddr)
    ftu_paddr_buf <= ftu_data_dout[39..0]
    ftu_rep_way_buf <= ftu_data_dout[42..40]
    ftu_thrx_un_cacheable_buf <= ftu_data_dout[43]
    addr_upd_mux0_din0 <= cat(ftu_thrx_un_cacheable_buf, ftu_inv_req[0], ftu_rep_way_buf, ftu_paddr_buf)
    addr_upd_mux0_sel0 <= mct_upd_addr[0]
    e0_misc_din <= addr_upd_mux0_dout
    addr_upd_mux1_din0 <= cat(ftu_thrx_un_cacheable_buf, ftu_inv_req[1], ftu_rep_way_buf, ftu_paddr_buf)
    addr_upd_mux1_sel0 <= mct_upd_addr[1]
    e1_misc_din <= addr_upd_mux1_dout
    addr_upd_mux2_din0 <= cat(ftu_thrx_un_cacheable_buf, ftu_inv_req[2], ftu_rep_way_buf, ftu_paddr_buf)
    addr_upd_mux2_sel0 <= mct_upd_addr[2]
    e2_misc_din <= addr_upd_mux2_dout
    addr_upd_mux3_din0 <= cat(ftu_thrx_un_cacheable_buf, ftu_inv_req[3], ftu_rep_way_buf, ftu_paddr_buf)
    addr_upd_mux3_sel0 <= mct_upd_addr[3]
    e3_misc_din <= addr_upd_mux3_dout
    addr_upd_mux4_din0 <= cat(ftu_thrx_un_cacheable_buf, ftu_inv_req[4], ftu_rep_way_buf, ftu_paddr_buf)
    addr_upd_mux4_sel0 <= mct_upd_addr[4]
    e4_misc_din <= addr_upd_mux4_dout
    addr_upd_mux5_din0 <= cat(ftu_thrx_un_cacheable_buf, ftu_inv_req[5], ftu_rep_way_buf, ftu_paddr_buf)
    addr_upd_mux5_sel0 <= mct_upd_addr[5]
    e5_misc_din <= addr_upd_mux5_dout
    addr_upd_mux6_din0 <= cat(ftu_thrx_un_cacheable_buf, ftu_inv_req[6], ftu_rep_way_buf, ftu_paddr_buf)
    addr_upd_mux6_sel0 <= mct_upd_addr[6]
    e6_misc_din <= addr_upd_mux6_dout
    addr_upd_mux7_din0 <= cat(ftu_thrx_un_cacheable_buf, ftu_inv_req[7], ftu_rep_way_buf, ftu_paddr_buf)
    addr_upd_mux7_sel0 <= mct_upd_addr[7]
    e7_misc_din <= addr_upd_mux7_dout
    e0_phyaddr_reg_en <= mct_clken[0]
    e0_misc_dout <= e0_phyaddr_reg_dout
    e1_phyaddr_reg_en <= mct_clken[1]
    e1_misc_dout <= e1_phyaddr_reg_dout
    e2_phyaddr_reg_en <= mct_clken[2]
    e2_misc_dout <= e2_phyaddr_reg_dout
    e3_phyaddr_reg_en <= mct_clken[3]
    e3_misc_dout <= e3_phyaddr_reg_dout
    e4_phyaddr_reg_en <= mct_clken[4]
    e4_misc_dout <= e4_phyaddr_reg_dout
    e5_phyaddr_reg_en <= mct_clken[5]
    e5_misc_dout <= e5_phyaddr_reg_dout
    e6_phyaddr_reg_en <= mct_clken[6]
    e6_misc_dout <= e6_phyaddr_reg_dout
    e7_phyaddr_reg_en <= mct_clken[7]
    e7_misc_dout <= e7_phyaddr_reg_dout
    e0_addrhit_cmp1_din0 <= cat(lit(0, width: 1), ftu_paddr_buf[35..5])
    e0_addrhit_cmp1_din1 <= cat(lit(0, width: 1), e0_misc_dout[35..5])
    e1_addrhit_cmp1_din0 <= cat(lit(0, width: 1), ftu_paddr_buf[35..5])
    e1_addrhit_cmp1_din1 <= cat(lit(0, width: 1), e1_misc_dout[35..5])
    e2_addrhit_cmp1_din0 <= cat(lit(0, width: 1), ftu_paddr_buf[35..5])
    e2_addrhit_cmp1_din1 <= cat(lit(0, width: 1), e2_misc_dout[35..5])
    e3_addrhit_cmp1_din0 <= cat(lit(0, width: 1), ftu_paddr_buf[35..5])
    e3_addrhit_cmp1_din1 <= cat(lit(0, width: 1), e3_misc_dout[35..5])
    e4_addrhit_cmp1_din0 <= cat(lit(0, width: 1), ftu_paddr_buf[35..5])
    e4_addrhit_cmp1_din1 <= cat(lit(0, width: 1), e4_misc_dout[35..5])
    e5_addrhit_cmp1_din0 <= cat(lit(0, width: 1), ftu_paddr_buf[35..5])
    e5_addrhit_cmp1_din1 <= cat(lit(0, width: 1), e5_misc_dout[35..5])
    e6_addrhit_cmp1_din0 <= cat(lit(0, width: 1), ftu_paddr_buf[35..5])
    e6_addrhit_cmp1_din1 <= cat(lit(0, width: 1), e6_misc_dout[35..5])
    e7_addrhit_cmp1_din0 <= cat(lit(0, width: 1), ftu_paddr_buf[35..5])
    e7_addrhit_cmp1_din1 <= cat(lit(0, width: 1), e7_misc_dout[35..5])
    e0_addrhit_cmp2_din0 <= cat(lit(0, width: 2), lit(0, width: 1), ftu_thrx_un_cacheable_buf, ftu_paddr_buf[39..36])
    e0_addrhit_cmp2_din1 <= cat(e0_misc_dout[44..43], lit(0, width: 1), lit(0, width: 1), e0_misc_dout[39..36])
    e1_addrhit_cmp2_din0 <= cat(lit(0, width: 2), lit(0, width: 1), ftu_thrx_un_cacheable_buf, ftu_paddr_buf[39..36])
    e1_addrhit_cmp2_din1 <= cat(e1_misc_dout[44..43], lit(0, width: 1), lit(0, width: 1), e1_misc_dout[39..36])
    e2_addrhit_cmp2_din0 <= cat(lit(0, width: 2), lit(0, width: 1), ftu_thrx_un_cacheable_buf, ftu_paddr_buf[39..36])
    e2_addrhit_cmp2_din1 <= cat(e2_misc_dout[44..43], lit(0, width: 1), lit(0, width: 1), e2_misc_dout[39..36])
    e3_addrhit_cmp2_din0 <= cat(lit(0, width: 2), lit(0, width: 1), ftu_thrx_un_cacheable_buf, ftu_paddr_buf[39..36])
    e3_addrhit_cmp2_din1 <= cat(e3_misc_dout[44..43], lit(0, width: 1), lit(0, width: 1), e3_misc_dout[39..36])
    e4_addrhit_cmp2_din0 <= cat(lit(0, width: 2), lit(0, width: 1), ftu_thrx_un_cacheable_buf, ftu_paddr_buf[39..36])
    e4_addrhit_cmp2_din1 <= cat(e4_misc_dout[44..43], lit(0, width: 1), lit(0, width: 1), e4_misc_dout[39..36])
    e5_addrhit_cmp2_din0 <= cat(lit(0, width: 2), lit(0, width: 1), ftu_thrx_un_cacheable_buf, ftu_paddr_buf[39..36])
    e5_addrhit_cmp2_din1 <= cat(e5_misc_dout[44..43], lit(0, width: 1), lit(0, width: 1), e5_misc_dout[39..36])
    e6_addrhit_cmp2_din0 <= cat(lit(0, width: 2), lit(0, width: 1), ftu_thrx_un_cacheable_buf, ftu_paddr_buf[39..36])
    e6_addrhit_cmp2_din1 <= cat(e6_misc_dout[44..43], lit(0, width: 1), lit(0, width: 1), e6_misc_dout[39..36])
    e7_addrhit_cmp2_din0 <= cat(lit(0, width: 2), lit(0, width: 1), ftu_thrx_un_cacheable_buf, ftu_paddr_buf[39..36])
    e7_addrhit_cmp2_din1 <= cat(e7_misc_dout[44..43], lit(0, width: 1), lit(0, width: 1), e7_misc_dout[39..36])
    and0_din0 <= e0_addrhit_cmp1_dout
    and0_din1 <= e0_addrhit_cmp2_dout
    and0_din2 <= mct_real_wom[0]
    and1_din0 <= e1_addrhit_cmp1_dout
    and1_din1 <= e1_addrhit_cmp2_dout
    and1_din2 <= mct_real_wom[1]
    and2_din0 <= e2_addrhit_cmp1_dout
    and2_din1 <= e2_addrhit_cmp2_dout
    and2_din2 <= mct_real_wom[2]
    and3_din0 <= e3_addrhit_cmp1_dout
    and3_din1 <= e3_addrhit_cmp2_dout
    and3_din2 <= mct_real_wom[3]
    and4_din0 <= e4_addrhit_cmp1_dout
    and4_din1 <= e4_addrhit_cmp2_dout
    and4_din2 <= mct_real_wom[4]
    and5_din0 <= e5_addrhit_cmp1_dout
    and5_din1 <= e5_addrhit_cmp2_dout
    and5_din2 <= mct_real_wom[5]
    and6_din0 <= e6_addrhit_cmp1_dout
    and6_din1 <= e6_addrhit_cmp2_dout
    and6_din2 <= mct_real_wom[6]
    and7_din0 <= e7_addrhit_cmp1_dout
    and7_din1 <= e7_addrhit_cmp2_dout
    and7_din2 <= mct_real_wom[7]
    fillwait_data_mux2_din0 <= e0_misc_dout[42..0]
    fillwait_data_mux2_din1 <= e1_misc_dout[42..0]
    fillwait_data_mux2_din2 <= e2_misc_dout[42..0]
    fillwait_data_mux2_din3 <= e3_misc_dout[42..0]
    fillwait_data_mux2_din4 <= e4_misc_dout[42..0]
    fillwait_data_mux2_din5 <= e5_misc_dout[42..0]
    fillwait_data_mux2_din6 <= e6_misc_dout[42..0]
    fillwait_data_mux2_din7 <= e7_misc_dout[42..0]
    cmu_fill_paddr_prebuf <= fillwait_data_mux2_dout[39..0]
    cmu_fill_wrway_prebuf <= fillwait_data_mux2_dout[42..40]
    fillwait_data_buf2_din <= cat(cmu_fill_wrway_prebuf, cmu_fill_paddr_prebuf)
    cmu_fill_paddr <= fillwait_data_buf2_dout[39..0]
    cmu_fill_wrway <= fillwait_data_buf2_dout[42..40]
    cmu_data_mux1_sel0 <= lsc_req_sel[0]
    cmu_data_mux1_sel1 <= lsc_req_sel[1]
    cmu_data_mux1_sel2 <= lsc_req_sel[2]
    cmu_data_mux1_sel3 <= lsc_req_sel[3]
    cmu_data_mux1_sel4 <= lsc_req_sel[4]
    cmu_data_mux1_sel5 <= lsc_req_sel[5]
    cmu_data_mux1_sel6 <= lsc_req_sel[6]
    cmu_data_mux1_sel7 <= lsc_req_sel[7]
    ifu_l15_addr_din <= cmu_data_mux1_dout[39..0]
    mdp_lsi_rway_prebuf <= cmu_data_mux1_dout[42..40]
    mdp_lsi_inv_bit_prebuf <= cmu_data_mux1_dout[43]
    mdp_lsi_nc_bit_prebuf <= cmu_data_mux1_dout[44]
    ifu_l15_addr_mux <= ifu_l15_mux0_dout
    ifu_l15_and_4_0_din0 <= ifu_l15_addr_mux[4..0]
    ifu_l15_and_4_0_din1 <= ifu_l15_addr_muxbuf.replicate(5)
    ifu_l15_addr_mux_bit4_0 <= ifu_l15_and_4_0_dout
    ifu_l15_minbuf_din <= ifu_l15_addr_mux[38..5]
    ifu_l15_addr_mux_minbuf <= ifu_l15_minbuf_dout
    ifu_l15_lat0_din <= cat(ifu_l15_addr_muxbuf, ifu_l15_addr_mux_minbuf, ifu_l15_addr_mux_bit4_0)
    ifu_l15_lat0_en <= lit(1, width: 1)
    ifu_l15_addr_prebuf <= ifu_l15_lat0_dout
    ifu_l15_buf0_din <= cat(
      ifu_l15_addr_mux[39], mdp_lsi_nc_bit_prebuf, mdp_lsi_inv_bit_prebuf, mdp_lsi_rway_prebuf,
      ifu_l15_addr_prebuf
    )
    ifu_l15_addr <= ifu_l15_buf0_dout[39..0]
    mdp_lsi_rway <= ifu_l15_buf0_dout[42..40]
    mdp_lsi_inv_bit <= ifu_l15_buf0_dout[43]
    mdp_lsi_nc_bit <= ifu_l15_buf0_dout[44]
    ifu_l15_addr_muxbuf <= ifu_l15_buf0_dout[45]
    cmp1_hit <= cat(
      e7_addrhit_cmp1_dout, e6_addrhit_cmp1_dout, e5_addrhit_cmp1_dout, e4_addrhit_cmp1_dout,
      e3_addrhit_cmp1_dout, e2_addrhit_cmp1_dout, e1_addrhit_cmp1_dout, e0_addrhit_cmp1_dout
    )
    cmp2_hit <= cat(
      e7_addrhit_cmp2_dout, e6_addrhit_cmp2_dout, e5_addrhit_cmp2_dout, e4_addrhit_cmp2_dout,
      e3_addrhit_cmp2_dout, e2_addrhit_cmp2_dout, e1_addrhit_cmp2_dout, e0_addrhit_cmp2_dout
    )
    mdp_mbhit_q <= cat(and7_dout, and6_dout, and5_dout, and4_dout, and3_dout, and2_dout, and1_dout, and0_dout)
  end
end
