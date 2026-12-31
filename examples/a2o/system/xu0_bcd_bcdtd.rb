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
# //*****************************************************************************
# //  Description:  XU BCD to DPD Conversion
# //
# //*****************************************************************************

# dev/verilog/work/xu0_bcd_bcdtd.v:36 (fixed configuration)
class Xu0BcdBcdtd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu0_bcd_bcdtd"
  end

  input :a, width: 12
  output :y, width: 10

  wire :y_0_0
  wire :y_1_1
  wire :y_2_2
  wire :y_3_3
  wire :y_4_4
  wire :y_5_5
  wire :y_6_6
  wire :y_7_7
  wire :y_8_8
  wire :y_9_9

  behavior do
    y_0_0 <= a[0]
    y_1_1 <= (((((~a[11]) & a[1]) & (~a[3])) | (a[11] & a[3])) | a[7])
    y_2_2 <= (((((~a[7]) & a[2]) & (~a[3])) | (a[7] & a[3])) | a[11])
    y_3_3 <= ((a[11] | a[7]) | a[3])
    y_4_4 <= a[4]
    _y_5_5_1 = (((((a[1] & (~a[11])) & a[7]) & (~a[3])) | ((a[5] & (~a[3])) & (~a[7]))) | ((a[5] & (~a[11])) & (~a[7])))
    y_5_5 <= (_y_5_5_1 | (a[11] & a[3]))
    _y_6_6_2 = (((((a[2] & (~a[11])) & a[7]) & (~a[3])) | ((a[6] & (~a[3])) & (~a[7]))) | ((a[6] & (~a[11])) & (~a[7])))
    y_6_6 <= (_y_6_6_2 | (a[7] & a[3]))
    y_7_7 <= a[8]
    y_8_8 <= (((((a[5] & a[11]) & a[3]) & (~a[7])) | ((a[1] & a[11]) & (~a[3]))) | (a[9] & (~a[11])))
    y_9_9 <= (((((a[6] & a[11]) & a[3]) & (~a[7])) | ((a[2] & a[11]) & (~a[3]))) | (a[10] & (~a[11])))
    y <= cat(y_9_9, y_8_8, y_7_7, y_6_6, y_5_5, y_4_4, y_3_3, y_2_2, y_1_1, y_0_0)
  end
end
