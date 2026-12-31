# frozen_string_literal: true
# Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled.

# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T2 Processor File: lsu_dac_ctl.v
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

# design/sys/iop/spc/lsu/rtl/lsu_dac_ctl.v:35 (fixed configuration)
class LsuDacCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_dac_ctl"
  end

  input :dcc_ld_inst_vld_m
  input :dcc_l2fill_vld_m
  input :dcc_lendian_pre_m
  input :dcc_bendian_byp_m
  input :dcc_baddr_m, width: 3
  input :dcc_ld_sz_m, width: 2
  input :dcc_signed_m
  input :lmc_asi_bypass_m
  input :lmc_byp_vld_m
  input :tlb_cache_way_hit_b, width: 4
  input :lmd_misc_msb_m, width: 8
  input :dca_msb_w0_b, width: 8
  input :dca_msb_w1_b, width: 8
  input :dca_msb_w2_b, width: 8
  input :dca_msb_w3_b, width: 8
  output :dac_swap7_byte0_l
  output :dac_swap7_byte3_l
  output :dac_swap7_byte4_l
  output :dac_swap7_byte7_l
  output :dac_swap6_byte1_l
  output :dac_swap6_byte2_l
  output :dac_swap6_byte5_l
  output :dac_swap6_byte6_l
  output :dac_swap5_byte1_l
  output :dac_swap5_byte2_l
  output :dac_swap5_byte5_l
  output :dac_swap5_byte6_l
  output :dac_swap4_byte0_l
  output :dac_swap4_byte3_l
  output :dac_swap4_byte4_l
  output :dac_swap4_byte7_l
  output :dac_swap3_byte0_r
  output :dac_swap3_byte3_r
  output :dac_swap3_byte4_r
  output :dac_swap3_byte7_r
  output :dac_swap2_byte1_r
  output :dac_swap2_byte2_r
  output :dac_swap2_byte5_r
  output :dac_swap2_byte6_r
  output :dac_swap1_byte0_r
  output :dac_swap1_byte1_r
  output :dac_swap1_byte2_r
  output :dac_swap1_byte3_r
  output :dac_swap1_byte4_r
  output :dac_swap1_byte5_r
  output :dac_swap1_byte6_r
  output :dac_swap1_byte7_r
  output :dac_swap0_byte0_r
  output :dac_swap0_byte1_r
  output :dac_swap0_byte2_r
  output :dac_swap0_byte3_r
  output :dac_swap0_byte4_r
  output :dac_swap0_byte5_r
  output :dac_swap0_byte6_r
  output :dac_swap0_byte7_r
  output :dac_byte_one_extend, width: 7
  output :dac_byte_sel_data, width: 7
  input :l2clk
  input :scan_in
  input :tcu_pce_ov
  input :tcu_scan_en
  input :spc_aclk
  input :spc_bclk
  output :scan_out
  input :lbist_run
  input :mbi_run
  input :bist_wdata_1, width: 8
  output :dac_bist_cmp_data, width: 8
  input :lsu_lsu_pmen_
  input :dmo_coresel
  input :dmo_dcmuxctl

  wire :se
  wire :pce_ov
  wire :stop
  wire :siclk
  wire :soclk
  wire :l1clk_en
  wire :mbi_run_local
  wire :l1clk_pm1
  wire :dmo_coresel_qual
  wire :dmo_dcmuxctl_qual
  wire :dff_dac_b_scanin
  wire :dff_dac_b_scanout
  wire :ld_inst_vld_b
  wire :bendian_m
  wire :dff_endian_b_scanin
  wire :dff_endian_b_scanout
  wire :bendian_b
  wire :lendian_b
  wire :offset_m, width: 8
  wire :offset_bist_data_in, width: 8
  wire :dff_baddr_b_scanin
  wire :dff_baddr_b_scanout
  wire :offset_bist_data_out, width: 8
  wire :offset_b4_data_out
  wire :offset_b0_data_out
  wire :offset, width: 8
  wire :ld_sz_m, width: 2
  wire :byte_sz_m
  wire :hw_sz_m
  wire :word_sz_m
  wire :dw_sz_m
  wire :dff_ld_sz_b_scanin
  wire :dff_ld_sz_b_scanout
  wire :byte_sz
  wire :hw_sz
  wire :word_sz
  wire :dw_sz
  wire :dff_sext_b_scanin
  wire :dff_sext_b_scanout
  wire :signed_b
  wire :dff_misc_msb_b_scanin
  wire :dff_misc_msb_b_scanout
  wire :misc_msb_b, width: 8
  wire :sign_bit_w0
  wire :sel_msb0
  wire :sel_msb1
  wire :sel_msb2
  wire :sel_msb3
  wire :sel_msb4
  wire :sel_msb5
  wire :sel_msb6
  wire :sel_msb7
  wire :sign_bit_w1
  wire :sign_bit_w2
  wire :sign_bit_w3
  wire :sign_bit_xx
  wire :sign_bit
  wire :bendian
  wire :lendian
  wire :sign_ext
  wire :swap7_byte0
  wire :swap7_byte3
  wire :swap7_byte4
  wire :swap7_byte7
  wire :swap6_byte1
  wire :swap6_byte2
  wire :swap6_byte5
  wire :swap6_byte6
  wire :swap5_byte1
  wire :swap5_byte2
  wire :swap5_byte5
  wire :swap5_byte6
  wire :swap4_byte0
  wire :swap4_byte3
  wire :swap4_byte4
  wire :swap4_byte7
  wire :swap3_byte0
  wire :swap3_byte3
  wire :swap3_byte4
  wire :swap3_byte7
  wire :swap2_byte1
  wire :swap2_byte2
  wire :swap2_byte5
  wire :swap2_byte6
  wire :swap1_byte0
  wire :swap1_byte1
  wire :swap1_byte2
  wire :swap1_byte3
  wire :swap1_byte4
  wire :swap1_byte5
  wire :swap1_byte6
  wire :swap1_byte7
  wire :swap0_byte0
  wire :swap0_byte1
  wire :swap0_byte2
  wire :swap0_byte3
  wire :swap0_byte4
  wire :swap0_byte5
  wire :swap0_byte6
  wire :swap0_byte7
  wire :spares_scanin
  wire :spares_scanout
  wire :vss
  wire :vdd
  wire :dff_dac_b_din, width: 2
  wire :dff_dac_b_dout, width: 2
  wire :dff_endian_b_din, width: 2
  wire :dff_endian_b_dout, width: 2
  wire :dff_baddr_b_din, width: 10
  wire :dff_baddr_b_dout, width: 10
  wire :dff_ld_sz_b_din, width: 4
  wire :dff_ld_sz_b_dout, width: 4
  wire :dff_sext_b_din
  wire :dff_misc_msb_b_dout, width: 8
  wire :offset_m_0_0
  wire :offset_m_1_1
  wire :offset_m_2_2
  wire :offset_m_3_3
  wire :offset_m_4_4
  wire :offset_m_5_5
  wire :offset_m_6_6
  wire :offset_m_7_7
  wire :dac_byte_one_extend_0_0
  wire :dac_byte_one_extend_1_1
  wire :dac_byte_one_extend_2_2
  wire :dac_byte_one_extend_3_3
  wire :dac_byte_one_extend_4_4
  wire :dac_byte_one_extend_5_5
  wire :dac_byte_one_extend_6_6
  wire :dac_byte_sel_data_0_0
  wire :dac_byte_sel_data_1_1
  wire :dac_byte_sel_data_2_2
  wire :dac_byte_sel_data_3_3
  wire :dac_byte_sel_data_4_4
  wire :dac_byte_sel_data_5_5
  wire :dac_byte_sel_data_6_6

  instance :clkgen, LsuDacCtlL1clkhdrCtlMacro
  port :l2clk => [:clkgen, :l2clk]
  port :l1clk_en => [:clkgen, :l1en]
  port :pce_ov => [:clkgen, :pce_ov]
  port :stop => [:clkgen, :stop]
  port :se => [:clkgen, :se]
  port [:clkgen, :l1clk] => :l1clk_pm1

  instance :dff_dac_b, LsuDacCtlMsffCtlMacroWidth2
  port :dff_dac_b_din => [:dff_dac_b, :din]
  port :l1clk_pm1 => [:dff_dac_b, :l1clk]
  port :dff_dac_b_scanin => [:dff_dac_b, :scan_in]
  port :siclk => [:dff_dac_b, :siclk]
  port :soclk => [:dff_dac_b, :soclk]
  port [:dff_dac_b, :dout] => :dff_dac_b_dout
  port [:dff_dac_b, :scan_out] => :dff_dac_b_scanout

  instance :dff_endian_b, LsuDacCtlMsffCtlMacroWidth2
  port :dff_endian_b_din => [:dff_endian_b, :din]
  port :l1clk_pm1 => [:dff_endian_b, :l1clk]
  port :dff_endian_b_scanin => [:dff_endian_b, :scan_in]
  port :siclk => [:dff_endian_b, :siclk]
  port :soclk => [:dff_endian_b, :soclk]
  port [:dff_endian_b, :dout] => :dff_endian_b_dout
  port [:dff_endian_b, :scan_out] => :dff_endian_b_scanout

  instance :dff_baddr_b, LsuDacCtlMsffCtlMacroWidth10
  port :dff_baddr_b_din => [:dff_baddr_b, :din]
  port :l1clk_pm1 => [:dff_baddr_b, :l1clk]
  port :dff_baddr_b_scanin => [:dff_baddr_b, :scan_in]
  port :siclk => [:dff_baddr_b, :siclk]
  port :soclk => [:dff_baddr_b, :soclk]
  port [:dff_baddr_b, :dout] => :dff_baddr_b_dout
  port [:dff_baddr_b, :scan_out] => :dff_baddr_b_scanout

  instance :dff_ld_sz_b, LsuDacCtlMsffCtlMacroWidth4
  port :dff_ld_sz_b_din => [:dff_ld_sz_b, :din]
  port :l1clk_pm1 => [:dff_ld_sz_b, :l1clk]
  port :dff_ld_sz_b_scanin => [:dff_ld_sz_b, :scan_in]
  port :siclk => [:dff_ld_sz_b, :siclk]
  port :soclk => [:dff_ld_sz_b, :soclk]
  port [:dff_ld_sz_b, :dout] => :dff_ld_sz_b_dout
  port [:dff_ld_sz_b, :scan_out] => :dff_ld_sz_b_scanout

  instance :dff_sext_b, LsuDacCtlMsffCtlMacroWidth1
  port :dff_sext_b_din => [:dff_sext_b, :din]
  port :l1clk_pm1 => [:dff_sext_b, :l1clk]
  port :dff_sext_b_scanin => [:dff_sext_b, :scan_in]
  port :siclk => [:dff_sext_b, :siclk]
  port :soclk => [:dff_sext_b, :soclk]
  port [:dff_sext_b, :dout] => :signed_b
  port [:dff_sext_b, :scan_out] => :dff_sext_b_scanout

  instance :dff_misc_msb_b, LsuDacCtlMsffCtlMacroWidth8
  port :lmd_misc_msb_m => [:dff_misc_msb_b, :din]
  port :l1clk_pm1 => [:dff_misc_msb_b, :l1clk]
  port :dff_misc_msb_b_scanin => [:dff_misc_msb_b, :scan_in]
  port :siclk => [:dff_misc_msb_b, :siclk]
  port :soclk => [:dff_misc_msb_b, :soclk]
  port [:dff_misc_msb_b, :dout] => :dff_misc_msb_b_dout
  port [:dff_misc_msb_b, :scan_out] => :dff_misc_msb_b_scanout

  instance :spares, LsuDacCtlSpareCtlMacroNum1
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
    _l1clk_en_1 = (((((lsu_lsu_pmen_ | dcc_ld_inst_vld_m) | dcc_l2fill_vld_m) | lmc_byp_vld_m) | mbi_run) | mbi_run_local)
    l1clk_en <= ((_l1clk_en_1 | lbist_run) | (~dmo_coresel))
    dmo_coresel_qual <= (((~dmo_coresel) & mbi_run_local) & (~lbist_run))
    dmo_dcmuxctl_qual <= (dmo_dcmuxctl & (~lbist_run))
    bendian_m <= (((dcc_ld_inst_vld_m & (~dcc_lendian_pre_m)) | dcc_bendian_byp_m) | dmo_coresel_qual)
    offset_bist_data_in <= mux(mbi_run_local, bist_wdata_1, offset_m)
    offset <= cat(
      offset_bist_data_out[7..5], offset_b4_data_out, offset_bist_data_out[3..1], offset_b0_data_out
    )
    dac_bist_cmp_data <= offset_bist_data_out
    ld_sz_m <= (dcc_ld_sz_m | lmc_asi_bypass_m.replicate(2))
    byte_sz_m <= (((~ld_sz_m[1]) & (~ld_sz_m[0])) & (~dmo_coresel_qual))
    hw_sz_m <= (((~ld_sz_m[1]) & ld_sz_m[0]) & (~dmo_coresel_qual))
    word_sz_m <= (((ld_sz_m[1] & (~ld_sz_m[0])) & (~dmo_coresel_qual)) | (dmo_coresel_qual & (~dmo_dcmuxctl_qual)))
    dw_sz_m <= (((ld_sz_m[1] & ld_sz_m[0]) & (~dmo_coresel_qual)) | (dmo_coresel_qual & dmo_dcmuxctl_qual))
    _sign_bit_w0_2 = ((((sel_msb0 & dca_msb_w0_b[0]) | (sel_msb1 & dca_msb_w0_b[1])) | (sel_msb2 & dca_msb_w0_b[2])) | (sel_msb3 & dca_msb_w0_b[3]))
    _sign_bit_w0_3 = (((_sign_bit_w0_2 | (sel_msb4 & dca_msb_w0_b[4])) | (sel_msb5 & dca_msb_w0_b[5])) | (sel_msb6 & dca_msb_w0_b[6]))
    sign_bit_w0 <= (_sign_bit_w0_3 | (sel_msb7 & dca_msb_w0_b[7]))
    _sign_bit_w1_4 = ((((sel_msb0 & dca_msb_w1_b[0]) | (sel_msb1 & dca_msb_w1_b[1])) | (sel_msb2 & dca_msb_w1_b[2])) | (sel_msb3 & dca_msb_w1_b[3]))
    _sign_bit_w1_5 = (((_sign_bit_w1_4 | (sel_msb4 & dca_msb_w1_b[4])) | (sel_msb5 & dca_msb_w1_b[5])) | (sel_msb6 & dca_msb_w1_b[6]))
    sign_bit_w1 <= (_sign_bit_w1_5 | (sel_msb7 & dca_msb_w1_b[7]))
    _sign_bit_w2_6 = ((((sel_msb0 & dca_msb_w2_b[0]) | (sel_msb1 & dca_msb_w2_b[1])) | (sel_msb2 & dca_msb_w2_b[2])) | (sel_msb3 & dca_msb_w2_b[3]))
    _sign_bit_w2_7 = (((_sign_bit_w2_6 | (sel_msb4 & dca_msb_w2_b[4])) | (sel_msb5 & dca_msb_w2_b[5])) | (sel_msb6 & dca_msb_w2_b[6]))
    sign_bit_w2 <= (_sign_bit_w2_7 | (sel_msb7 & dca_msb_w2_b[7]))
    _sign_bit_w3_8 = ((((sel_msb0 & dca_msb_w3_b[0]) | (sel_msb1 & dca_msb_w3_b[1])) | (sel_msb2 & dca_msb_w3_b[2])) | (sel_msb3 & dca_msb_w3_b[3]))
    _sign_bit_w3_9 = (((_sign_bit_w3_8 | (sel_msb4 & dca_msb_w3_b[4])) | (sel_msb5 & dca_msb_w3_b[5])) | (sel_msb6 & dca_msb_w3_b[6]))
    sign_bit_w3 <= (_sign_bit_w3_9 | (sel_msb7 & dca_msb_w3_b[7]))
    _sign_bit_xx_10 = ((((sel_msb0 & misc_msb_b[0]) | (sel_msb1 & misc_msb_b[1])) | (sel_msb2 & misc_msb_b[2])) | (sel_msb3 & misc_msb_b[3]))
    _sign_bit_xx_11 = (((_sign_bit_xx_10 | (sel_msb4 & misc_msb_b[4])) | (sel_msb5 & misc_msb_b[5])) | (sel_msb6 & misc_msb_b[6]))
    sign_bit_xx <= (_sign_bit_xx_11 | (sel_msb7 & misc_msb_b[7]))
    _sign_bit_12 = (((ld_inst_vld_b & tlb_cache_way_hit_b[0]) & sign_bit_w0) | ((ld_inst_vld_b & tlb_cache_way_hit_b[1]) & sign_bit_w1))
    _sign_bit_13 = ((_sign_bit_12 | ((ld_inst_vld_b & tlb_cache_way_hit_b[2]) & sign_bit_w2)) | ((ld_inst_vld_b & tlb_cache_way_hit_b[3]) & sign_bit_w3))
    sign_bit <= (_sign_bit_13 | ((~ld_inst_vld_b) & sign_bit_xx))
    bendian <= bendian_b
    lendian <= lendian_b
    sign_ext <= signed_b
    swap7_byte0 <= (((lendian & word_sz) & offset[4]) | (lendian & dw_sz))
    swap7_byte3 <= ((bendian & word_sz) & offset[4])
    swap7_byte4 <= ((lendian & word_sz) & offset[0])
    swap7_byte7 <= (((bendian & word_sz) & offset[0]) | (bendian & dw_sz))
    swap6_byte1 <= (((lendian & word_sz) & offset[4]) | (lendian & dw_sz))
    swap6_byte2 <= ((bendian & word_sz) & offset[4])
    swap6_byte5 <= ((lendian & word_sz) & offset[0])
    swap6_byte6 <= (((bendian & word_sz) & offset[0]) | (bendian & dw_sz))
    swap5_byte1 <= ((bendian & word_sz) & offset[4])
    swap5_byte2 <= (((lendian & word_sz) & offset[4]) | (lendian & dw_sz))
    swap5_byte5 <= (((bendian & word_sz) & offset[0]) | (bendian & dw_sz))
    swap5_byte6 <= ((lendian & word_sz) & offset[0])
    swap4_byte0 <= ((bendian & word_sz) & offset[4])
    swap4_byte3 <= (((lendian & word_sz) & offset[4]) | (lendian & dw_sz))
    swap4_byte4 <= (((bendian & word_sz) & offset[0]) | (bendian & dw_sz))
    swap4_byte7 <= ((lendian & word_sz) & offset[0])
    swap3_byte0 <= ((lendian & word_sz) & offset[4])
    swap3_byte3 <= (((bendian & word_sz) & offset[4]) | (bendian & dw_sz))
    swap3_byte4 <= (((lendian & word_sz) & offset[0]) | (lendian & dw_sz))
    swap3_byte7 <= ((bendian & word_sz) & offset[0])
    swap2_byte1 <= ((lendian & word_sz) & offset[4])
    swap2_byte2 <= (((bendian & word_sz) & offset[4]) | (bendian & dw_sz))
    swap2_byte5 <= (((lendian & word_sz) & offset[0]) | (lendian & dw_sz))
    swap2_byte6 <= ((bendian & word_sz) & offset[0])
    swap1_byte0 <= ((lendian & hw_sz) & offset[6])
    swap1_byte1 <= ((((bendian & hw_sz) & offset[6]) | ((bendian & word_sz) & offset[4])) | (bendian & dw_sz))
    swap1_byte2 <= (((lendian & word_sz) & offset[4]) | ((lendian & hw_sz) & offset[4]))
    swap1_byte3 <= ((bendian & hw_sz) & offset[4])
    swap1_byte4 <= ((lendian & hw_sz) & offset[2])
    swap1_byte5 <= (((bendian & hw_sz) & offset[2]) | ((bendian & word_sz) & offset[0]))
    swap1_byte6 <= ((((lendian & word_sz) & offset[0]) | ((lendian & hw_sz) & offset[0])) | (lendian & dw_sz))
    swap1_byte7 <= ((bendian & hw_sz) & offset[0])
    swap0_byte0 <= (((((bendian & hw_sz) & offset[6]) | ((bendian & word_sz) & offset[4])) | (byte_sz & offset[7])) | (bendian & dw_sz))
    swap0_byte1 <= (((lendian & hw_sz) & offset[6]) | (byte_sz & offset[6]))
    swap0_byte2 <= (((bendian & hw_sz) & offset[4]) | (byte_sz & offset[5]))
    swap0_byte3 <= ((((lendian & word_sz) & offset[4]) | ((lendian & hw_sz) & offset[4])) | (byte_sz & offset[4]))
    swap0_byte4 <= ((((bendian & hw_sz) & offset[2]) | ((bendian & word_sz) & offset[0])) | (byte_sz & offset[3]))
    swap0_byte5 <= (((lendian & hw_sz) & offset[2]) | (byte_sz & offset[2]))
    swap0_byte6 <= (((bendian & hw_sz) & offset[0]) | (byte_sz & offset[1]))
    swap0_byte7 <= (((((lendian & word_sz) & offset[0]) | ((lendian & hw_sz) & offset[0])) | (byte_sz & offset[0])) | (lendian & dw_sz))
    dac_swap7_byte0_l <= swap7_byte0
    dac_swap7_byte3_l <= swap7_byte3
    dac_swap7_byte4_l <= swap7_byte4
    dac_swap7_byte7_l <= swap7_byte7
    dac_swap6_byte1_l <= swap6_byte1
    dac_swap6_byte2_l <= swap6_byte2
    dac_swap6_byte5_l <= swap6_byte5
    dac_swap6_byte6_l <= swap6_byte6
    dac_swap5_byte1_l <= swap5_byte1
    dac_swap5_byte2_l <= swap5_byte2
    dac_swap5_byte5_l <= swap5_byte5
    dac_swap5_byte6_l <= swap5_byte6
    dac_swap4_byte0_l <= swap4_byte0
    dac_swap4_byte3_l <= swap4_byte3
    dac_swap4_byte4_l <= swap4_byte4
    dac_swap4_byte7_l <= swap4_byte7
    dac_swap3_byte0_r <= swap3_byte0
    dac_swap3_byte3_r <= swap3_byte3
    dac_swap3_byte4_r <= swap3_byte4
    dac_swap3_byte7_r <= swap3_byte7
    dac_swap2_byte1_r <= swap2_byte1
    dac_swap2_byte2_r <= swap2_byte2
    dac_swap2_byte5_r <= swap2_byte5
    dac_swap2_byte6_r <= swap2_byte6
    dac_swap1_byte0_r <= swap1_byte0
    dac_swap1_byte1_r <= swap1_byte1
    dac_swap1_byte2_r <= swap1_byte2
    dac_swap1_byte3_r <= swap1_byte3
    dac_swap1_byte4_r <= swap1_byte4
    dac_swap1_byte5_r <= swap1_byte5
    dac_swap1_byte6_r <= swap1_byte6
    dac_swap1_byte7_r <= swap1_byte7
    dac_swap0_byte0_r <= swap0_byte0
    dac_swap0_byte1_r <= swap0_byte1
    dac_swap0_byte2_r <= swap0_byte2
    dac_swap0_byte3_r <= swap0_byte3
    dac_swap0_byte4_r <= swap0_byte4
    dac_swap0_byte5_r <= swap0_byte5
    dac_swap0_byte6_r <= swap0_byte6
    dac_swap0_byte7_r <= swap0_byte7
    sel_msb0 <= ((((lendian & word_sz) & offset[4]) | ((lendian & hw_sz) & offset[6])) | offset[7])
    sel_msb1 <= ((bendian & offset[6]) | (byte_sz & offset[6]))
    sel_msb2 <= (((lendian & hw_sz) & offset[4]) | offset[5])
    sel_msb3 <= ((bendian & offset[4]) | (byte_sz & offset[4]))
    sel_msb4 <= ((((lendian & word_sz) & offset[0]) | ((lendian & hw_sz) & offset[2])) | offset[3])
    sel_msb5 <= ((bendian & offset[2]) | (byte_sz & offset[2]))
    sel_msb6 <= (((lendian & hw_sz) & offset[0]) | offset[1])
    sel_msb7 <= ((bendian & offset[0]) | (byte_sz & offset[0]))
    dff_dac_b_scanin <= scan_in
    dff_endian_b_scanin <= dff_dac_b_scanout
    dff_baddr_b_scanin <= dff_endian_b_scanout
    dff_ld_sz_b_scanin <= dff_baddr_b_scanout
    dff_sext_b_scanin <= dff_ld_sz_b_scanout
    dff_misc_msb_b_scanin <= dff_sext_b_scanout
    spares_scanin <= dff_misc_msb_b_scanout
    scan_out <= spares_scanout
    dff_dac_b_din <= cat(dcc_ld_inst_vld_m, mbi_run)
    mbi_run_local <= dff_dac_b_dout[0]
    ld_inst_vld_b <= dff_dac_b_dout[1]
    dff_endian_b_din <= cat((bendian_m | dmo_coresel_qual), (~(bendian_m | dmo_coresel_qual)))
    lendian_b <= dff_endian_b_dout[0]
    bendian_b <= dff_endian_b_dout[1]
    dff_baddr_b_din <= cat(
      offset_bist_data_in, (offset_m_4_4 | (dmo_coresel_qual & (~dmo_dcmuxctl_qual))),
      (offset_m_0_0 & (~(dmo_coresel_qual & (~dmo_dcmuxctl_qual))))
    )
    offset_b0_data_out <= dff_baddr_b_dout[0]
    offset_b4_data_out <= dff_baddr_b_dout[1]
    offset_bist_data_out <= dff_baddr_b_dout[9..2]
    dff_ld_sz_b_din <= cat(byte_sz_m, hw_sz_m, word_sz_m, dw_sz_m)
    dw_sz <= dff_ld_sz_b_dout[0]
    word_sz <= dff_ld_sz_b_dout[1]
    hw_sz <= dff_ld_sz_b_dout[2]
    byte_sz <= dff_ld_sz_b_dout[3]
    dff_sext_b_din <= (dcc_signed_m & (~mbi_run_local))
    misc_msb_b <= dff_misc_msb_b_dout
    offset_m_0_0 <= (((~dcc_baddr_m[2]) & (~dcc_baddr_m[1])) & (~dcc_baddr_m[0]))
    offset_m_1_1 <= (((~dcc_baddr_m[2]) & (~dcc_baddr_m[1])) & dcc_baddr_m[0])
    offset_m_2_2 <= (((~dcc_baddr_m[2]) & dcc_baddr_m[1]) & (~dcc_baddr_m[0]))
    offset_m_3_3 <= (((~dcc_baddr_m[2]) & dcc_baddr_m[1]) & dcc_baddr_m[0])
    offset_m_4_4 <= ((dcc_baddr_m[2] & (~dcc_baddr_m[1])) & (~dcc_baddr_m[0]))
    offset_m_5_5 <= ((dcc_baddr_m[2] & (~dcc_baddr_m[1])) & dcc_baddr_m[0])
    offset_m_6_6 <= ((dcc_baddr_m[2] & dcc_baddr_m[1]) & (~dcc_baddr_m[0]))
    offset_m_7_7 <= ((dcc_baddr_m[2] & dcc_baddr_m[1]) & dcc_baddr_m[0])
    offset_m <= cat(
      offset_m_7_7, offset_m_6_6, offset_m_5_5, offset_m_4_4, offset_m_3_3, offset_m_2_2,
      offset_m_1_1, offset_m_0_0
    )
    dac_byte_one_extend_0_0 <= ((sign_ext & sign_bit) & byte_sz)
    dac_byte_one_extend_1_1 <= (((sign_ext & sign_bit) & (~word_sz)) & (~dw_sz))
    dac_byte_one_extend_2_2 <= (((sign_ext & sign_bit) & (~word_sz)) & (~dw_sz))
    dac_byte_one_extend_3_3 <= ((sign_ext & sign_bit) & (~dw_sz))
    dac_byte_one_extend_4_4 <= ((sign_ext & sign_bit) & (~dw_sz))
    dac_byte_one_extend_5_5 <= ((sign_ext & sign_bit) & (~dw_sz))
    dac_byte_one_extend_6_6 <= ((sign_ext & sign_bit) & (~dw_sz))
    dac_byte_one_extend <= cat(
      dac_byte_one_extend_6_6, dac_byte_one_extend_5_5, dac_byte_one_extend_4_4,
      dac_byte_one_extend_3_3, dac_byte_one_extend_2_2, dac_byte_one_extend_1_1,
      dac_byte_one_extend_0_0
    )
    dac_byte_sel_data_0_0 <= (~byte_sz)
    dac_byte_sel_data_1_1 <= ((~byte_sz) & (~hw_sz))
    dac_byte_sel_data_2_2 <= ((~byte_sz) & (~hw_sz))
    dac_byte_sel_data_3_3 <= (dw_sz | dmo_coresel_qual)
    dac_byte_sel_data_4_4 <= (dw_sz | dmo_coresel_qual)
    dac_byte_sel_data_5_5 <= (dw_sz | dmo_coresel_qual)
    dac_byte_sel_data_6_6 <= (dw_sz | dmo_coresel_qual)
    dac_byte_sel_data <= cat(
      dac_byte_sel_data_6_6, dac_byte_sel_data_5_5, dac_byte_sel_data_4_4, dac_byte_sel_data_3_3,
      dac_byte_sel_data_2_2, dac_byte_sel_data_1_1, dac_byte_sel_data_0_0
    )
  end
end
