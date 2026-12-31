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

# dev/verilog/work/fu_add_all1.v:34 (fixed configuration)
class FuAddAll1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_add_all1"
  end

  input :ex4_inc_byt_c_b, width: 7
  output :ex4_inc_byt_c_glb, width: 6
  output :ex4_inc_byt_c_glb_b, width: 6
  output :ex4_inc_all1

  wire :ex4_inc_byt_g1, width: 7
  wire :ex4_inc_byt_g2_b, width: 7
  wire :ex4_inc_byt_g4, width: 7
  wire :ex4_inc_byt_g8_b, width: 7
  wire :ex4_inc_byt_g_glb_int, width: 6
  wire :ex4_inc_byt_g2_b_0_0
  wire :ex4_inc_byt_g2_b_1_1
  wire :ex4_inc_byt_g2_b_2_2
  wire :ex4_inc_byt_g2_b_3_3
  wire :ex4_inc_byt_g2_b_4_4
  wire :ex4_inc_byt_g2_b_5_5
  wire :ex4_inc_byt_g2_b_6_6
  wire :ex4_inc_byt_g4_0_0
  wire :ex4_inc_byt_g4_1_1
  wire :ex4_inc_byt_g4_2_2
  wire :ex4_inc_byt_g4_3_3
  wire :ex4_inc_byt_g4_4_4
  wire :ex4_inc_byt_g4_5_5
  wire :ex4_inc_byt_g4_6_6
  wire :ex4_inc_byt_g8_b_0_0
  wire :ex4_inc_byt_g8_b_1_1
  wire :ex4_inc_byt_g8_b_2_2
  wire :ex4_inc_byt_g8_b_3_3
  wire :ex4_inc_byt_g8_b_4_4
  wire :ex4_inc_byt_g8_b_5_5
  wire :ex4_inc_byt_g8_b_6_6
  wire :ex4_inc_byt_c_glb_0_0
  wire :ex4_inc_byt_c_glb_1_1
  wire :ex4_inc_byt_c_glb_2_2
  wire :ex4_inc_byt_c_glb_3_3
  wire :ex4_inc_byt_c_glb_4_4
  wire :ex4_inc_byt_c_glb_5_5
  wire :ex4_inc_byt_g_glb_int_0_0
  wire :ex4_inc_byt_g_glb_int_1_1
  wire :ex4_inc_byt_g_glb_int_2_2
  wire :ex4_inc_byt_g_glb_int_3_3
  wire :ex4_inc_byt_g_glb_int_4_4
  wire :ex4_inc_byt_g_glb_int_5_5
  wire :ex4_inc_byt_c_glb_b_0_0
  wire :ex4_inc_byt_c_glb_b_1_1
  wire :ex4_inc_byt_c_glb_b_2_2
  wire :ex4_inc_byt_c_glb_b_3_3
  wire :ex4_inc_byt_c_glb_b_4_4
  wire :ex4_inc_byt_c_glb_b_5_5

  behavior do
    ex4_inc_byt_g1 <= (~ex4_inc_byt_c_b)
    ex4_inc_all1 <= (~ex4_inc_byt_g8_b_6_6)
    ex4_inc_byt_g2_b_0_0 <= (~ex4_inc_byt_g1[0])
    ex4_inc_byt_g2_b_1_1 <= (~(ex4_inc_byt_g1[1] & ex4_inc_byt_g1[0]))
    ex4_inc_byt_g2_b_2_2 <= (~(ex4_inc_byt_g1[2] & ex4_inc_byt_g1[1]))
    ex4_inc_byt_g2_b_3_3 <= (~(ex4_inc_byt_g1[3] & ex4_inc_byt_g1[2]))
    ex4_inc_byt_g2_b_4_4 <= (~(ex4_inc_byt_g1[4] & ex4_inc_byt_g1[3]))
    ex4_inc_byt_g2_b_5_5 <= (~(ex4_inc_byt_g1[5] & ex4_inc_byt_g1[4]))
    ex4_inc_byt_g2_b_6_6 <= (~(ex4_inc_byt_g1[6] & ex4_inc_byt_g1[5]))
    ex4_inc_byt_g2_b <= cat(
      ex4_inc_byt_g2_b_6_6, ex4_inc_byt_g2_b_5_5, ex4_inc_byt_g2_b_4_4, ex4_inc_byt_g2_b_3_3,
      ex4_inc_byt_g2_b_2_2, ex4_inc_byt_g2_b_1_1, ex4_inc_byt_g2_b_0_0
    )
    ex4_inc_byt_g4_0_0 <= (~ex4_inc_byt_g2_b_0_0)
    ex4_inc_byt_g4_1_1 <= (~ex4_inc_byt_g2_b_1_1)
    ex4_inc_byt_g4_2_2 <= (~(ex4_inc_byt_g2_b_2_2 | ex4_inc_byt_g2_b_0_0))
    ex4_inc_byt_g4_3_3 <= (~(ex4_inc_byt_g2_b_3_3 | ex4_inc_byt_g2_b_1_1))
    ex4_inc_byt_g4_4_4 <= (~(ex4_inc_byt_g2_b_4_4 | ex4_inc_byt_g2_b_2_2))
    ex4_inc_byt_g4_5_5 <= (~(ex4_inc_byt_g2_b_5_5 | ex4_inc_byt_g2_b_3_3))
    ex4_inc_byt_g4_6_6 <= (~(ex4_inc_byt_g2_b_6_6 | ex4_inc_byt_g2_b_4_4))
    ex4_inc_byt_g4 <= cat(
      ex4_inc_byt_g4_6_6, ex4_inc_byt_g4_5_5, ex4_inc_byt_g4_4_4, ex4_inc_byt_g4_3_3,
      ex4_inc_byt_g4_2_2, ex4_inc_byt_g4_1_1, ex4_inc_byt_g4_0_0
    )
    ex4_inc_byt_g8_b_0_0 <= (~ex4_inc_byt_g4_0_0)
    ex4_inc_byt_g8_b_1_1 <= (~ex4_inc_byt_g4_1_1)
    ex4_inc_byt_g8_b_2_2 <= (~ex4_inc_byt_g4_2_2)
    ex4_inc_byt_g8_b_3_3 <= (~ex4_inc_byt_g4_3_3)
    ex4_inc_byt_g8_b_4_4 <= (~(ex4_inc_byt_g4_4_4 & ex4_inc_byt_g4_0_0))
    ex4_inc_byt_g8_b_5_5 <= (~(ex4_inc_byt_g4_5_5 & ex4_inc_byt_g4_1_1))
    ex4_inc_byt_g8_b_6_6 <= (~(ex4_inc_byt_g4_6_6 & ex4_inc_byt_g4_2_2))
    ex4_inc_byt_g8_b <= cat(
      ex4_inc_byt_g8_b_6_6, ex4_inc_byt_g8_b_5_5, ex4_inc_byt_g8_b_4_4, ex4_inc_byt_g8_b_3_3,
      ex4_inc_byt_g8_b_2_2, ex4_inc_byt_g8_b_1_1, ex4_inc_byt_g8_b_0_0
    )
    ex4_inc_byt_c_glb_0_0 <= (~ex4_inc_byt_g8_b_0_0)
    ex4_inc_byt_c_glb_1_1 <= (~ex4_inc_byt_g8_b_1_1)
    ex4_inc_byt_c_glb_2_2 <= (~ex4_inc_byt_g8_b_2_2)
    ex4_inc_byt_c_glb_3_3 <= (~ex4_inc_byt_g8_b_3_3)
    ex4_inc_byt_c_glb_4_4 <= (~ex4_inc_byt_g8_b_4_4)
    ex4_inc_byt_c_glb_5_5 <= (~ex4_inc_byt_g8_b_5_5)
    ex4_inc_byt_c_glb <= cat(
      ex4_inc_byt_c_glb_5_5, ex4_inc_byt_c_glb_4_4, ex4_inc_byt_c_glb_3_3, ex4_inc_byt_c_glb_2_2,
      ex4_inc_byt_c_glb_1_1, ex4_inc_byt_c_glb_0_0
    )
    ex4_inc_byt_g_glb_int_0_0 <= (~ex4_inc_byt_g8_b_0_0)
    ex4_inc_byt_g_glb_int_1_1 <= (~ex4_inc_byt_g8_b_1_1)
    ex4_inc_byt_g_glb_int_2_2 <= (~ex4_inc_byt_g8_b_2_2)
    ex4_inc_byt_g_glb_int_3_3 <= (~ex4_inc_byt_g8_b_3_3)
    ex4_inc_byt_g_glb_int_4_4 <= (~ex4_inc_byt_g8_b_4_4)
    ex4_inc_byt_g_glb_int_5_5 <= (~ex4_inc_byt_g8_b_5_5)
    ex4_inc_byt_g_glb_int <= cat(
      ex4_inc_byt_g_glb_int_5_5, ex4_inc_byt_g_glb_int_4_4, ex4_inc_byt_g_glb_int_3_3,
      ex4_inc_byt_g_glb_int_2_2, ex4_inc_byt_g_glb_int_1_1, ex4_inc_byt_g_glb_int_0_0
    )
    ex4_inc_byt_c_glb_b_0_0 <= (~ex4_inc_byt_g_glb_int_0_0)
    ex4_inc_byt_c_glb_b_1_1 <= (~ex4_inc_byt_g_glb_int_1_1)
    ex4_inc_byt_c_glb_b_2_2 <= (~ex4_inc_byt_g_glb_int_2_2)
    ex4_inc_byt_c_glb_b_3_3 <= (~ex4_inc_byt_g_glb_int_3_3)
    ex4_inc_byt_c_glb_b_4_4 <= (~ex4_inc_byt_g_glb_int_4_4)
    ex4_inc_byt_c_glb_b_5_5 <= (~ex4_inc_byt_g_glb_int_5_5)
    ex4_inc_byt_c_glb_b <= cat(
      ex4_inc_byt_c_glb_b_5_5, ex4_inc_byt_c_glb_b_4_4, ex4_inc_byt_c_glb_b_3_3,
      ex4_inc_byt_c_glb_b_2_2, ex4_inc_byt_c_glb_b_1_1, ex4_inc_byt_c_glb_b_0_0
    )
  end
end
