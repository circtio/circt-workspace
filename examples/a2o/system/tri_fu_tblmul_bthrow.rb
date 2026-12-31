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

# dev/verilog/trilib/tri_fu_tblmul_bthrow.v:33 (fixed configuration)
class TriFuTblmulBthrow < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_fu_tblmul_bthrow"
  end

  input :x, width: 16
  input :s_neg
  input :s_x
  input :s_x2
  output :q, width: 17

  wire :left, width: 17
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
  wire :u16_left
  wire :u16_q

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
  port :s_neg => [:u16, :right]
  port [:u16, :left] => :u16_left
  port [:u16, :q] => :u16_q

  behavior do
    unused <= u00_left
    u00_x <= lit(0, width: 1)
    u00_right <= u01_left
    u01_x <= x[15]
    u01_right <= u02_left
    u02_x <= x[14]
    u02_right <= u03_left
    u03_x <= x[13]
    u03_right <= u04_left
    u04_x <= x[12]
    u04_right <= u05_left
    u05_x <= x[11]
    u05_right <= u06_left
    u06_x <= x[10]
    u06_right <= u07_left
    u07_x <= x[9]
    u07_right <= u08_left
    u08_x <= x[8]
    u08_right <= u09_left
    u09_x <= x[7]
    u09_right <= u10_left
    u10_x <= x[6]
    u10_right <= u11_left
    u11_x <= x[5]
    u11_right <= u12_left
    u12_x <= x[4]
    u12_right <= u13_left
    u13_x <= x[3]
    u13_right <= u14_left
    u14_x <= x[2]
    u14_right <= u15_left
    u15_x <= x[1]
    u15_right <= u16_left
    u16_x <= x[0]
    left <= cat(
      u00_left, u01_left, u02_left, u03_left, u04_left, u05_left, u06_left, u07_left, u08_left,
      u09_left, u10_left, u11_left, u12_left, u13_left, u14_left, u15_left, u16_left
    )
    q <= cat(
      u00_q, u01_q, u02_q, u03_q, u04_q, u05_q, u06_q, u07_q, u08_q, u09_q, u10_q, u11_q, u12_q,
      u13_q, u14_q, u15_q, u16_q
    )
  end
end
