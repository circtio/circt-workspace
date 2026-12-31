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
# //  Description:  XU Multiplier Top
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_mult_boothrow.v:35 (fixed configuration)
class TriStMultBoothrow < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_mult_boothrow"
  end

  input :s_neg
  input :s_x
  input :s_x2
  input :sign_bit_adj
  input :x, width: 32
  output :q, width: 33
  output :hot_one

  wire :left, width: 32
  wire :u00_right
  wire :u00_q
  wire :u00_vd
  wire :u00_gd
  wire :u01_x
  wire :u01_right
  wire :u01_left
  wire :u01_q
  wire :u01_vd
  wire :u01_gd
  wire :u02_x
  wire :u02_right
  wire :u02_left
  wire :u02_q
  wire :u02_vd
  wire :u02_gd
  wire :u03_x
  wire :u03_right
  wire :u03_left
  wire :u03_q
  wire :u03_vd
  wire :u03_gd
  wire :u04_x
  wire :u04_right
  wire :u04_left
  wire :u04_q
  wire :u04_vd
  wire :u04_gd
  wire :u05_x
  wire :u05_right
  wire :u05_left
  wire :u05_q
  wire :u05_vd
  wire :u05_gd
  wire :u06_x
  wire :u06_right
  wire :u06_left
  wire :u06_q
  wire :u06_vd
  wire :u06_gd
  wire :u07_x
  wire :u07_right
  wire :u07_left
  wire :u07_q
  wire :u07_vd
  wire :u07_gd
  wire :u08_x
  wire :u08_right
  wire :u08_left
  wire :u08_q
  wire :u08_vd
  wire :u08_gd
  wire :u09_x
  wire :u09_right
  wire :u09_left
  wire :u09_q
  wire :u09_vd
  wire :u09_gd
  wire :u10_x
  wire :u10_right
  wire :u10_left
  wire :u10_q
  wire :u10_vd
  wire :u10_gd
  wire :u11_x
  wire :u11_right
  wire :u11_left
  wire :u11_q
  wire :u11_vd
  wire :u11_gd
  wire :u12_x
  wire :u12_right
  wire :u12_left
  wire :u12_q
  wire :u12_vd
  wire :u12_gd
  wire :u13_x
  wire :u13_right
  wire :u13_left
  wire :u13_q
  wire :u13_vd
  wire :u13_gd
  wire :u14_x
  wire :u14_right
  wire :u14_left
  wire :u14_q
  wire :u14_vd
  wire :u14_gd
  wire :u15_x
  wire :u15_right
  wire :u15_left
  wire :u15_q
  wire :u15_vd
  wire :u15_gd
  wire :u16_x
  wire :u16_right
  wire :u16_left
  wire :u16_q
  wire :u16_vd
  wire :u16_gd
  wire :u17_x
  wire :u17_right
  wire :u17_left
  wire :u17_q
  wire :u17_vd
  wire :u17_gd
  wire :u18_x
  wire :u18_right
  wire :u18_left
  wire :u18_q
  wire :u18_vd
  wire :u18_gd
  wire :u19_x
  wire :u19_right
  wire :u19_left
  wire :u19_q
  wire :u19_vd
  wire :u19_gd
  wire :u20_x
  wire :u20_right
  wire :u20_left
  wire :u20_q
  wire :u20_vd
  wire :u20_gd
  wire :u21_x
  wire :u21_right
  wire :u21_left
  wire :u21_q
  wire :u21_vd
  wire :u21_gd
  wire :u22_x
  wire :u22_right
  wire :u22_left
  wire :u22_q
  wire :u22_vd
  wire :u22_gd
  wire :u23_x
  wire :u23_right
  wire :u23_left
  wire :u23_q
  wire :u23_vd
  wire :u23_gd
  wire :u24_x
  wire :u24_right
  wire :u24_left
  wire :u24_q
  wire :u24_vd
  wire :u24_gd
  wire :u25_x
  wire :u25_right
  wire :u25_left
  wire :u25_q
  wire :u25_vd
  wire :u25_gd
  wire :u26_x
  wire :u26_right
  wire :u26_left
  wire :u26_q
  wire :u26_vd
  wire :u26_gd
  wire :u27_x
  wire :u27_right
  wire :u27_left
  wire :u27_q
  wire :u27_vd
  wire :u27_gd
  wire :u28_x
  wire :u28_right
  wire :u28_left
  wire :u28_q
  wire :u28_vd
  wire :u28_gd
  wire :u29_x
  wire :u29_right
  wire :u29_left
  wire :u29_q
  wire :u29_vd
  wire :u29_gd
  wire :u30_x
  wire :u30_right
  wire :u30_left
  wire :u30_q
  wire :u30_vd
  wire :u30_gd
  wire :u31_x
  wire :u31_right
  wire :u31_left
  wire :u31_q
  wire :u31_vd
  wire :u31_gd
  wire :u32_x
  wire :u32_left
  wire :u32_q
  wire :u32_vd
  wire :u32_gd

  instance :u00, TriBthmx
  port :sign_bit_adj => [:u00, :x]
  port :s_neg => [:u00, :sneg]
  port :s_x => [:u00, :sx]
  port :s_x2 => [:u00, :sx2]
  port :u00_right => [:u00, :right]
  port [:u00, :q] => :u00_q
  port :u00_vd => [:u00, :vd]
  port :u00_gd => [:u00, :gd]

  instance :u01, TriBthmx
  port :u01_x => [:u01, :x]
  port :s_neg => [:u01, :sneg]
  port :s_x => [:u01, :sx]
  port :s_x2 => [:u01, :sx2]
  port :u01_right => [:u01, :right]
  port [:u01, :left] => :u01_left
  port [:u01, :q] => :u01_q
  port :u01_vd => [:u01, :vd]
  port :u01_gd => [:u01, :gd]

  instance :u02, TriBthmx
  port :u02_x => [:u02, :x]
  port :s_neg => [:u02, :sneg]
  port :s_x => [:u02, :sx]
  port :s_x2 => [:u02, :sx2]
  port :u02_right => [:u02, :right]
  port [:u02, :left] => :u02_left
  port [:u02, :q] => :u02_q
  port :u02_vd => [:u02, :vd]
  port :u02_gd => [:u02, :gd]

  instance :u03, TriBthmx
  port :u03_x => [:u03, :x]
  port :s_neg => [:u03, :sneg]
  port :s_x => [:u03, :sx]
  port :s_x2 => [:u03, :sx2]
  port :u03_right => [:u03, :right]
  port [:u03, :left] => :u03_left
  port [:u03, :q] => :u03_q
  port :u03_vd => [:u03, :vd]
  port :u03_gd => [:u03, :gd]

  instance :u04, TriBthmx
  port :u04_x => [:u04, :x]
  port :s_neg => [:u04, :sneg]
  port :s_x => [:u04, :sx]
  port :s_x2 => [:u04, :sx2]
  port :u04_right => [:u04, :right]
  port [:u04, :left] => :u04_left
  port [:u04, :q] => :u04_q
  port :u04_vd => [:u04, :vd]
  port :u04_gd => [:u04, :gd]

  instance :u05, TriBthmx
  port :u05_x => [:u05, :x]
  port :s_neg => [:u05, :sneg]
  port :s_x => [:u05, :sx]
  port :s_x2 => [:u05, :sx2]
  port :u05_right => [:u05, :right]
  port [:u05, :left] => :u05_left
  port [:u05, :q] => :u05_q
  port :u05_vd => [:u05, :vd]
  port :u05_gd => [:u05, :gd]

  instance :u06, TriBthmx
  port :u06_x => [:u06, :x]
  port :s_neg => [:u06, :sneg]
  port :s_x => [:u06, :sx]
  port :s_x2 => [:u06, :sx2]
  port :u06_right => [:u06, :right]
  port [:u06, :left] => :u06_left
  port [:u06, :q] => :u06_q
  port :u06_vd => [:u06, :vd]
  port :u06_gd => [:u06, :gd]

  instance :u07, TriBthmx
  port :u07_x => [:u07, :x]
  port :s_neg => [:u07, :sneg]
  port :s_x => [:u07, :sx]
  port :s_x2 => [:u07, :sx2]
  port :u07_right => [:u07, :right]
  port [:u07, :left] => :u07_left
  port [:u07, :q] => :u07_q
  port :u07_vd => [:u07, :vd]
  port :u07_gd => [:u07, :gd]

  instance :u08, TriBthmx
  port :u08_x => [:u08, :x]
  port :s_neg => [:u08, :sneg]
  port :s_x => [:u08, :sx]
  port :s_x2 => [:u08, :sx2]
  port :u08_right => [:u08, :right]
  port [:u08, :left] => :u08_left
  port [:u08, :q] => :u08_q
  port :u08_vd => [:u08, :vd]
  port :u08_gd => [:u08, :gd]

  instance :u09, TriBthmx
  port :u09_x => [:u09, :x]
  port :s_neg => [:u09, :sneg]
  port :s_x => [:u09, :sx]
  port :s_x2 => [:u09, :sx2]
  port :u09_right => [:u09, :right]
  port [:u09, :left] => :u09_left
  port [:u09, :q] => :u09_q
  port :u09_vd => [:u09, :vd]
  port :u09_gd => [:u09, :gd]

  instance :u10, TriBthmx
  port :u10_x => [:u10, :x]
  port :s_neg => [:u10, :sneg]
  port :s_x => [:u10, :sx]
  port :s_x2 => [:u10, :sx2]
  port :u10_right => [:u10, :right]
  port [:u10, :left] => :u10_left
  port [:u10, :q] => :u10_q
  port :u10_vd => [:u10, :vd]
  port :u10_gd => [:u10, :gd]

  instance :u11, TriBthmx
  port :u11_x => [:u11, :x]
  port :s_neg => [:u11, :sneg]
  port :s_x => [:u11, :sx]
  port :s_x2 => [:u11, :sx2]
  port :u11_right => [:u11, :right]
  port [:u11, :left] => :u11_left
  port [:u11, :q] => :u11_q
  port :u11_vd => [:u11, :vd]
  port :u11_gd => [:u11, :gd]

  instance :u12, TriBthmx
  port :u12_x => [:u12, :x]
  port :s_neg => [:u12, :sneg]
  port :s_x => [:u12, :sx]
  port :s_x2 => [:u12, :sx2]
  port :u12_right => [:u12, :right]
  port [:u12, :left] => :u12_left
  port [:u12, :q] => :u12_q
  port :u12_vd => [:u12, :vd]
  port :u12_gd => [:u12, :gd]

  instance :u13, TriBthmx
  port :u13_x => [:u13, :x]
  port :s_neg => [:u13, :sneg]
  port :s_x => [:u13, :sx]
  port :s_x2 => [:u13, :sx2]
  port :u13_right => [:u13, :right]
  port [:u13, :left] => :u13_left
  port [:u13, :q] => :u13_q
  port :u13_vd => [:u13, :vd]
  port :u13_gd => [:u13, :gd]

  instance :u14, TriBthmx
  port :u14_x => [:u14, :x]
  port :s_neg => [:u14, :sneg]
  port :s_x => [:u14, :sx]
  port :s_x2 => [:u14, :sx2]
  port :u14_right => [:u14, :right]
  port [:u14, :left] => :u14_left
  port [:u14, :q] => :u14_q
  port :u14_vd => [:u14, :vd]
  port :u14_gd => [:u14, :gd]

  instance :u15, TriBthmx
  port :u15_x => [:u15, :x]
  port :s_neg => [:u15, :sneg]
  port :s_x => [:u15, :sx]
  port :s_x2 => [:u15, :sx2]
  port :u15_right => [:u15, :right]
  port [:u15, :left] => :u15_left
  port [:u15, :q] => :u15_q
  port :u15_vd => [:u15, :vd]
  port :u15_gd => [:u15, :gd]

  instance :u16, TriBthmx
  port :u16_x => [:u16, :x]
  port :s_neg => [:u16, :sneg]
  port :s_x => [:u16, :sx]
  port :s_x2 => [:u16, :sx2]
  port :u16_right => [:u16, :right]
  port [:u16, :left] => :u16_left
  port [:u16, :q] => :u16_q
  port :u16_vd => [:u16, :vd]
  port :u16_gd => [:u16, :gd]

  instance :u17, TriBthmx
  port :u17_x => [:u17, :x]
  port :s_neg => [:u17, :sneg]
  port :s_x => [:u17, :sx]
  port :s_x2 => [:u17, :sx2]
  port :u17_right => [:u17, :right]
  port [:u17, :left] => :u17_left
  port [:u17, :q] => :u17_q
  port :u17_vd => [:u17, :vd]
  port :u17_gd => [:u17, :gd]

  instance :u18, TriBthmx
  port :u18_x => [:u18, :x]
  port :s_neg => [:u18, :sneg]
  port :s_x => [:u18, :sx]
  port :s_x2 => [:u18, :sx2]
  port :u18_right => [:u18, :right]
  port [:u18, :left] => :u18_left
  port [:u18, :q] => :u18_q
  port :u18_vd => [:u18, :vd]
  port :u18_gd => [:u18, :gd]

  instance :u19, TriBthmx
  port :u19_x => [:u19, :x]
  port :s_neg => [:u19, :sneg]
  port :s_x => [:u19, :sx]
  port :s_x2 => [:u19, :sx2]
  port :u19_right => [:u19, :right]
  port [:u19, :left] => :u19_left
  port [:u19, :q] => :u19_q
  port :u19_vd => [:u19, :vd]
  port :u19_gd => [:u19, :gd]

  instance :u20, TriBthmx
  port :u20_x => [:u20, :x]
  port :s_neg => [:u20, :sneg]
  port :s_x => [:u20, :sx]
  port :s_x2 => [:u20, :sx2]
  port :u20_right => [:u20, :right]
  port [:u20, :left] => :u20_left
  port [:u20, :q] => :u20_q
  port :u20_vd => [:u20, :vd]
  port :u20_gd => [:u20, :gd]

  instance :u21, TriBthmx
  port :u21_x => [:u21, :x]
  port :s_neg => [:u21, :sneg]
  port :s_x => [:u21, :sx]
  port :s_x2 => [:u21, :sx2]
  port :u21_right => [:u21, :right]
  port [:u21, :left] => :u21_left
  port [:u21, :q] => :u21_q
  port :u21_vd => [:u21, :vd]
  port :u21_gd => [:u21, :gd]

  instance :u22, TriBthmx
  port :u22_x => [:u22, :x]
  port :s_neg => [:u22, :sneg]
  port :s_x => [:u22, :sx]
  port :s_x2 => [:u22, :sx2]
  port :u22_right => [:u22, :right]
  port [:u22, :left] => :u22_left
  port [:u22, :q] => :u22_q
  port :u22_vd => [:u22, :vd]
  port :u22_gd => [:u22, :gd]

  instance :u23, TriBthmx
  port :u23_x => [:u23, :x]
  port :s_neg => [:u23, :sneg]
  port :s_x => [:u23, :sx]
  port :s_x2 => [:u23, :sx2]
  port :u23_right => [:u23, :right]
  port [:u23, :left] => :u23_left
  port [:u23, :q] => :u23_q
  port :u23_vd => [:u23, :vd]
  port :u23_gd => [:u23, :gd]

  instance :u24, TriBthmx
  port :u24_x => [:u24, :x]
  port :s_neg => [:u24, :sneg]
  port :s_x => [:u24, :sx]
  port :s_x2 => [:u24, :sx2]
  port :u24_right => [:u24, :right]
  port [:u24, :left] => :u24_left
  port [:u24, :q] => :u24_q
  port :u24_vd => [:u24, :vd]
  port :u24_gd => [:u24, :gd]

  instance :u25, TriBthmx
  port :u25_x => [:u25, :x]
  port :s_neg => [:u25, :sneg]
  port :s_x => [:u25, :sx]
  port :s_x2 => [:u25, :sx2]
  port :u25_right => [:u25, :right]
  port [:u25, :left] => :u25_left
  port [:u25, :q] => :u25_q
  port :u25_vd => [:u25, :vd]
  port :u25_gd => [:u25, :gd]

  instance :u26, TriBthmx
  port :u26_x => [:u26, :x]
  port :s_neg => [:u26, :sneg]
  port :s_x => [:u26, :sx]
  port :s_x2 => [:u26, :sx2]
  port :u26_right => [:u26, :right]
  port [:u26, :left] => :u26_left
  port [:u26, :q] => :u26_q
  port :u26_vd => [:u26, :vd]
  port :u26_gd => [:u26, :gd]

  instance :u27, TriBthmx
  port :u27_x => [:u27, :x]
  port :s_neg => [:u27, :sneg]
  port :s_x => [:u27, :sx]
  port :s_x2 => [:u27, :sx2]
  port :u27_right => [:u27, :right]
  port [:u27, :left] => :u27_left
  port [:u27, :q] => :u27_q
  port :u27_vd => [:u27, :vd]
  port :u27_gd => [:u27, :gd]

  instance :u28, TriBthmx
  port :u28_x => [:u28, :x]
  port :s_neg => [:u28, :sneg]
  port :s_x => [:u28, :sx]
  port :s_x2 => [:u28, :sx2]
  port :u28_right => [:u28, :right]
  port [:u28, :left] => :u28_left
  port [:u28, :q] => :u28_q
  port :u28_vd => [:u28, :vd]
  port :u28_gd => [:u28, :gd]

  instance :u29, TriBthmx
  port :u29_x => [:u29, :x]
  port :s_neg => [:u29, :sneg]
  port :s_x => [:u29, :sx]
  port :s_x2 => [:u29, :sx2]
  port :u29_right => [:u29, :right]
  port [:u29, :left] => :u29_left
  port [:u29, :q] => :u29_q
  port :u29_vd => [:u29, :vd]
  port :u29_gd => [:u29, :gd]

  instance :u30, TriBthmx
  port :u30_x => [:u30, :x]
  port :s_neg => [:u30, :sneg]
  port :s_x => [:u30, :sx]
  port :s_x2 => [:u30, :sx2]
  port :u30_right => [:u30, :right]
  port [:u30, :left] => :u30_left
  port [:u30, :q] => :u30_q
  port :u30_vd => [:u30, :vd]
  port :u30_gd => [:u30, :gd]

  instance :u31, TriBthmx
  port :u31_x => [:u31, :x]
  port :s_neg => [:u31, :sneg]
  port :s_x => [:u31, :sx]
  port :s_x2 => [:u31, :sx2]
  port :u31_right => [:u31, :right]
  port [:u31, :left] => :u31_left
  port [:u31, :q] => :u31_q
  port :u31_vd => [:u31, :vd]
  port :u31_gd => [:u31, :gd]

  instance :u32, TriBthmx
  port :u32_x => [:u32, :x]
  port :s_neg => [:u32, :sneg]
  port :s_x => [:u32, :sx]
  port :s_x2 => [:u32, :sx2]
  port :s_neg => [:u32, :right]
  port [:u32, :left] => :u32_left
  port [:u32, :q] => :u32_q
  port :u32_vd => [:u32, :vd]
  port :u32_gd => [:u32, :gd]

  behavior do
    hot_one <= (s_neg & (s_x | s_x2))
    u00_right <= u01_left
    u00_vd <= lit(0, width: 1)
    u00_gd <= lit(0, width: 1)
    u01_x <= x[31]
    u01_right <= u02_left
    u01_vd <= lit(0, width: 1)
    u01_gd <= lit(0, width: 1)
    u02_x <= x[30]
    u02_right <= u03_left
    u02_vd <= lit(0, width: 1)
    u02_gd <= lit(0, width: 1)
    u03_x <= x[29]
    u03_right <= u04_left
    u03_vd <= lit(0, width: 1)
    u03_gd <= lit(0, width: 1)
    u04_x <= x[28]
    u04_right <= u05_left
    u04_vd <= lit(0, width: 1)
    u04_gd <= lit(0, width: 1)
    u05_x <= x[27]
    u05_right <= u06_left
    u05_vd <= lit(0, width: 1)
    u05_gd <= lit(0, width: 1)
    u06_x <= x[26]
    u06_right <= u07_left
    u06_vd <= lit(0, width: 1)
    u06_gd <= lit(0, width: 1)
    u07_x <= x[25]
    u07_right <= u08_left
    u07_vd <= lit(0, width: 1)
    u07_gd <= lit(0, width: 1)
    u08_x <= x[24]
    u08_right <= u09_left
    u08_vd <= lit(0, width: 1)
    u08_gd <= lit(0, width: 1)
    u09_x <= x[23]
    u09_right <= u10_left
    u09_vd <= lit(0, width: 1)
    u09_gd <= lit(0, width: 1)
    u10_x <= x[22]
    u10_right <= u11_left
    u10_vd <= lit(0, width: 1)
    u10_gd <= lit(0, width: 1)
    u11_x <= x[21]
    u11_right <= u12_left
    u11_vd <= lit(0, width: 1)
    u11_gd <= lit(0, width: 1)
    u12_x <= x[20]
    u12_right <= u13_left
    u12_vd <= lit(0, width: 1)
    u12_gd <= lit(0, width: 1)
    u13_x <= x[19]
    u13_right <= u14_left
    u13_vd <= lit(0, width: 1)
    u13_gd <= lit(0, width: 1)
    u14_x <= x[18]
    u14_right <= u15_left
    u14_vd <= lit(0, width: 1)
    u14_gd <= lit(0, width: 1)
    u15_x <= x[17]
    u15_right <= u16_left
    u15_vd <= lit(0, width: 1)
    u15_gd <= lit(0, width: 1)
    u16_x <= x[16]
    u16_right <= u17_left
    u16_vd <= lit(0, width: 1)
    u16_gd <= lit(0, width: 1)
    u17_x <= x[15]
    u17_right <= u18_left
    u17_vd <= lit(0, width: 1)
    u17_gd <= lit(0, width: 1)
    u18_x <= x[14]
    u18_right <= u19_left
    u18_vd <= lit(0, width: 1)
    u18_gd <= lit(0, width: 1)
    u19_x <= x[13]
    u19_right <= u20_left
    u19_vd <= lit(0, width: 1)
    u19_gd <= lit(0, width: 1)
    u20_x <= x[12]
    u20_right <= u21_left
    u20_vd <= lit(0, width: 1)
    u20_gd <= lit(0, width: 1)
    u21_x <= x[11]
    u21_right <= u22_left
    u21_vd <= lit(0, width: 1)
    u21_gd <= lit(0, width: 1)
    u22_x <= x[10]
    u22_right <= u23_left
    u22_vd <= lit(0, width: 1)
    u22_gd <= lit(0, width: 1)
    u23_x <= x[9]
    u23_right <= u24_left
    u23_vd <= lit(0, width: 1)
    u23_gd <= lit(0, width: 1)
    u24_x <= x[8]
    u24_right <= u25_left
    u24_vd <= lit(0, width: 1)
    u24_gd <= lit(0, width: 1)
    u25_x <= x[7]
    u25_right <= u26_left
    u25_vd <= lit(0, width: 1)
    u25_gd <= lit(0, width: 1)
    u26_x <= x[6]
    u26_right <= u27_left
    u26_vd <= lit(0, width: 1)
    u26_gd <= lit(0, width: 1)
    u27_x <= x[5]
    u27_right <= u28_left
    u27_vd <= lit(0, width: 1)
    u27_gd <= lit(0, width: 1)
    u28_x <= x[4]
    u28_right <= u29_left
    u28_vd <= lit(0, width: 1)
    u28_gd <= lit(0, width: 1)
    u29_x <= x[3]
    u29_right <= u30_left
    u29_vd <= lit(0, width: 1)
    u29_gd <= lit(0, width: 1)
    u30_x <= x[2]
    u30_right <= u31_left
    u30_vd <= lit(0, width: 1)
    u30_gd <= lit(0, width: 1)
    u31_x <= x[1]
    u31_right <= u32_left
    u31_vd <= lit(0, width: 1)
    u31_gd <= lit(0, width: 1)
    u32_x <= x[0]
    u32_vd <= lit(0, width: 1)
    u32_gd <= lit(0, width: 1)
    q <= cat(
      u00_q, u01_q, u02_q, u03_q, u04_q, u05_q, u06_q, u07_q, u08_q, u09_q, u10_q, u11_q, u12_q,
      u13_q, u14_q, u15_q, u16_q, u17_q, u18_q, u19_q, u20_q, u21_q, u22_q, u23_q, u24_q, u25_q,
      u26_q, u27_q, u28_q, u29_q, u30_q, u31_q, u32_q
    )
    left <= cat(
      u01_left, u02_left, u03_left, u04_left, u05_left, u06_left, u07_left, u08_left, u09_left,
      u10_left, u11_left, u12_left, u13_left, u14_left, u15_left, u16_left, u17_left, u18_left,
      u19_left, u20_left, u21_left, u22_left, u23_left, u24_left, u25_left, u26_left, u27_left,
      u28_left, u29_left, u30_left, u31_left, u32_left
    )
  end
end
