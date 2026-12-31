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
# // *!****************************************************************
# // *! FILE NAME    :  tri_fu_mul_bthrow.vhdl
# // *! DESCRIPTION  :  Booth Decode
# // *!****************************************************************

# dev/verilog/trilib/tri_fu_mul_bthrow.v:36 (fixed configuration)
class TriFuMulBthrow < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_fu_mul_bthrow"
  end

  input :x, width: 54
  input :s_neg
  input :s_x
  input :s_x2
  output :hot_one
  output :q, width: 55

  wire :left, width: 55
  wire :unused
  wire :u00_x
  wire :u00_right
  wire :u00_left
  wire :u00_q
  wire :u01_x
  wire :u01_right
  wire :u01_left
  wire :u01_q
  wire :u02_x
  wire :u02_right
  wire :u02_left
  wire :u02_q
  wire :u03_x
  wire :u03_right
  wire :u03_left
  wire :u03_q
  wire :u04_x
  wire :u04_right
  wire :u04_left
  wire :u04_q
  wire :u05_x
  wire :u05_right
  wire :u05_left
  wire :u05_q
  wire :u06_x
  wire :u06_right
  wire :u06_left
  wire :u06_q
  wire :u07_x
  wire :u07_right
  wire :u07_left
  wire :u07_q
  wire :u08_x
  wire :u08_right
  wire :u08_left
  wire :u08_q
  wire :u09_x
  wire :u09_right
  wire :u09_left
  wire :u09_q
  wire :u10_x
  wire :u10_right
  wire :u10_left
  wire :u10_q
  wire :u11_x
  wire :u11_right
  wire :u11_left
  wire :u11_q
  wire :u12_x
  wire :u12_right
  wire :u12_left
  wire :u12_q
  wire :u13_x
  wire :u13_right
  wire :u13_left
  wire :u13_q
  wire :u14_x
  wire :u14_right
  wire :u14_left
  wire :u14_q
  wire :u15_x
  wire :u15_right
  wire :u15_left
  wire :u15_q
  wire :u16_x
  wire :u16_right
  wire :u16_left
  wire :u16_q
  wire :u17_x
  wire :u17_right
  wire :u17_left
  wire :u17_q
  wire :u18_x
  wire :u18_right
  wire :u18_left
  wire :u18_q
  wire :u19_x
  wire :u19_right
  wire :u19_left
  wire :u19_q
  wire :u20_x
  wire :u20_right
  wire :u20_left
  wire :u20_q
  wire :u21_x
  wire :u21_right
  wire :u21_left
  wire :u21_q
  wire :u22_x
  wire :u22_right
  wire :u22_left
  wire :u22_q
  wire :u23_x
  wire :u23_right
  wire :u23_left
  wire :u23_q
  wire :u24_x
  wire :u24_right
  wire :u24_left
  wire :u24_q
  wire :u25_x
  wire :u25_right
  wire :u25_left
  wire :u25_q
  wire :u26_x
  wire :u26_right
  wire :u26_left
  wire :u26_q
  wire :u27_x
  wire :u27_right
  wire :u27_left
  wire :u27_q
  wire :u28_x
  wire :u28_right
  wire :u28_left
  wire :u28_q
  wire :u29_x
  wire :u29_right
  wire :u29_left
  wire :u29_q
  wire :u30_x
  wire :u30_right
  wire :u30_left
  wire :u30_q
  wire :u31_x
  wire :u31_right
  wire :u31_left
  wire :u31_q
  wire :u32_x
  wire :u32_right
  wire :u32_left
  wire :u32_q
  wire :u33_x
  wire :u33_right
  wire :u33_left
  wire :u33_q
  wire :u34_x
  wire :u34_right
  wire :u34_left
  wire :u34_q
  wire :u35_x
  wire :u35_right
  wire :u35_left
  wire :u35_q
  wire :u36_x
  wire :u36_right
  wire :u36_left
  wire :u36_q
  wire :u37_x
  wire :u37_right
  wire :u37_left
  wire :u37_q
  wire :u38_x
  wire :u38_right
  wire :u38_left
  wire :u38_q
  wire :u39_x
  wire :u39_right
  wire :u39_left
  wire :u39_q
  wire :u40_x
  wire :u40_right
  wire :u40_left
  wire :u40_q
  wire :u41_x
  wire :u41_right
  wire :u41_left
  wire :u41_q
  wire :u42_x
  wire :u42_right
  wire :u42_left
  wire :u42_q
  wire :u43_x
  wire :u43_right
  wire :u43_left
  wire :u43_q
  wire :u44_x
  wire :u44_right
  wire :u44_left
  wire :u44_q
  wire :u45_x
  wire :u45_right
  wire :u45_left
  wire :u45_q
  wire :u46_x
  wire :u46_right
  wire :u46_left
  wire :u46_q
  wire :u47_x
  wire :u47_right
  wire :u47_left
  wire :u47_q
  wire :u48_x
  wire :u48_right
  wire :u48_left
  wire :u48_q
  wire :u49_x
  wire :u49_right
  wire :u49_left
  wire :u49_q
  wire :u50_x
  wire :u50_right
  wire :u50_left
  wire :u50_q
  wire :u51_x
  wire :u51_right
  wire :u51_left
  wire :u51_q
  wire :u52_x
  wire :u52_right
  wire :u52_left
  wire :u52_q
  wire :u53_x
  wire :u53_right
  wire :u53_left
  wire :u53_q
  wire :u54_x
  wire :u54_left
  wire :u54_q

  instance :u00, TriFuMulBthmux
  port :u00_x => [:u00, :x]
  port :s_neg => [:u00, :sneg]
  port :s_x => [:u00, :sx]
  port :s_x2 => [:u00, :sx2]
  port :u00_right => [:u00, :right]
  port [:u00, :left] => :u00_left
  port [:u00, :q] => :u00_q

  instance :u01, TriFuMulBthmux
  port :u01_x => [:u01, :x]
  port :s_neg => [:u01, :sneg]
  port :s_x => [:u01, :sx]
  port :s_x2 => [:u01, :sx2]
  port :u01_right => [:u01, :right]
  port [:u01, :left] => :u01_left
  port [:u01, :q] => :u01_q

  instance :u02, TriFuMulBthmux
  port :u02_x => [:u02, :x]
  port :s_neg => [:u02, :sneg]
  port :s_x => [:u02, :sx]
  port :s_x2 => [:u02, :sx2]
  port :u02_right => [:u02, :right]
  port [:u02, :left] => :u02_left
  port [:u02, :q] => :u02_q

  instance :u03, TriFuMulBthmux
  port :u03_x => [:u03, :x]
  port :s_neg => [:u03, :sneg]
  port :s_x => [:u03, :sx]
  port :s_x2 => [:u03, :sx2]
  port :u03_right => [:u03, :right]
  port [:u03, :left] => :u03_left
  port [:u03, :q] => :u03_q

  instance :u04, TriFuMulBthmux
  port :u04_x => [:u04, :x]
  port :s_neg => [:u04, :sneg]
  port :s_x => [:u04, :sx]
  port :s_x2 => [:u04, :sx2]
  port :u04_right => [:u04, :right]
  port [:u04, :left] => :u04_left
  port [:u04, :q] => :u04_q

  instance :u05, TriFuMulBthmux
  port :u05_x => [:u05, :x]
  port :s_neg => [:u05, :sneg]
  port :s_x => [:u05, :sx]
  port :s_x2 => [:u05, :sx2]
  port :u05_right => [:u05, :right]
  port [:u05, :left] => :u05_left
  port [:u05, :q] => :u05_q

  instance :u06, TriFuMulBthmux
  port :u06_x => [:u06, :x]
  port :s_neg => [:u06, :sneg]
  port :s_x => [:u06, :sx]
  port :s_x2 => [:u06, :sx2]
  port :u06_right => [:u06, :right]
  port [:u06, :left] => :u06_left
  port [:u06, :q] => :u06_q

  instance :u07, TriFuMulBthmux
  port :u07_x => [:u07, :x]
  port :s_neg => [:u07, :sneg]
  port :s_x => [:u07, :sx]
  port :s_x2 => [:u07, :sx2]
  port :u07_right => [:u07, :right]
  port [:u07, :left] => :u07_left
  port [:u07, :q] => :u07_q

  instance :u08, TriFuMulBthmux
  port :u08_x => [:u08, :x]
  port :s_neg => [:u08, :sneg]
  port :s_x => [:u08, :sx]
  port :s_x2 => [:u08, :sx2]
  port :u08_right => [:u08, :right]
  port [:u08, :left] => :u08_left
  port [:u08, :q] => :u08_q

  instance :u09, TriFuMulBthmux
  port :u09_x => [:u09, :x]
  port :s_neg => [:u09, :sneg]
  port :s_x => [:u09, :sx]
  port :s_x2 => [:u09, :sx2]
  port :u09_right => [:u09, :right]
  port [:u09, :left] => :u09_left
  port [:u09, :q] => :u09_q

  instance :u10, TriFuMulBthmux
  port :u10_x => [:u10, :x]
  port :s_neg => [:u10, :sneg]
  port :s_x => [:u10, :sx]
  port :s_x2 => [:u10, :sx2]
  port :u10_right => [:u10, :right]
  port [:u10, :left] => :u10_left
  port [:u10, :q] => :u10_q

  instance :u11, TriFuMulBthmux
  port :u11_x => [:u11, :x]
  port :s_neg => [:u11, :sneg]
  port :s_x => [:u11, :sx]
  port :s_x2 => [:u11, :sx2]
  port :u11_right => [:u11, :right]
  port [:u11, :left] => :u11_left
  port [:u11, :q] => :u11_q

  instance :u12, TriFuMulBthmux
  port :u12_x => [:u12, :x]
  port :s_neg => [:u12, :sneg]
  port :s_x => [:u12, :sx]
  port :s_x2 => [:u12, :sx2]
  port :u12_right => [:u12, :right]
  port [:u12, :left] => :u12_left
  port [:u12, :q] => :u12_q

  instance :u13, TriFuMulBthmux
  port :u13_x => [:u13, :x]
  port :s_neg => [:u13, :sneg]
  port :s_x => [:u13, :sx]
  port :s_x2 => [:u13, :sx2]
  port :u13_right => [:u13, :right]
  port [:u13, :left] => :u13_left
  port [:u13, :q] => :u13_q

  instance :u14, TriFuMulBthmux
  port :u14_x => [:u14, :x]
  port :s_neg => [:u14, :sneg]
  port :s_x => [:u14, :sx]
  port :s_x2 => [:u14, :sx2]
  port :u14_right => [:u14, :right]
  port [:u14, :left] => :u14_left
  port [:u14, :q] => :u14_q

  instance :u15, TriFuMulBthmux
  port :u15_x => [:u15, :x]
  port :s_neg => [:u15, :sneg]
  port :s_x => [:u15, :sx]
  port :s_x2 => [:u15, :sx2]
  port :u15_right => [:u15, :right]
  port [:u15, :left] => :u15_left
  port [:u15, :q] => :u15_q

  instance :u16, TriFuMulBthmux
  port :u16_x => [:u16, :x]
  port :s_neg => [:u16, :sneg]
  port :s_x => [:u16, :sx]
  port :s_x2 => [:u16, :sx2]
  port :u16_right => [:u16, :right]
  port [:u16, :left] => :u16_left
  port [:u16, :q] => :u16_q

  instance :u17, TriFuMulBthmux
  port :u17_x => [:u17, :x]
  port :s_neg => [:u17, :sneg]
  port :s_x => [:u17, :sx]
  port :s_x2 => [:u17, :sx2]
  port :u17_right => [:u17, :right]
  port [:u17, :left] => :u17_left
  port [:u17, :q] => :u17_q

  instance :u18, TriFuMulBthmux
  port :u18_x => [:u18, :x]
  port :s_neg => [:u18, :sneg]
  port :s_x => [:u18, :sx]
  port :s_x2 => [:u18, :sx2]
  port :u18_right => [:u18, :right]
  port [:u18, :left] => :u18_left
  port [:u18, :q] => :u18_q

  instance :u19, TriFuMulBthmux
  port :u19_x => [:u19, :x]
  port :s_neg => [:u19, :sneg]
  port :s_x => [:u19, :sx]
  port :s_x2 => [:u19, :sx2]
  port :u19_right => [:u19, :right]
  port [:u19, :left] => :u19_left
  port [:u19, :q] => :u19_q

  instance :u20, TriFuMulBthmux
  port :u20_x => [:u20, :x]
  port :s_neg => [:u20, :sneg]
  port :s_x => [:u20, :sx]
  port :s_x2 => [:u20, :sx2]
  port :u20_right => [:u20, :right]
  port [:u20, :left] => :u20_left
  port [:u20, :q] => :u20_q

  instance :u21, TriFuMulBthmux
  port :u21_x => [:u21, :x]
  port :s_neg => [:u21, :sneg]
  port :s_x => [:u21, :sx]
  port :s_x2 => [:u21, :sx2]
  port :u21_right => [:u21, :right]
  port [:u21, :left] => :u21_left
  port [:u21, :q] => :u21_q

  instance :u22, TriFuMulBthmux
  port :u22_x => [:u22, :x]
  port :s_neg => [:u22, :sneg]
  port :s_x => [:u22, :sx]
  port :s_x2 => [:u22, :sx2]
  port :u22_right => [:u22, :right]
  port [:u22, :left] => :u22_left
  port [:u22, :q] => :u22_q

  instance :u23, TriFuMulBthmux
  port :u23_x => [:u23, :x]
  port :s_neg => [:u23, :sneg]
  port :s_x => [:u23, :sx]
  port :s_x2 => [:u23, :sx2]
  port :u23_right => [:u23, :right]
  port [:u23, :left] => :u23_left
  port [:u23, :q] => :u23_q

  instance :u24, TriFuMulBthmux
  port :u24_x => [:u24, :x]
  port :s_neg => [:u24, :sneg]
  port :s_x => [:u24, :sx]
  port :s_x2 => [:u24, :sx2]
  port :u24_right => [:u24, :right]
  port [:u24, :left] => :u24_left
  port [:u24, :q] => :u24_q

  instance :u25, TriFuMulBthmux
  port :u25_x => [:u25, :x]
  port :s_neg => [:u25, :sneg]
  port :s_x => [:u25, :sx]
  port :s_x2 => [:u25, :sx2]
  port :u25_right => [:u25, :right]
  port [:u25, :left] => :u25_left
  port [:u25, :q] => :u25_q

  instance :u26, TriFuMulBthmux
  port :u26_x => [:u26, :x]
  port :s_neg => [:u26, :sneg]
  port :s_x => [:u26, :sx]
  port :s_x2 => [:u26, :sx2]
  port :u26_right => [:u26, :right]
  port [:u26, :left] => :u26_left
  port [:u26, :q] => :u26_q

  instance :u27, TriFuMulBthmux
  port :u27_x => [:u27, :x]
  port :s_neg => [:u27, :sneg]
  port :s_x => [:u27, :sx]
  port :s_x2 => [:u27, :sx2]
  port :u27_right => [:u27, :right]
  port [:u27, :left] => :u27_left
  port [:u27, :q] => :u27_q

  instance :u28, TriFuMulBthmux
  port :u28_x => [:u28, :x]
  port :s_neg => [:u28, :sneg]
  port :s_x => [:u28, :sx]
  port :s_x2 => [:u28, :sx2]
  port :u28_right => [:u28, :right]
  port [:u28, :left] => :u28_left
  port [:u28, :q] => :u28_q

  instance :u29, TriFuMulBthmux
  port :u29_x => [:u29, :x]
  port :s_neg => [:u29, :sneg]
  port :s_x => [:u29, :sx]
  port :s_x2 => [:u29, :sx2]
  port :u29_right => [:u29, :right]
  port [:u29, :left] => :u29_left
  port [:u29, :q] => :u29_q

  instance :u30, TriFuMulBthmux
  port :u30_x => [:u30, :x]
  port :s_neg => [:u30, :sneg]
  port :s_x => [:u30, :sx]
  port :s_x2 => [:u30, :sx2]
  port :u30_right => [:u30, :right]
  port [:u30, :left] => :u30_left
  port [:u30, :q] => :u30_q

  instance :u31, TriFuMulBthmux
  port :u31_x => [:u31, :x]
  port :s_neg => [:u31, :sneg]
  port :s_x => [:u31, :sx]
  port :s_x2 => [:u31, :sx2]
  port :u31_right => [:u31, :right]
  port [:u31, :left] => :u31_left
  port [:u31, :q] => :u31_q

  instance :u32, TriFuMulBthmux
  port :u32_x => [:u32, :x]
  port :s_neg => [:u32, :sneg]
  port :s_x => [:u32, :sx]
  port :s_x2 => [:u32, :sx2]
  port :u32_right => [:u32, :right]
  port [:u32, :left] => :u32_left
  port [:u32, :q] => :u32_q

  instance :u33, TriFuMulBthmux
  port :u33_x => [:u33, :x]
  port :s_neg => [:u33, :sneg]
  port :s_x => [:u33, :sx]
  port :s_x2 => [:u33, :sx2]
  port :u33_right => [:u33, :right]
  port [:u33, :left] => :u33_left
  port [:u33, :q] => :u33_q

  instance :u34, TriFuMulBthmux
  port :u34_x => [:u34, :x]
  port :s_neg => [:u34, :sneg]
  port :s_x => [:u34, :sx]
  port :s_x2 => [:u34, :sx2]
  port :u34_right => [:u34, :right]
  port [:u34, :left] => :u34_left
  port [:u34, :q] => :u34_q

  instance :u35, TriFuMulBthmux
  port :u35_x => [:u35, :x]
  port :s_neg => [:u35, :sneg]
  port :s_x => [:u35, :sx]
  port :s_x2 => [:u35, :sx2]
  port :u35_right => [:u35, :right]
  port [:u35, :left] => :u35_left
  port [:u35, :q] => :u35_q

  instance :u36, TriFuMulBthmux
  port :u36_x => [:u36, :x]
  port :s_neg => [:u36, :sneg]
  port :s_x => [:u36, :sx]
  port :s_x2 => [:u36, :sx2]
  port :u36_right => [:u36, :right]
  port [:u36, :left] => :u36_left
  port [:u36, :q] => :u36_q

  instance :u37, TriFuMulBthmux
  port :u37_x => [:u37, :x]
  port :s_neg => [:u37, :sneg]
  port :s_x => [:u37, :sx]
  port :s_x2 => [:u37, :sx2]
  port :u37_right => [:u37, :right]
  port [:u37, :left] => :u37_left
  port [:u37, :q] => :u37_q

  instance :u38, TriFuMulBthmux
  port :u38_x => [:u38, :x]
  port :s_neg => [:u38, :sneg]
  port :s_x => [:u38, :sx]
  port :s_x2 => [:u38, :sx2]
  port :u38_right => [:u38, :right]
  port [:u38, :left] => :u38_left
  port [:u38, :q] => :u38_q

  instance :u39, TriFuMulBthmux
  port :u39_x => [:u39, :x]
  port :s_neg => [:u39, :sneg]
  port :s_x => [:u39, :sx]
  port :s_x2 => [:u39, :sx2]
  port :u39_right => [:u39, :right]
  port [:u39, :left] => :u39_left
  port [:u39, :q] => :u39_q

  instance :u40, TriFuMulBthmux
  port :u40_x => [:u40, :x]
  port :s_neg => [:u40, :sneg]
  port :s_x => [:u40, :sx]
  port :s_x2 => [:u40, :sx2]
  port :u40_right => [:u40, :right]
  port [:u40, :left] => :u40_left
  port [:u40, :q] => :u40_q

  instance :u41, TriFuMulBthmux
  port :u41_x => [:u41, :x]
  port :s_neg => [:u41, :sneg]
  port :s_x => [:u41, :sx]
  port :s_x2 => [:u41, :sx2]
  port :u41_right => [:u41, :right]
  port [:u41, :left] => :u41_left
  port [:u41, :q] => :u41_q

  instance :u42, TriFuMulBthmux
  port :u42_x => [:u42, :x]
  port :s_neg => [:u42, :sneg]
  port :s_x => [:u42, :sx]
  port :s_x2 => [:u42, :sx2]
  port :u42_right => [:u42, :right]
  port [:u42, :left] => :u42_left
  port [:u42, :q] => :u42_q

  instance :u43, TriFuMulBthmux
  port :u43_x => [:u43, :x]
  port :s_neg => [:u43, :sneg]
  port :s_x => [:u43, :sx]
  port :s_x2 => [:u43, :sx2]
  port :u43_right => [:u43, :right]
  port [:u43, :left] => :u43_left
  port [:u43, :q] => :u43_q

  instance :u44, TriFuMulBthmux
  port :u44_x => [:u44, :x]
  port :s_neg => [:u44, :sneg]
  port :s_x => [:u44, :sx]
  port :s_x2 => [:u44, :sx2]
  port :u44_right => [:u44, :right]
  port [:u44, :left] => :u44_left
  port [:u44, :q] => :u44_q

  instance :u45, TriFuMulBthmux
  port :u45_x => [:u45, :x]
  port :s_neg => [:u45, :sneg]
  port :s_x => [:u45, :sx]
  port :s_x2 => [:u45, :sx2]
  port :u45_right => [:u45, :right]
  port [:u45, :left] => :u45_left
  port [:u45, :q] => :u45_q

  instance :u46, TriFuMulBthmux
  port :u46_x => [:u46, :x]
  port :s_neg => [:u46, :sneg]
  port :s_x => [:u46, :sx]
  port :s_x2 => [:u46, :sx2]
  port :u46_right => [:u46, :right]
  port [:u46, :left] => :u46_left
  port [:u46, :q] => :u46_q

  instance :u47, TriFuMulBthmux
  port :u47_x => [:u47, :x]
  port :s_neg => [:u47, :sneg]
  port :s_x => [:u47, :sx]
  port :s_x2 => [:u47, :sx2]
  port :u47_right => [:u47, :right]
  port [:u47, :left] => :u47_left
  port [:u47, :q] => :u47_q

  instance :u48, TriFuMulBthmux
  port :u48_x => [:u48, :x]
  port :s_neg => [:u48, :sneg]
  port :s_x => [:u48, :sx]
  port :s_x2 => [:u48, :sx2]
  port :u48_right => [:u48, :right]
  port [:u48, :left] => :u48_left
  port [:u48, :q] => :u48_q

  instance :u49, TriFuMulBthmux
  port :u49_x => [:u49, :x]
  port :s_neg => [:u49, :sneg]
  port :s_x => [:u49, :sx]
  port :s_x2 => [:u49, :sx2]
  port :u49_right => [:u49, :right]
  port [:u49, :left] => :u49_left
  port [:u49, :q] => :u49_q

  instance :u50, TriFuMulBthmux
  port :u50_x => [:u50, :x]
  port :s_neg => [:u50, :sneg]
  port :s_x => [:u50, :sx]
  port :s_x2 => [:u50, :sx2]
  port :u50_right => [:u50, :right]
  port [:u50, :left] => :u50_left
  port [:u50, :q] => :u50_q

  instance :u51, TriFuMulBthmux
  port :u51_x => [:u51, :x]
  port :s_neg => [:u51, :sneg]
  port :s_x => [:u51, :sx]
  port :s_x2 => [:u51, :sx2]
  port :u51_right => [:u51, :right]
  port [:u51, :left] => :u51_left
  port [:u51, :q] => :u51_q

  instance :u52, TriFuMulBthmux
  port :u52_x => [:u52, :x]
  port :s_neg => [:u52, :sneg]
  port :s_x => [:u52, :sx]
  port :s_x2 => [:u52, :sx2]
  port :u52_right => [:u52, :right]
  port [:u52, :left] => :u52_left
  port [:u52, :q] => :u52_q

  instance :u53, TriFuMulBthmux
  port :u53_x => [:u53, :x]
  port :s_neg => [:u53, :sneg]
  port :s_x => [:u53, :sx]
  port :s_x2 => [:u53, :sx2]
  port :u53_right => [:u53, :right]
  port [:u53, :left] => :u53_left
  port [:u53, :q] => :u53_q

  instance :u54, TriFuMulBthmux
  port :u54_x => [:u54, :x]
  port :s_neg => [:u54, :sneg]
  port :s_x => [:u54, :sx]
  port :s_x2 => [:u54, :sx2]
  port :s_neg => [:u54, :right]
  port [:u54, :left] => :u54_left
  port [:u54, :q] => :u54_q

  behavior do
    unused <= u00_left
    hot_one <= (s_neg & (s_x | s_x2))
    u00_x <= lit(0, width: 1)
    u00_right <= u01_left
    u01_x <= x[53]
    u01_right <= u02_left
    u02_x <= x[52]
    u02_right <= u03_left
    u03_x <= x[51]
    u03_right <= u04_left
    u04_x <= x[50]
    u04_right <= u05_left
    u05_x <= x[49]
    u05_right <= u06_left
    u06_x <= x[48]
    u06_right <= u07_left
    u07_x <= x[47]
    u07_right <= u08_left
    u08_x <= x[46]
    u08_right <= u09_left
    u09_x <= x[45]
    u09_right <= u10_left
    u10_x <= x[44]
    u10_right <= u11_left
    u11_x <= x[43]
    u11_right <= u12_left
    u12_x <= x[42]
    u12_right <= u13_left
    u13_x <= x[41]
    u13_right <= u14_left
    u14_x <= x[40]
    u14_right <= u15_left
    u15_x <= x[39]
    u15_right <= u16_left
    u16_x <= x[38]
    u16_right <= u17_left
    u17_x <= x[37]
    u17_right <= u18_left
    u18_x <= x[36]
    u18_right <= u19_left
    u19_x <= x[35]
    u19_right <= u20_left
    u20_x <= x[34]
    u20_right <= u21_left
    u21_x <= x[33]
    u21_right <= u22_left
    u22_x <= x[32]
    u22_right <= u23_left
    u23_x <= x[31]
    u23_right <= u24_left
    u24_x <= x[30]
    u24_right <= u25_left
    u25_x <= x[29]
    u25_right <= u26_left
    u26_x <= x[28]
    u26_right <= u27_left
    u27_x <= x[27]
    u27_right <= u28_left
    u28_x <= x[26]
    u28_right <= u29_left
    u29_x <= x[25]
    u29_right <= u30_left
    u30_x <= x[24]
    u30_right <= u31_left
    u31_x <= x[23]
    u31_right <= u32_left
    u32_x <= x[22]
    u32_right <= u33_left
    u33_x <= x[21]
    u33_right <= u34_left
    u34_x <= x[20]
    u34_right <= u35_left
    u35_x <= x[19]
    u35_right <= u36_left
    u36_x <= x[18]
    u36_right <= u37_left
    u37_x <= x[17]
    u37_right <= u38_left
    u38_x <= x[16]
    u38_right <= u39_left
    u39_x <= x[15]
    u39_right <= u40_left
    u40_x <= x[14]
    u40_right <= u41_left
    u41_x <= x[13]
    u41_right <= u42_left
    u42_x <= x[12]
    u42_right <= u43_left
    u43_x <= x[11]
    u43_right <= u44_left
    u44_x <= x[10]
    u44_right <= u45_left
    u45_x <= x[9]
    u45_right <= u46_left
    u46_x <= x[8]
    u46_right <= u47_left
    u47_x <= x[7]
    u47_right <= u48_left
    u48_x <= x[6]
    u48_right <= u49_left
    u49_x <= x[5]
    u49_right <= u50_left
    u50_x <= x[4]
    u50_right <= u51_left
    u51_x <= x[3]
    u51_right <= u52_left
    u52_x <= x[2]
    u52_right <= u53_left
    u53_x <= x[1]
    u53_right <= u54_left
    u54_x <= x[0]
    left <= cat(
      u00_left, u01_left, u02_left, u03_left, u04_left, u05_left, u06_left, u07_left, u08_left,
      u09_left, u10_left, u11_left, u12_left, u13_left, u14_left, u15_left, u16_left, u17_left,
      u18_left, u19_left, u20_left, u21_left, u22_left, u23_left, u24_left, u25_left, u26_left,
      u27_left, u28_left, u29_left, u30_left, u31_left, u32_left, u33_left, u34_left, u35_left,
      u36_left, u37_left, u38_left, u39_left, u40_left, u41_left, u42_left, u43_left, u44_left,
      u45_left, u46_left, u47_left, u48_left, u49_left, u50_left, u51_left, u52_left, u53_left,
      u54_left
    )
    q <= cat(
      u00_q, u01_q, u02_q, u03_q, u04_q, u05_q, u06_q, u07_q, u08_q, u09_q, u10_q, u11_q, u12_q,
      u13_q, u14_q, u15_q, u16_q, u17_q, u18_q, u19_q, u20_q, u21_q, u22_q, u23_q, u24_q, u25_q,
      u26_q, u27_q, u28_q, u29_q, u30_q, u31_q, u32_q, u33_q, u34_q, u35_q, u36_q, u37_q, u38_q,
      u39_q, u40_q, u41_q, u42_q, u43_q, u44_q, u45_q, u46_q, u47_q, u48_q, u49_q, u50_q, u51_q,
      u52_q, u53_q, u54_q
    )
  end
end
