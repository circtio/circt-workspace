# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fpe_dp.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fpe_dp.v:35 (fixed configuration)
class FguFpeDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fpe_dp"
  end

  input :fad_rs1_fx1, width: 40
  input :fad_rs2_fx1, width: 40
  input :fac_aexp_fmt_sel_e, width: 10
  input :fac_bexp_fmt_sel_e, width: 8
  input :fac_aux_cin_fx1
  input :main_clken
  input :fpc_exp_sel_mul_fx5
  input :fpc_eintx_sel_fx2, width: 4
  input :fpc_eadjx_sel_fx2, width: 3
  input :fpc_ma_fmt_sel_fx4, width: 2
  input :fpc_rinc_sel_fx5
  input :fpc_q_rinc_sel_fx5
  output :fpe_aux_rs2_fmt_fx1_b0
  output :fpe_aux_eint_fx1, width: 12
  output :fpe_rs1_fmt_fx1, width: 11
  output :fpe_rs2_fmt_fx1, width: 11
  output :fpe_einty_adj_cout_fx5
  output :fpe_einty_eq_eadj_fx5
  input :fgu_mul_result_fx5_b63
  input :fpf_rcout_fx5
  output :fpe_exp_res_fb, width: 11
  output :fpe_align_sel_fx2, width: 11
  input :fic_i2f_eadj_fx2, width: 6
  input :fic_norm_eadj_fx5, width: 6
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_dectest
  input :tcu_muxtest
  input :tcu_scan_en
  output :scan_out

  wire :stop
  wire :test
  wire :se
  wire :pce_ov
  wire :siclk
  wire :soclk
  wire :fx1_fmtsel_scanin
  wire :fx1_fmtsel_scanout
  wire :aexp_fmt_sel_fx1, width: 10
  wire :bexp_fmt_sel_fx1, width: 8
  wire :tcu_muxtest_a_rep0
  wire :tcu_muxtest_b_rep0
  wire :rs1_fmt_fx1_, width: 11
  wire :rs2_fmt_fx1_, width: 11
  wire :amb_unused
  wire :ea_minus_eb_fx1, width: 11
  wire :ea_gteq_eb_fx1
  wire :bma_unused
  wire :eb_minus_ea_fx1, width: 11
  wire :eb_gteq_ea_fx1
  wire :fx2_swp_sel_scanin
  wire :fx2_swp_sel_scanout
  wire :eintw_fx2, width: 11
  wire :rs1_fx1_b62_
  wire :rs2_fx1_b62_52_, width: 11
  wire :rs1_fx1_b30_
  wire :rs2_fx1_b30_23_, width: 8
  wire :tcu_muxtest_c_rep0
  wire :aux_rs1_fmt_fx1, width: 11
  wire :tcu_muxtest_d_rep0
  wire :aux_rs2_fmt_fx1, width: 10
  wire :aux_eint_fx1, width: 12
  wire :aux_add_unused
  wire :fx2_aux_scanin
  wire :fx2_aux_scanout
  wire :aux_eint_fx2, width: 11
  wire :eintx_fx2, width: 11
  wire :i2f_eadj_fx2_, width: 6
  wire :eadjx_fx2, width: 12
  wire :einty_unused, width: 2
  wire :einty_fx2, width: 11
  wire :fx3_einty_scanin
  wire :fx3_einty_scanout
  wire :einty_fx3, width: 11
  wire :fx4_einty_scanin
  wire :fx4_einty_scanout
  wire :einty_fx4, width: 11
  wire :ma_fmt_sel_fx5, width: 2
  wire :einty_fx5, width: 11
  wire :einty_inc_unused, width: 2
  wire :einty_inc_fx5, width: 11
  wire :i_exp_inc_sel_fx5
  wire :enoinc_i1_fx5_
  wire :enoinc_i1_fx5
  wire :einty_adj_cin_fx5
  wire :eadj_fx5_, width: 6
  wire :einty_adj_unused
  wire :einty_adj_fx5, width: 11
  wire :cmp_exp_eadj
  wire :i_exp_inc_sel_fx5_
  wire :fpc_exp_sel_mul_fx5_
  wire :einc_i0_fx5
  wire :einc_i1_fx5
  wire :exp_inc_sel_fx5
  wire :exp_noinc_sel_fx5
  wire :exp_res_fx5, width: 11
  wire :fb_exp_res_scanin
  wire :fb_exp_res_scanout
  wire :test_rep0_din, width: 4
  wire :test_rep0_dout, width: 4
  wire :fx1_fmtsel_din, width: 18
  wire :fx1_fmtsel_dout, width: 18
  wire :add_fmt1_din0, width: 11
  wire :add_fmt1_din1, width: 11
  wire :add_fmt1_din2, width: 11
  wire :add_fmt1_din3, width: 11
  wire :add_fmt1_din4, width: 11
  wire :add_fmt1_din5, width: 11
  wire :add_fmt1_din6, width: 11
  wire :add_fmt1_din7, width: 11
  wire :add_fmt1_sel0
  wire :add_fmt1_sel1
  wire :add_fmt1_sel2
  wire :add_fmt1_sel3
  wire :add_fmt1_sel4
  wire :add_fmt1_sel5
  wire :add_fmt1_sel6
  wire :add_fmt1_dout, width: 11
  wire :add_fmt2_din0, width: 11
  wire :add_fmt2_din1, width: 11
  wire :add_fmt2_din2, width: 11
  wire :add_fmt2_din3, width: 11
  wire :add_fmt2_sel0
  wire :add_fmt2_sel1
  wire :add_fmt2_sel2
  wire :add_fmt2_dout, width: 11
  wire :inv_a_dout, width: 11
  wire :inv_b_dout, width: 11
  wire :amb_cin
  wire :amb_din0, width: 12
  wire :amb_din1, width: 12
  wire :amb_dout, width: 12
  wire :bma_cin
  wire :bma_din0, width: 12
  wire :bma_din1, width: 12
  wire :bma_dout, width: 12
  wire :fx2_swp_sel_din0, width: 22
  wire :fx2_swp_sel_din1, width: 22
  wire :fx2_swp_sel_dout, width: 22
  wire :inv_ab_din, width: 21
  wire :inv_ab_dout, width: 21
  wire :aux_fmt1_din0, width: 11
  wire :aux_fmt1_din1, width: 11
  wire :aux_fmt1_din2, width: 11
  wire :aux_fmt1_din3, width: 11
  wire :aux_fmt1_din4, width: 11
  wire :aux_fmt1_din5, width: 11
  wire :aux_fmt1_din6, width: 11
  wire :aux_fmt1_sel0
  wire :aux_fmt1_sel1
  wire :aux_fmt1_sel2
  wire :aux_fmt1_sel3
  wire :aux_fmt1_sel4
  wire :aux_fmt1_sel5
  wire :aux_fmt1_dout, width: 11
  wire :aux_fmt2_din0, width: 11
  wire :aux_fmt2_din1, width: 11
  wire :aux_fmt2_din3, width: 11
  wire :aux_fmt2_din4, width: 11
  wire :aux_fmt2_din5, width: 11
  wire :aux_fmt2_din6, width: 11
  wire :aux_fmt2_din7, width: 11
  wire :aux_fmt2_sel0
  wire :aux_fmt2_sel1
  wire :aux_fmt2_sel2
  wire :aux_fmt2_sel3
  wire :aux_fmt2_sel4
  wire :aux_fmt2_sel5
  wire :aux_fmt2_sel6
  wire :aux_fmt2_dout, width: 11
  wire :aux_add_din0, width: 12
  wire :aux_add_din1, width: 12
  wire :aux_add_dout, width: 12
  wire :buf_aux_add_dout, width: 12
  wire :fx2_aux_din, width: 11
  wire :fx2_aux_dout, width: 11
  wire :eintx_din0, width: 11
  wire :eintx_din1, width: 11
  wire :eintx_din2, width: 11
  wire :eintx_sel0
  wire :eintx_sel1
  wire :eintx_sel2
  wire :eintx_sel3
  wire :eintx_dout, width: 11
  wire :inv_i2f_dout, width: 6
  wire :eadjx_din0, width: 12
  wire :eadjx_din1, width: 12
  wire :eadjx_din2, width: 12
  wire :eadjx_din3, width: 12
  wire :eadjx_sel0
  wire :eadjx_sel1
  wire :eadjx_sel2
  wire :eadjx_dout, width: 12
  wire :einty_cin
  wire :einty_din0, width: 12
  wire :einty_dout, width: 12
  wire :einty_cout
  wire :fx3_einty_dout, width: 11
  wire :fx4_einty_din, width: 24
  wire :fx4_einty_dout, width: 24
  wire :einty_inc_din, width: 12
  wire :einty_inc_cin
  wire :einty_inc_dout, width: 12
  wire :einty_inc_cout
  wire :i_einc_din1
  wire :i_einc_sel1
  wire :inv_eadj_din, width: 8
  wire :inv_eadj_dout, width: 8
  wire :einty_adj_din0, width: 12
  wire :einty_adj_din1, width: 12
  wire :einty_adj_dout, width: 12
  wire :cmp_exp_din0, width: 12
  wire :cmp_exp_din1, width: 12
  wire :enoinc_din0, width: 2
  wire :enoinc_din1, width: 2
  wire :enoinc_dout, width: 2
  wire :inv_einc_din, width: 2
  wire :inv_einc_dout, width: 2
  wire :einc_din0, width: 4
  wire :einc_din1, width: 4
  wire :einc_dout, width: 4
  wire :einty_mux_dout, width: 11
  wire :fb_exp_res_dout, width: 11
  wire :einty_unused_0_0
  wire :einty_inc_unused_0_0

  instance :test_rep0, FguFpeDpBuffMacroDbuff32xRep1Stack32lWidth4
  port :test_rep0_din => [:test_rep0, :din]
  port [:test_rep0, :dout] => :test_rep0_dout

  instance :fx1_fmtsel, FguFpeDpMsffMacroStack32lWidth18
  port :fx1_fmtsel_din => [:fx1_fmtsel, :din]
  port :l2clk => [:fx1_fmtsel, :clk]
  port :main_clken => [:fx1_fmtsel, :en]
  port :se => [:fx1_fmtsel, :se]
  port :fx1_fmtsel_scanin => [:fx1_fmtsel, :scan_in]
  port :siclk => [:fx1_fmtsel, :siclk]
  port :soclk => [:fx1_fmtsel, :soclk]
  port :pce_ov => [:fx1_fmtsel, :pce_ov]
  port :stop => [:fx1_fmtsel, :stop]
  port [:fx1_fmtsel, :dout] => :fx1_fmtsel_dout
  port [:fx1_fmtsel, :scan_out] => :fx1_fmtsel_scanout

  instance :muxtest_a_rep0, FguFpeDpBuffMacroDbuff32xStack32lWidth1
  port :tcu_muxtest => [:muxtest_a_rep0, :din]
  port [:muxtest_a_rep0, :dout] => :tcu_muxtest_a_rep0

  instance :add_fmt1, FguFpeDpMuxMacroMuxPgpePorts8Stack32lWidth11
  port :add_fmt1_din0 => [:add_fmt1, :din0]
  port :add_fmt1_din1 => [:add_fmt1, :din1]
  port :add_fmt1_din2 => [:add_fmt1, :din2]
  port :add_fmt1_din3 => [:add_fmt1, :din3]
  port :add_fmt1_din4 => [:add_fmt1, :din4]
  port :add_fmt1_din5 => [:add_fmt1, :din5]
  port :add_fmt1_din6 => [:add_fmt1, :din6]
  port :add_fmt1_din7 => [:add_fmt1, :din7]
  port :add_fmt1_sel0 => [:add_fmt1, :sel0]
  port :add_fmt1_sel1 => [:add_fmt1, :sel1]
  port :add_fmt1_sel2 => [:add_fmt1, :sel2]
  port :add_fmt1_sel3 => [:add_fmt1, :sel3]
  port :add_fmt1_sel4 => [:add_fmt1, :sel4]
  port :add_fmt1_sel5 => [:add_fmt1, :sel5]
  port :add_fmt1_sel6 => [:add_fmt1, :sel6]
  port :tcu_muxtest_a_rep0 => [:add_fmt1, :muxtst]
  port :test => [:add_fmt1, :test]
  port [:add_fmt1, :dout] => :add_fmt1_dout

  instance :muxtest_b_rep0, FguFpeDpBuffMacroDbuff32xStack32lWidth1
  port :tcu_muxtest => [:muxtest_b_rep0, :din]
  port [:muxtest_b_rep0, :dout] => :tcu_muxtest_b_rep0

  instance :add_fmt2, FguFpeDpMuxMacroMuxPgpePorts4Stack32lWidth11
  port :add_fmt2_din0 => [:add_fmt2, :din0]
  port :add_fmt2_din1 => [:add_fmt2, :din1]
  port :add_fmt2_din2 => [:add_fmt2, :din2]
  port :add_fmt2_din3 => [:add_fmt2, :din3]
  port :add_fmt2_sel0 => [:add_fmt2, :sel0]
  port :add_fmt2_sel1 => [:add_fmt2, :sel1]
  port :add_fmt2_sel2 => [:add_fmt2, :sel2]
  port :tcu_muxtest_b_rep0 => [:add_fmt2, :muxtst]
  port :test => [:add_fmt2, :test]
  port [:add_fmt2, :dout] => :add_fmt2_dout

  instance :inv_a, FguFpeDpInvMacroStack32lWidth11
  port :fpe_rs1_fmt_fx1 => [:inv_a, :din]
  port [:inv_a, :dout] => :inv_a_dout

  instance :inv_b, FguFpeDpInvMacroStack32lWidth11
  port :fpe_rs2_fmt_fx1 => [:inv_b, :din]
  port [:inv_b, :dout] => :inv_b_dout

  instance :amb, FguFpeDpClaMacroWidth12
  port :amb_cin => [:amb, :cin]
  port :amb_din0 => [:amb, :din0]
  port :amb_din1 => [:amb, :din1]
  port [:amb, :dout] => :amb_dout
  port [:amb, :cout] => :ea_gteq_eb_fx1

  instance :bma, FguFpeDpClaMacroWidth12
  port :bma_cin => [:bma, :cin]
  port :bma_din0 => [:bma, :din0]
  port :bma_din1 => [:bma, :din1]
  port [:bma, :dout] => :bma_dout
  port [:bma, :cout] => :eb_gteq_ea_fx1

  instance :fx2_swp_sel, FguFpeDpMsffMacroMuxAonpePorts2Stack32lWidth22
  port :fx2_swp_sel_din0 => [:fx2_swp_sel, :din0]
  port :eb_gteq_ea_fx1 => [:fx2_swp_sel, :sel0]
  port :fx2_swp_sel_din1 => [:fx2_swp_sel, :din1]
  port :ea_gteq_eb_fx1 => [:fx2_swp_sel, :sel1]
  port :l2clk => [:fx2_swp_sel, :clk]
  port :main_clken => [:fx2_swp_sel, :en]
  port :se => [:fx2_swp_sel, :se]
  port :fx2_swp_sel_scanin => [:fx2_swp_sel, :scan_in]
  port :siclk => [:fx2_swp_sel, :siclk]
  port :soclk => [:fx2_swp_sel, :soclk]
  port :pce_ov => [:fx2_swp_sel, :pce_ov]
  port :stop => [:fx2_swp_sel, :stop]
  port [:fx2_swp_sel, :dout] => :fx2_swp_sel_dout
  port [:fx2_swp_sel, :scan_out] => :fx2_swp_sel_scanout

  instance :inv_ab, FguFpeDpInvMacroStack32lWidth21
  port :inv_ab_din => [:inv_ab, :din]
  port [:inv_ab, :dout] => :inv_ab_dout

  instance :muxtest_c_rep0, FguFpeDpBuffMacroDbuff32xStack32lWidth1
  port :tcu_muxtest => [:muxtest_c_rep0, :din]
  port [:muxtest_c_rep0, :dout] => :tcu_muxtest_c_rep0

  instance :aux_fmt1, FguFpeDpMuxMacroMuxPgpePorts7Stack32lWidth11
  port :aux_fmt1_din0 => [:aux_fmt1, :din0]
  port :aux_fmt1_din1 => [:aux_fmt1, :din1]
  port :aux_fmt1_din2 => [:aux_fmt1, :din2]
  port :aux_fmt1_din3 => [:aux_fmt1, :din3]
  port :aux_fmt1_din4 => [:aux_fmt1, :din4]
  port :aux_fmt1_din5 => [:aux_fmt1, :din5]
  port :aux_fmt1_din6 => [:aux_fmt1, :din6]
  port :aux_fmt1_sel0 => [:aux_fmt1, :sel0]
  port :aux_fmt1_sel1 => [:aux_fmt1, :sel1]
  port :aux_fmt1_sel2 => [:aux_fmt1, :sel2]
  port :aux_fmt1_sel3 => [:aux_fmt1, :sel3]
  port :aux_fmt1_sel4 => [:aux_fmt1, :sel4]
  port :aux_fmt1_sel5 => [:aux_fmt1, :sel5]
  port :tcu_muxtest_c_rep0 => [:aux_fmt1, :muxtst]
  port :test => [:aux_fmt1, :test]
  port [:aux_fmt1, :dout] => :aux_fmt1_dout

  instance :muxtest_d_rep0, FguFpeDpBuffMacroDbuff32xStack32lWidth1
  port :tcu_muxtest => [:muxtest_d_rep0, :din]
  port [:muxtest_d_rep0, :dout] => :tcu_muxtest_d_rep0

  instance :aux_fmt2, FguFpeDpMuxMacroMuxPgpePorts8Stack32lWidth11
  port :aux_fmt2_din0 => [:aux_fmt2, :din0]
  port :aux_fmt2_din1 => [:aux_fmt2, :din1]
  port :rs2_fx1_b62_52_ => [:aux_fmt2, :din2]
  port :aux_fmt2_din3 => [:aux_fmt2, :din3]
  port :aux_fmt2_din4 => [:aux_fmt2, :din4]
  port :aux_fmt2_din5 => [:aux_fmt2, :din5]
  port :aux_fmt2_din6 => [:aux_fmt2, :din6]
  port :aux_fmt2_din7 => [:aux_fmt2, :din7]
  port :aux_fmt2_sel0 => [:aux_fmt2, :sel0]
  port :aux_fmt2_sel1 => [:aux_fmt2, :sel1]
  port :aux_fmt2_sel2 => [:aux_fmt2, :sel2]
  port :aux_fmt2_sel3 => [:aux_fmt2, :sel3]
  port :aux_fmt2_sel4 => [:aux_fmt2, :sel4]
  port :aux_fmt2_sel5 => [:aux_fmt2, :sel5]
  port :aux_fmt2_sel6 => [:aux_fmt2, :sel6]
  port :tcu_muxtest_d_rep0 => [:aux_fmt2, :muxtst]
  port :test => [:aux_fmt2, :test]
  port [:aux_fmt2, :dout] => :aux_fmt2_dout

  instance :aux_add, FguFpeDpClaMacroWidth12
  port :fac_aux_cin_fx1 => [:aux_add, :cin]
  port :aux_add_din0 => [:aux_add, :din0]
  port :aux_add_din1 => [:aux_add, :din1]
  port [:aux_add, :dout] => :aux_add_dout
  port [:aux_add, :cout] => :aux_add_unused

  instance :buf_aux_add, FguFpeDpBuffMacroWidth12
  port :aux_eint_fx1 => [:buf_aux_add, :din]
  port [:buf_aux_add, :dout] => :buf_aux_add_dout

  instance :fx2_aux, FguFpeDpMsffMacroStack32lWidth11
  port :fx2_aux_din => [:fx2_aux, :din]
  port :l2clk => [:fx2_aux, :clk]
  port :main_clken => [:fx2_aux, :en]
  port :se => [:fx2_aux, :se]
  port :fx2_aux_scanin => [:fx2_aux, :scan_in]
  port :siclk => [:fx2_aux, :siclk]
  port :soclk => [:fx2_aux, :soclk]
  port :pce_ov => [:fx2_aux, :pce_ov]
  port :stop => [:fx2_aux, :stop]
  port [:fx2_aux, :dout] => :fx2_aux_dout
  port [:fx2_aux, :scan_out] => :fx2_aux_scanout

  instance :eintx, FguFpeDpMuxMacroMuxAopePorts5Stack32lWidth11
  port :eintx_din0 => [:eintx, :din0]
  port :eintx_din1 => [:eintx, :din1]
  port :eintx_din2 => [:eintx, :din2]
  port :aux_eint_fx2 => [:eintx, :din3]
  port :eintw_fx2 => [:eintx, :din4]
  port :eintx_sel0 => [:eintx, :sel0]
  port :eintx_sel1 => [:eintx, :sel1]
  port :eintx_sel2 => [:eintx, :sel2]
  port :eintx_sel3 => [:eintx, :sel3]
  port [:eintx, :dout] => :eintx_dout

  instance :inv_i2f, FguFpeDpInvMacroStack32lWidth6
  port :fic_i2f_eadj_fx2 => [:inv_i2f, :din]
  port [:inv_i2f, :dout] => :inv_i2f_dout

  instance :eadjx, FguFpeDpMuxMacroMuxAopePorts4Stack32lWidth12
  port :eadjx_din0 => [:eadjx, :din0]
  port :eadjx_din1 => [:eadjx, :din1]
  port :eadjx_din2 => [:eadjx, :din2]
  port :eadjx_din3 => [:eadjx, :din3]
  port :eadjx_sel0 => [:eadjx, :sel0]
  port :eadjx_sel1 => [:eadjx, :sel1]
  port :eadjx_sel2 => [:eadjx, :sel2]
  port [:eadjx, :dout] => :eadjx_dout

  instance :einty, FguFpeDpClaMacroWidth12
  port :einty_cin => [:einty, :cin]
  port :einty_din0 => [:einty, :din0]
  port :eadjx_fx2 => [:einty, :din1]
  port [:einty, :dout] => :einty_dout
  port [:einty, :cout] => :einty_cout

  instance :fx3_einty, FguFpeDpMsffMacroStack32lWidth11
  port :einty_fx2 => [:fx3_einty, :din]
  port :l2clk => [:fx3_einty, :clk]
  port :main_clken => [:fx3_einty, :en]
  port :se => [:fx3_einty, :se]
  port :fx3_einty_scanin => [:fx3_einty, :scan_in]
  port :siclk => [:fx3_einty, :siclk]
  port :soclk => [:fx3_einty, :soclk]
  port :pce_ov => [:fx3_einty, :pce_ov]
  port :stop => [:fx3_einty, :stop]
  port [:fx3_einty, :dout] => :fx3_einty_dout
  port [:fx3_einty, :scan_out] => :fx3_einty_scanout

  instance :fx4_einty, FguFpeDpMsffMacroStack32lWidth24
  port :fx4_einty_din => [:fx4_einty, :din]
  port :l2clk => [:fx4_einty, :clk]
  port :main_clken => [:fx4_einty, :en]
  port :se => [:fx4_einty, :se]
  port :fx4_einty_scanin => [:fx4_einty, :scan_in]
  port :siclk => [:fx4_einty, :siclk]
  port :soclk => [:fx4_einty, :soclk]
  port :pce_ov => [:fx4_einty, :pce_ov]
  port :stop => [:fx4_einty, :stop]
  port [:fx4_einty, :dout] => :fx4_einty_dout
  port [:fx4_einty, :scan_out] => :fx4_einty_scanout

  instance :einty_inc, FguFpeDpIncrementMacroWidth12
  port :einty_inc_din => [:einty_inc, :din]
  port :einty_inc_cin => [:einty_inc, :cin]
  port [:einty_inc, :dout] => :einty_inc_dout
  port [:einty_inc, :cout] => :einty_inc_cout

  instance :i_einc, FguFpeDpMuxMacroBuffselNoneMuxAonpePorts2Stack32lWidth1
  port :fgu_mul_result_fx5_b63 => [:i_einc, :din0]
  port :fpc_exp_sel_mul_fx5 => [:i_einc, :sel0]
  port :i_einc_din1 => [:i_einc, :din1]
  port :i_einc_sel1 => [:i_einc, :sel1]
  port [:i_einc, :dout] => :i_exp_inc_sel_fx5

  instance :inv_eadj, FguFpeDpInvMacroStack32lWidth8
  port :inv_eadj_din => [:inv_eadj, :din]
  port [:inv_eadj, :dout] => :inv_eadj_dout

  instance :einty_adj, FguFpeDpClaMacroWidth12
  port :einty_adj_cin_fx5 => [:einty_adj, :cin]
  port :einty_adj_din0 => [:einty_adj, :din0]
  port :einty_adj_din1 => [:einty_adj, :din1]
  port [:einty_adj, :dout] => :einty_adj_dout
  port [:einty_adj, :cout] => :fpe_einty_adj_cout_fx5

  instance :cmp_exp, FguFpeDpCmpMacroWidth12
  port :cmp_exp_din0 => [:cmp_exp, :din0]
  port :cmp_exp_din1 => [:cmp_exp, :din1]
  port [:cmp_exp, :dout] => :fpe_einty_eq_eadj_fx5

  instance :enoinc, FguFpeDpNandMacroPorts2Stack32lWidth2
  port :enoinc_din0 => [:enoinc, :din0]
  port :enoinc_din1 => [:enoinc, :din1]
  port [:enoinc, :dout] => :enoinc_dout

  instance :inv_einc, FguFpeDpInvMacroStack32lWidth2
  port :inv_einc_din => [:inv_einc, :din]
  port [:inv_einc, :dout] => :inv_einc_dout

  instance :einc, FguFpeDpNandMacroDnand8xPorts2Stack32lWidth4
  port :einc_din0 => [:einc, :din0]
  port :einc_din1 => [:einc, :din1]
  port [:einc, :dout] => :einc_dout

  instance :einty_mux, FguFpeDpMuxMacroMuxAopePorts3Stack32lWidth11
  port :einty_inc_fx5 => [:einty_mux, :din0]
  port :einty_fx5 => [:einty_mux, :din1]
  port :einty_adj_fx5 => [:einty_mux, :din2]
  port :exp_inc_sel_fx5 => [:einty_mux, :sel0]
  port :exp_noinc_sel_fx5 => [:einty_mux, :sel1]
  port [:einty_mux, :dout] => :einty_mux_dout

  instance :fb_exp_res, FguFpeDpMsffMacroStack32lWidth11
  port :exp_res_fx5 => [:fb_exp_res, :din]
  port :l2clk => [:fb_exp_res, :clk]
  port :main_clken => [:fb_exp_res, :en]
  port :se => [:fb_exp_res, :se]
  port :fb_exp_res_scanin => [:fb_exp_res, :scan_in]
  port :siclk => [:fb_exp_res, :siclk]
  port :soclk => [:fb_exp_res, :soclk]
  port :pce_ov => [:fb_exp_res, :pce_ov]
  port :stop => [:fb_exp_res, :stop]
  port [:fb_exp_res, :dout] => :fb_exp_res_dout
  port [:fb_exp_res, :scan_out] => :fb_exp_res_scanout

  behavior do
    stop <= lit(0, width: 1)
    test <= tcu_dectest
    fx1_fmtsel_scanin <= scan_in
    fx2_swp_sel_scanin <= fx1_fmtsel_scanout
    fx2_aux_scanin <= fx2_swp_sel_scanout
    fx3_einty_scanin <= fx2_aux_scanout
    fx4_einty_scanin <= fx3_einty_scanout
    fb_exp_res_scanin <= fx4_einty_scanout
    scan_out <= fb_exp_res_scanout
    test_rep0_din <= cat(tcu_scan_en, tcu_pce_ov, spc_aclk, spc_bclk)
    soclk <= test_rep0_dout[0]
    siclk <= test_rep0_dout[1]
    pce_ov <= test_rep0_dout[2]
    se <= test_rep0_dout[3]
    fx1_fmtsel_din <= cat(fac_aexp_fmt_sel_e, fac_bexp_fmt_sel_e)
    bexp_fmt_sel_fx1 <= fx1_fmtsel_dout[7..0]
    aexp_fmt_sel_fx1 <= fx1_fmtsel_dout[17..8]
    add_fmt1_din0 <= lit(1, width: 11)
    add_fmt1_din1 <= cat(lit(0, width: 3), fad_rs1_fx1[7..0])
    add_fmt1_din2 <= cat(lit(0, width: 3), fad_rs1_fx1[39..32])
    add_fmt1_din3 <= fad_rs1_fx1[39..29]
    add_fmt1_din4 <= lit(190, width: 11)
    add_fmt1_din5 <= lit(0x43e, width: 11)
    add_fmt1_din6 <= lit(158, width: 11)
    add_fmt1_din7 <= lit(0x41e, width: 11)
    add_fmt1_sel0 <= aexp_fmt_sel_fx1[0]
    add_fmt1_sel1 <= aexp_fmt_sel_fx1[1]
    add_fmt1_sel2 <= aexp_fmt_sel_fx1[2]
    add_fmt1_sel3 <= aexp_fmt_sel_fx1[3]
    add_fmt1_sel4 <= aexp_fmt_sel_fx1[4]
    add_fmt1_sel5 <= aexp_fmt_sel_fx1[5]
    add_fmt1_sel6 <= aexp_fmt_sel_fx1[6]
    fpe_rs1_fmt_fx1 <= add_fmt1_dout
    add_fmt2_din0 <= lit(1, width: 11)
    add_fmt2_din1 <= cat(lit(0, width: 3), fad_rs2_fx1[7..0])
    add_fmt2_din2 <= cat(lit(0, width: 3), fad_rs2_fx1[39..32])
    add_fmt2_din3 <= fad_rs2_fx1[39..29]
    add_fmt2_sel0 <= bexp_fmt_sel_fx1[0]
    add_fmt2_sel1 <= bexp_fmt_sel_fx1[1]
    add_fmt2_sel2 <= bexp_fmt_sel_fx1[2]
    fpe_rs2_fmt_fx1 <= add_fmt2_dout
    rs1_fmt_fx1_ <= inv_a_dout
    rs2_fmt_fx1_ <= inv_b_dout
    amb_cin <= lit(1, width: 1)
    amb_din0 <= cat(lit(1, width: 1), rs2_fmt_fx1_)
    amb_din1 <= cat(lit(0, width: 1), fpe_rs1_fmt_fx1)
    ea_minus_eb_fx1 <= amb_dout[10..0]
    amb_unused <= amb_dout[11]
    bma_cin <= lit(1, width: 1)
    bma_din0 <= cat(lit(0, width: 1), fpe_rs2_fmt_fx1)
    bma_din1 <= cat(lit(1, width: 1), rs1_fmt_fx1_)
    eb_minus_ea_fx1 <= bma_dout[10..0]
    bma_unused <= bma_dout[11]
    fx2_swp_sel_din0 <= cat(eb_minus_ea_fx1, fpe_rs2_fmt_fx1)
    fx2_swp_sel_din1 <= cat(ea_minus_eb_fx1, fpe_rs1_fmt_fx1)
    eintw_fx2 <= fx2_swp_sel_dout[10..0]
    fpe_align_sel_fx2 <= fx2_swp_sel_dout[21..11]
    inv_ab_din <= cat(fad_rs1_fx1[39], fad_rs2_fx1[39..29], fad_rs1_fx1[7], fad_rs2_fx1[7..0])
    rs2_fx1_b30_23_ <= inv_ab_dout[7..0]
    rs1_fx1_b30_ <= inv_ab_dout[8]
    rs2_fx1_b62_52_ <= inv_ab_dout[19..9]
    rs1_fx1_b62_ <= inv_ab_dout[20]
    aux_fmt1_din0 <= cat(lit(4, width: 3), bexp_fmt_sel_fx1[2], lit(0, width: 7))
    aux_fmt1_din1 <= lit(0x781, width: 11)
    aux_fmt1_din2 <= cat(rs1_fx1_b30_.replicate(4), fad_rs1_fx1[6..0])
    aux_fmt1_din3 <= cat(rs1_fx1_b62_.replicate(4), fad_rs1_fx1[38..32])
    aux_fmt1_din4 <= cat(lit(0, width: 3), rs1_fx1_b30_, fad_rs1_fx1[6..0])
    aux_fmt1_din5 <= cat(lit(0, width: 3), rs1_fx1_b62_, fad_rs1_fx1[38..32])
    aux_fmt1_din6 <= cat(rs1_fx1_b62_, fad_rs1_fx1[38..29])
    aux_fmt1_sel0 <= aexp_fmt_sel_fx1[0]
    aux_fmt1_sel1 <= aexp_fmt_sel_fx1[7]
    aux_fmt1_sel2 <= aexp_fmt_sel_fx1[8]
    aux_fmt1_sel3 <= aexp_fmt_sel_fx1[9]
    aux_fmt1_sel4 <= aexp_fmt_sel_fx1[1]
    aux_fmt1_sel5 <= aexp_fmt_sel_fx1[2]
    aux_rs1_fmt_fx1 <= aux_fmt1_dout
    aux_fmt2_din0 <= cat(lit(0, width: 3), rs2_fx1_b30_23_)
    aux_fmt2_din1 <= cat(lit(0, width: 3), rs2_fx1_b62_52_[10..3])
    aux_fmt2_din3 <= cat(fad_rs2_fx1[7], rs2_fx1_b30_23_[7].replicate(3), fad_rs2_fx1[6..0])
    aux_fmt2_din4 <= cat(fad_rs2_fx1[39], rs2_fx1_b62_52_[10].replicate(3), fad_rs2_fx1[38..32])
    aux_fmt2_din5 <= cat(lit(0, width: 3), fad_rs2_fx1[7..0])
    aux_fmt2_din6 <= cat(lit(0, width: 3), fad_rs2_fx1[39..32])
    aux_fmt2_din7 <= fad_rs2_fx1[39..29]
    aux_fmt2_sel0 <= bexp_fmt_sel_fx1[3]
    aux_fmt2_sel1 <= bexp_fmt_sel_fx1[4]
    aux_fmt2_sel2 <= bexp_fmt_sel_fx1[5]
    aux_fmt2_sel3 <= bexp_fmt_sel_fx1[6]
    aux_fmt2_sel4 <= bexp_fmt_sel_fx1[7]
    aux_fmt2_sel5 <= bexp_fmt_sel_fx1[1]
    aux_fmt2_sel6 <= bexp_fmt_sel_fx1[2]
    fpe_aux_rs2_fmt_fx1_b0 <= aux_fmt2_dout[0]
    aux_rs2_fmt_fx1 <= aux_fmt2_dout[10..1]
    aux_add_din0 <= cat(lit(0, width: 1), aux_rs1_fmt_fx1)
    aux_add_din1 <= cat(lit(0, width: 1), aux_rs2_fmt_fx1, fpe_aux_rs2_fmt_fx1_b0)
    aux_eint_fx1 <= aux_add_dout
    fpe_aux_eint_fx1 <= buf_aux_add_dout
    fx2_aux_din <= fpe_aux_eint_fx1[10..0]
    aux_eint_fx2 <= fx2_aux_dout
    eintx_din0 <= lit(0x7ff, width: 11)
    eintx_din1 <= lit(190, width: 11)
    eintx_din2 <= lit(0x43e, width: 11)
    eintx_sel0 <= fpc_eintx_sel_fx2[0]
    eintx_sel1 <= fpc_eintx_sel_fx2[1]
    eintx_sel2 <= fpc_eintx_sel_fx2[2]
    eintx_sel3 <= fpc_eintx_sel_fx2[3]
    eintx_fx2 <= eintx_dout
    i2f_eadj_fx2_ <= inv_i2f_dout
    eadjx_din0 <= cat(lit(63, width: 6), i2f_eadj_fx2_)
    eadjx_din1 <= lit(0x37f, width: 12)
    eadjx_din2 <= lit(0xc7f, width: 12)
    eadjx_din3 <= lit(0xfff, width: 12)
    eadjx_sel0 <= fpc_eadjx_sel_fx2[0]
    eadjx_sel1 <= fpc_eadjx_sel_fx2[1]
    eadjx_sel2 <= fpc_eadjx_sel_fx2[2]
    eadjx_fx2 <= eadjx_dout
    einty_cin <= lit(1, width: 1)
    einty_din0 <= cat(lit(0, width: 1), eintx_fx2)
    einty_fx2 <= einty_dout[10..0]
    einty_fx3 <= fx3_einty_dout
    fx4_einty_din <= cat(fpc_ma_fmt_sel_fx4, einty_fx4, einty_fx3)
    einty_fx4 <= fx4_einty_dout[10..0]
    einty_fx5 <= fx4_einty_dout[21..11]
    ma_fmt_sel_fx5 <= fx4_einty_dout[23..22]
    einty_inc_din <= cat(lit(0, width: 1), einty_fx5)
    einty_inc_cin <= lit(1, width: 1)
    einty_inc_fx5 <= einty_inc_dout[10..0]
    i_einc_din1 <= ma_fmt_sel_fx5[1]
    i_einc_sel1 <= lit(1, width: 1)
    inv_eadj_din <= cat(enoinc_i1_fx5_, ma_fmt_sel_fx5[0], fic_norm_eadj_fx5)
    eadj_fx5_ <= inv_eadj_dout[5..0]
    einty_adj_cin_fx5 <= inv_eadj_dout[6]
    enoinc_i1_fx5 <= inv_eadj_dout[7]
    einty_adj_din0 <= cat(lit(0, width: 1), einty_fx5)
    einty_adj_din1 <= cat(lit(63, width: 6), eadj_fx5_)
    einty_adj_fx5 <= einty_adj_dout[10..0]
    einty_adj_unused <= einty_adj_dout[11]
    cmp_exp_din0 <= cat(lit(0, width: 6), fic_norm_eadj_fx5[5..1], cmp_exp_eadj)
    cmp_exp_din1 <= cat(lit(0, width: 1), einty_fx5)
    enoinc_din0 <= cat(ma_fmt_sel_fx5[0], eadj_fx5_[0])
    enoinc_din1 <= cat(fpc_rinc_sel_fx5, einty_adj_cin_fx5)
    cmp_exp_eadj <= enoinc_dout[0]
    enoinc_i1_fx5_ <= enoinc_dout[1]
    inv_einc_din <= cat(i_exp_inc_sel_fx5, fpc_exp_sel_mul_fx5)
    fpc_exp_sel_mul_fx5_ <= inv_einc_dout[0]
    i_exp_inc_sel_fx5_ <= inv_einc_dout[1]
    einc_din0 <= cat(fpc_q_rinc_sel_fx5, einc_i0_fx5, enoinc_i1_fx5, einc_i1_fx5)
    einc_din1 <= cat(fpf_rcout_fx5, i_exp_inc_sel_fx5_, fpf_rcout_fx5, fpc_exp_sel_mul_fx5_)
    exp_noinc_sel_fx5 <= einc_dout[0]
    einc_i1_fx5 <= einc_dout[1]
    exp_inc_sel_fx5 <= einc_dout[2]
    einc_i0_fx5 <= einc_dout[3]
    exp_res_fx5 <= einty_mux_dout
    fpe_exp_res_fb <= fb_exp_res_dout
    einty_unused_0_0 <= einty_dout[11]
    einty_unused <= cat(einty_cout, einty_unused_0_0)
    einty_inc_unused_0_0 <= einty_inc_dout[11]
    einty_inc_unused <= cat(einty_inc_cout, einty_inc_unused_0_0)
  end
end
