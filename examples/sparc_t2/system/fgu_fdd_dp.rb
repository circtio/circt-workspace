# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fdd_dp.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fdd_dp.v:35 (fixed configuration)
class FguFddDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fdd_dp"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  output :scan_out
  input :div_clken_rep0
  input :fad_rs1_fmt_fx1_rep01, width: 64
  input :fad_rs2_fmt_fx1_rep01, width: 64
  input :fac_div_valid_fx1_rep0
  input :fac_divq_valid_fx1_rep0
  input :fdc_asign_lth
  input :fdc_bsign_lth
  input :fdc_bsign_lth_
  input :fdc_pe_cycle3
  input :fdc_pe_cmux_sel
  input :fdc_pe_smux_sel, width: 3
  input :fdc_pe_xsht_ctl, width: 6
  input :fdc_ie_fsqrt_valid_even
  input :fdc_ie_fsqrt_valid_even_
  input :fdc_ie_fsqrt_valid_odd
  input :fdc_ie_fsqrt_valid_odd_
  input :fdc_ie_rmux_sel, width: 5
  input :fdc_ie_dmux_sel, width: 3
  input :fdc_flt_increment
  input :fdc_pte_clasel, width: 2
  input :fdc_pte_csa_cin
  input :fdc_pte_cycle2
  input :fdc_emin_lth
  input :fdc_pte_qsel, width: 3
  input :fdc_pte_stall_
  input :fdc_flt_round, width: 2
  input :fdc_idiv_ctl, width: 5
  input :fdc_fdx_cin_in
  input :fdc_qsel00, width: 3
  input :fdc_qsel1, width: 3
  input :fdc_q_in, width: 2
  input :fdc_qm1_in, width: 2
  output :fdd_result, width: 64
  output :fdd_pte_cla_early_b63
  output :fdd_pe_clth, width: 64
  output :fdd_cla_zero32_
  output :fdd_cla_zero64_
  output :fdd_fdx_din0
  output :fdd_fdx_din1
  output :fdd_fdx_cin64
  output :fdd_fdq00_10_sum, width: 5
  output :fdd_fdq00_10_carry, width: 5
  output :fdd_fdq1p_sum, width: 4
  output :fdd_fdq1p_carry, width: 4
  output :fdd_fdq1n_sum, width: 4
  output :fdd_fdq1n_carry, width: 4

  wire :stop
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :q_rs1_ff_scanin
  wire :q_rs1_ff_scanout
  wire :q_rs1_fx1, width: 64
  wire :q_rs2_ff_scanin
  wire :q_rs2_ff_scanout
  wire :q_rs2_fx1, width: 64
  wire :ipe_clth_scanin
  wire :ipe_clth_scanout
  wire :pe_xsht1, width: 64
  wire :ipe_slth_scanin
  wire :ipe_slth_scanout
  wire :pe_slth, width: 64
  wire :pe_xsht0, width: 64
  wire :bsign_buff0
  wire :bsign_buff1
  wire :pe_divisor, width: 66
  wire :pe_aop_sh, width: 66
  wire :sum_new, width: 66
  wire :divisor_new, width: 66
  wire :engine_start
  wire :engine_start_
  wire :ie_s00lth_scanin
  wire :ie_s00lth_scanout
  wire :s21, width: 65
  wire :s1, width: 65
  wire :s20, width: 65
  wire :s0, width: 66
  wire :ie_c00lth_scanin
  wire :ie_c00lth_scanout
  wire :c21, width: 64
  wire :c1, width: 64
  wire :c20, width: 64
  wire :c0, width: 64
  wire :d2_00_in, width: 66
  wire :d1, width: 66
  wire :sqe_cnt1, width: 66
  wire :d2_p1_in, width: 66
  wire :flip1, width: 66
  wire :d2_m1xor, width: 66
  wire :d2_m1_in, width: 66
  wire :ie_d00lth_scanin
  wire :ie_d00lth_scanout
  wire :d0, width: 66
  wire :sqe_cnt13, width: 65
  wire :effd2_p1_p1in, width: 65
  wire :sqe_cnt3, width: 65
  wire :effd2_00_p1in, width: 65
  wire :effd2_m1_p1in, width: 65
  wire :effd2_xx_p1in, width: 65
  wire :ie_d00lthp1_scanin
  wire :ie_d00lthp1_scanout
  wire :effd0_p1_, width: 65
  wire :sqe_cnt23, width: 65
  wire :effd2_p1_m1in, width: 65
  wire :sqe_cnt123, width: 65
  wire :effd2_00_m1in, width: 65
  wire :effd2_m1_m1in, width: 65
  wire :ie_d00lthm1_scanin
  wire :ie_d00lthm1_scanout
  wire :effd0_m1, width: 65
  wire :ie_csa11_unused
  wire :c11, width: 64
  wire :s11, width: 65
  wire :ie_csa10_unused
  wire :c10, width: 64
  wire :s10, width: 65
  wire :d1_00_in, width: 66
  wire :sqe_cnt0, width: 66
  wire :d1_p1_in, width: 66
  wire :flip0, width: 66
  wire :d1_m1xor, width: 66
  wire :d1_m1_in, width: 66
  wire :sqe_cnt02, width: 66
  wire :effd1_p1_p1in, width: 65
  wire :sqe_cnt2, width: 65
  wire :effd1_00_p1in, width: 65
  wire :effd1_m1_p1in, width: 65
  wire :effd1_p1_, width: 65
  wire :sqe_cnt12, width: 65
  wire :effd1_p1_m1in, width: 65
  wire :sqe_cnt012, width: 66
  wire :effd1_00_m1in, width: 65
  wire :effd1_m1_m1in, width: 65
  wire :effd1_m1, width: 65
  wire :ie_csa21_unused
  wire :ie_csa20_unused
  wire :q_lth, width: 66
  wire :q_in, width: 64
  wire :ie_qlth_scanin
  wire :ie_qlth_scanout
  wire :qm1_lth, width: 66
  wire :qm1_in, width: 64
  wire :ie_qm1lth_scanin
  wire :ie_qm1lth_scanout
  wire :qm1_lth_, width: 65
  wire :pte_q, width: 64
  wire :pte_qm1_, width: 64
  wire :ipte_csa_unused
  wire :pte_carry, width: 63
  wire :pte_sum, width: 64
  wire :ipte_clalth0_scanin
  wire :ipte_clalth0_scanout
  wire :pte_cla, width: 64
  wire :pte_clalth0, width: 65
  wire :ipte_clalth1_scanin
  wire :ipte_clalth1_scanout
  wire :pte_clalth1, width: 65
  wire :pte_cla_cout
  wire :ipte_result_scanin
  wire :ipte_result_scanout
  wire :isqe_cnt_scanin
  wire :isqe_cnt_scanout
  wire :sqe_cnt2_, width: 66
  wire :sqe_cnt0_, width: 66
  wire :isqe_flip_scanin
  wire :isqe_flip_scanout
  wire :sqe_cnt1_, width: 66
  wire :sqe_cnt01, width: 65
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :q_rs1_ff_dout, width: 64
  wire :q_rs2_ff_dout, width: 64
  wire :ipe_clth_sel1
  wire :ipe_clth_dout, width: 64
  wire :ipe_slth_din0, width: 64
  wire :ipe_slth_sel0
  wire :ipe_slth_sel1
  wire :ipe_slth_sel2
  wire :ipe_slth_dout, width: 64
  wire :ipe_xsht0_din1, width: 64
  wire :ipe_xsht0_din2, width: 64
  wire :ipe_xsht0_din3, width: 64
  wire :ipe_xsht0_din4, width: 64
  wire :ipe_xsht0_din5, width: 64
  wire :ipe_xsht0_din6, width: 64
  wire :ipe_xsht0_din7, width: 64
  wire :ipe_xsht0_sel, width: 3
  wire :ipe_xsht0_dout, width: 64
  wire :ipe_xsht1_din1, width: 64
  wire :ipe_xsht1_din2, width: 64
  wire :ipe_xsht1_din3, width: 64
  wire :ipe_xsht1_din4, width: 64
  wire :ipe_xsht1_din5, width: 64
  wire :ipe_xsht1_din6, width: 64
  wire :ipe_xsht1_din7, width: 64
  wire :ipe_xsht1_sel, width: 3
  wire :ipe_xsht1_dout, width: 64
  wire :ipe_bsign_buf_din, width: 2
  wire :ipe_bsign_buf_dout, width: 2
  wire :ipe_divxor_din1, width: 64
  wire :ipe_divxor_dout, width: 64
  wire :ie_rmux_sel0
  wire :ie_rmux_din1, width: 66
  wire :ie_rmux_sel1
  wire :ie_rmux_din2, width: 66
  wire :ie_rmux_sel2
  wire :ie_rmux_din3, width: 66
  wire :ie_rmux_sel3
  wire :ie_rmux_din4, width: 66
  wire :ie_rmux_sel4
  wire :ie_rmux_dout, width: 66
  wire :ie_dmux_sel0
  wire :ie_dmux_din1, width: 66
  wire :ie_dmux_sel1
  wire :ie_dmux_din2, width: 66
  wire :ie_dmux_sel2
  wire :ie_dmux_dout, width: 66
  wire :ie_s00lth_din0, width: 66
  wire :ie_s00lth_sel0
  wire :ie_s00lth_din1, width: 66
  wire :ie_s00lth_sel1
  wire :ie_s00lth_din2, width: 66
  wire :ie_s00lth_sel2
  wire :ie_s00lth_dout, width: 66
  wire :ie_c00lth_sel0
  wire :ie_c00lth_din1, width: 64
  wire :ie_c00lth_sel1
  wire :ie_c00lth_sel2
  wire :ie_c00lth_din3, width: 64
  wire :ie_c00lth_dout, width: 64
  wire :ie_d00lth_p1or_dout, width: 66
  wire :ie_d00lth_m1xor_dout, width: 66
  wire :ie_d00lth_m1or_dout, width: 66
  wire :ie_d00lth_sel0
  wire :ie_d00lth_sel1
  wire :ie_d00lth_sel2
  wire :ie_d00lth_dout, width: 66
  wire :ie_d00lthp1_p1nor_din0, width: 65
  wire :ie_d00lthp1_p1nor_dout, width: 65
  wire :ie_d00lthp1_00nor_din0, width: 65
  wire :ie_d00lthp1_00nor_dout, width: 65
  wire :ie_d00lthp1_m1nor_din0, width: 65
  wire :ie_d00lthp1_m1nor_dout, width: 65
  wire :ie_d00lthp1_xxnor_din0, width: 65
  wire :ie_d00lthp1_xxnor_din1, width: 65
  wire :ie_d00lthp1_xxnor_dout, width: 65
  wire :ie_d00lthp1_sel0
  wire :ie_d00lthp1_sel1
  wire :ie_d00lthp1_sel2
  wire :ie_d00lthp1_dout, width: 65
  wire :ie_d00lthm1_p1or_din0, width: 65
  wire :ie_d00lthm1_p1or_dout, width: 65
  wire :ie_d00lthm1_00or_din0, width: 65
  wire :ie_d00lthm1_00or_dout, width: 65
  wire :ie_d00lthm1_m1or_din0, width: 65
  wire :ie_d00lthm1_m1or_dout, width: 65
  wire :ie_d00lthm1_sel0
  wire :ie_d00lthm1_sel1
  wire :ie_d00lthm1_sel2
  wire :ie_d00lthm1_din3, width: 65
  wire :ie_d00lthm1_dout, width: 65
  wire :ie_csa11_i0, width: 65
  wire :ie_csa11_i1, width: 65
  wire :ie_csa11_carry, width: 65
  wire :ie_csa11_sum, width: 65
  wire :ie_csa10_i0, width: 65
  wire :ie_csa10_i1, width: 65
  wire :ie_csa10_carry, width: 65
  wire :ie_csa10_sum, width: 65
  wire :ie_s1mux_sel0
  wire :ie_s1mux_din1, width: 65
  wire :ie_s1mux_sel1
  wire :ie_s1mux_sel2
  wire :ie_s1mux_dout, width: 65
  wire :ie_c1mux_sel0
  wire :ie_c1mux_din1, width: 64
  wire :ie_c1mux_sel1
  wire :ie_c1mux_sel2
  wire :ie_c1mux_dout, width: 64
  wire :ie_d1mux_p1or_dout, width: 66
  wire :ie_d1mux_m1xor_dout, width: 66
  wire :ie_d1mux_m1or_dout, width: 66
  wire :ie_d1mux_sel0
  wire :ie_d1mux_sel1
  wire :ie_d1mux_sel2
  wire :ie_d1mux_dout, width: 66
  wire :ie_d1muxp1_p1nor_din0, width: 65
  wire :ie_d1muxp1_p1nor_din1, width: 65
  wire :ie_d1muxp1_p1nor_dout, width: 65
  wire :ie_d1muxp1_00nor_din0, width: 65
  wire :ie_d1muxp1_00nor_dout, width: 65
  wire :ie_d1muxp1_m1nor_din0, width: 65
  wire :ie_d1muxp1_m1nor_din1, width: 65
  wire :ie_d1muxp1_m1nor_dout, width: 65
  wire :ie_d1muxp1_sel0
  wire :ie_d1muxp1_sel1
  wire :ie_d1muxp1_sel2
  wire :ie_d1muxp1_dout, width: 65
  wire :ie_d1muxm1_p1or_din0, width: 65
  wire :ie_d1muxm1_p1or_dout, width: 65
  wire :ie_d1muxm1_00or_din0, width: 65
  wire :ie_d1muxm1_00or_din1, width: 65
  wire :ie_d1muxm1_00or_dout, width: 65
  wire :ie_d1muxm1_m1or_din0, width: 65
  wire :ie_d1muxm1_m1or_dout, width: 65
  wire :ie_d1muxm1_sel0
  wire :ie_d1muxm1_sel1
  wire :ie_d1muxm1_sel2
  wire :ie_d1muxm1_dout, width: 65
  wire :ie_csa21_i0, width: 65
  wire :ie_csa21_i1, width: 65
  wire :ie_csa21_carry, width: 65
  wire :ie_csa21_sum, width: 65
  wire :ie_csa20_i0, width: 65
  wire :ie_csa20_i1, width: 65
  wire :ie_csa20_carry, width: 65
  wire :ie_csa20_sum, width: 65
  wire :ie_qmuxh_din0, width: 64
  wire :ie_qmuxh_din1, width: 64
  wire :ie_qmuxh_dout, width: 64
  wire :ie_qlth_din, width: 66
  wire :ie_qlth_dout, width: 66
  wire :ie_qm1muxh_din0, width: 64
  wire :ie_qm1muxh_din1, width: 64
  wire :ie_qm1muxh_dout, width: 64
  wire :ie_qm1lth_din, width: 66
  wire :ie_qm1lth_dout, width: 66
  wire :ie_qm1inv_din, width: 65
  wire :ie_qm1inv_dout, width: 65
  wire :ipte_qmux_din0, width: 64
  wire :ipte_qmux_din1, width: 64
  wire :ipte_qmux_din2, width: 64
  wire :ipte_qmux_din3, width: 64
  wire :ipte_qmux_sel0
  wire :ipte_qmux_sel1
  wire :ipte_qmux_sel2
  wire :ipte_qmux_dout, width: 64
  wire :ipte_qm1mux_din0, width: 64
  wire :ipte_qm1mux_din1, width: 64
  wire :ipte_qm1mux_din2, width: 64
  wire :ipte_qm1mux_din3, width: 64
  wire :ipte_qm1mux_sel0
  wire :ipte_qm1mux_sel1
  wire :ipte_qm1mux_sel2
  wire :ipte_qm1mux_dout, width: 64
  wire :ipte_csa_i2, width: 64
  wire :ipte_csa_carry, width: 64
  wire :ipte_csa_sum, width: 64
  wire :ipte_clalth0_din0, width: 65
  wire :ipte_clalth0_din2, width: 65
  wire :ipte_clalth0_din3, width: 65
  wire :ipte_clalth0_din4, width: 65
  wire :ipte_clalth0_din5, width: 65
  wire :ipte_clalth0_sel0
  wire :ipte_clalth0_sel1
  wire :ipte_clalth0_sel3
  wire :ipte_clalth0_dout, width: 65
  wire :ipte_clalth1_din0, width: 65
  wire :ipte_clalth1_din1, width: 65
  wire :ipte_clalth1_din2, width: 65
  wire :ipte_clalth1_din3, width: 65
  wire :ipte_clalth1_sel0
  wire :ipte_clalth1_sel1
  wire :ipte_clalth1_dout, width: 65
  wire :ipte_cla_cin
  wire :ipte_cla_din0, width: 64
  wire :ipte_cla_din1, width: 64
  wire :ipte_cla_dout, width: 64
  wire :ipte_cla63_and_din0
  wire :ipte_claz_din0, width: 64
  wire :ipte_claz_din1, width: 64
  wire :ipte_claz_cin
  wire :ipte_result_din0, width: 64
  wire :ipte_result_din1, width: 64
  wire :ipte_result_din2, width: 64
  wire :ipte_result_din3, width: 64
  wire :ipte_result_din4, width: 64
  wire :ipte_result_sel0
  wire :ipte_result_sel1
  wire :ipte_result_sel2
  wire :ipte_result_sel3
  wire :ipte_result_sel4
  wire :ipte_result_dout, width: 64
  wire :isqe_cnt_din0, width: 66
  wire :isqe_cnt_dout, width: 66
  wire :isqe_cntinv_dout, width: 66
  wire :isqe_flip_sel0
  wire :isqe_flip_dout, width: 66
  wire :isqe_flip1_sel0
  wire :isqe_flip1_sel1
  wire :isqe_flip1_dout, width: 66
  wire :isqe_cnt012_dout, width: 66
  wire :isqe_cnt01_din0, width: 65
  wire :isqe_cnt01_din1, width: 65
  wire :isqe_cnt01_dout, width: 65
  wire :isqe_cnt02_dout, width: 66

  instance :test_rep0, FguFddDpBuffMacroDbuff32xRep1Stack66cWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :q_rs1_ff, FguFddDpMsffMacroStack66cWidth64
  port :fad_rs1_fmt_fx1_rep01 => [:q_rs1_ff, :din]
  port :l2clk => [:q_rs1_ff, :clk]
  port :fac_divq_valid_fx1_rep0 => [:q_rs1_ff, :en]
  port :se => [:q_rs1_ff, :se]
  port :q_rs1_ff_scanin => [:q_rs1_ff, :scan_in]
  port :siclk => [:q_rs1_ff, :siclk]
  port :soclk => [:q_rs1_ff, :soclk]
  port :pce_ov => [:q_rs1_ff, :pce_ov]
  port :stop => [:q_rs1_ff, :stop]
  port [:q_rs1_ff, :dout] => :q_rs1_ff_dout
  port [:q_rs1_ff, :scan_out] => :q_rs1_ff_scanout

  instance :q_rs2_ff, FguFddDpMsffMacroStack66cWidth64
  port :fad_rs2_fmt_fx1_rep01 => [:q_rs2_ff, :din]
  port :l2clk => [:q_rs2_ff, :clk]
  port :fac_divq_valid_fx1_rep0 => [:q_rs2_ff, :en]
  port :se => [:q_rs2_ff, :se]
  port :q_rs2_ff_scanin => [:q_rs2_ff, :scan_in]
  port :siclk => [:q_rs2_ff, :siclk]
  port :soclk => [:q_rs2_ff, :soclk]
  port :pce_ov => [:q_rs2_ff, :pce_ov]
  port :stop => [:q_rs2_ff, :stop]
  port [:q_rs2_ff, :dout] => :q_rs2_ff_dout
  port [:q_rs2_ff, :scan_out] => :q_rs2_ff_scanout

  instance :ipe_clth, FguFddDpMsffMacroMuxAopePorts3Stack66cWidth64
  port :pe_xsht1 => [:ipe_clth, :din0]
  port :fad_rs2_fmt_fx1_rep01 => [:ipe_clth, :din1]
  port :q_rs2_fx1 => [:ipe_clth, :din2]
  port :fdc_pe_cmux_sel => [:ipe_clth, :sel0]
  port :ipe_clth_sel1 => [:ipe_clth, :sel1]
  port :l2clk => [:ipe_clth, :clk]
  port :div_clken_rep0 => [:ipe_clth, :en]
  port :se => [:ipe_clth, :se]
  port :ipe_clth_scanin => [:ipe_clth, :scan_in]
  port :siclk => [:ipe_clth, :siclk]
  port :soclk => [:ipe_clth, :soclk]
  port :pce_ov => [:ipe_clth, :pce_ov]
  port :stop => [:ipe_clth, :stop]
  port [:ipe_clth, :dout] => :ipe_clth_dout
  port [:ipe_clth, :scan_out] => :ipe_clth_scanout

  instance :ipe_slth, FguFddDpMsffMacroMuxAopePorts4Stack66cWidth64
  port :ipe_slth_din0 => [:ipe_slth, :din0]
  port :fdd_pe_clth => [:ipe_slth, :din1]
  port :fad_rs1_fmt_fx1_rep01 => [:ipe_slth, :din2]
  port :q_rs1_fx1 => [:ipe_slth, :din3]
  port :ipe_slth_sel0 => [:ipe_slth, :sel0]
  port :ipe_slth_sel1 => [:ipe_slth, :sel1]
  port :ipe_slth_sel2 => [:ipe_slth, :sel2]
  port :l2clk => [:ipe_slth, :clk]
  port :div_clken_rep0 => [:ipe_slth, :en]
  port :se => [:ipe_slth, :se]
  port :ipe_slth_scanin => [:ipe_slth, :scan_in]
  port :siclk => [:ipe_slth, :siclk]
  port :soclk => [:ipe_slth, :soclk]
  port :pce_ov => [:ipe_slth, :pce_ov]
  port :stop => [:ipe_slth, :stop]
  port [:ipe_slth, :dout] => :ipe_slth_dout
  port [:ipe_slth, :scan_out] => :ipe_slth_scanout

  instance :ipe_xsht0, FguFddDpMuxMacroMuxAodecPorts8Stack66cWidth64
  port :pe_slth => [:ipe_xsht0, :din0]
  port :ipe_xsht0_din1 => [:ipe_xsht0, :din1]
  port :ipe_xsht0_din2 => [:ipe_xsht0, :din2]
  port :ipe_xsht0_din3 => [:ipe_xsht0, :din3]
  port :ipe_xsht0_din4 => [:ipe_xsht0, :din4]
  port :ipe_xsht0_din5 => [:ipe_xsht0, :din5]
  port :ipe_xsht0_din6 => [:ipe_xsht0, :din6]
  port :ipe_xsht0_din7 => [:ipe_xsht0, :din7]
  port :ipe_xsht0_sel => [:ipe_xsht0, :sel]
  port [:ipe_xsht0, :dout] => :ipe_xsht0_dout

  instance :ipe_xsht1, FguFddDpMuxMacroMuxAodecPorts8Stack66cWidth64
  port :pe_xsht0 => [:ipe_xsht1, :din0]
  port :ipe_xsht1_din1 => [:ipe_xsht1, :din1]
  port :ipe_xsht1_din2 => [:ipe_xsht1, :din2]
  port :ipe_xsht1_din3 => [:ipe_xsht1, :din3]
  port :ipe_xsht1_din4 => [:ipe_xsht1, :din4]
  port :ipe_xsht1_din5 => [:ipe_xsht1, :din5]
  port :ipe_xsht1_din6 => [:ipe_xsht1, :din6]
  port :ipe_xsht1_din7 => [:ipe_xsht1, :din7]
  port :ipe_xsht1_sel => [:ipe_xsht1, :sel]
  port [:ipe_xsht1, :dout] => :ipe_xsht1_dout

  instance :ipe_bsign_buf, FguFddDpBuffMacroStack66cWidth2
  port :ipe_bsign_buf_din => [:ipe_bsign_buf, :din]
  port [:ipe_bsign_buf, :dout] => :ipe_bsign_buf_dout

  instance :ipe_divxor, FguFddDpXorMacroPorts2Stack66cWidth64
  port :fdd_pe_clth => [:ipe_divxor, :din0]
  port :ipe_divxor_din1 => [:ipe_divxor, :din1]
  port [:ipe_divxor, :dout] => :ipe_divxor_dout

  instance :ie_rmux, FguFddDpMuxMacroMuxAonpePorts5Stack66cWidth66
  port :pe_aop_sh => [:ie_rmux, :din0]
  port :ie_rmux_sel0 => [:ie_rmux, :sel0]
  port :ie_rmux_din1 => [:ie_rmux, :din1]
  port :ie_rmux_sel1 => [:ie_rmux, :sel1]
  port :ie_rmux_din2 => [:ie_rmux, :din2]
  port :ie_rmux_sel2 => [:ie_rmux, :sel2]
  port :ie_rmux_din3 => [:ie_rmux, :din3]
  port :ie_rmux_sel3 => [:ie_rmux, :sel3]
  port :ie_rmux_din4 => [:ie_rmux, :din4]
  port :ie_rmux_sel4 => [:ie_rmux, :sel4]
  port [:ie_rmux, :dout] => :ie_rmux_dout

  instance :ie_dmux, FguFddDpMuxMacroMuxAonpePorts3Stack66cWidth66
  port :pe_divisor => [:ie_dmux, :din0]
  port :ie_dmux_sel0 => [:ie_dmux, :sel0]
  port :ie_dmux_din1 => [:ie_dmux, :din1]
  port :ie_dmux_sel1 => [:ie_dmux, :sel1]
  port :ie_dmux_din2 => [:ie_dmux, :din2]
  port :ie_dmux_sel2 => [:ie_dmux, :sel2]
  port [:ie_dmux, :dout] => :ie_dmux_dout

  instance :ie_engstart_or, FguFddDpOrMacroPorts2Width1
  port :fac_div_valid_fx1_rep0 => [:ie_engstart_or, :din0]
  port :fdc_pe_cycle3 => [:ie_engstart_or, :din1]
  port [:ie_engstart_or, :dout] => :engine_start

  instance :ie_engstart_nor, FguFddDpNorMacroPorts2Width1
  port :fac_div_valid_fx1_rep0 => [:ie_engstart_nor, :din0]
  port :fdc_pe_cycle3 => [:ie_engstart_nor, :din1]
  port [:ie_engstart_nor, :dout] => :engine_start_

  instance :ie_s00lth, FguFddDpMsffMacroMuxAonpePorts4Stack66cWidth66
  port :ie_s00lth_din0 => [:ie_s00lth, :din0]
  port :ie_s00lth_sel0 => [:ie_s00lth, :sel0]
  port :ie_s00lth_din1 => [:ie_s00lth, :din1]
  port :ie_s00lth_sel1 => [:ie_s00lth, :sel1]
  port :ie_s00lth_din2 => [:ie_s00lth, :din2]
  port :ie_s00lth_sel2 => [:ie_s00lth, :sel2]
  port :sum_new => [:ie_s00lth, :din3]
  port :engine_start => [:ie_s00lth, :sel3]
  port :l2clk => [:ie_s00lth, :clk]
  port :div_clken_rep0 => [:ie_s00lth, :en]
  port :se => [:ie_s00lth, :se]
  port :ie_s00lth_scanin => [:ie_s00lth, :scan_in]
  port :siclk => [:ie_s00lth, :siclk]
  port :soclk => [:ie_s00lth, :soclk]
  port :pce_ov => [:ie_s00lth, :pce_ov]
  port :stop => [:ie_s00lth, :stop]
  port [:ie_s00lth, :dout] => :ie_s00lth_dout
  port [:ie_s00lth, :scan_out] => :ie_s00lth_scanout

  instance :ie_c00lth, FguFddDpMsffMacroMuxAonpePorts4Stack66cWidth64
  port :c21 => [:ie_c00lth, :din0]
  port :ie_c00lth_sel0 => [:ie_c00lth, :sel0]
  port :ie_c00lth_din1 => [:ie_c00lth, :din1]
  port :ie_c00lth_sel1 => [:ie_c00lth, :sel1]
  port :c20 => [:ie_c00lth, :din2]
  port :ie_c00lth_sel2 => [:ie_c00lth, :sel2]
  port :ie_c00lth_din3 => [:ie_c00lth, :din3]
  port :engine_start => [:ie_c00lth, :sel3]
  port :l2clk => [:ie_c00lth, :clk]
  port :div_clken_rep0 => [:ie_c00lth, :en]
  port :se => [:ie_c00lth, :se]
  port :ie_c00lth_scanin => [:ie_c00lth, :scan_in]
  port :siclk => [:ie_c00lth, :siclk]
  port :soclk => [:ie_c00lth, :soclk]
  port :pce_ov => [:ie_c00lth, :pce_ov]
  port :stop => [:ie_c00lth, :stop]
  port [:ie_c00lth, :dout] => :ie_c00lth_dout
  port [:ie_c00lth, :scan_out] => :ie_c00lth_scanout

  instance :ie_d00lth_p1or, FguFddDpOrMacroPorts2Stack66cWidth66
  port :d1 => [:ie_d00lth_p1or, :din0]
  port :sqe_cnt1 => [:ie_d00lth_p1or, :din1]
  port [:ie_d00lth_p1or, :dout] => :ie_d00lth_p1or_dout

  instance :ie_d00lth_m1xor, FguFddDpXorMacroPorts2Stack66cWidth66
  port :d1 => [:ie_d00lth_m1xor, :din0]
  port :flip1 => [:ie_d00lth_m1xor, :din1]
  port [:ie_d00lth_m1xor, :dout] => :ie_d00lth_m1xor_dout

  instance :ie_d00lth_m1or, FguFddDpOrMacroPorts2Stack66cWidth66
  port :d2_m1xor => [:ie_d00lth_m1or, :din0]
  port :sqe_cnt1 => [:ie_d00lth_m1or, :din1]
  port [:ie_d00lth_m1or, :dout] => :ie_d00lth_m1or_dout

  instance :ie_d00lth, FguFddDpMsffMacroMuxAonpePorts4Stack66cWidth66
  port :d2_m1_in => [:ie_d00lth, :din0]
  port :ie_d00lth_sel0 => [:ie_d00lth, :sel0]
  port :d2_00_in => [:ie_d00lth, :din1]
  port :ie_d00lth_sel1 => [:ie_d00lth, :sel1]
  port :d2_p1_in => [:ie_d00lth, :din2]
  port :ie_d00lth_sel2 => [:ie_d00lth, :sel2]
  port :divisor_new => [:ie_d00lth, :din3]
  port :engine_start => [:ie_d00lth, :sel3]
  port :l2clk => [:ie_d00lth, :clk]
  port :div_clken_rep0 => [:ie_d00lth, :en]
  port :se => [:ie_d00lth, :se]
  port :ie_d00lth_scanin => [:ie_d00lth, :scan_in]
  port :siclk => [:ie_d00lth, :siclk]
  port :soclk => [:ie_d00lth, :soclk]
  port :pce_ov => [:ie_d00lth, :pce_ov]
  port :stop => [:ie_d00lth, :stop]
  port [:ie_d00lth, :dout] => :ie_d00lth_dout
  port [:ie_d00lth, :scan_out] => :ie_d00lth_scanout

  instance :ie_d00lthp1_p1nor, FguFddDpNorMacroPorts2Stack66cWidth65
  port :ie_d00lthp1_p1nor_din0 => [:ie_d00lthp1_p1nor, :din0]
  port :sqe_cnt13 => [:ie_d00lthp1_p1nor, :din1]
  port [:ie_d00lthp1_p1nor, :dout] => :ie_d00lthp1_p1nor_dout

  instance :ie_d00lthp1_00nor, FguFddDpNorMacroPorts2Stack66cWidth65
  port :ie_d00lthp1_00nor_din0 => [:ie_d00lthp1_00nor, :din0]
  port :sqe_cnt3 => [:ie_d00lthp1_00nor, :din1]
  port [:ie_d00lthp1_00nor, :dout] => :ie_d00lthp1_00nor_dout

  instance :ie_d00lthp1_m1nor, FguFddDpNorMacroPorts2Stack66cWidth65
  port :ie_d00lthp1_m1nor_din0 => [:ie_d00lthp1_m1nor, :din0]
  port :sqe_cnt13 => [:ie_d00lthp1_m1nor, :din1]
  port [:ie_d00lthp1_m1nor, :dout] => :ie_d00lthp1_m1nor_dout

  instance :ie_d00lthp1_xxnor, FguFddDpNorMacroPorts2Stack66cWidth65
  port :ie_d00lthp1_xxnor_din0 => [:ie_d00lthp1_xxnor, :din0]
  port :ie_d00lthp1_xxnor_din1 => [:ie_d00lthp1_xxnor, :din1]
  port [:ie_d00lthp1_xxnor, :dout] => :ie_d00lthp1_xxnor_dout

  instance :ie_d00lthp1, FguFddDpMsffMacroMuxAonpePorts4Stack66cWidth65
  port :effd2_m1_p1in => [:ie_d00lthp1, :din0]
  port :ie_d00lthp1_sel0 => [:ie_d00lthp1, :sel0]
  port :effd2_00_p1in => [:ie_d00lthp1, :din1]
  port :ie_d00lthp1_sel1 => [:ie_d00lthp1, :sel1]
  port :effd2_p1_p1in => [:ie_d00lthp1, :din2]
  port :ie_d00lthp1_sel2 => [:ie_d00lthp1, :sel2]
  port :effd2_xx_p1in => [:ie_d00lthp1, :din3]
  port :engine_start => [:ie_d00lthp1, :sel3]
  port :l2clk => [:ie_d00lthp1, :clk]
  port :div_clken_rep0 => [:ie_d00lthp1, :en]
  port :se => [:ie_d00lthp1, :se]
  port :ie_d00lthp1_scanin => [:ie_d00lthp1, :scan_in]
  port :siclk => [:ie_d00lthp1, :siclk]
  port :soclk => [:ie_d00lthp1, :soclk]
  port :pce_ov => [:ie_d00lthp1, :pce_ov]
  port :stop => [:ie_d00lthp1, :stop]
  port [:ie_d00lthp1, :dout] => :ie_d00lthp1_dout
  port [:ie_d00lthp1, :scan_out] => :ie_d00lthp1_scanout

  instance :ie_d00lthm1_p1or, FguFddDpOrMacroPorts2Stack66cWidth65
  port :ie_d00lthm1_p1or_din0 => [:ie_d00lthm1_p1or, :din0]
  port :sqe_cnt23 => [:ie_d00lthm1_p1or, :din1]
  port [:ie_d00lthm1_p1or, :dout] => :ie_d00lthm1_p1or_dout

  instance :ie_d00lthm1_00or, FguFddDpOrMacroPorts2Stack66cWidth65
  port :ie_d00lthm1_00or_din0 => [:ie_d00lthm1_00or, :din0]
  port :sqe_cnt123 => [:ie_d00lthm1_00or, :din1]
  port [:ie_d00lthm1_00or, :dout] => :ie_d00lthm1_00or_dout

  instance :ie_d00lthm1_m1or, FguFddDpOrMacroPorts2Stack66cWidth65
  port :ie_d00lthm1_m1or_din0 => [:ie_d00lthm1_m1or, :din0]
  port :sqe_cnt23 => [:ie_d00lthm1_m1or, :din1]
  port [:ie_d00lthm1_m1or, :dout] => :ie_d00lthm1_m1or_dout

  instance :ie_d00lthm1, FguFddDpMsffMacroMuxAonpePorts4Stack66cWidth65
  port :effd2_m1_m1in => [:ie_d00lthm1, :din0]
  port :ie_d00lthm1_sel0 => [:ie_d00lthm1, :sel0]
  port :effd2_00_m1in => [:ie_d00lthm1, :din1]
  port :ie_d00lthm1_sel1 => [:ie_d00lthm1, :sel1]
  port :effd2_p1_m1in => [:ie_d00lthm1, :din2]
  port :ie_d00lthm1_sel2 => [:ie_d00lthm1, :sel2]
  port :ie_d00lthm1_din3 => [:ie_d00lthm1, :din3]
  port :engine_start => [:ie_d00lthm1, :sel3]
  port :l2clk => [:ie_d00lthm1, :clk]
  port :div_clken_rep0 => [:ie_d00lthm1, :en]
  port :se => [:ie_d00lthm1, :se]
  port :ie_d00lthm1_scanin => [:ie_d00lthm1, :scan_in]
  port :siclk => [:ie_d00lthm1, :siclk]
  port :soclk => [:ie_d00lthm1, :soclk]
  port :pce_ov => [:ie_d00lthm1, :pce_ov]
  port :stop => [:ie_d00lthm1, :stop]
  port [:ie_d00lthm1, :dout] => :ie_d00lthm1_dout
  port [:ie_d00lthm1, :scan_out] => :ie_d00lthm1_scanout

  instance :ie_csa11, FguFddDpCsa32MacroStack66cWidth65
  port :ie_csa11_i0 => [:ie_csa11, :i0]
  port :ie_csa11_i1 => [:ie_csa11, :i1]
  port :effd0_m1 => [:ie_csa11, :i2]
  port [:ie_csa11, :carry] => :ie_csa11_carry
  port [:ie_csa11, :sum] => :ie_csa11_sum

  instance :ie_csa10, FguFddDpCsa32MacroStack66cWidth65
  port :ie_csa10_i0 => [:ie_csa10, :i0]
  port :ie_csa10_i1 => [:ie_csa10, :i1]
  port :effd0_p1_ => [:ie_csa10, :i2]
  port [:ie_csa10, :carry] => :ie_csa10_carry
  port [:ie_csa10, :sum] => :ie_csa10_sum

  instance :ie_s1mux, FguFddDpMuxMacroDmux6xMuxAonpePorts3Stack66cWidth65
  port :s11 => [:ie_s1mux, :din0]
  port :ie_s1mux_sel0 => [:ie_s1mux, :sel0]
  port :ie_s1mux_din1 => [:ie_s1mux, :din1]
  port :ie_s1mux_sel1 => [:ie_s1mux, :sel1]
  port :s10 => [:ie_s1mux, :din2]
  port :ie_s1mux_sel2 => [:ie_s1mux, :sel2]
  port [:ie_s1mux, :dout] => :ie_s1mux_dout

  instance :ie_c1mux, FguFddDpMuxMacroDmux6xMuxAonpePorts3Stack66cWidth64
  port :c11 => [:ie_c1mux, :din0]
  port :ie_c1mux_sel0 => [:ie_c1mux, :sel0]
  port :ie_c1mux_din1 => [:ie_c1mux, :din1]
  port :ie_c1mux_sel1 => [:ie_c1mux, :sel1]
  port :c10 => [:ie_c1mux, :din2]
  port :ie_c1mux_sel2 => [:ie_c1mux, :sel2]
  port [:ie_c1mux, :dout] => :ie_c1mux_dout

  instance :ie_d1mux_p1or, FguFddDpOrMacroPorts2Stack66cWidth66
  port :d0 => [:ie_d1mux_p1or, :din0]
  port :sqe_cnt0 => [:ie_d1mux_p1or, :din1]
  port [:ie_d1mux_p1or, :dout] => :ie_d1mux_p1or_dout

  instance :ie_d1mux_m1xor, FguFddDpXorMacroPorts2Stack66cWidth66
  port :d0 => [:ie_d1mux_m1xor, :din0]
  port :flip0 => [:ie_d1mux_m1xor, :din1]
  port [:ie_d1mux_m1xor, :dout] => :ie_d1mux_m1xor_dout

  instance :ie_d1mux_m1or, FguFddDpOrMacroPorts2Stack66cWidth66
  port :d1_m1xor => [:ie_d1mux_m1or, :din0]
  port :sqe_cnt0 => [:ie_d1mux_m1or, :din1]
  port [:ie_d1mux_m1or, :dout] => :ie_d1mux_m1or_dout

  instance :ie_d1mux, FguFddDpMuxMacroMuxAonpePorts3Stack66cWidth66
  port :d1_m1_in => [:ie_d1mux, :din0]
  port :ie_d1mux_sel0 => [:ie_d1mux, :sel0]
  port :d1_00_in => [:ie_d1mux, :din1]
  port :ie_d1mux_sel1 => [:ie_d1mux, :sel1]
  port :d1_p1_in => [:ie_d1mux, :din2]
  port :ie_d1mux_sel2 => [:ie_d1mux, :sel2]
  port [:ie_d1mux, :dout] => :ie_d1mux_dout

  instance :ie_d1muxp1_p1nor, FguFddDpNorMacroPorts2Stack66cWidth65
  port :ie_d1muxp1_p1nor_din0 => [:ie_d1muxp1_p1nor, :din0]
  port :ie_d1muxp1_p1nor_din1 => [:ie_d1muxp1_p1nor, :din1]
  port [:ie_d1muxp1_p1nor, :dout] => :ie_d1muxp1_p1nor_dout

  instance :ie_d1muxp1_00nor, FguFddDpNorMacroPorts2Stack66cWidth65
  port :ie_d1muxp1_00nor_din0 => [:ie_d1muxp1_00nor, :din0]
  port :sqe_cnt2 => [:ie_d1muxp1_00nor, :din1]
  port [:ie_d1muxp1_00nor, :dout] => :ie_d1muxp1_00nor_dout

  instance :ie_d1muxp1_m1nor, FguFddDpNorMacroPorts2Stack66cWidth65
  port :ie_d1muxp1_m1nor_din0 => [:ie_d1muxp1_m1nor, :din0]
  port :ie_d1muxp1_m1nor_din1 => [:ie_d1muxp1_m1nor, :din1]
  port [:ie_d1muxp1_m1nor, :dout] => :ie_d1muxp1_m1nor_dout

  instance :ie_d1muxp1, FguFddDpMuxMacroMuxAonpePorts3Stack66cWidth65
  port :effd1_m1_p1in => [:ie_d1muxp1, :din0]
  port :ie_d1muxp1_sel0 => [:ie_d1muxp1, :sel0]
  port :effd1_00_p1in => [:ie_d1muxp1, :din1]
  port :ie_d1muxp1_sel1 => [:ie_d1muxp1, :sel1]
  port :effd1_p1_p1in => [:ie_d1muxp1, :din2]
  port :ie_d1muxp1_sel2 => [:ie_d1muxp1, :sel2]
  port [:ie_d1muxp1, :dout] => :ie_d1muxp1_dout

  instance :ie_d1muxm1_p1or, FguFddDpOrMacroPorts2Stack66cWidth65
  port :ie_d1muxm1_p1or_din0 => [:ie_d1muxm1_p1or, :din0]
  port :sqe_cnt12 => [:ie_d1muxm1_p1or, :din1]
  port [:ie_d1muxm1_p1or, :dout] => :ie_d1muxm1_p1or_dout

  instance :ie_d1muxm1_00or, FguFddDpOrMacroPorts2Stack66cWidth65
  port :ie_d1muxm1_00or_din0 => [:ie_d1muxm1_00or, :din0]
  port :ie_d1muxm1_00or_din1 => [:ie_d1muxm1_00or, :din1]
  port [:ie_d1muxm1_00or, :dout] => :ie_d1muxm1_00or_dout

  instance :ie_d1muxm1_m1or, FguFddDpOrMacroPorts2Stack66cWidth65
  port :ie_d1muxm1_m1or_din0 => [:ie_d1muxm1_m1or, :din0]
  port :sqe_cnt12 => [:ie_d1muxm1_m1or, :din1]
  port [:ie_d1muxm1_m1or, :dout] => :ie_d1muxm1_m1or_dout

  instance :ie_d1muxm1, FguFddDpMuxMacroMuxAonpePorts3Stack66cWidth65
  port :effd1_m1_m1in => [:ie_d1muxm1, :din0]
  port :ie_d1muxm1_sel0 => [:ie_d1muxm1, :sel0]
  port :effd1_00_m1in => [:ie_d1muxm1, :din1]
  port :ie_d1muxm1_sel1 => [:ie_d1muxm1, :sel1]
  port :effd1_p1_m1in => [:ie_d1muxm1, :din2]
  port :ie_d1muxm1_sel2 => [:ie_d1muxm1, :sel2]
  port [:ie_d1muxm1, :dout] => :ie_d1muxm1_dout

  instance :ie_csa21, FguFddDpCsa32MacroStack66cWidth65
  port :ie_csa21_i0 => [:ie_csa21, :i0]
  port :ie_csa21_i1 => [:ie_csa21, :i1]
  port :effd1_m1 => [:ie_csa21, :i2]
  port [:ie_csa21, :carry] => :ie_csa21_carry
  port [:ie_csa21, :sum] => :ie_csa21_sum

  instance :ie_csa20, FguFddDpCsa32MacroStack66cWidth65
  port :ie_csa20_i0 => [:ie_csa20, :i0]
  port :ie_csa20_i1 => [:ie_csa20, :i1]
  port :effd1_p1_ => [:ie_csa20, :i2]
  port [:ie_csa20, :carry] => :ie_csa20_carry
  port [:ie_csa20, :sum] => :ie_csa20_sum

  instance :ie_qmuxh, FguFddDpMuxMacroMuxAopePorts2Stack66cWidth64
  port :ie_qmuxh_din0 => [:ie_qmuxh, :din0]
  port :ie_qmuxh_din1 => [:ie_qmuxh, :din1]
  port :engine_start => [:ie_qmuxh, :sel0]
  port [:ie_qmuxh, :dout] => :ie_qmuxh_dout

  instance :ie_qlth, FguFddDpMsffMacroStack66cWidth66
  port :ie_qlth_din => [:ie_qlth, :din]
  port :l2clk => [:ie_qlth, :clk]
  port :div_clken_rep0 => [:ie_qlth, :en]
  port :se => [:ie_qlth, :se]
  port :ie_qlth_scanin => [:ie_qlth, :scan_in]
  port :siclk => [:ie_qlth, :siclk]
  port :soclk => [:ie_qlth, :soclk]
  port :pce_ov => [:ie_qlth, :pce_ov]
  port :stop => [:ie_qlth, :stop]
  port [:ie_qlth, :dout] => :ie_qlth_dout
  port [:ie_qlth, :scan_out] => :ie_qlth_scanout

  instance :ie_qm1muxh, FguFddDpMuxMacroMuxAopePorts2Stack66cWidth64
  port :ie_qm1muxh_din0 => [:ie_qm1muxh, :din0]
  port :ie_qm1muxh_din1 => [:ie_qm1muxh, :din1]
  port :engine_start => [:ie_qm1muxh, :sel0]
  port [:ie_qm1muxh, :dout] => :ie_qm1muxh_dout

  instance :ie_qm1lth, FguFddDpMsffMacroStack66cWidth66
  port :ie_qm1lth_din => [:ie_qm1lth, :din]
  port :l2clk => [:ie_qm1lth, :clk]
  port :div_clken_rep0 => [:ie_qm1lth, :en]
  port :se => [:ie_qm1lth, :se]
  port :ie_qm1lth_scanin => [:ie_qm1lth, :scan_in]
  port :siclk => [:ie_qm1lth, :siclk]
  port :soclk => [:ie_qm1lth, :soclk]
  port :pce_ov => [:ie_qm1lth, :pce_ov]
  port :stop => [:ie_qm1lth, :stop]
  port [:ie_qm1lth, :dout] => :ie_qm1lth_dout
  port [:ie_qm1lth, :scan_out] => :ie_qm1lth_scanout

  instance :ie_qm1inv, FguFddDpInvMacroStack66cWidth65
  port :ie_qm1inv_din => [:ie_qm1inv, :din]
  port [:ie_qm1inv, :dout] => :ie_qm1inv_dout

  instance :ipte_qmux, FguFddDpMuxMacroMuxAopePorts4Stack66cWidth64
  port :ipte_qmux_din0 => [:ipte_qmux, :din0]
  port :ipte_qmux_din1 => [:ipte_qmux, :din1]
  port :ipte_qmux_din2 => [:ipte_qmux, :din2]
  port :ipte_qmux_din3 => [:ipte_qmux, :din3]
  port :ipte_qmux_sel0 => [:ipte_qmux, :sel0]
  port :ipte_qmux_sel1 => [:ipte_qmux, :sel1]
  port :ipte_qmux_sel2 => [:ipte_qmux, :sel2]
  port [:ipte_qmux, :dout] => :ipte_qmux_dout

  instance :ipte_qm1mux, FguFddDpMuxMacroMuxAopePorts4Stack66cWidth64
  port :ipte_qm1mux_din0 => [:ipte_qm1mux, :din0]
  port :ipte_qm1mux_din1 => [:ipte_qm1mux, :din1]
  port :ipte_qm1mux_din2 => [:ipte_qm1mux, :din2]
  port :ipte_qm1mux_din3 => [:ipte_qm1mux, :din3]
  port :ipte_qm1mux_sel0 => [:ipte_qm1mux, :sel0]
  port :ipte_qm1mux_sel1 => [:ipte_qm1mux, :sel1]
  port :ipte_qm1mux_sel2 => [:ipte_qm1mux, :sel2]
  port [:ipte_qm1mux, :dout] => :ipte_qm1mux_dout

  instance :ipte_csa, FguFddDpCsa32MacroStack66cWidth64
  port :pte_q => [:ipte_csa, :i0]
  port :pte_qm1_ => [:ipte_csa, :i1]
  port :ipte_csa_i2 => [:ipte_csa, :i2]
  port [:ipte_csa, :carry] => :ipte_csa_carry
  port [:ipte_csa, :sum] => :ipte_csa_sum

  instance :ipte_clalth0, FguFddDpMsffMacroMuxAopePorts6Stack66cWidth65
  port :ipte_clalth0_din0 => [:ipte_clalth0, :din0]
  port :s1 => [:ipte_clalth0, :din1]
  port :ipte_clalth0_din2 => [:ipte_clalth0, :din2]
  port :ipte_clalth0_din3 => [:ipte_clalth0, :din3]
  port :ipte_clalth0_din4 => [:ipte_clalth0, :din4]
  port :ipte_clalth0_din5 => [:ipte_clalth0, :din5]
  port :ipte_clalth0_sel0 => [:ipte_clalth0, :sel0]
  port :ipte_clalth0_sel1 => [:ipte_clalth0, :sel1]
  port :fdc_pte_cycle2 => [:ipte_clalth0, :sel2]
  port :ipte_clalth0_sel3 => [:ipte_clalth0, :sel3]
  port :fdc_emin_lth => [:ipte_clalth0, :sel4]
  port :l2clk => [:ipte_clalth0, :clk]
  port :div_clken_rep0 => [:ipte_clalth0, :en]
  port :se => [:ipte_clalth0, :se]
  port :ipte_clalth0_scanin => [:ipte_clalth0, :scan_in]
  port :siclk => [:ipte_clalth0, :siclk]
  port :soclk => [:ipte_clalth0, :soclk]
  port :pce_ov => [:ipte_clalth0, :pce_ov]
  port :stop => [:ipte_clalth0, :stop]
  port [:ipte_clalth0, :dout] => :ipte_clalth0_dout
  port [:ipte_clalth0, :scan_out] => :ipte_clalth0_scanout

  instance :ipte_clalth1, FguFddDpMsffMacroMuxAopePorts4Stack66cWidth65
  port :ipte_clalth1_din0 => [:ipte_clalth1, :din0]
  port :ipte_clalth1_din1 => [:ipte_clalth1, :din1]
  port :ipte_clalth1_din2 => [:ipte_clalth1, :din2]
  port :ipte_clalth1_din3 => [:ipte_clalth1, :din3]
  port :ipte_clalth1_sel0 => [:ipte_clalth1, :sel0]
  port :ipte_clalth1_sel1 => [:ipte_clalth1, :sel1]
  port :fdc_pte_cycle2 => [:ipte_clalth1, :sel2]
  port :l2clk => [:ipte_clalth1, :clk]
  port :div_clken_rep0 => [:ipte_clalth1, :en]
  port :se => [:ipte_clalth1, :se]
  port :ipte_clalth1_scanin => [:ipte_clalth1, :scan_in]
  port :siclk => [:ipte_clalth1, :siclk]
  port :soclk => [:ipte_clalth1, :soclk]
  port :pce_ov => [:ipte_clalth1, :pce_ov]
  port :stop => [:ipte_clalth1, :stop]
  port [:ipte_clalth1, :dout] => :ipte_clalth1_dout
  port [:ipte_clalth1, :scan_out] => :ipte_clalth1_scanout

  instance :ipte_cla, FguFddDpClaMacroWidth64
  port :ipte_cla_cin => [:ipte_cla, :cin]
  port :ipte_cla_din0 => [:ipte_cla, :din0]
  port :ipte_cla_din1 => [:ipte_cla, :din1]
  port [:ipte_cla, :dout] => :ipte_cla_dout
  port [:ipte_cla, :cout] => :pte_cla_cout

  instance :ipte_cla63_and, FguFddDpAndMacroPorts2Stack66cWidth1
  port :ipte_cla63_and_din0 => [:ipte_cla63_and, :din0]
  port :fdc_flt_increment => [:ipte_cla63_and, :din1]
  port [:ipte_cla63_and, :dout] => :fdd_pte_cla_early_b63

  instance :ipte_claz, ClDp1Zdt648x
  port :ipte_claz_din0 => [:ipte_claz, :din0]
  port :ipte_claz_din1 => [:ipte_claz, :din1]
  port :ipte_claz_cin => [:ipte_claz, :cin]
  port [:ipte_claz, :zdt_z64_] => :fdd_cla_zero64_
  port [:ipte_claz, :zdt_z32_] => :fdd_cla_zero32_

  instance :ipte_result, FguFddDpMsffMacroMuxAopePorts6Stack66cWidth64
  port :ipte_result_din0 => [:ipte_result, :din0]
  port :ipte_result_din1 => [:ipte_result, :din1]
  port :ipte_result_din2 => [:ipte_result, :din2]
  port :ipte_result_din3 => [:ipte_result, :din3]
  port :ipte_result_din4 => [:ipte_result, :din4]
  port :pte_cla => [:ipte_result, :din5]
  port :ipte_result_sel0 => [:ipte_result, :sel0]
  port :ipte_result_sel1 => [:ipte_result, :sel1]
  port :ipte_result_sel2 => [:ipte_result, :sel2]
  port :ipte_result_sel3 => [:ipte_result, :sel3]
  port :ipte_result_sel4 => [:ipte_result, :sel4]
  port :l2clk => [:ipte_result, :clk]
  port :fdc_pte_stall_ => [:ipte_result, :en]
  port :se => [:ipte_result, :se]
  port :ipte_result_scanin => [:ipte_result, :scan_in]
  port :siclk => [:ipte_result, :siclk]
  port :soclk => [:ipte_result, :soclk]
  port :pce_ov => [:ipte_result, :pce_ov]
  port :stop => [:ipte_result, :stop]
  port [:ipte_result, :dout] => :ipte_result_dout
  port [:ipte_result, :scan_out] => :ipte_result_scanout

  instance :isqe_cnt, FguFddDpMsffMacroMuxAopePorts2Stack66cWidth66
  port :isqe_cnt_din0 => [:isqe_cnt, :din0]
  port :sqe_cnt2_ => [:isqe_cnt, :din1]
  port :engine_start => [:isqe_cnt, :sel0]
  port :l2clk => [:isqe_cnt, :clk]
  port :div_clken_rep0 => [:isqe_cnt, :en]
  port :se => [:isqe_cnt, :se]
  port :isqe_cnt_scanin => [:isqe_cnt, :scan_in]
  port :siclk => [:isqe_cnt, :siclk]
  port :soclk => [:isqe_cnt, :soclk]
  port :pce_ov => [:isqe_cnt, :pce_ov]
  port :stop => [:isqe_cnt, :stop]
  port [:isqe_cnt, :dout] => :isqe_cnt_dout
  port [:isqe_cnt, :scan_out] => :isqe_cnt_scanout

  instance :isqe_cntinv, FguFddDpInvMacroStack66cWidth66
  port :sqe_cnt0_ => [:isqe_cntinv, :din]
  port [:isqe_cntinv, :dout] => :isqe_cntinv_dout

  instance :isqe_flip, FguFddDpMsffMacroMuxAonpePorts2Stack66cWidth66
  port :flip1 => [:isqe_flip, :din0]
  port :isqe_flip_sel0 => [:isqe_flip, :sel0]
  port :sqe_cnt1 => [:isqe_flip, :din1]
  port :engine_start_ => [:isqe_flip, :sel1]
  port :l2clk => [:isqe_flip, :clk]
  port :div_clken_rep0 => [:isqe_flip, :en]
  port :se => [:isqe_flip, :se]
  port :isqe_flip_scanin => [:isqe_flip, :scan_in]
  port :siclk => [:isqe_flip, :siclk]
  port :soclk => [:isqe_flip, :soclk]
  port :pce_ov => [:isqe_flip, :pce_ov]
  port :stop => [:isqe_flip, :stop]
  port [:isqe_flip, :dout] => :isqe_flip_dout
  port [:isqe_flip, :scan_out] => :isqe_flip_scanout

  instance :isqe_flip1, FguFddDpMuxMacroMuxAonpePorts2Stack66cWidth66
  port :flip0 => [:isqe_flip1, :din0]
  port :isqe_flip1_sel0 => [:isqe_flip1, :sel0]
  port :sqe_cnt0 => [:isqe_flip1, :din1]
  port :isqe_flip1_sel1 => [:isqe_flip1, :sel1]
  port [:isqe_flip1, :dout] => :isqe_flip1_dout

  instance :isqe_cnt012, FguFddDpNandMacroPorts3Stack66cWidth66
  port :sqe_cnt0_ => [:isqe_cnt012, :din0]
  port :sqe_cnt1_ => [:isqe_cnt012, :din1]
  port :sqe_cnt2_ => [:isqe_cnt012, :din2]
  port [:isqe_cnt012, :dout] => :isqe_cnt012_dout

  instance :isqe_cnt01, FguFddDpNandMacroPorts2Stack66cWidth65
  port :isqe_cnt01_din0 => [:isqe_cnt01, :din0]
  port :isqe_cnt01_din1 => [:isqe_cnt01, :din1]
  port [:isqe_cnt01, :dout] => :isqe_cnt01_dout

  instance :isqe_cnt02, FguFddDpNandMacroPorts2Stack66cWidth66
  port :sqe_cnt0_ => [:isqe_cnt02, :din0]
  port :sqe_cnt2_ => [:isqe_cnt02, :din1]
  port [:isqe_cnt02, :dout] => :isqe_cnt02_dout

  behavior do
    stop <= lit(0, width: 1)
    pe_aop_sh <= cat(fdc_asign_lth.replicate(2), pe_xsht1)
    d2_00_in <= d1
    d1_00_in <= d0
    fdd_fdq00_10_sum <= s0[65..61]
    fdd_fdq00_10_carry <= c0[63..59]
    fdd_fdq1p_sum <= s11[64..61]
    fdd_fdq1p_carry <= c11[63..60]
    fdd_fdq1n_sum <= s10[64..61]
    fdd_fdq1n_carry <= c10[63..60]
    fdd_fdx_din0 <= pte_clalth0[64]
    fdd_fdx_din1 <= pte_clalth1[64]
    fdd_fdx_cin64 <= pte_cla_cout
    sqe_cnt1 <= cat(lit(0, width: 1), sqe_cnt0[65..1])
    sqe_cnt2 <= cat(lit(0, width: 1), sqe_cnt0[65..2])
    sqe_cnt3 <= cat(lit(0, width: 2), sqe_cnt0[65..3])
    sqe_cnt1_ <= cat(lit(1, width: 1), sqe_cnt0_[65..1])
    sqe_cnt2_ <= cat(lit(3, width: 2), sqe_cnt0_[65..2])
    sqe_cnt12 <= sqe_cnt01
    sqe_cnt123 <= sqe_cnt012[65..1]
    sqe_cnt13 <= sqe_cnt02[65..1]
    sqe_cnt23 <= cat(lit(0, width: 1), sqe_cnt01[64..1])
    q_rs1_ff_scanin <= scan_in
    q_rs2_ff_scanin <= q_rs1_ff_scanout
    ipe_clth_scanin <= q_rs2_ff_scanout
    ipe_slth_scanin <= ipe_clth_scanout
    ie_s00lth_scanin <= ipe_slth_scanout
    ie_c00lth_scanin <= ie_s00lth_scanout
    ie_d00lth_scanin <= ie_c00lth_scanout
    ie_d00lthp1_scanin <= ie_d00lth_scanout
    ie_d00lthm1_scanin <= ie_d00lthp1_scanout
    ie_qlth_scanin <= ie_d00lthm1_scanout
    ie_qm1lth_scanin <= ie_qlth_scanout
    ipte_clalth0_scanin <= ie_qm1lth_scanout
    ipte_clalth1_scanin <= ipte_clalth0_scanout
    ipte_result_scanin <= ipte_clalth1_scanout
    isqe_cnt_scanin <= ipte_result_scanout
    isqe_flip_scanin <= isqe_cnt_scanout
    scan_out <= isqe_flip_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    q_rs1_fx1 <= q_rs1_ff_dout
    q_rs2_fx1 <= q_rs2_ff_dout
    ipe_clth_sel1 <= fdc_pe_smux_sel[2]
    fdd_pe_clth <= ipe_clth_dout
    ipe_slth_din0 <= cat(fdd_pe_clth[62..0], lit(0, width: 1))
    ipe_slth_sel0 <= fdc_pe_smux_sel[0]
    ipe_slth_sel1 <= fdc_pe_smux_sel[1]
    ipe_slth_sel2 <= fdc_pe_smux_sel[2]
    pe_slth <= ipe_slth_dout
    ipe_xsht0_din1 <= cat(pe_slth[55..0], lit(0, width: 1).replicate(8))
    ipe_xsht0_din2 <= cat(pe_slth[47..0], lit(0, width: 1).replicate(16))
    ipe_xsht0_din3 <= cat(pe_slth[39..0], lit(0, width: 1).replicate(24))
    ipe_xsht0_din4 <= cat(pe_slth[31..0], lit(0, width: 1).replicate(32))
    ipe_xsht0_din5 <= cat(pe_slth[23..0], lit(0, width: 1).replicate(40))
    ipe_xsht0_din6 <= cat(pe_slth[15..0], lit(0, width: 1).replicate(48))
    ipe_xsht0_din7 <= cat(pe_slth[7..0], lit(0, width: 1).replicate(56))
    ipe_xsht0_sel <= fdc_pe_xsht_ctl[5..3]
    pe_xsht0 <= ipe_xsht0_dout
    ipe_xsht1_din1 <= cat(pe_xsht0[62..0], lit(0, width: 1).replicate(1))
    ipe_xsht1_din2 <= cat(pe_xsht0[61..0], lit(0, width: 1).replicate(2))
    ipe_xsht1_din3 <= cat(pe_xsht0[60..0], lit(0, width: 1).replicate(3))
    ipe_xsht1_din4 <= cat(pe_xsht0[59..0], lit(0, width: 1).replicate(4))
    ipe_xsht1_din5 <= cat(pe_xsht0[58..0], lit(0, width: 1).replicate(5))
    ipe_xsht1_din6 <= cat(pe_xsht0[57..0], lit(0, width: 1).replicate(6))
    ipe_xsht1_din7 <= cat(pe_xsht0[56..0], lit(0, width: 1).replicate(7))
    ipe_xsht1_sel <= fdc_pe_xsht_ctl[2..0]
    pe_xsht1 <= ipe_xsht1_dout
    ipe_bsign_buf_din <= fdc_bsign_lth.replicate(2)
    bsign_buff1 <= ipe_bsign_buf_dout[0]
    bsign_buff0 <= ipe_bsign_buf_dout[1]
    ipe_divxor_din1 <= cat(bsign_buff0.replicate(32), bsign_buff1.replicate(32))
    ie_rmux_sel0 <= fdc_ie_rmux_sel[0]
    ie_rmux_din1 <= cat(lit(1, width: 4), fad_rs2_fmt_fx1_rep01[62..11], lit(0, width: 1).replicate(10))
    ie_rmux_sel1 <= fdc_ie_rmux_sel[1]
    ie_rmux_din2 <= cat(lit(1, width: 3), fad_rs1_fmt_fx1_rep01[62..11], lit(0, width: 1).replicate(11))
    ie_rmux_sel2 <= fdc_ie_rmux_sel[2]
    ie_rmux_din3 <= cat(lit(1, width: 4), q_rs2_fx1[62..11], lit(0, width: 1).replicate(10))
    ie_rmux_sel3 <= fdc_ie_rmux_sel[3]
    ie_rmux_din4 <= cat(lit(1, width: 3), q_rs1_fx1[62..11], lit(0, width: 1).replicate(11))
    ie_rmux_sel4 <= fdc_ie_rmux_sel[4]
    sum_new <= ie_rmux_dout
    ie_dmux_sel0 <= fdc_ie_dmux_sel[0]
    ie_dmux_din1 <= cat(lit(1, width: 3), fad_rs2_fmt_fx1_rep01[62..11], lit(0, width: 1).replicate(11))
    ie_dmux_sel1 <= fdc_ie_dmux_sel[1]
    ie_dmux_din2 <= cat(lit(1, width: 3), q_rs2_fx1[62..11], lit(0, width: 1).replicate(11))
    ie_dmux_sel2 <= fdc_ie_dmux_sel[2]
    divisor_new <= ie_dmux_dout
    ie_s00lth_din0 <= cat(s21, lit(0, width: 1))
    ie_s00lth_sel0 <= fdc_qsel1[0]
    ie_s00lth_din1 <= cat(s1[63..0], lit(0, width: 2))
    ie_s00lth_sel1 <= fdc_qsel1[1]
    ie_s00lth_din2 <= cat(s20, lit(0, width: 1))
    ie_s00lth_sel2 <= fdc_qsel1[2]
    s0 <= ie_s00lth_dout
    ie_c00lth_sel0 <= fdc_qsel1[0]
    ie_c00lth_din1 <= cat(c1[62..0], lit(0, width: 1))
    ie_c00lth_sel1 <= fdc_qsel1[1]
    ie_c00lth_sel2 <= fdc_qsel1[2]
    ie_c00lth_din3 <= lit(0, width: 64)
    c0 <= ie_c00lth_dout
    d2_p1_in <= ie_d00lth_p1or_dout
    d2_m1xor <= ie_d00lth_m1xor_dout
    d2_m1_in <= ie_d00lth_m1or_dout
    ie_d00lth_sel0 <= fdc_qsel1[0]
    ie_d00lth_sel1 <= fdc_qsel1[1]
    ie_d00lth_sel2 <= fdc_qsel1[2]
    d0 <= ie_d00lth_dout
    ie_d00lthp1_p1nor_din0 <= d1[64..0]
    effd2_p1_p1in <= ie_d00lthp1_p1nor_dout
    ie_d00lthp1_00nor_din0 <= d1[64..0]
    effd2_00_p1in <= ie_d00lthp1_00nor_dout
    ie_d00lthp1_m1nor_din0 <= d2_m1xor[64..0]
    effd2_m1_p1in <= ie_d00lthp1_m1nor_dout
    ie_d00lthp1_xxnor_din0 <= divisor_new[64..0]
    ie_d00lthp1_xxnor_din1 <= cat(
      lit(0, width: 1), fdc_ie_fsqrt_valid_odd, fdc_ie_fsqrt_valid_even,
      lit(0, width: 1).replicate(62)
    )
    effd2_xx_p1in <= ie_d00lthp1_xxnor_dout
    ie_d00lthp1_sel0 <= fdc_qsel1[0]
    ie_d00lthp1_sel1 <= fdc_qsel1[1]
    ie_d00lthp1_sel2 <= fdc_qsel1[2]
    effd0_p1_ <= ie_d00lthp1_dout
    ie_d00lthm1_p1or_din0 <= d1[64..0]
    effd2_p1_m1in <= ie_d00lthm1_p1or_dout
    ie_d00lthm1_00or_din0 <= d2_m1xor[64..0]
    effd2_00_m1in <= ie_d00lthm1_00or_dout
    ie_d00lthm1_m1or_din0 <= d2_m1xor[64..0]
    effd2_m1_m1in <= ie_d00lthm1_m1or_dout
    ie_d00lthm1_sel0 <= fdc_qsel1[0]
    ie_d00lthm1_sel1 <= fdc_qsel1[1]
    ie_d00lthm1_sel2 <= fdc_qsel1[2]
    ie_d00lthm1_din3 <= divisor_new[64..0]
    effd0_m1 <= ie_d00lthm1_dout
    ie_csa11_i0 <= s0[64..0]
    ie_csa11_i1 <= cat(c0[62..0], lit(0, width: 1), fdc_bsign_lth)
    c11 <= ie_csa11_carry[63..0]
    ie_csa11_unused <= ie_csa11_carry[64]
    s11 <= ie_csa11_sum
    ie_csa10_i0 <= s0[64..0]
    ie_csa10_i1 <= cat(c0[62..0], lit(0, width: 1), fdc_bsign_lth_)
    c10 <= ie_csa10_carry[63..0]
    ie_csa10_unused <= ie_csa10_carry[64]
    s10 <= ie_csa10_sum
    ie_s1mux_sel0 <= fdc_qsel00[0]
    ie_s1mux_din1 <= s0[64..0]
    ie_s1mux_sel1 <= fdc_qsel00[1]
    ie_s1mux_sel2 <= fdc_qsel00[2]
    s1 <= ie_s1mux_dout
    ie_c1mux_sel0 <= fdc_qsel00[0]
    ie_c1mux_din1 <= cat(c0[62..0], lit(0, width: 1))
    ie_c1mux_sel1 <= fdc_qsel00[1]
    ie_c1mux_sel2 <= fdc_qsel00[2]
    c1 <= ie_c1mux_dout
    d1_p1_in <= ie_d1mux_p1or_dout
    d1_m1xor <= ie_d1mux_m1xor_dout
    d1_m1_in <= ie_d1mux_m1or_dout
    ie_d1mux_sel0 <= fdc_qsel00[0]
    ie_d1mux_sel1 <= fdc_qsel00[1]
    ie_d1mux_sel2 <= fdc_qsel00[2]
    d1 <= ie_d1mux_dout
    ie_d1muxp1_p1nor_din0 <= d0[64..0]
    ie_d1muxp1_p1nor_din1 <= sqe_cnt02[64..0]
    effd1_p1_p1in <= ie_d1muxp1_p1nor_dout
    ie_d1muxp1_00nor_din0 <= d0[64..0]
    effd1_00_p1in <= ie_d1muxp1_00nor_dout
    ie_d1muxp1_m1nor_din0 <= d1_m1xor[64..0]
    ie_d1muxp1_m1nor_din1 <= sqe_cnt02[64..0]
    effd1_m1_p1in <= ie_d1muxp1_m1nor_dout
    ie_d1muxp1_sel0 <= fdc_qsel00[0]
    ie_d1muxp1_sel1 <= fdc_qsel00[1]
    ie_d1muxp1_sel2 <= fdc_qsel00[2]
    effd1_p1_ <= ie_d1muxp1_dout
    ie_d1muxm1_p1or_din0 <= d0[64..0]
    effd1_p1_m1in <= ie_d1muxm1_p1or_dout
    ie_d1muxm1_00or_din0 <= d1_m1xor[64..0]
    ie_d1muxm1_00or_din1 <= sqe_cnt012[64..0]
    effd1_00_m1in <= ie_d1muxm1_00or_dout
    ie_d1muxm1_m1or_din0 <= d1_m1xor[64..0]
    effd1_m1_m1in <= ie_d1muxm1_m1or_dout
    ie_d1muxm1_sel0 <= fdc_qsel00[0]
    ie_d1muxm1_sel1 <= fdc_qsel00[1]
    ie_d1muxm1_sel2 <= fdc_qsel00[2]
    effd1_m1 <= ie_d1muxm1_dout
    ie_csa21_i0 <= cat(s1[63..0], lit(0, width: 1))
    ie_csa21_i1 <= cat(c1[62..0], lit(0, width: 1), fdc_bsign_lth)
    c21 <= ie_csa21_carry[63..0]
    ie_csa21_unused <= ie_csa21_carry[64]
    s21 <= ie_csa21_sum
    ie_csa20_i0 <= cat(s1[63..0], lit(0, width: 1))
    ie_csa20_i1 <= cat(c1[62..0], lit(0, width: 1), fdc_bsign_lth_)
    c20 <= ie_csa20_carry[63..0]
    ie_csa20_unused <= ie_csa20_carry[64]
    s20 <= ie_csa20_sum
    ie_qmuxh_din0 <= lit(0, width: 64)
    ie_qmuxh_din1 <= q_lth[63..0]
    q_in <= ie_qmuxh_dout
    ie_qlth_din <= cat(q_in, fdc_q_in)
    q_lth <= ie_qlth_dout
    ie_qm1muxh_din0 <= lit(0, width: 64)
    ie_qm1muxh_din1 <= qm1_lth[63..0]
    qm1_in <= ie_qm1muxh_dout
    ie_qm1lth_din <= cat(qm1_in, fdc_qm1_in)
    qm1_lth <= ie_qm1lth_dout
    ie_qm1inv_din <= qm1_lth[65..1]
    qm1_lth_ <= ie_qm1inv_dout
    ipte_qmux_din0 <= q_lth[65..2]
    ipte_qmux_din1 <= q_lth[64..1]
    ipte_qmux_din2 <= cat(q_lth[55..1], lit(0, width: 1).replicate(9))
    ipte_qmux_din3 <= cat(q_lth[27..2], lit(0, width: 1).replicate(38))
    ipte_qmux_sel0 <= fdc_pte_qsel[0]
    ipte_qmux_sel1 <= fdc_pte_qsel[1]
    ipte_qmux_sel2 <= fdc_pte_qsel[2]
    pte_q <= ipte_qmux_dout
    ipte_qm1mux_din0 <= qm1_lth_[64..1]
    ipte_qm1mux_din1 <= qm1_lth_[63..0]
    ipte_qm1mux_din2 <= cat(qm1_lth_[54..0], lit(1, width: 1).replicate(9))
    ipte_qm1mux_din3 <= cat(qm1_lth_[26..1], lit(1, width: 1).replicate(38))
    ipte_qm1mux_sel0 <= fdc_pte_qsel[0]
    ipte_qm1mux_sel1 <= fdc_pte_qsel[1]
    ipte_qm1mux_sel2 <= fdc_pte_qsel[2]
    pte_qm1_ <= ipte_qm1mux_dout
    ipte_csa_i2 <= cat(lit(0, width: 1).replicate(63), fdc_pte_csa_cin)
    pte_carry <= ipte_csa_carry[62..0]
    ipte_csa_unused <= ipte_csa_carry[63]
    pte_sum <= ipte_csa_sum
    ipte_clalth0_din0 <= s0[65..1]
    ipte_clalth0_din2 <= cat(lit(0, width: 1), pte_sum)
    ipte_clalth0_din3 <= cat(lit(0, width: 1), pte_cla)
    ipte_clalth0_din4 <= cat(lit(0, width: 1), pte_cla)
    ipte_clalth0_din5 <= cat(lit(0, width: 1), pte_cla[62..0], lit(0, width: 1))
    ipte_clalth0_sel0 <= fdc_pte_clasel[0]
    ipte_clalth0_sel1 <= fdc_pte_clasel[1]
    ipte_clalth0_sel3 <= pte_cla[63]
    pte_clalth0 <= ipte_clalth0_dout
    ipte_clalth1_din0 <= cat(c0, lit(0, width: 1))
    ipte_clalth1_din1 <= cat(c1, lit(0, width: 1))
    ipte_clalth1_din2 <= cat(lit(0, width: 1), pte_carry, fdc_fdx_cin_in)
    ipte_clalth1_din3 <= cat(
      lit(0, width: 1).replicate(24), fdc_flt_round[1], lit(0, width: 1).replicate(28),
      fdc_flt_round[0], lit(0, width: 1).replicate(11)
    )
    ipte_clalth1_sel0 <= fdc_pte_clasel[0]
    ipte_clalth1_sel1 <= fdc_pte_clasel[1]
    pte_clalth1 <= ipte_clalth1_dout
    ipte_cla_cin <= lit(0, width: 1)
    ipte_cla_din0 <= pte_clalth0[63..0]
    ipte_cla_din1 <= pte_clalth1[63..0]
    pte_cla <= ipte_cla_dout
    ipte_cla63_and_din0 <= pte_cla[63]
    ipte_claz_din0 <= pte_clalth0[63..0]
    ipte_claz_din1 <= pte_clalth1[63..0]
    ipte_claz_cin <= lit(0, width: 1)
    ipte_result_din0 <= lit(0x8000000000000000, width: 64)
    ipte_result_din1 <= lit(0xffffffff80000000, width: 64)
    ipte_result_din2 <= lit(0x7fffffff, width: 64)
    ipte_result_din3 <= lit(0xffffffff, width: 64)
    ipte_result_din4 <= cat(fdd_result[62..0], lit(0, width: 1))
    ipte_result_sel0 <= fdc_idiv_ctl[0]
    ipte_result_sel1 <= fdc_idiv_ctl[1]
    ipte_result_sel2 <= fdc_idiv_ctl[2]
    ipte_result_sel3 <= fdc_idiv_ctl[3]
    ipte_result_sel4 <= fdc_idiv_ctl[4]
    fdd_result <= ipte_result_dout
    isqe_cnt_din0 <= cat(
      lit(1, width: 1), fdc_ie_fsqrt_valid_odd_, fdc_ie_fsqrt_valid_even_,
      lit(1, width: 1).replicate(63)
    )
    sqe_cnt0_ <= isqe_cnt_dout
    sqe_cnt0 <= isqe_cntinv_dout
    isqe_flip_sel0 <= fdc_qsel1[1]
    flip0 <= isqe_flip_dout
    isqe_flip1_sel0 <= fdc_qsel00[1]
    isqe_flip1_sel1 <= lit(1, width: 1)
    flip1 <= isqe_flip1_dout
    sqe_cnt012 <= isqe_cnt012_dout
    isqe_cnt01_din0 <= sqe_cnt0_[65..1]
    isqe_cnt01_din1 <= cat(lit(1, width: 1), sqe_cnt0_[65..2])
    sqe_cnt01 <= isqe_cnt01_dout
    sqe_cnt02 <= isqe_cnt02_dout
    pe_divisor <= cat(lit(0, width: 2), ipe_divxor_dout)
  end
end
