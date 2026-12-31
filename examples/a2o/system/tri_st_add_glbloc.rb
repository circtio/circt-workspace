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

# dev/verilog/trilib/tri_st_add_glbloc.v:38 (fixed configuration)
class TriStAddGlbloc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_add_glbloc"
  end

  input :g01, width: 8
  input :t01, width: 8
  output :g08
  output :t08

  wire :g02_b, width: 4
  wire :t02_b, width: 4
  wire :g04, width: 2
  wire :t04, width: 2
  wire :g08_b
  wire :t08_b
  wire :g02_b_0_0
  wire :g02_b_1_1
  wire :g02_b_2_2
  wire :g02_b_3_3
  wire :t02_b_0_0
  wire :t02_b_1_1
  wire :t02_b_2_2
  wire :t02_b_3_3
  wire :g04_0_0
  wire :g04_1_1
  wire :t04_0_0
  wire :t04_1_1

  behavior do
    g08_b <= (~(g04_1_1 | (t04_1_1 & g04_0_0)))
    t08_b <= (~(t04_1_1 & t04_0_0))
    g08 <= (~g08_b)
    t08 <= (~t08_b)
    g02_b_0_0 <= (~(g01[1] | (t01[1] & g01[0])))
    g02_b_1_1 <= (~(g01[3] | (t01[3] & g01[2])))
    g02_b_2_2 <= (~(g01[5] | (t01[5] & g01[4])))
    g02_b_3_3 <= (~(g01[7] | (t01[7] & g01[6])))
    g02_b <= cat(g02_b_3_3, g02_b_2_2, g02_b_1_1, g02_b_0_0)
    t02_b_0_0 <= (~(t01[1] & t01[0]))
    t02_b_1_1 <= (~(t01[3] & t01[2]))
    t02_b_2_2 <= (~(t01[5] & t01[4]))
    t02_b_3_3 <= (~(t01[7] & t01[6]))
    t02_b <= cat(t02_b_3_3, t02_b_2_2, t02_b_1_1, t02_b_0_0)
    g04_0_0 <= (~(g02_b_1_1 & (t02_b_1_1 | g02_b_0_0)))
    g04_1_1 <= (~(g02_b_3_3 & (t02_b_3_3 | g02_b_2_2)))
    g04 <= cat(g04_1_1, g04_0_0)
    t04_0_0 <= (~(t02_b_1_1 | t02_b_0_0))
    t04_1_1 <= (~(t02_b_3_3 | t02_b_2_2))
    t04 <= cat(t04_1_1, t04_0_0)
  end
end
