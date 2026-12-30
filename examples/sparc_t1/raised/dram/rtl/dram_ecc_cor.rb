# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: dram_ecc_cor.v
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

# design/sys/iop/dram/rtl/dram_ecc_cor.v:22 (fixed configuration)
class DramEccCor < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "dram_ecc_cor"
  end

  output :ecc_multi_err
  output :ecc_single_err
  output :cor_data, width: 128
  output :ecc_loc, width: 36
  output :syndrome, width: 16
  input :clk
  input :raw_ecc, width: 16
  input :raw_data, width: 128
  input :l2if_dram_fail_over_mode

  wire :fixed_data, width: 128
  wire :outbyte0, width: 4
  wire :outbyte1, width: 4
  wire :outbyte2, width: 4
  wire :outbyte3, width: 4
  wire :outbyte4, width: 4
  wire :outbyte5, width: 4
  wire :outbyte6, width: 4
  wire :outbyte7, width: 4
  wire :outbyte8, width: 4
  wire :outbyte9, width: 4
  wire :outbyte10, width: 4
  wire :outbyte11, width: 4
  wire :outbyte12, width: 4
  wire :outbyte13, width: 4
  wire :outbyte14, width: 4
  wire :outbyte15, width: 4
  wire :outbyte16, width: 4
  wire :outbyte17, width: 4
  wire :outbyte18, width: 4
  wire :outbyte19, width: 4
  wire :outbyte20, width: 4
  wire :outbyte21, width: 4
  wire :outbyte22, width: 4
  wire :outbyte23, width: 4
  wire :outbyte24, width: 4
  wire :outbyte25, width: 4
  wire :outbyte26, width: 4
  wire :outbyte27, width: 4
  wire :outbyte28, width: 4
  wire :outbyte29, width: 4
  wire :outbyte30, width: 4
  wire :outbyte31, width: 4
  wire :eccresult0, width: 4
  wire :eccresult1, width: 4
  wire :eccresult2, width: 4
  wire :eccresult3, width: 4
  wire :eccresult0_d1, width: 4
  wire :eccresult1_d1, width: 4
  wire :eccresult2_d1, width: 4
  wire :eccresult3_d1, width: 4
  wire :diff_ecc0, width: 4
  wire :diff_ecc1, width: 4
  wire :diff_ecc2, width: 4
  wire :diff_ecc3, width: 4
  wire :diff_ecc0_d1, width: 4
  wire :diff_ecc1_d1, width: 4
  wire :diff_ecc2_d1, width: 4
  wire :diff_ecc3_d1, width: 4
  wire :cor_result, width: 112
  wire :raw_data_d1, width: 128
  wire :cor_result2_d1, width: 4
  wire :cor_result3_d1, width: 4
  wire :cor_result4_d1, width: 4
  wire :cor_result5_d1, width: 4
  wire :cor_result6_d1, width: 4
  wire :cor_result7_d1, width: 4
  wire :cor_result8_d1, width: 4
  wire :cor_result9_d1, width: 4
  wire :cor_result10_d1, width: 4
  wire :cor_result11_d1, width: 4
  wire :cor_result12_d1, width: 4
  wire :cor_result13_d1, width: 4
  wire :cor_result14_d1, width: 4
  wire :cor_result15_d1, width: 4
  wire :cor_result17_d1, width: 4
  wire :cor_result18_d1, width: 4
  wire :cor_result19_d1, width: 4
  wire :cor_result20_d1, width: 4
  wire :cor_result21_d1, width: 4
  wire :cor_result22_d1, width: 4
  wire :cor_result23_d1, width: 4
  wire :cor_result24_d1, width: 4
  wire :cor_result25_d1, width: 4
  wire :cor_result26_d1, width: 4
  wire :cor_result27_d1, width: 4
  wire :cor_result28_d1, width: 4
  wire :cor_result29_d1, width: 4
  wire :cor_result30_d1, width: 4
  wire :inbyte0_d2, width: 4
  wire :inbyte1_d2, width: 4
  wire :inbyte2_d2, width: 4
  wire :inbyte3_d2, width: 4
  wire :inbyte4_d2, width: 4
  wire :inbyte5_d2, width: 4
  wire :inbyte6_d2, width: 4
  wire :inbyte7_d2, width: 4
  wire :inbyte8_d2, width: 4
  wire :inbyte9_d2, width: 4
  wire :inbyte10_d2, width: 4
  wire :inbyte11_d2, width: 4
  wire :inbyte12_d2, width: 4
  wire :inbyte13_d2, width: 4
  wire :inbyte14_d2, width: 4
  wire :inbyte15_d2, width: 4
  wire :inbyte16_d2, width: 4
  wire :inbyte17_d2, width: 4
  wire :inbyte18_d2, width: 4
  wire :inbyte19_d2, width: 4
  wire :inbyte20_d2, width: 4
  wire :inbyte21_d2, width: 4
  wire :inbyte22_d2, width: 4
  wire :inbyte23_d2, width: 4
  wire :inbyte24_d2, width: 4
  wire :inbyte25_d2, width: 4
  wire :inbyte26_d2, width: 4
  wire :inbyte27_d2, width: 4
  wire :inbyte28_d2, width: 4
  wire :inbyte29_d2, width: 4
  wire :inbyte30_d2, width: 4
  wire :inbyte31_d2, width: 4
  wire :raw_ecc_d1, width: 16
  wire :err_nibble, width: 4
  wire :diff_ecc0_in, width: 4
  wire :diff_ecc1_in, width: 4
  wire :diff_ecc2_in, width: 4
  wire :diff_ecc3_in, width: 4
  wire :secc_err, width: 4
  wire :secc_err_d1, width: 4
  wire :byte0_err
  wire :byte1_err
  wire :byte2_err
  wire :byte3_err
  wire :byte4_err
  wire :byte5_err
  wire :byte6_err
  wire :byte7_err
  wire :byte8_err
  wire :byte9_err
  wire :byte10_err
  wire :byte11_err
  wire :byte12_err
  wire :byte13_err
  wire :byte14_err
  wire :byte0_err_mecc
  wire :byte8_err_mecc
  wire :byte13_err_mecc
  wire :byte12_err_mecc
  wire :byte10_err_mecc
  wire :byte6_err_mecc
  wire :byte5_err_mecc
  wire :byte14_err_mecc
  wire :byte1_err_mecc
  wire :byte11_err_mecc
  wire :byte4_err_mecc
  wire :byte9_err_mecc
  wire :byte3_err_mecc
  wire :byte2_err_mecc
  wire :byte7_err_mecc
  wire :err_byte_0_14_loc, width: 15
  wire :byte15_err
  wire :byte16_err
  wire :byte17_err
  wire :byte18_err
  wire :byte19_err
  wire :byte20_err
  wire :byte21_err
  wire :byte22_err
  wire :byte23_err
  wire :byte24_err
  wire :byte25_err
  wire :byte26_err
  wire :byte27_err
  wire :byte28_err
  wire :byte29_err
  wire :byte15_err_mecc
  wire :byte23_err_mecc
  wire :byte28_err_mecc
  wire :byte27_err_mecc
  wire :byte25_err_mecc
  wire :byte21_err_mecc
  wire :byte20_err_mecc
  wire :byte29_err_mecc
  wire :byte16_err_mecc
  wire :byte26_err_mecc
  wire :byte19_err_mecc
  wire :byte24_err_mecc
  wire :byte18_err_mecc
  wire :byte17_err_mecc
  wire :byte22_err_mecc
  wire :err_byte_15_29_loc, width: 15
  wire :byte30_err
  wire :byte31_err
  wire :secc_err31
  wire :secc_err30
  wire :secc_err_lo
  wire :secc_err_hi
  wire :ecc_gen_ecc, width: 16
  wire :ff_ecc_result_din, width: 16
  wire :ff_ecc_result_q, width: 16
  wire :ff_raw_ecc_q, width: 16
  wire :ecc_cor_data, width: 128
  wire :ff_diff_ecc_din, width: 20
  wire :ff_diff_ecc_q, width: 20
  wire :ff_cor_res_q, width: 112
  wire :ff_raw_data_q, width: 128
  wire :ff_raw_data_d1_q, width: 128
  wire :secc_err_0_0
  wire :secc_err_1_1
  wire :secc_err_2_2
  wire :secc_err_3_3

  instance :ecc_gen, DramEccGen
  port :raw_data => [:ecc_gen, :data]
  port [:ecc_gen, :ecc] => :ecc_gen_ecc

  instance :ff_ecc_result, DffNs232, SIZE: 16
  port :ff_ecc_result_din => [:ff_ecc_result, :din]
  port :clk => [:ff_ecc_result, :clk]
  port [:ff_ecc_result, :q] => :ff_ecc_result_q

  instance :ff_raw_ecc, DffNs232, SIZE: 16
  port :raw_ecc => [:ff_raw_ecc, :din]
  port :clk => [:ff_raw_ecc, :clk]
  port [:ff_raw_ecc, :q] => :ff_raw_ecc_q

  instance :ecc_cor, DramEccGen
  port :ecc_cor_data => [:ecc_cor, :data]
  port [:ecc_cor, :result] => :cor_result

  instance :ff_diff_ecc, DffNs454, SIZE: 20
  port :ff_diff_ecc_din => [:ff_diff_ecc, :din]
  port :clk => [:ff_diff_ecc, :clk]
  port [:ff_diff_ecc, :q] => :ff_diff_ecc_q

  instance :ff_cor_res, DffNs455, SIZE: 112
  port :cor_result => [:ff_cor_res, :din]
  port :clk => [:ff_cor_res, :clk]
  port [:ff_cor_res, :q] => :ff_cor_res_q

  instance :ff_raw_data, DffNs64, SIZE: 128
  port :raw_data => [:ff_raw_data, :din]
  port :clk => [:ff_raw_data, :clk]
  port [:ff_raw_data, :q] => :ff_raw_data_q

  instance :ff_raw_data_d1, DffNs64, SIZE: 128
  port :raw_data_d1 => [:ff_raw_data_d1, :din]
  port :clk => [:ff_raw_data_d1, :clk]
  port [:ff_raw_data_d1, :q] => :ff_raw_data_d1_q

  behavior do
    diff_ecc0 <= (eccresult0_d1 ^ raw_ecc_d1[15..12])
    diff_ecc1 <= (eccresult1_d1 ^ raw_ecc_d1[11..8])
    diff_ecc2 <= (eccresult2_d1 ^ raw_ecc_d1[7..4])
    diff_ecc3 <= (eccresult3_d1 ^ raw_ecc_d1[3..0])
    syndrome <= cat(diff_ecc3, diff_ecc2, diff_ecc1, diff_ecc0)
    err_nibble <= mux((diff_ecc2 != lit(0, width: 4)), diff_ecc2, diff_ecc1)
    _diff_ecc0_in_1 = (((diff_ecc1 == lit(0, width: 4)) & (diff_ecc2 == lit(0, width: 4))) & (((diff_ecc3 == lit(0, width: 4)) & (~l2if_dram_fail_over_mode)) | l2if_dram_fail_over_mode))
    diff_ecc0_in <= mux(_diff_ecc0_in_1, lit(0, width: 4), diff_ecc0)
    _diff_ecc1_in_2 = (((diff_ecc0 == lit(0, width: 4)) & (diff_ecc2 == lit(0, width: 4))) & (((diff_ecc3 == lit(0, width: 4)) & (~l2if_dram_fail_over_mode)) | l2if_dram_fail_over_mode))
    diff_ecc1_in <= mux(_diff_ecc1_in_2, lit(0, width: 4), diff_ecc1)
    _diff_ecc2_in_3 = (((diff_ecc0 == lit(0, width: 4)) & (diff_ecc1 == lit(0, width: 4))) & (((diff_ecc3 == lit(0, width: 4)) & (~l2if_dram_fail_over_mode)) | l2if_dram_fail_over_mode))
    diff_ecc2_in <= mux(_diff_ecc2_in_3, lit(0, width: 4), diff_ecc2)
    _diff_ecc3_in_4 = (((diff_ecc0 == lit(0, width: 4)) & (diff_ecc1 == lit(0, width: 4))) & (diff_ecc2 == lit(0, width: 4)))
    diff_ecc3_in <= mux(_diff_ecc3_in_4, lit(0, width: 4), diff_ecc3)
    byte0_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (diff_ecc1_d1 == diff_ecc0_d1))
    outbyte0 <= (inbyte0_d2 ^ mux(byte0_err, diff_ecc1_d1, lit(0, width: 4)))
    byte1_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result2_d1 == diff_ecc0_d1))
    outbyte1 <= (inbyte1_d2 ^ mux(byte1_err, diff_ecc1_d1, lit(0, width: 4)))
    byte2_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result3_d1 == diff_ecc0_d1))
    outbyte2 <= (inbyte2_d2 ^ mux(byte2_err, diff_ecc1_d1, lit(0, width: 4)))
    byte3_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result4_d1 == diff_ecc0_d1))
    outbyte3 <= (inbyte3_d2 ^ mux(byte3_err, diff_ecc1_d1, lit(0, width: 4)))
    byte4_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result5_d1 == diff_ecc0_d1))
    outbyte4 <= (inbyte4_d2 ^ mux(byte4_err, diff_ecc1_d1, lit(0, width: 4)))
    byte5_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result6_d1 == diff_ecc0_d1))
    outbyte5 <= (inbyte5_d2 ^ mux(byte5_err, diff_ecc1_d1, lit(0, width: 4)))
    byte6_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result7_d1 == diff_ecc0_d1))
    outbyte6 <= (inbyte6_d2 ^ mux(byte6_err, diff_ecc1_d1, lit(0, width: 4)))
    byte7_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result8_d1 == diff_ecc0_d1))
    outbyte7 <= (inbyte7_d2 ^ mux(byte7_err, diff_ecc1_d1, lit(0, width: 4)))
    byte8_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result9_d1 == diff_ecc0_d1))
    outbyte8 <= (inbyte8_d2 ^ mux(byte8_err, diff_ecc1_d1, lit(0, width: 4)))
    byte9_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result10_d1 == diff_ecc0_d1))
    outbyte9 <= (inbyte9_d2 ^ mux(byte9_err, diff_ecc1_d1, lit(0, width: 4)))
    byte10_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result11_d1 == diff_ecc0_d1))
    outbyte10 <= (inbyte10_d2 ^ mux(byte10_err, diff_ecc1_d1, lit(0, width: 4)))
    byte11_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result12_d1 == diff_ecc0_d1))
    outbyte11 <= (inbyte11_d2 ^ mux(byte11_err, diff_ecc1_d1, lit(0, width: 4)))
    byte12_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result13_d1 == diff_ecc0_d1))
    outbyte12 <= (inbyte12_d2 ^ mux(byte12_err, diff_ecc1_d1, lit(0, width: 4)))
    byte13_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result14_d1 == diff_ecc0_d1))
    outbyte13 <= (inbyte13_d2 ^ mux(byte13_err, diff_ecc1_d1, lit(0, width: 4)))
    byte14_err <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result15_d1 == diff_ecc0_d1))
    outbyte14 <= (inbyte14_d2 ^ mux(byte14_err, diff_ecc1_d1, lit(0, width: 4)))
    byte0_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (diff_ecc1_d1 == diff_ecc3_d1))
    byte8_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result2_d1 == diff_ecc3_d1))
    byte13_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result3_d1 == diff_ecc3_d1))
    byte12_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result4_d1 == diff_ecc3_d1))
    byte10_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result5_d1 == diff_ecc3_d1))
    byte6_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result6_d1 == diff_ecc3_d1))
    byte5_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result7_d1 == diff_ecc3_d1))
    byte14_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result8_d1 == diff_ecc3_d1))
    byte1_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result9_d1 == diff_ecc3_d1))
    byte11_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result10_d1 == diff_ecc3_d1))
    byte4_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result11_d1 == diff_ecc3_d1))
    byte9_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result12_d1 == diff_ecc3_d1))
    byte3_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result13_d1 == diff_ecc3_d1))
    byte2_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result14_d1 == diff_ecc3_d1))
    byte7_err_mecc <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc2_d1 == lit(0, width: 4))) & (cor_result15_d1 == diff_ecc3_d1))
    err_byte_0_14_loc <= cat(
      byte14_err_mecc, byte13_err_mecc, byte12_err_mecc, byte11_err_mecc, byte10_err_mecc,
      byte9_err_mecc, byte8_err_mecc, byte7_err_mecc, byte6_err_mecc, byte5_err_mecc, byte4_err_mecc,
      byte3_err_mecc, byte2_err_mecc, byte1_err_mecc, byte0_err_mecc
    )
    byte15_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (diff_ecc2_d1 == diff_ecc0_d1))
    outbyte15 <= (inbyte15_d2 ^ mux(byte15_err, diff_ecc2_d1, lit(0, width: 4)))
    byte16_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result17_d1 == diff_ecc0_d1))
    outbyte16 <= (inbyte16_d2 ^ mux(byte16_err, diff_ecc2_d1, lit(0, width: 4)))
    byte17_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result18_d1 == diff_ecc0_d1))
    outbyte17 <= (inbyte17_d2 ^ mux(byte17_err, diff_ecc2_d1, lit(0, width: 4)))
    byte18_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result19_d1 == diff_ecc0_d1))
    outbyte18 <= (inbyte18_d2 ^ mux(byte18_err, diff_ecc2_d1, lit(0, width: 4)))
    byte19_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result20_d1 == diff_ecc0_d1))
    outbyte19 <= (inbyte19_d2 ^ mux(byte19_err, diff_ecc2_d1, lit(0, width: 4)))
    byte20_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result21_d1 == diff_ecc0_d1))
    outbyte20 <= (inbyte20_d2 ^ mux(byte20_err, diff_ecc2_d1, lit(0, width: 4)))
    byte21_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result22_d1 == diff_ecc0_d1))
    outbyte21 <= (inbyte21_d2 ^ mux(byte21_err, diff_ecc2_d1, lit(0, width: 4)))
    byte22_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result23_d1 == diff_ecc0_d1))
    outbyte22 <= (inbyte22_d2 ^ mux(byte22_err, diff_ecc2_d1, lit(0, width: 4)))
    byte23_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result24_d1 == diff_ecc0_d1))
    outbyte23 <= (inbyte23_d2 ^ mux(byte23_err, diff_ecc2_d1, lit(0, width: 4)))
    byte24_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result25_d1 == diff_ecc0_d1))
    outbyte24 <= (inbyte24_d2 ^ mux(byte24_err, diff_ecc2_d1, lit(0, width: 4)))
    byte25_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result26_d1 == diff_ecc0_d1))
    outbyte25 <= (inbyte25_d2 ^ mux(byte25_err, diff_ecc2_d1, lit(0, width: 4)))
    byte26_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result27_d1 == diff_ecc0_d1))
    outbyte26 <= (inbyte26_d2 ^ mux(byte26_err, diff_ecc2_d1, lit(0, width: 4)))
    byte27_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result28_d1 == diff_ecc0_d1))
    outbyte27 <= (inbyte27_d2 ^ mux(byte27_err, diff_ecc2_d1, lit(0, width: 4)))
    byte28_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result29_d1 == diff_ecc0_d1))
    outbyte28 <= (inbyte28_d2 ^ mux(byte28_err, diff_ecc2_d1, lit(0, width: 4)))
    byte29_err <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result30_d1 == diff_ecc0_d1))
    outbyte29 <= (inbyte29_d2 ^ mux(byte29_err, diff_ecc2_d1, lit(0, width: 4)))
    byte15_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (diff_ecc2_d1 == diff_ecc3_d1))
    byte23_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result2_d1 == diff_ecc3_d1))
    byte28_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result3_d1 == diff_ecc3_d1))
    byte27_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result4_d1 == diff_ecc3_d1))
    byte25_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result5_d1 == diff_ecc3_d1))
    byte21_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result6_d1 == diff_ecc3_d1))
    byte20_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result7_d1 == diff_ecc3_d1))
    byte29_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result8_d1 == diff_ecc3_d1))
    byte16_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result9_d1 == diff_ecc3_d1))
    byte26_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result10_d1 == diff_ecc3_d1))
    byte19_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result11_d1 == diff_ecc3_d1))
    byte24_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result12_d1 == diff_ecc3_d1))
    byte18_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result13_d1 == diff_ecc3_d1))
    byte17_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result14_d1 == diff_ecc3_d1))
    byte22_err_mecc <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (cor_result15_d1 == diff_ecc3_d1))
    err_byte_15_29_loc <= cat(
      byte29_err_mecc, byte28_err_mecc, byte27_err_mecc, byte26_err_mecc, byte25_err_mecc,
      byte24_err_mecc, byte23_err_mecc, byte22_err_mecc, byte21_err_mecc, byte20_err_mecc,
      byte19_err_mecc, byte18_err_mecc, byte17_err_mecc, byte16_err_mecc, byte15_err_mecc
    )
    byte30_err <= (((diff_ecc0_d1 == lit(0, width: 4)) & (diff_ecc1_d1 == diff_ecc2_d1)) & (diff_ecc1_d1 != lit(0, width: 4)))
    outbyte30 <= (inbyte30_d2 ^ mux(byte30_err, diff_ecc2_d1, lit(0, width: 4)))
    byte31_err <= (((diff_ecc0_d1 == diff_ecc1_d1) & (diff_ecc1_d1 == diff_ecc2_d1)) & (diff_ecc0_d1 != lit(0, width: 4)))
    outbyte31 <= (inbyte31_d2 ^ mux(byte31_err, diff_ecc2_d1, lit(0, width: 4)))
    ecc_loc <= cat(
      secc_err_d1, byte31_err, byte30_err, byte29_err, byte28_err, byte27_err, byte26_err, byte25_err,
      byte24_err, byte23_err, byte22_err, byte21_err, byte20_err, byte19_err, byte18_err, byte17_err,
      byte16_err, byte15_err, byte14_err, byte13_err, byte12_err, byte11_err, byte10_err, byte9_err,
      byte8_err, byte7_err, byte6_err, byte5_err, byte4_err, byte3_err, byte2_err, byte1_err,
      byte0_err
    )
    _ecc_multi_err_5 = (((diff_ecc0_d1 == lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (diff_ecc2_d1 != lit(0, width: 4)))
    _ecc_multi_err_6 = (((diff_ecc0_d1 != lit(0, width: 4)) & (diff_ecc1_d1 != lit(0, width: 4))) & (diff_ecc2_d1 == lit(0, width: 4)))
    _ecc_multi_err_7 = ((_ecc_multi_err_5 & (diff_ecc3_d1 != lit(0, width: 4))) | (_ecc_multi_err_6 & (diff_ecc3_d1 == lit(0, width: 4))))
    _ecc_multi_err_8 = (((diff_ecc0_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (diff_ecc2_d1 != lit(0, width: 4)))
    _ecc_multi_err_9 = (((diff_ecc0_d1 != lit(0, width: 4)) & (diff_ecc1_d1 == lit(0, width: 4))) & (diff_ecc2_d1 == lit(0, width: 4)))
    _ecc_multi_err_10 = ((_ecc_multi_err_7 | (_ecc_multi_err_8 & (diff_ecc3_d1 == lit(0, width: 4)))) | (_ecc_multi_err_9 & (diff_ecc3_d1 != lit(0, width: 4))))
    _ecc_multi_err_11 = (((diff_ecc0_d1 == lit(0, width: 4)) & (diff_ecc1_d1 != lit(0, width: 4))) & (diff_ecc2_d1 == lit(0, width: 4)))
    _ecc_multi_err_12 = (((diff_ecc0_d1 == lit(0, width: 4)) & (diff_ecc1_d1 != lit(0, width: 4))) & (diff_ecc2_d1 != lit(0, width: 4)))
    _ecc_multi_err_13 = ((_ecc_multi_err_10 | (_ecc_multi_err_11 & (diff_ecc3_d1 != lit(0, width: 4)))) | (_ecc_multi_err_12 & (diff_ecc3_d1 == lit(0, width: 4))))
    _ecc_multi_err_14 = (((diff_ecc0_d1 != lit(0, width: 4)) & (diff_ecc1_d1 != lit(0, width: 4))) & (diff_ecc2_d1 != lit(0, width: 4)))
    _ecc_multi_err_15 = ((_ecc_multi_err_6 & (diff_ecc3_d1 != lit(0, width: 4))) & (ecc_loc[14..0] != err_byte_0_14_loc))
    _ecc_multi_err_16 = ((_ecc_multi_err_13 | (_ecc_multi_err_14 & (diff_ecc3_d1 != lit(0, width: 4)))) | _ecc_multi_err_15)
    _ecc_multi_err_17 = ((_ecc_multi_err_8 & (diff_ecc3_d1 != lit(0, width: 4))) & (ecc_loc[29..15] != err_byte_15_29_loc))
    _ecc_multi_err_18 = ((_ecc_multi_err_14 & (diff_ecc3_d1 == lit(0, width: 4))) & ((diff_ecc0_d1 != diff_ecc1_d1) | (diff_ecc1_d1 != diff_ecc2_d1)))
    _ecc_multi_err_19 = ((_ecc_multi_err_12 & (diff_ecc3_d1 != lit(0, width: 4))) & ((diff_ecc1_d1 != diff_ecc2_d1) | (diff_ecc2_d1 != diff_ecc3_d1)))
    ecc_multi_err <= ((~l2if_dram_fail_over_mode) & (((_ecc_multi_err_16 | _ecc_multi_err_17) | _ecc_multi_err_18) | _ecc_multi_err_19))
    secc_err31 <= ((diff_ecc0_d1 != lit(0, width: 4)) & ((diff_ecc2_d1 == diff_ecc1_d1) & (diff_ecc2_d1 == diff_ecc0_d1)))
    secc_err30 <= ((diff_ecc1_d1 != lit(0, width: 4)) & ((diff_ecc1_d1 == diff_ecc2_d1) & (diff_ecc0_d1 == lit(0, width: 4))))
    secc_err_lo <= (((diff_ecc1_d1 != lit(0, width: 4)) & (diff_ecc0_d1 != lit(0, width: 4))) & (diff_ecc2_d1 == lit(0, width: 4)))
    secc_err_hi <= (((diff_ecc2_d1 != lit(0, width: 4)) & (diff_ecc0_d1 != lit(0, width: 4))) & (diff_ecc1_d1 == lit(0, width: 4)))
    ecc_single_err <= ((~ecc_multi_err) & ((((secc_err31 | secc_err30) | secc_err_hi) | secc_err_lo) | reduce_or(secc_err_d1)))
    fixed_data <= cat(
      outbyte31, outbyte30, outbyte29, outbyte28, outbyte27, outbyte26, outbyte25, outbyte24,
      outbyte23, outbyte22, outbyte21, outbyte20, outbyte19, outbyte18, outbyte17, outbyte16,
      outbyte15, outbyte14, outbyte13, outbyte12, outbyte11, outbyte10, outbyte9, outbyte8, outbyte7,
      outbyte6, outbyte5, outbyte4, outbyte3, outbyte2, outbyte1, outbyte0
    )
    _cor_data_20 = cat(
      inbyte31_d2, inbyte30_d2, inbyte29_d2, inbyte28_d2, inbyte27_d2, inbyte26_d2, inbyte25_d2,
      inbyte24_d2, inbyte23_d2, inbyte22_d2, inbyte21_d2, inbyte20_d2, inbyte19_d2, inbyte18_d2,
      inbyte17_d2, inbyte16_d2, inbyte15_d2, inbyte14_d2, inbyte13_d2, inbyte12_d2, inbyte11_d2,
      inbyte10_d2, inbyte9_d2, inbyte8_d2, inbyte7_d2, inbyte6_d2, inbyte5_d2, inbyte4_d2, inbyte3_d2,
      inbyte2_d2, inbyte1_d2, inbyte0_d2
    )
    cor_data <= mux(ecc_multi_err, _cor_data_20, fixed_data)
    eccresult3 <= ecc_gen_ecc[3..0]
    eccresult2 <= ecc_gen_ecc[7..4]
    eccresult1 <= ecc_gen_ecc[11..8]
    eccresult0 <= ecc_gen_ecc[15..12]
    ff_ecc_result_din <= cat(eccresult0, eccresult1, eccresult2, eccresult3)
    eccresult3_d1 <= ff_ecc_result_q[3..0]
    eccresult2_d1 <= ff_ecc_result_q[7..4]
    eccresult1_d1 <= ff_ecc_result_q[11..8]
    eccresult0_d1 <= ff_ecc_result_q[15..12]
    raw_ecc_d1 <= ff_raw_ecc_q
    ecc_cor_data <= err_nibble.replicate(32)
    ff_diff_ecc_din <= cat(secc_err, diff_ecc0_in, diff_ecc1_in, diff_ecc2_in, diff_ecc3_in)
    diff_ecc3_d1 <= ff_diff_ecc_q[3..0]
    diff_ecc2_d1 <= ff_diff_ecc_q[7..4]
    diff_ecc1_d1 <= ff_diff_ecc_q[11..8]
    diff_ecc0_d1 <= ff_diff_ecc_q[15..12]
    secc_err_d1 <= ff_diff_ecc_q[19..16]
    cor_result2_d1 <= ff_cor_res_q[3..0]
    cor_result3_d1 <= ff_cor_res_q[7..4]
    cor_result4_d1 <= ff_cor_res_q[11..8]
    cor_result5_d1 <= ff_cor_res_q[15..12]
    cor_result6_d1 <= ff_cor_res_q[19..16]
    cor_result7_d1 <= ff_cor_res_q[23..20]
    cor_result8_d1 <= ff_cor_res_q[27..24]
    cor_result9_d1 <= ff_cor_res_q[31..28]
    cor_result10_d1 <= ff_cor_res_q[35..32]
    cor_result11_d1 <= ff_cor_res_q[39..36]
    cor_result12_d1 <= ff_cor_res_q[43..40]
    cor_result13_d1 <= ff_cor_res_q[47..44]
    cor_result14_d1 <= ff_cor_res_q[51..48]
    cor_result15_d1 <= ff_cor_res_q[55..52]
    cor_result17_d1 <= ff_cor_res_q[59..56]
    cor_result18_d1 <= ff_cor_res_q[63..60]
    cor_result19_d1 <= ff_cor_res_q[67..64]
    cor_result20_d1 <= ff_cor_res_q[71..68]
    cor_result21_d1 <= ff_cor_res_q[75..72]
    cor_result22_d1 <= ff_cor_res_q[79..76]
    cor_result23_d1 <= ff_cor_res_q[83..80]
    cor_result24_d1 <= ff_cor_res_q[87..84]
    cor_result25_d1 <= ff_cor_res_q[91..88]
    cor_result26_d1 <= ff_cor_res_q[95..92]
    cor_result27_d1 <= ff_cor_res_q[99..96]
    cor_result28_d1 <= ff_cor_res_q[103..100]
    cor_result29_d1 <= ff_cor_res_q[107..104]
    cor_result30_d1 <= ff_cor_res_q[111..108]
    raw_data_d1 <= ff_raw_data_q
    inbyte0_d2 <= ff_raw_data_d1_q[3..0]
    inbyte1_d2 <= ff_raw_data_d1_q[7..4]
    inbyte2_d2 <= ff_raw_data_d1_q[11..8]
    inbyte3_d2 <= ff_raw_data_d1_q[15..12]
    inbyte4_d2 <= ff_raw_data_d1_q[19..16]
    inbyte5_d2 <= ff_raw_data_d1_q[23..20]
    inbyte6_d2 <= ff_raw_data_d1_q[27..24]
    inbyte7_d2 <= ff_raw_data_d1_q[31..28]
    inbyte8_d2 <= ff_raw_data_d1_q[35..32]
    inbyte9_d2 <= ff_raw_data_d1_q[39..36]
    inbyte10_d2 <= ff_raw_data_d1_q[43..40]
    inbyte11_d2 <= ff_raw_data_d1_q[47..44]
    inbyte12_d2 <= ff_raw_data_d1_q[51..48]
    inbyte13_d2 <= ff_raw_data_d1_q[55..52]
    inbyte14_d2 <= ff_raw_data_d1_q[59..56]
    inbyte15_d2 <= ff_raw_data_d1_q[63..60]
    inbyte16_d2 <= ff_raw_data_d1_q[67..64]
    inbyte17_d2 <= ff_raw_data_d1_q[71..68]
    inbyte18_d2 <= ff_raw_data_d1_q[75..72]
    inbyte19_d2 <= ff_raw_data_d1_q[79..76]
    inbyte20_d2 <= ff_raw_data_d1_q[83..80]
    inbyte21_d2 <= ff_raw_data_d1_q[87..84]
    inbyte22_d2 <= ff_raw_data_d1_q[91..88]
    inbyte23_d2 <= ff_raw_data_d1_q[95..92]
    inbyte24_d2 <= ff_raw_data_d1_q[99..96]
    inbyte25_d2 <= ff_raw_data_d1_q[103..100]
    inbyte26_d2 <= ff_raw_data_d1_q[107..104]
    inbyte27_d2 <= ff_raw_data_d1_q[111..108]
    inbyte28_d2 <= ff_raw_data_d1_q[115..112]
    inbyte29_d2 <= ff_raw_data_d1_q[119..116]
    inbyte30_d2 <= ff_raw_data_d1_q[123..120]
    inbyte31_d2 <= ff_raw_data_d1_q[127..124]
    secc_err_0_0 <= (_diff_ecc0_in_1 & (diff_ecc0 != lit(0, width: 4)))
    secc_err_1_1 <= (_diff_ecc1_in_2 & (diff_ecc1 != lit(0, width: 4)))
    secc_err_2_2 <= (_diff_ecc2_in_3 & (diff_ecc2 != lit(0, width: 4)))
    secc_err_3_3 <= ((_diff_ecc3_in_4 & (diff_ecc3 != lit(0, width: 4))) & (~l2if_dram_fail_over_mode))
    secc_err <= cat(secc_err_3_3, secc_err_2_2, secc_err_1_1, secc_err_0_0)
  end
end
