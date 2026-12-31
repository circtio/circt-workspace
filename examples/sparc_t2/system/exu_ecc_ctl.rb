# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: exu_ecc_ctl.v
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

# design/sys/iop/spc/exu/rtl/exu_ecc_ctl.v:35 (fixed configuration)
class ExuEccCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "exu_ecc_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :ect_mbist_sel
  input :mbi_write_data_p1, width: 8
  input :edp_rd_ff_w, width: 64
  input :edp_rd_ff_w2, width: 64
  input :tlu_cerer_irf
  input :tlu_ceter_pscce, width: 4
  input :lsu_asi_error_inject_b31
  input :lsu_asi_error_inject_b25
  input :lsu_asi_error_inject, width: 8
  output :ecc_w_synd_w, width: 8
  output :ecc_w2_synd_w2, width: 8
  output :ecc_mbist_write_data_p4, width: 8
  input :ect_ex_emb_clken
  input :ect_tg_clken
  input :ect_tid_lth_e, width: 2
  input :ect_rs1_valid_e
  input :ect_rs2_valid_e
  input :ect_rs3_valid_e
  input :ect_two_cycle_m
  input :ect_rs1_addr_e, width: 5
  input :ect_rs2_addr_e, width: 5
  input :ect_rs3_addr_e, width: 5
  input :edp_rcc_data_e, width: 64
  input :exu_rs2_data_e, width: 64
  input :edp_rs3_data_e, width: 64
  input :edp_rcc_ecc_e, width: 8
  input :edp_rs2_ecc_e, width: 8
  input :edp_rs3_ecc_e, width: 8
  input :dec_valid_e
  input :dec_flush_m
  output :exu_ecc_check_m, width: 8
  output :exu_ecc_addr_m, width: 5
  output :exu_ecc_m
  output :exu_cecc_m
  output :exu_uecc_m
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk_pm1
  wire :l1clk_pm2
  wire :mbist_ff_scanin
  wire :mbist_ff_scanout
  wire :mbi_write_data_p2, width: 8
  wire :mbi_write_data_p3, width: 8
  wire :ecc_mask_en_in
  wire :debug_ff_scanin
  wire :debug_ff_scanout
  wire :cerer_irf_ff
  wire :ceter_pscce_ff, width: 4
  wire :ecc_mask_data_ff, width: 8
  wire :ecc_mask_en_ff
  wire :ecc_valid_e
  wire :ecc_enable_e
  wire :d1_e, width: 64
  wire :p1_e, width: 8
  wire :d2_e, width: 64
  wire :p2_e, width: 8
  wire :d3_e, width: 64
  wire :p3_e, width: 8
  wire :rs1_ne_e
  wire :rs1_parity_e
  wire :q1_e, width: 7
  wire :rs1_ce_e
  wire :rs1_ue_e
  wire :rs2_ne_e
  wire :rs2_parity_e
  wire :q2_e, width: 7
  wire :rs2_ce_e
  wire :rs2_ue_e
  wire :rs3_ce_e
  wire :rs3_parity_e
  wire :rs3_ue_e
  wire :q3_e, width: 7
  wire :check_e, width: 8
  wire :addr_e, width: 5
  wire :check_e_to_m_scanin
  wire :check_e_to_m_scanout
  wire :addr_e_to_m_scanin
  wire :addr_e_to_m_scanout
  wire :cecc_e
  wire :uecc_e
  wire :ecc_ecc_e
  wire :ecc_uecc_e
  wire :ecc_cecc_e
  wire :ce_ue_ecc_flops_scanin
  wire :ce_ue_ecc_flops_scanout
  wire :ecc_mask_b, width: 8
  wire :w_d, width: 64
  wire :w_p_b, width: 8
  wire :w2_d, width: 64
  wire :w2_p_w, width: 8
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :mbist_ff_din, width: 24
  wire :mbist_ff_dout, width: 24
  wire :debug_ff_din, width: 14
  wire :debug_ff_dout, width: 14
  wire :check_e_to_m_dout, width: 8
  wire :addr_e_to_m_dout, width: 5
  wire :ce_ue_ecc_flops_din, width: 3
  wire :ce_ue_ecc_flops_dout, width: 3
  wire :q1_e_0_0
  wire :q1_e_1_1
  wire :q1_e_2_2
  wire :q1_e_3_3
  wire :q1_e_4_4
  wire :q1_e_5_5
  wire :q1_e_6_6
  wire :q2_e_0_0
  wire :q2_e_1_1
  wire :q2_e_2_2
  wire :q2_e_3_3
  wire :q2_e_4_4
  wire :q2_e_5_5
  wire :q2_e_6_6
  wire :q3_e_0_0
  wire :q3_e_1_1
  wire :q3_e_2_2
  wire :q3_e_3_3
  wire :q3_e_4_4
  wire :q3_e_5_5
  wire :q3_e_6_6
  wire :w_p_b_0_0
  wire :w_p_b_1_1
  wire :w_p_b_2_2
  wire :w_p_b_3_3
  wire :w_p_b_4_4
  wire :w_p_b_5_5
  wire :w_p_b_6_6
  wire :w_p_b_7_7
  wire :w2_p_w_0_0
  wire :w2_p_w_1_1
  wire :w2_p_w_2_2
  wire :w2_p_w_3_3
  wire :w2_p_w_4_4
  wire :w2_p_w_5_5
  wire :w2_p_w_6_6
  wire :w2_p_w_7_7

  instance :clkgen_pm1, ExuEccCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm1, :l2clk]
  port :ect_tg_clken => [:clkgen_pm1, :l1en]
  port :pce_ov => [:clkgen_pm1, :pce_ov]
  port :stop => [:clkgen_pm1, :stop]
  port :se => [:clkgen_pm1, :se]
  port [:clkgen_pm1, :l1clk] => :l1clk_pm1

  instance :clkgen_pm2, ExuEccCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_pm2, :l2clk]
  port :ect_ex_emb_clken => [:clkgen_pm2, :l1en]
  port :pce_ov => [:clkgen_pm2, :pce_ov]
  port :stop => [:clkgen_pm2, :stop]
  port :se => [:clkgen_pm2, :se]
  port [:clkgen_pm2, :l1clk] => :l1clk_pm2

  instance :mbist_ff, ExuEccCtlMsffCtlMacroWidth24
  port :mbist_ff_din => [:mbist_ff, :din]
  port :l1clk_pm1 => [:mbist_ff, :l1clk]
  port :mbist_ff_scanin => [:mbist_ff, :scan_in]
  port :siclk => [:mbist_ff, :siclk]
  port :soclk => [:mbist_ff, :soclk]
  port [:mbist_ff, :dout] => :mbist_ff_dout
  port [:mbist_ff, :scan_out] => :mbist_ff_scanout

  instance :debug_ff, ExuEccCtlMsffCtlMacroWidth14
  port :debug_ff_din => [:debug_ff, :din]
  port :l1clk_pm1 => [:debug_ff, :l1clk]
  port :debug_ff_scanin => [:debug_ff, :scan_in]
  port :siclk => [:debug_ff, :siclk]
  port :soclk => [:debug_ff, :soclk]
  port [:debug_ff, :dout] => :debug_ff_dout
  port [:debug_ff, :scan_out] => :debug_ff_scanout

  instance :check_e_to_m, ExuEccCtlMsffCtlMacroWidth8
  port :check_e => [:check_e_to_m, :din]
  port :l1clk_pm2 => [:check_e_to_m, :l1clk]
  port :check_e_to_m_scanin => [:check_e_to_m, :scan_in]
  port :siclk => [:check_e_to_m, :siclk]
  port :soclk => [:check_e_to_m, :soclk]
  port [:check_e_to_m, :dout] => :check_e_to_m_dout
  port [:check_e_to_m, :scan_out] => :check_e_to_m_scanout

  instance :addr_e_to_m, ExuEccCtlMsffCtlMacroWidth5
  port :addr_e => [:addr_e_to_m, :din]
  port :l1clk_pm2 => [:addr_e_to_m, :l1clk]
  port :addr_e_to_m_scanin => [:addr_e_to_m, :scan_in]
  port :siclk => [:addr_e_to_m, :siclk]
  port :soclk => [:addr_e_to_m, :soclk]
  port [:addr_e_to_m, :dout] => :addr_e_to_m_dout
  port [:addr_e_to_m, :scan_out] => :addr_e_to_m_scanout

  instance :ce_ue_ecc_flops, ExuEccCtlMsffCtlMacroWidth3
  port :ce_ue_ecc_flops_din => [:ce_ue_ecc_flops, :din]
  port :l1clk_pm2 => [:ce_ue_ecc_flops, :l1clk]
  port :ce_ue_ecc_flops_scanin => [:ce_ue_ecc_flops, :scan_in]
  port :siclk => [:ce_ue_ecc_flops, :siclk]
  port :soclk => [:ce_ue_ecc_flops, :soclk]
  port [:ce_ue_ecc_flops, :dout] => :ce_ue_ecc_flops_dout
  port [:ce_ue_ecc_flops, :scan_out] => :ce_ue_ecc_flops_scanout

  instance :spares, ExuEccCtlSpareCtlMacroNum4
  port :l1clk_pm1 => [:spares, :l1clk]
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
    ecc_mask_en_in <= (lsu_asi_error_inject_b31 & lsu_asi_error_inject_b25)
    ecc_valid_e <= (dec_valid_e | (ect_two_cycle_m & (~dec_flush_m)))
    _ecc_enable_e_1 = ((((ecc_valid_e & cerer_irf_ff) & ceter_pscce_ff[0]) & (ect_tid_lth_e == lit(0, width: 2))) | (((ecc_valid_e & cerer_irf_ff) & ceter_pscce_ff[1]) & (ect_tid_lth_e == lit(1, width: 2))))
    _ecc_enable_e_2 = (_ecc_enable_e_1 | (((ecc_valid_e & cerer_irf_ff) & ceter_pscce_ff[2]) & (ect_tid_lth_e == lit(2, width: 2))))
    ecc_enable_e <= (_ecc_enable_e_2 | (((ecc_valid_e & cerer_irf_ff) & ceter_pscce_ff[3]) & (ect_tid_lth_e == lit(3, width: 2))))
    d1_e <= edp_rcc_data_e
    p1_e <= edp_rcc_ecc_e
    d2_e <= exu_rs2_data_e
    p2_e <= edp_rs2_ecc_e
    d3_e <= edp_rs3_data_e
    p3_e <= edp_rs3_ecc_e
    _rs1_ne_e_3 = (((((((rs1_parity_e | q1_e_6_6) | q1_e_5_5) | q1_e_4_4) | q1_e_3_3) | q1_e_2_2) | q1_e_1_1) | q1_e_0_0)
    rs1_ne_e <= ((~ect_rs1_valid_e) | (~_rs1_ne_e_3))
    rs1_ce_e <= (ect_rs1_valid_e & rs1_parity_e)
    rs1_ue_e <= ((ect_rs1_valid_e & (~rs1_parity_e)) & ((((((q1_e_6_6 | q1_e_5_5) | q1_e_4_4) | q1_e_3_3) | q1_e_2_2) | q1_e_1_1) | q1_e_0_0))
    _rs1_parity_e_4 = ((((((((d1_e[0] ^ d1_e[1]) ^ d1_e[2]) ^ d1_e[3]) ^ d1_e[4]) ^ d1_e[5]) ^ d1_e[6]) ^ d1_e[7]) ^ d1_e[8])
    _rs1_parity_e_5 = (((((((_rs1_parity_e_4 ^ d1_e[9]) ^ d1_e[10]) ^ d1_e[11]) ^ d1_e[12]) ^ d1_e[13]) ^ d1_e[14]) ^ d1_e[15])
    _rs1_parity_e_6 = (((((((_rs1_parity_e_5 ^ d1_e[16]) ^ d1_e[17]) ^ d1_e[18]) ^ d1_e[19]) ^ d1_e[20]) ^ d1_e[21]) ^ d1_e[22])
    _rs1_parity_e_7 = (((((((_rs1_parity_e_6 ^ d1_e[23]) ^ d1_e[24]) ^ d1_e[25]) ^ d1_e[26]) ^ d1_e[27]) ^ d1_e[28]) ^ d1_e[29])
    _rs1_parity_e_8 = (((((((_rs1_parity_e_7 ^ d1_e[30]) ^ d1_e[31]) ^ d1_e[32]) ^ d1_e[33]) ^ d1_e[34]) ^ d1_e[35]) ^ d1_e[36])
    _rs1_parity_e_9 = (((((((_rs1_parity_e_8 ^ d1_e[37]) ^ d1_e[38]) ^ d1_e[39]) ^ d1_e[40]) ^ d1_e[41]) ^ d1_e[42]) ^ d1_e[43])
    _rs1_parity_e_10 = (((((((_rs1_parity_e_9 ^ d1_e[44]) ^ d1_e[45]) ^ d1_e[46]) ^ d1_e[47]) ^ d1_e[48]) ^ d1_e[49]) ^ d1_e[50])
    _rs1_parity_e_11 = (((((((_rs1_parity_e_10 ^ d1_e[51]) ^ d1_e[52]) ^ d1_e[53]) ^ d1_e[54]) ^ d1_e[55]) ^ d1_e[56]) ^ d1_e[57])
    _rs1_parity_e_12 = (((((((_rs1_parity_e_11 ^ d1_e[58]) ^ d1_e[59]) ^ d1_e[60]) ^ d1_e[61]) ^ d1_e[62]) ^ d1_e[63]) ^ p1_e[0])
    rs1_parity_e <= (((((((_rs1_parity_e_12 ^ p1_e[1]) ^ p1_e[2]) ^ p1_e[3]) ^ p1_e[4]) ^ p1_e[5]) ^ p1_e[6]) ^ p1_e[7])
    _rs2_ne_e_13 = (((((((rs2_parity_e | q2_e_6_6) | q2_e_5_5) | q2_e_4_4) | q2_e_3_3) | q2_e_2_2) | q2_e_1_1) | q2_e_0_0)
    rs2_ne_e <= ((~ect_rs2_valid_e) | (~_rs2_ne_e_13))
    rs2_ce_e <= (ect_rs2_valid_e & rs2_parity_e)
    rs2_ue_e <= ((ect_rs2_valid_e & (~rs2_parity_e)) & ((((((q2_e_6_6 | q2_e_5_5) | q2_e_4_4) | q2_e_3_3) | q2_e_2_2) | q2_e_1_1) | q2_e_0_0))
    _rs2_parity_e_14 = ((((((((d2_e[0] ^ d2_e[1]) ^ d2_e[2]) ^ d2_e[3]) ^ d2_e[4]) ^ d2_e[5]) ^ d2_e[6]) ^ d2_e[7]) ^ d2_e[8])
    _rs2_parity_e_15 = (((((((_rs2_parity_e_14 ^ d2_e[9]) ^ d2_e[10]) ^ d2_e[11]) ^ d2_e[12]) ^ d2_e[13]) ^ d2_e[14]) ^ d2_e[15])
    _rs2_parity_e_16 = (((((((_rs2_parity_e_15 ^ d2_e[16]) ^ d2_e[17]) ^ d2_e[18]) ^ d2_e[19]) ^ d2_e[20]) ^ d2_e[21]) ^ d2_e[22])
    _rs2_parity_e_17 = (((((((_rs2_parity_e_16 ^ d2_e[23]) ^ d2_e[24]) ^ d2_e[25]) ^ d2_e[26]) ^ d2_e[27]) ^ d2_e[28]) ^ d2_e[29])
    _rs2_parity_e_18 = (((((((_rs2_parity_e_17 ^ d2_e[30]) ^ d2_e[31]) ^ d2_e[32]) ^ d2_e[33]) ^ d2_e[34]) ^ d2_e[35]) ^ d2_e[36])
    _rs2_parity_e_19 = (((((((_rs2_parity_e_18 ^ d2_e[37]) ^ d2_e[38]) ^ d2_e[39]) ^ d2_e[40]) ^ d2_e[41]) ^ d2_e[42]) ^ d2_e[43])
    _rs2_parity_e_20 = (((((((_rs2_parity_e_19 ^ d2_e[44]) ^ d2_e[45]) ^ d2_e[46]) ^ d2_e[47]) ^ d2_e[48]) ^ d2_e[49]) ^ d2_e[50])
    _rs2_parity_e_21 = (((((((_rs2_parity_e_20 ^ d2_e[51]) ^ d2_e[52]) ^ d2_e[53]) ^ d2_e[54]) ^ d2_e[55]) ^ d2_e[56]) ^ d2_e[57])
    _rs2_parity_e_22 = (((((((_rs2_parity_e_21 ^ d2_e[58]) ^ d2_e[59]) ^ d2_e[60]) ^ d2_e[61]) ^ d2_e[62]) ^ d2_e[63]) ^ p2_e[0])
    rs2_parity_e <= (((((((_rs2_parity_e_22 ^ p2_e[1]) ^ p2_e[2]) ^ p2_e[3]) ^ p2_e[4]) ^ p2_e[5]) ^ p2_e[6]) ^ p2_e[7])
    rs3_ce_e <= (ect_rs3_valid_e & rs3_parity_e)
    rs3_ue_e <= ((ect_rs3_valid_e & (~rs3_parity_e)) & ((((((q3_e_6_6 | q3_e_5_5) | q3_e_4_4) | q3_e_3_3) | q3_e_2_2) | q3_e_1_1) | q3_e_0_0))
    _rs3_parity_e_23 = ((((((((d3_e[0] ^ d3_e[1]) ^ d3_e[2]) ^ d3_e[3]) ^ d3_e[4]) ^ d3_e[5]) ^ d3_e[6]) ^ d3_e[7]) ^ d3_e[8])
    _rs3_parity_e_24 = (((((((_rs3_parity_e_23 ^ d3_e[9]) ^ d3_e[10]) ^ d3_e[11]) ^ d3_e[12]) ^ d3_e[13]) ^ d3_e[14]) ^ d3_e[15])
    _rs3_parity_e_25 = (((((((_rs3_parity_e_24 ^ d3_e[16]) ^ d3_e[17]) ^ d3_e[18]) ^ d3_e[19]) ^ d3_e[20]) ^ d3_e[21]) ^ d3_e[22])
    _rs3_parity_e_26 = (((((((_rs3_parity_e_25 ^ d3_e[23]) ^ d3_e[24]) ^ d3_e[25]) ^ d3_e[26]) ^ d3_e[27]) ^ d3_e[28]) ^ d3_e[29])
    _rs3_parity_e_27 = (((((((_rs3_parity_e_26 ^ d3_e[30]) ^ d3_e[31]) ^ d3_e[32]) ^ d3_e[33]) ^ d3_e[34]) ^ d3_e[35]) ^ d3_e[36])
    _rs3_parity_e_28 = (((((((_rs3_parity_e_27 ^ d3_e[37]) ^ d3_e[38]) ^ d3_e[39]) ^ d3_e[40]) ^ d3_e[41]) ^ d3_e[42]) ^ d3_e[43])
    _rs3_parity_e_29 = (((((((_rs3_parity_e_28 ^ d3_e[44]) ^ d3_e[45]) ^ d3_e[46]) ^ d3_e[47]) ^ d3_e[48]) ^ d3_e[49]) ^ d3_e[50])
    _rs3_parity_e_30 = (((((((_rs3_parity_e_29 ^ d3_e[51]) ^ d3_e[52]) ^ d3_e[53]) ^ d3_e[54]) ^ d3_e[55]) ^ d3_e[56]) ^ d3_e[57])
    _rs3_parity_e_31 = (((((((_rs3_parity_e_30 ^ d3_e[58]) ^ d3_e[59]) ^ d3_e[60]) ^ d3_e[61]) ^ d3_e[62]) ^ d3_e[63]) ^ p3_e[0])
    rs3_parity_e <= (((((((_rs3_parity_e_31 ^ p3_e[1]) ^ p3_e[2]) ^ p3_e[3]) ^ p3_e[4]) ^ p3_e[5]) ^ p3_e[6]) ^ p3_e[7])
    _check_e_32 = (((~rs1_ne_e).replicate(8) & cat(rs1_parity_e, q1_e)) | ((rs1_ne_e & (~rs2_ne_e)).replicate(8) & cat(rs2_parity_e, q2_e)))
    check_e <= (_check_e_32 | ((rs1_ne_e & rs2_ne_e).replicate(8) & cat(rs3_parity_e, q3_e)))
    _addr_e_33 = (((~rs1_ne_e).replicate(5) & ect_rs1_addr_e) | ((rs1_ne_e & (~rs2_ne_e)).replicate(5) & ect_rs2_addr_e))
    addr_e <= (_addr_e_33 | ((rs1_ne_e & rs2_ne_e).replicate(5) & ect_rs3_addr_e))
    cecc_e <= ((rs1_ce_e | (rs1_ne_e & rs2_ce_e)) | ((rs1_ne_e & rs2_ne_e) & rs3_ce_e))
    uecc_e <= ((rs1_ue_e | (rs1_ne_e & rs2_ue_e)) | ((rs1_ne_e & rs2_ne_e) & rs3_ue_e))
    ecc_ecc_e <= (ecc_enable_e & (uecc_e | cecc_e))
    ecc_uecc_e <= (ecc_enable_e & uecc_e)
    ecc_cecc_e <= (ecc_enable_e & cecc_e)
    ecc_mask_b <= (ecc_mask_en_ff.replicate(8) & ecc_mask_data_ff)
    w_d <= edp_rd_ff_w
    ecc_w_synd_w <= (((~ect_mbist_sel).replicate(8) & w_p_b) | (ect_mbist_sel.replicate(8) & mbi_write_data_p2))
    w2_d <= edp_rd_ff_w2
    ecc_w2_synd_w2 <= w2_p_w
    mbist_ff_scanin <= scan_in
    debug_ff_scanin <= mbist_ff_scanout
    check_e_to_m_scanin <= debug_ff_scanout
    addr_e_to_m_scanin <= check_e_to_m_scanout
    ce_ue_ecc_flops_scanin <= addr_e_to_m_scanout
    spares_scanin <= ce_ue_ecc_flops_scanout
    scan_out <= spares_scanout
    mbist_ff_din <= cat(mbi_write_data_p1, mbi_write_data_p2, mbi_write_data_p3)
    ecc_mbist_write_data_p4 <= mbist_ff_dout[7..0]
    mbi_write_data_p3 <= mbist_ff_dout[15..8]
    mbi_write_data_p2 <= mbist_ff_dout[23..16]
    debug_ff_din <= cat(tlu_cerer_irf, tlu_ceter_pscce, lsu_asi_error_inject, ecc_mask_en_in)
    ecc_mask_en_ff <= debug_ff_dout[0]
    ecc_mask_data_ff <= debug_ff_dout[8..1]
    ceter_pscce_ff <= debug_ff_dout[12..9]
    cerer_irf_ff <= debug_ff_dout[13]
    exu_ecc_check_m <= check_e_to_m_dout
    exu_ecc_addr_m <= addr_e_to_m_dout
    ce_ue_ecc_flops_din <= cat(ecc_ecc_e, ecc_cecc_e, ecc_uecc_e)
    exu_uecc_m <= ce_ue_ecc_flops_dout[0]
    exu_cecc_m <= ce_ue_ecc_flops_dout[1]
    exu_ecc_m <= ce_ue_ecc_flops_dout[2]
    _q1_e_0_0_34 = ((((((((d1_e[0] ^ d1_e[1]) ^ d1_e[3]) ^ d1_e[4]) ^ d1_e[6]) ^ d1_e[8]) ^ d1_e[10]) ^ d1_e[11]) ^ d1_e[13])
    _q1_e_0_0_35 = (((((((_q1_e_0_0_34 ^ d1_e[15]) ^ d1_e[17]) ^ d1_e[19]) ^ d1_e[21]) ^ d1_e[23]) ^ d1_e[25]) ^ d1_e[26])
    _q1_e_0_0_36 = (((((((_q1_e_0_0_35 ^ d1_e[28]) ^ d1_e[30]) ^ d1_e[32]) ^ d1_e[34]) ^ d1_e[36]) ^ d1_e[38]) ^ d1_e[40])
    _q1_e_0_0_37 = (((((((_q1_e_0_0_36 ^ d1_e[42]) ^ d1_e[44]) ^ d1_e[46]) ^ d1_e[48]) ^ d1_e[50]) ^ d1_e[52]) ^ d1_e[54])
    q1_e_0_0 <= ((((((_q1_e_0_0_37 ^ d1_e[56]) ^ d1_e[57]) ^ d1_e[59]) ^ d1_e[61]) ^ d1_e[63]) ^ p1_e[0])
    _q1_e_1_1_38 = ((((((((d1_e[0] ^ d1_e[2]) ^ d1_e[3]) ^ d1_e[5]) ^ d1_e[6]) ^ d1_e[9]) ^ d1_e[10]) ^ d1_e[12]) ^ d1_e[13])
    _q1_e_1_1_39 = (((((((_q1_e_1_1_38 ^ d1_e[16]) ^ d1_e[17]) ^ d1_e[20]) ^ d1_e[21]) ^ d1_e[24]) ^ d1_e[25]) ^ d1_e[27])
    _q1_e_1_1_40 = (((((((_q1_e_1_1_39 ^ d1_e[28]) ^ d1_e[31]) ^ d1_e[32]) ^ d1_e[35]) ^ d1_e[36]) ^ d1_e[39]) ^ d1_e[40])
    _q1_e_1_1_41 = (((((((_q1_e_1_1_40 ^ d1_e[43]) ^ d1_e[44]) ^ d1_e[47]) ^ d1_e[48]) ^ d1_e[51]) ^ d1_e[52]) ^ d1_e[55])
    q1_e_1_1 <= ((((((_q1_e_1_1_41 ^ d1_e[56]) ^ d1_e[58]) ^ d1_e[59]) ^ d1_e[62]) ^ d1_e[63]) ^ p1_e[1])
    _q1_e_2_2_42 = ((((((((d1_e[1] ^ d1_e[2]) ^ d1_e[3]) ^ d1_e[7]) ^ d1_e[8]) ^ d1_e[9]) ^ d1_e[10]) ^ d1_e[14]) ^ d1_e[15])
    _q1_e_2_2_43 = (((((((_q1_e_2_2_42 ^ d1_e[16]) ^ d1_e[17]) ^ d1_e[22]) ^ d1_e[23]) ^ d1_e[24]) ^ d1_e[25]) ^ d1_e[29])
    _q1_e_2_2_44 = (((((((_q1_e_2_2_43 ^ d1_e[30]) ^ d1_e[31]) ^ d1_e[32]) ^ d1_e[37]) ^ d1_e[38]) ^ d1_e[39]) ^ d1_e[40])
    _q1_e_2_2_45 = (((((((_q1_e_2_2_44 ^ d1_e[45]) ^ d1_e[46]) ^ d1_e[47]) ^ d1_e[48]) ^ d1_e[53]) ^ d1_e[54]) ^ d1_e[55])
    q1_e_2_2 <= ((((((_q1_e_2_2_45 ^ d1_e[56]) ^ d1_e[60]) ^ d1_e[61]) ^ d1_e[62]) ^ d1_e[63]) ^ p1_e[2])
    _q1_e_3_3_46 = ((((((((d1_e[4] ^ d1_e[5]) ^ d1_e[6]) ^ d1_e[7]) ^ d1_e[8]) ^ d1_e[9]) ^ d1_e[10]) ^ d1_e[18]) ^ d1_e[19])
    _q1_e_3_3_47 = (((((((_q1_e_3_3_46 ^ d1_e[20]) ^ d1_e[21]) ^ d1_e[22]) ^ d1_e[23]) ^ d1_e[24]) ^ d1_e[25]) ^ d1_e[33])
    _q1_e_3_3_48 = (((((((_q1_e_3_3_47 ^ d1_e[34]) ^ d1_e[35]) ^ d1_e[36]) ^ d1_e[37]) ^ d1_e[38]) ^ d1_e[39]) ^ d1_e[40])
    _q1_e_3_3_49 = (((((((_q1_e_3_3_48 ^ d1_e[49]) ^ d1_e[50]) ^ d1_e[51]) ^ d1_e[52]) ^ d1_e[53]) ^ d1_e[54]) ^ d1_e[55])
    q1_e_3_3 <= ((_q1_e_3_3_49 ^ d1_e[56]) ^ p1_e[3])
    _q1_e_4_4_50 = (((((((d1_e[11] ^ d1_e[12]) ^ d1_e[13]) ^ d1_e[14]) ^ d1_e[15]) ^ d1_e[16]) ^ d1_e[17]) ^ d1_e[18])
    _q1_e_4_4_51 = (((((((_q1_e_4_4_50 ^ d1_e[19]) ^ d1_e[20]) ^ d1_e[21]) ^ d1_e[22]) ^ d1_e[23]) ^ d1_e[24]) ^ d1_e[25])
    _q1_e_4_4_52 = (((((((_q1_e_4_4_51 ^ d1_e[41]) ^ d1_e[42]) ^ d1_e[43]) ^ d1_e[44]) ^ d1_e[45]) ^ d1_e[46]) ^ d1_e[47])
    _q1_e_4_4_53 = (((((((_q1_e_4_4_52 ^ d1_e[48]) ^ d1_e[49]) ^ d1_e[50]) ^ d1_e[51]) ^ d1_e[52]) ^ d1_e[53]) ^ d1_e[54])
    q1_e_4_4 <= (((_q1_e_4_4_53 ^ d1_e[55]) ^ d1_e[56]) ^ p1_e[4])
    _q1_e_5_5_54 = (((((((d1_e[26] ^ d1_e[27]) ^ d1_e[28]) ^ d1_e[29]) ^ d1_e[30]) ^ d1_e[31]) ^ d1_e[32]) ^ d1_e[33])
    _q1_e_5_5_55 = (((((((_q1_e_5_5_54 ^ d1_e[34]) ^ d1_e[35]) ^ d1_e[36]) ^ d1_e[37]) ^ d1_e[38]) ^ d1_e[39]) ^ d1_e[40])
    _q1_e_5_5_56 = (((((((_q1_e_5_5_55 ^ d1_e[41]) ^ d1_e[42]) ^ d1_e[43]) ^ d1_e[44]) ^ d1_e[45]) ^ d1_e[46]) ^ d1_e[47])
    _q1_e_5_5_57 = (((((((_q1_e_5_5_56 ^ d1_e[48]) ^ d1_e[49]) ^ d1_e[50]) ^ d1_e[51]) ^ d1_e[52]) ^ d1_e[53]) ^ d1_e[54])
    q1_e_5_5 <= (((_q1_e_5_5_57 ^ d1_e[55]) ^ d1_e[56]) ^ p1_e[5])
    q1_e_6_6 <= (((((((d1_e[57] ^ d1_e[58]) ^ d1_e[59]) ^ d1_e[60]) ^ d1_e[61]) ^ d1_e[62]) ^ d1_e[63]) ^ p1_e[6])
    q1_e <= cat(q1_e_6_6, q1_e_5_5, q1_e_4_4, q1_e_3_3, q1_e_2_2, q1_e_1_1, q1_e_0_0)
    _q2_e_0_0_58 = ((((((((d2_e[0] ^ d2_e[1]) ^ d2_e[3]) ^ d2_e[4]) ^ d2_e[6]) ^ d2_e[8]) ^ d2_e[10]) ^ d2_e[11]) ^ d2_e[13])
    _q2_e_0_0_59 = (((((((_q2_e_0_0_58 ^ d2_e[15]) ^ d2_e[17]) ^ d2_e[19]) ^ d2_e[21]) ^ d2_e[23]) ^ d2_e[25]) ^ d2_e[26])
    _q2_e_0_0_60 = (((((((_q2_e_0_0_59 ^ d2_e[28]) ^ d2_e[30]) ^ d2_e[32]) ^ d2_e[34]) ^ d2_e[36]) ^ d2_e[38]) ^ d2_e[40])
    _q2_e_0_0_61 = (((((((_q2_e_0_0_60 ^ d2_e[42]) ^ d2_e[44]) ^ d2_e[46]) ^ d2_e[48]) ^ d2_e[50]) ^ d2_e[52]) ^ d2_e[54])
    q2_e_0_0 <= ((((((_q2_e_0_0_61 ^ d2_e[56]) ^ d2_e[57]) ^ d2_e[59]) ^ d2_e[61]) ^ d2_e[63]) ^ p2_e[0])
    _q2_e_1_1_62 = ((((((((d2_e[0] ^ d2_e[2]) ^ d2_e[3]) ^ d2_e[5]) ^ d2_e[6]) ^ d2_e[9]) ^ d2_e[10]) ^ d2_e[12]) ^ d2_e[13])
    _q2_e_1_1_63 = (((((((_q2_e_1_1_62 ^ d2_e[16]) ^ d2_e[17]) ^ d2_e[20]) ^ d2_e[21]) ^ d2_e[24]) ^ d2_e[25]) ^ d2_e[27])
    _q2_e_1_1_64 = (((((((_q2_e_1_1_63 ^ d2_e[28]) ^ d2_e[31]) ^ d2_e[32]) ^ d2_e[35]) ^ d2_e[36]) ^ d2_e[39]) ^ d2_e[40])
    _q2_e_1_1_65 = (((((((_q2_e_1_1_64 ^ d2_e[43]) ^ d2_e[44]) ^ d2_e[47]) ^ d2_e[48]) ^ d2_e[51]) ^ d2_e[52]) ^ d2_e[55])
    q2_e_1_1 <= ((((((_q2_e_1_1_65 ^ d2_e[56]) ^ d2_e[58]) ^ d2_e[59]) ^ d2_e[62]) ^ d2_e[63]) ^ p2_e[1])
    _q2_e_2_2_66 = ((((((((d2_e[1] ^ d2_e[2]) ^ d2_e[3]) ^ d2_e[7]) ^ d2_e[8]) ^ d2_e[9]) ^ d2_e[10]) ^ d2_e[14]) ^ d2_e[15])
    _q2_e_2_2_67 = (((((((_q2_e_2_2_66 ^ d2_e[16]) ^ d2_e[17]) ^ d2_e[22]) ^ d2_e[23]) ^ d2_e[24]) ^ d2_e[25]) ^ d2_e[29])
    _q2_e_2_2_68 = (((((((_q2_e_2_2_67 ^ d2_e[30]) ^ d2_e[31]) ^ d2_e[32]) ^ d2_e[37]) ^ d2_e[38]) ^ d2_e[39]) ^ d2_e[40])
    _q2_e_2_2_69 = (((((((_q2_e_2_2_68 ^ d2_e[45]) ^ d2_e[46]) ^ d2_e[47]) ^ d2_e[48]) ^ d2_e[53]) ^ d2_e[54]) ^ d2_e[55])
    q2_e_2_2 <= ((((((_q2_e_2_2_69 ^ d2_e[56]) ^ d2_e[60]) ^ d2_e[61]) ^ d2_e[62]) ^ d2_e[63]) ^ p2_e[2])
    _q2_e_3_3_70 = ((((((((d2_e[4] ^ d2_e[5]) ^ d2_e[6]) ^ d2_e[7]) ^ d2_e[8]) ^ d2_e[9]) ^ d2_e[10]) ^ d2_e[18]) ^ d2_e[19])
    _q2_e_3_3_71 = (((((((_q2_e_3_3_70 ^ d2_e[20]) ^ d2_e[21]) ^ d2_e[22]) ^ d2_e[23]) ^ d2_e[24]) ^ d2_e[25]) ^ d2_e[33])
    _q2_e_3_3_72 = (((((((_q2_e_3_3_71 ^ d2_e[34]) ^ d2_e[35]) ^ d2_e[36]) ^ d2_e[37]) ^ d2_e[38]) ^ d2_e[39]) ^ d2_e[40])
    _q2_e_3_3_73 = (((((((_q2_e_3_3_72 ^ d2_e[49]) ^ d2_e[50]) ^ d2_e[51]) ^ d2_e[52]) ^ d2_e[53]) ^ d2_e[54]) ^ d2_e[55])
    q2_e_3_3 <= ((_q2_e_3_3_73 ^ d2_e[56]) ^ p2_e[3])
    _q2_e_4_4_74 = (((((((d2_e[11] ^ d2_e[12]) ^ d2_e[13]) ^ d2_e[14]) ^ d2_e[15]) ^ d2_e[16]) ^ d2_e[17]) ^ d2_e[18])
    _q2_e_4_4_75 = (((((((_q2_e_4_4_74 ^ d2_e[19]) ^ d2_e[20]) ^ d2_e[21]) ^ d2_e[22]) ^ d2_e[23]) ^ d2_e[24]) ^ d2_e[25])
    _q2_e_4_4_76 = (((((((_q2_e_4_4_75 ^ d2_e[41]) ^ d2_e[42]) ^ d2_e[43]) ^ d2_e[44]) ^ d2_e[45]) ^ d2_e[46]) ^ d2_e[47])
    _q2_e_4_4_77 = (((((((_q2_e_4_4_76 ^ d2_e[48]) ^ d2_e[49]) ^ d2_e[50]) ^ d2_e[51]) ^ d2_e[52]) ^ d2_e[53]) ^ d2_e[54])
    q2_e_4_4 <= (((_q2_e_4_4_77 ^ d2_e[55]) ^ d2_e[56]) ^ p2_e[4])
    _q2_e_5_5_78 = (((((((d2_e[26] ^ d2_e[27]) ^ d2_e[28]) ^ d2_e[29]) ^ d2_e[30]) ^ d2_e[31]) ^ d2_e[32]) ^ d2_e[33])
    _q2_e_5_5_79 = (((((((_q2_e_5_5_78 ^ d2_e[34]) ^ d2_e[35]) ^ d2_e[36]) ^ d2_e[37]) ^ d2_e[38]) ^ d2_e[39]) ^ d2_e[40])
    _q2_e_5_5_80 = (((((((_q2_e_5_5_79 ^ d2_e[41]) ^ d2_e[42]) ^ d2_e[43]) ^ d2_e[44]) ^ d2_e[45]) ^ d2_e[46]) ^ d2_e[47])
    _q2_e_5_5_81 = (((((((_q2_e_5_5_80 ^ d2_e[48]) ^ d2_e[49]) ^ d2_e[50]) ^ d2_e[51]) ^ d2_e[52]) ^ d2_e[53]) ^ d2_e[54])
    q2_e_5_5 <= (((_q2_e_5_5_81 ^ d2_e[55]) ^ d2_e[56]) ^ p2_e[5])
    q2_e_6_6 <= (((((((d2_e[57] ^ d2_e[58]) ^ d2_e[59]) ^ d2_e[60]) ^ d2_e[61]) ^ d2_e[62]) ^ d2_e[63]) ^ p2_e[6])
    q2_e <= cat(q2_e_6_6, q2_e_5_5, q2_e_4_4, q2_e_3_3, q2_e_2_2, q2_e_1_1, q2_e_0_0)
    _q3_e_0_0_82 = ((((((((d3_e[0] ^ d3_e[1]) ^ d3_e[3]) ^ d3_e[4]) ^ d3_e[6]) ^ d3_e[8]) ^ d3_e[10]) ^ d3_e[11]) ^ d3_e[13])
    _q3_e_0_0_83 = (((((((_q3_e_0_0_82 ^ d3_e[15]) ^ d3_e[17]) ^ d3_e[19]) ^ d3_e[21]) ^ d3_e[23]) ^ d3_e[25]) ^ d3_e[26])
    _q3_e_0_0_84 = (((((((_q3_e_0_0_83 ^ d3_e[28]) ^ d3_e[30]) ^ d3_e[32]) ^ d3_e[34]) ^ d3_e[36]) ^ d3_e[38]) ^ d3_e[40])
    _q3_e_0_0_85 = (((((((_q3_e_0_0_84 ^ d3_e[42]) ^ d3_e[44]) ^ d3_e[46]) ^ d3_e[48]) ^ d3_e[50]) ^ d3_e[52]) ^ d3_e[54])
    q3_e_0_0 <= ((((((_q3_e_0_0_85 ^ d3_e[56]) ^ d3_e[57]) ^ d3_e[59]) ^ d3_e[61]) ^ d3_e[63]) ^ p3_e[0])
    _q3_e_1_1_86 = ((((((((d3_e[0] ^ d3_e[2]) ^ d3_e[3]) ^ d3_e[5]) ^ d3_e[6]) ^ d3_e[9]) ^ d3_e[10]) ^ d3_e[12]) ^ d3_e[13])
    _q3_e_1_1_87 = (((((((_q3_e_1_1_86 ^ d3_e[16]) ^ d3_e[17]) ^ d3_e[20]) ^ d3_e[21]) ^ d3_e[24]) ^ d3_e[25]) ^ d3_e[27])
    _q3_e_1_1_88 = (((((((_q3_e_1_1_87 ^ d3_e[28]) ^ d3_e[31]) ^ d3_e[32]) ^ d3_e[35]) ^ d3_e[36]) ^ d3_e[39]) ^ d3_e[40])
    _q3_e_1_1_89 = (((((((_q3_e_1_1_88 ^ d3_e[43]) ^ d3_e[44]) ^ d3_e[47]) ^ d3_e[48]) ^ d3_e[51]) ^ d3_e[52]) ^ d3_e[55])
    q3_e_1_1 <= ((((((_q3_e_1_1_89 ^ d3_e[56]) ^ d3_e[58]) ^ d3_e[59]) ^ d3_e[62]) ^ d3_e[63]) ^ p3_e[1])
    _q3_e_2_2_90 = ((((((((d3_e[1] ^ d3_e[2]) ^ d3_e[3]) ^ d3_e[7]) ^ d3_e[8]) ^ d3_e[9]) ^ d3_e[10]) ^ d3_e[14]) ^ d3_e[15])
    _q3_e_2_2_91 = (((((((_q3_e_2_2_90 ^ d3_e[16]) ^ d3_e[17]) ^ d3_e[22]) ^ d3_e[23]) ^ d3_e[24]) ^ d3_e[25]) ^ d3_e[29])
    _q3_e_2_2_92 = (((((((_q3_e_2_2_91 ^ d3_e[30]) ^ d3_e[31]) ^ d3_e[32]) ^ d3_e[37]) ^ d3_e[38]) ^ d3_e[39]) ^ d3_e[40])
    _q3_e_2_2_93 = (((((((_q3_e_2_2_92 ^ d3_e[45]) ^ d3_e[46]) ^ d3_e[47]) ^ d3_e[48]) ^ d3_e[53]) ^ d3_e[54]) ^ d3_e[55])
    q3_e_2_2 <= ((((((_q3_e_2_2_93 ^ d3_e[56]) ^ d3_e[60]) ^ d3_e[61]) ^ d3_e[62]) ^ d3_e[63]) ^ p3_e[2])
    _q3_e_3_3_94 = ((((((((d3_e[4] ^ d3_e[5]) ^ d3_e[6]) ^ d3_e[7]) ^ d3_e[8]) ^ d3_e[9]) ^ d3_e[10]) ^ d3_e[18]) ^ d3_e[19])
    _q3_e_3_3_95 = (((((((_q3_e_3_3_94 ^ d3_e[20]) ^ d3_e[21]) ^ d3_e[22]) ^ d3_e[23]) ^ d3_e[24]) ^ d3_e[25]) ^ d3_e[33])
    _q3_e_3_3_96 = (((((((_q3_e_3_3_95 ^ d3_e[34]) ^ d3_e[35]) ^ d3_e[36]) ^ d3_e[37]) ^ d3_e[38]) ^ d3_e[39]) ^ d3_e[40])
    _q3_e_3_3_97 = (((((((_q3_e_3_3_96 ^ d3_e[49]) ^ d3_e[50]) ^ d3_e[51]) ^ d3_e[52]) ^ d3_e[53]) ^ d3_e[54]) ^ d3_e[55])
    q3_e_3_3 <= ((_q3_e_3_3_97 ^ d3_e[56]) ^ p3_e[3])
    _q3_e_4_4_98 = (((((((d3_e[11] ^ d3_e[12]) ^ d3_e[13]) ^ d3_e[14]) ^ d3_e[15]) ^ d3_e[16]) ^ d3_e[17]) ^ d3_e[18])
    _q3_e_4_4_99 = (((((((_q3_e_4_4_98 ^ d3_e[19]) ^ d3_e[20]) ^ d3_e[21]) ^ d3_e[22]) ^ d3_e[23]) ^ d3_e[24]) ^ d3_e[25])
    _q3_e_4_4_100 = (((((((_q3_e_4_4_99 ^ d3_e[41]) ^ d3_e[42]) ^ d3_e[43]) ^ d3_e[44]) ^ d3_e[45]) ^ d3_e[46]) ^ d3_e[47])
    _q3_e_4_4_101 = (((((((_q3_e_4_4_100 ^ d3_e[48]) ^ d3_e[49]) ^ d3_e[50]) ^ d3_e[51]) ^ d3_e[52]) ^ d3_e[53]) ^ d3_e[54])
    q3_e_4_4 <= (((_q3_e_4_4_101 ^ d3_e[55]) ^ d3_e[56]) ^ p3_e[4])
    _q3_e_5_5_102 = (((((((d3_e[26] ^ d3_e[27]) ^ d3_e[28]) ^ d3_e[29]) ^ d3_e[30]) ^ d3_e[31]) ^ d3_e[32]) ^ d3_e[33])
    _q3_e_5_5_103 = (((((((_q3_e_5_5_102 ^ d3_e[34]) ^ d3_e[35]) ^ d3_e[36]) ^ d3_e[37]) ^ d3_e[38]) ^ d3_e[39]) ^ d3_e[40])
    _q3_e_5_5_104 = (((((((_q3_e_5_5_103 ^ d3_e[41]) ^ d3_e[42]) ^ d3_e[43]) ^ d3_e[44]) ^ d3_e[45]) ^ d3_e[46]) ^ d3_e[47])
    _q3_e_5_5_105 = (((((((_q3_e_5_5_104 ^ d3_e[48]) ^ d3_e[49]) ^ d3_e[50]) ^ d3_e[51]) ^ d3_e[52]) ^ d3_e[53]) ^ d3_e[54])
    q3_e_5_5 <= (((_q3_e_5_5_105 ^ d3_e[55]) ^ d3_e[56]) ^ p3_e[5])
    q3_e_6_6 <= (((((((d3_e[57] ^ d3_e[58]) ^ d3_e[59]) ^ d3_e[60]) ^ d3_e[61]) ^ d3_e[62]) ^ d3_e[63]) ^ p3_e[6])
    q3_e <= cat(q3_e_6_6, q3_e_5_5, q3_e_4_4, q3_e_3_3, q3_e_2_2, q3_e_1_1, q3_e_0_0)
    _w_p_b_0_0_106 = ((((w_d[0] ^ w_d[1]) ^ (w_d[3] ^ w_d[4])) ^ ((w_d[6] ^ w_d[8]) ^ (w_d[10] ^ w_d[11]))) ^ ((w_d[13] ^ w_d[15]) ^ (w_d[17] ^ w_d[19])))
    _w_p_b_0_0_107 = ((_w_p_b_0_0_106 ^ ((w_d[21] ^ w_d[23]) ^ (w_d[25] ^ w_d[26]))) ^ ((w_d[28] ^ w_d[30]) ^ (w_d[32] ^ w_d[34])))
    _w_p_b_0_0_108 = ((_w_p_b_0_0_107 ^ ((w_d[36] ^ w_d[38]) ^ (w_d[40] ^ w_d[42]))) ^ ((w_d[44] ^ w_d[46]) ^ (w_d[48] ^ w_d[50])))
    w_p_b_0_0 <= ((_w_p_b_0_0_108 ^ ((w_d[52] ^ w_d[54]) ^ (w_d[56] ^ w_d[57]))) ^ ((w_d[59] ^ w_d[61]) ^ (w_d[63] ^ ecc_mask_b[0])))
    _w_p_b_1_1_109 = ((((w_d[0] ^ w_d[2]) ^ (w_d[3] ^ w_d[5])) ^ ((w_d[6] ^ w_d[9]) ^ (w_d[10] ^ w_d[12]))) ^ ((w_d[13] ^ w_d[16]) ^ (w_d[17] ^ w_d[20])))
    _w_p_b_1_1_110 = ((_w_p_b_1_1_109 ^ ((w_d[21] ^ w_d[24]) ^ (w_d[25] ^ w_d[27]))) ^ ((w_d[28] ^ w_d[31]) ^ (w_d[32] ^ w_d[35])))
    _w_p_b_1_1_111 = ((_w_p_b_1_1_110 ^ ((w_d[36] ^ w_d[39]) ^ (w_d[40] ^ w_d[43]))) ^ ((w_d[44] ^ w_d[47]) ^ (w_d[48] ^ w_d[51])))
    w_p_b_1_1 <= ((_w_p_b_1_1_111 ^ ((w_d[52] ^ w_d[55]) ^ (w_d[56] ^ w_d[58]))) ^ ((w_d[59] ^ w_d[62]) ^ (w_d[63] ^ ecc_mask_b[1])))
    _w_p_b_2_2_112 = ((((w_d[1] ^ w_d[2]) ^ (w_d[3] ^ w_d[7])) ^ ((w_d[8] ^ w_d[9]) ^ (w_d[10] ^ w_d[14]))) ^ ((w_d[15] ^ w_d[16]) ^ (w_d[17] ^ w_d[22])))
    _w_p_b_2_2_113 = ((_w_p_b_2_2_112 ^ ((w_d[23] ^ w_d[24]) ^ (w_d[25] ^ w_d[29]))) ^ ((w_d[30] ^ w_d[31]) ^ (w_d[32] ^ w_d[37])))
    _w_p_b_2_2_114 = ((_w_p_b_2_2_113 ^ ((w_d[38] ^ w_d[39]) ^ (w_d[40] ^ w_d[45]))) ^ ((w_d[46] ^ w_d[47]) ^ (w_d[48] ^ w_d[53])))
    w_p_b_2_2 <= ((_w_p_b_2_2_114 ^ ((w_d[54] ^ w_d[55]) ^ (w_d[56] ^ w_d[60]))) ^ ((w_d[61] ^ w_d[62]) ^ (w_d[63] ^ ecc_mask_b[2])))
    _w_p_b_3_3_115 = ((((w_d[4] ^ w_d[5]) ^ (w_d[6] ^ w_d[7])) ^ ((w_d[8] ^ w_d[9]) ^ (w_d[10] ^ w_d[18]))) ^ ((w_d[19] ^ w_d[20]) ^ (w_d[21] ^ w_d[22])))
    _w_p_b_3_3_116 = ((_w_p_b_3_3_115 ^ ((w_d[23] ^ w_d[24]) ^ (w_d[25] ^ w_d[33]))) ^ ((w_d[34] ^ w_d[35]) ^ (w_d[36] ^ w_d[37])))
    _w_p_b_3_3_117 = ((_w_p_b_3_3_116 ^ ((w_d[38] ^ w_d[39]) ^ (w_d[40] ^ w_d[49]))) ^ ((w_d[50] ^ w_d[51]) ^ (w_d[52] ^ w_d[53])))
    w_p_b_3_3 <= (_w_p_b_3_3_117 ^ ((w_d[54] ^ w_d[55]) ^ (w_d[56] ^ ecc_mask_b[3])))
    _w_p_b_4_4_118 = ((((w_d[11] ^ w_d[12]) ^ (w_d[13] ^ w_d[14])) ^ ((w_d[15] ^ w_d[16]) ^ (w_d[17] ^ w_d[18]))) ^ ((w_d[19] ^ w_d[20]) ^ (w_d[21] ^ w_d[22])))
    _w_p_b_4_4_119 = ((_w_p_b_4_4_118 ^ ((w_d[23] ^ w_d[24]) ^ (w_d[25] ^ w_d[41]))) ^ ((w_d[42] ^ w_d[43]) ^ (w_d[44] ^ w_d[45])))
    _w_p_b_4_4_120 = ((_w_p_b_4_4_119 ^ ((w_d[46] ^ w_d[47]) ^ (w_d[48] ^ w_d[49]))) ^ ((w_d[50] ^ w_d[51]) ^ (w_d[52] ^ w_d[53])))
    w_p_b_4_4 <= (_w_p_b_4_4_120 ^ ((w_d[54] ^ w_d[55]) ^ (w_d[56] ^ ecc_mask_b[4])))
    _w_p_b_5_5_121 = ((((w_d[26] ^ w_d[27]) ^ (w_d[28] ^ w_d[29])) ^ ((w_d[30] ^ w_d[31]) ^ (w_d[32] ^ w_d[33]))) ^ ((w_d[34] ^ w_d[35]) ^ (w_d[36] ^ w_d[37])))
    _w_p_b_5_5_122 = ((_w_p_b_5_5_121 ^ ((w_d[38] ^ w_d[39]) ^ (w_d[40] ^ w_d[41]))) ^ ((w_d[42] ^ w_d[43]) ^ (w_d[44] ^ w_d[45])))
    _w_p_b_5_5_123 = ((_w_p_b_5_5_122 ^ ((w_d[46] ^ w_d[47]) ^ (w_d[48] ^ w_d[49]))) ^ ((w_d[50] ^ w_d[51]) ^ (w_d[52] ^ w_d[53])))
    w_p_b_5_5 <= (_w_p_b_5_5_123 ^ ((w_d[54] ^ w_d[55]) ^ (w_d[56] ^ ecc_mask_b[5])))
    w_p_b_6_6 <= (((w_d[57] ^ w_d[58]) ^ (w_d[59] ^ w_d[60])) ^ ((w_d[61] ^ w_d[62]) ^ (w_d[63] ^ ecc_mask_b[6])))
    _w_p_b_7_7_124 = ((((w_d[0] ^ w_d[1]) ^ (w_d[2] ^ w_d[4])) ^ ((w_d[5] ^ w_d[7]) ^ (w_d[10] ^ w_d[11]))) ^ ((w_d[12] ^ w_d[14]) ^ (w_d[17] ^ w_d[18])))
    _w_p_b_7_7_125 = ((_w_p_b_7_7_124 ^ ((w_d[21] ^ w_d[23]) ^ (w_d[24] ^ w_d[26]))) ^ ((w_d[27] ^ w_d[29]) ^ (w_d[32] ^ w_d[33])))
    _w_p_b_7_7_126 = ((_w_p_b_7_7_125 ^ ((w_d[36] ^ w_d[38]) ^ (w_d[39] ^ w_d[41]))) ^ ((w_d[44] ^ w_d[46]) ^ (w_d[47] ^ w_d[50])))
    w_p_b_7_7 <= ((_w_p_b_7_7_126 ^ ((w_d[51] ^ w_d[53]) ^ (w_d[56] ^ w_d[57]))) ^ ((w_d[58] ^ w_d[60]) ^ (w_d[63] ^ ecc_mask_b[7])))
    w_p_b <= cat(w_p_b_7_7, w_p_b_6_6, w_p_b_5_5, w_p_b_4_4, w_p_b_3_3, w_p_b_2_2, w_p_b_1_1, w_p_b_0_0)
    _w2_p_w_0_0_127 = ((((w2_d[0] ^ w2_d[1]) ^ (w2_d[3] ^ w2_d[4])) ^ ((w2_d[6] ^ w2_d[8]) ^ (w2_d[10] ^ w2_d[11]))) ^ ((w2_d[13] ^ w2_d[15]) ^ (w2_d[17] ^ w2_d[19])))
    _w2_p_w_0_0_128 = ((_w2_p_w_0_0_127 ^ ((w2_d[21] ^ w2_d[23]) ^ (w2_d[25] ^ w2_d[26]))) ^ ((w2_d[28] ^ w2_d[30]) ^ (w2_d[32] ^ w2_d[34])))
    _w2_p_w_0_0_129 = ((_w2_p_w_0_0_128 ^ ((w2_d[36] ^ w2_d[38]) ^ (w2_d[40] ^ w2_d[42]))) ^ ((w2_d[44] ^ w2_d[46]) ^ (w2_d[48] ^ w2_d[50])))
    w2_p_w_0_0 <= ((_w2_p_w_0_0_129 ^ ((w2_d[52] ^ w2_d[54]) ^ (w2_d[56] ^ w2_d[57]))) ^ ((w2_d[59] ^ w2_d[61]) ^ (w2_d[63] ^ ecc_mask_b[0])))
    _w2_p_w_1_1_130 = ((((w2_d[0] ^ w2_d[2]) ^ (w2_d[3] ^ w2_d[5])) ^ ((w2_d[6] ^ w2_d[9]) ^ (w2_d[10] ^ w2_d[12]))) ^ ((w2_d[13] ^ w2_d[16]) ^ (w2_d[17] ^ w2_d[20])))
    _w2_p_w_1_1_131 = ((_w2_p_w_1_1_130 ^ ((w2_d[21] ^ w2_d[24]) ^ (w2_d[25] ^ w2_d[27]))) ^ ((w2_d[28] ^ w2_d[31]) ^ (w2_d[32] ^ w2_d[35])))
    _w2_p_w_1_1_132 = ((_w2_p_w_1_1_131 ^ ((w2_d[36] ^ w2_d[39]) ^ (w2_d[40] ^ w2_d[43]))) ^ ((w2_d[44] ^ w2_d[47]) ^ (w2_d[48] ^ w2_d[51])))
    w2_p_w_1_1 <= ((_w2_p_w_1_1_132 ^ ((w2_d[52] ^ w2_d[55]) ^ (w2_d[56] ^ w2_d[58]))) ^ ((w2_d[59] ^ w2_d[62]) ^ (w2_d[63] ^ ecc_mask_b[1])))
    _w2_p_w_2_2_133 = ((((w2_d[1] ^ w2_d[2]) ^ (w2_d[3] ^ w2_d[7])) ^ ((w2_d[8] ^ w2_d[9]) ^ (w2_d[10] ^ w2_d[14]))) ^ ((w2_d[15] ^ w2_d[16]) ^ (w2_d[17] ^ w2_d[22])))
    _w2_p_w_2_2_134 = ((_w2_p_w_2_2_133 ^ ((w2_d[23] ^ w2_d[24]) ^ (w2_d[25] ^ w2_d[29]))) ^ ((w2_d[30] ^ w2_d[31]) ^ (w2_d[32] ^ w2_d[37])))
    _w2_p_w_2_2_135 = ((_w2_p_w_2_2_134 ^ ((w2_d[38] ^ w2_d[39]) ^ (w2_d[40] ^ w2_d[45]))) ^ ((w2_d[46] ^ w2_d[47]) ^ (w2_d[48] ^ w2_d[53])))
    w2_p_w_2_2 <= ((_w2_p_w_2_2_135 ^ ((w2_d[54] ^ w2_d[55]) ^ (w2_d[56] ^ w2_d[60]))) ^ ((w2_d[61] ^ w2_d[62]) ^ (w2_d[63] ^ ecc_mask_b[2])))
    _w2_p_w_3_3_136 = ((((w2_d[4] ^ w2_d[5]) ^ (w2_d[6] ^ w2_d[7])) ^ ((w2_d[8] ^ w2_d[9]) ^ (w2_d[10] ^ w2_d[18]))) ^ ((w2_d[19] ^ w2_d[20]) ^ (w2_d[21] ^ w2_d[22])))
    _w2_p_w_3_3_137 = ((_w2_p_w_3_3_136 ^ ((w2_d[23] ^ w2_d[24]) ^ (w2_d[25] ^ w2_d[33]))) ^ ((w2_d[34] ^ w2_d[35]) ^ (w2_d[36] ^ w2_d[37])))
    _w2_p_w_3_3_138 = ((_w2_p_w_3_3_137 ^ ((w2_d[38] ^ w2_d[39]) ^ (w2_d[40] ^ w2_d[49]))) ^ ((w2_d[50] ^ w2_d[51]) ^ (w2_d[52] ^ w2_d[53])))
    w2_p_w_3_3 <= (_w2_p_w_3_3_138 ^ ((w2_d[54] ^ w2_d[55]) ^ (w2_d[56] ^ ecc_mask_b[3])))
    _w2_p_w_4_4_139 = (((w2_d[11] ^ w2_d[12]) ^ (w2_d[13] ^ w2_d[14])) ^ ((w2_d[15] ^ w2_d[16]) ^ (w2_d[17] ^ w2_d[18])))
    _w2_p_w_4_4_140 = ((_w2_p_w_4_4_139 ^ ((w2_d[19] ^ w2_d[20]) ^ (w2_d[21] ^ w2_d[22]))) ^ ((w2_d[23] ^ w2_d[24]) ^ (w2_d[25] ^ w2_d[41])))
    _w2_p_w_4_4_141 = ((_w2_p_w_4_4_140 ^ ((w2_d[42] ^ w2_d[43]) ^ (w2_d[44] ^ w2_d[45]))) ^ ((w2_d[46] ^ w2_d[47]) ^ (w2_d[48] ^ w2_d[49])))
    w2_p_w_4_4 <= ((_w2_p_w_4_4_141 ^ ((w2_d[50] ^ w2_d[51]) ^ (w2_d[52] ^ w2_d[53]))) ^ ((w2_d[54] ^ w2_d[55]) ^ (w2_d[56] ^ ecc_mask_b[4])))
    _w2_p_w_5_5_142 = (((w2_d[26] ^ w2_d[27]) ^ (w2_d[28] ^ w2_d[29])) ^ ((w2_d[30] ^ w2_d[31]) ^ (w2_d[32] ^ w2_d[33])))
    _w2_p_w_5_5_143 = ((_w2_p_w_5_5_142 ^ ((w2_d[34] ^ w2_d[35]) ^ (w2_d[36] ^ w2_d[37]))) ^ ((w2_d[38] ^ w2_d[39]) ^ (w2_d[40] ^ w2_d[41])))
    _w2_p_w_5_5_144 = ((_w2_p_w_5_5_143 ^ ((w2_d[42] ^ w2_d[43]) ^ (w2_d[44] ^ w2_d[45]))) ^ ((w2_d[46] ^ w2_d[47]) ^ (w2_d[48] ^ w2_d[49])))
    w2_p_w_5_5 <= ((_w2_p_w_5_5_144 ^ ((w2_d[50] ^ w2_d[51]) ^ (w2_d[52] ^ w2_d[53]))) ^ ((w2_d[54] ^ w2_d[55]) ^ (w2_d[56] ^ ecc_mask_b[5])))
    w2_p_w_6_6 <= (((w2_d[57] ^ w2_d[58]) ^ (w2_d[59] ^ w2_d[60])) ^ ((w2_d[61] ^ w2_d[62]) ^ (w2_d[63] ^ ecc_mask_b[6])))
    _w2_p_w_7_7_145 = ((((w2_d[0] ^ w2_d[1]) ^ (w2_d[2] ^ w2_d[4])) ^ ((w2_d[5] ^ w2_d[7]) ^ (w2_d[10] ^ w2_d[11]))) ^ ((w2_d[12] ^ w2_d[14]) ^ (w2_d[17] ^ w2_d[18])))
    _w2_p_w_7_7_146 = ((_w2_p_w_7_7_145 ^ ((w2_d[21] ^ w2_d[23]) ^ (w2_d[24] ^ w2_d[26]))) ^ ((w2_d[27] ^ w2_d[29]) ^ (w2_d[32] ^ w2_d[33])))
    _w2_p_w_7_7_147 = ((_w2_p_w_7_7_146 ^ ((w2_d[36] ^ w2_d[38]) ^ (w2_d[39] ^ w2_d[41]))) ^ ((w2_d[44] ^ w2_d[46]) ^ (w2_d[47] ^ w2_d[50])))
    w2_p_w_7_7 <= ((_w2_p_w_7_7_147 ^ ((w2_d[51] ^ w2_d[53]) ^ (w2_d[56] ^ w2_d[57]))) ^ ((w2_d[58] ^ w2_d[60]) ^ (w2_d[63] ^ ecc_mask_b[7])))
    w2_p_w <= cat(
      w2_p_w_7_7, w2_p_w_6_6, w2_p_w_5_5, w2_p_w_4_4, w2_p_w_3_3, w2_p_w_2_2, w2_p_w_1_1, w2_p_w_0_0
    )
  end
end
