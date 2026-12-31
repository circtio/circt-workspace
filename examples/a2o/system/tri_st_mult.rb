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
# //  Description:  XU Multiplier Top
# //
# //*****************************************************************************

# dev/verilog/trilib/tri_st_mult.v:37 (fixed configuration)
class TriStMult < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_st_mult"
  end

  input :clk
  input :rst
  input :vdd
  input :gnd
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :dec_mul_ex1_mul_recform
  input :dec_mul_ex1_mul_val
  input :dec_mul_ex1_mul_ord
  input :dec_mul_ex1_mul_ret
  input :dec_mul_ex1_mul_sign
  input :dec_mul_ex1_mul_size
  input :dec_mul_ex1_mul_imm
  input :dec_mul_ex1_xer_ov_update
  input :cp_flush
  input :ex1_spr_msr_cm
  input :byp_mul_ex2_rs1, width: 64
  input :byp_mul_ex2_rs2, width: 64
  input :byp_mul_ex2_abort
  input :byp_mul_ex2_xer, width: 10
  output :mul_byp_ex6_rt, width: 64
  output :mul_byp_ex6_xer, width: 10
  output :mul_byp_ex6_cr, width: 4
  output :mul_byp_ex5_abort
  output :mul_byp_ex5_ord_done
  output :mul_byp_ex5_done
  output :mul_spr_running

  wire :ex2_mulstage, width: 4
  wire :ex2_mulstage_shift, width: 4
  wire :ex3_ready_stage, width: 4
  wire :ex6_cmp0_eq
  wire :ex6_cmp0_gt
  wire :ex6_cmp0_lt
  wire :ex6_xer_ov
  wire :ex6_xer_so
  wire :ex6_xer_ov_gated
  wire :ex4_recycle_s, width: 69
  wire :ex4_recycle_c, width: 69
  wire :ex5_pp5_0s, width: 69
  wire :ex5_pp5_0c, width: 69
  wire :ex4_recyc_sh00
  wire :ex4_recyc_sh32
  wire :ex4_xtd
  wire :ex4_xtd_196_or
  wire :ex4_xtd_196_and
  wire :ex4_xtd_197_or
  wire :ex4_xtd_197_and
  wire :ex4_xtd_ge1
  wire :ex4_xtd_ge2
  wire :ex4_xtd_ge3
  wire :ex2_bs_sign
  wire :ex2_bd_sign
  wire :ex5_xi, width: 64
  wire :ex5_yi, width: 64
  wire :ex5_p, width: 64
  wire :ex5_g, width: 63
  wire :ex5_t, width: 63
  wire :ex5_res, width: 64
  wire :rslt_lo_act
  wire :ex5_ret_mulhw
  wire :ex5_ret_mullw
  wire :ex5_ret_mulli
  wire :ex5_ret_mulld
  wire :ex5_ret_mulldo
  wire :ex5_ret_mulhd
  wire :ex6_result, width: 64
  wire :ex5_all0_test, width: 64
  wire :ex5_all0_test_mid
  wire :ex5_all1_test, width: 64
  wire :ex5_all1_test_mid
  wire :ex5_all0
  wire :ex5_all1
  wire :ex5_all0_lo
  wire :ex5_all0_hi
  wire :ex5_all1_hi
  wire :ex6_sign_rt_cmp0
  wire :ex6_eq
  wire :ex5_cout_32
  wire :ex5_xi_b, width: 64
  wire :ex5_yi_b, width: 64
  wire :ex2_mulsrc0_act
  wire :ex2_mulsrc1_act
  wire :ex3_bs_lo, width: 32
  wire :ex3_bd_lo, width: 32
  wire :ex3_act
  wire :ex4_act
  wire :ex5_act
  wire :ex1_mul_val
  wire :ex6_rslt_hw, width: 64
  wire :ex6_rslt_ld_li, width: 64
  wire :ex6_rslt_ldo, width: 64
  wire :ex6_rslt_lw_hd, width: 64
  wire :ex2_spr_msr_cm_q
  wire :ex3_spr_msr_cm_q
  wire :ex4_spr_msr_cm_q
  wire :ex5_spr_msr_cm_q
  wire :ex2_mul_is_ord_q
  wire :ex3_mul_is_ord_q
  wire :ex4_mul_is_ord_q
  wire :ex5_mul_is_ord_q
  wire :ex3_xer_src_q, width: 10
  wire :ex4_xer_src_q, width: 10
  wire :ex5_xer_src_q, width: 10
  wire :ex6_xer_src_q, width: 10
  wire :ex2_mul_val_q
  wire :ex3_mulstage_d, width: 4
  wire :ex4_mulstage_d, width: 4
  wire :ex5_mulstage_d, width: 4
  wire :ex6_mulstage_d, width: 4
  wire :ex3_mulstage_q, width: 4
  wire :ex4_mulstage_q, width: 4
  wire :ex5_mulstage_q, width: 4
  wire :ex6_mulstage_q, width: 4
  wire :ex2_is_recform_q
  wire :ex3_is_recform_q
  wire :ex4_is_recform_q
  wire :ex5_is_recform_q
  wire :ex6_is_recform_q
  wire :ex2_retsel_q, width: 3
  wire :ex2_retsel_d, width: 3
  wire :ex3_retsel_q, width: 3
  wire :ex4_retsel_q, width: 3
  wire :ex5_retsel_q, width: 3
  wire :exx_mul_abort_d, width: 6
  wire :exx_mul_abort_q, width: 6
  wire :ex2_mul_size_q
  wire :ex2_mul_sign_q
  wire :ex4_mul_done_q
  wire :ex4_mul_done_d
  wire :ex5_mul_done_q
  wire :ex2_xer_ov_update_q
  wire :ex3_xer_ov_update_q
  wire :ex4_xer_ov_update_q
  wire :ex5_xer_ov_update_q
  wire :ex6_xer_ov_update_q
  wire :ex3_bs_lo_sign_q
  wire :ex3_bs_lo_sign_d
  wire :ex3_bd_lo_sign_q
  wire :ex3_bd_lo_sign_d
  wire :ex5_ci_q
  wire :ex5_ci_d
  wire :ex6_res_q, width: 64
  wire :ex6_all0_q
  wire :ex6_all1_q
  wire :ex6_all0_lo_q
  wire :ex6_all0_hi_q
  wire :ex6_all1_hi_q
  wire :carry_32_dly1_q
  wire :all0_lo_dly1_q
  wire :all0_lo_dly2_q
  wire :all0_lo_dly3_q
  wire :rslt_lo_q, width: 32
  wire :rslt_lo_d, width: 32
  wire :rslt_lo_dly_q, width: 32
  wire :rslt_lo_dly_d, width: 32
  wire :ex3_mulsrc_0_q, width: 64
  wire :ex2_mulsrc_0, width: 64
  wire :ex3_mulsrc_1_q, width: 64
  wire :ex2_mulsrc_1, width: 64
  wire :ex6_rslt_hw_q, width: 8
  wire :ex6_rslt_hw_d, width: 8
  wire :ex6_rslt_ld_li_q, width: 8
  wire :ex6_rslt_ld_li_d, width: 8
  wire :ex6_rslt_ldo_q, width: 8
  wire :ex6_rslt_ldo_d, width: 8
  wire :ex6_rslt_lw_hd_q, width: 8
  wire :ex6_rslt_lw_hd_d, width: 8
  wire :ex6_cmp0_sel_reshi_q
  wire :ex6_cmp0_sel_reshi_d
  wire :ex6_cmp0_sel_reslo_q
  wire :ex6_cmp0_sel_reslo_d
  wire :ex6_cmp0_sel_reslodly_q
  wire :ex6_cmp0_sel_reslodly_d
  wire :ex6_cmp0_sel_reslodly2_q
  wire :ex6_cmp0_sel_reslodly2_d
  wire :ex6_eq_sel_all0_b_q
  wire :ex6_eq_sel_all0_b_d
  wire :ex6_eq_sel_all0_hi_b_q
  wire :ex6_eq_sel_all0_hi_b_d
  wire :ex6_eq_sel_all0_lo_b_q
  wire :ex6_eq_sel_all0_lo_b_d
  wire :ex6_eq_sel_all0_lo1_b_q
  wire :ex6_eq_sel_all0_lo1_b_d
  wire :ex6_eq_sel_all0_lo2_b_q
  wire :ex6_eq_sel_all0_lo2_b_d
  wire :ex6_eq_sel_all0_lo3_b_q
  wire :ex6_eq_sel_all0_lo3_b_d
  wire :ex6_ret_mullw_q
  wire :ex6_ret_mulldo_q
  wire :ex6_cmp0_undef_q
  wire :ex6_cmp0_undef_d
  wire :cp_flush_q
  wire :ex2_mul_tid_q
  wire :ex3_mul_tid_q
  wire :ex4_mul_tid_q
  wire :ex5_mul_tid_q
  wire :rslt_lo_act_q
  wire :siv, width: 414
  wire :sov, width: 414
  wire :ex2_flush
  wire :ex3_flush
  wire :ex4_flush
  wire :ex5_flush
  wire :mcore_scan_in
  wire :mcore_ex4_recycle_c, width: 68
  wire :mcore_ex5_pp5_0c_out, width: 68
  wire :cla64ci_sum, width: 64
  wire :ex2_spr_msr_cm_latch_scin
  wire :ex3_spr_msr_cm_latch_scin
  wire :ex4_spr_msr_cm_latch_scin
  wire :ex5_spr_msr_cm_latch_scin
  wire :ex2_mul_is_ord_latch_scin
  wire :ex3_mul_is_ord_latch_scin
  wire :ex4_mul_is_ord_latch_scin
  wire :ex5_mul_is_ord_latch_scin
  wire :ex3_xer_src_latch_scin, width: 10
  wire :ex4_xer_src_latch_scin, width: 10
  wire :ex5_xer_src_latch_scin, width: 10
  wire :ex6_xer_src_latch_scin, width: 10
  wire :ex2_mul_val_latch_act
  wire :ex2_mul_val_latch_scin
  wire :ex3_mulstage_latch_act
  wire :ex3_mulstage_latch_scin, width: 4
  wire :ex4_mulstage_latch_act
  wire :ex4_mulstage_latch_scin, width: 4
  wire :ex5_mulstage_latch_act
  wire :ex5_mulstage_latch_scin, width: 4
  wire :ex6_mulstage_latch_act
  wire :ex6_mulstage_latch_scin, width: 4
  wire :ex2_retsel_latch_scin, width: 3
  wire :ex3_retsel_latch_scin, width: 3
  wire :ex4_retsel_latch_act
  wire :ex4_retsel_latch_scin, width: 3
  wire :ex5_retsel_latch_act
  wire :ex5_retsel_latch_scin, width: 3
  wire :exx_mul_abort_latch_act
  wire :exx_mul_abort_latch_scin, width: 6
  wire :ex4_mul_done_latch_act
  wire :ex4_mul_done_latch_scin
  wire :ex5_mul_done_latch_act
  wire :ex5_mul_done_latch_scin
  wire :ex2_is_recform_latch_scin
  wire :ex3_is_recform_latch_act
  wire :ex3_is_recform_latch_scin
  wire :ex4_is_recform_latch_act
  wire :ex4_is_recform_latch_scin
  wire :ex5_is_recform_latch_act
  wire :ex5_is_recform_latch_scin
  wire :ex6_is_recform_latch_act
  wire :ex6_is_recform_latch_scin
  wire :ex2_xer_ov_update_latch_scin
  wire :ex3_xer_ov_update_latch_act
  wire :ex3_xer_ov_update_latch_scin
  wire :ex4_xer_ov_update_latch_act
  wire :ex4_xer_ov_update_latch_scin
  wire :ex5_xer_ov_update_latch_act
  wire :ex5_xer_ov_update_latch_scin
  wire :ex6_xer_ov_update_latch_act
  wire :ex6_xer_ov_update_latch_scin
  wire :ex2_mul_size_latch_scin
  wire :ex2_mul_sign_latch_scin
  wire :ex3_bs_lo_sign_latch_act
  wire :ex3_bs_lo_sign_latch_scin
  wire :ex3_bd_lo_sign_latch_act
  wire :ex3_bd_lo_sign_latch_scin
  wire :ex6_all0_latch_act
  wire :ex6_all0_latch_scin
  wire :ex6_all1_latch_act
  wire :ex6_all1_latch_scin
  wire :ex6_all0_lo_latch_act
  wire :ex6_all0_lo_latch_scin
  wire :ex6_all0_hi_latch_act
  wire :ex6_all0_hi_latch_scin
  wire :ex6_all1_hi_latch_act
  wire :ex6_all1_hi_latch_scin
  wire :ex5_ci_latch_act
  wire :ex5_ci_latch_scin
  wire :ex6_res_latch_scin, width: 64
  wire :carry_32_dly1_latch_act
  wire :carry_32_dly1_latch_scin
  wire :all0_lo_dly1_latch_act
  wire :all0_lo_dly1_latch_scin
  wire :all0_lo_dly2_latch_act
  wire :all0_lo_dly2_latch_scin
  wire :all0_lo_dly3_latch_act
  wire :all0_lo_dly3_latch_scin
  wire :rslt_lo_latch_scin, width: 32
  wire :rslt_lo_dly_latch_scin, width: 32
  wire :ex3_mulsrc_0_latch_scin, width: 64
  wire :ex3_mulsrc_1_latch_scin, width: 64
  wire :ex6_rslt_hw_latch_scin, width: 8
  wire :ex6_rslt_ld_li_latch_scin, width: 8
  wire :ex6_rslt_ldo_latch_scin, width: 8
  wire :ex6_rslt_lw_hd_latch_scin, width: 8
  wire :ex6_cmp0_sel_reshi_latch_scin
  wire :ex6_cmp0_sel_reslo_latch_scin
  wire :ex6_cmp0_sel_reslodly_latch_scin
  wire :ex6_cmp0_sel_reslodly2_latch_scin
  wire :ex6_eq_sel_all0_b_latch_scin
  wire :ex6_eq_sel_all0_lo_b_latch_scin
  wire :ex6_eq_sel_all0_hi_b_latch_scin
  wire :ex6_eq_sel_all0_lo1_b_latch_scin
  wire :ex6_eq_sel_all0_lo2_b_latch_scin
  wire :ex6_eq_sel_all0_lo3_b_latch_scin
  wire :ex6_ret_mullw_latch_scin
  wire :ex6_ret_mulldo_latch_scin
  wire :ex6_cmp0_undef_latch_scin
  wire :cp_flush_latch_act
  wire :cp_flush_latch_scin
  wire :ex2_mul_tid_latch_act
  wire :ex2_mul_tid_latch_scin
  wire :ex3_mul_tid_latch_scin
  wire :ex4_mul_tid_latch_scin
  wire :ex5_mul_tid_latch_scin
  wire :rslt_lo_act_latch_act
  wire :rslt_lo_act_latch_scin
  wire :exx_mul_abort_d_0_0
  wire :exx_mul_abort_d_1_1
  wire :exx_mul_abort_d_2_2
  wire :exx_mul_abort_d_3_3
  wire :exx_mul_abort_d_4_4
  wire :ex4_recycle_s_66_0, width: 67
  wire :ex4_recycle_s_67_67
  wire :ex4_recycle_s_68_68
  wire :ex4_recycle_c_66_0, width: 67
  wire :ex4_recycle_c_67_67
  wire :ex4_recycle_c_68_68
  wire :ex6_rslt_hw_7_0, width: 8
  wire :ex6_rslt_hw_15_8, width: 8
  wire :ex6_rslt_hw_23_16, width: 8
  wire :ex6_rslt_hw_31_24, width: 8
  wire :ex6_rslt_hw_39_32, width: 8
  wire :ex6_rslt_hw_47_40, width: 8
  wire :ex6_rslt_hw_55_48, width: 8
  wire :ex6_rslt_hw_63_56, width: 8
  wire :ex6_rslt_ld_li_7_0, width: 8
  wire :ex6_rslt_ld_li_15_8, width: 8
  wire :ex6_rslt_ld_li_23_16, width: 8
  wire :ex6_rslt_ld_li_31_24, width: 8
  wire :ex6_rslt_ld_li_39_32, width: 8
  wire :ex6_rslt_ld_li_47_40, width: 8
  wire :ex6_rslt_ld_li_55_48, width: 8
  wire :ex6_rslt_ld_li_63_56, width: 8
  wire :ex6_rslt_ldo_7_0, width: 8
  wire :ex6_rslt_ldo_15_8, width: 8
  wire :ex6_rslt_ldo_23_16, width: 8
  wire :ex6_rslt_ldo_31_24, width: 8
  wire :ex6_rslt_ldo_39_32, width: 8
  wire :ex6_rslt_ldo_47_40, width: 8
  wire :ex6_rslt_ldo_55_48, width: 8
  wire :ex6_rslt_ldo_63_56, width: 8
  wire :ex6_rslt_lw_hd_7_0, width: 8
  wire :ex6_rslt_lw_hd_15_8, width: 8
  wire :ex6_rslt_lw_hd_23_16, width: 8
  wire :ex6_rslt_lw_hd_31_24, width: 8
  wire :ex6_rslt_lw_hd_39_32, width: 8
  wire :ex6_rslt_lw_hd_47_40, width: 8
  wire :ex6_rslt_lw_hd_55_48, width: 8
  wire :ex6_rslt_lw_hd_63_56, width: 8
  wire :ex5_all0_test_0_0
  wire :ex5_all0_test_63_1, width: 63
  wire :ex5_all1_test_0_0
  wire :ex5_all1_test_63_1, width: 63
  wire :ex3_ready_stage_0_0
  wire :ex3_ready_stage_1_1
  wire :ex3_ready_stage_2_2
  wire :ex3_ready_stage_3_3

  instance :mcore, TriStMultCore
  port :clk => [:mcore, :clk]
  port :rst => [:mcore, :rst]
  port :vdd => [:mcore, :vdd]
  port :gnd => [:mcore, :gnd]
  port :delay_lclkr_dc => [:mcore, :delay_lclkr_dc]
  port :mpw1_dc_b => [:mcore, :mpw1_dc_b]
  port :mpw2_dc_b => [:mcore, :mpw2_dc_b]
  port :func_sl_force => [:mcore, :func_sl_force]
  port :func_sl_thold_0_b => [:mcore, :func_sl_thold_0_b]
  port :sg_0 => [:mcore, :sg_0]
  port :mcore_scan_in => [:mcore, :scan_in]
  port :ex3_act => [:mcore, :ex3_act]
  port :ex4_act => [:mcore, :ex4_act]
  port :ex3_bs_lo_sign_q => [:mcore, :ex3_bs_lo_sign]
  port :ex3_bd_lo_sign_q => [:mcore, :ex3_bd_lo_sign]
  port :ex3_bd_lo => [:mcore, :ex3_bd_lo]
  port :ex3_bs_lo => [:mcore, :ex3_bs_lo]
  port :ex4_recycle_s => [:mcore, :ex4_recycle_s]
  port :mcore_ex4_recycle_c => [:mcore, :ex4_recycle_c]
  port [:mcore, :ex5_pp5_0s_out] => :ex5_pp5_0s
  port [:mcore, :ex5_pp5_0c_out] => :mcore_ex5_pp5_0c_out

  instance :cla64ci, TriStAdd
  port :ex5_xi_b => [:cla64ci, :x_b]
  port :ex5_yi_b => [:cla64ci, :y_b]
  port :ex5_ci_q => [:cla64ci, :ci]
  port [:cla64ci, :sum] => :cla64ci_sum
  port [:cla64ci, :cout_32] => :ex5_cout_32

  instance :ex2_spr_msr_cm_latch, TriRlmlatchP
  port :vdd => [:ex2_spr_msr_cm_latch, :vd]
  port :gnd => [:ex2_spr_msr_cm_latch, :gd]
  port :clk => [:ex2_spr_msr_cm_latch, :clk]
  port :rst => [:ex2_spr_msr_cm_latch, :rst]
  port :ex1_mul_val => [:ex2_spr_msr_cm_latch, :act]
  port :func_sl_force => [:ex2_spr_msr_cm_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_spr_msr_cm_latch, :thold_b]
  port :d_mode_dc => [:ex2_spr_msr_cm_latch, :d_mode]
  port :sg_0 => [:ex2_spr_msr_cm_latch, :sg]
  port :delay_lclkr_dc => [:ex2_spr_msr_cm_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_spr_msr_cm_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_spr_msr_cm_latch, :mpw2_b]
  port :ex2_spr_msr_cm_latch_scin => [:ex2_spr_msr_cm_latch, :scin]
  port :ex1_spr_msr_cm => [:ex2_spr_msr_cm_latch, :din]
  port [:ex2_spr_msr_cm_latch, :dout] => :ex2_spr_msr_cm_q

  instance :ex3_spr_msr_cm_latch, TriRlmlatchP
  port :vdd => [:ex3_spr_msr_cm_latch, :vd]
  port :gnd => [:ex3_spr_msr_cm_latch, :gd]
  port :clk => [:ex3_spr_msr_cm_latch, :clk]
  port :rst => [:ex3_spr_msr_cm_latch, :rst]
  port :ex2_mul_val_q => [:ex3_spr_msr_cm_latch, :act]
  port :func_sl_force => [:ex3_spr_msr_cm_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_spr_msr_cm_latch, :thold_b]
  port :d_mode_dc => [:ex3_spr_msr_cm_latch, :d_mode]
  port :sg_0 => [:ex3_spr_msr_cm_latch, :sg]
  port :delay_lclkr_dc => [:ex3_spr_msr_cm_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_spr_msr_cm_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_spr_msr_cm_latch, :mpw2_b]
  port :ex3_spr_msr_cm_latch_scin => [:ex3_spr_msr_cm_latch, :scin]
  port :ex2_spr_msr_cm_q => [:ex3_spr_msr_cm_latch, :din]
  port [:ex3_spr_msr_cm_latch, :dout] => :ex3_spr_msr_cm_q

  instance :ex4_spr_msr_cm_latch, TriRlmlatchP
  port :vdd => [:ex4_spr_msr_cm_latch, :vd]
  port :gnd => [:ex4_spr_msr_cm_latch, :gd]
  port :clk => [:ex4_spr_msr_cm_latch, :clk]
  port :rst => [:ex4_spr_msr_cm_latch, :rst]
  port :ex3_act => [:ex4_spr_msr_cm_latch, :act]
  port :func_sl_force => [:ex4_spr_msr_cm_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_spr_msr_cm_latch, :thold_b]
  port :d_mode_dc => [:ex4_spr_msr_cm_latch, :d_mode]
  port :sg_0 => [:ex4_spr_msr_cm_latch, :sg]
  port :delay_lclkr_dc => [:ex4_spr_msr_cm_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_spr_msr_cm_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_spr_msr_cm_latch, :mpw2_b]
  port :ex4_spr_msr_cm_latch_scin => [:ex4_spr_msr_cm_latch, :scin]
  port :ex3_spr_msr_cm_q => [:ex4_spr_msr_cm_latch, :din]
  port [:ex4_spr_msr_cm_latch, :dout] => :ex4_spr_msr_cm_q

  instance :ex5_spr_msr_cm_latch, TriRlmlatchP
  port :vdd => [:ex5_spr_msr_cm_latch, :vd]
  port :gnd => [:ex5_spr_msr_cm_latch, :gd]
  port :clk => [:ex5_spr_msr_cm_latch, :clk]
  port :rst => [:ex5_spr_msr_cm_latch, :rst]
  port :ex4_act => [:ex5_spr_msr_cm_latch, :act]
  port :func_sl_force => [:ex5_spr_msr_cm_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_spr_msr_cm_latch, :thold_b]
  port :d_mode_dc => [:ex5_spr_msr_cm_latch, :d_mode]
  port :sg_0 => [:ex5_spr_msr_cm_latch, :sg]
  port :delay_lclkr_dc => [:ex5_spr_msr_cm_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_spr_msr_cm_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_spr_msr_cm_latch, :mpw2_b]
  port :ex5_spr_msr_cm_latch_scin => [:ex5_spr_msr_cm_latch, :scin]
  port :ex4_spr_msr_cm_q => [:ex5_spr_msr_cm_latch, :din]
  port [:ex5_spr_msr_cm_latch, :dout] => :ex5_spr_msr_cm_q

  instance :ex2_mul_is_ord_latch, TriRlmlatchP
  port :vdd => [:ex2_mul_is_ord_latch, :vd]
  port :gnd => [:ex2_mul_is_ord_latch, :gd]
  port :clk => [:ex2_mul_is_ord_latch, :clk]
  port :rst => [:ex2_mul_is_ord_latch, :rst]
  port :ex1_mul_val => [:ex2_mul_is_ord_latch, :act]
  port :func_sl_force => [:ex2_mul_is_ord_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mul_is_ord_latch, :thold_b]
  port :d_mode_dc => [:ex2_mul_is_ord_latch, :d_mode]
  port :sg_0 => [:ex2_mul_is_ord_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mul_is_ord_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mul_is_ord_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mul_is_ord_latch, :mpw2_b]
  port :ex2_mul_is_ord_latch_scin => [:ex2_mul_is_ord_latch, :scin]
  port :dec_mul_ex1_mul_ord => [:ex2_mul_is_ord_latch, :din]
  port [:ex2_mul_is_ord_latch, :dout] => :ex2_mul_is_ord_q

  instance :ex3_mul_is_ord_latch, TriRlmlatchP
  port :vdd => [:ex3_mul_is_ord_latch, :vd]
  port :gnd => [:ex3_mul_is_ord_latch, :gd]
  port :clk => [:ex3_mul_is_ord_latch, :clk]
  port :rst => [:ex3_mul_is_ord_latch, :rst]
  port :ex2_mul_val_q => [:ex3_mul_is_ord_latch, :act]
  port :func_sl_force => [:ex3_mul_is_ord_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mul_is_ord_latch, :thold_b]
  port :d_mode_dc => [:ex3_mul_is_ord_latch, :d_mode]
  port :sg_0 => [:ex3_mul_is_ord_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mul_is_ord_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mul_is_ord_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mul_is_ord_latch, :mpw2_b]
  port :ex3_mul_is_ord_latch_scin => [:ex3_mul_is_ord_latch, :scin]
  port :ex2_mul_is_ord_q => [:ex3_mul_is_ord_latch, :din]
  port [:ex3_mul_is_ord_latch, :dout] => :ex3_mul_is_ord_q

  instance :ex4_mul_is_ord_latch, TriRlmlatchP
  port :vdd => [:ex4_mul_is_ord_latch, :vd]
  port :gnd => [:ex4_mul_is_ord_latch, :gd]
  port :clk => [:ex4_mul_is_ord_latch, :clk]
  port :rst => [:ex4_mul_is_ord_latch, :rst]
  port :ex3_act => [:ex4_mul_is_ord_latch, :act]
  port :func_sl_force => [:ex4_mul_is_ord_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_mul_is_ord_latch, :thold_b]
  port :d_mode_dc => [:ex4_mul_is_ord_latch, :d_mode]
  port :sg_0 => [:ex4_mul_is_ord_latch, :sg]
  port :delay_lclkr_dc => [:ex4_mul_is_ord_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mul_is_ord_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mul_is_ord_latch, :mpw2_b]
  port :ex4_mul_is_ord_latch_scin => [:ex4_mul_is_ord_latch, :scin]
  port :ex3_mul_is_ord_q => [:ex4_mul_is_ord_latch, :din]
  port [:ex4_mul_is_ord_latch, :dout] => :ex4_mul_is_ord_q

  instance :ex5_mul_is_ord_latch, TriRlmlatchP
  port :vdd => [:ex5_mul_is_ord_latch, :vd]
  port :gnd => [:ex5_mul_is_ord_latch, :gd]
  port :clk => [:ex5_mul_is_ord_latch, :clk]
  port :rst => [:ex5_mul_is_ord_latch, :rst]
  port :ex4_act => [:ex5_mul_is_ord_latch, :act]
  port :func_sl_force => [:ex5_mul_is_ord_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_mul_is_ord_latch, :thold_b]
  port :d_mode_dc => [:ex5_mul_is_ord_latch, :d_mode]
  port :sg_0 => [:ex5_mul_is_ord_latch, :sg]
  port :delay_lclkr_dc => [:ex5_mul_is_ord_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_mul_is_ord_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_mul_is_ord_latch, :mpw2_b]
  port :ex5_mul_is_ord_latch_scin => [:ex5_mul_is_ord_latch, :scin]
  port :ex4_mul_is_ord_q => [:ex5_mul_is_ord_latch, :din]
  port [:ex5_mul_is_ord_latch, :dout] => :ex5_mul_is_ord_q

  instance :ex3_xer_src_latch, TriRlmregP15
  port :vdd => [:ex3_xer_src_latch, :vd]
  port :gnd => [:ex3_xer_src_latch, :gd]
  port :clk => [:ex3_xer_src_latch, :clk]
  port :rst => [:ex3_xer_src_latch, :rst]
  port :ex2_mul_val_q => [:ex3_xer_src_latch, :act]
  port :func_sl_force => [:ex3_xer_src_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_xer_src_latch, :thold_b]
  port :d_mode_dc => [:ex3_xer_src_latch, :d_mode]
  port :sg_0 => [:ex3_xer_src_latch, :sg]
  port :delay_lclkr_dc => [:ex3_xer_src_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_xer_src_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_xer_src_latch, :mpw2_b]
  port :ex3_xer_src_latch_scin => [:ex3_xer_src_latch, :scin]
  port :byp_mul_ex2_xer => [:ex3_xer_src_latch, :din]
  port [:ex3_xer_src_latch, :dout] => :ex3_xer_src_q

  instance :ex4_xer_src_latch, TriRlmregP15
  port :vdd => [:ex4_xer_src_latch, :vd]
  port :gnd => [:ex4_xer_src_latch, :gd]
  port :clk => [:ex4_xer_src_latch, :clk]
  port :rst => [:ex4_xer_src_latch, :rst]
  port :ex3_act => [:ex4_xer_src_latch, :act]
  port :func_sl_force => [:ex4_xer_src_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_xer_src_latch, :thold_b]
  port :d_mode_dc => [:ex4_xer_src_latch, :d_mode]
  port :sg_0 => [:ex4_xer_src_latch, :sg]
  port :delay_lclkr_dc => [:ex4_xer_src_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_xer_src_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_xer_src_latch, :mpw2_b]
  port :ex4_xer_src_latch_scin => [:ex4_xer_src_latch, :scin]
  port :ex3_xer_src_q => [:ex4_xer_src_latch, :din]
  port [:ex4_xer_src_latch, :dout] => :ex4_xer_src_q

  instance :ex5_xer_src_latch, TriRlmregP15
  port :vdd => [:ex5_xer_src_latch, :vd]
  port :gnd => [:ex5_xer_src_latch, :gd]
  port :clk => [:ex5_xer_src_latch, :clk]
  port :rst => [:ex5_xer_src_latch, :rst]
  port :ex4_act => [:ex5_xer_src_latch, :act]
  port :func_sl_force => [:ex5_xer_src_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_xer_src_latch, :thold_b]
  port :d_mode_dc => [:ex5_xer_src_latch, :d_mode]
  port :sg_0 => [:ex5_xer_src_latch, :sg]
  port :delay_lclkr_dc => [:ex5_xer_src_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_xer_src_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_xer_src_latch, :mpw2_b]
  port :ex5_xer_src_latch_scin => [:ex5_xer_src_latch, :scin]
  port :ex4_xer_src_q => [:ex5_xer_src_latch, :din]
  port [:ex5_xer_src_latch, :dout] => :ex5_xer_src_q

  instance :ex6_xer_src_latch, TriRlmregP15
  port :vdd => [:ex6_xer_src_latch, :vd]
  port :gnd => [:ex6_xer_src_latch, :gd]
  port :clk => [:ex6_xer_src_latch, :clk]
  port :rst => [:ex6_xer_src_latch, :rst]
  port :ex5_act => [:ex6_xer_src_latch, :act]
  port :func_sl_force => [:ex6_xer_src_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_xer_src_latch, :thold_b]
  port :d_mode_dc => [:ex6_xer_src_latch, :d_mode]
  port :sg_0 => [:ex6_xer_src_latch, :sg]
  port :delay_lclkr_dc => [:ex6_xer_src_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_xer_src_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_xer_src_latch, :mpw2_b]
  port :ex6_xer_src_latch_scin => [:ex6_xer_src_latch, :scin]
  port :ex5_xer_src_q => [:ex6_xer_src_latch, :din]
  port [:ex6_xer_src_latch, :dout] => :ex6_xer_src_q

  instance :ex2_mul_val_latch, TriRlmlatchP
  port :vdd => [:ex2_mul_val_latch, :vd]
  port :gnd => [:ex2_mul_val_latch, :gd]
  port :clk => [:ex2_mul_val_latch, :clk]
  port :rst => [:ex2_mul_val_latch, :rst]
  port :ex2_mul_val_latch_act => [:ex2_mul_val_latch, :act]
  port :func_sl_force => [:ex2_mul_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mul_val_latch, :thold_b]
  port :d_mode_dc => [:ex2_mul_val_latch, :d_mode]
  port :sg_0 => [:ex2_mul_val_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mul_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mul_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mul_val_latch, :mpw2_b]
  port :ex2_mul_val_latch_scin => [:ex2_mul_val_latch, :scin]
  port :ex1_mul_val => [:ex2_mul_val_latch, :din]
  port [:ex2_mul_val_latch, :dout] => :ex2_mul_val_q

  instance :ex3_mulstage_latch, TriRlmregP14
  port :vdd => [:ex3_mulstage_latch, :vd]
  port :gnd => [:ex3_mulstage_latch, :gd]
  port :clk => [:ex3_mulstage_latch, :clk]
  port :rst => [:ex3_mulstage_latch, :rst]
  port :ex3_mulstage_latch_act => [:ex3_mulstage_latch, :act]
  port :func_sl_force => [:ex3_mulstage_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mulstage_latch, :thold_b]
  port :d_mode_dc => [:ex3_mulstage_latch, :d_mode]
  port :sg_0 => [:ex3_mulstage_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mulstage_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mulstage_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mulstage_latch, :mpw2_b]
  port :ex3_mulstage_latch_scin => [:ex3_mulstage_latch, :scin]
  port :ex3_mulstage_d => [:ex3_mulstage_latch, :din]
  port [:ex3_mulstage_latch, :dout] => :ex3_mulstage_q

  instance :ex4_mulstage_latch, TriRlmregP14
  port :vdd => [:ex4_mulstage_latch, :vd]
  port :gnd => [:ex4_mulstage_latch, :gd]
  port :clk => [:ex4_mulstage_latch, :clk]
  port :rst => [:ex4_mulstage_latch, :rst]
  port :ex4_mulstage_latch_act => [:ex4_mulstage_latch, :act]
  port :func_sl_force => [:ex4_mulstage_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_mulstage_latch, :thold_b]
  port :d_mode_dc => [:ex4_mulstage_latch, :d_mode]
  port :sg_0 => [:ex4_mulstage_latch, :sg]
  port :delay_lclkr_dc => [:ex4_mulstage_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mulstage_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mulstage_latch, :mpw2_b]
  port :ex4_mulstage_latch_scin => [:ex4_mulstage_latch, :scin]
  port :ex4_mulstage_d => [:ex4_mulstage_latch, :din]
  port [:ex4_mulstage_latch, :dout] => :ex4_mulstage_q

  instance :ex5_mulstage_latch, TriRlmregP14
  port :vdd => [:ex5_mulstage_latch, :vd]
  port :gnd => [:ex5_mulstage_latch, :gd]
  port :clk => [:ex5_mulstage_latch, :clk]
  port :rst => [:ex5_mulstage_latch, :rst]
  port :ex5_mulstage_latch_act => [:ex5_mulstage_latch, :act]
  port :func_sl_force => [:ex5_mulstage_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_mulstage_latch, :thold_b]
  port :d_mode_dc => [:ex5_mulstage_latch, :d_mode]
  port :sg_0 => [:ex5_mulstage_latch, :sg]
  port :delay_lclkr_dc => [:ex5_mulstage_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_mulstage_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_mulstage_latch, :mpw2_b]
  port :ex5_mulstage_latch_scin => [:ex5_mulstage_latch, :scin]
  port :ex5_mulstage_d => [:ex5_mulstage_latch, :din]
  port [:ex5_mulstage_latch, :dout] => :ex5_mulstage_q

  instance :ex6_mulstage_latch, TriRlmregP14
  port :vdd => [:ex6_mulstage_latch, :vd]
  port :gnd => [:ex6_mulstage_latch, :gd]
  port :clk => [:ex6_mulstage_latch, :clk]
  port :rst => [:ex6_mulstage_latch, :rst]
  port :ex6_mulstage_latch_act => [:ex6_mulstage_latch, :act]
  port :func_sl_force => [:ex6_mulstage_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_mulstage_latch, :thold_b]
  port :d_mode_dc => [:ex6_mulstage_latch, :d_mode]
  port :sg_0 => [:ex6_mulstage_latch, :sg]
  port :delay_lclkr_dc => [:ex6_mulstage_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_mulstage_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_mulstage_latch, :mpw2_b]
  port :ex6_mulstage_latch_scin => [:ex6_mulstage_latch, :scin]
  port :ex6_mulstage_d => [:ex6_mulstage_latch, :din]
  port [:ex6_mulstage_latch, :dout] => :ex6_mulstage_q

  instance :ex2_retsel_latch, TriRlmregP22
  port :vdd => [:ex2_retsel_latch, :vd]
  port :gnd => [:ex2_retsel_latch, :gd]
  port :clk => [:ex2_retsel_latch, :clk]
  port :rst => [:ex2_retsel_latch, :rst]
  port :ex1_mul_val => [:ex2_retsel_latch, :act]
  port :func_sl_force => [:ex2_retsel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_retsel_latch, :thold_b]
  port :d_mode_dc => [:ex2_retsel_latch, :d_mode]
  port :sg_0 => [:ex2_retsel_latch, :sg]
  port :delay_lclkr_dc => [:ex2_retsel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_retsel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_retsel_latch, :mpw2_b]
  port :ex2_retsel_latch_scin => [:ex2_retsel_latch, :scin]
  port :ex2_retsel_d => [:ex2_retsel_latch, :din]
  port [:ex2_retsel_latch, :dout] => :ex2_retsel_q

  instance :ex3_retsel_latch, TriRlmregP22
  port :vdd => [:ex3_retsel_latch, :vd]
  port :gnd => [:ex3_retsel_latch, :gd]
  port :clk => [:ex3_retsel_latch, :clk]
  port :rst => [:ex3_retsel_latch, :rst]
  port :ex2_mul_val_q => [:ex3_retsel_latch, :act]
  port :func_sl_force => [:ex3_retsel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_retsel_latch, :thold_b]
  port :d_mode_dc => [:ex3_retsel_latch, :d_mode]
  port :sg_0 => [:ex3_retsel_latch, :sg]
  port :delay_lclkr_dc => [:ex3_retsel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_retsel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_retsel_latch, :mpw2_b]
  port :ex3_retsel_latch_scin => [:ex3_retsel_latch, :scin]
  port :ex2_retsel_q => [:ex3_retsel_latch, :din]
  port [:ex3_retsel_latch, :dout] => :ex3_retsel_q

  instance :ex4_retsel_latch, TriRlmregP22
  port :vdd => [:ex4_retsel_latch, :vd]
  port :gnd => [:ex4_retsel_latch, :gd]
  port :clk => [:ex4_retsel_latch, :clk]
  port :rst => [:ex4_retsel_latch, :rst]
  port :ex4_retsel_latch_act => [:ex4_retsel_latch, :act]
  port :func_sl_force => [:ex4_retsel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_retsel_latch, :thold_b]
  port :d_mode_dc => [:ex4_retsel_latch, :d_mode]
  port :sg_0 => [:ex4_retsel_latch, :sg]
  port :delay_lclkr_dc => [:ex4_retsel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_retsel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_retsel_latch, :mpw2_b]
  port :ex4_retsel_latch_scin => [:ex4_retsel_latch, :scin]
  port :ex3_retsel_q => [:ex4_retsel_latch, :din]
  port [:ex4_retsel_latch, :dout] => :ex4_retsel_q

  instance :ex5_retsel_latch, TriRlmregP22
  port :vdd => [:ex5_retsel_latch, :vd]
  port :gnd => [:ex5_retsel_latch, :gd]
  port :clk => [:ex5_retsel_latch, :clk]
  port :rst => [:ex5_retsel_latch, :rst]
  port :ex5_retsel_latch_act => [:ex5_retsel_latch, :act]
  port :func_sl_force => [:ex5_retsel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_retsel_latch, :thold_b]
  port :d_mode_dc => [:ex5_retsel_latch, :d_mode]
  port :sg_0 => [:ex5_retsel_latch, :sg]
  port :delay_lclkr_dc => [:ex5_retsel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_retsel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_retsel_latch, :mpw2_b]
  port :ex5_retsel_latch_scin => [:ex5_retsel_latch, :scin]
  port :ex4_retsel_q => [:ex5_retsel_latch, :din]
  port [:ex5_retsel_latch, :dout] => :ex5_retsel_q

  instance :exx_mul_abort_latch, TriRlmregP3
  port :vdd => [:exx_mul_abort_latch, :vd]
  port :gnd => [:exx_mul_abort_latch, :gd]
  port :clk => [:exx_mul_abort_latch, :clk]
  port :rst => [:exx_mul_abort_latch, :rst]
  port :exx_mul_abort_latch_act => [:exx_mul_abort_latch, :act]
  port :func_sl_force => [:exx_mul_abort_latch, :force_t]
  port :func_sl_thold_0_b => [:exx_mul_abort_latch, :thold_b]
  port :d_mode_dc => [:exx_mul_abort_latch, :d_mode]
  port :sg_0 => [:exx_mul_abort_latch, :sg]
  port :delay_lclkr_dc => [:exx_mul_abort_latch, :delay_lclkr]
  port :mpw1_dc_b => [:exx_mul_abort_latch, :mpw1_b]
  port :mpw2_dc_b => [:exx_mul_abort_latch, :mpw2_b]
  port :exx_mul_abort_latch_scin => [:exx_mul_abort_latch, :scin]
  port :exx_mul_abort_d => [:exx_mul_abort_latch, :din]
  port [:exx_mul_abort_latch, :dout] => :exx_mul_abort_q

  instance :ex4_mul_done_latch, TriRlmlatchP
  port :vdd => [:ex4_mul_done_latch, :vd]
  port :gnd => [:ex4_mul_done_latch, :gd]
  port :clk => [:ex4_mul_done_latch, :clk]
  port :rst => [:ex4_mul_done_latch, :rst]
  port :ex4_mul_done_latch_act => [:ex4_mul_done_latch, :act]
  port :func_sl_force => [:ex4_mul_done_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_mul_done_latch, :thold_b]
  port :d_mode_dc => [:ex4_mul_done_latch, :d_mode]
  port :sg_0 => [:ex4_mul_done_latch, :sg]
  port :delay_lclkr_dc => [:ex4_mul_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mul_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mul_done_latch, :mpw2_b]
  port :ex4_mul_done_latch_scin => [:ex4_mul_done_latch, :scin]
  port :ex4_mul_done_d => [:ex4_mul_done_latch, :din]
  port [:ex4_mul_done_latch, :dout] => :ex4_mul_done_q

  instance :ex5_mul_done_latch, TriRlmlatchP
  port :vdd => [:ex5_mul_done_latch, :vd]
  port :gnd => [:ex5_mul_done_latch, :gd]
  port :clk => [:ex5_mul_done_latch, :clk]
  port :rst => [:ex5_mul_done_latch, :rst]
  port :ex5_mul_done_latch_act => [:ex5_mul_done_latch, :act]
  port :func_sl_force => [:ex5_mul_done_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_mul_done_latch, :thold_b]
  port :d_mode_dc => [:ex5_mul_done_latch, :d_mode]
  port :sg_0 => [:ex5_mul_done_latch, :sg]
  port :delay_lclkr_dc => [:ex5_mul_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_mul_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_mul_done_latch, :mpw2_b]
  port :ex5_mul_done_latch_scin => [:ex5_mul_done_latch, :scin]
  port :ex4_mul_done_q => [:ex5_mul_done_latch, :din]
  port [:ex5_mul_done_latch, :dout] => :ex5_mul_done_q

  instance :ex2_is_recform_latch, TriRlmlatchP
  port :vdd => [:ex2_is_recform_latch, :vd]
  port :gnd => [:ex2_is_recform_latch, :gd]
  port :clk => [:ex2_is_recform_latch, :clk]
  port :rst => [:ex2_is_recform_latch, :rst]
  port :ex1_mul_val => [:ex2_is_recform_latch, :act]
  port :func_sl_force => [:ex2_is_recform_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_recform_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_recform_latch, :d_mode]
  port :sg_0 => [:ex2_is_recform_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_recform_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_recform_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_recform_latch, :mpw2_b]
  port :ex2_is_recform_latch_scin => [:ex2_is_recform_latch, :scin]
  port :dec_mul_ex1_mul_recform => [:ex2_is_recform_latch, :din]
  port [:ex2_is_recform_latch, :dout] => :ex2_is_recform_q

  instance :ex3_is_recform_latch, TriRlmlatchP
  port :vdd => [:ex3_is_recform_latch, :vd]
  port :gnd => [:ex3_is_recform_latch, :gd]
  port :clk => [:ex3_is_recform_latch, :clk]
  port :rst => [:ex3_is_recform_latch, :rst]
  port :ex3_is_recform_latch_act => [:ex3_is_recform_latch, :act]
  port :func_sl_force => [:ex3_is_recform_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_recform_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_recform_latch, :d_mode]
  port :sg_0 => [:ex3_is_recform_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_recform_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_recform_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_recform_latch, :mpw2_b]
  port :ex3_is_recform_latch_scin => [:ex3_is_recform_latch, :scin]
  port :ex2_is_recform_q => [:ex3_is_recform_latch, :din]
  port [:ex3_is_recform_latch, :dout] => :ex3_is_recform_q

  instance :ex4_is_recform_latch, TriRlmlatchP
  port :vdd => [:ex4_is_recform_latch, :vd]
  port :gnd => [:ex4_is_recform_latch, :gd]
  port :clk => [:ex4_is_recform_latch, :clk]
  port :rst => [:ex4_is_recform_latch, :rst]
  port :ex4_is_recform_latch_act => [:ex4_is_recform_latch, :act]
  port :func_sl_force => [:ex4_is_recform_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_is_recform_latch, :thold_b]
  port :d_mode_dc => [:ex4_is_recform_latch, :d_mode]
  port :sg_0 => [:ex4_is_recform_latch, :sg]
  port :delay_lclkr_dc => [:ex4_is_recform_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_is_recform_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_is_recform_latch, :mpw2_b]
  port :ex4_is_recform_latch_scin => [:ex4_is_recform_latch, :scin]
  port :ex3_is_recform_q => [:ex4_is_recform_latch, :din]
  port [:ex4_is_recform_latch, :dout] => :ex4_is_recform_q

  instance :ex5_is_recform_latch, TriRlmlatchP
  port :vdd => [:ex5_is_recform_latch, :vd]
  port :gnd => [:ex5_is_recform_latch, :gd]
  port :clk => [:ex5_is_recform_latch, :clk]
  port :rst => [:ex5_is_recform_latch, :rst]
  port :ex5_is_recform_latch_act => [:ex5_is_recform_latch, :act]
  port :func_sl_force => [:ex5_is_recform_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_is_recform_latch, :thold_b]
  port :d_mode_dc => [:ex5_is_recform_latch, :d_mode]
  port :sg_0 => [:ex5_is_recform_latch, :sg]
  port :delay_lclkr_dc => [:ex5_is_recform_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_is_recform_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_is_recform_latch, :mpw2_b]
  port :ex5_is_recform_latch_scin => [:ex5_is_recform_latch, :scin]
  port :ex4_is_recform_q => [:ex5_is_recform_latch, :din]
  port [:ex5_is_recform_latch, :dout] => :ex5_is_recform_q

  instance :ex6_is_recform_latch, TriRlmlatchP
  port :vdd => [:ex6_is_recform_latch, :vd]
  port :gnd => [:ex6_is_recform_latch, :gd]
  port :clk => [:ex6_is_recform_latch, :clk]
  port :rst => [:ex6_is_recform_latch, :rst]
  port :ex6_is_recform_latch_act => [:ex6_is_recform_latch, :act]
  port :func_sl_force => [:ex6_is_recform_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_is_recform_latch, :thold_b]
  port :d_mode_dc => [:ex6_is_recform_latch, :d_mode]
  port :sg_0 => [:ex6_is_recform_latch, :sg]
  port :delay_lclkr_dc => [:ex6_is_recform_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_is_recform_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_is_recform_latch, :mpw2_b]
  port :ex6_is_recform_latch_scin => [:ex6_is_recform_latch, :scin]
  port :ex5_is_recform_q => [:ex6_is_recform_latch, :din]
  port [:ex6_is_recform_latch, :dout] => :ex6_is_recform_q

  instance :ex2_xer_ov_update_latch, TriRlmlatchP
  port :vdd => [:ex2_xer_ov_update_latch, :vd]
  port :gnd => [:ex2_xer_ov_update_latch, :gd]
  port :clk => [:ex2_xer_ov_update_latch, :clk]
  port :rst => [:ex2_xer_ov_update_latch, :rst]
  port :ex1_mul_val => [:ex2_xer_ov_update_latch, :act]
  port :func_sl_force => [:ex2_xer_ov_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_xer_ov_update_latch, :thold_b]
  port :d_mode_dc => [:ex2_xer_ov_update_latch, :d_mode]
  port :sg_0 => [:ex2_xer_ov_update_latch, :sg]
  port :delay_lclkr_dc => [:ex2_xer_ov_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_xer_ov_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_xer_ov_update_latch, :mpw2_b]
  port :ex2_xer_ov_update_latch_scin => [:ex2_xer_ov_update_latch, :scin]
  port :dec_mul_ex1_xer_ov_update => [:ex2_xer_ov_update_latch, :din]
  port [:ex2_xer_ov_update_latch, :dout] => :ex2_xer_ov_update_q

  instance :ex3_xer_ov_update_latch, TriRlmlatchP
  port :vdd => [:ex3_xer_ov_update_latch, :vd]
  port :gnd => [:ex3_xer_ov_update_latch, :gd]
  port :clk => [:ex3_xer_ov_update_latch, :clk]
  port :rst => [:ex3_xer_ov_update_latch, :rst]
  port :ex3_xer_ov_update_latch_act => [:ex3_xer_ov_update_latch, :act]
  port :func_sl_force => [:ex3_xer_ov_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_xer_ov_update_latch, :thold_b]
  port :d_mode_dc => [:ex3_xer_ov_update_latch, :d_mode]
  port :sg_0 => [:ex3_xer_ov_update_latch, :sg]
  port :delay_lclkr_dc => [:ex3_xer_ov_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_xer_ov_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_xer_ov_update_latch, :mpw2_b]
  port :ex3_xer_ov_update_latch_scin => [:ex3_xer_ov_update_latch, :scin]
  port :ex2_xer_ov_update_q => [:ex3_xer_ov_update_latch, :din]
  port [:ex3_xer_ov_update_latch, :dout] => :ex3_xer_ov_update_q

  instance :ex4_xer_ov_update_latch, TriRlmlatchP
  port :vdd => [:ex4_xer_ov_update_latch, :vd]
  port :gnd => [:ex4_xer_ov_update_latch, :gd]
  port :clk => [:ex4_xer_ov_update_latch, :clk]
  port :rst => [:ex4_xer_ov_update_latch, :rst]
  port :ex4_xer_ov_update_latch_act => [:ex4_xer_ov_update_latch, :act]
  port :func_sl_force => [:ex4_xer_ov_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_xer_ov_update_latch, :thold_b]
  port :d_mode_dc => [:ex4_xer_ov_update_latch, :d_mode]
  port :sg_0 => [:ex4_xer_ov_update_latch, :sg]
  port :delay_lclkr_dc => [:ex4_xer_ov_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_xer_ov_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_xer_ov_update_latch, :mpw2_b]
  port :ex4_xer_ov_update_latch_scin => [:ex4_xer_ov_update_latch, :scin]
  port :ex3_xer_ov_update_q => [:ex4_xer_ov_update_latch, :din]
  port [:ex4_xer_ov_update_latch, :dout] => :ex4_xer_ov_update_q

  instance :ex5_xer_ov_update_latch, TriRlmlatchP
  port :vdd => [:ex5_xer_ov_update_latch, :vd]
  port :gnd => [:ex5_xer_ov_update_latch, :gd]
  port :clk => [:ex5_xer_ov_update_latch, :clk]
  port :rst => [:ex5_xer_ov_update_latch, :rst]
  port :ex5_xer_ov_update_latch_act => [:ex5_xer_ov_update_latch, :act]
  port :func_sl_force => [:ex5_xer_ov_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_xer_ov_update_latch, :thold_b]
  port :d_mode_dc => [:ex5_xer_ov_update_latch, :d_mode]
  port :sg_0 => [:ex5_xer_ov_update_latch, :sg]
  port :delay_lclkr_dc => [:ex5_xer_ov_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_xer_ov_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_xer_ov_update_latch, :mpw2_b]
  port :ex5_xer_ov_update_latch_scin => [:ex5_xer_ov_update_latch, :scin]
  port :ex4_xer_ov_update_q => [:ex5_xer_ov_update_latch, :din]
  port [:ex5_xer_ov_update_latch, :dout] => :ex5_xer_ov_update_q

  instance :ex6_xer_ov_update_latch, TriRlmlatchP
  port :vdd => [:ex6_xer_ov_update_latch, :vd]
  port :gnd => [:ex6_xer_ov_update_latch, :gd]
  port :clk => [:ex6_xer_ov_update_latch, :clk]
  port :rst => [:ex6_xer_ov_update_latch, :rst]
  port :ex6_xer_ov_update_latch_act => [:ex6_xer_ov_update_latch, :act]
  port :func_sl_force => [:ex6_xer_ov_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_xer_ov_update_latch, :thold_b]
  port :d_mode_dc => [:ex6_xer_ov_update_latch, :d_mode]
  port :sg_0 => [:ex6_xer_ov_update_latch, :sg]
  port :delay_lclkr_dc => [:ex6_xer_ov_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_xer_ov_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_xer_ov_update_latch, :mpw2_b]
  port :ex6_xer_ov_update_latch_scin => [:ex6_xer_ov_update_latch, :scin]
  port :ex5_xer_ov_update_q => [:ex6_xer_ov_update_latch, :din]
  port [:ex6_xer_ov_update_latch, :dout] => :ex6_xer_ov_update_q

  instance :ex2_mul_size_latch, TriRlmlatchP
  port :vdd => [:ex2_mul_size_latch, :vd]
  port :gnd => [:ex2_mul_size_latch, :gd]
  port :clk => [:ex2_mul_size_latch, :clk]
  port :rst => [:ex2_mul_size_latch, :rst]
  port :ex1_mul_val => [:ex2_mul_size_latch, :act]
  port :func_sl_force => [:ex2_mul_size_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mul_size_latch, :thold_b]
  port :d_mode_dc => [:ex2_mul_size_latch, :d_mode]
  port :sg_0 => [:ex2_mul_size_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mul_size_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mul_size_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mul_size_latch, :mpw2_b]
  port :ex2_mul_size_latch_scin => [:ex2_mul_size_latch, :scin]
  port :dec_mul_ex1_mul_size => [:ex2_mul_size_latch, :din]
  port [:ex2_mul_size_latch, :dout] => :ex2_mul_size_q

  instance :ex2_mul_sign_latch, TriRlmlatchP
  port :vdd => [:ex2_mul_sign_latch, :vd]
  port :gnd => [:ex2_mul_sign_latch, :gd]
  port :clk => [:ex2_mul_sign_latch, :clk]
  port :rst => [:ex2_mul_sign_latch, :rst]
  port :ex1_mul_val => [:ex2_mul_sign_latch, :act]
  port :func_sl_force => [:ex2_mul_sign_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mul_sign_latch, :thold_b]
  port :d_mode_dc => [:ex2_mul_sign_latch, :d_mode]
  port :sg_0 => [:ex2_mul_sign_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mul_sign_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mul_sign_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mul_sign_latch, :mpw2_b]
  port :ex2_mul_sign_latch_scin => [:ex2_mul_sign_latch, :scin]
  port :dec_mul_ex1_mul_sign => [:ex2_mul_sign_latch, :din]
  port [:ex2_mul_sign_latch, :dout] => :ex2_mul_sign_q

  instance :ex3_bs_lo_sign_latch, TriRlmlatchP
  port :vdd => [:ex3_bs_lo_sign_latch, :vd]
  port :gnd => [:ex3_bs_lo_sign_latch, :gd]
  port :clk => [:ex3_bs_lo_sign_latch, :clk]
  port :rst => [:ex3_bs_lo_sign_latch, :rst]
  port :ex3_bs_lo_sign_latch_act => [:ex3_bs_lo_sign_latch, :act]
  port :func_sl_force => [:ex3_bs_lo_sign_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_bs_lo_sign_latch, :thold_b]
  port :d_mode_dc => [:ex3_bs_lo_sign_latch, :d_mode]
  port :sg_0 => [:ex3_bs_lo_sign_latch, :sg]
  port :delay_lclkr_dc => [:ex3_bs_lo_sign_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_bs_lo_sign_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_bs_lo_sign_latch, :mpw2_b]
  port :ex3_bs_lo_sign_latch_scin => [:ex3_bs_lo_sign_latch, :scin]
  port :ex3_bs_lo_sign_d => [:ex3_bs_lo_sign_latch, :din]
  port [:ex3_bs_lo_sign_latch, :dout] => :ex3_bs_lo_sign_q

  instance :ex3_bd_lo_sign_latch, TriRlmlatchP
  port :vdd => [:ex3_bd_lo_sign_latch, :vd]
  port :gnd => [:ex3_bd_lo_sign_latch, :gd]
  port :clk => [:ex3_bd_lo_sign_latch, :clk]
  port :rst => [:ex3_bd_lo_sign_latch, :rst]
  port :ex3_bd_lo_sign_latch_act => [:ex3_bd_lo_sign_latch, :act]
  port :func_sl_force => [:ex3_bd_lo_sign_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_bd_lo_sign_latch, :thold_b]
  port :d_mode_dc => [:ex3_bd_lo_sign_latch, :d_mode]
  port :sg_0 => [:ex3_bd_lo_sign_latch, :sg]
  port :delay_lclkr_dc => [:ex3_bd_lo_sign_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_bd_lo_sign_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_bd_lo_sign_latch, :mpw2_b]
  port :ex3_bd_lo_sign_latch_scin => [:ex3_bd_lo_sign_latch, :scin]
  port :ex3_bd_lo_sign_d => [:ex3_bd_lo_sign_latch, :din]
  port [:ex3_bd_lo_sign_latch, :dout] => :ex3_bd_lo_sign_q

  instance :ex6_all0_latch, TriRlmlatchP
  port :vdd => [:ex6_all0_latch, :vd]
  port :gnd => [:ex6_all0_latch, :gd]
  port :clk => [:ex6_all0_latch, :clk]
  port :rst => [:ex6_all0_latch, :rst]
  port :ex6_all0_latch_act => [:ex6_all0_latch, :act]
  port :func_sl_force => [:ex6_all0_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_all0_latch, :thold_b]
  port :d_mode_dc => [:ex6_all0_latch, :d_mode]
  port :sg_0 => [:ex6_all0_latch, :sg]
  port :delay_lclkr_dc => [:ex6_all0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_all0_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_all0_latch, :mpw2_b]
  port :ex6_all0_latch_scin => [:ex6_all0_latch, :scin]
  port :ex5_all0 => [:ex6_all0_latch, :din]
  port [:ex6_all0_latch, :dout] => :ex6_all0_q

  instance :ex6_all1_latch, TriRlmlatchP
  port :vdd => [:ex6_all1_latch, :vd]
  port :gnd => [:ex6_all1_latch, :gd]
  port :clk => [:ex6_all1_latch, :clk]
  port :rst => [:ex6_all1_latch, :rst]
  port :ex6_all1_latch_act => [:ex6_all1_latch, :act]
  port :func_sl_force => [:ex6_all1_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_all1_latch, :thold_b]
  port :d_mode_dc => [:ex6_all1_latch, :d_mode]
  port :sg_0 => [:ex6_all1_latch, :sg]
  port :delay_lclkr_dc => [:ex6_all1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_all1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_all1_latch, :mpw2_b]
  port :ex6_all1_latch_scin => [:ex6_all1_latch, :scin]
  port :ex5_all1 => [:ex6_all1_latch, :din]
  port [:ex6_all1_latch, :dout] => :ex6_all1_q

  instance :ex6_all0_lo_latch, TriRlmlatchP
  port :vdd => [:ex6_all0_lo_latch, :vd]
  port :gnd => [:ex6_all0_lo_latch, :gd]
  port :clk => [:ex6_all0_lo_latch, :clk]
  port :rst => [:ex6_all0_lo_latch, :rst]
  port :ex6_all0_lo_latch_act => [:ex6_all0_lo_latch, :act]
  port :func_sl_force => [:ex6_all0_lo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_all0_lo_latch, :thold_b]
  port :d_mode_dc => [:ex6_all0_lo_latch, :d_mode]
  port :sg_0 => [:ex6_all0_lo_latch, :sg]
  port :delay_lclkr_dc => [:ex6_all0_lo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_all0_lo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_all0_lo_latch, :mpw2_b]
  port :ex6_all0_lo_latch_scin => [:ex6_all0_lo_latch, :scin]
  port :ex5_all0_lo => [:ex6_all0_lo_latch, :din]
  port [:ex6_all0_lo_latch, :dout] => :ex6_all0_lo_q

  instance :ex6_all0_hi_latch, TriRlmlatchP
  port :vdd => [:ex6_all0_hi_latch, :vd]
  port :gnd => [:ex6_all0_hi_latch, :gd]
  port :clk => [:ex6_all0_hi_latch, :clk]
  port :rst => [:ex6_all0_hi_latch, :rst]
  port :ex6_all0_hi_latch_act => [:ex6_all0_hi_latch, :act]
  port :func_sl_force => [:ex6_all0_hi_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_all0_hi_latch, :thold_b]
  port :d_mode_dc => [:ex6_all0_hi_latch, :d_mode]
  port :sg_0 => [:ex6_all0_hi_latch, :sg]
  port :delay_lclkr_dc => [:ex6_all0_hi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_all0_hi_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_all0_hi_latch, :mpw2_b]
  port :ex6_all0_hi_latch_scin => [:ex6_all0_hi_latch, :scin]
  port :ex5_all0_hi => [:ex6_all0_hi_latch, :din]
  port [:ex6_all0_hi_latch, :dout] => :ex6_all0_hi_q

  instance :ex6_all1_hi_latch, TriRlmlatchP
  port :vdd => [:ex6_all1_hi_latch, :vd]
  port :gnd => [:ex6_all1_hi_latch, :gd]
  port :clk => [:ex6_all1_hi_latch, :clk]
  port :rst => [:ex6_all1_hi_latch, :rst]
  port :ex6_all1_hi_latch_act => [:ex6_all1_hi_latch, :act]
  port :func_sl_force => [:ex6_all1_hi_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_all1_hi_latch, :thold_b]
  port :d_mode_dc => [:ex6_all1_hi_latch, :d_mode]
  port :sg_0 => [:ex6_all1_hi_latch, :sg]
  port :delay_lclkr_dc => [:ex6_all1_hi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_all1_hi_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_all1_hi_latch, :mpw2_b]
  port :ex6_all1_hi_latch_scin => [:ex6_all1_hi_latch, :scin]
  port :ex5_all1_hi => [:ex6_all1_hi_latch, :din]
  port [:ex6_all1_hi_latch, :dout] => :ex6_all1_hi_q

  instance :ex5_ci_latch, TriRlmlatchP
  port :vdd => [:ex5_ci_latch, :vd]
  port :gnd => [:ex5_ci_latch, :gd]
  port :clk => [:ex5_ci_latch, :clk]
  port :rst => [:ex5_ci_latch, :rst]
  port :ex5_ci_latch_act => [:ex5_ci_latch, :act]
  port :func_sl_force => [:ex5_ci_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ci_latch, :thold_b]
  port :d_mode_dc => [:ex5_ci_latch, :d_mode]
  port :sg_0 => [:ex5_ci_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ci_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ci_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ci_latch, :mpw2_b]
  port :ex5_ci_latch_scin => [:ex5_ci_latch, :scin]
  port :ex5_ci_d => [:ex5_ci_latch, :din]
  port [:ex5_ci_latch, :dout] => :ex5_ci_q

  instance :ex6_res_latch, TriRlmregP
  port :vdd => [:ex6_res_latch, :vd]
  port :gnd => [:ex6_res_latch, :gd]
  port :clk => [:ex6_res_latch, :clk]
  port :rst => [:ex6_res_latch, :rst]
  port :ex5_act => [:ex6_res_latch, :act]
  port :func_sl_force => [:ex6_res_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_res_latch, :thold_b]
  port :d_mode_dc => [:ex6_res_latch, :d_mode]
  port :sg_0 => [:ex6_res_latch, :sg]
  port :delay_lclkr_dc => [:ex6_res_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_res_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_res_latch, :mpw2_b]
  port :ex6_res_latch_scin => [:ex6_res_latch, :scin]
  port :ex5_res => [:ex6_res_latch, :din]
  port [:ex6_res_latch, :dout] => :ex6_res_q

  instance :carry_32_dly1_latch, TriRlmlatchP
  port :vdd => [:carry_32_dly1_latch, :vd]
  port :gnd => [:carry_32_dly1_latch, :gd]
  port :clk => [:carry_32_dly1_latch, :clk]
  port :rst => [:carry_32_dly1_latch, :rst]
  port :carry_32_dly1_latch_act => [:carry_32_dly1_latch, :act]
  port :func_sl_force => [:carry_32_dly1_latch, :force_t]
  port :func_sl_thold_0_b => [:carry_32_dly1_latch, :thold_b]
  port :d_mode_dc => [:carry_32_dly1_latch, :d_mode]
  port :sg_0 => [:carry_32_dly1_latch, :sg]
  port :delay_lclkr_dc => [:carry_32_dly1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:carry_32_dly1_latch, :mpw1_b]
  port :mpw2_dc_b => [:carry_32_dly1_latch, :mpw2_b]
  port :carry_32_dly1_latch_scin => [:carry_32_dly1_latch, :scin]
  port :ex5_cout_32 => [:carry_32_dly1_latch, :din]
  port [:carry_32_dly1_latch, :dout] => :carry_32_dly1_q

  instance :all0_lo_dly1_latch, TriRlmlatchP
  port :vdd => [:all0_lo_dly1_latch, :vd]
  port :gnd => [:all0_lo_dly1_latch, :gd]
  port :clk => [:all0_lo_dly1_latch, :clk]
  port :rst => [:all0_lo_dly1_latch, :rst]
  port :all0_lo_dly1_latch_act => [:all0_lo_dly1_latch, :act]
  port :func_sl_force => [:all0_lo_dly1_latch, :force_t]
  port :func_sl_thold_0_b => [:all0_lo_dly1_latch, :thold_b]
  port :d_mode_dc => [:all0_lo_dly1_latch, :d_mode]
  port :sg_0 => [:all0_lo_dly1_latch, :sg]
  port :delay_lclkr_dc => [:all0_lo_dly1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:all0_lo_dly1_latch, :mpw1_b]
  port :mpw2_dc_b => [:all0_lo_dly1_latch, :mpw2_b]
  port :all0_lo_dly1_latch_scin => [:all0_lo_dly1_latch, :scin]
  port :ex6_all0_lo_q => [:all0_lo_dly1_latch, :din]
  port [:all0_lo_dly1_latch, :dout] => :all0_lo_dly1_q

  instance :all0_lo_dly2_latch, TriRlmlatchP
  port :vdd => [:all0_lo_dly2_latch, :vd]
  port :gnd => [:all0_lo_dly2_latch, :gd]
  port :clk => [:all0_lo_dly2_latch, :clk]
  port :rst => [:all0_lo_dly2_latch, :rst]
  port :all0_lo_dly2_latch_act => [:all0_lo_dly2_latch, :act]
  port :func_sl_force => [:all0_lo_dly2_latch, :force_t]
  port :func_sl_thold_0_b => [:all0_lo_dly2_latch, :thold_b]
  port :d_mode_dc => [:all0_lo_dly2_latch, :d_mode]
  port :sg_0 => [:all0_lo_dly2_latch, :sg]
  port :delay_lclkr_dc => [:all0_lo_dly2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:all0_lo_dly2_latch, :mpw1_b]
  port :mpw2_dc_b => [:all0_lo_dly2_latch, :mpw2_b]
  port :all0_lo_dly2_latch_scin => [:all0_lo_dly2_latch, :scin]
  port :all0_lo_dly1_q => [:all0_lo_dly2_latch, :din]
  port [:all0_lo_dly2_latch, :dout] => :all0_lo_dly2_q

  instance :all0_lo_dly3_latch, TriRlmlatchP
  port :vdd => [:all0_lo_dly3_latch, :vd]
  port :gnd => [:all0_lo_dly3_latch, :gd]
  port :clk => [:all0_lo_dly3_latch, :clk]
  port :rst => [:all0_lo_dly3_latch, :rst]
  port :all0_lo_dly3_latch_act => [:all0_lo_dly3_latch, :act]
  port :func_sl_force => [:all0_lo_dly3_latch, :force_t]
  port :func_sl_thold_0_b => [:all0_lo_dly3_latch, :thold_b]
  port :d_mode_dc => [:all0_lo_dly3_latch, :d_mode]
  port :sg_0 => [:all0_lo_dly3_latch, :sg]
  port :delay_lclkr_dc => [:all0_lo_dly3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:all0_lo_dly3_latch, :mpw1_b]
  port :mpw2_dc_b => [:all0_lo_dly3_latch, :mpw2_b]
  port :all0_lo_dly3_latch_scin => [:all0_lo_dly3_latch, :scin]
  port :all0_lo_dly2_q => [:all0_lo_dly3_latch, :din]
  port [:all0_lo_dly3_latch, :dout] => :all0_lo_dly3_q

  instance :rslt_lo_latch, TriRlmregP26
  port :vdd => [:rslt_lo_latch, :vd]
  port :gnd => [:rslt_lo_latch, :gd]
  port :clk => [:rslt_lo_latch, :clk]
  port :rst => [:rslt_lo_latch, :rst]
  port :rslt_lo_act => [:rslt_lo_latch, :act]
  port :func_sl_force => [:rslt_lo_latch, :force_t]
  port :func_sl_thold_0_b => [:rslt_lo_latch, :thold_b]
  port :d_mode_dc => [:rslt_lo_latch, :d_mode]
  port :sg_0 => [:rslt_lo_latch, :sg]
  port :delay_lclkr_dc => [:rslt_lo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rslt_lo_latch, :mpw1_b]
  port :mpw2_dc_b => [:rslt_lo_latch, :mpw2_b]
  port :rslt_lo_latch_scin => [:rslt_lo_latch, :scin]
  port :rslt_lo_d => [:rslt_lo_latch, :din]
  port [:rslt_lo_latch, :dout] => :rslt_lo_q

  instance :rslt_lo_dly_latch, TriRlmregP26
  port :vdd => [:rslt_lo_dly_latch, :vd]
  port :gnd => [:rslt_lo_dly_latch, :gd]
  port :clk => [:rslt_lo_dly_latch, :clk]
  port :rst => [:rslt_lo_dly_latch, :rst]
  port :rslt_lo_act_q => [:rslt_lo_dly_latch, :act]
  port :func_sl_force => [:rslt_lo_dly_latch, :force_t]
  port :func_sl_thold_0_b => [:rslt_lo_dly_latch, :thold_b]
  port :d_mode_dc => [:rslt_lo_dly_latch, :d_mode]
  port :sg_0 => [:rslt_lo_dly_latch, :sg]
  port :delay_lclkr_dc => [:rslt_lo_dly_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rslt_lo_dly_latch, :mpw1_b]
  port :mpw2_dc_b => [:rslt_lo_dly_latch, :mpw2_b]
  port :rslt_lo_dly_latch_scin => [:rslt_lo_dly_latch, :scin]
  port :rslt_lo_dly_d => [:rslt_lo_dly_latch, :din]
  port [:rslt_lo_dly_latch, :dout] => :rslt_lo_dly_q

  instance :ex3_mulsrc_0_latch, TriRlmregP
  port :vdd => [:ex3_mulsrc_0_latch, :vd]
  port :gnd => [:ex3_mulsrc_0_latch, :gd]
  port :clk => [:ex3_mulsrc_0_latch, :clk]
  port :rst => [:ex3_mulsrc_0_latch, :rst]
  port :ex2_mulsrc0_act => [:ex3_mulsrc_0_latch, :act]
  port :func_sl_force => [:ex3_mulsrc_0_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mulsrc_0_latch, :thold_b]
  port :d_mode_dc => [:ex3_mulsrc_0_latch, :d_mode]
  port :sg_0 => [:ex3_mulsrc_0_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mulsrc_0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mulsrc_0_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mulsrc_0_latch, :mpw2_b]
  port :ex3_mulsrc_0_latch_scin => [:ex3_mulsrc_0_latch, :scin]
  port :ex2_mulsrc_0 => [:ex3_mulsrc_0_latch, :din]
  port [:ex3_mulsrc_0_latch, :dout] => :ex3_mulsrc_0_q

  instance :ex3_mulsrc_1_latch, TriRlmregP
  port :vdd => [:ex3_mulsrc_1_latch, :vd]
  port :gnd => [:ex3_mulsrc_1_latch, :gd]
  port :clk => [:ex3_mulsrc_1_latch, :clk]
  port :rst => [:ex3_mulsrc_1_latch, :rst]
  port :ex2_mulsrc1_act => [:ex3_mulsrc_1_latch, :act]
  port :func_sl_force => [:ex3_mulsrc_1_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mulsrc_1_latch, :thold_b]
  port :d_mode_dc => [:ex3_mulsrc_1_latch, :d_mode]
  port :sg_0 => [:ex3_mulsrc_1_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mulsrc_1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mulsrc_1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mulsrc_1_latch, :mpw2_b]
  port :ex3_mulsrc_1_latch_scin => [:ex3_mulsrc_1_latch, :scin]
  port :ex2_mulsrc_1 => [:ex3_mulsrc_1_latch, :din]
  port [:ex3_mulsrc_1_latch, :dout] => :ex3_mulsrc_1_q

  instance :ex6_rslt_hw_latch, TriRlmregP16
  port :vdd => [:ex6_rslt_hw_latch, :vd]
  port :gnd => [:ex6_rslt_hw_latch, :gd]
  port :clk => [:ex6_rslt_hw_latch, :clk]
  port :rst => [:ex6_rslt_hw_latch, :rst]
  port :ex5_mul_done_q => [:ex6_rslt_hw_latch, :act]
  port :func_sl_force => [:ex6_rslt_hw_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_rslt_hw_latch, :thold_b]
  port :d_mode_dc => [:ex6_rslt_hw_latch, :d_mode]
  port :sg_0 => [:ex6_rslt_hw_latch, :sg]
  port :delay_lclkr_dc => [:ex6_rslt_hw_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_rslt_hw_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_rslt_hw_latch, :mpw2_b]
  port :ex6_rslt_hw_latch_scin => [:ex6_rslt_hw_latch, :scin]
  port :ex6_rslt_hw_d => [:ex6_rslt_hw_latch, :din]
  port [:ex6_rslt_hw_latch, :dout] => :ex6_rslt_hw_q

  instance :ex6_rslt_ld_li_latch, TriRlmregP16
  port :vdd => [:ex6_rslt_ld_li_latch, :vd]
  port :gnd => [:ex6_rslt_ld_li_latch, :gd]
  port :clk => [:ex6_rslt_ld_li_latch, :clk]
  port :rst => [:ex6_rslt_ld_li_latch, :rst]
  port :ex5_mul_done_q => [:ex6_rslt_ld_li_latch, :act]
  port :func_sl_force => [:ex6_rslt_ld_li_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_rslt_ld_li_latch, :thold_b]
  port :d_mode_dc => [:ex6_rslt_ld_li_latch, :d_mode]
  port :sg_0 => [:ex6_rslt_ld_li_latch, :sg]
  port :delay_lclkr_dc => [:ex6_rslt_ld_li_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_rslt_ld_li_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_rslt_ld_li_latch, :mpw2_b]
  port :ex6_rslt_ld_li_latch_scin => [:ex6_rslt_ld_li_latch, :scin]
  port :ex6_rslt_ld_li_d => [:ex6_rslt_ld_li_latch, :din]
  port [:ex6_rslt_ld_li_latch, :dout] => :ex6_rslt_ld_li_q

  instance :ex6_rslt_ldo_latch, TriRlmregP16
  port :vdd => [:ex6_rslt_ldo_latch, :vd]
  port :gnd => [:ex6_rslt_ldo_latch, :gd]
  port :clk => [:ex6_rslt_ldo_latch, :clk]
  port :rst => [:ex6_rslt_ldo_latch, :rst]
  port :ex5_mul_done_q => [:ex6_rslt_ldo_latch, :act]
  port :func_sl_force => [:ex6_rslt_ldo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_rslt_ldo_latch, :thold_b]
  port :d_mode_dc => [:ex6_rslt_ldo_latch, :d_mode]
  port :sg_0 => [:ex6_rslt_ldo_latch, :sg]
  port :delay_lclkr_dc => [:ex6_rslt_ldo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_rslt_ldo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_rslt_ldo_latch, :mpw2_b]
  port :ex6_rslt_ldo_latch_scin => [:ex6_rslt_ldo_latch, :scin]
  port :ex6_rslt_ldo_d => [:ex6_rslt_ldo_latch, :din]
  port [:ex6_rslt_ldo_latch, :dout] => :ex6_rslt_ldo_q

  instance :ex6_rslt_lw_hd_latch, TriRlmregP16
  port :vdd => [:ex6_rslt_lw_hd_latch, :vd]
  port :gnd => [:ex6_rslt_lw_hd_latch, :gd]
  port :clk => [:ex6_rslt_lw_hd_latch, :clk]
  port :rst => [:ex6_rslt_lw_hd_latch, :rst]
  port :ex5_mul_done_q => [:ex6_rslt_lw_hd_latch, :act]
  port :func_sl_force => [:ex6_rslt_lw_hd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_rslt_lw_hd_latch, :thold_b]
  port :d_mode_dc => [:ex6_rslt_lw_hd_latch, :d_mode]
  port :sg_0 => [:ex6_rslt_lw_hd_latch, :sg]
  port :delay_lclkr_dc => [:ex6_rslt_lw_hd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_rslt_lw_hd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_rslt_lw_hd_latch, :mpw2_b]
  port :ex6_rslt_lw_hd_latch_scin => [:ex6_rslt_lw_hd_latch, :scin]
  port :ex6_rslt_lw_hd_d => [:ex6_rslt_lw_hd_latch, :din]
  port [:ex6_rslt_lw_hd_latch, :dout] => :ex6_rslt_lw_hd_q

  instance :ex6_cmp0_sel_reshi_latch, TriRlmlatchP
  port :vdd => [:ex6_cmp0_sel_reshi_latch, :vd]
  port :gnd => [:ex6_cmp0_sel_reshi_latch, :gd]
  port :clk => [:ex6_cmp0_sel_reshi_latch, :clk]
  port :rst => [:ex6_cmp0_sel_reshi_latch, :rst]
  port :ex5_mul_done_q => [:ex6_cmp0_sel_reshi_latch, :act]
  port :func_sl_force => [:ex6_cmp0_sel_reshi_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_cmp0_sel_reshi_latch, :thold_b]
  port :d_mode_dc => [:ex6_cmp0_sel_reshi_latch, :d_mode]
  port :sg_0 => [:ex6_cmp0_sel_reshi_latch, :sg]
  port :delay_lclkr_dc => [:ex6_cmp0_sel_reshi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_cmp0_sel_reshi_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_cmp0_sel_reshi_latch, :mpw2_b]
  port :ex6_cmp0_sel_reshi_latch_scin => [:ex6_cmp0_sel_reshi_latch, :scin]
  port :ex6_cmp0_sel_reshi_d => [:ex6_cmp0_sel_reshi_latch, :din]
  port [:ex6_cmp0_sel_reshi_latch, :dout] => :ex6_cmp0_sel_reshi_q

  instance :ex6_cmp0_sel_reslo_latch, TriRlmlatchP
  port :vdd => [:ex6_cmp0_sel_reslo_latch, :vd]
  port :gnd => [:ex6_cmp0_sel_reslo_latch, :gd]
  port :clk => [:ex6_cmp0_sel_reslo_latch, :clk]
  port :rst => [:ex6_cmp0_sel_reslo_latch, :rst]
  port :ex5_mul_done_q => [:ex6_cmp0_sel_reslo_latch, :act]
  port :func_sl_force => [:ex6_cmp0_sel_reslo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_cmp0_sel_reslo_latch, :thold_b]
  port :d_mode_dc => [:ex6_cmp0_sel_reslo_latch, :d_mode]
  port :sg_0 => [:ex6_cmp0_sel_reslo_latch, :sg]
  port :delay_lclkr_dc => [:ex6_cmp0_sel_reslo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_cmp0_sel_reslo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_cmp0_sel_reslo_latch, :mpw2_b]
  port :ex6_cmp0_sel_reslo_latch_scin => [:ex6_cmp0_sel_reslo_latch, :scin]
  port :ex6_cmp0_sel_reslo_d => [:ex6_cmp0_sel_reslo_latch, :din]
  port [:ex6_cmp0_sel_reslo_latch, :dout] => :ex6_cmp0_sel_reslo_q

  instance :ex6_cmp0_sel_reslodly_latch, TriRlmlatchP
  port :vdd => [:ex6_cmp0_sel_reslodly_latch, :vd]
  port :gnd => [:ex6_cmp0_sel_reslodly_latch, :gd]
  port :clk => [:ex6_cmp0_sel_reslodly_latch, :clk]
  port :rst => [:ex6_cmp0_sel_reslodly_latch, :rst]
  port :ex5_mul_done_q => [:ex6_cmp0_sel_reslodly_latch, :act]
  port :func_sl_force => [:ex6_cmp0_sel_reslodly_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_cmp0_sel_reslodly_latch, :thold_b]
  port :d_mode_dc => [:ex6_cmp0_sel_reslodly_latch, :d_mode]
  port :sg_0 => [:ex6_cmp0_sel_reslodly_latch, :sg]
  port :delay_lclkr_dc => [:ex6_cmp0_sel_reslodly_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_cmp0_sel_reslodly_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_cmp0_sel_reslodly_latch, :mpw2_b]
  port :ex6_cmp0_sel_reslodly_latch_scin => [:ex6_cmp0_sel_reslodly_latch, :scin]
  port :ex6_cmp0_sel_reslodly_d => [:ex6_cmp0_sel_reslodly_latch, :din]
  port [:ex6_cmp0_sel_reslodly_latch, :dout] => :ex6_cmp0_sel_reslodly_q

  instance :ex6_cmp0_sel_reslodly2_latch, TriRlmlatchP
  port :vdd => [:ex6_cmp0_sel_reslodly2_latch, :vd]
  port :gnd => [:ex6_cmp0_sel_reslodly2_latch, :gd]
  port :clk => [:ex6_cmp0_sel_reslodly2_latch, :clk]
  port :rst => [:ex6_cmp0_sel_reslodly2_latch, :rst]
  port :ex5_mul_done_q => [:ex6_cmp0_sel_reslodly2_latch, :act]
  port :func_sl_force => [:ex6_cmp0_sel_reslodly2_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_cmp0_sel_reslodly2_latch, :thold_b]
  port :d_mode_dc => [:ex6_cmp0_sel_reslodly2_latch, :d_mode]
  port :sg_0 => [:ex6_cmp0_sel_reslodly2_latch, :sg]
  port :delay_lclkr_dc => [:ex6_cmp0_sel_reslodly2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_cmp0_sel_reslodly2_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_cmp0_sel_reslodly2_latch, :mpw2_b]
  port :ex6_cmp0_sel_reslodly2_latch_scin => [:ex6_cmp0_sel_reslodly2_latch, :scin]
  port :ex6_cmp0_sel_reslodly2_d => [:ex6_cmp0_sel_reslodly2_latch, :din]
  port [:ex6_cmp0_sel_reslodly2_latch, :dout] => :ex6_cmp0_sel_reslodly2_q

  instance :ex6_eq_sel_all0_b_latch, TriRlmlatchP
  port :vdd => [:ex6_eq_sel_all0_b_latch, :vd]
  port :gnd => [:ex6_eq_sel_all0_b_latch, :gd]
  port :clk => [:ex6_eq_sel_all0_b_latch, :clk]
  port :rst => [:ex6_eq_sel_all0_b_latch, :rst]
  port :ex5_mul_done_q => [:ex6_eq_sel_all0_b_latch, :act]
  port :func_sl_force => [:ex6_eq_sel_all0_b_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_eq_sel_all0_b_latch, :thold_b]
  port :d_mode_dc => [:ex6_eq_sel_all0_b_latch, :d_mode]
  port :sg_0 => [:ex6_eq_sel_all0_b_latch, :sg]
  port :delay_lclkr_dc => [:ex6_eq_sel_all0_b_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_eq_sel_all0_b_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_eq_sel_all0_b_latch, :mpw2_b]
  port :ex6_eq_sel_all0_b_latch_scin => [:ex6_eq_sel_all0_b_latch, :scin]
  port :ex6_eq_sel_all0_b_d => [:ex6_eq_sel_all0_b_latch, :din]
  port [:ex6_eq_sel_all0_b_latch, :dout] => :ex6_eq_sel_all0_b_q

  instance :ex6_eq_sel_all0_lo_b_latch, TriRlmlatchP
  port :vdd => [:ex6_eq_sel_all0_lo_b_latch, :vd]
  port :gnd => [:ex6_eq_sel_all0_lo_b_latch, :gd]
  port :clk => [:ex6_eq_sel_all0_lo_b_latch, :clk]
  port :rst => [:ex6_eq_sel_all0_lo_b_latch, :rst]
  port :ex5_mul_done_q => [:ex6_eq_sel_all0_lo_b_latch, :act]
  port :func_sl_force => [:ex6_eq_sel_all0_lo_b_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_eq_sel_all0_lo_b_latch, :thold_b]
  port :d_mode_dc => [:ex6_eq_sel_all0_lo_b_latch, :d_mode]
  port :sg_0 => [:ex6_eq_sel_all0_lo_b_latch, :sg]
  port :delay_lclkr_dc => [:ex6_eq_sel_all0_lo_b_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_eq_sel_all0_lo_b_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_eq_sel_all0_lo_b_latch, :mpw2_b]
  port :ex6_eq_sel_all0_lo_b_latch_scin => [:ex6_eq_sel_all0_lo_b_latch, :scin]
  port :ex6_eq_sel_all0_lo_b_d => [:ex6_eq_sel_all0_lo_b_latch, :din]
  port [:ex6_eq_sel_all0_lo_b_latch, :dout] => :ex6_eq_sel_all0_lo_b_q

  instance :ex6_eq_sel_all0_hi_b_latch, TriRlmlatchP
  port :vdd => [:ex6_eq_sel_all0_hi_b_latch, :vd]
  port :gnd => [:ex6_eq_sel_all0_hi_b_latch, :gd]
  port :clk => [:ex6_eq_sel_all0_hi_b_latch, :clk]
  port :rst => [:ex6_eq_sel_all0_hi_b_latch, :rst]
  port :ex5_mul_done_q => [:ex6_eq_sel_all0_hi_b_latch, :act]
  port :func_sl_force => [:ex6_eq_sel_all0_hi_b_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_eq_sel_all0_hi_b_latch, :thold_b]
  port :d_mode_dc => [:ex6_eq_sel_all0_hi_b_latch, :d_mode]
  port :sg_0 => [:ex6_eq_sel_all0_hi_b_latch, :sg]
  port :delay_lclkr_dc => [:ex6_eq_sel_all0_hi_b_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_eq_sel_all0_hi_b_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_eq_sel_all0_hi_b_latch, :mpw2_b]
  port :ex6_eq_sel_all0_hi_b_latch_scin => [:ex6_eq_sel_all0_hi_b_latch, :scin]
  port :ex6_eq_sel_all0_hi_b_d => [:ex6_eq_sel_all0_hi_b_latch, :din]
  port [:ex6_eq_sel_all0_hi_b_latch, :dout] => :ex6_eq_sel_all0_hi_b_q

  instance :ex6_eq_sel_all0_lo1_b_latch, TriRlmlatchP
  port :vdd => [:ex6_eq_sel_all0_lo1_b_latch, :vd]
  port :gnd => [:ex6_eq_sel_all0_lo1_b_latch, :gd]
  port :clk => [:ex6_eq_sel_all0_lo1_b_latch, :clk]
  port :rst => [:ex6_eq_sel_all0_lo1_b_latch, :rst]
  port :ex5_mul_done_q => [:ex6_eq_sel_all0_lo1_b_latch, :act]
  port :func_sl_force => [:ex6_eq_sel_all0_lo1_b_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_eq_sel_all0_lo1_b_latch, :thold_b]
  port :d_mode_dc => [:ex6_eq_sel_all0_lo1_b_latch, :d_mode]
  port :sg_0 => [:ex6_eq_sel_all0_lo1_b_latch, :sg]
  port :delay_lclkr_dc => [:ex6_eq_sel_all0_lo1_b_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_eq_sel_all0_lo1_b_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_eq_sel_all0_lo1_b_latch, :mpw2_b]
  port :ex6_eq_sel_all0_lo1_b_latch_scin => [:ex6_eq_sel_all0_lo1_b_latch, :scin]
  port :ex6_eq_sel_all0_lo1_b_d => [:ex6_eq_sel_all0_lo1_b_latch, :din]
  port [:ex6_eq_sel_all0_lo1_b_latch, :dout] => :ex6_eq_sel_all0_lo1_b_q

  instance :ex6_eq_sel_all0_lo2_b_latch, TriRlmlatchP
  port :vdd => [:ex6_eq_sel_all0_lo2_b_latch, :vd]
  port :gnd => [:ex6_eq_sel_all0_lo2_b_latch, :gd]
  port :clk => [:ex6_eq_sel_all0_lo2_b_latch, :clk]
  port :rst => [:ex6_eq_sel_all0_lo2_b_latch, :rst]
  port :ex5_mul_done_q => [:ex6_eq_sel_all0_lo2_b_latch, :act]
  port :func_sl_force => [:ex6_eq_sel_all0_lo2_b_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_eq_sel_all0_lo2_b_latch, :thold_b]
  port :d_mode_dc => [:ex6_eq_sel_all0_lo2_b_latch, :d_mode]
  port :sg_0 => [:ex6_eq_sel_all0_lo2_b_latch, :sg]
  port :delay_lclkr_dc => [:ex6_eq_sel_all0_lo2_b_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_eq_sel_all0_lo2_b_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_eq_sel_all0_lo2_b_latch, :mpw2_b]
  port :ex6_eq_sel_all0_lo2_b_latch_scin => [:ex6_eq_sel_all0_lo2_b_latch, :scin]
  port :ex6_eq_sel_all0_lo2_b_d => [:ex6_eq_sel_all0_lo2_b_latch, :din]
  port [:ex6_eq_sel_all0_lo2_b_latch, :dout] => :ex6_eq_sel_all0_lo2_b_q

  instance :ex6_eq_sel_all0_lo3_b_latch, TriRlmlatchP
  port :vdd => [:ex6_eq_sel_all0_lo3_b_latch, :vd]
  port :gnd => [:ex6_eq_sel_all0_lo3_b_latch, :gd]
  port :clk => [:ex6_eq_sel_all0_lo3_b_latch, :clk]
  port :rst => [:ex6_eq_sel_all0_lo3_b_latch, :rst]
  port :ex5_mul_done_q => [:ex6_eq_sel_all0_lo3_b_latch, :act]
  port :func_sl_force => [:ex6_eq_sel_all0_lo3_b_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_eq_sel_all0_lo3_b_latch, :thold_b]
  port :d_mode_dc => [:ex6_eq_sel_all0_lo3_b_latch, :d_mode]
  port :sg_0 => [:ex6_eq_sel_all0_lo3_b_latch, :sg]
  port :delay_lclkr_dc => [:ex6_eq_sel_all0_lo3_b_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_eq_sel_all0_lo3_b_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_eq_sel_all0_lo3_b_latch, :mpw2_b]
  port :ex6_eq_sel_all0_lo3_b_latch_scin => [:ex6_eq_sel_all0_lo3_b_latch, :scin]
  port :ex6_eq_sel_all0_lo3_b_d => [:ex6_eq_sel_all0_lo3_b_latch, :din]
  port [:ex6_eq_sel_all0_lo3_b_latch, :dout] => :ex6_eq_sel_all0_lo3_b_q

  instance :ex6_ret_mullw_latch, TriRlmlatchP
  port :vdd => [:ex6_ret_mullw_latch, :vd]
  port :gnd => [:ex6_ret_mullw_latch, :gd]
  port :clk => [:ex6_ret_mullw_latch, :clk]
  port :rst => [:ex6_ret_mullw_latch, :rst]
  port :ex5_mul_done_q => [:ex6_ret_mullw_latch, :act]
  port :func_sl_force => [:ex6_ret_mullw_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_ret_mullw_latch, :thold_b]
  port :d_mode_dc => [:ex6_ret_mullw_latch, :d_mode]
  port :sg_0 => [:ex6_ret_mullw_latch, :sg]
  port :delay_lclkr_dc => [:ex6_ret_mullw_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_ret_mullw_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_ret_mullw_latch, :mpw2_b]
  port :ex6_ret_mullw_latch_scin => [:ex6_ret_mullw_latch, :scin]
  port :ex5_ret_mullw => [:ex6_ret_mullw_latch, :din]
  port [:ex6_ret_mullw_latch, :dout] => :ex6_ret_mullw_q

  instance :ex6_ret_mulldo_latch, TriRlmlatchP
  port :vdd => [:ex6_ret_mulldo_latch, :vd]
  port :gnd => [:ex6_ret_mulldo_latch, :gd]
  port :clk => [:ex6_ret_mulldo_latch, :clk]
  port :rst => [:ex6_ret_mulldo_latch, :rst]
  port :ex5_mul_done_q => [:ex6_ret_mulldo_latch, :act]
  port :func_sl_force => [:ex6_ret_mulldo_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_ret_mulldo_latch, :thold_b]
  port :d_mode_dc => [:ex6_ret_mulldo_latch, :d_mode]
  port :sg_0 => [:ex6_ret_mulldo_latch, :sg]
  port :delay_lclkr_dc => [:ex6_ret_mulldo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_ret_mulldo_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_ret_mulldo_latch, :mpw2_b]
  port :ex6_ret_mulldo_latch_scin => [:ex6_ret_mulldo_latch, :scin]
  port :ex5_ret_mulldo => [:ex6_ret_mulldo_latch, :din]
  port [:ex6_ret_mulldo_latch, :dout] => :ex6_ret_mulldo_q

  instance :ex6_cmp0_undef_latch, TriRlmlatchP
  port :vdd => [:ex6_cmp0_undef_latch, :vd]
  port :gnd => [:ex6_cmp0_undef_latch, :gd]
  port :clk => [:ex6_cmp0_undef_latch, :clk]
  port :rst => [:ex6_cmp0_undef_latch, :rst]
  port :ex5_mul_done_q => [:ex6_cmp0_undef_latch, :act]
  port :func_sl_force => [:ex6_cmp0_undef_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_cmp0_undef_latch, :thold_b]
  port :d_mode_dc => [:ex6_cmp0_undef_latch, :d_mode]
  port :sg_0 => [:ex6_cmp0_undef_latch, :sg]
  port :delay_lclkr_dc => [:ex6_cmp0_undef_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_cmp0_undef_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_cmp0_undef_latch, :mpw2_b]
  port :ex6_cmp0_undef_latch_scin => [:ex6_cmp0_undef_latch, :scin]
  port :ex6_cmp0_undef_d => [:ex6_cmp0_undef_latch, :din]
  port [:ex6_cmp0_undef_latch, :dout] => :ex6_cmp0_undef_q

  instance :cp_flush_latch, TriRlmregP29
  port :vdd => [:cp_flush_latch, :vd]
  port :gnd => [:cp_flush_latch, :gd]
  port :clk => [:cp_flush_latch, :clk]
  port :rst => [:cp_flush_latch, :rst]
  port :cp_flush_latch_act => [:cp_flush_latch, :act]
  port :func_sl_force => [:cp_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:cp_flush_latch, :thold_b]
  port :d_mode_dc => [:cp_flush_latch, :d_mode]
  port :sg_0 => [:cp_flush_latch, :sg]
  port :delay_lclkr_dc => [:cp_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cp_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:cp_flush_latch, :mpw2_b]
  port :cp_flush_latch_scin => [:cp_flush_latch, :scin]
  port :cp_flush => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :dout] => :cp_flush_q

  instance :ex2_mul_tid_latch, TriRlmregP29
  port :vdd => [:ex2_mul_tid_latch, :vd]
  port :gnd => [:ex2_mul_tid_latch, :gd]
  port :clk => [:ex2_mul_tid_latch, :clk]
  port :rst => [:ex2_mul_tid_latch, :rst]
  port :ex2_mul_tid_latch_act => [:ex2_mul_tid_latch, :act]
  port :func_sl_force => [:ex2_mul_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mul_tid_latch, :thold_b]
  port :d_mode_dc => [:ex2_mul_tid_latch, :d_mode]
  port :sg_0 => [:ex2_mul_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mul_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mul_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mul_tid_latch, :mpw2_b]
  port :ex2_mul_tid_latch_scin => [:ex2_mul_tid_latch, :scin]
  port :dec_mul_ex1_mul_val => [:ex2_mul_tid_latch, :din]
  port [:ex2_mul_tid_latch, :dout] => :ex2_mul_tid_q

  instance :ex3_mul_tid_latch, TriRlmregP29
  port :vdd => [:ex3_mul_tid_latch, :vd]
  port :gnd => [:ex3_mul_tid_latch, :gd]
  port :clk => [:ex3_mul_tid_latch, :clk]
  port :rst => [:ex3_mul_tid_latch, :rst]
  port :ex2_mul_val_q => [:ex3_mul_tid_latch, :act]
  port :func_sl_force => [:ex3_mul_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mul_tid_latch, :thold_b]
  port :d_mode_dc => [:ex3_mul_tid_latch, :d_mode]
  port :sg_0 => [:ex3_mul_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mul_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mul_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mul_tid_latch, :mpw2_b]
  port :ex3_mul_tid_latch_scin => [:ex3_mul_tid_latch, :scin]
  port :ex2_mul_tid_q => [:ex3_mul_tid_latch, :din]
  port [:ex3_mul_tid_latch, :dout] => :ex3_mul_tid_q

  instance :ex4_mul_tid_latch, TriRlmregP29
  port :vdd => [:ex4_mul_tid_latch, :vd]
  port :gnd => [:ex4_mul_tid_latch, :gd]
  port :clk => [:ex4_mul_tid_latch, :clk]
  port :rst => [:ex4_mul_tid_latch, :rst]
  port :ex3_act => [:ex4_mul_tid_latch, :act]
  port :func_sl_force => [:ex4_mul_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_mul_tid_latch, :thold_b]
  port :d_mode_dc => [:ex4_mul_tid_latch, :d_mode]
  port :sg_0 => [:ex4_mul_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex4_mul_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mul_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mul_tid_latch, :mpw2_b]
  port :ex4_mul_tid_latch_scin => [:ex4_mul_tid_latch, :scin]
  port :ex3_mul_tid_q => [:ex4_mul_tid_latch, :din]
  port [:ex4_mul_tid_latch, :dout] => :ex4_mul_tid_q

  instance :ex5_mul_tid_latch, TriRlmregP29
  port :vdd => [:ex5_mul_tid_latch, :vd]
  port :gnd => [:ex5_mul_tid_latch, :gd]
  port :clk => [:ex5_mul_tid_latch, :clk]
  port :rst => [:ex5_mul_tid_latch, :rst]
  port :ex4_act => [:ex5_mul_tid_latch, :act]
  port :func_sl_force => [:ex5_mul_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_mul_tid_latch, :thold_b]
  port :d_mode_dc => [:ex5_mul_tid_latch, :d_mode]
  port :sg_0 => [:ex5_mul_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex5_mul_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_mul_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_mul_tid_latch, :mpw2_b]
  port :ex5_mul_tid_latch_scin => [:ex5_mul_tid_latch, :scin]
  port :ex4_mul_tid_q => [:ex5_mul_tid_latch, :din]
  port [:ex5_mul_tid_latch, :dout] => :ex5_mul_tid_q

  instance :rslt_lo_act_latch, TriRlmlatchP
  port :vdd => [:rslt_lo_act_latch, :vd]
  port :gnd => [:rslt_lo_act_latch, :gd]
  port :clk => [:rslt_lo_act_latch, :clk]
  port :rst => [:rslt_lo_act_latch, :rst]
  port :rslt_lo_act_latch_act => [:rslt_lo_act_latch, :act]
  port :func_sl_force => [:rslt_lo_act_latch, :force_t]
  port :func_sl_thold_0_b => [:rslt_lo_act_latch, :thold_b]
  port :d_mode_dc => [:rslt_lo_act_latch, :d_mode]
  port :sg_0 => [:rslt_lo_act_latch, :sg]
  port :delay_lclkr_dc => [:rslt_lo_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rslt_lo_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:rslt_lo_act_latch, :mpw2_b]
  port :rslt_lo_act_latch_scin => [:rslt_lo_act_latch, :scin]
  port :rslt_lo_act => [:rslt_lo_act_latch, :din]
  port [:rslt_lo_act_latch, :dout] => :rslt_lo_act_q

  behavior do
    sov <= lit(0, width: 414)
    ex2_retsel_d <= cat(dec_mul_ex1_mul_ret, dec_mul_ex1_mul_size, dec_mul_ex1_mul_imm)
    ex2_mulstage_shift <= cat(lit(0, width: 1), ex3_mulstage_q[3..1])
    ex1_mul_val <= reduce_or(dec_mul_ex1_mul_val)
    ex2_mulstage <= mux((ex2_mul_val_q == lit(1, width: 1)), lit(8, width: 4), ex2_mulstage_shift)
    ex2_flush <= reduce_or((ex2_mul_tid_q & cp_flush_q))
    ex3_flush <= reduce_or((ex3_mul_tid_q & cp_flush_q))
    ex4_flush <= reduce_or((ex4_mul_tid_q & cp_flush_q))
    ex5_flush <= reduce_or((ex5_mul_tid_q & cp_flush_q))
    ex3_mulstage_d <= (ex2_mulstage & (~ex2_flush.replicate(4)))
    ex4_mulstage_d <= (ex3_mulstage_q & (~ex3_flush.replicate(4)))
    ex5_mulstage_d <= (ex4_mulstage_q & (~ex4_flush.replicate(4)))
    ex6_mulstage_d <= (ex5_mulstage_q & (~ex5_flush.replicate(4)))
    mul_spr_running <= (ex5_mul_tid_q & reduce_or(ex5_mulstage_q).replicate(1))
    _mul_byp_ex5_abort_1 = (((exx_mul_abort_q[3] & (ex5_ret_mulhw | ex5_ret_mullw)) | (exx_mul_abort_q[2] & ex5_ret_mulli)) | (exx_mul_abort_q[1] & ex5_ret_mulld))
    mul_byp_ex5_abort <= (_mul_byp_ex5_abort_1 | (exx_mul_abort_q[0] & (ex5_ret_mulldo | ex5_ret_mulhd)))
    _ex3_bs_lo_sign_d_2 = ((((ex2_bs_sign & ex2_mul_sign_q) & (ex2_mulstage[2] | ex2_mulstage[0])) & ex2_mul_size_q) | ((ex2_bs_sign & ex2_mul_sign_q) & (~ex2_mul_size_q)))
    ex3_bs_lo_sign_d <= (_ex3_bs_lo_sign_d_2 | (((ex2_bs_sign & ex2_mul_sign_q) & ex2_mulstage[2]) & ex2_retsel_q[0]))
    _ex3_bd_lo_sign_d_3 = ((((ex2_bd_sign & ex2_mul_sign_q) & (ex2_mulstage[1] | ex2_mulstage[0])) & ex2_mul_size_q) | ((ex2_bd_sign & ex2_mul_sign_q) & (~ex2_mul_size_q)))
    ex3_bd_lo_sign_d <= (_ex3_bd_lo_sign_d_3 | ((ex2_bd_sign & ex2_mul_sign_q) & ex2_retsel_q[0]))
    ex2_mulsrc0_act <= reduce_or(ex2_mulstage)
    ex2_mulsrc1_act <= (ex2_mulstage[3] | ex2_mulstage[1])
    ex2_mulsrc_0 <= mux((ex2_mul_val_q == lit(1, width: 1)), byp_mul_ex2_rs1, cat(ex3_mulsrc_0_q[31..0], ex3_mulsrc_0_q[63..32]))
    ex2_mulsrc_1 <= mux((ex2_mul_val_q == lit(1, width: 1)), byp_mul_ex2_rs2, cat(ex3_mulsrc_1_q[31..0], ex3_mulsrc_1_q[63..32]))
    ex2_bd_sign <= mux(((ex2_mulstage[2] | ex2_mulstage[0]) == lit(1, width: 1)), ex3_mulsrc_1_q[31], ex2_mulsrc_1[31])
    ex2_bs_sign <= ex2_mulsrc_0[31]
    ex3_bs_lo <= ex3_mulsrc_0_q[31..0]
    ex3_bd_lo <= ex3_mulsrc_1_q[31..0]
    ex3_act <= reduce_or(ex3_mulstage_q)
    ex4_act <= reduce_or(ex4_mulstage_q)
    ex5_act <= reduce_or(ex5_mulstage_q)
    ex5_ci_d <= ((carry_32_dly1_q & ex4_mulstage_q[1]) | (ex5_cout_32 & ((ex4_mulstage_q[0] & ex4_retsel_q[1]) | (ex4_mulstage_q[2] & ex4_retsel_q[0]))))
    ex5_xi <= ex5_pp5_0s[64..1]
    ex5_yi <= mcore_ex5_pp5_0c_out[63..0]
    ex5_p <= (ex5_xi ^ ex5_yi)
    ex5_g <= (ex5_xi[62..0] & ex5_yi[62..0])
    ex5_t <= (ex5_xi[62..0] | ex5_yi[62..0])
    ex5_xi_b <= (~ex5_xi)
    ex5_yi_b <= (~ex5_yi)
    ex4_recyc_sh32 <= (ex4_retsel_q[1] & (ex4_mulstage_q[2] | ex4_mulstage_q[0]))
    ex4_recyc_sh00 <= (ex4_retsel_q[1] & ex4_mulstage_q[1])
    ex4_xtd_196_or <= (ex5_pp5_0s[68] | mcore_ex5_pp5_0c_out[67])
    ex4_xtd_196_and <= (ex5_pp5_0s[68] & mcore_ex5_pp5_0c_out[67])
    ex4_xtd_197_or <= (ex5_pp5_0s[67] | mcore_ex5_pp5_0c_out[66])
    ex4_xtd_197_and <= (ex5_pp5_0s[67] & mcore_ex5_pp5_0c_out[66])
    ex4_xtd_ge1 <= (ex4_xtd_196_or | ex4_xtd_197_or)
    ex4_xtd_ge2 <= (ex4_xtd_196_or | ex4_xtd_197_and)
    ex4_xtd_ge3 <= (ex4_xtd_196_and | (ex4_xtd_196_or & ex4_xtd_197_or))
    _ex4_xtd_4 = (((ex4_mulstage_q[2] & ex4_retsel_q[1]) & (~ex4_xtd_ge1)) | ((ex4_mulstage_q[1] & ex4_retsel_q[1]) & (~ex4_xtd_ge2)))
    ex4_xtd <= (_ex4_xtd_4 | ((ex4_mulstage_q[0] & ex4_retsel_q[1]) & (~ex4_xtd_ge3)))
    rslt_lo_act <= (ex6_mulstage_q[3] | ex6_mulstage_q[1])
    rslt_lo_d <= ex6_res_q[31..0]
    rslt_lo_dly_d <= rslt_lo_q
    ex5_ret_mulhw <= ((ex5_retsel_q[2] & (~ex5_retsel_q[1])) & (~ex5_retsel_q[0]))
    ex5_ret_mullw <= (((~ex5_retsel_q[2]) & (~ex5_retsel_q[1])) & (~ex5_retsel_q[0]))
    ex5_ret_mulli <= ex5_retsel_q[0]
    ex5_ret_mulld <= ((((~ex5_retsel_q[2]) & ex5_retsel_q[1]) & (~ex5_retsel_q[0])) & (~ex5_xer_ov_update_q))
    ex5_ret_mulldo <= ((((~ex5_retsel_q[2]) & ex5_retsel_q[1]) & (~ex5_retsel_q[0])) & ex5_xer_ov_update_q)
    ex5_ret_mulhd <= ((ex5_retsel_q[2] & ex5_retsel_q[1]) & (~ex5_retsel_q[0]))
    ex6_rslt_hw_d <= ex5_ret_mulhw.replicate(8)
    ex6_rslt_ld_li_d <= (ex5_ret_mulli | ex5_ret_mulld).replicate(8)
    ex6_rslt_ldo_d <= ex5_ret_mulldo.replicate(8)
    ex6_rslt_lw_hd_d <= (ex5_ret_mullw | ex5_ret_mulhd).replicate(8)
    _ex6_result_5 = ((cat(lit(0, width: 32), ex6_res_q[63..32]) & ex6_rslt_hw) | (cat(ex6_res_q[31..0], rslt_lo_q) & ex6_rslt_ld_li))
    ex6_result <= ((_ex6_result_5 | (cat(rslt_lo_q, rslt_lo_dly_q) & ex6_rslt_ldo)) | (ex6_res_q & ex6_rslt_lw_hd))
    ex5_all0_test_mid <= (((~ex5_p[32]) & (~ex5_cout_32)) | (ex5_p[32] & ex5_cout_32))
    ex5_all1_test_mid <= ((ex5_p[32] & (~ex5_cout_32)) | ((~ex5_p[32]) & ex5_cout_32))
    ex5_all0 <= reduce_and(ex5_all0_test)
    ex5_all1 <= reduce_and(ex5_all1_test)
    ex5_all0_lo <= reduce_and(cat((((~ex5_p[31..1]) & (~ex5_t[30..0])) | (ex5_p[31..1] & ex5_t[30..0])), ex5_all0_test_0_0))
    _ex5_all0_hi_6 = cat(
      (((~ex5_p[63..33]) & (~ex5_t[62..32])) | (ex5_p[63..33] & ex5_t[62..32])), ex5_all0_test_mid
    )
    ex5_all0_hi <= reduce_and(_ex5_all0_hi_6)
    _ex5_all1_hi_7 = cat(
      ((ex5_p[63..33] & (~ex5_g[62..32])) | ((~ex5_p[63..33]) & ex5_g[62..32])), ex5_all1_test_mid
    )
    ex5_all1_hi <= reduce_and(_ex5_all1_hi_7)
    ex6_cmp0_undef_d <= (ex5_ret_mulhw & ex5_spr_msr_cm_q)
    ex6_cmp0_sel_reshi_d <= (ex5_ret_mulhw | ((ex5_ret_mullw | ex5_ret_mulhd) & ex5_spr_msr_cm_q))
    ex6_cmp0_sel_reslo_d <= (((ex5_ret_mullw | ex5_ret_mulhd) & (~ex5_spr_msr_cm_q)) | (ex5_ret_mulld & ex5_spr_msr_cm_q))
    ex6_cmp0_sel_reslodly_d <= ((ex5_ret_mulld & (~ex5_spr_msr_cm_q)) | (ex5_ret_mulldo & ex5_spr_msr_cm_q))
    ex6_cmp0_sel_reslodly2_d <= (ex5_ret_mulldo & (~ex5_spr_msr_cm_q))
    _ex6_sign_rt_cmp0_8 = (((ex6_cmp0_sel_reshi_q & ex6_res_q[63]) | (ex6_cmp0_sel_reslo_q & ex6_res_q[31])) | (ex6_cmp0_sel_reslodly_q & rslt_lo_q[31]))
    ex6_sign_rt_cmp0 <= (_ex6_sign_rt_cmp0_8 | (ex6_cmp0_sel_reslodly2_q & rslt_lo_dly_q[31]))
    ex6_eq_sel_all0_hi_b_d <= (~ex5_ret_mulhw)
    ex6_eq_sel_all0_b_d <= (~((ex5_ret_mullw & ex5_spr_msr_cm_q) | (ex5_ret_mulhd & ex5_spr_msr_cm_q)))
    _ex6_eq_sel_all0_lo_b_d_9 = (((ex5_ret_mullw & (~ex5_spr_msr_cm_q)) | (ex5_ret_mulhd & (~ex5_spr_msr_cm_q))) | (ex5_ret_mulld & ex5_spr_msr_cm_q))
    ex6_eq_sel_all0_lo_b_d <= (~_ex6_eq_sel_all0_lo_b_d_9)
    ex6_eq_sel_all0_lo1_b_d <= (~(ex5_ret_mulldo & ex5_spr_msr_cm_q))
    ex6_eq_sel_all0_lo2_b_d <= (~ex5_ret_mulld)
    ex6_eq_sel_all0_lo3_b_d <= (~ex5_ret_mulldo)
    _ex6_eq_10 = (((ex6_eq_sel_all0_b_q | ex6_all0_q) & (ex6_eq_sel_all0_lo_b_q | ex6_all0_lo_q)) & (ex6_eq_sel_all0_lo1_b_q | all0_lo_dly1_q))
    _ex6_eq_11 = ((_ex6_eq_10 & (ex6_eq_sel_all0_lo2_b_q | all0_lo_dly2_q)) & (ex6_eq_sel_all0_lo3_b_q | all0_lo_dly3_q))
    ex6_eq <= (_ex6_eq_11 & (ex6_eq_sel_all0_hi_b_q | ex6_all0_hi_q))
    ex6_cmp0_eq <= (ex6_eq & (~ex6_cmp0_undef_q))
    ex6_cmp0_gt <= (((~ex6_sign_rt_cmp0) & (~ex6_eq)) & (~ex6_cmp0_undef_q))
    ex6_cmp0_lt <= ((ex6_sign_rt_cmp0 & (~ex6_eq)) & (~ex6_cmp0_undef_q))
    _ex6_xer_ov_12 = (ex6_ret_mullw_q & (((~ex6_res_q[31]) & (~ex6_all0_hi_q)) | (ex6_res_q[31] & (~ex6_all1_hi_q))))
    ex6_xer_ov <= (_ex6_xer_ov_12 | (ex6_ret_mulldo_q & (((~rslt_lo_q[31]) & (~ex6_all0_q)) | (rslt_lo_q[31] & (~ex6_all1_q)))))
    ex6_xer_ov_gated <= ((ex6_xer_ov & ex6_xer_ov_update_q) | (ex6_xer_src_q[8] & (~ex6_xer_ov_update_q)))
    ex6_xer_so <= (ex6_xer_src_q[9] | (ex6_xer_ov & ex6_xer_ov_update_q))
    mul_byp_ex6_rt <= ex6_result
    mul_byp_ex6_cr <= cat(ex6_cmp0_lt, ex6_cmp0_gt, ex6_cmp0_eq, ex6_xer_so)
    mul_byp_ex6_xer <= cat(ex6_xer_so, ex6_xer_ov_gated, ex6_xer_src_q[7..0])
    ex4_mul_done_d <= reduce_or((ex3_ready_stage & ex3_mulstage_q))
    mul_byp_ex5_ord_done <= ((ex5_mul_done_q & ex5_mul_is_ord_q) & (~ex5_flush))
    mul_byp_ex5_done <= ((ex5_mul_done_q & (~ex5_mul_is_ord_q)) & (~ex5_flush))
    siv <= cat(sov[412..0], scan_in)
    scan_out <= sov[413]
    mcore_scan_in <= siv[413]
    _mcore_ex4_recycle_c_13 = ((ex4_recyc_sh00.replicate(66) & mcore_ex5_pp5_0c_out[65..0]) | (ex4_recyc_sh32.replicate(66) & cat(lit(0, width: 32), mcore_ex5_pp5_0c_out[65..32])))
    mcore_ex4_recycle_c <= cat(ex4_recycle_c_68_68, ex4_recycle_c_67_67, _mcore_ex4_recycle_c_13)
    ex5_res <= cla64ci_sum
    ex2_spr_msr_cm_latch_scin <= siv[412]
    ex3_spr_msr_cm_latch_scin <= siv[411]
    ex4_spr_msr_cm_latch_scin <= siv[410]
    ex5_spr_msr_cm_latch_scin <= siv[409]
    ex2_mul_is_ord_latch_scin <= siv[408]
    ex3_mul_is_ord_latch_scin <= siv[407]
    ex4_mul_is_ord_latch_scin <= siv[406]
    ex5_mul_is_ord_latch_scin <= siv[405]
    ex3_xer_src_latch_scin <= siv[404..395]
    ex4_xer_src_latch_scin <= siv[394..385]
    ex5_xer_src_latch_scin <= siv[384..375]
    ex6_xer_src_latch_scin <= siv[374..365]
    ex2_mul_val_latch_act <= lit(1, width: 1)
    ex2_mul_val_latch_scin <= siv[364]
    ex3_mulstage_latch_act <= lit(1, width: 1)
    ex3_mulstage_latch_scin <= siv[363..360]
    ex4_mulstage_latch_act <= lit(1, width: 1)
    ex4_mulstage_latch_scin <= siv[359..356]
    ex5_mulstage_latch_act <= lit(1, width: 1)
    ex5_mulstage_latch_scin <= siv[355..352]
    ex6_mulstage_latch_act <= lit(1, width: 1)
    ex6_mulstage_latch_scin <= siv[351..348]
    ex2_retsel_latch_scin <= siv[347..345]
    ex3_retsel_latch_scin <= siv[344..342]
    ex4_retsel_latch_act <= lit(1, width: 1)
    ex4_retsel_latch_scin <= siv[341..339]
    ex5_retsel_latch_act <= lit(1, width: 1)
    ex5_retsel_latch_scin <= siv[338..336]
    exx_mul_abort_latch_act <= lit(1, width: 1)
    exx_mul_abort_latch_scin <= siv[338..333]
    ex4_mul_done_latch_act <= lit(1, width: 1)
    ex4_mul_done_latch_scin <= siv[332]
    ex5_mul_done_latch_act <= lit(1, width: 1)
    ex5_mul_done_latch_scin <= siv[331]
    ex2_is_recform_latch_scin <= siv[330]
    ex3_is_recform_latch_act <= lit(1, width: 1)
    ex3_is_recform_latch_scin <= siv[329]
    ex4_is_recform_latch_act <= lit(1, width: 1)
    ex4_is_recform_latch_scin <= siv[328]
    ex5_is_recform_latch_act <= lit(1, width: 1)
    ex5_is_recform_latch_scin <= siv[327]
    ex6_is_recform_latch_act <= lit(1, width: 1)
    ex6_is_recform_latch_scin <= siv[326]
    ex2_xer_ov_update_latch_scin <= siv[325]
    ex3_xer_ov_update_latch_act <= lit(1, width: 1)
    ex3_xer_ov_update_latch_scin <= siv[324]
    ex4_xer_ov_update_latch_act <= lit(1, width: 1)
    ex4_xer_ov_update_latch_scin <= siv[323]
    ex5_xer_ov_update_latch_act <= lit(1, width: 1)
    ex5_xer_ov_update_latch_scin <= siv[322]
    ex6_xer_ov_update_latch_act <= lit(1, width: 1)
    ex6_xer_ov_update_latch_scin <= siv[321]
    ex2_mul_size_latch_scin <= siv[320]
    ex2_mul_sign_latch_scin <= siv[319]
    ex3_bs_lo_sign_latch_act <= lit(1, width: 1)
    ex3_bs_lo_sign_latch_scin <= siv[318]
    ex3_bd_lo_sign_latch_act <= lit(1, width: 1)
    ex3_bd_lo_sign_latch_scin <= siv[317]
    ex6_all0_latch_act <= lit(1, width: 1)
    ex6_all0_latch_scin <= siv[316]
    ex6_all1_latch_act <= lit(1, width: 1)
    ex6_all1_latch_scin <= siv[315]
    ex6_all0_lo_latch_act <= lit(1, width: 1)
    ex6_all0_lo_latch_scin <= siv[314]
    ex6_all0_hi_latch_act <= lit(1, width: 1)
    ex6_all0_hi_latch_scin <= siv[313]
    ex6_all1_hi_latch_act <= lit(1, width: 1)
    ex6_all1_hi_latch_scin <= siv[312]
    ex5_ci_latch_act <= lit(1, width: 1)
    ex5_ci_latch_scin <= siv[311]
    ex6_res_latch_scin <= siv[310..247]
    carry_32_dly1_latch_act <= lit(1, width: 1)
    carry_32_dly1_latch_scin <= siv[246]
    all0_lo_dly1_latch_act <= lit(1, width: 1)
    all0_lo_dly1_latch_scin <= siv[245]
    all0_lo_dly2_latch_act <= lit(1, width: 1)
    all0_lo_dly2_latch_scin <= siv[244]
    all0_lo_dly3_latch_act <= lit(1, width: 1)
    all0_lo_dly3_latch_scin <= siv[243]
    rslt_lo_latch_scin <= siv[242..211]
    rslt_lo_dly_latch_scin <= siv[210..179]
    ex3_mulsrc_0_latch_scin <= siv[178..115]
    ex3_mulsrc_1_latch_scin <= siv[114..51]
    ex6_rslt_hw_latch_scin <= siv[50..43]
    ex6_rslt_ld_li_latch_scin <= siv[42..35]
    ex6_rslt_ldo_latch_scin <= siv[34..27]
    ex6_rslt_lw_hd_latch_scin <= siv[26..19]
    ex6_cmp0_sel_reshi_latch_scin <= siv[18]
    ex6_cmp0_sel_reslo_latch_scin <= siv[17]
    ex6_cmp0_sel_reslodly_latch_scin <= siv[16]
    ex6_cmp0_sel_reslodly2_latch_scin <= siv[15]
    ex6_eq_sel_all0_b_latch_scin <= siv[14]
    ex6_eq_sel_all0_lo_b_latch_scin <= siv[12]
    ex6_eq_sel_all0_hi_b_latch_scin <= siv[13]
    ex6_eq_sel_all0_lo1_b_latch_scin <= siv[11]
    ex6_eq_sel_all0_lo2_b_latch_scin <= siv[10]
    ex6_eq_sel_all0_lo3_b_latch_scin <= siv[9]
    ex6_ret_mullw_latch_scin <= siv[8]
    ex6_ret_mulldo_latch_scin <= siv[7]
    ex6_cmp0_undef_latch_scin <= siv[6]
    cp_flush_latch_act <= lit(1, width: 1)
    cp_flush_latch_scin <= siv[5]
    ex2_mul_tid_latch_act <= lit(1, width: 1)
    ex2_mul_tid_latch_scin <= siv[4]
    ex3_mul_tid_latch_scin <= siv[3]
    ex4_mul_tid_latch_scin <= siv[2]
    ex5_mul_tid_latch_scin <= siv[1]
    rslt_lo_act_latch_act <= lit(1, width: 1)
    rslt_lo_act_latch_scin <= siv[0]
    exx_mul_abort_d_0_0 <= exx_mul_abort_q[1]
    exx_mul_abort_d_1_1 <= exx_mul_abort_q[2]
    exx_mul_abort_d_2_2 <= exx_mul_abort_q[3]
    exx_mul_abort_d_3_3 <= exx_mul_abort_q[4]
    exx_mul_abort_d_4_4 <= exx_mul_abort_q[5]
    exx_mul_abort_d <= cat(
      byp_mul_ex2_abort, exx_mul_abort_d_4_4, exx_mul_abort_d_3_3, exx_mul_abort_d_2_2,
      exx_mul_abort_d_1_1, exx_mul_abort_d_0_0
    )
    ex5_pp5_0c <= cat(mcore_ex5_pp5_0c_out, lit(0, width: 1))
    _ex4_recycle_s_66_0_14 = (ex4_recyc_sh32.replicate(67) & cat(ex4_xtd.replicate(32), ex5_pp5_0s[66..33], lit(0, width: 1)))
    ex4_recycle_s_66_0 <= ((ex4_recyc_sh00.replicate(67) & ex5_pp5_0s[66..0]) | _ex4_recycle_s_66_0_14)
    ex4_recycle_s_67_67 <= (ex5_pp5_0s[67] & (ex4_retsel_q[1] & (~ex4_mulstage_q[3])))
    ex4_recycle_s_68_68 <= (ex5_pp5_0s[68] & (ex4_retsel_q[1] & (~ex4_mulstage_q[3])))
    ex4_recycle_s <= cat(ex4_recycle_s_68_68, ex4_recycle_s_67_67, ex4_recycle_s_66_0)
    _ex4_recycle_c_66_0_15 = (ex4_recyc_sh32.replicate(67) & cat(lit(0, width: 32), mcore_ex5_pp5_0c_out[65..32], lit(0, width: 1)))
    ex4_recycle_c_66_0 <= ((ex4_recyc_sh00.replicate(67) & cat(mcore_ex5_pp5_0c_out[65..0], lit(0, width: 1))) | _ex4_recycle_c_66_0_15)
    ex4_recycle_c_67_67 <= (mcore_ex5_pp5_0c_out[66] & (ex4_retsel_q[1] & (~ex4_mulstage_q[3])))
    ex4_recycle_c_68_68 <= (mcore_ex5_pp5_0c_out[67] & (ex4_retsel_q[1] & (~ex4_mulstage_q[3])))
    ex4_recycle_c <= cat(ex4_recycle_c_68_68, ex4_recycle_c_67_67, ex4_recycle_c_66_0)
    ex6_rslt_hw_7_0 <= ex6_rslt_hw_q[0].replicate(8)
    ex6_rslt_hw_15_8 <= ex6_rslt_hw_q[1].replicate(8)
    ex6_rslt_hw_23_16 <= ex6_rslt_hw_q[2].replicate(8)
    ex6_rslt_hw_31_24 <= ex6_rslt_hw_q[3].replicate(8)
    ex6_rslt_hw_39_32 <= ex6_rslt_hw_q[4].replicate(8)
    ex6_rslt_hw_47_40 <= ex6_rslt_hw_q[5].replicate(8)
    ex6_rslt_hw_55_48 <= ex6_rslt_hw_q[6].replicate(8)
    ex6_rslt_hw_63_56 <= ex6_rslt_hw_q[7].replicate(8)
    ex6_rslt_hw <= cat(
      ex6_rslt_hw_63_56, ex6_rslt_hw_55_48, ex6_rslt_hw_47_40, ex6_rslt_hw_39_32, ex6_rslt_hw_31_24,
      ex6_rslt_hw_23_16, ex6_rslt_hw_15_8, ex6_rslt_hw_7_0
    )
    ex6_rslt_ld_li_7_0 <= ex6_rslt_ld_li_q[0].replicate(8)
    ex6_rslt_ld_li_15_8 <= ex6_rslt_ld_li_q[1].replicate(8)
    ex6_rslt_ld_li_23_16 <= ex6_rslt_ld_li_q[2].replicate(8)
    ex6_rslt_ld_li_31_24 <= ex6_rslt_ld_li_q[3].replicate(8)
    ex6_rslt_ld_li_39_32 <= ex6_rslt_ld_li_q[4].replicate(8)
    ex6_rslt_ld_li_47_40 <= ex6_rslt_ld_li_q[5].replicate(8)
    ex6_rslt_ld_li_55_48 <= ex6_rslt_ld_li_q[6].replicate(8)
    ex6_rslt_ld_li_63_56 <= ex6_rslt_ld_li_q[7].replicate(8)
    ex6_rslt_ld_li <= cat(
      ex6_rslt_ld_li_63_56, ex6_rslt_ld_li_55_48, ex6_rslt_ld_li_47_40, ex6_rslt_ld_li_39_32,
      ex6_rslt_ld_li_31_24, ex6_rslt_ld_li_23_16, ex6_rslt_ld_li_15_8, ex6_rslt_ld_li_7_0
    )
    ex6_rslt_ldo_7_0 <= ex6_rslt_ldo_q[0].replicate(8)
    ex6_rslt_ldo_15_8 <= ex6_rslt_ldo_q[1].replicate(8)
    ex6_rslt_ldo_23_16 <= ex6_rslt_ldo_q[2].replicate(8)
    ex6_rslt_ldo_31_24 <= ex6_rslt_ldo_q[3].replicate(8)
    ex6_rslt_ldo_39_32 <= ex6_rslt_ldo_q[4].replicate(8)
    ex6_rslt_ldo_47_40 <= ex6_rslt_ldo_q[5].replicate(8)
    ex6_rslt_ldo_55_48 <= ex6_rslt_ldo_q[6].replicate(8)
    ex6_rslt_ldo_63_56 <= ex6_rslt_ldo_q[7].replicate(8)
    ex6_rslt_ldo <= cat(
      ex6_rslt_ldo_63_56, ex6_rslt_ldo_55_48, ex6_rslt_ldo_47_40, ex6_rslt_ldo_39_32,
      ex6_rslt_ldo_31_24, ex6_rslt_ldo_23_16, ex6_rslt_ldo_15_8, ex6_rslt_ldo_7_0
    )
    ex6_rslt_lw_hd_7_0 <= ex6_rslt_lw_hd_q[0].replicate(8)
    ex6_rslt_lw_hd_15_8 <= ex6_rslt_lw_hd_q[1].replicate(8)
    ex6_rslt_lw_hd_23_16 <= ex6_rslt_lw_hd_q[2].replicate(8)
    ex6_rslt_lw_hd_31_24 <= ex6_rslt_lw_hd_q[3].replicate(8)
    ex6_rslt_lw_hd_39_32 <= ex6_rslt_lw_hd_q[4].replicate(8)
    ex6_rslt_lw_hd_47_40 <= ex6_rslt_lw_hd_q[5].replicate(8)
    ex6_rslt_lw_hd_55_48 <= ex6_rslt_lw_hd_q[6].replicate(8)
    ex6_rslt_lw_hd_63_56 <= ex6_rslt_lw_hd_q[7].replicate(8)
    ex6_rslt_lw_hd <= cat(
      ex6_rslt_lw_hd_63_56, ex6_rslt_lw_hd_55_48, ex6_rslt_lw_hd_47_40, ex6_rslt_lw_hd_39_32,
      ex6_rslt_lw_hd_31_24, ex6_rslt_lw_hd_23_16, ex6_rslt_lw_hd_15_8, ex6_rslt_lw_hd_7_0
    )
    ex5_all0_test_0_0 <= (((~ex5_p[0]) & (~ex5_ci_q)) | (ex5_p[0] & ex5_ci_q))
    ex5_all0_test_63_1 <= (((~ex5_p[63..1]) & (~ex5_t)) | (ex5_p[63..1] & ex5_t))
    ex5_all0_test <= cat(ex5_all0_test_63_1, ex5_all0_test_0_0)
    ex5_all1_test_0_0 <= ((ex5_p[0] & (~ex5_ci_q)) | ((~ex5_p[0]) & ex5_ci_q))
    ex5_all1_test_63_1 <= ((ex5_p[63..1] & (~ex5_g)) | ((~ex5_p[63..1]) & ex5_g))
    ex5_all1_test <= cat(ex5_all1_test_63_1, ex5_all1_test_0_0)
    ex3_ready_stage_0_0 <= (((((~ex3_retsel_q[2]) & ex3_retsel_q[1]) & (~ex3_retsel_q[0])) & ex3_xer_ov_update_q) | ((ex3_retsel_q[2] & ex3_retsel_q[1]) & (~ex3_retsel_q[0])))
    ex3_ready_stage_1_1 <= ((((~ex3_retsel_q[2]) & ex3_retsel_q[1]) & (~ex3_retsel_q[0])) & (~ex3_xer_ov_update_q))
    ex3_ready_stage_2_2 <= ex3_retsel_q[0]
    ex3_ready_stage_3_3 <= ((~ex3_retsel_q[1]) & (~ex3_retsel_q[0]))
    ex3_ready_stage <= cat(ex3_ready_stage_3_3, ex3_ready_stage_2_2, ex3_ready_stage_1_1, ex3_ready_stage_0_0)
  end
end
