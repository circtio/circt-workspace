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
# //@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
# //@@ replicate critical select latch to PO
# //@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
#
# //xxx_lcbor: tri_lcbor generic map (expand_type => expand_type ) port map (
# //    clkoff_b => clkoff_b,
# //    thold    => pc_func_sl_thold_0(0),
# //    sg       => pc_sg_0(0),
# //    act_dis  => act_dis,
# //    force    => force,
# //    thold_b  => pc_func_sl_thold_0_b );
# //
# //    print "alter --d_mode 0 b\n";
# //    print "alter delay_lclkr  0 b\n";
# //    print "alter mpw1_b 1 b\n";
# //    print "alter mpw2_b 1 b\n";
# //    print "alter clkoff_b 1 b\n";
# //    print "alter dis_act 0 b\n";
# //    print "alter scan_diag 0 b\n";
#
# // PPC FP STORE reformating
# // (1) DP STORE : sp_denorm   needs to   normalize
# // (2) SP STORE : dp_norm may need  to denormalize
# // (3) stfwix   : pass througn

# dev/verilog/work/fu_sto.v:59 (fixed configuration)
class FuSto < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_sto"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 2
  input :mpw1_b, width: 2
  input :mpw2_b
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_sto_si
  output :f_sto_so
  input :f_dcd_ex1_sto_act
  input :f_dcd_ex1_sto_v
  input :f_fpr_ex2_s_expo_extra, width: 2
  input :f_fpr_ex2_s_par, width: 8
  output :f_sto_ex3_s_parity_check
  input :f_dcd_ex1_sto_dp
  input :f_dcd_ex1_sto_sp
  input :f_dcd_ex1_sto_wd
  input :f_byp_ex1_s_sign
  input :f_byp_ex1_s_expo, width: 11
  input :f_byp_ex1_s_frac, width: 53
  output :f_sto_ex3_sto_data, width: 64

  wire :sg_0
  wire :thold_0_b
  wire :thold_0
  wire :ex1_act
  wire :ex2_act
  wire :spare_unused, width: 2
  wire :act_so, width: 4
  wire :act_si, width: 4
  wire :ex2_sins_so, width: 3
  wire :ex2_sins_si, width: 3
  wire :ex2_sop_so, width: 65
  wire :ex2_sop_si, width: 65
  wire :ex3_sto_so, width: 73
  wire :ex3_sto_si, width: 73
  wire :ex2_s_sign
  wire :ex2_s_expo, width: 11
  wire :ex2_s_frac, width: 53
  wire :ex2_sto_data, width: 64
  wire :ex3_sto_data, width: 64
  wire :ex2_sto_dp
  wire :ex2_sto_sp
  wire :ex2_sto_wd
  wire :ex2_den_ramt8_02
  wire :ex2_den_ramt8_18
  wire :ex2_den_ramt4_12
  wire :ex2_den_ramt4_08
  wire :ex2_den_ramt4_04
  wire :ex2_den_ramt4_00
  wire :ex2_den_ramt1_03
  wire :ex2_den_ramt1_02
  wire :ex2_den_ramt1_01
  wire :ex2_den_ramt1_00
  wire :ex2_expo_eq896
  wire :ex2_expo_ge896
  wire :ex2_expo_lt896
  wire :ex2_sts_lt896
  wire :ex2_sts_ge896
  wire :ex2_sts_expo_nz
  wire :ex2_fixden
  wire :ex2_fixden_small
  wire :ex2_fixden_big
  wire :ex2_std_nonden
  wire :ex2_std_fixden_big
  wire :ex2_std_fixden_small
  wire :ex2_std_nonbig
  wire :ex2_std_nonden_wd
  wire :ex2_std_lamt8_02
  wire :ex2_std_lamt8_10
  wire :ex2_std_lamt8_18
  wire :ex2_std_lamt2_0
  wire :ex2_std_lamt2_2
  wire :ex2_std_lamt2_4
  wire :ex2_std_lamt2_6
  wire :ex2_std_lamt1_0
  wire :ex2_std_lamt1_1
  wire :ex2_sts_sh8, width: 24
  wire :ex2_sts_sh4, width: 24
  wire :ex2_sts_sh1, width: 24
  wire :ex2_sts_nrm, width: 24
  wire :ex2_sts_frac, width: 23
  wire :ex2_sts_expo, width: 8
  wire :ex2_clz02_or, width: 11
  wire :ex2_clz02_enc4, width: 11
  wire :ex2_clz04_or, width: 6
  wire :ex2_clz04_enc3, width: 6
  wire :ex2_clz04_enc4, width: 6
  wire :ex2_clz08_or, width: 3
  wire :ex2_clz08_enc2, width: 3
  wire :ex2_clz08_enc3, width: 3
  wire :ex2_clz08_enc4, width: 3
  wire :ex2_clz16_or, width: 2
  wire :ex2_clz16_enc1, width: 2
  wire :ex2_clz16_enc2, width: 2
  wire :ex2_clz16_enc3, width: 2
  wire :ex2_clz16_enc4, width: 2
  wire :ex2_sto_clz, width: 5
  wire :ex2_expo_nonden, width: 11
  wire :ex2_expo_fixden, width: 11
  wire :ex2_std_expo, width: 11
  wire :ex2_std_frac_nrm, width: 52
  wire :ex2_std_sh8, width: 24
  wire :ex2_std_sh2, width: 24
  wire :ex2_std_frac_den, width: 23
  wire :ex2_ge874
  wire :ex2_any_edge
  wire :ex3_sto_data_rot0_b, width: 64
  wire :ex3_sto_data_rot1_b, width: 64
  wire :ex3_sto_wd, width: 4
  wire :ex3_sto_sp, width: 4
  wire :force_t
  wire :ex2_s_party_chick
  wire :ex3_s_party_chick
  wire :ex2_s_party, width: 8
  wire :ex2_sto_v
  wire :unused, width: 2
  wire :act_lat_act
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_din, width: 4
  wire :act_lat_dout, width: 4
  wire :ex2_sins_lat_d_mode
  wire :ex2_sins_lat_delay_lclkr
  wire :ex2_sins_lat_mpw1_b
  wire :ex2_sins_lat_din, width: 3
  wire :ex2_sins_lat_dout, width: 3
  wire :ex2_sop_lat_d_mode
  wire :ex2_sop_lat_delay_lclkr
  wire :ex2_sop_lat_mpw1_b
  wire :ex2_sop_lat_din, width: 65
  wire :ex2_sop_lat_dout, width: 65
  wire :ex3_sto_lat_d_mode
  wire :ex3_sto_lat_delay_lclkr
  wire :ex3_sto_lat_mpw1_b
  wire :ex3_sto_lat_din, width: 73
  wire :ex3_sto_lat_dout, width: 73
  wire :unused_1_1
  wire :ex2_sts_expo_0_0
  wire :ex2_sts_expo_6_1, width: 6
  wire :ex2_sts_expo_7_7
  wire :ex2_clz02_or_0_0
  wire :ex2_clz02_or_1_1
  wire :ex2_clz02_or_2_2
  wire :ex2_clz02_or_3_3
  wire :ex2_clz02_or_4_4
  wire :ex2_clz02_or_5_5
  wire :ex2_clz02_or_6_6
  wire :ex2_clz02_or_7_7
  wire :ex2_clz02_or_8_8
  wire :ex2_clz02_or_9_9
  wire :ex2_clz02_or_10_10
  wire :ex2_clz02_enc4_0_0
  wire :ex2_clz02_enc4_1_1
  wire :ex2_clz02_enc4_2_2
  wire :ex2_clz02_enc4_3_3
  wire :ex2_clz02_enc4_4_4
  wire :ex2_clz02_enc4_5_5
  wire :ex2_clz02_enc4_6_6
  wire :ex2_clz02_enc4_7_7
  wire :ex2_clz02_enc4_8_8
  wire :ex2_clz02_enc4_9_9
  wire :ex2_clz02_enc4_10_10
  wire :ex2_clz04_or_0_0
  wire :ex2_clz04_or_1_1
  wire :ex2_clz04_or_2_2
  wire :ex2_clz04_or_3_3
  wire :ex2_clz04_or_4_4
  wire :ex2_clz04_or_5_5
  wire :ex2_clz04_enc3_1_1
  wire :ex2_clz04_enc3_2_2
  wire :ex2_clz04_enc3_3_3
  wire :ex2_clz04_enc3_4_4
  wire :ex2_clz04_enc3_5_5
  wire :ex2_clz04_enc4_0_0
  wire :ex2_clz04_enc4_1_1
  wire :ex2_clz04_enc4_2_2
  wire :ex2_clz04_enc4_3_3
  wire :ex2_clz04_enc4_4_4
  wire :ex2_clz04_enc4_5_5
  wire :ex2_clz08_or_0_0
  wire :ex2_clz08_or_1_1
  wire :ex2_clz08_or_2_2
  wire :ex2_clz08_enc2_0_0
  wire :ex2_clz08_enc2_1_1
  wire :ex2_clz08_enc2_2_2
  wire :ex2_clz08_enc3_0_0
  wire :ex2_clz08_enc3_1_1
  wire :ex2_clz08_enc3_2_2
  wire :ex2_clz08_enc4_0_0
  wire :ex2_clz08_enc4_1_1
  wire :ex2_clz08_enc4_2_2
  wire :ex2_clz16_or_0_0
  wire :ex2_clz16_or_1_1
  wire :ex2_clz16_enc1_1_1
  wire :ex2_clz16_enc2_0_0
  wire :ex2_clz16_enc2_1_1
  wire :ex2_clz16_enc3_0_0
  wire :ex2_clz16_enc3_1_1
  wire :ex2_clz16_enc4_0_0
  wire :ex2_clz16_enc4_1_1
  wire :ex2_sto_clz_0_0
  wire :ex2_sto_clz_1_1
  wire :ex2_sto_clz_2_2
  wire :ex2_sto_clz_3_3
  wire :ex2_sto_clz_4_4
  wire :ex2_expo_nonden_0_0
  wire :ex2_expo_nonden_10_1, width: 10
  wire :ex2_expo_fixden_4_0, width: 5
  wire :ex2_std_frac_nrm_31_0, width: 32
  wire :ex2_std_frac_nrm_51_32, width: 20
  wire :ex2_sto_data_28_0, width: 29
  wire :ex2_sto_data_31_29, width: 3
  wire :ex2_sto_data_51_32, width: 20
  wire :ex2_sto_data_54_52, width: 3
  wire :ex2_sto_data_62_55, width: 8
  wire :ex2_sto_data_63_63
  wire :ex2_s_party_0_0
  wire :ex2_s_party_1_1
  wire :ex2_s_party_2_2
  wire :ex2_s_party_3_3
  wire :ex2_s_party_4_4
  wire :ex2_s_party_5_5
  wire :ex2_s_party_6_6
  wire :ex2_s_party_7_7
  wire :ex3_sto_data_rot0_b_0_0
  wire :ex3_sto_data_rot0_b_1_1
  wire :ex3_sto_data_rot0_b_2_2
  wire :ex3_sto_data_rot0_b_3_3
  wire :ex3_sto_data_rot0_b_4_4
  wire :ex3_sto_data_rot0_b_5_5
  wire :ex3_sto_data_rot0_b_6_6
  wire :ex3_sto_data_rot0_b_7_7
  wire :ex3_sto_data_rot0_b_8_8
  wire :ex3_sto_data_rot0_b_9_9
  wire :ex3_sto_data_rot0_b_10_10
  wire :ex3_sto_data_rot0_b_11_11
  wire :ex3_sto_data_rot0_b_12_12
  wire :ex3_sto_data_rot0_b_13_13
  wire :ex3_sto_data_rot0_b_14_14
  wire :ex3_sto_data_rot0_b_15_15
  wire :ex3_sto_data_rot0_b_16_16
  wire :ex3_sto_data_rot0_b_17_17
  wire :ex3_sto_data_rot0_b_18_18
  wire :ex3_sto_data_rot0_b_19_19
  wire :ex3_sto_data_rot0_b_20_20
  wire :ex3_sto_data_rot0_b_21_21
  wire :ex3_sto_data_rot0_b_22_22
  wire :ex3_sto_data_rot0_b_23_23
  wire :ex3_sto_data_rot0_b_24_24
  wire :ex3_sto_data_rot0_b_25_25
  wire :ex3_sto_data_rot0_b_26_26
  wire :ex3_sto_data_rot0_b_27_27
  wire :ex3_sto_data_rot0_b_28_28
  wire :ex3_sto_data_rot0_b_29_29
  wire :ex3_sto_data_rot0_b_30_30
  wire :ex3_sto_data_rot0_b_31_31
  wire :ex3_sto_data_rot0_b_32_32
  wire :ex3_sto_data_rot0_b_33_33
  wire :ex3_sto_data_rot0_b_34_34
  wire :ex3_sto_data_rot0_b_35_35
  wire :ex3_sto_data_rot0_b_36_36
  wire :ex3_sto_data_rot0_b_37_37
  wire :ex3_sto_data_rot0_b_38_38
  wire :ex3_sto_data_rot0_b_39_39
  wire :ex3_sto_data_rot0_b_40_40
  wire :ex3_sto_data_rot0_b_41_41
  wire :ex3_sto_data_rot0_b_42_42
  wire :ex3_sto_data_rot0_b_43_43
  wire :ex3_sto_data_rot0_b_44_44
  wire :ex3_sto_data_rot0_b_45_45
  wire :ex3_sto_data_rot0_b_46_46
  wire :ex3_sto_data_rot0_b_47_47
  wire :ex3_sto_data_rot0_b_48_48
  wire :ex3_sto_data_rot0_b_49_49
  wire :ex3_sto_data_rot0_b_50_50
  wire :ex3_sto_data_rot0_b_51_51
  wire :ex3_sto_data_rot0_b_52_52
  wire :ex3_sto_data_rot0_b_53_53
  wire :ex3_sto_data_rot0_b_54_54
  wire :ex3_sto_data_rot0_b_55_55
  wire :ex3_sto_data_rot0_b_56_56
  wire :ex3_sto_data_rot0_b_57_57
  wire :ex3_sto_data_rot0_b_58_58
  wire :ex3_sto_data_rot0_b_59_59
  wire :ex3_sto_data_rot0_b_60_60
  wire :ex3_sto_data_rot0_b_61_61
  wire :ex3_sto_data_rot0_b_62_62
  wire :ex3_sto_data_rot0_b_63_63
  wire :ex3_sto_data_rot1_b_0_0
  wire :ex3_sto_data_rot1_b_1_1
  wire :ex3_sto_data_rot1_b_2_2
  wire :ex3_sto_data_rot1_b_3_3
  wire :ex3_sto_data_rot1_b_4_4
  wire :ex3_sto_data_rot1_b_5_5
  wire :ex3_sto_data_rot1_b_6_6
  wire :ex3_sto_data_rot1_b_7_7
  wire :ex3_sto_data_rot1_b_8_8
  wire :ex3_sto_data_rot1_b_9_9
  wire :ex3_sto_data_rot1_b_10_10
  wire :ex3_sto_data_rot1_b_11_11
  wire :ex3_sto_data_rot1_b_12_12
  wire :ex3_sto_data_rot1_b_13_13
  wire :ex3_sto_data_rot1_b_14_14
  wire :ex3_sto_data_rot1_b_15_15
  wire :ex3_sto_data_rot1_b_16_16
  wire :ex3_sto_data_rot1_b_17_17
  wire :ex3_sto_data_rot1_b_18_18
  wire :ex3_sto_data_rot1_b_19_19
  wire :ex3_sto_data_rot1_b_20_20
  wire :ex3_sto_data_rot1_b_21_21
  wire :ex3_sto_data_rot1_b_22_22
  wire :ex3_sto_data_rot1_b_23_23
  wire :ex3_sto_data_rot1_b_24_24
  wire :ex3_sto_data_rot1_b_25_25
  wire :ex3_sto_data_rot1_b_26_26
  wire :ex3_sto_data_rot1_b_27_27
  wire :ex3_sto_data_rot1_b_28_28
  wire :ex3_sto_data_rot1_b_29_29
  wire :ex3_sto_data_rot1_b_30_30
  wire :ex3_sto_data_rot1_b_31_31
  wire :ex3_sto_data_rot1_b_32_32
  wire :ex3_sto_data_rot1_b_33_33
  wire :ex3_sto_data_rot1_b_34_34
  wire :ex3_sto_data_rot1_b_35_35
  wire :ex3_sto_data_rot1_b_36_36
  wire :ex3_sto_data_rot1_b_37_37
  wire :ex3_sto_data_rot1_b_38_38
  wire :ex3_sto_data_rot1_b_39_39
  wire :ex3_sto_data_rot1_b_40_40
  wire :ex3_sto_data_rot1_b_41_41
  wire :ex3_sto_data_rot1_b_42_42
  wire :ex3_sto_data_rot1_b_43_43
  wire :ex3_sto_data_rot1_b_44_44
  wire :ex3_sto_data_rot1_b_45_45
  wire :ex3_sto_data_rot1_b_46_46
  wire :ex3_sto_data_rot1_b_47_47
  wire :ex3_sto_data_rot1_b_48_48
  wire :ex3_sto_data_rot1_b_49_49
  wire :ex3_sto_data_rot1_b_50_50
  wire :ex3_sto_data_rot1_b_51_51
  wire :ex3_sto_data_rot1_b_52_52
  wire :ex3_sto_data_rot1_b_53_53
  wire :ex3_sto_data_rot1_b_54_54
  wire :ex3_sto_data_rot1_b_55_55
  wire :ex3_sto_data_rot1_b_56_56
  wire :ex3_sto_data_rot1_b_57_57
  wire :ex3_sto_data_rot1_b_58_58
  wire :ex3_sto_data_rot1_b_59_59
  wire :ex3_sto_data_rot1_b_60_60
  wire :ex3_sto_data_rot1_b_61_61
  wire :ex3_sto_data_rot1_b_62_62
  wire :ex3_sto_data_rot1_b_63_63
  wire :spare_unused_0_0
  wire :spare_unused_1_1
  wire :ex3_sto_wd_0_0
  wire :ex3_sto_wd_1_1
  wire :ex3_sto_wd_2_2
  wire :ex3_sto_wd_3_3
  wire :ex3_sto_sp_0_0
  wire :ex3_sto_sp_1_1
  wire :ex3_sto_sp_2_2
  wire :ex3_sto_sp_3_3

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

  instance :act_lat, TriRlmregP14
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :act_lat_act => [:act_lat, :act]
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

  instance :ex2_sins_lat, TriRlmregP264
  port :vdd => [:ex2_sins_lat, :vd]
  port :gnd => [:ex2_sins_lat, :gd]
  port :clk => [:ex2_sins_lat, :clk]
  port :rst => [:ex2_sins_lat, :rst]
  port :ex1_act => [:ex2_sins_lat, :act]
  port :force_t => [:ex2_sins_lat, :force_t]
  port :thold_0_b => [:ex2_sins_lat, :thold_b]
  port :ex2_sins_lat_d_mode => [:ex2_sins_lat, :d_mode]
  port :sg_0 => [:ex2_sins_lat, :sg]
  port :ex2_sins_lat_delay_lclkr => [:ex2_sins_lat, :delay_lclkr]
  port :ex2_sins_lat_mpw1_b => [:ex2_sins_lat, :mpw1_b]
  port :mpw2_b => [:ex2_sins_lat, :mpw2_b]
  port :ex2_sins_si => [:ex2_sins_lat, :scin]
  port :ex2_sins_lat_din => [:ex2_sins_lat, :din]
  port [:ex2_sins_lat, :scout] => :ex2_sins_so
  port [:ex2_sins_lat, :dout] => :ex2_sins_lat_dout

  instance :ex2_sop_lat, TriRlmregP265
  port :vdd => [:ex2_sop_lat, :vd]
  port :gnd => [:ex2_sop_lat, :gd]
  port :clk => [:ex2_sop_lat, :clk]
  port :rst => [:ex2_sop_lat, :rst]
  port :ex1_act => [:ex2_sop_lat, :act]
  port :force_t => [:ex2_sop_lat, :force_t]
  port :thold_0_b => [:ex2_sop_lat, :thold_b]
  port :ex2_sop_lat_d_mode => [:ex2_sop_lat, :d_mode]
  port :sg_0 => [:ex2_sop_lat, :sg]
  port :ex2_sop_lat_delay_lclkr => [:ex2_sop_lat, :delay_lclkr]
  port :ex2_sop_lat_mpw1_b => [:ex2_sop_lat, :mpw1_b]
  port :mpw2_b => [:ex2_sop_lat, :mpw2_b]
  port :ex2_sop_si => [:ex2_sop_lat, :scin]
  port :ex2_sop_lat_din => [:ex2_sop_lat, :din]
  port [:ex2_sop_lat, :scout] => :ex2_sop_so
  port [:ex2_sop_lat, :dout] => :ex2_sop_lat_dout

  instance :ex3_sto_lat, TriRlmregP266
  port :vdd => [:ex3_sto_lat, :vd]
  port :gnd => [:ex3_sto_lat, :gd]
  port :clk => [:ex3_sto_lat, :clk]
  port :rst => [:ex3_sto_lat, :rst]
  port :ex2_act => [:ex3_sto_lat, :act]
  port :force_t => [:ex3_sto_lat, :force_t]
  port :thold_0_b => [:ex3_sto_lat, :thold_b]
  port :ex3_sto_lat_d_mode => [:ex3_sto_lat, :d_mode]
  port :sg_0 => [:ex3_sto_lat, :sg]
  port :ex3_sto_lat_delay_lclkr => [:ex3_sto_lat, :delay_lclkr]
  port :ex3_sto_lat_mpw1_b => [:ex3_sto_lat, :mpw1_b]
  port :mpw2_b => [:ex3_sto_lat, :mpw2_b]
  port :ex3_sto_si => [:ex3_sto_lat, :scin]
  port :ex3_sto_lat_din => [:ex3_sto_lat, :din]
  port [:ex3_sto_lat, :scout] => :ex3_sto_so
  port [:ex3_sto_lat, :dout] => :ex3_sto_lat_dout

  behavior do
    ex1_act <= f_dcd_ex1_sto_act
    ex2_den_ramt8_02 <= (ex2_s_expo[5] & ex2_s_expo[4])
    ex2_den_ramt8_18 <= (ex2_s_expo[5] & (~ex2_s_expo[4]))
    ex2_den_ramt4_12 <= ((~ex2_s_expo[3]) & (~ex2_s_expo[2]))
    ex2_den_ramt4_08 <= ((~ex2_s_expo[3]) & ex2_s_expo[2])
    ex2_den_ramt4_04 <= (ex2_s_expo[3] & (~ex2_s_expo[2]))
    ex2_den_ramt4_00 <= (ex2_s_expo[3] & ex2_s_expo[2])
    ex2_den_ramt1_03 <= ((~ex2_s_expo[1]) & (~ex2_s_expo[0]))
    ex2_den_ramt1_02 <= ((~ex2_s_expo[1]) & ex2_s_expo[0])
    ex2_den_ramt1_01 <= (ex2_s_expo[1] & (~ex2_s_expo[0]))
    ex2_den_ramt1_00 <= (ex2_s_expo[1] & ex2_s_expo[0])
    _ex2_expo_eq896_1 = ((((((~ex2_s_expo[10]) & ex2_s_expo[9]) & ex2_s_expo[8]) & ex2_s_expo[7]) & (~ex2_s_expo[6])) & (~ex2_s_expo[5]))
    _ex2_expo_eq896_2 = ((((_ex2_expo_eq896_1 & (~ex2_s_expo[4])) & (~ex2_s_expo[3])) & (~ex2_s_expo[2])) & (~ex2_s_expo[1]))
    ex2_expo_eq896 <= (_ex2_expo_eq896_2 & (~ex2_s_expo[0]))
    ex2_expo_ge896 <= (ex2_s_expo[10] | ((ex2_s_expo[9] & ex2_s_expo[8]) & ex2_s_expo[7]))
    ex2_ge874 <= ((ex2_s_expo[10] | ((ex2_s_expo[9] & ex2_s_expo[8]) & ex2_s_expo[7])) | (((ex2_s_expo[9] & ex2_s_expo[8]) & ex2_s_expo[6]) & ex2_s_expo[5]))
    ex2_expo_lt896 <= (~ex2_expo_ge896)
    ex2_sts_lt896 <= ((ex2_sto_sp & ex2_expo_lt896) & ex2_ge874)
    ex2_sts_ge896 <= (ex2_sto_sp & ex2_expo_ge896)
    ex2_sts_sh8 <= ((ex2_den_ramt8_02.replicate(24) & cat(lit(0, width: 1).replicate(2), ex2_s_frac[52..31])) | (ex2_den_ramt8_18.replicate(24) & cat(lit(0, width: 1).replicate(18), ex2_s_frac[52..47])))
    _ex2_sts_sh4_3 = ((ex2_den_ramt4_12.replicate(24) & cat(lit(0, width: 1).replicate(12), ex2_sts_sh8[23..12])) | (ex2_den_ramt4_08.replicate(24) & cat(lit(0, width: 1).replicate(8), ex2_sts_sh8[23..8])))
    _ex2_sts_sh4_4 = (_ex2_sts_sh4_3 | (ex2_den_ramt4_04.replicate(24) & cat(lit(0, width: 1).replicate(4), ex2_sts_sh8[23..4])))
    ex2_sts_sh4 <= (_ex2_sts_sh4_4 | (ex2_den_ramt4_00.replicate(24) & ex2_sts_sh8))
    _ex2_sts_sh1_5 = ((ex2_den_ramt1_03.replicate(24) & cat(lit(0, width: 1).replicate(3), ex2_sts_sh4[23..3])) | (ex2_den_ramt1_02.replicate(24) & cat(lit(0, width: 1).replicate(2), ex2_sts_sh4[23..2])))
    ex2_sts_sh1 <= ((_ex2_sts_sh1_5 | (ex2_den_ramt1_01.replicate(24) & cat(lit(0, width: 1), ex2_sts_sh4[23..1]))) | (ex2_den_ramt1_00.replicate(24) & ex2_sts_sh4))
    ex2_sts_nrm <= ((ex2_expo_eq896.replicate(24) & cat(lit(0, width: 1), ex2_s_frac[52..30])) | ((~ex2_expo_eq896).replicate(24) & ex2_s_frac[52..29]))
    ex2_sts_frac <= ((ex2_sts_lt896.replicate(23) & ex2_sts_sh1[22..0]) | (ex2_sts_ge896.replicate(23) & ex2_sts_nrm[22..0]))
    ex2_sts_expo_nz <= (ex2_sto_sp & ex2_expo_ge896)
    ex2_any_edge <= (ex2_clz16_or_1_1 | ex2_clz16_or_0_0)
    ex2_fixden <= (ex2_s_expo[9] & (~ex2_s_frac[52]))
    ex2_fixden_small <= ((ex2_s_expo[9] & (~ex2_s_frac[52])) & ex2_s_frac[51])
    ex2_fixden_big <= ((ex2_s_expo[9] & (~ex2_s_frac[52])) & (~ex2_s_frac[51]))
    ex2_std_nonden <= (ex2_sto_dp & (~ex2_fixden))
    ex2_std_fixden_big <= (ex2_sto_dp & ex2_fixden_big)
    ex2_std_fixden_small <= (ex2_sto_dp & ex2_fixden_small)
    ex2_std_nonbig <= (ex2_sto_dp & (~ex2_fixden_big))
    ex2_std_expo <= (ex2_expo_nonden | (ex2_expo_fixden & ex2_std_fixden_big.replicate(11)))
    ex2_std_nonden_wd <= (ex2_std_nonden | ex2_sto_wd)
    ex2_std_lamt8_02 <= ((~ex2_sto_clz_4_4) & (~ex2_sto_clz_3_3))
    ex2_std_lamt8_10 <= ((~ex2_sto_clz_4_4) & ex2_sto_clz_3_3)
    ex2_std_lamt8_18 <= (ex2_sto_clz_4_4 & (~ex2_sto_clz_3_3))
    ex2_std_lamt2_0 <= ((~ex2_sto_clz_2_2) & (~ex2_sto_clz_1_1))
    ex2_std_lamt2_2 <= ((~ex2_sto_clz_2_2) & ex2_sto_clz_1_1)
    ex2_std_lamt2_4 <= (ex2_sto_clz_2_2 & (~ex2_sto_clz_1_1))
    ex2_std_lamt2_6 <= (ex2_sto_clz_2_2 & ex2_sto_clz_1_1)
    ex2_std_lamt1_0 <= (ex2_std_fixden_big & (~ex2_sto_clz_0_0))
    ex2_std_lamt1_1 <= (ex2_std_fixden_big & ex2_sto_clz_0_0)
    _ex2_std_sh8_6 = ((cat(ex2_s_frac[50..29], lit(0, width: 1).replicate(2)) & ex2_std_lamt8_02.replicate(24)) | (cat(ex2_s_frac[42..29], lit(0, width: 1).replicate(10)) & ex2_std_lamt8_10.replicate(24)))
    ex2_std_sh8 <= (_ex2_std_sh8_6 | (cat(ex2_s_frac[34..29], lit(0, width: 1).replicate(18)) & ex2_std_lamt8_18.replicate(24)))
    _ex2_std_sh2_7 = ((ex2_std_sh8 & ex2_std_lamt2_0.replicate(24)) | (cat(ex2_std_sh8[21..0], lit(0, width: 1).replicate(2)) & ex2_std_lamt2_2.replicate(24)))
    _ex2_std_sh2_8 = (_ex2_std_sh2_7 | (cat(ex2_std_sh8[19..0], lit(0, width: 1).replicate(4)) & ex2_std_lamt2_4.replicate(24)))
    ex2_std_sh2 <= (_ex2_std_sh2_8 | (cat(ex2_std_sh8[17..0], lit(0, width: 1).replicate(6)) & ex2_std_lamt2_6.replicate(24)))
    ex2_std_frac_den <= ((ex2_std_sh2[22..0] & ex2_std_lamt1_0.replicate(23)) | (cat(ex2_std_sh2[21..0], lit(0, width: 1)) & ex2_std_lamt1_1.replicate(23)))
    f_sto_ex3_s_parity_check <= ex3_s_party_chick
    _ex2_s_party_chick_9 = (((ex2_s_party_7_7 ^ f_fpr_ex2_s_par[7]) | (ex2_s_party_6_6 ^ f_fpr_ex2_s_par[6])) | (ex2_s_party_5_5 ^ f_fpr_ex2_s_par[5]))
    _ex2_s_party_chick_10 = ((_ex2_s_party_chick_9 | (ex2_s_party_4_4 ^ f_fpr_ex2_s_par[4])) | (ex2_s_party_3_3 ^ f_fpr_ex2_s_par[3]))
    _ex2_s_party_chick_11 = ((_ex2_s_party_chick_10 | (ex2_s_party_2_2 ^ f_fpr_ex2_s_par[2])) | (ex2_s_party_1_1 ^ f_fpr_ex2_s_par[1]))
    ex2_s_party_chick <= (_ex2_s_party_chick_11 | (ex2_s_party_0_0 ^ f_fpr_ex2_s_par[0]))
    f_sto_ex3_sto_data <= (~(ex3_sto_data_rot0_b & ex3_sto_data_rot1_b))
    ex2_sins_si <= cat(ex2_sins_so[1..0], f_sto_si)
    ex2_sop_si <= cat(ex2_sop_so[63..0], ex2_sins_so[2])
    ex3_sto_si <= cat(ex3_sto_so[71..0], ex2_sop_so[64])
    act_si <= cat(act_so[2..0], ex3_sto_so[72])
    f_sto_so <= act_so[3]
    act_lat_act <= lit(1, width: 1)
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_din <= cat(ex1_act, spare_unused_1_1, spare_unused_0_0, f_dcd_ex1_sto_v)
    ex2_sto_v <= act_lat_dout[0]
    ex2_act <= act_lat_dout[3]
    ex2_sins_lat_d_mode <= lit(1, width: 1)
    ex2_sins_lat_delay_lclkr <= delay_lclkr[1]
    ex2_sins_lat_mpw1_b <= mpw1_b[1]
    ex2_sins_lat_din <= cat(f_dcd_ex1_sto_dp, f_dcd_ex1_sto_sp, f_dcd_ex1_sto_wd)
    ex2_sto_wd <= ex2_sins_lat_dout[0]
    ex2_sto_sp <= ex2_sins_lat_dout[1]
    ex2_sto_dp <= ex2_sins_lat_dout[2]
    ex2_sop_lat_d_mode <= lit(1, width: 1)
    ex2_sop_lat_delay_lclkr <= delay_lclkr[1]
    ex2_sop_lat_mpw1_b <= mpw1_b[1]
    ex2_sop_lat_din <= cat(f_byp_ex1_s_sign, f_byp_ex1_s_expo, f_byp_ex1_s_frac)
    ex2_s_frac <= ex2_sop_lat_dout[52..0]
    ex2_s_expo <= ex2_sop_lat_dout[63..53]
    ex2_s_sign <= ex2_sop_lat_dout[64]
    ex3_sto_lat_d_mode <= lit(1, width: 1)
    ex3_sto_lat_delay_lclkr <= delay_lclkr[0]
    ex3_sto_lat_mpw1_b <= mpw1_b[0]
    ex3_sto_lat_din <= cat(
      ex2_sto_data, ex2_sto_sp, ex2_sto_sp, ex2_sto_sp, ex2_sto_sp, ex2_sto_wd, ex2_sto_wd,
      ex2_sto_wd, ex2_sto_wd, ex2_s_party_chick
    )
    ex3_s_party_chick <= ex3_sto_lat_dout[0]
    ex3_sto_data <= ex3_sto_lat_dout[72..9]
    unused_1_1 <= ((ex2_sts_sh1[23] | ex2_sts_nrm[23]) | ex2_std_sh2[23])
    unused <= cat(unused_1_1, ex2_sto_v)
    ex2_sts_expo_0_0 <= ((ex2_s_expo[0] & ex2_s_frac[52]) & ex2_sts_expo_nz)
    ex2_sts_expo_6_1 <= (ex2_s_expo[6..1] & ex2_sts_expo_nz.replicate(6))
    ex2_sts_expo_7_7 <= (ex2_s_expo[10] & ex2_sts_expo_nz)
    ex2_sts_expo <= cat(ex2_sts_expo_7_7, ex2_sts_expo_6_1, ex2_sts_expo_0_0)
    ex2_clz02_or_0_0 <= (ex2_s_frac[30] | ex2_s_frac[29])
    ex2_clz02_or_1_1 <= (ex2_s_frac[32] | ex2_s_frac[31])
    ex2_clz02_or_2_2 <= (ex2_s_frac[34] | ex2_s_frac[33])
    ex2_clz02_or_3_3 <= (ex2_s_frac[36] | ex2_s_frac[35])
    ex2_clz02_or_4_4 <= (ex2_s_frac[38] | ex2_s_frac[37])
    ex2_clz02_or_5_5 <= (ex2_s_frac[40] | ex2_s_frac[39])
    ex2_clz02_or_6_6 <= (ex2_s_frac[42] | ex2_s_frac[41])
    ex2_clz02_or_7_7 <= (ex2_s_frac[44] | ex2_s_frac[43])
    ex2_clz02_or_8_8 <= (ex2_s_frac[46] | ex2_s_frac[45])
    ex2_clz02_or_9_9 <= (ex2_s_frac[48] | ex2_s_frac[47])
    ex2_clz02_or_10_10 <= (ex2_s_frac[50] | ex2_s_frac[49])
    ex2_clz02_or <= cat(
      ex2_clz02_or_10_10, ex2_clz02_or_9_9, ex2_clz02_or_8_8, ex2_clz02_or_7_7, ex2_clz02_or_6_6,
      ex2_clz02_or_5_5, ex2_clz02_or_4_4, ex2_clz02_or_3_3, ex2_clz02_or_2_2, ex2_clz02_or_1_1,
      ex2_clz02_or_0_0
    )
    ex2_clz02_enc4_0_0 <= ((~ex2_s_frac[30]) & ex2_s_frac[29])
    ex2_clz02_enc4_1_1 <= ((~ex2_s_frac[32]) & ex2_s_frac[31])
    ex2_clz02_enc4_2_2 <= ((~ex2_s_frac[34]) & ex2_s_frac[33])
    ex2_clz02_enc4_3_3 <= ((~ex2_s_frac[36]) & ex2_s_frac[35])
    ex2_clz02_enc4_4_4 <= ((~ex2_s_frac[38]) & ex2_s_frac[37])
    ex2_clz02_enc4_5_5 <= ((~ex2_s_frac[40]) & ex2_s_frac[39])
    ex2_clz02_enc4_6_6 <= ((~ex2_s_frac[42]) & ex2_s_frac[41])
    ex2_clz02_enc4_7_7 <= ((~ex2_s_frac[44]) & ex2_s_frac[43])
    ex2_clz02_enc4_8_8 <= ((~ex2_s_frac[46]) & ex2_s_frac[45])
    ex2_clz02_enc4_9_9 <= ((~ex2_s_frac[48]) & ex2_s_frac[47])
    ex2_clz02_enc4_10_10 <= ((~ex2_s_frac[50]) & ex2_s_frac[49])
    ex2_clz02_enc4 <= cat(
      ex2_clz02_enc4_10_10, ex2_clz02_enc4_9_9, ex2_clz02_enc4_8_8, ex2_clz02_enc4_7_7,
      ex2_clz02_enc4_6_6, ex2_clz02_enc4_5_5, ex2_clz02_enc4_4_4, ex2_clz02_enc4_3_3,
      ex2_clz02_enc4_2_2, ex2_clz02_enc4_1_1, ex2_clz02_enc4_0_0
    )
    ex2_clz04_or_0_0 <= ex2_clz02_or_0_0
    ex2_clz04_or_1_1 <= (ex2_clz02_or_2_2 | ex2_clz02_or_1_1)
    ex2_clz04_or_2_2 <= (ex2_clz02_or_4_4 | ex2_clz02_or_3_3)
    ex2_clz04_or_3_3 <= (ex2_clz02_or_6_6 | ex2_clz02_or_5_5)
    ex2_clz04_or_4_4 <= (ex2_clz02_or_8_8 | ex2_clz02_or_7_7)
    ex2_clz04_or_5_5 <= (ex2_clz02_or_10_10 | ex2_clz02_or_9_9)
    ex2_clz04_or <= cat(
      ex2_clz04_or_5_5, ex2_clz04_or_4_4, ex2_clz04_or_3_3, ex2_clz04_or_2_2, ex2_clz04_or_1_1,
      ex2_clz04_or_0_0
    )
    ex2_clz04_enc3_1_1 <= ((~ex2_clz02_or_2_2) & ex2_clz02_or_1_1)
    ex2_clz04_enc3_2_2 <= ((~ex2_clz02_or_4_4) & ex2_clz02_or_3_3)
    ex2_clz04_enc3_3_3 <= ((~ex2_clz02_or_6_6) & ex2_clz02_or_5_5)
    ex2_clz04_enc3_4_4 <= ((~ex2_clz02_or_8_8) & ex2_clz02_or_7_7)
    ex2_clz04_enc3_5_5 <= ((~ex2_clz02_or_10_10) & ex2_clz02_or_9_9)
    ex2_clz04_enc3 <= cat(
      ex2_clz04_enc3_5_5, ex2_clz04_enc3_4_4, ex2_clz04_enc3_3_3, ex2_clz04_enc3_2_2,
      ex2_clz04_enc3_1_1, lit(0, width: 1)
    )
    ex2_clz04_enc4_0_0 <= ex2_clz02_enc4_0_0
    ex2_clz04_enc4_1_1 <= (ex2_clz02_enc4_2_2 | ((~ex2_clz02_or_2_2) & ex2_clz02_enc4_1_1))
    ex2_clz04_enc4_2_2 <= (ex2_clz02_enc4_4_4 | ((~ex2_clz02_or_4_4) & ex2_clz02_enc4_3_3))
    ex2_clz04_enc4_3_3 <= (ex2_clz02_enc4_6_6 | ((~ex2_clz02_or_6_6) & ex2_clz02_enc4_5_5))
    ex2_clz04_enc4_4_4 <= (ex2_clz02_enc4_8_8 | ((~ex2_clz02_or_8_8) & ex2_clz02_enc4_7_7))
    ex2_clz04_enc4_5_5 <= (ex2_clz02_enc4_10_10 | ((~ex2_clz02_or_10_10) & ex2_clz02_enc4_9_9))
    ex2_clz04_enc4 <= cat(
      ex2_clz04_enc4_5_5, ex2_clz04_enc4_4_4, ex2_clz04_enc4_3_3, ex2_clz04_enc4_2_2,
      ex2_clz04_enc4_1_1, ex2_clz04_enc4_0_0
    )
    ex2_clz08_or_0_0 <= (ex2_clz04_or_1_1 | ex2_clz04_or_0_0)
    ex2_clz08_or_1_1 <= (ex2_clz04_or_3_3 | ex2_clz04_or_2_2)
    ex2_clz08_or_2_2 <= (ex2_clz04_or_5_5 | ex2_clz04_or_4_4)
    ex2_clz08_or <= cat(ex2_clz08_or_2_2, ex2_clz08_or_1_1, ex2_clz08_or_0_0)
    ex2_clz08_enc2_0_0 <= ((~ex2_clz04_or_1_1) & ex2_clz04_or_0_0)
    ex2_clz08_enc2_1_1 <= ((~ex2_clz04_or_3_3) & ex2_clz04_or_2_2)
    ex2_clz08_enc2_2_2 <= ((~ex2_clz04_or_5_5) & ex2_clz04_or_4_4)
    ex2_clz08_enc2 <= cat(ex2_clz08_enc2_2_2, ex2_clz08_enc2_1_1, ex2_clz08_enc2_0_0)
    ex2_clz08_enc3_0_0 <= (ex2_clz04_enc3_1_1 | ((~ex2_clz04_or_1_1) & lit(0, width: 1)))
    ex2_clz08_enc3_1_1 <= (ex2_clz04_enc3_3_3 | ((~ex2_clz04_or_3_3) & ex2_clz04_enc3_2_2))
    ex2_clz08_enc3_2_2 <= (ex2_clz04_enc3_5_5 | ((~ex2_clz04_or_5_5) & ex2_clz04_enc3_4_4))
    ex2_clz08_enc3 <= cat(ex2_clz08_enc3_2_2, ex2_clz08_enc3_1_1, ex2_clz08_enc3_0_0)
    ex2_clz08_enc4_0_0 <= (ex2_clz04_enc4_1_1 | ((~ex2_clz04_or_1_1) & ex2_clz04_enc4_0_0))
    ex2_clz08_enc4_1_1 <= (ex2_clz04_enc4_3_3 | ((~ex2_clz04_or_3_3) & ex2_clz04_enc4_2_2))
    ex2_clz08_enc4_2_2 <= (ex2_clz04_enc4_5_5 | ((~ex2_clz04_or_5_5) & ex2_clz04_enc4_4_4))
    ex2_clz08_enc4 <= cat(ex2_clz08_enc4_2_2, ex2_clz08_enc4_1_1, ex2_clz08_enc4_0_0)
    ex2_clz16_or_0_0 <= ex2_clz08_or_0_0
    ex2_clz16_or_1_1 <= (ex2_clz08_or_2_2 | ex2_clz08_or_1_1)
    ex2_clz16_or <= cat(ex2_clz16_or_1_1, ex2_clz16_or_0_0)
    ex2_clz16_enc1_1_1 <= ((~ex2_clz08_or_2_2) & ex2_clz08_or_1_1)
    ex2_clz16_enc1 <= cat(ex2_clz16_enc1_1_1, lit(0, width: 1))
    ex2_clz16_enc2_0_0 <= ex2_clz08_enc2_0_0
    ex2_clz16_enc2_1_1 <= (ex2_clz08_enc2_2_2 | ((~ex2_clz08_or_2_2) & ex2_clz08_enc2_1_1))
    ex2_clz16_enc2 <= cat(ex2_clz16_enc2_1_1, ex2_clz16_enc2_0_0)
    ex2_clz16_enc3_0_0 <= ex2_clz08_enc3_0_0
    ex2_clz16_enc3_1_1 <= (ex2_clz08_enc3_2_2 | ((~ex2_clz08_or_2_2) & ex2_clz08_enc3_1_1))
    ex2_clz16_enc3 <= cat(ex2_clz16_enc3_1_1, ex2_clz16_enc3_0_0)
    ex2_clz16_enc4_0_0 <= ex2_clz08_enc4_0_0
    ex2_clz16_enc4_1_1 <= (ex2_clz08_enc4_2_2 | ((~ex2_clz08_or_2_2) & ex2_clz08_enc4_1_1))
    ex2_clz16_enc4 <= cat(ex2_clz16_enc4_1_1, ex2_clz16_enc4_0_0)
    ex2_sto_clz_0_0 <= (ex2_clz16_enc4_1_1 | ((~ex2_clz16_or_1_1) & ex2_clz16_enc4_0_0))
    ex2_sto_clz_1_1 <= (ex2_clz16_enc3_1_1 | ((~ex2_clz16_or_1_1) & ex2_clz16_enc3_0_0))
    ex2_sto_clz_2_2 <= (ex2_clz16_enc2_1_1 | ((~ex2_clz16_or_1_1) & ex2_clz16_enc2_0_0))
    ex2_sto_clz_3_3 <= (ex2_clz16_enc1_1_1 | ((~ex2_clz16_or_1_1) & lit(0, width: 1)))
    ex2_sto_clz_4_4 <= ((~ex2_clz16_or_1_1) & ex2_clz16_or_0_0)
    ex2_sto_clz <= cat(ex2_sto_clz_4_4, ex2_sto_clz_3_3, ex2_sto_clz_2_2, ex2_sto_clz_1_1, ex2_sto_clz_0_0)
    ex2_expo_nonden_0_0 <= ((ex2_s_expo[0] & ex2_s_frac[52]) & ex2_std_nonden)
    ex2_expo_nonden_10_1 <= (ex2_s_expo[10..1] & ex2_std_nonbig.replicate(10))
    ex2_expo_nonden <= cat(ex2_expo_nonden_10_1, ex2_expo_nonden_0_0)
    ex2_expo_fixden_4_0 <= ((~ex2_sto_clz) & ex2_any_edge.replicate(5))
    ex2_expo_fixden <= cat(
      lit(0, width: 1), ex2_any_edge, ex2_any_edge, lit(0, width: 1), ex2_any_edge, ex2_any_edge,
      ex2_expo_fixden_4_0
    )
    ex2_std_frac_nrm_31_0 <= ((cat(ex2_s_frac[30..0], lit(0, width: 1)) & ex2_std_fixden_small.replicate(32)) | (ex2_s_frac[31..0] & ex2_std_nonden_wd.replicate(32)))
    ex2_std_frac_nrm_51_32 <= ((ex2_s_frac[50..31] & ex2_std_fixden_small.replicate(20)) | (ex2_s_frac[51..32] & ex2_std_nonden.replicate(20)))
    ex2_std_frac_nrm <= cat(ex2_std_frac_nrm_51_32, ex2_std_frac_nrm_31_0)
    ex2_sto_data_28_0 <= ((cat(ex2_s_frac[27..0], lit(0, width: 1)) & ex2_std_fixden_small.replicate(29)) | (ex2_s_frac[28..0] & ex2_std_nonden_wd.replicate(29)))
    _ex2_sto_data_31_29_12 = ((ex2_s_frac[30..28] & ex2_std_fixden_small.replicate(3)) | (ex2_s_frac[31..29] & ex2_std_nonden_wd.replicate(3)))
    ex2_sto_data_31_29 <= (_ex2_sto_data_31_29_12 | ex2_std_frac_den[2..0])
    ex2_sto_data_51_32 <= ((ex2_sts_frac[19..0] | ex2_std_frac_nrm_51_32) | ex2_std_frac_den[22..3])
    ex2_sto_data_54_52 <= (ex2_sts_frac[22..20] | ex2_std_expo[2..0])
    ex2_sto_data_62_55 <= (ex2_sts_expo | ex2_std_expo[10..3])
    ex2_sto_data_63_63 <= (ex2_s_sign & (~ex2_sto_wd))
    ex2_sto_data <= cat(
      ex2_sto_data_63_63, ex2_sto_data_62_55, ex2_sto_data_54_52, ex2_sto_data_51_32,
      ex2_sto_data_31_29, ex2_sto_data_28_0
    )
    _ex2_s_party_0_0_13 = (((((ex2_s_frac[7] ^ ex2_s_frac[6]) ^ ex2_s_frac[5]) ^ ex2_s_frac[4]) ^ ex2_s_frac[3]) ^ ex2_s_frac[2])
    ex2_s_party_0_0 <= ((_ex2_s_party_0_0_13 ^ ex2_s_frac[1]) ^ ex2_s_frac[0])
    _ex2_s_party_1_1_14 = (((((ex2_s_frac[15] ^ ex2_s_frac[14]) ^ ex2_s_frac[13]) ^ ex2_s_frac[12]) ^ ex2_s_frac[11]) ^ ex2_s_frac[10])
    ex2_s_party_1_1 <= ((_ex2_s_party_1_1_14 ^ ex2_s_frac[9]) ^ ex2_s_frac[8])
    _ex2_s_party_2_2_15 = (((((ex2_s_frac[23] ^ ex2_s_frac[22]) ^ ex2_s_frac[21]) ^ ex2_s_frac[20]) ^ ex2_s_frac[19]) ^ ex2_s_frac[18])
    ex2_s_party_2_2 <= ((_ex2_s_party_2_2_15 ^ ex2_s_frac[17]) ^ ex2_s_frac[16])
    _ex2_s_party_3_3_16 = (((((ex2_s_frac[31] ^ ex2_s_frac[30]) ^ ex2_s_frac[29]) ^ ex2_s_frac[28]) ^ ex2_s_frac[27]) ^ ex2_s_frac[26])
    ex2_s_party_3_3 <= ((_ex2_s_party_3_3_16 ^ ex2_s_frac[25]) ^ ex2_s_frac[24])
    _ex2_s_party_4_4_17 = (((((ex2_s_frac[39] ^ ex2_s_frac[38]) ^ ex2_s_frac[37]) ^ ex2_s_frac[36]) ^ ex2_s_frac[35]) ^ ex2_s_frac[34])
    ex2_s_party_4_4 <= ((_ex2_s_party_4_4_17 ^ ex2_s_frac[33]) ^ ex2_s_frac[32])
    _ex2_s_party_5_5_18 = (((((ex2_s_frac[47] ^ ex2_s_frac[46]) ^ ex2_s_frac[45]) ^ ex2_s_frac[44]) ^ ex2_s_frac[43]) ^ ex2_s_frac[42])
    ex2_s_party_5_5 <= ((_ex2_s_party_5_5_18 ^ ex2_s_frac[41]) ^ ex2_s_frac[40])
    _ex2_s_party_6_6_19 = (((((ex2_s_expo[3] ^ ex2_s_expo[2]) ^ ex2_s_expo[1]) ^ ex2_s_expo[0]) ^ ex2_s_frac[52]) ^ ex2_s_frac[51])
    ex2_s_party_6_6 <= (((_ex2_s_party_6_6_19 ^ ex2_s_frac[50]) ^ ex2_s_frac[49]) ^ ex2_s_frac[48])
    _ex2_s_party_7_7_20 = ((((ex2_s_sign ^ f_fpr_ex2_s_expo_extra[1]) ^ f_fpr_ex2_s_expo_extra[0]) ^ ex2_s_expo[10]) ^ ex2_s_expo[9])
    ex2_s_party_7_7 <= (((((_ex2_s_party_7_7_20 ^ ex2_s_expo[8]) ^ ex2_s_expo[7]) ^ ex2_s_expo[6]) ^ ex2_s_expo[5]) ^ ex2_s_expo[4])
    ex2_s_party <= cat(
      ex2_s_party_7_7, ex2_s_party_6_6, ex2_s_party_5_5, ex2_s_party_4_4, ex2_s_party_3_3,
      ex2_s_party_2_2, ex2_s_party_1_1, ex2_s_party_0_0
    )
    ex3_sto_data_rot0_b_0_0 <= (~(ex3_sto_data[32] & ex3_sto_sp_0_0))
    ex3_sto_data_rot0_b_1_1 <= (~(ex3_sto_data[33] & ex3_sto_sp_0_0))
    ex3_sto_data_rot0_b_2_2 <= (~(ex3_sto_data[34] & ex3_sto_sp_0_0))
    ex3_sto_data_rot0_b_3_3 <= (~(ex3_sto_data[35] & ex3_sto_sp_0_0))
    ex3_sto_data_rot0_b_4_4 <= (~(ex3_sto_data[36] & ex3_sto_sp_0_0))
    ex3_sto_data_rot0_b_5_5 <= (~(ex3_sto_data[37] & ex3_sto_sp_0_0))
    ex3_sto_data_rot0_b_6_6 <= (~(ex3_sto_data[38] & ex3_sto_sp_0_0))
    ex3_sto_data_rot0_b_7_7 <= (~(ex3_sto_data[39] & ex3_sto_sp_0_0))
    ex3_sto_data_rot0_b_8_8 <= (~(ex3_sto_data[40] & ex3_sto_sp_1_1))
    ex3_sto_data_rot0_b_9_9 <= (~(ex3_sto_data[41] & ex3_sto_sp_1_1))
    ex3_sto_data_rot0_b_10_10 <= (~(ex3_sto_data[42] & ex3_sto_sp_1_1))
    ex3_sto_data_rot0_b_11_11 <= (~(ex3_sto_data[43] & ex3_sto_sp_1_1))
    ex3_sto_data_rot0_b_12_12 <= (~(ex3_sto_data[44] & ex3_sto_sp_1_1))
    ex3_sto_data_rot0_b_13_13 <= (~(ex3_sto_data[45] & ex3_sto_sp_1_1))
    ex3_sto_data_rot0_b_14_14 <= (~(ex3_sto_data[46] & ex3_sto_sp_1_1))
    ex3_sto_data_rot0_b_15_15 <= (~(ex3_sto_data[47] & ex3_sto_sp_1_1))
    ex3_sto_data_rot0_b_16_16 <= (~(ex3_sto_data[48] & ex3_sto_sp_2_2))
    ex3_sto_data_rot0_b_17_17 <= (~(ex3_sto_data[49] & ex3_sto_sp_2_2))
    ex3_sto_data_rot0_b_18_18 <= (~(ex3_sto_data[50] & ex3_sto_sp_2_2))
    ex3_sto_data_rot0_b_19_19 <= (~(ex3_sto_data[51] & ex3_sto_sp_2_2))
    ex3_sto_data_rot0_b_20_20 <= (~(ex3_sto_data[52] & ex3_sto_sp_2_2))
    ex3_sto_data_rot0_b_21_21 <= (~(ex3_sto_data[53] & ex3_sto_sp_2_2))
    ex3_sto_data_rot0_b_22_22 <= (~(ex3_sto_data[54] & ex3_sto_sp_2_2))
    ex3_sto_data_rot0_b_23_23 <= (~(ex3_sto_data[55] & ex3_sto_sp_2_2))
    ex3_sto_data_rot0_b_24_24 <= (~(ex3_sto_data[56] & ex3_sto_sp_3_3))
    ex3_sto_data_rot0_b_25_25 <= (~(ex3_sto_data[57] & ex3_sto_sp_3_3))
    ex3_sto_data_rot0_b_26_26 <= (~(ex3_sto_data[58] & ex3_sto_sp_3_3))
    ex3_sto_data_rot0_b_27_27 <= (~(ex3_sto_data[59] & ex3_sto_sp_3_3))
    ex3_sto_data_rot0_b_28_28 <= (~(ex3_sto_data[60] & ex3_sto_sp_3_3))
    ex3_sto_data_rot0_b_29_29 <= (~(ex3_sto_data[61] & ex3_sto_sp_3_3))
    ex3_sto_data_rot0_b_30_30 <= (~(ex3_sto_data[62] & ex3_sto_sp_3_3))
    ex3_sto_data_rot0_b_31_31 <= (~(ex3_sto_data[63] & ex3_sto_sp_3_3))
    ex3_sto_data_rot0_b_32_32 <= (~(ex3_sto_data[32] & (~ex3_sto_wd_0_0)))
    ex3_sto_data_rot0_b_33_33 <= (~(ex3_sto_data[33] & (~ex3_sto_wd_0_0)))
    ex3_sto_data_rot0_b_34_34 <= (~(ex3_sto_data[34] & (~ex3_sto_wd_0_0)))
    ex3_sto_data_rot0_b_35_35 <= (~(ex3_sto_data[35] & (~ex3_sto_wd_0_0)))
    ex3_sto_data_rot0_b_36_36 <= (~(ex3_sto_data[36] & (~ex3_sto_wd_0_0)))
    ex3_sto_data_rot0_b_37_37 <= (~(ex3_sto_data[37] & (~ex3_sto_wd_0_0)))
    ex3_sto_data_rot0_b_38_38 <= (~(ex3_sto_data[38] & (~ex3_sto_wd_0_0)))
    ex3_sto_data_rot0_b_39_39 <= (~(ex3_sto_data[39] & (~ex3_sto_wd_0_0)))
    ex3_sto_data_rot0_b_40_40 <= (~(ex3_sto_data[40] & (~ex3_sto_wd_1_1)))
    ex3_sto_data_rot0_b_41_41 <= (~(ex3_sto_data[41] & (~ex3_sto_wd_1_1)))
    ex3_sto_data_rot0_b_42_42 <= (~(ex3_sto_data[42] & (~ex3_sto_wd_1_1)))
    ex3_sto_data_rot0_b_43_43 <= (~(ex3_sto_data[43] & (~ex3_sto_wd_1_1)))
    ex3_sto_data_rot0_b_44_44 <= (~(ex3_sto_data[44] & (~ex3_sto_wd_1_1)))
    ex3_sto_data_rot0_b_45_45 <= (~(ex3_sto_data[45] & (~ex3_sto_wd_1_1)))
    ex3_sto_data_rot0_b_46_46 <= (~(ex3_sto_data[46] & (~ex3_sto_wd_1_1)))
    ex3_sto_data_rot0_b_47_47 <= (~(ex3_sto_data[47] & (~ex3_sto_wd_1_1)))
    ex3_sto_data_rot0_b_48_48 <= (~(ex3_sto_data[48] & (~ex3_sto_wd_2_2)))
    ex3_sto_data_rot0_b_49_49 <= (~(ex3_sto_data[49] & (~ex3_sto_wd_2_2)))
    ex3_sto_data_rot0_b_50_50 <= (~(ex3_sto_data[50] & (~ex3_sto_wd_2_2)))
    ex3_sto_data_rot0_b_51_51 <= (~(ex3_sto_data[51] & (~ex3_sto_wd_2_2)))
    ex3_sto_data_rot0_b_52_52 <= (~(ex3_sto_data[52] & (~ex3_sto_wd_2_2)))
    ex3_sto_data_rot0_b_53_53 <= (~(ex3_sto_data[53] & (~ex3_sto_wd_2_2)))
    ex3_sto_data_rot0_b_54_54 <= (~(ex3_sto_data[54] & (~ex3_sto_wd_2_2)))
    ex3_sto_data_rot0_b_55_55 <= (~(ex3_sto_data[55] & (~ex3_sto_wd_2_2)))
    ex3_sto_data_rot0_b_56_56 <= (~(ex3_sto_data[56] & (~ex3_sto_wd_3_3)))
    ex3_sto_data_rot0_b_57_57 <= (~(ex3_sto_data[57] & (~ex3_sto_wd_3_3)))
    ex3_sto_data_rot0_b_58_58 <= (~(ex3_sto_data[58] & (~ex3_sto_wd_3_3)))
    ex3_sto_data_rot0_b_59_59 <= (~(ex3_sto_data[59] & (~ex3_sto_wd_3_3)))
    ex3_sto_data_rot0_b_60_60 <= (~(ex3_sto_data[60] & (~ex3_sto_wd_3_3)))
    ex3_sto_data_rot0_b_61_61 <= (~(ex3_sto_data[61] & (~ex3_sto_wd_3_3)))
    ex3_sto_data_rot0_b_62_62 <= (~(ex3_sto_data[62] & (~ex3_sto_wd_3_3)))
    ex3_sto_data_rot0_b_63_63 <= (~(ex3_sto_data[63] & (~ex3_sto_wd_3_3)))
    ex3_sto_data_rot0_b <= cat(
      ex3_sto_data_rot0_b_63_63, ex3_sto_data_rot0_b_62_62, ex3_sto_data_rot0_b_61_61,
      ex3_sto_data_rot0_b_60_60, ex3_sto_data_rot0_b_59_59, ex3_sto_data_rot0_b_58_58,
      ex3_sto_data_rot0_b_57_57, ex3_sto_data_rot0_b_56_56, ex3_sto_data_rot0_b_55_55,
      ex3_sto_data_rot0_b_54_54, ex3_sto_data_rot0_b_53_53, ex3_sto_data_rot0_b_52_52,
      ex3_sto_data_rot0_b_51_51, ex3_sto_data_rot0_b_50_50, ex3_sto_data_rot0_b_49_49,
      ex3_sto_data_rot0_b_48_48, ex3_sto_data_rot0_b_47_47, ex3_sto_data_rot0_b_46_46,
      ex3_sto_data_rot0_b_45_45, ex3_sto_data_rot0_b_44_44, ex3_sto_data_rot0_b_43_43,
      ex3_sto_data_rot0_b_42_42, ex3_sto_data_rot0_b_41_41, ex3_sto_data_rot0_b_40_40,
      ex3_sto_data_rot0_b_39_39, ex3_sto_data_rot0_b_38_38, ex3_sto_data_rot0_b_37_37,
      ex3_sto_data_rot0_b_36_36, ex3_sto_data_rot0_b_35_35, ex3_sto_data_rot0_b_34_34,
      ex3_sto_data_rot0_b_33_33, ex3_sto_data_rot0_b_32_32, ex3_sto_data_rot0_b_31_31,
      ex3_sto_data_rot0_b_30_30, ex3_sto_data_rot0_b_29_29, ex3_sto_data_rot0_b_28_28,
      ex3_sto_data_rot0_b_27_27, ex3_sto_data_rot0_b_26_26, ex3_sto_data_rot0_b_25_25,
      ex3_sto_data_rot0_b_24_24, ex3_sto_data_rot0_b_23_23, ex3_sto_data_rot0_b_22_22,
      ex3_sto_data_rot0_b_21_21, ex3_sto_data_rot0_b_20_20, ex3_sto_data_rot0_b_19_19,
      ex3_sto_data_rot0_b_18_18, ex3_sto_data_rot0_b_17_17, ex3_sto_data_rot0_b_16_16,
      ex3_sto_data_rot0_b_15_15, ex3_sto_data_rot0_b_14_14, ex3_sto_data_rot0_b_13_13,
      ex3_sto_data_rot0_b_12_12, ex3_sto_data_rot0_b_11_11, ex3_sto_data_rot0_b_10_10,
      ex3_sto_data_rot0_b_9_9, ex3_sto_data_rot0_b_8_8, ex3_sto_data_rot0_b_7_7,
      ex3_sto_data_rot0_b_6_6, ex3_sto_data_rot0_b_5_5, ex3_sto_data_rot0_b_4_4,
      ex3_sto_data_rot0_b_3_3, ex3_sto_data_rot0_b_2_2, ex3_sto_data_rot0_b_1_1,
      ex3_sto_data_rot0_b_0_0
    )
    ex3_sto_data_rot1_b_0_0 <= (~(ex3_sto_data[0] & (~ex3_sto_sp_0_0)))
    ex3_sto_data_rot1_b_1_1 <= (~(ex3_sto_data[1] & (~ex3_sto_sp_0_0)))
    ex3_sto_data_rot1_b_2_2 <= (~(ex3_sto_data[2] & (~ex3_sto_sp_0_0)))
    ex3_sto_data_rot1_b_3_3 <= (~(ex3_sto_data[3] & (~ex3_sto_sp_0_0)))
    ex3_sto_data_rot1_b_4_4 <= (~(ex3_sto_data[4] & (~ex3_sto_sp_0_0)))
    ex3_sto_data_rot1_b_5_5 <= (~(ex3_sto_data[5] & (~ex3_sto_sp_0_0)))
    ex3_sto_data_rot1_b_6_6 <= (~(ex3_sto_data[6] & (~ex3_sto_sp_0_0)))
    ex3_sto_data_rot1_b_7_7 <= (~(ex3_sto_data[7] & (~ex3_sto_sp_0_0)))
    ex3_sto_data_rot1_b_8_8 <= (~(ex3_sto_data[8] & (~ex3_sto_sp_1_1)))
    ex3_sto_data_rot1_b_9_9 <= (~(ex3_sto_data[9] & (~ex3_sto_sp_1_1)))
    ex3_sto_data_rot1_b_10_10 <= (~(ex3_sto_data[10] & (~ex3_sto_sp_1_1)))
    ex3_sto_data_rot1_b_11_11 <= (~(ex3_sto_data[11] & (~ex3_sto_sp_1_1)))
    ex3_sto_data_rot1_b_12_12 <= (~(ex3_sto_data[12] & (~ex3_sto_sp_1_1)))
    ex3_sto_data_rot1_b_13_13 <= (~(ex3_sto_data[13] & (~ex3_sto_sp_1_1)))
    ex3_sto_data_rot1_b_14_14 <= (~(ex3_sto_data[14] & (~ex3_sto_sp_1_1)))
    ex3_sto_data_rot1_b_15_15 <= (~(ex3_sto_data[15] & (~ex3_sto_sp_1_1)))
    ex3_sto_data_rot1_b_16_16 <= (~(ex3_sto_data[16] & (~ex3_sto_sp_2_2)))
    ex3_sto_data_rot1_b_17_17 <= (~(ex3_sto_data[17] & (~ex3_sto_sp_2_2)))
    ex3_sto_data_rot1_b_18_18 <= (~(ex3_sto_data[18] & (~ex3_sto_sp_2_2)))
    ex3_sto_data_rot1_b_19_19 <= (~(ex3_sto_data[19] & (~ex3_sto_sp_2_2)))
    ex3_sto_data_rot1_b_20_20 <= (~(ex3_sto_data[20] & (~ex3_sto_sp_2_2)))
    ex3_sto_data_rot1_b_21_21 <= (~(ex3_sto_data[21] & (~ex3_sto_sp_2_2)))
    ex3_sto_data_rot1_b_22_22 <= (~(ex3_sto_data[22] & (~ex3_sto_sp_2_2)))
    ex3_sto_data_rot1_b_23_23 <= (~(ex3_sto_data[23] & (~ex3_sto_sp_2_2)))
    ex3_sto_data_rot1_b_24_24 <= (~(ex3_sto_data[24] & (~ex3_sto_sp_3_3)))
    ex3_sto_data_rot1_b_25_25 <= (~(ex3_sto_data[25] & (~ex3_sto_sp_3_3)))
    ex3_sto_data_rot1_b_26_26 <= (~(ex3_sto_data[26] & (~ex3_sto_sp_3_3)))
    ex3_sto_data_rot1_b_27_27 <= (~(ex3_sto_data[27] & (~ex3_sto_sp_3_3)))
    ex3_sto_data_rot1_b_28_28 <= (~(ex3_sto_data[28] & (~ex3_sto_sp_3_3)))
    ex3_sto_data_rot1_b_29_29 <= (~(ex3_sto_data[29] & (~ex3_sto_sp_3_3)))
    ex3_sto_data_rot1_b_30_30 <= (~(ex3_sto_data[30] & (~ex3_sto_sp_3_3)))
    ex3_sto_data_rot1_b_31_31 <= (~(ex3_sto_data[31] & (~ex3_sto_sp_3_3)))
    ex3_sto_data_rot1_b_32_32 <= (~(ex3_sto_data[0] & ex3_sto_wd_0_0))
    ex3_sto_data_rot1_b_33_33 <= (~(ex3_sto_data[1] & ex3_sto_wd_0_0))
    ex3_sto_data_rot1_b_34_34 <= (~(ex3_sto_data[2] & ex3_sto_wd_0_0))
    ex3_sto_data_rot1_b_35_35 <= (~(ex3_sto_data[3] & ex3_sto_wd_0_0))
    ex3_sto_data_rot1_b_36_36 <= (~(ex3_sto_data[4] & ex3_sto_wd_0_0))
    ex3_sto_data_rot1_b_37_37 <= (~(ex3_sto_data[5] & ex3_sto_wd_0_0))
    ex3_sto_data_rot1_b_38_38 <= (~(ex3_sto_data[6] & ex3_sto_wd_0_0))
    ex3_sto_data_rot1_b_39_39 <= (~(ex3_sto_data[7] & ex3_sto_wd_0_0))
    ex3_sto_data_rot1_b_40_40 <= (~(ex3_sto_data[8] & ex3_sto_wd_1_1))
    ex3_sto_data_rot1_b_41_41 <= (~(ex3_sto_data[9] & ex3_sto_wd_1_1))
    ex3_sto_data_rot1_b_42_42 <= (~(ex3_sto_data[10] & ex3_sto_wd_1_1))
    ex3_sto_data_rot1_b_43_43 <= (~(ex3_sto_data[11] & ex3_sto_wd_1_1))
    ex3_sto_data_rot1_b_44_44 <= (~(ex3_sto_data[12] & ex3_sto_wd_1_1))
    ex3_sto_data_rot1_b_45_45 <= (~(ex3_sto_data[13] & ex3_sto_wd_1_1))
    ex3_sto_data_rot1_b_46_46 <= (~(ex3_sto_data[14] & ex3_sto_wd_1_1))
    ex3_sto_data_rot1_b_47_47 <= (~(ex3_sto_data[15] & ex3_sto_wd_1_1))
    ex3_sto_data_rot1_b_48_48 <= (~(ex3_sto_data[16] & ex3_sto_wd_2_2))
    ex3_sto_data_rot1_b_49_49 <= (~(ex3_sto_data[17] & ex3_sto_wd_2_2))
    ex3_sto_data_rot1_b_50_50 <= (~(ex3_sto_data[18] & ex3_sto_wd_2_2))
    ex3_sto_data_rot1_b_51_51 <= (~(ex3_sto_data[19] & ex3_sto_wd_2_2))
    ex3_sto_data_rot1_b_52_52 <= (~(ex3_sto_data[20] & ex3_sto_wd_2_2))
    ex3_sto_data_rot1_b_53_53 <= (~(ex3_sto_data[21] & ex3_sto_wd_2_2))
    ex3_sto_data_rot1_b_54_54 <= (~(ex3_sto_data[22] & ex3_sto_wd_2_2))
    ex3_sto_data_rot1_b_55_55 <= (~(ex3_sto_data[23] & ex3_sto_wd_2_2))
    ex3_sto_data_rot1_b_56_56 <= (~(ex3_sto_data[24] & ex3_sto_wd_3_3))
    ex3_sto_data_rot1_b_57_57 <= (~(ex3_sto_data[25] & ex3_sto_wd_3_3))
    ex3_sto_data_rot1_b_58_58 <= (~(ex3_sto_data[26] & ex3_sto_wd_3_3))
    ex3_sto_data_rot1_b_59_59 <= (~(ex3_sto_data[27] & ex3_sto_wd_3_3))
    ex3_sto_data_rot1_b_60_60 <= (~(ex3_sto_data[28] & ex3_sto_wd_3_3))
    ex3_sto_data_rot1_b_61_61 <= (~(ex3_sto_data[29] & ex3_sto_wd_3_3))
    ex3_sto_data_rot1_b_62_62 <= (~(ex3_sto_data[30] & ex3_sto_wd_3_3))
    ex3_sto_data_rot1_b_63_63 <= (~(ex3_sto_data[31] & ex3_sto_wd_3_3))
    ex3_sto_data_rot1_b <= cat(
      ex3_sto_data_rot1_b_63_63, ex3_sto_data_rot1_b_62_62, ex3_sto_data_rot1_b_61_61,
      ex3_sto_data_rot1_b_60_60, ex3_sto_data_rot1_b_59_59, ex3_sto_data_rot1_b_58_58,
      ex3_sto_data_rot1_b_57_57, ex3_sto_data_rot1_b_56_56, ex3_sto_data_rot1_b_55_55,
      ex3_sto_data_rot1_b_54_54, ex3_sto_data_rot1_b_53_53, ex3_sto_data_rot1_b_52_52,
      ex3_sto_data_rot1_b_51_51, ex3_sto_data_rot1_b_50_50, ex3_sto_data_rot1_b_49_49,
      ex3_sto_data_rot1_b_48_48, ex3_sto_data_rot1_b_47_47, ex3_sto_data_rot1_b_46_46,
      ex3_sto_data_rot1_b_45_45, ex3_sto_data_rot1_b_44_44, ex3_sto_data_rot1_b_43_43,
      ex3_sto_data_rot1_b_42_42, ex3_sto_data_rot1_b_41_41, ex3_sto_data_rot1_b_40_40,
      ex3_sto_data_rot1_b_39_39, ex3_sto_data_rot1_b_38_38, ex3_sto_data_rot1_b_37_37,
      ex3_sto_data_rot1_b_36_36, ex3_sto_data_rot1_b_35_35, ex3_sto_data_rot1_b_34_34,
      ex3_sto_data_rot1_b_33_33, ex3_sto_data_rot1_b_32_32, ex3_sto_data_rot1_b_31_31,
      ex3_sto_data_rot1_b_30_30, ex3_sto_data_rot1_b_29_29, ex3_sto_data_rot1_b_28_28,
      ex3_sto_data_rot1_b_27_27, ex3_sto_data_rot1_b_26_26, ex3_sto_data_rot1_b_25_25,
      ex3_sto_data_rot1_b_24_24, ex3_sto_data_rot1_b_23_23, ex3_sto_data_rot1_b_22_22,
      ex3_sto_data_rot1_b_21_21, ex3_sto_data_rot1_b_20_20, ex3_sto_data_rot1_b_19_19,
      ex3_sto_data_rot1_b_18_18, ex3_sto_data_rot1_b_17_17, ex3_sto_data_rot1_b_16_16,
      ex3_sto_data_rot1_b_15_15, ex3_sto_data_rot1_b_14_14, ex3_sto_data_rot1_b_13_13,
      ex3_sto_data_rot1_b_12_12, ex3_sto_data_rot1_b_11_11, ex3_sto_data_rot1_b_10_10,
      ex3_sto_data_rot1_b_9_9, ex3_sto_data_rot1_b_8_8, ex3_sto_data_rot1_b_7_7,
      ex3_sto_data_rot1_b_6_6, ex3_sto_data_rot1_b_5_5, ex3_sto_data_rot1_b_4_4,
      ex3_sto_data_rot1_b_3_3, ex3_sto_data_rot1_b_2_2, ex3_sto_data_rot1_b_1_1,
      ex3_sto_data_rot1_b_0_0
    )
    spare_unused_0_0 <= act_lat_dout[1]
    spare_unused_1_1 <= act_lat_dout[2]
    spare_unused <= cat(spare_unused_1_1, spare_unused_0_0)
    ex3_sto_wd_0_0 <= ex3_sto_lat_dout[1]
    ex3_sto_wd_1_1 <= ex3_sto_lat_dout[2]
    ex3_sto_wd_2_2 <= ex3_sto_lat_dout[3]
    ex3_sto_wd_3_3 <= ex3_sto_lat_dout[4]
    ex3_sto_wd <= cat(ex3_sto_wd_3_3, ex3_sto_wd_2_2, ex3_sto_wd_1_1, ex3_sto_wd_0_0)
    ex3_sto_sp_0_0 <= ex3_sto_lat_dout[5]
    ex3_sto_sp_1_1 <= ex3_sto_lat_dout[6]
    ex3_sto_sp_2_2 <= ex3_sto_lat_dout[7]
    ex3_sto_sp_3_3 <= ex3_sto_lat_dout[8]
    ex3_sto_sp <= cat(ex3_sto_sp_3_3, ex3_sto_sp_2_2, ex3_sto_sp_1_1, ex3_sto_sp_0_0)
  end
end
