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
# //  Description:  Simple Execution Unit
# //
# //*****************************************************************************

# dev/verilog/work/xu0.v:36 (fixed configuration)
class Xu0 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu0"
  end

  input :clk
  input :rst
  input :vdd
  input :gnd
  input :pc_xu_ccflush_dc
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  output :xu0_pc_ram_done
  input :cp_flush
  input :iu_br_t0_flush_ifar, width: 42
  input :cp_next_itag_t0, width: 7
  output :br_iu_execute_vld
  output :br_iu_itag, width: 7
  output :br_iu_taken
  output :br_iu_bta, width: 62
  output :br_iu_gshare, width: 18
  output :br_iu_ls_ptr, width: 3
  output :br_iu_ls_data, width: 20
  output :br_iu_ls_update
  output :br_iu_redirect
  output :br_iu_perf_events, width: 4
  input :rv_xu0_vld
  input :rv_xu0_ex0_ord
  input :rv_xu0_ex0_fusion, width: 20
  input :rv_xu0_ex0_instr, width: 32
  input :rv_xu0_ex0_ifar, width: 20
  input :rv_xu0_ex0_itag, width: 7
  input :rv_xu0_ex0_ucode, width: 3
  input :rv_xu0_ex0_bta_val
  input :rv_xu0_ex0_pred_bta, width: 20
  input :rv_xu0_ex0_pred
  input :rv_xu0_ex0_ls_ptr, width: 3
  input :rv_xu0_ex0_bh_update
  input :rv_xu0_ex0_gshare, width: 18
  input :rv_xu0_ex0_s1_v
  input :rv_xu0_ex0_s2_v
  input :rv_xu0_ex0_s2_t, width: 3
  input :rv_xu0_ex0_s3_v
  input :rv_xu0_ex0_s3_t, width: 3
  input :rv_xu0_ex0_t1_v
  input :rv_xu0_ex0_t1_p, width: 6
  input :rv_xu0_ex0_t1_t, width: 3
  input :rv_xu0_ex0_t2_v
  input :rv_xu0_ex0_t2_p, width: 6
  input :rv_xu0_ex0_t2_t, width: 3
  input :rv_xu0_ex0_t3_v
  input :rv_xu0_ex0_t3_p, width: 6
  input :rv_xu0_ex0_t3_t, width: 3
  input :rv_xu0_ex0_spec_flush
  input :rv_xu0_ex1_spec_flush
  input :rv_xu0_ex2_spec_flush
  input :rv_xu0_s1_fxu0_sel, width: 11
  input :rv_xu0_s2_fxu0_sel, width: 11
  input :rv_xu0_s3_fxu0_sel, width: 10
  input :rv_xu0_s1_fxu1_sel, width: 6
  input :rv_xu0_s2_fxu1_sel, width: 6
  input :rv_xu0_s3_fxu1_sel, width: 5
  input :rv_xu0_s1_lq_sel, width: 5
  input :rv_xu0_s2_lq_sel, width: 5
  input :rv_xu0_s3_lq_sel, width: 5
  input :rv_xu0_s1_rel_sel, width: 2
  input :rv_xu0_s2_rel_sel, width: 2
  output :xu0_rv_ord_complete
  output :xu0_rv_ord_itag, width: 7
  output :xu0_rv_hold_all
  input :gpr_xu0_ex1_r1d, width: 64
  input :gpr_xu0_ex1_r2d, width: 64
  input :xer_xu0_ex1_r2d, width: 10
  input :xer_xu0_ex1_r3d, width: 10
  input :cr_xu0_ex1_r1d, width: 4
  input :cr_xu0_ex1_r2d, width: 4
  input :cr_xu0_ex1_r3d, width: 4
  input :lr_xu0_ex1_r1d, width: 64
  input :lr_xu0_ex1_r2d, width: 64
  input :ctr_xu0_ex1_r2d, width: 64
  output :xu0_xu1_ex3_act
  input :xu1_xu0_ex3_act
  input :lq_xu_ex5_act
  input :xu1_xu0_ex2_abort
  input :xu1_xu0_ex2_rt, width: 64
  input :xu1_xu0_ex3_rt, width: 64
  input :xu1_xu0_ex4_rt, width: 64
  input :xu1_xu0_ex5_rt, width: 64
  input :lq_xu_ex5_abort
  input :lq_xu_ex5_rt, width: 64
  input :lq_xu_rel_act
  input :lq_xu_rel_rt, width: 64
  input :lq_xu_ex5_data, width: 64
  input :iu_xu_ex5_data, width: 64
  input :spr_xu_ex4_rd_data, width: 64
  output :xu_spr_ex2_rs1, width: 64
  input :lq_xu_ex5_cr, width: 4
  input :xu1_xu0_ex3_cr, width: 4
  input :xu1_xu0_ex3_xer, width: 10
  output :xu_iu_ord_ready
  output :xu_iu_act
  output :xu_iu_val
  output :xu_iu_is_eratre
  output :xu_iu_is_eratwe
  output :xu_iu_is_eratsx
  output :xu_iu_is_eratilx
  output :xu_iu_is_erativax
  output :xu_iu_ws, width: 2
  output :xu_iu_t, width: 3
  output :xu_iu_rs_is, width: 9
  output :xu_iu_ra_entry, width: 4
  output :xu_iu_rb, width: 52
  output :xu_iu_rs_data, width: 64
  input :iu_xu_ord_read_done
  input :iu_xu_ord_write_done
  input :iu_xu_ord_n_flush_req
  input :iu_xu_ord_par_err
  output :xu_lq_ord_ready
  output :xu_lq_act
  output :xu_lq_val
  output :xu_lq_hold_req
  output :xu_lq_is_eratre
  output :xu_lq_is_eratwe
  output :xu_lq_is_eratsx
  output :xu_lq_is_eratilx
  output :xu_lq_ws, width: 2
  output :xu_lq_t, width: 3
  output :xu_lq_rs_is, width: 9
  output :xu_lq_ra_entry, width: 5
  output :xu_lq_rb, width: 52
  output :xu_lq_rs_data, width: 64
  input :lq_xu_ord_read_done
  input :lq_xu_ord_write_done
  input :lq_xu_ord_n_flush_req
  input :lq_xu_ord_par_err
  output :xu_mm_ord_ready
  output :xu_mm_act
  output :xu_mm_val
  output :xu_mm_itag, width: 7
  output :xu_mm_is_tlbre
  output :xu_mm_is_tlbwe
  output :xu_mm_is_tlbsx
  output :xu_mm_is_tlbsxr
  output :xu_mm_is_tlbsrx
  output :xu_mm_is_tlbivax
  output :xu_mm_is_tlbilx
  output :xu_mm_ra_entry, width: 12
  output :xu_mm_rb, width: 64
  input :mm_xu_itag, width: 7
  input :mm_xu_ord_n_flush_req
  input :mm_xu_ord_read_done
  input :mm_xu_ord_write_done
  input :mm_xu_tlb_miss
  input :mm_xu_lrat_miss
  input :mm_xu_tlb_inelig
  input :mm_xu_pt_fault
  input :mm_xu_hv_priv
  input :mm_xu_illeg_instr
  input :mm_xu_tlb_multihit
  input :mm_xu_tlb_par_err
  input :mm_xu_lru_par_err
  input :mm_xu_local_snoop_reject
  input :mm_xu_mmucr0_tlbsel_t0, width: 2
  input :mm_xu_tlbwe_binv
  input :mm_xu_cr0_eq
  input :mm_xu_cr0_eq_valid
  output :xu_spr_ord_ready
  output :xu_spr_ord_flush
  output :xu0_xu1_ex2_abort
  output :xu0_xu1_ex6_abort
  output :xu0_lq_ex3_abort
  output :xu0_xu1_ex2_rt, width: 64
  output :xu0_xu1_ex3_rt, width: 64
  output :xu0_xu1_ex4_rt, width: 64
  output :xu0_xu1_ex5_rt, width: 64
  output :xu0_xu1_ex6_rt, width: 64
  output :xu0_xu1_ex7_rt, width: 64
  output :xu0_xu1_ex8_rt, width: 64
  output :xu0_xu1_ex6_lq_rt, width: 64
  output :xu0_xu1_ex7_lq_rt, width: 64
  output :xu0_xu1_ex8_lq_rt, width: 64
  output :xu0_lq_ex3_rt, width: 64
  output :xu0_lq_ex4_rt, width: 64
  output :xu0_lq_ex6_act
  output :xu0_lq_ex6_rt, width: 64
  output :xu0_pc_ram_data, width: 64
  output :xu0_xu1_ex3_cr, width: 4
  output :xu0_xu1_ex4_cr, width: 4
  output :xu0_xu1_ex6_cr, width: 4
  output :xu0_xu1_ex3_xer, width: 10
  output :xu0_xu1_ex4_xer, width: 10
  output :xu0_xu1_ex6_xer, width: 10
  output :xu0_rv_ex2_s1_abort
  output :xu0_rv_ex2_s2_abort
  output :xu0_rv_ex2_s3_abort
  output :xu0_gpr_ex6_we
  output :xu0_gpr_ex6_wa, width: 6
  output :xu0_gpr_ex6_wd, width: 74
  output :xu0_xer_ex6_we
  output :xu0_xer_ex6_wa, width: 4
  output :xu0_xer_ex6_w0d, width: 10
  output :xu0_cr_ex6_we
  output :xu0_cr_ex6_wa, width: 5
  output :xu0_cr_ex6_w0d, width: 4
  output :xu0_ctr_ex4_we
  output :xu0_ctr_ex4_wa, width: 3
  output :xu0_ctr_ex4_w0d, width: 64
  output :xu0_lr_ex4_we
  output :xu0_lr_ex4_wa, width: 3
  output :xu0_lr_ex4_w0d, width: 64
  output :xu0_iu_execute_vld
  output :xu0_iu_itag, width: 7
  output :xu0_iu_mtiar
  output :xu0_iu_exception_val
  output :xu0_iu_exception, width: 5
  output :xu0_iu_n_flush
  output :xu0_iu_np1_flush
  output :xu0_iu_flush2ucode
  output :xu0_iu_perf_events, width: 4
  output :xu0_iu_bta, width: 62
  output :xu_iu_np1_async_flush
  input :iu_xu_async_complete
  input :iu_xu_credits_returned
  output :xu_iu_pri_val
  output :xu_iu_pri, width: 3
  input :spr_xu_ord_read_done
  input :spr_xu_ord_write_done
  input :spr_dec_ex4_spr_hypv
  input :spr_dec_ex4_spr_illeg
  input :spr_dec_ex4_spr_priv
  input :spr_dec_ex4_np1_flush
  output :div_spr_running
  output :mul_spr_running
  input :xu_slowspr_val_in
  input :xu_slowspr_rw_in
  input :xu_slowspr_data_in, width: 64
  input :xu_slowspr_done_in
  input :spr_msr_cm
  input :spr_msr_gs
  input :spr_msr_pr
  input :spr_epcr_dgtmi
  input :spr_ccr2_notlb
  input :spr_ccr2_en_attn
  input :spr_ccr4_en_dnh
  input :spr_ccr2_en_pc
  input :spr_xesr1, width: 32
  input :spr_xesr2, width: 32
  input :perf_event_en
  input :pc_xu_debug_mux_ctrls, width: 11
  input :xu0_debug_bus_in, width: 32
  output :xu0_debug_bus_out, width: 32
  input :xu0_coretrace_ctrls_in, width: 4
  output :xu0_coretrace_ctrls_out, width: 4
  input :pc_xu_ram_active

  wire :siv, width: 8
  wire :sov, width: 8
  wire :dec_byp_ex0_act
  wire :dec_byp_ex1_imm, width: 64
  wire :dec_byp_ex1_instr, width: 2
  wire :dec_byp_ex0_rs2_sel_imm
  wire :dec_byp_ex0_rs1_sel_zero
  wire :dec_byp_ex1_is_mflr
  wire :dec_byp_ex1_is_mfxer
  wire :dec_byp_ex1_is_mtxer
  wire :dec_byp_ex1_is_mfcr_sel
  wire :dec_byp_ex1_is_mfcr, width: 8
  wire :dec_byp_ex1_is_mtcr, width: 8
  wire :dec_byp_ex1_is_mfctr
  wire :dec_byp_ex3_is_mtspr
  wire :dec_byp_ex1_cr_sel, width: 2
  wire :dec_byp_ex1_xer_sel, width: 2
  wire :alu_dec_ex3_trap_val
  wire :dec_byp_ex5_ord_sel
  wire :dec_byp_ex3_mtiar
  wire :dec_pop_ex1_act
  wire :dec_alu_ex1_act
  wire :dec_alu_ex1_instr, width: 32
  wire :dec_alu_ex1_sel_isel
  wire :dec_alu_ex1_add_rs1_inv, width: 8
  wire :dec_alu_ex2_add_ci_sel, width: 2
  wire :dec_alu_ex1_sel_trap
  wire :dec_alu_ex1_sel_cmpl
  wire :dec_alu_ex1_sel_cmp
  wire :dec_alu_ex1_msb_64b_sel
  wire :dec_alu_ex1_xer_ov_en
  wire :dec_alu_ex1_xer_ca_en
  wire :alu_byp_ex2_add_rt, width: 64
  wire :alu_byp_ex3_rt, width: 64
  wire :alu_byp_ex3_cr, width: 4
  wire :alu_byp_ex3_xer, width: 10
  wire :byp_alu_ex2_rs1, width: 64
  wire :byp_alu_ex2_rs2, width: 64
  wire :byp_alu_ex2_cr_bit
  wire :byp_alu_ex2_xer, width: 10
  wire :byp_pop_ex2_rs1, width: 64
  wire :byp_cnt_ex2_rs1, width: 64
  wire :byp_div_ex2_rs1, width: 64
  wire :byp_div_ex2_rs2, width: 64
  wire :byp_div_ex2_xer, width: 10
  wire :byp_mul_ex2_rs1, width: 64
  wire :byp_mul_ex2_rs2, width: 64
  wire :byp_mul_ex2_abort
  wire :byp_mul_ex2_xer, width: 10
  wire :byp_dlm_ex2_rs1, width: 32
  wire :byp_dlm_ex2_rs2, width: 32
  wire :byp_dlm_ex2_xer, width: 3
  wire :br_byp_ex3_lr_we
  wire :br_byp_ex3_lr_wd, width: 64
  wire :br_byp_ex3_ctr_we
  wire :br_byp_ex3_ctr_wd, width: 64
  wire :br_byp_ex3_cr_we
  wire :br_byp_ex3_cr_wd, width: 4
  wire :div_byp_ex4_rt, width: 64
  wire :div_byp_ex4_done
  wire :div_byp_ex4_xer, width: 10
  wire :div_byp_ex4_cr, width: 4
  wire :dec_div_ex1_div_ctr, width: 8
  wire :dec_div_ex1_div_val
  wire :dec_div_ex1_div_act
  wire :dec_div_ex1_div_sign
  wire :dec_div_ex1_div_size
  wire :dec_div_ex1_div_extd
  wire :dec_div_ex1_div_recform
  wire :dec_div_ex1_xer_ov_update
  wire :dec_mul_ex1_mul_recform
  wire :dec_mul_ex1_mul_val
  wire :dec_mul_ex1_mul_ord
  wire :dec_mul_ex1_mul_ret
  wire :dec_mul_ex1_mul_sign
  wire :dec_mul_ex1_mul_size
  wire :dec_mul_ex1_mul_imm
  wire :dec_mul_ex1_xer_ov_update
  wire :mul_byp_ex5_ord_done
  wire :mul_byp_ex5_done
  wire :mul_byp_ex5_abort
  wire :mul_byp_ex6_rt, width: 64
  wire :mul_byp_ex6_xer, width: 10
  wire :mul_byp_ex6_cr, width: 4
  wire :byp_br_ex3_cr, width: 4
  wire :byp_br_ex2_cr1, width: 4
  wire :byp_br_ex2_cr2, width: 4
  wire :byp_br_ex2_cr3, width: 4
  wire :byp_br_ex2_lr1, width: 64
  wire :byp_br_ex2_lr2, width: 64
  wire :byp_br_ex2_ctr, width: 64
  wire :ex1_spr_msr_cm
  wire :ex4_spr_msr_cm
  wire :br_dec_ex3_execute_vld
  wire :dec_byp_ex1_rs_capt
  wire :dec_byp_ex1_ra_capt
  wire :mul_dec_ex6_ord_done
  wire :div_dec_ex4_done
  wire :pop_byp_ex4_rt, width: 64
  wire :cnt_byp_ex2_rt, width: 7
  wire :prm_byp_ex2_rt, width: 8
  wire :dec_cnt_ex2_instr
  wire :dec_byp_ex4_pop_done
  wire :dec_byp_ex3_cnt_done
  wire :dec_byp_ex3_prm_done
  wire :dec_byp_ex3_dlm_done
  wire :dec_br_ex0_act
  wire :dlm_byp_ex2_rt, width: 4
  wire :dlm_byp_ex2_xer, width: 10
  wire :dlm_byp_ex2_cr, width: 4
  wire :dec_bcd_ex1_val
  wire :dec_bcd_ex1_is_addg6s
  wire :dec_bcd_ex1_is_cdtbcd
  wire :byp_bcd_ex2_rs1, width: 64
  wire :byp_bcd_ex2_rs2, width: 64
  wire :bcd_byp_ex3_rt, width: 64
  wire :bcd_byp_ex3_done
  wire :dec_ord_flush
  wire :dec_byp_ex4_hpriv
  wire :dec_byp_ex4_instr, width: 32
  wire :byp_dec_ex2_abort
  wire :alu_scan_in
  wire :alu_scan_out
  wire :pop_scan_in
  wire :pop_scan_out
  wire :pop_ex1_instr, width: 2
  wire :bperm_bprm_bit_0_bperm_bit_s, width: 8
  wire :bperm_bprm_bit_0_bperm_bit_y
  wire :bperm_bprm_bit_1_bperm_bit_s, width: 8
  wire :bperm_bprm_bit_1_bperm_bit_y
  wire :bperm_bprm_bit_2_bperm_bit_s, width: 8
  wire :bperm_bprm_bit_2_bperm_bit_y
  wire :bperm_bprm_bit_3_bperm_bit_s, width: 8
  wire :bperm_bprm_bit_3_bperm_bit_y
  wire :bperm_bprm_bit_4_bperm_bit_s, width: 8
  wire :bperm_bprm_bit_4_bperm_bit_y
  wire :bperm_bprm_bit_5_bperm_bit_s, width: 8
  wire :bperm_bprm_bit_5_bperm_bit_y
  wire :bperm_bprm_bit_6_bperm_bit_s, width: 8
  wire :bperm_bprm_bit_6_bperm_bit_y
  wire :bperm_bprm_bit_7_bperm_bit_s, width: 8
  wire :bperm_bprm_bit_7_bperm_bit_y
  wire :bcd_scan_in
  wire :bcd_scan_out
  wire :div_scan_in
  wire :div_scan_out
  wire :mult_scan_in
  wire :mult_scan_out
  wire :br_pc_br_func_sl_thold_2
  wire :br_pc_br_sg_2
  wire :br_clkoff_b
  wire :br_act_dis
  wire :br_scan_in
  wire :br_scan_out
  wire :br_rv_br_ex0_fusion
  wire :byp_scan_in
  wire :byp_scan_out
  wire :dec_scan_in
  wire :dec_scan_out

  instance :alu, XuAlu
  port :clk => [:alu, :clk]
  port :rst => [:alu, :rst]
  port :vdd => [:alu, :vdd]
  port :gnd => [:alu, :gnd]
  port :d_mode_dc => [:alu, :d_mode_dc]
  port :delay_lclkr_dc => [:alu, :delay_lclkr_dc]
  port :mpw1_dc_b => [:alu, :mpw1_dc_b]
  port :mpw2_dc_b => [:alu, :mpw2_dc_b]
  port :func_sl_force => [:alu, :func_sl_force]
  port :func_sl_thold_0_b => [:alu, :func_sl_thold_0_b]
  port :sg_0 => [:alu, :sg_0]
  port :alu_scan_in => [:alu, :scan_in]
  port [:alu, :scan_out] => :alu_scan_out
  port :dec_alu_ex1_act => [:alu, :dec_alu_ex1_act]
  port :dec_alu_ex1_instr => [:alu, :dec_alu_ex1_instr]
  port :dec_alu_ex1_sel_isel => [:alu, :dec_alu_ex1_sel_isel]
  port :dec_alu_ex1_add_rs1_inv => [:alu, :dec_alu_ex1_add_rs1_inv]
  port :dec_alu_ex2_add_ci_sel => [:alu, :dec_alu_ex2_add_ci_sel]
  port :dec_alu_ex1_sel_trap => [:alu, :dec_alu_ex1_sel_trap]
  port :dec_alu_ex1_sel_cmpl => [:alu, :dec_alu_ex1_sel_cmpl]
  port :dec_alu_ex1_sel_cmp => [:alu, :dec_alu_ex1_sel_cmp]
  port :dec_alu_ex1_msb_64b_sel => [:alu, :dec_alu_ex1_msb_64b_sel]
  port :dec_alu_ex1_xer_ov_en => [:alu, :dec_alu_ex1_xer_ov_en]
  port :dec_alu_ex1_xer_ca_en => [:alu, :dec_alu_ex1_xer_ca_en]
  port :byp_alu_ex2_rs1 => [:alu, :byp_alu_ex2_rs1]
  port :byp_alu_ex2_rs2 => [:alu, :byp_alu_ex2_rs2]
  port :byp_alu_ex2_cr_bit => [:alu, :byp_alu_ex2_cr_bit]
  port :byp_alu_ex2_xer => [:alu, :byp_alu_ex2_xer]
  port [:alu, :alu_byp_ex2_add_rt] => :alu_byp_ex2_add_rt
  port [:alu, :alu_byp_ex3_rt] => :alu_byp_ex3_rt
  port [:alu, :alu_byp_ex3_cr] => :alu_byp_ex3_cr
  port [:alu, :alu_byp_ex3_xer] => :alu_byp_ex3_xer
  port [:alu, :alu_dec_ex3_trap_val] => :alu_dec_ex3_trap_val

  instance :pop, TriStPopcnt
  port :clk => [:pop, :clk]
  port :rst => [:pop, :rst]
  port :vdd => [:pop, :vdd]
  port :gnd => [:pop, :gnd]
  port :delay_lclkr_dc => [:pop, :delay_lclkr_dc]
  port :mpw1_dc_b => [:pop, :mpw1_dc_b]
  port :mpw2_dc_b => [:pop, :mpw2_dc_b]
  port :d_mode_dc => [:pop, :d_mode_dc]
  port :func_sl_force => [:pop, :func_sl_force]
  port :func_sl_thold_0_b => [:pop, :func_sl_thold_0_b]
  port :sg_0 => [:pop, :sg_0]
  port :pop_scan_in => [:pop, :scan_in]
  port [:pop, :scan_out] => :pop_scan_out
  port :dec_pop_ex1_act => [:pop, :ex1_act]
  port :pop_ex1_instr => [:pop, :ex1_instr]
  port :byp_pop_ex2_rs1 => [:pop, :ex2_popcnt_rs1]
  port [:pop, :ex4_popcnt_rt] => :pop_byp_ex4_rt

  instance :cnt, TriStCntlz
  port :dec_cnt_ex2_instr => [:cnt, :dword]
  port :byp_cnt_ex2_rs1 => [:cnt, :a]
  port [:cnt, :y] => :cnt_byp_ex2_rt

  instance :bperm_bprm_bit_0_bperm_bit, Xu0Bprm
  port :byp_alu_ex2_rs2 => [:bperm_bprm_bit_0_bperm_bit, :a]
  port :bperm_bprm_bit_0_bperm_bit_s => [:bperm_bprm_bit_0_bperm_bit, :s]
  port [:bperm_bprm_bit_0_bperm_bit, :y] => :bperm_bprm_bit_0_bperm_bit_y

  instance :bperm_bprm_bit_1_bperm_bit, Xu0Bprm
  port :byp_alu_ex2_rs2 => [:bperm_bprm_bit_1_bperm_bit, :a]
  port :bperm_bprm_bit_1_bperm_bit_s => [:bperm_bprm_bit_1_bperm_bit, :s]
  port [:bperm_bprm_bit_1_bperm_bit, :y] => :bperm_bprm_bit_1_bperm_bit_y

  instance :bperm_bprm_bit_2_bperm_bit, Xu0Bprm
  port :byp_alu_ex2_rs2 => [:bperm_bprm_bit_2_bperm_bit, :a]
  port :bperm_bprm_bit_2_bperm_bit_s => [:bperm_bprm_bit_2_bperm_bit, :s]
  port [:bperm_bprm_bit_2_bperm_bit, :y] => :bperm_bprm_bit_2_bperm_bit_y

  instance :bperm_bprm_bit_3_bperm_bit, Xu0Bprm
  port :byp_alu_ex2_rs2 => [:bperm_bprm_bit_3_bperm_bit, :a]
  port :bperm_bprm_bit_3_bperm_bit_s => [:bperm_bprm_bit_3_bperm_bit, :s]
  port [:bperm_bprm_bit_3_bperm_bit, :y] => :bperm_bprm_bit_3_bperm_bit_y

  instance :bperm_bprm_bit_4_bperm_bit, Xu0Bprm
  port :byp_alu_ex2_rs2 => [:bperm_bprm_bit_4_bperm_bit, :a]
  port :bperm_bprm_bit_4_bperm_bit_s => [:bperm_bprm_bit_4_bperm_bit, :s]
  port [:bperm_bprm_bit_4_bperm_bit, :y] => :bperm_bprm_bit_4_bperm_bit_y

  instance :bperm_bprm_bit_5_bperm_bit, Xu0Bprm
  port :byp_alu_ex2_rs2 => [:bperm_bprm_bit_5_bperm_bit, :a]
  port :bperm_bprm_bit_5_bperm_bit_s => [:bperm_bprm_bit_5_bperm_bit, :s]
  port [:bperm_bprm_bit_5_bperm_bit, :y] => :bperm_bprm_bit_5_bperm_bit_y

  instance :bperm_bprm_bit_6_bperm_bit, Xu0Bprm
  port :byp_alu_ex2_rs2 => [:bperm_bprm_bit_6_bperm_bit, :a]
  port :bperm_bprm_bit_6_bperm_bit_s => [:bperm_bprm_bit_6_bperm_bit, :s]
  port [:bperm_bprm_bit_6_bperm_bit, :y] => :bperm_bprm_bit_6_bperm_bit_y

  instance :bperm_bprm_bit_7_bperm_bit, Xu0Bprm
  port :byp_alu_ex2_rs2 => [:bperm_bprm_bit_7_bperm_bit, :a]
  port :bperm_bprm_bit_7_bperm_bit_s => [:bperm_bprm_bit_7_bperm_bit, :s]
  port [:bperm_bprm_bit_7_bperm_bit, :y] => :bperm_bprm_bit_7_bperm_bit_y

  instance :bcd, Xu0Bcd
  port :clk => [:bcd, :clk]
  port :rst => [:bcd, :rst]
  port :vdd => [:bcd, :vdd]
  port :gnd => [:bcd, :gnd]
  port :d_mode_dc => [:bcd, :d_mode_dc]
  port :delay_lclkr_dc => [:bcd, :delay_lclkr_dc]
  port :mpw1_dc_b => [:bcd, :mpw1_dc_b]
  port :mpw2_dc_b => [:bcd, :mpw2_dc_b]
  port :func_sl_force => [:bcd, :func_sl_force]
  port :func_sl_thold_0_b => [:bcd, :func_sl_thold_0_b]
  port :sg_0 => [:bcd, :sg_0]
  port :bcd_scan_in => [:bcd, :scan_in]
  port [:bcd, :scan_out] => :bcd_scan_out
  port :dec_bcd_ex1_val => [:bcd, :dec_bcd_ex1_val]
  port :dec_bcd_ex1_is_addg6s => [:bcd, :dec_bcd_ex1_is_addg6s]
  port :dec_bcd_ex1_is_cdtbcd => [:bcd, :dec_bcd_ex1_is_cdtbcd]
  port :byp_bcd_ex2_rs1 => [:bcd, :byp_bcd_ex2_rs1]
  port :byp_bcd_ex2_rs2 => [:bcd, :byp_bcd_ex2_rs2]
  port [:bcd, :bcd_byp_ex3_rt] => :bcd_byp_ex3_rt
  port [:bcd, :bcd_byp_ex3_done] => :bcd_byp_ex3_done

  instance :dlm, Xu0Dlmzb
  port :byp_dlm_ex2_rs1 => [:dlm, :byp_dlm_ex2_rs1]
  port :byp_dlm_ex2_rs2 => [:dlm, :byp_dlm_ex2_rs2]
  port :byp_dlm_ex2_xer => [:dlm, :byp_dlm_ex2_xer]
  port [:dlm, :dlm_byp_ex2_xer] => :dlm_byp_ex2_xer
  port [:dlm, :dlm_byp_ex2_cr] => :dlm_byp_ex2_cr
  port [:dlm, :dlm_byp_ex2_rt] => :dlm_byp_ex2_rt

  instance :div, Xu0DivR4
  port :clk => [:div, :clk]
  port :rst => [:div, :rst]
  port :vdd => [:div, :vdd]
  port :gnd => [:div, :gnd]
  port :d_mode_dc => [:div, :d_mode_dc]
  port :delay_lclkr_dc => [:div, :delay_lclkr_dc]
  port :mpw1_dc_b => [:div, :mpw1_dc_b]
  port :mpw2_dc_b => [:div, :mpw2_dc_b]
  port :func_sl_force => [:div, :func_sl_force]
  port :func_sl_thold_0_b => [:div, :func_sl_thold_0_b]
  port :sg_0 => [:div, :sg_0]
  port :div_scan_in => [:div, :scan_in]
  port [:div, :scan_out] => :div_scan_out
  port :dec_div_ex1_div_ctr => [:div, :dec_div_ex1_div_ctr]
  port :dec_div_ex1_div_act => [:div, :dec_div_ex1_div_act]
  port :dec_div_ex1_div_val => [:div, :dec_div_ex1_div_val]
  port :dec_div_ex1_div_sign => [:div, :dec_div_ex1_div_sign]
  port :dec_div_ex1_div_size => [:div, :dec_div_ex1_div_size]
  port :dec_div_ex1_div_extd => [:div, :dec_div_ex1_div_extd]
  port :dec_div_ex1_div_recform => [:div, :dec_div_ex1_div_recform]
  port :dec_div_ex1_xer_ov_update => [:div, :dec_div_ex1_xer_ov_update]
  port :byp_div_ex2_rs1 => [:div, :byp_div_ex2_rs1]
  port :byp_div_ex2_rs2 => [:div, :byp_div_ex2_rs2]
  port :byp_div_ex2_xer => [:div, :byp_div_ex2_xer]
  port :dec_ord_flush => [:div, :cp_flush]
  port [:div, :div_byp_ex4_rt] => :div_byp_ex4_rt
  port [:div, :div_byp_ex4_done] => :div_byp_ex4_done
  port [:div, :div_byp_ex4_xer] => :div_byp_ex4_xer
  port [:div, :div_byp_ex4_cr] => :div_byp_ex4_cr
  port :ex1_spr_msr_cm => [:div, :ex1_spr_msr_cm]
  port [:div, :div_spr_running] => :div_spr_running

  instance :mult, TriStMult
  port :clk => [:mult, :clk]
  port :rst => [:mult, :rst]
  port :vdd => [:mult, :vdd]
  port :gnd => [:mult, :gnd]
  port :d_mode_dc => [:mult, :d_mode_dc]
  port :delay_lclkr_dc => [:mult, :delay_lclkr_dc]
  port :mpw1_dc_b => [:mult, :mpw1_dc_b]
  port :mpw2_dc_b => [:mult, :mpw2_dc_b]
  port :func_sl_force => [:mult, :func_sl_force]
  port :func_sl_thold_0_b => [:mult, :func_sl_thold_0_b]
  port :sg_0 => [:mult, :sg_0]
  port :mult_scan_in => [:mult, :scan_in]
  port [:mult, :scan_out] => :mult_scan_out
  port :dec_mul_ex1_mul_recform => [:mult, :dec_mul_ex1_mul_recform]
  port :dec_mul_ex1_mul_val => [:mult, :dec_mul_ex1_mul_val]
  port :dec_mul_ex1_mul_ord => [:mult, :dec_mul_ex1_mul_ord]
  port :dec_mul_ex1_mul_ret => [:mult, :dec_mul_ex1_mul_ret]
  port :dec_mul_ex1_mul_sign => [:mult, :dec_mul_ex1_mul_sign]
  port :dec_mul_ex1_mul_size => [:mult, :dec_mul_ex1_mul_size]
  port :dec_mul_ex1_mul_imm => [:mult, :dec_mul_ex1_mul_imm]
  port :dec_mul_ex1_xer_ov_update => [:mult, :dec_mul_ex1_xer_ov_update]
  port :cp_flush => [:mult, :cp_flush]
  port :ex1_spr_msr_cm => [:mult, :ex1_spr_msr_cm]
  port :byp_mul_ex2_rs1 => [:mult, :byp_mul_ex2_rs1]
  port :byp_mul_ex2_rs2 => [:mult, :byp_mul_ex2_rs2]
  port :byp_mul_ex2_abort => [:mult, :byp_mul_ex2_abort]
  port :byp_mul_ex2_xer => [:mult, :byp_mul_ex2_xer]
  port [:mult, :mul_byp_ex6_rt] => :mul_byp_ex6_rt
  port [:mult, :mul_byp_ex6_xer] => :mul_byp_ex6_xer
  port [:mult, :mul_byp_ex6_cr] => :mul_byp_ex6_cr
  port [:mult, :mul_byp_ex5_abort] => :mul_byp_ex5_abort
  port [:mult, :mul_byp_ex5_ord_done] => :mul_byp_ex5_ord_done
  port [:mult, :mul_byp_ex5_done] => :mul_byp_ex5_done
  port [:mult, :mul_spr_running] => :mul_spr_running

  instance :br, Xu0Br
  port :vdd => [:br, :vdd]
  port :gnd => [:br, :gnd]
  port :clk => [:br, :clk]
  port :rst => [:br, :rst]
  port :br_pc_br_func_sl_thold_2 => [:br, :pc_br_func_sl_thold_2]
  port :br_pc_br_sg_2 => [:br, :pc_br_sg_2]
  port :br_clkoff_b => [:br, :clkoff_b]
  port :br_act_dis => [:br, :act_dis]
  port :pc_xu_ccflush_dc => [:br, :tc_ac_ccflush_dc]
  port :d_mode_dc => [:br, :d_mode]
  port :delay_lclkr_dc => [:br, :delay_lclkr]
  port :mpw1_dc_b => [:br, :mpw1_b]
  port :mpw2_dc_b => [:br, :mpw2_b]
  port :br_scan_in => [:br, :scan_in]
  port [:br, :scan_out] => :br_scan_out
  port :rv_xu0_vld => [:br, :rv_br_vld]
  port :br_rv_br_ex0_fusion => [:br, :rv_br_ex0_fusion]
  port :rv_xu0_ex0_instr => [:br, :rv_br_ex0_instr]
  port :rv_xu0_ex0_ifar => [:br, :rv_br_ex0_ifar]
  port :rv_xu0_ex0_itag => [:br, :rv_br_ex0_itag]
  port :rv_xu0_ex0_t2_p => [:br, :rv_br_ex0_t2_p]
  port :rv_xu0_ex0_t3_p => [:br, :rv_br_ex0_t3_p]
  port :rv_xu0_ex0_bta_val => [:br, :rv_br_ex0_bta_val]
  port :rv_xu0_ex0_pred_bta => [:br, :rv_br_ex0_pred_bta]
  port :rv_xu0_ex0_pred => [:br, :rv_br_ex0_pred]
  port :rv_xu0_ex0_ls_ptr => [:br, :rv_br_ex0_ls_ptr]
  port :rv_xu0_ex0_gshare => [:br, :rv_br_ex0_gshare]
  port :rv_xu0_ex0_bh_update => [:br, :rv_br_ex0_bh_update]
  port :rv_xu0_ex0_spec_flush => [:br, :rv_br_ex0_spec_flush]
  port :rv_xu0_ex1_spec_flush => [:br, :rv_br_ex1_spec_flush]
  port :byp_dec_ex2_abort => [:br, :bp_br_ex2_abort]
  port :dec_br_ex0_act => [:br, :dec_br_ex0_act]
  port :byp_br_ex2_cr1 => [:br, :byp_br_ex2_cr1]
  port :byp_br_ex2_cr2 => [:br, :byp_br_ex2_cr2]
  port :byp_br_ex2_cr3 => [:br, :byp_br_ex2_cr3]
  port :byp_br_ex2_lr1 => [:br, :byp_br_ex2_lr1]
  port :byp_br_ex2_lr2 => [:br, :byp_br_ex2_lr2]
  port :byp_br_ex2_ctr => [:br, :byp_br_ex2_ctr]
  port :byp_br_ex3_cr => [:br, :mux_br_ex3_cr]
  port [:br, :br_lr_we] => :br_byp_ex3_lr_we
  port [:br, :br_lr_wd] => :br_byp_ex3_lr_wd
  port [:br, :br_ctr_we] => :br_byp_ex3_ctr_we
  port [:br, :br_ctr_wd] => :br_byp_ex3_ctr_wd
  port [:br, :br_cr_we] => :br_byp_ex3_cr_we
  port [:br, :br_cr_wd] => :br_byp_ex3_cr_wd
  port [:br, :br_iu_execute_vld] => :br_iu_execute_vld
  port [:br, :br_iu_itag] => :br_iu_itag
  port [:br, :br_iu_taken] => :br_iu_taken
  port [:br, :br_iu_bta] => :br_iu_bta
  port [:br, :br_iu_ls_ptr] => :br_iu_ls_ptr
  port [:br, :br_iu_ls_data] => :br_iu_ls_data
  port [:br, :br_iu_ls_update] => :br_iu_ls_update
  port [:br, :br_iu_gshare] => :br_iu_gshare
  port [:br, :br_iu_perf_events] => :br_iu_perf_events
  port [:br, :br_iu_redirect] => :br_iu_redirect
  port :perf_event_en => [:br, :perf_event_en]
  port :spr_xesr2 => [:br, :spr_xesr2]
  port :spr_msr_cm => [:br, :spr_msr_cm]
  port [:br, :br_dec_ex3_execute_vld] => :br_dec_ex3_execute_vld
  port :iu_br_t0_flush_ifar => [:br, :iu_br_t0_flush_ifar]
  port :cp_flush => [:br, :iu_br_flush]

  instance :byp, Xu0Byp
  port :vdd => [:byp, :vdd]
  port :gnd => [:byp, :gnd]
  port :clk => [:byp, :clk]
  port :rst => [:byp, :rst]
  port :d_mode_dc => [:byp, :d_mode_dc]
  port :delay_lclkr_dc => [:byp, :delay_lclkr_dc]
  port :mpw1_dc_b => [:byp, :mpw1_dc_b]
  port :mpw2_dc_b => [:byp, :mpw2_dc_b]
  port :func_sl_force => [:byp, :func_sl_force]
  port :func_sl_thold_0_b => [:byp, :func_sl_thold_0_b]
  port :sg_0 => [:byp, :sg_0]
  port :byp_scan_in => [:byp, :scan_in]
  port [:byp, :scan_out] => :byp_scan_out
  port :ex4_spr_msr_cm => [:byp, :ex4_spr_msr_cm]
  port :dec_byp_ex0_act => [:byp, :dec_byp_ex0_act]
  port :xu1_xu0_ex3_act => [:byp, :xu1_xu0_ex3_act]
  port :lq_xu_ex5_act => [:byp, :lq_xu_ex5_act]
  port :dec_byp_ex1_imm => [:byp, :dec_byp_ex1_imm]
  port :dec_byp_ex1_instr => [:byp, :dec_byp_ex1_instr]
  port :dec_byp_ex1_is_mflr => [:byp, :dec_byp_ex1_is_mflr]
  port :dec_byp_ex1_is_mfxer => [:byp, :dec_byp_ex1_is_mfxer]
  port :dec_byp_ex1_is_mtxer => [:byp, :dec_byp_ex1_is_mtxer]
  port :dec_byp_ex1_is_mfcr_sel => [:byp, :dec_byp_ex1_is_mfcr_sel]
  port :dec_byp_ex1_is_mfcr => [:byp, :dec_byp_ex1_is_mfcr]
  port :dec_byp_ex1_is_mtcr => [:byp, :dec_byp_ex1_is_mtcr]
  port :dec_byp_ex1_is_mfctr => [:byp, :dec_byp_ex1_is_mfctr]
  port :dec_byp_ex3_is_mtspr => [:byp, :dec_byp_ex3_is_mtspr]
  port :dec_byp_ex1_cr_sel => [:byp, :dec_byp_ex1_cr_sel]
  port :dec_byp_ex1_xer_sel => [:byp, :dec_byp_ex1_xer_sel]
  port :dec_byp_ex1_rs_capt => [:byp, :dec_byp_ex1_rs_capt]
  port :dec_byp_ex1_ra_capt => [:byp, :dec_byp_ex1_ra_capt]
  port :dec_byp_ex0_rs2_sel_imm => [:byp, :dec_byp_ex0_rs2_sel_imm]
  port :dec_byp_ex0_rs1_sel_zero => [:byp, :dec_byp_ex0_rs1_sel_zero]
  port :dec_byp_ex3_mtiar => [:byp, :dec_byp_ex3_mtiar]
  port :dec_byp_ex5_ord_sel => [:byp, :dec_byp_ex5_ord_sel]
  port :rv_xu0_ex0_s1_v => [:byp, :rv_xu0_ex0_s1_v]
  port :rv_xu0_ex0_s2_v => [:byp, :rv_xu0_ex0_s2_v]
  port :rv_xu0_ex0_s3_v => [:byp, :rv_xu0_ex0_s3_v]
  port :rv_xu0_s1_fxu0_sel => [:byp, :rv_xu0_s1_fxu0_sel]
  port :rv_xu0_s2_fxu0_sel => [:byp, :rv_xu0_s2_fxu0_sel]
  port :rv_xu0_s3_fxu0_sel => [:byp, :rv_xu0_s3_fxu0_sel]
  port :rv_xu0_s1_fxu1_sel => [:byp, :rv_xu0_s1_fxu1_sel]
  port :rv_xu0_s2_fxu1_sel => [:byp, :rv_xu0_s2_fxu1_sel]
  port :rv_xu0_s3_fxu1_sel => [:byp, :rv_xu0_s3_fxu1_sel]
  port :rv_xu0_s1_lq_sel => [:byp, :rv_xu0_s1_lq_sel]
  port :rv_xu0_s2_lq_sel => [:byp, :rv_xu0_s2_lq_sel]
  port :rv_xu0_s3_lq_sel => [:byp, :rv_xu0_s3_lq_sel]
  port :rv_xu0_s1_rel_sel => [:byp, :rv_xu0_s1_rel_sel]
  port :rv_xu0_s2_rel_sel => [:byp, :rv_xu0_s2_rel_sel]
  port :gpr_xu0_ex1_r1d => [:byp, :gpr_xu0_ex1_r1d]
  port :gpr_xu0_ex1_r2d => [:byp, :gpr_xu0_ex1_r2d]
  port :xer_xu0_ex1_r2d => [:byp, :xer_xu0_ex1_r2d]
  port :xer_xu0_ex1_r3d => [:byp, :xer_xu0_ex1_r3d]
  port :cr_xu0_ex1_r1d => [:byp, :cr_xu0_ex1_r1d]
  port :cr_xu0_ex1_r2d => [:byp, :cr_xu0_ex1_r2d]
  port :cr_xu0_ex1_r3d => [:byp, :cr_xu0_ex1_r3d]
  port :lr_xu0_ex1_r1d => [:byp, :lr_xu0_ex1_r1d]
  port :lr_xu0_ex1_r2d => [:byp, :lr_xu0_ex1_r2d]
  port :ctr_xu0_ex1_r2d => [:byp, :ctr_xu0_ex1_r2d]
  port :xu1_xu0_ex2_abort => [:byp, :xu1_xu0_ex2_abort]
  port :xu1_xu0_ex2_rt => [:byp, :xu1_xu0_ex2_rt]
  port :xu1_xu0_ex3_rt => [:byp, :xu1_xu0_ex3_rt]
  port :xu1_xu0_ex4_rt => [:byp, :xu1_xu0_ex4_rt]
  port :xu1_xu0_ex5_rt => [:byp, :xu1_xu0_ex5_rt]
  port :lq_xu_ex5_abort => [:byp, :lq_xu_ex5_abort]
  port :lq_xu_ex5_data => [:byp, :lq_xu_ex5_data]
  port :lq_xu_ex5_rt => [:byp, :lq_xu_ex5_rt]
  port :lq_xu_rel_rt => [:byp, :lq_xu_rel_rt]
  port :lq_xu_rel_act => [:byp, :lq_xu_rel_act]
  port :lq_xu_ex5_cr => [:byp, :lq_xu_ex5_cr]
  port :xu1_xu0_ex3_cr => [:byp, :xu1_xu0_ex3_cr]
  port :xu1_xu0_ex3_xer => [:byp, :xu1_xu0_ex3_xer]
  port :alu_byp_ex2_add_rt => [:byp, :alu_byp_ex2_add_rt]
  port :alu_byp_ex3_rt => [:byp, :alu_byp_ex3_rt]
  port :alu_byp_ex3_cr => [:byp, :alu_byp_ex3_cr]
  port :alu_byp_ex3_xer => [:byp, :alu_byp_ex3_xer]
  port :br_byp_ex3_lr_we => [:byp, :br_byp_ex3_lr_we]
  port :br_byp_ex3_lr_wd => [:byp, :br_byp_ex3_lr_wd]
  port :br_byp_ex3_ctr_we => [:byp, :br_byp_ex3_ctr_we]
  port :br_byp_ex3_ctr_wd => [:byp, :br_byp_ex3_ctr_wd]
  port :br_byp_ex3_cr_we => [:byp, :br_byp_ex3_cr_we]
  port :br_byp_ex3_cr_wd => [:byp, :br_byp_ex3_cr_wd]
  port :spr_xu_ord_write_done => [:byp, :spr_xu_ord_write_done]
  port :spr_xu_ex4_rd_data => [:byp, :spr_xu_ex4_rd_data]
  port [:byp, :xu_spr_ex2_rs1] => :xu_spr_ex2_rs1
  port :xu_slowspr_val_in => [:byp, :xu_slowspr_val_in]
  port :xu_slowspr_rw_in => [:byp, :xu_slowspr_rw_in]
  port :xu_slowspr_data_in => [:byp, :xu_slowspr_data_in]
  port :xu_slowspr_done_in => [:byp, :xu_slowspr_done_in]
  port :div_byp_ex4_done => [:byp, :div_byp_ex4_done]
  port :div_byp_ex4_rt => [:byp, :div_byp_ex4_rt]
  port :div_byp_ex4_xer => [:byp, :div_byp_ex4_xer]
  port :div_byp_ex4_cr => [:byp, :div_byp_ex4_cr]
  port :mul_byp_ex5_ord_done => [:byp, :mul_byp_ex5_ord_done]
  port :mul_byp_ex5_done => [:byp, :mul_byp_ex5_done]
  port :mul_byp_ex5_abort => [:byp, :mul_byp_ex5_abort]
  port :mul_byp_ex6_rt => [:byp, :mul_byp_ex6_rt]
  port :mul_byp_ex6_xer => [:byp, :mul_byp_ex6_xer]
  port :mul_byp_ex6_cr => [:byp, :mul_byp_ex6_cr]
  port :iu_xu_ord_write_done => [:byp, :iu_xu_ord_write_done]
  port :iu_xu_ex5_data => [:byp, :iu_xu_ex5_data]
  port :lq_xu_ord_write_done => [:byp, :lq_xu_ord_write_done]
  port :dec_byp_ex4_hpriv => [:byp, :dec_byp_ex4_hpriv]
  port :dec_byp_ex4_instr => [:byp, :dec_byp_ex4_instr]
  port :dec_byp_ex4_pop_done => [:byp, :dec_byp_ex4_pop_done]
  port :dec_byp_ex3_cnt_done => [:byp, :dec_byp_ex3_cnt_done]
  port :dec_byp_ex3_prm_done => [:byp, :dec_byp_ex3_prm_done]
  port :dec_byp_ex3_dlm_done => [:byp, :dec_byp_ex3_dlm_done]
  port :bcd_byp_ex3_done => [:byp, :bcd_byp_ex3_done]
  port :pop_byp_ex4_rt => [:byp, :pop_byp_ex4_rt]
  port :cnt_byp_ex2_rt => [:byp, :cnt_byp_ex2_rt]
  port :prm_byp_ex2_rt => [:byp, :prm_byp_ex2_rt]
  port :dlm_byp_ex2_rt => [:byp, :dlm_byp_ex2_rt]
  port :dlm_byp_ex2_xer => [:byp, :dlm_byp_ex2_xer]
  port :dlm_byp_ex2_cr => [:byp, :dlm_byp_ex2_cr]
  port :bcd_byp_ex3_rt => [:byp, :bcd_byp_ex3_rt]
  port :mm_xu_cr0_eq => [:byp, :mm_xu_cr0_eq]
  port :mm_xu_cr0_eq_valid => [:byp, :mm_xu_cr0_eq_valid]
  port [:byp, :xu_iu_rs_is] => :xu_iu_rs_is
  port [:byp, :xu_iu_ra_entry] => :xu_iu_ra_entry
  port [:byp, :xu_iu_rb] => :xu_iu_rb
  port [:byp, :xu_iu_rs_data] => :xu_iu_rs_data
  port [:byp, :xu_lq_rs_is] => :xu_lq_rs_is
  port [:byp, :xu_lq_ra_entry] => :xu_lq_ra_entry
  port [:byp, :xu_lq_rb] => :xu_lq_rb
  port [:byp, :xu_lq_rs_data] => :xu_lq_rs_data
  port [:byp, :xu_mm_ra_entry] => :xu_mm_ra_entry
  port [:byp, :xu_mm_rb] => :xu_mm_rb
  port [:byp, :xu0_xu1_ex2_abort] => :xu0_xu1_ex2_abort
  port [:byp, :xu0_xu1_ex6_abort] => :xu0_xu1_ex6_abort
  port [:byp, :xu0_lq_ex3_abort] => :xu0_lq_ex3_abort
  port [:byp, :xu0_xu1_ex2_rt] => :xu0_xu1_ex2_rt
  port [:byp, :xu0_xu1_ex3_rt] => :xu0_xu1_ex3_rt
  port [:byp, :xu0_xu1_ex4_rt] => :xu0_xu1_ex4_rt
  port [:byp, :xu0_xu1_ex5_rt] => :xu0_xu1_ex5_rt
  port [:byp, :xu0_xu1_ex6_rt] => :xu0_xu1_ex6_rt
  port [:byp, :xu0_xu1_ex7_rt] => :xu0_xu1_ex7_rt
  port [:byp, :xu0_xu1_ex8_rt] => :xu0_xu1_ex8_rt
  port [:byp, :xu0_xu1_ex6_lq_rt] => :xu0_xu1_ex6_lq_rt
  port [:byp, :xu0_xu1_ex7_lq_rt] => :xu0_xu1_ex7_lq_rt
  port [:byp, :xu0_xu1_ex8_lq_rt] => :xu0_xu1_ex8_lq_rt
  port [:byp, :xu0_lq_ex3_rt] => :xu0_lq_ex3_rt
  port [:byp, :xu0_lq_ex4_rt] => :xu0_lq_ex4_rt
  port [:byp, :xu0_lq_ex6_act] => :xu0_lq_ex6_act
  port [:byp, :xu0_lq_ex6_rt] => :xu0_lq_ex6_rt
  port [:byp, :xu0_pc_ram_data] => :xu0_pc_ram_data
  port [:byp, :xu0_xu1_ex3_cr] => :xu0_xu1_ex3_cr
  port [:byp, :xu0_xu1_ex4_cr] => :xu0_xu1_ex4_cr
  port [:byp, :xu0_xu1_ex6_cr] => :xu0_xu1_ex6_cr
  port [:byp, :xu0_xu1_ex3_xer] => :xu0_xu1_ex3_xer
  port [:byp, :xu0_xu1_ex4_xer] => :xu0_xu1_ex4_xer
  port [:byp, :xu0_xu1_ex6_xer] => :xu0_xu1_ex6_xer
  port [:byp, :byp_alu_ex2_rs1] => :byp_alu_ex2_rs1
  port [:byp, :byp_alu_ex2_rs2] => :byp_alu_ex2_rs2
  port [:byp, :byp_alu_ex2_cr_bit] => :byp_alu_ex2_cr_bit
  port [:byp, :byp_alu_ex2_xer] => :byp_alu_ex2_xer
  port [:byp, :byp_pop_ex2_rs1] => :byp_pop_ex2_rs1
  port [:byp, :byp_cnt_ex2_rs1] => :byp_cnt_ex2_rs1
  port [:byp, :byp_div_ex2_rs1] => :byp_div_ex2_rs1
  port [:byp, :byp_div_ex2_rs2] => :byp_div_ex2_rs2
  port [:byp, :byp_div_ex2_xer] => :byp_div_ex2_xer
  port [:byp, :byp_mul_ex2_rs1] => :byp_mul_ex2_rs1
  port [:byp, :byp_mul_ex2_rs2] => :byp_mul_ex2_rs2
  port [:byp, :byp_mul_ex2_abort] => :byp_mul_ex2_abort
  port [:byp, :byp_mul_ex2_xer] => :byp_mul_ex2_xer
  port [:byp, :byp_dlm_ex2_rs1] => :byp_dlm_ex2_rs1
  port [:byp, :byp_dlm_ex2_rs2] => :byp_dlm_ex2_rs2
  port [:byp, :byp_dlm_ex2_xer] => :byp_dlm_ex2_xer
  port [:byp, :byp_bcd_ex2_rs1] => :byp_bcd_ex2_rs1
  port [:byp, :byp_bcd_ex2_rs2] => :byp_bcd_ex2_rs2
  port [:byp, :byp_br_ex3_cr] => :byp_br_ex3_cr
  port [:byp, :byp_br_ex2_cr1] => :byp_br_ex2_cr1
  port [:byp, :byp_br_ex2_cr2] => :byp_br_ex2_cr2
  port [:byp, :byp_br_ex2_cr3] => :byp_br_ex2_cr3
  port [:byp, :byp_br_ex2_lr1] => :byp_br_ex2_lr1
  port [:byp, :byp_br_ex2_lr2] => :byp_br_ex2_lr2
  port [:byp, :byp_br_ex2_ctr] => :byp_br_ex2_ctr
  port [:byp, :xu0_rv_ex2_s1_abort] => :xu0_rv_ex2_s1_abort
  port [:byp, :xu0_rv_ex2_s2_abort] => :xu0_rv_ex2_s2_abort
  port [:byp, :xu0_rv_ex2_s3_abort] => :xu0_rv_ex2_s3_abort
  port [:byp, :byp_dec_ex2_abort] => :byp_dec_ex2_abort
  port [:byp, :xu0_iu_bta] => :xu0_iu_bta
  port [:byp, :xu0_gpr_ex6_wd] => :xu0_gpr_ex6_wd
  port [:byp, :xu0_xer_ex6_w0d] => :xu0_xer_ex6_w0d
  port [:byp, :xu0_cr_ex6_w0d] => :xu0_cr_ex6_w0d
  port [:byp, :xu0_ctr_ex4_w0d] => :xu0_ctr_ex4_w0d
  port [:byp, :xu0_lr_ex4_w0d] => :xu0_lr_ex4_w0d

  instance :dec, Xu0Dec
  port :clk => [:dec, :clk]
  port :rst => [:dec, :rst]
  port :vdd => [:dec, :vdd]
  port :gnd => [:dec, :gnd]
  port :d_mode_dc => [:dec, :d_mode_dc]
  port :delay_lclkr_dc => [:dec, :delay_lclkr_dc]
  port :mpw1_dc_b => [:dec, :mpw1_dc_b]
  port :mpw2_dc_b => [:dec, :mpw2_dc_b]
  port :func_sl_force => [:dec, :func_sl_force]
  port :func_sl_thold_0_b => [:dec, :func_sl_thold_0_b]
  port :sg_0 => [:dec, :sg_0]
  port :dec_scan_in => [:dec, :scan_in]
  port [:dec, :scan_out] => :dec_scan_out
  port :cp_flush => [:dec, :cp_flush]
  port :cp_next_itag_t0 => [:dec, :cp_next_itag_t0]
  port :rv_xu0_vld => [:dec, :rv_xu0_vld]
  port :rv_xu0_ex0_ord => [:dec, :rv_xu0_ex0_ord]
  port :rv_xu0_ex0_fusion => [:dec, :rv_xu0_ex0_fusion]
  port :rv_xu0_ex0_instr => [:dec, :rv_xu0_ex0_instr]
  port :rv_xu0_ex0_itag => [:dec, :rv_xu0_ex0_itag]
  port :rv_xu0_ex0_ucode => [:dec, :rv_xu0_ex0_ucode]
  port :rv_xu0_ex0_s1_v => [:dec, :rv_xu0_ex0_s1_v]
  port :rv_xu0_ex0_s2_v => [:dec, :rv_xu0_ex0_s2_v]
  port :rv_xu0_ex0_s2_t => [:dec, :rv_xu0_ex0_s2_t]
  port :rv_xu0_ex0_s3_v => [:dec, :rv_xu0_ex0_s3_v]
  port :rv_xu0_ex0_s3_t => [:dec, :rv_xu0_ex0_s3_t]
  port :rv_xu0_ex0_t1_v => [:dec, :rv_xu0_ex0_t1_v]
  port :rv_xu0_ex0_t1_p => [:dec, :rv_xu0_ex0_t1_p]
  port :rv_xu0_ex0_t1_t => [:dec, :rv_xu0_ex0_t1_t]
  port :rv_xu0_ex0_t2_v => [:dec, :rv_xu0_ex0_t2_v]
  port :rv_xu0_ex0_t2_p => [:dec, :rv_xu0_ex0_t2_p]
  port :rv_xu0_ex0_t2_t => [:dec, :rv_xu0_ex0_t2_t]
  port :rv_xu0_ex0_t3_v => [:dec, :rv_xu0_ex0_t3_v]
  port :rv_xu0_ex0_t3_p => [:dec, :rv_xu0_ex0_t3_p]
  port :rv_xu0_ex0_t3_t => [:dec, :rv_xu0_ex0_t3_t]
  port :rv_xu0_ex0_spec_flush => [:dec, :rv_xu0_ex0_spec_flush]
  port :rv_xu0_ex1_spec_flush => [:dec, :rv_xu0_ex1_spec_flush]
  port :rv_xu0_ex2_spec_flush => [:dec, :rv_xu0_ex2_spec_flush]
  port [:dec, :xu0_rv_ord_complete] => :xu0_rv_ord_complete
  port [:dec, :xu0_rv_ord_itag] => :xu0_rv_ord_itag
  port [:dec, :xu0_rv_hold_all] => :xu0_rv_hold_all
  port [:dec, :xu0_iu_execute_vld] => :xu0_iu_execute_vld
  port [:dec, :xu0_iu_itag] => :xu0_iu_itag
  port [:dec, :xu0_iu_mtiar] => :xu0_iu_mtiar
  port [:dec, :xu0_iu_exception_val] => :xu0_iu_exception_val
  port [:dec, :xu0_iu_exception] => :xu0_iu_exception
  port [:dec, :xu0_iu_n_flush] => :xu0_iu_n_flush
  port [:dec, :xu0_iu_np1_flush] => :xu0_iu_np1_flush
  port [:dec, :xu0_iu_flush2ucode] => :xu0_iu_flush2ucode
  port [:dec, :xu0_iu_perf_events] => :xu0_iu_perf_events
  port [:dec, :xu_iu_np1_async_flush] => :xu_iu_np1_async_flush
  port :iu_xu_async_complete => [:dec, :iu_xu_async_complete]
  port :iu_xu_credits_returned => [:dec, :iu_xu_credits_returned]
  port [:dec, :xu0_pc_ram_done] => :xu0_pc_ram_done
  port [:dec, :xu_iu_pri_val] => :xu_iu_pri_val
  port [:dec, :xu_iu_pri] => :xu_iu_pri
  port [:dec, :dec_pop_ex1_act] => :dec_pop_ex1_act
  port [:dec, :dec_alu_ex1_act] => :dec_alu_ex1_act
  port [:dec, :dec_alu_ex1_instr] => :dec_alu_ex1_instr
  port [:dec, :dec_alu_ex1_sel_isel] => :dec_alu_ex1_sel_isel
  port [:dec, :dec_alu_ex1_add_rs1_inv] => :dec_alu_ex1_add_rs1_inv
  port [:dec, :dec_alu_ex2_add_ci_sel] => :dec_alu_ex2_add_ci_sel
  port [:dec, :dec_alu_ex1_sel_trap] => :dec_alu_ex1_sel_trap
  port [:dec, :dec_alu_ex1_sel_cmpl] => :dec_alu_ex1_sel_cmpl
  port [:dec, :dec_alu_ex1_sel_cmp] => :dec_alu_ex1_sel_cmp
  port [:dec, :dec_alu_ex1_msb_64b_sel] => :dec_alu_ex1_msb_64b_sel
  port [:dec, :dec_alu_ex1_xer_ov_en] => :dec_alu_ex1_xer_ov_en
  port [:dec, :dec_alu_ex1_xer_ca_en] => :dec_alu_ex1_xer_ca_en
  port :alu_dec_ex3_trap_val => [:dec, :alu_dec_ex3_trap_val]
  port [:dec, :xu0_xu1_ex3_act] => :xu0_xu1_ex3_act
  port [:dec, :dec_mul_ex1_mul_recform] => :dec_mul_ex1_mul_recform
  port [:dec, :dec_mul_ex1_mul_val] => :dec_mul_ex1_mul_val
  port [:dec, :dec_mul_ex1_mul_ord] => :dec_mul_ex1_mul_ord
  port [:dec, :dec_mul_ex1_mul_ret] => :dec_mul_ex1_mul_ret
  port [:dec, :dec_mul_ex1_mul_sign] => :dec_mul_ex1_mul_sign
  port [:dec, :dec_mul_ex1_mul_size] => :dec_mul_ex1_mul_size
  port [:dec, :dec_mul_ex1_mul_imm] => :dec_mul_ex1_mul_imm
  port [:dec, :dec_mul_ex1_xer_ov_update] => :dec_mul_ex1_xer_ov_update
  port :mul_dec_ex6_ord_done => [:dec, :mul_dec_ex6_ord_done]
  port [:dec, :dec_ord_flush] => :dec_ord_flush
  port [:dec, :dec_div_ex1_div_ctr] => :dec_div_ex1_div_ctr
  port [:dec, :dec_div_ex1_div_act] => :dec_div_ex1_div_act
  port [:dec, :dec_div_ex1_div_val] => :dec_div_ex1_div_val
  port [:dec, :dec_div_ex1_div_sign] => :dec_div_ex1_div_sign
  port [:dec, :dec_div_ex1_div_size] => :dec_div_ex1_div_size
  port [:dec, :dec_div_ex1_div_extd] => :dec_div_ex1_div_extd
  port [:dec, :dec_div_ex1_div_recform] => :dec_div_ex1_div_recform
  port [:dec, :dec_div_ex1_xer_ov_update] => :dec_div_ex1_xer_ov_update
  port :div_dec_ex4_done => [:dec, :div_dec_ex4_done]
  port :spr_xu_ord_read_done => [:dec, :spr_xu_ord_read_done]
  port :spr_xu_ord_write_done => [:dec, :spr_xu_ord_write_done]
  port :spr_dec_ex4_spr_hypv => [:dec, :spr_dec_ex4_spr_hypv]
  port :spr_dec_ex4_spr_illeg => [:dec, :spr_dec_ex4_spr_illeg]
  port :spr_dec_ex4_spr_priv => [:dec, :spr_dec_ex4_spr_priv]
  port :spr_dec_ex4_np1_flush => [:dec, :spr_dec_ex4_np1_flush]
  port :xu_slowspr_val_in => [:dec, :xu_slowspr_val_in]
  port :xu_slowspr_rw_in => [:dec, :xu_slowspr_rw_in]
  port [:dec, :dec_bcd_ex1_val] => :dec_bcd_ex1_val
  port [:dec, :dec_bcd_ex1_is_addg6s] => :dec_bcd_ex1_is_addg6s
  port [:dec, :dec_bcd_ex1_is_cdtbcd] => :dec_bcd_ex1_is_cdtbcd
  port :byp_dec_ex2_abort => [:dec, :byp_dec_ex2_abort]
  port [:dec, :dec_byp_ex0_act] => :dec_byp_ex0_act
  port [:dec, :dec_byp_ex1_imm] => :dec_byp_ex1_imm
  port [:dec, :dec_byp_ex1_instr] => :dec_byp_ex1_instr
  port [:dec, :dec_byp_ex0_rs2_sel_imm] => :dec_byp_ex0_rs2_sel_imm
  port [:dec, :dec_byp_ex0_rs1_sel_zero] => :dec_byp_ex0_rs1_sel_zero
  port [:dec, :dec_byp_ex1_is_mflr] => :dec_byp_ex1_is_mflr
  port [:dec, :dec_byp_ex1_is_mfxer] => :dec_byp_ex1_is_mfxer
  port [:dec, :dec_byp_ex1_is_mtxer] => :dec_byp_ex1_is_mtxer
  port [:dec, :dec_byp_ex1_is_mfcr_sel] => :dec_byp_ex1_is_mfcr_sel
  port [:dec, :dec_byp_ex1_is_mfcr] => :dec_byp_ex1_is_mfcr
  port [:dec, :dec_byp_ex1_is_mtcr] => :dec_byp_ex1_is_mtcr
  port [:dec, :dec_byp_ex1_is_mfctr] => :dec_byp_ex1_is_mfctr
  port [:dec, :dec_byp_ex1_cr_sel] => :dec_byp_ex1_cr_sel
  port [:dec, :dec_byp_ex1_xer_sel] => :dec_byp_ex1_xer_sel
  port [:dec, :dec_byp_ex1_rs_capt] => :dec_byp_ex1_rs_capt
  port [:dec, :dec_byp_ex1_ra_capt] => :dec_byp_ex1_ra_capt
  port [:dec, :dec_byp_ex3_mtiar] => :dec_byp_ex3_mtiar
  port [:dec, :dec_byp_ex5_ord_sel] => :dec_byp_ex5_ord_sel
  port [:dec, :dec_byp_ex4_pop_done] => :dec_byp_ex4_pop_done
  port [:dec, :dec_byp_ex3_cnt_done] => :dec_byp_ex3_cnt_done
  port [:dec, :dec_byp_ex3_prm_done] => :dec_byp_ex3_prm_done
  port [:dec, :dec_byp_ex3_dlm_done] => :dec_byp_ex3_dlm_done
  port [:dec, :dec_cnt_ex2_instr] => :dec_cnt_ex2_instr
  port [:dec, :dec_byp_ex4_hpriv] => :dec_byp_ex4_hpriv
  port [:dec, :dec_byp_ex4_instr] => :dec_byp_ex4_instr
  port [:dec, :dec_byp_ex3_is_mtspr] => :dec_byp_ex3_is_mtspr
  port [:dec, :dec_br_ex0_act] => :dec_br_ex0_act
  port :br_dec_ex3_execute_vld => [:dec, :br_dec_ex3_execute_vld]
  port [:dec, :xu0_gpr_ex6_we] => :xu0_gpr_ex6_we
  port [:dec, :xu0_gpr_ex6_wa] => :xu0_gpr_ex6_wa
  port [:dec, :xu0_xer_ex6_we] => :xu0_xer_ex6_we
  port [:dec, :xu0_xer_ex6_wa] => :xu0_xer_ex6_wa
  port [:dec, :xu0_cr_ex6_we] => :xu0_cr_ex6_we
  port [:dec, :xu0_cr_ex6_wa] => :xu0_cr_ex6_wa
  port [:dec, :xu0_ctr_ex4_we] => :xu0_ctr_ex4_we
  port [:dec, :xu0_ctr_ex4_wa] => :xu0_ctr_ex4_wa
  port [:dec, :xu0_lr_ex4_we] => :xu0_lr_ex4_we
  port [:dec, :xu0_lr_ex4_wa] => :xu0_lr_ex4_wa
  port [:dec, :xu_iu_ord_ready] => :xu_iu_ord_ready
  port [:dec, :xu_iu_act] => :xu_iu_act
  port [:dec, :xu_iu_val] => :xu_iu_val
  port [:dec, :xu_iu_is_eratre] => :xu_iu_is_eratre
  port [:dec, :xu_iu_is_eratwe] => :xu_iu_is_eratwe
  port [:dec, :xu_iu_is_eratsx] => :xu_iu_is_eratsx
  port [:dec, :xu_iu_is_eratilx] => :xu_iu_is_eratilx
  port [:dec, :xu_iu_is_erativax] => :xu_iu_is_erativax
  port [:dec, :xu_iu_ws] => :xu_iu_ws
  port [:dec, :xu_iu_t] => :xu_iu_t
  port :iu_xu_ord_read_done => [:dec, :iu_xu_ord_read_done]
  port :iu_xu_ord_write_done => [:dec, :iu_xu_ord_write_done]
  port :iu_xu_ord_n_flush_req => [:dec, :iu_xu_ord_n_flush_req]
  port :iu_xu_ord_par_err => [:dec, :iu_xu_ord_par_err]
  port [:dec, :xu_lq_ord_ready] => :xu_lq_ord_ready
  port [:dec, :xu_lq_act] => :xu_lq_act
  port [:dec, :xu_lq_val] => :xu_lq_val
  port [:dec, :xu_lq_hold_req] => :xu_lq_hold_req
  port [:dec, :xu_lq_is_eratre] => :xu_lq_is_eratre
  port [:dec, :xu_lq_is_eratwe] => :xu_lq_is_eratwe
  port [:dec, :xu_lq_is_eratsx] => :xu_lq_is_eratsx
  port [:dec, :xu_lq_is_eratilx] => :xu_lq_is_eratilx
  port [:dec, :xu_lq_ws] => :xu_lq_ws
  port [:dec, :xu_lq_t] => :xu_lq_t
  port :lq_xu_ord_read_done => [:dec, :lq_xu_ord_read_done]
  port :lq_xu_ord_write_done => [:dec, :lq_xu_ord_write_done]
  port :lq_xu_ord_n_flush_req => [:dec, :lq_xu_ord_n_flush_req]
  port :lq_xu_ord_par_err => [:dec, :lq_xu_ord_par_err]
  port [:dec, :xu_mm_ord_ready] => :xu_mm_ord_ready
  port [:dec, :xu_mm_act] => :xu_mm_act
  port [:dec, :xu_mm_val] => :xu_mm_val
  port [:dec, :xu_mm_itag] => :xu_mm_itag
  port [:dec, :xu_mm_is_tlbre] => :xu_mm_is_tlbre
  port [:dec, :xu_mm_is_tlbwe] => :xu_mm_is_tlbwe
  port [:dec, :xu_mm_is_tlbsx] => :xu_mm_is_tlbsx
  port [:dec, :xu_mm_is_tlbsxr] => :xu_mm_is_tlbsxr
  port [:dec, :xu_mm_is_tlbsrx] => :xu_mm_is_tlbsrx
  port [:dec, :xu_mm_is_tlbivax] => :xu_mm_is_tlbivax
  port [:dec, :xu_mm_is_tlbilx] => :xu_mm_is_tlbilx
  port :mm_xu_itag => [:dec, :mm_xu_itag]
  port :mm_xu_ord_n_flush_req => [:dec, :mm_xu_ord_n_flush_req]
  port :mm_xu_ord_read_done => [:dec, :mm_xu_ord_read_done]
  port :mm_xu_ord_write_done => [:dec, :mm_xu_ord_write_done]
  port :mm_xu_tlb_miss => [:dec, :mm_xu_tlb_miss]
  port :mm_xu_lrat_miss => [:dec, :mm_xu_lrat_miss]
  port :mm_xu_tlb_inelig => [:dec, :mm_xu_tlb_inelig]
  port :mm_xu_pt_fault => [:dec, :mm_xu_pt_fault]
  port :mm_xu_hv_priv => [:dec, :mm_xu_hv_priv]
  port :mm_xu_illeg_instr => [:dec, :mm_xu_illeg_instr]
  port :mm_xu_tlb_multihit => [:dec, :mm_xu_tlb_multihit]
  port :mm_xu_tlb_par_err => [:dec, :mm_xu_tlb_par_err]
  port :mm_xu_lru_par_err => [:dec, :mm_xu_lru_par_err]
  port :mm_xu_local_snoop_reject => [:dec, :mm_xu_local_snoop_reject]
  port :mm_xu_mmucr0_tlbsel_t0 => [:dec, :mm_xu_mmucr0_tlbsel_t0]
  port :mm_xu_tlbwe_binv => [:dec, :mm_xu_tlbwe_binv]
  port [:dec, :xu_spr_ord_flush] => :xu_spr_ord_flush
  port [:dec, :xu_spr_ord_ready] => :xu_spr_ord_ready
  port [:dec, :ex1_spr_msr_cm] => :ex1_spr_msr_cm
  port [:dec, :ex4_spr_msr_cm] => :ex4_spr_msr_cm
  port :spr_msr_cm => [:dec, :spr_msr_cm]
  port :spr_msr_gs => [:dec, :spr_msr_gs]
  port :spr_msr_pr => [:dec, :spr_msr_pr]
  port :spr_epcr_dgtmi => [:dec, :spr_epcr_dgtmi]
  port :spr_ccr2_notlb => [:dec, :spr_ccr2_notlb]
  port :spr_ccr2_en_attn => [:dec, :spr_ccr2_en_attn]
  port :spr_ccr4_en_dnh => [:dec, :spr_ccr4_en_dnh]
  port :spr_ccr2_en_pc => [:dec, :spr_ccr2_en_pc]
  port :spr_xesr1 => [:dec, :spr_xesr1]
  port :perf_event_en => [:dec, :perf_event_en]
  port :pc_xu_ram_active => [:dec, :pc_xu_ram_active]

  behavior do
    mul_dec_ex6_ord_done <= mul_byp_ex5_ord_done
    div_dec_ex4_done <= div_byp_ex4_done
    xu0_debug_bus_out <= xu0_debug_bus_in
    xu0_coretrace_ctrls_out <= xu0_coretrace_ctrls_in
    _siv_1 = cat(
      pop_scan_out, bcd_scan_out, div_scan_out, mult_scan_out, br_scan_out, byp_scan_out,
      dec_scan_out
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= alu_scan_out
    alu_scan_in <= pop_scan_out
    pop_scan_in <= bcd_scan_out
    pop_ex1_instr <= dec_alu_ex1_instr[9..8]
    bperm_bprm_bit_0_bperm_bit_s <= byp_alu_ex2_rs1[63..56]
    bperm_bprm_bit_1_bperm_bit_s <= byp_alu_ex2_rs1[55..48]
    bperm_bprm_bit_2_bperm_bit_s <= byp_alu_ex2_rs1[47..40]
    bperm_bprm_bit_3_bperm_bit_s <= byp_alu_ex2_rs1[39..32]
    bperm_bprm_bit_4_bperm_bit_s <= byp_alu_ex2_rs1[31..24]
    bperm_bprm_bit_5_bperm_bit_s <= byp_alu_ex2_rs1[23..16]
    bperm_bprm_bit_6_bperm_bit_s <= byp_alu_ex2_rs1[15..8]
    bperm_bprm_bit_7_bperm_bit_s <= byp_alu_ex2_rs1[7..0]
    bcd_scan_in <= div_scan_out
    div_scan_in <= mult_scan_out
    mult_scan_in <= br_scan_out
    br_pc_br_func_sl_thold_2 <= lit(0, width: 1)
    br_pc_br_sg_2 <= lit(1, width: 1)
    br_clkoff_b <= lit(1, width: 1)
    br_act_dis <= lit(0, width: 1)
    br_scan_in <= byp_scan_out
    br_rv_br_ex0_fusion <= rv_xu0_ex0_fusion[19]
    byp_scan_in <= dec_scan_out
    dec_scan_in <= scan_in
    sov <= cat(
      alu_scan_out, pop_scan_out, bcd_scan_out, div_scan_out, mult_scan_out, br_scan_out,
      byp_scan_out, dec_scan_out
    )
    prm_byp_ex2_rt <= cat(
      bperm_bprm_bit_0_bperm_bit_y, bperm_bprm_bit_1_bperm_bit_y, bperm_bprm_bit_2_bperm_bit_y,
      bperm_bprm_bit_3_bperm_bit_y, bperm_bprm_bit_4_bperm_bit_y, bperm_bprm_bit_5_bperm_bit_y,
      bperm_bprm_bit_6_bperm_bit_y, bperm_bprm_bit_7_bperm_bit_y
    )
  end
end
