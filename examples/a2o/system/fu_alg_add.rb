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

# dev/verilog/work/fu_alg_add.v:33 (fixed configuration)
class FuAlgAdd < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_alg_add"
  end

  input :vdd
  input :gnd
  input :f_byp_alg_ex2_b_expo, width: 13
  input :f_byp_alg_ex2_a_expo, width: 13
  input :f_byp_alg_ex2_c_expo, width: 13
  input :ex2_sel_special_b
  output :ex2_bsha_6_o
  output :ex2_bsha_7_o
  output :ex2_bsha_8_o
  output :ex2_bsha_9_o
  output :ex2_bsha_neg_o
  output :ex2_sh_ovf
  output :ex2_sh_unf_x
  output :ex2_lvl1_shdcd000_b
  output :ex2_lvl1_shdcd001_b
  output :ex2_lvl1_shdcd002_b
  output :ex2_lvl1_shdcd003_b
  output :ex2_lvl2_shdcd000
  output :ex2_lvl2_shdcd004
  output :ex2_lvl2_shdcd008
  output :ex2_lvl2_shdcd012
  output :ex2_lvl3_shdcd000
  output :ex2_lvl3_shdcd016
  output :ex2_lvl3_shdcd032
  output :ex2_lvl3_shdcd048
  output :ex2_lvl3_shdcd064
  output :ex2_lvl3_shdcd080
  output :ex2_lvl3_shdcd096
  output :ex2_lvl3_shdcd112
  output :ex2_lvl3_shdcd128
  output :ex2_lvl3_shdcd144
  output :ex2_lvl3_shdcd160
  output :ex2_lvl3_shdcd176
  output :ex2_lvl3_shdcd192
  output :ex2_lvl3_shdcd208
  output :ex2_lvl3_shdcd224
  output :ex2_lvl3_shdcd240

  wire :ex2_bsha_sim_c, width: 13
  wire :ex2_bsha_sim_p, width: 13
  wire :ex2_bsha_sim_g, width: 12
  wire :ex2_bsha_sim, width: 13
  wire :ex2_b_expo_b, width: 13
  wire :ex2_a_expo_b, width: 12
  wire :ex2_c_expo_b, width: 12
  wire :ex2_bsha_neg
  wire :ex2_sh_ovf_b
  wire :ex2_alg_sx, width: 13
  wire :ex2_alg_cx, width: 13
  wire :ex2_alg_add_p, width: 12
  wire :ex2_alg_add_g_b, width: 11
  wire :ex2_alg_add_t_b, width: 10
  wire :ex2_bsha_6_b
  wire :ex2_bsha_7_b
  wire :ex2_bsha_8_b
  wire :ex2_bsha_9_b
  wire :ex2_67_dcd00_b
  wire :ex2_67_dcd01_b
  wire :ex2_67_dcd10_b
  wire :ex2_67_dcd11_b
  wire :ex2_89_dcd00_b
  wire :ex2_89_dcd01_b
  wire :ex2_89_dcd10_b
  wire :ex2_89_dcd11_b
  wire :ex2_lv2_0pg0_b
  wire :ex2_lv2_0pg1_b
  wire :ex2_lv2_0pk0_b
  wire :ex2_lv2_0pk1_b
  wire :ex2_lv2_0pp0_b
  wire :ex2_lv2_0pp1_b
  wire :ex2_lv2_1pg0_b
  wire :ex2_lv2_1pg1_b
  wire :ex2_lv2_1pk0_b
  wire :ex2_lv2_1pk1_b
  wire :ex2_lv2_1pp0_b
  wire :ex2_lv2_1pp1_b
  wire :ex2_lv2_shdcd000
  wire :ex2_lv2_shdcd004
  wire :ex2_lv2_shdcd008
  wire :ex2_lv2_shdcd012
  wire :ex2_lvl2_shdcd000_b
  wire :ex2_lvl2_shdcd004_b
  wire :ex2_lvl2_shdcd008_b
  wire :ex2_lvl2_shdcd012_b
  wire :ex2_alg_add_c_b, width: 4
  wire :ex2_g02_12
  wire :ex2_g02_12_b
  wire :ex2_bsha_13_b
  wire :ex2_bsha_13
  wire :ex2_bsha_12_b
  wire :ex2_bsha_12
  wire :ex2_lv2_ci11n_en_b
  wire :ex2_lv2_ci11p_en_b
  wire :ex2_lv2_ci11n_en
  wire :ex2_lv2_ci11p_en
  wire :ex2_g02_10
  wire :ex2_t02_10
  wire :ex2_g04_10_b
  wire :ex2_lv2_g11_x
  wire :ex2_lv2_g11_b
  wire :ex2_lv2_g11
  wire :ex2_lv2_k11_b
  wire :ex2_lv2_k11
  wire :ex2_lv2_p11_b
  wire :ex2_lv2_p11
  wire :ex2_lv2_p10_b
  wire :ex2_lv2_p10
  wire :ex2_g04_10
  wire :ex2_g02_6
  wire :ex2_g02_7
  wire :ex2_g02_8
  wire :ex2_g02_9
  wire :ex2_t02_6
  wire :ex2_t02_7
  wire :ex2_t02_8
  wire :ex2_t02_9
  wire :ex2_g04_6_b
  wire :ex2_g04_7_b
  wire :ex2_g04_8_b
  wire :ex2_g04_9_b
  wire :ex2_t04_6_b
  wire :ex2_t04_7_b
  wire :ex2_t04_8_b
  wire :ex2_t04_9_b
  wire :ex2_g08_6
  wire :ex2_g04_7
  wire :ex2_g04_8
  wire :ex2_g04_9
  wire :ex2_t04_7
  wire :ex2_t04_8
  wire :ex2_t04_9
  wire :ex2_bsha_6
  wire :ex2_bsha_7
  wire :ex2_bsha_8
  wire :ex2_bsha_9
  wire :ex2_g02_4
  wire :ex2_g02_2
  wire :ex2_t02_4
  wire :ex2_t02_2
  wire :ex2_g04_2_b
  wire :ex2_t04_2_b
  wire :ex2_ones_2t3_b
  wire :ex2_ones_4t5_b
  wire :ex2_ones_2t5
  wire :ex2_ones_2t5_b
  wire :ex2_zero_2_b
  wire :ex2_zero_3_b
  wire :ex2_zero_4_b
  wire :ex2_zero_5
  wire :ex2_zero_5_b
  wire :ex2_zero_2t3
  wire :ex2_zero_4t5
  wire :ex2_zero_2t5_b
  wire :pos_if_pco6
  wire :pos_if_nco6
  wire :pos_if_pco6_b
  wire :pos_if_nco6_b
  wire :unf_if_nco6_b
  wire :unf_if_pco6_b
  wire :ex2_g08_6_b
  wire :ex2_bsha_pos
  wire :ex2_bsha_6_i
  wire :ex2_bsha_7_i
  wire :ex2_bsha_8_i
  wire :ex2_bsha_9_i
  wire :ex2_ack_s, width: 13
  wire :ex2_ack_c, width: 12
  wire :sha32_01_a
  wire :sha32_01_b
  wire :sha32_01_c
  wire :sha32_01_car
  wire :sha32_01_sum
  wire :sha32_02_a
  wire :sha32_02_b
  wire :sha32_02_c
  wire :sha32_02_car
  wire :sha32_02_sum
  wire :sha32_03_a
  wire :sha32_03_b
  wire :sha32_03_c
  wire :sha32_03_car
  wire :sha32_03_sum
  wire :sha32_04_a
  wire :sha32_04_b
  wire :sha32_04_c
  wire :sha32_04_car
  wire :sha32_04_sum
  wire :sha32_05_a
  wire :sha32_05_b
  wire :sha32_05_c
  wire :sha32_05_car
  wire :sha32_05_sum
  wire :sha32_06_a
  wire :sha32_06_b
  wire :sha32_06_c
  wire :sha32_06_car
  wire :sha32_06_sum
  wire :sha32_07_a
  wire :sha32_07_b
  wire :sha32_07_c
  wire :sha32_07_car
  wire :sha32_07_sum
  wire :sha32_08_a
  wire :sha32_08_b
  wire :sha32_08_c
  wire :sha32_08_car
  wire :sha32_08_sum
  wire :sha32_09_a
  wire :sha32_09_b
  wire :sha32_09_c
  wire :sha32_09_car
  wire :sha32_09_sum
  wire :sha32_10_a
  wire :sha32_10_b
  wire :sha32_10_c
  wire :sha32_10_car
  wire :sha32_10_sum
  wire :sha32_11_a
  wire :sha32_11_b
  wire :sha32_11_c
  wire :sha32_11_car
  wire :sha32_11_sum
  wire :sha32_12_a
  wire :sha32_12_b
  wire :sha32_12_c
  wire :sha32_12_car
  wire :sha32_12_sum
  wire :sha32_13_a
  wire :sha32_13_b
  wire :sha32_13_c
  wire :sha32_13_car
  wire :sha32_13_sum
  wire :ex2_bsha_sim_p_0_0
  wire :ex2_bsha_sim_p_12_1, width: 12
  wire :ex2_bsha_sim_g_11_1, width: 11
  wire :ex2_bsha_sim_c_1_1
  wire :ex2_bsha_sim_c_2_2
  wire :ex2_bsha_sim_c_3_3
  wire :ex2_bsha_sim_c_4_4
  wire :ex2_bsha_sim_c_5_5
  wire :ex2_bsha_sim_c_6_6
  wire :ex2_bsha_sim_c_7_7
  wire :ex2_bsha_sim_c_8_8
  wire :ex2_bsha_sim_c_9_9
  wire :ex2_bsha_sim_c_10_10
  wire :ex2_bsha_sim_c_11_11
  wire :ex2_bsha_sim_c_12_12
  wire :ex2_ack_s_0_0
  wire :ex2_ack_s_1_1
  wire :ex2_ack_s_2_2
  wire :ex2_ack_s_3_3
  wire :ex2_ack_s_4_4
  wire :ex2_ack_s_5_5
  wire :ex2_ack_s_6_6
  wire :ex2_ack_s_7_7
  wire :ex2_ack_s_8_8
  wire :ex2_ack_s_9_9
  wire :ex2_ack_s_10_10
  wire :ex2_ack_s_11_11
  wire :ex2_ack_s_12_12
  wire :ex2_ack_c_0_0
  wire :ex2_ack_c_1_1
  wire :ex2_ack_c_2_2
  wire :ex2_ack_c_3_3
  wire :ex2_ack_c_4_4
  wire :ex2_ack_c_5_5
  wire :ex2_ack_c_6_6
  wire :ex2_ack_c_7_7
  wire :ex2_ack_c_8_8
  wire :ex2_ack_c_9_9
  wire :ex2_ack_c_10_10
  wire :ex2_ack_c_11_11
  wire :ex2_alg_add_p_0_0
  wire :ex2_alg_add_p_1_1
  wire :ex2_alg_add_p_2_2
  wire :ex2_alg_add_p_3_3
  wire :ex2_alg_add_p_4_4
  wire :ex2_alg_add_p_5_5
  wire :ex2_alg_add_p_6_6
  wire :ex2_alg_add_p_7_7
  wire :ex2_alg_add_p_8_8
  wire :ex2_alg_add_p_9_9
  wire :ex2_alg_add_p_10_10
  wire :ex2_alg_add_p_11_11
  wire :ex2_alg_add_g_b_0_0
  wire :ex2_alg_add_g_b_1_1
  wire :ex2_alg_add_g_b_2_2
  wire :ex2_alg_add_g_b_3_3
  wire :ex2_alg_add_g_b_4_4
  wire :ex2_alg_add_g_b_5_5
  wire :ex2_alg_add_g_b_6_6
  wire :ex2_alg_add_g_b_7_7
  wire :ex2_alg_add_g_b_8_8
  wire :ex2_alg_add_g_b_9_9
  wire :ex2_alg_add_g_b_10_10
  wire :ex2_alg_add_t_b_0_0
  wire :ex2_alg_add_t_b_1_1
  wire :ex2_alg_add_t_b_2_2
  wire :ex2_alg_add_t_b_3_3
  wire :ex2_alg_add_t_b_4_4
  wire :ex2_alg_add_t_b_5_5
  wire :ex2_alg_add_t_b_6_6
  wire :ex2_alg_add_t_b_7_7
  wire :ex2_alg_add_t_b_8_8
  wire :ex2_alg_add_t_b_9_9
  wire :ex2_alg_add_c_b_0_0
  wire :ex2_alg_add_c_b_1_1
  wire :ex2_alg_add_c_b_2_2
  wire :ex2_alg_add_c_b_3_3

  instance :sha32_01, TriCsa32
  port :sha32_01_a => [:sha32_01, :a]
  port :sha32_01_b => [:sha32_01, :b]
  port :sha32_01_c => [:sha32_01, :c]
  port [:sha32_01, :car] => :sha32_01_car
  port [:sha32_01, :sum] => :sha32_01_sum
  port :vdd => [:sha32_01, :vd]
  port :gnd => [:sha32_01, :gd]

  instance :sha32_02, TriCsa32
  port :sha32_02_a => [:sha32_02, :a]
  port :sha32_02_b => [:sha32_02, :b]
  port :sha32_02_c => [:sha32_02, :c]
  port [:sha32_02, :car] => :sha32_02_car
  port [:sha32_02, :sum] => :sha32_02_sum
  port :vdd => [:sha32_02, :vd]
  port :gnd => [:sha32_02, :gd]

  instance :sha32_03, TriCsa32
  port :sha32_03_a => [:sha32_03, :a]
  port :sha32_03_b => [:sha32_03, :b]
  port :sha32_03_c => [:sha32_03, :c]
  port [:sha32_03, :car] => :sha32_03_car
  port [:sha32_03, :sum] => :sha32_03_sum
  port :vdd => [:sha32_03, :vd]
  port :gnd => [:sha32_03, :gd]

  instance :sha32_04, TriCsa32
  port :sha32_04_a => [:sha32_04, :a]
  port :sha32_04_b => [:sha32_04, :b]
  port :sha32_04_c => [:sha32_04, :c]
  port [:sha32_04, :car] => :sha32_04_car
  port [:sha32_04, :sum] => :sha32_04_sum
  port :vdd => [:sha32_04, :vd]
  port :gnd => [:sha32_04, :gd]

  instance :sha32_05, TriCsa32
  port :sha32_05_a => [:sha32_05, :a]
  port :sha32_05_b => [:sha32_05, :b]
  port :sha32_05_c => [:sha32_05, :c]
  port [:sha32_05, :car] => :sha32_05_car
  port [:sha32_05, :sum] => :sha32_05_sum
  port :vdd => [:sha32_05, :vd]
  port :gnd => [:sha32_05, :gd]

  instance :sha32_06, TriCsa32
  port :sha32_06_a => [:sha32_06, :a]
  port :sha32_06_b => [:sha32_06, :b]
  port :sha32_06_c => [:sha32_06, :c]
  port [:sha32_06, :car] => :sha32_06_car
  port [:sha32_06, :sum] => :sha32_06_sum
  port :vdd => [:sha32_06, :vd]
  port :gnd => [:sha32_06, :gd]

  instance :sha32_07, TriCsa32
  port :sha32_07_a => [:sha32_07, :a]
  port :sha32_07_b => [:sha32_07, :b]
  port :sha32_07_c => [:sha32_07, :c]
  port [:sha32_07, :car] => :sha32_07_car
  port [:sha32_07, :sum] => :sha32_07_sum
  port :vdd => [:sha32_07, :vd]
  port :gnd => [:sha32_07, :gd]

  instance :sha32_08, TriCsa32
  port :sha32_08_a => [:sha32_08, :a]
  port :sha32_08_b => [:sha32_08, :b]
  port :sha32_08_c => [:sha32_08, :c]
  port [:sha32_08, :car] => :sha32_08_car
  port [:sha32_08, :sum] => :sha32_08_sum
  port :vdd => [:sha32_08, :vd]
  port :gnd => [:sha32_08, :gd]

  instance :sha32_09, TriCsa32
  port :sha32_09_a => [:sha32_09, :a]
  port :sha32_09_b => [:sha32_09, :b]
  port :sha32_09_c => [:sha32_09, :c]
  port [:sha32_09, :car] => :sha32_09_car
  port [:sha32_09, :sum] => :sha32_09_sum
  port :vdd => [:sha32_09, :vd]
  port :gnd => [:sha32_09, :gd]

  instance :sha32_10, TriCsa32
  port :sha32_10_a => [:sha32_10, :a]
  port :sha32_10_b => [:sha32_10, :b]
  port :sha32_10_c => [:sha32_10, :c]
  port [:sha32_10, :car] => :sha32_10_car
  port [:sha32_10, :sum] => :sha32_10_sum
  port :vdd => [:sha32_10, :vd]
  port :gnd => [:sha32_10, :gd]

  instance :sha32_11, TriCsa32
  port :sha32_11_a => [:sha32_11, :a]
  port :sha32_11_b => [:sha32_11, :b]
  port :sha32_11_c => [:sha32_11, :c]
  port [:sha32_11, :car] => :sha32_11_car
  port [:sha32_11, :sum] => :sha32_11_sum
  port :vdd => [:sha32_11, :vd]
  port :gnd => [:sha32_11, :gd]

  instance :sha32_12, TriCsa32
  port :sha32_12_a => [:sha32_12, :a]
  port :sha32_12_b => [:sha32_12, :b]
  port :sha32_12_c => [:sha32_12, :c]
  port [:sha32_12, :car] => :sha32_12_car
  port [:sha32_12, :sum] => :sha32_12_sum
  port :vdd => [:sha32_12, :vd]
  port :gnd => [:sha32_12, :gd]

  instance :sha32_13, TriCsa32
  port :sha32_13_a => [:sha32_13, :a]
  port :sha32_13_b => [:sha32_13, :b]
  port :sha32_13_c => [:sha32_13, :c]
  port [:sha32_13, :car] => :sha32_13_car
  port [:sha32_13, :sum] => :sha32_13_sum
  port :vdd => [:sha32_13, :vd]
  port :gnd => [:sha32_13, :gd]

  behavior do
    ex2_bsha_sim <= (ex2_bsha_sim_p ^ ex2_bsha_sim_c)
    ex2_a_expo_b <= (~f_byp_alg_ex2_a_expo[11..0])
    ex2_c_expo_b <= (~f_byp_alg_ex2_c_expo[11..0])
    ex2_b_expo_b <= (~f_byp_alg_ex2_b_expo)
    ex2_g02_12 <= (~ex2_alg_add_g_b_0_0)
    ex2_g02_12_b <= (~ex2_g02_12)
    ex2_bsha_13_b <= (~sha32_13_sum)
    ex2_bsha_13 <= (~ex2_bsha_13_b)
    ex2_bsha_12_b <= (~ex2_alg_add_p_0_0)
    ex2_bsha_12 <= (~ex2_bsha_12_b)
    ex2_lv2_ci11n_en_b <= (~(ex2_sel_special_b & ex2_g02_12_b))
    ex2_lv2_ci11p_en_b <= (~(ex2_sel_special_b & ex2_g02_12))
    ex2_lv2_ci11n_en <= (~ex2_lv2_ci11n_en_b)
    ex2_lv2_ci11p_en <= (~ex2_lv2_ci11p_en_b)
    ex2_g02_10 <= (~(ex2_alg_add_g_b_2_2 & (ex2_alg_add_t_b_1_1 | ex2_alg_add_g_b_1_1)))
    ex2_t02_10 <= (~(ex2_alg_add_t_b_1_1 | ex2_alg_add_t_b_0_0))
    ex2_g04_10_b <= (~(ex2_g02_10 | (ex2_t02_10 & ex2_g02_12)))
    ex2_lv2_g11_x <= (~ex2_alg_add_g_b_1_1)
    ex2_lv2_g11_b <= (~ex2_lv2_g11_x)
    ex2_lv2_g11 <= (~ex2_lv2_g11_b)
    ex2_lv2_k11_b <= (~ex2_alg_add_t_b_0_0)
    ex2_lv2_k11 <= (~ex2_lv2_k11_b)
    ex2_lv2_p11_b <= (~ex2_alg_add_p_1_1)
    ex2_lv2_p11 <= (~ex2_lv2_p11_b)
    ex2_lv2_p10_b <= (~ex2_alg_add_p_2_2)
    ex2_lv2_p10 <= (~ex2_lv2_p10_b)
    ex2_g04_10 <= (~ex2_g04_10_b)
    ex2_g02_6 <= (~(ex2_alg_add_g_b_6_6 & (ex2_alg_add_t_b_5_5 | ex2_alg_add_g_b_5_5)))
    ex2_g02_7 <= (~(ex2_alg_add_g_b_5_5 & (ex2_alg_add_t_b_4_4 | ex2_alg_add_g_b_4_4)))
    ex2_g02_8 <= (~(ex2_alg_add_g_b_4_4 & (ex2_alg_add_t_b_3_3 | ex2_alg_add_g_b_3_3)))
    ex2_g02_9 <= (~ex2_alg_add_g_b_3_3)
    ex2_t02_6 <= (~(ex2_alg_add_t_b_5_5 | ex2_alg_add_t_b_4_4))
    ex2_t02_7 <= (~(ex2_alg_add_t_b_4_4 | ex2_alg_add_t_b_3_3))
    ex2_t02_8 <= (~(ex2_alg_add_t_b_3_3 | ex2_alg_add_t_b_2_2))
    ex2_t02_9 <= (~ex2_alg_add_t_b_2_2)
    ex2_g04_6_b <= (~(ex2_g02_6 | (ex2_t02_6 & ex2_g02_8)))
    ex2_g04_7_b <= (~(ex2_g02_7 | (ex2_t02_7 & ex2_g02_9)))
    ex2_g04_8_b <= (~ex2_g02_8)
    ex2_g04_9_b <= (~ex2_g02_9)
    ex2_t04_6_b <= (~(ex2_t02_6 & ex2_t02_8))
    ex2_t04_7_b <= (~(ex2_t02_7 & ex2_t02_9))
    ex2_t04_8_b <= (~ex2_t02_8)
    ex2_t04_9_b <= (~ex2_t02_9)
    ex2_g08_6 <= (~(ex2_g04_6_b & (ex2_t04_6_b | ex2_g04_10_b)))
    ex2_g04_7 <= (~ex2_g04_7_b)
    ex2_g04_8 <= (~ex2_g04_8_b)
    ex2_g04_9 <= (~ex2_g04_9_b)
    ex2_t04_7 <= (~ex2_t04_7_b)
    ex2_t04_8 <= (~ex2_t04_8_b)
    ex2_t04_9 <= (~ex2_t04_9_b)
    ex2_bsha_6 <= (~(ex2_alg_add_p_6_6 ^ ex2_alg_add_c_b_3_3))
    ex2_bsha_7 <= (~(ex2_alg_add_p_5_5 ^ ex2_alg_add_c_b_2_2))
    ex2_bsha_8 <= (~(ex2_alg_add_p_4_4 ^ ex2_alg_add_c_b_1_1))
    ex2_bsha_9 <= (~(ex2_alg_add_p_3_3 ^ ex2_alg_add_c_b_0_0))
    ex2_bsha_6_i <= (~ex2_bsha_6)
    ex2_bsha_7_i <= (~ex2_bsha_7)
    ex2_bsha_8_i <= (~ex2_bsha_8)
    ex2_bsha_9_i <= (~ex2_bsha_9)
    ex2_bsha_6_o <= (~ex2_bsha_6_i)
    ex2_bsha_7_o <= (~ex2_bsha_7_i)
    ex2_bsha_8_o <= (~ex2_bsha_8_i)
    ex2_bsha_9_o <= (~ex2_bsha_9_i)
    ex2_g02_2 <= (~(ex2_alg_add_g_b_10_10 & (ex2_alg_add_t_b_9_9 | ex2_alg_add_g_b_9_9)))
    ex2_g02_4 <= (~(ex2_alg_add_g_b_8_8 & (ex2_alg_add_t_b_7_7 | ex2_alg_add_g_b_7_7)))
    ex2_t02_2 <= (~(ex2_alg_add_t_b_9_9 | ex2_alg_add_t_b_8_8))
    ex2_t02_4 <= (~(ex2_alg_add_g_b_8_8 & (ex2_alg_add_t_b_7_7 | ex2_alg_add_t_b_6_6)))
    ex2_g04_2_b <= (~(ex2_g02_2 | (ex2_t02_2 & ex2_g02_4)))
    ex2_t04_2_b <= (~(ex2_g02_2 | (ex2_t02_2 & ex2_t02_4)))
    ex2_ones_2t3_b <= (~(ex2_alg_add_p_10_10 & ex2_alg_add_p_9_9))
    ex2_ones_4t5_b <= (~(ex2_alg_add_p_8_8 & ex2_alg_add_p_7_7))
    ex2_ones_2t5 <= (~(ex2_ones_2t3_b | ex2_ones_4t5_b))
    ex2_ones_2t5_b <= (~ex2_ones_2t5)
    ex2_zero_2_b <= (~(ex2_alg_add_p_10_10 ^ ex2_alg_add_t_b_8_8))
    ex2_zero_3_b <= (~(ex2_alg_add_p_9_9 ^ ex2_alg_add_t_b_7_7))
    ex2_zero_4_b <= (~(ex2_alg_add_p_8_8 ^ ex2_alg_add_t_b_6_6))
    ex2_zero_5 <= (~ex2_alg_add_p_7_7)
    ex2_zero_5_b <= (~ex2_zero_5)
    ex2_zero_2t3 <= (~(ex2_zero_2_b | ex2_zero_3_b))
    ex2_zero_4t5 <= (~(ex2_zero_4_b | ex2_zero_5_b))
    ex2_zero_2t5_b <= (~(ex2_zero_2t3 & ex2_zero_4t5))
    pos_if_pco6 <= (ex2_alg_add_p_11_11 ^ ex2_t04_2_b)
    pos_if_nco6 <= (ex2_alg_add_p_11_11 ^ ex2_g04_2_b)
    pos_if_pco6_b <= (~pos_if_pco6)
    pos_if_nco6_b <= (~pos_if_nco6)
    unf_if_nco6_b <= (~(pos_if_nco6 & ex2_zero_2t5_b))
    unf_if_pco6_b <= (~(pos_if_pco6 & ex2_ones_2t5_b))
    ex2_g08_6_b <= (~ex2_g08_6)
    ex2_bsha_pos <= (~((pos_if_pco6_b & ex2_g08_6) | (pos_if_nco6_b & ex2_g08_6_b)))
    ex2_sh_ovf_b <= (~((pos_if_pco6_b & ex2_g08_6) | (pos_if_nco6_b & ex2_g08_6_b)))
    ex2_sh_unf_x <= (~((unf_if_pco6_b & ex2_g08_6) | (unf_if_nco6_b & ex2_g08_6_b)))
    ex2_bsha_neg <= (~ex2_bsha_pos)
    ex2_bsha_neg_o <= (~ex2_bsha_pos)
    ex2_sh_ovf <= (~ex2_sh_ovf_b)
    ex2_lvl1_shdcd000_b <= (~(ex2_bsha_12_b & ex2_bsha_13_b))
    ex2_lvl1_shdcd001_b <= (~(ex2_bsha_12_b & ex2_bsha_13))
    ex2_lvl1_shdcd002_b <= (~(ex2_bsha_12 & ex2_bsha_13_b))
    ex2_lvl1_shdcd003_b <= (~(ex2_bsha_12 & ex2_bsha_13))
    ex2_lv2_0pg0_b <= (~((ex2_lv2_p10_b & ex2_lv2_g11) & ex2_lv2_ci11n_en))
    ex2_lv2_0pg1_b <= (~((ex2_lv2_p10_b & ex2_lv2_g11) & ex2_lv2_ci11p_en))
    ex2_lv2_0pk0_b <= (~((ex2_lv2_p10_b & ex2_lv2_k11) & ex2_lv2_ci11n_en))
    ex2_lv2_0pk1_b <= (~((ex2_lv2_p10_b & ex2_lv2_k11) & ex2_lv2_ci11p_en))
    ex2_lv2_0pp0_b <= (~((ex2_lv2_p10_b & ex2_lv2_p11) & ex2_lv2_ci11n_en))
    ex2_lv2_0pp1_b <= (~((ex2_lv2_p10_b & ex2_lv2_p11) & ex2_lv2_ci11p_en))
    ex2_lv2_1pg0_b <= (~((ex2_lv2_p10 & ex2_lv2_g11) & ex2_lv2_ci11n_en))
    ex2_lv2_1pg1_b <= (~((ex2_lv2_p10 & ex2_lv2_g11) & ex2_lv2_ci11p_en))
    ex2_lv2_1pk0_b <= (~((ex2_lv2_p10 & ex2_lv2_k11) & ex2_lv2_ci11n_en))
    ex2_lv2_1pk1_b <= (~((ex2_lv2_p10 & ex2_lv2_k11) & ex2_lv2_ci11p_en))
    ex2_lv2_1pp0_b <= (~((ex2_lv2_p10 & ex2_lv2_p11) & ex2_lv2_ci11n_en))
    ex2_lv2_1pp1_b <= (~((ex2_lv2_p10 & ex2_lv2_p11) & ex2_lv2_ci11p_en))
    ex2_lv2_shdcd000 <= (~((ex2_lv2_0pk0_b & ex2_lv2_1pg0_b) & ex2_lv2_1pp1_b))
    ex2_lv2_shdcd004 <= (~((ex2_lv2_0pp0_b & ex2_lv2_0pk1_b) & ex2_lv2_1pg1_b))
    ex2_lv2_shdcd008 <= (~((ex2_lv2_0pg0_b & ex2_lv2_1pk0_b) & ex2_lv2_0pp1_b))
    ex2_lv2_shdcd012 <= (~((ex2_lv2_1pp0_b & ex2_lv2_0pg1_b) & ex2_lv2_1pk1_b))
    ex2_lvl2_shdcd000_b <= (~ex2_lv2_shdcd000)
    ex2_lvl2_shdcd004_b <= (~ex2_lv2_shdcd004)
    ex2_lvl2_shdcd008_b <= (~ex2_lv2_shdcd008)
    ex2_lvl2_shdcd012_b <= (~ex2_lv2_shdcd012)
    ex2_lvl2_shdcd000 <= (~ex2_lvl2_shdcd000_b)
    ex2_lvl2_shdcd004 <= (~ex2_lvl2_shdcd004_b)
    ex2_lvl2_shdcd008 <= (~ex2_lvl2_shdcd008_b)
    ex2_lvl2_shdcd012 <= (~ex2_lvl2_shdcd012_b)
    ex2_bsha_6_b <= (~ex2_bsha_6)
    ex2_bsha_7_b <= (~ex2_bsha_7)
    ex2_bsha_8_b <= (~ex2_bsha_8)
    ex2_bsha_9_b <= (~ex2_bsha_9)
    ex2_67_dcd00_b <= (~(ex2_bsha_6_b & ex2_bsha_7_b))
    ex2_67_dcd01_b <= (~(ex2_bsha_6_b & ex2_bsha_7))
    ex2_67_dcd10_b <= (~(ex2_bsha_6 & ex2_bsha_7_b))
    ex2_67_dcd11_b <= (~((ex2_bsha_6 & ex2_bsha_7) & ex2_bsha_neg))
    ex2_89_dcd00_b <= (~((ex2_bsha_8_b & ex2_bsha_9_b) & ex2_sel_special_b))
    ex2_89_dcd01_b <= (~((ex2_bsha_8_b & ex2_bsha_9) & ex2_sel_special_b))
    ex2_89_dcd10_b <= (~((ex2_bsha_8 & ex2_bsha_9_b) & ex2_sel_special_b))
    ex2_89_dcd11_b <= (~((ex2_bsha_8 & ex2_bsha_9) & ex2_sel_special_b))
    ex2_lvl3_shdcd000 <= (~(ex2_67_dcd00_b | ex2_89_dcd00_b))
    ex2_lvl3_shdcd016 <= (~(ex2_67_dcd00_b | ex2_89_dcd01_b))
    ex2_lvl3_shdcd032 <= (~(ex2_67_dcd00_b | ex2_89_dcd10_b))
    ex2_lvl3_shdcd048 <= (~(ex2_67_dcd00_b | ex2_89_dcd11_b))
    ex2_lvl3_shdcd064 <= (~(ex2_67_dcd01_b | ex2_89_dcd00_b))
    ex2_lvl3_shdcd080 <= (~(ex2_67_dcd01_b | ex2_89_dcd01_b))
    ex2_lvl3_shdcd096 <= (~(ex2_67_dcd01_b | ex2_89_dcd10_b))
    ex2_lvl3_shdcd112 <= (~(ex2_67_dcd01_b | ex2_89_dcd11_b))
    ex2_lvl3_shdcd128 <= (~(ex2_67_dcd10_b | ex2_89_dcd00_b))
    ex2_lvl3_shdcd144 <= (~(ex2_67_dcd10_b | ex2_89_dcd01_b))
    ex2_lvl3_shdcd160 <= (~(ex2_67_dcd10_b | ex2_89_dcd10_b))
    ex2_lvl3_shdcd176 <= (~(ex2_67_dcd10_b | ex2_89_dcd11_b))
    ex2_lvl3_shdcd192 <= (~(ex2_67_dcd11_b | ex2_89_dcd00_b))
    ex2_lvl3_shdcd208 <= (~(ex2_67_dcd11_b | ex2_89_dcd01_b))
    ex2_lvl3_shdcd224 <= (~(ex2_67_dcd11_b | ex2_89_dcd10_b))
    ex2_lvl3_shdcd240 <= (~(ex2_67_dcd11_b | ex2_89_dcd11_b))
    sha32_01_a <= ex2_b_expo_b[12]
    sha32_01_b <= ex2_ack_s_12_12
    sha32_01_c <= ex2_ack_c_11_11
    sha32_02_a <= ex2_b_expo_b[11]
    sha32_02_b <= ex2_ack_s_11_11
    sha32_02_c <= ex2_ack_c_10_10
    sha32_03_a <= ex2_b_expo_b[10]
    sha32_03_b <= ex2_ack_s_10_10
    sha32_03_c <= ex2_ack_c_9_9
    sha32_04_a <= ex2_b_expo_b[9]
    sha32_04_b <= ex2_ack_s_9_9
    sha32_04_c <= ex2_ack_c_8_8
    sha32_05_a <= ex2_b_expo_b[8]
    sha32_05_b <= ex2_ack_s_8_8
    sha32_05_c <= ex2_ack_c_7_7
    sha32_06_a <= ex2_b_expo_b[7]
    sha32_06_b <= ex2_ack_s_7_7
    sha32_06_c <= ex2_ack_c_6_6
    sha32_07_a <= ex2_b_expo_b[6]
    sha32_07_b <= ex2_ack_s_6_6
    sha32_07_c <= ex2_ack_c_5_5
    sha32_08_a <= ex2_b_expo_b[5]
    sha32_08_b <= ex2_ack_s_5_5
    sha32_08_c <= ex2_ack_c_4_4
    sha32_09_a <= ex2_b_expo_b[4]
    sha32_09_b <= ex2_ack_s_4_4
    sha32_09_c <= ex2_ack_c_3_3
    sha32_10_a <= ex2_b_expo_b[3]
    sha32_10_b <= ex2_ack_s_3_3
    sha32_10_c <= ex2_ack_c_2_2
    sha32_11_a <= ex2_b_expo_b[2]
    sha32_11_b <= ex2_ack_s_2_2
    sha32_11_c <= ex2_ack_c_1_1
    sha32_12_a <= ex2_b_expo_b[1]
    sha32_12_b <= ex2_ack_s_1_1
    sha32_12_c <= ex2_ack_c_0_0
    sha32_13_a <= ex2_b_expo_b[0]
    sha32_13_b <= ex2_ack_s_0_0
    sha32_13_c <= lit(0, width: 1)
    ex2_bsha_sim_p_0_0 <= sha32_13_sum
    _ex2_bsha_sim_p_12_1_1 = cat(
      sha32_01_sum, sha32_02_sum, sha32_03_sum, sha32_04_sum, sha32_05_sum, sha32_06_sum,
      sha32_07_sum, sha32_08_sum, sha32_09_sum, sha32_10_sum, sha32_11_sum, sha32_12_sum
    )
    _ex2_bsha_sim_p_12_1_2 = cat(
      sha32_02_car, sha32_03_car, sha32_04_car, sha32_05_car, sha32_06_car, sha32_07_car,
      sha32_08_car, sha32_09_car, sha32_10_car, sha32_11_car, sha32_12_car, sha32_13_car
    )
    ex2_bsha_sim_p_12_1 <= (_ex2_bsha_sim_p_12_1_1 ^ _ex2_bsha_sim_p_12_1_2)
    ex2_bsha_sim_p <= cat(ex2_bsha_sim_p_12_1, ex2_bsha_sim_p_0_0)
    _ex2_bsha_sim_g_11_1_3 = cat(
      sha32_02_sum, sha32_03_sum, sha32_04_sum, sha32_05_sum, sha32_06_sum, sha32_07_sum,
      sha32_08_sum, sha32_09_sum, sha32_10_sum, sha32_11_sum, sha32_12_sum
    )
    _ex2_bsha_sim_g_11_1_4 = cat(
      sha32_03_car, sha32_04_car, sha32_05_car, sha32_06_car, sha32_07_car, sha32_08_car,
      sha32_09_car, sha32_10_car, sha32_11_car, sha32_12_car, sha32_13_car
    )
    ex2_bsha_sim_g_11_1 <= (_ex2_bsha_sim_g_11_1_3 & _ex2_bsha_sim_g_11_1_4)
    ex2_bsha_sim_g <= cat(ex2_bsha_sim_g_11_1, lit(0, width: 1))
    ex2_bsha_sim_c_1_1 <= (lit(0, width: 1) | (ex2_bsha_sim_p_0_0 & lit(0, width: 1)))
    ex2_bsha_sim_c_2_2 <= ((sha32_12_sum & sha32_13_car) | ((sha32_12_sum ^ sha32_13_car) & ex2_bsha_sim_c_1_1))
    ex2_bsha_sim_c_3_3 <= ((sha32_11_sum & sha32_12_car) | ((sha32_11_sum ^ sha32_12_car) & ex2_bsha_sim_c_2_2))
    ex2_bsha_sim_c_4_4 <= ((sha32_10_sum & sha32_11_car) | ((sha32_10_sum ^ sha32_11_car) & ex2_bsha_sim_c_3_3))
    ex2_bsha_sim_c_5_5 <= ((sha32_09_sum & sha32_10_car) | ((sha32_09_sum ^ sha32_10_car) & ex2_bsha_sim_c_4_4))
    ex2_bsha_sim_c_6_6 <= ((sha32_08_sum & sha32_09_car) | ((sha32_08_sum ^ sha32_09_car) & ex2_bsha_sim_c_5_5))
    ex2_bsha_sim_c_7_7 <= ((sha32_07_sum & sha32_08_car) | ((sha32_07_sum ^ sha32_08_car) & ex2_bsha_sim_c_6_6))
    ex2_bsha_sim_c_8_8 <= ((sha32_06_sum & sha32_07_car) | ((sha32_06_sum ^ sha32_07_car) & ex2_bsha_sim_c_7_7))
    ex2_bsha_sim_c_9_9 <= ((sha32_05_sum & sha32_06_car) | ((sha32_05_sum ^ sha32_06_car) & ex2_bsha_sim_c_8_8))
    ex2_bsha_sim_c_10_10 <= ((sha32_04_sum & sha32_05_car) | ((sha32_04_sum ^ sha32_05_car) & ex2_bsha_sim_c_9_9))
    ex2_bsha_sim_c_11_11 <= ((sha32_03_sum & sha32_04_car) | ((sha32_03_sum ^ sha32_04_car) & ex2_bsha_sim_c_10_10))
    ex2_bsha_sim_c_12_12 <= ((sha32_02_sum & sha32_03_car) | ((sha32_02_sum ^ sha32_03_car) & ex2_bsha_sim_c_11_11))
    ex2_bsha_sim_c <= cat(
      ex2_bsha_sim_c_12_12, ex2_bsha_sim_c_11_11, ex2_bsha_sim_c_10_10, ex2_bsha_sim_c_9_9,
      ex2_bsha_sim_c_8_8, ex2_bsha_sim_c_7_7, ex2_bsha_sim_c_6_6, ex2_bsha_sim_c_5_5,
      ex2_bsha_sim_c_4_4, ex2_bsha_sim_c_3_3, ex2_bsha_sim_c_2_2, ex2_bsha_sim_c_1_1,
      lit(0, width: 1)
    )
    ex2_ack_s_0_0 <= (f_byp_alg_ex2_a_expo[0] ^ f_byp_alg_ex2_c_expo[0])
    ex2_ack_s_1_1 <= (~(f_byp_alg_ex2_a_expo[1] ^ f_byp_alg_ex2_c_expo[1]))
    ex2_ack_s_2_2 <= (f_byp_alg_ex2_a_expo[2] ^ f_byp_alg_ex2_c_expo[2])
    ex2_ack_s_3_3 <= (~(f_byp_alg_ex2_a_expo[3] ^ f_byp_alg_ex2_c_expo[3]))
    ex2_ack_s_4_4 <= (~(f_byp_alg_ex2_a_expo[4] ^ f_byp_alg_ex2_c_expo[4]))
    ex2_ack_s_5_5 <= (~(f_byp_alg_ex2_a_expo[5] ^ f_byp_alg_ex2_c_expo[5]))
    ex2_ack_s_6_6 <= (f_byp_alg_ex2_a_expo[6] ^ f_byp_alg_ex2_c_expo[6])
    ex2_ack_s_7_7 <= (f_byp_alg_ex2_a_expo[7] ^ f_byp_alg_ex2_c_expo[7])
    ex2_ack_s_8_8 <= (f_byp_alg_ex2_a_expo[8] ^ f_byp_alg_ex2_c_expo[8])
    ex2_ack_s_9_9 <= (f_byp_alg_ex2_a_expo[9] ^ f_byp_alg_ex2_c_expo[9])
    ex2_ack_s_10_10 <= (~(f_byp_alg_ex2_a_expo[10] ^ f_byp_alg_ex2_c_expo[10]))
    ex2_ack_s_11_11 <= (~(f_byp_alg_ex2_a_expo[11] ^ f_byp_alg_ex2_c_expo[11]))
    ex2_ack_s_12_12 <= (~(f_byp_alg_ex2_a_expo[12] ^ f_byp_alg_ex2_c_expo[12]))
    ex2_ack_s <= cat(
      ex2_ack_s_12_12, ex2_ack_s_11_11, ex2_ack_s_10_10, ex2_ack_s_9_9, ex2_ack_s_8_8, ex2_ack_s_7_7,
      ex2_ack_s_6_6, ex2_ack_s_5_5, ex2_ack_s_4_4, ex2_ack_s_3_3, ex2_ack_s_2_2, ex2_ack_s_1_1,
      ex2_ack_s_0_0
    )
    ex2_ack_c_0_0 <= (~(ex2_a_expo_b[0] | ex2_c_expo_b[0]))
    ex2_ack_c_1_1 <= (~(ex2_a_expo_b[1] & ex2_c_expo_b[1]))
    ex2_ack_c_2_2 <= (~(ex2_a_expo_b[2] | ex2_c_expo_b[2]))
    ex2_ack_c_3_3 <= (~(ex2_a_expo_b[3] & ex2_c_expo_b[3]))
    ex2_ack_c_4_4 <= (~(ex2_a_expo_b[4] & ex2_c_expo_b[4]))
    ex2_ack_c_5_5 <= (~(ex2_a_expo_b[5] & ex2_c_expo_b[5]))
    ex2_ack_c_6_6 <= (~(ex2_a_expo_b[6] | ex2_c_expo_b[6]))
    ex2_ack_c_7_7 <= (~(ex2_a_expo_b[7] | ex2_c_expo_b[7]))
    ex2_ack_c_8_8 <= (~(ex2_a_expo_b[8] | ex2_c_expo_b[8]))
    ex2_ack_c_9_9 <= (~(ex2_a_expo_b[9] | ex2_c_expo_b[9]))
    ex2_ack_c_10_10 <= (~(ex2_a_expo_b[10] & ex2_c_expo_b[10]))
    ex2_ack_c_11_11 <= (~(ex2_a_expo_b[11] & ex2_c_expo_b[11]))
    ex2_ack_c <= cat(
      ex2_ack_c_11_11, ex2_ack_c_10_10, ex2_ack_c_9_9, ex2_ack_c_8_8, ex2_ack_c_7_7, ex2_ack_c_6_6,
      ex2_ack_c_5_5, ex2_ack_c_4_4, ex2_ack_c_3_3, ex2_ack_c_2_2, ex2_ack_c_1_1, ex2_ack_c_0_0
    )
    ex2_alg_add_p_0_0 <= (sha32_12_sum ^ sha32_13_car)
    ex2_alg_add_p_1_1 <= (sha32_11_sum ^ sha32_12_car)
    ex2_alg_add_p_2_2 <= (sha32_10_sum ^ sha32_11_car)
    ex2_alg_add_p_3_3 <= (sha32_09_sum ^ sha32_10_car)
    ex2_alg_add_p_4_4 <= (sha32_08_sum ^ sha32_09_car)
    ex2_alg_add_p_5_5 <= (sha32_07_sum ^ sha32_08_car)
    ex2_alg_add_p_6_6 <= (sha32_06_sum ^ sha32_07_car)
    ex2_alg_add_p_7_7 <= (sha32_05_sum ^ sha32_06_car)
    ex2_alg_add_p_8_8 <= (sha32_04_sum ^ sha32_05_car)
    ex2_alg_add_p_9_9 <= (sha32_03_sum ^ sha32_04_car)
    ex2_alg_add_p_10_10 <= (sha32_02_sum ^ sha32_03_car)
    ex2_alg_add_p_11_11 <= (sha32_01_sum ^ sha32_02_car)
    ex2_alg_add_p <= cat(
      ex2_alg_add_p_11_11, ex2_alg_add_p_10_10, ex2_alg_add_p_9_9, ex2_alg_add_p_8_8,
      ex2_alg_add_p_7_7, ex2_alg_add_p_6_6, ex2_alg_add_p_5_5, ex2_alg_add_p_4_4, ex2_alg_add_p_3_3,
      ex2_alg_add_p_2_2, ex2_alg_add_p_1_1, ex2_alg_add_p_0_0
    )
    ex2_alg_add_g_b_0_0 <= (~(sha32_12_sum & sha32_13_car))
    ex2_alg_add_g_b_1_1 <= (~(sha32_11_sum & sha32_12_car))
    ex2_alg_add_g_b_2_2 <= (~(sha32_10_sum & sha32_11_car))
    ex2_alg_add_g_b_3_3 <= (~(sha32_09_sum & sha32_10_car))
    ex2_alg_add_g_b_4_4 <= (~(sha32_08_sum & sha32_09_car))
    ex2_alg_add_g_b_5_5 <= (~(sha32_07_sum & sha32_08_car))
    ex2_alg_add_g_b_6_6 <= (~(sha32_06_sum & sha32_07_car))
    ex2_alg_add_g_b_7_7 <= (~(sha32_05_sum & sha32_06_car))
    ex2_alg_add_g_b_8_8 <= (~(sha32_04_sum & sha32_05_car))
    ex2_alg_add_g_b_9_9 <= (~(sha32_03_sum & sha32_04_car))
    ex2_alg_add_g_b_10_10 <= (~(sha32_02_sum & sha32_03_car))
    ex2_alg_add_g_b <= cat(
      ex2_alg_add_g_b_10_10, ex2_alg_add_g_b_9_9, ex2_alg_add_g_b_8_8, ex2_alg_add_g_b_7_7,
      ex2_alg_add_g_b_6_6, ex2_alg_add_g_b_5_5, ex2_alg_add_g_b_4_4, ex2_alg_add_g_b_3_3,
      ex2_alg_add_g_b_2_2, ex2_alg_add_g_b_1_1, ex2_alg_add_g_b_0_0
    )
    ex2_alg_add_t_b_0_0 <= (~(sha32_11_sum | sha32_12_car))
    ex2_alg_add_t_b_1_1 <= (~(sha32_10_sum | sha32_11_car))
    ex2_alg_add_t_b_2_2 <= (~(sha32_09_sum | sha32_10_car))
    ex2_alg_add_t_b_3_3 <= (~(sha32_08_sum | sha32_09_car))
    ex2_alg_add_t_b_4_4 <= (~(sha32_07_sum | sha32_08_car))
    ex2_alg_add_t_b_5_5 <= (~(sha32_06_sum | sha32_07_car))
    ex2_alg_add_t_b_6_6 <= (~(sha32_05_sum | sha32_06_car))
    ex2_alg_add_t_b_7_7 <= (~(sha32_04_sum | sha32_05_car))
    ex2_alg_add_t_b_8_8 <= (~(sha32_03_sum | sha32_04_car))
    ex2_alg_add_t_b_9_9 <= (~(sha32_02_sum | sha32_03_car))
    ex2_alg_add_t_b <= cat(
      ex2_alg_add_t_b_9_9, ex2_alg_add_t_b_8_8, ex2_alg_add_t_b_7_7, ex2_alg_add_t_b_6_6,
      ex2_alg_add_t_b_5_5, ex2_alg_add_t_b_4_4, ex2_alg_add_t_b_3_3, ex2_alg_add_t_b_2_2,
      ex2_alg_add_t_b_1_1, ex2_alg_add_t_b_0_0
    )
    ex2_alg_add_c_b_0_0 <= (~ex2_g04_10)
    ex2_alg_add_c_b_1_1 <= (~(ex2_g04_9 | (ex2_t04_9 & ex2_g04_10)))
    ex2_alg_add_c_b_2_2 <= (~(ex2_g04_8 | (ex2_t04_8 & ex2_g04_10)))
    ex2_alg_add_c_b_3_3 <= (~(ex2_g04_7 | (ex2_t04_7 & ex2_g04_10)))
    ex2_alg_add_c_b <= cat(ex2_alg_add_c_b_3_3, ex2_alg_add_c_b_2_2, ex2_alg_add_c_b_1_1, ex2_alg_add_c_b_0_0)
    ex2_alg_cx <= cat(
      sha32_01_car, sha32_02_car, sha32_03_car, sha32_04_car, sha32_05_car, sha32_06_car,
      sha32_07_car, sha32_08_car, sha32_09_car, sha32_10_car, sha32_11_car, sha32_12_car,
      sha32_13_car
    )
    ex2_alg_sx <= cat(
      sha32_01_sum, sha32_02_sum, sha32_03_sum, sha32_04_sum, sha32_05_sum, sha32_06_sum,
      sha32_07_sum, sha32_08_sum, sha32_09_sum, sha32_10_sum, sha32_11_sum, sha32_12_sum,
      sha32_13_sum
    )
  end
end
