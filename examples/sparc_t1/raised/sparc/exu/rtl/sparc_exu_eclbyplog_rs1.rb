# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_eclbyplog_rs1.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/sparc/exu/rtl/sparc_exu_eclbyplog_rs1.v:33 (fixed configuration)
class SparcExuEclbyplogRs1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_eclbyplog_rs1"
  end

  output :rs_sel_mux1_m
  output :rs_sel_mux1_w
  output :rs_sel_mux1_w2
  output :rs_sel_mux1_other
  output :rs_sel_mux2_usemux1
  output :rs_sel_mux2_rf
  output :rs_sel_mux2_e
  output :rs_sel_mux2_ld
  output :rs_sel_longmux_g2
  output :rs_sel_longmux_w2
  output :rs_sel_longmux_ldxa
  output :ecl_byp_rcc_mux1_sel_m
  output :ecl_byp_rcc_mux1_sel_w
  output :ecl_byp_rcc_mux1_sel_w2
  output :ecl_byp_rcc_mux1_sel_other
  output :ecl_byp_rcc_mux2_sel_usemux1
  output :ecl_byp_rcc_mux2_sel_rf
  output :ecl_byp_rcc_mux2_sel_e
  output :ecl_byp_rcc_mux2_sel_ld
  input :sehold
  input :use_other
  input :rs, width: 5
  input :rd_e, width: 5
  input :rd_m, width: 5
  input :ecl_irf_rd_w, width: 5
  input :ld_rd_g, width: 5
  input :wb_byplog_rd_w2, width: 5
  input :wb_byplog_rd_g2, width: 5
  input :tid_d, width: 2
  input :thr_match_de
  input :thr_match_dm
  input :ecl_irf_tid_w, width: 2
  input :ld_thr_match_dg
  input :wb_byplog_tid_w2, width: 2
  input :ld_thr_match_dg2
  input :ifu_exu_kill_e
  input :wb_e
  input :bypass_m
  input :lsu_exu_dfill_vld_g
  input :bypass_w
  input :wb_byplog_wen_w2
  input :wb_byplog_wen_g2
  input :ecl_byp_ldxa_g

  wire :use_e
  wire :use_m
  wire :use_w
  wire :use_w2
  wire :use_rf
  wire :use_ld
  wire :use_ldxa
  wire :match_e
  wire :match_m
  wire :match_w
  wire :match_w2
  wire :match_ld
  wire :match_g2
  wire :bypass
  wire :rs_is_nonzero
  wire :rcc_bypass
  wire :w_comp7_in1, width: 7
  wire :w_comp7_in2, width: 7
  wire :w2_comp7_in1, width: 7
  wire :w2_comp7_in2, width: 7

  instance :w_comp7, SparcExuEclcomp7
  port [:w_comp7, :out] => :match_w
  port :w_comp7_in1 => [:w_comp7, :in1]
  port :w_comp7_in2 => [:w_comp7, :in2]

  instance :w2_comp7, SparcExuEclcomp7
  port [:w2_comp7, :out] => :match_w2
  port :w2_comp7_in1 => [:w2_comp7, :in1]
  port :w2_comp7_in2 => [:w2_comp7, :in2]

  behavior do
    rs_is_nonzero <= ((((rs[0] | rs[1]) | rs[2]) | rs[3]) | rs[4])
    bypass <= ((rs_is_nonzero & (~use_other)) & (~sehold))
    use_e <= ((match_e & wb_e) & (~ifu_exu_kill_e))
    use_m <= ((match_m & bypass_m) & (~use_e))
    use_w <= (((match_w & bypass_w) & (~use_m)) & (~use_e))
    use_ld <= ((match_ld & lsu_exu_dfill_vld_g) & (~ecl_byp_ldxa_g))
    use_ldxa <= (match_ld & ecl_byp_ldxa_g)
    use_w2 <= ((((match_w2 & wb_byplog_wen_w2) | (match_g2 & wb_byplog_wen_g2)) & (~use_e)) & (~use_m))
    use_rf <= ((((((~use_w2) & (~use_w)) & (~use_m)) & (~use_e)) & (~use_ld)) & (~use_ldxa))
    rs_sel_mux2_e <= (use_e & bypass)
    rs_sel_mux2_rf <= ((use_rf | (~bypass)) & (~use_other))
    rs_sel_mux2_ld <= (((((use_ld & (~use_e)) & (~use_w)) & (~use_m)) & (~use_w2)) & bypass)
    rs_sel_mux2_usemux1 <= ((use_other & (~sehold)) | ((~rs_sel_mux1_other) & (~use_e)))
    rs_sel_mux1_other <= (~((((use_m | use_w) | use_w2) | use_ldxa) & bypass))
    rs_sel_mux1_w2 <= ((use_ldxa | use_w2) & bypass)
    rs_sel_mux1_w <= (((use_w & (~use_w2)) & (~use_ldxa)) & bypass)
    rs_sel_mux1_m <= (((use_m & (~use_w2)) & (~use_ldxa)) & bypass)
    rs_sel_longmux_ldxa <= use_ldxa
    rs_sel_longmux_g2 <= ((match_g2 & wb_byplog_wen_g2) & (~use_ldxa))
    rs_sel_longmux_w2 <= ((~use_ldxa) & (~(match_g2 & wb_byplog_wen_g2)))
    rcc_bypass <= rs_is_nonzero
    ecl_byp_rcc_mux2_sel_e <= (use_e & rcc_bypass)
    ecl_byp_rcc_mux2_sel_rf <= (use_rf | (~rcc_bypass))
    ecl_byp_rcc_mux2_sel_ld <= (((((use_ld & (~use_e)) & (~use_w)) & (~use_m)) & (~use_w2)) & rcc_bypass)
    ecl_byp_rcc_mux2_sel_usemux1 <= (((((use_m | use_w) | use_w2) | use_ldxa) & rcc_bypass) & (~use_e))
    ecl_byp_rcc_mux1_sel_other <= (~(((use_m | use_w) | use_w2) | use_ldxa))
    ecl_byp_rcc_mux1_sel_w2 <= (use_w2 | use_ldxa)
    ecl_byp_rcc_mux1_sel_w <= ((use_w & (~use_w2)) & (~use_ldxa))
    ecl_byp_rcc_mux1_sel_m <= ((use_m & (~use_w2)) & (~use_ldxa))
    match_e <= (thr_match_de & (rs == rd_e))
    match_m <= (thr_match_dm & (rs == rd_m))
    match_ld <= (ld_thr_match_dg & (rs == ld_rd_g))
    match_g2 <= (ld_thr_match_dg2 & (rs == wb_byplog_rd_g2))
    w_comp7_in1 <= cat(tid_d, rs)
    w_comp7_in2 <= cat(ecl_irf_tid_w, ecl_irf_rd_w)
    w2_comp7_in1 <= cat(tid_d, rs)
    w2_comp7_in2 <= cat(wb_byplog_tid_w2, wb_byplog_rd_w2)
  end
end
