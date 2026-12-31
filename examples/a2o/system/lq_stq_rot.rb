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
# //
# //  Description:  XU LSU Store Data Mux
# //*****************************************************************************

# dev/verilog/work/lq_stq_rot.v:36 (fixed configuration)
class LqStqRot < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_stq_rot"
  end

  input :rot_sel, width: 4
  input :mask, width: 4
  input :se_b
  input :rot_data, width: 8
  output :data_rot, width: 8

  wire :se1, width: 6
  wire :mx1_d0, width: 8
  wire :mx1_d1, width: 8
  wire :mx1_d2, width: 8
  wire :mx1_d3, width: 8
  wire :mx1_s0, width: 8
  wire :mx1_s1, width: 8
  wire :mx1_s2, width: 8
  wire :mx1_s3, width: 8
  wire :mx1_0_b, width: 8
  wire :mx1_1_b, width: 8
  wire :mx1, width: 8
  wire :mask_exp, width: 8
  wire :mx1_0_b_0_y, width: 8
  wire :mx1_1_b_0_y, width: 8
  wire :mx1_0_y, width: 8
  wire :mask_exp_0_0
  wire :mask_exp_1_1
  wire :mask_exp_2_2
  wire :mask_exp_3_3
  wire :mask_exp_4_4
  wire :mask_exp_5_5
  wire :mask_exp_6_6
  wire :mask_exp_7_7
  wire :se1_1_0, width: 2
  wire :se1_5_2, width: 4

  instance :mx1_0_b_0, TriAoi22369
  port [:mx1_0_b_0, :y] => :mx1_0_b_0_y
  port :mx1_s0 => [:mx1_0_b_0, :a0]
  port :mx1_d0 => [:mx1_0_b_0, :a1]
  port :mx1_s1 => [:mx1_0_b_0, :b0]
  port :mx1_d1 => [:mx1_0_b_0, :b1]

  instance :mx1_1_b_0, TriAoi22369
  port [:mx1_1_b_0, :y] => :mx1_1_b_0_y
  port :mx1_s2 => [:mx1_1_b_0, :a0]
  port :mx1_d2 => [:mx1_1_b_0, :a1]
  port :mx1_s3 => [:mx1_1_b_0, :b0]
  port :mx1_d3 => [:mx1_1_b_0, :b1]

  instance :mx1_0, TriNand2370
  port [:mx1_0, :y] => :mx1_0_y
  port :mx1_0_b => [:mx1_0, :a]
  port :mx1_1_b => [:mx1_0, :b]

  behavior do
    mx1_s0 <= rot_sel[3].replicate(8)
    mx1_s1 <= rot_sel[2].replicate(8)
    mx1_s2 <= rot_sel[1].replicate(8)
    mx1_s3 <= rot_sel[0].replicate(8)
    mx1_d0 <= (rot_data & mask_exp)
    mx1_d1 <= (cat(lit(0, width: 2), rot_data[7..2]) & mask_exp)
    mx1_d2 <= (cat(lit(0, width: 4), rot_data[7..4]) & mask_exp)
    mx1_d3 <= (cat(lit(0, width: 6), rot_data[7..6]) & mask_exp)
    data_rot <= cat((mx1[7..2] | se1), mx1[1..0])
    mx1_0_b <= mx1_0_b_0_y
    mx1_1_b <= mx1_1_b_0_y
    mx1 <= mx1_0_y
    mask_exp_0_0 <= (((mask[3] | mask[2]) | mask[1]) | mask[0])
    mask_exp_1_1 <= ((mask[3] | mask[2]) | mask[1])
    mask_exp_2_2 <= (mask[3] | mask[2])
    mask_exp_3_3 <= (mask[3] | mask[2])
    mask_exp_4_4 <= mask[3]
    mask_exp_5_5 <= mask[3]
    mask_exp_6_6 <= mask[3]
    mask_exp_7_7 <= mask[3]
    mask_exp <= cat(
      mask_exp_7_7, mask_exp_6_6, mask_exp_5_5, mask_exp_4_4, mask_exp_3_3, mask_exp_2_2,
      mask_exp_1_1, mask_exp_0_0
    )
    se1_1_0 <= ((~se_b) & mask[1]).replicate(2)
    se1_5_2 <= (~se_b).replicate(4)
    se1 <= cat(se1_5_2, se1_1_0)
  end
end
