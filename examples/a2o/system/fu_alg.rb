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

# dev/verilog/work/fu_alg.v:33 (fixed configuration)
class FuAlg < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_alg"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 3
  input :mpw1_b, width: 3
  input :mpw2_b
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_alg_si
  output :f_alg_so
  input :ex1_act
  input :ex2_act
  input :f_byp_alg_ex2_b_expo, width: 13
  input :f_byp_alg_ex2_a_expo, width: 13
  input :f_byp_alg_ex2_c_expo, width: 13
  input :f_byp_alg_ex2_b_frac, width: 53
  input :f_byp_alg_ex2_b_sign
  input :f_fmt_ex2_prod_zero
  input :f_fmt_ex2_b_zero
  input :f_fmt_ex2_pass_sel
  input :f_fmt_ex3_pass_frac, width: 53
  input :f_dcd_ex1_sp
  input :f_dcd_ex1_from_integer_b
  input :f_dcd_ex1_to_integer_b
  input :f_dcd_ex1_word_b
  input :f_dcd_ex1_uns_b
  input :f_pic_ex2_rnd_to_int
  input :f_pic_ex2_frsp_ue1
  input :f_pic_ex2_effsub_raw
  input :f_pic_ex2_sh_unf_ig_b
  input :f_pic_ex2_sh_unf_do
  input :f_pic_ex2_sh_ovf_ig_b
  input :f_pic_ex2_sh_ovf_do
  input :f_pic_ex3_rnd_nr
  input :f_pic_ex3_rnd_inf_ok
  output :f_alg_ex2_sign_frmw
  output :f_alg_ex3_byp_nonflip
  output :f_alg_ex3_res, width: 163
  output :f_alg_ex3_sel_byp
  output :f_alg_ex3_effsub_eac_b
  output :f_alg_ex3_prod_z
  output :f_alg_ex3_sh_unf
  output :f_alg_ex3_sh_ovf
  output :f_alg_ex4_frc_sel_p1
  output :f_alg_ex4_sticky
  output :f_alg_ex4_int_fr
  output :f_alg_ex4_int_fi

  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :sg_0
  wire :ex3_act
  wire :spare_unused, width: 4
  wire :act_so, width: 5
  wire :act_si, width: 5
  wire :ex2_ctl_so, width: 5
  wire :ex2_ctl_si, width: 5
  wire :ex3_shd_so, width: 68
  wire :ex3_shd_si, width: 68
  wire :ex3_shc_so, width: 25
  wire :ex3_shc_si, width: 25
  wire :ex3_ctl_so, width: 15
  wire :ex3_ctl_si, width: 15
  wire :ex4_ctl_so, width: 11
  wire :ex4_ctl_si, width: 11
  wire :ex2_from_integer
  wire :ex3_from_integer
  wire :ex2_to_integer
  wire :ex2_sel_special
  wire :ex2_sel_special_b
  wire :ex3_sel_special_b
  wire :ex2_sh_ovf
  wire :ex2_sh_unf_x
  wire :ex3_sh_unf_x
  wire :ex2_sel_byp_nonflip
  wire :ex2_sel_byp_nonflip_lze
  wire :ex2_from_integer_neg
  wire :ex2_integer_op
  wire :ex2_to_integer_neg
  wire :ex2_negate
  wire :ex2_effsub_alg
  wire :ex3_sh_unf
  wire :ex3_sel_byp
  wire :ex3_effsub_alg
  wire :ex3_prd_sel_pos_hi
  wire :ex3_prd_sel_neg_hi
  wire :ex3_prd_sel_pos_lo
  wire :ex3_prd_sel_neg_lo
  wire :ex3_prd_sel_pos_lohi
  wire :ex3_prd_sel_neg_lohi
  wire :ex3_byp_sel_pos
  wire :ex3_byp_sel_neg
  wire :ex3_byp_sel_byp_pos
  wire :ex3_byp_sel_byp_neg
  wire :ex3_b_sign
  wire :ex3_to_integer
  wire :ex2_sh_lvl2, width: 68
  wire :ex3_sh_lvl2, width: 68
  wire :ex3_sh_lvl2_b, width: 68
  wire :ex3_bsha, width: 4
  wire :ex3_sticky_en16_x, width: 5
  wire :ex3_xthrm_6_ns_b
  wire :ex3_xthrm_7_ns_b
  wire :ex3_xthrm_8_b
  wire :ex3_xthrm_8a9_b
  wire :ex3_xthrm_8o9_b
  wire :ex3_xthrm7o8a9
  wire :ex3_xthrm7o8
  wire :ex3_xthrm7o8o9
  wire :ex3_xthrm7a8a9
  wire :ex3_xthrm_6_ns
  wire :ex3_ge176_b
  wire :ex3_ge160_b
  wire :ex3_ge144_b
  wire :ex3_ge128_b
  wire :ex3_ge112_b
  wire :ex2_bsha_6
  wire :ex2_bsha_7
  wire :ex2_bsha_8
  wire :ex2_bsha_9
  wire :ex3_bsha_pos
  wire :ex3_sh_lvl3, width: 163
  wire :ex3_sticky_or16, width: 5
  wire :ex2_b_zero
  wire :ex3_b_zero
  wire :ex3_b_zero_b
  wire :ex2_dp
  wire :ex3_byp_nonflip_lze
  wire :ex3_sel_byp_nonflip
  wire :ex3_prod_zero
  wire :ex3_sh_ovf_en
  wire :ex3_sh_unf_en
  wire :ex3_sh_unf_do
  wire :ex3_sh_ovf
  wire :ex3_integer_op
  wire :ex3_negate
  wire :ex3_unf_bz
  wire :ex3_all1_x
  wire :ex3_ovf_pz
  wire :ex3_all1_y
  wire :ex3_sel_special
  wire :ex1_from_integer
  wire :ex1_to_integer
  wire :ex1_dp
  wire :ex1_uns
  wire :ex1_word
  wire :ex2_uns
  wire :ex2_word
  wire :ex2_word_from
  wire :ex3_word_from
  wire :ex3_rnd_to_int
  wire :ex2_sign_from
  wire :ex2_b_frac, width: 53
  wire :ex2_b_expo, width: 13
  wire :ex2_b_sign
  wire :ex2_bsha_neg
  wire :ex3_bsha_neg
  wire :ex2_lvl1_shdcd000_b
  wire :ex2_lvl1_shdcd001_b
  wire :ex2_lvl1_shdcd002_b
  wire :ex2_lvl1_shdcd003_b
  wire :ex2_lvl2_shdcd000
  wire :ex2_lvl2_shdcd004
  wire :ex2_lvl2_shdcd008
  wire :ex2_lvl2_shdcd012
  wire :ex2_lvl3_shdcd000
  wire :ex2_lvl3_shdcd016
  wire :ex2_lvl3_shdcd032
  wire :ex2_lvl3_shdcd048
  wire :ex2_lvl3_shdcd064
  wire :ex2_lvl3_shdcd080
  wire :ex2_lvl3_shdcd096
  wire :ex2_lvl3_shdcd112
  wire :ex2_lvl3_shdcd128
  wire :ex2_lvl3_shdcd144
  wire :ex2_lvl3_shdcd160
  wire :ex2_lvl3_shdcd176
  wire :ex2_lvl3_shdcd192
  wire :ex2_lvl3_shdcd208
  wire :ex2_lvl3_shdcd224
  wire :ex2_lvl3_shdcd240
  wire :ex3_lvl3_shdcd000
  wire :ex3_lvl3_shdcd016
  wire :ex3_lvl3_shdcd032
  wire :ex3_lvl3_shdcd048
  wire :ex3_lvl3_shdcd064
  wire :ex3_lvl3_shdcd080
  wire :ex3_lvl3_shdcd096
  wire :ex3_lvl3_shdcd112
  wire :ex3_lvl3_shdcd128
  wire :ex3_lvl3_shdcd144
  wire :ex3_lvl3_shdcd160
  wire :ex3_lvl3_shdcd176
  wire :ex3_lvl3_shdcd192
  wire :ex3_lvl3_shdcd208
  wire :ex3_lvl3_shdcd224
  wire :ex3_lvl3_shdcd240
  wire :ex4_int_fr_nr1_b
  wire :ex4_int_fr_nr2_b
  wire :ex4_int_fr_ok_b
  wire :ex4_int_fr
  wire :ex4_sel_p1_0_b
  wire :ex4_sel_p1_1_b
  wire :ex4_sticky_math
  wire :ex4_sticky_toint
  wire :ex4_sticky_toint_nr
  wire :ex4_sticky_toint_ok
  wire :ex4_frmneg_o_toneg
  wire :ex4_frmneg_o_topos
  wire :ex4_lsb_toint_nr
  wire :ex4_g_math
  wire :ex4_g_toint
  wire :ex4_g_toint_nr
  wire :ex4_g_toint_ok
  wire :ex3_frmneg
  wire :ex3_toneg
  wire :ex3_topos
  wire :ex3_frmneg_o_toneg
  wire :ex3_frmneg_o_topos
  wire :ex3_toint_gate_x
  wire :ex3_toint_gate_g
  wire :ex3_toint_gt_nr_x
  wire :ex3_toint_gt_nr_g
  wire :ex3_toint_gt_ok_x
  wire :ex3_toint_gt_ok_g
  wire :ex3_math_gate_x
  wire :ex3_math_gate_g
  wire :ex3_sticky_eac_x
  wire :ex3_sticky_math
  wire :ex3_sticky_toint
  wire :ex3_sticky_toint_nr
  wire :ex3_sticky_toint_ok
  wire :ex3_lsb_toint_nr
  wire :ex3_g_math
  wire :ex3_g_toint
  wire :ex3_g_toint_nr
  wire :ex3_g_toint_ok
  wire :ex3_sh16_162
  wire :ex3_sh16_163
  wire :alg_ex3_d1clk
  wire :alg_ex3_d2clk
  wire :alg_ex3_lclk
  wire :ex3_bsha_b, width: 4
  wire :ex3_bsha_neg_b
  wire :ex3_sh_ovf_b
  wire :ex3_sh_unf_x_b
  wire :ex3_lvl3_shdcd000_b
  wire :ex3_lvl3_shdcd016_b
  wire :ex3_lvl3_shdcd032_b
  wire :ex3_lvl3_shdcd048_b
  wire :ex3_lvl3_shdcd064_b
  wire :ex3_lvl3_shdcd080_b
  wire :ex3_lvl3_shdcd096_b
  wire :ex3_lvl3_shdcd112_b
  wire :ex3_lvl3_shdcd128_b
  wire :ex3_lvl3_shdcd144_b
  wire :ex3_lvl3_shdcd160_b
  wire :ex3_lvl3_shdcd176_b
  wire :ex3_lvl3_shdcd192_b
  wire :ex3_lvl3_shdcd208_b
  wire :ex3_lvl3_shdcd224_b
  wire :ex3_lvl3_shdcd240_b
  wire :ex3_b_zero_l2_b
  wire :ex3_prod_zero_b
  wire :ex3_byp_nonflip_lze_b
  wire :ex3_sel_byp_nonflip_b
  wire :ex3_sh_unf_do_b
  wire :ex3_sh_unf_en_b
  wire :ex3_sh_ovf_en_b
  wire :ex3_effsub_alg_b
  wire :ex3_negate_b
  wire :ex3_b_sign_b
  wire :ex3_to_integer_b
  wire :ex3_from_integer_b
  wire :ex3_rnd_to_int_b
  wire :ex3_integer_op_b
  wire :ex3_word_from_b
  wire :unused
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 5
  wire :act_lat_dout, width: 5
  wire :alg_ex3_lcb_delay_lclkr
  wire :alg_ex3_lcb_mpw1_b
  wire :ex2_ctl_lat_d_mode
  wire :ex2_ctl_lat_delay_lclkr
  wire :ex2_ctl_lat_mpw1_b
  wire :ex2_ctl_lat_din, width: 5
  wire :ex2_ctl_lat_dout, width: 5
  wire :sh4_ex2_b_expo, width: 11
  wire :sh4_ex2_sh_lvl2, width: 68
  wire :ex3_shd_lat_qb, width: 68
  wire :ex3_shc_lat_d, width: 25
  wire :ex3_shc_lat_qb, width: 25
  wire :ex3_ctl_lat_d, width: 15
  wire :ex3_ctl_lat_qb, width: 15
  wire :or16_ex3_sticky_or16, width: 5
  wire :sh16_ex3_sh_lvl3, width: 163
  wire :bymx_f_alg_ex3_res, width: 163
  wire :ex4_ctl_lat_d_mode
  wire :ex4_ctl_lat_delay_lclkr
  wire :ex4_ctl_lat_mpw1_b
  wire :ex4_ctl_lat_din, width: 11
  wire :ex4_ctl_lat_dout, width: 11
  wire :ex3_bsha_0_0
  wire :ex3_bsha_1_1
  wire :ex3_bsha_2_2
  wire :ex3_bsha_3_3
  wire :ex3_sticky_en16_x_0_0
  wire :ex3_sticky_en16_x_1_1
  wire :ex3_sticky_en16_x_2_2
  wire :ex3_sticky_en16_x_3_3
  wire :ex3_sticky_en16_x_4_4
  wire :spare_unused_0_0
  wire :spare_unused_1_1
  wire :spare_unused_2_2
  wire :spare_unused_3_3
  wire :ex3_bsha_b_0_0
  wire :ex3_bsha_b_1_1
  wire :ex3_bsha_b_2_2
  wire :ex3_bsha_b_3_3

  instance :thold_reg_0, TriPlat28
  port :vdd => [:thold_reg_0, :vd]
  port :gnd => [:thold_reg_0, :gd]
  port :clk => [:thold_reg_0, :clk]
  port :rst => [:thold_reg_0, :rst]
  port :flush => [:thold_reg_0, :flush]
  port :thold_1 => [:thold_reg_0, :din]
  port [:thold_reg_0, :q] => :thold_0

  instance :sg_reg_0, TriPlat28
  port :vdd => [:sg_reg_0, :vd]
  port :gnd => [:sg_reg_0, :gd]
  port :clk => [:sg_reg_0, :clk]
  port :rst => [:sg_reg_0, :rst]
  port :flush => [:sg_reg_0, :flush]
  port :sg_1 => [:sg_reg_0, :din]
  port [:sg_reg_0, :q] => :sg_0

  instance :lcbor_0, TriLcbor
  port :clkoff_b => [:lcbor_0, :clkoff_b]
  port :thold_0 => [:lcbor_0, :thold]
  port :sg_0 => [:lcbor_0, :sg]
  port :act_dis => [:lcbor_0, :act_dis]
  port [:lcbor_0, :force_t] => :force_t
  port [:lcbor_0, :thold_b] => :thold_0_b

  instance :act_lat, TriRlmregP285
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :fpu_enable => [:act_lat, :act]
  port :force_t => [:act_lat, :force_t]
  port :thold_0_b => [:act_lat, :thold_b]
  port :act_lat_d_mode => [:act_lat, :d_mode]
  port :sg_0 => [:act_lat, :sg]
  port :act_lat_delay_lclkr => [:act_lat, :delay_lclkr]
  port :act_lat_mpw1_b => [:act_lat, :mpw1_b]
  port :mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :alg_ex3_lcb, TriLcbnd
  port :vdd => [:alg_ex3_lcb, :vd]
  port :gnd => [:alg_ex3_lcb, :gd]
  port :ex2_act => [:alg_ex3_lcb, :act]
  port :alg_ex3_lcb_delay_lclkr => [:alg_ex3_lcb, :delay_lclkr]
  port :alg_ex3_lcb_mpw1_b => [:alg_ex3_lcb, :mpw1_b]
  port :mpw2_b => [:alg_ex3_lcb, :mpw2_b]
  port :clk => [:alg_ex3_lcb, :clk]
  port :rst => [:alg_ex3_lcb, :rst]
  port :force_t => [:alg_ex3_lcb, :force_t]
  port :sg_0 => [:alg_ex3_lcb, :sg]
  port :thold_0_b => [:alg_ex3_lcb, :thold_b]
  port [:alg_ex3_lcb, :d1clk] => :alg_ex3_d1clk
  port [:alg_ex3_lcb, :d2clk] => :alg_ex3_d2clk
  port [:alg_ex3_lcb, :lclk] => :alg_ex3_lclk

  instance :ex2_ctl_lat, TriRlmregP285
  port :vdd => [:ex2_ctl_lat, :vd]
  port :gnd => [:ex2_ctl_lat, :gd]
  port :clk => [:ex2_ctl_lat, :clk]
  port :rst => [:ex2_ctl_lat, :rst]
  port :ex1_act => [:ex2_ctl_lat, :act]
  port :force_t => [:ex2_ctl_lat, :force_t]
  port :thold_0_b => [:ex2_ctl_lat, :thold_b]
  port :ex2_ctl_lat_d_mode => [:ex2_ctl_lat, :d_mode]
  port :sg_0 => [:ex2_ctl_lat, :sg]
  port :ex2_ctl_lat_delay_lclkr => [:ex2_ctl_lat, :delay_lclkr]
  port :ex2_ctl_lat_mpw1_b => [:ex2_ctl_lat, :mpw1_b]
  port :mpw2_b => [:ex2_ctl_lat, :mpw2_b]
  port :ex2_ctl_si => [:ex2_ctl_lat, :scin]
  port :ex2_ctl_lat_din => [:ex2_ctl_lat, :din]
  port [:ex2_ctl_lat, :scout] => :ex2_ctl_so
  port [:ex2_ctl_lat, :dout] => :ex2_ctl_lat_dout

  instance :sha, FuAlgAdd
  port :vdd => [:sha, :vdd]
  port :gnd => [:sha, :gnd]
  port :f_byp_alg_ex2_b_expo => [:sha, :f_byp_alg_ex2_b_expo]
  port :f_byp_alg_ex2_a_expo => [:sha, :f_byp_alg_ex2_a_expo]
  port :f_byp_alg_ex2_c_expo => [:sha, :f_byp_alg_ex2_c_expo]
  port :ex2_sel_special_b => [:sha, :ex2_sel_special_b]
  port [:sha, :ex2_bsha_6_o] => :ex2_bsha_6
  port [:sha, :ex2_bsha_7_o] => :ex2_bsha_7
  port [:sha, :ex2_bsha_8_o] => :ex2_bsha_8
  port [:sha, :ex2_bsha_9_o] => :ex2_bsha_9
  port [:sha, :ex2_bsha_neg_o] => :ex2_bsha_neg
  port [:sha, :ex2_sh_ovf] => :ex2_sh_ovf
  port [:sha, :ex2_sh_unf_x] => :ex2_sh_unf_x
  port [:sha, :ex2_lvl1_shdcd000_b] => :ex2_lvl1_shdcd000_b
  port [:sha, :ex2_lvl1_shdcd001_b] => :ex2_lvl1_shdcd001_b
  port [:sha, :ex2_lvl1_shdcd002_b] => :ex2_lvl1_shdcd002_b
  port [:sha, :ex2_lvl1_shdcd003_b] => :ex2_lvl1_shdcd003_b
  port [:sha, :ex2_lvl2_shdcd000] => :ex2_lvl2_shdcd000
  port [:sha, :ex2_lvl2_shdcd004] => :ex2_lvl2_shdcd004
  port [:sha, :ex2_lvl2_shdcd008] => :ex2_lvl2_shdcd008
  port [:sha, :ex2_lvl2_shdcd012] => :ex2_lvl2_shdcd012
  port [:sha, :ex2_lvl3_shdcd000] => :ex2_lvl3_shdcd000
  port [:sha, :ex2_lvl3_shdcd016] => :ex2_lvl3_shdcd016
  port [:sha, :ex2_lvl3_shdcd032] => :ex2_lvl3_shdcd032
  port [:sha, :ex2_lvl3_shdcd048] => :ex2_lvl3_shdcd048
  port [:sha, :ex2_lvl3_shdcd064] => :ex2_lvl3_shdcd064
  port [:sha, :ex2_lvl3_shdcd080] => :ex2_lvl3_shdcd080
  port [:sha, :ex2_lvl3_shdcd096] => :ex2_lvl3_shdcd096
  port [:sha, :ex2_lvl3_shdcd112] => :ex2_lvl3_shdcd112
  port [:sha, :ex2_lvl3_shdcd128] => :ex2_lvl3_shdcd128
  port [:sha, :ex2_lvl3_shdcd144] => :ex2_lvl3_shdcd144
  port [:sha, :ex2_lvl3_shdcd160] => :ex2_lvl3_shdcd160
  port [:sha, :ex2_lvl3_shdcd176] => :ex2_lvl3_shdcd176
  port [:sha, :ex2_lvl3_shdcd192] => :ex2_lvl3_shdcd192
  port [:sha, :ex2_lvl3_shdcd208] => :ex2_lvl3_shdcd208
  port [:sha, :ex2_lvl3_shdcd224] => :ex2_lvl3_shdcd224
  port [:sha, :ex2_lvl3_shdcd240] => :ex2_lvl3_shdcd240

  instance :sh4, FuAlgSh4
  port :ex2_lvl1_shdcd000_b => [:sh4, :ex2_lvl1_shdcd000_b]
  port :ex2_lvl1_shdcd001_b => [:sh4, :ex2_lvl1_shdcd001_b]
  port :ex2_lvl1_shdcd002_b => [:sh4, :ex2_lvl1_shdcd002_b]
  port :ex2_lvl1_shdcd003_b => [:sh4, :ex2_lvl1_shdcd003_b]
  port :ex2_lvl2_shdcd000 => [:sh4, :ex2_lvl2_shdcd000]
  port :ex2_lvl2_shdcd004 => [:sh4, :ex2_lvl2_shdcd004]
  port :ex2_lvl2_shdcd008 => [:sh4, :ex2_lvl2_shdcd008]
  port :ex2_lvl2_shdcd012 => [:sh4, :ex2_lvl2_shdcd012]
  port :ex2_sel_special => [:sh4, :ex2_sel_special]
  port :ex2_b_sign => [:sh4, :ex2_b_sign]
  port :sh4_ex2_b_expo => [:sh4, :ex2_b_expo]
  port :ex2_b_frac => [:sh4, :ex2_b_frac]
  port [:sh4, :ex2_sh_lvl2] => :sh4_ex2_sh_lvl2

  instance :ex3_shd_lat, TriInvNlats404
  port :vdd => [:ex3_shd_lat, :vd]
  port :gnd => [:ex3_shd_lat, :gd]
  port :clk => [:ex3_shd_lat, :clk]
  port :rst => [:ex3_shd_lat, :rst]
  port :alg_ex3_d1clk => [:ex3_shd_lat, :d1clk]
  port :alg_ex3_d2clk => [:ex3_shd_lat, :d2clk]
  port :ex3_shd_si => [:ex3_shd_lat, :scanin]
  port [:ex3_shd_lat, :scanout] => :ex3_shd_so
  port :ex2_sh_lvl2 => [:ex3_shd_lat, :d]
  port [:ex3_shd_lat, :qb] => :ex3_shd_lat_qb

  instance :ex3_shc_lat, TriInvNlats405
  port :vdd => [:ex3_shc_lat, :vd]
  port :gnd => [:ex3_shc_lat, :gd]
  port :clk => [:ex3_shc_lat, :clk]
  port :rst => [:ex3_shc_lat, :rst]
  port :alg_ex3_d1clk => [:ex3_shc_lat, :d1clk]
  port :alg_ex3_d2clk => [:ex3_shc_lat, :d2clk]
  port :ex3_shc_si => [:ex3_shc_lat, :scanin]
  port [:ex3_shc_lat, :scanout] => :ex3_shc_so
  port :ex3_shc_lat_d => [:ex3_shc_lat, :d]
  port [:ex3_shc_lat, :qb] => :ex3_shc_lat_qb

  instance :ex3_ctl_lat, TriInvNlats406
  port :vdd => [:ex3_ctl_lat, :vd]
  port :gnd => [:ex3_ctl_lat, :gd]
  port :clk => [:ex3_ctl_lat, :clk]
  port :rst => [:ex3_ctl_lat, :rst]
  port :alg_ex3_d1clk => [:ex3_ctl_lat, :d1clk]
  port :alg_ex3_d2clk => [:ex3_ctl_lat, :d2clk]
  port :ex3_ctl_si => [:ex3_ctl_lat, :scanin]
  port [:ex3_ctl_lat, :scanout] => :ex3_ctl_so
  port :ex3_ctl_lat_d => [:ex3_ctl_lat, :d]
  port [:ex3_ctl_lat, :qb] => :ex3_ctl_lat_qb

  instance :or16, FuAlgOr16
  port :ex3_sh_lvl2 => [:or16, :ex3_sh_lvl2]
  port [:or16, :ex3_sticky_or16] => :or16_ex3_sticky_or16

  instance :sh16, FuAlgSh16
  port :ex3_lvl3_shdcd000 => [:sh16, :ex3_lvl3_shdcd000]
  port :ex3_lvl3_shdcd016 => [:sh16, :ex3_lvl3_shdcd016]
  port :ex3_lvl3_shdcd032 => [:sh16, :ex3_lvl3_shdcd032]
  port :ex3_lvl3_shdcd048 => [:sh16, :ex3_lvl3_shdcd048]
  port :ex3_lvl3_shdcd064 => [:sh16, :ex3_lvl3_shdcd064]
  port :ex3_lvl3_shdcd080 => [:sh16, :ex3_lvl3_shdcd080]
  port :ex3_lvl3_shdcd096 => [:sh16, :ex3_lvl3_shdcd096]
  port :ex3_lvl3_shdcd112 => [:sh16, :ex3_lvl3_shdcd112]
  port :ex3_lvl3_shdcd128 => [:sh16, :ex3_lvl3_shdcd128]
  port :ex3_lvl3_shdcd144 => [:sh16, :ex3_lvl3_shdcd144]
  port :ex3_lvl3_shdcd160 => [:sh16, :ex3_lvl3_shdcd160]
  port :ex3_lvl3_shdcd192 => [:sh16, :ex3_lvl3_shdcd192]
  port :ex3_lvl3_shdcd208 => [:sh16, :ex3_lvl3_shdcd208]
  port :ex3_lvl3_shdcd224 => [:sh16, :ex3_lvl3_shdcd224]
  port :ex3_lvl3_shdcd240 => [:sh16, :ex3_lvl3_shdcd240]
  port :ex3_sel_special => [:sh16, :ex3_sel_special]
  port :ex3_sh_lvl2 => [:sh16, :ex3_sh_lvl2]
  port [:sh16, :ex3_sh16_162] => :ex3_sh16_162
  port [:sh16, :ex3_sh16_163] => :ex3_sh16_163
  port [:sh16, :ex3_sh_lvl3] => :sh16_ex3_sh_lvl3

  instance :bymx, FuAlgBypmux
  port :ex3_byp_sel_byp_neg => [:bymx, :ex3_byp_sel_byp_neg]
  port :ex3_byp_sel_byp_pos => [:bymx, :ex3_byp_sel_byp_pos]
  port :ex3_byp_sel_neg => [:bymx, :ex3_byp_sel_neg]
  port :ex3_byp_sel_pos => [:bymx, :ex3_byp_sel_pos]
  port :ex3_prd_sel_neg_hi => [:bymx, :ex3_prd_sel_neg_hi]
  port :ex3_prd_sel_neg_lo => [:bymx, :ex3_prd_sel_neg_lo]
  port :ex3_prd_sel_neg_lohi => [:bymx, :ex3_prd_sel_neg_lohi]
  port :ex3_prd_sel_pos_hi => [:bymx, :ex3_prd_sel_pos_hi]
  port :ex3_prd_sel_pos_lo => [:bymx, :ex3_prd_sel_pos_lo]
  port :ex3_prd_sel_pos_lohi => [:bymx, :ex3_prd_sel_pos_lohi]
  port :ex3_sh_lvl3 => [:bymx, :ex3_sh_lvl3]
  port :f_fmt_ex3_pass_frac => [:bymx, :f_fmt_ex3_pass_frac]
  port [:bymx, :f_alg_ex3_res] => :bymx_f_alg_ex3_res

  instance :ex4_ctl_lat, TriRlmregP77
  port :vdd => [:ex4_ctl_lat, :vd]
  port :gnd => [:ex4_ctl_lat, :gd]
  port :clk => [:ex4_ctl_lat, :clk]
  port :rst => [:ex4_ctl_lat, :rst]
  port :ex3_act => [:ex4_ctl_lat, :act]
  port :force_t => [:ex4_ctl_lat, :force_t]
  port :thold_0_b => [:ex4_ctl_lat, :thold_b]
  port :ex4_ctl_lat_d_mode => [:ex4_ctl_lat, :d_mode]
  port :sg_0 => [:ex4_ctl_lat, :sg]
  port :ex4_ctl_lat_delay_lclkr => [:ex4_ctl_lat, :delay_lclkr]
  port :ex4_ctl_lat_mpw1_b => [:ex4_ctl_lat, :mpw1_b]
  port :mpw2_b => [:ex4_ctl_lat, :mpw2_b]
  port :ex4_ctl_si => [:ex4_ctl_lat, :scin]
  port :ex4_ctl_lat_din => [:ex4_ctl_lat, :din]
  port [:ex4_ctl_lat, :scout] => :ex4_ctl_so
  port [:ex4_ctl_lat, :dout] => :ex4_ctl_lat_dout

  behavior do
    unused <= (((ex2_b_expo[12] | ex2_b_expo[11]) | ex2_dp) | ex3_lvl3_shdcd176)
    ex2_b_frac <= f_byp_alg_ex2_b_frac
    ex2_b_sign <= f_byp_alg_ex2_b_sign
    ex2_b_expo <= f_byp_alg_ex2_b_expo
    ex1_from_integer <= (~f_dcd_ex1_from_integer_b)
    ex1_to_integer <= (~f_dcd_ex1_to_integer_b)
    ex1_dp <= (~f_dcd_ex1_sp)
    ex1_word <= (~f_dcd_ex1_word_b)
    ex1_uns <= (~f_dcd_ex1_uns_b)
    ex2_sel_special <= ex2_from_integer
    ex2_sel_special_b <= (~ex2_from_integer)
    ex2_sel_byp_nonflip_lze <= (f_fmt_ex2_pass_sel | f_pic_ex2_sh_ovf_do)
    ex2_sel_byp_nonflip <= ((f_pic_ex2_frsp_ue1 | f_fmt_ex2_pass_sel) | f_pic_ex2_sh_ovf_do)
    ex2_integer_op <= (ex2_from_integer | (ex2_to_integer & (~f_pic_ex2_rnd_to_int)))
    f_alg_ex2_sign_frmw <= ex2_b_frac[31]
    ex2_sign_from <= (((ex2_from_integer & ex2_word) & ex2_b_frac[31]) | ((ex2_from_integer & (~ex2_word)) & ex2_b_sign))
    ex2_from_integer_neg <= ((ex2_from_integer & ex2_sign_from) & (~ex2_uns))
    ex2_word_from <= (ex2_word & ex2_from_integer)
    ex2_to_integer_neg <= ((ex2_to_integer & ex2_b_sign) & (~f_pic_ex2_rnd_to_int))
    ex2_negate <= ((f_pic_ex2_effsub_raw | ex2_from_integer_neg) | ex2_to_integer_neg)
    ex2_effsub_alg <= (f_pic_ex2_effsub_raw & (~f_fmt_ex2_pass_sel))
    ex2_b_zero <= f_fmt_ex2_b_zero
    ex3_sh_lvl2 <= (~ex3_sh_lvl2_b)
    ex3_bsha_neg <= (~ex3_bsha_neg_b)
    ex3_sh_ovf <= (~ex3_sh_ovf_b)
    ex3_sh_unf_x <= (~ex3_sh_unf_x_b)
    ex3_lvl3_shdcd000 <= (~ex3_lvl3_shdcd000_b)
    ex3_lvl3_shdcd016 <= (~ex3_lvl3_shdcd016_b)
    ex3_lvl3_shdcd032 <= (~ex3_lvl3_shdcd032_b)
    ex3_lvl3_shdcd048 <= (~ex3_lvl3_shdcd048_b)
    ex3_lvl3_shdcd064 <= (~ex3_lvl3_shdcd064_b)
    ex3_lvl3_shdcd080 <= (~ex3_lvl3_shdcd080_b)
    ex3_lvl3_shdcd096 <= (~ex3_lvl3_shdcd096_b)
    ex3_lvl3_shdcd112 <= (~ex3_lvl3_shdcd112_b)
    ex3_lvl3_shdcd128 <= (~ex3_lvl3_shdcd128_b)
    ex3_lvl3_shdcd144 <= (~ex3_lvl3_shdcd144_b)
    ex3_lvl3_shdcd160 <= (~ex3_lvl3_shdcd160_b)
    ex3_lvl3_shdcd176 <= (~ex3_lvl3_shdcd176_b)
    ex3_lvl3_shdcd192 <= (~ex3_lvl3_shdcd192_b)
    ex3_lvl3_shdcd208 <= (~ex3_lvl3_shdcd208_b)
    ex3_lvl3_shdcd224 <= (~ex3_lvl3_shdcd224_b)
    ex3_lvl3_shdcd240 <= (~ex3_lvl3_shdcd240_b)
    ex3_b_zero <= (~ex3_b_zero_l2_b)
    ex3_prod_zero <= (~ex3_prod_zero_b)
    ex3_byp_nonflip_lze <= (~ex3_byp_nonflip_lze_b)
    ex3_sel_byp_nonflip <= (~ex3_sel_byp_nonflip_b)
    ex3_sh_unf_do <= (~ex3_sh_unf_do_b)
    ex3_sh_unf_en <= (~ex3_sh_unf_en_b)
    ex3_sh_ovf_en <= (~ex3_sh_ovf_en_b)
    ex3_effsub_alg <= (~ex3_effsub_alg_b)
    ex3_negate <= (~ex3_negate_b)
    ex3_b_sign <= (~ex3_b_sign_b)
    ex3_to_integer <= (~ex3_to_integer_b)
    ex3_from_integer <= (~ex3_from_integer_b)
    ex3_rnd_to_int <= (~ex3_rnd_to_int_b)
    ex3_integer_op <= (~ex3_integer_op_b)
    ex3_word_from <= (~ex3_word_from_b)
    ex3_xthrm_6_ns_b <= (~(ex3_bsha_3_3 & ex3_sel_special_b))
    ex3_xthrm_7_ns_b <= (~(ex3_bsha_2_2 & ex3_sel_special_b))
    ex3_xthrm_8_b <= (~ex3_bsha_1_1)
    ex3_xthrm_8a9_b <= (~(ex3_bsha_1_1 & ex3_bsha_0_0))
    ex3_xthrm_8o9_b <= (~(ex3_bsha_1_1 | ex3_bsha_0_0))
    ex3_xthrm7o8a9 <= (~(ex3_xthrm_7_ns_b & ex3_xthrm_8a9_b))
    ex3_xthrm7o8 <= (~(ex3_xthrm_7_ns_b & ex3_xthrm_8_b))
    ex3_xthrm7o8o9 <= (~(ex3_xthrm_7_ns_b & ex3_xthrm_8o9_b))
    ex3_xthrm7a8a9 <= (~(ex3_xthrm_7_ns_b | ex3_xthrm_8a9_b))
    ex3_xthrm_6_ns <= (~ex3_xthrm_6_ns_b)
    ex3_ge176_b <= (~(ex3_xthrm_6_ns & ex3_xthrm7o8a9))
    ex3_ge160_b <= (~(ex3_xthrm_6_ns & ex3_xthrm7o8))
    ex3_ge144_b <= (~(ex3_xthrm_6_ns & ex3_xthrm7o8o9))
    ex3_ge128_b <= (~ex3_xthrm_6_ns)
    ex3_ge112_b <= (~(ex3_xthrm_6_ns | ex3_xthrm7a8a9))
    ex3_b_zero_b <= (~ex3_b_zero)
    f_alg_ex3_byp_nonflip <= ex3_byp_nonflip_lze
    f_alg_ex3_sel_byp <= ex3_sel_byp
    f_alg_ex3_effsub_eac_b <= (~ex3_effsub_alg)
    f_alg_ex3_prod_z <= ex3_prod_zero
    f_alg_ex3_sh_unf <= ex3_sh_unf
    f_alg_ex3_sh_ovf <= ex3_ovf_pz
    ex3_ovf_pz <= (ex3_prod_zero | ((ex3_sh_ovf & ex3_sh_ovf_en) & (~ex3_b_zero)))
    ex3_sel_byp <= (ex3_sel_byp_nonflip | ex3_ovf_pz)
    ex3_all1_y <= (ex3_negate & ex3_ovf_pz)
    ex3_all1_x <= (ex3_negate & ex3_unf_bz)
    ex3_sh_unf <= (ex3_sh_unf_do | ((ex3_sh_unf_en & ex3_sh_unf_x) & (~ex3_prod_zero)))
    ex3_unf_bz <= (ex3_b_zero | ex3_sh_unf)
    ex3_byp_sel_byp_pos <= ((ex3_sel_byp_nonflip | (((ex3_ovf_pz & (~ex3_integer_op)) & (~ex3_negate)) & (~ex3_unf_bz))) | ((ex3_ovf_pz & (~ex3_integer_op)) & ex3_all1_x))
    ex3_byp_sel_byp_neg <= ((((~ex3_sel_byp_nonflip) & ex3_ovf_pz) & (~ex3_integer_op)) & ex3_negate)
    ex3_byp_sel_pos <= (((((~ex3_sel_byp) & (~ex3_integer_op)) & (~ex3_negate)) & (~ex3_unf_bz)) | (((~ex3_sel_byp) & (~ex3_integer_op)) & ex3_all1_x))
    ex3_byp_sel_neg <= (((~ex3_sel_byp) & (~ex3_integer_op)) & ex3_negate)
    ex3_prd_sel_pos_hi <= (ex3_prd_sel_pos_lo & (~ex3_integer_op))
    ex3_prd_sel_neg_hi <= (ex3_prd_sel_neg_lo & (~ex3_integer_op))
    ex3_prd_sel_pos_lohi <= (ex3_prd_sel_pos_lo & (~ex3_word_from))
    ex3_prd_sel_neg_lohi <= (ex3_prd_sel_neg_lo & (~ex3_word_from))
    _ex3_prd_sel_pos_lo_1 = (((((~ex3_sel_byp_nonflip) & (~ex3_ovf_pz)) & (~ex3_unf_bz)) & (~ex3_negate)) | ((~ex3_sel_byp_nonflip) & ex3_all1_x))
    ex3_prd_sel_pos_lo <= (_ex3_prd_sel_pos_lo_1 | ((~ex3_sel_byp_nonflip) & ex3_all1_y))
    ex3_prd_sel_neg_lo <= ((~ex3_sel_byp_nonflip) & ex3_negate)
    ex3_frmneg <= (ex3_from_integer & ex3_negate)
    ex3_toneg <= ((ex3_to_integer & (~ex3_rnd_to_int)) & ex3_b_sign)
    ex3_topos <= (((ex3_to_integer & (~ex3_rnd_to_int)) & (~ex3_b_sign)) | ex3_rnd_to_int)
    ex3_frmneg_o_toneg <= (ex3_frmneg | ex3_toneg)
    ex3_frmneg_o_topos <= (ex3_frmneg | ex3_topos)
    ex3_math_gate_x <= (((~ex3_sel_byp_nonflip) & ex3_b_zero_b) & (~ex3_ovf_pz))
    ex3_toint_gate_x <= (ex3_to_integer & ex3_b_zero_b)
    ex3_toint_gt_nr_x <= ((ex3_to_integer & ex3_b_zero_b) & f_pic_ex3_rnd_nr)
    ex3_toint_gt_ok_x <= ((ex3_to_integer & ex3_b_zero_b) & f_pic_ex3_rnd_inf_ok)
    ex3_math_gate_g <= ((((~ex3_sel_byp_nonflip) & (~ex3_ovf_pz)) & ex3_b_zero_b) & (ex3_prd_sel_pos_lo | ex3_prd_sel_neg_lo))
    ex3_toint_gate_g <= (((ex3_to_integer & (~ex3_ovf_pz)) & (~ex3_sh_unf)) & ex3_b_zero_b)
    ex3_toint_gt_nr_g <= ((((ex3_to_integer & (~ex3_ovf_pz)) & (~ex3_sh_unf)) & ex3_b_zero_b) & f_pic_ex3_rnd_nr)
    ex3_toint_gt_ok_g <= ((((ex3_to_integer & (~ex3_ovf_pz)) & (~ex3_sh_unf)) & ex3_b_zero_b) & f_pic_ex3_rnd_inf_ok)
    ex3_bsha_pos <= (~ex3_bsha_neg)
    _ex3_sticky_eac_x_2 = ((((ex3_sh_unf | ex3_sticky_en16_x_4_4) & ex3_sticky_or16[4]) & ex3_bsha_pos) | (((ex3_sh_unf | ex3_sticky_en16_x_3_3) & ex3_sticky_or16[3]) & ex3_bsha_pos))
    _ex3_sticky_eac_x_3 = (_ex3_sticky_eac_x_2 | (((ex3_sh_unf | ex3_sticky_en16_x_2_2) & ex3_sticky_or16[2]) & ex3_bsha_pos))
    _ex3_sticky_eac_x_4 = (_ex3_sticky_eac_x_3 | (((ex3_sh_unf | ex3_sticky_en16_x_1_1) & ex3_sticky_or16[1]) & ex3_bsha_pos))
    ex3_sticky_eac_x <= (_ex3_sticky_eac_x_4 | (((ex3_sh_unf | ex3_sticky_en16_x_0_0) & ex3_sticky_or16[0]) & ex3_bsha_pos))
    ex3_sticky_math <= (ex3_sticky_eac_x & ex3_math_gate_x)
    ex3_sticky_toint <= (ex3_sticky_eac_x & ex3_toint_gate_x)
    ex3_sticky_toint_nr <= (ex3_sticky_eac_x & ex3_toint_gt_nr_x)
    ex3_sticky_toint_ok <= (ex3_sticky_eac_x & ex3_toint_gt_ok_x)
    ex3_lsb_toint_nr <= ((ex3_sh16_162 | ex3_rnd_to_int) & ex3_toint_gt_nr_g)
    ex3_g_math <= (ex3_sh16_163 & ex3_math_gate_g)
    ex3_g_toint <= (ex3_sh16_163 & ex3_toint_gate_g)
    ex3_g_toint_nr <= (ex3_sh16_163 & ex3_toint_gt_nr_g)
    ex3_g_toint_ok <= (ex3_sh16_163 & ex3_toint_gt_ok_g)
    f_alg_ex4_sticky <= (ex4_sticky_math | ex4_g_math)
    f_alg_ex4_int_fi <= (ex4_sticky_toint | ex4_g_toint)
    ex4_int_fr_nr1_b <= (~(ex4_g_toint_nr & ex4_sticky_toint_nr))
    ex4_int_fr_nr2_b <= (~(ex4_g_toint_nr & ex4_lsb_toint_nr))
    ex4_int_fr_ok_b <= (~(ex4_g_toint_ok | ex4_sticky_toint_ok))
    ex4_int_fr <= (~((ex4_int_fr_nr1_b & ex4_int_fr_nr2_b) & ex4_int_fr_ok_b))
    f_alg_ex4_int_fr <= ex4_int_fr
    ex4_sel_p1_0_b <= (~((~ex4_int_fr) & ex4_frmneg_o_toneg))
    ex4_sel_p1_1_b <= (~(ex4_int_fr & ex4_frmneg_o_topos))
    f_alg_ex4_frc_sel_p1 <= (~(ex4_sel_p1_0_b & ex4_sel_p1_1_b))
    ex2_ctl_si <= cat(ex2_ctl_so[3..0], f_alg_si)
    ex3_shd_si <= cat(ex3_shd_so[66..0], ex2_ctl_so[4])
    ex3_shc_si <= cat(ex3_shc_so[23..0], ex3_shd_so[67])
    ex3_ctl_si <= cat(ex3_ctl_so[13..0], ex3_shc_so[24])
    ex4_ctl_si <= cat(ex4_ctl_so[9..0], ex3_ctl_so[14])
    act_si <= cat(act_so[3..0], ex4_ctl_so[10])
    f_alg_so <= act_so[4]
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(spare_unused_3_3, spare_unused_2_2, ex2_act, spare_unused_1_1, spare_unused_0_0)
    ex3_act <= act_lat_dout[2]
    alg_ex3_lcb_delay_lclkr <= delay_lclkr[1]
    alg_ex3_lcb_mpw1_b <= mpw1_b[1]
    ex2_ctl_lat_d_mode <= lit(1, width: 1)
    ex2_ctl_lat_delay_lclkr <= delay_lclkr[2]
    ex2_ctl_lat_mpw1_b <= mpw1_b[2]
    ex2_ctl_lat_din <= cat(ex1_from_integer, ex1_to_integer, ex1_dp, ex1_word, ex1_uns)
    ex2_uns <= ex2_ctl_lat_dout[0]
    ex2_word <= ex2_ctl_lat_dout[1]
    ex2_dp <= ex2_ctl_lat_dout[2]
    ex2_to_integer <= ex2_ctl_lat_dout[3]
    ex2_from_integer <= ex2_ctl_lat_dout[4]
    sh4_ex2_b_expo <= ex2_b_expo[10..0]
    ex2_sh_lvl2 <= sh4_ex2_sh_lvl2
    ex3_sh_lvl2_b <= ex3_shd_lat_qb
    ex3_shc_lat_d <= cat(
      ex2_bsha_neg, ex2_sh_ovf, ex2_sh_unf_x, ex2_sel_special, ex2_sel_special_b, ex2_bsha_6,
      ex2_bsha_7, ex2_bsha_8, ex2_bsha_9, ex2_lvl3_shdcd000, ex2_lvl3_shdcd016, ex2_lvl3_shdcd032,
      ex2_lvl3_shdcd048, ex2_lvl3_shdcd064, ex2_lvl3_shdcd080, ex2_lvl3_shdcd096, ex2_lvl3_shdcd112,
      ex2_lvl3_shdcd128, ex2_lvl3_shdcd144, ex2_lvl3_shdcd160, ex2_lvl3_shdcd176, ex2_lvl3_shdcd192,
      ex2_lvl3_shdcd208, ex2_lvl3_shdcd224, ex2_lvl3_shdcd240
    )
    ex3_lvl3_shdcd240_b <= ex3_shc_lat_qb[0]
    ex3_lvl3_shdcd224_b <= ex3_shc_lat_qb[1]
    ex3_lvl3_shdcd208_b <= ex3_shc_lat_qb[2]
    ex3_lvl3_shdcd192_b <= ex3_shc_lat_qb[3]
    ex3_lvl3_shdcd176_b <= ex3_shc_lat_qb[4]
    ex3_lvl3_shdcd160_b <= ex3_shc_lat_qb[5]
    ex3_lvl3_shdcd144_b <= ex3_shc_lat_qb[6]
    ex3_lvl3_shdcd128_b <= ex3_shc_lat_qb[7]
    ex3_lvl3_shdcd112_b <= ex3_shc_lat_qb[8]
    ex3_lvl3_shdcd096_b <= ex3_shc_lat_qb[9]
    ex3_lvl3_shdcd080_b <= ex3_shc_lat_qb[10]
    ex3_lvl3_shdcd064_b <= ex3_shc_lat_qb[11]
    ex3_lvl3_shdcd048_b <= ex3_shc_lat_qb[12]
    ex3_lvl3_shdcd032_b <= ex3_shc_lat_qb[13]
    ex3_lvl3_shdcd016_b <= ex3_shc_lat_qb[14]
    ex3_lvl3_shdcd000_b <= ex3_shc_lat_qb[15]
    ex3_sel_special <= ex3_shc_lat_qb[20]
    ex3_sel_special_b <= ex3_shc_lat_qb[21]
    ex3_sh_unf_x_b <= ex3_shc_lat_qb[22]
    ex3_sh_ovf_b <= ex3_shc_lat_qb[23]
    ex3_bsha_neg_b <= ex3_shc_lat_qb[24]
    ex3_ctl_lat_d <= cat(
      ex2_b_zero, f_fmt_ex2_prod_zero, ex2_sel_byp_nonflip_lze, ex2_sel_byp_nonflip,
      f_pic_ex2_sh_unf_do, f_pic_ex2_sh_unf_ig_b, f_pic_ex2_sh_ovf_ig_b, ex2_effsub_alg, ex2_negate,
      ex2_b_sign, ex2_to_integer, ex2_from_integer, f_pic_ex2_rnd_to_int, ex2_integer_op,
      ex2_word_from
    )
    ex3_word_from_b <= ex3_ctl_lat_qb[0]
    ex3_integer_op_b <= ex3_ctl_lat_qb[1]
    ex3_rnd_to_int_b <= ex3_ctl_lat_qb[2]
    ex3_from_integer_b <= ex3_ctl_lat_qb[3]
    ex3_to_integer_b <= ex3_ctl_lat_qb[4]
    ex3_b_sign_b <= ex3_ctl_lat_qb[5]
    ex3_negate_b <= ex3_ctl_lat_qb[6]
    ex3_effsub_alg_b <= ex3_ctl_lat_qb[7]
    ex3_sh_ovf_en_b <= ex3_ctl_lat_qb[8]
    ex3_sh_unf_en_b <= ex3_ctl_lat_qb[9]
    ex3_sh_unf_do_b <= ex3_ctl_lat_qb[10]
    ex3_sel_byp_nonflip_b <= ex3_ctl_lat_qb[11]
    ex3_byp_nonflip_lze_b <= ex3_ctl_lat_qb[12]
    ex3_prod_zero_b <= ex3_ctl_lat_qb[13]
    ex3_b_zero_l2_b <= ex3_ctl_lat_qb[14]
    ex3_sticky_or16 <= or16_ex3_sticky_or16
    ex3_sh_lvl3 <= sh16_ex3_sh_lvl3
    f_alg_ex3_res <= bymx_f_alg_ex3_res
    ex4_ctl_lat_d_mode <= lit(1, width: 1)
    ex4_ctl_lat_delay_lclkr <= delay_lclkr[0]
    ex4_ctl_lat_mpw1_b <= mpw1_b[0]
    ex4_ctl_lat_din <= cat(
      ex3_sticky_math, ex3_sticky_toint, ex3_sticky_toint_nr, ex3_sticky_toint_ok, ex3_frmneg_o_toneg,
      ex3_frmneg_o_topos, ex3_lsb_toint_nr, ex3_g_math, ex3_g_toint, ex3_g_toint_nr, ex3_g_toint_ok
    )
    ex4_g_toint_ok <= ex4_ctl_lat_dout[0]
    ex4_g_toint_nr <= ex4_ctl_lat_dout[1]
    ex4_g_toint <= ex4_ctl_lat_dout[2]
    ex4_g_math <= ex4_ctl_lat_dout[3]
    ex4_lsb_toint_nr <= ex4_ctl_lat_dout[4]
    ex4_frmneg_o_topos <= ex4_ctl_lat_dout[5]
    ex4_frmneg_o_toneg <= ex4_ctl_lat_dout[6]
    ex4_sticky_toint_ok <= ex4_ctl_lat_dout[7]
    ex4_sticky_toint_nr <= ex4_ctl_lat_dout[8]
    ex4_sticky_toint <= ex4_ctl_lat_dout[9]
    ex4_sticky_math <= ex4_ctl_lat_dout[10]
    ex3_bsha_0_0 <= (~ex3_bsha_b_0_0)
    ex3_bsha_1_1 <= (~ex3_bsha_b_1_1)
    ex3_bsha_2_2 <= (~ex3_bsha_b_2_2)
    ex3_bsha_3_3 <= (~ex3_bsha_b_3_3)
    ex3_bsha <= cat(ex3_bsha_3_3, ex3_bsha_2_2, ex3_bsha_1_1, ex3_bsha_0_0)
    ex3_sticky_en16_x_0_0 <= (~ex3_ge112_b)
    ex3_sticky_en16_x_1_1 <= (~ex3_ge128_b)
    ex3_sticky_en16_x_2_2 <= (~ex3_ge144_b)
    ex3_sticky_en16_x_3_3 <= (~ex3_ge160_b)
    ex3_sticky_en16_x_4_4 <= (~ex3_ge176_b)
    ex3_sticky_en16_x <= cat(
      ex3_sticky_en16_x_4_4, ex3_sticky_en16_x_3_3, ex3_sticky_en16_x_2_2, ex3_sticky_en16_x_1_1,
      ex3_sticky_en16_x_0_0
    )
    spare_unused_0_0 <= act_lat_dout[0]
    spare_unused_1_1 <= act_lat_dout[1]
    spare_unused_2_2 <= act_lat_dout[3]
    spare_unused_3_3 <= act_lat_dout[4]
    spare_unused <= cat(spare_unused_3_3, spare_unused_2_2, spare_unused_1_1, spare_unused_0_0)
    ex3_bsha_b_0_0 <= ex3_shc_lat_qb[16]
    ex3_bsha_b_1_1 <= ex3_shc_lat_qb[17]
    ex3_bsha_b_2_2 <= ex3_shc_lat_qb[18]
    ex3_bsha_b_3_3 <= ex3_shc_lat_qb[19]
    ex3_bsha_b <= cat(ex3_bsha_b_3_3, ex3_bsha_b_2_2, ex3_bsha_b_1_1, ex3_bsha_b_0_0)
  end
end
