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
# // job was run on Fri Mar 25 11:38:23 2011
#
# //********************************************************************
# //*
# //* TITLE: IU Branch Decode
# //*
# //* NAME: iuq_bd.vhdl
# //*
# //*********************************************************************

# dev/verilog/work/iuq_bd.v:43 (fixed configuration)
class IuqBd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_bd"
  end

  input :instruction, width: 32
  input :instruction_next, width: 32
  output :branch_decode, width: 4
  input :bp_bc_en
  input :bp_bclr_en
  input :bp_bcctr_en
  input :bp_sw_en

  wire :MICROCODE_PT, width: 12
  wire :core64
  wire :to_uc
  wire :b
  wire :bc
  wire :bclr
  wire :bcctr
  wire :bctar
  wire :br_val
  wire :bo, width: 5
  wire :hint
  wire :hint_val
  wire :cmpi
  wire :cmpli
  wire :cmp
  wire :cmpl
  wire :bf, width: 3
  wire :next_bc
  wire :next_bclr
  wire :next_bcctr
  wire :next_bctar
  wire :next_bi, width: 3
  wire :next_ctr
  wire :fuse_val
  wire :MICROCODE_PT_0_0
  wire :MICROCODE_PT_1_1
  wire :MICROCODE_PT_2_2
  wire :MICROCODE_PT_3_3
  wire :MICROCODE_PT_4_4
  wire :MICROCODE_PT_5_5
  wire :MICROCODE_PT_6_6
  wire :MICROCODE_PT_7_7
  wire :MICROCODE_PT_8_8
  wire :MICROCODE_PT_9_9
  wire :MICROCODE_PT_10_10
  wire :MICROCODE_PT_11_11

  behavior do
    b <= (instruction[31..26] == lit(18, width: 6))
    bc <= (bp_bc_en & (instruction[31..26] == lit(16, width: 6)))
    bclr <= ((bp_bclr_en & (instruction[31..26] == lit(19, width: 6))) & (instruction[10..1] == lit(16, width: 10)))
    bcctr <= ((bp_bcctr_en & (instruction[31..26] == lit(19, width: 6))) & (instruction[10..1] == lit(0x210, width: 10)))
    bctar <= ((bp_bcctr_en & (instruction[31..26] == lit(19, width: 6))) & (instruction[10..1] == lit(0x230, width: 10)))
    br_val <= ((((b | bc) | bclr) | bcctr) | bctar)
    bo <= instruction[25..21]
    _hint_val_1 = ((((bo[4] == lit(0, width: 1)) & (bo[2] == lit(1, width: 1))) & (bo[1] == lit(1, width: 1))) | (((bo[4] == lit(1, width: 1)) & (bo[2] == lit(0, width: 1))) & (bo[3] == lit(1, width: 1))))
    hint_val <= ((bo[4] & bo[2]) | (bp_sw_en & _hint_val_1))
    hint <= ((bo[4] & bo[2]) | bo[0])
    branch_decode <= cat(br_val, (b | to_uc), ((br_val & hint_val) | fuse_val), hint)
    cmpi <= (instruction[31..26] == lit(11, width: 6))
    cmpli <= (instruction[31..26] == lit(10, width: 6))
    cmp <= ((instruction[31..26] == lit(31, width: 6)) & (instruction[10..1] == lit(0, width: 10)))
    cmpl <= ((instruction[31..26] == lit(31, width: 6)) & (instruction[10..1] == lit(32, width: 10)))
    bf <= instruction[25..23]
    next_bc <= (instruction_next[31..26] == lit(16, width: 6))
    next_bclr <= ((instruction_next[31..26] == lit(19, width: 6)) & (instruction_next[10..1] == lit(16, width: 10)))
    next_bcctr <= ((instruction_next[31..26] == lit(19, width: 6)) & (instruction_next[10..1] == lit(0x210, width: 10)))
    next_bctar <= ((instruction_next[31..26] == lit(19, width: 6)) & (instruction_next[10..1] == lit(0x230, width: 10)))
    next_bi <= instruction_next[20..18]
    next_ctr <= (instruction_next[23] == lit(0, width: 1))
    _fuse_val_2 = (((cmpi | cmpli) & ((next_bc | next_bcctr) | ((next_bclr | next_bctar) & (~next_ctr)))) | ((cmp | cmpl) & (next_bc & (~next_ctr))))
    fuse_val <= ((bf == next_bi) & _fuse_val_2)
    core64 <= lit(1, width: 1)
    _to_uc_3 = (((self.MICROCODE_PT_11_11 | self.MICROCODE_PT_10_10) | self.MICROCODE_PT_9_9) | self.MICROCODE_PT_8_8)
    _to_uc_4 = ((((_to_uc_3 | self.MICROCODE_PT_7_7) | self.MICROCODE_PT_6_6) | self.MICROCODE_PT_5_5) | self.MICROCODE_PT_4_4)
    to_uc <= ((((_to_uc_4 | self.MICROCODE_PT_3_3) | self.MICROCODE_PT_2_2) | self.MICROCODE_PT_1_1) | self.MICROCODE_PT_0_0)
    self.MICROCODE_PT_0_0 <= (cat(instruction[31], instruction[30], instruction[29], instruction[28], instruction[27]) == lit(23, width: 5))
    self.MICROCODE_PT_1_1 <= (cat(instruction[31], instruction[30], instruction[28], instruction[26]) == lit(9, width: 4))
    self.MICROCODE_PT_2_2 <= (cat(instruction[31], instruction[29], instruction[28], instruction[26]) == lit(9, width: 4))
    _microcode_pt_3_3_5 = cat(
      core64, instruction[31], instruction[30], instruction[29], instruction[28], instruction[27],
      instruction[26], instruction[1], instruction[0]
    )
    self.MICROCODE_PT_3_3 <= (_microcode_pt_3_3_5 == lit(0x1e9, width: 9))
    _microcode_pt_4_4_6 = cat(
      instruction[31], instruction[30], instruction[29], instruction[28], instruction[27],
      instruction[26], instruction[9], instruction[8], instruction[6], instruction[5], instruction[4],
      instruction[3], instruction[2], instruction[1]
    )
    self.MICROCODE_PT_4_4 <= (_microcode_pt_4_4_6 == lit(0x1f37, width: 14))
    _microcode_pt_5_5_7 = cat(
      instruction[31], instruction[30], instruction[29], instruction[28], instruction[27],
      instruction[26], instruction[10], instruction[8], instruction[6], instruction[5],
      instruction[4], instruction[3], instruction[2], instruction[1]
    )
    self.MICROCODE_PT_5_5 <= (_microcode_pt_5_5_7 == lit(0x1f37, width: 14))
    _microcode_pt_6_6_8 = cat(
      instruction[31], instruction[30], instruction[29], instruction[28], instruction[27],
      instruction[26], instruction[10], instruction[9], instruction[6], instruction[5],
      instruction[4], instruction[3], instruction[2], instruction[1]
    )
    self.MICROCODE_PT_6_6 <= (_microcode_pt_6_6_8 == lit(0x1f95, width: 14))
    _microcode_pt_7_7_9 = cat(
      core64, instruction[31], instruction[30], instruction[29], instruction[28], instruction[27],
      instruction[26], instruction[10], instruction[9], instruction[8], instruction[7],
      instruction[6], instruction[5], instruction[4], instruction[3], instruction[1]
    )
    self.MICROCODE_PT_7_7 <= (_microcode_pt_7_7_9 == lit(0xbe1b, width: 16))
    _microcode_pt_8_8_10 = cat(
      instruction[31], instruction[30], instruction[29], instruction[28], instruction[27],
      instruction[26], instruction[20], instruction[10], instruction[9], instruction[8],
      instruction[7], instruction[6], instruction[5], instruction[4], instruction[3], instruction[2],
      instruction[1]
    )
    self.MICROCODE_PT_8_8 <= (_microcode_pt_8_8_10 == lit(0xf813, width: 17))
    self.MICROCODE_PT_9_9 <= (_microcode_pt_7_7_9 == lit(0xbebb, width: 16))
    _microcode_pt_10_10_11 = cat(
      instruction[31], instruction[30], instruction[29], instruction[28], instruction[27],
      instruction[26], instruction[10], instruction[9], instruction[8], instruction[7],
      instruction[6], instruction[5], instruction[4], instruction[3], instruction[2], instruction[1]
    )
    self.MICROCODE_PT_10_10 <= (_microcode_pt_10_10_11 == lit(0x7e00, width: 16))
    self.MICROCODE_PT_11_11 <= (_microcode_pt_8_8_10 == lit(0xf890, width: 17))
    self.MICROCODE_PT <= cat(
      self.MICROCODE_PT_11_11, self.MICROCODE_PT_10_10, self.MICROCODE_PT_9_9, self.MICROCODE_PT_8_8,
      self.MICROCODE_PT_7_7, self.MICROCODE_PT_6_6, self.MICROCODE_PT_5_5, self.MICROCODE_PT_4_4,
      self.MICROCODE_PT_3_3, self.MICROCODE_PT_2_2, self.MICROCODE_PT_1_1, self.MICROCODE_PT_0_0
    )
  end
end
