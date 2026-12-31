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
# //  Description:  Prioritizer
# //
# //*****************************************************************************

# dev/verilog/work/rv_prisel.v:35 (fixed configuration)
class RvPrisel213 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv_prisel_213"
  end

  input :cond, width: 16
  input :din, width: 16
  output :dout

  wire :q_dat_l1, width: 8
  wire :q_dat_l1a, width: 8
  wire :q_dat_l1b, width: 8
  wire :q_dat_l2, width: 4
  wire :q_dat_l2a, width: 4
  wire :q_dat_l2b, width: 4
  wire :q_dat_l4, width: 2
  wire :q_dat_l4a, width: 2
  wire :q_dat_l4b, width: 2
  wire :q_dat_l8a
  wire :q_dat_l8b
  wire :q_dat_l8
  wire :selval1_b, width: 8
  wire :selpri1, width: 8
  wire :selpri1_b, width: 8
  wire :selval2, width: 4
  wire :selpri2, width: 4
  wire :selpri2_b, width: 4
  wire :selval4_b, width: 2
  wire :selpri4, width: 2
  wire :selpri4_b, width: 2
  wire :selval8
  wire :selpri8
  wire :selpri8_b
  wire :selpri1_unused
  wire :selpri1_b_unused
  wire :q_dat_l1_unused
  wire :selval1_b_0_0
  wire :selval1_b_1_1
  wire :selval1_b_2_2
  wire :selval1_b_3_3
  wire :selval1_b_4_4
  wire :selval1_b_5_5
  wire :selval1_b_6_6
  wire :selval1_b_7_7
  wire :selpri1_b_0_0
  wire :selpri1_b_1_1
  wire :selpri1_b_2_2
  wire :selpri1_b_3_3
  wire :selpri1_b_4_4
  wire :selpri1_b_5_5
  wire :selpri1_b_6_6
  wire :selpri1_b_7_7
  wire :selpri1_0_0
  wire :selpri1_1_1
  wire :selpri1_2_2
  wire :selpri1_3_3
  wire :selpri1_4_4
  wire :selpri1_5_5
  wire :selpri1_6_6
  wire :selpri1_7_7
  wire :selval2_0_0
  wire :selval2_1_1
  wire :selval2_2_2
  wire :selval2_3_3
  wire :selpri2_0_0
  wire :selpri2_1_1
  wire :selpri2_2_2
  wire :selpri2_3_3
  wire :selpri2_b_0_0
  wire :selpri2_b_1_1
  wire :selpri2_b_2_2
  wire :selpri2_b_3_3
  wire :selval4_b_0_0
  wire :selval4_b_1_1
  wire :selpri4_b_0_0
  wire :selpri4_b_1_1
  wire :selpri4_0_0
  wire :selpri4_1_1
  wire :q_dat_l1a_0_0
  wire :q_dat_l1a_1_1
  wire :q_dat_l1a_2_2
  wire :q_dat_l1a_3_3
  wire :q_dat_l1a_4_4
  wire :q_dat_l1a_5_5
  wire :q_dat_l1a_6_6
  wire :q_dat_l1a_7_7
  wire :q_dat_l1b_0_0
  wire :q_dat_l1b_1_1
  wire :q_dat_l1b_2_2
  wire :q_dat_l1b_3_3
  wire :q_dat_l1b_4_4
  wire :q_dat_l1b_5_5
  wire :q_dat_l1b_6_6
  wire :q_dat_l1b_7_7
  wire :q_dat_l1_0_0
  wire :q_dat_l1_1_1
  wire :q_dat_l1_2_2
  wire :q_dat_l1_3_3
  wire :q_dat_l1_4_4
  wire :q_dat_l1_5_5
  wire :q_dat_l1_6_6
  wire :q_dat_l1_7_7
  wire :q_dat_l2a_0_0
  wire :q_dat_l2a_1_1
  wire :q_dat_l2a_2_2
  wire :q_dat_l2a_3_3
  wire :q_dat_l2b_0_0
  wire :q_dat_l2b_1_1
  wire :q_dat_l2b_2_2
  wire :q_dat_l2b_3_3
  wire :q_dat_l2_0_0
  wire :q_dat_l2_1_1
  wire :q_dat_l2_2_2
  wire :q_dat_l2_3_3
  wire :q_dat_l4a_0_0
  wire :q_dat_l4a_1_1
  wire :q_dat_l4b_0_0
  wire :q_dat_l4b_1_1
  wire :q_dat_l4_0_0
  wire :q_dat_l4_1_1

  behavior do
    selpri1_b_unused <= lit(0, width: 1)
    selpri1_unused <= lit(0, width: 1)
    selval8 <= (~(selval4_b_1_1 & selval4_b_0_0))
    selpri8 <= (~selval4_b_0_0)
    selpri8_b <= selval4_b_0_0
    q_dat_l1_unused <= lit(0, width: 1)
    q_dat_l8a <= (~(q_dat_l4_1_1 & selpri8_b.replicate(1)))
    q_dat_l8b <= (~(q_dat_l4_0_0 & selpri8.replicate(1)))
    q_dat_l8 <= (~(q_dat_l8a & q_dat_l8b))
    dout <= (q_dat_l8 & selval8.replicate(1))
    selval1_b_0_0 <= (~(cond[1] | cond[0]))
    selval1_b_1_1 <= (~(cond[3] | cond[2]))
    selval1_b_2_2 <= (~(cond[5] | cond[4]))
    selval1_b_3_3 <= (~(cond[7] | cond[6]))
    selval1_b_4_4 <= (~(cond[9] | cond[8]))
    selval1_b_5_5 <= (~(cond[11] | cond[10]))
    selval1_b_6_6 <= (~(cond[13] | cond[12]))
    selval1_b_7_7 <= (~(cond[15] | cond[14]))
    selval1_b <= cat(
      selval1_b_7_7, selval1_b_6_6, selval1_b_5_5, selval1_b_4_4, selval1_b_3_3, selval1_b_2_2,
      selval1_b_1_1, selval1_b_0_0
    )
    selpri1_b_0_0 <= (~cond[0])
    selpri1_b_1_1 <= (~cond[2])
    selpri1_b_2_2 <= (~cond[4])
    selpri1_b_3_3 <= (~cond[6])
    selpri1_b_4_4 <= (~cond[8])
    selpri1_b_5_5 <= (~cond[10])
    selpri1_b_6_6 <= (~cond[12])
    selpri1_b_7_7 <= (~cond[14])
    selpri1_b <= cat(
      selpri1_b_7_7, selpri1_b_6_6, selpri1_b_5_5, selpri1_b_4_4, selpri1_b_3_3, selpri1_b_2_2,
      selpri1_b_1_1, selpri1_b_0_0
    )
    selpri1_0_0 <= cond[0]
    selpri1_1_1 <= cond[2]
    selpri1_2_2 <= cond[4]
    selpri1_3_3 <= cond[6]
    selpri1_4_4 <= cond[8]
    selpri1_5_5 <= cond[10]
    selpri1_6_6 <= cond[12]
    selpri1_7_7 <= cond[14]
    selpri1 <= cat(
      selpri1_7_7, selpri1_6_6, selpri1_5_5, selpri1_4_4, selpri1_3_3, selpri1_2_2, selpri1_1_1,
      selpri1_0_0
    )
    selval2_0_0 <= (~(selval1_b_1_1 & selval1_b_0_0))
    selval2_1_1 <= (~(selval1_b_3_3 & selval1_b_2_2))
    selval2_2_2 <= (~(selval1_b_5_5 & selval1_b_4_4))
    selval2_3_3 <= (~(selval1_b_7_7 & selval1_b_6_6))
    selval2 <= cat(selval2_3_3, selval2_2_2, selval2_1_1, selval2_0_0)
    selpri2_0_0 <= (~selval1_b_0_0)
    selpri2_1_1 <= (~selval1_b_2_2)
    selpri2_2_2 <= (~selval1_b_4_4)
    selpri2_3_3 <= (~selval1_b_6_6)
    selpri2 <= cat(selpri2_3_3, selpri2_2_2, selpri2_1_1, selpri2_0_0)
    selpri2_b_0_0 <= selval1_b_0_0
    selpri2_b_1_1 <= selval1_b_2_2
    selpri2_b_2_2 <= selval1_b_4_4
    selpri2_b_3_3 <= selval1_b_6_6
    selpri2_b <= cat(selpri2_b_3_3, selpri2_b_2_2, selpri2_b_1_1, selpri2_b_0_0)
    selval4_b_0_0 <= (~(selval2_1_1 | selval2_0_0))
    selval4_b_1_1 <= (~(selval2_3_3 | selval2_2_2))
    selval4_b <= cat(selval4_b_1_1, selval4_b_0_0)
    selpri4_b_0_0 <= (~selval2_0_0)
    selpri4_b_1_1 <= (~selval2_2_2)
    selpri4_b <= cat(selpri4_b_1_1, selpri4_b_0_0)
    selpri4_0_0 <= selval2_0_0
    selpri4_1_1 <= selval2_2_2
    selpri4 <= cat(selpri4_1_1, selpri4_0_0)
    q_dat_l1a_0_0 <= (~(din[1] & selpri1_b_0_0.replicate(1)))
    q_dat_l1a_1_1 <= (~(din[3] & selpri1_b_1_1.replicate(1)))
    q_dat_l1a_2_2 <= (~(din[5] & selpri1_b_2_2.replicate(1)))
    q_dat_l1a_3_3 <= (~(din[7] & selpri1_b_3_3.replicate(1)))
    q_dat_l1a_4_4 <= (~(din[9] & selpri1_b_4_4.replicate(1)))
    q_dat_l1a_5_5 <= (~(din[11] & selpri1_b_5_5.replicate(1)))
    q_dat_l1a_6_6 <= (~(din[13] & selpri1_b_6_6.replicate(1)))
    q_dat_l1a_7_7 <= (~(din[15] & selpri1_b_7_7.replicate(1)))
    q_dat_l1a <= cat(
      q_dat_l1a_7_7, q_dat_l1a_6_6, q_dat_l1a_5_5, q_dat_l1a_4_4, q_dat_l1a_3_3, q_dat_l1a_2_2,
      q_dat_l1a_1_1, q_dat_l1a_0_0
    )
    q_dat_l1b_0_0 <= (~(din[0] & selpri1_0_0.replicate(1)))
    q_dat_l1b_1_1 <= (~(din[2] & selpri1_1_1.replicate(1)))
    q_dat_l1b_2_2 <= (~(din[4] & selpri1_2_2.replicate(1)))
    q_dat_l1b_3_3 <= (~(din[6] & selpri1_3_3.replicate(1)))
    q_dat_l1b_4_4 <= (~(din[8] & selpri1_4_4.replicate(1)))
    q_dat_l1b_5_5 <= (~(din[10] & selpri1_5_5.replicate(1)))
    q_dat_l1b_6_6 <= (~(din[12] & selpri1_6_6.replicate(1)))
    q_dat_l1b_7_7 <= (~(din[14] & selpri1_7_7.replicate(1)))
    q_dat_l1b <= cat(
      q_dat_l1b_7_7, q_dat_l1b_6_6, q_dat_l1b_5_5, q_dat_l1b_4_4, q_dat_l1b_3_3, q_dat_l1b_2_2,
      q_dat_l1b_1_1, q_dat_l1b_0_0
    )
    q_dat_l1_0_0 <= (~(q_dat_l1a_0_0 & q_dat_l1b_0_0))
    q_dat_l1_1_1 <= (~(q_dat_l1a_1_1 & q_dat_l1b_1_1))
    q_dat_l1_2_2 <= (~(q_dat_l1a_2_2 & q_dat_l1b_2_2))
    q_dat_l1_3_3 <= (~(q_dat_l1a_3_3 & q_dat_l1b_3_3))
    q_dat_l1_4_4 <= (~(q_dat_l1a_4_4 & q_dat_l1b_4_4))
    q_dat_l1_5_5 <= (~(q_dat_l1a_5_5 & q_dat_l1b_5_5))
    q_dat_l1_6_6 <= (~(q_dat_l1a_6_6 & q_dat_l1b_6_6))
    q_dat_l1_7_7 <= (~(q_dat_l1a_7_7 & q_dat_l1b_7_7))
    q_dat_l1 <= cat(
      q_dat_l1_7_7, q_dat_l1_6_6, q_dat_l1_5_5, q_dat_l1_4_4, q_dat_l1_3_3, q_dat_l1_2_2,
      q_dat_l1_1_1, q_dat_l1_0_0
    )
    q_dat_l2a_0_0 <= (~(q_dat_l1_1_1 & selpri2_b_0_0.replicate(1)))
    q_dat_l2a_1_1 <= (~(q_dat_l1_3_3 & selpri2_b_1_1.replicate(1)))
    q_dat_l2a_2_2 <= (~(q_dat_l1_5_5 & selpri2_b_2_2.replicate(1)))
    q_dat_l2a_3_3 <= (~(q_dat_l1_7_7 & selpri2_b_3_3.replicate(1)))
    q_dat_l2a <= cat(q_dat_l2a_3_3, q_dat_l2a_2_2, q_dat_l2a_1_1, q_dat_l2a_0_0)
    q_dat_l2b_0_0 <= (~(q_dat_l1_0_0 & selpri2_0_0.replicate(1)))
    q_dat_l2b_1_1 <= (~(q_dat_l1_2_2 & selpri2_1_1.replicate(1)))
    q_dat_l2b_2_2 <= (~(q_dat_l1_4_4 & selpri2_2_2.replicate(1)))
    q_dat_l2b_3_3 <= (~(q_dat_l1_6_6 & selpri2_3_3.replicate(1)))
    q_dat_l2b <= cat(q_dat_l2b_3_3, q_dat_l2b_2_2, q_dat_l2b_1_1, q_dat_l2b_0_0)
    q_dat_l2_0_0 <= (~(q_dat_l2a_0_0 & q_dat_l2b_0_0))
    q_dat_l2_1_1 <= (~(q_dat_l2a_1_1 & q_dat_l2b_1_1))
    q_dat_l2_2_2 <= (~(q_dat_l2a_2_2 & q_dat_l2b_2_2))
    q_dat_l2_3_3 <= (~(q_dat_l2a_3_3 & q_dat_l2b_3_3))
    q_dat_l2 <= cat(q_dat_l2_3_3, q_dat_l2_2_2, q_dat_l2_1_1, q_dat_l2_0_0)
    q_dat_l4a_0_0 <= (~(q_dat_l2_1_1 & selpri4_b_0_0.replicate(1)))
    q_dat_l4a_1_1 <= (~(q_dat_l2_3_3 & selpri4_b_1_1.replicate(1)))
    q_dat_l4a <= cat(q_dat_l4a_1_1, q_dat_l4a_0_0)
    q_dat_l4b_0_0 <= (~(q_dat_l2_0_0 & selpri4_0_0.replicate(1)))
    q_dat_l4b_1_1 <= (~(q_dat_l2_2_2 & selpri4_1_1.replicate(1)))
    q_dat_l4b <= cat(q_dat_l4b_1_1, q_dat_l4b_0_0)
    q_dat_l4_0_0 <= (~(q_dat_l4a_0_0 & q_dat_l4b_0_0))
    q_dat_l4_1_1 <= (~(q_dat_l4a_1_1 & q_dat_l4b_1_1))
    q_dat_l4 <= cat(q_dat_l4_1_1, q_dat_l4_0_0)
  end
end
