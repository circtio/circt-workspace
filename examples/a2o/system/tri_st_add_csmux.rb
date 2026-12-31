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
# //  Description:  Adder Component
# //
# //*****************************************************************************
#
#
# // input phase is important
# // (change X (B) by switching xor/xnor )

# dev/verilog/trilib/tri_st_add_csmux.v:38 (fixed configuration)
class TriStAddCsmux < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_add_csmux"
  end

  input :sum_0, width: 8
  input :sum_1, width: 8
  input :ci_b
  output :sum, width: 8

  wire :sum0_b, width: 8
  wire :sum1_b, width: 8
  wire :int_ci
  wire :int_ci_t
  wire :int_ci_b
  wire :sum0_b_0_0
  wire :sum0_b_1_1
  wire :sum0_b_2_2
  wire :sum0_b_3_3
  wire :sum0_b_4_4
  wire :sum0_b_5_5
  wire :sum0_b_6_6
  wire :sum0_b_7_7
  wire :sum1_b_0_0
  wire :sum1_b_1_1
  wire :sum1_b_2_2
  wire :sum1_b_3_3
  wire :sum1_b_4_4
  wire :sum1_b_5_5
  wire :sum1_b_6_6
  wire :sum1_b_7_7
  wire :sum_0_0
  wire :sum_1_1
  wire :sum_2_2
  wire :sum_3_3
  wire :sum_4_4
  wire :sum_5_5
  wire :sum_6_6
  wire :sum_7_7

  behavior do
    int_ci <= (~ci_b)
    int_ci_t <= (~ci_b)
    int_ci_b <= (~int_ci_t)
    sum0_b_0_0 <= (~(sum_0[0] & int_ci_b))
    sum0_b_1_1 <= (~(sum_0[1] & int_ci_b))
    sum0_b_2_2 <= (~(sum_0[2] & int_ci_b))
    sum0_b_3_3 <= (~(sum_0[3] & int_ci_b))
    sum0_b_4_4 <= (~(sum_0[4] & int_ci_b))
    sum0_b_5_5 <= (~(sum_0[5] & int_ci_b))
    sum0_b_6_6 <= (~(sum_0[6] & int_ci_b))
    sum0_b_7_7 <= (~(sum_0[7] & int_ci_b))
    sum0_b <= cat(
      sum0_b_7_7, sum0_b_6_6, sum0_b_5_5, sum0_b_4_4, sum0_b_3_3, sum0_b_2_2, sum0_b_1_1, sum0_b_0_0
    )
    sum1_b_0_0 <= (~(sum_1[0] & int_ci))
    sum1_b_1_1 <= (~(sum_1[1] & int_ci))
    sum1_b_2_2 <= (~(sum_1[2] & int_ci))
    sum1_b_3_3 <= (~(sum_1[3] & int_ci))
    sum1_b_4_4 <= (~(sum_1[4] & int_ci))
    sum1_b_5_5 <= (~(sum_1[5] & int_ci))
    sum1_b_6_6 <= (~(sum_1[6] & int_ci))
    sum1_b_7_7 <= (~(sum_1[7] & int_ci))
    sum1_b <= cat(
      sum1_b_7_7, sum1_b_6_6, sum1_b_5_5, sum1_b_4_4, sum1_b_3_3, sum1_b_2_2, sum1_b_1_1, sum1_b_0_0
    )
    sum_0_0 <= (~(sum0_b_0_0 & sum1_b_0_0))
    sum_1_1 <= (~(sum0_b_1_1 & sum1_b_1_1))
    sum_2_2 <= (~(sum0_b_2_2 & sum1_b_2_2))
    sum_3_3 <= (~(sum0_b_3_3 & sum1_b_3_3))
    sum_4_4 <= (~(sum0_b_4_4 & sum1_b_4_4))
    sum_5_5 <= (~(sum0_b_5_5 & sum1_b_5_5))
    sum_6_6 <= (~(sum0_b_6_6 & sum1_b_6_6))
    sum_7_7 <= (~(sum0_b_7_7 & sum1_b_7_7))
    sum <= cat(sum_7_7, sum_6_6, sum_5_5, sum_4_4, sum_3_3, sum_2_2, sum_1_1, sum_0_0)
  end
end
