# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
#
# // VHDL 1076 Macro Expander C version 07/11/00
# // job was run on Tue Feb  1 10:11:27 2011
#
# //********************************************************************
# //*
# //* TITLE:
# //*
# //* NAME: iuq_cpl_dec.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_cpl_dec.v:41 (fixed configuration)
class IuqCplDec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_cpl_dec"
  end

  input :cp2_instr, width: 32
  output :cp2_ld
  output :cp2_st
  output :cp2_epid

  wire :TBL_EPID_DEC_PT, width: 7
  wire :TBL_LD_ST_PT, width: 41
  wire :TBL_EPID_DEC_PT_0_0
  wire :TBL_EPID_DEC_PT_1_1
  wire :TBL_EPID_DEC_PT_2_2
  wire :TBL_EPID_DEC_PT_3_3
  wire :TBL_EPID_DEC_PT_4_4
  wire :TBL_EPID_DEC_PT_5_5
  wire :TBL_EPID_DEC_PT_6_6
  wire :TBL_LD_ST_PT_0_0
  wire :TBL_LD_ST_PT_1_1
  wire :TBL_LD_ST_PT_2_2
  wire :TBL_LD_ST_PT_3_3
  wire :TBL_LD_ST_PT_4_4
  wire :TBL_LD_ST_PT_5_5
  wire :TBL_LD_ST_PT_6_6
  wire :TBL_LD_ST_PT_7_7
  wire :TBL_LD_ST_PT_8_8
  wire :TBL_LD_ST_PT_9_9
  wire :TBL_LD_ST_PT_10_10
  wire :TBL_LD_ST_PT_11_11
  wire :TBL_LD_ST_PT_12_12
  wire :TBL_LD_ST_PT_13_13
  wire :TBL_LD_ST_PT_14_14
  wire :TBL_LD_ST_PT_15_15
  wire :TBL_LD_ST_PT_16_16
  wire :TBL_LD_ST_PT_17_17
  wire :TBL_LD_ST_PT_18_18
  wire :TBL_LD_ST_PT_19_19
  wire :TBL_LD_ST_PT_20_20
  wire :TBL_LD_ST_PT_21_21
  wire :TBL_LD_ST_PT_22_22
  wire :TBL_LD_ST_PT_23_23
  wire :TBL_LD_ST_PT_24_24
  wire :TBL_LD_ST_PT_25_25
  wire :TBL_LD_ST_PT_26_26
  wire :TBL_LD_ST_PT_27_27
  wire :TBL_LD_ST_PT_28_28
  wire :TBL_LD_ST_PT_29_29
  wire :TBL_LD_ST_PT_30_30
  wire :TBL_LD_ST_PT_31_31
  wire :TBL_LD_ST_PT_32_32
  wire :TBL_LD_ST_PT_33_33
  wire :TBL_LD_ST_PT_34_34
  wire :TBL_LD_ST_PT_35_35
  wire :TBL_LD_ST_PT_36_36
  wire :TBL_LD_ST_PT_37_37
  wire :TBL_LD_ST_PT_38_38
  wire :TBL_LD_ST_PT_39_39
  wire :TBL_LD_ST_PT_40_40

  behavior do
    _cp2_epid_1 = (((self.TBL_EPID_DEC_PT_6_6 | self.TBL_EPID_DEC_PT_5_5) | self.TBL_EPID_DEC_PT_4_4) | self.TBL_EPID_DEC_PT_3_3)
    cp2_epid <= (((_cp2_epid_1 | self.TBL_EPID_DEC_PT_2_2) | self.TBL_EPID_DEC_PT_1_1) | self.TBL_EPID_DEC_PT_0_0)
    _cp2_ld_2 = (((self.TBL_LD_ST_PT_39_39 | self.TBL_LD_ST_PT_36_36) | self.TBL_LD_ST_PT_34_34) | self.TBL_LD_ST_PT_32_32)
    _cp2_ld_3 = ((((_cp2_ld_2 | self.TBL_LD_ST_PT_31_31) | self.TBL_LD_ST_PT_29_29) | self.TBL_LD_ST_PT_28_28) | self.TBL_LD_ST_PT_27_27)
    _cp2_ld_4 = ((((_cp2_ld_3 | self.TBL_LD_ST_PT_24_24) | self.TBL_LD_ST_PT_22_22) | self.TBL_LD_ST_PT_21_21) | self.TBL_LD_ST_PT_18_18)
    _cp2_ld_5 = ((((_cp2_ld_4 | self.TBL_LD_ST_PT_16_16) | self.TBL_LD_ST_PT_13_13) | self.TBL_LD_ST_PT_12_12) | self.TBL_LD_ST_PT_9_9)
    _cp2_ld_6 = ((((_cp2_ld_5 | self.TBL_LD_ST_PT_8_8) | self.TBL_LD_ST_PT_7_7) | self.TBL_LD_ST_PT_6_6) | self.TBL_LD_ST_PT_5_5)
    cp2_ld <= (_cp2_ld_6 | self.TBL_LD_ST_PT_1_1)
    _cp2_st_7 = (((self.TBL_LD_ST_PT_40_40 | self.TBL_LD_ST_PT_38_38) | self.TBL_LD_ST_PT_37_37) | self.TBL_LD_ST_PT_35_35)
    _cp2_st_8 = ((((_cp2_st_7 | self.TBL_LD_ST_PT_33_33) | self.TBL_LD_ST_PT_30_30) | self.TBL_LD_ST_PT_26_26) | self.TBL_LD_ST_PT_25_25)
    _cp2_st_9 = ((((_cp2_st_8 | self.TBL_LD_ST_PT_23_23) | self.TBL_LD_ST_PT_20_20) | self.TBL_LD_ST_PT_19_19) | self.TBL_LD_ST_PT_17_17)
    _cp2_st_10 = ((((_cp2_st_9 | self.TBL_LD_ST_PT_15_15) | self.TBL_LD_ST_PT_14_14) | self.TBL_LD_ST_PT_11_11) | self.TBL_LD_ST_PT_10_10)
    cp2_st <= ((((_cp2_st_10 | self.TBL_LD_ST_PT_4_4) | self.TBL_LD_ST_PT_3_3) | self.TBL_LD_ST_PT_2_2) | self.TBL_LD_ST_PT_0_0)
    _tbl_epid_dec_pt_0_0_11 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[7], cp2_instr[6], cp2_instr[5], cp2_instr[4], cp2_instr[3],
      cp2_instr[2], cp2_instr[1]
    )
    self.TBL_EPID_DEC_PT_0_0 <= (_tbl_epid_dec_pt_0_0_11 == lit(0x1f1f, width: 14))
    _tbl_epid_dec_pt_1_1_12 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[7], cp2_instr[5], cp2_instr[4], cp2_instr[3],
      cp2_instr[2], cp2_instr[1]
    )
    self.TBL_EPID_DEC_PT_1_1 <= (_tbl_epid_dec_pt_1_1_12 == lit(0x1f3f, width: 14))
    _tbl_epid_dec_pt_2_2_13 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[9], cp2_instr[7], cp2_instr[6], cp2_instr[5], cp2_instr[4], cp2_instr[3],
      cp2_instr[2], cp2_instr[1]
    )
    self.TBL_EPID_DEC_PT_2_2 <= (_tbl_epid_dec_pt_2_2_13 == lit(0x1f5f, width: 14))
    _tbl_epid_dec_pt_3_3_14 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[8], cp2_instr[7], cp2_instr[5], cp2_instr[4], cp2_instr[3],
      cp2_instr[2], cp2_instr[1]
    )
    self.TBL_EPID_DEC_PT_3_3 <= (_tbl_epid_dec_pt_3_3_14 == lit(0x1f1f, width: 14))
    _tbl_epid_dec_pt_4_4_15 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[7], cp2_instr[6], cp2_instr[5], cp2_instr[4],
      cp2_instr[3], cp2_instr[1]
    )
    self.TBL_EPID_DEC_PT_4_4 <= (_tbl_epid_dec_pt_4_4_15 == lit(0x1f0f, width: 14))
    _tbl_epid_dec_pt_5_5_16 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[7], cp2_instr[5], cp2_instr[4],
      cp2_instr[3], cp2_instr[2], cp2_instr[1]
    )
    self.TBL_EPID_DEC_PT_5_5 <= (_tbl_epid_dec_pt_5_5_16 == lit(0x3fff, width: 15))
    _tbl_epid_dec_pt_6_6_17 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[7], cp2_instr[6], cp2_instr[5],
      cp2_instr[4], cp2_instr[3], cp2_instr[2], cp2_instr[1]
    )
    self.TBL_EPID_DEC_PT_6_6 <= (_tbl_epid_dec_pt_6_6_17 == lit(0x7fb6, width: 16))
    self.TBL_EPID_DEC_PT <= cat(
      self.TBL_EPID_DEC_PT_6_6, self.TBL_EPID_DEC_PT_5_5, self.TBL_EPID_DEC_PT_4_4,
      self.TBL_EPID_DEC_PT_3_3, self.TBL_EPID_DEC_PT_2_2, self.TBL_EPID_DEC_PT_1_1,
      self.TBL_EPID_DEC_PT_0_0
    )
    self.TBL_LD_ST_PT_0_0 <= (cat(cp2_instr[31], cp2_instr[30], cp2_instr[28], cp2_instr[26]) == lit(11, width: 4))
    self.TBL_LD_ST_PT_1_1 <= (cat(cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[27], cp2_instr[26]) == lit(22, width: 5))
    self.TBL_LD_ST_PT_2_2 <= (cat(cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28]) == lit(9, width: 4))
    _tbl_ld_st_pt_3_3_18 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[1]
    )
    self.TBL_LD_ST_PT_3_3 <= (_tbl_ld_st_pt_3_3_18 == lit(124, width: 7))
    self.TBL_LD_ST_PT_4_4 <= (cat(cp2_instr[31], cp2_instr[30], cp2_instr[28], cp2_instr[27]) == lit(10, width: 4))
    self.TBL_LD_ST_PT_5_5 <= (cat(cp2_instr[31], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26], cp2_instr[1]) == lit(52, width: 6))
    self.TBL_LD_ST_PT_6_6 <= (cat(cp2_instr[31], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26], cp2_instr[0]) == lit(52, width: 6))
    self.TBL_LD_ST_PT_7_7 <= (cat(cp2_instr[31], cp2_instr[30], cp2_instr[28]) == lit(4, width: 3))
    _tbl_ld_st_pt_8_8_19 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[7], cp2_instr[5], cp2_instr[4],
      cp2_instr[3], cp2_instr[2]
    )
    self.TBL_LD_ST_PT_8_8 <= (_tbl_ld_st_pt_8_8_19 == lit(0x1f0b, width: 14))
    _tbl_ld_st_pt_9_9_20 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[7], cp2_instr[6], cp2_instr[4],
      cp2_instr[3], cp2_instr[2], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_9_9 <= (_tbl_ld_st_pt_9_9_20 == lit(0x3e76, width: 15))
    self.TBL_LD_ST_PT_10_10 <= (_tbl_epid_dec_pt_3_3_14 == lit(0x1f57, width: 14))
    _tbl_ld_st_pt_11_11_21 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[8], cp2_instr[7], cp2_instr[6], cp2_instr[5], cp2_instr[4],
      cp2_instr[3], cp2_instr[2], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_11_11 <= (_tbl_ld_st_pt_11_11_21 == lit(0x3ed6, width: 15))
    _tbl_ld_st_pt_12_12_22 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[7], cp2_instr[5], cp2_instr[4],
      cp2_instr[3], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_12_12 <= (_tbl_ld_st_pt_12_12_22 == lit(0x1f0b, width: 14))
    _tbl_ld_st_pt_13_13_23 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[7], cp2_instr[6], cp2_instr[5], cp2_instr[4],
      cp2_instr[3], cp2_instr[2], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_13_13 <= (_tbl_ld_st_pt_13_13_23 == lit(0x3e54, width: 15))
    self.TBL_LD_ST_PT_14_14 <= (_tbl_ld_st_pt_12_12_22 == lit(0x1f2b, width: 14))
    _tbl_ld_st_pt_15_15_24 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[9], cp2_instr[8], cp2_instr[6], cp2_instr[5], cp2_instr[4], cp2_instr[3],
      cp2_instr[2], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_15_15 <= (_tbl_ld_st_pt_15_15_24 == lit(0x1f56, width: 14))
    _tbl_ld_st_pt_16_16_25 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[8], cp2_instr[7], cp2_instr[6], cp2_instr[5], cp2_instr[4], cp2_instr[3],
      cp2_instr[2], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_16_16 <= (_tbl_ld_st_pt_16_16_25 == lit(0x1f16, width: 14))
    _tbl_ld_st_pt_17_17_26 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[8], cp2_instr[7], cp2_instr[6], cp2_instr[5], cp2_instr[3],
      cp2_instr[2], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_17_17 <= (_tbl_ld_st_pt_17_17_26 == lit(0x1f4f, width: 14))
    self.TBL_LD_ST_PT_18_18 <= (_tbl_epid_dec_pt_6_6_17 == lit(0x7fd6, width: 16))
    self.TBL_LD_ST_PT_19_19 <= (_tbl_epid_dec_pt_5_5_16 == lit(0x3f56, width: 15))
    self.TBL_LD_ST_PT_20_20 <= (_tbl_ld_st_pt_11_11_21 == lit(0x3f96, width: 15))
    _tbl_ld_st_pt_21_21_27 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[5], cp2_instr[3], cp2_instr[2],
      cp2_instr[1]
    )
    self.TBL_LD_ST_PT_21_21 <= (_tbl_ld_st_pt_21_21_27 == lit(0xf8f, width: 13))
    _tbl_ld_st_pt_22_22_28 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[7], cp2_instr[6], cp2_instr[5],
      cp2_instr[3], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_22_22 <= (_tbl_ld_st_pt_22_22_28 == lit(0x1f07, width: 14))
    self.TBL_LD_ST_PT_23_23 <= (_tbl_ld_st_pt_9_9_20 == lit(0x3e46, width: 15))
    _tbl_ld_st_pt_24_24_29 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[6], cp2_instr[5], cp2_instr[4],
      cp2_instr[3], cp2_instr[2], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_24_24 <= (_tbl_ld_st_pt_24_24_29 == lit(0x3f15, width: 15))
    _tbl_ld_st_pt_25_25_30 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[7], cp2_instr[5], cp2_instr[3],
      cp2_instr[2], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_25_25 <= (_tbl_ld_st_pt_25_25_30 == lit(0x1f3f, width: 14))
    self.TBL_LD_ST_PT_26_26 <= (_tbl_ld_st_pt_22_22_28 == lit(0x1f27, width: 14))
    _tbl_ld_st_pt_27_27_31 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[8], cp2_instr[7], cp2_instr[5], cp2_instr[3], cp2_instr[2],
      cp2_instr[1]
    )
    self.TBL_LD_ST_PT_27_27 <= (_tbl_ld_st_pt_27_27_31 == lit(0xf8f, width: 13))
    self.TBL_LD_ST_PT_28_28 <= (_tbl_ld_st_pt_24_24_29 == lit(0x3e66, width: 15))
    self.TBL_LD_ST_PT_29_29 <= (_tbl_epid_dec_pt_6_6_17 == lit(0x7d86, width: 16))
    self.TBL_LD_ST_PT_30_30 <= (_tbl_ld_st_pt_24_24_29 == lit(0x3f55, width: 15))
    self.TBL_LD_ST_PT_31_31 <= (_tbl_ld_st_pt_12_12_22 == lit(0x1f5b, width: 14))
    self.TBL_LD_ST_PT_32_32 <= (_tbl_epid_dec_pt_6_6_17 == lit(0x7fdf, width: 16))
    self.TBL_LD_ST_PT_33_33 <= (_tbl_epid_dec_pt_6_6_17 == lit(0x7ff6, width: 16))
    self.TBL_LD_ST_PT_34_34 <= (_tbl_ld_st_pt_11_11_21 == lit(0x3ee6, width: 15))
    self.TBL_LD_ST_PT_35_35 <= (_tbl_epid_dec_pt_6_6_17 == lit(0x7fff, width: 16))
    _tbl_ld_st_pt_36_36_32 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[9], cp2_instr[8], cp2_instr[7], cp2_instr[6], cp2_instr[5], cp2_instr[4],
      cp2_instr[3], cp2_instr[2]
    )
    self.TBL_LD_ST_PT_36_36 <= (_tbl_ld_st_pt_36_36_32 == lit(0x1f0a, width: 14))
    _tbl_ld_st_pt_37_37_33 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[7], cp2_instr[6], cp2_instr[5],
      cp2_instr[4], cp2_instr[3], cp2_instr[2]
    )
    self.TBL_LD_ST_PT_37_37 <= (_tbl_ld_st_pt_37_37_33 == lit(0x3f4a, width: 15))
    self.TBL_LD_ST_PT_38_38 <= (_tbl_ld_st_pt_11_11_21 == lit(0x3e96, width: 15))
    _tbl_ld_st_pt_39_39_34 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[9], cp2_instr[8], cp2_instr[6], cp2_instr[5], cp2_instr[4],
      cp2_instr[3], cp2_instr[2]
    )
    self.TBL_LD_ST_PT_39_39 <= (_tbl_ld_st_pt_39_39_34 == lit(0x1f0b, width: 14))
    _tbl_ld_st_pt_40_40_35 = cat(
      cp2_instr[31], cp2_instr[30], cp2_instr[29], cp2_instr[28], cp2_instr[27], cp2_instr[26],
      cp2_instr[10], cp2_instr[8], cp2_instr[7], cp2_instr[5], cp2_instr[4], cp2_instr[3],
      cp2_instr[2], cp2_instr[1], cp2_instr[1]
    )
    self.TBL_LD_ST_PT_40_40 <= (_tbl_ld_st_pt_40_40_35 == lit(0x3fac, width: 15))
    self.TBL_LD_ST_PT <= cat(
      self.TBL_LD_ST_PT_40_40, self.TBL_LD_ST_PT_39_39, self.TBL_LD_ST_PT_38_38,
      self.TBL_LD_ST_PT_37_37, self.TBL_LD_ST_PT_36_36, self.TBL_LD_ST_PT_35_35,
      self.TBL_LD_ST_PT_34_34, self.TBL_LD_ST_PT_33_33, self.TBL_LD_ST_PT_32_32,
      self.TBL_LD_ST_PT_31_31, self.TBL_LD_ST_PT_30_30, self.TBL_LD_ST_PT_29_29,
      self.TBL_LD_ST_PT_28_28, self.TBL_LD_ST_PT_27_27, self.TBL_LD_ST_PT_26_26,
      self.TBL_LD_ST_PT_25_25, self.TBL_LD_ST_PT_24_24, self.TBL_LD_ST_PT_23_23,
      self.TBL_LD_ST_PT_22_22, self.TBL_LD_ST_PT_21_21, self.TBL_LD_ST_PT_20_20,
      self.TBL_LD_ST_PT_19_19, self.TBL_LD_ST_PT_18_18, self.TBL_LD_ST_PT_17_17,
      self.TBL_LD_ST_PT_16_16, self.TBL_LD_ST_PT_15_15, self.TBL_LD_ST_PT_14_14,
      self.TBL_LD_ST_PT_13_13, self.TBL_LD_ST_PT_12_12, self.TBL_LD_ST_PT_11_11,
      self.TBL_LD_ST_PT_10_10, self.TBL_LD_ST_PT_9_9, self.TBL_LD_ST_PT_8_8, self.TBL_LD_ST_PT_7_7,
      self.TBL_LD_ST_PT_6_6, self.TBL_LD_ST_PT_5_5, self.TBL_LD_ST_PT_4_4, self.TBL_LD_ST_PT_3_3,
      self.TBL_LD_ST_PT_2_2, self.TBL_LD_ST_PT_1_1, self.TBL_LD_ST_PT_0_0
    )
  end
end
