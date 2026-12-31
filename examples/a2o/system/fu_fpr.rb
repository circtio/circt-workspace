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
# //*****************************************************************************
# //*
# //*  TITLE: F_DP_FPR
# //*
# //*  NAME:  fu_fpr.vhdl
# //*
# //*  DESC:   This is the Floating Point Register file
# //*
# //*****************************************************************************

# dev/verilog/work/fu_fpr.v:43 (fixed configuration)
class FuFpr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_fpr"
  end

  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkra, width: 2
  input :delay_lclkrb, width: 2
  input :mpw1_ba, width: 2
  input :mpw1_bb, width: 2
  input :mpw2_b, width: 2
  input :abst_sl_thold_1
  input :time_sl_thold_1
  input :ary_nsl_thold_1
  input :gptr_sl_thold_0
  input :fce_1
  input :thold_1
  input :sg_1
  input :scan_dis_dc_b
  input :scan_diag_dc
  input :lbist_en_dc
  input :f_fpr_si
  output :f_fpr_so
  input :f_fpr_ab_si
  output :f_fpr_ab_so
  input :time_scan_in
  output :time_scan_out
  input :gptr_scan_in
  output :gptr_scan_out
  input :vdd
  input :gnd
  input :pc_fu_abist_di_0, width: 4
  input :pc_fu_abist_di_1, width: 4
  input :pc_fu_abist_ena_dc
  input :pc_fu_abist_grf_renb_0
  input :pc_fu_abist_grf_renb_1
  input :pc_fu_abist_grf_wenb_0
  input :pc_fu_abist_grf_wenb_1
  input :pc_fu_abist_raddr_0, width: 10
  input :pc_fu_abist_raddr_1, width: 10
  input :pc_fu_abist_raw_dc_b
  input :pc_fu_abist_waddr_0, width: 10
  input :pc_fu_abist_waddr_1, width: 10
  input :pc_fu_abist_wl144_comp_ena
  input :pc_fu_inj_regfile_parity
  input :f_dcd_msr_fp_act
  input :iu_fu_rf0_fra_v
  input :iu_fu_rf0_frb_v
  input :iu_fu_rf0_frc_v
  input :iu_fu_rf0_str_v
  input :iu_fu_rf0_tid
  input :f_dcd_rf0_fra, width: 6
  input :f_dcd_rf0_frb, width: 6
  input :f_dcd_rf0_frc, width: 6
  input :f_dcd_rf0_tid, width: 2
  input :iu_fu_rf0_ldst_tag, width: 10
  input :f_dcd_ex6_frt_tid, width: 2
  input :f_dcd_ex7_frt_addr, width: 6
  input :f_dcd_ex7_frt_tid, width: 2
  input :f_dcd_ex7_frt_wen
  input :f_rnd_ex7_res_expo, width: 13
  input :f_rnd_ex7_res_frac, width: 53
  input :f_rnd_ex7_res_sign
  input :xu_fu_ex5_load_val
  input :xu_fu_ex5_load_tag, width: 9
  input :xu_fu_ex5_load_data, width: 64
  input :lq_gpr_rel_we
  input :lq_gpr_rel_le
  input :lq_gpr_rel_wa, width: 9
  input :lq_gpr_rel_wd, width: 64
  output :f_fpr_ex6_load_addr, width: 8
  output :f_fpr_ex6_load_v
  output :f_fpr_ex6_reload_addr, width: 8
  output :f_fpr_ex6_reload_v
  output :f_fpr_ex1_s_sign
  output :f_fpr_ex1_s_expo, width: 11
  output :f_fpr_ex1_s_frac, width: 53
  output :f_fpr_ex1_a_sign
  output :f_fpr_ex1_a_expo, width: 13
  output :f_fpr_ex1_a_frac, width: 53
  output :f_fpr_ex1_c_sign
  output :f_fpr_ex1_c_expo, width: 13
  output :f_fpr_ex1_c_frac, width: 53
  output :f_fpr_ex1_b_sign
  output :f_fpr_ex1_b_expo, width: 13
  output :f_fpr_ex1_b_frac, width: 53
  output :f_fpr_ex8_frt_sign
  output :f_fpr_ex8_frt_expo, width: 13
  output :f_fpr_ex8_frt_frac, width: 53
  output :f_fpr_ex9_frt_sign
  output :f_fpr_ex9_frt_expo, width: 13
  output :f_fpr_ex9_frt_frac, width: 53
  output :f_fpr_ex6_load_sign
  output :f_fpr_ex6_load_expo, width: 11
  output :f_fpr_ex6_load_frac, width: 53
  output :f_fpr_ex7_load_sign
  output :f_fpr_ex7_load_expo, width: 11
  output :f_fpr_ex7_load_frac, width: 53
  output :f_fpr_ex8_load_sign
  output :f_fpr_ex8_load_expo, width: 11
  output :f_fpr_ex8_load_frac, width: 53
  output :f_fpr_ex6_reload_sign
  output :f_fpr_ex6_reload_expo, width: 11
  output :f_fpr_ex6_reload_frac, width: 53
  output :f_fpr_ex7_reload_sign
  output :f_fpr_ex7_reload_expo, width: 11
  output :f_fpr_ex7_reload_frac, width: 53
  output :f_fpr_ex8_reload_sign
  output :f_fpr_ex8_reload_expo, width: 11
  output :f_fpr_ex8_reload_frac, width: 53
  output :f_fpr_ex2_s_expo_extra, width: 2
  output :f_fpr_ex2_a_par, width: 8
  output :f_fpr_ex2_b_par, width: 8
  output :f_fpr_ex2_c_par, width: 8
  output :f_fpr_ex2_s_par, width: 8

  wire :tilo
  wire :tihi
  wire :tiup
  wire :tidn
  wire :pc_fu_inj_regfile_parity_int, width: 4
  wire :thold_0
  wire :thold_0_b
  wire :sg_0
  wire :force_t
  wire :ab_thold_0
  wire :ab_thold_0_b
  wire :ab_force
  wire :time_sl_thold_0
  wire :load_tid_enc, width: 2
  wire :load_addr, width: 8
  wire :load_wen
  wire :ex6_load_data_raw, width: 64
  wire :ex6_load_sp_data_raw, width: 32
  wire :ex6_load_data, width: 66
  wire :ex6_load_data_byp, width: 66
  wire :ex7_load_data_byp, width: 66
  wire :ex8_load_data_byp, width: 66
  wire :ex6_reload_data_byp, width: 66
  wire :ex7_reload_data_byp, width: 66
  wire :ex8_reload_data_byp, width: 66
  wire :ex5_load_val
  wire :ex5_load_v
  wire :ex5_load_tag, width: 10
  wire :ex6_load_val
  wire :ex6_load_tag, width: 10
  wire :reload_tid_enc, width: 2
  wire :reload_addr, width: 8
  wire :reload_wen
  wire :ex5_reload_val
  wire :ex5_reload_v
  wire :ex5_reload_tag, width: 10
  wire :ex6_reload_data_raw, width: 64
  wire :ex6_reload_sp_data_raw, width: 32
  wire :ex6_reload_data, width: 66
  wire :ex6_reload_val
  wire :ex6_reload_tag, width: 10
  wire :perr_inject, width: 4
  wire :ex6_ld_perr_inj
  wire :ex7_ld_perr_inj
  wire :ex6_rld_perr_inj
  wire :ex7_rld_perr_inj
  wire :ex6_targ_perr_inj
  wire :ex7_targ_perr_inj
  wire :r0e_en_func
  wire :r1e_en_func
  wire :load_data_f0, width: 74
  wire :load_data_f1, width: 74
  wire :load_data_parity, width: 8
  wire :load_data_parity_inj, width: 8
  wire :load_sp
  wire :load_int
  wire :load_sign_ext
  wire :load_int_1up
  wire :load_dp_exp_zero
  wire :load_sp_exp_zero
  wire :load_sp_exp_ones
  wire :load_sp_data, width: 66
  wire :load_dp_data, width: 66
  wire :reload_data_f0, width: 74
  wire :reload_data_f1, width: 74
  wire :reload_data_parity, width: 8
  wire :reload_data_parity_inj, width: 8
  wire :reload_sp
  wire :reload_int
  wire :reload_sign_ext
  wire :reload_int_1up
  wire :reload_dp_exp_zero
  wire :reload_sp_exp_zero
  wire :reload_sp_exp_ones
  wire :reload_sp_data, width: 66
  wire :reload_dp_data, width: 66
  wire :rf0_fra_addr, width: 8
  wire :rf0_frb_addr, width: 8
  wire :rf0_frc_addr, width: 8
  wire :rf0_frs_addr, width: 8
  wire :frt_addr, width: 8
  wire :frt_wen
  wire :frt_data, width: 64
  wire :frt_data_parity, width: 8
  wire :ex7_frt_data, width: 67
  wire :ex8_frt_data, width: 67
  wire :ex9_frt_data, width: 67
  wire :ldwt_lat_si, width: 132
  wire :ldwt_lat_so, width: 132
  wire :reldwt_lat_si, width: 132
  wire :reldwt_lat_so, width: 132
  wire :tgwt_lat_si, width: 134
  wire :tgwt_lat_so, width: 134
  wire :rf1_fra, width: 78
  wire :rf1_frb, width: 78
  wire :rf1_frc, width: 78
  wire :rf1_frs, width: 78
  wire :abist_raddr_0, width: 10
  wire :abist_raddr_1, width: 10
  wire :abist_waddr_0, width: 10
  wire :abist_waddr_1, width: 10
  wire :ab_reg_si, width: 53
  wire :ab_reg_so, width: 53
  wire :abist_comp_en
  wire :r0e_abist_comp_en
  wire :r1e_abist_comp_en
  wire :lcb_act_dis_dc
  wire :lcb_clkoff_dc_b, width: 2
  wire :lcb_d_mode_dc
  wire :lcb_delay_lclkr_dc, width: 5
  wire :fce_0
  wire :lcb_mpw1_dc_b, width: 7
  wire :lcb_mpw2_dc_b
  wire :lcb_sg_0
  wire :lcb_abst_sl_thold_0
  wire :ary_nsl_thold_0
  wire :clkoff_dc_b
  wire :d_mode_dc
  wire :scan_in_0
  wire :scan_out_0
  wire :scan_in_1
  wire :scan_out_1
  wire :r0e_en_abist
  wire :r0e_addr_abist, width: 8
  wire :r1e_en_abist
  wire :r1e_addr_abist, width: 8
  wire :w0e_act
  wire :w0e_en_func
  wire :w0e_en_abist
  wire :w0e_addr_func, width: 8
  wire :w0e_addr_abist, width: 8
  wire :w0e_data_func_f0, width: 78
  wire :w0e_data_func_f1, width: 78
  wire :rel_data_func_f0, width: 78
  wire :rel_data_func_f1, width: 78
  wire :w0e_data_abist, width: 4
  wire :w0l_act
  wire :w0l_en_func
  wire :w0l_en_abist
  wire :w0l_addr_func, width: 8
  wire :w0l_addr_abist, width: 8
  wire :w0l_data_func_f0, width: 78
  wire :w0l_data_func_f1, width: 78
  wire :w0l_data_abist, width: 4
  wire :fra_data_out, width: 78
  wire :frb_data_out, width: 78
  wire :frc_data_out, width: 78
  wire :frs_data_out, width: 78
  wire :ex1_fra_par, width: 8
  wire :ex1_frb_par, width: 8
  wire :ex1_frc_par, width: 8
  wire :ex1_frs_par, width: 8
  wire :ex1_s_expo_extra, width: 2
  wire :ex7_ldat_si, width: 64
  wire :ex7_ldat_so, width: 64
  wire :ex7_rldat_si, width: 64
  wire :ex7_rldat_so, width: 64
  wire :ex7_lctl_si, width: 12
  wire :ex7_lctl_so, width: 12
  wire :ex7_rlctl_si, width: 10
  wire :ex7_rlctl_so, width: 10
  wire :ex7_ldv_si, width: 2
  wire :ex7_ldv_so, width: 2
  wire :ex6_lctl_si, width: 5
  wire :ex6_lctl_so, width: 5
  wire :ex1_par_si, width: 34
  wire :ex1_par_so, width: 34
  wire :ld_par3239
  wire :ld_par3239_inj
  wire :ld_par4047
  wire :ld_par4855
  wire :ld_par5663
  wire :ld_par6163
  wire :ld_par6163_inj
  wire :ld_par0007
  wire :ld_par0815
  wire :ld_par1623
  wire :ld_par2431
  wire :ld_par32_3436
  wire :ld_par3744
  wire :ld_par4552
  wire :ld_par5360
  wire :load_dp_nint
  wire :load_dp_int
  wire :load_sp_all1
  wire :load_sp_nall1
  wire :rld_par3239
  wire :rld_par3239_inj
  wire :rld_par4047
  wire :rld_par4855
  wire :rld_par5663
  wire :rld_par6163
  wire :rld_par6163_inj
  wire :rld_par0007
  wire :rld_par0815
  wire :rld_par1623
  wire :rld_par2431
  wire :rld_par32_3436
  wire :rld_par3744
  wire :rld_par4552
  wire :rld_par5360
  wire :reload_dp_nint
  wire :reload_dp_int
  wire :reload_sp_all1
  wire :reload_sp_nall1
  wire :zeros, width: 78
  wire :spare_unused, width: 25
  wire :ab_thold_reg_0_din, width: 4
  wire :ab_thold_reg_0_q, width: 4
  wire :ex6_lctl_delay_lclkr
  wire :ex6_lctl_mpw1_b
  wire :ex6_lctl_mpw2_b
  wire :ex6_lctl_din, width: 5
  wire :ex6_lctl_scout, width: 5
  wire :ex6_lctl_dout, width: 5
  wire :ex6_ldv_delay_lclkr
  wire :ex6_ldv_mpw1_b
  wire :ex6_ldv_mpw2_b
  wire :ex6_ldv_din, width: 2
  wire :ex6_ldv_scout, width: 2
  wire :ex6_ldv_dout, width: 2
  wire :ex7_lctl_delay_lclkr
  wire :ex7_lctl_mpw1_b
  wire :ex7_lctl_mpw2_b
  wire :ex7_lctl_din, width: 12
  wire :ex7_lctl_scout, width: 12
  wire :ex7_lctl_dout, width: 12
  wire :ex7_rlctl_delay_lclkr
  wire :ex7_rlctl_mpw1_b
  wire :ex7_rlctl_mpw2_b
  wire :ex7_rlctl_scout, width: 10
  wire :ex7_rlctl_dout, width: 10
  wire :ex7_ldat_delay_lclkr
  wire :ex7_ldat_mpw1_b
  wire :ex7_ldat_mpw2_b
  wire :ex7_ldat_scout, width: 64
  wire :ex7_ldat_dout, width: 64
  wire :ex7_rldat_delay_lclkr
  wire :ex7_rldat_mpw1_b
  wire :ex7_rldat_mpw2_b
  wire :ex7_rldat_scout, width: 64
  wire :ex7_rldat_dout, width: 64
  wire :fpr0_delay_lclkr_dc
  wire :fpr0_mpw1_dc_b
  wire :fpr0_mpw2_dc_b
  wire :fpr0_r_addr_in_1, width: 6
  wire :fpr0_r_addr_in_2, width: 6
  wire :fpr0_w_addr_in_1, width: 6
  wire :fpr0_w_addr_in_2, width: 6
  wire :fpr0_w_addr_in_3, width: 6
  wire :fpr0_w_addr_in_4, width: 6
  wire :fpr1_delay_lclkr_dc
  wire :fpr1_mpw1_dc_b
  wire :fpr1_mpw2_dc_b
  wire :fpr1_r_addr_in_1, width: 6
  wire :fpr1_r_addr_in_2, width: 6
  wire :fpr1_w_addr_in_1, width: 6
  wire :fpr1_w_addr_in_2, width: 6
  wire :fpr1_w_addr_in_3, width: 6
  wire :fpr1_w_addr_in_4, width: 6
  wire :ab_reg_delay_lclkr
  wire :ab_reg_mpw1_b
  wire :ab_reg_mpw2_b
  wire :ab_reg_din, width: 53
  wire :ab_reg_scout, width: 53
  wire :ab_reg_dout, width: 53
  wire :lcbctrl_delay_lclkr_dc, width: 5
  wire :lcbctrl_mpw1_dc_b, width: 5
  wire :ex1_par_delay_lclkr
  wire :ex1_par_mpw1_b
  wire :ex1_par_mpw2_b
  wire :ex1_par_din, width: 34
  wire :ex1_par_scout, width: 34
  wire :ex1_par_dout, width: 34
  wire :ldwt_lat_delay_lclkr
  wire :ldwt_lat_mpw1_b
  wire :ldwt_lat_mpw2_b
  wire :ldwt_lat_din, width: 132
  wire :ldwt_lat_scout, width: 132
  wire :ldwt_lat_dout, width: 132
  wire :reldwt_lat_delay_lclkr
  wire :reldwt_lat_mpw1_b
  wire :reldwt_lat_mpw2_b
  wire :reldwt_lat_din, width: 132
  wire :reldwt_lat_scout, width: 132
  wire :reldwt_lat_dout, width: 132
  wire :tgwt_lat_delay_lclkr
  wire :tgwt_lat_mpw1_b
  wire :tgwt_lat_mpw2_b
  wire :tgwt_lat_din, width: 134
  wire :tgwt_lat_scout, width: 134
  wire :tgwt_lat_dout, width: 134
  wire :load_addr_6_0, width: 7
  wire :load_sp_data_28_0, width: 29
  wire :load_sp_data_51_29, width: 23
  wire :load_sp_data_52_52
  wire :load_sp_data_53_53
  wire :load_sp_data_59_54, width: 6
  wire :load_sp_data_60_60
  wire :load_sp_data_61_61
  wire :load_sp_data_62_62
  wire :load_sp_data_63_63
  wire :load_sp_data_65_65
  wire :load_dp_data_31_0, width: 32
  wire :load_dp_data_51_32, width: 20
  wire :load_dp_data_52_52
  wire :load_dp_data_53_53
  wire :load_dp_data_63_54, width: 10
  wire :load_dp_data_65_65
  wire :reload_sp_data_28_0, width: 29
  wire :reload_sp_data_51_29, width: 23
  wire :reload_sp_data_52_52
  wire :reload_sp_data_53_53
  wire :reload_sp_data_59_54, width: 6
  wire :reload_sp_data_60_60
  wire :reload_sp_data_61_61
  wire :reload_sp_data_62_62
  wire :reload_sp_data_63_63
  wire :reload_sp_data_65_65
  wire :reload_dp_data_31_0, width: 32
  wire :reload_dp_data_51_32, width: 20
  wire :reload_dp_data_52_52
  wire :reload_dp_data_53_53
  wire :reload_dp_data_63_54, width: 10
  wire :reload_dp_data_65_65
  wire :load_data_parity_0_0
  wire :load_data_parity_1_1
  wire :load_data_parity_2_2
  wire :load_data_parity_3_3
  wire :load_data_parity_4_4
  wire :load_data_parity_5_5
  wire :load_data_parity_6_6
  wire :load_data_parity_7_7
  wire :load_data_parity_inj_0_0
  wire :load_data_parity_inj_1_1
  wire :load_data_parity_inj_2_2
  wire :load_data_parity_inj_3_3
  wire :load_data_parity_inj_4_4
  wire :load_data_parity_inj_5_5
  wire :load_data_parity_inj_6_6
  wire :load_data_parity_inj_7_7
  wire :reload_data_parity_0_0
  wire :reload_data_parity_1_1
  wire :reload_data_parity_2_2
  wire :reload_data_parity_3_3
  wire :reload_data_parity_4_4
  wire :reload_data_parity_5_5
  wire :reload_data_parity_6_6
  wire :reload_data_parity_7_7
  wire :reload_data_parity_inj_0_0
  wire :reload_data_parity_inj_1_1
  wire :reload_data_parity_inj_2_2
  wire :reload_data_parity_inj_3_3
  wire :reload_data_parity_inj_4_4
  wire :reload_data_parity_inj_5_5
  wire :reload_data_parity_inj_6_6
  wire :reload_data_parity_inj_7_7
  wire :frt_addr_6_0, width: 7
  wire :spare_unused_0_0
  wire :spare_unused_2_1, width: 2
  wire :spare_unused_4_3, width: 2
  wire :spare_unused_6_5, width: 2
  wire :spare_unused_8_7, width: 2
  wire :spare_unused_11_9, width: 3
  wire :spare_unused_14_12, width: 3
  wire :spare_unused_17_15, width: 3
  wire :spare_unused_20_18, width: 3
  wire :spare_unused_23_21, width: 3
  wire :spare_unused_24_24
  wire :frt_data_parity_0_0
  wire :frt_data_parity_1_1
  wire :frt_data_parity_2_2
  wire :frt_data_parity_3_3
  wire :frt_data_parity_4_4
  wire :frt_data_parity_5_5
  wire :frt_data_parity_6_6
  wire :frt_data_parity_7_7
  wire :rf0_fra_addr_6_0, width: 7
  wire :rf0_frb_addr_6_0, width: 7
  wire :rf0_frc_addr_6_0, width: 7
  wire :rf0_frs_addr_6_0, width: 7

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

  instance :ab_thold_reg_0, TriPlat39
  port :vdd => [:ab_thold_reg_0, :vd]
  port :gnd => [:ab_thold_reg_0, :gd]
  port :clk => [:ab_thold_reg_0, :clk]
  port :rst => [:ab_thold_reg_0, :rst]
  port :flush => [:ab_thold_reg_0, :flush]
  port :ab_thold_reg_0_din => [:ab_thold_reg_0, :din]
  port [:ab_thold_reg_0, :q] => :ab_thold_reg_0_q

  instance :ab_lcbor_0, TriLcbor
  port :clkoff_b => [:ab_lcbor_0, :clkoff_b]
  port :ab_thold_0 => [:ab_lcbor_0, :thold]
  port :sg_0 => [:ab_lcbor_0, :sg]
  port :act_dis => [:ab_lcbor_0, :act_dis]
  port [:ab_lcbor_0, :force_t] => :ab_force
  port [:ab_lcbor_0, :thold_b] => :ab_thold_0_b

  instance :ex6_lctl, TriRlmregP19
  port :vdd => [:ex6_lctl, :vd]
  port :gnd => [:ex6_lctl, :gd]
  port :clk => [:ex6_lctl, :clk]
  port :rst => [:ex6_lctl, :rst]
  port :tihi => [:ex6_lctl, :act]
  port :force_t => [:ex6_lctl, :force_t]
  port :thold_0_b => [:ex6_lctl, :thold_b]
  port :tiup => [:ex6_lctl, :d_mode]
  port :sg_0 => [:ex6_lctl, :sg]
  port :ex6_lctl_delay_lclkr => [:ex6_lctl, :delay_lclkr]
  port :ex6_lctl_mpw1_b => [:ex6_lctl, :mpw1_b]
  port :ex6_lctl_mpw2_b => [:ex6_lctl, :mpw2_b]
  port :ex6_lctl_si => [:ex6_lctl, :scin]
  port :ex6_lctl_din => [:ex6_lctl, :din]
  port [:ex6_lctl, :scout] => :ex6_lctl_scout
  port [:ex6_lctl, :dout] => :ex6_lctl_dout

  instance :ex6_ldv, TriRlmregP13
  port :vdd => [:ex6_ldv, :vd]
  port :gnd => [:ex6_ldv, :gd]
  port :clk => [:ex6_ldv, :clk]
  port :rst => [:ex6_ldv, :rst]
  port :tihi => [:ex6_ldv, :act]
  port :force_t => [:ex6_ldv, :force_t]
  port :thold_0_b => [:ex6_ldv, :thold_b]
  port :tiup => [:ex6_ldv, :d_mode]
  port :sg_0 => [:ex6_ldv, :sg]
  port :ex6_ldv_delay_lclkr => [:ex6_ldv, :delay_lclkr]
  port :ex6_ldv_mpw1_b => [:ex6_ldv, :mpw1_b]
  port :ex6_ldv_mpw2_b => [:ex6_ldv, :mpw2_b]
  port :ex7_ldv_si => [:ex6_ldv, :scin]
  port :ex6_ldv_din => [:ex6_ldv, :din]
  port [:ex6_ldv, :scout] => :ex6_ldv_scout
  port [:ex6_ldv, :dout] => :ex6_ldv_dout

  instance :ex7_lctl, TriRlmregP32
  port :vdd => [:ex7_lctl, :vd]
  port :gnd => [:ex7_lctl, :gd]
  port :clk => [:ex7_lctl, :clk]
  port :rst => [:ex7_lctl, :rst]
  port :tihi => [:ex7_lctl, :act]
  port :force_t => [:ex7_lctl, :force_t]
  port :thold_0_b => [:ex7_lctl, :thold_b]
  port :tiup => [:ex7_lctl, :d_mode]
  port :sg_0 => [:ex7_lctl, :sg]
  port :ex7_lctl_delay_lclkr => [:ex7_lctl, :delay_lclkr]
  port :ex7_lctl_mpw1_b => [:ex7_lctl, :mpw1_b]
  port :ex7_lctl_mpw2_b => [:ex7_lctl, :mpw2_b]
  port :ex7_lctl_si => [:ex7_lctl, :scin]
  port :ex7_lctl_din => [:ex7_lctl, :din]
  port [:ex7_lctl, :scout] => :ex7_lctl_scout
  port [:ex7_lctl, :dout] => :ex7_lctl_dout

  instance :ex7_rlctl, TriRlmregP15
  port :vdd => [:ex7_rlctl, :vd]
  port :gnd => [:ex7_rlctl, :gd]
  port :clk => [:ex7_rlctl, :clk]
  port :rst => [:ex7_rlctl, :rst]
  port :ex5_reload_v => [:ex7_rlctl, :act]
  port :force_t => [:ex7_rlctl, :force_t]
  port :thold_0_b => [:ex7_rlctl, :thold_b]
  port :tiup => [:ex7_rlctl, :d_mode]
  port :sg_0 => [:ex7_rlctl, :sg]
  port :ex7_rlctl_delay_lclkr => [:ex7_rlctl, :delay_lclkr]
  port :ex7_rlctl_mpw1_b => [:ex7_rlctl, :mpw1_b]
  port :ex7_rlctl_mpw2_b => [:ex7_rlctl, :mpw2_b]
  port :ex7_rlctl_si => [:ex7_rlctl, :scin]
  port :ex5_reload_tag => [:ex7_rlctl, :din]
  port [:ex7_rlctl, :scout] => :ex7_rlctl_scout
  port [:ex7_rlctl, :dout] => :ex7_rlctl_dout

  instance :ex7_ldat, TriRlmregP259
  port :vdd => [:ex7_ldat, :vd]
  port :gnd => [:ex7_ldat, :gd]
  port :clk => [:ex7_ldat, :clk]
  port :rst => [:ex7_ldat, :rst]
  port :ex5_load_v => [:ex7_ldat, :act]
  port :force_t => [:ex7_ldat, :force_t]
  port :thold_0_b => [:ex7_ldat, :thold_b]
  port :tiup => [:ex7_ldat, :d_mode]
  port :sg_0 => [:ex7_ldat, :sg]
  port :ex7_ldat_delay_lclkr => [:ex7_ldat, :delay_lclkr]
  port :ex7_ldat_mpw1_b => [:ex7_ldat, :mpw1_b]
  port :ex7_ldat_mpw2_b => [:ex7_ldat, :mpw2_b]
  port :ex7_ldat_si => [:ex7_ldat, :scin]
  port :xu_fu_ex5_load_data => [:ex7_ldat, :din]
  port [:ex7_ldat, :scout] => :ex7_ldat_scout
  port [:ex7_ldat, :dout] => :ex7_ldat_dout

  instance :ex7_rldat, TriRlmregP259
  port :vdd => [:ex7_rldat, :vd]
  port :gnd => [:ex7_rldat, :gd]
  port :clk => [:ex7_rldat, :clk]
  port :rst => [:ex7_rldat, :rst]
  port :ex5_reload_v => [:ex7_rldat, :act]
  port :force_t => [:ex7_rldat, :force_t]
  port :thold_0_b => [:ex7_rldat, :thold_b]
  port :tiup => [:ex7_rldat, :d_mode]
  port :sg_0 => [:ex7_rldat, :sg]
  port :ex7_rldat_delay_lclkr => [:ex7_rldat, :delay_lclkr]
  port :ex7_rldat_mpw1_b => [:ex7_rldat, :mpw1_b]
  port :ex7_rldat_mpw2_b => [:ex7_rldat, :mpw2_b]
  port :ex7_rldat_si => [:ex7_rldat, :scin]
  port :lq_gpr_rel_wd => [:ex7_rldat, :din]
  port [:ex7_rldat, :scout] => :ex7_rldat_scout
  port [:ex7_rldat, :dout] => :ex7_rldat_dout

  instance :fpr0, Tri144x782r4w
  port :vdd => [:fpr0, :vdd]
  port :gnd => [:fpr0, :gnd]
  port :clk => [:fpr0, :clk]
  port :rst => [:fpr0, :rst]
  port :fpr0_delay_lclkr_dc => [:fpr0, :delay_lclkr_dc]
  port :fpr0_mpw1_dc_b => [:fpr0, :mpw1_dc_b]
  port :fpr0_mpw2_dc_b => [:fpr0, :mpw2_dc_b]
  port :force_t => [:fpr0, :func_sl_force]
  port :thold_0_b => [:fpr0, :func_sl_thold_0_b]
  port :force_t => [:fpr0, :func_slp_sl_force]
  port :thold_0_b => [:fpr0, :func_slp_sl_thold_0_b]
  port :sg_0 => [:fpr0, :sg_0]
  port :scan_in_0 => [:fpr0, :scan_in]
  port [:fpr0, :scan_out] => :scan_out_0
  port :r0e_en_func => [:fpr0, :r_late_en_1]
  port :fpr0_r_addr_in_1 => [:fpr0, :r_addr_in_1]
  port [:fpr0, :r_data_out_1] => :fra_data_out
  port :r1e_en_func => [:fpr0, :r_late_en_2]
  port :fpr0_r_addr_in_2 => [:fpr0, :r_addr_in_2]
  port [:fpr0, :r_data_out_2] => :frc_data_out
  port :w0e_en_func => [:fpr0, :w_late_en_1]
  port :fpr0_w_addr_in_1 => [:fpr0, :w_addr_in_1]
  port :w0e_data_func_f0 => [:fpr0, :w_data_in_1]
  port :w0l_en_func => [:fpr0, :w_late_en_2]
  port :fpr0_w_addr_in_2 => [:fpr0, :w_addr_in_2]
  port :w0l_data_func_f0 => [:fpr0, :w_data_in_2]
  port :reload_wen => [:fpr0, :w_late_en_3]
  port :fpr0_w_addr_in_3 => [:fpr0, :w_addr_in_3]
  port :rel_data_func_f0 => [:fpr0, :w_data_in_3]
  port :tilo => [:fpr0, :w_late_en_4]
  port :fpr0_w_addr_in_4 => [:fpr0, :w_addr_in_4]
  port :zeros => [:fpr0, :w_data_in_4]

  instance :fpr1, Tri144x782r4w
  port :vdd => [:fpr1, :vdd]
  port :gnd => [:fpr1, :gnd]
  port :clk => [:fpr1, :clk]
  port :rst => [:fpr1, :rst]
  port :fpr1_delay_lclkr_dc => [:fpr1, :delay_lclkr_dc]
  port :fpr1_mpw1_dc_b => [:fpr1, :mpw1_dc_b]
  port :fpr1_mpw2_dc_b => [:fpr1, :mpw2_dc_b]
  port :force_t => [:fpr1, :func_sl_force]
  port :thold_0_b => [:fpr1, :func_sl_thold_0_b]
  port :force_t => [:fpr1, :func_slp_sl_force]
  port :thold_0_b => [:fpr1, :func_slp_sl_thold_0_b]
  port :sg_0 => [:fpr1, :sg_0]
  port :scan_in_1 => [:fpr1, :scan_in]
  port [:fpr1, :scan_out] => :scan_out_1
  port :r0e_en_func => [:fpr1, :r_late_en_1]
  port :fpr1_r_addr_in_1 => [:fpr1, :r_addr_in_1]
  port [:fpr1, :r_data_out_1] => :frb_data_out
  port :r1e_en_func => [:fpr1, :r_late_en_2]
  port :fpr1_r_addr_in_2 => [:fpr1, :r_addr_in_2]
  port [:fpr1, :r_data_out_2] => :frs_data_out
  port :w0e_en_func => [:fpr1, :w_late_en_1]
  port :fpr1_w_addr_in_1 => [:fpr1, :w_addr_in_1]
  port :w0e_data_func_f1 => [:fpr1, :w_data_in_1]
  port :w0l_en_func => [:fpr1, :w_late_en_2]
  port :fpr1_w_addr_in_2 => [:fpr1, :w_addr_in_2]
  port :w0l_data_func_f1 => [:fpr1, :w_data_in_2]
  port :reload_wen => [:fpr1, :w_late_en_3]
  port :fpr1_w_addr_in_3 => [:fpr1, :w_addr_in_3]
  port :rel_data_func_f1 => [:fpr1, :w_data_in_3]
  port :tilo => [:fpr1, :w_late_en_4]
  port :fpr1_w_addr_in_4 => [:fpr1, :w_addr_in_4]
  port :zeros => [:fpr1, :w_data_in_4]

  instance :ab_reg, TriRlmregP260
  port :vdd => [:ab_reg, :vd]
  port :gnd => [:ab_reg, :gd]
  port :clk => [:ab_reg, :clk]
  port :rst => [:ab_reg, :rst]
  port :tihi => [:ab_reg, :act]
  port :ab_force => [:ab_reg, :force_t]
  port :ab_thold_0_b => [:ab_reg, :thold_b]
  port :tiup => [:ab_reg, :d_mode]
  port :sg_0 => [:ab_reg, :sg]
  port :ab_reg_delay_lclkr => [:ab_reg, :delay_lclkr]
  port :ab_reg_mpw1_b => [:ab_reg, :mpw1_b]
  port :ab_reg_mpw2_b => [:ab_reg, :mpw2_b]
  port :ab_reg_si => [:ab_reg, :scin]
  port :ab_reg_din => [:ab_reg, :din]
  port [:ab_reg, :scout] => :ab_reg_scout
  port [:ab_reg, :dout] => :ab_reg_dout

  instance :lcbctrl, TriLcbcntlArrayMac
  port :vdd => [:lcbctrl, :vdd]
  port :gnd => [:lcbctrl, :gnd]
  port :sg_0 => [:lcbctrl, :sg]
  port :clk => [:lcbctrl, :clk]
  port :rst => [:lcbctrl, :rst]
  port :time_scan_in => [:lcbctrl, :scan_in]
  port :scan_diag_dc => [:lcbctrl, :scan_diag_dc]
  port :time_sl_thold_0 => [:lcbctrl, :thold]
  port [:lcbctrl, :clkoff_dc_b] => :clkoff_dc_b
  port [:lcbctrl, :delay_lclkr_dc] => :lcbctrl_delay_lclkr_dc
  port [:lcbctrl, :act_dis_dc] => :lcb_act_dis_dc
  port [:lcbctrl, :d_mode_dc] => :d_mode_dc
  port [:lcbctrl, :mpw1_dc_b] => :lcbctrl_mpw1_dc_b
  port [:lcbctrl, :mpw2_dc_b] => :lcb_mpw2_dc_b
  port [:lcbctrl, :scan_out] => :time_scan_out

  instance :ex1_par, TriRlmregP261
  port :vdd => [:ex1_par, :vd]
  port :gnd => [:ex1_par, :gd]
  port :clk => [:ex1_par, :clk]
  port :rst => [:ex1_par, :rst]
  port :tihi => [:ex1_par, :act]
  port :force_t => [:ex1_par, :force_t]
  port :thold_0_b => [:ex1_par, :thold_b]
  port :tiup => [:ex1_par, :d_mode]
  port :sg_0 => [:ex1_par, :sg]
  port :ex1_par_delay_lclkr => [:ex1_par, :delay_lclkr]
  port :ex1_par_mpw1_b => [:ex1_par, :mpw1_b]
  port :ex1_par_mpw2_b => [:ex1_par, :mpw2_b]
  port :ex1_par_si => [:ex1_par, :scin]
  port :ex1_par_din => [:ex1_par, :din]
  port [:ex1_par, :scout] => :ex1_par_scout
  port [:ex1_par, :dout] => :ex1_par_dout

  instance :ldwt_lat, TriRlmregP262
  port :vdd => [:ldwt_lat, :vd]
  port :gnd => [:ldwt_lat, :gd]
  port :clk => [:ldwt_lat, :clk]
  port :rst => [:ldwt_lat, :rst]
  port :tihi => [:ldwt_lat, :act]
  port :force_t => [:ldwt_lat, :force_t]
  port :thold_0_b => [:ldwt_lat, :thold_b]
  port :tiup => [:ldwt_lat, :d_mode]
  port :sg_0 => [:ldwt_lat, :sg]
  port :ldwt_lat_delay_lclkr => [:ldwt_lat, :delay_lclkr]
  port :ldwt_lat_mpw1_b => [:ldwt_lat, :mpw1_b]
  port :ldwt_lat_mpw2_b => [:ldwt_lat, :mpw2_b]
  port :ldwt_lat_si => [:ldwt_lat, :scin]
  port :ldwt_lat_din => [:ldwt_lat, :din]
  port [:ldwt_lat, :scout] => :ldwt_lat_scout
  port [:ldwt_lat, :dout] => :ldwt_lat_dout

  instance :reldwt_lat, TriRlmregP262
  port :vdd => [:reldwt_lat, :vd]
  port :gnd => [:reldwt_lat, :gd]
  port :clk => [:reldwt_lat, :clk]
  port :rst => [:reldwt_lat, :rst]
  port :tihi => [:reldwt_lat, :act]
  port :force_t => [:reldwt_lat, :force_t]
  port :thold_0_b => [:reldwt_lat, :thold_b]
  port :tiup => [:reldwt_lat, :d_mode]
  port :sg_0 => [:reldwt_lat, :sg]
  port :reldwt_lat_delay_lclkr => [:reldwt_lat, :delay_lclkr]
  port :reldwt_lat_mpw1_b => [:reldwt_lat, :mpw1_b]
  port :reldwt_lat_mpw2_b => [:reldwt_lat, :mpw2_b]
  port :reldwt_lat_si => [:reldwt_lat, :scin]
  port :reldwt_lat_din => [:reldwt_lat, :din]
  port [:reldwt_lat, :scout] => :reldwt_lat_scout
  port [:reldwt_lat, :dout] => :reldwt_lat_dout

  instance :tgwt_lat, TriRlmregP263
  port :vdd => [:tgwt_lat, :vd]
  port :gnd => [:tgwt_lat, :gd]
  port :clk => [:tgwt_lat, :clk]
  port :rst => [:tgwt_lat, :rst]
  port :tihi => [:tgwt_lat, :act]
  port :force_t => [:tgwt_lat, :force_t]
  port :thold_0_b => [:tgwt_lat, :thold_b]
  port :tiup => [:tgwt_lat, :d_mode]
  port :sg_0 => [:tgwt_lat, :sg]
  port :tgwt_lat_delay_lclkr => [:tgwt_lat, :delay_lclkr]
  port :tgwt_lat_mpw1_b => [:tgwt_lat, :mpw1_b]
  port :tgwt_lat_mpw2_b => [:tgwt_lat, :mpw2_b]
  port :tgwt_lat_si => [:tgwt_lat, :scin]
  port :tgwt_lat_din => [:tgwt_lat, :din]
  port [:tgwt_lat, :scout] => :tgwt_lat_scout
  port [:tgwt_lat, :dout] => :tgwt_lat_dout

  behavior do
    tilo <= lit(0, width: 1)
    tihi <= lit(1, width: 1)
    zeros <= tilo.replicate(78)
    tiup <= lit(1, width: 1)
    tidn <= lit(1, width: 1)
    pc_fu_inj_regfile_parity_int <= cat(pc_fu_inj_regfile_parity, tidn, tidn, tidn)
    ex5_load_val <= xu_fu_ex5_load_val
    ex5_load_v <= ex5_load_val
    ex5_load_tag <= cat(xu_fu_ex5_load_tag[8..6], lit(0, width: 1), xu_fu_ex5_load_tag[5..0])
    ex5_reload_val <= lq_gpr_rel_we
    ex5_reload_v <= ex5_reload_val
    ex5_reload_tag <= cat(lq_gpr_rel_wa[8..6], lit(0, width: 1), lq_gpr_rel_wa[5..0])
    ex6_ld_perr_inj <= (((ex6_load_val & (~ex6_load_tag[6])) & perr_inject[3]) | ((ex6_load_val & ex6_load_tag[6]) & perr_inject[2]))
    ex6_rld_perr_inj <= (((ex6_reload_val & (~ex6_reload_tag[6])) & perr_inject[3]) | ((ex6_reload_val & ex6_reload_tag[6]) & perr_inject[2]))
    ex6_targ_perr_inj <= ((f_dcd_ex6_frt_tid[1] & perr_inject[3]) | (f_dcd_ex6_frt_tid[0] & perr_inject[2]))
    load_sp <= ex6_load_tag[9]
    load_int <= ex6_load_tag[8]
    load_sign_ext <= ex6_load_tag[7]
    load_wen <= ex6_load_val
    reload_addr <= cat(lit(0, width: 1), ex6_reload_tag[6..0])
    reload_sp <= ex6_reload_tag[9]
    reload_int <= ex6_reload_tag[8]
    reload_sign_ext <= ex6_reload_tag[7]
    reload_wen <= ex6_reload_val
    load_int_1up <= ((load_int & load_sign_ext) & load_sp_data_65_65)
    reload_int_1up <= ((reload_int & reload_sign_ext) & reload_sp_data_65_65)
    ex6_load_sp_data_raw <= ex6_load_data_raw[31..0]
    ex6_reload_sp_data_raw <= ex6_reload_data_raw[31..0]
    load_dp_exp_zero <= (ex6_load_data_raw[62..52] == lit(0, width: 11))
    load_sp_exp_zero <= (ex6_load_sp_data_raw[30..23] == lit(0, width: 8))
    load_sp_exp_ones <= (ex6_load_sp_data_raw[30..23] == lit(255, width: 8))
    ex6_load_data <= ((load_dp_data & (~load_sp).replicate(66)) | (load_sp_data & load_sp.replicate(66)))
    load_data_f0 <= cat(ex6_load_data, load_data_parity)
    load_data_f1 <= cat(ex6_load_data, load_data_parity_inj)
    reload_dp_exp_zero <= (ex6_reload_data_raw[62..52] == lit(0, width: 11))
    reload_sp_exp_zero <= (ex6_reload_sp_data_raw[30..23] == lit(0, width: 8))
    reload_sp_exp_ones <= (ex6_reload_sp_data_raw[30..23] == lit(255, width: 8))
    ex6_reload_data <= ((reload_dp_data & (~reload_sp).replicate(66)) | (reload_sp_data & reload_sp.replicate(66)))
    reload_data_f0 <= cat(ex6_reload_data, reload_data_parity)
    reload_data_f1 <= cat(ex6_reload_data, reload_data_parity_inj)
    _ld_par0007_1 = (((ex6_load_data_raw[63] ^ ex6_load_data_raw[62]) ^ ex6_load_data_raw[61]) ^ ex6_load_data_raw[60])
    ld_par0007 <= ((((_ld_par0007_1 ^ ex6_load_data_raw[59]) ^ ex6_load_data_raw[58]) ^ ex6_load_data_raw[57]) ^ ex6_load_data_raw[56])
    ld_par32_3436 <= (((ex6_load_data_raw[31] ^ ex6_load_data_raw[29]) ^ ex6_load_data_raw[28]) ^ ex6_load_data_raw[27])
    _ld_par0815_2 = (((ex6_load_data_raw[55] ^ ex6_load_data_raw[54]) ^ ex6_load_data_raw[53]) ^ ex6_load_data_raw[52])
    ld_par0815 <= ((((_ld_par0815_2 ^ ex6_load_data_raw[51]) ^ ex6_load_data_raw[50]) ^ ex6_load_data_raw[49]) ^ ex6_load_data_raw[48])
    _ld_par3744_3 = (((ex6_load_data_raw[26] ^ ex6_load_data_raw[25]) ^ ex6_load_data_raw[24]) ^ ex6_load_data_raw[23])
    ld_par3744 <= ((((_ld_par3744_3 ^ ex6_load_data_raw[22]) ^ ex6_load_data_raw[21]) ^ ex6_load_data_raw[20]) ^ ex6_load_data_raw[19])
    _ld_par1623_4 = (((ex6_load_data_raw[47] ^ ex6_load_data_raw[46]) ^ ex6_load_data_raw[45]) ^ ex6_load_data_raw[44])
    ld_par1623 <= ((((_ld_par1623_4 ^ ex6_load_data_raw[43]) ^ ex6_load_data_raw[42]) ^ ex6_load_data_raw[41]) ^ ex6_load_data_raw[40])
    _ld_par4552_5 = (((ex6_load_data_raw[18] ^ ex6_load_data_raw[17]) ^ ex6_load_data_raw[16]) ^ ex6_load_data_raw[15])
    ld_par4552 <= ((((_ld_par4552_5 ^ ex6_load_data_raw[14]) ^ ex6_load_data_raw[13]) ^ ex6_load_data_raw[12]) ^ ex6_load_data_raw[11])
    _ld_par2431_6 = (((ex6_load_data_raw[39] ^ ex6_load_data_raw[38]) ^ ex6_load_data_raw[37]) ^ ex6_load_data_raw[36])
    ld_par2431 <= ((((_ld_par2431_6 ^ ex6_load_data_raw[35]) ^ ex6_load_data_raw[34]) ^ ex6_load_data_raw[33]) ^ ex6_load_data_raw[32])
    _ld_par5360_7 = (((ex6_load_data_raw[10] ^ ex6_load_data_raw[9]) ^ ex6_load_data_raw[8]) ^ ex6_load_data_raw[7])
    ld_par5360 <= ((((_ld_par5360_7 ^ ex6_load_data_raw[6]) ^ ex6_load_data_raw[5]) ^ ex6_load_data_raw[4]) ^ ex6_load_data_raw[3])
    _ld_par3239_8 = (((ex6_load_data_raw[31] ^ ex6_load_data_raw[30]) ^ ex6_load_data_raw[29]) ^ ex6_load_data_raw[28])
    ld_par3239 <= ((((_ld_par3239_8 ^ ex6_load_data_raw[27]) ^ ex6_load_data_raw[26]) ^ ex6_load_data_raw[25]) ^ ex6_load_data_raw[24])
    _ld_par4047_9 = (((ex6_load_data_raw[23] ^ ex6_load_data_raw[22]) ^ ex6_load_data_raw[21]) ^ ex6_load_data_raw[20])
    ld_par4047 <= ((((_ld_par4047_9 ^ ex6_load_data_raw[19]) ^ ex6_load_data_raw[18]) ^ ex6_load_data_raw[17]) ^ ex6_load_data_raw[16])
    _ld_par4855_10 = (((ex6_load_data_raw[15] ^ ex6_load_data_raw[14]) ^ ex6_load_data_raw[13]) ^ ex6_load_data_raw[12])
    ld_par4855 <= ((((_ld_par4855_10 ^ ex6_load_data_raw[11]) ^ ex6_load_data_raw[10]) ^ ex6_load_data_raw[9]) ^ ex6_load_data_raw[8])
    _ld_par5663_11 = ((((ex6_load_data_raw[7] ^ ex6_load_data_raw[6]) ^ ex6_load_data_raw[5]) ^ ex6_load_data_raw[4]) ^ ex6_load_data_raw[3])
    ld_par5663 <= (((_ld_par5663_11 ^ ex6_load_data_raw[2]) ^ ex6_load_data_raw[1]) ^ ex6_load_data_raw[0])
    _ld_par3239_inj_12 = ((((_ld_par3239_8 ^ ex6_load_data_raw[27]) ^ ex6_load_data_raw[26]) ^ ex6_load_data_raw[25]) ^ ex6_load_data_raw[24])
    ld_par3239_inj <= (_ld_par3239_inj_12 ^ ex7_ld_perr_inj)
    ld_par6163 <= ((ex6_load_data_raw[2] ^ ex6_load_data_raw[1]) ^ ex6_load_data_raw[0])
    ld_par6163_inj <= (((ex6_load_data_raw[2] ^ ex6_load_data_raw[1]) ^ ex6_load_data_raw[0]) ^ ex7_ld_perr_inj)
    load_dp_nint <= ((~load_sp) & (~load_int))
    load_dp_int <= ((~load_sp) & load_int)
    load_sp_all1 <= (load_sp & load_sp_exp_ones)
    load_sp_nall1 <= (load_sp & (~load_sp_exp_ones))
    _rld_par0007_13 = (((ex6_reload_data_raw[63] ^ ex6_reload_data_raw[62]) ^ ex6_reload_data_raw[61]) ^ ex6_reload_data_raw[60])
    _rld_par0007_14 = (((_rld_par0007_13 ^ ex6_reload_data_raw[59]) ^ ex6_reload_data_raw[58]) ^ ex6_reload_data_raw[57])
    rld_par0007 <= (_rld_par0007_14 ^ ex6_reload_data_raw[56])
    rld_par32_3436 <= (((ex6_reload_data_raw[31] ^ ex6_reload_data_raw[29]) ^ ex6_reload_data_raw[28]) ^ ex6_reload_data_raw[27])
    _rld_par0815_15 = (((ex6_reload_data_raw[55] ^ ex6_reload_data_raw[54]) ^ ex6_reload_data_raw[53]) ^ ex6_reload_data_raw[52])
    _rld_par0815_16 = (((_rld_par0815_15 ^ ex6_reload_data_raw[51]) ^ ex6_reload_data_raw[50]) ^ ex6_reload_data_raw[49])
    rld_par0815 <= (_rld_par0815_16 ^ ex6_reload_data_raw[48])
    _rld_par3744_17 = (((ex6_reload_data_raw[26] ^ ex6_reload_data_raw[25]) ^ ex6_reload_data_raw[24]) ^ ex6_reload_data_raw[23])
    _rld_par3744_18 = (((_rld_par3744_17 ^ ex6_reload_data_raw[22]) ^ ex6_reload_data_raw[21]) ^ ex6_reload_data_raw[20])
    rld_par3744 <= (_rld_par3744_18 ^ ex6_reload_data_raw[19])
    _rld_par1623_19 = (((ex6_reload_data_raw[47] ^ ex6_reload_data_raw[46]) ^ ex6_reload_data_raw[45]) ^ ex6_reload_data_raw[44])
    _rld_par1623_20 = (((_rld_par1623_19 ^ ex6_reload_data_raw[43]) ^ ex6_reload_data_raw[42]) ^ ex6_reload_data_raw[41])
    rld_par1623 <= (_rld_par1623_20 ^ ex6_reload_data_raw[40])
    _rld_par4552_21 = (((ex6_reload_data_raw[18] ^ ex6_reload_data_raw[17]) ^ ex6_reload_data_raw[16]) ^ ex6_reload_data_raw[15])
    _rld_par4552_22 = (((_rld_par4552_21 ^ ex6_reload_data_raw[14]) ^ ex6_reload_data_raw[13]) ^ ex6_reload_data_raw[12])
    rld_par4552 <= (_rld_par4552_22 ^ ex6_reload_data_raw[11])
    _rld_par2431_23 = (((ex6_reload_data_raw[39] ^ ex6_reload_data_raw[38]) ^ ex6_reload_data_raw[37]) ^ ex6_reload_data_raw[36])
    _rld_par2431_24 = (((_rld_par2431_23 ^ ex6_reload_data_raw[35]) ^ ex6_reload_data_raw[34]) ^ ex6_reload_data_raw[33])
    rld_par2431 <= (_rld_par2431_24 ^ ex6_reload_data_raw[32])
    _rld_par5360_25 = (((ex6_reload_data_raw[10] ^ ex6_reload_data_raw[9]) ^ ex6_reload_data_raw[8]) ^ ex6_reload_data_raw[7])
    _rld_par5360_26 = (((_rld_par5360_25 ^ ex6_reload_data_raw[6]) ^ ex6_reload_data_raw[5]) ^ ex6_reload_data_raw[4])
    rld_par5360 <= (_rld_par5360_26 ^ ex6_reload_data_raw[3])
    _rld_par3239_27 = (((ex6_reload_data_raw[31] ^ ex6_reload_data_raw[30]) ^ ex6_reload_data_raw[29]) ^ ex6_reload_data_raw[28])
    _rld_par3239_28 = (((_rld_par3239_27 ^ ex6_reload_data_raw[27]) ^ ex6_reload_data_raw[26]) ^ ex6_reload_data_raw[25])
    rld_par3239 <= (_rld_par3239_28 ^ ex6_reload_data_raw[24])
    _rld_par4047_29 = (((ex6_reload_data_raw[23] ^ ex6_reload_data_raw[22]) ^ ex6_reload_data_raw[21]) ^ ex6_reload_data_raw[20])
    _rld_par4047_30 = (((_rld_par4047_29 ^ ex6_reload_data_raw[19]) ^ ex6_reload_data_raw[18]) ^ ex6_reload_data_raw[17])
    rld_par4047 <= (_rld_par4047_30 ^ ex6_reload_data_raw[16])
    _rld_par4855_31 = (((ex6_reload_data_raw[15] ^ ex6_reload_data_raw[14]) ^ ex6_reload_data_raw[13]) ^ ex6_reload_data_raw[12])
    _rld_par4855_32 = (((_rld_par4855_31 ^ ex6_reload_data_raw[11]) ^ ex6_reload_data_raw[10]) ^ ex6_reload_data_raw[9])
    rld_par4855 <= (_rld_par4855_32 ^ ex6_reload_data_raw[8])
    _rld_par5663_33 = (((ex6_reload_data_raw[7] ^ ex6_reload_data_raw[6]) ^ ex6_reload_data_raw[5]) ^ ex6_reload_data_raw[4])
    _rld_par5663_34 = (((_rld_par5663_33 ^ ex6_reload_data_raw[3]) ^ ex6_reload_data_raw[2]) ^ ex6_reload_data_raw[1])
    rld_par5663 <= (_rld_par5663_34 ^ ex6_reload_data_raw[0])
    rld_par6163 <= ((ex6_reload_data_raw[2] ^ ex6_reload_data_raw[1]) ^ ex6_reload_data_raw[0])
    rld_par3239_inj <= ((_rld_par3239_28 ^ ex6_reload_data_raw[24]) ^ ex7_rld_perr_inj)
    rld_par6163_inj <= (((ex6_reload_data_raw[2] ^ ex6_reload_data_raw[1]) ^ ex6_reload_data_raw[0]) ^ ex7_rld_perr_inj)
    reload_dp_nint <= ((~reload_sp) & (~reload_int))
    reload_dp_int <= ((~reload_sp) & reload_int)
    reload_sp_all1 <= (reload_sp & reload_sp_exp_ones)
    reload_sp_nall1 <= (reload_sp & (~reload_sp_exp_ones))
    frt_wen <= f_dcd_ex7_frt_wen
    frt_data <= cat(f_rnd_ex7_res_sign, f_rnd_ex7_res_expo[10..0], f_rnd_ex7_res_frac[51..0])
    f_fpr_ex6_load_addr <= cat(lit(0, width: 1), ex6_load_tag[6..0])
    f_fpr_ex6_reload_addr <= cat(lit(0, width: 1), ex6_reload_tag[6..0])
    f_fpr_ex6_load_v <= load_wen
    f_fpr_ex6_reload_v <= reload_wen
    w0e_en_func <= load_wen
    w0e_addr_func <= load_addr
    w0l_en_func <= frt_wen
    w0l_addr_func <= frt_addr
    w0e_data_func_f0 <= cat(
      load_data_f0[7..0], lit(0, width: 3), load_data_f0[73], lit(0, width: 1), load_data_f0[72..8]
    )
    w0e_data_func_f1 <= cat(
      load_data_f1[7..0], lit(0, width: 3), load_data_f1[73], lit(0, width: 1), load_data_f1[72..8]
    )
    rel_data_func_f0 <= cat(
      reload_data_f0[7..0], lit(0, width: 3), reload_data_f0[73], lit(0, width: 1),
      reload_data_f0[72..8]
    )
    rel_data_func_f1 <= cat(
      reload_data_f1[7..0], lit(0, width: 3), reload_data_f1[73], lit(0, width: 1),
      reload_data_f1[72..8]
    )
    w0l_data_func_f0 <= cat(
      frt_data_parity, lit(0, width: 3), f_rnd_ex7_res_sign, f_rnd_ex7_res_expo, f_rnd_ex7_res_frac
    )
    _w0l_data_func_f1_35 = cat(
      frt_data_parity_7_7, frt_data_parity_6_6, frt_data_parity_5_5, frt_data_parity_4_4,
      frt_data_parity_3_3, frt_data_parity_2_2, frt_data_parity_1_1
    )
    w0l_data_func_f1 <= cat(
      _w0l_data_func_f1_35, (frt_data_parity_0_0 ^ ex7_targ_perr_inj), lit(0, width: 3),
      f_rnd_ex7_res_sign, f_rnd_ex7_res_expo, f_rnd_ex7_res_frac
    )
    rf1_fra <= fra_data_out
    rf1_frb <= frb_data_out
    rf1_frc <= frc_data_out
    rf1_frs <= frs_data_out
    r0e_en_func <= tiup
    r1e_en_func <= tiup
    r0e_abist_comp_en <= abist_comp_en
    r1e_abist_comp_en <= abist_comp_en
    lcb_sg_0 <= sg_0
    lcb_abst_sl_thold_0 <= ab_thold_0
    lcb_d_mode_dc <= d_mode_dc
    lcb_clkoff_dc_b <= clkoff_dc_b.replicate(2)
    r0e_addr_abist <= abist_raddr_0[7..0]
    r1e_addr_abist <= abist_raddr_1[7..0]
    w0e_act <= lit(1, width: 1)
    w0e_addr_abist <= abist_waddr_1[7..0]
    w0l_act <= lit(1, width: 1)
    w0l_addr_abist <= abist_waddr_1[7..0]
    f_fpr_ex2_a_par <= ex1_fra_par
    f_fpr_ex2_b_par <= ex1_frb_par
    f_fpr_ex2_c_par <= ex1_frc_par
    f_fpr_ex2_s_par <= ex1_frs_par
    f_fpr_ex1_a_sign <= rf1_fra[66]
    f_fpr_ex1_a_expo <= rf1_fra[65..53]
    f_fpr_ex1_a_frac <= rf1_fra[52..0]
    f_fpr_ex1_c_sign <= rf1_frc[66]
    f_fpr_ex1_c_expo <= rf1_frc[65..53]
    f_fpr_ex1_c_frac <= rf1_frc[52..0]
    f_fpr_ex1_b_sign <= rf1_frb[66]
    f_fpr_ex1_b_expo <= rf1_frb[65..53]
    f_fpr_ex1_b_frac <= rf1_frb[52..0]
    f_fpr_ex1_s_sign <= rf1_frs[66]
    f_fpr_ex1_s_expo <= rf1_frs[63..53]
    f_fpr_ex1_s_frac <= rf1_frs[52..0]
    f_fpr_ex2_s_expo_extra <= ex1_s_expo_extra
    ex6_reload_data_byp <= ex6_reload_data
    ex6_load_data_byp <= ex6_load_data
    f_fpr_ex6_load_sign <= ex6_load_data_byp[65]
    f_fpr_ex6_load_expo <= ex6_load_data_byp[63..53]
    f_fpr_ex6_load_frac <= ex6_load_data_byp[52..0]
    f_fpr_ex7_load_sign <= ex7_load_data_byp[65]
    f_fpr_ex7_load_expo <= ex7_load_data_byp[63..53]
    f_fpr_ex7_load_frac <= ex7_load_data_byp[52..0]
    f_fpr_ex8_load_sign <= ex8_load_data_byp[65]
    f_fpr_ex8_load_expo <= ex8_load_data_byp[63..53]
    f_fpr_ex8_load_frac <= ex8_load_data_byp[52..0]
    f_fpr_ex6_reload_sign <= ex6_reload_data_byp[65]
    f_fpr_ex6_reload_expo <= ex6_reload_data_byp[63..53]
    f_fpr_ex6_reload_frac <= ex6_reload_data_byp[52..0]
    f_fpr_ex7_reload_sign <= ex7_reload_data_byp[65]
    f_fpr_ex7_reload_expo <= ex7_reload_data_byp[63..53]
    f_fpr_ex7_reload_frac <= ex7_reload_data_byp[52..0]
    f_fpr_ex8_reload_sign <= ex8_reload_data_byp[65]
    f_fpr_ex8_reload_expo <= ex8_reload_data_byp[63..53]
    f_fpr_ex8_reload_frac <= ex8_reload_data_byp[52..0]
    f_fpr_ex8_frt_sign <= ex8_frt_data[66]
    f_fpr_ex8_frt_expo <= ex8_frt_data[65..53]
    f_fpr_ex8_frt_frac <= ex8_frt_data[52..0]
    f_fpr_ex9_frt_sign <= ex9_frt_data[66]
    f_fpr_ex9_frt_expo <= ex9_frt_data[65..53]
    f_fpr_ex9_frt_frac <= ex9_frt_data[52..0]
    ex7_ldat_si <= cat(ex7_ldat_so[62..0], f_fpr_si)
    ex7_rldat_si <= cat(ex7_rldat_so[62..0], ex7_ldat_so[63])
    ex7_ldv_si <= cat(ex7_ldv_so[0], ex7_rldat_so[63])
    ex7_lctl_si <= cat(ex7_lctl_so[10..0], ex7_ldv_so[1])
    ex7_rlctl_si <= cat(ex7_rlctl_so[8..0], ex7_lctl_so[11])
    ex6_lctl_si <= cat(ex6_lctl_so[3..0], ex7_rlctl_so[9])
    ex1_par_si <= cat(ex1_par_so[32..0], ex6_lctl_so[4])
    ldwt_lat_si <= cat(ldwt_lat_so[130..0], ex1_par_so[33])
    reldwt_lat_si <= cat(reldwt_lat_so[130..0], ldwt_lat_so[131])
    tgwt_lat_si <= cat(tgwt_lat_so[132..0], reldwt_lat_so[131])
    f_fpr_so <= tgwt_lat_so[133]
    scan_in_0 <= f_fpr_ab_si
    scan_in_1 <= scan_out_0
    ab_reg_si <= cat(ab_reg_so[51..0], scan_out_1)
    f_fpr_ab_so <= ab_reg_so[52]
    ab_thold_reg_0_din <= cat(abst_sl_thold_1, time_sl_thold_1, ary_nsl_thold_1, fce_1)
    fce_0 <= ab_thold_reg_0_q[0]
    ary_nsl_thold_0 <= ab_thold_reg_0_q[1]
    time_sl_thold_0 <= ab_thold_reg_0_q[2]
    ab_thold_0 <= ab_thold_reg_0_q[3]
    ex6_lctl_delay_lclkr <= delay_lclkrb[1]
    ex6_lctl_mpw1_b <= mpw1_bb[1]
    ex6_lctl_mpw2_b <= mpw2_b[0]
    ex6_lctl_din <= cat(pc_fu_inj_regfile_parity_int, ex6_targ_perr_inj)
    ex6_lctl_so <= ex6_lctl_scout
    ex7_targ_perr_inj <= ex6_lctl_dout[0]
    perr_inject <= ex6_lctl_dout[4..1]
    ex6_ldv_delay_lclkr <= delay_lclkrb[1]
    ex6_ldv_mpw1_b <= mpw1_bb[1]
    ex6_ldv_mpw2_b <= mpw2_b[0]
    ex6_ldv_din <= cat(ex5_load_val, ex5_reload_val)
    ex7_ldv_so <= ex6_ldv_scout
    ex6_reload_val <= ex6_ldv_dout[0]
    ex6_load_val <= ex6_ldv_dout[1]
    ex7_lctl_delay_lclkr <= delay_lclkrb[1]
    ex7_lctl_mpw1_b <= mpw1_bb[1]
    ex7_lctl_mpw2_b <= mpw2_b[0]
    ex7_lctl_din <= cat(ex5_load_tag, ex6_ld_perr_inj, ex6_rld_perr_inj)
    ex7_lctl_so <= ex7_lctl_scout
    ex7_rld_perr_inj <= ex7_lctl_dout[0]
    ex7_ld_perr_inj <= ex7_lctl_dout[1]
    ex6_load_tag <= ex7_lctl_dout[11..2]
    ex7_rlctl_delay_lclkr <= delay_lclkrb[1]
    ex7_rlctl_mpw1_b <= mpw1_bb[1]
    ex7_rlctl_mpw2_b <= mpw2_b[0]
    ex7_rlctl_so <= ex7_rlctl_scout
    ex6_reload_tag <= ex7_rlctl_dout
    ex7_ldat_delay_lclkr <= delay_lclkrb[0]
    ex7_ldat_mpw1_b <= mpw1_bb[0]
    ex7_ldat_mpw2_b <= mpw2_b[0]
    ex7_ldat_so <= ex7_ldat_scout
    ex6_load_data_raw <= ex7_ldat_dout
    ex7_rldat_delay_lclkr <= delay_lclkrb[0]
    ex7_rldat_mpw1_b <= mpw1_bb[0]
    ex7_rldat_mpw2_b <= mpw2_b[0]
    ex7_rldat_so <= ex7_rldat_scout
    ex6_reload_data_raw <= ex7_rldat_dout
    fpr0_delay_lclkr_dc <= delay_lclkra[1]
    fpr0_mpw1_dc_b <= mpw1_ba[1]
    fpr0_mpw2_dc_b <= mpw2_b[1]
    fpr0_r_addr_in_1 <= f_dcd_rf0_fra
    fpr0_r_addr_in_2 <= f_dcd_rf0_frc
    fpr0_w_addr_in_1 <= w0e_addr_func[5..0]
    fpr0_w_addr_in_2 <= w0l_addr_func[5..0]
    fpr0_w_addr_in_3 <= reload_addr[5..0]
    fpr0_w_addr_in_4 <= zeros[75..70]
    fpr1_delay_lclkr_dc <= delay_lclkra[1]
    fpr1_mpw1_dc_b <= mpw1_ba[1]
    fpr1_mpw2_dc_b <= mpw2_b[1]
    fpr1_r_addr_in_1 <= f_dcd_rf0_frb
    fpr1_r_addr_in_2 <= iu_fu_rf0_ldst_tag[5..0]
    fpr1_w_addr_in_1 <= w0e_addr_func[5..0]
    fpr1_w_addr_in_2 <= w0l_addr_func[5..0]
    fpr1_w_addr_in_3 <= reload_addr[5..0]
    fpr1_w_addr_in_4 <= zeros[75..70]
    ab_reg_delay_lclkr <= delay_lclkra[1]
    ab_reg_mpw1_b <= mpw1_ba[1]
    ab_reg_mpw2_b <= mpw2_b[1]
    ab_reg_din <= cat(
      pc_fu_abist_di_0, pc_fu_abist_di_1, pc_fu_abist_grf_renb_0, pc_fu_abist_grf_renb_1,
      pc_fu_abist_grf_wenb_0, pc_fu_abist_grf_wenb_1, pc_fu_abist_raddr_0, pc_fu_abist_raddr_1,
      pc_fu_abist_waddr_0, pc_fu_abist_waddr_1, pc_fu_abist_wl144_comp_ena
    )
    ab_reg_so <= ab_reg_scout
    abist_comp_en <= ab_reg_dout[0]
    abist_waddr_1 <= ab_reg_dout[10..1]
    abist_waddr_0 <= ab_reg_dout[20..11]
    abist_raddr_1 <= ab_reg_dout[30..21]
    abist_raddr_0 <= ab_reg_dout[40..31]
    w0l_en_abist <= ab_reg_dout[41]
    w0e_en_abist <= ab_reg_dout[42]
    r1e_en_abist <= ab_reg_dout[43]
    r0e_en_abist <= ab_reg_dout[44]
    w0l_data_abist <= ab_reg_dout[48..45]
    w0e_data_abist <= ab_reg_dout[52..49]
    lcb_delay_lclkr_dc <= lcbctrl_delay_lclkr_dc
    ex1_par_delay_lclkr <= delay_lclkra[0]
    ex1_par_mpw1_b <= mpw1_ba[0]
    ex1_par_mpw2_b <= mpw2_b[1]
    ex1_par_din <= cat(rf1_fra[77..70], rf1_frb[77..70], rf1_frc[77..70], rf1_frs[77..70], rf1_frs[65..64])
    ex1_par_so <= ex1_par_scout
    ex1_s_expo_extra <= ex1_par_dout[1..0]
    ex1_frs_par <= ex1_par_dout[9..2]
    ex1_frc_par <= ex1_par_dout[17..10]
    ex1_frb_par <= ex1_par_dout[25..18]
    ex1_fra_par <= ex1_par_dout[33..26]
    ldwt_lat_delay_lclkr <= delay_lclkrb[0]
    ldwt_lat_mpw1_b <= mpw1_bb[0]
    ldwt_lat_mpw2_b <= mpw2_b[0]
    ldwt_lat_din <= cat(ex6_load_data_byp, ex7_load_data_byp)
    ldwt_lat_so <= ldwt_lat_scout
    ex8_load_data_byp <= ldwt_lat_dout[65..0]
    ex7_load_data_byp <= ldwt_lat_dout[131..66]
    reldwt_lat_delay_lclkr <= delay_lclkrb[0]
    reldwt_lat_mpw1_b <= mpw1_bb[0]
    reldwt_lat_mpw2_b <= mpw2_b[0]
    reldwt_lat_din <= cat(ex6_reload_data_byp, ex7_reload_data_byp)
    reldwt_lat_so <= reldwt_lat_scout
    ex8_reload_data_byp <= reldwt_lat_dout[65..0]
    ex7_reload_data_byp <= reldwt_lat_dout[131..66]
    tgwt_lat_delay_lclkr <= delay_lclkrb[0]
    tgwt_lat_mpw1_b <= mpw1_bb[0]
    tgwt_lat_mpw2_b <= mpw2_b[0]
    tgwt_lat_din <= cat(ex7_frt_data, ex8_frt_data)
    tgwt_lat_so <= tgwt_lat_scout
    ex9_frt_data <= tgwt_lat_dout[66..0]
    ex8_frt_data <= tgwt_lat_dout[133..67]
    load_tid_enc <= cat(tilo, tilo)
    load_addr_6_0 <= ex6_load_tag[6..0]
    load_addr <= cat(tilo, load_addr_6_0)
    reload_tid_enc <= cat(tilo, tilo)
    load_sp_data_28_0 <= tilo.replicate(29)
    load_sp_data_51_29 <= ex6_load_sp_data_raw[22..0]
    load_sp_data_52_52 <= (~load_sp_exp_zero)
    load_sp_data_53_53 <= (ex6_load_sp_data_raw[23] | load_sp_exp_zero)
    load_sp_data_59_54 <= ex6_load_sp_data_raw[29..24]
    load_sp_data_60_60 <= ((~ex6_load_sp_data_raw[30]) | load_sp_exp_ones)
    load_sp_data_61_61 <= ((~ex6_load_sp_data_raw[30]) | load_sp_exp_ones)
    load_sp_data_62_62 <= ((~ex6_load_sp_data_raw[30]) | load_sp_exp_ones)
    load_sp_data_63_63 <= ex6_load_sp_data_raw[30]
    load_sp_data_65_65 <= ex6_load_sp_data_raw[31]
    load_sp_data <= cat(
      load_sp_data_65_65, tilo, load_sp_data_63_63, load_sp_data_62_62, load_sp_data_61_61,
      load_sp_data_60_60, load_sp_data_59_54, load_sp_data_53_53, load_sp_data_52_52,
      load_sp_data_51_29, load_sp_data_28_0
    )
    load_dp_data_31_0 <= ex6_load_data_raw[31..0]
    load_dp_data_51_32 <= ((ex6_load_data_raw[51..32] & (~load_int).replicate(20)) | load_int_1up.replicate(20))
    load_dp_data_52_52 <= (((~load_dp_exp_zero) & (~load_int)) | load_int_1up)
    load_dp_data_53_53 <= (((ex6_load_data_raw[52] | load_dp_exp_zero) | load_int) | load_int_1up)
    load_dp_data_63_54 <= ((ex6_load_data_raw[62..53] & (~load_int).replicate(10)) | load_int_1up.replicate(10))
    load_dp_data_65_65 <= ((ex6_load_data_raw[63] & (~load_int)) | load_int_1up)
    load_dp_data <= cat(
      load_dp_data_65_65, tilo, load_dp_data_63_54, load_dp_data_53_53, load_dp_data_52_52,
      load_dp_data_51_32, load_dp_data_31_0
    )
    reload_sp_data_28_0 <= tilo.replicate(29)
    reload_sp_data_51_29 <= ex6_reload_sp_data_raw[22..0]
    reload_sp_data_52_52 <= (~reload_sp_exp_zero)
    reload_sp_data_53_53 <= (ex6_reload_sp_data_raw[23] | reload_sp_exp_zero)
    reload_sp_data_59_54 <= ex6_reload_sp_data_raw[29..24]
    reload_sp_data_60_60 <= ((~ex6_reload_sp_data_raw[30]) | reload_sp_exp_ones)
    reload_sp_data_61_61 <= ((~ex6_reload_sp_data_raw[30]) | reload_sp_exp_ones)
    reload_sp_data_62_62 <= ((~ex6_reload_sp_data_raw[30]) | reload_sp_exp_ones)
    reload_sp_data_63_63 <= ex6_reload_sp_data_raw[30]
    reload_sp_data_65_65 <= ex6_reload_sp_data_raw[31]
    reload_sp_data <= cat(
      reload_sp_data_65_65, tilo, reload_sp_data_63_63, reload_sp_data_62_62, reload_sp_data_61_61,
      reload_sp_data_60_60, reload_sp_data_59_54, reload_sp_data_53_53, reload_sp_data_52_52,
      reload_sp_data_51_29, reload_sp_data_28_0
    )
    reload_dp_data_31_0 <= ex6_reload_data_raw[31..0]
    reload_dp_data_51_32 <= ((ex6_reload_data_raw[51..32] & (~reload_int).replicate(20)) | reload_int_1up.replicate(20))
    reload_dp_data_52_52 <= (((~reload_dp_exp_zero) & (~reload_int)) | reload_int_1up)
    reload_dp_data_53_53 <= (((ex6_reload_data_raw[52] | reload_dp_exp_zero) | reload_int) | reload_int_1up)
    reload_dp_data_63_54 <= ((ex6_reload_data_raw[62..53] & (~reload_int).replicate(10)) | reload_int_1up.replicate(10))
    reload_dp_data_65_65 <= ((ex6_reload_data_raw[63] & (~reload_int)) | reload_int_1up)
    reload_dp_data <= cat(
      reload_dp_data_65_65, tilo, reload_dp_data_63_54, reload_dp_data_53_53, reload_dp_data_52_52,
      reload_dp_data_51_32, reload_dp_data_31_0
    )
    load_data_parity_0_0 <= (ld_par5663 & (~load_sp))
    load_data_parity_1_1 <= (ld_par4855 & (~load_sp))
    load_data_parity_2_2 <= (ld_par4047 & (~load_sp))
    load_data_parity_3_3 <= ((ld_par3239 & (~load_sp)) | (ld_par6163 & load_sp))
    load_data_parity_4_4 <= ((ld_par2431 & load_dp_nint) | (ld_par5360 & load_sp))
    load_data_parity_5_5 <= ((ld_par1623 & load_dp_nint) | (ld_par4552 & load_sp))
    load_data_parity_6_6 <= ((((~ld_par0815) & load_dp_nint) | ((~ld_par3744) & load_sp)) | load_dp_int)
    load_data_parity_7_7 <= (((ld_par0007 & load_dp_nint) | (ld_par32_3436 & load_sp_all1)) | ((~ld_par32_3436) & load_sp_nall1))
    load_data_parity <= cat(
      load_data_parity_7_7, load_data_parity_6_6, load_data_parity_5_5, load_data_parity_4_4,
      load_data_parity_3_3, load_data_parity_2_2, load_data_parity_1_1, load_data_parity_0_0
    )
    load_data_parity_inj_0_0 <= (ld_par5663 & (~load_sp))
    load_data_parity_inj_1_1 <= (ld_par4855 & (~load_sp))
    load_data_parity_inj_2_2 <= (ld_par4047 & (~load_sp))
    load_data_parity_inj_3_3 <= ((ld_par3239_inj & (~load_sp)) | (ld_par6163_inj & load_sp))
    load_data_parity_inj_4_4 <= ((ld_par2431 & load_dp_nint) | (ld_par5360 & load_sp))
    load_data_parity_inj_5_5 <= ((ld_par1623 & load_dp_nint) | (ld_par4552 & load_sp))
    load_data_parity_inj_6_6 <= ((((~ld_par0815) & load_dp_nint) | ((~ld_par3744) & load_sp)) | load_dp_int)
    load_data_parity_inj_7_7 <= (((ld_par0007 & load_dp_nint) | (ld_par32_3436 & load_sp_all1)) | ((~ld_par32_3436) & load_sp_nall1))
    load_data_parity_inj <= cat(
      load_data_parity_inj_7_7, load_data_parity_inj_6_6, load_data_parity_inj_5_5,
      load_data_parity_inj_4_4, load_data_parity_inj_3_3, load_data_parity_inj_2_2,
      load_data_parity_inj_1_1, load_data_parity_inj_0_0
    )
    reload_data_parity_0_0 <= (rld_par5663 & (~reload_sp))
    reload_data_parity_1_1 <= (rld_par4855 & (~reload_sp))
    reload_data_parity_2_2 <= (rld_par4047 & (~reload_sp))
    reload_data_parity_3_3 <= ((rld_par3239 & (~reload_sp)) | (rld_par6163 & reload_sp))
    reload_data_parity_4_4 <= ((rld_par2431 & reload_dp_nint) | (rld_par5360 & reload_sp))
    reload_data_parity_5_5 <= ((rld_par1623 & reload_dp_nint) | (rld_par4552 & reload_sp))
    reload_data_parity_6_6 <= ((((~rld_par0815) & reload_dp_nint) | ((~rld_par3744) & reload_sp)) | reload_dp_int)
    reload_data_parity_7_7 <= (((rld_par0007 & reload_dp_nint) | (rld_par32_3436 & reload_sp_all1)) | ((~rld_par32_3436) & reload_sp_nall1))
    reload_data_parity <= cat(
      reload_data_parity_7_7, reload_data_parity_6_6, reload_data_parity_5_5, reload_data_parity_4_4,
      reload_data_parity_3_3, reload_data_parity_2_2, reload_data_parity_1_1, reload_data_parity_0_0
    )
    reload_data_parity_inj_0_0 <= (rld_par5663 & (~reload_sp))
    reload_data_parity_inj_1_1 <= (rld_par4855 & (~reload_sp))
    reload_data_parity_inj_2_2 <= (rld_par4047 & (~reload_sp))
    reload_data_parity_inj_3_3 <= ((rld_par3239_inj & (~reload_sp)) | (rld_par6163_inj & reload_sp))
    reload_data_parity_inj_4_4 <= ((rld_par2431 & reload_dp_nint) | (rld_par5360 & reload_sp))
    reload_data_parity_inj_5_5 <= ((rld_par1623 & reload_dp_nint) | (rld_par4552 & reload_sp))
    reload_data_parity_inj_6_6 <= ((((~rld_par0815) & reload_dp_nint) | ((~rld_par3744) & reload_sp)) | reload_dp_int)
    reload_data_parity_inj_7_7 <= (((rld_par0007 & reload_dp_nint) | (rld_par32_3436 & reload_sp_all1)) | ((~rld_par32_3436) & reload_sp_nall1))
    reload_data_parity_inj <= cat(
      reload_data_parity_inj_7_7, reload_data_parity_inj_6_6, reload_data_parity_inj_5_5,
      reload_data_parity_inj_4_4, reload_data_parity_inj_3_3, reload_data_parity_inj_2_2,
      reload_data_parity_inj_1_1, reload_data_parity_inj_0_0
    )
    frt_addr_6_0 <= cat(lit(0, width: 1), f_dcd_ex7_frt_addr)
    frt_addr <= cat(tilo, frt_addr_6_0)
    spare_unused_0_0 <= lcbctrl_mpw1_dc_b[4]
    spare_unused_2_1 <= abist_waddr_1[9..8]
    spare_unused_4_3 <= abist_waddr_0[9..8]
    spare_unused_6_5 <= abist_raddr_1[9..8]
    spare_unused_8_7 <= abist_raddr_0[9..8]
    spare_unused_11_9 <= rf1_frs[69..67]
    spare_unused_14_12 <= rf1_frc[69..67]
    spare_unused_17_15 <= rf1_frb[69..67]
    spare_unused_20_18 <= rf1_fra[69..67]
    spare_unused_23_21 <= iu_fu_rf0_ldst_tag[9..7]
    spare_unused_24_24 <= f_dcd_ex7_frt_tid[0]
    spare_unused <= cat(
      spare_unused_24_24, spare_unused_23_21, spare_unused_20_18, spare_unused_17_15,
      spare_unused_14_12, spare_unused_11_9, spare_unused_8_7, spare_unused_6_5, spare_unused_4_3,
      spare_unused_2_1, spare_unused_0_0
    )
    _frt_data_parity_0_0_36 = (((f_rnd_ex7_res_frac[7] ^ f_rnd_ex7_res_frac[6]) ^ f_rnd_ex7_res_frac[5]) ^ f_rnd_ex7_res_frac[4])
    _frt_data_parity_0_0_37 = (((_frt_data_parity_0_0_36 ^ f_rnd_ex7_res_frac[3]) ^ f_rnd_ex7_res_frac[2]) ^ f_rnd_ex7_res_frac[1])
    frt_data_parity_0_0 <= (_frt_data_parity_0_0_37 ^ f_rnd_ex7_res_frac[0])
    _frt_data_parity_1_1_38 = (((f_rnd_ex7_res_frac[15] ^ f_rnd_ex7_res_frac[14]) ^ f_rnd_ex7_res_frac[13]) ^ f_rnd_ex7_res_frac[12])
    _frt_data_parity_1_1_39 = (((_frt_data_parity_1_1_38 ^ f_rnd_ex7_res_frac[11]) ^ f_rnd_ex7_res_frac[10]) ^ f_rnd_ex7_res_frac[9])
    frt_data_parity_1_1 <= (_frt_data_parity_1_1_39 ^ f_rnd_ex7_res_frac[8])
    _frt_data_parity_2_2_40 = (((f_rnd_ex7_res_frac[23] ^ f_rnd_ex7_res_frac[22]) ^ f_rnd_ex7_res_frac[21]) ^ f_rnd_ex7_res_frac[20])
    _frt_data_parity_2_2_41 = (((_frt_data_parity_2_2_40 ^ f_rnd_ex7_res_frac[19]) ^ f_rnd_ex7_res_frac[18]) ^ f_rnd_ex7_res_frac[17])
    frt_data_parity_2_2 <= (_frt_data_parity_2_2_41 ^ f_rnd_ex7_res_frac[16])
    _frt_data_parity_3_3_42 = (((f_rnd_ex7_res_frac[31] ^ f_rnd_ex7_res_frac[30]) ^ f_rnd_ex7_res_frac[29]) ^ f_rnd_ex7_res_frac[28])
    _frt_data_parity_3_3_43 = (((_frt_data_parity_3_3_42 ^ f_rnd_ex7_res_frac[27]) ^ f_rnd_ex7_res_frac[26]) ^ f_rnd_ex7_res_frac[25])
    frt_data_parity_3_3 <= (_frt_data_parity_3_3_43 ^ f_rnd_ex7_res_frac[24])
    _frt_data_parity_4_4_44 = (((f_rnd_ex7_res_frac[39] ^ f_rnd_ex7_res_frac[38]) ^ f_rnd_ex7_res_frac[37]) ^ f_rnd_ex7_res_frac[36])
    _frt_data_parity_4_4_45 = (((_frt_data_parity_4_4_44 ^ f_rnd_ex7_res_frac[35]) ^ f_rnd_ex7_res_frac[34]) ^ f_rnd_ex7_res_frac[33])
    frt_data_parity_4_4 <= (_frt_data_parity_4_4_45 ^ f_rnd_ex7_res_frac[32])
    _frt_data_parity_5_5_46 = (((f_rnd_ex7_res_frac[47] ^ f_rnd_ex7_res_frac[46]) ^ f_rnd_ex7_res_frac[45]) ^ f_rnd_ex7_res_frac[44])
    _frt_data_parity_5_5_47 = (((_frt_data_parity_5_5_46 ^ f_rnd_ex7_res_frac[43]) ^ f_rnd_ex7_res_frac[42]) ^ f_rnd_ex7_res_frac[41])
    frt_data_parity_5_5 <= (_frt_data_parity_5_5_47 ^ f_rnd_ex7_res_frac[40])
    _frt_data_parity_6_6_48 = (((f_rnd_ex7_res_expo[3] ^ f_rnd_ex7_res_expo[2]) ^ f_rnd_ex7_res_expo[1]) ^ f_rnd_ex7_res_expo[0])
    _frt_data_parity_6_6_49 = (((_frt_data_parity_6_6_48 ^ f_rnd_ex7_res_frac[52]) ^ f_rnd_ex7_res_frac[51]) ^ f_rnd_ex7_res_frac[50])
    frt_data_parity_6_6 <= ((_frt_data_parity_6_6_49 ^ f_rnd_ex7_res_frac[49]) ^ f_rnd_ex7_res_frac[48])
    _frt_data_parity_7_7_50 = (((f_rnd_ex7_res_sign ^ f_rnd_ex7_res_expo[12]) ^ f_rnd_ex7_res_expo[11]) ^ f_rnd_ex7_res_expo[10])
    _frt_data_parity_7_7_51 = (((_frt_data_parity_7_7_50 ^ f_rnd_ex7_res_expo[9]) ^ f_rnd_ex7_res_expo[8]) ^ f_rnd_ex7_res_expo[7])
    frt_data_parity_7_7 <= (((_frt_data_parity_7_7_51 ^ f_rnd_ex7_res_expo[6]) ^ f_rnd_ex7_res_expo[5]) ^ f_rnd_ex7_res_expo[4])
    frt_data_parity <= cat(
      frt_data_parity_7_7, frt_data_parity_6_6, frt_data_parity_5_5, frt_data_parity_4_4,
      frt_data_parity_3_3, frt_data_parity_2_2, frt_data_parity_1_1, frt_data_parity_0_0
    )
    rf0_fra_addr_6_0 <= cat(lit(0, width: 1), f_dcd_rf0_fra)
    rf0_fra_addr <= cat(tilo, rf0_fra_addr_6_0)
    rf0_frb_addr_6_0 <= cat(lit(0, width: 1), f_dcd_rf0_frb)
    rf0_frb_addr <= cat(tilo, rf0_frb_addr_6_0)
    rf0_frc_addr_6_0 <= cat(lit(0, width: 1), f_dcd_rf0_frc)
    rf0_frc_addr <= cat(tilo, rf0_frc_addr_6_0)
    rf0_frs_addr_6_0 <= iu_fu_rf0_ldst_tag[6..0]
    rf0_frs_addr <= cat(tilo, rf0_frs_addr_6_0)
    lcb_mpw1_dc_b <= cat(lcbctrl_mpw1_dc_b, lit(0, width: 2))
    ex7_frt_data <= cat(f_rnd_ex7_res_sign, f_rnd_ex7_res_expo, f_rnd_ex7_res_frac)
    gptr_scan_out <= lit(0, width: 1)
  end
end
