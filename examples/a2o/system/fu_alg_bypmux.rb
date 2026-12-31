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

# dev/verilog/work/fu_alg_bypmux.v:33 (fixed configuration)
class FuAlgBypmux < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_alg_bypmux"
  end

  input :ex3_byp_sel_byp_neg
  input :ex3_byp_sel_byp_pos
  input :ex3_byp_sel_neg
  input :ex3_byp_sel_pos
  input :ex3_prd_sel_neg_hi
  input :ex3_prd_sel_neg_lo
  input :ex3_prd_sel_neg_lohi
  input :ex3_prd_sel_pos_hi
  input :ex3_prd_sel_pos_lo
  input :ex3_prd_sel_pos_lohi
  input :ex3_sh_lvl3, width: 163
  input :f_fmt_ex3_pass_frac, width: 53
  output :f_alg_ex3_res, width: 163

  wire :m0_b, width: 163
  wire :m1_b, width: 163
  wire :ex3_sh_lvl3_b, width: 163
  wire :f_fmt_ex3_pass_frac_b, width: 53
  wire :m0_b_31_0, width: 32
  wire :m0_b_63_32, width: 32
  wire :m0_b_109_64, width: 46
  wire :m0_b_162_110, width: 53
  wire :m1_b_31_0, width: 32
  wire :m1_b_63_32, width: 32
  wire :m1_b_109_64, width: 46
  wire :m1_b_162_110, width: 53

  behavior do
    ex3_sh_lvl3_b <= (~ex3_sh_lvl3)
    f_fmt_ex3_pass_frac_b <= (~f_fmt_ex3_pass_frac)
    f_alg_ex3_res <= (~(m0_b & m1_b))
    m0_b_31_0 <= (~(ex3_prd_sel_pos_lo.replicate(32) & ex3_sh_lvl3[31..0]))
    m0_b_63_32 <= (~(ex3_prd_sel_pos_lohi.replicate(32) & ex3_sh_lvl3[63..32]))
    m0_b_109_64 <= (~(ex3_prd_sel_pos_hi.replicate(46) & ex3_sh_lvl3[109..64]))
    _m0_b_162_110_1 = ((ex3_byp_sel_pos.replicate(53) & ex3_sh_lvl3[162..110]) | (ex3_byp_sel_neg.replicate(53) & ex3_sh_lvl3_b[162..110]))
    m0_b_162_110 <= (~_m0_b_162_110_1)
    m0_b <= cat(m0_b_162_110, m0_b_109_64, m0_b_63_32, m0_b_31_0)
    m1_b_31_0 <= (~(ex3_prd_sel_neg_lo.replicate(32) & ex3_sh_lvl3_b[31..0]))
    m1_b_63_32 <= (~(ex3_prd_sel_neg_lohi.replicate(32) & ex3_sh_lvl3_b[63..32]))
    m1_b_109_64 <= (~(ex3_prd_sel_neg_hi.replicate(46) & ex3_sh_lvl3_b[109..64]))
    _m1_b_162_110_2 = ((ex3_byp_sel_byp_pos.replicate(53) & f_fmt_ex3_pass_frac) | (ex3_byp_sel_byp_neg.replicate(53) & f_fmt_ex3_pass_frac_b))
    m1_b_162_110 <= (~_m1_b_162_110_2)
    m1_b <= cat(m1_b_162_110, m1_b_109_64, m1_b_63_32, m1_b_31_0)
  end
end
