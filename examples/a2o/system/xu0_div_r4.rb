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
# //  Description:  XU Divide
# //
# //*****************************************************************************

# dev/verilog/work/xu0_div_r4.v:37 (fixed configuration)
class Xu0DivR4 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu0_div_r4"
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
  input :dec_div_ex1_div_ctr, width: 8
  input :dec_div_ex1_div_act
  input :dec_div_ex1_div_val
  input :dec_div_ex1_div_sign
  input :dec_div_ex1_div_size
  input :dec_div_ex1_div_extd
  input :dec_div_ex1_div_recform
  input :dec_div_ex1_xer_ov_update
  input :byp_div_ex2_rs1, width: 64
  input :byp_div_ex2_rs2, width: 64
  input :byp_div_ex2_xer, width: 10
  input :cp_flush
  output :div_byp_ex4_rt, width: 64
  output :div_byp_ex4_done
  output :div_byp_ex4_xer, width: 10
  output :div_byp_ex4_cr, width: 4
  input :ex1_spr_msr_cm
  output :div_spr_running

  wire :perf_divrunning_q
  wire :perf_divrunning_d
  wire :ex2_div_ctr_q, width: 8
  wire :ex2_div_val_q
  wire :ex2_div_sign_q
  wire :ex2_div_size_q
  wire :ex2_div_extd_q
  wire :ex2_div_recform_q
  wire :ex2_xer_ov_update_q
  wire :ex3_div_val_q
  wire :ex3_cycle_act_d
  wire :ex3_cycle_act_q
  wire :ex3_cycles_d, width: 8
  wire :ex3_cycles_q, width: 8
  wire :ex3_denom_d, width: 66
  wire :ex3_denom_q, width: 66
  wire :ex3_dmask_d, width: 66
  wire :ex3_dmask_q, width: 66
  wire :ex3_dmask_q2, width: 66
  wire :ex3_div_ovf_q
  wire :ex3_xer_ov_update_q
  wire :ex3_div_recform_q
  wire :ex3_div_size_q
  wire :ex3_div_sign_q
  wire :ex3_div_extd_q
  wire :ex3_2s_rslt_q
  wire :ex3_div_done_q
  wire :ex4_div_val_q
  wire :ex4_cycle_watch_d
  wire :ex4_cycle_watch_q
  wire :ex4_quot_watch_d
  wire :ex4_quot_watch_q
  wire :ex4_quot_watch_d_old
  wire :ex4_div_ovf_d
  wire :ex4_div_ovf_q
  wire :ex4_xer_ov_update_q
  wire :ex4_div_done_d
  wire :ex4_div_done_q
  wire :ex5_div_done_d
  wire :ex5_div_done_q
  wire :ex4_quotient_d, width: 64
  wire :ex4_quotient_q, width: 64
  wire :ex4_div_recform_q
  wire :ex4_div_size_q
  wire :ex4_2s_rslt_q
  wire :ex4_div_rt_d, width: 64
  wire :ex4_div_rt_q, width: 64
  wire :ex3_numer_eq_zero_q
  wire :ex3_numer_eq_zero_d
  wire :ex3_div_ovf_cond3
  wire :ex4_div_ovf_cond3_q
  wire :ex2_spr_msr_cm_q
  wire :xersrc_q, width: 10
  wire :cp_flush_q
  wire :ex2_div_tid_q
  wire :ex1_div_tid
  wire :ex3_div_tid_q
  wire :ex2_cycles_sel0
  wire :ex2_cycles_sel1
  wire :ex2_cycles_sel2
  wire :ex3_oddshift_d
  wire :ex3_oddshift_q
  wire :ex3_oddshift
  wire :ex3_oddshift_set
  wire :ex3_oddshift_done
  wire :ex2_div_cnt_done
  wire :ex2_div_cnt_almost_done
  wire :ex2_div_almost_done
  wire :ex3_denom_shift_ctrl
  wire :ex3_denom_shift_ctrl0
  wire :ex3_denom_shift_ctrl1
  wire :ex3_denom_shift_ctrl2
  wire :ex3_dmask_shift_ctrl0
  wire :ex3_dmask_shift_ctrl1
  wire :ex3_dmask_shift_ctrl2
  wire :ex3_divrunning_d
  wire :ex3_divrunning_q
  wire :ex3_divrunning
  wire :ex3_divrunning_set
  wire :ex4_divrunning_act_d
  wire :ex4_divrunning_act_q
  wire :divrunning_act
  wire :ex4_divrunning_act_set
  wire :ex3_lev0_csaout_sum, width: 67
  wire :ex3_lev0_csaout_carry, width: 67
  wire :ex3_lev0_csaoutsh_sum, width: 67
  wire :ex3_lev0_csaoutsh_carry, width: 67
  wire :ex3_lev0_csaout_carryout, width: 67
  wire :ex3_lev0_csaout_carryout_oddshift, width: 67
  wire :ex3_lev1_csaout_sum, width: 67
  wire :ex3_lev1_csaout_carry, width: 67
  wire :ex3_lev2_csaout_sum, width: 67
  wire :ex3_lev2_csaout_carry, width: 67
  wire :ex3_lev3_csaout_sum, width: 67
  wire :ex3_lev3_csaout_carry, width: 67
  wire :ex3_lev1_csaout_carryout, width: 67
  wire :ex3_lev2_csaout_carryout, width: 67
  wire :ex3_lev3_csaout_carryout, width: 67
  wire :ex3_lev22_csaout_carryout, width: 67
  wire :ex3_lev22_csaout_sum, width: 67
  wire :ex3_lev22_csaout_carry, width: 67
  wire :ex3_numer_d, width: 67
  wire :ex3_numer_q, width: 67
  wire :ex3_PR_sum_d, width: 67
  wire :ex3_PR_sum_q, width: 67
  wire :ex3_PR_carry_d, width: 67
  wire :ex3_PR_carry_q, width: 67
  wire :ex3_PR_sum_shift, width: 67
  wire :ex3_PR_sum_final, width: 67
  wire :ex3_PR_carry_shift, width: 67
  wire :ex3_PR_carry_final, width: 67
  wire :ex3_PR_sum_q_shifted, width: 67
  wire :ex3_PR_carry_q_shifted, width: 67
  wire :ex3_quotient_ovf_cond4
  wire :ex3_quotient_ovf_cond4_wd
  wire :ex3_quotient_ovf_cond4_dw
  wire :ex3_PR_shiftctrl1
  wire :ex3_PR_shiftctrl2
  wire :ex3_PR_shiftctrl3
  wire :ex3_q_bit0
  wire :ex3_q_bit0_cin
  wire :ex3_q_bit1
  wire :ex3_q_bit1_cin
  wire :ex3_q_bit2
  wire :ex3_q_bit2_cin
  wire :ex3_q_bit3
  wire :ex3_q_bit3_cin
  wire :ex3_q_bit22_sel, width: 2
  wire :ex3_nq_bit0
  wire :ex3_nq_bit1
  wire :ex3_nq_bit2
  wire :ex3_nq_bit3
  wire :ex3_q_bit22
  wire :ex3_nq_bit22
  wire :ex4_div_rt, width: 64
  wire :ex3_Qin_lev0, width: 64
  wire :ex3_QMin_lev0, width: 64
  wire :ex3_Qin_lev1, width: 64
  wire :ex3_QMin_lev1, width: 64
  wire :ex3_Qin_lev0_sel0
  wire :ex3_Qin_lev0_sel1
  wire :ex3_QMin_lev0_sel0
  wire :ex3_QMin_lev0_sel1
  wire :ex3_QMin_lev0_sel2
  wire :ex3_Qin_lev1_sel0
  wire :ex3_Qin_lev1_sel1
  wire :ex3_Qin_lev1_sel2
  wire :ex3_Qin_lev1_selinit
  wire :ex3_QMin_lev1_sel0
  wire :ex3_QMin_lev1_sel1
  wire :ex3_QMin_lev1_sel2
  wire :ex3_QMin_lev1_selinit
  wire :ex3_sum4, width: 4
  wire :ex3_sum4addres, width: 4
  wire :ex3_sum4_lev1, width: 4
  wire :ex3_sum4_lev2, width: 4
  wire :ex3_sum4_lev3, width: 4
  wire :ex3_lev0_selD
  wire :ex3_lev0_selnD
  wire :ex3_lev0_sel0
  wire :ex3_lev22_selD
  wire :ex3_lev22_selnD
  wire :ex3_lev22_sel0
  wire :ex3_denomQ_lev0, width: 66
  wire :ex3_denomQ_lev22, width: 66
  wire :ex3_Q_sel0
  wire :ex3_Q_sel1
  wire :ex3_Q_sel2
  wire :ex3_Q_q, width: 64
  wire :ex3_Q_d, width: 64
  wire :ex3_QM_q, width: 64
  wire :ex3_QM_d, width: 64
  wire :ex3_add_rslt, width: 67
  wire :ex3_add_rslt_sign_d
  wire :ex3_add_rslt_sign_q
  wire :ex3_quotient_correction
  wire :ex4_quotient_correction
  wire :ex4_div_rt_op1, width: 64
  wire :ex4_div_rt_op2, width: 64
  wire :ex4_addop_sel0
  wire :ex4_addop_sel1
  wire :ex4_addop_sel2
  wire :ex4_addop_sel3
  wire :unused
  wire :sov, width: 655
  wire :siv, width: 655
  wire :ex3_denom_norm, width: 66
  wire :ex2_denom, width: 64
  wire :ex2_numer, width: 64
  wire :mask, width: 66
  wire :ex3_sub_rslt, width: 67
  wire :ex2_div_done
  wire :ex2_num_cmp0_lo_nomsb
  wire :ex2_num_cmp0_hi_nomsb
  wire :ex2_num_cmp0_lo
  wire :ex2_num_cmp0_hi
  wire :ex2_den_cmp0_lo
  wire :ex2_den_cmp0_hi
  wire :ex2_den_cmp1_lo
  wire :ex2_den_cmp1_hi
  wire :ex4_qot_cmp0_lo
  wire :ex4_qot_cmp0_hi
  wire :ex2_div_ovf_cond1_wd
  wire :ex2_div_ovf_cond1_dw
  wire :ex2_div_ovf_cond1
  wire :ex2_div_ovf_cond2
  wire :ex3_div_ovf_cond4
  wire :ex3_rslt_sign
  wire :ex3_den_eq_num
  wire :ex3_den_gte_num
  wire :ex2_div_ovf
  wire :ex2_divsrc_0, width: 64
  wire :ex2_divsrc_0_2s, width: 64
  wire :ex2_divsrc_1, width: 64
  wire :ex2_divsrc_1_2s, width: 64
  wire :ex2_2s_rslt
  wire :ex2_src0_sign
  wire :ex2_src1_sign
  wire :ex4_cmp0_undef
  wire :ex4_cmp0_eq
  wire :ex4_cmp0_gt
  wire :ex4_cmp0_lt
  wire :ex4_quotient_2s, width: 64
  wire :ex3_cycles_din, width: 8
  wire :ex3_cycles_gt_64
  wire :ex3_cycles_gt_32
  wire :ex4_lt
  wire :ex3_denom_rot, width: 66
  wire :ex3_denom_rot2, width: 66
  wire :ex1_div_val
  wire :ex1_div_v
  wire :ex2_div_val
  wire :div_flush
  wire :div_flush_1d
  wire :div_flush_2d
  wire :tiup
  wire :tidn
  wire :ex2_div_ctr_latch_scin, width: 8
  wire :ex2_div_ctr_latch_scout, width: 8
  wire :ex2_div_val_latch_scin
  wire :ex2_div_val_latch_scout
  wire :ex2_div_sign_latch_scin
  wire :ex2_div_sign_latch_scout
  wire :ex2_div_size_latch_scin
  wire :ex2_div_size_latch_scout
  wire :ex2_div_extd_latch_scin
  wire :ex2_div_extd_latch_scout
  wire :ex2_div_recform_latch_scin
  wire :ex2_div_recform_latch_scout
  wire :ex2_xer_ov_update_latch_scin
  wire :ex2_xer_ov_update_latch_scout
  wire :ex3_div_val_latch_scin
  wire :ex3_div_val_latch_scout
  wire :ex3_cycle_act_latch_scin
  wire :ex3_cycle_act_latch_scout
  wire :ex3_cycles_latch_scin, width: 8
  wire :ex3_cycles_latch_scout, width: 8
  wire :ex3_denom_latch_scin, width: 66
  wire :ex3_denom_latch_scout, width: 66
  wire :ex3_numer_latch_scin, width: 67
  wire :ex3_numer_latch_scout, width: 67
  wire :ex3_PR_sum_latch_scin, width: 67
  wire :ex3_PR_sum_latch_scout, width: 67
  wire :ex3_PR_carry_latch_scin, width: 67
  wire :ex3_PR_carry_latch_scout, width: 67
  wire :ex3_Q_latch_scin, width: 64
  wire :ex3_Q_latch_scout, width: 64
  wire :ex3_QM_latch_scin, width: 64
  wire :ex3_QM_latch_scout, width: 64
  wire :ex3_oddshift_latch_scin
  wire :ex3_oddshift_latch_scout
  wire :ex3_divrunning_latch_scin
  wire :ex3_divrunning_latch_scout
  wire :ex4_divrunning_act_latch_scin
  wire :ex4_divrunning_act_latch_scout
  wire :ex3_divflush_1d_latch_scin
  wire :ex3_divflush_1d_latch_scout
  wire :ex4_divflush_2d_latch_scin
  wire :ex4_divflush_2d_latch_scout
  wire :ex3_add_rslt_sign_latch_scin
  wire :ex3_add_rslt_sign_latch_scout
  wire :ex3_quotient_correction_latch_scin
  wire :ex3_quotient_correction_latch_scout
  wire :ex3_dmask_latch_scin, width: 66
  wire :ex3_dmask_latch_scout, width: 66
  wire :ex3_div_ovf_latch_scin
  wire :ex3_div_ovf_latch_scout
  wire :ex3_xer_ov_update_latch_scin
  wire :ex3_xer_ov_update_latch_scout
  wire :ex3_div_recform_latch_scin
  wire :ex3_div_recform_latch_scout
  wire :ex3_div_size_latch_scin
  wire :ex3_div_size_latch_scout
  wire :ex3_div_sign_latch_scin
  wire :ex3_div_sign_latch_scout
  wire :ex3_div_extd_latch_scin
  wire :ex3_div_extd_latch_scout
  wire :ex3_2s_rslt_latch_scin
  wire :ex3_2s_rslt_latch_scout
  wire :ex3_div_done_latch_scin
  wire :ex3_div_done_latch_scout
  wire :ex4_div_val_latch_scin
  wire :ex4_div_val_latch_scout
  wire :ex4_cycle_watch_latch_scin
  wire :ex4_cycle_watch_latch_scout
  wire :ex4_quot_watch_latch_scin
  wire :ex4_quot_watch_latch_scout
  wire :ex4_div_ovf_latch_scin
  wire :ex4_div_ovf_latch_scout
  wire :ex4_xer_ov_update_latch_scin
  wire :ex4_xer_ov_update_latch_scout
  wire :ex4_div_done_latch_scin
  wire :ex4_div_done_latch_scout
  wire :ex5_div_done_latch_scin
  wire :ex5_div_done_latch_scout
  wire :ex4_quotient_latch_scin, width: 64
  wire :ex4_quotient_latch_scout, width: 64
  wire :ex4_div_recform_latch_scin
  wire :ex4_div_recform_latch_scout
  wire :ex4_div_size_latch_scin
  wire :ex4_div_size_latch_scout
  wire :ex4_2s_rslt_latch_scin
  wire :ex4_2s_rslt_latch_scout
  wire :ex4_div_rt_latch_scin, width: 64
  wire :ex4_div_rt_latch_scout, width: 64
  wire :ex4_div_ovf_cond3_latch_scin
  wire :ex4_div_ovf_cond3_latch_scout
  wire :ex2_spr_msr_cm_latch_scin
  wire :ex2_spr_msr_cm_latch_scout
  wire :ex3_numer_eq_zero_latch_scin
  wire :ex3_numer_eq_zero_latch_scout
  wire :xersrc_latch_scin, width: 10
  wire :xersrc_latch_scout, width: 10
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :ex2_div_tid_latch_scin
  wire :ex2_div_tid_latch_scout
  wire :ex3_div_tid_latch_scin
  wire :ex3_div_tid_latch_scout
  wire :perf_divrunning_latch_act
  wire :perf_divrunning_latch_scin
  wire :perf_divrunning_latch_scout
  wire :ex2_denom_31_0, width: 32
  wire :ex2_denom_63_32, width: 32
  wire :ex2_numer_31_0, width: 32
  wire :ex2_numer_63_32, width: 32
  wire :ex3_denom_rot_31_0, width: 32
  wire :ex3_denom_rot_64_32, width: 33
  wire :ex3_denom_rot_65_65
  wire :ex3_denom_rot2_31_0, width: 32
  wire :ex3_denom_rot2_63_32, width: 32
  wire :ex3_denom_rot2_64_64
  wire :ex3_denom_rot2_65_65
  wire :ex4_div_rt_31_0, width: 32
  wire :ex4_div_rt_63_32, width: 32
  wire :div_byp_ex4_xer_7_0, width: 8
  wire :div_byp_ex4_xer_8_8
  wire :div_byp_ex4_xer_9_9

  instance :ex2_div_ctr_latch, TriRlmregP16
  port :vdd => [:ex2_div_ctr_latch, :vd]
  port :gnd => [:ex2_div_ctr_latch, :gd]
  port :clk => [:ex2_div_ctr_latch, :clk]
  port :rst => [:ex2_div_ctr_latch, :rst]
  port :dec_div_ex1_div_act => [:ex2_div_ctr_latch, :act]
  port :func_sl_force => [:ex2_div_ctr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_div_ctr_latch, :thold_b]
  port :d_mode_dc => [:ex2_div_ctr_latch, :d_mode]
  port :sg_0 => [:ex2_div_ctr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_div_ctr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_div_ctr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_div_ctr_latch, :mpw2_b]
  port :ex2_div_ctr_latch_scin => [:ex2_div_ctr_latch, :scin]
  port :dec_div_ex1_div_ctr => [:ex2_div_ctr_latch, :din]
  port [:ex2_div_ctr_latch, :scout] => :ex2_div_ctr_latch_scout
  port [:ex2_div_ctr_latch, :dout] => :ex2_div_ctr_q

  instance :ex2_div_val_latch, TriRlmlatchP
  port :vdd => [:ex2_div_val_latch, :vd]
  port :gnd => [:ex2_div_val_latch, :gd]
  port :clk => [:ex2_div_val_latch, :clk]
  port :rst => [:ex2_div_val_latch, :rst]
  port :tiup => [:ex2_div_val_latch, :act]
  port :func_sl_force => [:ex2_div_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_div_val_latch, :thold_b]
  port :d_mode_dc => [:ex2_div_val_latch, :d_mode]
  port :sg_0 => [:ex2_div_val_latch, :sg]
  port :delay_lclkr_dc => [:ex2_div_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_div_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_div_val_latch, :mpw2_b]
  port :ex2_div_val_latch_scin => [:ex2_div_val_latch, :scin]
  port :ex1_div_val => [:ex2_div_val_latch, :din]
  port [:ex2_div_val_latch, :scout] => :ex2_div_val_latch_scout
  port [:ex2_div_val_latch, :dout] => :ex2_div_val_q

  instance :ex2_div_sign_latch, TriRlmlatchP
  port :vdd => [:ex2_div_sign_latch, :vd]
  port :gnd => [:ex2_div_sign_latch, :gd]
  port :clk => [:ex2_div_sign_latch, :clk]
  port :rst => [:ex2_div_sign_latch, :rst]
  port :dec_div_ex1_div_act => [:ex2_div_sign_latch, :act]
  port :func_sl_force => [:ex2_div_sign_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_div_sign_latch, :thold_b]
  port :d_mode_dc => [:ex2_div_sign_latch, :d_mode]
  port :sg_0 => [:ex2_div_sign_latch, :sg]
  port :delay_lclkr_dc => [:ex2_div_sign_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_div_sign_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_div_sign_latch, :mpw2_b]
  port :ex2_div_sign_latch_scin => [:ex2_div_sign_latch, :scin]
  port :dec_div_ex1_div_sign => [:ex2_div_sign_latch, :din]
  port [:ex2_div_sign_latch, :scout] => :ex2_div_sign_latch_scout
  port [:ex2_div_sign_latch, :dout] => :ex2_div_sign_q

  instance :ex2_div_size_latch, TriRlmlatchP
  port :vdd => [:ex2_div_size_latch, :vd]
  port :gnd => [:ex2_div_size_latch, :gd]
  port :clk => [:ex2_div_size_latch, :clk]
  port :rst => [:ex2_div_size_latch, :rst]
  port :dec_div_ex1_div_act => [:ex2_div_size_latch, :act]
  port :func_sl_force => [:ex2_div_size_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_div_size_latch, :thold_b]
  port :d_mode_dc => [:ex2_div_size_latch, :d_mode]
  port :sg_0 => [:ex2_div_size_latch, :sg]
  port :delay_lclkr_dc => [:ex2_div_size_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_div_size_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_div_size_latch, :mpw2_b]
  port :ex2_div_size_latch_scin => [:ex2_div_size_latch, :scin]
  port :dec_div_ex1_div_size => [:ex2_div_size_latch, :din]
  port [:ex2_div_size_latch, :scout] => :ex2_div_size_latch_scout
  port [:ex2_div_size_latch, :dout] => :ex2_div_size_q

  instance :ex2_div_extd_latch, TriRlmlatchP
  port :vdd => [:ex2_div_extd_latch, :vd]
  port :gnd => [:ex2_div_extd_latch, :gd]
  port :clk => [:ex2_div_extd_latch, :clk]
  port :rst => [:ex2_div_extd_latch, :rst]
  port :dec_div_ex1_div_act => [:ex2_div_extd_latch, :act]
  port :func_sl_force => [:ex2_div_extd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_div_extd_latch, :thold_b]
  port :d_mode_dc => [:ex2_div_extd_latch, :d_mode]
  port :sg_0 => [:ex2_div_extd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_div_extd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_div_extd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_div_extd_latch, :mpw2_b]
  port :ex2_div_extd_latch_scin => [:ex2_div_extd_latch, :scin]
  port :dec_div_ex1_div_extd => [:ex2_div_extd_latch, :din]
  port [:ex2_div_extd_latch, :scout] => :ex2_div_extd_latch_scout
  port [:ex2_div_extd_latch, :dout] => :ex2_div_extd_q

  instance :ex2_div_recform_latch, TriRlmlatchP
  port :vdd => [:ex2_div_recform_latch, :vd]
  port :gnd => [:ex2_div_recform_latch, :gd]
  port :clk => [:ex2_div_recform_latch, :clk]
  port :rst => [:ex2_div_recform_latch, :rst]
  port :dec_div_ex1_div_act => [:ex2_div_recform_latch, :act]
  port :func_sl_force => [:ex2_div_recform_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_div_recform_latch, :thold_b]
  port :d_mode_dc => [:ex2_div_recform_latch, :d_mode]
  port :sg_0 => [:ex2_div_recform_latch, :sg]
  port :delay_lclkr_dc => [:ex2_div_recform_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_div_recform_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_div_recform_latch, :mpw2_b]
  port :ex2_div_recform_latch_scin => [:ex2_div_recform_latch, :scin]
  port :dec_div_ex1_div_recform => [:ex2_div_recform_latch, :din]
  port [:ex2_div_recform_latch, :scout] => :ex2_div_recform_latch_scout
  port [:ex2_div_recform_latch, :dout] => :ex2_div_recform_q

  instance :ex2_xer_ov_update_latch, TriRlmlatchP
  port :vdd => [:ex2_xer_ov_update_latch, :vd]
  port :gnd => [:ex2_xer_ov_update_latch, :gd]
  port :clk => [:ex2_xer_ov_update_latch, :clk]
  port :rst => [:ex2_xer_ov_update_latch, :rst]
  port :dec_div_ex1_div_act => [:ex2_xer_ov_update_latch, :act]
  port :func_sl_force => [:ex2_xer_ov_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_xer_ov_update_latch, :thold_b]
  port :d_mode_dc => [:ex2_xer_ov_update_latch, :d_mode]
  port :sg_0 => [:ex2_xer_ov_update_latch, :sg]
  port :delay_lclkr_dc => [:ex2_xer_ov_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_xer_ov_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_xer_ov_update_latch, :mpw2_b]
  port :ex2_xer_ov_update_latch_scin => [:ex2_xer_ov_update_latch, :scin]
  port :dec_div_ex1_xer_ov_update => [:ex2_xer_ov_update_latch, :din]
  port [:ex2_xer_ov_update_latch, :scout] => :ex2_xer_ov_update_latch_scout
  port [:ex2_xer_ov_update_latch, :dout] => :ex2_xer_ov_update_q

  instance :ex3_div_val_latch, TriRlmlatchP
  port :vdd => [:ex3_div_val_latch, :vd]
  port :gnd => [:ex3_div_val_latch, :gd]
  port :clk => [:ex3_div_val_latch, :clk]
  port :rst => [:ex3_div_val_latch, :rst]
  port :tiup => [:ex3_div_val_latch, :act]
  port :func_sl_force => [:ex3_div_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_div_val_latch, :thold_b]
  port :d_mode_dc => [:ex3_div_val_latch, :d_mode]
  port :sg_0 => [:ex3_div_val_latch, :sg]
  port :delay_lclkr_dc => [:ex3_div_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_div_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_div_val_latch, :mpw2_b]
  port :ex3_div_val_latch_scin => [:ex3_div_val_latch, :scin]
  port :ex2_div_val_q => [:ex3_div_val_latch, :din]
  port [:ex3_div_val_latch, :scout] => :ex3_div_val_latch_scout
  port [:ex3_div_val_latch, :dout] => :ex3_div_val_q

  instance :ex3_cycle_act_latch, TriRlmlatchP
  port :vdd => [:ex3_cycle_act_latch, :vd]
  port :gnd => [:ex3_cycle_act_latch, :gd]
  port :clk => [:ex3_cycle_act_latch, :clk]
  port :rst => [:ex3_cycle_act_latch, :rst]
  port :tiup => [:ex3_cycle_act_latch, :act]
  port :func_sl_force => [:ex3_cycle_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_cycle_act_latch, :thold_b]
  port :d_mode_dc => [:ex3_cycle_act_latch, :d_mode]
  port :sg_0 => [:ex3_cycle_act_latch, :sg]
  port :delay_lclkr_dc => [:ex3_cycle_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_cycle_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_cycle_act_latch, :mpw2_b]
  port :ex3_cycle_act_latch_scin => [:ex3_cycle_act_latch, :scin]
  port :ex3_cycle_act_d => [:ex3_cycle_act_latch, :din]
  port [:ex3_cycle_act_latch, :scout] => :ex3_cycle_act_latch_scout
  port [:ex3_cycle_act_latch, :dout] => :ex3_cycle_act_q

  instance :ex3_cycles_latch, TriRlmregP16
  port :vdd => [:ex3_cycles_latch, :vd]
  port :gnd => [:ex3_cycles_latch, :gd]
  port :clk => [:ex3_cycles_latch, :clk]
  port :rst => [:ex3_cycles_latch, :rst]
  port :ex3_cycle_act_d => [:ex3_cycles_latch, :act]
  port :func_sl_force => [:ex3_cycles_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_cycles_latch, :thold_b]
  port :d_mode_dc => [:ex3_cycles_latch, :d_mode]
  port :sg_0 => [:ex3_cycles_latch, :sg]
  port :delay_lclkr_dc => [:ex3_cycles_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_cycles_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_cycles_latch, :mpw2_b]
  port :ex3_cycles_latch_scin => [:ex3_cycles_latch, :scin]
  port :ex3_cycles_d => [:ex3_cycles_latch, :din]
  port [:ex3_cycles_latch, :scout] => :ex3_cycles_latch_scout
  port [:ex3_cycles_latch, :dout] => :ex3_cycles_q

  instance :ex3_denom_latch, TriRlmregP134
  port :vdd => [:ex3_denom_latch, :vd]
  port :gnd => [:ex3_denom_latch, :gd]
  port :clk => [:ex3_denom_latch, :clk]
  port :rst => [:ex3_denom_latch, :rst]
  port :divrunning_act => [:ex3_denom_latch, :act]
  port :func_sl_force => [:ex3_denom_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_denom_latch, :thold_b]
  port :d_mode_dc => [:ex3_denom_latch, :d_mode]
  port :sg_0 => [:ex3_denom_latch, :sg]
  port :delay_lclkr_dc => [:ex3_denom_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_denom_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_denom_latch, :mpw2_b]
  port :ex3_denom_latch_scin => [:ex3_denom_latch, :scin]
  port :ex3_denom_d => [:ex3_denom_latch, :din]
  port [:ex3_denom_latch, :scout] => :ex3_denom_latch_scout
  port [:ex3_denom_latch, :dout] => :ex3_denom_q

  instance :ex3_numer_latch, TriRlmregP135
  port :vdd => [:ex3_numer_latch, :vd]
  port :gnd => [:ex3_numer_latch, :gd]
  port :clk => [:ex3_numer_latch, :clk]
  port :rst => [:ex3_numer_latch, :rst]
  port :divrunning_act => [:ex3_numer_latch, :act]
  port :func_sl_force => [:ex3_numer_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_numer_latch, :thold_b]
  port :d_mode_dc => [:ex3_numer_latch, :d_mode]
  port :sg_0 => [:ex3_numer_latch, :sg]
  port :delay_lclkr_dc => [:ex3_numer_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_numer_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_numer_latch, :mpw2_b]
  port :ex3_numer_latch_scin => [:ex3_numer_latch, :scin]
  port :ex3_numer_d => [:ex3_numer_latch, :din]
  port [:ex3_numer_latch, :scout] => :ex3_numer_latch_scout
  port [:ex3_numer_latch, :dout] => :ex3_numer_q

  instance :ex3_PR_sum_latch, TriRlmregP135
  port :vdd => [:ex3_PR_sum_latch, :vd]
  port :gnd => [:ex3_PR_sum_latch, :gd]
  port :clk => [:ex3_PR_sum_latch, :clk]
  port :rst => [:ex3_PR_sum_latch, :rst]
  port :divrunning_act => [:ex3_PR_sum_latch, :act]
  port :func_sl_force => [:ex3_PR_sum_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_PR_sum_latch, :thold_b]
  port :d_mode_dc => [:ex3_PR_sum_latch, :d_mode]
  port :sg_0 => [:ex3_PR_sum_latch, :sg]
  port :delay_lclkr_dc => [:ex3_PR_sum_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_PR_sum_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_PR_sum_latch, :mpw2_b]
  port :ex3_PR_sum_latch_scin => [:ex3_PR_sum_latch, :scin]
  port :ex3_PR_sum_d => [:ex3_PR_sum_latch, :din]
  port [:ex3_PR_sum_latch, :scout] => :ex3_PR_sum_latch_scout
  port [:ex3_PR_sum_latch, :dout] => :ex3_PR_sum_q

  instance :ex3_PR_carry_latch, TriRlmregP135
  port :vdd => [:ex3_PR_carry_latch, :vd]
  port :gnd => [:ex3_PR_carry_latch, :gd]
  port :clk => [:ex3_PR_carry_latch, :clk]
  port :rst => [:ex3_PR_carry_latch, :rst]
  port :divrunning_act => [:ex3_PR_carry_latch, :act]
  port :func_sl_force => [:ex3_PR_carry_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_PR_carry_latch, :thold_b]
  port :d_mode_dc => [:ex3_PR_carry_latch, :d_mode]
  port :sg_0 => [:ex3_PR_carry_latch, :sg]
  port :delay_lclkr_dc => [:ex3_PR_carry_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_PR_carry_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_PR_carry_latch, :mpw2_b]
  port :ex3_PR_carry_latch_scin => [:ex3_PR_carry_latch, :scin]
  port :ex3_PR_carry_d => [:ex3_PR_carry_latch, :din]
  port [:ex3_PR_carry_latch, :scout] => :ex3_PR_carry_latch_scout
  port [:ex3_PR_carry_latch, :dout] => :ex3_PR_carry_q

  instance :ex3_Q_latch, TriRlmregP
  port :vdd => [:ex3_Q_latch, :vd]
  port :gnd => [:ex3_Q_latch, :gd]
  port :clk => [:ex3_Q_latch, :clk]
  port :rst => [:ex3_Q_latch, :rst]
  port :divrunning_act => [:ex3_Q_latch, :act]
  port :func_sl_force => [:ex3_Q_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_Q_latch, :thold_b]
  port :d_mode_dc => [:ex3_Q_latch, :d_mode]
  port :sg_0 => [:ex3_Q_latch, :sg]
  port :delay_lclkr_dc => [:ex3_Q_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_Q_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_Q_latch, :mpw2_b]
  port :ex3_Q_latch_scin => [:ex3_Q_latch, :scin]
  port :ex3_Q_d => [:ex3_Q_latch, :din]
  port [:ex3_Q_latch, :scout] => :ex3_Q_latch_scout
  port [:ex3_Q_latch, :dout] => :ex3_Q_q

  instance :ex3_QM_latch, TriRlmregP
  port :vdd => [:ex3_QM_latch, :vd]
  port :gnd => [:ex3_QM_latch, :gd]
  port :clk => [:ex3_QM_latch, :clk]
  port :rst => [:ex3_QM_latch, :rst]
  port :divrunning_act => [:ex3_QM_latch, :act]
  port :func_sl_force => [:ex3_QM_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_QM_latch, :thold_b]
  port :d_mode_dc => [:ex3_QM_latch, :d_mode]
  port :sg_0 => [:ex3_QM_latch, :sg]
  port :delay_lclkr_dc => [:ex3_QM_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_QM_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_QM_latch, :mpw2_b]
  port :ex3_QM_latch_scin => [:ex3_QM_latch, :scin]
  port :ex3_QM_d => [:ex3_QM_latch, :din]
  port [:ex3_QM_latch, :scout] => :ex3_QM_latch_scout
  port [:ex3_QM_latch, :dout] => :ex3_QM_q

  instance :ex3_oddshift_latch, TriRlmlatchP
  port :vdd => [:ex3_oddshift_latch, :vd]
  port :gnd => [:ex3_oddshift_latch, :gd]
  port :clk => [:ex3_oddshift_latch, :clk]
  port :rst => [:ex3_oddshift_latch, :rst]
  port :divrunning_act => [:ex3_oddshift_latch, :act]
  port :func_sl_force => [:ex3_oddshift_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_oddshift_latch, :thold_b]
  port :d_mode_dc => [:ex3_oddshift_latch, :d_mode]
  port :sg_0 => [:ex3_oddshift_latch, :sg]
  port :delay_lclkr_dc => [:ex3_oddshift_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_oddshift_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_oddshift_latch, :mpw2_b]
  port :ex3_oddshift_latch_scin => [:ex3_oddshift_latch, :scin]
  port :ex3_oddshift_d => [:ex3_oddshift_latch, :din]
  port [:ex3_oddshift_latch, :scout] => :ex3_oddshift_latch_scout
  port [:ex3_oddshift_latch, :dout] => :ex3_oddshift_q

  instance :ex3_divrunning_latch, TriRlmlatchP
  port :vdd => [:ex3_divrunning_latch, :vd]
  port :gnd => [:ex3_divrunning_latch, :gd]
  port :clk => [:ex3_divrunning_latch, :clk]
  port :rst => [:ex3_divrunning_latch, :rst]
  port :tiup => [:ex3_divrunning_latch, :act]
  port :func_sl_force => [:ex3_divrunning_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_divrunning_latch, :thold_b]
  port :d_mode_dc => [:ex3_divrunning_latch, :d_mode]
  port :sg_0 => [:ex3_divrunning_latch, :sg]
  port :delay_lclkr_dc => [:ex3_divrunning_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_divrunning_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_divrunning_latch, :mpw2_b]
  port :ex3_divrunning_latch_scin => [:ex3_divrunning_latch, :scin]
  port :ex3_divrunning_d => [:ex3_divrunning_latch, :din]
  port [:ex3_divrunning_latch, :scout] => :ex3_divrunning_latch_scout
  port [:ex3_divrunning_latch, :dout] => :ex3_divrunning_q

  instance :ex4_divrunning_act_latch, TriRlmlatchP
  port :vdd => [:ex4_divrunning_act_latch, :vd]
  port :gnd => [:ex4_divrunning_act_latch, :gd]
  port :clk => [:ex4_divrunning_act_latch, :clk]
  port :rst => [:ex4_divrunning_act_latch, :rst]
  port :tiup => [:ex4_divrunning_act_latch, :act]
  port :func_sl_force => [:ex4_divrunning_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_divrunning_act_latch, :thold_b]
  port :d_mode_dc => [:ex4_divrunning_act_latch, :d_mode]
  port :sg_0 => [:ex4_divrunning_act_latch, :sg]
  port :delay_lclkr_dc => [:ex4_divrunning_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_divrunning_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_divrunning_act_latch, :mpw2_b]
  port :ex4_divrunning_act_latch_scin => [:ex4_divrunning_act_latch, :scin]
  port :ex4_divrunning_act_d => [:ex4_divrunning_act_latch, :din]
  port [:ex4_divrunning_act_latch, :scout] => :ex4_divrunning_act_latch_scout
  port [:ex4_divrunning_act_latch, :dout] => :ex4_divrunning_act_q

  instance :ex3_divflush_1d_latch, TriRlmlatchP
  port :vdd => [:ex3_divflush_1d_latch, :vd]
  port :gnd => [:ex3_divflush_1d_latch, :gd]
  port :clk => [:ex3_divflush_1d_latch, :clk]
  port :rst => [:ex3_divflush_1d_latch, :rst]
  port :tiup => [:ex3_divflush_1d_latch, :act]
  port :func_sl_force => [:ex3_divflush_1d_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_divflush_1d_latch, :thold_b]
  port :d_mode_dc => [:ex3_divflush_1d_latch, :d_mode]
  port :sg_0 => [:ex3_divflush_1d_latch, :sg]
  port :delay_lclkr_dc => [:ex3_divflush_1d_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_divflush_1d_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_divflush_1d_latch, :mpw2_b]
  port :ex3_divflush_1d_latch_scin => [:ex3_divflush_1d_latch, :scin]
  port :div_flush => [:ex3_divflush_1d_latch, :din]
  port [:ex3_divflush_1d_latch, :scout] => :ex3_divflush_1d_latch_scout
  port [:ex3_divflush_1d_latch, :dout] => :div_flush_1d

  instance :ex4_divflush_2d_latch, TriRlmlatchP
  port :vdd => [:ex4_divflush_2d_latch, :vd]
  port :gnd => [:ex4_divflush_2d_latch, :gd]
  port :clk => [:ex4_divflush_2d_latch, :clk]
  port :rst => [:ex4_divflush_2d_latch, :rst]
  port :tiup => [:ex4_divflush_2d_latch, :act]
  port :func_sl_force => [:ex4_divflush_2d_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_divflush_2d_latch, :thold_b]
  port :d_mode_dc => [:ex4_divflush_2d_latch, :d_mode]
  port :sg_0 => [:ex4_divflush_2d_latch, :sg]
  port :delay_lclkr_dc => [:ex4_divflush_2d_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_divflush_2d_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_divflush_2d_latch, :mpw2_b]
  port :ex4_divflush_2d_latch_scin => [:ex4_divflush_2d_latch, :scin]
  port :div_flush_1d => [:ex4_divflush_2d_latch, :din]
  port [:ex4_divflush_2d_latch, :scout] => :ex4_divflush_2d_latch_scout
  port [:ex4_divflush_2d_latch, :dout] => :div_flush_2d

  instance :ex3_add_rslt_sign_latch, TriRlmlatchP
  port :vdd => [:ex3_add_rslt_sign_latch, :vd]
  port :gnd => [:ex3_add_rslt_sign_latch, :gd]
  port :clk => [:ex3_add_rslt_sign_latch, :clk]
  port :rst => [:ex3_add_rslt_sign_latch, :rst]
  port :tiup => [:ex3_add_rslt_sign_latch, :act]
  port :func_sl_force => [:ex3_add_rslt_sign_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_add_rslt_sign_latch, :thold_b]
  port :d_mode_dc => [:ex3_add_rslt_sign_latch, :d_mode]
  port :sg_0 => [:ex3_add_rslt_sign_latch, :sg]
  port :delay_lclkr_dc => [:ex3_add_rslt_sign_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_add_rslt_sign_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_add_rslt_sign_latch, :mpw2_b]
  port :ex3_add_rslt_sign_latch_scin => [:ex3_add_rslt_sign_latch, :scin]
  port :ex3_add_rslt_sign_d => [:ex3_add_rslt_sign_latch, :din]
  port [:ex3_add_rslt_sign_latch, :scout] => :ex3_add_rslt_sign_latch_scout
  port [:ex3_add_rslt_sign_latch, :dout] => :ex3_add_rslt_sign_q

  instance :ex3_quotient_correction_latch, TriRlmlatchP
  port :vdd => [:ex3_quotient_correction_latch, :vd]
  port :gnd => [:ex3_quotient_correction_latch, :gd]
  port :clk => [:ex3_quotient_correction_latch, :clk]
  port :rst => [:ex3_quotient_correction_latch, :rst]
  port :tiup => [:ex3_quotient_correction_latch, :act]
  port :func_sl_force => [:ex3_quotient_correction_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_quotient_correction_latch, :thold_b]
  port :d_mode_dc => [:ex3_quotient_correction_latch, :d_mode]
  port :sg_0 => [:ex3_quotient_correction_latch, :sg]
  port :delay_lclkr_dc => [:ex3_quotient_correction_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_quotient_correction_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_quotient_correction_latch, :mpw2_b]
  port :ex3_quotient_correction_latch_scin => [:ex3_quotient_correction_latch, :scin]
  port :ex3_quotient_correction => [:ex3_quotient_correction_latch, :din]
  port [:ex3_quotient_correction_latch, :scout] => :ex3_quotient_correction_latch_scout
  port [:ex3_quotient_correction_latch, :dout] => :ex4_quotient_correction

  instance :ex3_dmask_latch, TriRlmregP134
  port :vdd => [:ex3_dmask_latch, :vd]
  port :gnd => [:ex3_dmask_latch, :gd]
  port :clk => [:ex3_dmask_latch, :clk]
  port :rst => [:ex3_dmask_latch, :rst]
  port :divrunning_act => [:ex3_dmask_latch, :act]
  port :func_sl_force => [:ex3_dmask_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_dmask_latch, :thold_b]
  port :d_mode_dc => [:ex3_dmask_latch, :d_mode]
  port :sg_0 => [:ex3_dmask_latch, :sg]
  port :delay_lclkr_dc => [:ex3_dmask_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dmask_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dmask_latch, :mpw2_b]
  port :ex3_dmask_latch_scin => [:ex3_dmask_latch, :scin]
  port :ex3_dmask_d => [:ex3_dmask_latch, :din]
  port [:ex3_dmask_latch, :scout] => :ex3_dmask_latch_scout
  port [:ex3_dmask_latch, :dout] => :ex3_dmask_q

  instance :ex3_div_ovf_latch, TriRlmlatchP
  port :vdd => [:ex3_div_ovf_latch, :vd]
  port :gnd => [:ex3_div_ovf_latch, :gd]
  port :clk => [:ex3_div_ovf_latch, :clk]
  port :rst => [:ex3_div_ovf_latch, :rst]
  port :ex2_div_val_q => [:ex3_div_ovf_latch, :act]
  port :func_sl_force => [:ex3_div_ovf_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_div_ovf_latch, :thold_b]
  port :d_mode_dc => [:ex3_div_ovf_latch, :d_mode]
  port :sg_0 => [:ex3_div_ovf_latch, :sg]
  port :delay_lclkr_dc => [:ex3_div_ovf_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_div_ovf_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_div_ovf_latch, :mpw2_b]
  port :ex3_div_ovf_latch_scin => [:ex3_div_ovf_latch, :scin]
  port :ex2_div_ovf => [:ex3_div_ovf_latch, :din]
  port [:ex3_div_ovf_latch, :scout] => :ex3_div_ovf_latch_scout
  port [:ex3_div_ovf_latch, :dout] => :ex3_div_ovf_q

  instance :ex3_xer_ov_update_latch, TriRlmlatchP
  port :vdd => [:ex3_xer_ov_update_latch, :vd]
  port :gnd => [:ex3_xer_ov_update_latch, :gd]
  port :clk => [:ex3_xer_ov_update_latch, :clk]
  port :rst => [:ex3_xer_ov_update_latch, :rst]
  port :tiup => [:ex3_xer_ov_update_latch, :act]
  port :func_sl_force => [:ex3_xer_ov_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_xer_ov_update_latch, :thold_b]
  port :d_mode_dc => [:ex3_xer_ov_update_latch, :d_mode]
  port :sg_0 => [:ex3_xer_ov_update_latch, :sg]
  port :delay_lclkr_dc => [:ex3_xer_ov_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_xer_ov_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_xer_ov_update_latch, :mpw2_b]
  port :ex3_xer_ov_update_latch_scin => [:ex3_xer_ov_update_latch, :scin]
  port :ex2_xer_ov_update_q => [:ex3_xer_ov_update_latch, :din]
  port [:ex3_xer_ov_update_latch, :scout] => :ex3_xer_ov_update_latch_scout
  port [:ex3_xer_ov_update_latch, :dout] => :ex3_xer_ov_update_q

  instance :ex3_div_recform_latch, TriRlmlatchP
  port :vdd => [:ex3_div_recform_latch, :vd]
  port :gnd => [:ex3_div_recform_latch, :gd]
  port :clk => [:ex3_div_recform_latch, :clk]
  port :rst => [:ex3_div_recform_latch, :rst]
  port :tiup => [:ex3_div_recform_latch, :act]
  port :func_sl_force => [:ex3_div_recform_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_div_recform_latch, :thold_b]
  port :d_mode_dc => [:ex3_div_recform_latch, :d_mode]
  port :sg_0 => [:ex3_div_recform_latch, :sg]
  port :delay_lclkr_dc => [:ex3_div_recform_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_div_recform_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_div_recform_latch, :mpw2_b]
  port :ex3_div_recform_latch_scin => [:ex3_div_recform_latch, :scin]
  port :ex2_div_recform_q => [:ex3_div_recform_latch, :din]
  port [:ex3_div_recform_latch, :scout] => :ex3_div_recform_latch_scout
  port [:ex3_div_recform_latch, :dout] => :ex3_div_recform_q

  instance :ex3_div_size_latch, TriRlmlatchP
  port :vdd => [:ex3_div_size_latch, :vd]
  port :gnd => [:ex3_div_size_latch, :gd]
  port :clk => [:ex3_div_size_latch, :clk]
  port :rst => [:ex3_div_size_latch, :rst]
  port :ex2_div_val_q => [:ex3_div_size_latch, :act]
  port :func_sl_force => [:ex3_div_size_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_div_size_latch, :thold_b]
  port :d_mode_dc => [:ex3_div_size_latch, :d_mode]
  port :sg_0 => [:ex3_div_size_latch, :sg]
  port :delay_lclkr_dc => [:ex3_div_size_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_div_size_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_div_size_latch, :mpw2_b]
  port :ex3_div_size_latch_scin => [:ex3_div_size_latch, :scin]
  port :ex2_div_size_q => [:ex3_div_size_latch, :din]
  port [:ex3_div_size_latch, :scout] => :ex3_div_size_latch_scout
  port [:ex3_div_size_latch, :dout] => :ex3_div_size_q

  instance :ex3_div_sign_latch, TriRlmlatchP
  port :vdd => [:ex3_div_sign_latch, :vd]
  port :gnd => [:ex3_div_sign_latch, :gd]
  port :clk => [:ex3_div_sign_latch, :clk]
  port :rst => [:ex3_div_sign_latch, :rst]
  port :ex2_div_val_q => [:ex3_div_sign_latch, :act]
  port :func_sl_force => [:ex3_div_sign_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_div_sign_latch, :thold_b]
  port :d_mode_dc => [:ex3_div_sign_latch, :d_mode]
  port :sg_0 => [:ex3_div_sign_latch, :sg]
  port :delay_lclkr_dc => [:ex3_div_sign_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_div_sign_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_div_sign_latch, :mpw2_b]
  port :ex3_div_sign_latch_scin => [:ex3_div_sign_latch, :scin]
  port :ex2_div_sign_q => [:ex3_div_sign_latch, :din]
  port [:ex3_div_sign_latch, :scout] => :ex3_div_sign_latch_scout
  port [:ex3_div_sign_latch, :dout] => :ex3_div_sign_q

  instance :ex3_div_extd_latch, TriRlmlatchP
  port :vdd => [:ex3_div_extd_latch, :vd]
  port :gnd => [:ex3_div_extd_latch, :gd]
  port :clk => [:ex3_div_extd_latch, :clk]
  port :rst => [:ex3_div_extd_latch, :rst]
  port :ex2_div_val_q => [:ex3_div_extd_latch, :act]
  port :func_sl_force => [:ex3_div_extd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_div_extd_latch, :thold_b]
  port :d_mode_dc => [:ex3_div_extd_latch, :d_mode]
  port :sg_0 => [:ex3_div_extd_latch, :sg]
  port :delay_lclkr_dc => [:ex3_div_extd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_div_extd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_div_extd_latch, :mpw2_b]
  port :ex3_div_extd_latch_scin => [:ex3_div_extd_latch, :scin]
  port :ex2_div_extd_q => [:ex3_div_extd_latch, :din]
  port [:ex3_div_extd_latch, :scout] => :ex3_div_extd_latch_scout
  port [:ex3_div_extd_latch, :dout] => :ex3_div_extd_q

  instance :ex3_2s_rslt_latch, TriRlmlatchP
  port :vdd => [:ex3_2s_rslt_latch, :vd]
  port :gnd => [:ex3_2s_rslt_latch, :gd]
  port :clk => [:ex3_2s_rslt_latch, :clk]
  port :rst => [:ex3_2s_rslt_latch, :rst]
  port :ex2_div_val_q => [:ex3_2s_rslt_latch, :act]
  port :func_sl_force => [:ex3_2s_rslt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_2s_rslt_latch, :thold_b]
  port :d_mode_dc => [:ex3_2s_rslt_latch, :d_mode]
  port :sg_0 => [:ex3_2s_rslt_latch, :sg]
  port :delay_lclkr_dc => [:ex3_2s_rslt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_2s_rslt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_2s_rslt_latch, :mpw2_b]
  port :ex3_2s_rslt_latch_scin => [:ex3_2s_rslt_latch, :scin]
  port :ex2_2s_rslt => [:ex3_2s_rslt_latch, :din]
  port [:ex3_2s_rslt_latch, :scout] => :ex3_2s_rslt_latch_scout
  port [:ex3_2s_rslt_latch, :dout] => :ex3_2s_rslt_q

  instance :ex3_div_done_latch, TriRlmlatchP
  port :vdd => [:ex3_div_done_latch, :vd]
  port :gnd => [:ex3_div_done_latch, :gd]
  port :clk => [:ex3_div_done_latch, :clk]
  port :rst => [:ex3_div_done_latch, :rst]
  port :tiup => [:ex3_div_done_latch, :act]
  port :func_sl_force => [:ex3_div_done_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_div_done_latch, :thold_b]
  port :d_mode_dc => [:ex3_div_done_latch, :d_mode]
  port :sg_0 => [:ex3_div_done_latch, :sg]
  port :delay_lclkr_dc => [:ex3_div_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_div_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_div_done_latch, :mpw2_b]
  port :ex3_div_done_latch_scin => [:ex3_div_done_latch, :scin]
  port :ex2_div_done => [:ex3_div_done_latch, :din]
  port [:ex3_div_done_latch, :scout] => :ex3_div_done_latch_scout
  port [:ex3_div_done_latch, :dout] => :ex3_div_done_q

  instance :ex4_div_val_latch, TriRlmlatchP
  port :vdd => [:ex4_div_val_latch, :vd]
  port :gnd => [:ex4_div_val_latch, :gd]
  port :clk => [:ex4_div_val_latch, :clk]
  port :rst => [:ex4_div_val_latch, :rst]
  port :tiup => [:ex4_div_val_latch, :act]
  port :func_sl_force => [:ex4_div_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_div_val_latch, :thold_b]
  port :d_mode_dc => [:ex4_div_val_latch, :d_mode]
  port :sg_0 => [:ex4_div_val_latch, :sg]
  port :delay_lclkr_dc => [:ex4_div_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_div_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_div_val_latch, :mpw2_b]
  port :ex4_div_val_latch_scin => [:ex4_div_val_latch, :scin]
  port :ex3_div_val_q => [:ex4_div_val_latch, :din]
  port [:ex4_div_val_latch, :scout] => :ex4_div_val_latch_scout
  port [:ex4_div_val_latch, :dout] => :ex4_div_val_q

  instance :ex4_cycle_watch_latch, TriRlmlatchP
  port :vdd => [:ex4_cycle_watch_latch, :vd]
  port :gnd => [:ex4_cycle_watch_latch, :gd]
  port :clk => [:ex4_cycle_watch_latch, :clk]
  port :rst => [:ex4_cycle_watch_latch, :rst]
  port :tiup => [:ex4_cycle_watch_latch, :act]
  port :func_sl_force => [:ex4_cycle_watch_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_cycle_watch_latch, :thold_b]
  port :d_mode_dc => [:ex4_cycle_watch_latch, :d_mode]
  port :sg_0 => [:ex4_cycle_watch_latch, :sg]
  port :delay_lclkr_dc => [:ex4_cycle_watch_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_cycle_watch_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_cycle_watch_latch, :mpw2_b]
  port :ex4_cycle_watch_latch_scin => [:ex4_cycle_watch_latch, :scin]
  port :ex4_cycle_watch_d => [:ex4_cycle_watch_latch, :din]
  port [:ex4_cycle_watch_latch, :scout] => :ex4_cycle_watch_latch_scout
  port [:ex4_cycle_watch_latch, :dout] => :ex4_cycle_watch_q

  instance :ex4_quot_watch_latch, TriRlmlatchP
  port :vdd => [:ex4_quot_watch_latch, :vd]
  port :gnd => [:ex4_quot_watch_latch, :gd]
  port :clk => [:ex4_quot_watch_latch, :clk]
  port :rst => [:ex4_quot_watch_latch, :rst]
  port :tiup => [:ex4_quot_watch_latch, :act]
  port :func_sl_force => [:ex4_quot_watch_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_quot_watch_latch, :thold_b]
  port :d_mode_dc => [:ex4_quot_watch_latch, :d_mode]
  port :sg_0 => [:ex4_quot_watch_latch, :sg]
  port :delay_lclkr_dc => [:ex4_quot_watch_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_quot_watch_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_quot_watch_latch, :mpw2_b]
  port :ex4_quot_watch_latch_scin => [:ex4_quot_watch_latch, :scin]
  port :ex4_quot_watch_d => [:ex4_quot_watch_latch, :din]
  port [:ex4_quot_watch_latch, :scout] => :ex4_quot_watch_latch_scout
  port [:ex4_quot_watch_latch, :dout] => :ex4_quot_watch_q

  instance :ex4_div_ovf_latch, TriRlmlatchP
  port :vdd => [:ex4_div_ovf_latch, :vd]
  port :gnd => [:ex4_div_ovf_latch, :gd]
  port :clk => [:ex4_div_ovf_latch, :clk]
  port :rst => [:ex4_div_ovf_latch, :rst]
  port :tiup => [:ex4_div_ovf_latch, :act]
  port :func_sl_force => [:ex4_div_ovf_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_div_ovf_latch, :thold_b]
  port :d_mode_dc => [:ex4_div_ovf_latch, :d_mode]
  port :sg_0 => [:ex4_div_ovf_latch, :sg]
  port :delay_lclkr_dc => [:ex4_div_ovf_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_div_ovf_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_div_ovf_latch, :mpw2_b]
  port :ex4_div_ovf_latch_scin => [:ex4_div_ovf_latch, :scin]
  port :ex4_div_ovf_d => [:ex4_div_ovf_latch, :din]
  port [:ex4_div_ovf_latch, :scout] => :ex4_div_ovf_latch_scout
  port [:ex4_div_ovf_latch, :dout] => :ex4_div_ovf_q

  instance :ex4_xer_ov_update_latch, TriRlmlatchP
  port :vdd => [:ex4_xer_ov_update_latch, :vd]
  port :gnd => [:ex4_xer_ov_update_latch, :gd]
  port :clk => [:ex4_xer_ov_update_latch, :clk]
  port :rst => [:ex4_xer_ov_update_latch, :rst]
  port :tiup => [:ex4_xer_ov_update_latch, :act]
  port :func_sl_force => [:ex4_xer_ov_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_xer_ov_update_latch, :thold_b]
  port :d_mode_dc => [:ex4_xer_ov_update_latch, :d_mode]
  port :sg_0 => [:ex4_xer_ov_update_latch, :sg]
  port :delay_lclkr_dc => [:ex4_xer_ov_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_xer_ov_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_xer_ov_update_latch, :mpw2_b]
  port :ex4_xer_ov_update_latch_scin => [:ex4_xer_ov_update_latch, :scin]
  port :ex3_xer_ov_update_q => [:ex4_xer_ov_update_latch, :din]
  port [:ex4_xer_ov_update_latch, :scout] => :ex4_xer_ov_update_latch_scout
  port [:ex4_xer_ov_update_latch, :dout] => :ex4_xer_ov_update_q

  instance :ex4_div_done_latch, TriRlmlatchP
  port :vdd => [:ex4_div_done_latch, :vd]
  port :gnd => [:ex4_div_done_latch, :gd]
  port :clk => [:ex4_div_done_latch, :clk]
  port :rst => [:ex4_div_done_latch, :rst]
  port :tiup => [:ex4_div_done_latch, :act]
  port :func_sl_force => [:ex4_div_done_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_div_done_latch, :thold_b]
  port :d_mode_dc => [:ex4_div_done_latch, :d_mode]
  port :sg_0 => [:ex4_div_done_latch, :sg]
  port :delay_lclkr_dc => [:ex4_div_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_div_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_div_done_latch, :mpw2_b]
  port :ex4_div_done_latch_scin => [:ex4_div_done_latch, :scin]
  port :ex4_div_done_d => [:ex4_div_done_latch, :din]
  port [:ex4_div_done_latch, :scout] => :ex4_div_done_latch_scout
  port [:ex4_div_done_latch, :dout] => :ex4_div_done_q

  instance :ex5_div_done_latch, TriRlmlatchP
  port :vdd => [:ex5_div_done_latch, :vd]
  port :gnd => [:ex5_div_done_latch, :gd]
  port :clk => [:ex5_div_done_latch, :clk]
  port :rst => [:ex5_div_done_latch, :rst]
  port :tiup => [:ex5_div_done_latch, :act]
  port :func_sl_force => [:ex5_div_done_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_div_done_latch, :thold_b]
  port :d_mode_dc => [:ex5_div_done_latch, :d_mode]
  port :sg_0 => [:ex5_div_done_latch, :sg]
  port :delay_lclkr_dc => [:ex5_div_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_div_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_div_done_latch, :mpw2_b]
  port :ex5_div_done_latch_scin => [:ex5_div_done_latch, :scin]
  port :ex5_div_done_d => [:ex5_div_done_latch, :din]
  port [:ex5_div_done_latch, :scout] => :ex5_div_done_latch_scout
  port [:ex5_div_done_latch, :dout] => :ex5_div_done_q

  instance :ex4_quotient_latch, TriRlmregP
  port :vdd => [:ex4_quotient_latch, :vd]
  port :gnd => [:ex4_quotient_latch, :gd]
  port :clk => [:ex4_quotient_latch, :clk]
  port :rst => [:ex4_quotient_latch, :rst]
  port :divrunning_act => [:ex4_quotient_latch, :act]
  port :func_sl_force => [:ex4_quotient_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_quotient_latch, :thold_b]
  port :d_mode_dc => [:ex4_quotient_latch, :d_mode]
  port :sg_0 => [:ex4_quotient_latch, :sg]
  port :delay_lclkr_dc => [:ex4_quotient_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_quotient_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_quotient_latch, :mpw2_b]
  port :ex4_quotient_latch_scin => [:ex4_quotient_latch, :scin]
  port :ex4_quotient_d => [:ex4_quotient_latch, :din]
  port [:ex4_quotient_latch, :scout] => :ex4_quotient_latch_scout
  port [:ex4_quotient_latch, :dout] => :ex4_quotient_q

  instance :ex4_div_recform_latch, TriRlmlatchP
  port :vdd => [:ex4_div_recform_latch, :vd]
  port :gnd => [:ex4_div_recform_latch, :gd]
  port :clk => [:ex4_div_recform_latch, :clk]
  port :rst => [:ex4_div_recform_latch, :rst]
  port :tiup => [:ex4_div_recform_latch, :act]
  port :func_sl_force => [:ex4_div_recform_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_div_recform_latch, :thold_b]
  port :d_mode_dc => [:ex4_div_recform_latch, :d_mode]
  port :sg_0 => [:ex4_div_recform_latch, :sg]
  port :delay_lclkr_dc => [:ex4_div_recform_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_div_recform_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_div_recform_latch, :mpw2_b]
  port :ex4_div_recform_latch_scin => [:ex4_div_recform_latch, :scin]
  port :ex3_div_recform_q => [:ex4_div_recform_latch, :din]
  port [:ex4_div_recform_latch, :scout] => :ex4_div_recform_latch_scout
  port [:ex4_div_recform_latch, :dout] => :ex4_div_recform_q

  instance :ex4_div_size_latch, TriRlmlatchP
  port :vdd => [:ex4_div_size_latch, :vd]
  port :gnd => [:ex4_div_size_latch, :gd]
  port :clk => [:ex4_div_size_latch, :clk]
  port :rst => [:ex4_div_size_latch, :rst]
  port :tiup => [:ex4_div_size_latch, :act]
  port :func_sl_force => [:ex4_div_size_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_div_size_latch, :thold_b]
  port :d_mode_dc => [:ex4_div_size_latch, :d_mode]
  port :sg_0 => [:ex4_div_size_latch, :sg]
  port :delay_lclkr_dc => [:ex4_div_size_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_div_size_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_div_size_latch, :mpw2_b]
  port :ex4_div_size_latch_scin => [:ex4_div_size_latch, :scin]
  port :ex3_div_size_q => [:ex4_div_size_latch, :din]
  port [:ex4_div_size_latch, :scout] => :ex4_div_size_latch_scout
  port [:ex4_div_size_latch, :dout] => :ex4_div_size_q

  instance :ex4_2s_rslt_latch, TriRlmlatchP
  port :vdd => [:ex4_2s_rslt_latch, :vd]
  port :gnd => [:ex4_2s_rslt_latch, :gd]
  port :clk => [:ex4_2s_rslt_latch, :clk]
  port :rst => [:ex4_2s_rslt_latch, :rst]
  port :tiup => [:ex4_2s_rslt_latch, :act]
  port :func_sl_force => [:ex4_2s_rslt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_2s_rslt_latch, :thold_b]
  port :d_mode_dc => [:ex4_2s_rslt_latch, :d_mode]
  port :sg_0 => [:ex4_2s_rslt_latch, :sg]
  port :delay_lclkr_dc => [:ex4_2s_rslt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_2s_rslt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_2s_rslt_latch, :mpw2_b]
  port :ex4_2s_rslt_latch_scin => [:ex4_2s_rslt_latch, :scin]
  port :ex3_2s_rslt_q => [:ex4_2s_rslt_latch, :din]
  port [:ex4_2s_rslt_latch, :scout] => :ex4_2s_rslt_latch_scout
  port [:ex4_2s_rslt_latch, :dout] => :ex4_2s_rslt_q

  instance :ex4_div_rt_latch, TriRlmregP
  port :vdd => [:ex4_div_rt_latch, :vd]
  port :gnd => [:ex4_div_rt_latch, :gd]
  port :clk => [:ex4_div_rt_latch, :clk]
  port :rst => [:ex4_div_rt_latch, :rst]
  port :divrunning_act => [:ex4_div_rt_latch, :act]
  port :func_sl_force => [:ex4_div_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_div_rt_latch, :thold_b]
  port :d_mode_dc => [:ex4_div_rt_latch, :d_mode]
  port :sg_0 => [:ex4_div_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex4_div_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_div_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_div_rt_latch, :mpw2_b]
  port :ex4_div_rt_latch_scin => [:ex4_div_rt_latch, :scin]
  port :ex4_div_rt_d => [:ex4_div_rt_latch, :din]
  port [:ex4_div_rt_latch, :scout] => :ex4_div_rt_latch_scout
  port [:ex4_div_rt_latch, :dout] => :ex4_div_rt_q

  instance :ex4_div_ovf_cond3_latch, TriRlmlatchP
  port :vdd => [:ex4_div_ovf_cond3_latch, :vd]
  port :gnd => [:ex4_div_ovf_cond3_latch, :gd]
  port :clk => [:ex4_div_ovf_cond3_latch, :clk]
  port :rst => [:ex4_div_ovf_cond3_latch, :rst]
  port :ex3_div_val_q => [:ex4_div_ovf_cond3_latch, :act]
  port :func_sl_force => [:ex4_div_ovf_cond3_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_div_ovf_cond3_latch, :thold_b]
  port :d_mode_dc => [:ex4_div_ovf_cond3_latch, :d_mode]
  port :sg_0 => [:ex4_div_ovf_cond3_latch, :sg]
  port :delay_lclkr_dc => [:ex4_div_ovf_cond3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_div_ovf_cond3_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_div_ovf_cond3_latch, :mpw2_b]
  port :ex4_div_ovf_cond3_latch_scin => [:ex4_div_ovf_cond3_latch, :scin]
  port :ex3_div_ovf_cond3 => [:ex4_div_ovf_cond3_latch, :din]
  port [:ex4_div_ovf_cond3_latch, :scout] => :ex4_div_ovf_cond3_latch_scout
  port [:ex4_div_ovf_cond3_latch, :dout] => :ex4_div_ovf_cond3_q

  instance :ex2_spr_msr_cm_latch, TriRlmlatchP
  port :vdd => [:ex2_spr_msr_cm_latch, :vd]
  port :gnd => [:ex2_spr_msr_cm_latch, :gd]
  port :clk => [:ex2_spr_msr_cm_latch, :clk]
  port :rst => [:ex2_spr_msr_cm_latch, :rst]
  port :dec_div_ex1_div_act => [:ex2_spr_msr_cm_latch, :act]
  port :func_sl_force => [:ex2_spr_msr_cm_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_spr_msr_cm_latch, :thold_b]
  port :d_mode_dc => [:ex2_spr_msr_cm_latch, :d_mode]
  port :sg_0 => [:ex2_spr_msr_cm_latch, :sg]
  port :delay_lclkr_dc => [:ex2_spr_msr_cm_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_spr_msr_cm_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_spr_msr_cm_latch, :mpw2_b]
  port :ex2_spr_msr_cm_latch_scin => [:ex2_spr_msr_cm_latch, :scin]
  port :ex1_spr_msr_cm => [:ex2_spr_msr_cm_latch, :din]
  port [:ex2_spr_msr_cm_latch, :scout] => :ex2_spr_msr_cm_latch_scout
  port [:ex2_spr_msr_cm_latch, :dout] => :ex2_spr_msr_cm_q

  instance :ex3_numer_eq_zero_latch, TriRlmlatchP
  port :vdd => [:ex3_numer_eq_zero_latch, :vd]
  port :gnd => [:ex3_numer_eq_zero_latch, :gd]
  port :clk => [:ex3_numer_eq_zero_latch, :clk]
  port :rst => [:ex3_numer_eq_zero_latch, :rst]
  port :ex2_div_val_q => [:ex3_numer_eq_zero_latch, :act]
  port :func_sl_force => [:ex3_numer_eq_zero_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_numer_eq_zero_latch, :thold_b]
  port :d_mode_dc => [:ex3_numer_eq_zero_latch, :d_mode]
  port :sg_0 => [:ex3_numer_eq_zero_latch, :sg]
  port :delay_lclkr_dc => [:ex3_numer_eq_zero_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_numer_eq_zero_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_numer_eq_zero_latch, :mpw2_b]
  port :ex3_numer_eq_zero_latch_scin => [:ex3_numer_eq_zero_latch, :scin]
  port :ex3_numer_eq_zero_d => [:ex3_numer_eq_zero_latch, :din]
  port [:ex3_numer_eq_zero_latch, :scout] => :ex3_numer_eq_zero_latch_scout
  port [:ex3_numer_eq_zero_latch, :dout] => :ex3_numer_eq_zero_q

  instance :xersrc_latch, TriRlmregP15
  port :vdd => [:xersrc_latch, :vd]
  port :gnd => [:xersrc_latch, :gd]
  port :clk => [:xersrc_latch, :clk]
  port :rst => [:xersrc_latch, :rst]
  port :ex2_div_val_q => [:xersrc_latch, :act]
  port :func_sl_force => [:xersrc_latch, :force_t]
  port :func_sl_thold_0_b => [:xersrc_latch, :thold_b]
  port :d_mode_dc => [:xersrc_latch, :d_mode]
  port :sg_0 => [:xersrc_latch, :sg]
  port :delay_lclkr_dc => [:xersrc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xersrc_latch, :mpw1_b]
  port :mpw2_dc_b => [:xersrc_latch, :mpw2_b]
  port :xersrc_latch_scin => [:xersrc_latch, :scin]
  port :byp_div_ex2_xer => [:xersrc_latch, :din]
  port [:xersrc_latch, :scout] => :xersrc_latch_scout
  port [:xersrc_latch, :dout] => :xersrc_q

  instance :cp_flush_latch, TriRlmregP29
  port :vdd => [:cp_flush_latch, :vd]
  port :gnd => [:cp_flush_latch, :gd]
  port :clk => [:cp_flush_latch, :clk]
  port :rst => [:cp_flush_latch, :rst]
  port :tiup => [:cp_flush_latch, :act]
  port :func_sl_force => [:cp_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:cp_flush_latch, :thold_b]
  port :d_mode_dc => [:cp_flush_latch, :d_mode]
  port :sg_0 => [:cp_flush_latch, :sg]
  port :delay_lclkr_dc => [:cp_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cp_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:cp_flush_latch, :mpw2_b]
  port :cp_flush_latch_scin => [:cp_flush_latch, :scin]
  port :cp_flush => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_q

  instance :ex2_div_tid_latch, TriRlmregP29
  port :vdd => [:ex2_div_tid_latch, :vd]
  port :gnd => [:ex2_div_tid_latch, :gd]
  port :clk => [:ex2_div_tid_latch, :clk]
  port :rst => [:ex2_div_tid_latch, :rst]
  port :dec_div_ex1_div_act => [:ex2_div_tid_latch, :act]
  port :func_sl_force => [:ex2_div_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_div_tid_latch, :thold_b]
  port :d_mode_dc => [:ex2_div_tid_latch, :d_mode]
  port :sg_0 => [:ex2_div_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex2_div_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_div_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_div_tid_latch, :mpw2_b]
  port :ex2_div_tid_latch_scin => [:ex2_div_tid_latch, :scin]
  port :ex1_div_tid => [:ex2_div_tid_latch, :din]
  port [:ex2_div_tid_latch, :scout] => :ex2_div_tid_latch_scout
  port [:ex2_div_tid_latch, :dout] => :ex2_div_tid_q

  instance :ex3_div_tid_latch, TriRlmregP29
  port :vdd => [:ex3_div_tid_latch, :vd]
  port :gnd => [:ex3_div_tid_latch, :gd]
  port :clk => [:ex3_div_tid_latch, :clk]
  port :rst => [:ex3_div_tid_latch, :rst]
  port :ex2_div_val_q => [:ex3_div_tid_latch, :act]
  port :func_sl_force => [:ex3_div_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_div_tid_latch, :thold_b]
  port :d_mode_dc => [:ex3_div_tid_latch, :d_mode]
  port :sg_0 => [:ex3_div_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex3_div_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_div_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_div_tid_latch, :mpw2_b]
  port :ex3_div_tid_latch_scin => [:ex3_div_tid_latch, :scin]
  port :ex2_div_tid_q => [:ex3_div_tid_latch, :din]
  port [:ex3_div_tid_latch, :scout] => :ex3_div_tid_latch_scout
  port [:ex3_div_tid_latch, :dout] => :ex3_div_tid_q

  instance :perf_divrunning_latch, TriRlmregP29
  port :vdd => [:perf_divrunning_latch, :vd]
  port :gnd => [:perf_divrunning_latch, :gd]
  port :clk => [:perf_divrunning_latch, :clk]
  port :rst => [:perf_divrunning_latch, :rst]
  port :perf_divrunning_latch_act => [:perf_divrunning_latch, :act]
  port :func_sl_force => [:perf_divrunning_latch, :force_t]
  port :func_sl_thold_0_b => [:perf_divrunning_latch, :thold_b]
  port :d_mode_dc => [:perf_divrunning_latch, :d_mode]
  port :sg_0 => [:perf_divrunning_latch, :sg]
  port :delay_lclkr_dc => [:perf_divrunning_latch, :delay_lclkr]
  port :mpw1_dc_b => [:perf_divrunning_latch, :mpw1_b]
  port :mpw2_dc_b => [:perf_divrunning_latch, :mpw2_b]
  port :perf_divrunning_latch_scin => [:perf_divrunning_latch, :scin]
  port :perf_divrunning_d => [:perf_divrunning_latch, :din]
  port [:perf_divrunning_latch, :scout] => :perf_divrunning_latch_scout
  port [:perf_divrunning_latch, :dout] => :perf_divrunning_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    _unused_1 = cat(
      ex3_lev0_sel0, ex3_lev0_csaout_carryout[66], ex3_lev0_csaout_carryout_oddshift,
      ex3_lev1_csaout_sum[62], ex3_lev1_csaout_sum[60..0], ex3_lev1_csaout_carryout[66],
      ex3_lev1_csaout_carryout[61], cat(ex3_lev1_csaout_carryout[59..0], lit(1, width: 1)),
      ex3_lev2_csaout_sum[62], ex3_lev2_csaout_sum[60..0], ex3_lev2_csaout_carryout[66],
      ex3_lev2_csaout_carryout[61], cat(ex3_lev2_csaout_carryout[59..0], lit(0, width: 1)),
      ex3_lev3_csaout_sum[62], ex3_lev3_csaout_sum[60..0], ex3_lev3_csaout_carryout[66],
      ex3_lev3_csaout_carryout[61], cat(ex3_lev3_csaout_carryout[59..0], lit(0, width: 1)),
      ex3_lev22_sel0, ex3_lev22_csaout_carryout[66], ex3_add_rslt[65..0], ex3_sub_rslt[65..0],
      ex4_quot_watch_d_old, div_flush_2d, ex3_add_rslt_sign_q, ex4_div_recform_q, ex3_div_tid_q
    )
    unused <= reduce_or(_unused_1)
    ex1_div_val <= reduce_or((dec_div_ex1_div_val & (~cp_flush)))
    ex1_div_v <= reduce_or(dec_div_ex1_div_val)
    ex1_div_tid <= dec_div_ex1_div_val
    ex2_div_val <= (ex2_div_val_q & (~div_flush))
    div_flush <= reduce_or((ex2_div_tid_q & cp_flush_q))
    ex2_cycles_sel0 <= ex2_div_val
    ex2_cycles_sel1 <= ((ex3_oddshift_set | (ex2_div_cnt_almost_done & ex3_denom_shift_ctrl)) & (~ex2_div_val))
    ex2_cycles_sel2 <= ((~(ex3_oddshift_set | (ex2_div_cnt_almost_done & ex3_denom_shift_ctrl))) & (~ex2_div_val))
    _ex3_cycles_din_2 = ((ex2_div_ctr_q & ex2_cycles_sel0.replicate(8)) | (ex3_cycles_q & ex2_cycles_sel1.replicate(8)))
    ex3_cycles_din <= (_ex3_cycles_din_2 | ((ex3_cycles_q - lit(1, width: 8)) & ex2_cycles_sel2.replicate(8)))
    ex3_cycles_d <= mux((div_flush == lit(0, width: 1)), ex3_cycles_din, lit(0, width: 8))
    ex3_cycle_act_d <= (ex2_div_val | ((ex3_cycle_act_q & (~ex3_div_done_q)) & reduce_or(ex3_cycles_q)))
    ex2_div_cnt_done <= (ex3_cycles_q == lit(1, width: 8))
    ex2_div_cnt_almost_done <= (ex3_cycles_q == lit(2, width: 8))
    ex2_div_done <= ((ex2_div_cnt_done & (~ex3_denom_shift_ctrl1)) & (~div_flush))
    ex2_div_almost_done <= ((ex2_div_cnt_almost_done & (~ex3_denom_shift_ctrl1)) & (~div_flush))
    ex4_div_done_d <= (ex3_div_done_q & (~div_flush))
    div_byp_ex4_done <= ex4_div_done_q
    ex5_div_done_d <= ex4_div_done_q
    ex2_divsrc_0_2s <= ((~byp_div_ex2_rs1) + lit(1, width: 64)).resize(64)
    ex2_divsrc_1_2s <= ((~byp_div_ex2_rs2) + lit(1, width: 64)).resize(64)
    ex2_2s_rslt <= mux((ex2_div_size_q == lit(1, width: 1)), ((byp_div_ex2_rs1[63] ^ byp_div_ex2_rs2[63]) & ex2_div_sign_q), ((byp_div_ex2_rs1[31] ^ byp_div_ex2_rs2[31]) & ex2_div_sign_q))
    ex2_src0_sign <= mux((ex2_div_size_q == lit(1, width: 1)), byp_div_ex2_rs1[63], byp_div_ex2_rs1[31])
    ex2_src1_sign <= mux((ex2_div_size_q == lit(1, width: 1)), byp_div_ex2_rs2[63], byp_div_ex2_rs2[31])
    ex2_divsrc_0 <= mux(((ex2_div_sign_q & ex2_src0_sign) == lit(1, width: 1)), ex2_divsrc_0_2s, byp_div_ex2_rs1)
    ex2_divsrc_1 <= mux(((ex2_div_sign_q & ex2_src1_sign) == lit(1, width: 1)), ex2_divsrc_1_2s, byp_div_ex2_rs2)
    mask <= cat(lit(0x3ffffffff, width: 34), ex2_div_size_q.replicate(32))
    ex3_dmask_shift_ctrl0 <= ex2_div_val_q
    ex3_dmask_shift_ctrl1 <= (ex3_denom_shift_ctrl1 & (~ex2_div_val_q))
    ex3_dmask_shift_ctrl2 <= (ex3_denom_shift_ctrl2 & (~ex2_div_val_q))
    _ex3_dmask_d_3 = ((mask & ex3_dmask_shift_ctrl0.replicate(66)) | (cat(lit(0, width: 1), ex3_dmask_q[65..1]) & ex3_dmask_shift_ctrl1.replicate(66)))
    ex3_dmask_d <= (_ex3_dmask_d_3 | (cat(lit(0, width: 2), ex3_dmask_q[65..2]) & ex3_dmask_shift_ctrl2.replicate(66)))
    _ex3_dmask_q2_4 = (cat(ex3_dmask_q[65..33], lit(0, width: 1), lit(0, width: 32)) & (~ex2_div_size_q).replicate(66))
    ex3_dmask_q2 <= ((cat(ex3_dmask_q[65..1], lit(0, width: 1)) & ex2_div_size_q.replicate(66)) | _ex3_dmask_q2_4)
    ex3_denom_shift_ctrl <= (ex3_denom_shift_ctrl1 | ex3_denom_shift_ctrl2)
    ex3_denom_shift_ctrl0 <= (~ex3_denom_shift_ctrl)
    _ex3_denom_shift_ctrl1_5 = (((ex3_denom_q[0] & ex3_dmask_q[0]) & ex2_div_size_q) | ((ex3_denom_q[32] & ex3_dmask_q[32]) & (~ex2_div_size_q)))
    ex3_denom_shift_ctrl1 <= (_ex3_denom_shift_ctrl1_5 & (~ex3_denom_shift_ctrl2))
    ex3_denom_shift_ctrl2 <= reduce_or((ex3_denom_q & ex3_dmask_q2))
    _ex3_denom_norm_6 = ((ex3_denom_q & ex3_denom_shift_ctrl0.replicate(66)) | (ex3_denom_rot & ex3_denom_shift_ctrl1.replicate(66)))
    ex3_denom_norm <= (_ex3_denom_norm_6 | (ex3_denom_rot2 & ex3_denom_shift_ctrl2.replicate(66)))
    ex3_denom_d <= mux((ex2_div_val_q == lit(1, width: 1)), cat(lit(0, width: 2), ex2_denom), ex3_denom_norm)
    ex3_oddshift_set <= (ex3_denom_shift_ctrl1 & ex3_divrunning)
    ex3_oddshift_d <= ((ex3_oddshift_set | ex3_oddshift_q) & (~(ex4_div_done_q | div_flush)))
    ex3_oddshift <= ex3_oddshift_q
    ex3_divrunning_set <= ex2_div_val_q
    ex3_divrunning_d <= ((ex3_divrunning_set | ex3_divrunning_q) & (~(ex3_div_done_q | div_flush)))
    ex3_divrunning <= ex3_divrunning_q
    perf_divrunning_d <= (dec_div_ex1_div_val | (perf_divrunning_q & (~(ex2_div_done.replicate(1) | cp_flush_q))))
    div_spr_running <= perf_divrunning_q
    ex4_divrunning_act_set <= ex1_div_v
    ex4_divrunning_act_d <= (ex4_divrunning_act_set | (ex4_divrunning_act_q & (~ex5_div_done_q)))
    divrunning_act <= ex4_divrunning_act_q
    ex3_PR_sum_d <= mux((ex2_div_val_q == lit(1, width: 1)), cat(lit(0, width: 3), ex2_numer), ex3_PR_sum_shift)
    ex3_PR_shiftctrl1 <= ex3_denom_shift_ctrl
    ex3_PR_shiftctrl2 <= ((~ex3_oddshift_done) & (~ex3_denom_shift_ctrl))
    ex3_PR_shiftctrl3 <= (ex3_oddshift_done & (~ex3_denom_shift_ctrl))
    _ex3_pr_sum_shift_7 = ((ex3_lev0_csaoutsh_sum & ex3_PR_shiftctrl3.replicate(67)) | (ex3_PR_sum_final & ex3_PR_shiftctrl2.replicate(67)))
    ex3_PR_sum_shift <= (_ex3_pr_sum_shift_7 | (ex3_PR_sum_q & ex3_PR_shiftctrl1.replicate(67)))
    ex3_PR_carry_d <= mux((ex2_div_val_q == lit(1, width: 1)), lit(0, width: 67), ex3_PR_carry_shift)
    _ex3_pr_carry_shift_8 = ((ex3_lev0_csaoutsh_carry & ex3_PR_shiftctrl3.replicate(67)) | (ex3_PR_carry_final & ex3_PR_shiftctrl2.replicate(67)))
    ex3_PR_carry_shift <= (_ex3_pr_carry_shift_8 | (ex3_PR_carry_q & ex3_PR_shiftctrl1.replicate(67)))
    ex3_sum4addres <= (ex3_PR_sum_q[66..63] + ex3_PR_carry_q[66..63]).resize(4)
    ex3_sum4 <= ex3_sum4addres
    ex3_q_bit0_cin <= (ex3_PR_sum_q[61] | ex3_PR_carry_q[61])
    ex3_q_bit0 <= case_expr(ex3_sum4, {
      0 => ex3_q_bit0_cin,
      1 => lit(1, width: 1),
      2 => lit(1, width: 1),
      3 => lit(1, width: 1),
      4 => lit(1, width: 1),
      5 => lit(1, width: 1),
      6 => lit(1, width: 1)
    }, default: (ex3_sum4 == lit(7, width: 4)), width: 1)
    ex3_nq_bit0 <= case_expr(ex3_sum4, {
      8 => lit(1, width: 1),
      9 => lit(1, width: 1),
      10 => lit(1, width: 1),
      11 => lit(1, width: 1),
      12 => lit(1, width: 1),
      13 => lit(1, width: 1)
    }, default: (ex3_sum4 == lit(14, width: 4)), width: 1)
    ex3_Qin_lev0_sel0 <= (ex3_q_bit0 | (~ex3_nq_bit0))
    ex3_Qin_lev0_sel1 <= ex3_nq_bit0
    ex3_Qin_lev0 <= ((cat(ex3_Q_q[62..0], ex3_q_bit0) & ex3_Qin_lev0_sel0.replicate(64)) | (cat(ex3_QM_q[62..0], lit(1, width: 1)) & ex3_Qin_lev0_sel1.replicate(64)))
    ex3_QMin_lev0_sel0 <= ex3_q_bit0
    ex3_QMin_lev0_sel1 <= ex3_nq_bit0
    ex3_QMin_lev0_sel2 <= (~(ex3_nq_bit0 | ex3_q_bit0))
    _ex3_qmin_lev0_9 = ((cat(ex3_Q_q[62..0], lit(0, width: 1)) & ex3_QMin_lev0_sel0.replicate(64)) | (cat(ex3_QM_q[62..0], lit(0, width: 1)) & ex3_QMin_lev0_sel1.replicate(64)))
    ex3_QMin_lev0 <= (_ex3_qmin_lev0_9 | (cat(ex3_QM_q[62..0], lit(1, width: 1)) & ex3_QMin_lev0_sel2.replicate(64)))
    ex3_PR_sum_q_shifted <= cat(ex3_PR_sum_q[65..0], lit(0, width: 1))
    ex3_PR_carry_q_shifted <= cat(ex3_PR_carry_q[65..0], lit(0, width: 1))
    ex3_lev0_selD <= (ex3_nq_bit0 & (~ex3_q_bit0))
    ex3_lev0_selnD <= (ex3_q_bit0 & (~ex3_nq_bit0))
    ex3_lev0_sel0 <= ((~ex3_q_bit0) & (~ex3_nq_bit0))
    ex3_denomQ_lev0 <= (((~ex3_denom_q) & ex3_lev0_selnD.replicate(66)) | (ex3_denom_q & ex3_lev0_selD.replicate(66)))
    ex3_lev0_csaoutsh_sum <= ((cat(ex3_lev0_selnD, ex3_denomQ_lev0) ^ ex3_PR_sum_q_shifted) ^ ex3_PR_carry_q_shifted)
    _ex3_lev0_csaout_carryout_10 = ((cat(ex3_lev0_selnD, ex3_denomQ_lev0) & ex3_PR_sum_q_shifted) | (cat(ex3_lev0_selnD, ex3_denomQ_lev0) & ex3_PR_carry_q_shifted))
    ex3_lev0_csaout_carryout <= (_ex3_lev0_csaout_carryout_10 | (ex3_PR_sum_q_shifted & ex3_PR_carry_q_shifted))
    _ex3_lev0_csaout_carryout_oddshift_11 = ((cat(ex3_lev0_selnD, ex3_denomQ_lev0) & ex3_PR_sum_q) | (cat(ex3_lev0_selnD, ex3_denomQ_lev0) & ex3_PR_carry_q))
    ex3_lev0_csaout_carryout_oddshift <= (_ex3_lev0_csaout_carryout_oddshift_11 | (ex3_PR_sum_q & ex3_PR_carry_q))
    ex3_lev0_csaoutsh_carry <= cat(ex3_lev0_csaout_carryout[65..0], ex3_lev0_selnD)
    ex3_lev1_csaout_sum <= ((cat(lit(1, width: 1), (~ex3_denom_q)) ^ ex3_PR_sum_q_shifted) ^ ex3_PR_carry_q_shifted)
    _ex3_lev1_csaout_carryout_12 = ((cat(lit(1, width: 1), (~ex3_denom_q)) & ex3_PR_sum_q_shifted) | (cat(lit(1, width: 1), (~ex3_denom_q)) & ex3_PR_carry_q_shifted))
    ex3_lev1_csaout_carryout <= (_ex3_lev1_csaout_carryout_12 | (ex3_PR_sum_q_shifted & ex3_PR_carry_q_shifted))
    ex3_lev1_csaout_carry <= cat(ex3_lev1_csaout_carryout[65..0], lit(1, width: 1))
    ex3_sum4_lev1 <= (ex3_lev1_csaout_sum[66..63] + ex3_lev1_csaout_carryout[65..62]).resize(4)
    ex3_q_bit1_cin <= (ex3_lev1_csaout_sum[61] | ex3_lev1_csaout_carryout[60])
    ex3_q_bit1 <= case_expr(ex3_sum4_lev1, {
      0 => ex3_q_bit1_cin,
      1 => lit(1, width: 1),
      2 => lit(1, width: 1),
      3 => lit(1, width: 1),
      4 => lit(1, width: 1),
      5 => lit(1, width: 1),
      6 => lit(1, width: 1)
    }, default: (ex3_sum4_lev1 == lit(7, width: 4)), width: 1)
    ex3_nq_bit1 <= case_expr(ex3_sum4_lev1, {
      8 => lit(1, width: 1),
      9 => lit(1, width: 1),
      10 => lit(1, width: 1),
      11 => lit(1, width: 1),
      12 => lit(1, width: 1),
      13 => lit(1, width: 1)
    }, default: (ex3_sum4_lev1 == lit(14, width: 4)), width: 1)
    ex3_lev2_csaout_sum <= (ex3_PR_sum_q_shifted ^ ex3_PR_carry_q_shifted)
    ex3_lev2_csaout_carryout <= (ex3_PR_sum_q_shifted & ex3_PR_carry_q_shifted)
    ex3_lev2_csaout_carry <= cat(ex3_lev2_csaout_carryout[65..0], lit(0, width: 1))
    ex3_sum4_lev2 <= (ex3_lev2_csaout_sum[66..63] + ex3_lev2_csaout_carryout[65..62]).resize(4)
    ex3_q_bit2_cin <= (ex3_lev2_csaout_sum[61] | ex3_lev2_csaout_carryout[60])
    ex3_q_bit2 <= case_expr(ex3_sum4_lev2, {
      0 => ex3_q_bit2_cin,
      1 => lit(1, width: 1),
      2 => lit(1, width: 1),
      3 => lit(1, width: 1),
      4 => lit(1, width: 1),
      5 => lit(1, width: 1),
      6 => lit(1, width: 1)
    }, default: (ex3_sum4_lev2 == lit(7, width: 4)), width: 1)
    ex3_nq_bit2 <= case_expr(ex3_sum4_lev2, {
      8 => lit(1, width: 1),
      9 => lit(1, width: 1),
      10 => lit(1, width: 1),
      11 => lit(1, width: 1),
      12 => lit(1, width: 1),
      13 => lit(1, width: 1)
    }, default: (ex3_sum4_lev2 == lit(14, width: 4)), width: 1)
    ex3_lev3_csaout_sum <= ((cat(lit(0, width: 1), ex3_denom_q) ^ ex3_PR_sum_q_shifted) ^ ex3_PR_carry_q_shifted)
    _ex3_lev3_csaout_carryout_13 = ((cat(lit(0, width: 1), ex3_denom_q) & ex3_PR_sum_q_shifted) | (cat(lit(0, width: 1), ex3_denom_q) & ex3_PR_carry_q_shifted))
    ex3_lev3_csaout_carryout <= (_ex3_lev3_csaout_carryout_13 | (ex3_PR_sum_q_shifted & ex3_PR_carry_q_shifted))
    ex3_lev3_csaout_carry <= cat(ex3_lev3_csaout_carryout[65..0], lit(0, width: 1))
    ex3_sum4_lev3 <= (ex3_lev3_csaout_sum[66..63] + ex3_lev3_csaout_carryout[65..62]).resize(4)
    ex3_q_bit3_cin <= (ex3_lev3_csaout_sum[61] | ex3_lev3_csaout_carryout[60])
    ex3_q_bit3 <= case_expr(ex3_sum4_lev3, {
      0 => ex3_q_bit3_cin,
      1 => lit(1, width: 1),
      2 => lit(1, width: 1),
      3 => lit(1, width: 1),
      4 => lit(1, width: 1),
      5 => lit(1, width: 1),
      6 => lit(1, width: 1)
    }, default: (ex3_sum4_lev3 == lit(7, width: 4)), width: 1)
    ex3_nq_bit3 <= case_expr(ex3_sum4_lev3, {
      8 => lit(1, width: 1),
      9 => lit(1, width: 1),
      10 => lit(1, width: 1),
      11 => lit(1, width: 1),
      12 => lit(1, width: 1),
      13 => lit(1, width: 1)
    }, default: (ex3_sum4_lev3 == lit(14, width: 4)), width: 1)
    ex3_q_bit22_sel <= cat(ex3_q_bit0, ex3_nq_bit0)
    ex3_q_bit22 <= case_expr(ex3_q_bit22_sel, {
      2 => ex3_q_bit1,
      0 => ex3_q_bit2,
      1 => ex3_q_bit3
    }, default: lit(0, width: 1), width: 1)
    ex3_nq_bit22 <= case_expr(ex3_q_bit22_sel, {
      2 => ex3_nq_bit1,
      0 => ex3_nq_bit2,
      1 => ex3_nq_bit3
    }, default: lit(0, width: 1), width: 1)
    ex3_lev0_csaout_sum <= cat(ex3_lev0_csaoutsh_sum[65..0], lit(0, width: 1))
    ex3_lev0_csaout_carry <= cat(cat(ex3_lev0_csaout_carryout[64..0], ex3_lev0_selnD), lit(0, width: 1))
    ex3_lev22_selD <= (ex3_nq_bit22 & (~ex3_q_bit22))
    ex3_lev22_selnD <= (ex3_q_bit22 & (~ex3_nq_bit22))
    ex3_lev22_sel0 <= ((~ex3_q_bit22) & (~ex3_nq_bit22))
    ex3_denomQ_lev22 <= (((~ex3_denom_q) & ex3_lev22_selnD.replicate(66)) | (ex3_denom_q & ex3_lev22_selD.replicate(66)))
    ex3_lev22_csaout_sum <= ((cat(ex3_lev22_selnD, ex3_denomQ_lev22) ^ ex3_lev0_csaout_sum) ^ ex3_lev0_csaout_carry)
    _ex3_lev22_csaout_carryout_14 = ((cat(ex3_lev22_selnD, ex3_denomQ_lev22) & ex3_lev0_csaout_sum) | (cat(ex3_lev22_selnD, ex3_denomQ_lev22) & ex3_lev0_csaout_carry))
    ex3_lev22_csaout_carryout <= (_ex3_lev22_csaout_carryout_14 | (ex3_lev0_csaout_sum & ex3_lev0_csaout_carry))
    ex3_lev22_csaout_carry <= cat(ex3_lev22_csaout_carryout[65..0], ex3_lev22_selnD)
    ex3_PR_sum_final <= ex3_lev22_csaout_sum
    ex3_PR_carry_final <= ex3_lev22_csaout_carry
    ex3_oddshift_done <= (ex3_oddshift & ex2_div_almost_done)
    ex3_Qin_lev1_sel0 <= (((ex3_q_bit22 | (~ex3_nq_bit22)) & (~ex2_div_val_q)) & (~ex3_oddshift_done))
    ex3_Qin_lev1_sel1 <= ((ex3_nq_bit22 & (~ex2_div_val_q)) & (~ex3_oddshift_done))
    ex3_Qin_lev1_sel2 <= (ex3_oddshift_done & (~ex2_div_val_q))
    ex3_Qin_lev1_selinit <= ex2_div_val_q
    _ex3_qin_lev1_15 = ((cat(ex3_Qin_lev0[62..0], ex3_q_bit22) & ex3_Qin_lev1_sel0.replicate(64)) | (cat(ex3_QMin_lev0[62..0], lit(1, width: 1)) & ex3_Qin_lev1_sel1.replicate(64)))
    ex3_Qin_lev1 <= ((_ex3_qin_lev1_15 | (ex3_Qin_lev0 & ex3_Qin_lev1_sel2.replicate(64))) | (lit(0, width: 64) & ex3_Qin_lev1_selinit.replicate(64)))
    _ex3_quotient_ovf_cond4_wd_16 = (((ex3_Q_q[31] & ex3_Qin_lev0_sel0) | (ex3_QM_q[31] & ex3_Qin_lev0_sel1)) | (ex3_Qin_lev0[31] & ex3_Qin_lev1_sel0))
    ex3_quotient_ovf_cond4_wd <= (_ex3_quotient_ovf_cond4_wd_16 | (ex3_QMin_lev0[31] & ex3_Qin_lev1_sel1))
    _ex3_quotient_ovf_cond4_dw_17 = (((ex3_Q_q[63] & ex3_Qin_lev0_sel0) | (ex3_QM_q[63] & ex3_Qin_lev0_sel1)) | (ex3_Qin_lev0[63] & ex3_Qin_lev1_sel0))
    ex3_quotient_ovf_cond4_dw <= (_ex3_quotient_ovf_cond4_dw_17 | (ex3_QMin_lev0[63] & ex3_Qin_lev1_sel1))
    ex3_quotient_ovf_cond4 <= mux((ex3_div_size_q == lit(1, width: 1)), ex3_quotient_ovf_cond4_dw, ex3_quotient_ovf_cond4_wd)
    ex3_QMin_lev1_sel0 <= (ex3_q_bit22 & (~ex2_div_val_q))
    ex3_QMin_lev1_sel1 <= (ex3_nq_bit22 & (~ex2_div_val_q))
    ex3_QMin_lev1_sel2 <= ((~(ex3_nq_bit22 | ex3_q_bit22)) & (~ex2_div_val_q))
    ex3_QMin_lev1_selinit <= ex2_div_val_q
    _ex3_qmin_lev1_18 = ((cat(ex3_Qin_lev0[62..0], lit(0, width: 1)) & ex3_QMin_lev1_sel0.replicate(64)) | (cat(ex3_QMin_lev0[62..0], lit(0, width: 1)) & ex3_QMin_lev1_sel1.replicate(64)))
    _ex3_qmin_lev1_19 = (_ex3_qmin_lev1_18 | (cat(ex3_QMin_lev0[62..0], lit(1, width: 1)) & ex3_QMin_lev1_sel2.replicate(64)))
    ex3_QMin_lev1 <= (_ex3_qmin_lev1_19 | (lit(0, width: 64) & ex3_QMin_lev1_selinit.replicate(64)))
    ex3_Q_d <= ((ex3_Qin_lev1 & ex3_denom_shift_ctrl0.replicate(64)) | (tidn.replicate(64) & ex3_denom_shift_ctrl.replicate(64)))
    _ex3_qm_d_20 = ((ex3_QMin_lev1 & ex3_denom_shift_ctrl0.replicate(64)) | (cat(ex3_QM_q[62..0], lit(1, width: 1)) & ex3_denom_shift_ctrl1.replicate(64)))
    ex3_QM_d <= (_ex3_qm_d_20 | (cat(ex3_QM_q[61..0], lit(3, width: 2)) & ex3_denom_shift_ctrl2.replicate(64)))
    ex3_add_rslt <= (ex3_PR_sum_q + ex3_PR_carry_q).resize(67)
    ex3_add_rslt_sign_d <= ex3_add_rslt[66]
    ex3_quotient_correction <= ex3_add_rslt_sign_d
    ex3_numer_d <= mux((ex2_div_val_q == lit(1, width: 1)), cat(lit(0, width: 3), ex2_numer), ex3_numer_q)
    ex3_sub_rslt <= (ex3_numer_q - cat(lit(0, width: 1), ex3_denom_q))
    ex3_Q_sel0 <= ex3_div_val_q
    ex3_Q_sel1 <= (((~ex2_div_done) | ex2_div_almost_done) & (~ex3_div_val_q))
    ex3_Q_sel2 <= (ex2_div_done & (~ex3_div_val_q))
    ex4_quotient_d <= (((tidn.replicate(64) & ex3_Q_sel0.replicate(64)) | (ex3_Q_d & ex3_Q_sel1.replicate(64))) | (ex4_quotient_q & ex3_Q_sel2.replicate(64)))
    ex4_quotient_2s <= (~ex4_quotient_q)
    ex4_div_rt_op1 <= mux((ex4_2s_rslt_q == lit(1, width: 1)), ex4_quotient_2s, ex4_quotient_q)
    ex4_addop_sel0 <= ((~ex4_2s_rslt_q) & (~ex4_quotient_correction))
    ex4_addop_sel1 <= (ex4_2s_rslt_q & (~ex4_quotient_correction))
    ex4_addop_sel2 <= ((~ex4_2s_rslt_q) & ex4_quotient_correction)
    ex4_addop_sel3 <= (ex4_2s_rslt_q & ex4_quotient_correction)
    _ex4_div_rt_op2_21 = ((lit(0, width: 64) & ex4_addop_sel0.replicate(64)) | (lit(1, width: 64) & ex4_addop_sel1.replicate(64)))
    ex4_div_rt_op2 <= ((_ex4_div_rt_op2_21 | (lit(0xffffffffffffffff, width: 64) & ex4_addop_sel2.replicate(64))) | (lit(2, width: 64) & ex4_addop_sel3.replicate(64)))
    ex4_div_rt_d <= (ex4_div_rt_op1 + ex4_div_rt_op2).resize(64)
    ex3_rslt_sign <= mux((ex3_div_size_q == lit(1, width: 1)), ex4_div_rt_d[63], ex4_div_rt_d[31])
    div_byp_ex4_rt <= ex4_div_rt
    ex2_num_cmp0_lo_nomsb <= (~reduce_or(byp_div_ex2_rs1[30..0]))
    ex2_den_cmp0_lo <= (~reduce_or(byp_div_ex2_rs2[31..0]))
    ex2_den_cmp1_lo <= reduce_and(byp_div_ex2_rs2[31..0])
    ex4_qot_cmp0_lo <= (~reduce_or(ex4_div_rt_q[31..0]))
    ex2_num_cmp0_lo <= ((~byp_div_ex2_rs1[31]) & ex2_num_cmp0_lo_nomsb)
    ex2_div_ovf_cond1_wd <= ((byp_div_ex2_rs1[31] & ex2_num_cmp0_lo_nomsb) & ex2_den_cmp1_lo)
    ex2_num_cmp0_hi_nomsb <= (~reduce_or(byp_div_ex2_rs1[62..32]))
    ex2_den_cmp0_hi <= (~reduce_or(byp_div_ex2_rs2[63..32]))
    ex2_den_cmp1_hi <= reduce_and(byp_div_ex2_rs2[63..32])
    ex4_qot_cmp0_hi <= (~reduce_or(ex4_div_rt_q[63..32]))
    ex2_num_cmp0_hi <= ((~byp_div_ex2_rs1[63]) & ex2_num_cmp0_hi_nomsb)
    _ex2_div_ovf_cond1_dw_22 = (((byp_div_ex2_rs1[63] & ex2_num_cmp0_hi_nomsb) & (~byp_div_ex2_rs1[31])) & ex2_num_cmp0_lo_nomsb)
    ex2_div_ovf_cond1_dw <= ((_ex2_div_ovf_cond1_dw_22 & ex2_den_cmp1_lo) & ex2_den_cmp1_hi)
    ex2_div_ovf_cond1 <= mux((ex2_div_size_q == lit(1, width: 1)), ex2_div_ovf_cond1_dw, ex2_div_ovf_cond1_wd)
    ex2_div_ovf_cond2 <= (ex2_den_cmp0_lo & (ex2_den_cmp0_hi | (~ex2_div_size_q)))
    ex2_div_ovf <= ((ex2_div_ovf_cond1 & ex2_div_sign_q) | ex2_div_ovf_cond2)
    ex3_den_eq_num <= reduce_and((~(ex3_denom_q ^ ex3_numer_q[65..0])))
    ex3_den_gte_num <= ((~ex3_sub_rslt[66]) | ex3_den_eq_num)
    ex3_div_ovf_cond3 <= ((ex3_den_gte_num & (~ex3_div_sign_q)) & ex3_div_extd_q)
    ex3_cycles_gt_64 <= (ex3_cycles_q > lit(35, width: 8))
    ex3_cycles_gt_32 <= (ex3_cycles_q > lit(19, width: 8))
    ex4_cycle_watch_d <= mux((ex3_div_size_q == lit(1, width: 1)), ex3_cycles_gt_64, ex3_cycles_gt_32)
    ex4_quot_watch_d_old <= ((ex4_quot_watch_q | (ex4_cycle_watch_q & ex4_quotient_q[0])) & (~ex4_div_val_q))
    ex4_quot_watch_d <= ((ex4_quot_watch_q | (ex3_quotient_ovf_cond4 & (~ex2_div_done))) & (~ex4_div_val_q))
    ex3_numer_eq_zero_d <= (ex2_num_cmp0_lo & (ex2_num_cmp0_hi | (~ex2_div_size_q)))
    ex3_div_ovf_cond4 <= ((ex4_quot_watch_q | ((ex3_rslt_sign ^ ex3_2s_rslt_q) & (~ex3_numer_eq_zero_q))) | (ex3_rslt_sign & ex3_numer_eq_zero_q))
    ex4_div_ovf_d <= ((ex3_div_ovf_q | ex4_div_ovf_cond3_q) | (ex3_div_ovf_cond4 & (ex3_div_sign_q & ex3_div_extd_q)))
    ex4_cmp0_undef <= (ex4_div_ovf_q | ((~ex4_div_size_q) & ex2_spr_msr_cm_q))
    ex4_lt <= mux((ex2_spr_msr_cm_q == lit(1, width: 1)), ex4_div_rt_q[63], ex4_div_rt_q[31])
    ex4_cmp0_eq <= ((ex4_qot_cmp0_lo & (ex4_qot_cmp0_hi | (~ex2_spr_msr_cm_q))) & (~ex4_cmp0_undef))
    ex4_cmp0_lt <= ((ex4_lt & (~ex4_cmp0_eq)) & (~ex4_cmp0_undef))
    ex4_cmp0_gt <= (((~ex4_lt) & (~ex4_cmp0_eq)) & (~ex4_cmp0_undef))
    div_byp_ex4_cr <= cat(
      ex4_cmp0_lt, ex4_cmp0_gt, ex4_cmp0_eq, (xersrc_q[9] | (ex4_div_ovf_q & ex4_xer_ov_update_q))
    )
    _siv_23 = cat(
      ex2_div_ctr_latch_scout[6..0], ex2_div_val_latch_scout, ex2_div_sign_latch_scout,
      ex2_div_size_latch_scout, ex2_div_extd_latch_scout, ex2_div_recform_latch_scout,
      ex2_xer_ov_update_latch_scout, ex3_div_val_latch_scout, ex3_cycle_act_latch_scout,
      ex3_cycles_latch_scout, ex3_denom_latch_scout, ex3_numer_latch_scout, ex3_PR_sum_latch_scout,
      ex3_PR_carry_latch_scout, ex3_Q_latch_scout, ex3_QM_latch_scout, ex3_oddshift_latch_scout,
      ex3_divrunning_latch_scout, ex4_divrunning_act_latch_scout, ex3_divflush_1d_latch_scout,
      ex4_divflush_2d_latch_scout, ex3_add_rslt_sign_latch_scout, ex3_quotient_correction_latch_scout,
      ex3_dmask_latch_scout, ex3_div_ovf_latch_scout, ex3_xer_ov_update_latch_scout,
      ex3_div_recform_latch_scout, ex3_div_size_latch_scout, ex3_div_sign_latch_scout,
      ex3_div_extd_latch_scout, ex3_2s_rslt_latch_scout, ex3_div_done_latch_scout,
      ex4_div_val_latch_scout, ex4_cycle_watch_latch_scout, ex4_quot_watch_latch_scout,
      ex4_div_ovf_latch_scout, ex4_xer_ov_update_latch_scout, ex4_div_done_latch_scout,
      ex5_div_done_latch_scout, ex4_quotient_latch_scout, ex4_div_recform_latch_scout,
      ex4_div_size_latch_scout, ex4_2s_rslt_latch_scout, ex4_div_rt_latch_scout,
      ex3_numer_eq_zero_latch_scout, ex4_div_ovf_cond3_latch_scout, ex2_spr_msr_cm_latch_scout,
      xersrc_latch_scout, cp_flush_latch_scout, ex2_div_tid_latch_scout, ex3_div_tid_latch_scout,
      perf_divrunning_latch_scout
    )
    siv <= cat(_siv_23, scan_in)
    scan_out <= ex2_div_ctr_latch_scout[7]
    ex2_div_ctr_latch_scin <= cat(ex2_div_ctr_latch_scout[6..0], ex2_div_val_latch_scout)
    ex2_div_val_latch_scin <= ex2_div_sign_latch_scout
    ex2_div_sign_latch_scin <= ex2_div_size_latch_scout
    ex2_div_size_latch_scin <= ex2_div_extd_latch_scout
    ex2_div_extd_latch_scin <= ex2_div_recform_latch_scout
    ex2_div_recform_latch_scin <= ex2_xer_ov_update_latch_scout
    ex2_xer_ov_update_latch_scin <= ex3_div_val_latch_scout
    ex3_div_val_latch_scin <= ex3_cycle_act_latch_scout
    ex3_cycle_act_latch_scin <= ex3_cycles_latch_scout[7]
    ex3_cycles_latch_scin <= cat(ex3_cycles_latch_scout[6..0], ex3_denom_latch_scout[65])
    ex3_denom_latch_scin <= cat(ex3_denom_latch_scout[64..0], ex3_numer_latch_scout[66])
    ex3_numer_latch_scin <= cat(ex3_numer_latch_scout[65..0], ex3_PR_sum_latch_scout[66])
    ex3_PR_sum_latch_scin <= cat(ex3_PR_sum_latch_scout[65..0], ex3_PR_carry_latch_scout[66])
    ex3_PR_carry_latch_scin <= cat(ex3_PR_carry_latch_scout[65..0], ex3_Q_latch_scout[63])
    ex3_Q_latch_scin <= cat(ex3_Q_latch_scout[62..0], ex3_QM_latch_scout[63])
    ex3_QM_latch_scin <= cat(ex3_QM_latch_scout[62..0], ex3_oddshift_latch_scout)
    ex3_oddshift_latch_scin <= ex3_divrunning_latch_scout
    ex3_divrunning_latch_scin <= ex4_divrunning_act_latch_scout
    ex4_divrunning_act_latch_scin <= ex3_divflush_1d_latch_scout
    ex3_divflush_1d_latch_scin <= ex4_divflush_2d_latch_scout
    ex4_divflush_2d_latch_scin <= ex3_add_rslt_sign_latch_scout
    ex3_add_rslt_sign_latch_scin <= ex3_quotient_correction_latch_scout
    ex3_quotient_correction_latch_scin <= ex3_dmask_latch_scout[65]
    ex3_dmask_latch_scin <= cat(ex3_dmask_latch_scout[64..0], ex3_div_ovf_latch_scout)
    ex3_div_ovf_latch_scin <= ex3_xer_ov_update_latch_scout
    ex3_xer_ov_update_latch_scin <= ex3_div_recform_latch_scout
    ex3_div_recform_latch_scin <= ex3_div_size_latch_scout
    ex3_div_size_latch_scin <= ex3_div_sign_latch_scout
    ex3_div_sign_latch_scin <= ex3_div_extd_latch_scout
    ex3_div_extd_latch_scin <= ex3_2s_rslt_latch_scout
    ex3_2s_rslt_latch_scin <= ex3_div_done_latch_scout
    ex3_div_done_latch_scin <= ex4_div_val_latch_scout
    ex4_div_val_latch_scin <= ex4_cycle_watch_latch_scout
    ex4_cycle_watch_latch_scin <= ex4_quot_watch_latch_scout
    ex4_quot_watch_latch_scin <= ex4_div_ovf_latch_scout
    ex4_div_ovf_latch_scin <= ex4_xer_ov_update_latch_scout
    ex4_xer_ov_update_latch_scin <= ex4_div_done_latch_scout
    ex4_div_done_latch_scin <= ex5_div_done_latch_scout
    ex5_div_done_latch_scin <= ex4_quotient_latch_scout[63]
    ex4_quotient_latch_scin <= cat(ex4_quotient_latch_scout[62..0], ex4_div_recform_latch_scout)
    ex4_div_recform_latch_scin <= ex4_div_size_latch_scout
    ex4_div_size_latch_scin <= ex4_2s_rslt_latch_scout
    ex4_2s_rslt_latch_scin <= ex4_div_rt_latch_scout[63]
    ex4_div_rt_latch_scin <= cat(ex4_div_rt_latch_scout[62..0], ex3_numer_eq_zero_latch_scout)
    ex4_div_ovf_cond3_latch_scin <= ex2_spr_msr_cm_latch_scout
    ex2_spr_msr_cm_latch_scin <= xersrc_latch_scout[9]
    ex3_numer_eq_zero_latch_scin <= ex4_div_ovf_cond3_latch_scout
    xersrc_latch_scin <= cat(xersrc_latch_scout[8..0], cp_flush_latch_scout)
    cp_flush_latch_scin <= ex2_div_tid_latch_scout
    ex2_div_tid_latch_scin <= ex3_div_tid_latch_scout
    ex3_div_tid_latch_scin <= perf_divrunning_latch_scout
    perf_divrunning_latch_act <= lit(1, width: 1)
    perf_divrunning_latch_scin <= scan_in
    ex2_denom_31_0 <= mux((ex2_div_size_q == lit(1, width: 1)), ex2_divsrc_1[31..0], lit(0, width: 32))
    ex2_denom_63_32 <= mux((ex2_div_size_q == lit(1, width: 1)), ex2_divsrc_1[63..32], ex2_divsrc_1[31..0])
    ex2_denom <= cat(ex2_denom_63_32, ex2_denom_31_0)
    ex2_numer_31_0 <= mux((ex2_div_size_q == lit(1, width: 1)), ex2_divsrc_0[31..0], lit(0, width: 32))
    ex2_numer_63_32 <= mux((ex2_div_size_q == lit(1, width: 1)), ex2_divsrc_0[63..32], ex2_divsrc_0[31..0])
    ex2_numer <= cat(ex2_numer_63_32, ex2_numer_31_0)
    ex3_denom_rot_31_0 <= mux((ex3_div_size_q == lit(1, width: 1)), ex3_denom_q[32..1], lit(0, width: 32))
    ex3_denom_rot_64_32 <= ex3_denom_q[65..33]
    ex3_denom_rot_65_65 <= mux((ex2_div_size_q == lit(1, width: 1)), ex3_denom_q[0], ex3_denom_q[32])
    ex3_denom_rot <= cat(ex3_denom_rot_65_65, ex3_denom_rot_64_32, ex3_denom_rot_31_0)
    ex3_denom_rot2_31_0 <= mux((ex3_div_size_q == lit(1, width: 1)), ex3_denom_q[33..2], lit(0, width: 32))
    ex3_denom_rot2_63_32 <= ex3_denom_q[65..34]
    ex3_denom_rot2_64_64 <= mux((ex2_div_size_q == lit(1, width: 1)), ex3_denom_q[0], ex3_denom_q[32])
    ex3_denom_rot2_65_65 <= mux((ex2_div_size_q == lit(1, width: 1)), ex3_denom_q[1], ex3_denom_q[33])
    ex3_denom_rot2 <= cat(ex3_denom_rot2_65_65, ex3_denom_rot2_64_64, ex3_denom_rot2_63_32, ex3_denom_rot2_31_0)
    ex4_div_rt_31_0 <= mux(((~ex4_div_ovf_q) == lit(1, width: 1)), ex4_div_rt_q[31..0], lit(0, width: 32))
    ex4_div_rt_63_32 <= mux(((~(ex4_div_ovf_q | (~ex4_div_size_q))) == lit(1, width: 1)), ex4_div_rt_q[63..32], lit(0, width: 32))
    ex4_div_rt <= cat(ex4_div_rt_63_32, ex4_div_rt_31_0)
    div_byp_ex4_xer_7_0 <= xersrc_q[7..0]
    div_byp_ex4_xer_8_8 <= mux((ex4_xer_ov_update_q == lit(1, width: 1)), ex4_div_ovf_q, xersrc_q[8])
    div_byp_ex4_xer_9_9 <= mux((ex4_xer_ov_update_q == lit(1, width: 1)), (ex4_div_ovf_q | xersrc_q[9]), xersrc_q[9])
    div_byp_ex4_xer <= cat(div_byp_ex4_xer_9_9, div_byp_ex4_xer_8_8, div_byp_ex4_xer_7_0)
    sov <= cat(
      ex2_div_ctr_latch_scout, ex2_div_val_latch_scout, ex2_div_sign_latch_scout,
      ex2_div_size_latch_scout, ex2_div_extd_latch_scout, ex2_div_recform_latch_scout,
      ex2_xer_ov_update_latch_scout, ex3_div_val_latch_scout, ex3_cycle_act_latch_scout,
      ex3_cycles_latch_scout, ex3_denom_latch_scout, ex3_numer_latch_scout, ex3_PR_sum_latch_scout,
      ex3_PR_carry_latch_scout, ex3_Q_latch_scout, ex3_QM_latch_scout, ex3_oddshift_latch_scout,
      ex3_divrunning_latch_scout, ex4_divrunning_act_latch_scout, ex3_divflush_1d_latch_scout,
      ex4_divflush_2d_latch_scout, ex3_add_rslt_sign_latch_scout, ex3_quotient_correction_latch_scout,
      ex3_dmask_latch_scout, ex3_div_ovf_latch_scout, ex3_xer_ov_update_latch_scout,
      ex3_div_recform_latch_scout, ex3_div_size_latch_scout, ex3_div_sign_latch_scout,
      ex3_div_extd_latch_scout, ex3_2s_rslt_latch_scout, ex3_div_done_latch_scout,
      ex4_div_val_latch_scout, ex4_cycle_watch_latch_scout, ex4_quot_watch_latch_scout,
      ex4_div_ovf_latch_scout, ex4_xer_ov_update_latch_scout, ex4_div_done_latch_scout,
      ex5_div_done_latch_scout, ex4_quotient_latch_scout, ex4_div_recform_latch_scout,
      ex4_div_size_latch_scout, ex4_2s_rslt_latch_scout, ex4_div_rt_latch_scout,
      ex3_numer_eq_zero_latch_scout, ex4_div_ovf_cond3_latch_scout, ex2_spr_msr_cm_latch_scout,
      xersrc_latch_scout, cp_flush_latch_scout, ex2_div_tid_latch_scout, ex3_div_tid_latch_scout,
      perf_divrunning_latch_scout
    )
  end
end
