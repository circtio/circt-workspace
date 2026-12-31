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
# //  Description:  XU SPR - DVC compare component
# //
# //*****************************************************************************

# dev/verilog/work/lq_spr_dvccmp.v:37 (fixed configuration)
class LqSprDvccmp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_spr_dvccmp"
  end

  input :en
  input :en00
  input :cmp, width: 8
  input :dvcm, width: 2
  input :dvcbe, width: 8
  output :dvc_cmpr

  wire :cmp_mask_or, width: 8
  wire :cmp_mask_and, width: 8
  wire :cmp_and
  wire :cmp_or
  wire :cmp_andor

  behavior do
    cmp_mask_or <= ((cmp | (~dvcbe)) & reduce_or(dvcbe).replicate(8))
    cmp_mask_and <= (cmp & dvcbe)
    cmp_and <= reduce_and(cmp_mask_or)
    cmp_or <= reduce_or(cmp_mask_and)
    _cmp_andor_1 = ((reduce_and(cmp_mask_or[7..6]) & reduce_or(dvcbe[7..6])) | (reduce_and(cmp_mask_or[5..4]) & reduce_or(dvcbe[5..4])))
    cmp_andor <= ((_cmp_andor_1 | (reduce_and(cmp_mask_or[3..2]) & reduce_or(dvcbe[3..2]))) | (reduce_and(cmp_mask_or[1..0]) & reduce_or(dvcbe[1..0])))
    dvc_cmpr <= case_expr(dvcm, {
      0 => en00,
      1 => (en & cmp_and),
      2 => (en & cmp_or)
    }, default: (en & cmp_andor), width: 1)
  end
end
