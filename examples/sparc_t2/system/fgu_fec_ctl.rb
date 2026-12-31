# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fec_ctl.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fec_ctl.v:35 (fixed configuration)
class FguFecCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fec_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :tcu_se_scancollar_out
  input :mbi_frf_read_en
  input :mbi_wdata, width: 8
  input :mbi_run
  input :fad_mbist_cmp64_fx1
  input :lsu_asi_error_inject, width: 32
  output :scan_out
  input :fad_nombi_w2_result_fw, width: 64
  output :fec_w1_ecc_inject_fb, width: 7
  output :fec_w2_synd_fw, width: 14
  output :fec_r1_ecc_fx1, width: 14
  output :fec_mbist_wdata_1f, width: 8
  output :fec_mbist_wdata_3f, width: 8
  input :main_clken
  input :coreon_clken
  input :fac_frf_r1_addr_e, width: 5
  input :fac_dec_valid_fx1
  input :fac_fgx_pdist_fx1
  input :fac_ecc_trap_en_fx1
  input :fac_r1_vld_fx1, width: 2
  input :fac_r2_vld_fx1, width: 2
  input :fad_r1_byp_hit_fx1
  input :fad_r2_byp_hit_fx1
  input :fpc_frf_store_vld_fx1
  input :dec_frf_r2_addr_d, width: 5
  input :dec_frf_r1_32b_d
  input :dec_frf_r2_32b_d
  input :dec_frf_r1_odd32b_d
  input :dec_frf_r2_odd32b_d
  input :dec_flush_f1
  input :dec_flush_f2
  input :tlu_flush_fgu_b
  input :fad_rs1_fx1, width: 64
  input :fad_rs2_fx1, width: 64
  input :fad_i_parity_2e_fx1
  input :fad_i_parity_2o_fx1
  input :fad_i_parity_1e_fx1
  input :fad_i_parity_1o_fx1
  input :frf_r1_ecc_e, width: 14
  input :frf_r2_ecc_e, width: 14
  output :fgu_pdist_beat2_fx1
  output :fgu_ecc_addr_fx2, width: 6
  output :fgu_ecc_check_fx2, width: 14
  output :fgu_cecc_fx2
  output :fec_cecc_fx2
  output :fgu_uecc_fx2
  output :fec_uecc_fx2
  output :fgu_fst_ecc_error_fx2
  output :fgu_mbi_frf_fail

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk_pm2
  wire :l1clk_pm1
  wire :l1clk_sc
  wire :spares_scanin
  wire :spares_scanout
  wire :rs1e_ecc_valid_fx1
  wire :rs1o_ecc_valid_fx1
  wire :rs2e_ecc_valid_fx1
  wire :rs2o_ecc_valid_fx1
  wire :frf_rs1_check_flops_e_fx1_scanin
  wire :frf_rs1_check_flops_e_fx1_scanout
  wire :r1_ecc_check_fx1, width: 14
  wire :r2_ecc_check_fx1, width: 14
  wire :r1_ecc_check_fx2, width: 14
  wire :r2_ecc_check_fx2, width: 14
  wire :frf_rs1_ecc_flops_e_fx1_scanin
  wire :frf_rs1_ecc_flops_e_fx1_scanout
  wire :pre_frf_fail
  wire :mbist_frf_read_en_3f
  wire :frf_rs2_ecc_flops_e_fx1_scanin
  wire :frf_rs2_ecc_flops_e_fx1_scanout
  wire :r2_ecc_fx1, width: 14
  wire :d1e, width: 32
  wire :p1e, width: 7
  wire :d1o, width: 32
  wire :p1o, width: 7
  wire :d2e, width: 32
  wire :p2e, width: 7
  wire :d2o, width: 32
  wire :p2o, width: 7
  wire :rs1_ue_or_ce_fx1
  wire :rs1e_ne
  wire :rs1o_ne
  wire :detect_ue_fx1
  wire :rs1e_ue
  wire :rs1o_ue
  wire :rs2e_ue
  wire :rs2o_ue
  wire :detect_ce_fx1
  wire :rs1e_ce
  wire :rs1o_ce
  wire :rs2e_ce
  wire :rs2o_ce
  wire :fst_ecc_error_fx1
  wire :addr_flops_scanin
  wire :addr_flops_scanout
  wire :r2_addr_e, width: 5
  wire :r1_32b_e
  wire :r2_32b_e
  wire :r1_odd32b_e
  wire :r2_odd32b_e
  wire :detect_ce_fx2
  wire :detect_ue_fx2
  wire :mbist_frf_read_en_1f
  wire :mbist_frf_read_en_2f
  wire :mbist_wdata_2f, width: 8
  wire :r1_expanded_addr_fx1, width: 6
  wire :r2_expanded_addr_fx1, width: 6
  wire :r1_addr_fx1, width: 5
  wire :r2_addr_fx1, width: 5
  wire :r1_32b_fx1
  wire :r2_32b_fx1
  wire :r1_odd32b_fx1
  wire :r2_odd32b_fx1
  wire :fgx_pdist_fx2
  wire :dec_valid_fx2
  wire :dec_flush_fx2
  wire :dec_flush_fx3
  wire :frf_store_vld_fx2
  wire :ecc_mask_global_en
  wire :ecc_mask_frf_en
  wire :ecc_mask_data, width: 7
  wire :ecc_trap_en_fx2
  wire :detect_ce_fx3
  wire :detect_ue_fx3
  wire :tlu_flush_fgu_fx3
  wire :i_pdist_beat2_fx2
  wire :mbist_run_1f
  wire :rs1_ue_or_ce_fx2
  wire :r1_expanded_addr_fx2, width: 6
  wire :r2_expanded_addr_fx2, width: 6
  wire :addr_flops2_scanin
  wire :addr_flops2_scanout
  wire :parity_1e
  wire :q1e, width: 6
  wire :parity_1o
  wire :q1o, width: 6
  wire :parity_2e
  wire :q2e, width: 6
  wire :parity_2o
  wire :q2o, width: 6
  wire :ce_ue_fec_flops_fx1_fx2_scanin
  wire :ce_ue_fec_flops_fx1_fx2_scanout
  wire :pdist_beat2_fx2
  wire :frf_rd_vld_fx2
  wire :w2e, width: 32
  wire :s2e, width: 7
  wire :w2o, width: 32
  wire :s2o, width: 7
  wire :vss
  wire :vdd
  wire :frf_rs1_check_flops_e_fx1_din, width: 28
  wire :frf_rs1_check_flops_e_fx1_dout, width: 28
  wire :frf_rs1_ecc_flops_e_fx1_dout, width: 14
  wire :frf_rs2_ecc_flops_e_fx1_dout, width: 14
  wire :addr_flops_din, width: 76
  wire :addr_flops_dout, width: 76
  wire :addr_flops2_din, width: 9
  wire :addr_flops2_dout, width: 9
  wire :ce_ue_fec_flops_fx1_fx2_din, width: 2
  wire :ce_ue_fec_flops_fx1_fx2_dout, width: 2
  wire :q1e_0_0
  wire :q1e_1_1
  wire :q1e_2_2
  wire :q1e_3_3
  wire :q1e_4_4
  wire :q1e_5_5
  wire :q1o_0_0
  wire :q1o_1_1
  wire :q1o_2_2
  wire :q1o_3_3
  wire :q1o_4_4
  wire :q1o_5_5
  wire :q2e_0_0
  wire :q2e_1_1
  wire :q2e_2_2
  wire :q2e_3_3
  wire :q2e_4_4
  wire :q2e_5_5
  wire :q2o_0_0
  wire :q2o_1_1
  wire :q2o_2_2
  wire :q2o_3_3
  wire :q2o_4_4
  wire :q2o_5_5
  wire :fec_w2_synd_fw_6_0, width: 7
  wire :fec_w2_synd_fw_13_7, width: 7
  wire :s2e_0_0
  wire :s2e_1_1
  wire :s2e_2_2
  wire :s2e_3_3
  wire :s2e_4_4
  wire :s2e_5_5
  wire :s2e_6_6
  wire :s2o_0_0
  wire :s2o_1_1
  wire :s2o_2_2
  wire :s2o_3_3
  wire :s2o_4_4
  wire :s2o_5_5
  wire :s2o_6_6

  instance :clkgen_coreon, FguFecCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_coreon, :l2clk]
  port :coreon_clken => [:clkgen_coreon, :l1en]
  port :pce_ov => [:clkgen_coreon, :pce_ov]
  port :stop => [:clkgen_coreon, :stop]
  port :se => [:clkgen_coreon, :se]
  port [:clkgen_coreon, :l1clk] => :l1clk_pm2

  instance :clkgen_main, FguFecCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_main, :l2clk]
  port :main_clken => [:clkgen_main, :l1en]
  port :pce_ov => [:clkgen_main, :pce_ov]
  port :stop => [:clkgen_main, :stop]
  port :se => [:clkgen_main, :se]
  port [:clkgen_main, :l1clk] => :l1clk_pm1

  instance :clkgen_main_sco, FguFecCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_main_sco, :l2clk]
  port :main_clken => [:clkgen_main_sco, :l1en]
  port :pce_ov => [:clkgen_main_sco, :pce_ov]
  port :stop => [:clkgen_main_sco, :stop]
  port :tcu_se_scancollar_out => [:clkgen_main_sco, :se]
  port [:clkgen_main_sco, :l1clk] => :l1clk_sc

  instance :spares, FguFecCtlSpareCtlMacroNum2
  port :l1clk_pm2 => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :frf_rs1_check_flops_e_fx1, FguFecCtlMsffCtlMacroWidth28
  port :frf_rs1_check_flops_e_fx1_din => [:frf_rs1_check_flops_e_fx1, :din]
  port :l1clk_pm1 => [:frf_rs1_check_flops_e_fx1, :l1clk]
  port :frf_rs1_check_flops_e_fx1_scanin => [:frf_rs1_check_flops_e_fx1, :scan_in]
  port :siclk => [:frf_rs1_check_flops_e_fx1, :siclk]
  port :soclk => [:frf_rs1_check_flops_e_fx1, :soclk]
  port [:frf_rs1_check_flops_e_fx1, :dout] => :frf_rs1_check_flops_e_fx1_dout
  port [:frf_rs1_check_flops_e_fx1, :scan_out] => :frf_rs1_check_flops_e_fx1_scanout

  instance :frf_rs1_ecc_flops_e_fx1, FguFecCtlMsffCtlMacroWidth14
  port :frf_r1_ecc_e => [:frf_rs1_ecc_flops_e_fx1, :din]
  port :l1clk_sc => [:frf_rs1_ecc_flops_e_fx1, :l1clk]
  port :frf_rs1_ecc_flops_e_fx1_scanin => [:frf_rs1_ecc_flops_e_fx1, :scan_in]
  port :siclk => [:frf_rs1_ecc_flops_e_fx1, :siclk]
  port :soclk => [:frf_rs1_ecc_flops_e_fx1, :soclk]
  port [:frf_rs1_ecc_flops_e_fx1, :dout] => :frf_rs1_ecc_flops_e_fx1_dout
  port [:frf_rs1_ecc_flops_e_fx1, :scan_out] => :frf_rs1_ecc_flops_e_fx1_scanout

  instance :frf_rs2_ecc_flops_e_fx1, FguFecCtlMsffCtlMacroWidth14
  port :frf_r2_ecc_e => [:frf_rs2_ecc_flops_e_fx1, :din]
  port :l1clk_sc => [:frf_rs2_ecc_flops_e_fx1, :l1clk]
  port :frf_rs2_ecc_flops_e_fx1_scanin => [:frf_rs2_ecc_flops_e_fx1, :scan_in]
  port :siclk => [:frf_rs2_ecc_flops_e_fx1, :siclk]
  port :soclk => [:frf_rs2_ecc_flops_e_fx1, :soclk]
  port [:frf_rs2_ecc_flops_e_fx1, :dout] => :frf_rs2_ecc_flops_e_fx1_dout
  port [:frf_rs2_ecc_flops_e_fx1, :scan_out] => :frf_rs2_ecc_flops_e_fx1_scanout

  instance :addr_flops, FguFecCtlMsffCtlMacroWidth76
  port :addr_flops_din => [:addr_flops, :din]
  port :l1clk_pm1 => [:addr_flops, :l1clk]
  port :addr_flops_scanin => [:addr_flops, :scan_in]
  port :siclk => [:addr_flops, :siclk]
  port :soclk => [:addr_flops, :soclk]
  port [:addr_flops, :dout] => :addr_flops_dout
  port [:addr_flops, :scan_out] => :addr_flops_scanout

  instance :addr_flops2, FguFecCtlMsffCtlMacroWidth9
  port :addr_flops2_din => [:addr_flops2, :din]
  port :l1clk_pm2 => [:addr_flops2, :l1clk]
  port :addr_flops2_scanin => [:addr_flops2, :scan_in]
  port :siclk => [:addr_flops2, :siclk]
  port :soclk => [:addr_flops2, :soclk]
  port [:addr_flops2, :dout] => :addr_flops2_dout
  port [:addr_flops2, :scan_out] => :addr_flops2_scanout

  instance :ce_ue_fec_flops_fx1_fx2, FguFecCtlMsffCtlMacroWidth2
  port :ce_ue_fec_flops_fx1_fx2_din => [:ce_ue_fec_flops_fx1_fx2, :din]
  port :l1clk_pm1 => [:ce_ue_fec_flops_fx1_fx2, :l1clk]
  port :ce_ue_fec_flops_fx1_fx2_scanin => [:ce_ue_fec_flops_fx1_fx2, :scan_in]
  port :siclk => [:ce_ue_fec_flops_fx1_fx2, :siclk]
  port :soclk => [:ce_ue_fec_flops_fx1_fx2, :soclk]
  port [:ce_ue_fec_flops_fx1_fx2, :dout] => :ce_ue_fec_flops_fx1_fx2_dout
  port [:ce_ue_fec_flops_fx1_fx2, :scan_out] => :ce_ue_fec_flops_fx1_fx2_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    rs1e_ecc_valid_fx1 <= (fac_r1_vld_fx1[1] & (~fad_r1_byp_hit_fx1))
    rs1o_ecc_valid_fx1 <= (fac_r1_vld_fx1[0] & (~fad_r1_byp_hit_fx1))
    rs2e_ecc_valid_fx1 <= (fac_r2_vld_fx1[1] & (~fad_r2_byp_hit_fx1))
    rs2o_ecc_valid_fx1 <= (fac_r2_vld_fx1[0] & (~fad_r2_byp_hit_fx1))
    _pre_frf_fail_1 = ((~fad_mbist_cmp64_fx1) | (cat(fec_mbist_wdata_3f[6..0], fec_mbist_wdata_3f[6..0]) != fec_r1_ecc_fx1))
    pre_frf_fail <= (mbist_frf_read_en_3f & _pre_frf_fail_1)
    d1e <= fad_rs1_fx1[63..32]
    p1e <= fec_r1_ecc_fx1[13..7]
    d1o <= fad_rs1_fx1[31..0]
    p1o <= fec_r1_ecc_fx1[6..0]
    d2e <= fad_rs2_fx1[63..32]
    p2e <= r2_ecc_fx1[13..7]
    d2o <= fad_rs2_fx1[31..0]
    p2o <= r2_ecc_fx1[6..0]
    rs1_ue_or_ce_fx1 <= (~(rs1e_ne & rs1o_ne))
    detect_ue_fx1 <= ((rs1e_ue | rs1o_ue) | ((~rs1_ue_or_ce_fx1) & (rs2e_ue | rs2o_ue)))
    detect_ce_fx1 <= (((rs1e_ce | rs1o_ce) & (~detect_ue_fx1)) | (((~rs1_ue_or_ce_fx1) & (rs2e_ce | rs2o_ce)) & (~detect_ue_fx1)))
    fst_ecc_error_fx1 <= ((fac_ecc_trap_en_fx1 & fpc_frf_store_vld_fx1) & (((rs2e_ue | rs2o_ue) | rs2e_ce) | rs2o_ce))
    r1_expanded_addr_fx1 <= ((r1_32b_fx1.replicate(6) & cat(lit(0, width: 1), r1_addr_fx1[3..0], r1_odd32b_fx1)) | ((~r1_32b_fx1).replicate(6) & cat(r1_addr_fx1, lit(0, width: 1))))
    r2_expanded_addr_fx1 <= ((r2_32b_fx1.replicate(6) & cat(lit(0, width: 1), r2_addr_fx1[3..0], r2_odd32b_fx1)) | ((~r2_32b_fx1).replicate(6) & cat(r2_addr_fx1, lit(0, width: 1))))
    r1_ecc_check_fx1 <= cat(parity_1e, q1e, parity_1o, q1o)
    r2_ecc_check_fx1 <= cat(parity_2e, q2e, parity_2o, q2o)
    fgu_pdist_beat2_fx1 <= ((dec_valid_fx2 & fgx_pdist_fx2) & (~dec_flush_fx2))
    pdist_beat2_fx2 <= ((i_pdist_beat2_fx2 & (~tlu_flush_fgu_fx3)) & (~dec_flush_fx3))
    frf_rd_vld_fx2 <= ((dec_valid_fx2 | frf_store_vld_fx2) & (~dec_flush_fx2))
    _fgu_cecc_fx2_2 = ((((~pdist_beat2_fx2) & detect_ce_fx2) & frf_rd_vld_fx2) | ((pdist_beat2_fx2 & detect_ce_fx2) & (~(detect_ce_fx3 | detect_ue_fx3))))
    fgu_cecc_fx2 <= (ecc_trap_en_fx2 & _fgu_cecc_fx2_2)
    fec_cecc_fx2 <= fgu_cecc_fx2
    _fgu_uecc_fx2_3 = ((((~pdist_beat2_fx2) & detect_ue_fx2) & frf_rd_vld_fx2) | ((pdist_beat2_fx2 & detect_ue_fx2) & (~(detect_ce_fx3 | detect_ue_fx3))))
    fgu_uecc_fx2 <= (ecc_trap_en_fx2 & _fgu_uecc_fx2_3)
    fec_uecc_fx2 <= fgu_uecc_fx2
    fgu_ecc_addr_fx2 <= ((rs1_ue_or_ce_fx2.replicate(6) & r1_expanded_addr_fx2) | ((~rs1_ue_or_ce_fx2).replicate(6) & r2_expanded_addr_fx2))
    fgu_ecc_check_fx2 <= ((rs1_ue_or_ce_fx2.replicate(14) & r1_ecc_check_fx2) | ((~rs1_ue_or_ce_fx2).replicate(14) & r2_ecc_check_fx2))
    rs1e_ne <= ((~rs1e_ecc_valid_fx1) | (~((((((parity_1e | q1e_5_5) | q1e_4_4) | q1e_3_3) | q1e_2_2) | q1e_1_1) | q1e_0_0)))
    rs1e_ce <= (rs1e_ecc_valid_fx1 & parity_1e)
    rs1e_ue <= ((rs1e_ecc_valid_fx1 & (~parity_1e)) & (((((q1e_5_5 | q1e_4_4) | q1e_3_3) | q1e_2_2) | q1e_1_1) | q1e_0_0))
    parity_1e <= (((((((fad_i_parity_1e_fx1 ^ p1e[0]) ^ p1e[1]) ^ p1e[2]) ^ p1e[3]) ^ p1e[4]) ^ p1e[5]) ^ p1e[6])
    rs1o_ne <= ((~rs1o_ecc_valid_fx1) | (~((((((parity_1o | q1o_5_5) | q1o_4_4) | q1o_3_3) | q1o_2_2) | q1o_1_1) | q1o_0_0)))
    rs1o_ce <= (rs1o_ecc_valid_fx1 & parity_1o)
    rs1o_ue <= ((rs1o_ecc_valid_fx1 & (~parity_1o)) & (((((q1o_5_5 | q1o_4_4) | q1o_3_3) | q1o_2_2) | q1o_1_1) | q1o_0_0))
    parity_1o <= (((((((fad_i_parity_1o_fx1 ^ p1o[0]) ^ p1o[1]) ^ p1o[2]) ^ p1o[3]) ^ p1o[4]) ^ p1o[5]) ^ p1o[6])
    rs2e_ce <= (rs2e_ecc_valid_fx1 & parity_2e)
    rs2e_ue <= ((rs2e_ecc_valid_fx1 & (~parity_2e)) & (((((q2e_5_5 | q2e_4_4) | q2e_3_3) | q2e_2_2) | q2e_1_1) | q2e_0_0))
    parity_2e <= (((((((fad_i_parity_2e_fx1 ^ p2e[0]) ^ p2e[1]) ^ p2e[2]) ^ p2e[3]) ^ p2e[4]) ^ p2e[5]) ^ p2e[6])
    rs2o_ce <= (rs2o_ecc_valid_fx1 & parity_2o)
    rs2o_ue <= ((rs2o_ecc_valid_fx1 & (~parity_2o)) & (((((q2o_5_5 | q2o_4_4) | q2o_3_3) | q2o_2_2) | q2o_1_1) | q2o_0_0))
    parity_2o <= (((((((fad_i_parity_2o_fx1 ^ p2o[0]) ^ p2o[1]) ^ p2o[2]) ^ p2o[3]) ^ p2o[4]) ^ p2o[5]) ^ p2o[6])
    fec_w1_ecc_inject_fb <= ((ecc_mask_global_en & ecc_mask_frf_en).replicate(7) & ecc_mask_data)
    w2e <= fad_nombi_w2_result_fw[63..32]
    w2o <= fad_nombi_w2_result_fw[31..0]
    spares_scanin <= scan_in
    frf_rs1_check_flops_e_fx1_scanin <= spares_scanout
    frf_rs1_ecc_flops_e_fx1_scanin <= frf_rs1_check_flops_e_fx1_scanout
    frf_rs2_ecc_flops_e_fx1_scanin <= frf_rs1_ecc_flops_e_fx1_scanout
    addr_flops_scanin <= frf_rs2_ecc_flops_e_fx1_scanout
    addr_flops2_scanin <= addr_flops_scanout
    ce_ue_fec_flops_fx1_fx2_scanin <= addr_flops2_scanout
    scan_out <= ce_ue_fec_flops_fx1_fx2_scanout
    frf_rs1_check_flops_e_fx1_din <= cat(r1_ecc_check_fx1, r2_ecc_check_fx1)
    r2_ecc_check_fx2 <= frf_rs1_check_flops_e_fx1_dout[13..0]
    r1_ecc_check_fx2 <= frf_rs1_check_flops_e_fx1_dout[27..14]
    fec_r1_ecc_fx1 <= frf_rs1_ecc_flops_e_fx1_dout
    r2_ecc_fx1 <= frf_rs2_ecc_flops_e_fx1_dout
    addr_flops_din <= cat(
      fac_frf_r1_addr_e, r2_addr_e, r1_32b_e, r2_32b_e, r1_odd32b_e, r2_odd32b_e, fac_fgx_pdist_fx1,
      fac_dec_valid_fx1, dec_flush_f1, dec_flush_f2, fpc_frf_store_vld_fx1, lsu_asi_error_inject[31],
      lsu_asi_error_inject[24], lsu_asi_error_inject[6..0], fac_ecc_trap_en_fx1, detect_ce_fx2,
      detect_ue_fx2, tlu_flush_fgu_b, fgu_pdist_beat2_fx1, mbi_frf_read_en, mbi_wdata, mbi_run,
      mbist_frf_read_en_1f, mbist_frf_read_en_2f, fec_mbist_wdata_1f, mbist_wdata_2f, pre_frf_fail,
      fst_ecc_error_fx1, rs1_ue_or_ce_fx1, r1_expanded_addr_fx1, r2_expanded_addr_fx1
    )
    r2_expanded_addr_fx2 <= addr_flops_dout[5..0]
    r1_expanded_addr_fx2 <= addr_flops_dout[11..6]
    rs1_ue_or_ce_fx2 <= addr_flops_dout[12]
    fgu_fst_ecc_error_fx2 <= addr_flops_dout[13]
    fgu_mbi_frf_fail <= addr_flops_dout[14]
    fec_mbist_wdata_3f <= addr_flops_dout[22..15]
    mbist_wdata_2f <= addr_flops_dout[30..23]
    mbist_frf_read_en_3f <= addr_flops_dout[31]
    mbist_frf_read_en_2f <= addr_flops_dout[32]
    mbist_run_1f <= addr_flops_dout[33]
    fec_mbist_wdata_1f <= addr_flops_dout[41..34]
    mbist_frf_read_en_1f <= addr_flops_dout[42]
    i_pdist_beat2_fx2 <= addr_flops_dout[43]
    tlu_flush_fgu_fx3 <= addr_flops_dout[44]
    detect_ue_fx3 <= addr_flops_dout[45]
    detect_ce_fx3 <= addr_flops_dout[46]
    ecc_trap_en_fx2 <= addr_flops_dout[47]
    ecc_mask_data <= addr_flops_dout[54..48]
    ecc_mask_frf_en <= addr_flops_dout[55]
    ecc_mask_global_en <= addr_flops_dout[56]
    frf_store_vld_fx2 <= addr_flops_dout[57]
    dec_flush_fx3 <= addr_flops_dout[58]
    dec_flush_fx2 <= addr_flops_dout[59]
    dec_valid_fx2 <= addr_flops_dout[60]
    fgx_pdist_fx2 <= addr_flops_dout[61]
    r2_odd32b_fx1 <= addr_flops_dout[62]
    r1_odd32b_fx1 <= addr_flops_dout[63]
    r2_32b_fx1 <= addr_flops_dout[64]
    r1_32b_fx1 <= addr_flops_dout[65]
    r2_addr_fx1 <= addr_flops_dout[70..66]
    r1_addr_fx1 <= addr_flops_dout[75..71]
    addr_flops2_din <= cat(
      dec_frf_r2_addr_d, dec_frf_r1_32b_d, dec_frf_r2_32b_d, dec_frf_r1_odd32b_d, dec_frf_r2_odd32b_d
    )
    r2_odd32b_e <= addr_flops2_dout[0]
    r1_odd32b_e <= addr_flops2_dout[1]
    r2_32b_e <= addr_flops2_dout[2]
    r1_32b_e <= addr_flops2_dout[3]
    r2_addr_e <= addr_flops2_dout[8..4]
    ce_ue_fec_flops_fx1_fx2_din <= cat(detect_ce_fx1, detect_ue_fx1)
    detect_ue_fx2 <= ce_ue_fec_flops_fx1_fx2_dout[0]
    detect_ce_fx2 <= ce_ue_fec_flops_fx1_fx2_dout[1]
    _q1e_0_0_4 = ((((((((d1e[0] ^ d1e[1]) ^ d1e[3]) ^ d1e[4]) ^ d1e[6]) ^ d1e[8]) ^ d1e[10]) ^ d1e[11]) ^ d1e[13])
    _q1e_0_0_5 = ((((((((_q1e_0_0_4 ^ d1e[15]) ^ d1e[17]) ^ d1e[19]) ^ d1e[21]) ^ d1e[23]) ^ d1e[25]) ^ d1e[26]) ^ d1e[28])
    q1e_0_0 <= ((_q1e_0_0_5 ^ d1e[30]) ^ p1e[0])
    _q1e_1_1_6 = ((((((((d1e[0] ^ d1e[2]) ^ d1e[3]) ^ d1e[5]) ^ d1e[6]) ^ d1e[9]) ^ d1e[10]) ^ d1e[12]) ^ d1e[13])
    _q1e_1_1_7 = ((((((((_q1e_1_1_6 ^ d1e[16]) ^ d1e[17]) ^ d1e[20]) ^ d1e[21]) ^ d1e[24]) ^ d1e[25]) ^ d1e[27]) ^ d1e[28])
    q1e_1_1 <= ((_q1e_1_1_7 ^ d1e[31]) ^ p1e[1])
    _q1e_2_2_8 = ((((((((d1e[1] ^ d1e[2]) ^ d1e[3]) ^ d1e[7]) ^ d1e[8]) ^ d1e[9]) ^ d1e[10]) ^ d1e[14]) ^ d1e[15])
    _q1e_2_2_9 = ((((((((_q1e_2_2_8 ^ d1e[16]) ^ d1e[17]) ^ d1e[22]) ^ d1e[23]) ^ d1e[24]) ^ d1e[25]) ^ d1e[29]) ^ d1e[30])
    q1e_2_2 <= ((_q1e_2_2_9 ^ d1e[31]) ^ p1e[2])
    _q1e_3_3_10 = ((((((((d1e[4] ^ d1e[5]) ^ d1e[6]) ^ d1e[7]) ^ d1e[8]) ^ d1e[9]) ^ d1e[10]) ^ d1e[18]) ^ d1e[19])
    q1e_3_3 <= (((((((_q1e_3_3_10 ^ d1e[20]) ^ d1e[21]) ^ d1e[22]) ^ d1e[23]) ^ d1e[24]) ^ d1e[25]) ^ p1e[3])
    _q1e_4_4_11 = ((((((((d1e[11] ^ d1e[12]) ^ d1e[13]) ^ d1e[14]) ^ d1e[15]) ^ d1e[16]) ^ d1e[17]) ^ d1e[18]) ^ d1e[19])
    q1e_4_4 <= (((((((_q1e_4_4_11 ^ d1e[20]) ^ d1e[21]) ^ d1e[22]) ^ d1e[23]) ^ d1e[24]) ^ d1e[25]) ^ p1e[4])
    q1e_5_5 <= ((((((d1e[26] ^ d1e[27]) ^ d1e[28]) ^ d1e[29]) ^ d1e[30]) ^ d1e[31]) ^ p1e[5])
    q1e <= cat(q1e_5_5, q1e_4_4, q1e_3_3, q1e_2_2, q1e_1_1, q1e_0_0)
    _q1o_0_0_12 = ((((((((d1o[0] ^ d1o[1]) ^ d1o[3]) ^ d1o[4]) ^ d1o[6]) ^ d1o[8]) ^ d1o[10]) ^ d1o[11]) ^ d1o[13])
    _q1o_0_0_13 = ((((((((_q1o_0_0_12 ^ d1o[15]) ^ d1o[17]) ^ d1o[19]) ^ d1o[21]) ^ d1o[23]) ^ d1o[25]) ^ d1o[26]) ^ d1o[28])
    q1o_0_0 <= ((_q1o_0_0_13 ^ d1o[30]) ^ p1o[0])
    _q1o_1_1_14 = ((((((((d1o[0] ^ d1o[2]) ^ d1o[3]) ^ d1o[5]) ^ d1o[6]) ^ d1o[9]) ^ d1o[10]) ^ d1o[12]) ^ d1o[13])
    _q1o_1_1_15 = ((((((((_q1o_1_1_14 ^ d1o[16]) ^ d1o[17]) ^ d1o[20]) ^ d1o[21]) ^ d1o[24]) ^ d1o[25]) ^ d1o[27]) ^ d1o[28])
    q1o_1_1 <= ((_q1o_1_1_15 ^ d1o[31]) ^ p1o[1])
    _q1o_2_2_16 = ((((((((d1o[1] ^ d1o[2]) ^ d1o[3]) ^ d1o[7]) ^ d1o[8]) ^ d1o[9]) ^ d1o[10]) ^ d1o[14]) ^ d1o[15])
    _q1o_2_2_17 = ((((((((_q1o_2_2_16 ^ d1o[16]) ^ d1o[17]) ^ d1o[22]) ^ d1o[23]) ^ d1o[24]) ^ d1o[25]) ^ d1o[29]) ^ d1o[30])
    q1o_2_2 <= ((_q1o_2_2_17 ^ d1o[31]) ^ p1o[2])
    _q1o_3_3_18 = ((((((((d1o[4] ^ d1o[5]) ^ d1o[6]) ^ d1o[7]) ^ d1o[8]) ^ d1o[9]) ^ d1o[10]) ^ d1o[18]) ^ d1o[19])
    q1o_3_3 <= (((((((_q1o_3_3_18 ^ d1o[20]) ^ d1o[21]) ^ d1o[22]) ^ d1o[23]) ^ d1o[24]) ^ d1o[25]) ^ p1o[3])
    _q1o_4_4_19 = ((((((((d1o[11] ^ d1o[12]) ^ d1o[13]) ^ d1o[14]) ^ d1o[15]) ^ d1o[16]) ^ d1o[17]) ^ d1o[18]) ^ d1o[19])
    q1o_4_4 <= (((((((_q1o_4_4_19 ^ d1o[20]) ^ d1o[21]) ^ d1o[22]) ^ d1o[23]) ^ d1o[24]) ^ d1o[25]) ^ p1o[4])
    q1o_5_5 <= ((((((d1o[26] ^ d1o[27]) ^ d1o[28]) ^ d1o[29]) ^ d1o[30]) ^ d1o[31]) ^ p1o[5])
    q1o <= cat(q1o_5_5, q1o_4_4, q1o_3_3, q1o_2_2, q1o_1_1, q1o_0_0)
    _q2e_0_0_20 = ((((((((d2e[0] ^ d2e[1]) ^ d2e[3]) ^ d2e[4]) ^ d2e[6]) ^ d2e[8]) ^ d2e[10]) ^ d2e[11]) ^ d2e[13])
    _q2e_0_0_21 = ((((((((_q2e_0_0_20 ^ d2e[15]) ^ d2e[17]) ^ d2e[19]) ^ d2e[21]) ^ d2e[23]) ^ d2e[25]) ^ d2e[26]) ^ d2e[28])
    q2e_0_0 <= ((_q2e_0_0_21 ^ d2e[30]) ^ p2e[0])
    _q2e_1_1_22 = ((((((((d2e[0] ^ d2e[2]) ^ d2e[3]) ^ d2e[5]) ^ d2e[6]) ^ d2e[9]) ^ d2e[10]) ^ d2e[12]) ^ d2e[13])
    _q2e_1_1_23 = ((((((((_q2e_1_1_22 ^ d2e[16]) ^ d2e[17]) ^ d2e[20]) ^ d2e[21]) ^ d2e[24]) ^ d2e[25]) ^ d2e[27]) ^ d2e[28])
    q2e_1_1 <= ((_q2e_1_1_23 ^ d2e[31]) ^ p2e[1])
    _q2e_2_2_24 = ((((((((d2e[1] ^ d2e[2]) ^ d2e[3]) ^ d2e[7]) ^ d2e[8]) ^ d2e[9]) ^ d2e[10]) ^ d2e[14]) ^ d2e[15])
    _q2e_2_2_25 = ((((((((_q2e_2_2_24 ^ d2e[16]) ^ d2e[17]) ^ d2e[22]) ^ d2e[23]) ^ d2e[24]) ^ d2e[25]) ^ d2e[29]) ^ d2e[30])
    q2e_2_2 <= ((_q2e_2_2_25 ^ d2e[31]) ^ p2e[2])
    _q2e_3_3_26 = ((((((((d2e[4] ^ d2e[5]) ^ d2e[6]) ^ d2e[7]) ^ d2e[8]) ^ d2e[9]) ^ d2e[10]) ^ d2e[18]) ^ d2e[19])
    q2e_3_3 <= (((((((_q2e_3_3_26 ^ d2e[20]) ^ d2e[21]) ^ d2e[22]) ^ d2e[23]) ^ d2e[24]) ^ d2e[25]) ^ p2e[3])
    _q2e_4_4_27 = ((((((((d2e[11] ^ d2e[12]) ^ d2e[13]) ^ d2e[14]) ^ d2e[15]) ^ d2e[16]) ^ d2e[17]) ^ d2e[18]) ^ d2e[19])
    q2e_4_4 <= (((((((_q2e_4_4_27 ^ d2e[20]) ^ d2e[21]) ^ d2e[22]) ^ d2e[23]) ^ d2e[24]) ^ d2e[25]) ^ p2e[4])
    q2e_5_5 <= ((((((d2e[26] ^ d2e[27]) ^ d2e[28]) ^ d2e[29]) ^ d2e[30]) ^ d2e[31]) ^ p2e[5])
    q2e <= cat(q2e_5_5, q2e_4_4, q2e_3_3, q2e_2_2, q2e_1_1, q2e_0_0)
    _q2o_0_0_28 = ((((((((d2o[0] ^ d2o[1]) ^ d2o[3]) ^ d2o[4]) ^ d2o[6]) ^ d2o[8]) ^ d2o[10]) ^ d2o[11]) ^ d2o[13])
    _q2o_0_0_29 = ((((((((_q2o_0_0_28 ^ d2o[15]) ^ d2o[17]) ^ d2o[19]) ^ d2o[21]) ^ d2o[23]) ^ d2o[25]) ^ d2o[26]) ^ d2o[28])
    q2o_0_0 <= ((_q2o_0_0_29 ^ d2o[30]) ^ p2o[0])
    _q2o_1_1_30 = ((((((((d2o[0] ^ d2o[2]) ^ d2o[3]) ^ d2o[5]) ^ d2o[6]) ^ d2o[9]) ^ d2o[10]) ^ d2o[12]) ^ d2o[13])
    _q2o_1_1_31 = ((((((((_q2o_1_1_30 ^ d2o[16]) ^ d2o[17]) ^ d2o[20]) ^ d2o[21]) ^ d2o[24]) ^ d2o[25]) ^ d2o[27]) ^ d2o[28])
    q2o_1_1 <= ((_q2o_1_1_31 ^ d2o[31]) ^ p2o[1])
    _q2o_2_2_32 = ((((((((d2o[1] ^ d2o[2]) ^ d2o[3]) ^ d2o[7]) ^ d2o[8]) ^ d2o[9]) ^ d2o[10]) ^ d2o[14]) ^ d2o[15])
    _q2o_2_2_33 = ((((((((_q2o_2_2_32 ^ d2o[16]) ^ d2o[17]) ^ d2o[22]) ^ d2o[23]) ^ d2o[24]) ^ d2o[25]) ^ d2o[29]) ^ d2o[30])
    q2o_2_2 <= ((_q2o_2_2_33 ^ d2o[31]) ^ p2o[2])
    _q2o_3_3_34 = ((((((((d2o[4] ^ d2o[5]) ^ d2o[6]) ^ d2o[7]) ^ d2o[8]) ^ d2o[9]) ^ d2o[10]) ^ d2o[18]) ^ d2o[19])
    q2o_3_3 <= (((((((_q2o_3_3_34 ^ d2o[20]) ^ d2o[21]) ^ d2o[22]) ^ d2o[23]) ^ d2o[24]) ^ d2o[25]) ^ p2o[3])
    _q2o_4_4_35 = ((((((((d2o[11] ^ d2o[12]) ^ d2o[13]) ^ d2o[14]) ^ d2o[15]) ^ d2o[16]) ^ d2o[17]) ^ d2o[18]) ^ d2o[19])
    q2o_4_4 <= (((((((_q2o_4_4_35 ^ d2o[20]) ^ d2o[21]) ^ d2o[22]) ^ d2o[23]) ^ d2o[24]) ^ d2o[25]) ^ p2o[4])
    q2o_5_5 <= ((((((d2o[26] ^ d2o[27]) ^ d2o[28]) ^ d2o[29]) ^ d2o[30]) ^ d2o[31]) ^ p2o[5])
    q2o <= cat(q2o_5_5, q2o_4_4, q2o_3_3, q2o_2_2, q2o_1_1, q2o_0_0)
    _fec_w2_synd_fw_6_0_36 = ((((ecc_mask_global_en & ecc_mask_frf_en) & (~mbist_run_1f)).replicate(7) & ecc_mask_data) | (mbist_run_1f.replicate(7) & fec_mbist_wdata_1f[6..0]))
    fec_w2_synd_fw_6_0 <= ((s2o & (~mbist_run_1f).replicate(7)) ^ _fec_w2_synd_fw_6_0_36)
    fec_w2_synd_fw_13_7 <= ((s2e & (~mbist_run_1f).replicate(7)) ^ _fec_w2_synd_fw_6_0_36)
    fec_w2_synd_fw <= cat(fec_w2_synd_fw_13_7, fec_w2_synd_fw_6_0)
    _s2e_0_0_37 = ((((((((w2e[0] ^ w2e[1]) ^ w2e[3]) ^ w2e[4]) ^ w2e[6]) ^ w2e[8]) ^ w2e[10]) ^ w2e[11]) ^ w2e[13])
    _s2e_0_0_38 = ((((((((_s2e_0_0_37 ^ w2e[15]) ^ w2e[17]) ^ w2e[19]) ^ w2e[21]) ^ w2e[23]) ^ w2e[25]) ^ w2e[26]) ^ w2e[28])
    s2e_0_0 <= (_s2e_0_0_38 ^ w2e[30])
    _s2e_1_1_39 = ((((((((w2e[0] ^ w2e[2]) ^ w2e[3]) ^ w2e[5]) ^ w2e[6]) ^ w2e[9]) ^ w2e[10]) ^ w2e[12]) ^ w2e[13])
    _s2e_1_1_40 = ((((((((_s2e_1_1_39 ^ w2e[16]) ^ w2e[17]) ^ w2e[20]) ^ w2e[21]) ^ w2e[24]) ^ w2e[25]) ^ w2e[27]) ^ w2e[28])
    s2e_1_1 <= (_s2e_1_1_40 ^ w2e[31])
    _s2e_2_2_41 = ((((((((w2e[1] ^ w2e[2]) ^ w2e[3]) ^ w2e[7]) ^ w2e[8]) ^ w2e[9]) ^ w2e[10]) ^ w2e[14]) ^ w2e[15])
    _s2e_2_2_42 = ((((((((_s2e_2_2_41 ^ w2e[16]) ^ w2e[17]) ^ w2e[22]) ^ w2e[23]) ^ w2e[24]) ^ w2e[25]) ^ w2e[29]) ^ w2e[30])
    s2e_2_2 <= (_s2e_2_2_42 ^ w2e[31])
    _s2e_3_3_43 = ((((((((w2e[4] ^ w2e[5]) ^ w2e[6]) ^ w2e[7]) ^ w2e[8]) ^ w2e[9]) ^ w2e[10]) ^ w2e[18]) ^ w2e[19])
    s2e_3_3 <= ((((((_s2e_3_3_43 ^ w2e[20]) ^ w2e[21]) ^ w2e[22]) ^ w2e[23]) ^ w2e[24]) ^ w2e[25])
    _s2e_4_4_44 = ((((((((w2e[11] ^ w2e[12]) ^ w2e[13]) ^ w2e[14]) ^ w2e[15]) ^ w2e[16]) ^ w2e[17]) ^ w2e[18]) ^ w2e[19])
    s2e_4_4 <= ((((((_s2e_4_4_44 ^ w2e[20]) ^ w2e[21]) ^ w2e[22]) ^ w2e[23]) ^ w2e[24]) ^ w2e[25])
    s2e_5_5 <= (((((w2e[26] ^ w2e[27]) ^ w2e[28]) ^ w2e[29]) ^ w2e[30]) ^ w2e[31])
    _s2e_6_6_45 = ((((((((w2e[0] ^ w2e[1]) ^ w2e[2]) ^ w2e[4]) ^ w2e[5]) ^ w2e[7]) ^ w2e[10]) ^ w2e[11]) ^ w2e[12])
    _s2e_6_6_46 = ((((((((_s2e_6_6_45 ^ w2e[14]) ^ w2e[17]) ^ w2e[18]) ^ w2e[21]) ^ w2e[23]) ^ w2e[24]) ^ w2e[26]) ^ w2e[27])
    s2e_6_6 <= (_s2e_6_6_46 ^ w2e[29])
    s2e <= cat(s2e_6_6, s2e_5_5, s2e_4_4, s2e_3_3, s2e_2_2, s2e_1_1, s2e_0_0)
    _s2o_0_0_47 = ((((((((w2o[0] ^ w2o[1]) ^ w2o[3]) ^ w2o[4]) ^ w2o[6]) ^ w2o[8]) ^ w2o[10]) ^ w2o[11]) ^ w2o[13])
    _s2o_0_0_48 = ((((((((_s2o_0_0_47 ^ w2o[15]) ^ w2o[17]) ^ w2o[19]) ^ w2o[21]) ^ w2o[23]) ^ w2o[25]) ^ w2o[26]) ^ w2o[28])
    s2o_0_0 <= (_s2o_0_0_48 ^ w2o[30])
    _s2o_1_1_49 = ((((((((w2o[0] ^ w2o[2]) ^ w2o[3]) ^ w2o[5]) ^ w2o[6]) ^ w2o[9]) ^ w2o[10]) ^ w2o[12]) ^ w2o[13])
    _s2o_1_1_50 = ((((((((_s2o_1_1_49 ^ w2o[16]) ^ w2o[17]) ^ w2o[20]) ^ w2o[21]) ^ w2o[24]) ^ w2o[25]) ^ w2o[27]) ^ w2o[28])
    s2o_1_1 <= (_s2o_1_1_50 ^ w2o[31])
    _s2o_2_2_51 = ((((((((w2o[1] ^ w2o[2]) ^ w2o[3]) ^ w2o[7]) ^ w2o[8]) ^ w2o[9]) ^ w2o[10]) ^ w2o[14]) ^ w2o[15])
    _s2o_2_2_52 = ((((((((_s2o_2_2_51 ^ w2o[16]) ^ w2o[17]) ^ w2o[22]) ^ w2o[23]) ^ w2o[24]) ^ w2o[25]) ^ w2o[29]) ^ w2o[30])
    s2o_2_2 <= (_s2o_2_2_52 ^ w2o[31])
    _s2o_3_3_53 = ((((((((w2o[4] ^ w2o[5]) ^ w2o[6]) ^ w2o[7]) ^ w2o[8]) ^ w2o[9]) ^ w2o[10]) ^ w2o[18]) ^ w2o[19])
    s2o_3_3 <= ((((((_s2o_3_3_53 ^ w2o[20]) ^ w2o[21]) ^ w2o[22]) ^ w2o[23]) ^ w2o[24]) ^ w2o[25])
    _s2o_4_4_54 = ((((((((w2o[11] ^ w2o[12]) ^ w2o[13]) ^ w2o[14]) ^ w2o[15]) ^ w2o[16]) ^ w2o[17]) ^ w2o[18]) ^ w2o[19])
    s2o_4_4 <= ((((((_s2o_4_4_54 ^ w2o[20]) ^ w2o[21]) ^ w2o[22]) ^ w2o[23]) ^ w2o[24]) ^ w2o[25])
    s2o_5_5 <= (((((w2o[26] ^ w2o[27]) ^ w2o[28]) ^ w2o[29]) ^ w2o[30]) ^ w2o[31])
    _s2o_6_6_55 = ((((((((w2o[0] ^ w2o[1]) ^ w2o[2]) ^ w2o[4]) ^ w2o[5]) ^ w2o[7]) ^ w2o[10]) ^ w2o[11]) ^ w2o[12])
    _s2o_6_6_56 = ((((((((_s2o_6_6_55 ^ w2o[14]) ^ w2o[17]) ^ w2o[18]) ^ w2o[21]) ^ w2o[23]) ^ w2o[24]) ^ w2o[26]) ^ w2o[27])
    s2o_6_6 <= (_s2o_6_6_56 ^ w2o[29])
    s2o <= cat(s2o_6_6, s2o_5_5, s2o_4_4, s2o_3_3, s2o_2_2, s2o_1_1, s2o_0_0)
  end
end
