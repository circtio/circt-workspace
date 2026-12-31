# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: fgu_fic_ctl.v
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

# design/sys/iop/spc/fgu/rtl/fgu_fic_ctl.v:35 (fixed configuration)
class FguFicCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fgu_fic_ctl"
  end

  input :fpf_rs2_cmp_din_fx1, width: 64
  input :fpf_ma_sum_fx4, width: 64
  input :fpf_man_se_byte_fx3_b38_32, width: 7
  input :fpf_man_se_byte_fx3_b6_0, width: 7
  output :fic_norm_eadj_fx5, width: 6
  output :fic_i2f_align_sel_fx2, width: 6
  input :fpe_align_sel_fx2, width: 6
  output :fic_i2f_eadj_fx2, width: 6
  input :fpc_lzd_override_fx4
  input :fpc_sp_source_fx3
  output :fic_mulscc_iccz_fx4
  output :fic_mulscc_xccz_fx4
  output :fic_convert_sticky_fx4
  output :fic_fxtod_sticky_fx4
  output :fic_ftoi_nx_fx4
  output :fic_ftox_nx_fx4
  output :fic_bzf31msb_fx2
  output :fic_bzf32lsb_fx2
  output :fic_bof22msb_fx2
  input :main_clken
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :spc_aclk
  input :spc_bclk
  input :tcu_scan_en
  output :scan_out

  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :se
  wire :l1clk_pm1
  wire :spares_scanin
  wire :spares_scanout
  wire :bzf31msb_fx1
  wire :bzf32lsb_fx1
  wire :bof22msb_fx1
  wire :dpint_nx_byte_fx1, width: 6
  wire :spint_nx_byte_fx1, width: 2
  wire :dini, width: 63
  wire :ibyte_sel, width: 7
  wire :ib0_nor_76
  wire :ib0_nor_54
  wire :ib0_zeroh_l
  wire :ib0_cnth, width: 2
  wire :ib0_cntl, width: 2
  wire :eadj_ibyte0, width: 3
  wire :ib1_nor_76
  wire :ib1_nor_54
  wire :ib1_zeroh_l
  wire :ib1_cnth, width: 2
  wire :ib1_cntl, width: 2
  wire :eadj_ibyte1, width: 3
  wire :ib2_nor_76
  wire :ib2_nor_54
  wire :ib2_zeroh_l
  wire :ib2_cnth, width: 2
  wire :ib2_cntl, width: 2
  wire :eadj_ibyte2, width: 3
  wire :ib3_nor_76
  wire :ib3_nor_54
  wire :ib3_zeroh_l
  wire :ib3_cnth, width: 2
  wire :ib3_cntl, width: 2
  wire :eadj_ibyte3, width: 3
  wire :ib4_nor_76
  wire :ib4_nor_54
  wire :ib4_zeroh_l
  wire :ib4_cnth, width: 2
  wire :ib4_cntl, width: 2
  wire :eadj_ibyte4, width: 3
  wire :ib5_nor_76
  wire :ib5_nor_54
  wire :ib5_zeroh_l
  wire :ib5_cnth, width: 2
  wire :ib5_cntl, width: 2
  wire :eadj_ibyte5, width: 3
  wire :ib6_nor_76
  wire :ib6_nor_54
  wire :ib6_zeroh_l
  wire :ib6_cnth, width: 2
  wire :ib6_cntl, width: 2
  wire :eadj_ibyte6, width: 3
  wire :ib7_nor_76
  wire :ib7_nor_54
  wire :ib7_zeroh_l
  wire :ib7_cnth, width: 2
  wire :ib7_cntl, width: 2
  wire :eadj_ibyte7, width: 3
  wire :i2f_eadj_sel_fx1, width: 8
  wire :fx2_00_scanin
  wire :fx2_00_scanout
  wire :dpint_nx_byte_fx2, width: 6
  wire :spint_nx_byte_fx2, width: 2
  wire :i2f_eadj_sel_fx2, width: 8
  wire :eadj_ibyte0_fx2, width: 3
  wire :eadj_ibyte1_fx2, width: 3
  wire :eadj_ibyte2_fx2, width: 3
  wire :eadj_ibyte3_fx2, width: 3
  wire :eadj_ibyte4_fx2, width: 3
  wire :eadj_ibyte5_fx2, width: 3
  wire :eadj_ibyte6_fx2, width: 3
  wire :eadj_ibyte7_fx2, width: 3
  wire :fx3_00_scanin
  wire :fx3_00_scanout
  wire :align_sel_fx3, width: 6
  wire :dpint_nx_byte_fx3, width: 6
  wire :spint_nx_byte_fx3, width: 2
  wire :fstoi_nx_byte_fx3
  wire :fstox_nx_byte_fx3
  wire :fdtoi_nx_byte_fx3
  wire :fdtox_nx_byte_fx3
  wire :ftox_nx_bit_fx3
  wire :ftoi_nx_bit_fx3
  wire :ftoi_nx_fx3
  wire :ftox_nx_fx3
  wire :fx4_00_scanin
  wire :fx4_00_scanout
  wire :dina, width: 53
  wire :shift_00
  wire :nbyte_sel, width: 7
  wire :ab0_nor_76
  wire :ab0_nor_54
  wire :ab0_zeroh_l
  wire :ab0_cnth, width: 2
  wire :ab0_cntl, width: 2
  wire :eadj_nbyte0, width: 3
  wire :ab1_nor_76
  wire :ab1_nor_54
  wire :ab1_zeroh_l
  wire :ab1_cnth, width: 2
  wire :ab1_cntl, width: 2
  wire :eadj_nbyte1, width: 3
  wire :ab2_nor_76
  wire :ab2_nor_54
  wire :ab2_zeroh_l
  wire :ab2_cnth, width: 2
  wire :ab2_cntl, width: 2
  wire :eadj_nbyte2, width: 3
  wire :ab3_nor_76
  wire :ab3_nor_54
  wire :ab3_zeroh_l
  wire :ab3_cnth, width: 2
  wire :ab3_cntl, width: 2
  wire :eadj_nbyte3, width: 3
  wire :ab4_nor_76
  wire :ab4_nor_54
  wire :ab4_zeroh_l
  wire :ab4_cnth, width: 2
  wire :ab4_cntl, width: 2
  wire :eadj_nbyte4, width: 3
  wire :ab5_nor_76
  wire :ab5_nor_54
  wire :ab5_zeroh_l
  wire :ab5_cnth, width: 2
  wire :ab5_cntl, width: 2
  wire :eadj_nbyte5, width: 3
  wire :ab6_nor_76
  wire :ab6_nor_54
  wire :ab6_zeroh_l
  wire :ab6_cnth, width: 2
  wire :ab6_cntl
  wire :eadj_nbyte6, width: 3
  wire :norm_eadj_fx4, width: 6
  wire :fx5_00_scanin
  wire :fx5_00_scanout
  wire :vss
  wire :vdd
  wire :fx2_00_din, width: 43
  wire :fx2_00_dout, width: 43
  wire :fx3_00_din, width: 14
  wire :fx3_00_dout, width: 14
  wire :fx4_00_din, width: 2
  wire :fx4_00_dout, width: 2
  wire :fx5_00_dout, width: 6
  wire :dpint_nx_byte_fx1_0_0
  wire :dpint_nx_byte_fx1_1_1
  wire :dpint_nx_byte_fx1_2_2
  wire :dpint_nx_byte_fx1_3_3
  wire :dpint_nx_byte_fx1_4_4
  wire :dpint_nx_byte_fx1_5_5
  wire :spint_nx_byte_fx1_0_0
  wire :spint_nx_byte_fx1_1_1
  wire :ibyte_sel_0_0
  wire :ibyte_sel_1_1
  wire :ibyte_sel_2_2
  wire :ibyte_sel_3_3
  wire :ibyte_sel_4_4
  wire :ibyte_sel_5_5
  wire :ibyte_sel_6_6
  wire :ib0_cnth_0_0
  wire :ib0_cnth_1_1
  wire :ib0_cntl_0_0
  wire :ib0_cntl_1_1
  wire :eadj_ibyte0_0_0
  wire :eadj_ibyte0_1_1
  wire :eadj_ibyte0_2_2
  wire :ib1_cnth_0_0
  wire :ib1_cnth_1_1
  wire :ib1_cntl_0_0
  wire :ib1_cntl_1_1
  wire :eadj_ibyte1_0_0
  wire :eadj_ibyte1_1_1
  wire :eadj_ibyte1_2_2
  wire :ib2_cnth_0_0
  wire :ib2_cnth_1_1
  wire :ib2_cntl_0_0
  wire :ib2_cntl_1_1
  wire :eadj_ibyte2_0_0
  wire :eadj_ibyte2_1_1
  wire :eadj_ibyte2_2_2
  wire :ib3_cnth_0_0
  wire :ib3_cnth_1_1
  wire :ib3_cntl_0_0
  wire :ib3_cntl_1_1
  wire :eadj_ibyte3_0_0
  wire :eadj_ibyte3_1_1
  wire :eadj_ibyte3_2_2
  wire :ib4_cnth_0_0
  wire :ib4_cnth_1_1
  wire :ib4_cntl_0_0
  wire :ib4_cntl_1_1
  wire :eadj_ibyte4_0_0
  wire :eadj_ibyte4_1_1
  wire :eadj_ibyte4_2_2
  wire :ib5_cnth_0_0
  wire :ib5_cnth_1_1
  wire :ib5_cntl_0_0
  wire :ib5_cntl_1_1
  wire :eadj_ibyte5_0_0
  wire :eadj_ibyte5_1_1
  wire :eadj_ibyte5_2_2
  wire :ib6_cnth_0_0
  wire :ib6_cnth_1_1
  wire :ib6_cntl_0_0
  wire :ib6_cntl_1_1
  wire :eadj_ibyte6_0_0
  wire :eadj_ibyte6_1_1
  wire :eadj_ibyte6_2_2
  wire :ib7_cnth_0_0
  wire :ib7_cnth_1_1
  wire :ib7_cntl_0_0
  wire :ib7_cntl_1_1
  wire :eadj_ibyte7_0_0
  wire :eadj_ibyte7_1_1
  wire :eadj_ibyte7_2_2
  wire :i2f_eadj_sel_fx1_0_0
  wire :i2f_eadj_sel_fx1_1_1
  wire :i2f_eadj_sel_fx1_2_2
  wire :i2f_eadj_sel_fx1_3_3
  wire :i2f_eadj_sel_fx1_4_4
  wire :i2f_eadj_sel_fx1_5_5
  wire :i2f_eadj_sel_fx1_6_6
  wire :i2f_eadj_sel_fx1_7_7
  wire :nbyte_sel_1_1
  wire :nbyte_sel_2_2
  wire :nbyte_sel_3_3
  wire :nbyte_sel_4_4
  wire :nbyte_sel_5_5
  wire :nbyte_sel_6_6
  wire :ab0_cnth_0_0
  wire :ab0_cnth_1_1
  wire :ab0_cntl_0_0
  wire :ab0_cntl_1_1
  wire :eadj_nbyte0_0_0
  wire :eadj_nbyte0_1_1
  wire :eadj_nbyte0_2_2
  wire :ab1_cnth_0_0
  wire :ab1_cnth_1_1
  wire :ab1_cntl_0_0
  wire :ab1_cntl_1_1
  wire :eadj_nbyte1_0_0
  wire :eadj_nbyte1_1_1
  wire :eadj_nbyte1_2_2
  wire :ab2_cnth_0_0
  wire :ab2_cnth_1_1
  wire :ab2_cntl_0_0
  wire :ab2_cntl_1_1
  wire :eadj_nbyte2_0_0
  wire :eadj_nbyte2_1_1
  wire :eadj_nbyte2_2_2
  wire :ab3_cnth_0_0
  wire :ab3_cnth_1_1
  wire :ab3_cntl_0_0
  wire :ab3_cntl_1_1
  wire :eadj_nbyte3_0_0
  wire :eadj_nbyte3_1_1
  wire :eadj_nbyte3_2_2
  wire :ab4_cnth_0_0
  wire :ab4_cnth_1_1
  wire :ab4_cntl_0_0
  wire :ab4_cntl_1_1
  wire :eadj_nbyte4_0_0
  wire :eadj_nbyte4_1_1
  wire :eadj_nbyte4_2_2
  wire :ab5_cnth_0_0
  wire :ab5_cnth_1_1
  wire :ab5_cntl_0_0
  wire :ab5_cntl_1_1
  wire :eadj_nbyte5_0_0
  wire :eadj_nbyte5_1_1
  wire :eadj_nbyte5_2_2
  wire :ab6_cnth_0_0
  wire :ab6_cnth_1_1
  wire :eadj_nbyte6_0_0
  wire :eadj_nbyte6_1_1
  wire :eadj_nbyte6_2_2

  instance :clkgen_main, FguFicCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen_main, :l2clk]
  port :main_clken => [:clkgen_main, :l1en]
  port :pce_ov => [:clkgen_main, :pce_ov]
  port :stop => [:clkgen_main, :stop]
  port :se => [:clkgen_main, :se]
  port [:clkgen_main, :l1clk] => :l1clk_pm1

  instance :spares, FguFicCtlSpareCtlMacroNum2
  port :l1clk_pm1 => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  instance :fx2_00, FguFicCtlMsffCtlMacroWidth43
  port :fx2_00_din => [:fx2_00, :din]
  port :l1clk_pm1 => [:fx2_00, :l1clk]
  port :fx2_00_scanin => [:fx2_00, :scan_in]
  port :siclk => [:fx2_00, :siclk]
  port :soclk => [:fx2_00, :soclk]
  port [:fx2_00, :dout] => :fx2_00_dout
  port [:fx2_00, :scan_out] => :fx2_00_scanout

  instance :fx3_00, FguFicCtlMsffCtlMacroWidth14
  port :fx3_00_din => [:fx3_00, :din]
  port :l1clk_pm1 => [:fx3_00, :l1clk]
  port :fx3_00_scanin => [:fx3_00, :scan_in]
  port :siclk => [:fx3_00, :siclk]
  port :soclk => [:fx3_00, :soclk]
  port [:fx3_00, :dout] => :fx3_00_dout
  port [:fx3_00, :scan_out] => :fx3_00_scanout

  instance :fx4_00, FguFicCtlMsffCtlMacroWidth2
  port :fx4_00_din => [:fx4_00, :din]
  port :l1clk_pm1 => [:fx4_00, :l1clk]
  port :fx4_00_scanin => [:fx4_00, :scan_in]
  port :siclk => [:fx4_00, :siclk]
  port :soclk => [:fx4_00, :soclk]
  port [:fx4_00, :dout] => :fx4_00_dout
  port [:fx4_00, :scan_out] => :fx4_00_scanout

  instance :fx5_00, FguFicCtlMsffCtlMacroWidth6
  port :norm_eadj_fx4 => [:fx5_00, :din]
  port :l1clk_pm1 => [:fx5_00, :l1clk]
  port :fx5_00_scanin => [:fx5_00, :scan_in]
  port :siclk => [:fx5_00, :siclk]
  port :soclk => [:fx5_00, :soclk]
  port [:fx5_00, :dout] => :fx5_00_dout
  port [:fx5_00, :scan_out] => :fx5_00_scanout

  behavior do
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    se <= tcu_scan_en
    bzf31msb_fx1 <= (~reduce_or(fpf_rs2_cmp_din_fx1[51..21]))
    bzf32lsb_fx1 <= (~reduce_or(fpf_rs2_cmp_din_fx1[31..0]))
    bof22msb_fx1 <= reduce_and(fpf_rs2_cmp_din_fx1[51..30])
    dini <= (fpf_rs2_cmp_din_fx1[63..1] ^ fpf_rs2_cmp_din_fx1[63].replicate(63))
    ib0_nor_76 <= (~(dini[62] | dini[61]))
    ib0_nor_54 <= (~(dini[60] | dini[59]))
    ib0_zeroh_l <= (~(ib0_nor_76 & ib0_nor_54))
    ib1_nor_76 <= (~(dini[54] | dini[53]))
    ib1_nor_54 <= (~(dini[52] | dini[51]))
    ib1_zeroh_l <= (~(ib1_nor_76 & ib1_nor_54))
    ib2_nor_76 <= (~(dini[46] | dini[45]))
    ib2_nor_54 <= (~(dini[44] | dini[43]))
    ib2_zeroh_l <= (~(ib2_nor_76 & ib2_nor_54))
    ib3_nor_76 <= (~(dini[38] | dini[37]))
    ib3_nor_54 <= (~(dini[36] | dini[35]))
    ib3_zeroh_l <= (~(ib3_nor_76 & ib3_nor_54))
    ib4_nor_76 <= (~(dini[30] | dini[29]))
    ib4_nor_54 <= (~(dini[28] | dini[27]))
    ib4_zeroh_l <= (~(ib4_nor_76 & ib4_nor_54))
    ib5_nor_76 <= (~(dini[22] | dini[21]))
    ib5_nor_54 <= (~(dini[20] | dini[19]))
    ib5_zeroh_l <= (~(ib5_nor_76 & ib5_nor_54))
    ib6_nor_76 <= (~(dini[14] | dini[13]))
    ib6_nor_54 <= (~(dini[12] | dini[11]))
    ib6_zeroh_l <= (~(ib6_nor_76 & ib6_nor_54))
    ib7_nor_76 <= (~(dini[6] | dini[5]))
    ib7_nor_54 <= (~(dini[4] | dini[3]))
    ib7_zeroh_l <= (~(ib7_nor_76 & ib7_nor_54))
    _fic_i2f_eadj_fx2_1 = ((i2f_eadj_sel_fx2[0].replicate(6) & cat(lit(0, width: 3), eadj_ibyte0_fx2)) | (i2f_eadj_sel_fx2[1].replicate(6) & cat(lit(1, width: 3), eadj_ibyte1_fx2)))
    _fic_i2f_eadj_fx2_2 = (_fic_i2f_eadj_fx2_1 | (i2f_eadj_sel_fx2[2].replicate(6) & cat(lit(2, width: 3), eadj_ibyte2_fx2)))
    _fic_i2f_eadj_fx2_3 = (_fic_i2f_eadj_fx2_2 | (i2f_eadj_sel_fx2[3].replicate(6) & cat(lit(3, width: 3), eadj_ibyte3_fx2)))
    _fic_i2f_eadj_fx2_4 = (_fic_i2f_eadj_fx2_3 | (i2f_eadj_sel_fx2[4].replicate(6) & cat(lit(4, width: 3), eadj_ibyte4_fx2)))
    _fic_i2f_eadj_fx2_5 = (_fic_i2f_eadj_fx2_4 | (i2f_eadj_sel_fx2[5].replicate(6) & cat(lit(5, width: 3), eadj_ibyte5_fx2)))
    _fic_i2f_eadj_fx2_6 = (_fic_i2f_eadj_fx2_5 | (i2f_eadj_sel_fx2[6].replicate(6) & cat(lit(6, width: 3), eadj_ibyte6_fx2)))
    fic_i2f_eadj_fx2 <= (_fic_i2f_eadj_fx2_6 | (i2f_eadj_sel_fx2[7].replicate(6) & cat(lit(7, width: 3), eadj_ibyte7_fx2)))
    fic_i2f_align_sel_fx2 <= ((~fic_i2f_eadj_fx2) + lit(1, width: 6)).resize(6)
    fstoi_nx_byte_fx3 <= (((align_sel_fx3[4..3] == lit(3, width: 2)) & reduce_or(spint_nx_byte_fx3)) | ((align_sel_fx3[4..3] == lit(2, width: 2)) & spint_nx_byte_fx3[0]))
    fstox_nx_byte_fx3 <= (((align_sel_fx3[5..3] == lit(7, width: 3)) & reduce_or(spint_nx_byte_fx3)) | ((align_sel_fx3[5..3] == lit(6, width: 3)) & spint_nx_byte_fx3[0]))
    _fdtoi_nx_byte_fx3_7 = (((align_sel_fx3[5..3] == lit(3, width: 3)) & reduce_or(dpint_nx_byte_fx3[5..3])) | ((align_sel_fx3[5..3] == lit(2, width: 3)) & reduce_or(dpint_nx_byte_fx3[4..3])))
    fdtoi_nx_byte_fx3 <= ((_fdtoi_nx_byte_fx3_7 | ((align_sel_fx3[5..3] == lit(1, width: 3)) & dpint_nx_byte_fx3[3])) | reduce_or(dpint_nx_byte_fx3[2..0]))
    _fdtox_nx_byte_fx3_8 = (((align_sel_fx3[5..3] == lit(7, width: 3)) & reduce_or(dpint_nx_byte_fx3)) | ((align_sel_fx3[5..3] == lit(6, width: 3)) & reduce_or(dpint_nx_byte_fx3[4..0])))
    _fdtox_nx_byte_fx3_9 = (_fdtox_nx_byte_fx3_8 | ((align_sel_fx3[5..3] == lit(5, width: 3)) & reduce_or(dpint_nx_byte_fx3[3..0])))
    _fdtox_nx_byte_fx3_10 = (_fdtox_nx_byte_fx3_9 | ((align_sel_fx3[5..3] == lit(4, width: 3)) & reduce_or(dpint_nx_byte_fx3[2..0])))
    _fdtox_nx_byte_fx3_11 = (_fdtox_nx_byte_fx3_10 | ((align_sel_fx3[5..3] == lit(3, width: 3)) & reduce_or(dpint_nx_byte_fx3[1..0])))
    fdtox_nx_byte_fx3 <= (_fdtox_nx_byte_fx3_11 | ((align_sel_fx3[5..3] == lit(2, width: 3)) & dpint_nx_byte_fx3[0]))
    _ftox_nx_bit_fx3_12 = (((align_sel_fx3[2..0] == lit(7, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b6_0)) | ((align_sel_fx3[2..0] == lit(6, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b6_0[5..0])))
    _ftox_nx_bit_fx3_13 = (_ftox_nx_bit_fx3_12 | ((align_sel_fx3[2..0] == lit(5, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b6_0[4..0])))
    _ftox_nx_bit_fx3_14 = (_ftox_nx_bit_fx3_13 | ((align_sel_fx3[2..0] == lit(4, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b6_0[3..0])))
    _ftox_nx_bit_fx3_15 = (_ftox_nx_bit_fx3_14 | ((align_sel_fx3[2..0] == lit(3, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b6_0[2..0])))
    _ftox_nx_bit_fx3_16 = (_ftox_nx_bit_fx3_15 | ((align_sel_fx3[2..0] == lit(2, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b6_0[1..0])))
    ftox_nx_bit_fx3 <= (_ftox_nx_bit_fx3_16 | ((align_sel_fx3[2..0] == lit(1, width: 3)) & fpf_man_se_byte_fx3_b6_0[0]))
    _ftoi_nx_bit_fx3_17 = (((align_sel_fx3[2..0] == lit(7, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b38_32)) | ((align_sel_fx3[2..0] == lit(6, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b38_32[5..0])))
    _ftoi_nx_bit_fx3_18 = (_ftoi_nx_bit_fx3_17 | ((align_sel_fx3[2..0] == lit(5, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b38_32[4..0])))
    _ftoi_nx_bit_fx3_19 = (_ftoi_nx_bit_fx3_18 | ((align_sel_fx3[2..0] == lit(4, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b38_32[3..0])))
    _ftoi_nx_bit_fx3_20 = (_ftoi_nx_bit_fx3_19 | ((align_sel_fx3[2..0] == lit(3, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b38_32[2..0])))
    _ftoi_nx_bit_fx3_21 = (_ftoi_nx_bit_fx3_20 | ((align_sel_fx3[2..0] == lit(2, width: 3)) & reduce_or(fpf_man_se_byte_fx3_b38_32[1..0])))
    ftoi_nx_bit_fx3 <= (_ftoi_nx_bit_fx3_21 | ((align_sel_fx3[2..0] == lit(1, width: 3)) & fpf_man_se_byte_fx3_b38_32[0]))
    ftoi_nx_fx3 <= ((ftoi_nx_bit_fx3 | (fstoi_nx_byte_fx3 & fpc_sp_source_fx3)) | (fdtoi_nx_byte_fx3 & (~fpc_sp_source_fx3)))
    ftox_nx_fx3 <= ((ftox_nx_bit_fx3 | (fstox_nx_byte_fx3 & fpc_sp_source_fx3)) | (fdtox_nx_byte_fx3 & (~fpc_sp_source_fx3)))
    fic_mulscc_iccz_fx4 <= (fpf_ma_sum_fx4[31..0] == lit(0, width: 32))
    fic_mulscc_xccz_fx4 <= ((~fpf_ma_sum_fx4[32]) & fic_mulscc_iccz_fx4)
    fic_convert_sticky_fx4 <= reduce_or(fpf_ma_sum_fx4[38..0])
    fic_fxtod_sticky_fx4 <= reduce_or(fpf_ma_sum_fx4[9..0])
    dina <= fpf_ma_sum_fx4[63..11]
    shift_00 <= (fpc_lzd_override_fx4 | (dina[52..51] == lit(1, width: 2)))
    ab0_nor_76 <= (~(dina[52] | dina[51]))
    ab0_nor_54 <= (~(dina[50] | dina[49]))
    ab0_zeroh_l <= (~(ab0_nor_76 & ab0_nor_54))
    ab1_nor_76 <= (~(dina[44] | dina[43]))
    ab1_nor_54 <= (~(dina[42] | dina[41]))
    ab1_zeroh_l <= (~(ab1_nor_76 & ab1_nor_54))
    ab2_nor_76 <= (~(dina[36] | dina[35]))
    ab2_nor_54 <= (~(dina[34] | dina[33]))
    ab2_zeroh_l <= (~(ab2_nor_76 & ab2_nor_54))
    ab3_nor_76 <= (~(dina[28] | dina[27]))
    ab3_nor_54 <= (~(dina[26] | dina[25]))
    ab3_zeroh_l <= (~(ab3_nor_76 & ab3_nor_54))
    ab4_nor_76 <= (~(dina[20] | dina[19]))
    ab4_nor_54 <= (~(dina[18] | dina[17]))
    ab4_zeroh_l <= (~(ab4_nor_76 & ab4_nor_54))
    ab5_nor_76 <= (~(dina[12] | dina[11]))
    ab5_nor_54 <= (~(dina[10] | dina[9]))
    ab5_zeroh_l <= (~(ab5_nor_76 & ab5_nor_54))
    ab6_nor_76 <= (~(dina[4] | dina[3]))
    ab6_nor_54 <= (~(dina[2] | dina[1]))
    ab6_zeroh_l <= (~(ab6_nor_76 & ab6_nor_54))
    ab6_cntl <= (~dina[0])
    _norm_eadj_fx4_22 = (((~reduce_or(cat(nbyte_sel_1_1, shift_00))) & nbyte_sel_2_2).replicate(6) & cat(lit(1, width: 3), eadj_nbyte1))
    _norm_eadj_fx4_23 = ((((~shift_00) & nbyte_sel_1_1).replicate(6) & cat(lit(0, width: 3), eadj_nbyte0)) | _norm_eadj_fx4_22)
    _norm_eadj_fx4_24 = (((~reduce_or(cat(nbyte_sel_2_2, nbyte_sel_1_1, shift_00))) & nbyte_sel_3_3).replicate(6) & cat(lit(2, width: 3), eadj_nbyte2))
    _norm_eadj_fx4_25 = ((~reduce_or(cat(nbyte_sel_3_3, nbyte_sel_2_2, nbyte_sel_1_1, shift_00))) & nbyte_sel_4_4).replicate(6)
    _norm_eadj_fx4_26 = ((_norm_eadj_fx4_23 | _norm_eadj_fx4_24) | (_norm_eadj_fx4_25 & cat(lit(3, width: 3), eadj_nbyte3)))
    _norm_eadj_fx4_27 = ((~reduce_or(cat(nbyte_sel_4_4, nbyte_sel_3_3, nbyte_sel_2_2, nbyte_sel_1_1, shift_00))) & nbyte_sel_5_5)
    _norm_eadj_fx4_28 = reduce_or(cat(nbyte_sel_5_5, nbyte_sel_4_4, nbyte_sel_3_3, nbyte_sel_2_2, nbyte_sel_1_1, shift_00))
    _norm_eadj_fx4_29 = ((_norm_eadj_fx4_26 | (_norm_eadj_fx4_27.replicate(6) & cat(lit(4, width: 3), eadj_nbyte4))) | (((~_norm_eadj_fx4_28) & nbyte_sel_6_6).replicate(6) & cat(lit(5, width: 3), eadj_nbyte5)))
    norm_eadj_fx4 <= (_norm_eadj_fx4_29 | ((~reduce_or(nbyte_sel)).replicate(6) & cat(lit(6, width: 3), eadj_nbyte6)))
    spares_scanin <= scan_in
    fx2_00_scanin <= spares_scanout
    fx3_00_scanin <= fx2_00_scanout
    fx4_00_scanin <= fx3_00_scanout
    fx5_00_scanin <= fx4_00_scanout
    scan_out <= fx5_00_scanout
    fx2_00_din <= cat(
      bzf31msb_fx1, bzf32lsb_fx1, bof22msb_fx1, dpint_nx_byte_fx1, spint_nx_byte_fx1,
      i2f_eadj_sel_fx1, eadj_ibyte0, eadj_ibyte1, eadj_ibyte2, eadj_ibyte3, eadj_ibyte4, eadj_ibyte5,
      eadj_ibyte6, eadj_ibyte7
    )
    eadj_ibyte7_fx2 <= fx2_00_dout[2..0]
    eadj_ibyte6_fx2 <= fx2_00_dout[5..3]
    eadj_ibyte5_fx2 <= fx2_00_dout[8..6]
    eadj_ibyte4_fx2 <= fx2_00_dout[11..9]
    eadj_ibyte3_fx2 <= fx2_00_dout[14..12]
    eadj_ibyte2_fx2 <= fx2_00_dout[17..15]
    eadj_ibyte1_fx2 <= fx2_00_dout[20..18]
    eadj_ibyte0_fx2 <= fx2_00_dout[23..21]
    i2f_eadj_sel_fx2 <= fx2_00_dout[31..24]
    spint_nx_byte_fx2 <= fx2_00_dout[33..32]
    dpint_nx_byte_fx2 <= fx2_00_dout[39..34]
    fic_bof22msb_fx2 <= fx2_00_dout[40]
    fic_bzf32lsb_fx2 <= fx2_00_dout[41]
    fic_bzf31msb_fx2 <= fx2_00_dout[42]
    fx3_00_din <= cat(fpe_align_sel_fx2, dpint_nx_byte_fx2, spint_nx_byte_fx2)
    spint_nx_byte_fx3 <= fx3_00_dout[1..0]
    dpint_nx_byte_fx3 <= fx3_00_dout[7..2]
    align_sel_fx3 <= fx3_00_dout[13..8]
    fx4_00_din <= cat(ftoi_nx_fx3, ftox_nx_fx3)
    fic_ftox_nx_fx4 <= fx4_00_dout[0]
    fic_ftoi_nx_fx4 <= fx4_00_dout[1]
    fic_norm_eadj_fx5 <= fx5_00_dout
    dpint_nx_byte_fx1_0_0 <= reduce_or(fpf_rs2_cmp_din_fx1[4..0])
    dpint_nx_byte_fx1_1_1 <= reduce_or(fpf_rs2_cmp_din_fx1[12..5])
    dpint_nx_byte_fx1_2_2 <= reduce_or(fpf_rs2_cmp_din_fx1[20..13])
    dpint_nx_byte_fx1_3_3 <= reduce_or(fpf_rs2_cmp_din_fx1[28..21])
    dpint_nx_byte_fx1_4_4 <= reduce_or(fpf_rs2_cmp_din_fx1[36..29])
    dpint_nx_byte_fx1_5_5 <= reduce_or(fpf_rs2_cmp_din_fx1[44..37])
    dpint_nx_byte_fx1 <= cat(
      dpint_nx_byte_fx1_5_5, dpint_nx_byte_fx1_4_4, dpint_nx_byte_fx1_3_3, dpint_nx_byte_fx1_2_2,
      dpint_nx_byte_fx1_1_1, dpint_nx_byte_fx1_0_0
    )
    spint_nx_byte_fx1_0_0 <= reduce_or(fpf_rs2_cmp_din_fx1[39..32])
    spint_nx_byte_fx1_1_1 <= reduce_or(fpf_rs2_cmp_din_fx1[47..40])
    spint_nx_byte_fx1 <= cat(spint_nx_byte_fx1_1_1, spint_nx_byte_fx1_0_0)
    ibyte_sel_0_0 <= reduce_or(dini[62..55])
    ibyte_sel_1_1 <= reduce_or(dini[54..47])
    ibyte_sel_2_2 <= reduce_or(dini[46..39])
    ibyte_sel_3_3 <= reduce_or(dini[38..31])
    ibyte_sel_4_4 <= reduce_or(dini[30..23])
    ibyte_sel_5_5 <= reduce_or(dini[22..15])
    ibyte_sel_6_6 <= reduce_or(dini[14..7])
    ibyte_sel <= cat(
      ibyte_sel_6_6, ibyte_sel_5_5, ibyte_sel_4_4, ibyte_sel_3_3, ibyte_sel_2_2, ibyte_sel_1_1,
      ibyte_sel_0_0
    )
    ib0_cnth_0_0 <= (((~dini[62]) & dini[61]) | (((~dini[62]) & (~dini[60])) & dini[59]))
    ib0_cnth_1_1 <= ((((~dini[62]) & (~dini[61])) & dini[60]) | (((~dini[62]) & (~dini[61])) & dini[59]))
    ib0_cnth <= cat(ib0_cnth_1_1, ib0_cnth_0_0)
    ib0_cntl_0_0 <= (((~dini[58]) & dini[57]) | ((~dini[58]) & (~dini[56])))
    ib0_cntl_1_1 <= ((((~dini[58]) & (~dini[57])) & dini[56]) | ((~dini[58]) & (~dini[57])))
    ib0_cntl <= cat(ib0_cntl_1_1, ib0_cntl_0_0)
    eadj_ibyte0_0_0 <= ((ib0_zeroh_l & ib0_cnth_0_0) | ((~ib0_zeroh_l) & ib0_cntl_0_0))
    eadj_ibyte0_1_1 <= ((ib0_zeroh_l & ib0_cnth_1_1) | ((~ib0_zeroh_l) & ib0_cntl_1_1))
    eadj_ibyte0_2_2 <= (~ib0_zeroh_l)
    eadj_ibyte0 <= cat(eadj_ibyte0_2_2, eadj_ibyte0_1_1, eadj_ibyte0_0_0)
    ib1_cnth_0_0 <= (((~dini[54]) & dini[53]) | (((~dini[54]) & (~dini[52])) & dini[51]))
    ib1_cnth_1_1 <= ((((~dini[54]) & (~dini[53])) & dini[52]) | (((~dini[54]) & (~dini[53])) & dini[51]))
    ib1_cnth <= cat(ib1_cnth_1_1, ib1_cnth_0_0)
    ib1_cntl_0_0 <= (((~dini[50]) & dini[49]) | ((~dini[50]) & (~dini[48])))
    ib1_cntl_1_1 <= ((((~dini[50]) & (~dini[49])) & dini[48]) | ((~dini[50]) & (~dini[49])))
    ib1_cntl <= cat(ib1_cntl_1_1, ib1_cntl_0_0)
    eadj_ibyte1_0_0 <= ((ib1_zeroh_l & ib1_cnth_0_0) | ((~ib1_zeroh_l) & ib1_cntl_0_0))
    eadj_ibyte1_1_1 <= ((ib1_zeroh_l & ib1_cnth_1_1) | ((~ib1_zeroh_l) & ib1_cntl_1_1))
    eadj_ibyte1_2_2 <= (~ib1_zeroh_l)
    eadj_ibyte1 <= cat(eadj_ibyte1_2_2, eadj_ibyte1_1_1, eadj_ibyte1_0_0)
    ib2_cnth_0_0 <= (((~dini[46]) & dini[45]) | (((~dini[46]) & (~dini[44])) & dini[43]))
    ib2_cnth_1_1 <= ((((~dini[46]) & (~dini[45])) & dini[44]) | (((~dini[46]) & (~dini[45])) & dini[43]))
    ib2_cnth <= cat(ib2_cnth_1_1, ib2_cnth_0_0)
    ib2_cntl_0_0 <= (((~dini[42]) & dini[41]) | ((~dini[42]) & (~dini[40])))
    ib2_cntl_1_1 <= ((((~dini[42]) & (~dini[41])) & dini[40]) | ((~dini[42]) & (~dini[41])))
    ib2_cntl <= cat(ib2_cntl_1_1, ib2_cntl_0_0)
    eadj_ibyte2_0_0 <= ((ib2_zeroh_l & ib2_cnth_0_0) | ((~ib2_zeroh_l) & ib2_cntl_0_0))
    eadj_ibyte2_1_1 <= ((ib2_zeroh_l & ib2_cnth_1_1) | ((~ib2_zeroh_l) & ib2_cntl_1_1))
    eadj_ibyte2_2_2 <= (~ib2_zeroh_l)
    eadj_ibyte2 <= cat(eadj_ibyte2_2_2, eadj_ibyte2_1_1, eadj_ibyte2_0_0)
    ib3_cnth_0_0 <= (((~dini[38]) & dini[37]) | (((~dini[38]) & (~dini[36])) & dini[35]))
    ib3_cnth_1_1 <= ((((~dini[38]) & (~dini[37])) & dini[36]) | (((~dini[38]) & (~dini[37])) & dini[35]))
    ib3_cnth <= cat(ib3_cnth_1_1, ib3_cnth_0_0)
    ib3_cntl_0_0 <= (((~dini[34]) & dini[33]) | ((~dini[34]) & (~dini[32])))
    ib3_cntl_1_1 <= ((((~dini[34]) & (~dini[33])) & dini[32]) | ((~dini[34]) & (~dini[33])))
    ib3_cntl <= cat(ib3_cntl_1_1, ib3_cntl_0_0)
    eadj_ibyte3_0_0 <= ((ib3_zeroh_l & ib3_cnth_0_0) | ((~ib3_zeroh_l) & ib3_cntl_0_0))
    eadj_ibyte3_1_1 <= ((ib3_zeroh_l & ib3_cnth_1_1) | ((~ib3_zeroh_l) & ib3_cntl_1_1))
    eadj_ibyte3_2_2 <= (~ib3_zeroh_l)
    eadj_ibyte3 <= cat(eadj_ibyte3_2_2, eadj_ibyte3_1_1, eadj_ibyte3_0_0)
    ib4_cnth_0_0 <= (((~dini[30]) & dini[29]) | (((~dini[30]) & (~dini[28])) & dini[27]))
    ib4_cnth_1_1 <= ((((~dini[30]) & (~dini[29])) & dini[28]) | (((~dini[30]) & (~dini[29])) & dini[27]))
    ib4_cnth <= cat(ib4_cnth_1_1, ib4_cnth_0_0)
    ib4_cntl_0_0 <= (((~dini[26]) & dini[25]) | ((~dini[26]) & (~dini[24])))
    ib4_cntl_1_1 <= ((((~dini[26]) & (~dini[25])) & dini[24]) | ((~dini[26]) & (~dini[25])))
    ib4_cntl <= cat(ib4_cntl_1_1, ib4_cntl_0_0)
    eadj_ibyte4_0_0 <= ((ib4_zeroh_l & ib4_cnth_0_0) | ((~ib4_zeroh_l) & ib4_cntl_0_0))
    eadj_ibyte4_1_1 <= ((ib4_zeroh_l & ib4_cnth_1_1) | ((~ib4_zeroh_l) & ib4_cntl_1_1))
    eadj_ibyte4_2_2 <= (~ib4_zeroh_l)
    eadj_ibyte4 <= cat(eadj_ibyte4_2_2, eadj_ibyte4_1_1, eadj_ibyte4_0_0)
    ib5_cnth_0_0 <= (((~dini[22]) & dini[21]) | (((~dini[22]) & (~dini[20])) & dini[19]))
    ib5_cnth_1_1 <= ((((~dini[22]) & (~dini[21])) & dini[20]) | (((~dini[22]) & (~dini[21])) & dini[19]))
    ib5_cnth <= cat(ib5_cnth_1_1, ib5_cnth_0_0)
    ib5_cntl_0_0 <= (((~dini[18]) & dini[17]) | ((~dini[18]) & (~dini[16])))
    ib5_cntl_1_1 <= ((((~dini[18]) & (~dini[17])) & dini[16]) | ((~dini[18]) & (~dini[17])))
    ib5_cntl <= cat(ib5_cntl_1_1, ib5_cntl_0_0)
    eadj_ibyte5_0_0 <= ((ib5_zeroh_l & ib5_cnth_0_0) | ((~ib5_zeroh_l) & ib5_cntl_0_0))
    eadj_ibyte5_1_1 <= ((ib5_zeroh_l & ib5_cnth_1_1) | ((~ib5_zeroh_l) & ib5_cntl_1_1))
    eadj_ibyte5_2_2 <= (~ib5_zeroh_l)
    eadj_ibyte5 <= cat(eadj_ibyte5_2_2, eadj_ibyte5_1_1, eadj_ibyte5_0_0)
    ib6_cnth_0_0 <= (((~dini[14]) & dini[13]) | (((~dini[14]) & (~dini[12])) & dini[11]))
    ib6_cnth_1_1 <= ((((~dini[14]) & (~dini[13])) & dini[12]) | (((~dini[14]) & (~dini[13])) & dini[11]))
    ib6_cnth <= cat(ib6_cnth_1_1, ib6_cnth_0_0)
    ib6_cntl_0_0 <= (((~dini[10]) & dini[9]) | ((~dini[10]) & (~dini[8])))
    ib6_cntl_1_1 <= ((((~dini[10]) & (~dini[9])) & dini[8]) | ((~dini[10]) & (~dini[9])))
    ib6_cntl <= cat(ib6_cntl_1_1, ib6_cntl_0_0)
    eadj_ibyte6_0_0 <= ((ib6_zeroh_l & ib6_cnth_0_0) | ((~ib6_zeroh_l) & ib6_cntl_0_0))
    eadj_ibyte6_1_1 <= ((ib6_zeroh_l & ib6_cnth_1_1) | ((~ib6_zeroh_l) & ib6_cntl_1_1))
    eadj_ibyte6_2_2 <= (~ib6_zeroh_l)
    eadj_ibyte6 <= cat(eadj_ibyte6_2_2, eadj_ibyte6_1_1, eadj_ibyte6_0_0)
    ib7_cnth_0_0 <= (((~dini[6]) & dini[5]) | (((~dini[6]) & (~dini[4])) & dini[3]))
    ib7_cnth_1_1 <= ((((~dini[6]) & (~dini[5])) & dini[4]) | (((~dini[6]) & (~dini[5])) & dini[3]))
    ib7_cnth <= cat(ib7_cnth_1_1, ib7_cnth_0_0)
    ib7_cntl_0_0 <= (((~dini[2]) & dini[1]) | ((~dini[2]) & (~dini[0])))
    ib7_cntl_1_1 <= ((((~dini[2]) & (~dini[1])) & dini[0]) | ((~dini[2]) & (~dini[1])))
    ib7_cntl <= cat(ib7_cntl_1_1, ib7_cntl_0_0)
    eadj_ibyte7_0_0 <= ((ib7_zeroh_l & ib7_cnth_0_0) | ((~ib7_zeroh_l) & ib7_cntl_0_0))
    eadj_ibyte7_1_1 <= ((ib7_zeroh_l & ib7_cnth_1_1) | ((~ib7_zeroh_l) & ib7_cntl_1_1))
    eadj_ibyte7_2_2 <= (~ib7_zeroh_l)
    eadj_ibyte7 <= cat(eadj_ibyte7_2_2, eadj_ibyte7_1_1, eadj_ibyte7_0_0)
    i2f_eadj_sel_fx1_0_0 <= ibyte_sel_0_0
    i2f_eadj_sel_fx1_1_1 <= ((~ibyte_sel_0_0) & ibyte_sel_1_1)
    i2f_eadj_sel_fx1_2_2 <= ((~reduce_or(cat(ibyte_sel_1_1, ibyte_sel_0_0))) & ibyte_sel_2_2)
    i2f_eadj_sel_fx1_3_3 <= ((~reduce_or(cat(ibyte_sel_2_2, ibyte_sel_1_1, ibyte_sel_0_0))) & ibyte_sel_3_3)
    i2f_eadj_sel_fx1_4_4 <= ((~reduce_or(cat(ibyte_sel_3_3, ibyte_sel_2_2, ibyte_sel_1_1, ibyte_sel_0_0))) & ibyte_sel_4_4)
    i2f_eadj_sel_fx1_5_5 <= ((~reduce_or(cat(ibyte_sel_4_4, ibyte_sel_3_3, ibyte_sel_2_2, ibyte_sel_1_1, ibyte_sel_0_0))) & ibyte_sel_5_5)
    _i2f_eadj_sel_fx1_6_6_30 = reduce_or(cat(ibyte_sel_5_5, ibyte_sel_4_4, ibyte_sel_3_3, ibyte_sel_2_2, ibyte_sel_1_1, ibyte_sel_0_0))
    i2f_eadj_sel_fx1_6_6 <= ((~_i2f_eadj_sel_fx1_6_6_30) & ibyte_sel_6_6)
    i2f_eadj_sel_fx1_7_7 <= (~reduce_or(ibyte_sel))
    i2f_eadj_sel_fx1 <= cat(
      i2f_eadj_sel_fx1_7_7, i2f_eadj_sel_fx1_6_6, i2f_eadj_sel_fx1_5_5, i2f_eadj_sel_fx1_4_4,
      i2f_eadj_sel_fx1_3_3, i2f_eadj_sel_fx1_2_2, i2f_eadj_sel_fx1_1_1, i2f_eadj_sel_fx1_0_0
    )
    nbyte_sel_1_1 <= reduce_or(dina[52..45])
    nbyte_sel_2_2 <= reduce_or(dina[44..37])
    nbyte_sel_3_3 <= reduce_or(dina[36..29])
    nbyte_sel_4_4 <= reduce_or(dina[28..21])
    nbyte_sel_5_5 <= reduce_or(dina[20..13])
    nbyte_sel_6_6 <= reduce_or(dina[12..5])
    nbyte_sel <= cat(
      nbyte_sel_6_6, nbyte_sel_5_5, nbyte_sel_4_4, nbyte_sel_3_3, nbyte_sel_2_2, nbyte_sel_1_1,
      shift_00
    )
    ab0_cnth_0_0 <= (((~dina[52]) & dina[51]) | (((~dina[52]) & (~dina[50])) & dina[49]))
    ab0_cnth_1_1 <= ((((~dina[52]) & (~dina[51])) & dina[50]) | (((~dina[52]) & (~dina[51])) & dina[49]))
    ab0_cnth <= cat(ab0_cnth_1_1, ab0_cnth_0_0)
    ab0_cntl_0_0 <= (((~dina[48]) & dina[47]) | ((~dina[48]) & (~dina[46])))
    ab0_cntl_1_1 <= ((((~dina[48]) & (~dina[47])) & dina[46]) | ((~dina[48]) & (~dina[47])))
    ab0_cntl <= cat(ab0_cntl_1_1, ab0_cntl_0_0)
    eadj_nbyte0_0_0 <= ((ab0_zeroh_l & ab0_cnth_0_0) | ((~ab0_zeroh_l) & ab0_cntl_0_0))
    eadj_nbyte0_1_1 <= ((ab0_zeroh_l & ab0_cnth_1_1) | ((~ab0_zeroh_l) & ab0_cntl_1_1))
    eadj_nbyte0_2_2 <= (~ab0_zeroh_l)
    eadj_nbyte0 <= cat(eadj_nbyte0_2_2, eadj_nbyte0_1_1, eadj_nbyte0_0_0)
    ab1_cnth_0_0 <= (((~dina[44]) & dina[43]) | (((~dina[44]) & (~dina[42])) & dina[41]))
    ab1_cnth_1_1 <= ((((~dina[44]) & (~dina[43])) & dina[42]) | (((~dina[44]) & (~dina[43])) & dina[41]))
    ab1_cnth <= cat(ab1_cnth_1_1, ab1_cnth_0_0)
    ab1_cntl_0_0 <= (((~dina[40]) & dina[39]) | ((~dina[40]) & (~dina[38])))
    ab1_cntl_1_1 <= ((((~dina[40]) & (~dina[39])) & dina[38]) | ((~dina[40]) & (~dina[39])))
    ab1_cntl <= cat(ab1_cntl_1_1, ab1_cntl_0_0)
    eadj_nbyte1_0_0 <= ((ab1_zeroh_l & ab1_cnth_0_0) | ((~ab1_zeroh_l) & ab1_cntl_0_0))
    eadj_nbyte1_1_1 <= ((ab1_zeroh_l & ab1_cnth_1_1) | ((~ab1_zeroh_l) & ab1_cntl_1_1))
    eadj_nbyte1_2_2 <= (~ab1_zeroh_l)
    eadj_nbyte1 <= cat(eadj_nbyte1_2_2, eadj_nbyte1_1_1, eadj_nbyte1_0_0)
    ab2_cnth_0_0 <= (((~dina[36]) & dina[35]) | (((~dina[36]) & (~dina[34])) & dina[33]))
    ab2_cnth_1_1 <= ((((~dina[36]) & (~dina[35])) & dina[34]) | (((~dina[36]) & (~dina[35])) & dina[33]))
    ab2_cnth <= cat(ab2_cnth_1_1, ab2_cnth_0_0)
    ab2_cntl_0_0 <= (((~dina[32]) & dina[31]) | ((~dina[32]) & (~dina[30])))
    ab2_cntl_1_1 <= ((((~dina[32]) & (~dina[31])) & dina[30]) | ((~dina[32]) & (~dina[31])))
    ab2_cntl <= cat(ab2_cntl_1_1, ab2_cntl_0_0)
    eadj_nbyte2_0_0 <= ((ab2_zeroh_l & ab2_cnth_0_0) | ((~ab2_zeroh_l) & ab2_cntl_0_0))
    eadj_nbyte2_1_1 <= ((ab2_zeroh_l & ab2_cnth_1_1) | ((~ab2_zeroh_l) & ab2_cntl_1_1))
    eadj_nbyte2_2_2 <= (~ab2_zeroh_l)
    eadj_nbyte2 <= cat(eadj_nbyte2_2_2, eadj_nbyte2_1_1, eadj_nbyte2_0_0)
    ab3_cnth_0_0 <= (((~dina[28]) & dina[27]) | (((~dina[28]) & (~dina[26])) & dina[25]))
    ab3_cnth_1_1 <= ((((~dina[28]) & (~dina[27])) & dina[26]) | (((~dina[28]) & (~dina[27])) & dina[25]))
    ab3_cnth <= cat(ab3_cnth_1_1, ab3_cnth_0_0)
    ab3_cntl_0_0 <= (((~dina[24]) & dina[23]) | ((~dina[24]) & (~dina[22])))
    ab3_cntl_1_1 <= ((((~dina[24]) & (~dina[23])) & dina[22]) | ((~dina[24]) & (~dina[23])))
    ab3_cntl <= cat(ab3_cntl_1_1, ab3_cntl_0_0)
    eadj_nbyte3_0_0 <= ((ab3_zeroh_l & ab3_cnth_0_0) | ((~ab3_zeroh_l) & ab3_cntl_0_0))
    eadj_nbyte3_1_1 <= ((ab3_zeroh_l & ab3_cnth_1_1) | ((~ab3_zeroh_l) & ab3_cntl_1_1))
    eadj_nbyte3_2_2 <= (~ab3_zeroh_l)
    eadj_nbyte3 <= cat(eadj_nbyte3_2_2, eadj_nbyte3_1_1, eadj_nbyte3_0_0)
    ab4_cnth_0_0 <= (((~dina[20]) & dina[19]) | (((~dina[20]) & (~dina[18])) & dina[17]))
    ab4_cnth_1_1 <= ((((~dina[20]) & (~dina[19])) & dina[18]) | (((~dina[20]) & (~dina[19])) & dina[17]))
    ab4_cnth <= cat(ab4_cnth_1_1, ab4_cnth_0_0)
    ab4_cntl_0_0 <= (((~dina[16]) & dina[15]) | ((~dina[16]) & (~dina[14])))
    ab4_cntl_1_1 <= ((((~dina[16]) & (~dina[15])) & dina[14]) | ((~dina[16]) & (~dina[15])))
    ab4_cntl <= cat(ab4_cntl_1_1, ab4_cntl_0_0)
    eadj_nbyte4_0_0 <= ((ab4_zeroh_l & ab4_cnth_0_0) | ((~ab4_zeroh_l) & ab4_cntl_0_0))
    eadj_nbyte4_1_1 <= ((ab4_zeroh_l & ab4_cnth_1_1) | ((~ab4_zeroh_l) & ab4_cntl_1_1))
    eadj_nbyte4_2_2 <= (~ab4_zeroh_l)
    eadj_nbyte4 <= cat(eadj_nbyte4_2_2, eadj_nbyte4_1_1, eadj_nbyte4_0_0)
    ab5_cnth_0_0 <= (((~dina[12]) & dina[11]) | (((~dina[12]) & (~dina[10])) & dina[9]))
    ab5_cnth_1_1 <= ((((~dina[12]) & (~dina[11])) & dina[10]) | (((~dina[12]) & (~dina[11])) & dina[9]))
    ab5_cnth <= cat(ab5_cnth_1_1, ab5_cnth_0_0)
    ab5_cntl_0_0 <= (((~dina[8]) & dina[7]) | ((~dina[8]) & (~dina[6])))
    ab5_cntl_1_1 <= ((((~dina[8]) & (~dina[7])) & dina[6]) | ((~dina[8]) & (~dina[7])))
    ab5_cntl <= cat(ab5_cntl_1_1, ab5_cntl_0_0)
    eadj_nbyte5_0_0 <= ((ab5_zeroh_l & ab5_cnth_0_0) | ((~ab5_zeroh_l) & ab5_cntl_0_0))
    eadj_nbyte5_1_1 <= ((ab5_zeroh_l & ab5_cnth_1_1) | ((~ab5_zeroh_l) & ab5_cntl_1_1))
    eadj_nbyte5_2_2 <= (~ab5_zeroh_l)
    eadj_nbyte5 <= cat(eadj_nbyte5_2_2, eadj_nbyte5_1_1, eadj_nbyte5_0_0)
    ab6_cnth_0_0 <= (((~dina[4]) & dina[3]) | (((~dina[4]) & (~dina[2])) & dina[1]))
    ab6_cnth_1_1 <= ((((~dina[4]) & (~dina[3])) & dina[2]) | (((~dina[4]) & (~dina[3])) & dina[1]))
    ab6_cnth <= cat(ab6_cnth_1_1, ab6_cnth_0_0)
    eadj_nbyte6_0_0 <= ((ab6_zeroh_l & ab6_cnth_0_0) | ((~ab6_zeroh_l) & ab6_cntl))
    eadj_nbyte6_1_1 <= (ab6_zeroh_l & ab6_cnth_1_1)
    eadj_nbyte6_2_2 <= (~ab6_zeroh_l)
    eadj_nbyte6 <= cat(eadj_nbyte6_2_2, eadj_nbyte6_1_1, eadj_nbyte6_0_0)
  end
end
