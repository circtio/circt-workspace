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
# // job was run on Tue Mar 29 10:19:33 2011
#
# //***************************************************************************************************
# //*
# //* TITLE:
# //*
# //* NAME: rv_decode.vhdl
# //*
# //***************************************************************************************************

# dev/verilog/work/rv_decode.v:41 (fixed configuration)
class RvDecode < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_decode"
  end

  input :instr, width: 32
  output :is_brick
  output :brick_cycles, width: 3

  wire :RV_INSTRUCTION_DECODER_PT, width: 8
  wire :instr_0_5, width: 6
  wire :instr_21_31, width: 11
  wire :unused
  wire :RV_INSTRUCTION_DECODER_PT_0_0
  wire :RV_INSTRUCTION_DECODER_PT_1_1
  wire :RV_INSTRUCTION_DECODER_PT_2_2
  wire :RV_INSTRUCTION_DECODER_PT_3_3
  wire :RV_INSTRUCTION_DECODER_PT_4_4
  wire :RV_INSTRUCTION_DECODER_PT_5_5
  wire :RV_INSTRUCTION_DECODER_PT_6_6
  wire :RV_INSTRUCTION_DECODER_PT_7_7
  wire :brick_cycles_0_0
  wire :brick_cycles_1_1

  behavior do
    unused <= (reduce_or(instr[25..11]) | instr_21_31[0])
    instr_0_5 <= instr[31..26]
    instr_21_31 <= instr[10..0]
    _is_brick_1 = ((self.RV_INSTRUCTION_DECODER_PT_7_7 | self.RV_INSTRUCTION_DECODER_PT_6_6) | self.RV_INSTRUCTION_DECODER_PT_5_5)
    _is_brick_2 = (((_is_brick_1 | self.RV_INSTRUCTION_DECODER_PT_4_4) | self.RV_INSTRUCTION_DECODER_PT_3_3) | self.RV_INSTRUCTION_DECODER_PT_2_2)
    is_brick <= ((_is_brick_2 | self.RV_INSTRUCTION_DECODER_PT_1_1) | self.RV_INSTRUCTION_DECODER_PT_0_0)
    self.RV_INSTRUCTION_DECODER_PT_0_0 <= (cat(instr_0_5[5], instr_0_5[4], instr_0_5[3], instr_0_5[2], instr_0_5[1], instr_0_5[0]) == lit(7, width: 6))
    _rv_instruction_decoder_pt_1_1_3 = cat(
      instr_0_5[5], instr_0_5[4], instr_0_5[3], instr_0_5[2], instr_0_5[1], instr_0_5[0],
      instr_21_31[9], instr_21_31[8], instr_21_31[6], instr_21_31[5], instr_21_31[4], instr_21_31[3],
      instr_21_31[2], instr_21_31[1]
    )
    self.RV_INSTRUCTION_DECODER_PT_1_1 <= (_rv_instruction_decoder_pt_1_1_3 == lit(0x1f09, width: 14))
    _rv_instruction_decoder_pt_2_2_4 = cat(
      instr_0_5[5], instr_0_5[4], instr_0_5[3], instr_0_5[2], instr_0_5[1], instr_0_5[0],
      instr_21_31[10], instr_21_31[9], instr_21_31[7], instr_21_31[6], instr_21_31[5], instr_21_31[4],
      instr_21_31[3], instr_21_31[2], instr_21_31[1]
    )
    self.RV_INSTRUCTION_DECODER_PT_2_2 <= (_rv_instruction_decoder_pt_2_2_4 == lit(0x3e54, width: 15))
    _rv_instruction_decoder_pt_3_3_5 = cat(
      instr_0_5[5], instr_0_5[4], instr_0_5[3], instr_0_5[2], instr_0_5[1], instr_0_5[0],
      instr_21_31[10], instr_21_31[9], instr_21_31[8], instr_21_31[5], instr_21_31[4], instr_21_31[3],
      instr_21_31[2], instr_21_31[1]
    )
    self.RV_INSTRUCTION_DECODER_PT_3_3 <= (_rv_instruction_decoder_pt_3_3_5 == lit(0x1f14, width: 14))
    _rv_instruction_decoder_pt_4_4_6 = cat(
      instr_0_5[5], instr_0_5[4], instr_0_5[3], instr_0_5[2], instr_0_5[1], instr_0_5[0],
      instr_21_31[10], instr_21_31[9], instr_21_31[8], instr_21_31[7], instr_21_31[6], instr_21_31[5],
      instr_21_31[4], instr_21_31[3], instr_21_31[2], instr_21_31[1]
    )
    self.RV_INSTRUCTION_DECODER_PT_4_4 <= (_rv_instruction_decoder_pt_4_4_6 == lit(0x7ce9, width: 16))
    self.RV_INSTRUCTION_DECODER_PT_5_5 <= (_rv_instruction_decoder_pt_4_4_6 == lit(0x7ee9, width: 16))
    _rv_instruction_decoder_pt_6_6_7 = cat(
      instr_0_5[5], instr_0_5[4], instr_0_5[3], instr_0_5[2], instr_0_5[1], instr_0_5[0],
      instr_21_31[10], instr_21_31[9], instr_21_31[8], instr_21_31[7], instr_21_31[5], instr_21_31[4],
      instr_21_31[3], instr_21_31[2], instr_21_31[1]
    )
    self.RV_INSTRUCTION_DECODER_PT_6_6 <= (_rv_instruction_decoder_pt_6_6_7 == lit(0x3e46, width: 15))
    self.RV_INSTRUCTION_DECODER_PT_7_7 <= (_rv_instruction_decoder_pt_4_4_6 == lit(0x7f33, width: 16))
    self.RV_INSTRUCTION_DECODER_PT <= cat(
      self.RV_INSTRUCTION_DECODER_PT_7_7, self.RV_INSTRUCTION_DECODER_PT_6_6,
      self.RV_INSTRUCTION_DECODER_PT_5_5, self.RV_INSTRUCTION_DECODER_PT_4_4,
      self.RV_INSTRUCTION_DECODER_PT_3_3, self.RV_INSTRUCTION_DECODER_PT_2_2,
      self.RV_INSTRUCTION_DECODER_PT_1_1, self.RV_INSTRUCTION_DECODER_PT_0_0
    )
    brick_cycles_0_0 <= self.RV_INSTRUCTION_DECODER_PT_4_4
    brick_cycles_1_1 <= (self.RV_INSTRUCTION_DECODER_PT_5_5 | self.RV_INSTRUCTION_DECODER_PT_1_1)
    brick_cycles <= cat(lit(0, width: 1), brick_cycles_1_1, brick_cycles_0_0)
  end
end
