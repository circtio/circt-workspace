# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_sec_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_sec_ctl.v:35 (fixed configuration)
class LsuSecCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_sec_ctl"
  end

  input :sed_c1_lo, width: 2
  input :sed_c1_hi, width: 2
  input :sed_c2_lo, width: 2
  input :sed_c2_hi, width: 2
  input :sed_c4_lo, width: 2
  input :sed_c4_hi, width: 2
  input :sed_c8_lo, width: 2
  input :sed_c8_hi, width: 2
  input :sed_c16_lo, width: 2
  input :sed_c16_hi, width: 2
  input :sed_cf_lo, width: 3
  input :sed_cf_hi, width: 3
  input :sed_c32_hi
  input :sed_c32_lo
  input :sbc_twocycle_inst_w
  input :stb_cparity_calc
  input :sbc_st_sz_m, width: 2
  input :sbc_std_le_m
  input :sbc_st_le_if_ie_m
  input :sbc_st_le_not_ie_m
  input :sbc_spd_clken
  input :mbi_run
  input :mbi_wdata_b3
  output :cecc_err
  output :uecc_err
  output :corr_bit, width: 64
  output :stb_cparity
  output :sec_st_sz_dw_std_le_b
  output :sec_st_sz_dw_le_not_ie_b
  output :sec_st_sz_dw_be_not_ie_b
  output :sec_st_sz_word_le_not_ie_b
  output :sec_st_sz_word_be_not_ie_b
  output :sec_st_sz_hw_le_not_ie_b
  output :sec_st_sz_hw_be_not_ie_b
  output :sec_st_sz_dw_le_if_ie_b
  output :sec_st_sz_dw_be_if_ie_b
  output :sec_st_sz_word_le_if_ie_b
  output :sec_st_sz_word_be_if_ie_b
  output :sec_st_sz_hw_le_if_ie_b
  output :sec_st_sz_hw_be_if_ie_b
  output :sec_st_sz_byte_b
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :err_bith, width: 32
  wire :err_bitl, width: 32
  wire :l1clk_pm1
  wire :parityl
  wire :c32l
  wire :c16l
  wire :c8l
  wire :c4l
  wire :c2l
  wire :c1l
  wire :cecc_errl
  wire :uecc_errl
  wire :parityh
  wire :c32h
  wire :c16h
  wire :c8h
  wire :c4h
  wire :c2h
  wire :c1h
  wire :cecc_errh
  wire :uecc_errh
  wire :stb_cparity_w
  wire :dff_cparity_scanin
  wire :dff_cparity_scanout
  wire :st_sz_dw_m
  wire :st_sz_word_m
  wire :st_sz_hw_m
  wire :st_sz_byte_m
  wire :st_sz_dw_std_le_m
  wire :st_sz_dw_le_not_ie_m
  wire :st_sz_dw_be_not_ie_m
  wire :st_sz_word_le_not_ie_m
  wire :st_sz_word_be_not_ie_m
  wire :st_sz_hw_le_not_ie_m
  wire :st_sz_hw_be_not_ie_m
  wire :st_sz_dw_le_if_ie_m
  wire :st_sz_dw_be_if_ie_m
  wire :st_sz_word_le_if_ie_m
  wire :st_sz_word_be_if_ie_m
  wire :st_sz_hw_le_if_ie_m
  wire :st_sz_hw_be_if_ie_m
  wire :dff_st_sz_scanin
  wire :dff_st_sz_scanout
  wire :spares_scanin
  wire :spares_scanout
  wire :dff_st_sz_din, width: 14
  wire :dff_st_sz_dout, width: 14
  wire :err_bitl_0_0
  wire :err_bitl_1_1
  wire :err_bitl_2_2
  wire :err_bitl_3_3
  wire :err_bitl_4_4
  wire :err_bitl_5_5
  wire :err_bitl_6_6
  wire :err_bitl_7_7
  wire :err_bitl_8_8
  wire :err_bitl_9_9
  wire :err_bitl_10_10
  wire :err_bitl_11_11
  wire :err_bitl_12_12
  wire :err_bitl_13_13
  wire :err_bitl_14_14
  wire :err_bitl_15_15
  wire :err_bitl_16_16
  wire :err_bitl_17_17
  wire :err_bitl_18_18
  wire :err_bitl_19_19
  wire :err_bitl_20_20
  wire :err_bitl_21_21
  wire :err_bitl_22_22
  wire :err_bitl_23_23
  wire :err_bitl_24_24
  wire :err_bitl_25_25
  wire :err_bitl_26_26
  wire :err_bitl_27_27
  wire :err_bitl_28_28
  wire :err_bitl_29_29
  wire :err_bitl_30_30
  wire :err_bitl_31_31
  wire :err_bith_0_0
  wire :err_bith_1_1
  wire :err_bith_2_2
  wire :err_bith_3_3
  wire :err_bith_4_4
  wire :err_bith_5_5
  wire :err_bith_6_6
  wire :err_bith_7_7
  wire :err_bith_8_8
  wire :err_bith_9_9
  wire :err_bith_10_10
  wire :err_bith_11_11
  wire :err_bith_12_12
  wire :err_bith_13_13
  wire :err_bith_14_14
  wire :err_bith_15_15
  wire :err_bith_16_16
  wire :err_bith_17_17
  wire :err_bith_18_18
  wire :err_bith_19_19
  wire :err_bith_20_20
  wire :err_bith_21_21
  wire :err_bith_22_22
  wire :err_bith_23_23
  wire :err_bith_24_24
  wire :err_bith_25_25
  wire :err_bith_26_26
  wire :err_bith_27_27
  wire :err_bith_28_28
  wire :err_bith_29_29
  wire :err_bith_30_30
  wire :err_bith_31_31

  instance :clkgen, LsuSecCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :sbc_spd_clken => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk_pm1

  instance :dff_cparity, LsuSecCtlMsffCtlMacroWidth1
  port :stb_cparity_calc => [:dff_cparity, :din]
  port :l1clk_pm1 => [:dff_cparity, :l1clk]
  port :dff_cparity_scanin => [:dff_cparity, :scan_in]
  port :siclk => [:dff_cparity, :siclk]
  port :soclk => [:dff_cparity, :soclk]
  port [:dff_cparity, :dout] => :stb_cparity_w
  port [:dff_cparity, :scan_out] => :dff_cparity_scanout

  instance :dff_st_sz, LsuSecCtlMsffCtlMacroWidth14
  port :dff_st_sz_din => [:dff_st_sz, :din]
  port :l1clk_pm1 => [:dff_st_sz, :l1clk]
  port :dff_st_sz_scanin => [:dff_st_sz, :scan_in]
  port :siclk => [:dff_st_sz, :siclk]
  port :soclk => [:dff_st_sz, :soclk]
  port [:dff_st_sz, :dout] => :dff_st_sz_dout
  port [:dff_st_sz, :scan_out] => :dff_st_sz_scanout

  instance :spares, LsuSecCtlSpareCtlMacroNum1
  port :l1clk_pm1 => [:spares, :l1clk]
  port :spares_scanin => [:spares, :scan_in]
  port :siclk => [:spares, :siclk]
  port :soclk => [:spares, :soclk]
  port [:spares, :scan_out] => :spares_scanout

  behavior do
    se <= tcu_scan_en
    pce_ov <= tcu_pce_ov
    stop <= lit(0, width: 1)
    siclk <= spc_aclk
    soclk <= spc_bclk
    corr_bit <= cat(err_bith, err_bitl)
    parityl <= ((sed_cf_lo[2] ^ sed_cf_lo[1]) ^ sed_cf_lo[0])
    c32l <= sed_c32_lo
    c16l <= (sed_c16_lo[1] ^ sed_c16_lo[0])
    c8l <= (sed_c8_lo[1] ^ sed_c8_lo[0])
    c4l <= (sed_c4_lo[1] ^ sed_c4_lo[0])
    c2l <= (sed_c2_lo[1] ^ sed_c2_lo[0])
    c1l <= (sed_c1_lo[1] ^ sed_c1_lo[0])
    cecc_errl <= (reduce_or(cat(c1l, c2l, c4l, c8l, c16l, c32l)) & parityl)
    uecc_errl <= (reduce_or(cat(c1l, c2l, c4l, c8l, c16l, c32l)) & (~parityl))
    parityh <= ((sed_cf_hi[2] ^ sed_cf_hi[1]) ^ sed_cf_hi[0])
    c32h <= sed_c32_hi
    c16h <= (sed_c16_hi[1] ^ sed_c16_hi[0])
    c8h <= (sed_c8_hi[1] ^ sed_c8_hi[0])
    c4h <= (sed_c4_hi[1] ^ sed_c4_hi[0])
    c2h <= (sed_c2_hi[1] ^ sed_c2_hi[0])
    c1h <= (sed_c1_hi[1] ^ sed_c1_hi[0])
    cecc_errh <= (reduce_or(cat(c1h, c2h, c4h, c8h, c16h, c32h)) & parityh)
    uecc_errh <= (reduce_or(cat(c1h, c2h, c4h, c8h, c16h, c32h)) & (~parityh))
    cecc_err <= (cecc_errl | cecc_errh)
    uecc_err <= (uecc_errl | uecc_errh)
    stb_cparity <= mux(mbi_run, mbi_wdata_b3, mux(sbc_twocycle_inst_w, stb_cparity_w, stb_cparity_calc))
    st_sz_dw_m <= (sbc_st_sz_m[1] & sbc_st_sz_m[0])
    st_sz_word_m <= (sbc_st_sz_m[1] & (~sbc_st_sz_m[0]))
    st_sz_hw_m <= ((~sbc_st_sz_m[1]) & sbc_st_sz_m[0])
    st_sz_byte_m <= ((~sbc_st_sz_m[1]) & (~sbc_st_sz_m[0]))
    st_sz_dw_std_le_m <= (st_sz_dw_m & sbc_std_le_m)
    st_sz_dw_le_not_ie_m <= ((st_sz_dw_m & (~sbc_std_le_m)) & sbc_st_le_not_ie_m)
    st_sz_dw_be_not_ie_m <= ((st_sz_dw_m & (~sbc_std_le_m)) & (~sbc_st_le_not_ie_m))
    st_sz_word_le_not_ie_m <= (st_sz_word_m & sbc_st_le_not_ie_m)
    st_sz_word_be_not_ie_m <= (st_sz_word_m & (~sbc_st_le_not_ie_m))
    st_sz_hw_le_not_ie_m <= (st_sz_hw_m & sbc_st_le_not_ie_m)
    st_sz_hw_be_not_ie_m <= (st_sz_hw_m & (~sbc_st_le_not_ie_m))
    st_sz_dw_le_if_ie_m <= ((st_sz_dw_m & (~sbc_std_le_m)) & sbc_st_le_if_ie_m)
    st_sz_dw_be_if_ie_m <= ((st_sz_dw_m & (~sbc_std_le_m)) & (~sbc_st_le_if_ie_m))
    st_sz_word_le_if_ie_m <= (st_sz_word_m & sbc_st_le_if_ie_m)
    st_sz_word_be_if_ie_m <= (st_sz_word_m & (~sbc_st_le_if_ie_m))
    st_sz_hw_le_if_ie_m <= (st_sz_hw_m & sbc_st_le_if_ie_m)
    st_sz_hw_be_if_ie_m <= (st_sz_hw_m & (~sbc_st_le_if_ie_m))
    dff_cparity_scanin <= scan_in
    dff_st_sz_scanin <= dff_cparity_scanout
    spares_scanin <= dff_st_sz_scanout
    scan_out <= spares_scanout
    dff_st_sz_din <= cat(
      st_sz_dw_std_le_m, st_sz_dw_le_not_ie_m, st_sz_dw_be_not_ie_m, st_sz_word_le_not_ie_m,
      st_sz_word_be_not_ie_m, st_sz_hw_le_not_ie_m, st_sz_hw_be_not_ie_m, st_sz_dw_le_if_ie_m,
      st_sz_dw_be_if_ie_m, st_sz_word_le_if_ie_m, st_sz_word_be_if_ie_m, st_sz_hw_le_if_ie_m,
      st_sz_hw_be_if_ie_m, st_sz_byte_m
    )
    sec_st_sz_byte_b <= dff_st_sz_dout[0]
    sec_st_sz_hw_be_if_ie_b <= dff_st_sz_dout[1]
    sec_st_sz_hw_le_if_ie_b <= dff_st_sz_dout[2]
    sec_st_sz_word_be_if_ie_b <= dff_st_sz_dout[3]
    sec_st_sz_word_le_if_ie_b <= dff_st_sz_dout[4]
    sec_st_sz_dw_be_if_ie_b <= dff_st_sz_dout[5]
    sec_st_sz_dw_le_if_ie_b <= dff_st_sz_dout[6]
    sec_st_sz_hw_be_not_ie_b <= dff_st_sz_dout[7]
    sec_st_sz_hw_le_not_ie_b <= dff_st_sz_dout[8]
    sec_st_sz_word_be_not_ie_b <= dff_st_sz_dout[9]
    sec_st_sz_word_le_not_ie_b <= dff_st_sz_dout[10]
    sec_st_sz_dw_be_not_ie_b <= dff_st_sz_dout[11]
    sec_st_sz_dw_le_not_ie_b <= dff_st_sz_dout[12]
    sec_st_sz_dw_std_le_b <= dff_st_sz_dout[13]
    err_bitl_0_0 <= ((((((~c32l) & (~c16l)) & (~c8l)) & (~c4l)) & c2l) & c1l)
    err_bitl_1_1 <= ((((((~c32l) & (~c16l)) & (~c8l)) & c4l) & (~c2l)) & c1l)
    err_bitl_2_2 <= ((((((~c32l) & (~c16l)) & (~c8l)) & c4l) & c2l) & (~c1l))
    err_bitl_3_3 <= ((((((~c32l) & (~c16l)) & (~c8l)) & c4l) & c2l) & c1l)
    err_bitl_4_4 <= ((((((~c32l) & (~c16l)) & c8l) & (~c4l)) & (~c2l)) & c1l)
    err_bitl_5_5 <= ((((((~c32l) & (~c16l)) & c8l) & (~c4l)) & c2l) & (~c1l))
    err_bitl_6_6 <= ((((((~c32l) & (~c16l)) & c8l) & (~c4l)) & c2l) & c1l)
    err_bitl_7_7 <= ((((((~c32l) & (~c16l)) & c8l) & c4l) & (~c2l)) & (~c1l))
    err_bitl_8_8 <= ((((((~c32l) & (~c16l)) & c8l) & c4l) & (~c2l)) & c1l)
    err_bitl_9_9 <= ((((((~c32l) & (~c16l)) & c8l) & c4l) & c2l) & (~c1l))
    err_bitl_10_10 <= ((((((~c32l) & (~c16l)) & c8l) & c4l) & c2l) & c1l)
    err_bitl_11_11 <= ((((((~c32l) & c16l) & (~c8l)) & (~c4l)) & (~c2l)) & c1l)
    err_bitl_12_12 <= ((((((~c32l) & c16l) & (~c8l)) & (~c4l)) & c2l) & (~c1l))
    err_bitl_13_13 <= ((((((~c32l) & c16l) & (~c8l)) & (~c4l)) & c2l) & c1l)
    err_bitl_14_14 <= ((((((~c32l) & c16l) & (~c8l)) & c4l) & (~c2l)) & (~c1l))
    err_bitl_15_15 <= ((((((~c32l) & c16l) & (~c8l)) & c4l) & (~c2l)) & c1l)
    err_bitl_16_16 <= ((((((~c32l) & c16l) & (~c8l)) & c4l) & c2l) & (~c1l))
    err_bitl_17_17 <= ((((((~c32l) & c16l) & (~c8l)) & c4l) & c2l) & c1l)
    err_bitl_18_18 <= ((((((~c32l) & c16l) & c8l) & (~c4l)) & (~c2l)) & (~c1l))
    err_bitl_19_19 <= ((((((~c32l) & c16l) & c8l) & (~c4l)) & (~c2l)) & c1l)
    err_bitl_20_20 <= ((((((~c32l) & c16l) & c8l) & (~c4l)) & c2l) & (~c1l))
    err_bitl_21_21 <= ((((((~c32l) & c16l) & c8l) & (~c4l)) & c2l) & c1l)
    err_bitl_22_22 <= ((((((~c32l) & c16l) & c8l) & c4l) & (~c2l)) & (~c1l))
    err_bitl_23_23 <= ((((((~c32l) & c16l) & c8l) & c4l) & (~c2l)) & c1l)
    err_bitl_24_24 <= ((((((~c32l) & c16l) & c8l) & c4l) & c2l) & (~c1l))
    err_bitl_25_25 <= ((((((~c32l) & c16l) & c8l) & c4l) & c2l) & c1l)
    err_bitl_26_26 <= (((((c32l & (~c16l)) & (~c8l)) & (~c4l)) & (~c2l)) & c1l)
    err_bitl_27_27 <= (((((c32l & (~c16l)) & (~c8l)) & (~c4l)) & c2l) & (~c1l))
    err_bitl_28_28 <= (((((c32l & (~c16l)) & (~c8l)) & (~c4l)) & c2l) & c1l)
    err_bitl_29_29 <= (((((c32l & (~c16l)) & (~c8l)) & c4l) & (~c2l)) & (~c1l))
    err_bitl_30_30 <= (((((c32l & (~c16l)) & (~c8l)) & c4l) & (~c2l)) & c1l)
    err_bitl_31_31 <= (((((c32l & (~c16l)) & (~c8l)) & c4l) & c2l) & (~c1l))
    err_bitl <= cat(
      err_bitl_31_31, err_bitl_30_30, err_bitl_29_29, err_bitl_28_28, err_bitl_27_27, err_bitl_26_26,
      err_bitl_25_25, err_bitl_24_24, err_bitl_23_23, err_bitl_22_22, err_bitl_21_21, err_bitl_20_20,
      err_bitl_19_19, err_bitl_18_18, err_bitl_17_17, err_bitl_16_16, err_bitl_15_15, err_bitl_14_14,
      err_bitl_13_13, err_bitl_12_12, err_bitl_11_11, err_bitl_10_10, err_bitl_9_9, err_bitl_8_8,
      err_bitl_7_7, err_bitl_6_6, err_bitl_5_5, err_bitl_4_4, err_bitl_3_3, err_bitl_2_2,
      err_bitl_1_1, err_bitl_0_0
    )
    err_bith_0_0 <= ((((((~c32h) & (~c16h)) & (~c8h)) & (~c4h)) & c2h) & c1h)
    err_bith_1_1 <= ((((((~c32h) & (~c16h)) & (~c8h)) & c4h) & (~c2h)) & c1h)
    err_bith_2_2 <= ((((((~c32h) & (~c16h)) & (~c8h)) & c4h) & c2h) & (~c1h))
    err_bith_3_3 <= ((((((~c32h) & (~c16h)) & (~c8h)) & c4h) & c2h) & c1h)
    err_bith_4_4 <= ((((((~c32h) & (~c16h)) & c8h) & (~c4h)) & (~c2h)) & c1h)
    err_bith_5_5 <= ((((((~c32h) & (~c16h)) & c8h) & (~c4h)) & c2h) & (~c1h))
    err_bith_6_6 <= ((((((~c32h) & (~c16h)) & c8h) & (~c4h)) & c2h) & c1h)
    err_bith_7_7 <= ((((((~c32h) & (~c16h)) & c8h) & c4h) & (~c2h)) & (~c1h))
    err_bith_8_8 <= ((((((~c32h) & (~c16h)) & c8h) & c4h) & (~c2h)) & c1h)
    err_bith_9_9 <= ((((((~c32h) & (~c16h)) & c8h) & c4h) & c2h) & (~c1h))
    err_bith_10_10 <= ((((((~c32h) & (~c16h)) & c8h) & c4h) & c2h) & c1h)
    err_bith_11_11 <= ((((((~c32h) & c16h) & (~c8h)) & (~c4h)) & (~c2h)) & c1h)
    err_bith_12_12 <= ((((((~c32h) & c16h) & (~c8h)) & (~c4h)) & c2h) & (~c1h))
    err_bith_13_13 <= ((((((~c32h) & c16h) & (~c8h)) & (~c4h)) & c2h) & c1h)
    err_bith_14_14 <= ((((((~c32h) & c16h) & (~c8h)) & c4h) & (~c2h)) & (~c1h))
    err_bith_15_15 <= ((((((~c32h) & c16h) & (~c8h)) & c4h) & (~c2h)) & c1h)
    err_bith_16_16 <= ((((((~c32h) & c16h) & (~c8h)) & c4h) & c2h) & (~c1h))
    err_bith_17_17 <= ((((((~c32h) & c16h) & (~c8h)) & c4h) & c2h) & c1h)
    err_bith_18_18 <= ((((((~c32h) & c16h) & c8h) & (~c4h)) & (~c2h)) & (~c1h))
    err_bith_19_19 <= ((((((~c32h) & c16h) & c8h) & (~c4h)) & (~c2h)) & c1h)
    err_bith_20_20 <= ((((((~c32h) & c16h) & c8h) & (~c4h)) & c2h) & (~c1h))
    err_bith_21_21 <= ((((((~c32h) & c16h) & c8h) & (~c4h)) & c2h) & c1h)
    err_bith_22_22 <= ((((((~c32h) & c16h) & c8h) & c4h) & (~c2h)) & (~c1h))
    err_bith_23_23 <= ((((((~c32h) & c16h) & c8h) & c4h) & (~c2h)) & c1h)
    err_bith_24_24 <= ((((((~c32h) & c16h) & c8h) & c4h) & c2h) & (~c1h))
    err_bith_25_25 <= ((((((~c32h) & c16h) & c8h) & c4h) & c2h) & c1h)
    err_bith_26_26 <= (((((c32h & (~c16h)) & (~c8h)) & (~c4h)) & (~c2h)) & c1h)
    err_bith_27_27 <= (((((c32h & (~c16h)) & (~c8h)) & (~c4h)) & c2h) & (~c1h))
    err_bith_28_28 <= (((((c32h & (~c16h)) & (~c8h)) & (~c4h)) & c2h) & c1h)
    err_bith_29_29 <= (((((c32h & (~c16h)) & (~c8h)) & c4h) & (~c2h)) & (~c1h))
    err_bith_30_30 <= (((((c32h & (~c16h)) & (~c8h)) & c4h) & (~c2h)) & c1h)
    err_bith_31_31 <= (((((c32h & (~c16h)) & (~c8h)) & c4h) & c2h) & (~c1h))
    err_bith <= cat(
      err_bith_31_31, err_bith_30_30, err_bith_29_29, err_bith_28_28, err_bith_27_27, err_bith_26_26,
      err_bith_25_25, err_bith_24_24, err_bith_23_23, err_bith_22_22, err_bith_21_21, err_bith_20_20,
      err_bith_19_19, err_bith_18_18, err_bith_17_17, err_bith_16_16, err_bith_15_15, err_bith_14_14,
      err_bith_13_13, err_bith_12_12, err_bith_11_11, err_bith_10_10, err_bith_9_9, err_bith_8_8,
      err_bith_7_7, err_bith_6_6, err_bith_5_5, err_bith_4_4, err_bith_3_3, err_bith_2_2,
      err_bith_1_1, err_bith_0_0
    )
  end
end
