# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: dec_ded_ctl.v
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

# design/sys/iop/spc/dec/rtl/dec_ded_ctl.v:35 (fixed configuration)
class DecDedCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dec_ded_ctl"
  end

  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  input :clken
  input :tlu_cerer_icdp
  input :del_test_sel_p
  input :del_twocycle_std_p
  input :del_twocycle_rs2_p
  input :del_default_sel_p
  input :del_test_addr_p, width: 5
  input :ifu_buf0_inst0, width: 33
  input :ifu_buf0_inst1, width: 33
  input :ifu_buf0_inst2, width: 33
  input :ifu_buf0_inst3, width: 33
  input :ifu_buf0_excp0, width: 5
  input :ifu_buf0_excp1, width: 5
  input :ifu_buf0_excp2, width: 5
  input :ifu_buf0_excp3, width: 5
  input :del_noshift_d
  input :pku_raw_pick_p, width: 4
  input :pku_isrc_rs1_p, width: 4
  input :pku_isrc_rs2_p, width: 4
  input :pku_isrc_rd_p, width: 4
  input :exu_oddwin_b, width: 4
  output :ded_oddwin_d
  output :dec_inst_d, width: 33
  output :dec_inst_rs1_p, width: 5
  output :dec_inst_rs2_p, width: 5
  output :dec_inst_rs3_p, width: 5
  output :dec_inst_rs1_vld_p
  output :dec_inst_rs2_vld_p
  output :dec_inst_rs3_vld_p
  output :ded_exc_d, width: 5
  output :ded_perr_p
  output :ded_ferr_p
  output :ded_perr_d
  output :ded_ferr_d
  output :ded_legal_p
  output :scan_out

  wire :l1clk
  wire :spares_scanin
  wire :spares_scanout
  wire :icdf_perr_f_scanin
  wire :icdf_perr_f_scanout
  wire :icdp_perr_en
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :oddwinf_scanin
  wire :oddwinf_scanout
  wire :oddwin, width: 4
  wire :xor0, width: 3
  wire :xor1, width: 3
  wire :xor2, width: 3
  wire :xor3, width: 3
  wire :window_in, width: 4
  wire :xor_d, width: 3
  wire :windowf_scanin
  wire :windowf_scanout
  wire :twocyclef_scanin
  wire :twocyclef_scanout
  wire :inst_rs2_d, width: 5
  wire :inst_rs3_d, width: 4
  wire :isrc_in, width: 3
  wire :decode_mux, width: 33
  wire :isrc0_in, width: 3
  wire :isrc1_in, width: 3
  wire :isrc2_in, width: 3
  wire :isrc3_in, width: 3
  wire :isrc_d, width: 3
  wire :isrcf_scanin
  wire :isrcf_scanout
  wire :exc_in, width: 5
  wire :excf_scanin
  wire :excf_scanout
  wire :decodef_scanin
  wire :decodef_scanout
  wire :parityerrf_scanin
  wire :parityerrf_scanout
  wire :ifetch_err_p, width: 4
  wire :ifetcherrf_scanin
  wire :ifetcherrf_scanout
  wire :illegal0_p
  wire :illegal1_p
  wire :illegal2_p
  wire :illegal3_p
  wire :legal_d
  wire :legalf_scanin
  wire :legalf_scanout
  wire :oddwinf_dout, width: 4
  wire :windowf_dout, width: 4
  wire :twocyclef_din, width: 9
  wire :twocyclef_dout, width: 9
  wire :isrcf_dout, width: 3
  wire :excf_dout, width: 5
  wire :decodef_dout, width: 33
  wire :ifetch_err_p_0_0
  wire :ifetch_err_p_1_1
  wire :ifetch_err_p_2_2
  wire :ifetch_err_p_3_3

  instance :clkgen, DecDedCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :clken => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk

  instance :spares, DecDedCtlSpareCtlMacroNum2
  port :l1clk => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :icdf_perr_f, DecDedCtlMsffCtlMacroWidth1
  port :tlu_cerer_icdp => [:icdf_perr_f, :din]
  port :l1clk => [:icdf_perr_f, :l1clk]
  port :icdf_perr_f_scanin => [:icdf_perr_f, :scan_in]
  port :siclk => [:icdf_perr_f, :siclk]
  port :soclk => [:icdf_perr_f, :soclk]
  port [:icdf_perr_f, :dout] => :icdp_perr_en
  port [:icdf_perr_f, :scan_out] => :icdf_perr_f_scanout

  instance :oddwinf, DecDedCtlMsffCtlMacroWidth4
  port :exu_oddwin_b => [:oddwinf, :din]
  port :l1clk => [:oddwinf, :l1clk]
  port :oddwinf_scanin => [:oddwinf, :scan_in]
  port :siclk => [:oddwinf, :siclk]
  port :soclk => [:oddwinf, :soclk]
  port [:oddwinf, :dout] => :oddwinf_dout
  port [:oddwinf, :scan_out] => :oddwinf_scanout

  instance :windowf, DecDedCtlMsffCtlMacroWidth4
  port :window_in => [:windowf, :din]
  port :l1clk => [:windowf, :l1clk]
  port :windowf_scanin => [:windowf, :scan_in]
  port :siclk => [:windowf, :siclk]
  port :soclk => [:windowf, :soclk]
  port [:windowf, :dout] => :windowf_dout
  port [:windowf, :scan_out] => :windowf_scanout

  instance :twocyclef, DecDedCtlMsffCtlMacroWidth9
  port :twocyclef_din => [:twocyclef, :din]
  port :l1clk => [:twocyclef, :l1clk]
  port :twocyclef_scanin => [:twocyclef, :scan_in]
  port :siclk => [:twocyclef, :siclk]
  port :soclk => [:twocyclef, :soclk]
  port [:twocyclef, :dout] => :twocyclef_dout
  port [:twocyclef, :scan_out] => :twocyclef_scanout

  instance :isrcf, DecDedCtlMsffCtlMacroWidth3
  port :isrc_in => [:isrcf, :din]
  port :l1clk => [:isrcf, :l1clk]
  port :isrcf_scanin => [:isrcf, :scan_in]
  port :siclk => [:isrcf, :siclk]
  port :soclk => [:isrcf, :soclk]
  port [:isrcf, :dout] => :isrcf_dout
  port [:isrcf, :scan_out] => :isrcf_scanout

  instance :excf, DecDedCtlMsffCtlMacroWidth5
  port :exc_in => [:excf, :din]
  port :l1clk => [:excf, :l1clk]
  port :excf_scanin => [:excf, :scan_in]
  port :siclk => [:excf, :siclk]
  port :soclk => [:excf, :soclk]
  port [:excf, :dout] => :excf_dout
  port [:excf, :scan_out] => :excf_scanout

  instance :decodef, DecDedCtlMsffCtlMacroWidth33
  port :decode_mux => [:decodef, :din]
  port :l1clk => [:decodef, :l1clk]
  port :decodef_scanin => [:decodef, :scan_in]
  port :siclk => [:decodef, :siclk]
  port :soclk => [:decodef, :soclk]
  port [:decodef, :dout] => :decodef_dout
  port [:decodef, :scan_out] => :decodef_scanout

  instance :parityerrf, DecDedCtlMsffCtlMacroWidth1
  port :ded_perr_p => [:parityerrf, :din]
  port :l1clk => [:parityerrf, :l1clk]
  port :parityerrf_scanin => [:parityerrf, :scan_in]
  port :siclk => [:parityerrf, :siclk]
  port :soclk => [:parityerrf, :soclk]
  port [:parityerrf, :dout] => :ded_perr_d
  port [:parityerrf, :scan_out] => :parityerrf_scanout

  instance :ifetcherrf, DecDedCtlMsffCtlMacroWidth1
  port :ded_ferr_p => [:ifetcherrf, :din]
  port :l1clk => [:ifetcherrf, :l1clk]
  port :ifetcherrf_scanin => [:ifetcherrf, :scan_in]
  port :siclk => [:ifetcherrf, :siclk]
  port :soclk => [:ifetcherrf, :soclk]
  port [:ifetcherrf, :dout] => :ded_ferr_d
  port [:ifetcherrf, :scan_out] => :ifetcherrf_scanout

  instance :legalf, DecDedCtlMsffCtlMacroWidth1
  port :ded_legal_p => [:legalf, :din]
  port :l1clk => [:legalf, :l1clk]
  port :legalf_scanin => [:legalf, :scan_in]
  port :siclk => [:legalf, :siclk]
  port :soclk => [:legalf, :soclk]
  port [:legalf, :dout] => :legal_d
  port [:legalf, :scan_out] => :legalf_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    xor0 <= (cat(ifu_buf0_inst0[29], ifu_buf0_inst0[18], ifu_buf0_inst0[4]) ^ (oddwin[0].replicate(3) & cat(ifu_buf0_inst0[28], ifu_buf0_inst0[17], ifu_buf0_inst0[3])))
    xor1 <= (cat(ifu_buf0_inst1[29], ifu_buf0_inst1[18], ifu_buf0_inst1[4]) ^ (oddwin[1].replicate(3) & cat(ifu_buf0_inst1[28], ifu_buf0_inst1[17], ifu_buf0_inst1[3])))
    xor2 <= (cat(ifu_buf0_inst2[29], ifu_buf0_inst2[18], ifu_buf0_inst2[4]) ^ (oddwin[2].replicate(3) & cat(ifu_buf0_inst2[28], ifu_buf0_inst2[17], ifu_buf0_inst2[3])))
    xor3 <= (cat(ifu_buf0_inst3[29], ifu_buf0_inst3[18], ifu_buf0_inst3[4]) ^ (oddwin[3].replicate(3) & cat(ifu_buf0_inst3[28], ifu_buf0_inst3[17], ifu_buf0_inst3[3])))
    _window_in_1 = ((del_noshift_d.replicate(4) & cat(ded_oddwin_d, xor_d)) | (((~del_noshift_d) & pku_raw_pick_p[0]).replicate(4) & cat(oddwin[0], xor0)))
    _window_in_2 = ((_window_in_1 | (((~del_noshift_d) & pku_raw_pick_p[1]).replicate(4) & cat(oddwin[1], xor1))) | (((~del_noshift_d) & pku_raw_pick_p[2]).replicate(4) & cat(oddwin[2], xor2)))
    window_in <= (_window_in_2 | (((~del_noshift_d) & pku_raw_pick_p[3]).replicate(4) & cat(oddwin[3], xor3)))
    _dec_inst_rs3_p_3 = ((del_test_sel_p.replicate(6) & cat(lit(1, width: 1), del_test_addr_p)) | (del_twocycle_std_p.replicate(6) & cat(lit(1, width: 1), inst_rs3_d, lit(1, width: 1))))
    _dec_inst_rs3_p_4 = ((_dec_inst_rs3_p_3 | (del_twocycle_rs2_p.replicate(6) & cat(lit(1, width: 1), inst_rs2_d))) | (del_default_sel_p.replicate(6) & cat(isrc_in[2], window_in[2], decode_mux[28..25])))
    dec_inst_rs3_p <= _dec_inst_rs3_p_4[4..0]
    dec_inst_rs3_vld_p <= _dec_inst_rs3_p_4[5]
    dec_inst_rs1_vld_p <= isrc_in[1]
    dec_inst_rs2_vld_p <= isrc_in[0]
    dec_inst_rs1_p <= cat(window_in[1], decode_mux[17..14])
    dec_inst_rs2_p <= cat(window_in[0], decode_mux[3..0])
    isrc0_in <= cat(pku_isrc_rd_p[0], pku_isrc_rs1_p[0], pku_isrc_rs2_p[0])
    isrc1_in <= cat(pku_isrc_rd_p[1], pku_isrc_rs1_p[1], pku_isrc_rs2_p[1])
    isrc2_in <= cat(pku_isrc_rd_p[2], pku_isrc_rs1_p[2], pku_isrc_rs2_p[2])
    isrc3_in <= cat(pku_isrc_rd_p[3], pku_isrc_rs1_p[3], pku_isrc_rs2_p[3])
    _isrc_in_5 = ((del_noshift_d.replicate(3) & isrc_d) | (((~del_noshift_d) & pku_raw_pick_p[0]).replicate(3) & isrc0_in))
    _isrc_in_6 = ((_isrc_in_5 | (((~del_noshift_d) & pku_raw_pick_p[1]).replicate(3) & isrc1_in)) | (((~del_noshift_d) & pku_raw_pick_p[2]).replicate(3) & isrc2_in))
    isrc_in <= (_isrc_in_6 | (((~del_noshift_d) & pku_raw_pick_p[3]).replicate(3) & isrc3_in))
    _exc_in_7 = ((del_noshift_d.replicate(5) & ded_exc_d) | (((~del_noshift_d) & pku_raw_pick_p[0]).replicate(5) & ifu_buf0_excp0))
    _exc_in_8 = ((_exc_in_7 | (((~del_noshift_d) & pku_raw_pick_p[1]).replicate(5) & ifu_buf0_excp1)) | (((~del_noshift_d) & pku_raw_pick_p[2]).replicate(5) & ifu_buf0_excp2))
    exc_in <= (_exc_in_8 | (((~del_noshift_d) & pku_raw_pick_p[3]).replicate(5) & ifu_buf0_excp3))
    _decode_mux_9 = ((del_noshift_d.replicate(33) & dec_inst_d) | (((~del_noshift_d) & pku_raw_pick_p[0]).replicate(33) & ifu_buf0_inst0))
    _decode_mux_10 = ((_decode_mux_9 | (((~del_noshift_d) & pku_raw_pick_p[1]).replicate(33) & ifu_buf0_inst1)) | (((~del_noshift_d) & pku_raw_pick_p[2]).replicate(33) & ifu_buf0_inst2))
    decode_mux <= (_decode_mux_10 | (((~del_noshift_d) & pku_raw_pick_p[3]).replicate(33) & ifu_buf0_inst3))
    _ded_perr_p_11 = ((((~del_noshift_d) & pku_raw_pick_p[0]) & icdp_perr_en) & (ifu_buf0_inst0[32] ^ reduce_xor(ifu_buf0_inst0[31..0])))
    _ded_perr_p_12 = ((((~del_noshift_d) & pku_raw_pick_p[1]) & icdp_perr_en) & (ifu_buf0_inst1[32] ^ reduce_xor(ifu_buf0_inst1[31..0])))
    _ded_perr_p_13 = ((((~del_noshift_d) & pku_raw_pick_p[2]) & icdp_perr_en) & (ifu_buf0_inst2[32] ^ reduce_xor(ifu_buf0_inst2[31..0])))
    _ded_perr_p_14 = ((((~del_noshift_d) & pku_raw_pick_p[3]) & icdp_perr_en) & (ifu_buf0_inst3[32] ^ reduce_xor(ifu_buf0_inst3[31..0])))
    ded_perr_p <= (((((del_noshift_d & ded_perr_d) | _ded_perr_p_11) | _ded_perr_p_12) | _ded_perr_p_13) | _ded_perr_p_14)
    _ded_ferr_p_15 = (((del_noshift_d & ded_ferr_d) | (((~del_noshift_d) & pku_raw_pick_p[0]) & ifetch_err_p_0_0)) | (((~del_noshift_d) & pku_raw_pick_p[1]) & ifetch_err_p_1_1))
    ded_ferr_p <= ((_ded_ferr_p_15 | (((~del_noshift_d) & pku_raw_pick_p[2]) & ifetch_err_p_2_2)) | (((~del_noshift_d) & pku_raw_pick_p[3]) & ifetch_err_p_3_3))
    _illegal0_p_16 = ((((~ifu_buf0_inst0[31]) & (~ifu_buf0_inst0[30])) & (~ifu_buf0_inst0[24])) & (~ifu_buf0_inst0[23]))
    illegal0_p <= (_illegal0_p_16 & (~ifu_buf0_inst0[22]))
    _illegal1_p_17 = ((((~ifu_buf0_inst1[31]) & (~ifu_buf0_inst1[30])) & (~ifu_buf0_inst1[24])) & (~ifu_buf0_inst1[23]))
    illegal1_p <= (_illegal1_p_17 & (~ifu_buf0_inst1[22]))
    _illegal2_p_18 = ((((~ifu_buf0_inst2[31]) & (~ifu_buf0_inst2[30])) & (~ifu_buf0_inst2[24])) & (~ifu_buf0_inst2[23]))
    illegal2_p <= (_illegal2_p_18 & (~ifu_buf0_inst2[22]))
    _illegal3_p_19 = ((((~ifu_buf0_inst3[31]) & (~ifu_buf0_inst3[30])) & (~ifu_buf0_inst3[24])) & (~ifu_buf0_inst3[23]))
    illegal3_p <= (_illegal3_p_19 & (~ifu_buf0_inst3[22]))
    _ded_legal_p_20 = (((del_noshift_d & legal_d) | (((~del_noshift_d) & pku_raw_pick_p[0]) & (~illegal0_p))) | (((~del_noshift_d) & pku_raw_pick_p[1]) & (~illegal1_p)))
    ded_legal_p <= ((_ded_legal_p_20 | (((~del_noshift_d) & pku_raw_pick_p[2]) & (~illegal2_p))) | (((~del_noshift_d) & pku_raw_pick_p[3]) & (~illegal3_p)))
    spares_scanin <= scan_in
    icdf_perr_f_scanin <= spares_scanout
    oddwinf_scanin <= icdf_perr_f_scanout
    windowf_scanin <= oddwinf_scanout
    twocyclef_scanin <= windowf_scanout
    isrcf_scanin <= twocyclef_scanout
    excf_scanin <= isrcf_scanout
    decodef_scanin <= excf_scanout
    parityerrf_scanin <= decodef_scanout
    ifetcherrf_scanin <= parityerrf_scanout
    legalf_scanin <= ifetcherrf_scanout
    scan_out <= legalf_scanout
    oddwin <= oddwinf_dout
    xor_d <= windowf_dout[2..0]
    ded_oddwin_d <= windowf_dout[3]
    twocyclef_din <= cat(dec_inst_rs2_p, dec_inst_rs3_p[4..1])
    inst_rs3_d <= twocyclef_dout[3..0]
    inst_rs2_d <= twocyclef_dout[8..4]
    isrc_d <= isrcf_dout
    ded_exc_d <= excf_dout
    dec_inst_d <= decodef_dout
    _ifetch_err_p_0_0_21 = (((ifu_buf0_excp0 == lit(1, width: 5)) | (ifu_buf0_excp0 == lit(2, width: 5))) | (ifu_buf0_excp0 == lit(3, width: 5)))
    _ifetch_err_p_0_0_22 = ((_ifetch_err_p_0_0_21 | (ifu_buf0_excp0 == lit(4, width: 5))) | (ifu_buf0_excp0 == lit(7, width: 5)))
    _ifetch_err_p_0_0_23 = ((_ifetch_err_p_0_0_22 | (ifu_buf0_excp0 == lit(31, width: 5))) | (ifu_buf0_excp0 == lit(9, width: 5)))
    _ifetch_err_p_0_0_24 = ((_ifetch_err_p_0_0_23 | (ifu_buf0_excp0 == lit(10, width: 5))) | (ifu_buf0_excp0 == lit(11, width: 5)))
    _ifetch_err_p_0_0_25 = ((_ifetch_err_p_0_0_24 | (ifu_buf0_excp0 == lit(12, width: 5))) | (ifu_buf0_excp0 == lit(13, width: 5)))
    _ifetch_err_p_0_0_26 = ((_ifetch_err_p_0_0_25 | (ifu_buf0_excp0 == lit(15, width: 5))) | (ifu_buf0_excp0 == lit(16, width: 5)))
    _ifetch_err_p_0_0_27 = ((_ifetch_err_p_0_0_26 | (ifu_buf0_excp0 == lit(17, width: 5))) | (ifu_buf0_excp0 == lit(19, width: 5)))
    ifetch_err_p_0_0 <= ((_ifetch_err_p_0_0_27 | (ifu_buf0_excp0 == lit(23, width: 5))) | (ifu_buf0_excp0 == lit(24, width: 5)))
    _ifetch_err_p_1_1_28 = (((ifu_buf0_excp1 == lit(1, width: 5)) | (ifu_buf0_excp1 == lit(2, width: 5))) | (ifu_buf0_excp1 == lit(3, width: 5)))
    _ifetch_err_p_1_1_29 = ((_ifetch_err_p_1_1_28 | (ifu_buf0_excp1 == lit(4, width: 5))) | (ifu_buf0_excp1 == lit(7, width: 5)))
    _ifetch_err_p_1_1_30 = ((_ifetch_err_p_1_1_29 | (ifu_buf0_excp1 == lit(31, width: 5))) | (ifu_buf0_excp1 == lit(9, width: 5)))
    _ifetch_err_p_1_1_31 = ((_ifetch_err_p_1_1_30 | (ifu_buf0_excp1 == lit(10, width: 5))) | (ifu_buf0_excp1 == lit(11, width: 5)))
    _ifetch_err_p_1_1_32 = ((_ifetch_err_p_1_1_31 | (ifu_buf0_excp1 == lit(12, width: 5))) | (ifu_buf0_excp1 == lit(13, width: 5)))
    _ifetch_err_p_1_1_33 = ((_ifetch_err_p_1_1_32 | (ifu_buf0_excp1 == lit(15, width: 5))) | (ifu_buf0_excp1 == lit(16, width: 5)))
    _ifetch_err_p_1_1_34 = ((_ifetch_err_p_1_1_33 | (ifu_buf0_excp1 == lit(17, width: 5))) | (ifu_buf0_excp1 == lit(19, width: 5)))
    ifetch_err_p_1_1 <= ((_ifetch_err_p_1_1_34 | (ifu_buf0_excp1 == lit(23, width: 5))) | (ifu_buf0_excp1 == lit(24, width: 5)))
    _ifetch_err_p_2_2_35 = (((ifu_buf0_excp2 == lit(1, width: 5)) | (ifu_buf0_excp2 == lit(2, width: 5))) | (ifu_buf0_excp2 == lit(3, width: 5)))
    _ifetch_err_p_2_2_36 = ((_ifetch_err_p_2_2_35 | (ifu_buf0_excp2 == lit(4, width: 5))) | (ifu_buf0_excp2 == lit(7, width: 5)))
    _ifetch_err_p_2_2_37 = ((_ifetch_err_p_2_2_36 | (ifu_buf0_excp2 == lit(31, width: 5))) | (ifu_buf0_excp2 == lit(9, width: 5)))
    _ifetch_err_p_2_2_38 = ((_ifetch_err_p_2_2_37 | (ifu_buf0_excp2 == lit(10, width: 5))) | (ifu_buf0_excp2 == lit(11, width: 5)))
    _ifetch_err_p_2_2_39 = ((_ifetch_err_p_2_2_38 | (ifu_buf0_excp2 == lit(12, width: 5))) | (ifu_buf0_excp2 == lit(13, width: 5)))
    _ifetch_err_p_2_2_40 = ((_ifetch_err_p_2_2_39 | (ifu_buf0_excp2 == lit(15, width: 5))) | (ifu_buf0_excp2 == lit(16, width: 5)))
    _ifetch_err_p_2_2_41 = ((_ifetch_err_p_2_2_40 | (ifu_buf0_excp2 == lit(17, width: 5))) | (ifu_buf0_excp2 == lit(19, width: 5)))
    ifetch_err_p_2_2 <= ((_ifetch_err_p_2_2_41 | (ifu_buf0_excp2 == lit(23, width: 5))) | (ifu_buf0_excp2 == lit(24, width: 5)))
    _ifetch_err_p_3_3_42 = (((ifu_buf0_excp3 == lit(1, width: 5)) | (ifu_buf0_excp3 == lit(2, width: 5))) | (ifu_buf0_excp3 == lit(3, width: 5)))
    _ifetch_err_p_3_3_43 = ((_ifetch_err_p_3_3_42 | (ifu_buf0_excp3 == lit(4, width: 5))) | (ifu_buf0_excp3 == lit(7, width: 5)))
    _ifetch_err_p_3_3_44 = ((_ifetch_err_p_3_3_43 | (ifu_buf0_excp3 == lit(31, width: 5))) | (ifu_buf0_excp3 == lit(9, width: 5)))
    _ifetch_err_p_3_3_45 = ((_ifetch_err_p_3_3_44 | (ifu_buf0_excp3 == lit(10, width: 5))) | (ifu_buf0_excp3 == lit(11, width: 5)))
    _ifetch_err_p_3_3_46 = ((_ifetch_err_p_3_3_45 | (ifu_buf0_excp3 == lit(12, width: 5))) | (ifu_buf0_excp3 == lit(13, width: 5)))
    _ifetch_err_p_3_3_47 = ((_ifetch_err_p_3_3_46 | (ifu_buf0_excp3 == lit(15, width: 5))) | (ifu_buf0_excp3 == lit(16, width: 5)))
    _ifetch_err_p_3_3_48 = ((_ifetch_err_p_3_3_47 | (ifu_buf0_excp3 == lit(17, width: 5))) | (ifu_buf0_excp3 == lit(19, width: 5)))
    ifetch_err_p_3_3 <= ((_ifetch_err_p_3_3_48 | (ifu_buf0_excp3 == lit(23, width: 5))) | (ifu_buf0_excp3 == lit(24, width: 5)))
    ifetch_err_p <= cat(ifetch_err_p_3_3, ifetch_err_p_2_2, ifetch_err_p_1_1, ifetch_err_p_0_0)
  end
end
