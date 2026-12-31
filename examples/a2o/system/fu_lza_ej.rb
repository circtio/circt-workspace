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

# dev/verilog/work/fu_lza_ej.v:34 (fixed configuration)
class FuLzaEj < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_lza_ej"
  end

  input :effsub
  input :sum, width: 163
  input :car, width: 110
  input :lzo_b, width: 163
  output :edge_t, width: 163

  wire :x0, width: 53
  wire :x1, width: 53
  wire :x2, width: 53
  wire :x1_b, width: 53
  wire :ej_b, width: 53
  wire :g_b, width: 110
  wire :z, width: 110
  wire :p, width: 110
  wire :g, width: 110
  wire :z_b, width: 110
  wire :p_b, width: 110
  wire :sum_52_b
  wire :lzo_54
  wire :gz, width: 108
  wire :zg, width: 108
  wire :gg, width: 108
  wire :zz, width: 108
  wire :e0_b, width: 110
  wire :e1_b, width: 110
  wire :e2_b
  wire :unused
  wire :edge_t_106_0, width: 107
  wire :edge_t_107_107
  wire :edge_t_108_108
  wire :edge_t_109_109
  wire :edge_t_162_110, width: 53
  wire :g_b_106_0, width: 107
  wire :g_b_107_107
  wire :g_b_108_108
  wire :g_b_109_109
  wire :z_106_0, width: 107
  wire :z_107_107
  wire :z_108_108
  wire :z_109_109
  wire :p_106_0, width: 107
  wire :p_107_107
  wire :p_108_108
  wire :p_109_109
  wire :g_106_0, width: 107
  wire :g_107_107
  wire :g_108_108
  wire :g_109_109
  wire :z_b_106_0, width: 107
  wire :z_b_107_107
  wire :z_b_108_108
  wire :z_b_109_109
  wire :p_b_106_0, width: 107
  wire :p_b_107_107
  wire :p_b_108_108
  wire :p_b_109_109
  wire :e0_b_106_0, width: 107
  wire :e0_b_107_107
  wire :e0_b_108_108
  wire :e0_b_109_109
  wire :e1_b_106_0, width: 107
  wire :e1_b_107_107
  wire :e1_b_108_108
  wire :e1_b_109_109
  wire :gz_106_0, width: 107
  wire :gz_107_107
  wire :zg_106_0, width: 107
  wire :zg_107_107
  wire :gg_106_0, width: 107
  wire :gg_107_107
  wire :zz_106_0, width: 107
  wire :zz_107_107

  behavior do
    unused <= ((((g_108_108 | z_b_109_109) | (~z_106_0[0])) | (~p_106_0[1])) | (~p_106_0[0]))
    x0 <= cat(lit(0, width: 1), effsub, sum[162..112])
    x1 <= cat(effsub, sum[162..111])
    x2 <= sum[162..110]
    x1_b <= (~x1)
    ej_b <= (~(x1_b & (x0 | x2)))
    sum_52_b <= (~sum[110])
    lzo_54 <= (~lzo_b[108])
    e2_b <= (~((sum[110] & z_109_109) | lzo_54))
    edge_t_106_0 <= (~((e0_b_106_0 & e1_b_106_0) & lzo_b[106..0]))
    edge_t_107_107 <= (~((e0_b_107_107 & e1_b_107_107) & lzo_b[107]))
    edge_t_108_108 <= (~((e0_b_108_108 & e1_b_108_108) & e2_b))
    edge_t_109_109 <= (~((lzo_b[109] & e0_b_109_109) & e1_b_109_109))
    edge_t_162_110 <= (~(ej_b & lzo_b[162..110]))
    edge_t <= cat(edge_t_162_110, edge_t_109_109, edge_t_108_108, edge_t_107_107, edge_t_106_0)
    g_b_106_0 <= (~(sum[106..0] & car[106..0]))
    g_b_107_107 <= (~(sum[107] & car[107]))
    g_b_108_108 <= (~(sum[108] & car[108]))
    g_b_109_109 <= (~(sum[109] & car[109]))
    g_b <= cat(g_b_109_109, g_b_108_108, g_b_107_107, g_b_106_0)
    z_106_0 <= (~(sum[106..0] | car[106..0]))
    z_107_107 <= (~(sum[107] | car[107]))
    z_108_108 <= (~(sum[108] | car[108]))
    z_109_109 <= (~(sum[109] | car[109]))
    z <= cat(z_109_109, z_108_108, z_107_107, z_106_0)
    p_106_0 <= (sum[106..0] ^ car[106..0])
    p_107_107 <= (sum[107] ^ car[107])
    p_108_108 <= (sum[108] ^ car[108])
    p_109_109 <= (sum[109] ^ car[109])
    p <= cat(p_109_109, p_108_108, p_107_107, p_106_0)
    g_106_0 <= (~g_b_106_0)
    g_107_107 <= (~g_b_107_107)
    g_108_108 <= (~g_b_108_108)
    g_109_109 <= (~g_b_109_109)
    g <= cat(g_109_109, g_108_108, g_107_107, g_106_0)
    z_b_106_0 <= (~z_106_0)
    z_b_107_107 <= (~z_107_107)
    z_b_108_108 <= (~z_108_108)
    z_b_109_109 <= (~z_109_109)
    z_b <= cat(z_b_109_109, z_b_108_108, z_b_107_107, z_b_106_0)
    p_b_106_0 <= (~p_106_0)
    p_b_107_107 <= (~p_107_107)
    p_b_108_108 <= (~p_108_108)
    p_b_109_109 <= (~p_109_109)
    p_b <= cat(p_b_109_109, p_b_108_108, p_b_107_107, p_b_106_0)
    e0_b_106_0 <= (~(cat(p_b_108_108, p_b_107_107, (~p_106_0[106..2])) & (gg_106_0 | zz_106_0)))
    e0_b_107_107 <= (~(p_109_109 & (gg_107_107 | zz_107_107)))
    e0_b_108_108 <= (~((sum_52_b & p_109_109) & z_b_108_108))
    e0_b_109_109 <= (~(sum[111] & sum_52_b))
    e0_b <= cat(e0_b_109_109, e0_b_108_108, e0_b_107_107, e0_b_106_0)
    e1_b_106_0 <= (~(cat(p_108_108, p_107_107, (sum[106..2] ^ car[106..2])) & (gz_106_0 | zg_106_0)))
    e1_b_107_107 <= (~(p_b_109_109 & (gz_107_107 | zg_107_107)))
    e1_b_108_108 <= (~((sum[110] & p_109_109) & g_b_108_108))
    e1_b_109_109 <= (~(sum_52_b & g_109_109))
    e1_b <= cat(e1_b_109_109, e1_b_108_108, e1_b_107_107, e1_b_106_0)
    gz_106_0 <= (~(cat(g_b_107_107, (~(sum[106..1] & car[106..1]))) | z_106_0))
    gz_107_107 <= (~(g_b_108_108 | z_107_107))
    gz <= cat(gz_107_107, gz_106_0)
    zg_106_0 <= (~(cat(z_b_107_107, (~z_106_0[106..1])) | g_106_0))
    zg_107_107 <= (~(z_b_108_108 | g_107_107))
    zg <= cat(zg_107_107, zg_106_0)
    gg_106_0 <= (~(cat(g_b_107_107, (~(sum[106..1] & car[106..1]))) | g_106_0))
    gg_107_107 <= (~(g_b_108_108 | g_107_107))
    gg <= cat(gg_107_107, gg_106_0)
    zz_106_0 <= (~(cat(z_b_107_107, (~z_106_0[106..1])) | z_106_0))
    zz_107_107 <= (~(z_b_108_108 | z_107_107))
    zz <= cat(zz_107_107, zz_106_0)
  end
end
