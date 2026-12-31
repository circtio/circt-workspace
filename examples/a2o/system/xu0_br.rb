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
# //********************************************************************
# //*
# //* TITLE: Branch Unit
# //*
# //* NAME: xu0_br.vhdl
# //*
# //*********************************************************************

# dev/verilog/work/xu0_br.v:41 (fixed configuration)
class Xu0Br < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu0_br"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_br_func_sl_thold_2
  input :pc_br_sg_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out
  input :rv_br_vld
  input :rv_br_ex0_fusion
  input :rv_br_ex0_instr, width: 32
  input :rv_br_ex0_ifar, width: 20
  input :rv_br_ex0_itag, width: 7
  input :rv_br_ex0_t2_p, width: 6
  input :rv_br_ex0_t3_p, width: 6
  input :rv_br_ex0_bta_val
  input :rv_br_ex0_pred_bta, width: 20
  input :rv_br_ex0_pred
  input :rv_br_ex0_ls_ptr, width: 3
  input :rv_br_ex0_gshare, width: 18
  input :rv_br_ex0_bh_update
  input :rv_br_ex0_spec_flush
  input :rv_br_ex1_spec_flush
  input :bp_br_ex2_abort
  input :dec_br_ex0_act
  input :byp_br_ex2_cr1, width: 4
  input :byp_br_ex2_cr2, width: 4
  input :byp_br_ex2_cr3, width: 4
  input :byp_br_ex2_lr1, width: 64
  input :byp_br_ex2_lr2, width: 64
  input :byp_br_ex2_ctr, width: 64
  input :mux_br_ex3_cr, width: 4
  output :br_lr_we
  output :br_lr_wd, width: 64
  output :br_ctr_we
  output :br_ctr_wd, width: 64
  output :br_cr_we
  output :br_cr_wd, width: 4
  output :br_iu_execute_vld
  output :br_iu_itag, width: 7
  output :br_iu_taken
  output :br_iu_bta, width: 62
  output :br_iu_ls_ptr, width: 3
  output :br_iu_ls_data, width: 20
  output :br_iu_ls_update
  output :br_iu_gshare, width: 18
  output :br_iu_perf_events, width: 4
  output :br_iu_redirect
  input :perf_event_en
  input :spr_xesr2, width: 32
  input :spr_msr_cm
  output :br_dec_ex3_execute_vld
  input :iu_br_t0_flush_ifar, width: 42
  input :iu_br_flush

  wire :tiup
  wire :tidn
  wire :ex3_cr1, width: 4
  wire :ex3_cr2, width: 4
  wire :ex3_cr3_branch, width: 4
  wire :ex3_cr3_logical, width: 4
  wire :ex3_ctr, width: 64
  wire :ex3_lr, width: 64
  wire :ex3_cr1_d, width: 4
  wire :ex3_cr2_d, width: 4
  wire :ex3_cr3_d, width: 4
  wire :ex3_ctr_d, width: 64
  wire :ex3_lr1_d, width: 64
  wire :ex3_lr2_d, width: 64
  wire :ex3_cr1_q, width: 4
  wire :ex3_cr2_q, width: 4
  wire :ex3_cr3_q, width: 4
  wire :ex3_ctr_q, width: 64
  wire :ex3_lr1_q, width: 64
  wire :ex3_lr2_q, width: 64
  wire :ex0_vld_d
  wire :ex0_vld_q
  wire :ex1_act
  wire :ex1_vld_d
  wire :ex1_vld_q
  wire :ex1_fusion_d
  wire :ex1_fusion_q
  wire :ex1_instr_d, width: 32
  wire :ex1_instr_q, width: 32
  wire :ex1_ifar_d, width: 20
  wire :ex1_ifar_q, width: 20
  wire :ex1_itag_d, width: 7
  wire :ex1_itag_q, width: 7
  wire :ex1_lr_wa_d, width: 3
  wire :ex1_lr_wa_q, width: 3
  wire :ex1_ctr_wa_d, width: 3
  wire :ex1_ctr_wa_q, width: 3
  wire :ex1_cr_wa_d, width: 5
  wire :ex1_cr_wa_q, width: 5
  wire :ex2_act
  wire :ex2_vld_d
  wire :ex2_vld_q
  wire :ex2_slow_d
  wire :ex2_slow_q
  wire :ex2_fusion_d
  wire :ex2_fusion_q
  wire :ex2_instr_d, width: 32
  wire :ex2_instr_q, width: 32
  wire :ex2_ifar_d, width: 20
  wire :ex2_ifar_q, width: 20
  wire :ex2_itag_d, width: 7
  wire :ex2_itag_q, width: 7
  wire :ex2_lr_wa_d, width: 3
  wire :ex2_lr_wa_q, width: 3
  wire :ex2_ctr_wa_d, width: 3
  wire :ex2_ctr_wa_q, width: 3
  wire :ex2_cr_wa_d, width: 5
  wire :ex2_cr_wa_q, width: 5
  wire :ex3_act
  wire :ex3_vld_d
  wire :ex3_vld_q
  wire :ex3_slow_d
  wire :ex3_slow_q
  wire :ex3_fusion_d
  wire :ex3_fusion_q
  wire :ex3_instr_d, width: 26
  wire :ex3_instr_q, width: 26
  wire :ex3_ifar_d, width: 20
  wire :ex3_ifar_q, width: 20
  wire :ex3_itag_d, width: 7
  wire :ex3_itag_q, width: 7
  wire :ex3_lr_wa_d, width: 3
  wire :ex3_lr_wa_q, width: 3
  wire :ex3_ctr_wa_d, width: 3
  wire :ex3_ctr_wa_q, width: 3
  wire :ex3_cr_wa_d, width: 5
  wire :ex3_cr_wa_q, width: 5
  wire :ex3_is_b_d
  wire :ex3_is_b_q
  wire :ex3_is_bc_d
  wire :ex3_is_bc_q
  wire :ex3_is_bclr_d
  wire :ex3_is_bclr_q
  wire :ex3_is_bcctr_d
  wire :ex3_is_bcctr_q
  wire :ex3_is_bctar_d
  wire :ex3_is_bctar_q
  wire :ex3_is_mcrf_d
  wire :ex3_is_mcrf_q
  wire :ex3_is_crand_d
  wire :ex3_is_crand_q
  wire :ex3_is_crandc_d
  wire :ex3_is_crandc_q
  wire :ex3_is_creqv_d
  wire :ex3_is_creqv_q
  wire :ex3_is_crnand_d
  wire :ex3_is_crnand_q
  wire :ex3_is_crnor_d
  wire :ex3_is_crnor_q
  wire :ex3_is_cror_d
  wire :ex3_is_cror_q
  wire :ex3_is_crorc_d
  wire :ex3_is_crorc_q
  wire :ex3_is_crxor_d
  wire :ex3_is_crxor_q
  wire :br_upper_ifar_d, width: 42
  wire :br_upper_ifar_q, width: 42
  wire :br_upper_ifar_mux, width: 42
  wire :ex4_act
  wire :ex4_vld_d
  wire :ex4_vld_q
  wire :ex4_slow_d
  wire :ex4_slow_q
  wire :ex4_itag_d, width: 7
  wire :ex4_itag_q, width: 7
  wire :ex4_lr_wa_d, width: 3
  wire :ex4_lr_wa_q, width: 3
  wire :ex4_ctr_wa_d, width: 3
  wire :ex4_ctr_wa_q, width: 3
  wire :ex4_cr_wa_d, width: 5
  wire :ex4_cr_wa_q, width: 5
  wire :ex4_taken_d
  wire :ex4_taken_q
  wire :ex4_bta_d, width: 62
  wire :ex4_bta_q, width: 62
  wire :ex4_lr_we_d
  wire :ex4_lr_we_q
  wire :ex4_lr_wd_d, width: 64
  wire :ex4_lr_wd_q, width: 64
  wire :ex4_ctr_we_d
  wire :ex4_ctr_we_q
  wire :ex4_ctr_wd_d, width: 64
  wire :ex4_ctr_wd_q, width: 64
  wire :ex4_cr_we_d
  wire :ex4_cr_we_q
  wire :ex4_cr_wd_d, width: 4
  wire :ex4_cr_wd_q, width: 4
  wire :spr_msr_cm_q
  wire :ex3_bo, width: 5
  wire :ex3_bi, width: 5
  wire :ex3_bd, width: 62
  wire :ex3_aa
  wire :ex3_lk
  wire :ex3_bh, width: 2
  wire :ex3_getNIA
  wire :ex2_bd, width: 62
  wire :ex2_li, width: 62
  wire :ex2_aa
  wire :ex3_ctr_one
  wire :ex3_ctr_one_b
  wire :ex3_cr_bit
  wire :ex3_br_taken
  wire :ex3_bta, width: 62
  wire :ex3_nia, width: 62
  wire :ex2_abs, width: 62
  wire :ex2_ifar, width: 62
  wire :ex2_off, width: 62
  wire :ex2_bta, width: 62
  wire :ex2_nia, width: 62
  wire :ex2_nia_pre, width: 62
  wire :ex3_bta_pre, width: 62
  wire :ex3_bta_d, width: 62
  wire :ex3_bta_q, width: 62
  wire :ex3_nia_d, width: 62
  wire :ex3_nia_q, width: 62
  wire :ex3_bt, width: 5
  wire :ex3_ba, width: 5
  wire :ex3_bb, width: 5
  wire :ex3_cra
  wire :ex3_crb
  wire :ex3_crt
  wire :ex3_crand
  wire :ex3_crandc
  wire :ex3_creqv
  wire :ex3_crnand
  wire :ex3_crnor
  wire :ex3_cror
  wire :ex3_crorc
  wire :ex3_crxor
  wire :ex1_pred_d
  wire :ex1_pred_q
  wire :ex1_bta_val_d
  wire :ex1_bta_val_q
  wire :ex1_pred_bta_d, width: 20
  wire :ex1_pred_bta_q, width: 20
  wire :ex2_pred_d
  wire :ex2_pred_q
  wire :ex2_bta_val_d
  wire :ex2_bta_val_q
  wire :ex2_pred_bta_d, width: 20
  wire :ex2_pred_bta_q, width: 20
  wire :ex3_pred_d
  wire :ex3_pred_q
  wire :ex3_bta_val_d
  wire :ex3_bta_val_q
  wire :ex3_pred_bta_d, width: 20
  wire :ex3_pred_bta_q, width: 20
  wire :ex4_redirect_d
  wire :ex4_redirect_q
  wire :ex3_ls_push
  wire :ex3_ls_pop
  wire :ex3_ls_unpop
  wire :ex3_gshare_shift
  wire :ex1_gshare_d, width: 18
  wire :ex1_gshare_q, width: 18
  wire :ex2_gshare_d, width: 18
  wire :ex2_gshare_q, width: 18
  wire :ex3_gshare_d, width: 18
  wire :ex3_gshare_q, width: 18
  wire :ex4_gshare_d, width: 18
  wire :ex4_gshare_q, width: 18
  wire :ex1_bh_update_d
  wire :ex1_bh_update_q
  wire :ex2_bh_update_d
  wire :ex2_bh_update_q
  wire :ex3_bh_update_d
  wire :ex3_bh_update_q
  wire :ex1_ls_ptr_d, width: 3
  wire :ex1_ls_ptr_q, width: 3
  wire :ex2_ls_ptr_d, width: 3
  wire :ex2_ls_ptr_q, width: 3
  wire :ex3_ls_ptr_d, width: 3
  wire :ex3_ls_ptr_q, width: 3
  wire :ex4_ls_ptr_d, width: 3
  wire :ex4_ls_ptr_q, width: 3
  wire :ex4_ls_data_d, width: 20
  wire :ex4_ls_data_q, width: 20
  wire :ex4_ls_update_d
  wire :ex4_ls_update_q
  wire :ex3_itag_priority
  wire :ex4_itag_saved_d, width: 7
  wire :ex4_itag_saved_q, width: 7
  wire :ex4_itag_saved_val_d
  wire :ex4_itag_saved_val_q
  wire :iu_br_flush_d
  wire :iu_br_flush_q
  wire :iu_br_flush_ifar_d, width: 42
  wire :iu_br_flush_ifar_q, width: 42
  wire :ex0_vld
  wire :ex4_perf_event_d, width: 4
  wire :ex4_perf_event_q, width: 4
  wire :siv, width: 1046
  wire :sov, width: 1046
  wire :func_sl_thold_1
  wire :func_sl_thold_0
  wire :func_sl_thold_0_b
  wire :sg_1
  wire :sg_0
  wire :force_t
  wire :d_mode_dc
  wire :mpw1_dc_b
  wire :mpw2_dc_b
  wire :delay_lclkr_dc
  wire :ex0_vld_latch_scin
  wire :ex0_vld_latch_scout
  wire :iu_br_flush_latch_scin
  wire :iu_br_flush_latch_scout
  wire :xhdl5_thread_regs_0_iu_br_flush_ifar_latch_scin, width: 42
  wire :xhdl5_thread_regs_0_iu_br_flush_ifar_latch_scout, width: 42
  wire :xhdl5_thread_regs_0_iu_br_flush_ifar_latch_dout, width: 42
  wire :xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_scin
  wire :xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_din
  wire :xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_scout
  wire :xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_dout
  wire :xhdl5_thread_regs_0_ex4_itag_saved_latch_scin, width: 7
  wire :xhdl5_thread_regs_0_ex4_itag_saved_latch_scout, width: 7
  wire :xhdl5_thread_regs_0_ex4_itag_saved_latch_dout, width: 7
  wire :ex3_cr1_latch_scin, width: 4
  wire :ex3_cr1_latch_scout, width: 4
  wire :ex3_cr2_latch_scin, width: 4
  wire :ex3_cr2_latch_scout, width: 4
  wire :ex3_cr3_latch_scin, width: 4
  wire :ex3_cr3_latch_scout, width: 4
  wire :ex3_ctr_latch_scin, width: 64
  wire :ex3_ctr_latch_scout, width: 64
  wire :ex3_lr1_latch_scin, width: 64
  wire :ex3_lr1_latch_scout, width: 64
  wire :ex3_lr2_latch_scin, width: 64
  wire :ex3_lr2_latch_scout, width: 64
  wire :ex1_vld_latch_scin
  wire :ex1_vld_latch_scout
  wire :ex1_fusion_latch_scin
  wire :ex1_fusion_latch_scout
  wire :ex1_instr_latch_scin, width: 32
  wire :ex1_instr_latch_scout, width: 32
  wire :ex1_ifar_latch_scin, width: 20
  wire :ex1_ifar_latch_scout, width: 20
  wire :ex1_itag_latch_scin, width: 7
  wire :ex1_itag_latch_scout, width: 7
  wire :ex1_lr_wa_latch_scin, width: 3
  wire :ex1_lr_wa_latch_scout, width: 3
  wire :ex1_ctr_wa_latch_scin, width: 3
  wire :ex1_ctr_wa_latch_scout, width: 3
  wire :ex1_cr_wa_latch_scin, width: 5
  wire :ex1_cr_wa_latch_scout, width: 5
  wire :ex1_pred_latch_scin
  wire :ex1_pred_latch_scout
  wire :ex1_bta_val_latch_scin
  wire :ex1_bta_val_latch_scout
  wire :ex1_pred_bta_latch_scin, width: 20
  wire :ex1_pred_bta_latch_scout, width: 20
  wire :ex1_ls_ptr_latch_scin, width: 3
  wire :ex1_ls_ptr_latch_scout, width: 3
  wire :ex1_bh_update_latch_scin
  wire :ex1_bh_update_latch_scout
  wire :ex1_gshare_latch_scin, width: 18
  wire :ex1_gshare_latch_scout, width: 18
  wire :ex2_vld_latch_scin
  wire :ex2_vld_latch_scout
  wire :ex2_slow_latch_scin
  wire :ex2_slow_latch_scout
  wire :ex2_fusion_latch_scin
  wire :ex2_fusion_latch_scout
  wire :ex2_instr_latch_scin, width: 32
  wire :ex2_instr_latch_scout, width: 32
  wire :ex2_ifar_latch_scin, width: 20
  wire :ex2_ifar_latch_scout, width: 20
  wire :ex2_itag_latch_scin, width: 7
  wire :ex2_itag_latch_scout, width: 7
  wire :ex2_lr_wa_latch_scin, width: 3
  wire :ex2_lr_wa_latch_scout, width: 3
  wire :ex2_ctr_wa_latch_scin, width: 3
  wire :ex2_ctr_wa_latch_scout, width: 3
  wire :ex2_cr_wa_latch_scin, width: 5
  wire :ex2_cr_wa_latch_scout, width: 5
  wire :ex2_pred_latch_scin
  wire :ex2_pred_latch_scout
  wire :ex2_bta_val_latch_scin
  wire :ex2_bta_val_latch_scout
  wire :ex2_pred_bta_latch_scin, width: 20
  wire :ex2_pred_bta_latch_scout, width: 20
  wire :ex2_ls_ptr_latch_scin, width: 3
  wire :ex2_ls_ptr_latch_scout, width: 3
  wire :ex2_bh_update_latch_scin
  wire :ex2_bh_update_latch_scout
  wire :ex2_gshare_latch_scin, width: 18
  wire :ex2_gshare_latch_scout, width: 18
  wire :ex3_vld_latch_scin
  wire :ex3_vld_latch_scout
  wire :ex3_slow_latch_scin
  wire :ex3_slow_latch_scout
  wire :ex3_fusion_latch_scin
  wire :ex3_fusion_latch_scout
  wire :ex3_instr_latch_scin, width: 26
  wire :ex3_instr_latch_scout, width: 26
  wire :ex3_ifar_latch_scin, width: 20
  wire :ex3_ifar_latch_scout, width: 20
  wire :ex3_bta_latch_scin, width: 62
  wire :ex3_bta_latch_scout, width: 62
  wire :ex3_nia_latch_scin, width: 62
  wire :ex3_nia_latch_scout, width: 62
  wire :ex3_itag_latch_scin, width: 7
  wire :ex3_itag_latch_scout, width: 7
  wire :ex3_lr_wa_latch_scin, width: 3
  wire :ex3_lr_wa_latch_scout, width: 3
  wire :ex3_ctr_wa_latch_scin, width: 3
  wire :ex3_ctr_wa_latch_scout, width: 3
  wire :ex3_cr_wa_latch_scin, width: 5
  wire :ex3_cr_wa_latch_scout, width: 5
  wire :ex3_is_b_latch_scin
  wire :ex3_is_b_latch_scout
  wire :ex3_is_bc_latch_scin
  wire :ex3_is_bc_latch_scout
  wire :ex3_is_bclr_latch_scin
  wire :ex3_is_bclr_latch_scout
  wire :ex3_is_bcctr_latch_scin
  wire :ex3_is_bcctr_latch_scout
  wire :ex3_is_bctar_latch_scin
  wire :ex3_is_bctar_latch_scout
  wire :ex3_pred_latch_scin
  wire :ex3_pred_latch_scout
  wire :ex3_bta_val_latch_scin
  wire :ex3_bta_val_latch_scout
  wire :ex3_pred_bta_latch_scin, width: 20
  wire :ex3_pred_bta_latch_scout, width: 20
  wire :ex3_ls_ptr_latch_scin, width: 3
  wire :ex3_ls_ptr_latch_scout, width: 3
  wire :ex3_bh_update_latch_scin
  wire :ex3_bh_update_latch_scout
  wire :ex3_gshare_latch_scin, width: 18
  wire :ex3_gshare_latch_scout, width: 18
  wire :ex3_is_mcrf_latch_scin
  wire :ex3_is_mcrf_latch_scout
  wire :ex3_is_crand_latch_scin
  wire :ex3_is_crand_latch_scout
  wire :ex3_is_crandc_latch_scin
  wire :ex3_is_crandc_latch_scout
  wire :ex3_is_creqv_latch_scin
  wire :ex3_is_creqv_latch_scout
  wire :ex3_is_crnand_latch_scin
  wire :ex3_is_crnand_latch_scout
  wire :ex3_is_crnor_latch_scin
  wire :ex3_is_crnor_latch_scout
  wire :ex3_is_cror_latch_scin
  wire :ex3_is_cror_latch_scout
  wire :ex3_is_crorc_latch_scin
  wire :ex3_is_crorc_latch_scout
  wire :ex3_is_crxor_latch_scin
  wire :ex3_is_crxor_latch_scout
  wire :ex4_vld_latch_scin
  wire :ex4_vld_latch_scout
  wire :ex4_slow_latch_scin
  wire :ex4_slow_latch_scout
  wire :ex4_itag_latch_scin, width: 7
  wire :ex4_itag_latch_scout, width: 7
  wire :ex4_lr_wa_latch_scin, width: 3
  wire :ex4_lr_wa_latch_scout, width: 3
  wire :ex4_ctr_wa_latch_scin, width: 3
  wire :ex4_ctr_wa_latch_scout, width: 3
  wire :ex4_cr_wa_latch_scin, width: 5
  wire :ex4_cr_wa_latch_scout, width: 5
  wire :ex4_taken_latch_scin
  wire :ex4_taken_latch_scout
  wire :ex4_bta_latch_scin, width: 62
  wire :ex4_bta_latch_scout, width: 62
  wire :ex4_gshare_latch_scin, width: 18
  wire :ex4_gshare_latch_scout, width: 18
  wire :ex4_ls_ptr_latch_scin, width: 3
  wire :ex4_ls_ptr_latch_scout, width: 3
  wire :ex4_ls_data_latch_scin, width: 20
  wire :ex4_ls_data_latch_scout, width: 20
  wire :ex4_ls_update_latch_scin
  wire :ex4_ls_update_latch_scout
  wire :ex4_redirect_latch_scin
  wire :ex4_redirect_latch_scout
  wire :ex4_itag_saved_val_latch_scin
  wire :ex4_itag_saved_val_latch_scout
  wire :ex4_lr_we_latch_scin
  wire :ex4_lr_we_latch_scout
  wire :ex4_lr_wd_latch_scin, width: 64
  wire :ex4_lr_wd_latch_scout, width: 64
  wire :ex4_ctr_we_latch_scin
  wire :ex4_ctr_we_latch_scout
  wire :ex4_ctr_wd_latch_scin, width: 64
  wire :ex4_ctr_wd_latch_scout, width: 64
  wire :ex4_cr_we_latch_scin
  wire :ex4_cr_we_latch_scout
  wire :ex4_cr_wd_latch_scin, width: 4
  wire :ex4_cr_wd_latch_scout, width: 4
  wire :ex4_perf_event_scin, width: 4
  wire :ex4_perf_event_scout, width: 4
  wire :spr_msr_cm_latch_scin
  wire :spr_msr_cm_latch_scout
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2
  wire :ex3_bd_13_0, width: 14
  wire :ex3_bd_61_14, width: 48
  wire :ex2_bd_13_0, width: 14
  wire :ex2_bd_61_14, width: 48
  wire :ex2_li_23_0, width: 24
  wire :ex2_li_61_24, width: 38
  wire :ex2_nia_0_0
  wire :ex2_nia_1_1
  wire :ex2_nia_2_2
  wire :ex2_nia_3_3
  wire :ex2_nia_4_4
  wire :ex2_nia_5_5
  wire :ex2_nia_6_6
  wire :ex2_nia_7_7
  wire :ex2_nia_8_8
  wire :ex2_nia_9_9
  wire :ex2_nia_10_10
  wire :ex2_nia_11_11
  wire :ex2_nia_12_12
  wire :ex2_nia_13_13
  wire :ex2_nia_14_14
  wire :ex2_nia_15_15
  wire :ex2_nia_16_16
  wire :ex2_nia_17_17
  wire :ex2_nia_18_18
  wire :ex2_nia_19_19
  wire :ex2_nia_20_20
  wire :ex2_nia_21_21
  wire :ex2_nia_22_22
  wire :ex2_nia_23_23
  wire :ex2_nia_24_24
  wire :ex2_nia_25_25
  wire :ex2_nia_26_26
  wire :ex2_nia_27_27
  wire :ex2_nia_28_28
  wire :ex2_nia_29_29
  wire :ex2_nia_30_30
  wire :ex2_nia_31_31
  wire :ex2_nia_32_32
  wire :ex2_nia_33_33
  wire :ex2_nia_34_34
  wire :ex2_nia_35_35
  wire :ex2_nia_36_36
  wire :ex2_nia_37_37
  wire :ex2_nia_38_38
  wire :ex2_nia_39_39
  wire :ex2_nia_40_40
  wire :ex2_nia_41_41
  wire :ex2_nia_42_42
  wire :ex2_nia_43_43
  wire :ex2_nia_44_44
  wire :ex2_nia_45_45
  wire :ex2_nia_46_46
  wire :ex2_nia_47_47
  wire :ex2_nia_48_48
  wire :ex2_nia_49_49
  wire :ex2_nia_50_50
  wire :ex2_nia_51_51
  wire :ex2_nia_52_52
  wire :ex2_nia_53_53
  wire :ex2_nia_54_54
  wire :ex2_nia_55_55
  wire :ex2_nia_56_56
  wire :ex2_nia_57_57
  wire :ex2_nia_58_58
  wire :ex2_nia_59_59
  wire :ex2_nia_60_60
  wire :ex2_nia_61_61
  wire :ex3_bta_0_0
  wire :ex3_bta_1_1
  wire :ex3_bta_2_2
  wire :ex3_bta_3_3
  wire :ex3_bta_4_4
  wire :ex3_bta_5_5
  wire :ex3_bta_6_6
  wire :ex3_bta_7_7
  wire :ex3_bta_8_8
  wire :ex3_bta_9_9
  wire :ex3_bta_10_10
  wire :ex3_bta_11_11
  wire :ex3_bta_12_12
  wire :ex3_bta_13_13
  wire :ex3_bta_14_14
  wire :ex3_bta_15_15
  wire :ex3_bta_16_16
  wire :ex3_bta_17_17
  wire :ex3_bta_18_18
  wire :ex3_bta_19_19
  wire :ex3_bta_20_20
  wire :ex3_bta_21_21
  wire :ex3_bta_22_22
  wire :ex3_bta_23_23
  wire :ex3_bta_24_24
  wire :ex3_bta_25_25
  wire :ex3_bta_26_26
  wire :ex3_bta_27_27
  wire :ex3_bta_28_28
  wire :ex3_bta_29_29
  wire :ex3_bta_30_30
  wire :ex3_bta_31_31
  wire :ex3_bta_32_32
  wire :ex3_bta_33_33
  wire :ex3_bta_34_34
  wire :ex3_bta_35_35
  wire :ex3_bta_36_36
  wire :ex3_bta_37_37
  wire :ex3_bta_38_38
  wire :ex3_bta_39_39
  wire :ex3_bta_40_40
  wire :ex3_bta_41_41
  wire :ex3_bta_42_42
  wire :ex3_bta_43_43
  wire :ex3_bta_44_44
  wire :ex3_bta_45_45
  wire :ex3_bta_46_46
  wire :ex3_bta_47_47
  wire :ex3_bta_48_48
  wire :ex3_bta_49_49
  wire :ex3_bta_50_50
  wire :ex3_bta_51_51
  wire :ex3_bta_52_52
  wire :ex3_bta_53_53
  wire :ex3_bta_54_54
  wire :ex3_bta_55_55
  wire :ex3_bta_56_56
  wire :ex3_bta_57_57
  wire :ex3_bta_58_58
  wire :ex3_bta_59_59
  wire :ex3_bta_60_60
  wire :ex3_bta_61_61
  wire :ex4_gshare_d_1_0, width: 2
  wire :ex4_gshare_d_7_2, width: 6
  wire :ex4_gshare_d_14_8, width: 7
  wire :ex4_gshare_d_17_15, width: 3
  wire :ex4_cr_wd_d_0_0
  wire :ex4_cr_wd_d_1_1
  wire :ex4_cr_wd_d_2_2
  wire :ex4_cr_wd_d_3_3
  wire :ex4_perf_event_d_0_0
  wire :ex4_perf_event_d_1_1
  wire :ex4_perf_event_d_2_2
  wire :ex4_perf_event_d_3_3

  instance :ex0_vld_latch, TriRlmregP29
  port :vdd => [:ex0_vld_latch, :vd]
  port :gnd => [:ex0_vld_latch, :gd]
  port :clk => [:ex0_vld_latch, :clk]
  port :rst => [:ex0_vld_latch, :rst]
  port :tiup => [:ex0_vld_latch, :act]
  port :force_t => [:ex0_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex0_vld_latch, :thold_b]
  port :d_mode => [:ex0_vld_latch, :d_mode]
  port :sg_0 => [:ex0_vld_latch, :sg]
  port :delay_lclkr => [:ex0_vld_latch, :delay_lclkr]
  port :mpw1_b => [:ex0_vld_latch, :mpw1_b]
  port :mpw2_b => [:ex0_vld_latch, :mpw2_b]
  port :ex0_vld_latch_scin => [:ex0_vld_latch, :scin]
  port :ex0_vld_d => [:ex0_vld_latch, :din]
  port [:ex0_vld_latch, :scout] => :ex0_vld_latch_scout
  port [:ex0_vld_latch, :dout] => :ex0_vld_q

  instance :iu_br_flush_latch, TriRlmregP29
  port :vdd => [:iu_br_flush_latch, :vd]
  port :gnd => [:iu_br_flush_latch, :gd]
  port :clk => [:iu_br_flush_latch, :clk]
  port :rst => [:iu_br_flush_latch, :rst]
  port :tiup => [:iu_br_flush_latch, :act]
  port :force_t => [:iu_br_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_br_flush_latch, :thold_b]
  port :d_mode => [:iu_br_flush_latch, :d_mode]
  port :sg_0 => [:iu_br_flush_latch, :sg]
  port :delay_lclkr => [:iu_br_flush_latch, :delay_lclkr]
  port :mpw1_b => [:iu_br_flush_latch, :mpw1_b]
  port :mpw2_b => [:iu_br_flush_latch, :mpw2_b]
  port :iu_br_flush_latch_scin => [:iu_br_flush_latch, :scin]
  port :iu_br_flush_d => [:iu_br_flush_latch, :din]
  port [:iu_br_flush_latch, :scout] => :iu_br_flush_latch_scout
  port [:iu_br_flush_latch, :dout] => :iu_br_flush_q

  instance :xhdl5_thread_regs_0_iu_br_flush_ifar_latch, TriRlmregP50
  port :vdd => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :rst]
  port :iu_br_flush => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :thold_b]
  port :d_mode => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :sg]
  port :delay_lclkr => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :mpw1_b]
  port :mpw2_b => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_iu_br_flush_ifar_latch_scin => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :scin]
  port :iu_br_flush_ifar_d => [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :scout] => :xhdl5_thread_regs_0_iu_br_flush_ifar_latch_scout
  port [:xhdl5_thread_regs_0_iu_br_flush_ifar_latch, :dout] => :xhdl5_thread_regs_0_iu_br_flush_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, TriRlmlatchP
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, TriRlmlatchP136
  port :vdd => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :rst]
  port :iu_br_flush_q => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :thold_b]
  port :d_mode_dc => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :sg]
  port :delay_lclkr_dc => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_scin => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :scin]
  port :xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_din => [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :din]
  port [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :scout] => :xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_scout
  port [:xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch, :dout] => :xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_dout

  instance :xhdl5_thread_regs_0_ex4_itag_saved_latch, TriRlmregP31
  port :vdd => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :vd]
  port :gnd => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :gd]
  port :clk => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :clk]
  port :rst => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :rst]
  port :tiup => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :act]
  port :force_t => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :thold_b]
  port :d_mode => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :d_mode]
  port :sg_0 => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :sg]
  port :delay_lclkr => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :delay_lclkr]
  port :mpw1_b => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :mpw1_b]
  port :mpw2_b => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :mpw2_b]
  port :xhdl5_thread_regs_0_ex4_itag_saved_latch_scin => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :scin]
  port :ex4_itag_saved_d => [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :din]
  port [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :scout] => :xhdl5_thread_regs_0_ex4_itag_saved_latch_scout
  port [:xhdl5_thread_regs_0_ex4_itag_saved_latch, :dout] => :xhdl5_thread_regs_0_ex4_itag_saved_latch_dout

  instance :ex3_cr1_latch, TriRlmregP14
  port :vdd => [:ex3_cr1_latch, :vd]
  port :gnd => [:ex3_cr1_latch, :gd]
  port :clk => [:ex3_cr1_latch, :clk]
  port :rst => [:ex3_cr1_latch, :rst]
  port :ex3_act => [:ex3_cr1_latch, :act]
  port :force_t => [:ex3_cr1_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_cr1_latch, :thold_b]
  port :d_mode => [:ex3_cr1_latch, :d_mode]
  port :sg_0 => [:ex3_cr1_latch, :sg]
  port :delay_lclkr => [:ex3_cr1_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_cr1_latch, :mpw1_b]
  port :mpw2_b => [:ex3_cr1_latch, :mpw2_b]
  port :ex3_cr1_latch_scin => [:ex3_cr1_latch, :scin]
  port :ex3_cr1_d => [:ex3_cr1_latch, :din]
  port [:ex3_cr1_latch, :scout] => :ex3_cr1_latch_scout
  port [:ex3_cr1_latch, :dout] => :ex3_cr1_q

  instance :ex3_cr2_latch, TriRlmregP14
  port :vdd => [:ex3_cr2_latch, :vd]
  port :gnd => [:ex3_cr2_latch, :gd]
  port :clk => [:ex3_cr2_latch, :clk]
  port :rst => [:ex3_cr2_latch, :rst]
  port :ex3_act => [:ex3_cr2_latch, :act]
  port :force_t => [:ex3_cr2_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_cr2_latch, :thold_b]
  port :d_mode => [:ex3_cr2_latch, :d_mode]
  port :sg_0 => [:ex3_cr2_latch, :sg]
  port :delay_lclkr => [:ex3_cr2_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_cr2_latch, :mpw1_b]
  port :mpw2_b => [:ex3_cr2_latch, :mpw2_b]
  port :ex3_cr2_latch_scin => [:ex3_cr2_latch, :scin]
  port :ex3_cr2_d => [:ex3_cr2_latch, :din]
  port [:ex3_cr2_latch, :scout] => :ex3_cr2_latch_scout
  port [:ex3_cr2_latch, :dout] => :ex3_cr2_q

  instance :ex3_cr3_latch, TriRlmregP14
  port :vdd => [:ex3_cr3_latch, :vd]
  port :gnd => [:ex3_cr3_latch, :gd]
  port :clk => [:ex3_cr3_latch, :clk]
  port :rst => [:ex3_cr3_latch, :rst]
  port :ex3_act => [:ex3_cr3_latch, :act]
  port :force_t => [:ex3_cr3_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_cr3_latch, :thold_b]
  port :d_mode => [:ex3_cr3_latch, :d_mode]
  port :sg_0 => [:ex3_cr3_latch, :sg]
  port :delay_lclkr => [:ex3_cr3_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_cr3_latch, :mpw1_b]
  port :mpw2_b => [:ex3_cr3_latch, :mpw2_b]
  port :ex3_cr3_latch_scin => [:ex3_cr3_latch, :scin]
  port :ex3_cr3_d => [:ex3_cr3_latch, :din]
  port [:ex3_cr3_latch, :scout] => :ex3_cr3_latch_scout
  port [:ex3_cr3_latch, :dout] => :ex3_cr3_q

  instance :ex3_ctr_latch, TriRlmregP
  port :vdd => [:ex3_ctr_latch, :vd]
  port :gnd => [:ex3_ctr_latch, :gd]
  port :clk => [:ex3_ctr_latch, :clk]
  port :rst => [:ex3_ctr_latch, :rst]
  port :ex3_act => [:ex3_ctr_latch, :act]
  port :force_t => [:ex3_ctr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_ctr_latch, :thold_b]
  port :d_mode => [:ex3_ctr_latch, :d_mode]
  port :sg_0 => [:ex3_ctr_latch, :sg]
  port :delay_lclkr => [:ex3_ctr_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_ctr_latch, :mpw1_b]
  port :mpw2_b => [:ex3_ctr_latch, :mpw2_b]
  port :ex3_ctr_latch_scin => [:ex3_ctr_latch, :scin]
  port :ex3_ctr_d => [:ex3_ctr_latch, :din]
  port [:ex3_ctr_latch, :scout] => :ex3_ctr_latch_scout
  port [:ex3_ctr_latch, :dout] => :ex3_ctr_q

  instance :ex3_lr1_latch, TriRlmregP
  port :vdd => [:ex3_lr1_latch, :vd]
  port :gnd => [:ex3_lr1_latch, :gd]
  port :clk => [:ex3_lr1_latch, :clk]
  port :rst => [:ex3_lr1_latch, :rst]
  port :ex3_act => [:ex3_lr1_latch, :act]
  port :force_t => [:ex3_lr1_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_lr1_latch, :thold_b]
  port :d_mode => [:ex3_lr1_latch, :d_mode]
  port :sg_0 => [:ex3_lr1_latch, :sg]
  port :delay_lclkr => [:ex3_lr1_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_lr1_latch, :mpw1_b]
  port :mpw2_b => [:ex3_lr1_latch, :mpw2_b]
  port :ex3_lr1_latch_scin => [:ex3_lr1_latch, :scin]
  port :ex3_lr1_d => [:ex3_lr1_latch, :din]
  port [:ex3_lr1_latch, :scout] => :ex3_lr1_latch_scout
  port [:ex3_lr1_latch, :dout] => :ex3_lr1_q

  instance :ex3_lr2_latch, TriRlmregP
  port :vdd => [:ex3_lr2_latch, :vd]
  port :gnd => [:ex3_lr2_latch, :gd]
  port :clk => [:ex3_lr2_latch, :clk]
  port :rst => [:ex3_lr2_latch, :rst]
  port :ex3_act => [:ex3_lr2_latch, :act]
  port :force_t => [:ex3_lr2_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_lr2_latch, :thold_b]
  port :d_mode => [:ex3_lr2_latch, :d_mode]
  port :sg_0 => [:ex3_lr2_latch, :sg]
  port :delay_lclkr => [:ex3_lr2_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_lr2_latch, :mpw1_b]
  port :mpw2_b => [:ex3_lr2_latch, :mpw2_b]
  port :ex3_lr2_latch_scin => [:ex3_lr2_latch, :scin]
  port :ex3_lr2_d => [:ex3_lr2_latch, :din]
  port [:ex3_lr2_latch, :scout] => :ex3_lr2_latch_scout
  port [:ex3_lr2_latch, :dout] => :ex3_lr2_q

  instance :ex1_vld_latch, TriRlmregP29
  port :vdd => [:ex1_vld_latch, :vd]
  port :gnd => [:ex1_vld_latch, :gd]
  port :clk => [:ex1_vld_latch, :clk]
  port :rst => [:ex1_vld_latch, :rst]
  port :tiup => [:ex1_vld_latch, :act]
  port :force_t => [:ex1_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_vld_latch, :thold_b]
  port :d_mode => [:ex1_vld_latch, :d_mode]
  port :sg_0 => [:ex1_vld_latch, :sg]
  port :delay_lclkr => [:ex1_vld_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_vld_latch, :mpw1_b]
  port :mpw2_b => [:ex1_vld_latch, :mpw2_b]
  port :ex1_vld_latch_scin => [:ex1_vld_latch, :scin]
  port :ex1_vld_d => [:ex1_vld_latch, :din]
  port [:ex1_vld_latch, :scout] => :ex1_vld_latch_scout
  port [:ex1_vld_latch, :dout] => :ex1_vld_q

  instance :ex1_fusion_latch, TriRlmlatchP
  port :vdd => [:ex1_fusion_latch, :vd]
  port :gnd => [:ex1_fusion_latch, :gd]
  port :clk => [:ex1_fusion_latch, :clk]
  port :rst => [:ex1_fusion_latch, :rst]
  port :ex1_act => [:ex1_fusion_latch, :act]
  port :force_t => [:ex1_fusion_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_fusion_latch, :thold_b]
  port :d_mode => [:ex1_fusion_latch, :d_mode]
  port :sg_0 => [:ex1_fusion_latch, :sg]
  port :delay_lclkr => [:ex1_fusion_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_fusion_latch, :mpw1_b]
  port :mpw2_b => [:ex1_fusion_latch, :mpw2_b]
  port :ex1_fusion_latch_scin => [:ex1_fusion_latch, :scin]
  port :ex1_fusion_d => [:ex1_fusion_latch, :din]
  port [:ex1_fusion_latch, :scout] => :ex1_fusion_latch_scout
  port [:ex1_fusion_latch, :dout] => :ex1_fusion_q

  instance :ex1_instr_latch, TriRlmregP26
  port :vdd => [:ex1_instr_latch, :vd]
  port :gnd => [:ex1_instr_latch, :gd]
  port :clk => [:ex1_instr_latch, :clk]
  port :rst => [:ex1_instr_latch, :rst]
  port :ex1_act => [:ex1_instr_latch, :act]
  port :force_t => [:ex1_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_instr_latch, :thold_b]
  port :d_mode => [:ex1_instr_latch, :d_mode]
  port :sg_0 => [:ex1_instr_latch, :sg]
  port :delay_lclkr => [:ex1_instr_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_instr_latch, :mpw1_b]
  port :mpw2_b => [:ex1_instr_latch, :mpw2_b]
  port :ex1_instr_latch_scin => [:ex1_instr_latch, :scin]
  port :ex1_instr_d => [:ex1_instr_latch, :din]
  port [:ex1_instr_latch, :scout] => :ex1_instr_latch_scout
  port [:ex1_instr_latch, :dout] => :ex1_instr_q

  instance :ex1_ifar_latch, TriRlmregP30
  port :vdd => [:ex1_ifar_latch, :vd]
  port :gnd => [:ex1_ifar_latch, :gd]
  port :clk => [:ex1_ifar_latch, :clk]
  port :rst => [:ex1_ifar_latch, :rst]
  port :ex1_act => [:ex1_ifar_latch, :act]
  port :force_t => [:ex1_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ifar_latch, :thold_b]
  port :d_mode => [:ex1_ifar_latch, :d_mode]
  port :sg_0 => [:ex1_ifar_latch, :sg]
  port :delay_lclkr => [:ex1_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_ifar_latch, :mpw1_b]
  port :mpw2_b => [:ex1_ifar_latch, :mpw2_b]
  port :ex1_ifar_latch_scin => [:ex1_ifar_latch, :scin]
  port :ex1_ifar_d => [:ex1_ifar_latch, :din]
  port [:ex1_ifar_latch, :scout] => :ex1_ifar_latch_scout
  port [:ex1_ifar_latch, :dout] => :ex1_ifar_q

  instance :ex1_itag_latch, TriRlmregP31
  port :vdd => [:ex1_itag_latch, :vd]
  port :gnd => [:ex1_itag_latch, :gd]
  port :clk => [:ex1_itag_latch, :clk]
  port :rst => [:ex1_itag_latch, :rst]
  port :ex1_act => [:ex1_itag_latch, :act]
  port :force_t => [:ex1_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_itag_latch, :thold_b]
  port :d_mode => [:ex1_itag_latch, :d_mode]
  port :sg_0 => [:ex1_itag_latch, :sg]
  port :delay_lclkr => [:ex1_itag_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_itag_latch, :mpw1_b]
  port :mpw2_b => [:ex1_itag_latch, :mpw2_b]
  port :ex1_itag_latch_scin => [:ex1_itag_latch, :scin]
  port :ex1_itag_d => [:ex1_itag_latch, :din]
  port [:ex1_itag_latch, :scout] => :ex1_itag_latch_scout
  port [:ex1_itag_latch, :dout] => :ex1_itag_q

  instance :ex1_lr_wa_latch, TriRlmregP22
  port :vdd => [:ex1_lr_wa_latch, :vd]
  port :gnd => [:ex1_lr_wa_latch, :gd]
  port :clk => [:ex1_lr_wa_latch, :clk]
  port :rst => [:ex1_lr_wa_latch, :rst]
  port :ex1_act => [:ex1_lr_wa_latch, :act]
  port :force_t => [:ex1_lr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_lr_wa_latch, :thold_b]
  port :d_mode => [:ex1_lr_wa_latch, :d_mode]
  port :sg_0 => [:ex1_lr_wa_latch, :sg]
  port :delay_lclkr => [:ex1_lr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_lr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex1_lr_wa_latch, :mpw2_b]
  port :ex1_lr_wa_latch_scin => [:ex1_lr_wa_latch, :scin]
  port :ex1_lr_wa_d => [:ex1_lr_wa_latch, :din]
  port [:ex1_lr_wa_latch, :scout] => :ex1_lr_wa_latch_scout
  port [:ex1_lr_wa_latch, :dout] => :ex1_lr_wa_q

  instance :ex1_ctr_wa_latch, TriRlmregP22
  port :vdd => [:ex1_ctr_wa_latch, :vd]
  port :gnd => [:ex1_ctr_wa_latch, :gd]
  port :clk => [:ex1_ctr_wa_latch, :clk]
  port :rst => [:ex1_ctr_wa_latch, :rst]
  port :ex1_act => [:ex1_ctr_wa_latch, :act]
  port :force_t => [:ex1_ctr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ctr_wa_latch, :thold_b]
  port :d_mode => [:ex1_ctr_wa_latch, :d_mode]
  port :sg_0 => [:ex1_ctr_wa_latch, :sg]
  port :delay_lclkr => [:ex1_ctr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_ctr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex1_ctr_wa_latch, :mpw2_b]
  port :ex1_ctr_wa_latch_scin => [:ex1_ctr_wa_latch, :scin]
  port :ex1_ctr_wa_d => [:ex1_ctr_wa_latch, :din]
  port [:ex1_ctr_wa_latch, :scout] => :ex1_ctr_wa_latch_scout
  port [:ex1_ctr_wa_latch, :dout] => :ex1_ctr_wa_q

  instance :ex1_cr_wa_latch, TriRlmregP19
  port :vdd => [:ex1_cr_wa_latch, :vd]
  port :gnd => [:ex1_cr_wa_latch, :gd]
  port :clk => [:ex1_cr_wa_latch, :clk]
  port :rst => [:ex1_cr_wa_latch, :rst]
  port :ex1_act => [:ex1_cr_wa_latch, :act]
  port :force_t => [:ex1_cr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_cr_wa_latch, :thold_b]
  port :d_mode => [:ex1_cr_wa_latch, :d_mode]
  port :sg_0 => [:ex1_cr_wa_latch, :sg]
  port :delay_lclkr => [:ex1_cr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_cr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex1_cr_wa_latch, :mpw2_b]
  port :ex1_cr_wa_latch_scin => [:ex1_cr_wa_latch, :scin]
  port :ex1_cr_wa_d => [:ex1_cr_wa_latch, :din]
  port [:ex1_cr_wa_latch, :scout] => :ex1_cr_wa_latch_scout
  port [:ex1_cr_wa_latch, :dout] => :ex1_cr_wa_q

  instance :ex1_pred_latch, TriRlmlatchP
  port :vdd => [:ex1_pred_latch, :vd]
  port :gnd => [:ex1_pred_latch, :gd]
  port :clk => [:ex1_pred_latch, :clk]
  port :rst => [:ex1_pred_latch, :rst]
  port :ex1_act => [:ex1_pred_latch, :act]
  port :force_t => [:ex1_pred_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_pred_latch, :thold_b]
  port :d_mode => [:ex1_pred_latch, :d_mode]
  port :sg_0 => [:ex1_pred_latch, :sg]
  port :delay_lclkr => [:ex1_pred_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_pred_latch, :mpw1_b]
  port :mpw2_b => [:ex1_pred_latch, :mpw2_b]
  port :ex1_pred_latch_scin => [:ex1_pred_latch, :scin]
  port :ex1_pred_d => [:ex1_pred_latch, :din]
  port [:ex1_pred_latch, :scout] => :ex1_pred_latch_scout
  port [:ex1_pred_latch, :dout] => :ex1_pred_q

  instance :ex1_bta_val_latch, TriRlmlatchP
  port :vdd => [:ex1_bta_val_latch, :vd]
  port :gnd => [:ex1_bta_val_latch, :gd]
  port :clk => [:ex1_bta_val_latch, :clk]
  port :rst => [:ex1_bta_val_latch, :rst]
  port :ex1_act => [:ex1_bta_val_latch, :act]
  port :force_t => [:ex1_bta_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_bta_val_latch, :thold_b]
  port :d_mode => [:ex1_bta_val_latch, :d_mode]
  port :sg_0 => [:ex1_bta_val_latch, :sg]
  port :delay_lclkr => [:ex1_bta_val_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_bta_val_latch, :mpw1_b]
  port :mpw2_b => [:ex1_bta_val_latch, :mpw2_b]
  port :ex1_bta_val_latch_scin => [:ex1_bta_val_latch, :scin]
  port :ex1_bta_val_d => [:ex1_bta_val_latch, :din]
  port [:ex1_bta_val_latch, :scout] => :ex1_bta_val_latch_scout
  port [:ex1_bta_val_latch, :dout] => :ex1_bta_val_q

  instance :ex1_pred_bta_latch, TriRlmregP30
  port :vdd => [:ex1_pred_bta_latch, :vd]
  port :gnd => [:ex1_pred_bta_latch, :gd]
  port :clk => [:ex1_pred_bta_latch, :clk]
  port :rst => [:ex1_pred_bta_latch, :rst]
  port :ex1_act => [:ex1_pred_bta_latch, :act]
  port :force_t => [:ex1_pred_bta_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_pred_bta_latch, :thold_b]
  port :d_mode => [:ex1_pred_bta_latch, :d_mode]
  port :sg_0 => [:ex1_pred_bta_latch, :sg]
  port :delay_lclkr => [:ex1_pred_bta_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_pred_bta_latch, :mpw1_b]
  port :mpw2_b => [:ex1_pred_bta_latch, :mpw2_b]
  port :ex1_pred_bta_latch_scin => [:ex1_pred_bta_latch, :scin]
  port :ex1_pred_bta_d => [:ex1_pred_bta_latch, :din]
  port [:ex1_pred_bta_latch, :scout] => :ex1_pred_bta_latch_scout
  port [:ex1_pred_bta_latch, :dout] => :ex1_pred_bta_q

  instance :ex1_ls_ptr_latch, TriRlmregP22
  port :vdd => [:ex1_ls_ptr_latch, :vd]
  port :gnd => [:ex1_ls_ptr_latch, :gd]
  port :clk => [:ex1_ls_ptr_latch, :clk]
  port :rst => [:ex1_ls_ptr_latch, :rst]
  port :ex1_act => [:ex1_ls_ptr_latch, :act]
  port :force_t => [:ex1_ls_ptr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ls_ptr_latch, :thold_b]
  port :d_mode => [:ex1_ls_ptr_latch, :d_mode]
  port :sg_0 => [:ex1_ls_ptr_latch, :sg]
  port :delay_lclkr => [:ex1_ls_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_ls_ptr_latch, :mpw1_b]
  port :mpw2_b => [:ex1_ls_ptr_latch, :mpw2_b]
  port :ex1_ls_ptr_latch_scin => [:ex1_ls_ptr_latch, :scin]
  port :ex1_ls_ptr_d => [:ex1_ls_ptr_latch, :din]
  port [:ex1_ls_ptr_latch, :scout] => :ex1_ls_ptr_latch_scout
  port [:ex1_ls_ptr_latch, :dout] => :ex1_ls_ptr_q

  instance :ex1_bh_update_latch, TriRlmlatchP
  port :vdd => [:ex1_bh_update_latch, :vd]
  port :gnd => [:ex1_bh_update_latch, :gd]
  port :clk => [:ex1_bh_update_latch, :clk]
  port :rst => [:ex1_bh_update_latch, :rst]
  port :ex1_act => [:ex1_bh_update_latch, :act]
  port :force_t => [:ex1_bh_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_bh_update_latch, :thold_b]
  port :d_mode => [:ex1_bh_update_latch, :d_mode]
  port :sg_0 => [:ex1_bh_update_latch, :sg]
  port :delay_lclkr => [:ex1_bh_update_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_bh_update_latch, :mpw1_b]
  port :mpw2_b => [:ex1_bh_update_latch, :mpw2_b]
  port :ex1_bh_update_latch_scin => [:ex1_bh_update_latch, :scin]
  port :ex1_bh_update_d => [:ex1_bh_update_latch, :din]
  port [:ex1_bh_update_latch, :scout] => :ex1_bh_update_latch_scout
  port [:ex1_bh_update_latch, :dout] => :ex1_bh_update_q

  instance :ex1_gshare_latch, TriRlmregP120
  port :vdd => [:ex1_gshare_latch, :vd]
  port :gnd => [:ex1_gshare_latch, :gd]
  port :clk => [:ex1_gshare_latch, :clk]
  port :rst => [:ex1_gshare_latch, :rst]
  port :ex1_act => [:ex1_gshare_latch, :act]
  port :force_t => [:ex1_gshare_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_gshare_latch, :thold_b]
  port :d_mode => [:ex1_gshare_latch, :d_mode]
  port :sg_0 => [:ex1_gshare_latch, :sg]
  port :delay_lclkr => [:ex1_gshare_latch, :delay_lclkr]
  port :mpw1_b => [:ex1_gshare_latch, :mpw1_b]
  port :mpw2_b => [:ex1_gshare_latch, :mpw2_b]
  port :ex1_gshare_latch_scin => [:ex1_gshare_latch, :scin]
  port :ex1_gshare_d => [:ex1_gshare_latch, :din]
  port [:ex1_gshare_latch, :scout] => :ex1_gshare_latch_scout
  port [:ex1_gshare_latch, :dout] => :ex1_gshare_q

  instance :ex2_vld_latch, TriRlmregP29
  port :vdd => [:ex2_vld_latch, :vd]
  port :gnd => [:ex2_vld_latch, :gd]
  port :clk => [:ex2_vld_latch, :clk]
  port :rst => [:ex2_vld_latch, :rst]
  port :tiup => [:ex2_vld_latch, :act]
  port :force_t => [:ex2_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_vld_latch, :thold_b]
  port :d_mode => [:ex2_vld_latch, :d_mode]
  port :sg_0 => [:ex2_vld_latch, :sg]
  port :delay_lclkr => [:ex2_vld_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_vld_latch, :mpw1_b]
  port :mpw2_b => [:ex2_vld_latch, :mpw2_b]
  port :ex2_vld_latch_scin => [:ex2_vld_latch, :scin]
  port :ex2_vld_d => [:ex2_vld_latch, :din]
  port [:ex2_vld_latch, :scout] => :ex2_vld_latch_scout
  port [:ex2_vld_latch, :dout] => :ex2_vld_q

  instance :ex2_slow_latch, TriRlmlatchP
  port :vdd => [:ex2_slow_latch, :vd]
  port :gnd => [:ex2_slow_latch, :gd]
  port :clk => [:ex2_slow_latch, :clk]
  port :rst => [:ex2_slow_latch, :rst]
  port :ex2_act => [:ex2_slow_latch, :act]
  port :force_t => [:ex2_slow_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_slow_latch, :thold_b]
  port :d_mode => [:ex2_slow_latch, :d_mode]
  port :sg_0 => [:ex2_slow_latch, :sg]
  port :delay_lclkr => [:ex2_slow_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_slow_latch, :mpw1_b]
  port :mpw2_b => [:ex2_slow_latch, :mpw2_b]
  port :ex2_slow_latch_scin => [:ex2_slow_latch, :scin]
  port :ex2_slow_d => [:ex2_slow_latch, :din]
  port [:ex2_slow_latch, :scout] => :ex2_slow_latch_scout
  port [:ex2_slow_latch, :dout] => :ex2_slow_q

  instance :ex2_fusion_latch, TriRlmlatchP
  port :vdd => [:ex2_fusion_latch, :vd]
  port :gnd => [:ex2_fusion_latch, :gd]
  port :clk => [:ex2_fusion_latch, :clk]
  port :rst => [:ex2_fusion_latch, :rst]
  port :ex2_act => [:ex2_fusion_latch, :act]
  port :force_t => [:ex2_fusion_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_fusion_latch, :thold_b]
  port :d_mode => [:ex2_fusion_latch, :d_mode]
  port :sg_0 => [:ex2_fusion_latch, :sg]
  port :delay_lclkr => [:ex2_fusion_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_fusion_latch, :mpw1_b]
  port :mpw2_b => [:ex2_fusion_latch, :mpw2_b]
  port :ex2_fusion_latch_scin => [:ex2_fusion_latch, :scin]
  port :ex2_fusion_d => [:ex2_fusion_latch, :din]
  port [:ex2_fusion_latch, :scout] => :ex2_fusion_latch_scout
  port [:ex2_fusion_latch, :dout] => :ex2_fusion_q

  instance :ex2_instr_latch, TriRlmregP26
  port :vdd => [:ex2_instr_latch, :vd]
  port :gnd => [:ex2_instr_latch, :gd]
  port :clk => [:ex2_instr_latch, :clk]
  port :rst => [:ex2_instr_latch, :rst]
  port :ex2_act => [:ex2_instr_latch, :act]
  port :force_t => [:ex2_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_instr_latch, :thold_b]
  port :d_mode => [:ex2_instr_latch, :d_mode]
  port :sg_0 => [:ex2_instr_latch, :sg]
  port :delay_lclkr => [:ex2_instr_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_instr_latch, :mpw1_b]
  port :mpw2_b => [:ex2_instr_latch, :mpw2_b]
  port :ex2_instr_latch_scin => [:ex2_instr_latch, :scin]
  port :ex2_instr_d => [:ex2_instr_latch, :din]
  port [:ex2_instr_latch, :scout] => :ex2_instr_latch_scout
  port [:ex2_instr_latch, :dout] => :ex2_instr_q

  instance :ex2_ifar_latch, TriRlmregP30
  port :vdd => [:ex2_ifar_latch, :vd]
  port :gnd => [:ex2_ifar_latch, :gd]
  port :clk => [:ex2_ifar_latch, :clk]
  port :rst => [:ex2_ifar_latch, :rst]
  port :ex2_act => [:ex2_ifar_latch, :act]
  port :force_t => [:ex2_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ifar_latch, :thold_b]
  port :d_mode => [:ex2_ifar_latch, :d_mode]
  port :sg_0 => [:ex2_ifar_latch, :sg]
  port :delay_lclkr => [:ex2_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_ifar_latch, :mpw1_b]
  port :mpw2_b => [:ex2_ifar_latch, :mpw2_b]
  port :ex2_ifar_latch_scin => [:ex2_ifar_latch, :scin]
  port :ex2_ifar_d => [:ex2_ifar_latch, :din]
  port [:ex2_ifar_latch, :scout] => :ex2_ifar_latch_scout
  port [:ex2_ifar_latch, :dout] => :ex2_ifar_q

  instance :ex2_itag_latch, TriRlmregP31
  port :vdd => [:ex2_itag_latch, :vd]
  port :gnd => [:ex2_itag_latch, :gd]
  port :clk => [:ex2_itag_latch, :clk]
  port :rst => [:ex2_itag_latch, :rst]
  port :ex2_act => [:ex2_itag_latch, :act]
  port :force_t => [:ex2_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_itag_latch, :thold_b]
  port :d_mode => [:ex2_itag_latch, :d_mode]
  port :sg_0 => [:ex2_itag_latch, :sg]
  port :delay_lclkr => [:ex2_itag_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_itag_latch, :mpw1_b]
  port :mpw2_b => [:ex2_itag_latch, :mpw2_b]
  port :ex2_itag_latch_scin => [:ex2_itag_latch, :scin]
  port :ex2_itag_d => [:ex2_itag_latch, :din]
  port [:ex2_itag_latch, :scout] => :ex2_itag_latch_scout
  port [:ex2_itag_latch, :dout] => :ex2_itag_q

  instance :ex2_lr_wa_latch, TriRlmregP22
  port :vdd => [:ex2_lr_wa_latch, :vd]
  port :gnd => [:ex2_lr_wa_latch, :gd]
  port :clk => [:ex2_lr_wa_latch, :clk]
  port :rst => [:ex2_lr_wa_latch, :rst]
  port :ex2_act => [:ex2_lr_wa_latch, :act]
  port :force_t => [:ex2_lr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_lr_wa_latch, :thold_b]
  port :d_mode => [:ex2_lr_wa_latch, :d_mode]
  port :sg_0 => [:ex2_lr_wa_latch, :sg]
  port :delay_lclkr => [:ex2_lr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_lr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex2_lr_wa_latch, :mpw2_b]
  port :ex2_lr_wa_latch_scin => [:ex2_lr_wa_latch, :scin]
  port :ex2_lr_wa_d => [:ex2_lr_wa_latch, :din]
  port [:ex2_lr_wa_latch, :scout] => :ex2_lr_wa_latch_scout
  port [:ex2_lr_wa_latch, :dout] => :ex2_lr_wa_q

  instance :ex2_ctr_wa_latch, TriRlmregP22
  port :vdd => [:ex2_ctr_wa_latch, :vd]
  port :gnd => [:ex2_ctr_wa_latch, :gd]
  port :clk => [:ex2_ctr_wa_latch, :clk]
  port :rst => [:ex2_ctr_wa_latch, :rst]
  port :ex2_act => [:ex2_ctr_wa_latch, :act]
  port :force_t => [:ex2_ctr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ctr_wa_latch, :thold_b]
  port :d_mode => [:ex2_ctr_wa_latch, :d_mode]
  port :sg_0 => [:ex2_ctr_wa_latch, :sg]
  port :delay_lclkr => [:ex2_ctr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_ctr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex2_ctr_wa_latch, :mpw2_b]
  port :ex2_ctr_wa_latch_scin => [:ex2_ctr_wa_latch, :scin]
  port :ex2_ctr_wa_d => [:ex2_ctr_wa_latch, :din]
  port [:ex2_ctr_wa_latch, :scout] => :ex2_ctr_wa_latch_scout
  port [:ex2_ctr_wa_latch, :dout] => :ex2_ctr_wa_q

  instance :ex2_cr_wa_latch, TriRlmregP19
  port :vdd => [:ex2_cr_wa_latch, :vd]
  port :gnd => [:ex2_cr_wa_latch, :gd]
  port :clk => [:ex2_cr_wa_latch, :clk]
  port :rst => [:ex2_cr_wa_latch, :rst]
  port :ex2_act => [:ex2_cr_wa_latch, :act]
  port :force_t => [:ex2_cr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_cr_wa_latch, :thold_b]
  port :d_mode => [:ex2_cr_wa_latch, :d_mode]
  port :sg_0 => [:ex2_cr_wa_latch, :sg]
  port :delay_lclkr => [:ex2_cr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_cr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex2_cr_wa_latch, :mpw2_b]
  port :ex2_cr_wa_latch_scin => [:ex2_cr_wa_latch, :scin]
  port :ex2_cr_wa_d => [:ex2_cr_wa_latch, :din]
  port [:ex2_cr_wa_latch, :scout] => :ex2_cr_wa_latch_scout
  port [:ex2_cr_wa_latch, :dout] => :ex2_cr_wa_q

  instance :ex2_pred_latch, TriRlmlatchP
  port :vdd => [:ex2_pred_latch, :vd]
  port :gnd => [:ex2_pred_latch, :gd]
  port :clk => [:ex2_pred_latch, :clk]
  port :rst => [:ex2_pred_latch, :rst]
  port :ex2_act => [:ex2_pred_latch, :act]
  port :force_t => [:ex2_pred_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_pred_latch, :thold_b]
  port :d_mode => [:ex2_pred_latch, :d_mode]
  port :sg_0 => [:ex2_pred_latch, :sg]
  port :delay_lclkr => [:ex2_pred_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_pred_latch, :mpw1_b]
  port :mpw2_b => [:ex2_pred_latch, :mpw2_b]
  port :ex2_pred_latch_scin => [:ex2_pred_latch, :scin]
  port :ex2_pred_d => [:ex2_pred_latch, :din]
  port [:ex2_pred_latch, :scout] => :ex2_pred_latch_scout
  port [:ex2_pred_latch, :dout] => :ex2_pred_q

  instance :ex2_bta_val_latch, TriRlmlatchP
  port :vdd => [:ex2_bta_val_latch, :vd]
  port :gnd => [:ex2_bta_val_latch, :gd]
  port :clk => [:ex2_bta_val_latch, :clk]
  port :rst => [:ex2_bta_val_latch, :rst]
  port :ex2_act => [:ex2_bta_val_latch, :act]
  port :force_t => [:ex2_bta_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_bta_val_latch, :thold_b]
  port :d_mode => [:ex2_bta_val_latch, :d_mode]
  port :sg_0 => [:ex2_bta_val_latch, :sg]
  port :delay_lclkr => [:ex2_bta_val_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_bta_val_latch, :mpw1_b]
  port :mpw2_b => [:ex2_bta_val_latch, :mpw2_b]
  port :ex2_bta_val_latch_scin => [:ex2_bta_val_latch, :scin]
  port :ex2_bta_val_d => [:ex2_bta_val_latch, :din]
  port [:ex2_bta_val_latch, :scout] => :ex2_bta_val_latch_scout
  port [:ex2_bta_val_latch, :dout] => :ex2_bta_val_q

  instance :ex2_pred_bta_latch, TriRlmregP30
  port :vdd => [:ex2_pred_bta_latch, :vd]
  port :gnd => [:ex2_pred_bta_latch, :gd]
  port :clk => [:ex2_pred_bta_latch, :clk]
  port :rst => [:ex2_pred_bta_latch, :rst]
  port :ex2_act => [:ex2_pred_bta_latch, :act]
  port :force_t => [:ex2_pred_bta_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_pred_bta_latch, :thold_b]
  port :d_mode => [:ex2_pred_bta_latch, :d_mode]
  port :sg_0 => [:ex2_pred_bta_latch, :sg]
  port :delay_lclkr => [:ex2_pred_bta_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_pred_bta_latch, :mpw1_b]
  port :mpw2_b => [:ex2_pred_bta_latch, :mpw2_b]
  port :ex2_pred_bta_latch_scin => [:ex2_pred_bta_latch, :scin]
  port :ex2_pred_bta_d => [:ex2_pred_bta_latch, :din]
  port [:ex2_pred_bta_latch, :scout] => :ex2_pred_bta_latch_scout
  port [:ex2_pred_bta_latch, :dout] => :ex2_pred_bta_q

  instance :ex2_ls_ptr_latch, TriRlmregP22
  port :vdd => [:ex2_ls_ptr_latch, :vd]
  port :gnd => [:ex2_ls_ptr_latch, :gd]
  port :clk => [:ex2_ls_ptr_latch, :clk]
  port :rst => [:ex2_ls_ptr_latch, :rst]
  port :ex2_act => [:ex2_ls_ptr_latch, :act]
  port :force_t => [:ex2_ls_ptr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ls_ptr_latch, :thold_b]
  port :d_mode => [:ex2_ls_ptr_latch, :d_mode]
  port :sg_0 => [:ex2_ls_ptr_latch, :sg]
  port :delay_lclkr => [:ex2_ls_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_ls_ptr_latch, :mpw1_b]
  port :mpw2_b => [:ex2_ls_ptr_latch, :mpw2_b]
  port :ex2_ls_ptr_latch_scin => [:ex2_ls_ptr_latch, :scin]
  port :ex2_ls_ptr_d => [:ex2_ls_ptr_latch, :din]
  port [:ex2_ls_ptr_latch, :scout] => :ex2_ls_ptr_latch_scout
  port [:ex2_ls_ptr_latch, :dout] => :ex2_ls_ptr_q

  instance :ex2_bh_update_latch, TriRlmlatchP
  port :vdd => [:ex2_bh_update_latch, :vd]
  port :gnd => [:ex2_bh_update_latch, :gd]
  port :clk => [:ex2_bh_update_latch, :clk]
  port :rst => [:ex2_bh_update_latch, :rst]
  port :ex2_act => [:ex2_bh_update_latch, :act]
  port :force_t => [:ex2_bh_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_bh_update_latch, :thold_b]
  port :d_mode => [:ex2_bh_update_latch, :d_mode]
  port :sg_0 => [:ex2_bh_update_latch, :sg]
  port :delay_lclkr => [:ex2_bh_update_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_bh_update_latch, :mpw1_b]
  port :mpw2_b => [:ex2_bh_update_latch, :mpw2_b]
  port :ex2_bh_update_latch_scin => [:ex2_bh_update_latch, :scin]
  port :ex2_bh_update_d => [:ex2_bh_update_latch, :din]
  port [:ex2_bh_update_latch, :scout] => :ex2_bh_update_latch_scout
  port [:ex2_bh_update_latch, :dout] => :ex2_bh_update_q

  instance :ex2_gshare_latch, TriRlmregP120
  port :vdd => [:ex2_gshare_latch, :vd]
  port :gnd => [:ex2_gshare_latch, :gd]
  port :clk => [:ex2_gshare_latch, :clk]
  port :rst => [:ex2_gshare_latch, :rst]
  port :ex2_act => [:ex2_gshare_latch, :act]
  port :force_t => [:ex2_gshare_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_gshare_latch, :thold_b]
  port :d_mode => [:ex2_gshare_latch, :d_mode]
  port :sg_0 => [:ex2_gshare_latch, :sg]
  port :delay_lclkr => [:ex2_gshare_latch, :delay_lclkr]
  port :mpw1_b => [:ex2_gshare_latch, :mpw1_b]
  port :mpw2_b => [:ex2_gshare_latch, :mpw2_b]
  port :ex2_gshare_latch_scin => [:ex2_gshare_latch, :scin]
  port :ex2_gshare_d => [:ex2_gshare_latch, :din]
  port [:ex2_gshare_latch, :scout] => :ex2_gshare_latch_scout
  port [:ex2_gshare_latch, :dout] => :ex2_gshare_q

  instance :ex3_vld_latch, TriRlmregP29
  port :vdd => [:ex3_vld_latch, :vd]
  port :gnd => [:ex3_vld_latch, :gd]
  port :clk => [:ex3_vld_latch, :clk]
  port :rst => [:ex3_vld_latch, :rst]
  port :tiup => [:ex3_vld_latch, :act]
  port :force_t => [:ex3_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_vld_latch, :thold_b]
  port :d_mode => [:ex3_vld_latch, :d_mode]
  port :sg_0 => [:ex3_vld_latch, :sg]
  port :delay_lclkr => [:ex3_vld_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_vld_latch, :mpw1_b]
  port :mpw2_b => [:ex3_vld_latch, :mpw2_b]
  port :ex3_vld_latch_scin => [:ex3_vld_latch, :scin]
  port :ex3_vld_d => [:ex3_vld_latch, :din]
  port [:ex3_vld_latch, :scout] => :ex3_vld_latch_scout
  port [:ex3_vld_latch, :dout] => :ex3_vld_q

  instance :ex3_slow_latch, TriRlmlatchP
  port :vdd => [:ex3_slow_latch, :vd]
  port :gnd => [:ex3_slow_latch, :gd]
  port :clk => [:ex3_slow_latch, :clk]
  port :rst => [:ex3_slow_latch, :rst]
  port :ex3_act => [:ex3_slow_latch, :act]
  port :force_t => [:ex3_slow_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_slow_latch, :thold_b]
  port :d_mode => [:ex3_slow_latch, :d_mode]
  port :sg_0 => [:ex3_slow_latch, :sg]
  port :delay_lclkr => [:ex3_slow_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_slow_latch, :mpw1_b]
  port :mpw2_b => [:ex3_slow_latch, :mpw2_b]
  port :ex3_slow_latch_scin => [:ex3_slow_latch, :scin]
  port :ex3_slow_d => [:ex3_slow_latch, :din]
  port [:ex3_slow_latch, :scout] => :ex3_slow_latch_scout
  port [:ex3_slow_latch, :dout] => :ex3_slow_q

  instance :ex3_fusion_latch, TriRlmlatchP
  port :vdd => [:ex3_fusion_latch, :vd]
  port :gnd => [:ex3_fusion_latch, :gd]
  port :clk => [:ex3_fusion_latch, :clk]
  port :rst => [:ex3_fusion_latch, :rst]
  port :ex3_act => [:ex3_fusion_latch, :act]
  port :force_t => [:ex3_fusion_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_fusion_latch, :thold_b]
  port :d_mode => [:ex3_fusion_latch, :d_mode]
  port :sg_0 => [:ex3_fusion_latch, :sg]
  port :delay_lclkr => [:ex3_fusion_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_fusion_latch, :mpw1_b]
  port :mpw2_b => [:ex3_fusion_latch, :mpw2_b]
  port :ex3_fusion_latch_scin => [:ex3_fusion_latch, :scin]
  port :ex3_fusion_d => [:ex3_fusion_latch, :din]
  port [:ex3_fusion_latch, :scout] => :ex3_fusion_latch_scout
  port [:ex3_fusion_latch, :dout] => :ex3_fusion_q

  instance :ex3_instr_latch, TriRlmregP57
  port :vdd => [:ex3_instr_latch, :vd]
  port :gnd => [:ex3_instr_latch, :gd]
  port :clk => [:ex3_instr_latch, :clk]
  port :rst => [:ex3_instr_latch, :rst]
  port :ex3_act => [:ex3_instr_latch, :act]
  port :force_t => [:ex3_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_instr_latch, :thold_b]
  port :d_mode => [:ex3_instr_latch, :d_mode]
  port :sg_0 => [:ex3_instr_latch, :sg]
  port :delay_lclkr => [:ex3_instr_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_instr_latch, :mpw1_b]
  port :mpw2_b => [:ex3_instr_latch, :mpw2_b]
  port :ex3_instr_latch_scin => [:ex3_instr_latch, :scin]
  port :ex3_instr_d => [:ex3_instr_latch, :din]
  port [:ex3_instr_latch, :scout] => :ex3_instr_latch_scout
  port [:ex3_instr_latch, :dout] => :ex3_instr_q

  instance :ex3_ifar_latch, TriRlmregP30
  port :vdd => [:ex3_ifar_latch, :vd]
  port :gnd => [:ex3_ifar_latch, :gd]
  port :clk => [:ex3_ifar_latch, :clk]
  port :rst => [:ex3_ifar_latch, :rst]
  port :ex3_act => [:ex3_ifar_latch, :act]
  port :force_t => [:ex3_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_ifar_latch, :thold_b]
  port :d_mode => [:ex3_ifar_latch, :d_mode]
  port :sg_0 => [:ex3_ifar_latch, :sg]
  port :delay_lclkr => [:ex3_ifar_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_ifar_latch, :mpw1_b]
  port :mpw2_b => [:ex3_ifar_latch, :mpw2_b]
  port :ex3_ifar_latch_scin => [:ex3_ifar_latch, :scin]
  port :ex3_ifar_d => [:ex3_ifar_latch, :din]
  port [:ex3_ifar_latch, :scout] => :ex3_ifar_latch_scout
  port [:ex3_ifar_latch, :dout] => :ex3_ifar_q

  instance :ex3_bta_latch, TriRlmregP24
  port :vdd => [:ex3_bta_latch, :vd]
  port :gnd => [:ex3_bta_latch, :gd]
  port :clk => [:ex3_bta_latch, :clk]
  port :rst => [:ex3_bta_latch, :rst]
  port :ex3_act => [:ex3_bta_latch, :act]
  port :force_t => [:ex3_bta_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_bta_latch, :thold_b]
  port :d_mode => [:ex3_bta_latch, :d_mode]
  port :sg_0 => [:ex3_bta_latch, :sg]
  port :delay_lclkr => [:ex3_bta_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_bta_latch, :mpw1_b]
  port :mpw2_b => [:ex3_bta_latch, :mpw2_b]
  port :ex3_bta_latch_scin => [:ex3_bta_latch, :scin]
  port :ex3_bta_d => [:ex3_bta_latch, :din]
  port [:ex3_bta_latch, :scout] => :ex3_bta_latch_scout
  port [:ex3_bta_latch, :dout] => :ex3_bta_q

  instance :ex3_nia_latch, TriRlmregP24
  port :vdd => [:ex3_nia_latch, :vd]
  port :gnd => [:ex3_nia_latch, :gd]
  port :clk => [:ex3_nia_latch, :clk]
  port :rst => [:ex3_nia_latch, :rst]
  port :ex3_act => [:ex3_nia_latch, :act]
  port :force_t => [:ex3_nia_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_nia_latch, :thold_b]
  port :d_mode => [:ex3_nia_latch, :d_mode]
  port :sg_0 => [:ex3_nia_latch, :sg]
  port :delay_lclkr => [:ex3_nia_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_nia_latch, :mpw1_b]
  port :mpw2_b => [:ex3_nia_latch, :mpw2_b]
  port :ex3_nia_latch_scin => [:ex3_nia_latch, :scin]
  port :ex3_nia_d => [:ex3_nia_latch, :din]
  port [:ex3_nia_latch, :scout] => :ex3_nia_latch_scout
  port [:ex3_nia_latch, :dout] => :ex3_nia_q

  instance :ex3_itag_latch, TriRlmregP31
  port :vdd => [:ex3_itag_latch, :vd]
  port :gnd => [:ex3_itag_latch, :gd]
  port :clk => [:ex3_itag_latch, :clk]
  port :rst => [:ex3_itag_latch, :rst]
  port :ex3_act => [:ex3_itag_latch, :act]
  port :force_t => [:ex3_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_itag_latch, :thold_b]
  port :d_mode => [:ex3_itag_latch, :d_mode]
  port :sg_0 => [:ex3_itag_latch, :sg]
  port :delay_lclkr => [:ex3_itag_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_itag_latch, :mpw1_b]
  port :mpw2_b => [:ex3_itag_latch, :mpw2_b]
  port :ex3_itag_latch_scin => [:ex3_itag_latch, :scin]
  port :ex3_itag_d => [:ex3_itag_latch, :din]
  port [:ex3_itag_latch, :scout] => :ex3_itag_latch_scout
  port [:ex3_itag_latch, :dout] => :ex3_itag_q

  instance :ex3_lr_wa_latch, TriRlmregP22
  port :vdd => [:ex3_lr_wa_latch, :vd]
  port :gnd => [:ex3_lr_wa_latch, :gd]
  port :clk => [:ex3_lr_wa_latch, :clk]
  port :rst => [:ex3_lr_wa_latch, :rst]
  port :ex3_act => [:ex3_lr_wa_latch, :act]
  port :force_t => [:ex3_lr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_lr_wa_latch, :thold_b]
  port :d_mode => [:ex3_lr_wa_latch, :d_mode]
  port :sg_0 => [:ex3_lr_wa_latch, :sg]
  port :delay_lclkr => [:ex3_lr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_lr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex3_lr_wa_latch, :mpw2_b]
  port :ex3_lr_wa_latch_scin => [:ex3_lr_wa_latch, :scin]
  port :ex3_lr_wa_d => [:ex3_lr_wa_latch, :din]
  port [:ex3_lr_wa_latch, :scout] => :ex3_lr_wa_latch_scout
  port [:ex3_lr_wa_latch, :dout] => :ex3_lr_wa_q

  instance :ex3_ctr_wa_latch, TriRlmregP22
  port :vdd => [:ex3_ctr_wa_latch, :vd]
  port :gnd => [:ex3_ctr_wa_latch, :gd]
  port :clk => [:ex3_ctr_wa_latch, :clk]
  port :rst => [:ex3_ctr_wa_latch, :rst]
  port :ex3_act => [:ex3_ctr_wa_latch, :act]
  port :force_t => [:ex3_ctr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_ctr_wa_latch, :thold_b]
  port :d_mode => [:ex3_ctr_wa_latch, :d_mode]
  port :sg_0 => [:ex3_ctr_wa_latch, :sg]
  port :delay_lclkr => [:ex3_ctr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_ctr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex3_ctr_wa_latch, :mpw2_b]
  port :ex3_ctr_wa_latch_scin => [:ex3_ctr_wa_latch, :scin]
  port :ex3_ctr_wa_d => [:ex3_ctr_wa_latch, :din]
  port [:ex3_ctr_wa_latch, :scout] => :ex3_ctr_wa_latch_scout
  port [:ex3_ctr_wa_latch, :dout] => :ex3_ctr_wa_q

  instance :ex3_cr_wa_latch, TriRlmregP19
  port :vdd => [:ex3_cr_wa_latch, :vd]
  port :gnd => [:ex3_cr_wa_latch, :gd]
  port :clk => [:ex3_cr_wa_latch, :clk]
  port :rst => [:ex3_cr_wa_latch, :rst]
  port :ex3_act => [:ex3_cr_wa_latch, :act]
  port :force_t => [:ex3_cr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_cr_wa_latch, :thold_b]
  port :d_mode => [:ex3_cr_wa_latch, :d_mode]
  port :sg_0 => [:ex3_cr_wa_latch, :sg]
  port :delay_lclkr => [:ex3_cr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_cr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex3_cr_wa_latch, :mpw2_b]
  port :ex3_cr_wa_latch_scin => [:ex3_cr_wa_latch, :scin]
  port :ex3_cr_wa_d => [:ex3_cr_wa_latch, :din]
  port [:ex3_cr_wa_latch, :scout] => :ex3_cr_wa_latch_scout
  port [:ex3_cr_wa_latch, :dout] => :ex3_cr_wa_q

  instance :ex3_is_b_latch, TriRlmlatchP
  port :vdd => [:ex3_is_b_latch, :vd]
  port :gnd => [:ex3_is_b_latch, :gd]
  port :clk => [:ex3_is_b_latch, :clk]
  port :rst => [:ex3_is_b_latch, :rst]
  port :ex3_act => [:ex3_is_b_latch, :act]
  port :force_t => [:ex3_is_b_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_b_latch, :thold_b]
  port :d_mode => [:ex3_is_b_latch, :d_mode]
  port :sg_0 => [:ex3_is_b_latch, :sg]
  port :delay_lclkr => [:ex3_is_b_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_b_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_b_latch, :mpw2_b]
  port :ex3_is_b_latch_scin => [:ex3_is_b_latch, :scin]
  port :ex3_is_b_d => [:ex3_is_b_latch, :din]
  port [:ex3_is_b_latch, :scout] => :ex3_is_b_latch_scout
  port [:ex3_is_b_latch, :dout] => :ex3_is_b_q

  instance :ex3_is_bc_latch, TriRlmlatchP
  port :vdd => [:ex3_is_bc_latch, :vd]
  port :gnd => [:ex3_is_bc_latch, :gd]
  port :clk => [:ex3_is_bc_latch, :clk]
  port :rst => [:ex3_is_bc_latch, :rst]
  port :ex3_act => [:ex3_is_bc_latch, :act]
  port :force_t => [:ex3_is_bc_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_bc_latch, :thold_b]
  port :d_mode => [:ex3_is_bc_latch, :d_mode]
  port :sg_0 => [:ex3_is_bc_latch, :sg]
  port :delay_lclkr => [:ex3_is_bc_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_bc_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_bc_latch, :mpw2_b]
  port :ex3_is_bc_latch_scin => [:ex3_is_bc_latch, :scin]
  port :ex3_is_bc_d => [:ex3_is_bc_latch, :din]
  port [:ex3_is_bc_latch, :scout] => :ex3_is_bc_latch_scout
  port [:ex3_is_bc_latch, :dout] => :ex3_is_bc_q

  instance :ex3_is_bclr_latch, TriRlmlatchP
  port :vdd => [:ex3_is_bclr_latch, :vd]
  port :gnd => [:ex3_is_bclr_latch, :gd]
  port :clk => [:ex3_is_bclr_latch, :clk]
  port :rst => [:ex3_is_bclr_latch, :rst]
  port :ex3_act => [:ex3_is_bclr_latch, :act]
  port :force_t => [:ex3_is_bclr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_bclr_latch, :thold_b]
  port :d_mode => [:ex3_is_bclr_latch, :d_mode]
  port :sg_0 => [:ex3_is_bclr_latch, :sg]
  port :delay_lclkr => [:ex3_is_bclr_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_bclr_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_bclr_latch, :mpw2_b]
  port :ex3_is_bclr_latch_scin => [:ex3_is_bclr_latch, :scin]
  port :ex3_is_bclr_d => [:ex3_is_bclr_latch, :din]
  port [:ex3_is_bclr_latch, :scout] => :ex3_is_bclr_latch_scout
  port [:ex3_is_bclr_latch, :dout] => :ex3_is_bclr_q

  instance :ex3_is_bcctr_latch, TriRlmlatchP
  port :vdd => [:ex3_is_bcctr_latch, :vd]
  port :gnd => [:ex3_is_bcctr_latch, :gd]
  port :clk => [:ex3_is_bcctr_latch, :clk]
  port :rst => [:ex3_is_bcctr_latch, :rst]
  port :ex3_act => [:ex3_is_bcctr_latch, :act]
  port :force_t => [:ex3_is_bcctr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_bcctr_latch, :thold_b]
  port :d_mode => [:ex3_is_bcctr_latch, :d_mode]
  port :sg_0 => [:ex3_is_bcctr_latch, :sg]
  port :delay_lclkr => [:ex3_is_bcctr_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_bcctr_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_bcctr_latch, :mpw2_b]
  port :ex3_is_bcctr_latch_scin => [:ex3_is_bcctr_latch, :scin]
  port :ex3_is_bcctr_d => [:ex3_is_bcctr_latch, :din]
  port [:ex3_is_bcctr_latch, :scout] => :ex3_is_bcctr_latch_scout
  port [:ex3_is_bcctr_latch, :dout] => :ex3_is_bcctr_q

  instance :ex3_is_bctar_latch, TriRlmlatchP
  port :vdd => [:ex3_is_bctar_latch, :vd]
  port :gnd => [:ex3_is_bctar_latch, :gd]
  port :clk => [:ex3_is_bctar_latch, :clk]
  port :rst => [:ex3_is_bctar_latch, :rst]
  port :ex3_act => [:ex3_is_bctar_latch, :act]
  port :force_t => [:ex3_is_bctar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_bctar_latch, :thold_b]
  port :d_mode => [:ex3_is_bctar_latch, :d_mode]
  port :sg_0 => [:ex3_is_bctar_latch, :sg]
  port :delay_lclkr => [:ex3_is_bctar_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_bctar_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_bctar_latch, :mpw2_b]
  port :ex3_is_bctar_latch_scin => [:ex3_is_bctar_latch, :scin]
  port :ex3_is_bctar_d => [:ex3_is_bctar_latch, :din]
  port [:ex3_is_bctar_latch, :scout] => :ex3_is_bctar_latch_scout
  port [:ex3_is_bctar_latch, :dout] => :ex3_is_bctar_q

  instance :ex3_pred_latch, TriRlmlatchP
  port :vdd => [:ex3_pred_latch, :vd]
  port :gnd => [:ex3_pred_latch, :gd]
  port :clk => [:ex3_pred_latch, :clk]
  port :rst => [:ex3_pred_latch, :rst]
  port :ex3_act => [:ex3_pred_latch, :act]
  port :force_t => [:ex3_pred_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_pred_latch, :thold_b]
  port :d_mode => [:ex3_pred_latch, :d_mode]
  port :sg_0 => [:ex3_pred_latch, :sg]
  port :delay_lclkr => [:ex3_pred_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_pred_latch, :mpw1_b]
  port :mpw2_b => [:ex3_pred_latch, :mpw2_b]
  port :ex3_pred_latch_scin => [:ex3_pred_latch, :scin]
  port :ex3_pred_d => [:ex3_pred_latch, :din]
  port [:ex3_pred_latch, :scout] => :ex3_pred_latch_scout
  port [:ex3_pred_latch, :dout] => :ex3_pred_q

  instance :ex3_bta_val_latch, TriRlmlatchP
  port :vdd => [:ex3_bta_val_latch, :vd]
  port :gnd => [:ex3_bta_val_latch, :gd]
  port :clk => [:ex3_bta_val_latch, :clk]
  port :rst => [:ex3_bta_val_latch, :rst]
  port :ex3_act => [:ex3_bta_val_latch, :act]
  port :force_t => [:ex3_bta_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_bta_val_latch, :thold_b]
  port :d_mode => [:ex3_bta_val_latch, :d_mode]
  port :sg_0 => [:ex3_bta_val_latch, :sg]
  port :delay_lclkr => [:ex3_bta_val_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_bta_val_latch, :mpw1_b]
  port :mpw2_b => [:ex3_bta_val_latch, :mpw2_b]
  port :ex3_bta_val_latch_scin => [:ex3_bta_val_latch, :scin]
  port :ex3_bta_val_d => [:ex3_bta_val_latch, :din]
  port [:ex3_bta_val_latch, :scout] => :ex3_bta_val_latch_scout
  port [:ex3_bta_val_latch, :dout] => :ex3_bta_val_q

  instance :ex3_pred_bta_latch, TriRlmregP30
  port :vdd => [:ex3_pred_bta_latch, :vd]
  port :gnd => [:ex3_pred_bta_latch, :gd]
  port :clk => [:ex3_pred_bta_latch, :clk]
  port :rst => [:ex3_pred_bta_latch, :rst]
  port :ex3_act => [:ex3_pred_bta_latch, :act]
  port :force_t => [:ex3_pred_bta_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_pred_bta_latch, :thold_b]
  port :d_mode => [:ex3_pred_bta_latch, :d_mode]
  port :sg_0 => [:ex3_pred_bta_latch, :sg]
  port :delay_lclkr => [:ex3_pred_bta_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_pred_bta_latch, :mpw1_b]
  port :mpw2_b => [:ex3_pred_bta_latch, :mpw2_b]
  port :ex3_pred_bta_latch_scin => [:ex3_pred_bta_latch, :scin]
  port :ex3_pred_bta_d => [:ex3_pred_bta_latch, :din]
  port [:ex3_pred_bta_latch, :scout] => :ex3_pred_bta_latch_scout
  port [:ex3_pred_bta_latch, :dout] => :ex3_pred_bta_q

  instance :ex3_ls_ptr_latch, TriRlmregP22
  port :vdd => [:ex3_ls_ptr_latch, :vd]
  port :gnd => [:ex3_ls_ptr_latch, :gd]
  port :clk => [:ex3_ls_ptr_latch, :clk]
  port :rst => [:ex3_ls_ptr_latch, :rst]
  port :ex3_act => [:ex3_ls_ptr_latch, :act]
  port :force_t => [:ex3_ls_ptr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_ls_ptr_latch, :thold_b]
  port :d_mode => [:ex3_ls_ptr_latch, :d_mode]
  port :sg_0 => [:ex3_ls_ptr_latch, :sg]
  port :delay_lclkr => [:ex3_ls_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_ls_ptr_latch, :mpw1_b]
  port :mpw2_b => [:ex3_ls_ptr_latch, :mpw2_b]
  port :ex3_ls_ptr_latch_scin => [:ex3_ls_ptr_latch, :scin]
  port :ex3_ls_ptr_d => [:ex3_ls_ptr_latch, :din]
  port [:ex3_ls_ptr_latch, :scout] => :ex3_ls_ptr_latch_scout
  port [:ex3_ls_ptr_latch, :dout] => :ex3_ls_ptr_q

  instance :ex3_bh_update_latch, TriRlmlatchP
  port :vdd => [:ex3_bh_update_latch, :vd]
  port :gnd => [:ex3_bh_update_latch, :gd]
  port :clk => [:ex3_bh_update_latch, :clk]
  port :rst => [:ex3_bh_update_latch, :rst]
  port :ex3_act => [:ex3_bh_update_latch, :act]
  port :force_t => [:ex3_bh_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_bh_update_latch, :thold_b]
  port :d_mode => [:ex3_bh_update_latch, :d_mode]
  port :sg_0 => [:ex3_bh_update_latch, :sg]
  port :delay_lclkr => [:ex3_bh_update_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_bh_update_latch, :mpw1_b]
  port :mpw2_b => [:ex3_bh_update_latch, :mpw2_b]
  port :ex3_bh_update_latch_scin => [:ex3_bh_update_latch, :scin]
  port :ex3_bh_update_d => [:ex3_bh_update_latch, :din]
  port [:ex3_bh_update_latch, :scout] => :ex3_bh_update_latch_scout
  port [:ex3_bh_update_latch, :dout] => :ex3_bh_update_q

  instance :ex3_gshare_latch, TriRlmregP120
  port :vdd => [:ex3_gshare_latch, :vd]
  port :gnd => [:ex3_gshare_latch, :gd]
  port :clk => [:ex3_gshare_latch, :clk]
  port :rst => [:ex3_gshare_latch, :rst]
  port :ex3_act => [:ex3_gshare_latch, :act]
  port :force_t => [:ex3_gshare_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_gshare_latch, :thold_b]
  port :d_mode => [:ex3_gshare_latch, :d_mode]
  port :sg_0 => [:ex3_gshare_latch, :sg]
  port :delay_lclkr => [:ex3_gshare_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_gshare_latch, :mpw1_b]
  port :mpw2_b => [:ex3_gshare_latch, :mpw2_b]
  port :ex3_gshare_latch_scin => [:ex3_gshare_latch, :scin]
  port :ex3_gshare_d => [:ex3_gshare_latch, :din]
  port [:ex3_gshare_latch, :scout] => :ex3_gshare_latch_scout
  port [:ex3_gshare_latch, :dout] => :ex3_gshare_q

  instance :ex3_is_mcrf_latch, TriRlmlatchP
  port :vdd => [:ex3_is_mcrf_latch, :vd]
  port :gnd => [:ex3_is_mcrf_latch, :gd]
  port :clk => [:ex3_is_mcrf_latch, :clk]
  port :rst => [:ex3_is_mcrf_latch, :rst]
  port :ex3_act => [:ex3_is_mcrf_latch, :act]
  port :force_t => [:ex3_is_mcrf_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_mcrf_latch, :thold_b]
  port :d_mode => [:ex3_is_mcrf_latch, :d_mode]
  port :sg_0 => [:ex3_is_mcrf_latch, :sg]
  port :delay_lclkr => [:ex3_is_mcrf_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_mcrf_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_mcrf_latch, :mpw2_b]
  port :ex3_is_mcrf_latch_scin => [:ex3_is_mcrf_latch, :scin]
  port :ex3_is_mcrf_d => [:ex3_is_mcrf_latch, :din]
  port [:ex3_is_mcrf_latch, :scout] => :ex3_is_mcrf_latch_scout
  port [:ex3_is_mcrf_latch, :dout] => :ex3_is_mcrf_q

  instance :ex3_is_crand_latch, TriRlmlatchP
  port :vdd => [:ex3_is_crand_latch, :vd]
  port :gnd => [:ex3_is_crand_latch, :gd]
  port :clk => [:ex3_is_crand_latch, :clk]
  port :rst => [:ex3_is_crand_latch, :rst]
  port :ex3_act => [:ex3_is_crand_latch, :act]
  port :force_t => [:ex3_is_crand_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_crand_latch, :thold_b]
  port :d_mode => [:ex3_is_crand_latch, :d_mode]
  port :sg_0 => [:ex3_is_crand_latch, :sg]
  port :delay_lclkr => [:ex3_is_crand_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_crand_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_crand_latch, :mpw2_b]
  port :ex3_is_crand_latch_scin => [:ex3_is_crand_latch, :scin]
  port :ex3_is_crand_d => [:ex3_is_crand_latch, :din]
  port [:ex3_is_crand_latch, :scout] => :ex3_is_crand_latch_scout
  port [:ex3_is_crand_latch, :dout] => :ex3_is_crand_q

  instance :ex3_is_crandc_latch, TriRlmlatchP
  port :vdd => [:ex3_is_crandc_latch, :vd]
  port :gnd => [:ex3_is_crandc_latch, :gd]
  port :clk => [:ex3_is_crandc_latch, :clk]
  port :rst => [:ex3_is_crandc_latch, :rst]
  port :ex3_act => [:ex3_is_crandc_latch, :act]
  port :force_t => [:ex3_is_crandc_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_crandc_latch, :thold_b]
  port :d_mode => [:ex3_is_crandc_latch, :d_mode]
  port :sg_0 => [:ex3_is_crandc_latch, :sg]
  port :delay_lclkr => [:ex3_is_crandc_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_crandc_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_crandc_latch, :mpw2_b]
  port :ex3_is_crandc_latch_scin => [:ex3_is_crandc_latch, :scin]
  port :ex3_is_crandc_d => [:ex3_is_crandc_latch, :din]
  port [:ex3_is_crandc_latch, :scout] => :ex3_is_crandc_latch_scout
  port [:ex3_is_crandc_latch, :dout] => :ex3_is_crandc_q

  instance :ex3_is_creqv_latch, TriRlmlatchP
  port :vdd => [:ex3_is_creqv_latch, :vd]
  port :gnd => [:ex3_is_creqv_latch, :gd]
  port :clk => [:ex3_is_creqv_latch, :clk]
  port :rst => [:ex3_is_creqv_latch, :rst]
  port :ex3_act => [:ex3_is_creqv_latch, :act]
  port :force_t => [:ex3_is_creqv_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_creqv_latch, :thold_b]
  port :d_mode => [:ex3_is_creqv_latch, :d_mode]
  port :sg_0 => [:ex3_is_creqv_latch, :sg]
  port :delay_lclkr => [:ex3_is_creqv_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_creqv_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_creqv_latch, :mpw2_b]
  port :ex3_is_creqv_latch_scin => [:ex3_is_creqv_latch, :scin]
  port :ex3_is_creqv_d => [:ex3_is_creqv_latch, :din]
  port [:ex3_is_creqv_latch, :scout] => :ex3_is_creqv_latch_scout
  port [:ex3_is_creqv_latch, :dout] => :ex3_is_creqv_q

  instance :ex3_is_crnand_latch, TriRlmlatchP
  port :vdd => [:ex3_is_crnand_latch, :vd]
  port :gnd => [:ex3_is_crnand_latch, :gd]
  port :clk => [:ex3_is_crnand_latch, :clk]
  port :rst => [:ex3_is_crnand_latch, :rst]
  port :ex3_act => [:ex3_is_crnand_latch, :act]
  port :force_t => [:ex3_is_crnand_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_crnand_latch, :thold_b]
  port :d_mode => [:ex3_is_crnand_latch, :d_mode]
  port :sg_0 => [:ex3_is_crnand_latch, :sg]
  port :delay_lclkr => [:ex3_is_crnand_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_crnand_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_crnand_latch, :mpw2_b]
  port :ex3_is_crnand_latch_scin => [:ex3_is_crnand_latch, :scin]
  port :ex3_is_crnand_d => [:ex3_is_crnand_latch, :din]
  port [:ex3_is_crnand_latch, :scout] => :ex3_is_crnand_latch_scout
  port [:ex3_is_crnand_latch, :dout] => :ex3_is_crnand_q

  instance :ex3_is_crnor_latch, TriRlmlatchP
  port :vdd => [:ex3_is_crnor_latch, :vd]
  port :gnd => [:ex3_is_crnor_latch, :gd]
  port :clk => [:ex3_is_crnor_latch, :clk]
  port :rst => [:ex3_is_crnor_latch, :rst]
  port :ex3_act => [:ex3_is_crnor_latch, :act]
  port :force_t => [:ex3_is_crnor_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_crnor_latch, :thold_b]
  port :d_mode => [:ex3_is_crnor_latch, :d_mode]
  port :sg_0 => [:ex3_is_crnor_latch, :sg]
  port :delay_lclkr => [:ex3_is_crnor_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_crnor_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_crnor_latch, :mpw2_b]
  port :ex3_is_crnor_latch_scin => [:ex3_is_crnor_latch, :scin]
  port :ex3_is_crnor_d => [:ex3_is_crnor_latch, :din]
  port [:ex3_is_crnor_latch, :scout] => :ex3_is_crnor_latch_scout
  port [:ex3_is_crnor_latch, :dout] => :ex3_is_crnor_q

  instance :ex3_is_cror_latch, TriRlmlatchP
  port :vdd => [:ex3_is_cror_latch, :vd]
  port :gnd => [:ex3_is_cror_latch, :gd]
  port :clk => [:ex3_is_cror_latch, :clk]
  port :rst => [:ex3_is_cror_latch, :rst]
  port :ex3_act => [:ex3_is_cror_latch, :act]
  port :force_t => [:ex3_is_cror_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_cror_latch, :thold_b]
  port :d_mode => [:ex3_is_cror_latch, :d_mode]
  port :sg_0 => [:ex3_is_cror_latch, :sg]
  port :delay_lclkr => [:ex3_is_cror_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_cror_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_cror_latch, :mpw2_b]
  port :ex3_is_cror_latch_scin => [:ex3_is_cror_latch, :scin]
  port :ex3_is_cror_d => [:ex3_is_cror_latch, :din]
  port [:ex3_is_cror_latch, :scout] => :ex3_is_cror_latch_scout
  port [:ex3_is_cror_latch, :dout] => :ex3_is_cror_q

  instance :ex3_is_crorc_latch, TriRlmlatchP
  port :vdd => [:ex3_is_crorc_latch, :vd]
  port :gnd => [:ex3_is_crorc_latch, :gd]
  port :clk => [:ex3_is_crorc_latch, :clk]
  port :rst => [:ex3_is_crorc_latch, :rst]
  port :ex3_act => [:ex3_is_crorc_latch, :act]
  port :force_t => [:ex3_is_crorc_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_crorc_latch, :thold_b]
  port :d_mode => [:ex3_is_crorc_latch, :d_mode]
  port :sg_0 => [:ex3_is_crorc_latch, :sg]
  port :delay_lclkr => [:ex3_is_crorc_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_crorc_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_crorc_latch, :mpw2_b]
  port :ex3_is_crorc_latch_scin => [:ex3_is_crorc_latch, :scin]
  port :ex3_is_crorc_d => [:ex3_is_crorc_latch, :din]
  port [:ex3_is_crorc_latch, :scout] => :ex3_is_crorc_latch_scout
  port [:ex3_is_crorc_latch, :dout] => :ex3_is_crorc_q

  instance :ex3_is_crxor_latch, TriRlmlatchP
  port :vdd => [:ex3_is_crxor_latch, :vd]
  port :gnd => [:ex3_is_crxor_latch, :gd]
  port :clk => [:ex3_is_crxor_latch, :clk]
  port :rst => [:ex3_is_crxor_latch, :rst]
  port :ex3_act => [:ex3_is_crxor_latch, :act]
  port :force_t => [:ex3_is_crxor_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_crxor_latch, :thold_b]
  port :d_mode => [:ex3_is_crxor_latch, :d_mode]
  port :sg_0 => [:ex3_is_crxor_latch, :sg]
  port :delay_lclkr => [:ex3_is_crxor_latch, :delay_lclkr]
  port :mpw1_b => [:ex3_is_crxor_latch, :mpw1_b]
  port :mpw2_b => [:ex3_is_crxor_latch, :mpw2_b]
  port :ex3_is_crxor_latch_scin => [:ex3_is_crxor_latch, :scin]
  port :ex3_is_crxor_d => [:ex3_is_crxor_latch, :din]
  port [:ex3_is_crxor_latch, :scout] => :ex3_is_crxor_latch_scout
  port [:ex3_is_crxor_latch, :dout] => :ex3_is_crxor_q

  instance :ex4_vld_latch, TriRlmregP29
  port :vdd => [:ex4_vld_latch, :vd]
  port :gnd => [:ex4_vld_latch, :gd]
  port :clk => [:ex4_vld_latch, :clk]
  port :rst => [:ex4_vld_latch, :rst]
  port :tiup => [:ex4_vld_latch, :act]
  port :force_t => [:ex4_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_vld_latch, :thold_b]
  port :d_mode => [:ex4_vld_latch, :d_mode]
  port :sg_0 => [:ex4_vld_latch, :sg]
  port :delay_lclkr => [:ex4_vld_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_vld_latch, :mpw1_b]
  port :mpw2_b => [:ex4_vld_latch, :mpw2_b]
  port :ex4_vld_latch_scin => [:ex4_vld_latch, :scin]
  port :ex4_vld_d => [:ex4_vld_latch, :din]
  port [:ex4_vld_latch, :scout] => :ex4_vld_latch_scout
  port [:ex4_vld_latch, :dout] => :ex4_vld_q

  instance :ex4_slow_latch, TriRlmlatchP
  port :vdd => [:ex4_slow_latch, :vd]
  port :gnd => [:ex4_slow_latch, :gd]
  port :clk => [:ex4_slow_latch, :clk]
  port :rst => [:ex4_slow_latch, :rst]
  port :ex4_act => [:ex4_slow_latch, :act]
  port :force_t => [:ex4_slow_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_slow_latch, :thold_b]
  port :d_mode => [:ex4_slow_latch, :d_mode]
  port :sg_0 => [:ex4_slow_latch, :sg]
  port :delay_lclkr => [:ex4_slow_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_slow_latch, :mpw1_b]
  port :mpw2_b => [:ex4_slow_latch, :mpw2_b]
  port :ex4_slow_latch_scin => [:ex4_slow_latch, :scin]
  port :ex4_slow_d => [:ex4_slow_latch, :din]
  port [:ex4_slow_latch, :scout] => :ex4_slow_latch_scout
  port [:ex4_slow_latch, :dout] => :ex4_slow_q

  instance :ex4_itag_latch, TriRlmregP31
  port :vdd => [:ex4_itag_latch, :vd]
  port :gnd => [:ex4_itag_latch, :gd]
  port :clk => [:ex4_itag_latch, :clk]
  port :rst => [:ex4_itag_latch, :rst]
  port :ex4_act => [:ex4_itag_latch, :act]
  port :force_t => [:ex4_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_itag_latch, :thold_b]
  port :d_mode => [:ex4_itag_latch, :d_mode]
  port :sg_0 => [:ex4_itag_latch, :sg]
  port :delay_lclkr => [:ex4_itag_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_itag_latch, :mpw1_b]
  port :mpw2_b => [:ex4_itag_latch, :mpw2_b]
  port :ex4_itag_latch_scin => [:ex4_itag_latch, :scin]
  port :ex4_itag_d => [:ex4_itag_latch, :din]
  port [:ex4_itag_latch, :scout] => :ex4_itag_latch_scout
  port [:ex4_itag_latch, :dout] => :ex4_itag_q

  instance :ex4_lr_wa_latch, TriRlmregP22
  port :vdd => [:ex4_lr_wa_latch, :vd]
  port :gnd => [:ex4_lr_wa_latch, :gd]
  port :clk => [:ex4_lr_wa_latch, :clk]
  port :rst => [:ex4_lr_wa_latch, :rst]
  port :ex4_act => [:ex4_lr_wa_latch, :act]
  port :force_t => [:ex4_lr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_lr_wa_latch, :thold_b]
  port :d_mode => [:ex4_lr_wa_latch, :d_mode]
  port :sg_0 => [:ex4_lr_wa_latch, :sg]
  port :delay_lclkr => [:ex4_lr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_lr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex4_lr_wa_latch, :mpw2_b]
  port :ex4_lr_wa_latch_scin => [:ex4_lr_wa_latch, :scin]
  port :ex4_lr_wa_d => [:ex4_lr_wa_latch, :din]
  port [:ex4_lr_wa_latch, :scout] => :ex4_lr_wa_latch_scout
  port [:ex4_lr_wa_latch, :dout] => :ex4_lr_wa_q

  instance :ex4_ctr_wa_latch, TriRlmregP22
  port :vdd => [:ex4_ctr_wa_latch, :vd]
  port :gnd => [:ex4_ctr_wa_latch, :gd]
  port :clk => [:ex4_ctr_wa_latch, :clk]
  port :rst => [:ex4_ctr_wa_latch, :rst]
  port :ex4_act => [:ex4_ctr_wa_latch, :act]
  port :force_t => [:ex4_ctr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_ctr_wa_latch, :thold_b]
  port :d_mode => [:ex4_ctr_wa_latch, :d_mode]
  port :sg_0 => [:ex4_ctr_wa_latch, :sg]
  port :delay_lclkr => [:ex4_ctr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_ctr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex4_ctr_wa_latch, :mpw2_b]
  port :ex4_ctr_wa_latch_scin => [:ex4_ctr_wa_latch, :scin]
  port :ex4_ctr_wa_d => [:ex4_ctr_wa_latch, :din]
  port [:ex4_ctr_wa_latch, :scout] => :ex4_ctr_wa_latch_scout
  port [:ex4_ctr_wa_latch, :dout] => :ex4_ctr_wa_q

  instance :ex4_cr_wa_latch, TriRlmregP19
  port :vdd => [:ex4_cr_wa_latch, :vd]
  port :gnd => [:ex4_cr_wa_latch, :gd]
  port :clk => [:ex4_cr_wa_latch, :clk]
  port :rst => [:ex4_cr_wa_latch, :rst]
  port :ex4_act => [:ex4_cr_wa_latch, :act]
  port :force_t => [:ex4_cr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_cr_wa_latch, :thold_b]
  port :d_mode => [:ex4_cr_wa_latch, :d_mode]
  port :sg_0 => [:ex4_cr_wa_latch, :sg]
  port :delay_lclkr => [:ex4_cr_wa_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_cr_wa_latch, :mpw1_b]
  port :mpw2_b => [:ex4_cr_wa_latch, :mpw2_b]
  port :ex4_cr_wa_latch_scin => [:ex4_cr_wa_latch, :scin]
  port :ex4_cr_wa_d => [:ex4_cr_wa_latch, :din]
  port [:ex4_cr_wa_latch, :scout] => :ex4_cr_wa_latch_scout
  port [:ex4_cr_wa_latch, :dout] => :ex4_cr_wa_q

  instance :ex4_taken_latch, TriRlmlatchP
  port :vdd => [:ex4_taken_latch, :vd]
  port :gnd => [:ex4_taken_latch, :gd]
  port :clk => [:ex4_taken_latch, :clk]
  port :rst => [:ex4_taken_latch, :rst]
  port :ex4_act => [:ex4_taken_latch, :act]
  port :force_t => [:ex4_taken_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_taken_latch, :thold_b]
  port :d_mode => [:ex4_taken_latch, :d_mode]
  port :sg_0 => [:ex4_taken_latch, :sg]
  port :delay_lclkr => [:ex4_taken_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_taken_latch, :mpw1_b]
  port :mpw2_b => [:ex4_taken_latch, :mpw2_b]
  port :ex4_taken_latch_scin => [:ex4_taken_latch, :scin]
  port :ex4_taken_d => [:ex4_taken_latch, :din]
  port [:ex4_taken_latch, :scout] => :ex4_taken_latch_scout
  port [:ex4_taken_latch, :dout] => :ex4_taken_q

  instance :ex4_bta_latch, TriRlmregP24
  port :vdd => [:ex4_bta_latch, :vd]
  port :gnd => [:ex4_bta_latch, :gd]
  port :clk => [:ex4_bta_latch, :clk]
  port :rst => [:ex4_bta_latch, :rst]
  port :ex4_act => [:ex4_bta_latch, :act]
  port :force_t => [:ex4_bta_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_bta_latch, :thold_b]
  port :d_mode => [:ex4_bta_latch, :d_mode]
  port :sg_0 => [:ex4_bta_latch, :sg]
  port :delay_lclkr => [:ex4_bta_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_bta_latch, :mpw1_b]
  port :mpw2_b => [:ex4_bta_latch, :mpw2_b]
  port :ex4_bta_latch_scin => [:ex4_bta_latch, :scin]
  port :ex4_bta_d => [:ex4_bta_latch, :din]
  port [:ex4_bta_latch, :scout] => :ex4_bta_latch_scout
  port [:ex4_bta_latch, :dout] => :ex4_bta_q

  instance :ex4_gshare_latch, TriRlmregP120
  port :vdd => [:ex4_gshare_latch, :vd]
  port :gnd => [:ex4_gshare_latch, :gd]
  port :clk => [:ex4_gshare_latch, :clk]
  port :rst => [:ex4_gshare_latch, :rst]
  port :ex4_act => [:ex4_gshare_latch, :act]
  port :force_t => [:ex4_gshare_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_gshare_latch, :thold_b]
  port :d_mode => [:ex4_gshare_latch, :d_mode]
  port :sg_0 => [:ex4_gshare_latch, :sg]
  port :delay_lclkr => [:ex4_gshare_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_gshare_latch, :mpw1_b]
  port :mpw2_b => [:ex4_gshare_latch, :mpw2_b]
  port :ex4_gshare_latch_scin => [:ex4_gshare_latch, :scin]
  port :ex4_gshare_d => [:ex4_gshare_latch, :din]
  port [:ex4_gshare_latch, :scout] => :ex4_gshare_latch_scout
  port [:ex4_gshare_latch, :dout] => :ex4_gshare_q

  instance :ex4_ls_ptr_latch, TriRlmregP22
  port :vdd => [:ex4_ls_ptr_latch, :vd]
  port :gnd => [:ex4_ls_ptr_latch, :gd]
  port :clk => [:ex4_ls_ptr_latch, :clk]
  port :rst => [:ex4_ls_ptr_latch, :rst]
  port :ex4_act => [:ex4_ls_ptr_latch, :act]
  port :force_t => [:ex4_ls_ptr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_ls_ptr_latch, :thold_b]
  port :d_mode => [:ex4_ls_ptr_latch, :d_mode]
  port :sg_0 => [:ex4_ls_ptr_latch, :sg]
  port :delay_lclkr => [:ex4_ls_ptr_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_ls_ptr_latch, :mpw1_b]
  port :mpw2_b => [:ex4_ls_ptr_latch, :mpw2_b]
  port :ex4_ls_ptr_latch_scin => [:ex4_ls_ptr_latch, :scin]
  port :ex4_ls_ptr_d => [:ex4_ls_ptr_latch, :din]
  port [:ex4_ls_ptr_latch, :scout] => :ex4_ls_ptr_latch_scout
  port [:ex4_ls_ptr_latch, :dout] => :ex4_ls_ptr_q

  instance :ex4_ls_data_latch, TriRlmregP30
  port :vdd => [:ex4_ls_data_latch, :vd]
  port :gnd => [:ex4_ls_data_latch, :gd]
  port :clk => [:ex4_ls_data_latch, :clk]
  port :rst => [:ex4_ls_data_latch, :rst]
  port :ex4_act => [:ex4_ls_data_latch, :act]
  port :force_t => [:ex4_ls_data_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_ls_data_latch, :thold_b]
  port :d_mode => [:ex4_ls_data_latch, :d_mode]
  port :sg_0 => [:ex4_ls_data_latch, :sg]
  port :delay_lclkr => [:ex4_ls_data_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_ls_data_latch, :mpw1_b]
  port :mpw2_b => [:ex4_ls_data_latch, :mpw2_b]
  port :ex4_ls_data_latch_scin => [:ex4_ls_data_latch, :scin]
  port :ex4_ls_data_d => [:ex4_ls_data_latch, :din]
  port [:ex4_ls_data_latch, :scout] => :ex4_ls_data_latch_scout
  port [:ex4_ls_data_latch, :dout] => :ex4_ls_data_q

  instance :ex4_ls_update_latch, TriRlmlatchP
  port :vdd => [:ex4_ls_update_latch, :vd]
  port :gnd => [:ex4_ls_update_latch, :gd]
  port :clk => [:ex4_ls_update_latch, :clk]
  port :rst => [:ex4_ls_update_latch, :rst]
  port :ex4_act => [:ex4_ls_update_latch, :act]
  port :force_t => [:ex4_ls_update_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_ls_update_latch, :thold_b]
  port :d_mode => [:ex4_ls_update_latch, :d_mode]
  port :sg_0 => [:ex4_ls_update_latch, :sg]
  port :delay_lclkr => [:ex4_ls_update_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_ls_update_latch, :mpw1_b]
  port :mpw2_b => [:ex4_ls_update_latch, :mpw2_b]
  port :ex4_ls_update_latch_scin => [:ex4_ls_update_latch, :scin]
  port :ex4_ls_update_d => [:ex4_ls_update_latch, :din]
  port [:ex4_ls_update_latch, :scout] => :ex4_ls_update_latch_scout
  port [:ex4_ls_update_latch, :dout] => :ex4_ls_update_q

  instance :ex4_redirect_latch, TriRlmregP29
  port :vdd => [:ex4_redirect_latch, :vd]
  port :gnd => [:ex4_redirect_latch, :gd]
  port :clk => [:ex4_redirect_latch, :clk]
  port :rst => [:ex4_redirect_latch, :rst]
  port :tiup => [:ex4_redirect_latch, :act]
  port :force_t => [:ex4_redirect_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_redirect_latch, :thold_b]
  port :d_mode => [:ex4_redirect_latch, :d_mode]
  port :sg_0 => [:ex4_redirect_latch, :sg]
  port :delay_lclkr => [:ex4_redirect_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_redirect_latch, :mpw1_b]
  port :mpw2_b => [:ex4_redirect_latch, :mpw2_b]
  port :ex4_redirect_latch_scin => [:ex4_redirect_latch, :scin]
  port :ex4_redirect_d => [:ex4_redirect_latch, :din]
  port [:ex4_redirect_latch, :scout] => :ex4_redirect_latch_scout
  port [:ex4_redirect_latch, :dout] => :ex4_redirect_q

  instance :ex4_itag_saved_val_latch, TriRlmregP29
  port :vdd => [:ex4_itag_saved_val_latch, :vd]
  port :gnd => [:ex4_itag_saved_val_latch, :gd]
  port :clk => [:ex4_itag_saved_val_latch, :clk]
  port :rst => [:ex4_itag_saved_val_latch, :rst]
  port :tiup => [:ex4_itag_saved_val_latch, :act]
  port :force_t => [:ex4_itag_saved_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_itag_saved_val_latch, :thold_b]
  port :d_mode => [:ex4_itag_saved_val_latch, :d_mode]
  port :sg_0 => [:ex4_itag_saved_val_latch, :sg]
  port :delay_lclkr => [:ex4_itag_saved_val_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_itag_saved_val_latch, :mpw1_b]
  port :mpw2_b => [:ex4_itag_saved_val_latch, :mpw2_b]
  port :ex4_itag_saved_val_latch_scin => [:ex4_itag_saved_val_latch, :scin]
  port :ex4_itag_saved_val_d => [:ex4_itag_saved_val_latch, :din]
  port [:ex4_itag_saved_val_latch, :scout] => :ex4_itag_saved_val_latch_scout
  port [:ex4_itag_saved_val_latch, :dout] => :ex4_itag_saved_val_q

  instance :ex4_lr_we_latch, TriRlmlatchP
  port :vdd => [:ex4_lr_we_latch, :vd]
  port :gnd => [:ex4_lr_we_latch, :gd]
  port :clk => [:ex4_lr_we_latch, :clk]
  port :rst => [:ex4_lr_we_latch, :rst]
  port :tiup => [:ex4_lr_we_latch, :act]
  port :force_t => [:ex4_lr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_lr_we_latch, :thold_b]
  port :d_mode => [:ex4_lr_we_latch, :d_mode]
  port :sg_0 => [:ex4_lr_we_latch, :sg]
  port :delay_lclkr => [:ex4_lr_we_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_lr_we_latch, :mpw1_b]
  port :mpw2_b => [:ex4_lr_we_latch, :mpw2_b]
  port :ex4_lr_we_latch_scin => [:ex4_lr_we_latch, :scin]
  port :ex4_lr_we_d => [:ex4_lr_we_latch, :din]
  port [:ex4_lr_we_latch, :scout] => :ex4_lr_we_latch_scout
  port [:ex4_lr_we_latch, :dout] => :ex4_lr_we_q

  instance :ex4_lr_wd_latch, TriRlmregP
  port :vdd => [:ex4_lr_wd_latch, :vd]
  port :gnd => [:ex4_lr_wd_latch, :gd]
  port :clk => [:ex4_lr_wd_latch, :clk]
  port :rst => [:ex4_lr_wd_latch, :rst]
  port :ex4_lr_we_d => [:ex4_lr_wd_latch, :act]
  port :force_t => [:ex4_lr_wd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_lr_wd_latch, :thold_b]
  port :d_mode => [:ex4_lr_wd_latch, :d_mode]
  port :sg_0 => [:ex4_lr_wd_latch, :sg]
  port :delay_lclkr => [:ex4_lr_wd_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_lr_wd_latch, :mpw1_b]
  port :mpw2_b => [:ex4_lr_wd_latch, :mpw2_b]
  port :ex4_lr_wd_latch_scin => [:ex4_lr_wd_latch, :scin]
  port :ex4_lr_wd_d => [:ex4_lr_wd_latch, :din]
  port [:ex4_lr_wd_latch, :scout] => :ex4_lr_wd_latch_scout
  port [:ex4_lr_wd_latch, :dout] => :ex4_lr_wd_q

  instance :ex4_ctr_we_latch, TriRlmlatchP
  port :vdd => [:ex4_ctr_we_latch, :vd]
  port :gnd => [:ex4_ctr_we_latch, :gd]
  port :clk => [:ex4_ctr_we_latch, :clk]
  port :rst => [:ex4_ctr_we_latch, :rst]
  port :tiup => [:ex4_ctr_we_latch, :act]
  port :force_t => [:ex4_ctr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_ctr_we_latch, :thold_b]
  port :d_mode => [:ex4_ctr_we_latch, :d_mode]
  port :sg_0 => [:ex4_ctr_we_latch, :sg]
  port :delay_lclkr => [:ex4_ctr_we_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_ctr_we_latch, :mpw1_b]
  port :mpw2_b => [:ex4_ctr_we_latch, :mpw2_b]
  port :ex4_ctr_we_latch_scin => [:ex4_ctr_we_latch, :scin]
  port :ex4_ctr_we_d => [:ex4_ctr_we_latch, :din]
  port [:ex4_ctr_we_latch, :scout] => :ex4_ctr_we_latch_scout
  port [:ex4_ctr_we_latch, :dout] => :ex4_ctr_we_q

  instance :ex4_ctr_wd_latch, TriRlmregP
  port :vdd => [:ex4_ctr_wd_latch, :vd]
  port :gnd => [:ex4_ctr_wd_latch, :gd]
  port :clk => [:ex4_ctr_wd_latch, :clk]
  port :rst => [:ex4_ctr_wd_latch, :rst]
  port :ex4_ctr_we_d => [:ex4_ctr_wd_latch, :act]
  port :force_t => [:ex4_ctr_wd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_ctr_wd_latch, :thold_b]
  port :d_mode => [:ex4_ctr_wd_latch, :d_mode]
  port :sg_0 => [:ex4_ctr_wd_latch, :sg]
  port :delay_lclkr => [:ex4_ctr_wd_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_ctr_wd_latch, :mpw1_b]
  port :mpw2_b => [:ex4_ctr_wd_latch, :mpw2_b]
  port :ex4_ctr_wd_latch_scin => [:ex4_ctr_wd_latch, :scin]
  port :ex4_ctr_wd_d => [:ex4_ctr_wd_latch, :din]
  port [:ex4_ctr_wd_latch, :scout] => :ex4_ctr_wd_latch_scout
  port [:ex4_ctr_wd_latch, :dout] => :ex4_ctr_wd_q

  instance :ex4_cr_we_latch, TriRlmlatchP
  port :vdd => [:ex4_cr_we_latch, :vd]
  port :gnd => [:ex4_cr_we_latch, :gd]
  port :clk => [:ex4_cr_we_latch, :clk]
  port :rst => [:ex4_cr_we_latch, :rst]
  port :tiup => [:ex4_cr_we_latch, :act]
  port :force_t => [:ex4_cr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_cr_we_latch, :thold_b]
  port :d_mode => [:ex4_cr_we_latch, :d_mode]
  port :sg_0 => [:ex4_cr_we_latch, :sg]
  port :delay_lclkr => [:ex4_cr_we_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_cr_we_latch, :mpw1_b]
  port :mpw2_b => [:ex4_cr_we_latch, :mpw2_b]
  port :ex4_cr_we_latch_scin => [:ex4_cr_we_latch, :scin]
  port :ex4_cr_we_d => [:ex4_cr_we_latch, :din]
  port [:ex4_cr_we_latch, :scout] => :ex4_cr_we_latch_scout
  port [:ex4_cr_we_latch, :dout] => :ex4_cr_we_q

  instance :ex4_cr_wd_latch, TriRlmregP14
  port :vdd => [:ex4_cr_wd_latch, :vd]
  port :gnd => [:ex4_cr_wd_latch, :gd]
  port :clk => [:ex4_cr_wd_latch, :clk]
  port :rst => [:ex4_cr_wd_latch, :rst]
  port :ex4_cr_we_d => [:ex4_cr_wd_latch, :act]
  port :force_t => [:ex4_cr_wd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_cr_wd_latch, :thold_b]
  port :d_mode => [:ex4_cr_wd_latch, :d_mode]
  port :sg_0 => [:ex4_cr_wd_latch, :sg]
  port :delay_lclkr => [:ex4_cr_wd_latch, :delay_lclkr]
  port :mpw1_b => [:ex4_cr_wd_latch, :mpw1_b]
  port :mpw2_b => [:ex4_cr_wd_latch, :mpw2_b]
  port :ex4_cr_wd_latch_scin => [:ex4_cr_wd_latch, :scin]
  port :ex4_cr_wd_d => [:ex4_cr_wd_latch, :din]
  port [:ex4_cr_wd_latch, :scout] => :ex4_cr_wd_latch_scout
  port [:ex4_cr_wd_latch, :dout] => :ex4_cr_wd_q

  instance :ex4_perf_event, TriRlmregP14
  port :vdd => [:ex4_perf_event, :vd]
  port :gnd => [:ex4_perf_event, :gd]
  port :clk => [:ex4_perf_event, :clk]
  port :rst => [:ex4_perf_event, :rst]
  port :tiup => [:ex4_perf_event, :act]
  port :force_t => [:ex4_perf_event, :force_t]
  port :func_sl_thold_0_b => [:ex4_perf_event, :thold_b]
  port :d_mode => [:ex4_perf_event, :d_mode]
  port :sg_0 => [:ex4_perf_event, :sg]
  port :delay_lclkr => [:ex4_perf_event, :delay_lclkr]
  port :mpw1_b => [:ex4_perf_event, :mpw1_b]
  port :mpw2_b => [:ex4_perf_event, :mpw2_b]
  port :ex4_perf_event_scin => [:ex4_perf_event, :scin]
  port :ex4_perf_event_d => [:ex4_perf_event, :din]
  port [:ex4_perf_event, :scout] => :ex4_perf_event_scout
  port [:ex4_perf_event, :dout] => :ex4_perf_event_q

  instance :spr_msr_cm_latch, TriRlmregP29
  port :vdd => [:spr_msr_cm_latch, :vd]
  port :gnd => [:spr_msr_cm_latch, :gd]
  port :clk => [:spr_msr_cm_latch, :clk]
  port :rst => [:spr_msr_cm_latch, :rst]
  port :tiup => [:spr_msr_cm_latch, :act]
  port :force_t => [:spr_msr_cm_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_cm_latch, :thold_b]
  port :d_mode => [:spr_msr_cm_latch, :d_mode]
  port :sg_0 => [:spr_msr_cm_latch, :sg]
  port :delay_lclkr => [:spr_msr_cm_latch, :delay_lclkr]
  port :mpw1_b => [:spr_msr_cm_latch, :mpw1_b]
  port :mpw2_b => [:spr_msr_cm_latch, :mpw2_b]
  port :spr_msr_cm_latch_scin => [:spr_msr_cm_latch, :scin]
  port :spr_msr_cm => [:spr_msr_cm_latch, :din]
  port [:spr_msr_cm_latch, :scout] => :spr_msr_cm_latch_scout
  port [:spr_msr_cm_latch, :dout] => :spr_msr_cm_q

  instance :perv_2to1_reg, TriPlat33
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat33
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :clkoff_b => [:perv_lcbor, :clkoff_b]
  port :func_sl_thold_0 => [:perv_lcbor, :thold]
  port :sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :func_sl_thold_0_b

  behavior do
    d_mode_dc <= lit(0, width: 1)
    mpw1_dc_b <= lit(0, width: 1)
    mpw2_dc_b <= lit(0, width: 1)
    delay_lclkr_dc <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    iu_br_flush_d <= iu_br_flush
    iu_br_flush_ifar_d <= iu_br_t0_flush_ifar
    ex0_vld_d <= (rv_br_vld & (~iu_br_flush_q))
    ex0_vld <= mux(dec_br_ex0_act, ex0_vld_q, lit(0, width: 1))
    ex1_vld_d <= mux((rv_br_ex0_fusion | reduce_or(ex1_vld_q)), ((ex0_vld & (~iu_br_flush_q)) & (~rv_br_ex0_spec_flush)), lit(0, width: 1))
    ex1_act <= reduce_or((ex0_vld & (~iu_br_flush_q)))
    ex1_fusion_d <= rv_br_ex0_fusion
    ex1_instr_d <= rv_br_ex0_instr
    ex1_ifar_d <= rv_br_ex0_ifar
    ex1_itag_d <= rv_br_ex0_itag
    ex1_lr_wa_d <= rv_br_ex0_t3_p[2..0]
    ex1_ctr_wa_d <= rv_br_ex0_t2_p[2..0]
    ex1_cr_wa_d <= rv_br_ex0_t3_p[4..0]
    ex1_pred_d <= rv_br_ex0_pred
    ex1_bta_val_d <= rv_br_ex0_bta_val
    ex1_pred_bta_d <= rv_br_ex0_pred_bta
    ex1_ls_ptr_d <= rv_br_ex0_ls_ptr
    ex1_bh_update_d <= rv_br_ex0_bh_update
    ex1_gshare_d <= rv_br_ex0_gshare
    _ex2_vld_d_1 = mux((rv_br_ex0_fusion == lit(0, width: 1)), ((ex0_vld & (~iu_br_flush_q)) & (~rv_br_ex0_spec_flush)), lit(0, width: 1))
    ex2_vld_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ((ex1_vld_q & (~iu_br_flush_q)) & (~rv_br_ex1_spec_flush)), _ex2_vld_d_1)
    ex2_act <= reduce_or(((ex0_vld | ex1_vld_q) & (~iu_br_flush_q)))
    ex2_slow_d <= (reduce_or(ex1_vld_q) == lit(1, width: 1))
    ex2_fusion_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_fusion_q, rv_br_ex0_fusion)
    ex2_instr_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_instr_q, rv_br_ex0_instr)
    ex2_ifar_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_ifar_q, rv_br_ex0_ifar)
    ex2_itag_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_itag_q, rv_br_ex0_itag)
    ex2_lr_wa_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_lr_wa_q, rv_br_ex0_t3_p[2..0])
    ex2_ctr_wa_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_ctr_wa_q, rv_br_ex0_t2_p[2..0])
    ex2_cr_wa_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_cr_wa_q, rv_br_ex0_t3_p[4..0])
    ex2_pred_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_pred_q, rv_br_ex0_pred)
    ex2_bta_val_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_bta_val_q, rv_br_ex0_bta_val)
    ex2_pred_bta_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_pred_bta_q, rv_br_ex0_pred_bta)
    ex2_ls_ptr_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_ls_ptr_q, rv_br_ex0_ls_ptr)
    ex2_bh_update_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_bh_update_q, rv_br_ex0_bh_update)
    ex2_gshare_d <= mux((reduce_or(ex1_vld_q) == lit(1, width: 1)), ex1_gshare_q, rv_br_ex0_gshare)
    ex3_vld_d <= mux((ex2_slow_q == lit(1, width: 1)), ((ex2_vld_q & (~iu_br_flush_q)) & (~bp_br_ex2_abort).replicate(1)), ((ex2_vld_q & (~iu_br_flush_q)) & (~rv_br_ex1_spec_flush)))
    ex3_act <= reduce_or((ex2_vld_q & (~iu_br_flush_q)))
    ex3_slow_d <= ex2_slow_q
    ex3_fusion_d <= ex2_fusion_q
    ex3_instr_d <= ex2_instr_q[25..0]
    ex3_ifar_d <= ex2_ifar_q
    ex3_itag_d <= ex2_itag_q
    ex3_lr_wa_d <= ex2_lr_wa_q
    ex3_ctr_wa_d <= ex2_ctr_wa_q
    ex3_cr_wa_d <= ex2_cr_wa_q
    ex3_pred_d <= ex2_pred_q
    ex3_bta_val_d <= ex2_bta_val_q
    ex3_pred_bta_d <= ex2_pred_bta_q
    ex3_ls_ptr_d <= ex2_ls_ptr_q
    ex3_bh_update_d <= ex2_bh_update_q
    ex3_gshare_d <= ex2_gshare_q
    _ex4_vld_d_2 = (((((ex3_is_b_q | ex3_is_bc_q) | ex3_is_bclr_q) | ex3_is_bcctr_q) | ex3_is_bctar_q) | ex3_is_crand_q)
    _ex4_vld_d_3 = (((((_ex4_vld_d_2 | ex3_is_crandc_q) | ex3_is_creqv_q) | ex3_is_crnand_q) | ex3_is_crnor_q) | ex3_is_cror_q)
    _ex4_vld_d_4 = mux((((_ex4_vld_d_3 | ex3_is_crorc_q) | ex3_is_crxor_q) | ex3_is_mcrf_q), ((ex3_vld_q & (~iu_br_flush_q)) & (~bp_br_ex2_abort).replicate(1)), lit(0, width: 1))
    ex4_vld_d <= mux((ex3_slow_q & (((_ex4_vld_d_3 | ex3_is_crorc_q) | ex3_is_crxor_q) | ex3_is_mcrf_q)), (ex3_vld_q & (~iu_br_flush_q)), _ex4_vld_d_4)
    ex4_act <= reduce_or(ex4_vld_d)
    ex4_slow_d <= ex3_slow_q
    ex4_itag_d <= ex3_itag_q
    ex4_lr_wa_d <= ex3_lr_wa_q
    ex4_ctr_wa_d <= ex3_ctr_wa_q
    ex4_cr_wa_d <= ex3_cr_wa_q
    br_iu_execute_vld <= ex4_vld_q
    br_iu_itag <= ex4_itag_q
    br_iu_taken <= ex4_taken_q
    br_iu_bta <= ex4_bta_q
    br_iu_redirect <= ex4_redirect_q
    br_iu_gshare <= ex4_gshare_q
    br_iu_ls_ptr <= ex4_ls_ptr_q
    br_iu_ls_data <= ex4_ls_data_q
    br_iu_ls_update <= ex4_ls_update_q
    br_lr_we <= mux((ex3_slow_q == lit(1, width: 1)), ex4_lr_we_d, mux((ex4_slow_q == lit(0, width: 1)), ex4_lr_we_q, lit(0, width: 1)))
    br_lr_wd <= mux((ex3_slow_q == lit(1, width: 1)), ex4_lr_wd_d, ex4_lr_wd_q)
    br_ctr_we <= mux((ex3_slow_q == lit(1, width: 1)), ex4_ctr_we_d, mux((ex4_slow_q == lit(0, width: 1)), ex4_ctr_we_q, lit(0, width: 1)))
    br_ctr_wd <= mux((ex3_slow_q == lit(1, width: 1)), ex4_ctr_wd_d, ex4_ctr_wd_q)
    br_cr_we <= mux((ex3_slow_q == lit(1, width: 1)), ex4_cr_we_d, mux((ex4_slow_q == lit(0, width: 1)), ex4_cr_we_q, lit(0, width: 1)))
    br_cr_wd <= mux((ex3_slow_q == lit(1, width: 1)), ex4_cr_wd_d, ex4_cr_wd_q)
    br_dec_ex3_execute_vld <= mux((ex3_slow_q == lit(1, width: 1)), ex4_vld_d, mux((ex4_slow_q == lit(0, width: 1)), ex4_vld_q, lit(0, width: 1)))
    ex3_cr1_d <= byp_br_ex2_cr1
    ex3_cr2_d <= byp_br_ex2_cr2
    ex3_cr3_d <= byp_br_ex2_cr3
    ex3_ctr_d <= byp_br_ex2_ctr
    ex3_lr1_d <= byp_br_ex2_lr1
    ex3_lr2_d <= byp_br_ex2_lr2
    ex3_cr1 <= mux((ex3_slow_q == lit(1, width: 1)), ex3_cr1_q, ex3_cr1_d)
    ex3_cr2 <= mux((ex3_slow_q == lit(1, width: 1)), ex3_cr2_q, ex3_cr2_d)
    ex3_cr3_branch <= mux((ex3_fusion_q == lit(1, width: 1)), mux_br_ex3_cr, mux((ex3_slow_q == lit(1, width: 1)), ex3_cr3_q, ex3_cr3_d))
    ex3_cr3_logical <= mux((ex3_slow_q == lit(1, width: 1)), ex3_cr3_q, ex3_cr3_d)
    ex3_ctr <= mux((ex3_slow_q == lit(1, width: 1)), ex3_ctr_q, ex3_ctr_d)
    ex3_lr <= mux((ex3_fusion_q == lit(1, width: 1)), ex3_lr2_q, mux((ex3_slow_q == lit(1, width: 1)), ex3_lr1_q, ex3_lr1_d))
    ex3_is_b_d <= (ex2_instr_q[31..26] == lit(18, width: 6))
    ex3_is_bc_d <= (ex2_instr_q[31..26] == lit(16, width: 6))
    ex3_is_bclr_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(16, width: 10)))
    ex3_is_bcctr_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(0x210, width: 10)))
    ex3_is_bctar_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(0x230, width: 10)))
    ex3_is_mcrf_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(0, width: 10)))
    ex3_bo <= ex3_instr_q[25..21]
    ex3_bi <= ex3_instr_q[20..16]
    ex3_aa <= ex3_instr_q[1]
    ex3_lk <= ex3_instr_q[0]
    ex3_bh <= ex3_instr_q[12..11]
    _ex3_getnia_5 = (((ex3_is_bc_q == lit(1, width: 1)) & (ex3_bo == lit(20, width: 5))) & (ex3_bi == lit(31, width: 5)))
    ex3_getNIA <= (((_ex3_getnia_5 & (ex3_bd == lit(1, width: 62))) & (ex3_aa == lit(0, width: 1))) & (ex3_lk == lit(1, width: 1)))
    ex2_aa <= ex2_instr_q[1]
    ex3_ctr_one <= ((~reduce_or(ex3_ctr[63..1])) & ex3_ctr[0])
    ex3_ctr_one_b <= (~ex3_ctr_one)
    _ex3_cr_bit_6 = ((ex3_cr3_branch[3] & (ex3_bi[1..0] == lit(0, width: 2))) | (ex3_cr3_branch[2] & (ex3_bi[1..0] == lit(1, width: 2))))
    ex3_cr_bit <= ((_ex3_cr_bit_6 | (ex3_cr3_branch[1] & (ex3_bi[1..0] == lit(2, width: 2)))) | (ex3_cr3_branch[0] & (ex3_bi[1..0] == lit(3, width: 2))))
    ex3_br_taken <= ((ex3_bo[2] | (ex3_ctr_one_b ^ ex3_bo[1])) & (ex3_bo[4] | (~(ex3_cr_bit ^ ex3_bo[3]))))
    ex4_taken_d <= (ex3_is_b_q | ((((ex3_is_bc_q | ex3_is_bclr_q) | ex3_is_bcctr_q) | ex3_is_bctar_q) & ex3_br_taken))
    ex2_abs <= mux((ex3_is_b_d == lit(1, width: 1)), ex2_li, ex2_bd)
    br_upper_ifar_mux <= mux(ex2_vld_q, br_upper_ifar_q, lit(0, width: 42))
    ex2_ifar <= cat(br_upper_ifar_mux, ex2_ifar_q)
    ex2_off <= (ex2_abs + ex2_ifar).resize(62)
    ex2_bta <= mux((ex2_aa == lit(1, width: 1)), ex2_abs, ex2_off)
    ex2_nia_pre <= (ex2_ifar + lit(1, width: 62)).resize(62)
    ex3_bta_d <= ex2_bta
    ex3_nia_d <= ex2_nia
    _ex3_bta_pre_7 = (mux((ex3_is_bclr_q == lit(1, width: 1)), ex3_lr[63..2], lit(0, width: 62)) | mux((ex3_is_bcctr_q == lit(1, width: 1)), ex3_ctr[63..2], lit(0, width: 62)))
    _ex3_bta_pre_8 = mux(((ex3_is_b_q == lit(1, width: 1)) | (ex3_is_bc_q == lit(1, width: 1))), ex3_bta_q, lit(0, width: 62))
    ex3_bta_pre <= ((_ex3_bta_pre_7 | mux((ex3_is_bctar_q == lit(1, width: 1)), ex3_lr[63..2], lit(0, width: 62))) | _ex3_bta_pre_8)
    ex4_bta_d <= (mux((ex4_taken_d == lit(1, width: 1)), ex3_bta, lit(0, width: 62)) | mux((ex4_taken_d == lit(0, width: 1)), ex3_nia_q, lit(0, width: 62)))
    ex3_nia <= ex3_nia_q
    _ex4_redirect_d_9 = cat(
      ex3_bta_61_61, ex3_bta_60_60, ex3_bta_59_59, ex3_bta_58_58, ex3_bta_57_57, ex3_bta_56_56,
      ex3_bta_55_55, ex3_bta_54_54, ex3_bta_53_53, ex3_bta_52_52, ex3_bta_51_51, ex3_bta_50_50,
      ex3_bta_49_49, ex3_bta_48_48, ex3_bta_47_47, ex3_bta_46_46, ex3_bta_45_45, ex3_bta_44_44,
      ex3_bta_43_43, ex3_bta_42_42, ex3_bta_41_41, ex3_bta_40_40, ex3_bta_39_39, ex3_bta_38_38,
      ex3_bta_37_37, ex3_bta_36_36, ex3_bta_35_35, ex3_bta_34_34, ex3_bta_33_33, ex3_bta_32_32,
      ex3_bta_31_31, ex3_bta_30_30, ex3_bta_29_29, ex3_bta_28_28, ex3_bta_27_27, ex3_bta_26_26,
      ex3_bta_25_25, ex3_bta_24_24, ex3_bta_23_23, ex3_bta_22_22, ex3_bta_21_21, ex3_bta_20_20
    )
    _ex4_redirect_d_10 = ((ex4_taken_d ^ ex3_pred_q) | ((ex4_taken_d & ex3_pred_q) & (_ex4_redirect_d_9 != br_upper_ifar_q)))
    _ex4_redirect_d_11 = (((ex4_taken_d & ex3_pred_q) & ex3_bta_val_q) & (ex3_bta != cat(br_upper_ifar_q, ex3_pred_bta_q)))
    ex4_redirect_d <= ((ex3_itag_priority & (~iu_br_flush_q)) & (_ex4_redirect_d_10 | _ex4_redirect_d_11))
    _ex3_itag_priority_12 = (((ex3_itag_q[6] == ex4_itag_saved_q[6]) & (ex3_itag_q[5..0] < ex4_itag_saved_q[5..0])) | ((ex3_itag_q[6] != ex4_itag_saved_q[6]) & (ex3_itag_q[5..0] > ex4_itag_saved_q[5..0])))
    ex3_itag_priority <= ((ex3_vld_q & (~(bp_br_ex2_abort & (~ex3_slow_q)))) & (_ex3_itag_priority_12 | (~ex4_itag_saved_val_q)))
    ex4_itag_saved_d <= mux((ex4_redirect_d == lit(1, width: 1)), ex3_itag_q, ex4_itag_saved_q)
    ex4_itag_saved_val_d <= mux((iu_br_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((ex4_redirect_d == lit(1, width: 1)), lit(1, width: 1), ex4_itag_saved_val_q))
    br_upper_ifar_d <= iu_br_flush_ifar_q
    ex3_ls_push <= ((((reduce_or(ex4_vld_d) & ex4_taken_d) & (~ex3_is_bclr_q)) & ex3_lk) & (~ex3_getNIA))
    ex3_ls_pop <= (((reduce_or(ex4_vld_d) & ex4_taken_d) & ex3_is_bclr_q) & (ex3_bh == lit(0, width: 2)))
    ex3_ls_unpop <= (((reduce_or(ex4_vld_d) & (~ex4_taken_d)) & ex3_is_bclr_q) & (ex3_bh == lit(0, width: 2)))
    _ex4_ls_ptr_d_13 = mux(((ex3_ls_push == lit(0, width: 1)) & (ex3_ls_pop == lit(1, width: 1))), (ex3_ls_ptr_q - lit(1, width: 3)), ex3_ls_ptr_q)
    ex4_ls_ptr_d <= mux(((ex3_ls_push == lit(1, width: 1)) & (ex3_ls_pop == lit(0, width: 1))), (ex3_ls_ptr_q + lit(1, width: 3)).resize(3), _ex4_ls_ptr_d_13)
    ex4_ls_data_d <= mux((ex3_ls_unpop == lit(1, width: 1)), ex3_pred_bta_q, ex3_nia[19..0])
    ex4_ls_update_d <= (ex3_ls_push | ex3_ls_unpop)
    _ex4_lr_we_d_14 = (reduce_or(ex4_vld_d) & ((((ex3_is_b_q | ex3_is_bc_q) | ex3_is_bclr_q) | ex3_is_bcctr_q) | ex3_is_bctar_q))
    ex4_lr_we_d <= (_ex4_lr_we_d_14 & ex3_lk)
    ex4_lr_wd_d <= cat(ex3_nia, lit(0, width: 2))
    ex4_ctr_we_d <= ((reduce_or(ex4_vld_d) & (((ex3_is_bc_q | ex3_is_bclr_q) | ex3_is_bcctr_q) | ex3_is_bctar_q)) & (~ex3_bo[2]))
    ex4_ctr_wd_d <= (ex3_ctr - lit(1, width: 64))
    ex3_is_crand_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(0x101, width: 10)))
    ex3_is_crandc_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(129, width: 10)))
    ex3_is_creqv_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(0x121, width: 10)))
    ex3_is_crnand_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(225, width: 10)))
    ex3_is_crnor_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(33, width: 10)))
    ex3_is_cror_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(0x1c1, width: 10)))
    ex3_is_crorc_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(0x1a1, width: 10)))
    ex3_is_crxor_d <= ((ex2_instr_q[31..26] == lit(19, width: 6)) & (ex2_instr_q[10..1] == lit(193, width: 10)))
    ex3_bt <= ex3_instr_q[25..21]
    ex3_ba <= ex3_instr_q[20..16]
    ex3_bb <= ex3_instr_q[15..11]
    _ex3_cra_15 = ((ex3_cr3_logical[3] & (ex3_ba[1..0] == lit(0, width: 2))) | (ex3_cr3_logical[2] & (ex3_ba[1..0] == lit(1, width: 2))))
    ex3_cra <= ((_ex3_cra_15 | (ex3_cr3_logical[1] & (ex3_ba[1..0] == lit(2, width: 2)))) | (ex3_cr3_logical[0] & (ex3_ba[1..0] == lit(3, width: 2))))
    _ex3_crb_16 = ((ex3_cr2[3] & (ex3_bb[1..0] == lit(0, width: 2))) | (ex3_cr2[2] & (ex3_bb[1..0] == lit(1, width: 2))))
    ex3_crb <= ((_ex3_crb_16 | (ex3_cr2[1] & (ex3_bb[1..0] == lit(2, width: 2)))) | (ex3_cr2[0] & (ex3_bb[1..0] == lit(3, width: 2))))
    ex3_crand <= (ex3_cra & ex3_crb)
    ex3_crandc <= (ex3_cra & (~ex3_crb))
    ex3_creqv <= (~(ex3_cra ^ ex3_crb))
    ex3_crnand <= (~(ex3_cra & ex3_crb))
    ex3_crnor <= (~(ex3_cra | ex3_crb))
    ex3_cror <= (ex3_cra | ex3_crb)
    ex3_crorc <= (ex3_cra | (~ex3_crb))
    ex3_crxor <= (ex3_cra ^ ex3_crb)
    _ex3_crt_17 = (((ex3_crand & ex3_is_crand_q) | (ex3_crandc & ex3_is_crandc_q)) | (ex3_creqv & ex3_is_creqv_q))
    _ex3_crt_18 = (((_ex3_crt_17 | (ex3_crnand & ex3_is_crnand_q)) | (ex3_crnor & ex3_is_crnor_q)) | (ex3_cror & ex3_is_cror_q))
    ex3_crt <= ((_ex3_crt_18 | (ex3_crorc & ex3_is_crorc_q)) | (ex3_crxor & ex3_is_crxor_q))
    _ex4_cr_we_d_19 = (((((ex3_is_crand_q | ex3_is_crandc_q) | ex3_is_creqv_q) | ex3_is_crnand_q) | ex3_is_crnor_q) | ex3_is_cror_q)
    ex4_cr_we_d <= (reduce_or(ex4_vld_d) & (((_ex4_cr_we_d_19 | ex3_is_crorc_q) | ex3_is_crxor_q) | ex3_is_mcrf_q))
    br_iu_perf_events <= ex4_perf_event_q
    _siv_20 = cat(
      iu_br_flush_latch_scout, xhdl5_thread_regs_0_iu_br_flush_ifar_latch_scout,
      xhdl5_thread_regs_0_ex4_itag_saved_latch_scout, ex4_itag_saved_val_latch_scout,
      ex3_cr1_latch_scout, ex3_cr2_latch_scout, ex3_cr3_latch_scout, ex3_ctr_latch_scout,
      ex3_lr1_latch_scout, ex3_lr2_latch_scout, ex1_vld_latch_scout, ex1_fusion_latch_scout,
      ex1_instr_latch_scout, ex1_ifar_latch_scout, ex1_itag_latch_scout, ex1_lr_wa_latch_scout,
      ex1_cr_wa_latch_scout, ex1_ctr_wa_latch_scout, ex1_pred_latch_scout, ex1_bta_val_latch_scout,
      ex1_pred_bta_latch_scout, ex1_bh_update_latch_scout, ex1_gshare_latch_scout,
      ex1_ls_ptr_latch_scout, ex2_vld_latch_scout, ex2_slow_latch_scout, ex2_fusion_latch_scout,
      ex2_instr_latch_scout, ex2_ifar_latch_scout, ex2_itag_latch_scout, ex2_lr_wa_latch_scout,
      ex2_cr_wa_latch_scout, ex2_ctr_wa_latch_scout, ex2_pred_latch_scout, ex2_bta_val_latch_scout,
      ex2_pred_bta_latch_scout, ex2_bh_update_latch_scout, ex2_gshare_latch_scout,
      ex2_ls_ptr_latch_scout, ex3_vld_latch_scout, ex3_slow_latch_scout, ex3_fusion_latch_scout,
      ex3_instr_latch_scout, ex3_ifar_latch_scout, ex3_bta_latch_scout, ex3_nia_latch_scout,
      ex3_itag_latch_scout, ex3_lr_wa_latch_scout, ex3_cr_wa_latch_scout, ex3_ctr_wa_latch_scout,
      ex3_pred_latch_scout, ex3_bta_val_latch_scout, ex3_pred_bta_latch_scout,
      ex3_bh_update_latch_scout, ex3_gshare_latch_scout, ex3_ls_ptr_latch_scout, ex3_is_b_latch_scout,
      ex3_is_bc_latch_scout, ex3_is_bclr_latch_scout, ex3_is_bcctr_latch_scout,
      ex3_is_bctar_latch_scout, ex3_is_mcrf_latch_scout, ex3_is_crand_latch_scout,
      ex3_is_crandc_latch_scout, ex3_is_creqv_latch_scout, ex3_is_crnand_latch_scout,
      ex3_is_crnor_latch_scout, ex3_is_cror_latch_scout, ex3_is_crorc_latch_scout,
      ex3_is_crxor_latch_scout, xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_scout, ex4_vld_latch_scout,
      ex4_slow_latch_scout, ex4_itag_latch_scout, ex4_lr_wa_latch_scout, ex4_cr_wa_latch_scout,
      ex4_ctr_wa_latch_scout, ex4_taken_latch_scout, ex4_bta_latch_scout, ex4_gshare_latch_scout,
      ex4_ls_ptr_latch_scout, ex4_ls_data_latch_scout, ex4_ls_update_latch_scout,
      ex4_redirect_latch_scout, ex4_lr_we_latch_scout, ex4_lr_wd_latch_scout, ex4_cr_we_latch_scout,
      ex4_cr_wd_latch_scout, ex4_perf_event_scout, spr_msr_cm_latch_scout, ex4_ctr_we_latch_scout,
      ex4_ctr_wd_latch_scout
    )
    siv <= cat(_siv_20, scan_in)
    scan_out <= ex0_vld_latch_scout
    ex0_vld_latch_scin <= iu_br_flush_latch_scout
    iu_br_flush_latch_scin <= xhdl5_thread_regs_0_iu_br_flush_ifar_latch_scout[41]
    xhdl5_thread_regs_0_iu_br_flush_ifar_latch_scin <= cat(
      xhdl5_thread_regs_0_iu_br_flush_ifar_latch_scout[40..0],
      xhdl5_thread_regs_0_ex4_itag_saved_latch_scout[6]
    )
    iu_br_flush_ifar_q <= xhdl5_thread_regs_0_iu_br_flush_ifar_latch_dout
    xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[41]
    xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[40]
    xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[39]
    xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[38]
    xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[37]
    xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[36]
    xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[35]
    xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[34]
    xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[33]
    xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[32]
    xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[31]
    xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[30]
    xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[29]
    xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[28]
    xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[27]
    xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[26]
    xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[25]
    xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[24]
    xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[23]
    xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[22]
    xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[21]
    xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[20]
    xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[19]
    xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[18]
    xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[17]
    xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[16]
    xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[15]
    xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[14]
    xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[13]
    xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[12]
    xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[11]
    xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[10]
    xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[9]
    xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[8]
    xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[7]
    xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[6]
    xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[5]
    xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[4]
    xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[3]
    xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[2]
    xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[1]
    xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_scin <= ex4_vld_latch_scout
    xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_din <= br_upper_ifar_d[0]
    xhdl5_thread_regs_0_ex4_itag_saved_latch_scin <= cat(xhdl5_thread_regs_0_ex4_itag_saved_latch_scout[5..0], ex4_itag_saved_val_latch_scout)
    ex4_itag_saved_q <= xhdl5_thread_regs_0_ex4_itag_saved_latch_dout
    ex3_cr1_latch_scin <= cat(ex3_cr1_latch_scout[2..0], ex3_cr2_latch_scout[3])
    ex3_cr2_latch_scin <= cat(ex3_cr2_latch_scout[2..0], ex3_cr3_latch_scout[3])
    ex3_cr3_latch_scin <= cat(ex3_cr3_latch_scout[2..0], ex3_ctr_latch_scout[63])
    ex3_ctr_latch_scin <= cat(ex3_ctr_latch_scout[62..0], ex3_lr1_latch_scout[63])
    ex3_lr1_latch_scin <= cat(ex3_lr1_latch_scout[62..0], ex3_lr2_latch_scout[63])
    ex3_lr2_latch_scin <= cat(ex3_lr2_latch_scout[62..0], ex1_vld_latch_scout)
    ex1_vld_latch_scin <= ex1_fusion_latch_scout
    ex1_fusion_latch_scin <= ex1_instr_latch_scout[31]
    ex1_instr_latch_scin <= cat(ex1_instr_latch_scout[30..0], ex1_ifar_latch_scout[19])
    ex1_ifar_latch_scin <= cat(ex1_ifar_latch_scout[18..0], ex1_itag_latch_scout[6])
    ex1_itag_latch_scin <= cat(ex1_itag_latch_scout[5..0], ex1_lr_wa_latch_scout[2])
    ex1_lr_wa_latch_scin <= cat(ex1_lr_wa_latch_scout[1..0], ex1_cr_wa_latch_scout[4])
    ex1_ctr_wa_latch_scin <= cat(ex1_ctr_wa_latch_scout[1..0], ex1_pred_latch_scout)
    ex1_cr_wa_latch_scin <= cat(ex1_cr_wa_latch_scout[3..0], ex1_ctr_wa_latch_scout[2])
    ex1_pred_latch_scin <= ex1_bta_val_latch_scout
    ex1_bta_val_latch_scin <= ex1_pred_bta_latch_scout[19]
    ex1_pred_bta_latch_scin <= cat(ex1_pred_bta_latch_scout[18..0], ex1_bh_update_latch_scout)
    ex1_ls_ptr_latch_scin <= cat(ex1_ls_ptr_latch_scout[1..0], ex2_vld_latch_scout)
    ex1_bh_update_latch_scin <= ex1_gshare_latch_scout[17]
    ex1_gshare_latch_scin <= cat(ex1_gshare_latch_scout[16..0], ex1_ls_ptr_latch_scout[2])
    ex2_vld_latch_scin <= ex2_slow_latch_scout
    ex2_slow_latch_scin <= ex2_fusion_latch_scout
    ex2_fusion_latch_scin <= ex2_instr_latch_scout[31]
    ex2_instr_latch_scin <= cat(ex2_instr_latch_scout[30..0], ex2_ifar_latch_scout[19])
    ex2_ifar_latch_scin <= cat(ex2_ifar_latch_scout[18..0], ex2_itag_latch_scout[6])
    ex2_itag_latch_scin <= cat(ex2_itag_latch_scout[5..0], ex2_lr_wa_latch_scout[2])
    ex2_lr_wa_latch_scin <= cat(ex2_lr_wa_latch_scout[1..0], ex2_cr_wa_latch_scout[4])
    ex2_ctr_wa_latch_scin <= cat(ex2_ctr_wa_latch_scout[1..0], ex2_pred_latch_scout)
    ex2_cr_wa_latch_scin <= cat(ex2_cr_wa_latch_scout[3..0], ex2_ctr_wa_latch_scout[2])
    ex2_pred_latch_scin <= ex2_bta_val_latch_scout
    ex2_bta_val_latch_scin <= ex2_pred_bta_latch_scout[19]
    ex2_pred_bta_latch_scin <= cat(ex2_pred_bta_latch_scout[18..0], ex2_bh_update_latch_scout)
    ex2_ls_ptr_latch_scin <= cat(ex2_ls_ptr_latch_scout[1..0], ex3_vld_latch_scout)
    ex2_bh_update_latch_scin <= ex2_gshare_latch_scout[17]
    ex2_gshare_latch_scin <= cat(ex2_gshare_latch_scout[16..0], ex2_ls_ptr_latch_scout[2])
    ex3_vld_latch_scin <= ex3_slow_latch_scout
    ex3_slow_latch_scin <= ex3_fusion_latch_scout
    ex3_fusion_latch_scin <= ex3_instr_latch_scout[25]
    ex3_instr_latch_scin <= cat(ex3_instr_latch_scout[24..0], ex3_ifar_latch_scout[19])
    ex3_ifar_latch_scin <= cat(ex3_ifar_latch_scout[18..0], ex3_bta_latch_scout[61])
    ex3_bta_latch_scin <= cat(ex3_bta_latch_scout[60..0], ex3_nia_latch_scout[61])
    ex3_nia_latch_scin <= cat(ex3_nia_latch_scout[60..0], ex3_itag_latch_scout[6])
    ex3_itag_latch_scin <= cat(ex3_itag_latch_scout[5..0], ex3_lr_wa_latch_scout[2])
    ex3_lr_wa_latch_scin <= cat(ex3_lr_wa_latch_scout[1..0], ex3_cr_wa_latch_scout[4])
    ex3_ctr_wa_latch_scin <= cat(ex3_ctr_wa_latch_scout[1..0], ex3_pred_latch_scout)
    ex3_cr_wa_latch_scin <= cat(ex3_cr_wa_latch_scout[3..0], ex3_ctr_wa_latch_scout[2])
    ex3_is_b_latch_scin <= ex3_is_bc_latch_scout
    ex3_is_bc_latch_scin <= ex3_is_bclr_latch_scout
    ex3_is_bclr_latch_scin <= ex3_is_bcctr_latch_scout
    ex3_is_bcctr_latch_scin <= ex3_is_bctar_latch_scout
    ex3_is_bctar_latch_scin <= ex3_is_mcrf_latch_scout
    ex3_pred_latch_scin <= ex3_bta_val_latch_scout
    ex3_bta_val_latch_scin <= ex3_pred_bta_latch_scout[19]
    ex3_pred_bta_latch_scin <= cat(ex3_pred_bta_latch_scout[18..0], ex3_bh_update_latch_scout)
    ex3_ls_ptr_latch_scin <= cat(ex3_ls_ptr_latch_scout[1..0], ex3_is_b_latch_scout)
    ex3_bh_update_latch_scin <= ex3_gshare_latch_scout[17]
    ex3_gshare_latch_scin <= cat(ex3_gshare_latch_scout[16..0], ex3_ls_ptr_latch_scout[2])
    ex3_is_mcrf_latch_scin <= ex3_is_crand_latch_scout
    ex3_is_crand_latch_scin <= ex3_is_crandc_latch_scout
    ex3_is_crandc_latch_scin <= ex3_is_creqv_latch_scout
    ex3_is_creqv_latch_scin <= ex3_is_crnand_latch_scout
    ex3_is_crnand_latch_scin <= ex3_is_crnor_latch_scout
    ex3_is_crnor_latch_scin <= ex3_is_cror_latch_scout
    ex3_is_cror_latch_scin <= ex3_is_crorc_latch_scout
    ex3_is_crorc_latch_scin <= ex3_is_crxor_latch_scout
    ex3_is_crxor_latch_scin <= xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_scout
    ex4_vld_latch_scin <= ex4_slow_latch_scout
    ex4_slow_latch_scin <= ex4_itag_latch_scout[6]
    ex4_itag_latch_scin <= cat(ex4_itag_latch_scout[5..0], ex4_lr_wa_latch_scout[2])
    ex4_lr_wa_latch_scin <= cat(ex4_lr_wa_latch_scout[1..0], ex4_cr_wa_latch_scout[4])
    ex4_ctr_wa_latch_scin <= cat(ex4_ctr_wa_latch_scout[1..0], ex4_taken_latch_scout)
    ex4_cr_wa_latch_scin <= cat(ex4_cr_wa_latch_scout[3..0], ex4_ctr_wa_latch_scout[2])
    ex4_taken_latch_scin <= ex4_bta_latch_scout[61]
    ex4_bta_latch_scin <= cat(ex4_bta_latch_scout[60..0], ex4_gshare_latch_scout[17])
    ex4_gshare_latch_scin <= cat(ex4_gshare_latch_scout[16..0], ex4_ls_ptr_latch_scout[2])
    ex4_ls_ptr_latch_scin <= cat(ex4_ls_ptr_latch_scout[1..0], ex4_ls_data_latch_scout[19])
    ex4_ls_data_latch_scin <= cat(ex4_ls_data_latch_scout[18..0], ex4_ls_update_latch_scout)
    ex4_ls_update_latch_scin <= ex4_redirect_latch_scout
    ex4_redirect_latch_scin <= ex4_lr_we_latch_scout
    ex4_itag_saved_val_latch_scin <= ex3_cr1_latch_scout[3]
    ex4_lr_we_latch_scin <= ex4_lr_wd_latch_scout[63]
    ex4_lr_wd_latch_scin <= cat(ex4_lr_wd_latch_scout[62..0], ex4_cr_we_latch_scout)
    ex4_ctr_we_latch_scin <= ex4_ctr_wd_latch_scout[63]
    ex4_ctr_wd_latch_scin <= cat(ex4_ctr_wd_latch_scout[62..0], scan_in)
    ex4_cr_we_latch_scin <= ex4_cr_wd_latch_scout[3]
    ex4_cr_wd_latch_scin <= cat(ex4_cr_wd_latch_scout[2..0], ex4_perf_event_scout[3])
    ex4_perf_event_scin <= cat(ex4_perf_event_scout[2..0], spr_msr_cm_latch_scout)
    spr_msr_cm_latch_scin <= ex4_ctr_we_latch_scout
    perv_2to1_reg_din <= cat(pc_br_func_sl_thold_2, pc_br_sg_2)
    sg_1 <= perv_2to1_reg_q[0]
    func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(func_sl_thold_1, sg_1)
    sg_0 <= perv_1to0_reg_q[0]
    func_sl_thold_0 <= perv_1to0_reg_q[1]
    ex3_bd_13_0 <= ex3_instr_q[15..2]
    ex3_bd_61_14 <= ex3_instr_q[15].replicate(48)
    ex3_bd <= cat(ex3_bd_61_14, ex3_bd_13_0)
    ex2_bd_13_0 <= ex2_instr_q[15..2]
    ex2_bd_61_14 <= ex2_instr_q[15].replicate(48)
    ex2_bd <= cat(ex2_bd_61_14, ex2_bd_13_0)
    ex2_li_23_0 <= ex2_instr_q[25..2]
    ex2_li_61_24 <= ex2_instr_q[25].replicate(38)
    ex2_li <= cat(ex2_li_61_24, ex2_li_23_0)
    ex2_nia_0_0 <= ex2_nia_pre[0]
    ex2_nia_1_1 <= ex2_nia_pre[1]
    ex2_nia_2_2 <= ex2_nia_pre[2]
    ex2_nia_3_3 <= ex2_nia_pre[3]
    ex2_nia_4_4 <= ex2_nia_pre[4]
    ex2_nia_5_5 <= ex2_nia_pre[5]
    ex2_nia_6_6 <= ex2_nia_pre[6]
    ex2_nia_7_7 <= ex2_nia_pre[7]
    ex2_nia_8_8 <= ex2_nia_pre[8]
    ex2_nia_9_9 <= ex2_nia_pre[9]
    ex2_nia_10_10 <= ex2_nia_pre[10]
    ex2_nia_11_11 <= ex2_nia_pre[11]
    ex2_nia_12_12 <= ex2_nia_pre[12]
    ex2_nia_13_13 <= ex2_nia_pre[13]
    ex2_nia_14_14 <= ex2_nia_pre[14]
    ex2_nia_15_15 <= ex2_nia_pre[15]
    ex2_nia_16_16 <= ex2_nia_pre[16]
    ex2_nia_17_17 <= ex2_nia_pre[17]
    ex2_nia_18_18 <= ex2_nia_pre[18]
    ex2_nia_19_19 <= ex2_nia_pre[19]
    ex2_nia_20_20 <= ex2_nia_pre[20]
    ex2_nia_21_21 <= ex2_nia_pre[21]
    ex2_nia_22_22 <= ex2_nia_pre[22]
    ex2_nia_23_23 <= ex2_nia_pre[23]
    ex2_nia_24_24 <= ex2_nia_pre[24]
    ex2_nia_25_25 <= ex2_nia_pre[25]
    ex2_nia_26_26 <= ex2_nia_pre[26]
    ex2_nia_27_27 <= ex2_nia_pre[27]
    ex2_nia_28_28 <= ex2_nia_pre[28]
    ex2_nia_29_29 <= ex2_nia_pre[29]
    ex2_nia_30_30 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[30])
    ex2_nia_31_31 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[31])
    ex2_nia_32_32 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[32])
    ex2_nia_33_33 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[33])
    ex2_nia_34_34 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[34])
    ex2_nia_35_35 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[35])
    ex2_nia_36_36 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[36])
    ex2_nia_37_37 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[37])
    ex2_nia_38_38 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[38])
    ex2_nia_39_39 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[39])
    ex2_nia_40_40 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[40])
    ex2_nia_41_41 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[41])
    ex2_nia_42_42 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[42])
    ex2_nia_43_43 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[43])
    ex2_nia_44_44 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[44])
    ex2_nia_45_45 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[45])
    ex2_nia_46_46 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[46])
    ex2_nia_47_47 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[47])
    ex2_nia_48_48 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[48])
    ex2_nia_49_49 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[49])
    ex2_nia_50_50 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[50])
    ex2_nia_51_51 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[51])
    ex2_nia_52_52 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[52])
    ex2_nia_53_53 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[53])
    ex2_nia_54_54 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[54])
    ex2_nia_55_55 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[55])
    ex2_nia_56_56 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[56])
    ex2_nia_57_57 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[57])
    ex2_nia_58_58 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[58])
    ex2_nia_59_59 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[59])
    ex2_nia_60_60 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[60])
    ex2_nia_61_61 <= (reduce_or((ex2_vld_q & spr_msr_cm_q)) & ex2_nia_pre[61])
    ex2_nia <= cat(
      ex2_nia_61_61, ex2_nia_60_60, ex2_nia_59_59, ex2_nia_58_58, ex2_nia_57_57, ex2_nia_56_56,
      ex2_nia_55_55, ex2_nia_54_54, ex2_nia_53_53, ex2_nia_52_52, ex2_nia_51_51, ex2_nia_50_50,
      ex2_nia_49_49, ex2_nia_48_48, ex2_nia_47_47, ex2_nia_46_46, ex2_nia_45_45, ex2_nia_44_44,
      ex2_nia_43_43, ex2_nia_42_42, ex2_nia_41_41, ex2_nia_40_40, ex2_nia_39_39, ex2_nia_38_38,
      ex2_nia_37_37, ex2_nia_36_36, ex2_nia_35_35, ex2_nia_34_34, ex2_nia_33_33, ex2_nia_32_32,
      ex2_nia_31_31, ex2_nia_30_30, ex2_nia_29_29, ex2_nia_28_28, ex2_nia_27_27, ex2_nia_26_26,
      ex2_nia_25_25, ex2_nia_24_24, ex2_nia_23_23, ex2_nia_22_22, ex2_nia_21_21, ex2_nia_20_20,
      ex2_nia_19_19, ex2_nia_18_18, ex2_nia_17_17, ex2_nia_16_16, ex2_nia_15_15, ex2_nia_14_14,
      ex2_nia_13_13, ex2_nia_12_12, ex2_nia_11_11, ex2_nia_10_10, ex2_nia_9_9, ex2_nia_8_8,
      ex2_nia_7_7, ex2_nia_6_6, ex2_nia_5_5, ex2_nia_4_4, ex2_nia_3_3, ex2_nia_2_2, ex2_nia_1_1,
      ex2_nia_0_0
    )
    ex3_bta_0_0 <= ex3_bta_pre[0]
    ex3_bta_1_1 <= ex3_bta_pre[1]
    ex3_bta_2_2 <= ex3_bta_pre[2]
    ex3_bta_3_3 <= ex3_bta_pre[3]
    ex3_bta_4_4 <= ex3_bta_pre[4]
    ex3_bta_5_5 <= ex3_bta_pre[5]
    ex3_bta_6_6 <= ex3_bta_pre[6]
    ex3_bta_7_7 <= ex3_bta_pre[7]
    ex3_bta_8_8 <= ex3_bta_pre[8]
    ex3_bta_9_9 <= ex3_bta_pre[9]
    ex3_bta_10_10 <= ex3_bta_pre[10]
    ex3_bta_11_11 <= ex3_bta_pre[11]
    ex3_bta_12_12 <= ex3_bta_pre[12]
    ex3_bta_13_13 <= ex3_bta_pre[13]
    ex3_bta_14_14 <= ex3_bta_pre[14]
    ex3_bta_15_15 <= ex3_bta_pre[15]
    ex3_bta_16_16 <= ex3_bta_pre[16]
    ex3_bta_17_17 <= ex3_bta_pre[17]
    ex3_bta_18_18 <= ex3_bta_pre[18]
    ex3_bta_19_19 <= ex3_bta_pre[19]
    ex3_bta_20_20 <= ex3_bta_pre[20]
    ex3_bta_21_21 <= ex3_bta_pre[21]
    ex3_bta_22_22 <= ex3_bta_pre[22]
    ex3_bta_23_23 <= ex3_bta_pre[23]
    ex3_bta_24_24 <= ex3_bta_pre[24]
    ex3_bta_25_25 <= ex3_bta_pre[25]
    ex3_bta_26_26 <= ex3_bta_pre[26]
    ex3_bta_27_27 <= ex3_bta_pre[27]
    ex3_bta_28_28 <= ex3_bta_pre[28]
    ex3_bta_29_29 <= ex3_bta_pre[29]
    ex3_bta_30_30 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[30])
    ex3_bta_31_31 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[31])
    ex3_bta_32_32 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[32])
    ex3_bta_33_33 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[33])
    ex3_bta_34_34 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[34])
    ex3_bta_35_35 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[35])
    ex3_bta_36_36 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[36])
    ex3_bta_37_37 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[37])
    ex3_bta_38_38 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[38])
    ex3_bta_39_39 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[39])
    ex3_bta_40_40 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[40])
    ex3_bta_41_41 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[41])
    ex3_bta_42_42 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[42])
    ex3_bta_43_43 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[43])
    ex3_bta_44_44 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[44])
    ex3_bta_45_45 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[45])
    ex3_bta_46_46 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[46])
    ex3_bta_47_47 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[47])
    ex3_bta_48_48 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[48])
    ex3_bta_49_49 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[49])
    ex3_bta_50_50 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[50])
    ex3_bta_51_51 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[51])
    ex3_bta_52_52 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[52])
    ex3_bta_53_53 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[53])
    ex3_bta_54_54 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[54])
    ex3_bta_55_55 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[55])
    ex3_bta_56_56 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[56])
    ex3_bta_57_57 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[57])
    ex3_bta_58_58 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[58])
    ex3_bta_59_59 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[59])
    ex3_bta_60_60 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[60])
    ex3_bta_61_61 <= (reduce_or((ex3_vld_q & spr_msr_cm_q)) & ex3_bta_pre[61])
    ex3_bta <= cat(
      ex3_bta_61_61, ex3_bta_60_60, ex3_bta_59_59, ex3_bta_58_58, ex3_bta_57_57, ex3_bta_56_56,
      ex3_bta_55_55, ex3_bta_54_54, ex3_bta_53_53, ex3_bta_52_52, ex3_bta_51_51, ex3_bta_50_50,
      ex3_bta_49_49, ex3_bta_48_48, ex3_bta_47_47, ex3_bta_46_46, ex3_bta_45_45, ex3_bta_44_44,
      ex3_bta_43_43, ex3_bta_42_42, ex3_bta_41_41, ex3_bta_40_40, ex3_bta_39_39, ex3_bta_38_38,
      ex3_bta_37_37, ex3_bta_36_36, ex3_bta_35_35, ex3_bta_34_34, ex3_bta_33_33, ex3_bta_32_32,
      ex3_bta_31_31, ex3_bta_30_30, ex3_bta_29_29, ex3_bta_28_28, ex3_bta_27_27, ex3_bta_26_26,
      ex3_bta_25_25, ex3_bta_24_24, ex3_bta_23_23, ex3_bta_22_22, ex3_bta_21_21, ex3_bta_20_20,
      ex3_bta_19_19, ex3_bta_18_18, ex3_bta_17_17, ex3_bta_16_16, ex3_bta_15_15, ex3_bta_14_14,
      ex3_bta_13_13, ex3_bta_12_12, ex3_bta_11_11, ex3_bta_10_10, ex3_bta_9_9, ex3_bta_8_8,
      ex3_bta_7_7, ex3_bta_6_6, ex3_bta_5_5, ex3_bta_4_4, ex3_bta_3_3, ex3_bta_2_2, ex3_bta_1_1,
      ex3_bta_0_0
    )
    ex4_gshare_d_1_0 <= mux((reduce_or(ex4_vld_d) & (ex4_taken_d | (ex3_ifar_q[1..0] == lit(3, width: 2)))), lit(0, width: 2), ex3_gshare_q[1..0])
    ex4_gshare_d_7_2 <= mux((reduce_or(ex4_vld_d) & (ex4_taken_d | (ex3_ifar_q[1..0] == lit(3, width: 2)))), cat(ex3_gshare_q[1..0], ex3_gshare_q[7..4]), ex3_gshare_q[7..2])
    _ex4_gshare_d_14_8_21 = ((reduce_or(ex4_vld_d) & (ex4_taken_d | (ex3_ifar_q[1..0] == lit(3, width: 2)))) & (ex3_gshare_q[3..2] == lit(3, width: 2)))
    _ex4_gshare_d_14_8_22 = ((reduce_or(ex4_vld_d) & (ex4_taken_d | (ex3_ifar_q[1..0] == lit(3, width: 2)))) & (ex3_gshare_q[3..2] == lit(2, width: 2)))
    _ex4_gshare_d_14_8_23 = ((reduce_or(ex4_vld_d) & (ex4_taken_d | (ex3_ifar_q[1..0] == lit(3, width: 2)))) & (ex3_gshare_q[3..2] == lit(1, width: 2)))
    _ex4_gshare_d_14_8_24 = mux(_ex4_gshare_d_14_8_22, cat(ex3_gshare_q[15], lit(0, width: 1), ex3_gshare_q[14..10]), mux(_ex4_gshare_d_14_8_23, cat(ex3_gshare_q[15], ex3_gshare_q[14..9]), ex3_gshare_q[14..8]))
    ex4_gshare_d_14_8 <= mux(_ex4_gshare_d_14_8_21, cat(ex3_gshare_q[15], lit(0, width: 2), ex3_gshare_q[14..11]), _ex4_gshare_d_14_8_24)
    ex4_gshare_d_17_15 <= mux((reduce_or(ex4_vld_d) & (ex4_taken_d | (ex3_ifar_q[1..0] == lit(3, width: 2)))), cat(ex4_taken_d, ex3_gshare_q[17..16]), ex3_gshare_q[17..15])
    ex4_gshare_d <= cat(ex4_gshare_d_17_15, ex4_gshare_d_14_8, ex4_gshare_d_7_2, ex4_gshare_d_1_0)
    ex4_cr_wd_d_0_0 <= mux((ex3_is_mcrf_q == lit(1, width: 1)), ex3_cr3_logical[0], mux((ex3_bt[1..0] == lit(3, width: 2)), ex3_crt, ex3_cr1[0]))
    ex4_cr_wd_d_1_1 <= mux((ex3_is_mcrf_q == lit(1, width: 1)), ex3_cr3_logical[1], mux((ex3_bt[1..0] == lit(2, width: 2)), ex3_crt, ex3_cr1[1]))
    ex4_cr_wd_d_2_2 <= mux((ex3_is_mcrf_q == lit(1, width: 1)), ex3_cr3_logical[2], mux((ex3_bt[1..0] == lit(1, width: 2)), ex3_crt, ex3_cr1[2]))
    ex4_cr_wd_d_3_3 <= mux((ex3_is_mcrf_q == lit(1, width: 1)), ex3_cr3_logical[3], mux((ex3_bt[1..0] == lit(0, width: 2)), ex3_crt, ex3_cr1[3]))
    ex4_cr_wd_d <= cat(ex4_cr_wd_d_3_3, ex4_cr_wd_d_2_2, ex4_cr_wd_d_1_1, ex4_cr_wd_d_0_0)
    _ex4_perf_event_d_0_0_25 = ((perf_event_en & ex4_vld_d) & ((((ex3_is_b_q | ex3_is_bc_q) | ex3_is_bclr_q) | ex3_is_bcctr_q) | ex3_is_bctar_q))
    _ex4_perf_event_d_0_0_26 = (mux((spr_xesr2[19..16] == lit(1, width: 4)), (perf_event_en & ex4_vld_d), lit(0, width: 1)) | mux((spr_xesr2[19..16] == lit(2, width: 4)), _ex4_perf_event_d_0_0_25, lit(0, width: 1)))
    _ex4_perf_event_d_0_0_27 = mux((spr_xesr2[19..16] == lit(3, width: 4)), ((perf_event_en & ex4_redirect_d) & (ex4_taken_d ^ ex3_pred_q)), lit(0, width: 1))
    _ex4_perf_event_d_0_0_28 = mux((spr_xesr2[19..16] == lit(4, width: 4)), ((perf_event_en & ex4_vld_d) & ex4_taken_d), lit(0, width: 1))
    _ex4_perf_event_d_0_0_29 = ((perf_event_en & ex4_redirect_d) & ((ex4_taken_d & ex3_pred_q) & (_ex4_redirect_d_9 == br_upper_ifar_q)))
    _ex4_perf_event_d_0_0_30 = (((_ex4_perf_event_d_0_0_26 | _ex4_perf_event_d_0_0_27) | _ex4_perf_event_d_0_0_28) | mux((spr_xesr2[19..16] == lit(5, width: 4)), _ex4_perf_event_d_0_0_29, lit(0, width: 1)))
    _ex4_perf_event_d_0_0_31 = ((perf_event_en & ex4_redirect_d) & ((ex4_taken_d & ex3_pred_q) & (_ex4_redirect_d_9 != br_upper_ifar_q)))
    ex4_perf_event_d_0_0 <= (_ex4_perf_event_d_0_0_30 | mux((spr_xesr2[19..16] == lit(6, width: 4)), _ex4_perf_event_d_0_0_31, lit(0, width: 1)))
    _ex4_perf_event_d_1_1_32 = (mux((spr_xesr2[23..20] == lit(1, width: 4)), (perf_event_en & ex4_vld_d), lit(0, width: 1)) | mux((spr_xesr2[23..20] == lit(2, width: 4)), _ex4_perf_event_d_0_0_25, lit(0, width: 1)))
    _ex4_perf_event_d_1_1_33 = mux((spr_xesr2[23..20] == lit(3, width: 4)), ((perf_event_en & ex4_redirect_d) & (ex4_taken_d ^ ex3_pred_q)), lit(0, width: 1))
    _ex4_perf_event_d_1_1_34 = mux((spr_xesr2[23..20] == lit(4, width: 4)), ((perf_event_en & ex4_vld_d) & ex4_taken_d), lit(0, width: 1))
    _ex4_perf_event_d_1_1_35 = (((_ex4_perf_event_d_1_1_32 | _ex4_perf_event_d_1_1_33) | _ex4_perf_event_d_1_1_34) | mux((spr_xesr2[23..20] == lit(5, width: 4)), _ex4_perf_event_d_0_0_29, lit(0, width: 1)))
    ex4_perf_event_d_1_1 <= (_ex4_perf_event_d_1_1_35 | mux((spr_xesr2[23..20] == lit(6, width: 4)), _ex4_perf_event_d_0_0_31, lit(0, width: 1)))
    _ex4_perf_event_d_2_2_36 = (mux((spr_xesr2[27..24] == lit(1, width: 4)), (perf_event_en & ex4_vld_d), lit(0, width: 1)) | mux((spr_xesr2[27..24] == lit(2, width: 4)), _ex4_perf_event_d_0_0_25, lit(0, width: 1)))
    _ex4_perf_event_d_2_2_37 = mux((spr_xesr2[27..24] == lit(3, width: 4)), ((perf_event_en & ex4_redirect_d) & (ex4_taken_d ^ ex3_pred_q)), lit(0, width: 1))
    _ex4_perf_event_d_2_2_38 = mux((spr_xesr2[27..24] == lit(4, width: 4)), ((perf_event_en & ex4_vld_d) & ex4_taken_d), lit(0, width: 1))
    _ex4_perf_event_d_2_2_39 = (((_ex4_perf_event_d_2_2_36 | _ex4_perf_event_d_2_2_37) | _ex4_perf_event_d_2_2_38) | mux((spr_xesr2[27..24] == lit(5, width: 4)), _ex4_perf_event_d_0_0_29, lit(0, width: 1)))
    ex4_perf_event_d_2_2 <= (_ex4_perf_event_d_2_2_39 | mux((spr_xesr2[27..24] == lit(6, width: 4)), _ex4_perf_event_d_0_0_31, lit(0, width: 1)))
    _ex4_perf_event_d_3_3_40 = (mux((spr_xesr2[31..28] == lit(1, width: 4)), (perf_event_en & ex4_vld_d), lit(0, width: 1)) | mux((spr_xesr2[31..28] == lit(2, width: 4)), _ex4_perf_event_d_0_0_25, lit(0, width: 1)))
    _ex4_perf_event_d_3_3_41 = mux((spr_xesr2[31..28] == lit(3, width: 4)), ((perf_event_en & ex4_redirect_d) & (ex4_taken_d ^ ex3_pred_q)), lit(0, width: 1))
    _ex4_perf_event_d_3_3_42 = mux((spr_xesr2[31..28] == lit(4, width: 4)), ((perf_event_en & ex4_vld_d) & ex4_taken_d), lit(0, width: 1))
    _ex4_perf_event_d_3_3_43 = (((_ex4_perf_event_d_3_3_40 | _ex4_perf_event_d_3_3_41) | _ex4_perf_event_d_3_3_42) | mux((spr_xesr2[31..28] == lit(5, width: 4)), _ex4_perf_event_d_0_0_29, lit(0, width: 1)))
    ex4_perf_event_d_3_3 <= (_ex4_perf_event_d_3_3_43 | mux((spr_xesr2[31..28] == lit(6, width: 4)), _ex4_perf_event_d_0_0_31, lit(0, width: 1)))
    ex4_perf_event_d <= cat(ex4_perf_event_d_3_3, ex4_perf_event_d_2_2, ex4_perf_event_d_1_1, ex4_perf_event_d_0_0)
    sov <= cat(
      ex0_vld_latch_scout, iu_br_flush_latch_scout, xhdl5_thread_regs_0_iu_br_flush_ifar_latch_scout,
      xhdl5_thread_regs_0_ex4_itag_saved_latch_scout, ex4_itag_saved_val_latch_scout,
      ex3_cr1_latch_scout, ex3_cr2_latch_scout, ex3_cr3_latch_scout, ex3_ctr_latch_scout,
      ex3_lr1_latch_scout, ex3_lr2_latch_scout, ex1_vld_latch_scout, ex1_fusion_latch_scout,
      ex1_instr_latch_scout, ex1_ifar_latch_scout, ex1_itag_latch_scout, ex1_lr_wa_latch_scout,
      ex1_cr_wa_latch_scout, ex1_ctr_wa_latch_scout, ex1_pred_latch_scout, ex1_bta_val_latch_scout,
      ex1_pred_bta_latch_scout, ex1_bh_update_latch_scout, ex1_gshare_latch_scout,
      ex1_ls_ptr_latch_scout, ex2_vld_latch_scout, ex2_slow_latch_scout, ex2_fusion_latch_scout,
      ex2_instr_latch_scout, ex2_ifar_latch_scout, ex2_itag_latch_scout, ex2_lr_wa_latch_scout,
      ex2_cr_wa_latch_scout, ex2_ctr_wa_latch_scout, ex2_pred_latch_scout, ex2_bta_val_latch_scout,
      ex2_pred_bta_latch_scout, ex2_bh_update_latch_scout, ex2_gshare_latch_scout,
      ex2_ls_ptr_latch_scout, ex3_vld_latch_scout, ex3_slow_latch_scout, ex3_fusion_latch_scout,
      ex3_instr_latch_scout, ex3_ifar_latch_scout, ex3_bta_latch_scout, ex3_nia_latch_scout,
      ex3_itag_latch_scout, ex3_lr_wa_latch_scout, ex3_cr_wa_latch_scout, ex3_ctr_wa_latch_scout,
      ex3_pred_latch_scout, ex3_bta_val_latch_scout, ex3_pred_bta_latch_scout,
      ex3_bh_update_latch_scout, ex3_gshare_latch_scout, ex3_ls_ptr_latch_scout, ex3_is_b_latch_scout,
      ex3_is_bc_latch_scout, ex3_is_bclr_latch_scout, ex3_is_bcctr_latch_scout,
      ex3_is_bctar_latch_scout, ex3_is_mcrf_latch_scout, ex3_is_crand_latch_scout,
      ex3_is_crandc_latch_scout, ex3_is_creqv_latch_scout, ex3_is_crnand_latch_scout,
      ex3_is_crnor_latch_scout, ex3_is_cror_latch_scout, ex3_is_crorc_latch_scout,
      ex3_is_crxor_latch_scout, xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_scout,
      xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_scout, ex4_vld_latch_scout,
      ex4_slow_latch_scout, ex4_itag_latch_scout, ex4_lr_wa_latch_scout, ex4_cr_wa_latch_scout,
      ex4_ctr_wa_latch_scout, ex4_taken_latch_scout, ex4_bta_latch_scout, ex4_gshare_latch_scout,
      ex4_ls_ptr_latch_scout, ex4_ls_data_latch_scout, ex4_ls_update_latch_scout,
      ex4_redirect_latch_scout, ex4_lr_we_latch_scout, ex4_lr_wd_latch_scout, ex4_cr_we_latch_scout,
      ex4_cr_wd_latch_scout, ex4_perf_event_scout, spr_msr_cm_latch_scout, ex4_ctr_we_latch_scout,
      ex4_ctr_wd_latch_scout
    )
    br_upper_ifar_q <= cat(
      xhdl5_thread_regs_0_q_depth_gen_0_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_1_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_2_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_3_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_4_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_5_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_6_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_7_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_8_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_9_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_10_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_11_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_12_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_13_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_14_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_15_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_16_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_17_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_18_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_19_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_20_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_21_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_22_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_23_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_24_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_25_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_26_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_27_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_28_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_29_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_30_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_31_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_32_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_33_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_34_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_35_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_36_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_37_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_38_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_39_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_40_genblk1_br_upper_ifar_latch_dout,
      xhdl5_thread_regs_0_q_depth_gen_41_genblk1_br_upper_ifar_latch_dout
    )
  end
end
