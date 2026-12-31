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
# ////############################################################################
# ////#####  FU_GEST_loa.VHDL                                           #########
# ////#####  side pipe for graphics estimates                            #########
# ////#####  flogefp, fexptefp                                           #########
# ////#####                                                              #########
# ////############################################################################

# dev/verilog/work/fu_gst_loa.v:38 (fixed configuration)
class FuGstLoa < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_gst_loa"
  end

  input :a, width: 19
  output :shamt, width: 5

  wire :unused
  wire :shamt_0_0
  wire :shamt_1_1
  wire :shamt_2_2
  wire :shamt_3_3
  wire :shamt_4_4

  behavior do
    unused <= a[0]
    _shamt_0_0_1 = (((((((((~a[17]) & (~a[15])) & (~a[13])) & (~a[11])) & (~a[9])) & (~a[7])) & (~a[5])) & (~a[3])) & (~a[1]))
    _shamt_0_0_2 = (((((((((~a[17]) & (~a[15])) & (~a[13])) & (~a[11])) & (~a[9])) & (~a[7])) & (~a[5])) & (~a[3])) & a[2])
    _shamt_0_0_3 = (((_shamt_0_0_1 & a[0]) | _shamt_0_0_2) | ((((((((~a[17]) & (~a[15])) & (~a[13])) & (~a[11])) & (~a[9])) & (~a[7])) & (~a[5])) & a[4]))
    _shamt_0_0_4 = (_shamt_0_0_3 | (((((((~a[17]) & (~a[15])) & (~a[13])) & (~a[11])) & (~a[9])) & (~a[7])) & a[6]))
    _shamt_0_0_5 = ((_shamt_0_0_4 | ((((((~a[17]) & (~a[15])) & (~a[13])) & (~a[11])) & (~a[9])) & a[8])) | (((((~a[17]) & (~a[15])) & (~a[13])) & (~a[11])) & a[10]))
    _shamt_0_0_6 = ((_shamt_0_0_5 | ((((~a[17]) & (~a[15])) & (~a[13])) & a[12])) | (((~a[17]) & (~a[15])) & a[14]))
    shamt_0_0 <= ((_shamt_0_0_6 | ((~a[17]) & a[16])) | a[18])
    _shamt_1_1_7 = ((((((((~a[18]) & (~a[15])) & (~a[14])) & (~a[11])) & (~a[10])) & (~a[7])) & (~a[6])) & (~a[3]))
    _shamt_1_1_8 = ((((_shamt_1_1_7 & (~a[2])) & a[0]) | ((_shamt_1_1_7 & (~a[2])) & a[1])) | ((((((((~a[18]) & (~a[15])) & (~a[14])) & (~a[11])) & (~a[10])) & (~a[7])) & (~a[6])) & a[4]))
    _shamt_1_1_9 = (_shamt_1_1_8 | ((((((((~a[18]) & (~a[15])) & (~a[14])) & (~a[11])) & (~a[10])) & (~a[7])) & (~a[6])) & a[5]))
    _shamt_1_1_10 = ((_shamt_1_1_9 | ((((((~a[18]) & (~a[15])) & (~a[14])) & (~a[11])) & (~a[10])) & a[8])) | ((((((~a[18]) & (~a[15])) & (~a[14])) & (~a[11])) & (~a[10])) & a[9]))
    _shamt_1_1_11 = ((_shamt_1_1_10 | ((((~a[18]) & (~a[15])) & (~a[14])) & a[12])) | ((((~a[18]) & (~a[15])) & (~a[14])) & a[13]))
    shamt_1_1 <= ((_shamt_1_1_11 | ((~a[18]) & a[16])) | ((~a[18]) & a[17]))
    _shamt_2_2_12 = (((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[11])) & (~a[10])) & (~a[9])) & (~a[8])) & a[4]) | ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[11])) & (~a[10])) & (~a[9])) & (~a[8])) & a[5]))
    _shamt_2_2_13 = (_shamt_2_2_12 | ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[11])) & (~a[10])) & (~a[9])) & (~a[8])) & a[6]))
    _shamt_2_2_14 = (_shamt_2_2_13 | ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[11])) & (~a[10])) & (~a[9])) & (~a[8])) & a[7]))
    _shamt_2_2_15 = ((_shamt_2_2_14 | ((((~a[18]) & (~a[17])) & (~a[16])) & a[12])) | ((((~a[18]) & (~a[17])) & (~a[16])) & a[13]))
    shamt_2_2 <= ((_shamt_2_2_15 | ((((~a[18]) & (~a[17])) & (~a[16])) & a[14])) | ((((~a[18]) & (~a[17])) & (~a[16])) & a[15]))
    _shamt_3_3_16 = (((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[15])) & (~a[14])) & (~a[13])) & (~a[12])) & a[4]) | ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[15])) & (~a[14])) & (~a[13])) & (~a[12])) & a[5]))
    _shamt_3_3_17 = (_shamt_3_3_16 | ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[15])) & (~a[14])) & (~a[13])) & (~a[12])) & a[6]))
    _shamt_3_3_18 = (_shamt_3_3_17 | ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[15])) & (~a[14])) & (~a[13])) & (~a[12])) & a[7]))
    _shamt_3_3_19 = (_shamt_3_3_18 | ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[15])) & (~a[14])) & (~a[13])) & (~a[12])) & a[8]))
    _shamt_3_3_20 = (_shamt_3_3_19 | ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[15])) & (~a[14])) & (~a[13])) & (~a[12])) & a[9]))
    _shamt_3_3_21 = ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[15])) & (~a[14])) & (~a[13])) & (~a[12])) & a[10])
    _shamt_3_3_22 = ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[15])) & (~a[14])) & (~a[13])) & (~a[12])) & a[11])
    shamt_3_3 <= ((_shamt_3_3_20 | _shamt_3_3_21) | _shamt_3_3_22)
    _shamt_4_4_23 = ((((((((~a[18]) & (~a[17])) & (~a[16])) & (~a[15])) & (~a[14])) & (~a[13])) & (~a[12])) & (~a[11]))
    _shamt_4_4_24 = (((((((_shamt_4_4_23 & (~a[10])) & (~a[9])) & (~a[8])) & (~a[7])) & (~a[6])) & (~a[5])) & (~a[4]))
    shamt_4_4 <= ((((_shamt_4_4_24 & a[0]) | (_shamt_4_4_24 & a[1])) | (_shamt_4_4_24 & a[2])) | (_shamt_4_4_24 & a[3]))
    shamt <= cat(shamt_4_4, shamt_3_3, shamt_2_2, shamt_1_1, shamt_0_0)
  end
end
