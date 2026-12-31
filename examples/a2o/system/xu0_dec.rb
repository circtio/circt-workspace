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
# //  Description:  FXU Decode
# //
# //*****************************************************************************

# dev/verilog/work/xu0_dec.v:37 (fixed configuration)
class Xu0Dec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu0_dec"
  end

  DX = 0
  DEX1 = 0
  XER_LEFT = 2
  CR_LEFT = 1
  DEX2 = 0
  DEX3 = 0
  DEX4 = 0
  DEX0 = 0
  DEX5 = 0
  DEX6 = 0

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
  input :cp_flush
  input :cp_next_itag_t0, width: 7
  output :dec_ex0_flush
  output :dec_ex1_flush
  output :dec_ex2_flush
  output :dec_ex3_flush
  output :dec_cp_flush
  input :rv_xu0_vld
  input :rv_xu0_ex0_ord
  input :rv_xu0_ex0_fusion, width: 20
  input :rv_xu0_ex0_instr, width: 32
  input :rv_xu0_ex0_itag, width: 7
  input :rv_xu0_ex0_ucode, width: 3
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
  output :xu0_rv_ord_complete
  output :xu0_rv_ord_itag, width: 7
  output :xu0_rv_hold_all
  output :xu0_iu_execute_vld
  output :xu0_iu_itag, width: 7
  output :xu0_iu_mtiar
  output :xu0_iu_exception_val
  output :xu0_iu_exception, width: 5
  output :xu0_iu_n_flush
  output :xu0_iu_np1_flush
  output :xu0_iu_flush2ucode
  output :xu0_iu_perf_events, width: 4
  output :xu_iu_np1_async_flush
  input :iu_xu_async_complete
  input :iu_xu_credits_returned
  output :xu0_pc_ram_done
  output :xu_iu_pri_val
  output :xu_iu_pri, width: 3
  output :dec_pop_ex1_act
  output :dec_alu_ex1_act
  output :dec_alu_ex1_instr, width: 32
  output :dec_alu_ex1_sel_isel
  output :dec_alu_ex1_add_rs1_inv, width: 8
  output :dec_alu_ex2_add_ci_sel, width: 2
  output :dec_alu_ex1_sel_trap
  output :dec_alu_ex1_sel_cmpl
  output :dec_alu_ex1_sel_cmp
  output :dec_alu_ex1_msb_64b_sel
  output :dec_alu_ex1_xer_ov_en
  output :dec_alu_ex1_xer_ca_en
  input :alu_dec_ex3_trap_val
  output :xu0_xu1_ex3_act
  output :dec_mul_ex1_mul_recform
  output :dec_mul_ex1_mul_val
  output :dec_mul_ex1_mul_ord
  output :dec_mul_ex1_mul_ret
  output :dec_mul_ex1_mul_sign
  output :dec_mul_ex1_mul_size
  output :dec_mul_ex1_mul_imm
  output :dec_mul_ex1_xer_ov_update
  input :mul_dec_ex6_ord_done
  output :dec_ord_flush
  output :dec_div_ex1_div_ctr, width: 8
  output :dec_div_ex1_div_act
  output :dec_div_ex1_div_val
  output :dec_div_ex1_div_sign
  output :dec_div_ex1_div_size
  output :dec_div_ex1_div_extd
  output :dec_div_ex1_div_recform
  output :dec_div_ex1_xer_ov_update
  input :div_dec_ex4_done
  input :spr_xu_ord_read_done
  input :spr_xu_ord_write_done
  input :spr_dec_ex4_spr_hypv
  input :spr_dec_ex4_spr_illeg
  input :spr_dec_ex4_spr_priv
  input :spr_dec_ex4_np1_flush
  input :xu_slowspr_val_in
  input :xu_slowspr_rw_in
  output :dec_bcd_ex1_val
  output :dec_bcd_ex1_is_addg6s
  output :dec_bcd_ex1_is_cdtbcd
  input :byp_dec_ex2_abort
  output :dec_byp_ex0_act
  output :dec_byp_ex1_imm, width: 64
  output :dec_byp_ex1_instr, width: 2
  output :dec_byp_ex0_rs2_sel_imm
  output :dec_byp_ex0_rs1_sel_zero
  output :dec_byp_ex1_is_mflr
  output :dec_byp_ex1_is_mfxer
  output :dec_byp_ex1_is_mtxer
  output :dec_byp_ex1_is_mfcr_sel
  output :dec_byp_ex1_is_mfcr, width: 8
  output :dec_byp_ex1_is_mtcr, width: 8
  output :dec_byp_ex1_is_mfctr
  output :dec_byp_ex1_cr_sel, width: 2
  output :dec_byp_ex1_xer_sel, width: 2
  output :dec_byp_ex1_rs_capt
  output :dec_byp_ex1_ra_capt
  output :dec_byp_ex3_mtiar
  output :dec_byp_ex5_ord_sel
  output :dec_byp_ex4_pop_done
  output :dec_byp_ex3_cnt_done
  output :dec_byp_ex3_prm_done
  output :dec_byp_ex3_dlm_done
  output :dec_cnt_ex2_instr
  output :dec_byp_ex4_hpriv
  output :dec_byp_ex4_instr, width: 32
  output :dec_byp_ex3_is_mtspr
  output :dec_br_ex0_act
  input :br_dec_ex3_execute_vld
  output :xu0_gpr_ex6_we
  output :xu0_gpr_ex6_wa, width: 6
  output :xu0_xer_ex6_we
  output :xu0_xer_ex6_wa, width: 4
  output :xu0_cr_ex6_we
  output :xu0_cr_ex6_wa, width: 5
  output :xu0_ctr_ex4_we
  output :xu0_ctr_ex4_wa, width: 3
  output :xu0_lr_ex4_we
  output :xu0_lr_ex4_wa, width: 3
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
  output :xu_spr_ord_flush
  output :xu_spr_ord_ready
  output :ex1_spr_msr_cm
  output :ex4_spr_msr_cm
  input :spr_msr_cm
  input :spr_msr_gs
  input :spr_msr_pr
  input :spr_epcr_dgtmi
  input :spr_ccr2_notlb
  input :spr_ccr2_en_attn
  input :spr_ccr4_en_dnh
  input :spr_ccr2_en_pc
  input :spr_xesr1, width: 32
  input :perf_event_en
  input :pc_xu_ram_active

  wire :exx_act_q, width: 5
  wire :exx_act_d, width: 5
  wire :ex1_s2_v_q
  wire :ex1_s2_t_q, width: 3
  wire :ex1_s3_v_q
  wire :ex1_s3_t_q, width: 3
  wire :ex1_t1_t_q, width: 3
  wire :ex1_t2_t_q, width: 3
  wire :ex1_t3_t_q, width: 3
  wire :ex1_t1_v_q
  wire :ex1_t2_v_q
  wire :ex1_t3_v_q
  wire :ex1_t1_p_q, width: 6
  wire :ex1_t2_p_q, width: 4
  wire :ex1_t3_p_q, width: 5
  wire :ex1_instr_q, width: 32
  wire :ex0_instr, width: 32
  wire :ex1_ucode_q, width: 3
  wire :ex1_itag_q, width: 7
  wire :ex2_add_ci_sel_q, width: 2
  wire :ex1_add_ci_sel, width: 2
  wire :ex2_itag_q, width: 7
  wire :ex2_t1_p_q, width: 6
  wire :ex2_t2_p_q, width: 4
  wire :ex2_t3_p_q, width: 5
  wire :ex3_t1_p_q, width: 6
  wire :ex3_t2_p_q, width: 4
  wire :ex3_t3_p_q, width: 5
  wire :ex3_itag_q, width: 7
  wire :ex4_itag_q, width: 7
  wire :ex3_itag, width: 7
  wire :cp_flush_q
  wire :ex0_val_q
  wire :rv2_val
  wire :ex1_val_q
  wire :ex0_val
  wire :ex2_val_q
  wire :ex1_val
  wire :ex3_val_q
  wire :ex2_val
  wire :ex4_val_q
  wire :ex3_val
  wire :ex5_val_q
  wire :ex4_val
  wire :ex6_val_q
  wire :ex5_val
  wire :ex1_ord_val_q
  wire :ex0_ord_val
  wire :ex2_ord_val_q
  wire :ex1_ord_val
  wire :ex3_ord_val_q
  wire :ex2_ord_val
  wire :ex4_ord_val_q
  wire :ex3_ord_val
  wire :spr_msr_cm_q
  wire :spr_msr_gs_q
  wire :spr_msr_pr_q
  wire :spr_epcr_dgtmi_q
  wire :spr_ccr2_notlb_q
  wire :ex4_br_val_q
  wire :ex1_ord_q
  wire :ex0_ord
  wire :ex2_ord_q
  wire :ex3_ord_q
  wire :ex2_t1_v_q
  wire :ex2_t2_v_q
  wire :ex2_t3_v_q
  wire :ex2_t1_t_q, width: 3
  wire :ex2_t2_t_q, width: 3
  wire :ex2_t3_t_q, width: 3
  wire :ex3_t1_v_q
  wire :ex3_t2_v_q
  wire :ex3_t3_v_q
  wire :ex3_t1_t_q, width: 3
  wire :ex3_t2_t_q, width: 3
  wire :ex3_t3_t_q, width: 3
  wire :ex4_t1_v_q
  wire :ex4_t2_v_q
  wire :ex4_t3_v_q
  wire :ex4_t1_t_q, width: 3
  wire :ex4_t2_t_q, width: 3
  wire :ex4_t3_t_q, width: 3
  wire :ex4_t1_p_q, width: 6
  wire :ex4_t2_p_q, width: 4
  wire :ex4_t3_p_q, width: 5
  wire :ex5_t1_v_q
  wire :ex5_t2_v_q
  wire :ex5_t3_v_q
  wire :ex5_t1_t_q, width: 3
  wire :ex5_t2_t_q, width: 3
  wire :ex5_t3_t_q, width: 3
  wire :ex5_t1_p_q, width: 6
  wire :ex5_t2_p_q, width: 4
  wire :ex5_t3_p_q, width: 5
  wire :ex5_ord_t1_v_q
  wire :ex5_ord_t2_v_q
  wire :ex5_ord_t3_v_q
  wire :ex5_ord_t1_t_q, width: 3
  wire :ex5_ord_t2_t_q, width: 3
  wire :ex5_ord_t3_t_q, width: 3
  wire :ex5_ord_t1_p_q, width: 6
  wire :ex5_ord_t2_p_q, width: 4
  wire :ex5_ord_t3_p_q, width: 5
  wire :ex6_gpr_we_q
  wire :ex5_gpr_we
  wire :ex6_xer_we_q
  wire :ex5_xer_we
  wire :ex6_cr_we_q
  wire :ex5_cr_we
  wire :ex6_cr_wa_q, width: 5
  wire :ex5_cr_wa, width: 5
  wire :ex4_ctr_we_q
  wire :ex3_ctr_we
  wire :ex4_lr_we_q
  wire :ex3_lr_we
  wire :ex6_t1_p_q, width: 6
  wire :ex5_t1_p, width: 6
  wire :ex6_t2_p_q, width: 4
  wire :ex5_t2_p, width: 4
  wire :spr_ccr2_en_attn_q
  wire :spr_ccr4_en_dnh_q
  wire :spr_ccr2_en_pc_q
  wire :ex2_ord_tid_q
  wire :ex2_ord_itag_q, width: 7
  wire :ex2_ord_is_eratre_q
  wire :ex2_ord_is_eratwe_q
  wire :ex2_ord_is_eratsx_q
  wire :ex2_ord_is_eratilx_q
  wire :ex2_ord_is_erativax_q
  wire :ex2_ord_is_tlbre_q
  wire :ex2_ord_is_tlbwe_q
  wire :ex2_ord_is_tlbsx_q
  wire :ex2_ord_is_tlbsxr_q
  wire :ex2_ord_is_tlbsrx_q
  wire :ex2_ord_is_tlbivax_q
  wire :ex2_ord_is_tlbilx_q
  wire :ex2_ord_tlb_ws_q, width: 2
  wire :ex2_ord_tlb_t_q, width: 3
  wire :ex2_priv_excep_q
  wire :ex1_priv_excep
  wire :ex2_hyp_priv_excep_q
  wire :ex1_hyp_priv_excep
  wire :ex2_illegal_op_q
  wire :ex1_illegal_op
  wire :ex2_flush2ucode_q
  wire :ex1_flush2ucode
  wire :ex2_tlb_illeg_q
  wire :ex1_tlb_illeg
  wire :ex3_priv_excep_q
  wire :ex3_hyp_priv_excep_q
  wire :ex3_illegal_op_q
  wire :ex3_flush2ucode_q
  wire :ex2_flush2ucode
  wire :ex4_flush2ucode_q
  wire :ex3_flush2ucode
  wire :ex1_ord_complete_q
  wire :ex0_ord_complete
  wire :ex2_ord_complete_q
  wire :ex1_ord_complete
  wire :ex3_ord_complete_q
  wire :ex2_ord_complete
  wire :ex4_ord_complete_q
  wire :ex3_ord_complete
  wire :ex5_ord_complete_q
  wire :ex4_ord_complete
  wire :ex6_ord_complete_q
  wire :ex5_ord_complete
  wire :xu_iu_pri_q, width: 3
  wire :xu_iu_pri_d, width: 3
  wire :xu_iu_pri_val_q
  wire :xu_iu_pri_val_d
  wire :xu_iu_hold_val_q
  wire :xu_iu_hold_val_d
  wire :xu_lq_hold_val_q
  wire :xu_lq_hold_val_d
  wire :xu_mm_hold_val_q
  wire :xu_mm_hold_val_d
  wire :xu_iu_val_q
  wire :xu_iu_val_d
  wire :xu_lq_val_q
  wire :xu_lq_val_d
  wire :xu_mm_val_q
  wire :xu_mm_val_d
  wire :xu_iu_val_2_q
  wire :xu_iu_val_2_d
  wire :xu_lq_val_2_q
  wire :xu_lq_val_2_d
  wire :xu_mm_val_2_q
  wire :xu_mm_val_2_d
  wire :ord_tlb_miss_q
  wire :ord_tlb_miss_d
  wire :ord_lrat_miss_q
  wire :ord_lrat_miss_d
  wire :ord_tlb_inelig_q
  wire :ord_tlb_inelig_d
  wire :ord_pt_fault_q
  wire :ord_pt_fault_d
  wire :ord_hv_priv_q
  wire :ord_hv_priv_d
  wire :ord_illeg_mmu_q
  wire :ord_illeg_mmu_d
  wire :ord_lq_flush_q
  wire :ord_lq_flush_d
  wire :ord_spr_priv_q
  wire :ord_spr_priv_d
  wire :ord_spr_illegal_spr_q
  wire :ord_spr_illegal_spr_d
  wire :ord_hyp_priv_spr_q
  wire :ord_hyp_priv_spr_d
  wire :ord_ex3_np1_flush_q
  wire :ord_ex3_np1_flush_d
  wire :ord_ill_tlb_q
  wire :ord_ill_tlb_d
  wire :ord_priv_q
  wire :ord_priv_d
  wire :ord_hyp_priv_q
  wire :ord_hyp_priv_d
  wire :ord_hold_lq_q
  wire :ord_hold_lq_d
  wire :ord_outstanding_q
  wire :ord_outstanding_d
  wire :ord_flushed_q
  wire :ord_flushed_d
  wire :ord_done_q
  wire :ord_done_d
  wire :ord_mmu_req_sent_q
  wire :ord_mmu_req_sent_d
  wire :ord_core_block_q
  wire :ord_core_block_d
  wire :ord_ierat_par_err_q
  wire :ord_ierat_par_err_d
  wire :ord_derat_par_err_q
  wire :ord_derat_par_err_d
  wire :ord_tlb_multihit_q
  wire :ord_tlb_multihit_d
  wire :ord_tlb_par_err_q
  wire :ord_tlb_par_err_d
  wire :ord_tlb_lru_par_err_q
  wire :ord_tlb_lru_par_err_d
  wire :ord_local_snoop_reject_q
  wire :ord_local_snoop_reject_d
  wire :mmu_ord_n_flush_req_q, width: 2
  wire :mmu_ord_n_flush_req_d, width: 2
  wire :iu_ord_n_flush_req_q, width: 2
  wire :iu_ord_n_flush_req_d, width: 2
  wire :lq_ord_n_flush_req_q, width: 2
  wire :lq_ord_n_flush_req_d, width: 2
  wire :ex4_np1_flush_q
  wire :ex3_np1_flush
  wire :ex4_n_flush_q
  wire :ex3_n_flush
  wire :ex4_excep_val_q
  wire :ex3_excep_val
  wire :ex4_excep_vector_q, width: 5
  wire :ex3_excep_vector, width: 5
  wire :ex2_ucode_q, width: 3
  wire :ex2_is_ehpriv_q
  wire :ex1_is_ehpriv
  wire :ex3_is_ehpriv_q
  wire :ex2_is_mtiar_q
  wire :ex3_mtiar_sel_q
  wire :ex2_mtiar_sel
  wire :ord_mtiar_q
  wire :ord_mtiar_d
  wire :ord_instr_q, width: 32
  wire :ord_instr_d, width: 32
  wire :ex2_is_erativax_q
  wire :xu0_iu_mtiar_q
  wire :xu0_iu_mtiar_d
  wire :ord_is_cp_next_q
  wire :ord_is_cp_next
  wire :ord_flush_1_q
  wire :ord_flush_2_q
  wire :spr_mmucr0_tlbsel_q_0, width: 2
  wire :spr_mmucr0_tlbsel_d_0, width: 2
  wire :mm_xu_tlbwe_binv_q
  wire :ex2_instr_q, width: 32
  wire :ex3_instr_q, width: 32
  wire :ex4_instr_q, width: 32
  wire :ex4_hpriv_q
  wire :ex3_hpriv
  wire :ex2_any_popcnt_q
  wire :ex1_any_popcnt
  wire :ex3_any_popcnt_q
  wire :ex4_any_popcnt_q
  wire :ex2_any_cntlz_q
  wire :ex1_any_cntlz
  wire :ex3_any_cntlz_q
  wire :ex2_is_bpermd_q
  wire :ex3_is_bpermd_q
  wire :ex2_is_dlmzb_q
  wire :ex3_is_dlmzb_q
  wire :ex2_mul_multicyc_q
  wire :ex1_mul_multicyc
  wire :ex3_mul_multicyc_q
  wire :ex2_mul_2c_q
  wire :ex1_mul_2c
  wire :ex2_mul_3c_q
  wire :ex1_mul_3c
  wire :ex2_mul_4c_q
  wire :ex1_mul_4c
  wire :ex3_mul_2c_q
  wire :ex3_mul_3c_q
  wire :ex3_mul_4c_q
  wire :ex4_mul_2c_q
  wire :ex4_mul_2c_d
  wire :ex4_mul_3c_q
  wire :ex4_mul_3c_d
  wire :ex4_mul_4c_q
  wire :ex4_mul_4c_d
  wire :ex5_mul_3c_q
  wire :ex5_mul_3c_d
  wire :ex5_mul_4c_q
  wire :ex5_mul_4c_d
  wire :ex6_mul_4c_q
  wire :ex6_mul_4c_d
  wire :exx_mul_tid_q
  wire :exx_mul_tid_d
  wire :ex2_is_mtspr_q
  wire :ex3_is_mtspr_q
  wire :ex6_ram_active_q
  wire :ex6_ram_active_d
  wire :ex6_tid_q
  wire :ex6_tid_d
  wire :ex1_spec_flush_q
  wire :ex2_spec_flush_q
  wire :ex3_spec_flush_q
  wire :ord_async_flush_before_q
  wire :ord_async_flush_before_d
  wire :ord_async_flush_after_q
  wire :ord_async_flush_after_d
  wire :ord_async_credit_wait_q
  wire :ord_async_credit_wait_d
  wire :async_flush_req_q
  wire :async_flush_req_d
  wire :async_flush_req_2_q
  wire :iu_async_complete_q
  wire :iu_xu_credits_returned_q
  wire :ex2_any_mfspr_q
  wire :ex1_any_mfspr
  wire :ex3_any_mfspr_q
  wire :ex2_any_mfspr
  wire :ex2_any_mtspr_q
  wire :ex1_any_mtspr
  wire :ex3_any_mtspr_q
  wire :ex2_any_mtspr
  wire :ex4_perf_event_q, width: 4
  wire :ord_any_mfspr_q
  wire :ord_any_mtspr_q
  wire :ord_timer_q, width: 6
  wire :ord_timer_d, width: 6
  wire :ord_timeout_q, width: 2
  wire :ord_timeout_d, width: 2
  wire :siv, width: 579
  wire :sov, width: 579
  wire :exx_act, width: 6
  wire :ex0_is_b
  wire :ex0_is_bc
  wire :ex0_is_addi
  wire :ex0_is_addic
  wire :ex0_is_addicr
  wire :ex0_is_addme
  wire :ex0_is_addis
  wire :ex0_is_addze
  wire :ex0_is_andir
  wire :ex0_is_andisr
  wire :ex0_is_cmpi
  wire :ex0_is_cmpli
  wire :ex0_is_mulli
  wire :ex0_is_neg
  wire :ex0_is_ori
  wire :ex0_is_oris
  wire :ex0_is_subfic
  wire :ex0_is_subfze
  wire :ex0_is_twi
  wire :ex0_is_tdi
  wire :ex0_is_xori
  wire :ex0_is_xoris
  wire :ex0_is_subfme
  wire :ex0_is_mtcrf
  wire :ex0_is_mtmsr
  wire :ex0_is_mtspr
  wire :ex0_is_wrtee
  wire :ex0_is_wrteei
  wire :ex0_is_eratwe
  wire :ex0_is_erativax
  wire :ex0_is_eratsx
  wire :ex1_opcode_is_31
  wire :ex1_opcode_is_19
  wire :ex1_opcode_is_0
  wire :ex1_is_adde
  wire :ex1_is_addi
  wire :ex1_is_addic
  wire :ex1_is_addicr
  wire :ex1_is_addis
  wire :ex1_is_addme
  wire :ex1_is_addze
  wire :ex1_is_andir
  wire :ex1_is_andisr
  wire :ex1_is_cmp
  wire :ex1_is_cmpi
  wire :ex1_is_cmpl
  wire :ex1_is_cmpli
  wire :ex1_is_neg
  wire :ex1_is_ori
  wire :ex1_is_mulldo
  wire :ex1_is_dnh
  wire :ex1_is_mulhd
  wire :ex1_is_mulhdu
  wire :ex1_is_mulhw
  wire :ex1_is_mulhwu
  wire :ex1_is_mulld
  wire :ex1_is_attn
  wire :ex1_is_mulli
  wire :ex1_is_mullw
  wire :ex1_is_divd
  wire :ex1_is_divdu
  wire :ex1_is_divw
  wire :ex1_is_divwu
  wire :ex1_is_divwe
  wire :ex1_is_divweu
  wire :ex1_is_divde
  wire :ex1_is_divdeu
  wire :ex1_is_mflr
  wire :ex1_is_mfxer
  wire :ex1_is_mfctr
  wire :ex1_is_mfcr
  wire :ex1_is_mtcrf
  wire :ex1_is_mtiar
  wire :ex1_is_eratilx
  wire :ex1_is_erativax
  wire :ex1_is_eratre
  wire :ex1_is_eratsx
  wire :ex1_is_eratwe
  wire :ex1_is_tlbilx
  wire :ex1_is_tlbivax
  wire :ex1_is_tlbre
  wire :ex1_is_tlbsx
  wire :ex1_is_tlbsxr
  wire :ex1_is_tlbsrx
  wire :ex1_is_mtxer
  wire :ex1_is_tlbwe
  wire :ex1_is_mftar
  wire :ex1_is_bc
  wire :ex1_is_wrtee
  wire :ex1_is_wrteei
  wire :ex1_is_mtmsr
  wire :ex1_is_mtspr
  wire :ex1_is_msgclr
  wire :ex1_is_oris
  wire :ex1_is_subf
  wire :ex1_is_subfc
  wire :ex1_is_subfe
  wire :ex1_is_subfic
  wire :ex1_is_subfme
  wire :ex1_is_subfze
  wire :ex1_is_td
  wire :ex1_is_tdi
  wire :ex1_is_tw
  wire :ex1_is_twi
  wire :ex1_is_xori
  wire :ex1_is_xoris
  wire :ex1_is_isel
  wire :ex1_is_pri1
  wire :ex1_is_pri2
  wire :ex1_is_pri3
  wire :ex1_is_pri4
  wire :ex1_is_pri5
  wire :ex1_is_pri6
  wire :ex1_is_pri7
  wire :ex1_is_add
  wire :ex1_is_addc
  wire :ex1_is_srad
  wire :ex1_is_sradi
  wire :ex1_is_sraw
  wire :ex1_is_srawi
  wire :ex1_is_popcntb
  wire :ex1_is_popcntw
  wire :ex1_is_popcntd
  wire :ex1_is_cntlzw
  wire :ex1_is_cntlzd
  wire :ex1_is_bpermd
  wire :ex1_is_dlmzb
  wire :ex1_is_addg6s
  wire :ex1_is_cdtbcd
  wire :ex1_is_cbcdtd
  wire :ex1_is_mfspr
  wire :ex1_is_mfmsr
  wire :ex1_is_mftb
  wire :ex0_flush
  wire :ex1_flush
  wire :ex2_flush
  wire :ex3_flush
  wire :ord_flush
  wire :ex1_ord_valid
  wire :ex2_ord_valid
  wire :ex1_valid
  wire :ex3_valid
  wire :ex5_valid
  wire :ex6_valid
  wire :ex1_add_rs1_inv
  wire :ex1_any_trap
  wire :ex1_any_cmpl
  wire :ex1_any_cmp
  wire :ex1_alu_cmp
  wire :ex1_any_tw
  wire :ex1_any_td
  wire :ex1_force_64b_cmp
  wire :ex1_force_32b_cmp
  wire :ex0_use_imm
  wire :ex1_imm_size
  wire :ex1_imm_signext
  wire :ex1_shift_imm
  wire :ex1_zero_imm
  wire :ex1_ones_imm
  wire :ex1_extd_imm, width: 26
  wire :ex1_shifted_imm, width: 64
  wire :ex1_tlb_illeg_ws
  wire :ex1_tlb_illeg_ws2
  wire :ex1_tlb_illeg_ws3
  wire :ex1_tlb_illeg_t
  wire :ex1_tlb_illeg_sel
  wire :ex6_val
  wire :ex1_mul_val
  wire :ex1_div_val
  wire :ex1_div_ctr_sel, width: 3
  wire :ex5_t1_v
  wire :ex5_t2_v
  wire :ex5_t3_v
  wire :ex5_t1_t, width: 3
  wire :ex5_t2_t, width: 3
  wire :ex5_t3_t, width: 3
  wire :ex4_ord_act
  wire :ex1_ord_act
  wire :ex5_cr1_we
  wire :ex5_cr3_we
  wire :ex5_t3_p, width: 5
  wire :ex1_spr_msr_cm_int
  wire :ord_write_gpr
  wire :ord_read_gpr
  wire :mmu_ord_itag_match
  wire :ord_other
  wire :spr_ord_done
  wire :ex1_any_pri
  wire :xu_iu_pri_val_int
  wire :ex2_ord_erat_val
  wire :ex2_ord_mmu_val
  wire :ex3_excep_cond, width: 17
  wire :ex3_excep_pri, width: 17
  wire :mmu_error
  wire :ex3_ord_np1_flush
  wire :cp_flush_ord
  wire :cp_flush_ord_tid
  wire :ex6_ord_complete
  wire :ex1_tid
  wire :ord_spec_flush
  wire :ex1_ord_capt
  wire :ex0_mul_insert
  wire :ex3_mul_insert
  wire :ex2_ord_cp_next_cmp
  wire :ex0_tlbsel, width: 2
  wire :ex1_tlbsel, width: 2
  wire :ex2_tlbsel, width: 2
  wire :ex0_rs1_sel_zero_trm1
  wire :ex1_is_credit_wait
  wire :ex1_async_flush_before
  wire :ex1_async_flush_after
  wire :ord_async_flush_before_set
  wire :ord_async_flush_after_set
  wire :ord_async_credit_wait_set
  wire :ord_async_done
  wire :ex0_opcode_is_19
  wire :ex0_opcode_is_31
  wire :ex3_tid
  wire :ex3_perf_event, width: 4
  wire :ord_outstanding_act
  wire :ord_waiting
  wire :unused
  wire :exx_act_latch_act
  wire :exx_act_latch_scin, width: 5
  wire :exx_act_latch_scout, width: 5
  wire :ex1_s2_v_latch_act
  wire :ex1_s2_v_latch_scin
  wire :ex1_s2_v_latch_scout
  wire :ex1_s2_t_latch_act
  wire :ex1_s2_t_latch_scin, width: 3
  wire :ex1_s2_t_latch_scout, width: 3
  wire :ex1_s3_v_latch_act
  wire :ex1_s3_v_latch_scin
  wire :ex1_s3_v_latch_scout
  wire :ex1_s3_t_latch_act
  wire :ex1_s3_t_latch_scin, width: 3
  wire :ex1_s3_t_latch_scout, width: 3
  wire :ex1_t1_t_latch_act
  wire :ex1_t1_t_latch_scin, width: 3
  wire :ex1_t1_t_latch_scout, width: 3
  wire :ex1_t2_t_latch_act
  wire :ex1_t2_t_latch_scin, width: 3
  wire :ex1_t2_t_latch_scout, width: 3
  wire :ex1_t3_t_latch_act
  wire :ex1_t3_t_latch_scin, width: 3
  wire :ex1_t3_t_latch_scout, width: 3
  wire :ex1_t1_v_latch_act
  wire :ex1_t1_v_latch_scin
  wire :ex1_t1_v_latch_scout
  wire :ex1_t2_v_latch_act
  wire :ex1_t2_v_latch_scin
  wire :ex1_t2_v_latch_scout
  wire :ex1_t3_v_latch_act
  wire :ex1_t3_v_latch_scin
  wire :ex1_t3_v_latch_scout
  wire :ex1_t1_p_latch_act
  wire :ex1_t1_p_latch_scin, width: 6
  wire :ex1_t1_p_latch_scout, width: 6
  wire :ex1_t2_p_latch_act
  wire :ex1_t2_p_latch_scin, width: 4
  wire :ex1_t2_p_latch_din, width: 4
  wire :ex1_t2_p_latch_scout, width: 4
  wire :ex1_t3_p_latch_act
  wire :ex1_t3_p_latch_scin, width: 5
  wire :ex1_t3_p_latch_din, width: 5
  wire :ex1_t3_p_latch_scout, width: 5
  wire :ex1_instr_latch_act
  wire :ex1_instr_latch_scin, width: 32
  wire :ex1_instr_latch_scout, width: 32
  wire :ex1_ucode_latch_act
  wire :ex1_ucode_latch_scin, width: 3
  wire :ex1_ucode_latch_scout, width: 3
  wire :ex1_itag_latch_act
  wire :ex1_itag_latch_scin, width: 7
  wire :ex1_itag_latch_scout, width: 7
  wire :ex2_add_ci_sel_latch_act
  wire :ex2_add_ci_sel_latch_scin, width: 2
  wire :ex2_add_ci_sel_latch_scout, width: 2
  wire :ex2_itag_latch_act
  wire :ex2_itag_latch_scin, width: 7
  wire :ex2_itag_latch_scout, width: 7
  wire :ex2_t1_p_latch_act
  wire :ex2_t1_p_latch_scin, width: 6
  wire :ex2_t1_p_latch_scout, width: 6
  wire :ex2_t2_p_latch_act
  wire :ex2_t2_p_latch_scin, width: 4
  wire :ex2_t2_p_latch_scout, width: 4
  wire :ex2_t3_p_latch_act
  wire :ex2_t3_p_latch_scin, width: 5
  wire :ex2_t3_p_latch_scout, width: 5
  wire :ex3_t1_p_latch_act
  wire :ex3_t1_p_latch_scin, width: 6
  wire :ex3_t1_p_latch_scout, width: 6
  wire :ex3_t2_p_latch_act
  wire :ex3_t2_p_latch_scin, width: 4
  wire :ex3_t2_p_latch_scout, width: 4
  wire :ex3_t3_p_latch_act
  wire :ex3_t3_p_latch_scin, width: 5
  wire :ex3_t3_p_latch_scout, width: 5
  wire :ex3_itag_latch_act
  wire :ex3_itag_latch_scin, width: 7
  wire :ex3_itag_latch_scout, width: 7
  wire :ex4_itag_latch_act
  wire :ex4_itag_latch_scin, width: 7
  wire :ex4_itag_latch_scout, width: 7
  wire :cp_flush_latch_act
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :ex0_val_latch_act
  wire :ex0_val_latch_scin
  wire :ex0_val_latch_scout
  wire :ex1_val_latch_act
  wire :ex1_val_latch_scin
  wire :ex1_val_latch_scout
  wire :ex2_val_latch_act
  wire :ex2_val_latch_scin
  wire :ex2_val_latch_scout
  wire :ex3_val_latch_act
  wire :ex3_val_latch_scin
  wire :ex3_val_latch_scout
  wire :ex4_val_latch_act
  wire :ex4_val_latch_scin
  wire :ex4_val_latch_scout
  wire :ex5_val_latch_act
  wire :ex5_val_latch_scin
  wire :ex5_val_latch_scout
  wire :ex6_val_latch_act
  wire :ex6_val_latch_scin
  wire :ex6_val_latch_scout
  wire :ex1_ord_val_latch_act
  wire :ex1_ord_val_latch_scin
  wire :ex1_ord_val_latch_scout
  wire :ex2_ord_val_latch_act
  wire :ex2_ord_val_latch_scin
  wire :ex2_ord_val_latch_scout
  wire :ex3_ord_val_latch_act
  wire :ex3_ord_val_latch_scin
  wire :ex3_ord_val_latch_scout
  wire :ex4_ord_val_latch_act
  wire :ex4_ord_val_latch_scin
  wire :ex4_ord_val_latch_scout
  wire :spr_msr_cm_latch_act
  wire :spr_msr_cm_latch_scin
  wire :spr_msr_cm_latch_scout
  wire :spr_msr_gs_latch_act
  wire :spr_msr_gs_latch_scin
  wire :spr_msr_gs_latch_scout
  wire :spr_msr_pr_latch_act
  wire :spr_msr_pr_latch_scin
  wire :spr_msr_pr_latch_scout
  wire :spr_epcr_dgtmi_latch_act
  wire :spr_epcr_dgtmi_latch_scin
  wire :spr_epcr_dgtmi_latch_scout
  wire :spr_ccr2_notlb_latch_act
  wire :spr_ccr2_notlb_latch_scin
  wire :spr_ccr2_notlb_latch_scout
  wire :ex4_br_val_latch_act
  wire :ex4_br_val_latch_scin
  wire :ex4_br_val_latch_scout
  wire :ex1_ord_latch_act
  wire :ex1_ord_latch_scin
  wire :ex1_ord_latch_scout
  wire :ex2_ord_latch_act
  wire :ex2_ord_latch_scin
  wire :ex2_ord_latch_scout
  wire :ex3_ord_latch_act
  wire :ex3_ord_latch_scin
  wire :ex3_ord_latch_scout
  wire :ex2_t1_v_latch_act
  wire :ex2_t1_v_latch_scin
  wire :ex2_t1_v_latch_scout
  wire :ex2_t2_v_latch_act
  wire :ex2_t2_v_latch_scin
  wire :ex2_t2_v_latch_scout
  wire :ex2_t3_v_latch_act
  wire :ex2_t3_v_latch_scin
  wire :ex2_t3_v_latch_scout
  wire :ex2_t1_t_latch_act
  wire :ex2_t1_t_latch_scin, width: 3
  wire :ex2_t1_t_latch_scout, width: 3
  wire :ex2_t2_t_latch_act
  wire :ex2_t2_t_latch_scin, width: 3
  wire :ex2_t2_t_latch_scout, width: 3
  wire :ex2_t3_t_latch_act
  wire :ex2_t3_t_latch_scin, width: 3
  wire :ex2_t3_t_latch_scout, width: 3
  wire :ex3_t1_v_latch_act
  wire :ex3_t1_v_latch_scin
  wire :ex3_t1_v_latch_scout
  wire :ex3_t2_v_latch_act
  wire :ex3_t2_v_latch_scin
  wire :ex3_t2_v_latch_scout
  wire :ex3_t3_v_latch_act
  wire :ex3_t3_v_latch_scin
  wire :ex3_t3_v_latch_scout
  wire :ex3_t1_t_latch_act
  wire :ex3_t1_t_latch_scin, width: 3
  wire :ex3_t1_t_latch_scout, width: 3
  wire :ex3_t2_t_latch_act
  wire :ex3_t2_t_latch_scin, width: 3
  wire :ex3_t2_t_latch_scout, width: 3
  wire :ex3_t3_t_latch_act
  wire :ex3_t3_t_latch_scin, width: 3
  wire :ex3_t3_t_latch_scout, width: 3
  wire :ex4_t1_v_latch_act
  wire :ex4_t1_v_latch_scin
  wire :ex4_t1_v_latch_scout
  wire :ex4_t2_v_latch_act
  wire :ex4_t2_v_latch_scin
  wire :ex4_t2_v_latch_scout
  wire :ex4_t3_v_latch_act
  wire :ex4_t3_v_latch_scin
  wire :ex4_t3_v_latch_scout
  wire :ex4_t1_t_latch_act
  wire :ex4_t1_t_latch_scin, width: 3
  wire :ex4_t1_t_latch_scout, width: 3
  wire :ex4_t2_t_latch_act
  wire :ex4_t2_t_latch_scin, width: 3
  wire :ex4_t2_t_latch_scout, width: 3
  wire :ex4_t3_t_latch_act
  wire :ex4_t3_t_latch_scin, width: 3
  wire :ex4_t3_t_latch_scout, width: 3
  wire :ex4_t1_p_latch_act
  wire :ex4_t1_p_latch_scin, width: 6
  wire :ex4_t1_p_latch_scout, width: 6
  wire :ex4_t2_p_latch_act
  wire :ex4_t2_p_latch_scin, width: 4
  wire :ex4_t2_p_latch_scout, width: 4
  wire :ex4_t3_p_latch_act
  wire :ex4_t3_p_latch_scin, width: 5
  wire :ex4_t3_p_latch_scout, width: 5
  wire :ex5_t1_v_latch_act
  wire :ex5_t1_v_latch_scin
  wire :ex5_t1_v_latch_scout
  wire :ex5_t2_v_latch_act
  wire :ex5_t2_v_latch_scin
  wire :ex5_t2_v_latch_scout
  wire :ex5_t3_v_latch_act
  wire :ex5_t3_v_latch_scin
  wire :ex5_t3_v_latch_scout
  wire :ex5_t1_t_latch_act
  wire :ex5_t1_t_latch_scin, width: 3
  wire :ex5_t1_t_latch_scout, width: 3
  wire :ex5_t2_t_latch_act
  wire :ex5_t2_t_latch_scin, width: 3
  wire :ex5_t2_t_latch_scout, width: 3
  wire :ex5_t3_t_latch_act
  wire :ex5_t3_t_latch_scin, width: 3
  wire :ex5_t3_t_latch_scout, width: 3
  wire :ex5_t1_p_latch_act
  wire :ex5_t1_p_latch_scin, width: 6
  wire :ex5_t1_p_latch_scout, width: 6
  wire :ex5_t2_p_latch_act
  wire :ex5_t2_p_latch_scin, width: 4
  wire :ex5_t2_p_latch_scout, width: 4
  wire :ex5_t3_p_latch_act
  wire :ex5_t3_p_latch_scin, width: 5
  wire :ex5_t3_p_latch_scout, width: 5
  wire :ex5_ord_t1_v_latch_scin
  wire :ex5_ord_t1_v_latch_scout
  wire :ex5_ord_t2_v_latch_scin
  wire :ex5_ord_t2_v_latch_scout
  wire :ex5_ord_t3_v_latch_scin
  wire :ex5_ord_t3_v_latch_scout
  wire :ex5_ord_t1_t_latch_scin, width: 3
  wire :ex5_ord_t1_t_latch_scout, width: 3
  wire :ex5_ord_t2_t_latch_scin, width: 3
  wire :ex5_ord_t2_t_latch_scout, width: 3
  wire :ex5_ord_t3_t_latch_scin, width: 3
  wire :ex5_ord_t3_t_latch_scout, width: 3
  wire :ex5_ord_t1_p_latch_scin, width: 6
  wire :ex5_ord_t1_p_latch_scout, width: 6
  wire :ex5_ord_t2_p_latch_scin, width: 4
  wire :ex5_ord_t2_p_latch_scout, width: 4
  wire :ex5_ord_t3_p_latch_scin, width: 5
  wire :ex5_ord_t3_p_latch_scout, width: 5
  wire :ex6_gpr_we_latch_act
  wire :ex6_gpr_we_latch_scin
  wire :ex6_gpr_we_latch_scout
  wire :ex6_xer_we_latch_act
  wire :ex6_xer_we_latch_scin
  wire :ex6_xer_we_latch_scout
  wire :ex6_cr_we_latch_act
  wire :ex6_cr_we_latch_scin
  wire :ex6_cr_we_latch_scout
  wire :ex6_cr_wa_latch_act
  wire :ex6_cr_wa_latch_scin, width: 5
  wire :ex6_cr_wa_latch_scout, width: 5
  wire :ex4_ctr_we_latch_act
  wire :ex4_ctr_we_latch_scin
  wire :ex4_ctr_we_latch_scout
  wire :ex4_lr_we_latch_act
  wire :ex4_lr_we_latch_scin
  wire :ex4_lr_we_latch_scout
  wire :ex6_t1_p_latch_act
  wire :ex6_t1_p_latch_scin, width: 6
  wire :ex6_t1_p_latch_scout, width: 6
  wire :ex6_t2_p_latch_act
  wire :ex6_t2_p_latch_scin, width: 4
  wire :ex6_t2_p_latch_scout, width: 4
  wire :spr_ccr2_en_attn_latch_act
  wire :spr_ccr2_en_attn_latch_scin
  wire :spr_ccr2_en_attn_latch_scout
  wire :spr_ccr4_en_dnh_latch_act
  wire :spr_ccr4_en_dnh_latch_scin
  wire :spr_ccr4_en_dnh_latch_scout
  wire :spr_ccr2_en_pc_latch_act
  wire :spr_ccr2_en_pc_latch_scin
  wire :spr_ccr2_en_pc_latch_scout
  wire :ex2_ord_tid_latch_scin
  wire :ex2_ord_tid_latch_scout
  wire :ex2_ord_itag_latch_scin, width: 7
  wire :ex2_ord_itag_latch_scout, width: 7
  wire :ex2_ord_is_eratre_latch_scin
  wire :ex2_ord_is_eratre_latch_scout
  wire :ex2_ord_is_eratwe_latch_scin
  wire :ex2_ord_is_eratwe_latch_scout
  wire :ex2_ord_is_eratsx_latch_scin
  wire :ex2_ord_is_eratsx_latch_scout
  wire :ex2_ord_is_eratilx_latch_scin
  wire :ex2_ord_is_eratilx_latch_scout
  wire :ex2_ord_is_erativax_latch_scin
  wire :ex2_ord_is_erativax_latch_scout
  wire :ex2_ord_is_tlbre_latch_scin
  wire :ex2_ord_is_tlbre_latch_scout
  wire :ex2_ord_is_tlbwe_latch_scin
  wire :ex2_ord_is_tlbwe_latch_scout
  wire :ex2_ord_is_tlbsx_latch_scin
  wire :ex2_ord_is_tlbsx_latch_scout
  wire :ex2_ord_is_tlbsxr_latch_scin
  wire :ex2_ord_is_tlbsxr_latch_scout
  wire :ex2_ord_is_tlbsrx_latch_scin
  wire :ex2_ord_is_tlbsrx_latch_scout
  wire :ex2_ord_is_tlbivax_latch_scin
  wire :ex2_ord_is_tlbivax_latch_scout
  wire :ex2_ord_is_tlbilx_latch_scin
  wire :ex2_ord_is_tlbilx_latch_scout
  wire :ex2_ord_tlb_ws_latch_scin, width: 2
  wire :ex2_ord_tlb_ws_latch_din, width: 2
  wire :ex2_ord_tlb_ws_latch_scout, width: 2
  wire :ex2_ord_tlb_t_latch_scin, width: 3
  wire :ex2_ord_tlb_t_latch_din, width: 3
  wire :ex2_ord_tlb_t_latch_scout, width: 3
  wire :ex2_priv_excep_latch_act
  wire :ex2_priv_excep_latch_scin
  wire :ex2_priv_excep_latch_scout
  wire :ex2_hyp_priv_excep_latch_act
  wire :ex2_hyp_priv_excep_latch_scin
  wire :ex2_hyp_priv_excep_latch_scout
  wire :ex2_illegal_op_latch_act
  wire :ex2_illegal_op_latch_scin
  wire :ex2_illegal_op_latch_scout
  wire :ex2_flush2ucode_latch_act
  wire :ex2_flush2ucode_latch_scin
  wire :ex2_flush2ucode_latch_scout
  wire :ex2_tlb_illeg_latch_act
  wire :ex2_tlb_illeg_latch_scin
  wire :ex2_tlb_illeg_latch_scout
  wire :ex3_priv_excep_latch_act
  wire :ex3_priv_excep_latch_scin
  wire :ex3_priv_excep_latch_scout
  wire :ex3_hyp_priv_excep_latch_act
  wire :ex3_hyp_priv_excep_latch_scin
  wire :ex3_hyp_priv_excep_latch_scout
  wire :ex3_illegal_op_latch_act
  wire :ex3_illegal_op_latch_scin
  wire :ex3_illegal_op_latch_scout
  wire :ex3_flush2ucode_latch_act
  wire :ex3_flush2ucode_latch_scin
  wire :ex3_flush2ucode_latch_scout
  wire :ex4_flush2ucode_latch_act
  wire :ex4_flush2ucode_latch_scin
  wire :ex4_flush2ucode_latch_scout
  wire :ex1_ord_complete_latch_act
  wire :ex1_ord_complete_latch_scin
  wire :ex1_ord_complete_latch_scout
  wire :ex2_ord_complete_latch_act
  wire :ex2_ord_complete_latch_scin
  wire :ex2_ord_complete_latch_scout
  wire :ex3_ord_complete_latch_act
  wire :ex3_ord_complete_latch_scin
  wire :ex3_ord_complete_latch_scout
  wire :ex4_ord_complete_latch_act
  wire :ex4_ord_complete_latch_scin
  wire :ex4_ord_complete_latch_scout
  wire :ex5_ord_complete_latch_act
  wire :ex5_ord_complete_latch_scin
  wire :ex5_ord_complete_latch_scout
  wire :ex6_ord_complete_latch_act
  wire :ex6_ord_complete_latch_scin
  wire :ex6_ord_complete_latch_scout
  wire :xu_iu_pri_latch_scin, width: 3
  wire :xu_iu_pri_latch_scout, width: 3
  wire :xu_iu_pri_val_latch_act
  wire :xu_iu_pri_val_latch_scin
  wire :xu_iu_pri_val_latch_scout
  wire :xu_iu_hold_val_latch_act
  wire :xu_iu_hold_val_latch_scin
  wire :xu_iu_hold_val_latch_scout
  wire :xu_lq_hold_val_latch_act
  wire :xu_lq_hold_val_latch_scin
  wire :xu_lq_hold_val_latch_scout
  wire :xu_mm_hold_val_latch_act
  wire :xu_mm_hold_val_latch_scin
  wire :xu_mm_hold_val_latch_scout
  wire :xu_iu_val_latch_act
  wire :xu_iu_val_latch_scin
  wire :xu_iu_val_latch_scout
  wire :xu_lq_val_latch_act
  wire :xu_lq_val_latch_scin
  wire :xu_lq_val_latch_scout
  wire :xu_mm_val_latch_act
  wire :xu_mm_val_latch_scin
  wire :xu_mm_val_latch_scout
  wire :xu_iu_val_2_latch_act
  wire :xu_iu_val_2_latch_scin
  wire :xu_iu_val_2_latch_scout
  wire :xu_lq_val_2_latch_act
  wire :xu_lq_val_2_latch_scin
  wire :xu_lq_val_2_latch_scout
  wire :xu_mm_val_2_latch_act
  wire :xu_mm_val_2_latch_scin
  wire :xu_mm_val_2_latch_scout
  wire :ord_tlb_miss_latch_scin
  wire :ord_tlb_miss_latch_scout
  wire :ord_lrat_miss_latch_scin
  wire :ord_lrat_miss_latch_scout
  wire :ord_tlb_inelig_latch_scin
  wire :ord_tlb_inelig_latch_scout
  wire :ord_pt_fault_latch_scin
  wire :ord_pt_fault_latch_scout
  wire :ord_hv_priv_latch_scin
  wire :ord_hv_priv_latch_scout
  wire :ord_illeg_mmu_latch_scin
  wire :ord_illeg_mmu_latch_scout
  wire :ord_lq_flush_latch_scin
  wire :ord_lq_flush_latch_scout
  wire :ord_spr_priv_latch_scin
  wire :ord_spr_priv_latch_scout
  wire :ord_spr_illegal_spr_latch_scin
  wire :ord_spr_illegal_spr_latch_scout
  wire :ord_hyp_priv_spr_latch_scin
  wire :ord_hyp_priv_spr_latch_scout
  wire :ord_ex3_np1_flush_latch_scin
  wire :ord_ex3_np1_flush_latch_scout
  wire :ord_ill_tlb_latch_scin
  wire :ord_ill_tlb_latch_scout
  wire :ord_priv_latch_act
  wire :ord_priv_latch_scin
  wire :ord_priv_latch_scout
  wire :ord_hyp_priv_latch_act
  wire :ord_hyp_priv_latch_scin
  wire :ord_hyp_priv_latch_scout
  wire :ord_hold_lq_latch_scin
  wire :ord_hold_lq_latch_scout
  wire :ord_outstanding_latch_scin
  wire :ord_outstanding_latch_scout
  wire :ord_flushed_latch_scin
  wire :ord_flushed_latch_scout
  wire :ord_done_latch_act
  wire :ord_done_latch_scin
  wire :ord_done_latch_scout
  wire :ord_mmu_req_sent_latch_scin
  wire :ord_mmu_req_sent_latch_scout
  wire :ord_core_block_latch_scin
  wire :ord_core_block_latch_scout
  wire :ord_ierat_par_err_latch_scin
  wire :ord_ierat_par_err_latch_scout
  wire :ord_derat_par_err_latch_scin
  wire :ord_derat_par_err_latch_scout
  wire :ord_tlb_multihit_latch_scin
  wire :ord_tlb_multihit_latch_scout
  wire :ord_tlb_par_err_latch_scin
  wire :ord_tlb_par_err_latch_scout
  wire :ord_tlb_lru_par_err_latch_scin
  wire :ord_tlb_lru_par_err_latch_scout
  wire :ord_local_snoop_reject_latch_scin
  wire :ord_local_snoop_reject_latch_scout
  wire :mmu_ord_n_flush_req_latch_act
  wire :mmu_ord_n_flush_req_latch_scin, width: 2
  wire :mmu_ord_n_flush_req_latch_scout, width: 2
  wire :iu_ord_n_flush_req_latch_act
  wire :iu_ord_n_flush_req_latch_scin, width: 2
  wire :iu_ord_n_flush_req_latch_scout, width: 2
  wire :lq_ord_n_flush_req_latch_act
  wire :lq_ord_n_flush_req_latch_scin, width: 2
  wire :lq_ord_n_flush_req_latch_scout, width: 2
  wire :ex4_np1_flush_latch_act
  wire :ex4_np1_flush_latch_scin
  wire :ex4_np1_flush_latch_scout
  wire :ex4_n_flush_latch_act
  wire :ex4_n_flush_latch_scin
  wire :ex4_n_flush_latch_scout
  wire :ex4_excep_val_latch_act
  wire :ex4_excep_val_latch_scin
  wire :ex4_excep_val_latch_scout
  wire :ex4_excep_vector_latch_act
  wire :ex4_excep_vector_latch_scin, width: 5
  wire :ex4_excep_vector_latch_scout, width: 5
  wire :ex2_ucode_latch_act
  wire :ex2_ucode_latch_scin, width: 3
  wire :ex2_ucode_latch_scout, width: 3
  wire :ex2_is_ehpriv_latch_act
  wire :ex2_is_ehpriv_latch_scin
  wire :ex2_is_ehpriv_latch_scout
  wire :ex3_is_ehpriv_latch_act
  wire :ex3_is_ehpriv_latch_scin
  wire :ex3_is_ehpriv_latch_scout
  wire :ex2_is_mtiar_latch_act
  wire :ex2_is_mtiar_latch_scin
  wire :ex2_is_mtiar_latch_scout
  wire :ex3_mtiar_sel_latch_act
  wire :ex3_mtiar_sel_latch_scin
  wire :ex3_mtiar_sel_latch_scout
  wire :ord_mtiar_latch_act
  wire :ord_mtiar_latch_scin
  wire :ord_mtiar_latch_scout
  wire :ord_instr_latch_scin, width: 32
  wire :ord_instr_latch_scout, width: 32
  wire :ex2_is_erativax_latch_scin
  wire :ex2_is_erativax_latch_scout
  wire :xu0_iu_mtiar_latch_act
  wire :xu0_iu_mtiar_latch_scin
  wire :xu0_iu_mtiar_latch_scout
  wire :ord_is_cp_next_latch_act
  wire :ord_is_cp_next_latch_scin
  wire :ord_is_cp_next_latch_scout
  wire :ord_flush_1_latch_act
  wire :ord_flush_1_latch_scin
  wire :ord_flush_1_latch_scout
  wire :ord_flush_2_latch_act
  wire :ord_flush_2_latch_scin
  wire :ord_flush_2_latch_scout
  wire :spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_act
  wire :spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_scin, width: 2
  wire :spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_scout, width: 2
  wire :spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_dout, width: 2
  wire :mm_xu_tlbwe_binv_latch_act
  wire :mm_xu_tlbwe_binv_latch_scin
  wire :mm_xu_tlbwe_binv_latch_scout
  wire :ex2_instr_latch_act
  wire :ex2_instr_latch_scin, width: 32
  wire :ex2_instr_latch_scout, width: 32
  wire :ex3_instr_latch_act
  wire :ex3_instr_latch_scin, width: 32
  wire :ex3_instr_latch_scout, width: 32
  wire :ex4_instr_latch_act
  wire :ex4_instr_latch_scin, width: 32
  wire :ex4_instr_latch_scout, width: 32
  wire :ex4_hpriv_latch_act
  wire :ex4_hpriv_latch_scin
  wire :ex4_hpriv_latch_scout
  wire :ex2_any_popcnt_latch_act
  wire :ex2_any_popcnt_latch_scin
  wire :ex2_any_popcnt_latch_scout
  wire :ex3_any_popcnt_latch_act
  wire :ex3_any_popcnt_latch_scin
  wire :ex3_any_popcnt_latch_scout
  wire :ex4_any_popcnt_latch_act
  wire :ex4_any_popcnt_latch_scin
  wire :ex4_any_popcnt_latch_scout
  wire :ex2_any_cntlz_latch_act
  wire :ex2_any_cntlz_latch_scin
  wire :ex2_any_cntlz_latch_scout
  wire :ex3_any_cntlz_latch_act
  wire :ex3_any_cntlz_latch_scin
  wire :ex3_any_cntlz_latch_scout
  wire :ex2_is_bpermd_latch_act
  wire :ex2_is_bpermd_latch_scin
  wire :ex2_is_bpermd_latch_scout
  wire :ex3_is_bpermd_latch_act
  wire :ex3_is_bpermd_latch_scin
  wire :ex3_is_bpermd_latch_scout
  wire :ex2_is_dlmzb_latch_act
  wire :ex2_is_dlmzb_latch_scin
  wire :ex2_is_dlmzb_latch_scout
  wire :ex3_is_dlmzb_latch_act
  wire :ex3_is_dlmzb_latch_scin
  wire :ex3_is_dlmzb_latch_scout
  wire :ex2_mul_multicyc_latch_act
  wire :ex2_mul_multicyc_latch_scin
  wire :ex2_mul_multicyc_latch_scout
  wire :ex3_mul_multicyc_latch_act
  wire :ex3_mul_multicyc_latch_scin
  wire :ex3_mul_multicyc_latch_scout
  wire :ex2_mul_2c_latch_act
  wire :ex2_mul_2c_latch_scin
  wire :ex2_mul_2c_latch_scout
  wire :ex2_mul_3c_latch_act
  wire :ex2_mul_3c_latch_scin
  wire :ex2_mul_3c_latch_scout
  wire :ex2_mul_4c_latch_act
  wire :ex2_mul_4c_latch_scin
  wire :ex2_mul_4c_latch_scout
  wire :ex3_mul_2c_latch_act
  wire :ex3_mul_2c_latch_scin
  wire :ex3_mul_2c_latch_scout
  wire :ex3_mul_3c_latch_act
  wire :ex3_mul_3c_latch_scin
  wire :ex3_mul_3c_latch_scout
  wire :ex3_mul_4c_latch_act
  wire :ex3_mul_4c_latch_scin
  wire :ex3_mul_4c_latch_scout
  wire :ex4_mul_2c_latch_act
  wire :ex4_mul_2c_latch_scin
  wire :ex4_mul_2c_latch_scout
  wire :ex4_mul_3c_latch_act
  wire :ex4_mul_3c_latch_scin
  wire :ex4_mul_3c_latch_scout
  wire :ex4_mul_4c_latch_act
  wire :ex4_mul_4c_latch_scin
  wire :ex4_mul_4c_latch_scout
  wire :ex5_mul_3c_latch_act
  wire :ex5_mul_3c_latch_scin
  wire :ex5_mul_3c_latch_scout
  wire :ex5_mul_4c_latch_act
  wire :ex5_mul_4c_latch_scin
  wire :ex5_mul_4c_latch_scout
  wire :ex6_mul_4c_latch_act
  wire :ex6_mul_4c_latch_scin
  wire :ex6_mul_4c_latch_scout
  wire :exx_mul_tid_latch_act
  wire :exx_mul_tid_latch_scin
  wire :exx_mul_tid_latch_scout
  wire :ex2_is_mtspr_latch_act
  wire :ex2_is_mtspr_latch_scin
  wire :ex2_is_mtspr_latch_scout
  wire :ex3_is_mtspr_latch_act
  wire :ex3_is_mtspr_latch_scin
  wire :ex3_is_mtspr_latch_scout
  wire :ex6_ram_active_latch_act
  wire :ex6_ram_active_latch_scin
  wire :ex6_ram_active_latch_scout
  wire :ex6_tid_latch_act
  wire :ex6_tid_latch_scin
  wire :ex6_tid_latch_scout
  wire :ex1_spec_flush_latch_act
  wire :ex1_spec_flush_latch_scin
  wire :ex1_spec_flush_latch_scout
  wire :ex2_spec_flush_latch_act
  wire :ex2_spec_flush_latch_scin
  wire :ex2_spec_flush_latch_scout
  wire :ex3_spec_flush_latch_act
  wire :ex3_spec_flush_latch_scin
  wire :ex3_spec_flush_latch_scout
  wire :ord_async_flush_before_latch_act
  wire :ord_async_flush_before_latch_scin
  wire :ord_async_flush_before_latch_scout
  wire :ord_async_flush_after_latch_act
  wire :ord_async_flush_after_latch_scin
  wire :ord_async_flush_after_latch_scout
  wire :ord_async_credit_wait_latch_act
  wire :ord_async_credit_wait_latch_scin
  wire :ord_async_credit_wait_latch_scout
  wire :async_flush_req_latch_act
  wire :async_flush_req_latch_scin
  wire :async_flush_req_latch_scout
  wire :async_flush_req_2_latch_act
  wire :async_flush_req_2_latch_scin
  wire :async_flush_req_2_latch_scout
  wire :iu_async_complete_latch_act
  wire :iu_async_complete_latch_scin
  wire :iu_async_complete_latch_scout
  wire :iu_xu_credits_returned_latch_act
  wire :iu_xu_credits_returned_latch_scin
  wire :iu_xu_credits_returned_latch_scout
  wire :ex2_any_mfspr_latch_act
  wire :ex2_any_mfspr_latch_scin
  wire :ex2_any_mfspr_latch_scout
  wire :ex3_any_mfspr_latch_act
  wire :ex3_any_mfspr_latch_scin
  wire :ex3_any_mfspr_latch_scout
  wire :ex2_any_mtspr_latch_act
  wire :ex2_any_mtspr_latch_scin
  wire :ex2_any_mtspr_latch_scout
  wire :ex3_any_mtspr_latch_act
  wire :ex3_any_mtspr_latch_scin
  wire :ex3_any_mtspr_latch_scout
  wire :ex4_perf_event_latch_act
  wire :ex4_perf_event_latch_scin, width: 4
  wire :ex4_perf_event_latch_scout, width: 4
  wire :ord_any_mfspr_latch_scin
  wire :ord_any_mfspr_latch_scout
  wire :ord_any_mtspr_latch_scin
  wire :ord_any_mtspr_latch_scout
  wire :ord_timer_latch_scin, width: 6
  wire :ord_timer_latch_scout, width: 6
  wire :ord_timeout_latch_act
  wire :ord_timeout_latch_scin, width: 2
  wire :ord_timeout_latch_scout, width: 2
  wire :exx_act_0_0
  wire :exx_act_1_1
  wire :exx_act_2_2
  wire :exx_act_3_3
  wire :exx_act_4_4
  wire :exx_act_5_5
  wire :ex1_add_ci_sel_0_0
  wire :ex1_add_ci_sel_1_1
  wire :ex1_div_ctr_sel_0_0
  wire :ex1_div_ctr_sel_1_1
  wire :ex1_div_ctr_sel_2_2
  wire :dec_byp_ex1_cr_sel_0_0
  wire :dec_byp_ex1_cr_sel_1_1
  wire :dec_byp_ex1_xer_sel_0_0
  wire :dec_byp_ex1_xer_sel_1_1
  wire :ord_timeout_d_0_0
  wire :ord_timeout_d_1_1
  wire :ex3_excep_cond_0_0
  wire :ex3_excep_cond_1_1
  wire :ex3_excep_cond_2_2
  wire :ex3_excep_cond_3_3
  wire :ex3_excep_cond_4_4
  wire :ex3_excep_cond_5_5
  wire :ex3_excep_cond_6_6
  wire :ex3_excep_cond_7_7
  wire :ex3_excep_cond_8_8
  wire :ex3_excep_cond_9_9
  wire :ex3_excep_cond_10_10
  wire :ex3_excep_cond_11_11
  wire :ex3_excep_cond_12_12
  wire :ex3_excep_cond_13_13
  wire :ex3_excep_cond_14_14
  wire :ex3_excep_cond_15_15
  wire :ex3_excep_cond_16_16
  wire :ex3_perf_event_0_0
  wire :ex3_perf_event_1_1
  wire :ex3_perf_event_2_2
  wire :ex3_perf_event_3_3
  wire :ex0_instr_0_0
  wire :ex0_instr_10_1, width: 10
  wire :ex0_instr_15_11, width: 5
  wire :ex0_instr_20_16, width: 5
  wire :ex0_instr_21_21
  wire :ex0_instr_25_22, width: 4
  wire :ex0_instr_31_26, width: 6

  instance :excep_pri, TriPri
  port :ex3_excep_cond => [:excep_pri, :cond]
  port [:excep_pri, :pri] => :ex3_excep_pri
  port [:excep_pri, :or_cond] => :ex3_excep_val

  instance :exx_act_latch, TriRlmregP150
  port :vdd => [:exx_act_latch, :vd]
  port :gnd => [:exx_act_latch, :gd]
  port :clk => [:exx_act_latch, :clk]
  port :rst => [:exx_act_latch, :rst]
  port :exx_act_latch_act => [:exx_act_latch, :act]
  port :func_sl_force => [:exx_act_latch, :force_t]
  port :func_sl_thold_0_b => [:exx_act_latch, :thold_b]
  port :d_mode_dc => [:exx_act_latch, :d_mode]
  port :sg_0 => [:exx_act_latch, :sg]
  port :delay_lclkr_dc => [:exx_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:exx_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:exx_act_latch, :mpw2_b]
  port :exx_act_latch_scin => [:exx_act_latch, :scin]
  port :exx_act_d => [:exx_act_latch, :din]
  port [:exx_act_latch, :scout] => :exx_act_latch_scout
  port [:exx_act_latch, :dout] => :exx_act_q

  instance :ex1_s2_v_latch, TriRlmlatchP
  port :vdd => [:ex1_s2_v_latch, :vd]
  port :gnd => [:ex1_s2_v_latch, :gd]
  port :clk => [:ex1_s2_v_latch, :clk]
  port :rst => [:ex1_s2_v_latch, :rst]
  port :ex1_s2_v_latch_act => [:ex1_s2_v_latch, :act]
  port :func_sl_force => [:ex1_s2_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s2_v_latch, :thold_b]
  port :d_mode_dc => [:ex1_s2_v_latch, :d_mode]
  port :sg_0 => [:ex1_s2_v_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s2_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s2_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s2_v_latch, :mpw2_b]
  port :ex1_s2_v_latch_scin => [:ex1_s2_v_latch, :scin]
  port :rv_xu0_ex0_s2_v => [:ex1_s2_v_latch, :din]
  port [:ex1_s2_v_latch, :scout] => :ex1_s2_v_latch_scout
  port [:ex1_s2_v_latch, :dout] => :ex1_s2_v_q

  instance :ex1_s2_t_latch, TriRlmregP22
  port :vdd => [:ex1_s2_t_latch, :vd]
  port :gnd => [:ex1_s2_t_latch, :gd]
  port :clk => [:ex1_s2_t_latch, :clk]
  port :rst => [:ex1_s2_t_latch, :rst]
  port :ex1_s2_t_latch_act => [:ex1_s2_t_latch, :act]
  port :func_sl_force => [:ex1_s2_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s2_t_latch, :thold_b]
  port :d_mode_dc => [:ex1_s2_t_latch, :d_mode]
  port :sg_0 => [:ex1_s2_t_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s2_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s2_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s2_t_latch, :mpw2_b]
  port :ex1_s2_t_latch_scin => [:ex1_s2_t_latch, :scin]
  port :rv_xu0_ex0_s2_t => [:ex1_s2_t_latch, :din]
  port [:ex1_s2_t_latch, :scout] => :ex1_s2_t_latch_scout
  port [:ex1_s2_t_latch, :dout] => :ex1_s2_t_q

  instance :ex1_s3_v_latch, TriRlmlatchP
  port :vdd => [:ex1_s3_v_latch, :vd]
  port :gnd => [:ex1_s3_v_latch, :gd]
  port :clk => [:ex1_s3_v_latch, :clk]
  port :rst => [:ex1_s3_v_latch, :rst]
  port :ex1_s3_v_latch_act => [:ex1_s3_v_latch, :act]
  port :func_sl_force => [:ex1_s3_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s3_v_latch, :thold_b]
  port :d_mode_dc => [:ex1_s3_v_latch, :d_mode]
  port :sg_0 => [:ex1_s3_v_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s3_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s3_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s3_v_latch, :mpw2_b]
  port :ex1_s3_v_latch_scin => [:ex1_s3_v_latch, :scin]
  port :rv_xu0_ex0_s3_v => [:ex1_s3_v_latch, :din]
  port [:ex1_s3_v_latch, :scout] => :ex1_s3_v_latch_scout
  port [:ex1_s3_v_latch, :dout] => :ex1_s3_v_q

  instance :ex1_s3_t_latch, TriRlmregP22
  port :vdd => [:ex1_s3_t_latch, :vd]
  port :gnd => [:ex1_s3_t_latch, :gd]
  port :clk => [:ex1_s3_t_latch, :clk]
  port :rst => [:ex1_s3_t_latch, :rst]
  port :ex1_s3_t_latch_act => [:ex1_s3_t_latch, :act]
  port :func_sl_force => [:ex1_s3_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s3_t_latch, :thold_b]
  port :d_mode_dc => [:ex1_s3_t_latch, :d_mode]
  port :sg_0 => [:ex1_s3_t_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s3_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s3_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s3_t_latch, :mpw2_b]
  port :ex1_s3_t_latch_scin => [:ex1_s3_t_latch, :scin]
  port :rv_xu0_ex0_s3_t => [:ex1_s3_t_latch, :din]
  port [:ex1_s3_t_latch, :scout] => :ex1_s3_t_latch_scout
  port [:ex1_s3_t_latch, :dout] => :ex1_s3_t_q

  instance :ex1_t1_t_latch, TriRlmregP22
  port :vdd => [:ex1_t1_t_latch, :vd]
  port :gnd => [:ex1_t1_t_latch, :gd]
  port :clk => [:ex1_t1_t_latch, :clk]
  port :rst => [:ex1_t1_t_latch, :rst]
  port :ex1_t1_t_latch_act => [:ex1_t1_t_latch, :act]
  port :func_sl_force => [:ex1_t1_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t1_t_latch, :thold_b]
  port :d_mode_dc => [:ex1_t1_t_latch, :d_mode]
  port :sg_0 => [:ex1_t1_t_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t1_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t1_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t1_t_latch, :mpw2_b]
  port :ex1_t1_t_latch_scin => [:ex1_t1_t_latch, :scin]
  port :rv_xu0_ex0_t1_t => [:ex1_t1_t_latch, :din]
  port [:ex1_t1_t_latch, :scout] => :ex1_t1_t_latch_scout
  port [:ex1_t1_t_latch, :dout] => :ex1_t1_t_q

  instance :ex1_t2_t_latch, TriRlmregP22
  port :vdd => [:ex1_t2_t_latch, :vd]
  port :gnd => [:ex1_t2_t_latch, :gd]
  port :clk => [:ex1_t2_t_latch, :clk]
  port :rst => [:ex1_t2_t_latch, :rst]
  port :ex1_t2_t_latch_act => [:ex1_t2_t_latch, :act]
  port :func_sl_force => [:ex1_t2_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t2_t_latch, :thold_b]
  port :d_mode_dc => [:ex1_t2_t_latch, :d_mode]
  port :sg_0 => [:ex1_t2_t_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t2_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t2_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t2_t_latch, :mpw2_b]
  port :ex1_t2_t_latch_scin => [:ex1_t2_t_latch, :scin]
  port :rv_xu0_ex0_t2_t => [:ex1_t2_t_latch, :din]
  port [:ex1_t2_t_latch, :scout] => :ex1_t2_t_latch_scout
  port [:ex1_t2_t_latch, :dout] => :ex1_t2_t_q

  instance :ex1_t3_t_latch, TriRlmregP22
  port :vdd => [:ex1_t3_t_latch, :vd]
  port :gnd => [:ex1_t3_t_latch, :gd]
  port :clk => [:ex1_t3_t_latch, :clk]
  port :rst => [:ex1_t3_t_latch, :rst]
  port :ex1_t3_t_latch_act => [:ex1_t3_t_latch, :act]
  port :func_sl_force => [:ex1_t3_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t3_t_latch, :thold_b]
  port :d_mode_dc => [:ex1_t3_t_latch, :d_mode]
  port :sg_0 => [:ex1_t3_t_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t3_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t3_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t3_t_latch, :mpw2_b]
  port :ex1_t3_t_latch_scin => [:ex1_t3_t_latch, :scin]
  port :rv_xu0_ex0_t3_t => [:ex1_t3_t_latch, :din]
  port [:ex1_t3_t_latch, :scout] => :ex1_t3_t_latch_scout
  port [:ex1_t3_t_latch, :dout] => :ex1_t3_t_q

  instance :ex1_t1_v_latch, TriRlmlatchP
  port :vdd => [:ex1_t1_v_latch, :vd]
  port :gnd => [:ex1_t1_v_latch, :gd]
  port :clk => [:ex1_t1_v_latch, :clk]
  port :rst => [:ex1_t1_v_latch, :rst]
  port :ex1_t1_v_latch_act => [:ex1_t1_v_latch, :act]
  port :func_sl_force => [:ex1_t1_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t1_v_latch, :thold_b]
  port :d_mode_dc => [:ex1_t1_v_latch, :d_mode]
  port :sg_0 => [:ex1_t1_v_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t1_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t1_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t1_v_latch, :mpw2_b]
  port :ex1_t1_v_latch_scin => [:ex1_t1_v_latch, :scin]
  port :rv_xu0_ex0_t1_v => [:ex1_t1_v_latch, :din]
  port [:ex1_t1_v_latch, :scout] => :ex1_t1_v_latch_scout
  port [:ex1_t1_v_latch, :dout] => :ex1_t1_v_q

  instance :ex1_t2_v_latch, TriRlmlatchP
  port :vdd => [:ex1_t2_v_latch, :vd]
  port :gnd => [:ex1_t2_v_latch, :gd]
  port :clk => [:ex1_t2_v_latch, :clk]
  port :rst => [:ex1_t2_v_latch, :rst]
  port :ex1_t2_v_latch_act => [:ex1_t2_v_latch, :act]
  port :func_sl_force => [:ex1_t2_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t2_v_latch, :thold_b]
  port :d_mode_dc => [:ex1_t2_v_latch, :d_mode]
  port :sg_0 => [:ex1_t2_v_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t2_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t2_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t2_v_latch, :mpw2_b]
  port :ex1_t2_v_latch_scin => [:ex1_t2_v_latch, :scin]
  port :rv_xu0_ex0_t2_v => [:ex1_t2_v_latch, :din]
  port [:ex1_t2_v_latch, :scout] => :ex1_t2_v_latch_scout
  port [:ex1_t2_v_latch, :dout] => :ex1_t2_v_q

  instance :ex1_t3_v_latch, TriRlmlatchP
  port :vdd => [:ex1_t3_v_latch, :vd]
  port :gnd => [:ex1_t3_v_latch, :gd]
  port :clk => [:ex1_t3_v_latch, :clk]
  port :rst => [:ex1_t3_v_latch, :rst]
  port :ex1_t3_v_latch_act => [:ex1_t3_v_latch, :act]
  port :func_sl_force => [:ex1_t3_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t3_v_latch, :thold_b]
  port :d_mode_dc => [:ex1_t3_v_latch, :d_mode]
  port :sg_0 => [:ex1_t3_v_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t3_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t3_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t3_v_latch, :mpw2_b]
  port :ex1_t3_v_latch_scin => [:ex1_t3_v_latch, :scin]
  port :rv_xu0_ex0_t3_v => [:ex1_t3_v_latch, :din]
  port [:ex1_t3_v_latch, :scout] => :ex1_t3_v_latch_scout
  port [:ex1_t3_v_latch, :dout] => :ex1_t3_v_q

  instance :ex1_t1_p_latch, TriRlmregP3
  port :vdd => [:ex1_t1_p_latch, :vd]
  port :gnd => [:ex1_t1_p_latch, :gd]
  port :clk => [:ex1_t1_p_latch, :clk]
  port :rst => [:ex1_t1_p_latch, :rst]
  port :ex1_t1_p_latch_act => [:ex1_t1_p_latch, :act]
  port :func_sl_force => [:ex1_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex1_t1_p_latch, :d_mode]
  port :sg_0 => [:ex1_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t1_p_latch, :mpw2_b]
  port :ex1_t1_p_latch_scin => [:ex1_t1_p_latch, :scin]
  port :rv_xu0_ex0_t1_p => [:ex1_t1_p_latch, :din]
  port [:ex1_t1_p_latch, :scout] => :ex1_t1_p_latch_scout
  port [:ex1_t1_p_latch, :dout] => :ex1_t1_p_q

  instance :ex1_t2_p_latch, TriRlmregP14
  port :vdd => [:ex1_t2_p_latch, :vd]
  port :gnd => [:ex1_t2_p_latch, :gd]
  port :clk => [:ex1_t2_p_latch, :clk]
  port :rst => [:ex1_t2_p_latch, :rst]
  port :ex1_t2_p_latch_act => [:ex1_t2_p_latch, :act]
  port :func_sl_force => [:ex1_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex1_t2_p_latch, :d_mode]
  port :sg_0 => [:ex1_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t2_p_latch, :mpw2_b]
  port :ex1_t2_p_latch_scin => [:ex1_t2_p_latch, :scin]
  port :ex1_t2_p_latch_din => [:ex1_t2_p_latch, :din]
  port [:ex1_t2_p_latch, :scout] => :ex1_t2_p_latch_scout
  port [:ex1_t2_p_latch, :dout] => :ex1_t2_p_q

  instance :ex1_t3_p_latch, TriRlmregP19
  port :vdd => [:ex1_t3_p_latch, :vd]
  port :gnd => [:ex1_t3_p_latch, :gd]
  port :clk => [:ex1_t3_p_latch, :clk]
  port :rst => [:ex1_t3_p_latch, :rst]
  port :ex1_t3_p_latch_act => [:ex1_t3_p_latch, :act]
  port :func_sl_force => [:ex1_t3_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t3_p_latch, :thold_b]
  port :d_mode_dc => [:ex1_t3_p_latch, :d_mode]
  port :sg_0 => [:ex1_t3_p_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t3_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t3_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t3_p_latch, :mpw2_b]
  port :ex1_t3_p_latch_scin => [:ex1_t3_p_latch, :scin]
  port :ex1_t3_p_latch_din => [:ex1_t3_p_latch, :din]
  port [:ex1_t3_p_latch, :scout] => :ex1_t3_p_latch_scout
  port [:ex1_t3_p_latch, :dout] => :ex1_t3_p_q

  instance :ex1_instr_latch, TriRlmregP26
  port :vdd => [:ex1_instr_latch, :vd]
  port :gnd => [:ex1_instr_latch, :gd]
  port :clk => [:ex1_instr_latch, :clk]
  port :rst => [:ex1_instr_latch, :rst]
  port :ex1_instr_latch_act => [:ex1_instr_latch, :act]
  port :func_sl_force => [:ex1_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_instr_latch, :thold_b]
  port :d_mode_dc => [:ex1_instr_latch, :d_mode]
  port :sg_0 => [:ex1_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex1_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_instr_latch, :mpw2_b]
  port :ex1_instr_latch_scin => [:ex1_instr_latch, :scin]
  port :ex0_instr => [:ex1_instr_latch, :din]
  port [:ex1_instr_latch, :scout] => :ex1_instr_latch_scout
  port [:ex1_instr_latch, :dout] => :ex1_instr_q

  instance :ex1_ucode_latch, TriRlmregP22
  port :vdd => [:ex1_ucode_latch, :vd]
  port :gnd => [:ex1_ucode_latch, :gd]
  port :clk => [:ex1_ucode_latch, :clk]
  port :rst => [:ex1_ucode_latch, :rst]
  port :ex1_ucode_latch_act => [:ex1_ucode_latch, :act]
  port :func_sl_force => [:ex1_ucode_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ucode_latch, :thold_b]
  port :d_mode_dc => [:ex1_ucode_latch, :d_mode]
  port :sg_0 => [:ex1_ucode_latch, :sg]
  port :delay_lclkr_dc => [:ex1_ucode_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_ucode_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_ucode_latch, :mpw2_b]
  port :ex1_ucode_latch_scin => [:ex1_ucode_latch, :scin]
  port :rv_xu0_ex0_ucode => [:ex1_ucode_latch, :din]
  port [:ex1_ucode_latch, :scout] => :ex1_ucode_latch_scout
  port [:ex1_ucode_latch, :dout] => :ex1_ucode_q

  instance :ex1_itag_latch, TriRlmregP31
  port :vdd => [:ex1_itag_latch, :vd]
  port :gnd => [:ex1_itag_latch, :gd]
  port :clk => [:ex1_itag_latch, :clk]
  port :rst => [:ex1_itag_latch, :rst]
  port :ex1_itag_latch_act => [:ex1_itag_latch, :act]
  port :func_sl_force => [:ex1_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_itag_latch, :thold_b]
  port :d_mode_dc => [:ex1_itag_latch, :d_mode]
  port :sg_0 => [:ex1_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex1_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_itag_latch, :mpw2_b]
  port :ex1_itag_latch_scin => [:ex1_itag_latch, :scin]
  port :rv_xu0_ex0_itag => [:ex1_itag_latch, :din]
  port [:ex1_itag_latch, :scout] => :ex1_itag_latch_scout
  port [:ex1_itag_latch, :dout] => :ex1_itag_q

  instance :ex2_add_ci_sel_latch, TriRlmregP13
  port :vdd => [:ex2_add_ci_sel_latch, :vd]
  port :gnd => [:ex2_add_ci_sel_latch, :gd]
  port :clk => [:ex2_add_ci_sel_latch, :clk]
  port :rst => [:ex2_add_ci_sel_latch, :rst]
  port :ex2_add_ci_sel_latch_act => [:ex2_add_ci_sel_latch, :act]
  port :func_sl_force => [:ex2_add_ci_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_add_ci_sel_latch, :thold_b]
  port :d_mode_dc => [:ex2_add_ci_sel_latch, :d_mode]
  port :sg_0 => [:ex2_add_ci_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex2_add_ci_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_add_ci_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_add_ci_sel_latch, :mpw2_b]
  port :ex2_add_ci_sel_latch_scin => [:ex2_add_ci_sel_latch, :scin]
  port :ex1_add_ci_sel => [:ex2_add_ci_sel_latch, :din]
  port [:ex2_add_ci_sel_latch, :scout] => :ex2_add_ci_sel_latch_scout
  port [:ex2_add_ci_sel_latch, :dout] => :ex2_add_ci_sel_q

  instance :ex2_itag_latch, TriRlmregP31
  port :vdd => [:ex2_itag_latch, :vd]
  port :gnd => [:ex2_itag_latch, :gd]
  port :clk => [:ex2_itag_latch, :clk]
  port :rst => [:ex2_itag_latch, :rst]
  port :ex2_itag_latch_act => [:ex2_itag_latch, :act]
  port :func_sl_force => [:ex2_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_itag_latch, :thold_b]
  port :d_mode_dc => [:ex2_itag_latch, :d_mode]
  port :sg_0 => [:ex2_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex2_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_itag_latch, :mpw2_b]
  port :ex2_itag_latch_scin => [:ex2_itag_latch, :scin]
  port :ex1_itag_q => [:ex2_itag_latch, :din]
  port [:ex2_itag_latch, :scout] => :ex2_itag_latch_scout
  port [:ex2_itag_latch, :dout] => :ex2_itag_q

  instance :ex2_t1_p_latch, TriRlmregP3
  port :vdd => [:ex2_t1_p_latch, :vd]
  port :gnd => [:ex2_t1_p_latch, :gd]
  port :clk => [:ex2_t1_p_latch, :clk]
  port :rst => [:ex2_t1_p_latch, :rst]
  port :ex2_t1_p_latch_act => [:ex2_t1_p_latch, :act]
  port :func_sl_force => [:ex2_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex2_t1_p_latch, :d_mode]
  port :sg_0 => [:ex2_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t1_p_latch, :mpw2_b]
  port :ex2_t1_p_latch_scin => [:ex2_t1_p_latch, :scin]
  port :ex1_t1_p_q => [:ex2_t1_p_latch, :din]
  port [:ex2_t1_p_latch, :scout] => :ex2_t1_p_latch_scout
  port [:ex2_t1_p_latch, :dout] => :ex2_t1_p_q

  instance :ex2_t2_p_latch, TriRlmregP14
  port :vdd => [:ex2_t2_p_latch, :vd]
  port :gnd => [:ex2_t2_p_latch, :gd]
  port :clk => [:ex2_t2_p_latch, :clk]
  port :rst => [:ex2_t2_p_latch, :rst]
  port :ex2_t2_p_latch_act => [:ex2_t2_p_latch, :act]
  port :func_sl_force => [:ex2_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex2_t2_p_latch, :d_mode]
  port :sg_0 => [:ex2_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t2_p_latch, :mpw2_b]
  port :ex2_t2_p_latch_scin => [:ex2_t2_p_latch, :scin]
  port :ex1_t2_p_q => [:ex2_t2_p_latch, :din]
  port [:ex2_t2_p_latch, :scout] => :ex2_t2_p_latch_scout
  port [:ex2_t2_p_latch, :dout] => :ex2_t2_p_q

  instance :ex2_t3_p_latch, TriRlmregP19
  port :vdd => [:ex2_t3_p_latch, :vd]
  port :gnd => [:ex2_t3_p_latch, :gd]
  port :clk => [:ex2_t3_p_latch, :clk]
  port :rst => [:ex2_t3_p_latch, :rst]
  port :ex2_t3_p_latch_act => [:ex2_t3_p_latch, :act]
  port :func_sl_force => [:ex2_t3_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t3_p_latch, :thold_b]
  port :d_mode_dc => [:ex2_t3_p_latch, :d_mode]
  port :sg_0 => [:ex2_t3_p_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t3_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t3_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t3_p_latch, :mpw2_b]
  port :ex2_t3_p_latch_scin => [:ex2_t3_p_latch, :scin]
  port :ex1_t3_p_q => [:ex2_t3_p_latch, :din]
  port [:ex2_t3_p_latch, :scout] => :ex2_t3_p_latch_scout
  port [:ex2_t3_p_latch, :dout] => :ex2_t3_p_q

  instance :ex3_t1_p_latch, TriRlmregP3
  port :vdd => [:ex3_t1_p_latch, :vd]
  port :gnd => [:ex3_t1_p_latch, :gd]
  port :clk => [:ex3_t1_p_latch, :clk]
  port :rst => [:ex3_t1_p_latch, :rst]
  port :ex3_t1_p_latch_act => [:ex3_t1_p_latch, :act]
  port :func_sl_force => [:ex3_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex3_t1_p_latch, :d_mode]
  port :sg_0 => [:ex3_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t1_p_latch, :mpw2_b]
  port :ex3_t1_p_latch_scin => [:ex3_t1_p_latch, :scin]
  port :ex2_t1_p_q => [:ex3_t1_p_latch, :din]
  port [:ex3_t1_p_latch, :scout] => :ex3_t1_p_latch_scout
  port [:ex3_t1_p_latch, :dout] => :ex3_t1_p_q

  instance :ex3_t2_p_latch, TriRlmregP14
  port :vdd => [:ex3_t2_p_latch, :vd]
  port :gnd => [:ex3_t2_p_latch, :gd]
  port :clk => [:ex3_t2_p_latch, :clk]
  port :rst => [:ex3_t2_p_latch, :rst]
  port :ex3_t2_p_latch_act => [:ex3_t2_p_latch, :act]
  port :func_sl_force => [:ex3_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex3_t2_p_latch, :d_mode]
  port :sg_0 => [:ex3_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t2_p_latch, :mpw2_b]
  port :ex3_t2_p_latch_scin => [:ex3_t2_p_latch, :scin]
  port :ex2_t2_p_q => [:ex3_t2_p_latch, :din]
  port [:ex3_t2_p_latch, :scout] => :ex3_t2_p_latch_scout
  port [:ex3_t2_p_latch, :dout] => :ex3_t2_p_q

  instance :ex3_t3_p_latch, TriRlmregP19
  port :vdd => [:ex3_t3_p_latch, :vd]
  port :gnd => [:ex3_t3_p_latch, :gd]
  port :clk => [:ex3_t3_p_latch, :clk]
  port :rst => [:ex3_t3_p_latch, :rst]
  port :ex3_t3_p_latch_act => [:ex3_t3_p_latch, :act]
  port :func_sl_force => [:ex3_t3_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t3_p_latch, :thold_b]
  port :d_mode_dc => [:ex3_t3_p_latch, :d_mode]
  port :sg_0 => [:ex3_t3_p_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t3_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t3_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t3_p_latch, :mpw2_b]
  port :ex3_t3_p_latch_scin => [:ex3_t3_p_latch, :scin]
  port :ex2_t3_p_q => [:ex3_t3_p_latch, :din]
  port [:ex3_t3_p_latch, :scout] => :ex3_t3_p_latch_scout
  port [:ex3_t3_p_latch, :dout] => :ex3_t3_p_q

  instance :ex3_itag_latch, TriRlmregP31
  port :vdd => [:ex3_itag_latch, :vd]
  port :gnd => [:ex3_itag_latch, :gd]
  port :clk => [:ex3_itag_latch, :clk]
  port :rst => [:ex3_itag_latch, :rst]
  port :ex3_itag_latch_act => [:ex3_itag_latch, :act]
  port :func_sl_force => [:ex3_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_itag_latch, :thold_b]
  port :d_mode_dc => [:ex3_itag_latch, :d_mode]
  port :sg_0 => [:ex3_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex3_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_itag_latch, :mpw2_b]
  port :ex3_itag_latch_scin => [:ex3_itag_latch, :scin]
  port :ex2_itag_q => [:ex3_itag_latch, :din]
  port [:ex3_itag_latch, :scout] => :ex3_itag_latch_scout
  port [:ex3_itag_latch, :dout] => :ex3_itag_q

  instance :ex4_itag_latch, TriRlmregP31
  port :vdd => [:ex4_itag_latch, :vd]
  port :gnd => [:ex4_itag_latch, :gd]
  port :clk => [:ex4_itag_latch, :clk]
  port :rst => [:ex4_itag_latch, :rst]
  port :ex4_itag_latch_act => [:ex4_itag_latch, :act]
  port :func_sl_force => [:ex4_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_itag_latch, :thold_b]
  port :d_mode_dc => [:ex4_itag_latch, :d_mode]
  port :sg_0 => [:ex4_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex4_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_itag_latch, :mpw2_b]
  port :ex4_itag_latch_scin => [:ex4_itag_latch, :scin]
  port :ex3_itag => [:ex4_itag_latch, :din]
  port [:ex4_itag_latch, :scout] => :ex4_itag_latch_scout
  port [:ex4_itag_latch, :dout] => :ex4_itag_q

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
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_q

  instance :ex0_val_latch, TriRlmregP29
  port :vdd => [:ex0_val_latch, :vd]
  port :gnd => [:ex0_val_latch, :gd]
  port :clk => [:ex0_val_latch, :clk]
  port :rst => [:ex0_val_latch, :rst]
  port :ex0_val_latch_act => [:ex0_val_latch, :act]
  port :func_sl_force => [:ex0_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex0_val_latch, :thold_b]
  port :d_mode_dc => [:ex0_val_latch, :d_mode]
  port :sg_0 => [:ex0_val_latch, :sg]
  port :delay_lclkr_dc => [:ex0_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_val_latch, :mpw2_b]
  port :ex0_val_latch_scin => [:ex0_val_latch, :scin]
  port :rv2_val => [:ex0_val_latch, :din]
  port [:ex0_val_latch, :scout] => :ex0_val_latch_scout
  port [:ex0_val_latch, :dout] => :ex0_val_q

  instance :ex1_val_latch, TriRlmregP29
  port :vdd => [:ex1_val_latch, :vd]
  port :gnd => [:ex1_val_latch, :gd]
  port :clk => [:ex1_val_latch, :clk]
  port :rst => [:ex1_val_latch, :rst]
  port :ex1_val_latch_act => [:ex1_val_latch, :act]
  port :func_sl_force => [:ex1_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_val_latch, :thold_b]
  port :d_mode_dc => [:ex1_val_latch, :d_mode]
  port :sg_0 => [:ex1_val_latch, :sg]
  port :delay_lclkr_dc => [:ex1_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_val_latch, :mpw2_b]
  port :ex1_val_latch_scin => [:ex1_val_latch, :scin]
  port :ex0_val => [:ex1_val_latch, :din]
  port [:ex1_val_latch, :scout] => :ex1_val_latch_scout
  port [:ex1_val_latch, :dout] => :ex1_val_q

  instance :ex2_val_latch, TriRlmregP29
  port :vdd => [:ex2_val_latch, :vd]
  port :gnd => [:ex2_val_latch, :gd]
  port :clk => [:ex2_val_latch, :clk]
  port :rst => [:ex2_val_latch, :rst]
  port :ex2_val_latch_act => [:ex2_val_latch, :act]
  port :func_sl_force => [:ex2_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_val_latch, :thold_b]
  port :d_mode_dc => [:ex2_val_latch, :d_mode]
  port :sg_0 => [:ex2_val_latch, :sg]
  port :delay_lclkr_dc => [:ex2_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_val_latch, :mpw2_b]
  port :ex2_val_latch_scin => [:ex2_val_latch, :scin]
  port :ex1_val => [:ex2_val_latch, :din]
  port [:ex2_val_latch, :scout] => :ex2_val_latch_scout
  port [:ex2_val_latch, :dout] => :ex2_val_q

  instance :ex3_val_latch, TriRlmregP29
  port :vdd => [:ex3_val_latch, :vd]
  port :gnd => [:ex3_val_latch, :gd]
  port :clk => [:ex3_val_latch, :clk]
  port :rst => [:ex3_val_latch, :rst]
  port :ex3_val_latch_act => [:ex3_val_latch, :act]
  port :func_sl_force => [:ex3_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_val_latch, :thold_b]
  port :d_mode_dc => [:ex3_val_latch, :d_mode]
  port :sg_0 => [:ex3_val_latch, :sg]
  port :delay_lclkr_dc => [:ex3_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_val_latch, :mpw2_b]
  port :ex3_val_latch_scin => [:ex3_val_latch, :scin]
  port :ex2_val => [:ex3_val_latch, :din]
  port [:ex3_val_latch, :scout] => :ex3_val_latch_scout
  port [:ex3_val_latch, :dout] => :ex3_val_q

  instance :ex4_val_latch, TriRlmregP29
  port :vdd => [:ex4_val_latch, :vd]
  port :gnd => [:ex4_val_latch, :gd]
  port :clk => [:ex4_val_latch, :clk]
  port :rst => [:ex4_val_latch, :rst]
  port :ex4_val_latch_act => [:ex4_val_latch, :act]
  port :func_sl_force => [:ex4_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_val_latch, :thold_b]
  port :d_mode_dc => [:ex4_val_latch, :d_mode]
  port :sg_0 => [:ex4_val_latch, :sg]
  port :delay_lclkr_dc => [:ex4_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_val_latch, :mpw2_b]
  port :ex4_val_latch_scin => [:ex4_val_latch, :scin]
  port :ex3_val => [:ex4_val_latch, :din]
  port [:ex4_val_latch, :scout] => :ex4_val_latch_scout
  port [:ex4_val_latch, :dout] => :ex4_val_q

  instance :ex5_val_latch, TriRlmregP29
  port :vdd => [:ex5_val_latch, :vd]
  port :gnd => [:ex5_val_latch, :gd]
  port :clk => [:ex5_val_latch, :clk]
  port :rst => [:ex5_val_latch, :rst]
  port :ex5_val_latch_act => [:ex5_val_latch, :act]
  port :func_sl_force => [:ex5_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_val_latch, :thold_b]
  port :d_mode_dc => [:ex5_val_latch, :d_mode]
  port :sg_0 => [:ex5_val_latch, :sg]
  port :delay_lclkr_dc => [:ex5_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_val_latch, :mpw2_b]
  port :ex5_val_latch_scin => [:ex5_val_latch, :scin]
  port :ex4_val => [:ex5_val_latch, :din]
  port [:ex5_val_latch, :scout] => :ex5_val_latch_scout
  port [:ex5_val_latch, :dout] => :ex5_val_q

  instance :ex6_val_latch, TriRlmregP29
  port :vdd => [:ex6_val_latch, :vd]
  port :gnd => [:ex6_val_latch, :gd]
  port :clk => [:ex6_val_latch, :clk]
  port :rst => [:ex6_val_latch, :rst]
  port :ex6_val_latch_act => [:ex6_val_latch, :act]
  port :func_sl_force => [:ex6_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_val_latch, :thold_b]
  port :d_mode_dc => [:ex6_val_latch, :d_mode]
  port :sg_0 => [:ex6_val_latch, :sg]
  port :delay_lclkr_dc => [:ex6_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_val_latch, :mpw2_b]
  port :ex6_val_latch_scin => [:ex6_val_latch, :scin]
  port :ex5_val => [:ex6_val_latch, :din]
  port [:ex6_val_latch, :scout] => :ex6_val_latch_scout
  port [:ex6_val_latch, :dout] => :ex6_val_q

  instance :ex1_ord_val_latch, TriRlmregP29
  port :vdd => [:ex1_ord_val_latch, :vd]
  port :gnd => [:ex1_ord_val_latch, :gd]
  port :clk => [:ex1_ord_val_latch, :clk]
  port :rst => [:ex1_ord_val_latch, :rst]
  port :ex1_ord_val_latch_act => [:ex1_ord_val_latch, :act]
  port :func_sl_force => [:ex1_ord_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ord_val_latch, :thold_b]
  port :d_mode_dc => [:ex1_ord_val_latch, :d_mode]
  port :sg_0 => [:ex1_ord_val_latch, :sg]
  port :delay_lclkr_dc => [:ex1_ord_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_ord_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_ord_val_latch, :mpw2_b]
  port :ex1_ord_val_latch_scin => [:ex1_ord_val_latch, :scin]
  port :ex0_ord_val => [:ex1_ord_val_latch, :din]
  port [:ex1_ord_val_latch, :scout] => :ex1_ord_val_latch_scout
  port [:ex1_ord_val_latch, :dout] => :ex1_ord_val_q

  instance :ex2_ord_val_latch, TriRlmregP29
  port :vdd => [:ex2_ord_val_latch, :vd]
  port :gnd => [:ex2_ord_val_latch, :gd]
  port :clk => [:ex2_ord_val_latch, :clk]
  port :rst => [:ex2_ord_val_latch, :rst]
  port :ex2_ord_val_latch_act => [:ex2_ord_val_latch, :act]
  port :func_sl_force => [:ex2_ord_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_val_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_val_latch, :d_mode]
  port :sg_0 => [:ex2_ord_val_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_val_latch, :mpw2_b]
  port :ex2_ord_val_latch_scin => [:ex2_ord_val_latch, :scin]
  port :ex1_ord_val => [:ex2_ord_val_latch, :din]
  port [:ex2_ord_val_latch, :scout] => :ex2_ord_val_latch_scout
  port [:ex2_ord_val_latch, :dout] => :ex2_ord_val_q

  instance :ex3_ord_val_latch, TriRlmregP29
  port :vdd => [:ex3_ord_val_latch, :vd]
  port :gnd => [:ex3_ord_val_latch, :gd]
  port :clk => [:ex3_ord_val_latch, :clk]
  port :rst => [:ex3_ord_val_latch, :rst]
  port :ex3_ord_val_latch_act => [:ex3_ord_val_latch, :act]
  port :func_sl_force => [:ex3_ord_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_ord_val_latch, :thold_b]
  port :d_mode_dc => [:ex3_ord_val_latch, :d_mode]
  port :sg_0 => [:ex3_ord_val_latch, :sg]
  port :delay_lclkr_dc => [:ex3_ord_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ord_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ord_val_latch, :mpw2_b]
  port :ex3_ord_val_latch_scin => [:ex3_ord_val_latch, :scin]
  port :ex2_ord_val => [:ex3_ord_val_latch, :din]
  port [:ex3_ord_val_latch, :scout] => :ex3_ord_val_latch_scout
  port [:ex3_ord_val_latch, :dout] => :ex3_ord_val_q

  instance :ex4_ord_val_latch, TriRlmregP29
  port :vdd => [:ex4_ord_val_latch, :vd]
  port :gnd => [:ex4_ord_val_latch, :gd]
  port :clk => [:ex4_ord_val_latch, :clk]
  port :rst => [:ex4_ord_val_latch, :rst]
  port :ex4_ord_val_latch_act => [:ex4_ord_val_latch, :act]
  port :func_sl_force => [:ex4_ord_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_ord_val_latch, :thold_b]
  port :d_mode_dc => [:ex4_ord_val_latch, :d_mode]
  port :sg_0 => [:ex4_ord_val_latch, :sg]
  port :delay_lclkr_dc => [:ex4_ord_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ord_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ord_val_latch, :mpw2_b]
  port :ex4_ord_val_latch_scin => [:ex4_ord_val_latch, :scin]
  port :ex3_ord_val => [:ex4_ord_val_latch, :din]
  port [:ex4_ord_val_latch, :scout] => :ex4_ord_val_latch_scout
  port [:ex4_ord_val_latch, :dout] => :ex4_ord_val_q

  instance :spr_msr_cm_latch, TriRlmregP29
  port :vdd => [:spr_msr_cm_latch, :vd]
  port :gnd => [:spr_msr_cm_latch, :gd]
  port :clk => [:spr_msr_cm_latch, :clk]
  port :rst => [:spr_msr_cm_latch, :rst]
  port :spr_msr_cm_latch_act => [:spr_msr_cm_latch, :act]
  port :func_sl_force => [:spr_msr_cm_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_cm_latch, :thold_b]
  port :d_mode_dc => [:spr_msr_cm_latch, :d_mode]
  port :sg_0 => [:spr_msr_cm_latch, :sg]
  port :delay_lclkr_dc => [:spr_msr_cm_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_cm_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_cm_latch, :mpw2_b]
  port :spr_msr_cm_latch_scin => [:spr_msr_cm_latch, :scin]
  port :spr_msr_cm => [:spr_msr_cm_latch, :din]
  port [:spr_msr_cm_latch, :scout] => :spr_msr_cm_latch_scout
  port [:spr_msr_cm_latch, :dout] => :spr_msr_cm_q

  instance :spr_msr_gs_latch, TriRlmregP29
  port :vdd => [:spr_msr_gs_latch, :vd]
  port :gnd => [:spr_msr_gs_latch, :gd]
  port :clk => [:spr_msr_gs_latch, :clk]
  port :rst => [:spr_msr_gs_latch, :rst]
  port :spr_msr_gs_latch_act => [:spr_msr_gs_latch, :act]
  port :func_sl_force => [:spr_msr_gs_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_gs_latch, :thold_b]
  port :d_mode_dc => [:spr_msr_gs_latch, :d_mode]
  port :sg_0 => [:spr_msr_gs_latch, :sg]
  port :delay_lclkr_dc => [:spr_msr_gs_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_gs_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_gs_latch, :mpw2_b]
  port :spr_msr_gs_latch_scin => [:spr_msr_gs_latch, :scin]
  port :spr_msr_gs => [:spr_msr_gs_latch, :din]
  port [:spr_msr_gs_latch, :scout] => :spr_msr_gs_latch_scout
  port [:spr_msr_gs_latch, :dout] => :spr_msr_gs_q

  instance :spr_msr_pr_latch, TriRlmregP29
  port :vdd => [:spr_msr_pr_latch, :vd]
  port :gnd => [:spr_msr_pr_latch, :gd]
  port :clk => [:spr_msr_pr_latch, :clk]
  port :rst => [:spr_msr_pr_latch, :rst]
  port :spr_msr_pr_latch_act => [:spr_msr_pr_latch, :act]
  port :func_sl_force => [:spr_msr_pr_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_pr_latch, :thold_b]
  port :d_mode_dc => [:spr_msr_pr_latch, :d_mode]
  port :sg_0 => [:spr_msr_pr_latch, :sg]
  port :delay_lclkr_dc => [:spr_msr_pr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_pr_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_pr_latch, :mpw2_b]
  port :spr_msr_pr_latch_scin => [:spr_msr_pr_latch, :scin]
  port :spr_msr_pr => [:spr_msr_pr_latch, :din]
  port [:spr_msr_pr_latch, :scout] => :spr_msr_pr_latch_scout
  port [:spr_msr_pr_latch, :dout] => :spr_msr_pr_q

  instance :spr_epcr_dgtmi_latch, TriRlmregP29
  port :vdd => [:spr_epcr_dgtmi_latch, :vd]
  port :gnd => [:spr_epcr_dgtmi_latch, :gd]
  port :clk => [:spr_epcr_dgtmi_latch, :clk]
  port :rst => [:spr_epcr_dgtmi_latch, :rst]
  port :spr_epcr_dgtmi_latch_act => [:spr_epcr_dgtmi_latch, :act]
  port :func_sl_force => [:spr_epcr_dgtmi_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_epcr_dgtmi_latch, :thold_b]
  port :d_mode_dc => [:spr_epcr_dgtmi_latch, :d_mode]
  port :sg_0 => [:spr_epcr_dgtmi_latch, :sg]
  port :delay_lclkr_dc => [:spr_epcr_dgtmi_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_epcr_dgtmi_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_epcr_dgtmi_latch, :mpw2_b]
  port :spr_epcr_dgtmi_latch_scin => [:spr_epcr_dgtmi_latch, :scin]
  port :spr_epcr_dgtmi => [:spr_epcr_dgtmi_latch, :din]
  port [:spr_epcr_dgtmi_latch, :scout] => :spr_epcr_dgtmi_latch_scout
  port [:spr_epcr_dgtmi_latch, :dout] => :spr_epcr_dgtmi_q

  instance :spr_ccr2_notlb_latch, TriRlmlatchP
  port :vdd => [:spr_ccr2_notlb_latch, :vd]
  port :gnd => [:spr_ccr2_notlb_latch, :gd]
  port :clk => [:spr_ccr2_notlb_latch, :clk]
  port :rst => [:spr_ccr2_notlb_latch, :rst]
  port :spr_ccr2_notlb_latch_act => [:spr_ccr2_notlb_latch, :act]
  port :func_sl_force => [:spr_ccr2_notlb_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_notlb_latch, :thold_b]
  port :d_mode_dc => [:spr_ccr2_notlb_latch, :d_mode]
  port :sg_0 => [:spr_ccr2_notlb_latch, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_notlb_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_notlb_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_notlb_latch, :mpw2_b]
  port :spr_ccr2_notlb_latch_scin => [:spr_ccr2_notlb_latch, :scin]
  port :spr_ccr2_notlb => [:spr_ccr2_notlb_latch, :din]
  port [:spr_ccr2_notlb_latch, :scout] => :spr_ccr2_notlb_latch_scout
  port [:spr_ccr2_notlb_latch, :dout] => :spr_ccr2_notlb_q

  instance :ex4_br_val_latch, TriRlmregP29
  port :vdd => [:ex4_br_val_latch, :vd]
  port :gnd => [:ex4_br_val_latch, :gd]
  port :clk => [:ex4_br_val_latch, :clk]
  port :rst => [:ex4_br_val_latch, :rst]
  port :ex4_br_val_latch_act => [:ex4_br_val_latch, :act]
  port :func_sl_force => [:ex4_br_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_br_val_latch, :thold_b]
  port :d_mode_dc => [:ex4_br_val_latch, :d_mode]
  port :sg_0 => [:ex4_br_val_latch, :sg]
  port :delay_lclkr_dc => [:ex4_br_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_br_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_br_val_latch, :mpw2_b]
  port :ex4_br_val_latch_scin => [:ex4_br_val_latch, :scin]
  port :br_dec_ex3_execute_vld => [:ex4_br_val_latch, :din]
  port [:ex4_br_val_latch, :scout] => :ex4_br_val_latch_scout
  port [:ex4_br_val_latch, :dout] => :ex4_br_val_q

  instance :ex1_ord_latch, TriRlmlatchP
  port :vdd => [:ex1_ord_latch, :vd]
  port :gnd => [:ex1_ord_latch, :gd]
  port :clk => [:ex1_ord_latch, :clk]
  port :rst => [:ex1_ord_latch, :rst]
  port :ex1_ord_latch_act => [:ex1_ord_latch, :act]
  port :func_sl_force => [:ex1_ord_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ord_latch, :thold_b]
  port :d_mode_dc => [:ex1_ord_latch, :d_mode]
  port :sg_0 => [:ex1_ord_latch, :sg]
  port :delay_lclkr_dc => [:ex1_ord_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_ord_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_ord_latch, :mpw2_b]
  port :ex1_ord_latch_scin => [:ex1_ord_latch, :scin]
  port :ex0_ord => [:ex1_ord_latch, :din]
  port [:ex1_ord_latch, :scout] => :ex1_ord_latch_scout
  port [:ex1_ord_latch, :dout] => :ex1_ord_q

  instance :ex2_ord_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_latch, :vd]
  port :gnd => [:ex2_ord_latch, :gd]
  port :clk => [:ex2_ord_latch, :clk]
  port :rst => [:ex2_ord_latch, :rst]
  port :ex2_ord_latch_act => [:ex2_ord_latch, :act]
  port :func_sl_force => [:ex2_ord_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_latch, :d_mode]
  port :sg_0 => [:ex2_ord_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_latch, :mpw2_b]
  port :ex2_ord_latch_scin => [:ex2_ord_latch, :scin]
  port :ex1_ord_q => [:ex2_ord_latch, :din]
  port [:ex2_ord_latch, :scout] => :ex2_ord_latch_scout
  port [:ex2_ord_latch, :dout] => :ex2_ord_q

  instance :ex3_ord_latch, TriRlmlatchP
  port :vdd => [:ex3_ord_latch, :vd]
  port :gnd => [:ex3_ord_latch, :gd]
  port :clk => [:ex3_ord_latch, :clk]
  port :rst => [:ex3_ord_latch, :rst]
  port :ex3_ord_latch_act => [:ex3_ord_latch, :act]
  port :func_sl_force => [:ex3_ord_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_ord_latch, :thold_b]
  port :d_mode_dc => [:ex3_ord_latch, :d_mode]
  port :sg_0 => [:ex3_ord_latch, :sg]
  port :delay_lclkr_dc => [:ex3_ord_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ord_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ord_latch, :mpw2_b]
  port :ex3_ord_latch_scin => [:ex3_ord_latch, :scin]
  port :ex2_ord_q => [:ex3_ord_latch, :din]
  port [:ex3_ord_latch, :scout] => :ex3_ord_latch_scout
  port [:ex3_ord_latch, :dout] => :ex3_ord_q

  instance :ex2_t1_v_latch, TriRlmlatchP
  port :vdd => [:ex2_t1_v_latch, :vd]
  port :gnd => [:ex2_t1_v_latch, :gd]
  port :clk => [:ex2_t1_v_latch, :clk]
  port :rst => [:ex2_t1_v_latch, :rst]
  port :ex2_t1_v_latch_act => [:ex2_t1_v_latch, :act]
  port :func_sl_force => [:ex2_t1_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t1_v_latch, :thold_b]
  port :d_mode_dc => [:ex2_t1_v_latch, :d_mode]
  port :sg_0 => [:ex2_t1_v_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t1_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t1_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t1_v_latch, :mpw2_b]
  port :ex2_t1_v_latch_scin => [:ex2_t1_v_latch, :scin]
  port :ex1_t1_v_q => [:ex2_t1_v_latch, :din]
  port [:ex2_t1_v_latch, :scout] => :ex2_t1_v_latch_scout
  port [:ex2_t1_v_latch, :dout] => :ex2_t1_v_q

  instance :ex2_t2_v_latch, TriRlmlatchP
  port :vdd => [:ex2_t2_v_latch, :vd]
  port :gnd => [:ex2_t2_v_latch, :gd]
  port :clk => [:ex2_t2_v_latch, :clk]
  port :rst => [:ex2_t2_v_latch, :rst]
  port :ex2_t2_v_latch_act => [:ex2_t2_v_latch, :act]
  port :func_sl_force => [:ex2_t2_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t2_v_latch, :thold_b]
  port :d_mode_dc => [:ex2_t2_v_latch, :d_mode]
  port :sg_0 => [:ex2_t2_v_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t2_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t2_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t2_v_latch, :mpw2_b]
  port :ex2_t2_v_latch_scin => [:ex2_t2_v_latch, :scin]
  port :ex1_t2_v_q => [:ex2_t2_v_latch, :din]
  port [:ex2_t2_v_latch, :scout] => :ex2_t2_v_latch_scout
  port [:ex2_t2_v_latch, :dout] => :ex2_t2_v_q

  instance :ex2_t3_v_latch, TriRlmlatchP
  port :vdd => [:ex2_t3_v_latch, :vd]
  port :gnd => [:ex2_t3_v_latch, :gd]
  port :clk => [:ex2_t3_v_latch, :clk]
  port :rst => [:ex2_t3_v_latch, :rst]
  port :ex2_t3_v_latch_act => [:ex2_t3_v_latch, :act]
  port :func_sl_force => [:ex2_t3_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t3_v_latch, :thold_b]
  port :d_mode_dc => [:ex2_t3_v_latch, :d_mode]
  port :sg_0 => [:ex2_t3_v_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t3_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t3_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t3_v_latch, :mpw2_b]
  port :ex2_t3_v_latch_scin => [:ex2_t3_v_latch, :scin]
  port :ex1_t3_v_q => [:ex2_t3_v_latch, :din]
  port [:ex2_t3_v_latch, :scout] => :ex2_t3_v_latch_scout
  port [:ex2_t3_v_latch, :dout] => :ex2_t3_v_q

  instance :ex2_t1_t_latch, TriRlmregP22
  port :vdd => [:ex2_t1_t_latch, :vd]
  port :gnd => [:ex2_t1_t_latch, :gd]
  port :clk => [:ex2_t1_t_latch, :clk]
  port :rst => [:ex2_t1_t_latch, :rst]
  port :ex2_t1_t_latch_act => [:ex2_t1_t_latch, :act]
  port :func_sl_force => [:ex2_t1_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t1_t_latch, :thold_b]
  port :d_mode_dc => [:ex2_t1_t_latch, :d_mode]
  port :sg_0 => [:ex2_t1_t_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t1_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t1_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t1_t_latch, :mpw2_b]
  port :ex2_t1_t_latch_scin => [:ex2_t1_t_latch, :scin]
  port :ex1_t1_t_q => [:ex2_t1_t_latch, :din]
  port [:ex2_t1_t_latch, :scout] => :ex2_t1_t_latch_scout
  port [:ex2_t1_t_latch, :dout] => :ex2_t1_t_q

  instance :ex2_t2_t_latch, TriRlmregP22
  port :vdd => [:ex2_t2_t_latch, :vd]
  port :gnd => [:ex2_t2_t_latch, :gd]
  port :clk => [:ex2_t2_t_latch, :clk]
  port :rst => [:ex2_t2_t_latch, :rst]
  port :ex2_t2_t_latch_act => [:ex2_t2_t_latch, :act]
  port :func_sl_force => [:ex2_t2_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t2_t_latch, :thold_b]
  port :d_mode_dc => [:ex2_t2_t_latch, :d_mode]
  port :sg_0 => [:ex2_t2_t_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t2_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t2_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t2_t_latch, :mpw2_b]
  port :ex2_t2_t_latch_scin => [:ex2_t2_t_latch, :scin]
  port :ex1_t2_t_q => [:ex2_t2_t_latch, :din]
  port [:ex2_t2_t_latch, :scout] => :ex2_t2_t_latch_scout
  port [:ex2_t2_t_latch, :dout] => :ex2_t2_t_q

  instance :ex2_t3_t_latch, TriRlmregP22
  port :vdd => [:ex2_t3_t_latch, :vd]
  port :gnd => [:ex2_t3_t_latch, :gd]
  port :clk => [:ex2_t3_t_latch, :clk]
  port :rst => [:ex2_t3_t_latch, :rst]
  port :ex2_t3_t_latch_act => [:ex2_t3_t_latch, :act]
  port :func_sl_force => [:ex2_t3_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t3_t_latch, :thold_b]
  port :d_mode_dc => [:ex2_t3_t_latch, :d_mode]
  port :sg_0 => [:ex2_t3_t_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t3_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t3_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t3_t_latch, :mpw2_b]
  port :ex2_t3_t_latch_scin => [:ex2_t3_t_latch, :scin]
  port :ex1_t3_t_q => [:ex2_t3_t_latch, :din]
  port [:ex2_t3_t_latch, :scout] => :ex2_t3_t_latch_scout
  port [:ex2_t3_t_latch, :dout] => :ex2_t3_t_q

  instance :ex3_t1_v_latch, TriRlmlatchP
  port :vdd => [:ex3_t1_v_latch, :vd]
  port :gnd => [:ex3_t1_v_latch, :gd]
  port :clk => [:ex3_t1_v_latch, :clk]
  port :rst => [:ex3_t1_v_latch, :rst]
  port :ex3_t1_v_latch_act => [:ex3_t1_v_latch, :act]
  port :func_sl_force => [:ex3_t1_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t1_v_latch, :thold_b]
  port :d_mode_dc => [:ex3_t1_v_latch, :d_mode]
  port :sg_0 => [:ex3_t1_v_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t1_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t1_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t1_v_latch, :mpw2_b]
  port :ex3_t1_v_latch_scin => [:ex3_t1_v_latch, :scin]
  port :ex2_t1_v_q => [:ex3_t1_v_latch, :din]
  port [:ex3_t1_v_latch, :scout] => :ex3_t1_v_latch_scout
  port [:ex3_t1_v_latch, :dout] => :ex3_t1_v_q

  instance :ex3_t2_v_latch, TriRlmlatchP
  port :vdd => [:ex3_t2_v_latch, :vd]
  port :gnd => [:ex3_t2_v_latch, :gd]
  port :clk => [:ex3_t2_v_latch, :clk]
  port :rst => [:ex3_t2_v_latch, :rst]
  port :ex3_t2_v_latch_act => [:ex3_t2_v_latch, :act]
  port :func_sl_force => [:ex3_t2_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t2_v_latch, :thold_b]
  port :d_mode_dc => [:ex3_t2_v_latch, :d_mode]
  port :sg_0 => [:ex3_t2_v_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t2_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t2_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t2_v_latch, :mpw2_b]
  port :ex3_t2_v_latch_scin => [:ex3_t2_v_latch, :scin]
  port :ex2_t2_v_q => [:ex3_t2_v_latch, :din]
  port [:ex3_t2_v_latch, :scout] => :ex3_t2_v_latch_scout
  port [:ex3_t2_v_latch, :dout] => :ex3_t2_v_q

  instance :ex3_t3_v_latch, TriRlmlatchP
  port :vdd => [:ex3_t3_v_latch, :vd]
  port :gnd => [:ex3_t3_v_latch, :gd]
  port :clk => [:ex3_t3_v_latch, :clk]
  port :rst => [:ex3_t3_v_latch, :rst]
  port :ex3_t3_v_latch_act => [:ex3_t3_v_latch, :act]
  port :func_sl_force => [:ex3_t3_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t3_v_latch, :thold_b]
  port :d_mode_dc => [:ex3_t3_v_latch, :d_mode]
  port :sg_0 => [:ex3_t3_v_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t3_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t3_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t3_v_latch, :mpw2_b]
  port :ex3_t3_v_latch_scin => [:ex3_t3_v_latch, :scin]
  port :ex2_t3_v_q => [:ex3_t3_v_latch, :din]
  port [:ex3_t3_v_latch, :scout] => :ex3_t3_v_latch_scout
  port [:ex3_t3_v_latch, :dout] => :ex3_t3_v_q

  instance :ex3_t1_t_latch, TriRlmregP22
  port :vdd => [:ex3_t1_t_latch, :vd]
  port :gnd => [:ex3_t1_t_latch, :gd]
  port :clk => [:ex3_t1_t_latch, :clk]
  port :rst => [:ex3_t1_t_latch, :rst]
  port :ex3_t1_t_latch_act => [:ex3_t1_t_latch, :act]
  port :func_sl_force => [:ex3_t1_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t1_t_latch, :thold_b]
  port :d_mode_dc => [:ex3_t1_t_latch, :d_mode]
  port :sg_0 => [:ex3_t1_t_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t1_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t1_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t1_t_latch, :mpw2_b]
  port :ex3_t1_t_latch_scin => [:ex3_t1_t_latch, :scin]
  port :ex2_t1_t_q => [:ex3_t1_t_latch, :din]
  port [:ex3_t1_t_latch, :scout] => :ex3_t1_t_latch_scout
  port [:ex3_t1_t_latch, :dout] => :ex3_t1_t_q

  instance :ex3_t2_t_latch, TriRlmregP22
  port :vdd => [:ex3_t2_t_latch, :vd]
  port :gnd => [:ex3_t2_t_latch, :gd]
  port :clk => [:ex3_t2_t_latch, :clk]
  port :rst => [:ex3_t2_t_latch, :rst]
  port :ex3_t2_t_latch_act => [:ex3_t2_t_latch, :act]
  port :func_sl_force => [:ex3_t2_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t2_t_latch, :thold_b]
  port :d_mode_dc => [:ex3_t2_t_latch, :d_mode]
  port :sg_0 => [:ex3_t2_t_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t2_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t2_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t2_t_latch, :mpw2_b]
  port :ex3_t2_t_latch_scin => [:ex3_t2_t_latch, :scin]
  port :ex2_t2_t_q => [:ex3_t2_t_latch, :din]
  port [:ex3_t2_t_latch, :scout] => :ex3_t2_t_latch_scout
  port [:ex3_t2_t_latch, :dout] => :ex3_t2_t_q

  instance :ex3_t3_t_latch, TriRlmregP22
  port :vdd => [:ex3_t3_t_latch, :vd]
  port :gnd => [:ex3_t3_t_latch, :gd]
  port :clk => [:ex3_t3_t_latch, :clk]
  port :rst => [:ex3_t3_t_latch, :rst]
  port :ex3_t3_t_latch_act => [:ex3_t3_t_latch, :act]
  port :func_sl_force => [:ex3_t3_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t3_t_latch, :thold_b]
  port :d_mode_dc => [:ex3_t3_t_latch, :d_mode]
  port :sg_0 => [:ex3_t3_t_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t3_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t3_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t3_t_latch, :mpw2_b]
  port :ex3_t3_t_latch_scin => [:ex3_t3_t_latch, :scin]
  port :ex2_t3_t_q => [:ex3_t3_t_latch, :din]
  port [:ex3_t3_t_latch, :scout] => :ex3_t3_t_latch_scout
  port [:ex3_t3_t_latch, :dout] => :ex3_t3_t_q

  instance :ex4_t1_v_latch, TriRlmlatchP
  port :vdd => [:ex4_t1_v_latch, :vd]
  port :gnd => [:ex4_t1_v_latch, :gd]
  port :clk => [:ex4_t1_v_latch, :clk]
  port :rst => [:ex4_t1_v_latch, :rst]
  port :ex4_t1_v_latch_act => [:ex4_t1_v_latch, :act]
  port :func_sl_force => [:ex4_t1_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t1_v_latch, :thold_b]
  port :d_mode_dc => [:ex4_t1_v_latch, :d_mode]
  port :sg_0 => [:ex4_t1_v_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t1_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t1_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t1_v_latch, :mpw2_b]
  port :ex4_t1_v_latch_scin => [:ex4_t1_v_latch, :scin]
  port :ex3_t1_v_q => [:ex4_t1_v_latch, :din]
  port [:ex4_t1_v_latch, :scout] => :ex4_t1_v_latch_scout
  port [:ex4_t1_v_latch, :dout] => :ex4_t1_v_q

  instance :ex4_t2_v_latch, TriRlmlatchP
  port :vdd => [:ex4_t2_v_latch, :vd]
  port :gnd => [:ex4_t2_v_latch, :gd]
  port :clk => [:ex4_t2_v_latch, :clk]
  port :rst => [:ex4_t2_v_latch, :rst]
  port :ex4_t2_v_latch_act => [:ex4_t2_v_latch, :act]
  port :func_sl_force => [:ex4_t2_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t2_v_latch, :thold_b]
  port :d_mode_dc => [:ex4_t2_v_latch, :d_mode]
  port :sg_0 => [:ex4_t2_v_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t2_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t2_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t2_v_latch, :mpw2_b]
  port :ex4_t2_v_latch_scin => [:ex4_t2_v_latch, :scin]
  port :ex3_t2_v_q => [:ex4_t2_v_latch, :din]
  port [:ex4_t2_v_latch, :scout] => :ex4_t2_v_latch_scout
  port [:ex4_t2_v_latch, :dout] => :ex4_t2_v_q

  instance :ex4_t3_v_latch, TriRlmlatchP
  port :vdd => [:ex4_t3_v_latch, :vd]
  port :gnd => [:ex4_t3_v_latch, :gd]
  port :clk => [:ex4_t3_v_latch, :clk]
  port :rst => [:ex4_t3_v_latch, :rst]
  port :ex4_t3_v_latch_act => [:ex4_t3_v_latch, :act]
  port :func_sl_force => [:ex4_t3_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t3_v_latch, :thold_b]
  port :d_mode_dc => [:ex4_t3_v_latch, :d_mode]
  port :sg_0 => [:ex4_t3_v_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t3_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t3_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t3_v_latch, :mpw2_b]
  port :ex4_t3_v_latch_scin => [:ex4_t3_v_latch, :scin]
  port :ex3_t3_v_q => [:ex4_t3_v_latch, :din]
  port [:ex4_t3_v_latch, :scout] => :ex4_t3_v_latch_scout
  port [:ex4_t3_v_latch, :dout] => :ex4_t3_v_q

  instance :ex4_t1_t_latch, TriRlmregP22
  port :vdd => [:ex4_t1_t_latch, :vd]
  port :gnd => [:ex4_t1_t_latch, :gd]
  port :clk => [:ex4_t1_t_latch, :clk]
  port :rst => [:ex4_t1_t_latch, :rst]
  port :ex4_t1_t_latch_act => [:ex4_t1_t_latch, :act]
  port :func_sl_force => [:ex4_t1_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t1_t_latch, :thold_b]
  port :d_mode_dc => [:ex4_t1_t_latch, :d_mode]
  port :sg_0 => [:ex4_t1_t_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t1_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t1_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t1_t_latch, :mpw2_b]
  port :ex4_t1_t_latch_scin => [:ex4_t1_t_latch, :scin]
  port :ex3_t1_t_q => [:ex4_t1_t_latch, :din]
  port [:ex4_t1_t_latch, :scout] => :ex4_t1_t_latch_scout
  port [:ex4_t1_t_latch, :dout] => :ex4_t1_t_q

  instance :ex4_t2_t_latch, TriRlmregP22
  port :vdd => [:ex4_t2_t_latch, :vd]
  port :gnd => [:ex4_t2_t_latch, :gd]
  port :clk => [:ex4_t2_t_latch, :clk]
  port :rst => [:ex4_t2_t_latch, :rst]
  port :ex4_t2_t_latch_act => [:ex4_t2_t_latch, :act]
  port :func_sl_force => [:ex4_t2_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t2_t_latch, :thold_b]
  port :d_mode_dc => [:ex4_t2_t_latch, :d_mode]
  port :sg_0 => [:ex4_t2_t_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t2_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t2_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t2_t_latch, :mpw2_b]
  port :ex4_t2_t_latch_scin => [:ex4_t2_t_latch, :scin]
  port :ex3_t2_t_q => [:ex4_t2_t_latch, :din]
  port [:ex4_t2_t_latch, :scout] => :ex4_t2_t_latch_scout
  port [:ex4_t2_t_latch, :dout] => :ex4_t2_t_q

  instance :ex4_t3_t_latch, TriRlmregP22
  port :vdd => [:ex4_t3_t_latch, :vd]
  port :gnd => [:ex4_t3_t_latch, :gd]
  port :clk => [:ex4_t3_t_latch, :clk]
  port :rst => [:ex4_t3_t_latch, :rst]
  port :ex4_t3_t_latch_act => [:ex4_t3_t_latch, :act]
  port :func_sl_force => [:ex4_t3_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t3_t_latch, :thold_b]
  port :d_mode_dc => [:ex4_t3_t_latch, :d_mode]
  port :sg_0 => [:ex4_t3_t_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t3_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t3_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t3_t_latch, :mpw2_b]
  port :ex4_t3_t_latch_scin => [:ex4_t3_t_latch, :scin]
  port :ex3_t3_t_q => [:ex4_t3_t_latch, :din]
  port [:ex4_t3_t_latch, :scout] => :ex4_t3_t_latch_scout
  port [:ex4_t3_t_latch, :dout] => :ex4_t3_t_q

  instance :ex4_t1_p_latch, TriRlmregP3
  port :vdd => [:ex4_t1_p_latch, :vd]
  port :gnd => [:ex4_t1_p_latch, :gd]
  port :clk => [:ex4_t1_p_latch, :clk]
  port :rst => [:ex4_t1_p_latch, :rst]
  port :ex4_t1_p_latch_act => [:ex4_t1_p_latch, :act]
  port :func_sl_force => [:ex4_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex4_t1_p_latch, :d_mode]
  port :sg_0 => [:ex4_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t1_p_latch, :mpw2_b]
  port :ex4_t1_p_latch_scin => [:ex4_t1_p_latch, :scin]
  port :ex3_t1_p_q => [:ex4_t1_p_latch, :din]
  port [:ex4_t1_p_latch, :scout] => :ex4_t1_p_latch_scout
  port [:ex4_t1_p_latch, :dout] => :ex4_t1_p_q

  instance :ex4_t2_p_latch, TriRlmregP151
  port :vdd => [:ex4_t2_p_latch, :vd]
  port :gnd => [:ex4_t2_p_latch, :gd]
  port :clk => [:ex4_t2_p_latch, :clk]
  port :rst => [:ex4_t2_p_latch, :rst]
  port :ex4_t2_p_latch_act => [:ex4_t2_p_latch, :act]
  port :func_sl_force => [:ex4_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex4_t2_p_latch, :d_mode]
  port :sg_0 => [:ex4_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t2_p_latch, :mpw2_b]
  port :ex4_t2_p_latch_scin => [:ex4_t2_p_latch, :scin]
  port :ex3_t2_p_q => [:ex4_t2_p_latch, :din]
  port [:ex4_t2_p_latch, :scout] => :ex4_t2_p_latch_scout
  port [:ex4_t2_p_latch, :dout] => :ex4_t2_p_q

  instance :ex4_t3_p_latch, TriRlmregP150
  port :vdd => [:ex4_t3_p_latch, :vd]
  port :gnd => [:ex4_t3_p_latch, :gd]
  port :clk => [:ex4_t3_p_latch, :clk]
  port :rst => [:ex4_t3_p_latch, :rst]
  port :ex4_t3_p_latch_act => [:ex4_t3_p_latch, :act]
  port :func_sl_force => [:ex4_t3_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t3_p_latch, :thold_b]
  port :d_mode_dc => [:ex4_t3_p_latch, :d_mode]
  port :sg_0 => [:ex4_t3_p_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t3_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t3_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t3_p_latch, :mpw2_b]
  port :ex4_t3_p_latch_scin => [:ex4_t3_p_latch, :scin]
  port :ex3_t3_p_q => [:ex4_t3_p_latch, :din]
  port [:ex4_t3_p_latch, :scout] => :ex4_t3_p_latch_scout
  port [:ex4_t3_p_latch, :dout] => :ex4_t3_p_q

  instance :ex5_t1_v_latch, TriRlmlatchP
  port :vdd => [:ex5_t1_v_latch, :vd]
  port :gnd => [:ex5_t1_v_latch, :gd]
  port :clk => [:ex5_t1_v_latch, :clk]
  port :rst => [:ex5_t1_v_latch, :rst]
  port :ex5_t1_v_latch_act => [:ex5_t1_v_latch, :act]
  port :func_sl_force => [:ex5_t1_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t1_v_latch, :thold_b]
  port :d_mode_dc => [:ex5_t1_v_latch, :d_mode]
  port :sg_0 => [:ex5_t1_v_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t1_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t1_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t1_v_latch, :mpw2_b]
  port :ex5_t1_v_latch_scin => [:ex5_t1_v_latch, :scin]
  port :ex4_t1_v_q => [:ex5_t1_v_latch, :din]
  port [:ex5_t1_v_latch, :scout] => :ex5_t1_v_latch_scout
  port [:ex5_t1_v_latch, :dout] => :ex5_t1_v_q

  instance :ex5_t2_v_latch, TriRlmlatchP
  port :vdd => [:ex5_t2_v_latch, :vd]
  port :gnd => [:ex5_t2_v_latch, :gd]
  port :clk => [:ex5_t2_v_latch, :clk]
  port :rst => [:ex5_t2_v_latch, :rst]
  port :ex5_t2_v_latch_act => [:ex5_t2_v_latch, :act]
  port :func_sl_force => [:ex5_t2_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t2_v_latch, :thold_b]
  port :d_mode_dc => [:ex5_t2_v_latch, :d_mode]
  port :sg_0 => [:ex5_t2_v_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t2_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t2_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t2_v_latch, :mpw2_b]
  port :ex5_t2_v_latch_scin => [:ex5_t2_v_latch, :scin]
  port :ex4_t2_v_q => [:ex5_t2_v_latch, :din]
  port [:ex5_t2_v_latch, :scout] => :ex5_t2_v_latch_scout
  port [:ex5_t2_v_latch, :dout] => :ex5_t2_v_q

  instance :ex5_t3_v_latch, TriRlmlatchP
  port :vdd => [:ex5_t3_v_latch, :vd]
  port :gnd => [:ex5_t3_v_latch, :gd]
  port :clk => [:ex5_t3_v_latch, :clk]
  port :rst => [:ex5_t3_v_latch, :rst]
  port :ex5_t3_v_latch_act => [:ex5_t3_v_latch, :act]
  port :func_sl_force => [:ex5_t3_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t3_v_latch, :thold_b]
  port :d_mode_dc => [:ex5_t3_v_latch, :d_mode]
  port :sg_0 => [:ex5_t3_v_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t3_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t3_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t3_v_latch, :mpw2_b]
  port :ex5_t3_v_latch_scin => [:ex5_t3_v_latch, :scin]
  port :ex4_t3_v_q => [:ex5_t3_v_latch, :din]
  port [:ex5_t3_v_latch, :scout] => :ex5_t3_v_latch_scout
  port [:ex5_t3_v_latch, :dout] => :ex5_t3_v_q

  instance :ex5_t1_t_latch, TriRlmregP22
  port :vdd => [:ex5_t1_t_latch, :vd]
  port :gnd => [:ex5_t1_t_latch, :gd]
  port :clk => [:ex5_t1_t_latch, :clk]
  port :rst => [:ex5_t1_t_latch, :rst]
  port :ex5_t1_t_latch_act => [:ex5_t1_t_latch, :act]
  port :func_sl_force => [:ex5_t1_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t1_t_latch, :thold_b]
  port :d_mode_dc => [:ex5_t1_t_latch, :d_mode]
  port :sg_0 => [:ex5_t1_t_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t1_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t1_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t1_t_latch, :mpw2_b]
  port :ex5_t1_t_latch_scin => [:ex5_t1_t_latch, :scin]
  port :ex4_t1_t_q => [:ex5_t1_t_latch, :din]
  port [:ex5_t1_t_latch, :scout] => :ex5_t1_t_latch_scout
  port [:ex5_t1_t_latch, :dout] => :ex5_t1_t_q

  instance :ex5_t2_t_latch, TriRlmregP22
  port :vdd => [:ex5_t2_t_latch, :vd]
  port :gnd => [:ex5_t2_t_latch, :gd]
  port :clk => [:ex5_t2_t_latch, :clk]
  port :rst => [:ex5_t2_t_latch, :rst]
  port :ex5_t2_t_latch_act => [:ex5_t2_t_latch, :act]
  port :func_sl_force => [:ex5_t2_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t2_t_latch, :thold_b]
  port :d_mode_dc => [:ex5_t2_t_latch, :d_mode]
  port :sg_0 => [:ex5_t2_t_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t2_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t2_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t2_t_latch, :mpw2_b]
  port :ex5_t2_t_latch_scin => [:ex5_t2_t_latch, :scin]
  port :ex4_t2_t_q => [:ex5_t2_t_latch, :din]
  port [:ex5_t2_t_latch, :scout] => :ex5_t2_t_latch_scout
  port [:ex5_t2_t_latch, :dout] => :ex5_t2_t_q

  instance :ex5_t3_t_latch, TriRlmregP22
  port :vdd => [:ex5_t3_t_latch, :vd]
  port :gnd => [:ex5_t3_t_latch, :gd]
  port :clk => [:ex5_t3_t_latch, :clk]
  port :rst => [:ex5_t3_t_latch, :rst]
  port :ex5_t3_t_latch_act => [:ex5_t3_t_latch, :act]
  port :func_sl_force => [:ex5_t3_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t3_t_latch, :thold_b]
  port :d_mode_dc => [:ex5_t3_t_latch, :d_mode]
  port :sg_0 => [:ex5_t3_t_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t3_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t3_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t3_t_latch, :mpw2_b]
  port :ex5_t3_t_latch_scin => [:ex5_t3_t_latch, :scin]
  port :ex4_t3_t_q => [:ex5_t3_t_latch, :din]
  port [:ex5_t3_t_latch, :scout] => :ex5_t3_t_latch_scout
  port [:ex5_t3_t_latch, :dout] => :ex5_t3_t_q

  instance :ex5_t1_p_latch, TriRlmregP3
  port :vdd => [:ex5_t1_p_latch, :vd]
  port :gnd => [:ex5_t1_p_latch, :gd]
  port :clk => [:ex5_t1_p_latch, :clk]
  port :rst => [:ex5_t1_p_latch, :rst]
  port :ex5_t1_p_latch_act => [:ex5_t1_p_latch, :act]
  port :func_sl_force => [:ex5_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex5_t1_p_latch, :d_mode]
  port :sg_0 => [:ex5_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t1_p_latch, :mpw2_b]
  port :ex5_t1_p_latch_scin => [:ex5_t1_p_latch, :scin]
  port :ex4_t1_p_q => [:ex5_t1_p_latch, :din]
  port [:ex5_t1_p_latch, :scout] => :ex5_t1_p_latch_scout
  port [:ex5_t1_p_latch, :dout] => :ex5_t1_p_q

  instance :ex5_t2_p_latch, TriRlmregP151
  port :vdd => [:ex5_t2_p_latch, :vd]
  port :gnd => [:ex5_t2_p_latch, :gd]
  port :clk => [:ex5_t2_p_latch, :clk]
  port :rst => [:ex5_t2_p_latch, :rst]
  port :ex5_t2_p_latch_act => [:ex5_t2_p_latch, :act]
  port :func_sl_force => [:ex5_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex5_t2_p_latch, :d_mode]
  port :sg_0 => [:ex5_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t2_p_latch, :mpw2_b]
  port :ex5_t2_p_latch_scin => [:ex5_t2_p_latch, :scin]
  port :ex4_t2_p_q => [:ex5_t2_p_latch, :din]
  port [:ex5_t2_p_latch, :scout] => :ex5_t2_p_latch_scout
  port [:ex5_t2_p_latch, :dout] => :ex5_t2_p_q

  instance :ex5_t3_p_latch, TriRlmregP150
  port :vdd => [:ex5_t3_p_latch, :vd]
  port :gnd => [:ex5_t3_p_latch, :gd]
  port :clk => [:ex5_t3_p_latch, :clk]
  port :rst => [:ex5_t3_p_latch, :rst]
  port :ex5_t3_p_latch_act => [:ex5_t3_p_latch, :act]
  port :func_sl_force => [:ex5_t3_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t3_p_latch, :thold_b]
  port :d_mode_dc => [:ex5_t3_p_latch, :d_mode]
  port :sg_0 => [:ex5_t3_p_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t3_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t3_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t3_p_latch, :mpw2_b]
  port :ex5_t3_p_latch_scin => [:ex5_t3_p_latch, :scin]
  port :ex4_t3_p_q => [:ex5_t3_p_latch, :din]
  port [:ex5_t3_p_latch, :scout] => :ex5_t3_p_latch_scout
  port [:ex5_t3_p_latch, :dout] => :ex5_t3_p_q

  instance :ex5_ord_t1_v_latch, TriRlmlatchP
  port :vdd => [:ex5_ord_t1_v_latch, :vd]
  port :gnd => [:ex5_ord_t1_v_latch, :gd]
  port :clk => [:ex5_ord_t1_v_latch, :clk]
  port :rst => [:ex5_ord_t1_v_latch, :rst]
  port :ex4_ord_act => [:ex5_ord_t1_v_latch, :act]
  port :func_sl_force => [:ex5_ord_t1_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_t1_v_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_t1_v_latch, :d_mode]
  port :sg_0 => [:ex5_ord_t1_v_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_t1_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_t1_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_t1_v_latch, :mpw2_b]
  port :ex5_ord_t1_v_latch_scin => [:ex5_ord_t1_v_latch, :scin]
  port :ex4_t1_v_q => [:ex5_ord_t1_v_latch, :din]
  port [:ex5_ord_t1_v_latch, :scout] => :ex5_ord_t1_v_latch_scout
  port [:ex5_ord_t1_v_latch, :dout] => :ex5_ord_t1_v_q

  instance :ex5_ord_t2_v_latch, TriRlmlatchP
  port :vdd => [:ex5_ord_t2_v_latch, :vd]
  port :gnd => [:ex5_ord_t2_v_latch, :gd]
  port :clk => [:ex5_ord_t2_v_latch, :clk]
  port :rst => [:ex5_ord_t2_v_latch, :rst]
  port :ex4_ord_act => [:ex5_ord_t2_v_latch, :act]
  port :func_sl_force => [:ex5_ord_t2_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_t2_v_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_t2_v_latch, :d_mode]
  port :sg_0 => [:ex5_ord_t2_v_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_t2_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_t2_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_t2_v_latch, :mpw2_b]
  port :ex5_ord_t2_v_latch_scin => [:ex5_ord_t2_v_latch, :scin]
  port :ex4_t2_v_q => [:ex5_ord_t2_v_latch, :din]
  port [:ex5_ord_t2_v_latch, :scout] => :ex5_ord_t2_v_latch_scout
  port [:ex5_ord_t2_v_latch, :dout] => :ex5_ord_t2_v_q

  instance :ex5_ord_t3_v_latch, TriRlmlatchP
  port :vdd => [:ex5_ord_t3_v_latch, :vd]
  port :gnd => [:ex5_ord_t3_v_latch, :gd]
  port :clk => [:ex5_ord_t3_v_latch, :clk]
  port :rst => [:ex5_ord_t3_v_latch, :rst]
  port :ex4_ord_act => [:ex5_ord_t3_v_latch, :act]
  port :func_sl_force => [:ex5_ord_t3_v_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_t3_v_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_t3_v_latch, :d_mode]
  port :sg_0 => [:ex5_ord_t3_v_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_t3_v_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_t3_v_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_t3_v_latch, :mpw2_b]
  port :ex5_ord_t3_v_latch_scin => [:ex5_ord_t3_v_latch, :scin]
  port :ex4_t3_v_q => [:ex5_ord_t3_v_latch, :din]
  port [:ex5_ord_t3_v_latch, :scout] => :ex5_ord_t3_v_latch_scout
  port [:ex5_ord_t3_v_latch, :dout] => :ex5_ord_t3_v_q

  instance :ex5_ord_t1_t_latch, TriRlmregP22
  port :vdd => [:ex5_ord_t1_t_latch, :vd]
  port :gnd => [:ex5_ord_t1_t_latch, :gd]
  port :clk => [:ex5_ord_t1_t_latch, :clk]
  port :rst => [:ex5_ord_t1_t_latch, :rst]
  port :ex4_ord_act => [:ex5_ord_t1_t_latch, :act]
  port :func_sl_force => [:ex5_ord_t1_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_t1_t_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_t1_t_latch, :d_mode]
  port :sg_0 => [:ex5_ord_t1_t_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_t1_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_t1_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_t1_t_latch, :mpw2_b]
  port :ex5_ord_t1_t_latch_scin => [:ex5_ord_t1_t_latch, :scin]
  port :ex4_t1_t_q => [:ex5_ord_t1_t_latch, :din]
  port [:ex5_ord_t1_t_latch, :scout] => :ex5_ord_t1_t_latch_scout
  port [:ex5_ord_t1_t_latch, :dout] => :ex5_ord_t1_t_q

  instance :ex5_ord_t2_t_latch, TriRlmregP22
  port :vdd => [:ex5_ord_t2_t_latch, :vd]
  port :gnd => [:ex5_ord_t2_t_latch, :gd]
  port :clk => [:ex5_ord_t2_t_latch, :clk]
  port :rst => [:ex5_ord_t2_t_latch, :rst]
  port :ex4_ord_act => [:ex5_ord_t2_t_latch, :act]
  port :func_sl_force => [:ex5_ord_t2_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_t2_t_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_t2_t_latch, :d_mode]
  port :sg_0 => [:ex5_ord_t2_t_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_t2_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_t2_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_t2_t_latch, :mpw2_b]
  port :ex5_ord_t2_t_latch_scin => [:ex5_ord_t2_t_latch, :scin]
  port :ex4_t2_t_q => [:ex5_ord_t2_t_latch, :din]
  port [:ex5_ord_t2_t_latch, :scout] => :ex5_ord_t2_t_latch_scout
  port [:ex5_ord_t2_t_latch, :dout] => :ex5_ord_t2_t_q

  instance :ex5_ord_t3_t_latch, TriRlmregP22
  port :vdd => [:ex5_ord_t3_t_latch, :vd]
  port :gnd => [:ex5_ord_t3_t_latch, :gd]
  port :clk => [:ex5_ord_t3_t_latch, :clk]
  port :rst => [:ex5_ord_t3_t_latch, :rst]
  port :ex4_ord_act => [:ex5_ord_t3_t_latch, :act]
  port :func_sl_force => [:ex5_ord_t3_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_t3_t_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_t3_t_latch, :d_mode]
  port :sg_0 => [:ex5_ord_t3_t_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_t3_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_t3_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_t3_t_latch, :mpw2_b]
  port :ex5_ord_t3_t_latch_scin => [:ex5_ord_t3_t_latch, :scin]
  port :ex4_t3_t_q => [:ex5_ord_t3_t_latch, :din]
  port [:ex5_ord_t3_t_latch, :scout] => :ex5_ord_t3_t_latch_scout
  port [:ex5_ord_t3_t_latch, :dout] => :ex5_ord_t3_t_q

  instance :ex5_ord_t1_p_latch, TriRlmregP3
  port :vdd => [:ex5_ord_t1_p_latch, :vd]
  port :gnd => [:ex5_ord_t1_p_latch, :gd]
  port :clk => [:ex5_ord_t1_p_latch, :clk]
  port :rst => [:ex5_ord_t1_p_latch, :rst]
  port :ex4_ord_act => [:ex5_ord_t1_p_latch, :act]
  port :func_sl_force => [:ex5_ord_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_t1_p_latch, :d_mode]
  port :sg_0 => [:ex5_ord_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_t1_p_latch, :mpw2_b]
  port :ex5_ord_t1_p_latch_scin => [:ex5_ord_t1_p_latch, :scin]
  port :ex4_t1_p_q => [:ex5_ord_t1_p_latch, :din]
  port [:ex5_ord_t1_p_latch, :scout] => :ex5_ord_t1_p_latch_scout
  port [:ex5_ord_t1_p_latch, :dout] => :ex5_ord_t1_p_q

  instance :ex5_ord_t2_p_latch, TriRlmregP151
  port :vdd => [:ex5_ord_t2_p_latch, :vd]
  port :gnd => [:ex5_ord_t2_p_latch, :gd]
  port :clk => [:ex5_ord_t2_p_latch, :clk]
  port :rst => [:ex5_ord_t2_p_latch, :rst]
  port :ex4_ord_act => [:ex5_ord_t2_p_latch, :act]
  port :func_sl_force => [:ex5_ord_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_t2_p_latch, :d_mode]
  port :sg_0 => [:ex5_ord_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_t2_p_latch, :mpw2_b]
  port :ex5_ord_t2_p_latch_scin => [:ex5_ord_t2_p_latch, :scin]
  port :ex4_t2_p_q => [:ex5_ord_t2_p_latch, :din]
  port [:ex5_ord_t2_p_latch, :scout] => :ex5_ord_t2_p_latch_scout
  port [:ex5_ord_t2_p_latch, :dout] => :ex5_ord_t2_p_q

  instance :ex5_ord_t3_p_latch, TriRlmregP150
  port :vdd => [:ex5_ord_t3_p_latch, :vd]
  port :gnd => [:ex5_ord_t3_p_latch, :gd]
  port :clk => [:ex5_ord_t3_p_latch, :clk]
  port :rst => [:ex5_ord_t3_p_latch, :rst]
  port :ex4_ord_act => [:ex5_ord_t3_p_latch, :act]
  port :func_sl_force => [:ex5_ord_t3_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_t3_p_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_t3_p_latch, :d_mode]
  port :sg_0 => [:ex5_ord_t3_p_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_t3_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_t3_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_t3_p_latch, :mpw2_b]
  port :ex5_ord_t3_p_latch_scin => [:ex5_ord_t3_p_latch, :scin]
  port :ex4_t3_p_q => [:ex5_ord_t3_p_latch, :din]
  port [:ex5_ord_t3_p_latch, :scout] => :ex5_ord_t3_p_latch_scout
  port [:ex5_ord_t3_p_latch, :dout] => :ex5_ord_t3_p_q

  instance :ex6_gpr_we_latch, TriRlmlatchP
  port :vdd => [:ex6_gpr_we_latch, :vd]
  port :gnd => [:ex6_gpr_we_latch, :gd]
  port :clk => [:ex6_gpr_we_latch, :clk]
  port :rst => [:ex6_gpr_we_latch, :rst]
  port :ex6_gpr_we_latch_act => [:ex6_gpr_we_latch, :act]
  port :func_sl_force => [:ex6_gpr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_gpr_we_latch, :thold_b]
  port :d_mode_dc => [:ex6_gpr_we_latch, :d_mode]
  port :sg_0 => [:ex6_gpr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex6_gpr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_gpr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_gpr_we_latch, :mpw2_b]
  port :ex6_gpr_we_latch_scin => [:ex6_gpr_we_latch, :scin]
  port :ex5_gpr_we => [:ex6_gpr_we_latch, :din]
  port [:ex6_gpr_we_latch, :scout] => :ex6_gpr_we_latch_scout
  port [:ex6_gpr_we_latch, :dout] => :ex6_gpr_we_q

  instance :ex6_xer_we_latch, TriRlmlatchP
  port :vdd => [:ex6_xer_we_latch, :vd]
  port :gnd => [:ex6_xer_we_latch, :gd]
  port :clk => [:ex6_xer_we_latch, :clk]
  port :rst => [:ex6_xer_we_latch, :rst]
  port :ex6_xer_we_latch_act => [:ex6_xer_we_latch, :act]
  port :func_sl_force => [:ex6_xer_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_xer_we_latch, :thold_b]
  port :d_mode_dc => [:ex6_xer_we_latch, :d_mode]
  port :sg_0 => [:ex6_xer_we_latch, :sg]
  port :delay_lclkr_dc => [:ex6_xer_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_xer_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_xer_we_latch, :mpw2_b]
  port :ex6_xer_we_latch_scin => [:ex6_xer_we_latch, :scin]
  port :ex5_xer_we => [:ex6_xer_we_latch, :din]
  port [:ex6_xer_we_latch, :scout] => :ex6_xer_we_latch_scout
  port [:ex6_xer_we_latch, :dout] => :ex6_xer_we_q

  instance :ex6_cr_we_latch, TriRlmlatchP
  port :vdd => [:ex6_cr_we_latch, :vd]
  port :gnd => [:ex6_cr_we_latch, :gd]
  port :clk => [:ex6_cr_we_latch, :clk]
  port :rst => [:ex6_cr_we_latch, :rst]
  port :ex6_cr_we_latch_act => [:ex6_cr_we_latch, :act]
  port :func_sl_force => [:ex6_cr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_cr_we_latch, :thold_b]
  port :d_mode_dc => [:ex6_cr_we_latch, :d_mode]
  port :sg_0 => [:ex6_cr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex6_cr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_cr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_cr_we_latch, :mpw2_b]
  port :ex6_cr_we_latch_scin => [:ex6_cr_we_latch, :scin]
  port :ex5_cr_we => [:ex6_cr_we_latch, :din]
  port [:ex6_cr_we_latch, :scout] => :ex6_cr_we_latch_scout
  port [:ex6_cr_we_latch, :dout] => :ex6_cr_we_q

  instance :ex6_cr_wa_latch, TriRlmregP150
  port :vdd => [:ex6_cr_wa_latch, :vd]
  port :gnd => [:ex6_cr_wa_latch, :gd]
  port :clk => [:ex6_cr_wa_latch, :clk]
  port :rst => [:ex6_cr_wa_latch, :rst]
  port :ex6_cr_wa_latch_act => [:ex6_cr_wa_latch, :act]
  port :func_sl_force => [:ex6_cr_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_cr_wa_latch, :thold_b]
  port :d_mode_dc => [:ex6_cr_wa_latch, :d_mode]
  port :sg_0 => [:ex6_cr_wa_latch, :sg]
  port :delay_lclkr_dc => [:ex6_cr_wa_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_cr_wa_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_cr_wa_latch, :mpw2_b]
  port :ex6_cr_wa_latch_scin => [:ex6_cr_wa_latch, :scin]
  port :ex5_cr_wa => [:ex6_cr_wa_latch, :din]
  port [:ex6_cr_wa_latch, :scout] => :ex6_cr_wa_latch_scout
  port [:ex6_cr_wa_latch, :dout] => :ex6_cr_wa_q

  instance :ex4_ctr_we_latch, TriRlmlatchP
  port :vdd => [:ex4_ctr_we_latch, :vd]
  port :gnd => [:ex4_ctr_we_latch, :gd]
  port :clk => [:ex4_ctr_we_latch, :clk]
  port :rst => [:ex4_ctr_we_latch, :rst]
  port :ex4_ctr_we_latch_act => [:ex4_ctr_we_latch, :act]
  port :func_sl_force => [:ex4_ctr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_ctr_we_latch, :thold_b]
  port :d_mode_dc => [:ex4_ctr_we_latch, :d_mode]
  port :sg_0 => [:ex4_ctr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex4_ctr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ctr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ctr_we_latch, :mpw2_b]
  port :ex4_ctr_we_latch_scin => [:ex4_ctr_we_latch, :scin]
  port :ex3_ctr_we => [:ex4_ctr_we_latch, :din]
  port [:ex4_ctr_we_latch, :scout] => :ex4_ctr_we_latch_scout
  port [:ex4_ctr_we_latch, :dout] => :ex4_ctr_we_q

  instance :ex4_lr_we_latch, TriRlmlatchP
  port :vdd => [:ex4_lr_we_latch, :vd]
  port :gnd => [:ex4_lr_we_latch, :gd]
  port :clk => [:ex4_lr_we_latch, :clk]
  port :rst => [:ex4_lr_we_latch, :rst]
  port :ex4_lr_we_latch_act => [:ex4_lr_we_latch, :act]
  port :func_sl_force => [:ex4_lr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_lr_we_latch, :thold_b]
  port :d_mode_dc => [:ex4_lr_we_latch, :d_mode]
  port :sg_0 => [:ex4_lr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex4_lr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_lr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_lr_we_latch, :mpw2_b]
  port :ex4_lr_we_latch_scin => [:ex4_lr_we_latch, :scin]
  port :ex3_lr_we => [:ex4_lr_we_latch, :din]
  port [:ex4_lr_we_latch, :scout] => :ex4_lr_we_latch_scout
  port [:ex4_lr_we_latch, :dout] => :ex4_lr_we_q

  instance :ex6_t1_p_latch, TriRlmregP3
  port :vdd => [:ex6_t1_p_latch, :vd]
  port :gnd => [:ex6_t1_p_latch, :gd]
  port :clk => [:ex6_t1_p_latch, :clk]
  port :rst => [:ex6_t1_p_latch, :rst]
  port :ex6_t1_p_latch_act => [:ex6_t1_p_latch, :act]
  port :func_sl_force => [:ex6_t1_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_t1_p_latch, :thold_b]
  port :d_mode_dc => [:ex6_t1_p_latch, :d_mode]
  port :sg_0 => [:ex6_t1_p_latch, :sg]
  port :delay_lclkr_dc => [:ex6_t1_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_t1_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_t1_p_latch, :mpw2_b]
  port :ex6_t1_p_latch_scin => [:ex6_t1_p_latch, :scin]
  port :ex5_t1_p => [:ex6_t1_p_latch, :din]
  port [:ex6_t1_p_latch, :scout] => :ex6_t1_p_latch_scout
  port [:ex6_t1_p_latch, :dout] => :ex6_t1_p_q

  instance :ex6_t2_p_latch, TriRlmregP151
  port :vdd => [:ex6_t2_p_latch, :vd]
  port :gnd => [:ex6_t2_p_latch, :gd]
  port :clk => [:ex6_t2_p_latch, :clk]
  port :rst => [:ex6_t2_p_latch, :rst]
  port :ex6_t2_p_latch_act => [:ex6_t2_p_latch, :act]
  port :func_sl_force => [:ex6_t2_p_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_t2_p_latch, :thold_b]
  port :d_mode_dc => [:ex6_t2_p_latch, :d_mode]
  port :sg_0 => [:ex6_t2_p_latch, :sg]
  port :delay_lclkr_dc => [:ex6_t2_p_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_t2_p_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_t2_p_latch, :mpw2_b]
  port :ex6_t2_p_latch_scin => [:ex6_t2_p_latch, :scin]
  port :ex5_t2_p => [:ex6_t2_p_latch, :din]
  port [:ex6_t2_p_latch, :scout] => :ex6_t2_p_latch_scout
  port [:ex6_t2_p_latch, :dout] => :ex6_t2_p_q

  instance :spr_ccr2_en_attn_latch, TriRlmlatchP
  port :vdd => [:spr_ccr2_en_attn_latch, :vd]
  port :gnd => [:spr_ccr2_en_attn_latch, :gd]
  port :clk => [:spr_ccr2_en_attn_latch, :clk]
  port :rst => [:spr_ccr2_en_attn_latch, :rst]
  port :spr_ccr2_en_attn_latch_act => [:spr_ccr2_en_attn_latch, :act]
  port :func_sl_force => [:spr_ccr2_en_attn_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_en_attn_latch, :thold_b]
  port :d_mode_dc => [:spr_ccr2_en_attn_latch, :d_mode]
  port :sg_0 => [:spr_ccr2_en_attn_latch, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_en_attn_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_en_attn_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_en_attn_latch, :mpw2_b]
  port :spr_ccr2_en_attn_latch_scin => [:spr_ccr2_en_attn_latch, :scin]
  port :spr_ccr2_en_attn => [:spr_ccr2_en_attn_latch, :din]
  port [:spr_ccr2_en_attn_latch, :scout] => :spr_ccr2_en_attn_latch_scout
  port [:spr_ccr2_en_attn_latch, :dout] => :spr_ccr2_en_attn_q

  instance :spr_ccr4_en_dnh_latch, TriRlmlatchP
  port :vdd => [:spr_ccr4_en_dnh_latch, :vd]
  port :gnd => [:spr_ccr4_en_dnh_latch, :gd]
  port :clk => [:spr_ccr4_en_dnh_latch, :clk]
  port :rst => [:spr_ccr4_en_dnh_latch, :rst]
  port :spr_ccr4_en_dnh_latch_act => [:spr_ccr4_en_dnh_latch, :act]
  port :func_sl_force => [:spr_ccr4_en_dnh_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr4_en_dnh_latch, :thold_b]
  port :d_mode_dc => [:spr_ccr4_en_dnh_latch, :d_mode]
  port :sg_0 => [:spr_ccr4_en_dnh_latch, :sg]
  port :delay_lclkr_dc => [:spr_ccr4_en_dnh_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr4_en_dnh_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr4_en_dnh_latch, :mpw2_b]
  port :spr_ccr4_en_dnh_latch_scin => [:spr_ccr4_en_dnh_latch, :scin]
  port :spr_ccr4_en_dnh => [:spr_ccr4_en_dnh_latch, :din]
  port [:spr_ccr4_en_dnh_latch, :scout] => :spr_ccr4_en_dnh_latch_scout
  port [:spr_ccr4_en_dnh_latch, :dout] => :spr_ccr4_en_dnh_q

  instance :spr_ccr2_en_pc_latch, TriRlmlatchP
  port :vdd => [:spr_ccr2_en_pc_latch, :vd]
  port :gnd => [:spr_ccr2_en_pc_latch, :gd]
  port :clk => [:spr_ccr2_en_pc_latch, :clk]
  port :rst => [:spr_ccr2_en_pc_latch, :rst]
  port :spr_ccr2_en_pc_latch_act => [:spr_ccr2_en_pc_latch, :act]
  port :func_sl_force => [:spr_ccr2_en_pc_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_en_pc_latch, :thold_b]
  port :d_mode_dc => [:spr_ccr2_en_pc_latch, :d_mode]
  port :sg_0 => [:spr_ccr2_en_pc_latch, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_en_pc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_en_pc_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_en_pc_latch, :mpw2_b]
  port :spr_ccr2_en_pc_latch_scin => [:spr_ccr2_en_pc_latch, :scin]
  port :spr_ccr2_en_pc => [:spr_ccr2_en_pc_latch, :din]
  port [:spr_ccr2_en_pc_latch, :scout] => :spr_ccr2_en_pc_latch_scout
  port [:spr_ccr2_en_pc_latch, :dout] => :spr_ccr2_en_pc_q

  instance :ex2_ord_tid_latch, TriRlmregP29
  port :vdd => [:ex2_ord_tid_latch, :vd]
  port :gnd => [:ex2_ord_tid_latch, :gd]
  port :clk => [:ex2_ord_tid_latch, :clk]
  port :rst => [:ex2_ord_tid_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_tid_latch, :act]
  port :func_sl_force => [:ex2_ord_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_tid_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_tid_latch, :d_mode]
  port :sg_0 => [:ex2_ord_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_tid_latch, :mpw2_b]
  port :ex2_ord_tid_latch_scin => [:ex2_ord_tid_latch, :scin]
  port :ex1_ord_val_q => [:ex2_ord_tid_latch, :din]
  port [:ex2_ord_tid_latch, :scout] => :ex2_ord_tid_latch_scout
  port [:ex2_ord_tid_latch, :dout] => :ex2_ord_tid_q

  instance :ex2_ord_itag_latch, TriRlmregP31
  port :vdd => [:ex2_ord_itag_latch, :vd]
  port :gnd => [:ex2_ord_itag_latch, :gd]
  port :clk => [:ex2_ord_itag_latch, :clk]
  port :rst => [:ex2_ord_itag_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_itag_latch, :act]
  port :func_sl_force => [:ex2_ord_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_itag_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_itag_latch, :d_mode]
  port :sg_0 => [:ex2_ord_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_itag_latch, :mpw2_b]
  port :ex2_ord_itag_latch_scin => [:ex2_ord_itag_latch, :scin]
  port :ex1_itag_q => [:ex2_ord_itag_latch, :din]
  port [:ex2_ord_itag_latch, :scout] => :ex2_ord_itag_latch_scout
  port [:ex2_ord_itag_latch, :dout] => :ex2_ord_itag_q

  instance :ex2_ord_is_eratre_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_eratre_latch, :vd]
  port :gnd => [:ex2_ord_is_eratre_latch, :gd]
  port :clk => [:ex2_ord_is_eratre_latch, :clk]
  port :rst => [:ex2_ord_is_eratre_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_eratre_latch, :act]
  port :func_sl_force => [:ex2_ord_is_eratre_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_eratre_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_eratre_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_eratre_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_eratre_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_eratre_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_eratre_latch, :mpw2_b]
  port :ex2_ord_is_eratre_latch_scin => [:ex2_ord_is_eratre_latch, :scin]
  port :ex1_is_eratre => [:ex2_ord_is_eratre_latch, :din]
  port [:ex2_ord_is_eratre_latch, :scout] => :ex2_ord_is_eratre_latch_scout
  port [:ex2_ord_is_eratre_latch, :dout] => :ex2_ord_is_eratre_q

  instance :ex2_ord_is_eratwe_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_eratwe_latch, :vd]
  port :gnd => [:ex2_ord_is_eratwe_latch, :gd]
  port :clk => [:ex2_ord_is_eratwe_latch, :clk]
  port :rst => [:ex2_ord_is_eratwe_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_eratwe_latch, :act]
  port :func_sl_force => [:ex2_ord_is_eratwe_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_eratwe_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_eratwe_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_eratwe_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_eratwe_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_eratwe_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_eratwe_latch, :mpw2_b]
  port :ex2_ord_is_eratwe_latch_scin => [:ex2_ord_is_eratwe_latch, :scin]
  port :ex1_is_eratwe => [:ex2_ord_is_eratwe_latch, :din]
  port [:ex2_ord_is_eratwe_latch, :scout] => :ex2_ord_is_eratwe_latch_scout
  port [:ex2_ord_is_eratwe_latch, :dout] => :ex2_ord_is_eratwe_q

  instance :ex2_ord_is_eratsx_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_eratsx_latch, :vd]
  port :gnd => [:ex2_ord_is_eratsx_latch, :gd]
  port :clk => [:ex2_ord_is_eratsx_latch, :clk]
  port :rst => [:ex2_ord_is_eratsx_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_eratsx_latch, :act]
  port :func_sl_force => [:ex2_ord_is_eratsx_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_eratsx_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_eratsx_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_eratsx_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_eratsx_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_eratsx_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_eratsx_latch, :mpw2_b]
  port :ex2_ord_is_eratsx_latch_scin => [:ex2_ord_is_eratsx_latch, :scin]
  port :ex1_is_eratsx => [:ex2_ord_is_eratsx_latch, :din]
  port [:ex2_ord_is_eratsx_latch, :scout] => :ex2_ord_is_eratsx_latch_scout
  port [:ex2_ord_is_eratsx_latch, :dout] => :ex2_ord_is_eratsx_q

  instance :ex2_ord_is_eratilx_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_eratilx_latch, :vd]
  port :gnd => [:ex2_ord_is_eratilx_latch, :gd]
  port :clk => [:ex2_ord_is_eratilx_latch, :clk]
  port :rst => [:ex2_ord_is_eratilx_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_eratilx_latch, :act]
  port :func_sl_force => [:ex2_ord_is_eratilx_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_eratilx_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_eratilx_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_eratilx_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_eratilx_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_eratilx_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_eratilx_latch, :mpw2_b]
  port :ex2_ord_is_eratilx_latch_scin => [:ex2_ord_is_eratilx_latch, :scin]
  port :ex1_is_eratilx => [:ex2_ord_is_eratilx_latch, :din]
  port [:ex2_ord_is_eratilx_latch, :scout] => :ex2_ord_is_eratilx_latch_scout
  port [:ex2_ord_is_eratilx_latch, :dout] => :ex2_ord_is_eratilx_q

  instance :ex2_ord_is_erativax_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_erativax_latch, :vd]
  port :gnd => [:ex2_ord_is_erativax_latch, :gd]
  port :clk => [:ex2_ord_is_erativax_latch, :clk]
  port :rst => [:ex2_ord_is_erativax_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_erativax_latch, :act]
  port :func_sl_force => [:ex2_ord_is_erativax_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_erativax_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_erativax_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_erativax_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_erativax_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_erativax_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_erativax_latch, :mpw2_b]
  port :ex2_ord_is_erativax_latch_scin => [:ex2_ord_is_erativax_latch, :scin]
  port :ex1_is_erativax => [:ex2_ord_is_erativax_latch, :din]
  port [:ex2_ord_is_erativax_latch, :scout] => :ex2_ord_is_erativax_latch_scout
  port [:ex2_ord_is_erativax_latch, :dout] => :ex2_ord_is_erativax_q

  instance :ex2_ord_is_tlbre_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_tlbre_latch, :vd]
  port :gnd => [:ex2_ord_is_tlbre_latch, :gd]
  port :clk => [:ex2_ord_is_tlbre_latch, :clk]
  port :rst => [:ex2_ord_is_tlbre_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_tlbre_latch, :act]
  port :func_sl_force => [:ex2_ord_is_tlbre_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_tlbre_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_tlbre_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_tlbre_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_tlbre_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_tlbre_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_tlbre_latch, :mpw2_b]
  port :ex2_ord_is_tlbre_latch_scin => [:ex2_ord_is_tlbre_latch, :scin]
  port :ex1_is_tlbre => [:ex2_ord_is_tlbre_latch, :din]
  port [:ex2_ord_is_tlbre_latch, :scout] => :ex2_ord_is_tlbre_latch_scout
  port [:ex2_ord_is_tlbre_latch, :dout] => :ex2_ord_is_tlbre_q

  instance :ex2_ord_is_tlbwe_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_tlbwe_latch, :vd]
  port :gnd => [:ex2_ord_is_tlbwe_latch, :gd]
  port :clk => [:ex2_ord_is_tlbwe_latch, :clk]
  port :rst => [:ex2_ord_is_tlbwe_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_tlbwe_latch, :act]
  port :func_sl_force => [:ex2_ord_is_tlbwe_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_tlbwe_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_tlbwe_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_tlbwe_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_tlbwe_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_tlbwe_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_tlbwe_latch, :mpw2_b]
  port :ex2_ord_is_tlbwe_latch_scin => [:ex2_ord_is_tlbwe_latch, :scin]
  port :ex1_is_tlbwe => [:ex2_ord_is_tlbwe_latch, :din]
  port [:ex2_ord_is_tlbwe_latch, :scout] => :ex2_ord_is_tlbwe_latch_scout
  port [:ex2_ord_is_tlbwe_latch, :dout] => :ex2_ord_is_tlbwe_q

  instance :ex2_ord_is_tlbsx_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_tlbsx_latch, :vd]
  port :gnd => [:ex2_ord_is_tlbsx_latch, :gd]
  port :clk => [:ex2_ord_is_tlbsx_latch, :clk]
  port :rst => [:ex2_ord_is_tlbsx_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_tlbsx_latch, :act]
  port :func_sl_force => [:ex2_ord_is_tlbsx_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_tlbsx_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_tlbsx_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_tlbsx_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_tlbsx_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_tlbsx_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_tlbsx_latch, :mpw2_b]
  port :ex2_ord_is_tlbsx_latch_scin => [:ex2_ord_is_tlbsx_latch, :scin]
  port :ex1_is_tlbsx => [:ex2_ord_is_tlbsx_latch, :din]
  port [:ex2_ord_is_tlbsx_latch, :scout] => :ex2_ord_is_tlbsx_latch_scout
  port [:ex2_ord_is_tlbsx_latch, :dout] => :ex2_ord_is_tlbsx_q

  instance :ex2_ord_is_tlbsxr_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_tlbsxr_latch, :vd]
  port :gnd => [:ex2_ord_is_tlbsxr_latch, :gd]
  port :clk => [:ex2_ord_is_tlbsxr_latch, :clk]
  port :rst => [:ex2_ord_is_tlbsxr_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_tlbsxr_latch, :act]
  port :func_sl_force => [:ex2_ord_is_tlbsxr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_tlbsxr_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_tlbsxr_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_tlbsxr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_tlbsxr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_tlbsxr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_tlbsxr_latch, :mpw2_b]
  port :ex2_ord_is_tlbsxr_latch_scin => [:ex2_ord_is_tlbsxr_latch, :scin]
  port :ex1_is_tlbsxr => [:ex2_ord_is_tlbsxr_latch, :din]
  port [:ex2_ord_is_tlbsxr_latch, :scout] => :ex2_ord_is_tlbsxr_latch_scout
  port [:ex2_ord_is_tlbsxr_latch, :dout] => :ex2_ord_is_tlbsxr_q

  instance :ex2_ord_is_tlbsrx_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_tlbsrx_latch, :vd]
  port :gnd => [:ex2_ord_is_tlbsrx_latch, :gd]
  port :clk => [:ex2_ord_is_tlbsrx_latch, :clk]
  port :rst => [:ex2_ord_is_tlbsrx_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_tlbsrx_latch, :act]
  port :func_sl_force => [:ex2_ord_is_tlbsrx_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_tlbsrx_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_tlbsrx_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_tlbsrx_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_tlbsrx_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_tlbsrx_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_tlbsrx_latch, :mpw2_b]
  port :ex2_ord_is_tlbsrx_latch_scin => [:ex2_ord_is_tlbsrx_latch, :scin]
  port :ex1_is_tlbsrx => [:ex2_ord_is_tlbsrx_latch, :din]
  port [:ex2_ord_is_tlbsrx_latch, :scout] => :ex2_ord_is_tlbsrx_latch_scout
  port [:ex2_ord_is_tlbsrx_latch, :dout] => :ex2_ord_is_tlbsrx_q

  instance :ex2_ord_is_tlbivax_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_tlbivax_latch, :vd]
  port :gnd => [:ex2_ord_is_tlbivax_latch, :gd]
  port :clk => [:ex2_ord_is_tlbivax_latch, :clk]
  port :rst => [:ex2_ord_is_tlbivax_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_tlbivax_latch, :act]
  port :func_sl_force => [:ex2_ord_is_tlbivax_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_tlbivax_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_tlbivax_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_tlbivax_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_tlbivax_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_tlbivax_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_tlbivax_latch, :mpw2_b]
  port :ex2_ord_is_tlbivax_latch_scin => [:ex2_ord_is_tlbivax_latch, :scin]
  port :ex1_is_tlbivax => [:ex2_ord_is_tlbivax_latch, :din]
  port [:ex2_ord_is_tlbivax_latch, :scout] => :ex2_ord_is_tlbivax_latch_scout
  port [:ex2_ord_is_tlbivax_latch, :dout] => :ex2_ord_is_tlbivax_q

  instance :ex2_ord_is_tlbilx_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_is_tlbilx_latch, :vd]
  port :gnd => [:ex2_ord_is_tlbilx_latch, :gd]
  port :clk => [:ex2_ord_is_tlbilx_latch, :clk]
  port :rst => [:ex2_ord_is_tlbilx_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_is_tlbilx_latch, :act]
  port :func_sl_force => [:ex2_ord_is_tlbilx_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_is_tlbilx_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_is_tlbilx_latch, :d_mode]
  port :sg_0 => [:ex2_ord_is_tlbilx_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_is_tlbilx_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_is_tlbilx_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_is_tlbilx_latch, :mpw2_b]
  port :ex2_ord_is_tlbilx_latch_scin => [:ex2_ord_is_tlbilx_latch, :scin]
  port :ex1_is_tlbilx => [:ex2_ord_is_tlbilx_latch, :din]
  port [:ex2_ord_is_tlbilx_latch, :scout] => :ex2_ord_is_tlbilx_latch_scout
  port [:ex2_ord_is_tlbilx_latch, :dout] => :ex2_ord_is_tlbilx_q

  instance :ex2_ord_tlb_ws_latch, TriRlmregP152
  port :vdd => [:ex2_ord_tlb_ws_latch, :vd]
  port :gnd => [:ex2_ord_tlb_ws_latch, :gd]
  port :clk => [:ex2_ord_tlb_ws_latch, :clk]
  port :rst => [:ex2_ord_tlb_ws_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_tlb_ws_latch, :act]
  port :func_sl_force => [:ex2_ord_tlb_ws_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_tlb_ws_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_tlb_ws_latch, :d_mode]
  port :sg_0 => [:ex2_ord_tlb_ws_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_tlb_ws_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_tlb_ws_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_tlb_ws_latch, :mpw2_b]
  port :ex2_ord_tlb_ws_latch_scin => [:ex2_ord_tlb_ws_latch, :scin]
  port :ex2_ord_tlb_ws_latch_din => [:ex2_ord_tlb_ws_latch, :din]
  port [:ex2_ord_tlb_ws_latch, :scout] => :ex2_ord_tlb_ws_latch_scout
  port [:ex2_ord_tlb_ws_latch, :dout] => :ex2_ord_tlb_ws_q

  instance :ex2_ord_tlb_t_latch, TriRlmregP153
  port :vdd => [:ex2_ord_tlb_t_latch, :vd]
  port :gnd => [:ex2_ord_tlb_t_latch, :gd]
  port :clk => [:ex2_ord_tlb_t_latch, :clk]
  port :rst => [:ex2_ord_tlb_t_latch, :rst]
  port :ex1_ord_act => [:ex2_ord_tlb_t_latch, :act]
  port :func_sl_force => [:ex2_ord_tlb_t_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_tlb_t_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_tlb_t_latch, :d_mode]
  port :sg_0 => [:ex2_ord_tlb_t_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_tlb_t_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_tlb_t_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_tlb_t_latch, :mpw2_b]
  port :ex2_ord_tlb_t_latch_scin => [:ex2_ord_tlb_t_latch, :scin]
  port :ex2_ord_tlb_t_latch_din => [:ex2_ord_tlb_t_latch, :din]
  port [:ex2_ord_tlb_t_latch, :scout] => :ex2_ord_tlb_t_latch_scout
  port [:ex2_ord_tlb_t_latch, :dout] => :ex2_ord_tlb_t_q

  instance :ex2_priv_excep_latch, TriRlmlatchP
  port :vdd => [:ex2_priv_excep_latch, :vd]
  port :gnd => [:ex2_priv_excep_latch, :gd]
  port :clk => [:ex2_priv_excep_latch, :clk]
  port :rst => [:ex2_priv_excep_latch, :rst]
  port :ex2_priv_excep_latch_act => [:ex2_priv_excep_latch, :act]
  port :func_sl_force => [:ex2_priv_excep_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_priv_excep_latch, :thold_b]
  port :d_mode_dc => [:ex2_priv_excep_latch, :d_mode]
  port :sg_0 => [:ex2_priv_excep_latch, :sg]
  port :delay_lclkr_dc => [:ex2_priv_excep_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_priv_excep_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_priv_excep_latch, :mpw2_b]
  port :ex2_priv_excep_latch_scin => [:ex2_priv_excep_latch, :scin]
  port :ex1_priv_excep => [:ex2_priv_excep_latch, :din]
  port [:ex2_priv_excep_latch, :scout] => :ex2_priv_excep_latch_scout
  port [:ex2_priv_excep_latch, :dout] => :ex2_priv_excep_q

  instance :ex2_hyp_priv_excep_latch, TriRlmlatchP
  port :vdd => [:ex2_hyp_priv_excep_latch, :vd]
  port :gnd => [:ex2_hyp_priv_excep_latch, :gd]
  port :clk => [:ex2_hyp_priv_excep_latch, :clk]
  port :rst => [:ex2_hyp_priv_excep_latch, :rst]
  port :ex2_hyp_priv_excep_latch_act => [:ex2_hyp_priv_excep_latch, :act]
  port :func_sl_force => [:ex2_hyp_priv_excep_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_hyp_priv_excep_latch, :thold_b]
  port :d_mode_dc => [:ex2_hyp_priv_excep_latch, :d_mode]
  port :sg_0 => [:ex2_hyp_priv_excep_latch, :sg]
  port :delay_lclkr_dc => [:ex2_hyp_priv_excep_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_hyp_priv_excep_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_hyp_priv_excep_latch, :mpw2_b]
  port :ex2_hyp_priv_excep_latch_scin => [:ex2_hyp_priv_excep_latch, :scin]
  port :ex1_hyp_priv_excep => [:ex2_hyp_priv_excep_latch, :din]
  port [:ex2_hyp_priv_excep_latch, :scout] => :ex2_hyp_priv_excep_latch_scout
  port [:ex2_hyp_priv_excep_latch, :dout] => :ex2_hyp_priv_excep_q

  instance :ex2_illegal_op_latch, TriRlmlatchP
  port :vdd => [:ex2_illegal_op_latch, :vd]
  port :gnd => [:ex2_illegal_op_latch, :gd]
  port :clk => [:ex2_illegal_op_latch, :clk]
  port :rst => [:ex2_illegal_op_latch, :rst]
  port :ex2_illegal_op_latch_act => [:ex2_illegal_op_latch, :act]
  port :func_sl_force => [:ex2_illegal_op_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_illegal_op_latch, :thold_b]
  port :d_mode_dc => [:ex2_illegal_op_latch, :d_mode]
  port :sg_0 => [:ex2_illegal_op_latch, :sg]
  port :delay_lclkr_dc => [:ex2_illegal_op_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_illegal_op_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_illegal_op_latch, :mpw2_b]
  port :ex2_illegal_op_latch_scin => [:ex2_illegal_op_latch, :scin]
  port :ex1_illegal_op => [:ex2_illegal_op_latch, :din]
  port [:ex2_illegal_op_latch, :scout] => :ex2_illegal_op_latch_scout
  port [:ex2_illegal_op_latch, :dout] => :ex2_illegal_op_q

  instance :ex2_flush2ucode_latch, TriRlmlatchP
  port :vdd => [:ex2_flush2ucode_latch, :vd]
  port :gnd => [:ex2_flush2ucode_latch, :gd]
  port :clk => [:ex2_flush2ucode_latch, :clk]
  port :rst => [:ex2_flush2ucode_latch, :rst]
  port :ex2_flush2ucode_latch_act => [:ex2_flush2ucode_latch, :act]
  port :func_sl_force => [:ex2_flush2ucode_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_flush2ucode_latch, :thold_b]
  port :d_mode_dc => [:ex2_flush2ucode_latch, :d_mode]
  port :sg_0 => [:ex2_flush2ucode_latch, :sg]
  port :delay_lclkr_dc => [:ex2_flush2ucode_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_flush2ucode_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_flush2ucode_latch, :mpw2_b]
  port :ex2_flush2ucode_latch_scin => [:ex2_flush2ucode_latch, :scin]
  port :ex1_flush2ucode => [:ex2_flush2ucode_latch, :din]
  port [:ex2_flush2ucode_latch, :scout] => :ex2_flush2ucode_latch_scout
  port [:ex2_flush2ucode_latch, :dout] => :ex2_flush2ucode_q

  instance :ex2_tlb_illeg_latch, TriRlmlatchP
  port :vdd => [:ex2_tlb_illeg_latch, :vd]
  port :gnd => [:ex2_tlb_illeg_latch, :gd]
  port :clk => [:ex2_tlb_illeg_latch, :clk]
  port :rst => [:ex2_tlb_illeg_latch, :rst]
  port :ex2_tlb_illeg_latch_act => [:ex2_tlb_illeg_latch, :act]
  port :func_sl_force => [:ex2_tlb_illeg_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_tlb_illeg_latch, :thold_b]
  port :d_mode_dc => [:ex2_tlb_illeg_latch, :d_mode]
  port :sg_0 => [:ex2_tlb_illeg_latch, :sg]
  port :delay_lclkr_dc => [:ex2_tlb_illeg_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_tlb_illeg_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_tlb_illeg_latch, :mpw2_b]
  port :ex2_tlb_illeg_latch_scin => [:ex2_tlb_illeg_latch, :scin]
  port :ex1_tlb_illeg => [:ex2_tlb_illeg_latch, :din]
  port [:ex2_tlb_illeg_latch, :scout] => :ex2_tlb_illeg_latch_scout
  port [:ex2_tlb_illeg_latch, :dout] => :ex2_tlb_illeg_q

  instance :ex3_priv_excep_latch, TriRlmlatchP
  port :vdd => [:ex3_priv_excep_latch, :vd]
  port :gnd => [:ex3_priv_excep_latch, :gd]
  port :clk => [:ex3_priv_excep_latch, :clk]
  port :rst => [:ex3_priv_excep_latch, :rst]
  port :ex3_priv_excep_latch_act => [:ex3_priv_excep_latch, :act]
  port :func_sl_force => [:ex3_priv_excep_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_priv_excep_latch, :thold_b]
  port :d_mode_dc => [:ex3_priv_excep_latch, :d_mode]
  port :sg_0 => [:ex3_priv_excep_latch, :sg]
  port :delay_lclkr_dc => [:ex3_priv_excep_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_priv_excep_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_priv_excep_latch, :mpw2_b]
  port :ex3_priv_excep_latch_scin => [:ex3_priv_excep_latch, :scin]
  port :ex2_priv_excep_q => [:ex3_priv_excep_latch, :din]
  port [:ex3_priv_excep_latch, :scout] => :ex3_priv_excep_latch_scout
  port [:ex3_priv_excep_latch, :dout] => :ex3_priv_excep_q

  instance :ex3_hyp_priv_excep_latch, TriRlmlatchP
  port :vdd => [:ex3_hyp_priv_excep_latch, :vd]
  port :gnd => [:ex3_hyp_priv_excep_latch, :gd]
  port :clk => [:ex3_hyp_priv_excep_latch, :clk]
  port :rst => [:ex3_hyp_priv_excep_latch, :rst]
  port :ex3_hyp_priv_excep_latch_act => [:ex3_hyp_priv_excep_latch, :act]
  port :func_sl_force => [:ex3_hyp_priv_excep_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_hyp_priv_excep_latch, :thold_b]
  port :d_mode_dc => [:ex3_hyp_priv_excep_latch, :d_mode]
  port :sg_0 => [:ex3_hyp_priv_excep_latch, :sg]
  port :delay_lclkr_dc => [:ex3_hyp_priv_excep_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_hyp_priv_excep_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_hyp_priv_excep_latch, :mpw2_b]
  port :ex3_hyp_priv_excep_latch_scin => [:ex3_hyp_priv_excep_latch, :scin]
  port :ex2_hyp_priv_excep_q => [:ex3_hyp_priv_excep_latch, :din]
  port [:ex3_hyp_priv_excep_latch, :scout] => :ex3_hyp_priv_excep_latch_scout
  port [:ex3_hyp_priv_excep_latch, :dout] => :ex3_hyp_priv_excep_q

  instance :ex3_illegal_op_latch, TriRlmlatchP
  port :vdd => [:ex3_illegal_op_latch, :vd]
  port :gnd => [:ex3_illegal_op_latch, :gd]
  port :clk => [:ex3_illegal_op_latch, :clk]
  port :rst => [:ex3_illegal_op_latch, :rst]
  port :ex3_illegal_op_latch_act => [:ex3_illegal_op_latch, :act]
  port :func_sl_force => [:ex3_illegal_op_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_illegal_op_latch, :thold_b]
  port :d_mode_dc => [:ex3_illegal_op_latch, :d_mode]
  port :sg_0 => [:ex3_illegal_op_latch, :sg]
  port :delay_lclkr_dc => [:ex3_illegal_op_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_illegal_op_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_illegal_op_latch, :mpw2_b]
  port :ex3_illegal_op_latch_scin => [:ex3_illegal_op_latch, :scin]
  port :ex2_illegal_op_q => [:ex3_illegal_op_latch, :din]
  port [:ex3_illegal_op_latch, :scout] => :ex3_illegal_op_latch_scout
  port [:ex3_illegal_op_latch, :dout] => :ex3_illegal_op_q

  instance :ex3_flush2ucode_latch, TriRlmlatchP
  port :vdd => [:ex3_flush2ucode_latch, :vd]
  port :gnd => [:ex3_flush2ucode_latch, :gd]
  port :clk => [:ex3_flush2ucode_latch, :clk]
  port :rst => [:ex3_flush2ucode_latch, :rst]
  port :ex3_flush2ucode_latch_act => [:ex3_flush2ucode_latch, :act]
  port :func_sl_force => [:ex3_flush2ucode_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_flush2ucode_latch, :thold_b]
  port :d_mode_dc => [:ex3_flush2ucode_latch, :d_mode]
  port :sg_0 => [:ex3_flush2ucode_latch, :sg]
  port :delay_lclkr_dc => [:ex3_flush2ucode_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_flush2ucode_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_flush2ucode_latch, :mpw2_b]
  port :ex3_flush2ucode_latch_scin => [:ex3_flush2ucode_latch, :scin]
  port :ex2_flush2ucode => [:ex3_flush2ucode_latch, :din]
  port [:ex3_flush2ucode_latch, :scout] => :ex3_flush2ucode_latch_scout
  port [:ex3_flush2ucode_latch, :dout] => :ex3_flush2ucode_q

  instance :ex4_flush2ucode_latch, TriRlmlatchP
  port :vdd => [:ex4_flush2ucode_latch, :vd]
  port :gnd => [:ex4_flush2ucode_latch, :gd]
  port :clk => [:ex4_flush2ucode_latch, :clk]
  port :rst => [:ex4_flush2ucode_latch, :rst]
  port :ex4_flush2ucode_latch_act => [:ex4_flush2ucode_latch, :act]
  port :func_sl_force => [:ex4_flush2ucode_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_flush2ucode_latch, :thold_b]
  port :d_mode_dc => [:ex4_flush2ucode_latch, :d_mode]
  port :sg_0 => [:ex4_flush2ucode_latch, :sg]
  port :delay_lclkr_dc => [:ex4_flush2ucode_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_flush2ucode_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_flush2ucode_latch, :mpw2_b]
  port :ex4_flush2ucode_latch_scin => [:ex4_flush2ucode_latch, :scin]
  port :ex3_flush2ucode => [:ex4_flush2ucode_latch, :din]
  port [:ex4_flush2ucode_latch, :scout] => :ex4_flush2ucode_latch_scout
  port [:ex4_flush2ucode_latch, :dout] => :ex4_flush2ucode_q

  instance :ex1_ord_complete_latch, TriRlmlatchP
  port :vdd => [:ex1_ord_complete_latch, :vd]
  port :gnd => [:ex1_ord_complete_latch, :gd]
  port :clk => [:ex1_ord_complete_latch, :clk]
  port :rst => [:ex1_ord_complete_latch, :rst]
  port :ex1_ord_complete_latch_act => [:ex1_ord_complete_latch, :act]
  port :func_sl_force => [:ex1_ord_complete_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ord_complete_latch, :thold_b]
  port :d_mode_dc => [:ex1_ord_complete_latch, :d_mode]
  port :sg_0 => [:ex1_ord_complete_latch, :sg]
  port :delay_lclkr_dc => [:ex1_ord_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_ord_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_ord_complete_latch, :mpw2_b]
  port :ex1_ord_complete_latch_scin => [:ex1_ord_complete_latch, :scin]
  port :ex0_ord_complete => [:ex1_ord_complete_latch, :din]
  port [:ex1_ord_complete_latch, :scout] => :ex1_ord_complete_latch_scout
  port [:ex1_ord_complete_latch, :dout] => :ex1_ord_complete_q

  instance :ex2_ord_complete_latch, TriRlmlatchP
  port :vdd => [:ex2_ord_complete_latch, :vd]
  port :gnd => [:ex2_ord_complete_latch, :gd]
  port :clk => [:ex2_ord_complete_latch, :clk]
  port :rst => [:ex2_ord_complete_latch, :rst]
  port :ex2_ord_complete_latch_act => [:ex2_ord_complete_latch, :act]
  port :func_sl_force => [:ex2_ord_complete_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ord_complete_latch, :thold_b]
  port :d_mode_dc => [:ex2_ord_complete_latch, :d_mode]
  port :sg_0 => [:ex2_ord_complete_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ord_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ord_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ord_complete_latch, :mpw2_b]
  port :ex2_ord_complete_latch_scin => [:ex2_ord_complete_latch, :scin]
  port :ex1_ord_complete => [:ex2_ord_complete_latch, :din]
  port [:ex2_ord_complete_latch, :scout] => :ex2_ord_complete_latch_scout
  port [:ex2_ord_complete_latch, :dout] => :ex2_ord_complete_q

  instance :ex3_ord_complete_latch, TriRlmlatchP
  port :vdd => [:ex3_ord_complete_latch, :vd]
  port :gnd => [:ex3_ord_complete_latch, :gd]
  port :clk => [:ex3_ord_complete_latch, :clk]
  port :rst => [:ex3_ord_complete_latch, :rst]
  port :ex3_ord_complete_latch_act => [:ex3_ord_complete_latch, :act]
  port :func_sl_force => [:ex3_ord_complete_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_ord_complete_latch, :thold_b]
  port :d_mode_dc => [:ex3_ord_complete_latch, :d_mode]
  port :sg_0 => [:ex3_ord_complete_latch, :sg]
  port :delay_lclkr_dc => [:ex3_ord_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ord_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ord_complete_latch, :mpw2_b]
  port :ex3_ord_complete_latch_scin => [:ex3_ord_complete_latch, :scin]
  port :ex2_ord_complete => [:ex3_ord_complete_latch, :din]
  port [:ex3_ord_complete_latch, :scout] => :ex3_ord_complete_latch_scout
  port [:ex3_ord_complete_latch, :dout] => :ex3_ord_complete_q

  instance :ex4_ord_complete_latch, TriRlmlatchP
  port :vdd => [:ex4_ord_complete_latch, :vd]
  port :gnd => [:ex4_ord_complete_latch, :gd]
  port :clk => [:ex4_ord_complete_latch, :clk]
  port :rst => [:ex4_ord_complete_latch, :rst]
  port :ex4_ord_complete_latch_act => [:ex4_ord_complete_latch, :act]
  port :func_sl_force => [:ex4_ord_complete_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_ord_complete_latch, :thold_b]
  port :d_mode_dc => [:ex4_ord_complete_latch, :d_mode]
  port :sg_0 => [:ex4_ord_complete_latch, :sg]
  port :delay_lclkr_dc => [:ex4_ord_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ord_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ord_complete_latch, :mpw2_b]
  port :ex4_ord_complete_latch_scin => [:ex4_ord_complete_latch, :scin]
  port :ex3_ord_complete => [:ex4_ord_complete_latch, :din]
  port [:ex4_ord_complete_latch, :scout] => :ex4_ord_complete_latch_scout
  port [:ex4_ord_complete_latch, :dout] => :ex4_ord_complete_q

  instance :ex5_ord_complete_latch, TriRlmlatchP
  port :vdd => [:ex5_ord_complete_latch, :vd]
  port :gnd => [:ex5_ord_complete_latch, :gd]
  port :clk => [:ex5_ord_complete_latch, :clk]
  port :rst => [:ex5_ord_complete_latch, :rst]
  port :ex5_ord_complete_latch_act => [:ex5_ord_complete_latch, :act]
  port :func_sl_force => [:ex5_ord_complete_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_ord_complete_latch, :thold_b]
  port :d_mode_dc => [:ex5_ord_complete_latch, :d_mode]
  port :sg_0 => [:ex5_ord_complete_latch, :sg]
  port :delay_lclkr_dc => [:ex5_ord_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_ord_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_ord_complete_latch, :mpw2_b]
  port :ex5_ord_complete_latch_scin => [:ex5_ord_complete_latch, :scin]
  port :ex4_ord_complete => [:ex5_ord_complete_latch, :din]
  port [:ex5_ord_complete_latch, :scout] => :ex5_ord_complete_latch_scout
  port [:ex5_ord_complete_latch, :dout] => :ex5_ord_complete_q

  instance :ex6_ord_complete_latch, TriRlmlatchP
  port :vdd => [:ex6_ord_complete_latch, :vd]
  port :gnd => [:ex6_ord_complete_latch, :gd]
  port :clk => [:ex6_ord_complete_latch, :clk]
  port :rst => [:ex6_ord_complete_latch, :rst]
  port :ex6_ord_complete_latch_act => [:ex6_ord_complete_latch, :act]
  port :func_sl_force => [:ex6_ord_complete_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_ord_complete_latch, :thold_b]
  port :d_mode_dc => [:ex6_ord_complete_latch, :d_mode]
  port :sg_0 => [:ex6_ord_complete_latch, :sg]
  port :delay_lclkr_dc => [:ex6_ord_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_ord_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_ord_complete_latch, :mpw2_b]
  port :ex6_ord_complete_latch_scin => [:ex6_ord_complete_latch, :scin]
  port :ex5_ord_complete => [:ex6_ord_complete_latch, :din]
  port [:ex6_ord_complete_latch, :scout] => :ex6_ord_complete_latch_scout
  port [:ex6_ord_complete_latch, :dout] => :ex6_ord_complete_q

  instance :xu_iu_pri_latch, TriRlmregP22
  port :vdd => [:xu_iu_pri_latch, :vd]
  port :gnd => [:xu_iu_pri_latch, :gd]
  port :clk => [:xu_iu_pri_latch, :clk]
  port :rst => [:xu_iu_pri_latch, :rst]
  port :ex1_ord_act => [:xu_iu_pri_latch, :act]
  port :func_sl_force => [:xu_iu_pri_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_iu_pri_latch, :thold_b]
  port :d_mode_dc => [:xu_iu_pri_latch, :d_mode]
  port :sg_0 => [:xu_iu_pri_latch, :sg]
  port :delay_lclkr_dc => [:xu_iu_pri_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_iu_pri_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_iu_pri_latch, :mpw2_b]
  port :xu_iu_pri_latch_scin => [:xu_iu_pri_latch, :scin]
  port :xu_iu_pri_d => [:xu_iu_pri_latch, :din]
  port [:xu_iu_pri_latch, :scout] => :xu_iu_pri_latch_scout
  port [:xu_iu_pri_latch, :dout] => :xu_iu_pri_q

  instance :xu_iu_pri_val_latch, TriRlmregP29
  port :vdd => [:xu_iu_pri_val_latch, :vd]
  port :gnd => [:xu_iu_pri_val_latch, :gd]
  port :clk => [:xu_iu_pri_val_latch, :clk]
  port :rst => [:xu_iu_pri_val_latch, :rst]
  port :xu_iu_pri_val_latch_act => [:xu_iu_pri_val_latch, :act]
  port :func_sl_force => [:xu_iu_pri_val_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_iu_pri_val_latch, :thold_b]
  port :d_mode_dc => [:xu_iu_pri_val_latch, :d_mode]
  port :sg_0 => [:xu_iu_pri_val_latch, :sg]
  port :delay_lclkr_dc => [:xu_iu_pri_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_iu_pri_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_iu_pri_val_latch, :mpw2_b]
  port :xu_iu_pri_val_latch_scin => [:xu_iu_pri_val_latch, :scin]
  port :xu_iu_pri_val_d => [:xu_iu_pri_val_latch, :din]
  port [:xu_iu_pri_val_latch, :scout] => :xu_iu_pri_val_latch_scout
  port [:xu_iu_pri_val_latch, :dout] => :xu_iu_pri_val_q

  instance :xu_iu_hold_val_latch, TriRlmlatchP
  port :vdd => [:xu_iu_hold_val_latch, :vd]
  port :gnd => [:xu_iu_hold_val_latch, :gd]
  port :clk => [:xu_iu_hold_val_latch, :clk]
  port :rst => [:xu_iu_hold_val_latch, :rst]
  port :xu_iu_hold_val_latch_act => [:xu_iu_hold_val_latch, :act]
  port :func_sl_force => [:xu_iu_hold_val_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_iu_hold_val_latch, :thold_b]
  port :d_mode_dc => [:xu_iu_hold_val_latch, :d_mode]
  port :sg_0 => [:xu_iu_hold_val_latch, :sg]
  port :delay_lclkr_dc => [:xu_iu_hold_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_iu_hold_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_iu_hold_val_latch, :mpw2_b]
  port :xu_iu_hold_val_latch_scin => [:xu_iu_hold_val_latch, :scin]
  port :xu_iu_hold_val_d => [:xu_iu_hold_val_latch, :din]
  port [:xu_iu_hold_val_latch, :scout] => :xu_iu_hold_val_latch_scout
  port [:xu_iu_hold_val_latch, :dout] => :xu_iu_hold_val_q

  instance :xu_lq_hold_val_latch, TriRlmlatchP
  port :vdd => [:xu_lq_hold_val_latch, :vd]
  port :gnd => [:xu_lq_hold_val_latch, :gd]
  port :clk => [:xu_lq_hold_val_latch, :clk]
  port :rst => [:xu_lq_hold_val_latch, :rst]
  port :xu_lq_hold_val_latch_act => [:xu_lq_hold_val_latch, :act]
  port :func_sl_force => [:xu_lq_hold_val_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_lq_hold_val_latch, :thold_b]
  port :d_mode_dc => [:xu_lq_hold_val_latch, :d_mode]
  port :sg_0 => [:xu_lq_hold_val_latch, :sg]
  port :delay_lclkr_dc => [:xu_lq_hold_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_lq_hold_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_lq_hold_val_latch, :mpw2_b]
  port :xu_lq_hold_val_latch_scin => [:xu_lq_hold_val_latch, :scin]
  port :xu_lq_hold_val_d => [:xu_lq_hold_val_latch, :din]
  port [:xu_lq_hold_val_latch, :scout] => :xu_lq_hold_val_latch_scout
  port [:xu_lq_hold_val_latch, :dout] => :xu_lq_hold_val_q

  instance :xu_mm_hold_val_latch, TriRlmlatchP
  port :vdd => [:xu_mm_hold_val_latch, :vd]
  port :gnd => [:xu_mm_hold_val_latch, :gd]
  port :clk => [:xu_mm_hold_val_latch, :clk]
  port :rst => [:xu_mm_hold_val_latch, :rst]
  port :xu_mm_hold_val_latch_act => [:xu_mm_hold_val_latch, :act]
  port :func_sl_force => [:xu_mm_hold_val_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_mm_hold_val_latch, :thold_b]
  port :d_mode_dc => [:xu_mm_hold_val_latch, :d_mode]
  port :sg_0 => [:xu_mm_hold_val_latch, :sg]
  port :delay_lclkr_dc => [:xu_mm_hold_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_mm_hold_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_mm_hold_val_latch, :mpw2_b]
  port :xu_mm_hold_val_latch_scin => [:xu_mm_hold_val_latch, :scin]
  port :xu_mm_hold_val_d => [:xu_mm_hold_val_latch, :din]
  port [:xu_mm_hold_val_latch, :scout] => :xu_mm_hold_val_latch_scout
  port [:xu_mm_hold_val_latch, :dout] => :xu_mm_hold_val_q

  instance :xu_iu_val_latch, TriRlmlatchP
  port :vdd => [:xu_iu_val_latch, :vd]
  port :gnd => [:xu_iu_val_latch, :gd]
  port :clk => [:xu_iu_val_latch, :clk]
  port :rst => [:xu_iu_val_latch, :rst]
  port :xu_iu_val_latch_act => [:xu_iu_val_latch, :act]
  port :func_sl_force => [:xu_iu_val_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_iu_val_latch, :thold_b]
  port :d_mode_dc => [:xu_iu_val_latch, :d_mode]
  port :sg_0 => [:xu_iu_val_latch, :sg]
  port :delay_lclkr_dc => [:xu_iu_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_iu_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_iu_val_latch, :mpw2_b]
  port :xu_iu_val_latch_scin => [:xu_iu_val_latch, :scin]
  port :xu_iu_val_d => [:xu_iu_val_latch, :din]
  port [:xu_iu_val_latch, :scout] => :xu_iu_val_latch_scout
  port [:xu_iu_val_latch, :dout] => :xu_iu_val_q

  instance :xu_lq_val_latch, TriRlmlatchP
  port :vdd => [:xu_lq_val_latch, :vd]
  port :gnd => [:xu_lq_val_latch, :gd]
  port :clk => [:xu_lq_val_latch, :clk]
  port :rst => [:xu_lq_val_latch, :rst]
  port :xu_lq_val_latch_act => [:xu_lq_val_latch, :act]
  port :func_sl_force => [:xu_lq_val_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_lq_val_latch, :thold_b]
  port :d_mode_dc => [:xu_lq_val_latch, :d_mode]
  port :sg_0 => [:xu_lq_val_latch, :sg]
  port :delay_lclkr_dc => [:xu_lq_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_lq_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_lq_val_latch, :mpw2_b]
  port :xu_lq_val_latch_scin => [:xu_lq_val_latch, :scin]
  port :xu_lq_val_d => [:xu_lq_val_latch, :din]
  port [:xu_lq_val_latch, :scout] => :xu_lq_val_latch_scout
  port [:xu_lq_val_latch, :dout] => :xu_lq_val_q

  instance :xu_mm_val_latch, TriRlmlatchP
  port :vdd => [:xu_mm_val_latch, :vd]
  port :gnd => [:xu_mm_val_latch, :gd]
  port :clk => [:xu_mm_val_latch, :clk]
  port :rst => [:xu_mm_val_latch, :rst]
  port :xu_mm_val_latch_act => [:xu_mm_val_latch, :act]
  port :func_sl_force => [:xu_mm_val_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_mm_val_latch, :thold_b]
  port :d_mode_dc => [:xu_mm_val_latch, :d_mode]
  port :sg_0 => [:xu_mm_val_latch, :sg]
  port :delay_lclkr_dc => [:xu_mm_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_mm_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_mm_val_latch, :mpw2_b]
  port :xu_mm_val_latch_scin => [:xu_mm_val_latch, :scin]
  port :xu_mm_val_d => [:xu_mm_val_latch, :din]
  port [:xu_mm_val_latch, :scout] => :xu_mm_val_latch_scout
  port [:xu_mm_val_latch, :dout] => :xu_mm_val_q

  instance :xu_iu_val_2_latch, TriRlmregP29
  port :vdd => [:xu_iu_val_2_latch, :vd]
  port :gnd => [:xu_iu_val_2_latch, :gd]
  port :clk => [:xu_iu_val_2_latch, :clk]
  port :rst => [:xu_iu_val_2_latch, :rst]
  port :xu_iu_val_2_latch_act => [:xu_iu_val_2_latch, :act]
  port :func_sl_force => [:xu_iu_val_2_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_iu_val_2_latch, :thold_b]
  port :d_mode_dc => [:xu_iu_val_2_latch, :d_mode]
  port :sg_0 => [:xu_iu_val_2_latch, :sg]
  port :delay_lclkr_dc => [:xu_iu_val_2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_iu_val_2_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_iu_val_2_latch, :mpw2_b]
  port :xu_iu_val_2_latch_scin => [:xu_iu_val_2_latch, :scin]
  port :xu_iu_val_2_d => [:xu_iu_val_2_latch, :din]
  port [:xu_iu_val_2_latch, :scout] => :xu_iu_val_2_latch_scout
  port [:xu_iu_val_2_latch, :dout] => :xu_iu_val_2_q

  instance :xu_lq_val_2_latch, TriRlmregP29
  port :vdd => [:xu_lq_val_2_latch, :vd]
  port :gnd => [:xu_lq_val_2_latch, :gd]
  port :clk => [:xu_lq_val_2_latch, :clk]
  port :rst => [:xu_lq_val_2_latch, :rst]
  port :xu_lq_val_2_latch_act => [:xu_lq_val_2_latch, :act]
  port :func_sl_force => [:xu_lq_val_2_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_lq_val_2_latch, :thold_b]
  port :d_mode_dc => [:xu_lq_val_2_latch, :d_mode]
  port :sg_0 => [:xu_lq_val_2_latch, :sg]
  port :delay_lclkr_dc => [:xu_lq_val_2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_lq_val_2_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_lq_val_2_latch, :mpw2_b]
  port :xu_lq_val_2_latch_scin => [:xu_lq_val_2_latch, :scin]
  port :xu_lq_val_2_d => [:xu_lq_val_2_latch, :din]
  port [:xu_lq_val_2_latch, :scout] => :xu_lq_val_2_latch_scout
  port [:xu_lq_val_2_latch, :dout] => :xu_lq_val_2_q

  instance :xu_mm_val_2_latch, TriRlmregP29
  port :vdd => [:xu_mm_val_2_latch, :vd]
  port :gnd => [:xu_mm_val_2_latch, :gd]
  port :clk => [:xu_mm_val_2_latch, :clk]
  port :rst => [:xu_mm_val_2_latch, :rst]
  port :xu_mm_val_2_latch_act => [:xu_mm_val_2_latch, :act]
  port :func_sl_force => [:xu_mm_val_2_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_mm_val_2_latch, :thold_b]
  port :d_mode_dc => [:xu_mm_val_2_latch, :d_mode]
  port :sg_0 => [:xu_mm_val_2_latch, :sg]
  port :delay_lclkr_dc => [:xu_mm_val_2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_mm_val_2_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_mm_val_2_latch, :mpw2_b]
  port :xu_mm_val_2_latch_scin => [:xu_mm_val_2_latch, :scin]
  port :xu_mm_val_2_d => [:xu_mm_val_2_latch, :din]
  port [:xu_mm_val_2_latch, :scout] => :xu_mm_val_2_latch_scout
  port [:xu_mm_val_2_latch, :dout] => :xu_mm_val_2_q

  instance :ord_tlb_miss_latch, TriRlmlatchP
  port :vdd => [:ord_tlb_miss_latch, :vd]
  port :gnd => [:ord_tlb_miss_latch, :gd]
  port :clk => [:ord_tlb_miss_latch, :clk]
  port :rst => [:ord_tlb_miss_latch, :rst]
  port :ord_outstanding_act => [:ord_tlb_miss_latch, :act]
  port :func_sl_force => [:ord_tlb_miss_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_tlb_miss_latch, :thold_b]
  port :d_mode_dc => [:ord_tlb_miss_latch, :d_mode]
  port :sg_0 => [:ord_tlb_miss_latch, :sg]
  port :delay_lclkr_dc => [:ord_tlb_miss_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_tlb_miss_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_tlb_miss_latch, :mpw2_b]
  port :ord_tlb_miss_latch_scin => [:ord_tlb_miss_latch, :scin]
  port :ord_tlb_miss_d => [:ord_tlb_miss_latch, :din]
  port [:ord_tlb_miss_latch, :scout] => :ord_tlb_miss_latch_scout
  port [:ord_tlb_miss_latch, :dout] => :ord_tlb_miss_q

  instance :ord_lrat_miss_latch, TriRlmlatchP
  port :vdd => [:ord_lrat_miss_latch, :vd]
  port :gnd => [:ord_lrat_miss_latch, :gd]
  port :clk => [:ord_lrat_miss_latch, :clk]
  port :rst => [:ord_lrat_miss_latch, :rst]
  port :ord_outstanding_act => [:ord_lrat_miss_latch, :act]
  port :func_sl_force => [:ord_lrat_miss_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_lrat_miss_latch, :thold_b]
  port :d_mode_dc => [:ord_lrat_miss_latch, :d_mode]
  port :sg_0 => [:ord_lrat_miss_latch, :sg]
  port :delay_lclkr_dc => [:ord_lrat_miss_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_lrat_miss_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_lrat_miss_latch, :mpw2_b]
  port :ord_lrat_miss_latch_scin => [:ord_lrat_miss_latch, :scin]
  port :ord_lrat_miss_d => [:ord_lrat_miss_latch, :din]
  port [:ord_lrat_miss_latch, :scout] => :ord_lrat_miss_latch_scout
  port [:ord_lrat_miss_latch, :dout] => :ord_lrat_miss_q

  instance :ord_tlb_inelig_latch, TriRlmlatchP
  port :vdd => [:ord_tlb_inelig_latch, :vd]
  port :gnd => [:ord_tlb_inelig_latch, :gd]
  port :clk => [:ord_tlb_inelig_latch, :clk]
  port :rst => [:ord_tlb_inelig_latch, :rst]
  port :ord_outstanding_act => [:ord_tlb_inelig_latch, :act]
  port :func_sl_force => [:ord_tlb_inelig_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_tlb_inelig_latch, :thold_b]
  port :d_mode_dc => [:ord_tlb_inelig_latch, :d_mode]
  port :sg_0 => [:ord_tlb_inelig_latch, :sg]
  port :delay_lclkr_dc => [:ord_tlb_inelig_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_tlb_inelig_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_tlb_inelig_latch, :mpw2_b]
  port :ord_tlb_inelig_latch_scin => [:ord_tlb_inelig_latch, :scin]
  port :ord_tlb_inelig_d => [:ord_tlb_inelig_latch, :din]
  port [:ord_tlb_inelig_latch, :scout] => :ord_tlb_inelig_latch_scout
  port [:ord_tlb_inelig_latch, :dout] => :ord_tlb_inelig_q

  instance :ord_pt_fault_latch, TriRlmlatchP
  port :vdd => [:ord_pt_fault_latch, :vd]
  port :gnd => [:ord_pt_fault_latch, :gd]
  port :clk => [:ord_pt_fault_latch, :clk]
  port :rst => [:ord_pt_fault_latch, :rst]
  port :ord_outstanding_act => [:ord_pt_fault_latch, :act]
  port :func_sl_force => [:ord_pt_fault_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_pt_fault_latch, :thold_b]
  port :d_mode_dc => [:ord_pt_fault_latch, :d_mode]
  port :sg_0 => [:ord_pt_fault_latch, :sg]
  port :delay_lclkr_dc => [:ord_pt_fault_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_pt_fault_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_pt_fault_latch, :mpw2_b]
  port :ord_pt_fault_latch_scin => [:ord_pt_fault_latch, :scin]
  port :ord_pt_fault_d => [:ord_pt_fault_latch, :din]
  port [:ord_pt_fault_latch, :scout] => :ord_pt_fault_latch_scout
  port [:ord_pt_fault_latch, :dout] => :ord_pt_fault_q

  instance :ord_hv_priv_latch, TriRlmlatchP
  port :vdd => [:ord_hv_priv_latch, :vd]
  port :gnd => [:ord_hv_priv_latch, :gd]
  port :clk => [:ord_hv_priv_latch, :clk]
  port :rst => [:ord_hv_priv_latch, :rst]
  port :ord_outstanding_act => [:ord_hv_priv_latch, :act]
  port :func_sl_force => [:ord_hv_priv_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_hv_priv_latch, :thold_b]
  port :d_mode_dc => [:ord_hv_priv_latch, :d_mode]
  port :sg_0 => [:ord_hv_priv_latch, :sg]
  port :delay_lclkr_dc => [:ord_hv_priv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_hv_priv_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_hv_priv_latch, :mpw2_b]
  port :ord_hv_priv_latch_scin => [:ord_hv_priv_latch, :scin]
  port :ord_hv_priv_d => [:ord_hv_priv_latch, :din]
  port [:ord_hv_priv_latch, :scout] => :ord_hv_priv_latch_scout
  port [:ord_hv_priv_latch, :dout] => :ord_hv_priv_q

  instance :ord_illeg_mmu_latch, TriRlmlatchP
  port :vdd => [:ord_illeg_mmu_latch, :vd]
  port :gnd => [:ord_illeg_mmu_latch, :gd]
  port :clk => [:ord_illeg_mmu_latch, :clk]
  port :rst => [:ord_illeg_mmu_latch, :rst]
  port :ord_outstanding_act => [:ord_illeg_mmu_latch, :act]
  port :func_sl_force => [:ord_illeg_mmu_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_illeg_mmu_latch, :thold_b]
  port :d_mode_dc => [:ord_illeg_mmu_latch, :d_mode]
  port :sg_0 => [:ord_illeg_mmu_latch, :sg]
  port :delay_lclkr_dc => [:ord_illeg_mmu_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_illeg_mmu_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_illeg_mmu_latch, :mpw2_b]
  port :ord_illeg_mmu_latch_scin => [:ord_illeg_mmu_latch, :scin]
  port :ord_illeg_mmu_d => [:ord_illeg_mmu_latch, :din]
  port [:ord_illeg_mmu_latch, :scout] => :ord_illeg_mmu_latch_scout
  port [:ord_illeg_mmu_latch, :dout] => :ord_illeg_mmu_q

  instance :ord_lq_flush_latch, TriRlmlatchP
  port :vdd => [:ord_lq_flush_latch, :vd]
  port :gnd => [:ord_lq_flush_latch, :gd]
  port :clk => [:ord_lq_flush_latch, :clk]
  port :rst => [:ord_lq_flush_latch, :rst]
  port :ord_outstanding_act => [:ord_lq_flush_latch, :act]
  port :func_sl_force => [:ord_lq_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_lq_flush_latch, :thold_b]
  port :d_mode_dc => [:ord_lq_flush_latch, :d_mode]
  port :sg_0 => [:ord_lq_flush_latch, :sg]
  port :delay_lclkr_dc => [:ord_lq_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_lq_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_lq_flush_latch, :mpw2_b]
  port :ord_lq_flush_latch_scin => [:ord_lq_flush_latch, :scin]
  port :ord_lq_flush_d => [:ord_lq_flush_latch, :din]
  port [:ord_lq_flush_latch, :scout] => :ord_lq_flush_latch_scout
  port [:ord_lq_flush_latch, :dout] => :ord_lq_flush_q

  instance :ord_spr_priv_latch, TriRlmlatchP
  port :vdd => [:ord_spr_priv_latch, :vd]
  port :gnd => [:ord_spr_priv_latch, :gd]
  port :clk => [:ord_spr_priv_latch, :clk]
  port :rst => [:ord_spr_priv_latch, :rst]
  port :ord_outstanding_act => [:ord_spr_priv_latch, :act]
  port :func_sl_force => [:ord_spr_priv_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_spr_priv_latch, :thold_b]
  port :d_mode_dc => [:ord_spr_priv_latch, :d_mode]
  port :sg_0 => [:ord_spr_priv_latch, :sg]
  port :delay_lclkr_dc => [:ord_spr_priv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_spr_priv_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_spr_priv_latch, :mpw2_b]
  port :ord_spr_priv_latch_scin => [:ord_spr_priv_latch, :scin]
  port :ord_spr_priv_d => [:ord_spr_priv_latch, :din]
  port [:ord_spr_priv_latch, :scout] => :ord_spr_priv_latch_scout
  port [:ord_spr_priv_latch, :dout] => :ord_spr_priv_q

  instance :ord_spr_illegal_spr_latch, TriRlmlatchP
  port :vdd => [:ord_spr_illegal_spr_latch, :vd]
  port :gnd => [:ord_spr_illegal_spr_latch, :gd]
  port :clk => [:ord_spr_illegal_spr_latch, :clk]
  port :rst => [:ord_spr_illegal_spr_latch, :rst]
  port :ord_outstanding_act => [:ord_spr_illegal_spr_latch, :act]
  port :func_sl_force => [:ord_spr_illegal_spr_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_spr_illegal_spr_latch, :thold_b]
  port :d_mode_dc => [:ord_spr_illegal_spr_latch, :d_mode]
  port :sg_0 => [:ord_spr_illegal_spr_latch, :sg]
  port :delay_lclkr_dc => [:ord_spr_illegal_spr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_spr_illegal_spr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_spr_illegal_spr_latch, :mpw2_b]
  port :ord_spr_illegal_spr_latch_scin => [:ord_spr_illegal_spr_latch, :scin]
  port :ord_spr_illegal_spr_d => [:ord_spr_illegal_spr_latch, :din]
  port [:ord_spr_illegal_spr_latch, :scout] => :ord_spr_illegal_spr_latch_scout
  port [:ord_spr_illegal_spr_latch, :dout] => :ord_spr_illegal_spr_q

  instance :ord_hyp_priv_spr_latch, TriRlmlatchP
  port :vdd => [:ord_hyp_priv_spr_latch, :vd]
  port :gnd => [:ord_hyp_priv_spr_latch, :gd]
  port :clk => [:ord_hyp_priv_spr_latch, :clk]
  port :rst => [:ord_hyp_priv_spr_latch, :rst]
  port :ord_outstanding_act => [:ord_hyp_priv_spr_latch, :act]
  port :func_sl_force => [:ord_hyp_priv_spr_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_hyp_priv_spr_latch, :thold_b]
  port :d_mode_dc => [:ord_hyp_priv_spr_latch, :d_mode]
  port :sg_0 => [:ord_hyp_priv_spr_latch, :sg]
  port :delay_lclkr_dc => [:ord_hyp_priv_spr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_hyp_priv_spr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_hyp_priv_spr_latch, :mpw2_b]
  port :ord_hyp_priv_spr_latch_scin => [:ord_hyp_priv_spr_latch, :scin]
  port :ord_hyp_priv_spr_d => [:ord_hyp_priv_spr_latch, :din]
  port [:ord_hyp_priv_spr_latch, :scout] => :ord_hyp_priv_spr_latch_scout
  port [:ord_hyp_priv_spr_latch, :dout] => :ord_hyp_priv_spr_q

  instance :ord_ex3_np1_flush_latch, TriRlmlatchP
  port :vdd => [:ord_ex3_np1_flush_latch, :vd]
  port :gnd => [:ord_ex3_np1_flush_latch, :gd]
  port :clk => [:ord_ex3_np1_flush_latch, :clk]
  port :rst => [:ord_ex3_np1_flush_latch, :rst]
  port :ord_outstanding_act => [:ord_ex3_np1_flush_latch, :act]
  port :func_sl_force => [:ord_ex3_np1_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_ex3_np1_flush_latch, :thold_b]
  port :d_mode_dc => [:ord_ex3_np1_flush_latch, :d_mode]
  port :sg_0 => [:ord_ex3_np1_flush_latch, :sg]
  port :delay_lclkr_dc => [:ord_ex3_np1_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_ex3_np1_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_ex3_np1_flush_latch, :mpw2_b]
  port :ord_ex3_np1_flush_latch_scin => [:ord_ex3_np1_flush_latch, :scin]
  port :ord_ex3_np1_flush_d => [:ord_ex3_np1_flush_latch, :din]
  port [:ord_ex3_np1_flush_latch, :scout] => :ord_ex3_np1_flush_latch_scout
  port [:ord_ex3_np1_flush_latch, :dout] => :ord_ex3_np1_flush_q

  instance :ord_ill_tlb_latch, TriRlmlatchP
  port :vdd => [:ord_ill_tlb_latch, :vd]
  port :gnd => [:ord_ill_tlb_latch, :gd]
  port :clk => [:ord_ill_tlb_latch, :clk]
  port :rst => [:ord_ill_tlb_latch, :rst]
  port :ord_outstanding_act => [:ord_ill_tlb_latch, :act]
  port :func_sl_force => [:ord_ill_tlb_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_ill_tlb_latch, :thold_b]
  port :d_mode_dc => [:ord_ill_tlb_latch, :d_mode]
  port :sg_0 => [:ord_ill_tlb_latch, :sg]
  port :delay_lclkr_dc => [:ord_ill_tlb_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_ill_tlb_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_ill_tlb_latch, :mpw2_b]
  port :ord_ill_tlb_latch_scin => [:ord_ill_tlb_latch, :scin]
  port :ord_ill_tlb_d => [:ord_ill_tlb_latch, :din]
  port [:ord_ill_tlb_latch, :scout] => :ord_ill_tlb_latch_scout
  port [:ord_ill_tlb_latch, :dout] => :ord_ill_tlb_q

  instance :ord_priv_latch, TriRlmlatchP
  port :vdd => [:ord_priv_latch, :vd]
  port :gnd => [:ord_priv_latch, :gd]
  port :clk => [:ord_priv_latch, :clk]
  port :rst => [:ord_priv_latch, :rst]
  port :ord_priv_latch_act => [:ord_priv_latch, :act]
  port :func_sl_force => [:ord_priv_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_priv_latch, :thold_b]
  port :d_mode_dc => [:ord_priv_latch, :d_mode]
  port :sg_0 => [:ord_priv_latch, :sg]
  port :delay_lclkr_dc => [:ord_priv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_priv_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_priv_latch, :mpw2_b]
  port :ord_priv_latch_scin => [:ord_priv_latch, :scin]
  port :ord_priv_d => [:ord_priv_latch, :din]
  port [:ord_priv_latch, :scout] => :ord_priv_latch_scout
  port [:ord_priv_latch, :dout] => :ord_priv_q

  instance :ord_hyp_priv_latch, TriRlmlatchP
  port :vdd => [:ord_hyp_priv_latch, :vd]
  port :gnd => [:ord_hyp_priv_latch, :gd]
  port :clk => [:ord_hyp_priv_latch, :clk]
  port :rst => [:ord_hyp_priv_latch, :rst]
  port :ord_hyp_priv_latch_act => [:ord_hyp_priv_latch, :act]
  port :func_sl_force => [:ord_hyp_priv_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_hyp_priv_latch, :thold_b]
  port :d_mode_dc => [:ord_hyp_priv_latch, :d_mode]
  port :sg_0 => [:ord_hyp_priv_latch, :sg]
  port :delay_lclkr_dc => [:ord_hyp_priv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_hyp_priv_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_hyp_priv_latch, :mpw2_b]
  port :ord_hyp_priv_latch_scin => [:ord_hyp_priv_latch, :scin]
  port :ord_hyp_priv_d => [:ord_hyp_priv_latch, :din]
  port [:ord_hyp_priv_latch, :scout] => :ord_hyp_priv_latch_scout
  port [:ord_hyp_priv_latch, :dout] => :ord_hyp_priv_q

  instance :ord_hold_lq_latch, TriRlmlatchP
  port :vdd => [:ord_hold_lq_latch, :vd]
  port :gnd => [:ord_hold_lq_latch, :gd]
  port :clk => [:ord_hold_lq_latch, :clk]
  port :rst => [:ord_hold_lq_latch, :rst]
  port :ord_outstanding_act => [:ord_hold_lq_latch, :act]
  port :func_sl_force => [:ord_hold_lq_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_hold_lq_latch, :thold_b]
  port :d_mode_dc => [:ord_hold_lq_latch, :d_mode]
  port :sg_0 => [:ord_hold_lq_latch, :sg]
  port :delay_lclkr_dc => [:ord_hold_lq_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_hold_lq_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_hold_lq_latch, :mpw2_b]
  port :ord_hold_lq_latch_scin => [:ord_hold_lq_latch, :scin]
  port :ord_hold_lq_d => [:ord_hold_lq_latch, :din]
  port [:ord_hold_lq_latch, :scout] => :ord_hold_lq_latch_scout
  port [:ord_hold_lq_latch, :dout] => :ord_hold_lq_q

  instance :ord_outstanding_latch, TriRlmlatchP
  port :vdd => [:ord_outstanding_latch, :vd]
  port :gnd => [:ord_outstanding_latch, :gd]
  port :clk => [:ord_outstanding_latch, :clk]
  port :rst => [:ord_outstanding_latch, :rst]
  port :ord_outstanding_act => [:ord_outstanding_latch, :act]
  port :func_sl_force => [:ord_outstanding_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_outstanding_latch, :thold_b]
  port :d_mode_dc => [:ord_outstanding_latch, :d_mode]
  port :sg_0 => [:ord_outstanding_latch, :sg]
  port :delay_lclkr_dc => [:ord_outstanding_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_outstanding_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_outstanding_latch, :mpw2_b]
  port :ord_outstanding_latch_scin => [:ord_outstanding_latch, :scin]
  port :ord_outstanding_d => [:ord_outstanding_latch, :din]
  port [:ord_outstanding_latch, :scout] => :ord_outstanding_latch_scout
  port [:ord_outstanding_latch, :dout] => :ord_outstanding_q

  instance :ord_flushed_latch, TriRlmlatchP
  port :vdd => [:ord_flushed_latch, :vd]
  port :gnd => [:ord_flushed_latch, :gd]
  port :clk => [:ord_flushed_latch, :clk]
  port :rst => [:ord_flushed_latch, :rst]
  port :ord_outstanding_act => [:ord_flushed_latch, :act]
  port :func_sl_force => [:ord_flushed_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_flushed_latch, :thold_b]
  port :d_mode_dc => [:ord_flushed_latch, :d_mode]
  port :sg_0 => [:ord_flushed_latch, :sg]
  port :delay_lclkr_dc => [:ord_flushed_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_flushed_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_flushed_latch, :mpw2_b]
  port :ord_flushed_latch_scin => [:ord_flushed_latch, :scin]
  port :ord_flushed_d => [:ord_flushed_latch, :din]
  port [:ord_flushed_latch, :scout] => :ord_flushed_latch_scout
  port [:ord_flushed_latch, :dout] => :ord_flushed_q

  instance :ord_done_latch, TriRlmlatchP
  port :vdd => [:ord_done_latch, :vd]
  port :gnd => [:ord_done_latch, :gd]
  port :clk => [:ord_done_latch, :clk]
  port :rst => [:ord_done_latch, :rst]
  port :ord_done_latch_act => [:ord_done_latch, :act]
  port :func_sl_force => [:ord_done_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_done_latch, :thold_b]
  port :d_mode_dc => [:ord_done_latch, :d_mode]
  port :sg_0 => [:ord_done_latch, :sg]
  port :delay_lclkr_dc => [:ord_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_done_latch, :mpw2_b]
  port :ord_done_latch_scin => [:ord_done_latch, :scin]
  port :ord_done_d => [:ord_done_latch, :din]
  port [:ord_done_latch, :scout] => :ord_done_latch_scout
  port [:ord_done_latch, :dout] => :ord_done_q

  instance :ord_mmu_req_sent_latch, TriRlmlatchP
  port :vdd => [:ord_mmu_req_sent_latch, :vd]
  port :gnd => [:ord_mmu_req_sent_latch, :gd]
  port :clk => [:ord_mmu_req_sent_latch, :clk]
  port :rst => [:ord_mmu_req_sent_latch, :rst]
  port :ord_outstanding_act => [:ord_mmu_req_sent_latch, :act]
  port :func_sl_force => [:ord_mmu_req_sent_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_mmu_req_sent_latch, :thold_b]
  port :d_mode_dc => [:ord_mmu_req_sent_latch, :d_mode]
  port :sg_0 => [:ord_mmu_req_sent_latch, :sg]
  port :delay_lclkr_dc => [:ord_mmu_req_sent_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_mmu_req_sent_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_mmu_req_sent_latch, :mpw2_b]
  port :ord_mmu_req_sent_latch_scin => [:ord_mmu_req_sent_latch, :scin]
  port :ord_mmu_req_sent_d => [:ord_mmu_req_sent_latch, :din]
  port [:ord_mmu_req_sent_latch, :scout] => :ord_mmu_req_sent_latch_scout
  port [:ord_mmu_req_sent_latch, :dout] => :ord_mmu_req_sent_q

  instance :ord_core_block_latch, TriRlmlatchP
  port :vdd => [:ord_core_block_latch, :vd]
  port :gnd => [:ord_core_block_latch, :gd]
  port :clk => [:ord_core_block_latch, :clk]
  port :rst => [:ord_core_block_latch, :rst]
  port :ord_outstanding_act => [:ord_core_block_latch, :act]
  port :func_sl_force => [:ord_core_block_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_core_block_latch, :thold_b]
  port :d_mode_dc => [:ord_core_block_latch, :d_mode]
  port :sg_0 => [:ord_core_block_latch, :sg]
  port :delay_lclkr_dc => [:ord_core_block_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_core_block_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_core_block_latch, :mpw2_b]
  port :ord_core_block_latch_scin => [:ord_core_block_latch, :scin]
  port :ord_core_block_d => [:ord_core_block_latch, :din]
  port [:ord_core_block_latch, :scout] => :ord_core_block_latch_scout
  port [:ord_core_block_latch, :dout] => :ord_core_block_q

  instance :ord_ierat_par_err_latch, TriRlmlatchP
  port :vdd => [:ord_ierat_par_err_latch, :vd]
  port :gnd => [:ord_ierat_par_err_latch, :gd]
  port :clk => [:ord_ierat_par_err_latch, :clk]
  port :rst => [:ord_ierat_par_err_latch, :rst]
  port :ord_outstanding_act => [:ord_ierat_par_err_latch, :act]
  port :func_sl_force => [:ord_ierat_par_err_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_ierat_par_err_latch, :thold_b]
  port :d_mode_dc => [:ord_ierat_par_err_latch, :d_mode]
  port :sg_0 => [:ord_ierat_par_err_latch, :sg]
  port :delay_lclkr_dc => [:ord_ierat_par_err_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_ierat_par_err_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_ierat_par_err_latch, :mpw2_b]
  port :ord_ierat_par_err_latch_scin => [:ord_ierat_par_err_latch, :scin]
  port :ord_ierat_par_err_d => [:ord_ierat_par_err_latch, :din]
  port [:ord_ierat_par_err_latch, :scout] => :ord_ierat_par_err_latch_scout
  port [:ord_ierat_par_err_latch, :dout] => :ord_ierat_par_err_q

  instance :ord_derat_par_err_latch, TriRlmlatchP
  port :vdd => [:ord_derat_par_err_latch, :vd]
  port :gnd => [:ord_derat_par_err_latch, :gd]
  port :clk => [:ord_derat_par_err_latch, :clk]
  port :rst => [:ord_derat_par_err_latch, :rst]
  port :ord_outstanding_act => [:ord_derat_par_err_latch, :act]
  port :func_sl_force => [:ord_derat_par_err_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_derat_par_err_latch, :thold_b]
  port :d_mode_dc => [:ord_derat_par_err_latch, :d_mode]
  port :sg_0 => [:ord_derat_par_err_latch, :sg]
  port :delay_lclkr_dc => [:ord_derat_par_err_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_derat_par_err_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_derat_par_err_latch, :mpw2_b]
  port :ord_derat_par_err_latch_scin => [:ord_derat_par_err_latch, :scin]
  port :ord_derat_par_err_d => [:ord_derat_par_err_latch, :din]
  port [:ord_derat_par_err_latch, :scout] => :ord_derat_par_err_latch_scout
  port [:ord_derat_par_err_latch, :dout] => :ord_derat_par_err_q

  instance :ord_tlb_multihit_latch, TriRlmlatchP
  port :vdd => [:ord_tlb_multihit_latch, :vd]
  port :gnd => [:ord_tlb_multihit_latch, :gd]
  port :clk => [:ord_tlb_multihit_latch, :clk]
  port :rst => [:ord_tlb_multihit_latch, :rst]
  port :ord_outstanding_act => [:ord_tlb_multihit_latch, :act]
  port :func_sl_force => [:ord_tlb_multihit_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_tlb_multihit_latch, :thold_b]
  port :d_mode_dc => [:ord_tlb_multihit_latch, :d_mode]
  port :sg_0 => [:ord_tlb_multihit_latch, :sg]
  port :delay_lclkr_dc => [:ord_tlb_multihit_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_tlb_multihit_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_tlb_multihit_latch, :mpw2_b]
  port :ord_tlb_multihit_latch_scin => [:ord_tlb_multihit_latch, :scin]
  port :ord_tlb_multihit_d => [:ord_tlb_multihit_latch, :din]
  port [:ord_tlb_multihit_latch, :scout] => :ord_tlb_multihit_latch_scout
  port [:ord_tlb_multihit_latch, :dout] => :ord_tlb_multihit_q

  instance :ord_tlb_par_err_latch, TriRlmlatchP
  port :vdd => [:ord_tlb_par_err_latch, :vd]
  port :gnd => [:ord_tlb_par_err_latch, :gd]
  port :clk => [:ord_tlb_par_err_latch, :clk]
  port :rst => [:ord_tlb_par_err_latch, :rst]
  port :ord_outstanding_act => [:ord_tlb_par_err_latch, :act]
  port :func_sl_force => [:ord_tlb_par_err_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_tlb_par_err_latch, :thold_b]
  port :d_mode_dc => [:ord_tlb_par_err_latch, :d_mode]
  port :sg_0 => [:ord_tlb_par_err_latch, :sg]
  port :delay_lclkr_dc => [:ord_tlb_par_err_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_tlb_par_err_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_tlb_par_err_latch, :mpw2_b]
  port :ord_tlb_par_err_latch_scin => [:ord_tlb_par_err_latch, :scin]
  port :ord_tlb_par_err_d => [:ord_tlb_par_err_latch, :din]
  port [:ord_tlb_par_err_latch, :scout] => :ord_tlb_par_err_latch_scout
  port [:ord_tlb_par_err_latch, :dout] => :ord_tlb_par_err_q

  instance :ord_tlb_lru_par_err_latch, TriRlmlatchP
  port :vdd => [:ord_tlb_lru_par_err_latch, :vd]
  port :gnd => [:ord_tlb_lru_par_err_latch, :gd]
  port :clk => [:ord_tlb_lru_par_err_latch, :clk]
  port :rst => [:ord_tlb_lru_par_err_latch, :rst]
  port :ord_outstanding_act => [:ord_tlb_lru_par_err_latch, :act]
  port :func_sl_force => [:ord_tlb_lru_par_err_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_tlb_lru_par_err_latch, :thold_b]
  port :d_mode_dc => [:ord_tlb_lru_par_err_latch, :d_mode]
  port :sg_0 => [:ord_tlb_lru_par_err_latch, :sg]
  port :delay_lclkr_dc => [:ord_tlb_lru_par_err_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_tlb_lru_par_err_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_tlb_lru_par_err_latch, :mpw2_b]
  port :ord_tlb_lru_par_err_latch_scin => [:ord_tlb_lru_par_err_latch, :scin]
  port :ord_tlb_lru_par_err_d => [:ord_tlb_lru_par_err_latch, :din]
  port [:ord_tlb_lru_par_err_latch, :scout] => :ord_tlb_lru_par_err_latch_scout
  port [:ord_tlb_lru_par_err_latch, :dout] => :ord_tlb_lru_par_err_q

  instance :ord_local_snoop_reject_latch, TriRlmlatchP
  port :vdd => [:ord_local_snoop_reject_latch, :vd]
  port :gnd => [:ord_local_snoop_reject_latch, :gd]
  port :clk => [:ord_local_snoop_reject_latch, :clk]
  port :rst => [:ord_local_snoop_reject_latch, :rst]
  port :ord_outstanding_act => [:ord_local_snoop_reject_latch, :act]
  port :func_sl_force => [:ord_local_snoop_reject_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_local_snoop_reject_latch, :thold_b]
  port :d_mode_dc => [:ord_local_snoop_reject_latch, :d_mode]
  port :sg_0 => [:ord_local_snoop_reject_latch, :sg]
  port :delay_lclkr_dc => [:ord_local_snoop_reject_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_local_snoop_reject_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_local_snoop_reject_latch, :mpw2_b]
  port :ord_local_snoop_reject_latch_scin => [:ord_local_snoop_reject_latch, :scin]
  port :ord_local_snoop_reject_d => [:ord_local_snoop_reject_latch, :din]
  port [:ord_local_snoop_reject_latch, :scout] => :ord_local_snoop_reject_latch_scout
  port [:ord_local_snoop_reject_latch, :dout] => :ord_local_snoop_reject_q

  instance :mmu_ord_n_flush_req_latch, TriRlmregP13
  port :vdd => [:mmu_ord_n_flush_req_latch, :vd]
  port :gnd => [:mmu_ord_n_flush_req_latch, :gd]
  port :clk => [:mmu_ord_n_flush_req_latch, :clk]
  port :rst => [:mmu_ord_n_flush_req_latch, :rst]
  port :mmu_ord_n_flush_req_latch_act => [:mmu_ord_n_flush_req_latch, :act]
  port :func_sl_force => [:mmu_ord_n_flush_req_latch, :force_t]
  port :func_sl_thold_0_b => [:mmu_ord_n_flush_req_latch, :thold_b]
  port :d_mode_dc => [:mmu_ord_n_flush_req_latch, :d_mode]
  port :sg_0 => [:mmu_ord_n_flush_req_latch, :sg]
  port :delay_lclkr_dc => [:mmu_ord_n_flush_req_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mmu_ord_n_flush_req_latch, :mpw1_b]
  port :mpw2_dc_b => [:mmu_ord_n_flush_req_latch, :mpw2_b]
  port :mmu_ord_n_flush_req_latch_scin => [:mmu_ord_n_flush_req_latch, :scin]
  port :mmu_ord_n_flush_req_d => [:mmu_ord_n_flush_req_latch, :din]
  port [:mmu_ord_n_flush_req_latch, :scout] => :mmu_ord_n_flush_req_latch_scout
  port [:mmu_ord_n_flush_req_latch, :dout] => :mmu_ord_n_flush_req_q

  instance :iu_ord_n_flush_req_latch, TriRlmregP13
  port :vdd => [:iu_ord_n_flush_req_latch, :vd]
  port :gnd => [:iu_ord_n_flush_req_latch, :gd]
  port :clk => [:iu_ord_n_flush_req_latch, :clk]
  port :rst => [:iu_ord_n_flush_req_latch, :rst]
  port :iu_ord_n_flush_req_latch_act => [:iu_ord_n_flush_req_latch, :act]
  port :func_sl_force => [:iu_ord_n_flush_req_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_ord_n_flush_req_latch, :thold_b]
  port :d_mode_dc => [:iu_ord_n_flush_req_latch, :d_mode]
  port :sg_0 => [:iu_ord_n_flush_req_latch, :sg]
  port :delay_lclkr_dc => [:iu_ord_n_flush_req_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_ord_n_flush_req_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_ord_n_flush_req_latch, :mpw2_b]
  port :iu_ord_n_flush_req_latch_scin => [:iu_ord_n_flush_req_latch, :scin]
  port :iu_ord_n_flush_req_d => [:iu_ord_n_flush_req_latch, :din]
  port [:iu_ord_n_flush_req_latch, :scout] => :iu_ord_n_flush_req_latch_scout
  port [:iu_ord_n_flush_req_latch, :dout] => :iu_ord_n_flush_req_q

  instance :lq_ord_n_flush_req_latch, TriRlmregP13
  port :vdd => [:lq_ord_n_flush_req_latch, :vd]
  port :gnd => [:lq_ord_n_flush_req_latch, :gd]
  port :clk => [:lq_ord_n_flush_req_latch, :clk]
  port :rst => [:lq_ord_n_flush_req_latch, :rst]
  port :lq_ord_n_flush_req_latch_act => [:lq_ord_n_flush_req_latch, :act]
  port :func_sl_force => [:lq_ord_n_flush_req_latch, :force_t]
  port :func_sl_thold_0_b => [:lq_ord_n_flush_req_latch, :thold_b]
  port :d_mode_dc => [:lq_ord_n_flush_req_latch, :d_mode]
  port :sg_0 => [:lq_ord_n_flush_req_latch, :sg]
  port :delay_lclkr_dc => [:lq_ord_n_flush_req_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_ord_n_flush_req_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_ord_n_flush_req_latch, :mpw2_b]
  port :lq_ord_n_flush_req_latch_scin => [:lq_ord_n_flush_req_latch, :scin]
  port :lq_ord_n_flush_req_d => [:lq_ord_n_flush_req_latch, :din]
  port [:lq_ord_n_flush_req_latch, :scout] => :lq_ord_n_flush_req_latch_scout
  port [:lq_ord_n_flush_req_latch, :dout] => :lq_ord_n_flush_req_q

  instance :ex4_np1_flush_latch, TriRlmlatchP
  port :vdd => [:ex4_np1_flush_latch, :vd]
  port :gnd => [:ex4_np1_flush_latch, :gd]
  port :clk => [:ex4_np1_flush_latch, :clk]
  port :rst => [:ex4_np1_flush_latch, :rst]
  port :ex4_np1_flush_latch_act => [:ex4_np1_flush_latch, :act]
  port :func_sl_force => [:ex4_np1_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_np1_flush_latch, :thold_b]
  port :d_mode_dc => [:ex4_np1_flush_latch, :d_mode]
  port :sg_0 => [:ex4_np1_flush_latch, :sg]
  port :delay_lclkr_dc => [:ex4_np1_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_np1_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_np1_flush_latch, :mpw2_b]
  port :ex4_np1_flush_latch_scin => [:ex4_np1_flush_latch, :scin]
  port :ex3_np1_flush => [:ex4_np1_flush_latch, :din]
  port [:ex4_np1_flush_latch, :scout] => :ex4_np1_flush_latch_scout
  port [:ex4_np1_flush_latch, :dout] => :ex4_np1_flush_q

  instance :ex4_n_flush_latch, TriRlmlatchP
  port :vdd => [:ex4_n_flush_latch, :vd]
  port :gnd => [:ex4_n_flush_latch, :gd]
  port :clk => [:ex4_n_flush_latch, :clk]
  port :rst => [:ex4_n_flush_latch, :rst]
  port :ex4_n_flush_latch_act => [:ex4_n_flush_latch, :act]
  port :func_sl_force => [:ex4_n_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_n_flush_latch, :thold_b]
  port :d_mode_dc => [:ex4_n_flush_latch, :d_mode]
  port :sg_0 => [:ex4_n_flush_latch, :sg]
  port :delay_lclkr_dc => [:ex4_n_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_n_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_n_flush_latch, :mpw2_b]
  port :ex4_n_flush_latch_scin => [:ex4_n_flush_latch, :scin]
  port :ex3_n_flush => [:ex4_n_flush_latch, :din]
  port [:ex4_n_flush_latch, :scout] => :ex4_n_flush_latch_scout
  port [:ex4_n_flush_latch, :dout] => :ex4_n_flush_q

  instance :ex4_excep_val_latch, TriRlmlatchP
  port :vdd => [:ex4_excep_val_latch, :vd]
  port :gnd => [:ex4_excep_val_latch, :gd]
  port :clk => [:ex4_excep_val_latch, :clk]
  port :rst => [:ex4_excep_val_latch, :rst]
  port :ex4_excep_val_latch_act => [:ex4_excep_val_latch, :act]
  port :func_sl_force => [:ex4_excep_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_excep_val_latch, :thold_b]
  port :d_mode_dc => [:ex4_excep_val_latch, :d_mode]
  port :sg_0 => [:ex4_excep_val_latch, :sg]
  port :delay_lclkr_dc => [:ex4_excep_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_excep_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_excep_val_latch, :mpw2_b]
  port :ex4_excep_val_latch_scin => [:ex4_excep_val_latch, :scin]
  port :ex3_excep_val => [:ex4_excep_val_latch, :din]
  port [:ex4_excep_val_latch, :scout] => :ex4_excep_val_latch_scout
  port [:ex4_excep_val_latch, :dout] => :ex4_excep_val_q

  instance :ex4_excep_vector_latch, TriRlmregP19
  port :vdd => [:ex4_excep_vector_latch, :vd]
  port :gnd => [:ex4_excep_vector_latch, :gd]
  port :clk => [:ex4_excep_vector_latch, :clk]
  port :rst => [:ex4_excep_vector_latch, :rst]
  port :ex4_excep_vector_latch_act => [:ex4_excep_vector_latch, :act]
  port :func_sl_force => [:ex4_excep_vector_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_excep_vector_latch, :thold_b]
  port :d_mode_dc => [:ex4_excep_vector_latch, :d_mode]
  port :sg_0 => [:ex4_excep_vector_latch, :sg]
  port :delay_lclkr_dc => [:ex4_excep_vector_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_excep_vector_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_excep_vector_latch, :mpw2_b]
  port :ex4_excep_vector_latch_scin => [:ex4_excep_vector_latch, :scin]
  port :ex3_excep_vector => [:ex4_excep_vector_latch, :din]
  port [:ex4_excep_vector_latch, :scout] => :ex4_excep_vector_latch_scout
  port [:ex4_excep_vector_latch, :dout] => :ex4_excep_vector_q

  instance :ex2_ucode_latch, TriRlmregP22
  port :vdd => [:ex2_ucode_latch, :vd]
  port :gnd => [:ex2_ucode_latch, :gd]
  port :clk => [:ex2_ucode_latch, :clk]
  port :rst => [:ex2_ucode_latch, :rst]
  port :ex2_ucode_latch_act => [:ex2_ucode_latch, :act]
  port :func_sl_force => [:ex2_ucode_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ucode_latch, :thold_b]
  port :d_mode_dc => [:ex2_ucode_latch, :d_mode]
  port :sg_0 => [:ex2_ucode_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ucode_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ucode_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ucode_latch, :mpw2_b]
  port :ex2_ucode_latch_scin => [:ex2_ucode_latch, :scin]
  port :ex1_ucode_q => [:ex2_ucode_latch, :din]
  port [:ex2_ucode_latch, :scout] => :ex2_ucode_latch_scout
  port [:ex2_ucode_latch, :dout] => :ex2_ucode_q

  instance :ex2_is_ehpriv_latch, TriRlmlatchP
  port :vdd => [:ex2_is_ehpriv_latch, :vd]
  port :gnd => [:ex2_is_ehpriv_latch, :gd]
  port :clk => [:ex2_is_ehpriv_latch, :clk]
  port :rst => [:ex2_is_ehpriv_latch, :rst]
  port :ex2_is_ehpriv_latch_act => [:ex2_is_ehpriv_latch, :act]
  port :func_sl_force => [:ex2_is_ehpriv_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_ehpriv_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_ehpriv_latch, :d_mode]
  port :sg_0 => [:ex2_is_ehpriv_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_ehpriv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_ehpriv_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_ehpriv_latch, :mpw2_b]
  port :ex2_is_ehpriv_latch_scin => [:ex2_is_ehpriv_latch, :scin]
  port :ex1_is_ehpriv => [:ex2_is_ehpriv_latch, :din]
  port [:ex2_is_ehpriv_latch, :scout] => :ex2_is_ehpriv_latch_scout
  port [:ex2_is_ehpriv_latch, :dout] => :ex2_is_ehpriv_q

  instance :ex3_is_ehpriv_latch, TriRlmlatchP
  port :vdd => [:ex3_is_ehpriv_latch, :vd]
  port :gnd => [:ex3_is_ehpriv_latch, :gd]
  port :clk => [:ex3_is_ehpriv_latch, :clk]
  port :rst => [:ex3_is_ehpriv_latch, :rst]
  port :ex3_is_ehpriv_latch_act => [:ex3_is_ehpriv_latch, :act]
  port :func_sl_force => [:ex3_is_ehpriv_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_ehpriv_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_ehpriv_latch, :d_mode]
  port :sg_0 => [:ex3_is_ehpriv_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_ehpriv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_ehpriv_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_ehpriv_latch, :mpw2_b]
  port :ex3_is_ehpriv_latch_scin => [:ex3_is_ehpriv_latch, :scin]
  port :ex2_is_ehpriv_q => [:ex3_is_ehpriv_latch, :din]
  port [:ex3_is_ehpriv_latch, :scout] => :ex3_is_ehpriv_latch_scout
  port [:ex3_is_ehpriv_latch, :dout] => :ex3_is_ehpriv_q

  instance :ex2_is_mtiar_latch, TriRlmlatchP
  port :vdd => [:ex2_is_mtiar_latch, :vd]
  port :gnd => [:ex2_is_mtiar_latch, :gd]
  port :clk => [:ex2_is_mtiar_latch, :clk]
  port :rst => [:ex2_is_mtiar_latch, :rst]
  port :ex2_is_mtiar_latch_act => [:ex2_is_mtiar_latch, :act]
  port :func_sl_force => [:ex2_is_mtiar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_mtiar_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_mtiar_latch, :d_mode]
  port :sg_0 => [:ex2_is_mtiar_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_mtiar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_mtiar_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_mtiar_latch, :mpw2_b]
  port :ex2_is_mtiar_latch_scin => [:ex2_is_mtiar_latch, :scin]
  port :ex1_is_mtiar => [:ex2_is_mtiar_latch, :din]
  port [:ex2_is_mtiar_latch, :scout] => :ex2_is_mtiar_latch_scout
  port [:ex2_is_mtiar_latch, :dout] => :ex2_is_mtiar_q

  instance :ex3_mtiar_sel_latch, TriRlmlatchP
  port :vdd => [:ex3_mtiar_sel_latch, :vd]
  port :gnd => [:ex3_mtiar_sel_latch, :gd]
  port :clk => [:ex3_mtiar_sel_latch, :clk]
  port :rst => [:ex3_mtiar_sel_latch, :rst]
  port :ex3_mtiar_sel_latch_act => [:ex3_mtiar_sel_latch, :act]
  port :func_sl_force => [:ex3_mtiar_sel_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mtiar_sel_latch, :thold_b]
  port :d_mode_dc => [:ex3_mtiar_sel_latch, :d_mode]
  port :sg_0 => [:ex3_mtiar_sel_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mtiar_sel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mtiar_sel_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mtiar_sel_latch, :mpw2_b]
  port :ex3_mtiar_sel_latch_scin => [:ex3_mtiar_sel_latch, :scin]
  port :ex2_mtiar_sel => [:ex3_mtiar_sel_latch, :din]
  port [:ex3_mtiar_sel_latch, :scout] => :ex3_mtiar_sel_latch_scout
  port [:ex3_mtiar_sel_latch, :dout] => :ex3_mtiar_sel_q

  instance :ord_mtiar_latch, TriRlmlatchP
  port :vdd => [:ord_mtiar_latch, :vd]
  port :gnd => [:ord_mtiar_latch, :gd]
  port :clk => [:ord_mtiar_latch, :clk]
  port :rst => [:ord_mtiar_latch, :rst]
  port :ord_mtiar_latch_act => [:ord_mtiar_latch, :act]
  port :func_sl_force => [:ord_mtiar_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_mtiar_latch, :thold_b]
  port :d_mode_dc => [:ord_mtiar_latch, :d_mode]
  port :sg_0 => [:ord_mtiar_latch, :sg]
  port :delay_lclkr_dc => [:ord_mtiar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_mtiar_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_mtiar_latch, :mpw2_b]
  port :ord_mtiar_latch_scin => [:ord_mtiar_latch, :scin]
  port :ord_mtiar_d => [:ord_mtiar_latch, :din]
  port [:ord_mtiar_latch, :scout] => :ord_mtiar_latch_scout
  port [:ord_mtiar_latch, :dout] => :ord_mtiar_q

  instance :ord_instr_latch, TriRlmregP26
  port :vdd => [:ord_instr_latch, :vd]
  port :gnd => [:ord_instr_latch, :gd]
  port :clk => [:ord_instr_latch, :clk]
  port :rst => [:ord_instr_latch, :rst]
  port :ex1_ord_valid => [:ord_instr_latch, :act]
  port :func_sl_force => [:ord_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_instr_latch, :thold_b]
  port :d_mode_dc => [:ord_instr_latch, :d_mode]
  port :sg_0 => [:ord_instr_latch, :sg]
  port :delay_lclkr_dc => [:ord_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_instr_latch, :mpw2_b]
  port :ord_instr_latch_scin => [:ord_instr_latch, :scin]
  port :ord_instr_d => [:ord_instr_latch, :din]
  port [:ord_instr_latch, :scout] => :ord_instr_latch_scout
  port [:ord_instr_latch, :dout] => :ord_instr_q

  instance :ex2_is_erativax_latch, TriRlmlatchP
  port :vdd => [:ex2_is_erativax_latch, :vd]
  port :gnd => [:ex2_is_erativax_latch, :gd]
  port :clk => [:ex2_is_erativax_latch, :clk]
  port :rst => [:ex2_is_erativax_latch, :rst]
  port :ex1_ord_act => [:ex2_is_erativax_latch, :act]
  port :func_sl_force => [:ex2_is_erativax_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_erativax_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_erativax_latch, :d_mode]
  port :sg_0 => [:ex2_is_erativax_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_erativax_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_erativax_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_erativax_latch, :mpw2_b]
  port :ex2_is_erativax_latch_scin => [:ex2_is_erativax_latch, :scin]
  port :ex1_is_erativax => [:ex2_is_erativax_latch, :din]
  port [:ex2_is_erativax_latch, :scout] => :ex2_is_erativax_latch_scout
  port [:ex2_is_erativax_latch, :dout] => :ex2_is_erativax_q

  instance :xu0_iu_mtiar_latch, TriRlmregP29
  port :vdd => [:xu0_iu_mtiar_latch, :vd]
  port :gnd => [:xu0_iu_mtiar_latch, :gd]
  port :clk => [:xu0_iu_mtiar_latch, :clk]
  port :rst => [:xu0_iu_mtiar_latch, :rst]
  port :xu0_iu_mtiar_latch_act => [:xu0_iu_mtiar_latch, :act]
  port :func_sl_force => [:xu0_iu_mtiar_latch, :force_t]
  port :func_sl_thold_0_b => [:xu0_iu_mtiar_latch, :thold_b]
  port :d_mode_dc => [:xu0_iu_mtiar_latch, :d_mode]
  port :sg_0 => [:xu0_iu_mtiar_latch, :sg]
  port :delay_lclkr_dc => [:xu0_iu_mtiar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu0_iu_mtiar_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu0_iu_mtiar_latch, :mpw2_b]
  port :xu0_iu_mtiar_latch_scin => [:xu0_iu_mtiar_latch, :scin]
  port :xu0_iu_mtiar_d => [:xu0_iu_mtiar_latch, :din]
  port [:xu0_iu_mtiar_latch, :scout] => :xu0_iu_mtiar_latch_scout
  port [:xu0_iu_mtiar_latch, :dout] => :xu0_iu_mtiar_q

  instance :ord_is_cp_next_latch, TriRlmlatchP
  port :vdd => [:ord_is_cp_next_latch, :vd]
  port :gnd => [:ord_is_cp_next_latch, :gd]
  port :clk => [:ord_is_cp_next_latch, :clk]
  port :rst => [:ord_is_cp_next_latch, :rst]
  port :ord_is_cp_next_latch_act => [:ord_is_cp_next_latch, :act]
  port :func_sl_force => [:ord_is_cp_next_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_is_cp_next_latch, :thold_b]
  port :d_mode_dc => [:ord_is_cp_next_latch, :d_mode]
  port :sg_0 => [:ord_is_cp_next_latch, :sg]
  port :delay_lclkr_dc => [:ord_is_cp_next_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_is_cp_next_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_is_cp_next_latch, :mpw2_b]
  port :ord_is_cp_next_latch_scin => [:ord_is_cp_next_latch, :scin]
  port :ord_is_cp_next => [:ord_is_cp_next_latch, :din]
  port [:ord_is_cp_next_latch, :scout] => :ord_is_cp_next_latch_scout
  port [:ord_is_cp_next_latch, :dout] => :ord_is_cp_next_q

  instance :ord_flush_1_latch, TriRlmlatchP
  port :vdd => [:ord_flush_1_latch, :vd]
  port :gnd => [:ord_flush_1_latch, :gd]
  port :clk => [:ord_flush_1_latch, :clk]
  port :rst => [:ord_flush_1_latch, :rst]
  port :ord_flush_1_latch_act => [:ord_flush_1_latch, :act]
  port :func_sl_force => [:ord_flush_1_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_flush_1_latch, :thold_b]
  port :d_mode_dc => [:ord_flush_1_latch, :d_mode]
  port :sg_0 => [:ord_flush_1_latch, :sg]
  port :delay_lclkr_dc => [:ord_flush_1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_flush_1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_flush_1_latch, :mpw2_b]
  port :ord_flush_1_latch_scin => [:ord_flush_1_latch, :scin]
  port :ord_spec_flush => [:ord_flush_1_latch, :din]
  port [:ord_flush_1_latch, :scout] => :ord_flush_1_latch_scout
  port [:ord_flush_1_latch, :dout] => :ord_flush_1_q

  instance :ord_flush_2_latch, TriRlmlatchP
  port :vdd => [:ord_flush_2_latch, :vd]
  port :gnd => [:ord_flush_2_latch, :gd]
  port :clk => [:ord_flush_2_latch, :clk]
  port :rst => [:ord_flush_2_latch, :rst]
  port :ord_flush_2_latch_act => [:ord_flush_2_latch, :act]
  port :func_sl_force => [:ord_flush_2_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_flush_2_latch, :thold_b]
  port :d_mode_dc => [:ord_flush_2_latch, :d_mode]
  port :sg_0 => [:ord_flush_2_latch, :sg]
  port :delay_lclkr_dc => [:ord_flush_2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_flush_2_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_flush_2_latch, :mpw2_b]
  port :ord_flush_2_latch_scin => [:ord_flush_2_latch, :scin]
  port :ord_flush_1_q => [:ord_flush_2_latch, :din]
  port [:ord_flush_2_latch, :scout] => :ord_flush_2_latch_scout
  port [:ord_flush_2_latch, :dout] => :ord_flush_2_q

  instance :spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, TriRlmregP13
  port :vdd => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :vd]
  port :gnd => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :gd]
  port :clk => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :clk]
  port :rst => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :rst]
  port :spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_act => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :act]
  port :func_sl_force => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :thold_b]
  port :d_mode_dc => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :d_mode]
  port :sg_0 => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :sg]
  port :delay_lclkr_dc => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :mpw2_b]
  port :spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_scin => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :scin]
  port :spr_mmucr0_tlbsel_d_0 => [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :din]
  port [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :scout] => :spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_scout
  port [:spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch, :dout] => :spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_dout

  instance :mm_xu_tlbwe_binv_latch, TriRlmlatchP
  port :vdd => [:mm_xu_tlbwe_binv_latch, :vd]
  port :gnd => [:mm_xu_tlbwe_binv_latch, :gd]
  port :clk => [:mm_xu_tlbwe_binv_latch, :clk]
  port :rst => [:mm_xu_tlbwe_binv_latch, :rst]
  port :mm_xu_tlbwe_binv_latch_act => [:mm_xu_tlbwe_binv_latch, :act]
  port :func_sl_force => [:mm_xu_tlbwe_binv_latch, :force_t]
  port :func_sl_thold_0_b => [:mm_xu_tlbwe_binv_latch, :thold_b]
  port :d_mode_dc => [:mm_xu_tlbwe_binv_latch, :d_mode]
  port :sg_0 => [:mm_xu_tlbwe_binv_latch, :sg]
  port :delay_lclkr_dc => [:mm_xu_tlbwe_binv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mm_xu_tlbwe_binv_latch, :mpw1_b]
  port :mpw2_dc_b => [:mm_xu_tlbwe_binv_latch, :mpw2_b]
  port :mm_xu_tlbwe_binv_latch_scin => [:mm_xu_tlbwe_binv_latch, :scin]
  port :mm_xu_tlbwe_binv => [:mm_xu_tlbwe_binv_latch, :din]
  port [:mm_xu_tlbwe_binv_latch, :scout] => :mm_xu_tlbwe_binv_latch_scout
  port [:mm_xu_tlbwe_binv_latch, :dout] => :mm_xu_tlbwe_binv_q

  instance :ex2_instr_latch, TriRlmregP26
  port :vdd => [:ex2_instr_latch, :vd]
  port :gnd => [:ex2_instr_latch, :gd]
  port :clk => [:ex2_instr_latch, :clk]
  port :rst => [:ex2_instr_latch, :rst]
  port :ex2_instr_latch_act => [:ex2_instr_latch, :act]
  port :func_sl_force => [:ex2_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_instr_latch, :thold_b]
  port :d_mode_dc => [:ex2_instr_latch, :d_mode]
  port :sg_0 => [:ex2_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_instr_latch, :mpw2_b]
  port :ex2_instr_latch_scin => [:ex2_instr_latch, :scin]
  port :ex1_instr_q => [:ex2_instr_latch, :din]
  port [:ex2_instr_latch, :scout] => :ex2_instr_latch_scout
  port [:ex2_instr_latch, :dout] => :ex2_instr_q

  instance :ex3_instr_latch, TriRlmregP26
  port :vdd => [:ex3_instr_latch, :vd]
  port :gnd => [:ex3_instr_latch, :gd]
  port :clk => [:ex3_instr_latch, :clk]
  port :rst => [:ex3_instr_latch, :rst]
  port :ex3_instr_latch_act => [:ex3_instr_latch, :act]
  port :func_sl_force => [:ex3_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_instr_latch, :thold_b]
  port :d_mode_dc => [:ex3_instr_latch, :d_mode]
  port :sg_0 => [:ex3_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_instr_latch, :mpw2_b]
  port :ex3_instr_latch_scin => [:ex3_instr_latch, :scin]
  port :ex2_instr_q => [:ex3_instr_latch, :din]
  port [:ex3_instr_latch, :scout] => :ex3_instr_latch_scout
  port [:ex3_instr_latch, :dout] => :ex3_instr_q

  instance :ex4_instr_latch, TriRlmregP26
  port :vdd => [:ex4_instr_latch, :vd]
  port :gnd => [:ex4_instr_latch, :gd]
  port :clk => [:ex4_instr_latch, :clk]
  port :rst => [:ex4_instr_latch, :rst]
  port :ex4_instr_latch_act => [:ex4_instr_latch, :act]
  port :func_sl_force => [:ex4_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_instr_latch, :thold_b]
  port :d_mode_dc => [:ex4_instr_latch, :d_mode]
  port :sg_0 => [:ex4_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex4_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_instr_latch, :mpw2_b]
  port :ex4_instr_latch_scin => [:ex4_instr_latch, :scin]
  port :ex3_instr_q => [:ex4_instr_latch, :din]
  port [:ex4_instr_latch, :scout] => :ex4_instr_latch_scout
  port [:ex4_instr_latch, :dout] => :ex4_instr_q

  instance :ex4_hpriv_latch, TriRlmlatchP
  port :vdd => [:ex4_hpriv_latch, :vd]
  port :gnd => [:ex4_hpriv_latch, :gd]
  port :clk => [:ex4_hpriv_latch, :clk]
  port :rst => [:ex4_hpriv_latch, :rst]
  port :ex4_hpriv_latch_act => [:ex4_hpriv_latch, :act]
  port :func_sl_force => [:ex4_hpriv_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_hpriv_latch, :thold_b]
  port :d_mode_dc => [:ex4_hpriv_latch, :d_mode]
  port :sg_0 => [:ex4_hpriv_latch, :sg]
  port :delay_lclkr_dc => [:ex4_hpriv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_hpriv_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_hpriv_latch, :mpw2_b]
  port :ex4_hpriv_latch_scin => [:ex4_hpriv_latch, :scin]
  port :ex3_hpriv => [:ex4_hpriv_latch, :din]
  port [:ex4_hpriv_latch, :scout] => :ex4_hpriv_latch_scout
  port [:ex4_hpriv_latch, :dout] => :ex4_hpriv_q

  instance :ex2_any_popcnt_latch, TriRlmlatchP
  port :vdd => [:ex2_any_popcnt_latch, :vd]
  port :gnd => [:ex2_any_popcnt_latch, :gd]
  port :clk => [:ex2_any_popcnt_latch, :clk]
  port :rst => [:ex2_any_popcnt_latch, :rst]
  port :ex2_any_popcnt_latch_act => [:ex2_any_popcnt_latch, :act]
  port :func_sl_force => [:ex2_any_popcnt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_any_popcnt_latch, :thold_b]
  port :d_mode_dc => [:ex2_any_popcnt_latch, :d_mode]
  port :sg_0 => [:ex2_any_popcnt_latch, :sg]
  port :delay_lclkr_dc => [:ex2_any_popcnt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_any_popcnt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_any_popcnt_latch, :mpw2_b]
  port :ex2_any_popcnt_latch_scin => [:ex2_any_popcnt_latch, :scin]
  port :ex1_any_popcnt => [:ex2_any_popcnt_latch, :din]
  port [:ex2_any_popcnt_latch, :scout] => :ex2_any_popcnt_latch_scout
  port [:ex2_any_popcnt_latch, :dout] => :ex2_any_popcnt_q

  instance :ex3_any_popcnt_latch, TriRlmlatchP
  port :vdd => [:ex3_any_popcnt_latch, :vd]
  port :gnd => [:ex3_any_popcnt_latch, :gd]
  port :clk => [:ex3_any_popcnt_latch, :clk]
  port :rst => [:ex3_any_popcnt_latch, :rst]
  port :ex3_any_popcnt_latch_act => [:ex3_any_popcnt_latch, :act]
  port :func_sl_force => [:ex3_any_popcnt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_any_popcnt_latch, :thold_b]
  port :d_mode_dc => [:ex3_any_popcnt_latch, :d_mode]
  port :sg_0 => [:ex3_any_popcnt_latch, :sg]
  port :delay_lclkr_dc => [:ex3_any_popcnt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_any_popcnt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_any_popcnt_latch, :mpw2_b]
  port :ex3_any_popcnt_latch_scin => [:ex3_any_popcnt_latch, :scin]
  port :ex2_any_popcnt_q => [:ex3_any_popcnt_latch, :din]
  port [:ex3_any_popcnt_latch, :scout] => :ex3_any_popcnt_latch_scout
  port [:ex3_any_popcnt_latch, :dout] => :ex3_any_popcnt_q

  instance :ex4_any_popcnt_latch, TriRlmlatchP
  port :vdd => [:ex4_any_popcnt_latch, :vd]
  port :gnd => [:ex4_any_popcnt_latch, :gd]
  port :clk => [:ex4_any_popcnt_latch, :clk]
  port :rst => [:ex4_any_popcnt_latch, :rst]
  port :ex4_any_popcnt_latch_act => [:ex4_any_popcnt_latch, :act]
  port :func_sl_force => [:ex4_any_popcnt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_any_popcnt_latch, :thold_b]
  port :d_mode_dc => [:ex4_any_popcnt_latch, :d_mode]
  port :sg_0 => [:ex4_any_popcnt_latch, :sg]
  port :delay_lclkr_dc => [:ex4_any_popcnt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_any_popcnt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_any_popcnt_latch, :mpw2_b]
  port :ex4_any_popcnt_latch_scin => [:ex4_any_popcnt_latch, :scin]
  port :ex3_any_popcnt_q => [:ex4_any_popcnt_latch, :din]
  port [:ex4_any_popcnt_latch, :scout] => :ex4_any_popcnt_latch_scout
  port [:ex4_any_popcnt_latch, :dout] => :ex4_any_popcnt_q

  instance :ex2_any_cntlz_latch, TriRlmlatchP
  port :vdd => [:ex2_any_cntlz_latch, :vd]
  port :gnd => [:ex2_any_cntlz_latch, :gd]
  port :clk => [:ex2_any_cntlz_latch, :clk]
  port :rst => [:ex2_any_cntlz_latch, :rst]
  port :ex2_any_cntlz_latch_act => [:ex2_any_cntlz_latch, :act]
  port :func_sl_force => [:ex2_any_cntlz_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_any_cntlz_latch, :thold_b]
  port :d_mode_dc => [:ex2_any_cntlz_latch, :d_mode]
  port :sg_0 => [:ex2_any_cntlz_latch, :sg]
  port :delay_lclkr_dc => [:ex2_any_cntlz_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_any_cntlz_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_any_cntlz_latch, :mpw2_b]
  port :ex2_any_cntlz_latch_scin => [:ex2_any_cntlz_latch, :scin]
  port :ex1_any_cntlz => [:ex2_any_cntlz_latch, :din]
  port [:ex2_any_cntlz_latch, :scout] => :ex2_any_cntlz_latch_scout
  port [:ex2_any_cntlz_latch, :dout] => :ex2_any_cntlz_q

  instance :ex3_any_cntlz_latch, TriRlmlatchP
  port :vdd => [:ex3_any_cntlz_latch, :vd]
  port :gnd => [:ex3_any_cntlz_latch, :gd]
  port :clk => [:ex3_any_cntlz_latch, :clk]
  port :rst => [:ex3_any_cntlz_latch, :rst]
  port :ex3_any_cntlz_latch_act => [:ex3_any_cntlz_latch, :act]
  port :func_sl_force => [:ex3_any_cntlz_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_any_cntlz_latch, :thold_b]
  port :d_mode_dc => [:ex3_any_cntlz_latch, :d_mode]
  port :sg_0 => [:ex3_any_cntlz_latch, :sg]
  port :delay_lclkr_dc => [:ex3_any_cntlz_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_any_cntlz_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_any_cntlz_latch, :mpw2_b]
  port :ex3_any_cntlz_latch_scin => [:ex3_any_cntlz_latch, :scin]
  port :ex2_any_cntlz_q => [:ex3_any_cntlz_latch, :din]
  port [:ex3_any_cntlz_latch, :scout] => :ex3_any_cntlz_latch_scout
  port [:ex3_any_cntlz_latch, :dout] => :ex3_any_cntlz_q

  instance :ex2_is_bpermd_latch, TriRlmlatchP
  port :vdd => [:ex2_is_bpermd_latch, :vd]
  port :gnd => [:ex2_is_bpermd_latch, :gd]
  port :clk => [:ex2_is_bpermd_latch, :clk]
  port :rst => [:ex2_is_bpermd_latch, :rst]
  port :ex2_is_bpermd_latch_act => [:ex2_is_bpermd_latch, :act]
  port :func_sl_force => [:ex2_is_bpermd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_bpermd_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_bpermd_latch, :d_mode]
  port :sg_0 => [:ex2_is_bpermd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_bpermd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_bpermd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_bpermd_latch, :mpw2_b]
  port :ex2_is_bpermd_latch_scin => [:ex2_is_bpermd_latch, :scin]
  port :ex1_is_bpermd => [:ex2_is_bpermd_latch, :din]
  port [:ex2_is_bpermd_latch, :scout] => :ex2_is_bpermd_latch_scout
  port [:ex2_is_bpermd_latch, :dout] => :ex2_is_bpermd_q

  instance :ex3_is_bpermd_latch, TriRlmlatchP
  port :vdd => [:ex3_is_bpermd_latch, :vd]
  port :gnd => [:ex3_is_bpermd_latch, :gd]
  port :clk => [:ex3_is_bpermd_latch, :clk]
  port :rst => [:ex3_is_bpermd_latch, :rst]
  port :ex3_is_bpermd_latch_act => [:ex3_is_bpermd_latch, :act]
  port :func_sl_force => [:ex3_is_bpermd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_bpermd_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_bpermd_latch, :d_mode]
  port :sg_0 => [:ex3_is_bpermd_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_bpermd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_bpermd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_bpermd_latch, :mpw2_b]
  port :ex3_is_bpermd_latch_scin => [:ex3_is_bpermd_latch, :scin]
  port :ex2_is_bpermd_q => [:ex3_is_bpermd_latch, :din]
  port [:ex3_is_bpermd_latch, :scout] => :ex3_is_bpermd_latch_scout
  port [:ex3_is_bpermd_latch, :dout] => :ex3_is_bpermd_q

  instance :ex2_is_dlmzb_latch, TriRlmlatchP
  port :vdd => [:ex2_is_dlmzb_latch, :vd]
  port :gnd => [:ex2_is_dlmzb_latch, :gd]
  port :clk => [:ex2_is_dlmzb_latch, :clk]
  port :rst => [:ex2_is_dlmzb_latch, :rst]
  port :ex2_is_dlmzb_latch_act => [:ex2_is_dlmzb_latch, :act]
  port :func_sl_force => [:ex2_is_dlmzb_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_dlmzb_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_dlmzb_latch, :d_mode]
  port :sg_0 => [:ex2_is_dlmzb_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_dlmzb_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_dlmzb_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_dlmzb_latch, :mpw2_b]
  port :ex2_is_dlmzb_latch_scin => [:ex2_is_dlmzb_latch, :scin]
  port :ex1_is_dlmzb => [:ex2_is_dlmzb_latch, :din]
  port [:ex2_is_dlmzb_latch, :scout] => :ex2_is_dlmzb_latch_scout
  port [:ex2_is_dlmzb_latch, :dout] => :ex2_is_dlmzb_q

  instance :ex3_is_dlmzb_latch, TriRlmlatchP
  port :vdd => [:ex3_is_dlmzb_latch, :vd]
  port :gnd => [:ex3_is_dlmzb_latch, :gd]
  port :clk => [:ex3_is_dlmzb_latch, :clk]
  port :rst => [:ex3_is_dlmzb_latch, :rst]
  port :ex3_is_dlmzb_latch_act => [:ex3_is_dlmzb_latch, :act]
  port :func_sl_force => [:ex3_is_dlmzb_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_dlmzb_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_dlmzb_latch, :d_mode]
  port :sg_0 => [:ex3_is_dlmzb_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_dlmzb_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_dlmzb_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_dlmzb_latch, :mpw2_b]
  port :ex3_is_dlmzb_latch_scin => [:ex3_is_dlmzb_latch, :scin]
  port :ex2_is_dlmzb_q => [:ex3_is_dlmzb_latch, :din]
  port [:ex3_is_dlmzb_latch, :scout] => :ex3_is_dlmzb_latch_scout
  port [:ex3_is_dlmzb_latch, :dout] => :ex3_is_dlmzb_q

  instance :ex2_mul_multicyc_latch, TriRlmlatchP
  port :vdd => [:ex2_mul_multicyc_latch, :vd]
  port :gnd => [:ex2_mul_multicyc_latch, :gd]
  port :clk => [:ex2_mul_multicyc_latch, :clk]
  port :rst => [:ex2_mul_multicyc_latch, :rst]
  port :ex2_mul_multicyc_latch_act => [:ex2_mul_multicyc_latch, :act]
  port :func_sl_force => [:ex2_mul_multicyc_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mul_multicyc_latch, :thold_b]
  port :d_mode_dc => [:ex2_mul_multicyc_latch, :d_mode]
  port :sg_0 => [:ex2_mul_multicyc_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mul_multicyc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mul_multicyc_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mul_multicyc_latch, :mpw2_b]
  port :ex2_mul_multicyc_latch_scin => [:ex2_mul_multicyc_latch, :scin]
  port :ex1_mul_multicyc => [:ex2_mul_multicyc_latch, :din]
  port [:ex2_mul_multicyc_latch, :scout] => :ex2_mul_multicyc_latch_scout
  port [:ex2_mul_multicyc_latch, :dout] => :ex2_mul_multicyc_q

  instance :ex3_mul_multicyc_latch, TriRlmlatchP
  port :vdd => [:ex3_mul_multicyc_latch, :vd]
  port :gnd => [:ex3_mul_multicyc_latch, :gd]
  port :clk => [:ex3_mul_multicyc_latch, :clk]
  port :rst => [:ex3_mul_multicyc_latch, :rst]
  port :ex3_mul_multicyc_latch_act => [:ex3_mul_multicyc_latch, :act]
  port :func_sl_force => [:ex3_mul_multicyc_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mul_multicyc_latch, :thold_b]
  port :d_mode_dc => [:ex3_mul_multicyc_latch, :d_mode]
  port :sg_0 => [:ex3_mul_multicyc_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mul_multicyc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mul_multicyc_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mul_multicyc_latch, :mpw2_b]
  port :ex3_mul_multicyc_latch_scin => [:ex3_mul_multicyc_latch, :scin]
  port :ex2_mul_multicyc_q => [:ex3_mul_multicyc_latch, :din]
  port [:ex3_mul_multicyc_latch, :scout] => :ex3_mul_multicyc_latch_scout
  port [:ex3_mul_multicyc_latch, :dout] => :ex3_mul_multicyc_q

  instance :ex2_mul_2c_latch, TriRlmlatchP
  port :vdd => [:ex2_mul_2c_latch, :vd]
  port :gnd => [:ex2_mul_2c_latch, :gd]
  port :clk => [:ex2_mul_2c_latch, :clk]
  port :rst => [:ex2_mul_2c_latch, :rst]
  port :ex2_mul_2c_latch_act => [:ex2_mul_2c_latch, :act]
  port :func_sl_force => [:ex2_mul_2c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mul_2c_latch, :thold_b]
  port :d_mode_dc => [:ex2_mul_2c_latch, :d_mode]
  port :sg_0 => [:ex2_mul_2c_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mul_2c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mul_2c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mul_2c_latch, :mpw2_b]
  port :ex2_mul_2c_latch_scin => [:ex2_mul_2c_latch, :scin]
  port :ex1_mul_2c => [:ex2_mul_2c_latch, :din]
  port [:ex2_mul_2c_latch, :scout] => :ex2_mul_2c_latch_scout
  port [:ex2_mul_2c_latch, :dout] => :ex2_mul_2c_q

  instance :ex2_mul_3c_latch, TriRlmlatchP
  port :vdd => [:ex2_mul_3c_latch, :vd]
  port :gnd => [:ex2_mul_3c_latch, :gd]
  port :clk => [:ex2_mul_3c_latch, :clk]
  port :rst => [:ex2_mul_3c_latch, :rst]
  port :ex2_mul_3c_latch_act => [:ex2_mul_3c_latch, :act]
  port :func_sl_force => [:ex2_mul_3c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mul_3c_latch, :thold_b]
  port :d_mode_dc => [:ex2_mul_3c_latch, :d_mode]
  port :sg_0 => [:ex2_mul_3c_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mul_3c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mul_3c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mul_3c_latch, :mpw2_b]
  port :ex2_mul_3c_latch_scin => [:ex2_mul_3c_latch, :scin]
  port :ex1_mul_3c => [:ex2_mul_3c_latch, :din]
  port [:ex2_mul_3c_latch, :scout] => :ex2_mul_3c_latch_scout
  port [:ex2_mul_3c_latch, :dout] => :ex2_mul_3c_q

  instance :ex2_mul_4c_latch, TriRlmlatchP
  port :vdd => [:ex2_mul_4c_latch, :vd]
  port :gnd => [:ex2_mul_4c_latch, :gd]
  port :clk => [:ex2_mul_4c_latch, :clk]
  port :rst => [:ex2_mul_4c_latch, :rst]
  port :ex2_mul_4c_latch_act => [:ex2_mul_4c_latch, :act]
  port :func_sl_force => [:ex2_mul_4c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_mul_4c_latch, :thold_b]
  port :d_mode_dc => [:ex2_mul_4c_latch, :d_mode]
  port :sg_0 => [:ex2_mul_4c_latch, :sg]
  port :delay_lclkr_dc => [:ex2_mul_4c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_mul_4c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_mul_4c_latch, :mpw2_b]
  port :ex2_mul_4c_latch_scin => [:ex2_mul_4c_latch, :scin]
  port :ex1_mul_4c => [:ex2_mul_4c_latch, :din]
  port [:ex2_mul_4c_latch, :scout] => :ex2_mul_4c_latch_scout
  port [:ex2_mul_4c_latch, :dout] => :ex2_mul_4c_q

  instance :ex3_mul_2c_latch, TriRlmlatchP
  port :vdd => [:ex3_mul_2c_latch, :vd]
  port :gnd => [:ex3_mul_2c_latch, :gd]
  port :clk => [:ex3_mul_2c_latch, :clk]
  port :rst => [:ex3_mul_2c_latch, :rst]
  port :ex3_mul_2c_latch_act => [:ex3_mul_2c_latch, :act]
  port :func_sl_force => [:ex3_mul_2c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mul_2c_latch, :thold_b]
  port :d_mode_dc => [:ex3_mul_2c_latch, :d_mode]
  port :sg_0 => [:ex3_mul_2c_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mul_2c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mul_2c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mul_2c_latch, :mpw2_b]
  port :ex3_mul_2c_latch_scin => [:ex3_mul_2c_latch, :scin]
  port :ex2_mul_2c_q => [:ex3_mul_2c_latch, :din]
  port [:ex3_mul_2c_latch, :scout] => :ex3_mul_2c_latch_scout
  port [:ex3_mul_2c_latch, :dout] => :ex3_mul_2c_q

  instance :ex3_mul_3c_latch, TriRlmlatchP
  port :vdd => [:ex3_mul_3c_latch, :vd]
  port :gnd => [:ex3_mul_3c_latch, :gd]
  port :clk => [:ex3_mul_3c_latch, :clk]
  port :rst => [:ex3_mul_3c_latch, :rst]
  port :ex3_mul_3c_latch_act => [:ex3_mul_3c_latch, :act]
  port :func_sl_force => [:ex3_mul_3c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mul_3c_latch, :thold_b]
  port :d_mode_dc => [:ex3_mul_3c_latch, :d_mode]
  port :sg_0 => [:ex3_mul_3c_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mul_3c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mul_3c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mul_3c_latch, :mpw2_b]
  port :ex3_mul_3c_latch_scin => [:ex3_mul_3c_latch, :scin]
  port :ex2_mul_3c_q => [:ex3_mul_3c_latch, :din]
  port [:ex3_mul_3c_latch, :scout] => :ex3_mul_3c_latch_scout
  port [:ex3_mul_3c_latch, :dout] => :ex3_mul_3c_q

  instance :ex3_mul_4c_latch, TriRlmlatchP
  port :vdd => [:ex3_mul_4c_latch, :vd]
  port :gnd => [:ex3_mul_4c_latch, :gd]
  port :clk => [:ex3_mul_4c_latch, :clk]
  port :rst => [:ex3_mul_4c_latch, :rst]
  port :ex3_mul_4c_latch_act => [:ex3_mul_4c_latch, :act]
  port :func_sl_force => [:ex3_mul_4c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_mul_4c_latch, :thold_b]
  port :d_mode_dc => [:ex3_mul_4c_latch, :d_mode]
  port :sg_0 => [:ex3_mul_4c_latch, :sg]
  port :delay_lclkr_dc => [:ex3_mul_4c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_mul_4c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_mul_4c_latch, :mpw2_b]
  port :ex3_mul_4c_latch_scin => [:ex3_mul_4c_latch, :scin]
  port :ex2_mul_4c_q => [:ex3_mul_4c_latch, :din]
  port [:ex3_mul_4c_latch, :scout] => :ex3_mul_4c_latch_scout
  port [:ex3_mul_4c_latch, :dout] => :ex3_mul_4c_q

  instance :ex4_mul_2c_latch, TriRlmlatchP
  port :vdd => [:ex4_mul_2c_latch, :vd]
  port :gnd => [:ex4_mul_2c_latch, :gd]
  port :clk => [:ex4_mul_2c_latch, :clk]
  port :rst => [:ex4_mul_2c_latch, :rst]
  port :ex4_mul_2c_latch_act => [:ex4_mul_2c_latch, :act]
  port :func_sl_force => [:ex4_mul_2c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_mul_2c_latch, :thold_b]
  port :d_mode_dc => [:ex4_mul_2c_latch, :d_mode]
  port :sg_0 => [:ex4_mul_2c_latch, :sg]
  port :delay_lclkr_dc => [:ex4_mul_2c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mul_2c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mul_2c_latch, :mpw2_b]
  port :ex4_mul_2c_latch_scin => [:ex4_mul_2c_latch, :scin]
  port :ex4_mul_2c_d => [:ex4_mul_2c_latch, :din]
  port [:ex4_mul_2c_latch, :scout] => :ex4_mul_2c_latch_scout
  port [:ex4_mul_2c_latch, :dout] => :ex4_mul_2c_q

  instance :ex4_mul_3c_latch, TriRlmlatchP
  port :vdd => [:ex4_mul_3c_latch, :vd]
  port :gnd => [:ex4_mul_3c_latch, :gd]
  port :clk => [:ex4_mul_3c_latch, :clk]
  port :rst => [:ex4_mul_3c_latch, :rst]
  port :ex4_mul_3c_latch_act => [:ex4_mul_3c_latch, :act]
  port :func_sl_force => [:ex4_mul_3c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_mul_3c_latch, :thold_b]
  port :d_mode_dc => [:ex4_mul_3c_latch, :d_mode]
  port :sg_0 => [:ex4_mul_3c_latch, :sg]
  port :delay_lclkr_dc => [:ex4_mul_3c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mul_3c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mul_3c_latch, :mpw2_b]
  port :ex4_mul_3c_latch_scin => [:ex4_mul_3c_latch, :scin]
  port :ex4_mul_3c_d => [:ex4_mul_3c_latch, :din]
  port [:ex4_mul_3c_latch, :scout] => :ex4_mul_3c_latch_scout
  port [:ex4_mul_3c_latch, :dout] => :ex4_mul_3c_q

  instance :ex4_mul_4c_latch, TriRlmlatchP
  port :vdd => [:ex4_mul_4c_latch, :vd]
  port :gnd => [:ex4_mul_4c_latch, :gd]
  port :clk => [:ex4_mul_4c_latch, :clk]
  port :rst => [:ex4_mul_4c_latch, :rst]
  port :ex4_mul_4c_latch_act => [:ex4_mul_4c_latch, :act]
  port :func_sl_force => [:ex4_mul_4c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_mul_4c_latch, :thold_b]
  port :d_mode_dc => [:ex4_mul_4c_latch, :d_mode]
  port :sg_0 => [:ex4_mul_4c_latch, :sg]
  port :delay_lclkr_dc => [:ex4_mul_4c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_mul_4c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_mul_4c_latch, :mpw2_b]
  port :ex4_mul_4c_latch_scin => [:ex4_mul_4c_latch, :scin]
  port :ex4_mul_4c_d => [:ex4_mul_4c_latch, :din]
  port [:ex4_mul_4c_latch, :scout] => :ex4_mul_4c_latch_scout
  port [:ex4_mul_4c_latch, :dout] => :ex4_mul_4c_q

  instance :ex5_mul_3c_latch, TriRlmlatchP
  port :vdd => [:ex5_mul_3c_latch, :vd]
  port :gnd => [:ex5_mul_3c_latch, :gd]
  port :clk => [:ex5_mul_3c_latch, :clk]
  port :rst => [:ex5_mul_3c_latch, :rst]
  port :ex5_mul_3c_latch_act => [:ex5_mul_3c_latch, :act]
  port :func_sl_force => [:ex5_mul_3c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_mul_3c_latch, :thold_b]
  port :d_mode_dc => [:ex5_mul_3c_latch, :d_mode]
  port :sg_0 => [:ex5_mul_3c_latch, :sg]
  port :delay_lclkr_dc => [:ex5_mul_3c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_mul_3c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_mul_3c_latch, :mpw2_b]
  port :ex5_mul_3c_latch_scin => [:ex5_mul_3c_latch, :scin]
  port :ex5_mul_3c_d => [:ex5_mul_3c_latch, :din]
  port [:ex5_mul_3c_latch, :scout] => :ex5_mul_3c_latch_scout
  port [:ex5_mul_3c_latch, :dout] => :ex5_mul_3c_q

  instance :ex5_mul_4c_latch, TriRlmlatchP
  port :vdd => [:ex5_mul_4c_latch, :vd]
  port :gnd => [:ex5_mul_4c_latch, :gd]
  port :clk => [:ex5_mul_4c_latch, :clk]
  port :rst => [:ex5_mul_4c_latch, :rst]
  port :ex5_mul_4c_latch_act => [:ex5_mul_4c_latch, :act]
  port :func_sl_force => [:ex5_mul_4c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_mul_4c_latch, :thold_b]
  port :d_mode_dc => [:ex5_mul_4c_latch, :d_mode]
  port :sg_0 => [:ex5_mul_4c_latch, :sg]
  port :delay_lclkr_dc => [:ex5_mul_4c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_mul_4c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_mul_4c_latch, :mpw2_b]
  port :ex5_mul_4c_latch_scin => [:ex5_mul_4c_latch, :scin]
  port :ex5_mul_4c_d => [:ex5_mul_4c_latch, :din]
  port [:ex5_mul_4c_latch, :scout] => :ex5_mul_4c_latch_scout
  port [:ex5_mul_4c_latch, :dout] => :ex5_mul_4c_q

  instance :ex6_mul_4c_latch, TriRlmlatchP
  port :vdd => [:ex6_mul_4c_latch, :vd]
  port :gnd => [:ex6_mul_4c_latch, :gd]
  port :clk => [:ex6_mul_4c_latch, :clk]
  port :rst => [:ex6_mul_4c_latch, :rst]
  port :ex6_mul_4c_latch_act => [:ex6_mul_4c_latch, :act]
  port :func_sl_force => [:ex6_mul_4c_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_mul_4c_latch, :thold_b]
  port :d_mode_dc => [:ex6_mul_4c_latch, :d_mode]
  port :sg_0 => [:ex6_mul_4c_latch, :sg]
  port :delay_lclkr_dc => [:ex6_mul_4c_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_mul_4c_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_mul_4c_latch, :mpw2_b]
  port :ex6_mul_4c_latch_scin => [:ex6_mul_4c_latch, :scin]
  port :ex6_mul_4c_d => [:ex6_mul_4c_latch, :din]
  port [:ex6_mul_4c_latch, :scout] => :ex6_mul_4c_latch_scout
  port [:ex6_mul_4c_latch, :dout] => :ex6_mul_4c_q

  instance :exx_mul_tid_latch, TriRlmregP29
  port :vdd => [:exx_mul_tid_latch, :vd]
  port :gnd => [:exx_mul_tid_latch, :gd]
  port :clk => [:exx_mul_tid_latch, :clk]
  port :rst => [:exx_mul_tid_latch, :rst]
  port :exx_mul_tid_latch_act => [:exx_mul_tid_latch, :act]
  port :func_sl_force => [:exx_mul_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:exx_mul_tid_latch, :thold_b]
  port :d_mode_dc => [:exx_mul_tid_latch, :d_mode]
  port :sg_0 => [:exx_mul_tid_latch, :sg]
  port :delay_lclkr_dc => [:exx_mul_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:exx_mul_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:exx_mul_tid_latch, :mpw2_b]
  port :exx_mul_tid_latch_scin => [:exx_mul_tid_latch, :scin]
  port :exx_mul_tid_d => [:exx_mul_tid_latch, :din]
  port [:exx_mul_tid_latch, :scout] => :exx_mul_tid_latch_scout
  port [:exx_mul_tid_latch, :dout] => :exx_mul_tid_q

  instance :ex2_is_mtspr_latch, TriRlmlatchP
  port :vdd => [:ex2_is_mtspr_latch, :vd]
  port :gnd => [:ex2_is_mtspr_latch, :gd]
  port :clk => [:ex2_is_mtspr_latch, :clk]
  port :rst => [:ex2_is_mtspr_latch, :rst]
  port :ex2_is_mtspr_latch_act => [:ex2_is_mtspr_latch, :act]
  port :func_sl_force => [:ex2_is_mtspr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_mtspr_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_mtspr_latch, :d_mode]
  port :sg_0 => [:ex2_is_mtspr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_mtspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_mtspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_mtspr_latch, :mpw2_b]
  port :ex2_is_mtspr_latch_scin => [:ex2_is_mtspr_latch, :scin]
  port :ex1_is_mtspr => [:ex2_is_mtspr_latch, :din]
  port [:ex2_is_mtspr_latch, :scout] => :ex2_is_mtspr_latch_scout
  port [:ex2_is_mtspr_latch, :dout] => :ex2_is_mtspr_q

  instance :ex3_is_mtspr_latch, TriRlmlatchP
  port :vdd => [:ex3_is_mtspr_latch, :vd]
  port :gnd => [:ex3_is_mtspr_latch, :gd]
  port :clk => [:ex3_is_mtspr_latch, :clk]
  port :rst => [:ex3_is_mtspr_latch, :rst]
  port :ex3_is_mtspr_latch_act => [:ex3_is_mtspr_latch, :act]
  port :func_sl_force => [:ex3_is_mtspr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_mtspr_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_mtspr_latch, :d_mode]
  port :sg_0 => [:ex3_is_mtspr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_mtspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_mtspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_mtspr_latch, :mpw2_b]
  port :ex3_is_mtspr_latch_scin => [:ex3_is_mtspr_latch, :scin]
  port :ex2_is_mtspr_q => [:ex3_is_mtspr_latch, :din]
  port [:ex3_is_mtspr_latch, :scout] => :ex3_is_mtspr_latch_scout
  port [:ex3_is_mtspr_latch, :dout] => :ex3_is_mtspr_q

  instance :ex6_ram_active_latch, TriRlmlatchP
  port :vdd => [:ex6_ram_active_latch, :vd]
  port :gnd => [:ex6_ram_active_latch, :gd]
  port :clk => [:ex6_ram_active_latch, :clk]
  port :rst => [:ex6_ram_active_latch, :rst]
  port :ex6_ram_active_latch_act => [:ex6_ram_active_latch, :act]
  port :func_sl_force => [:ex6_ram_active_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_ram_active_latch, :thold_b]
  port :d_mode_dc => [:ex6_ram_active_latch, :d_mode]
  port :sg_0 => [:ex6_ram_active_latch, :sg]
  port :delay_lclkr_dc => [:ex6_ram_active_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_ram_active_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_ram_active_latch, :mpw2_b]
  port :ex6_ram_active_latch_scin => [:ex6_ram_active_latch, :scin]
  port :ex6_ram_active_d => [:ex6_ram_active_latch, :din]
  port [:ex6_ram_active_latch, :scout] => :ex6_ram_active_latch_scout
  port [:ex6_ram_active_latch, :dout] => :ex6_ram_active_q

  instance :ex6_tid_latch, TriRlmregP29
  port :vdd => [:ex6_tid_latch, :vd]
  port :gnd => [:ex6_tid_latch, :gd]
  port :clk => [:ex6_tid_latch, :clk]
  port :rst => [:ex6_tid_latch, :rst]
  port :ex6_tid_latch_act => [:ex6_tid_latch, :act]
  port :func_sl_force => [:ex6_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_tid_latch, :thold_b]
  port :d_mode_dc => [:ex6_tid_latch, :d_mode]
  port :sg_0 => [:ex6_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex6_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_tid_latch, :mpw2_b]
  port :ex6_tid_latch_scin => [:ex6_tid_latch, :scin]
  port :ex6_tid_d => [:ex6_tid_latch, :din]
  port [:ex6_tid_latch, :scout] => :ex6_tid_latch_scout
  port [:ex6_tid_latch, :dout] => :ex6_tid_q

  instance :ex1_spec_flush_latch, TriRlmregP29
  port :vdd => [:ex1_spec_flush_latch, :vd]
  port :gnd => [:ex1_spec_flush_latch, :gd]
  port :clk => [:ex1_spec_flush_latch, :clk]
  port :rst => [:ex1_spec_flush_latch, :rst]
  port :ex1_spec_flush_latch_act => [:ex1_spec_flush_latch, :act]
  port :func_sl_force => [:ex1_spec_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_spec_flush_latch, :thold_b]
  port :d_mode_dc => [:ex1_spec_flush_latch, :d_mode]
  port :sg_0 => [:ex1_spec_flush_latch, :sg]
  port :delay_lclkr_dc => [:ex1_spec_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_spec_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_spec_flush_latch, :mpw2_b]
  port :ex1_spec_flush_latch_scin => [:ex1_spec_flush_latch, :scin]
  port :rv_xu0_ex0_spec_flush => [:ex1_spec_flush_latch, :din]
  port [:ex1_spec_flush_latch, :scout] => :ex1_spec_flush_latch_scout
  port [:ex1_spec_flush_latch, :dout] => :ex1_spec_flush_q

  instance :ex2_spec_flush_latch, TriRlmregP29
  port :vdd => [:ex2_spec_flush_latch, :vd]
  port :gnd => [:ex2_spec_flush_latch, :gd]
  port :clk => [:ex2_spec_flush_latch, :clk]
  port :rst => [:ex2_spec_flush_latch, :rst]
  port :ex2_spec_flush_latch_act => [:ex2_spec_flush_latch, :act]
  port :func_sl_force => [:ex2_spec_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_spec_flush_latch, :thold_b]
  port :d_mode_dc => [:ex2_spec_flush_latch, :d_mode]
  port :sg_0 => [:ex2_spec_flush_latch, :sg]
  port :delay_lclkr_dc => [:ex2_spec_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_spec_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_spec_flush_latch, :mpw2_b]
  port :ex2_spec_flush_latch_scin => [:ex2_spec_flush_latch, :scin]
  port :rv_xu0_ex1_spec_flush => [:ex2_spec_flush_latch, :din]
  port [:ex2_spec_flush_latch, :scout] => :ex2_spec_flush_latch_scout
  port [:ex2_spec_flush_latch, :dout] => :ex2_spec_flush_q

  instance :ex3_spec_flush_latch, TriRlmregP29
  port :vdd => [:ex3_spec_flush_latch, :vd]
  port :gnd => [:ex3_spec_flush_latch, :gd]
  port :clk => [:ex3_spec_flush_latch, :clk]
  port :rst => [:ex3_spec_flush_latch, :rst]
  port :ex3_spec_flush_latch_act => [:ex3_spec_flush_latch, :act]
  port :func_sl_force => [:ex3_spec_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_spec_flush_latch, :thold_b]
  port :d_mode_dc => [:ex3_spec_flush_latch, :d_mode]
  port :sg_0 => [:ex3_spec_flush_latch, :sg]
  port :delay_lclkr_dc => [:ex3_spec_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_spec_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_spec_flush_latch, :mpw2_b]
  port :ex3_spec_flush_latch_scin => [:ex3_spec_flush_latch, :scin]
  port :rv_xu0_ex2_spec_flush => [:ex3_spec_flush_latch, :din]
  port [:ex3_spec_flush_latch, :scout] => :ex3_spec_flush_latch_scout
  port [:ex3_spec_flush_latch, :dout] => :ex3_spec_flush_q

  instance :ord_async_flush_before_latch, TriRlmregP29
  port :vdd => [:ord_async_flush_before_latch, :vd]
  port :gnd => [:ord_async_flush_before_latch, :gd]
  port :clk => [:ord_async_flush_before_latch, :clk]
  port :rst => [:ord_async_flush_before_latch, :rst]
  port :ord_async_flush_before_latch_act => [:ord_async_flush_before_latch, :act]
  port :func_sl_force => [:ord_async_flush_before_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_async_flush_before_latch, :thold_b]
  port :d_mode_dc => [:ord_async_flush_before_latch, :d_mode]
  port :sg_0 => [:ord_async_flush_before_latch, :sg]
  port :delay_lclkr_dc => [:ord_async_flush_before_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_async_flush_before_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_async_flush_before_latch, :mpw2_b]
  port :ord_async_flush_before_latch_scin => [:ord_async_flush_before_latch, :scin]
  port :ord_async_flush_before_d => [:ord_async_flush_before_latch, :din]
  port [:ord_async_flush_before_latch, :scout] => :ord_async_flush_before_latch_scout
  port [:ord_async_flush_before_latch, :dout] => :ord_async_flush_before_q

  instance :ord_async_flush_after_latch, TriRlmregP29
  port :vdd => [:ord_async_flush_after_latch, :vd]
  port :gnd => [:ord_async_flush_after_latch, :gd]
  port :clk => [:ord_async_flush_after_latch, :clk]
  port :rst => [:ord_async_flush_after_latch, :rst]
  port :ord_async_flush_after_latch_act => [:ord_async_flush_after_latch, :act]
  port :func_sl_force => [:ord_async_flush_after_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_async_flush_after_latch, :thold_b]
  port :d_mode_dc => [:ord_async_flush_after_latch, :d_mode]
  port :sg_0 => [:ord_async_flush_after_latch, :sg]
  port :delay_lclkr_dc => [:ord_async_flush_after_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_async_flush_after_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_async_flush_after_latch, :mpw2_b]
  port :ord_async_flush_after_latch_scin => [:ord_async_flush_after_latch, :scin]
  port :ord_async_flush_after_d => [:ord_async_flush_after_latch, :din]
  port [:ord_async_flush_after_latch, :scout] => :ord_async_flush_after_latch_scout
  port [:ord_async_flush_after_latch, :dout] => :ord_async_flush_after_q

  instance :ord_async_credit_wait_latch, TriRlmlatchP
  port :vdd => [:ord_async_credit_wait_latch, :vd]
  port :gnd => [:ord_async_credit_wait_latch, :gd]
  port :clk => [:ord_async_credit_wait_latch, :clk]
  port :rst => [:ord_async_credit_wait_latch, :rst]
  port :ord_async_credit_wait_latch_act => [:ord_async_credit_wait_latch, :act]
  port :func_sl_force => [:ord_async_credit_wait_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_async_credit_wait_latch, :thold_b]
  port :d_mode_dc => [:ord_async_credit_wait_latch, :d_mode]
  port :sg_0 => [:ord_async_credit_wait_latch, :sg]
  port :delay_lclkr_dc => [:ord_async_credit_wait_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_async_credit_wait_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_async_credit_wait_latch, :mpw2_b]
  port :ord_async_credit_wait_latch_scin => [:ord_async_credit_wait_latch, :scin]
  port :ord_async_credit_wait_d => [:ord_async_credit_wait_latch, :din]
  port [:ord_async_credit_wait_latch, :scout] => :ord_async_credit_wait_latch_scout
  port [:ord_async_credit_wait_latch, :dout] => :ord_async_credit_wait_q

  instance :async_flush_req_latch, TriRlmregP29
  port :vdd => [:async_flush_req_latch, :vd]
  port :gnd => [:async_flush_req_latch, :gd]
  port :clk => [:async_flush_req_latch, :clk]
  port :rst => [:async_flush_req_latch, :rst]
  port :async_flush_req_latch_act => [:async_flush_req_latch, :act]
  port :func_sl_force => [:async_flush_req_latch, :force_t]
  port :func_sl_thold_0_b => [:async_flush_req_latch, :thold_b]
  port :d_mode_dc => [:async_flush_req_latch, :d_mode]
  port :sg_0 => [:async_flush_req_latch, :sg]
  port :delay_lclkr_dc => [:async_flush_req_latch, :delay_lclkr]
  port :mpw1_dc_b => [:async_flush_req_latch, :mpw1_b]
  port :mpw2_dc_b => [:async_flush_req_latch, :mpw2_b]
  port :async_flush_req_latch_scin => [:async_flush_req_latch, :scin]
  port :async_flush_req_d => [:async_flush_req_latch, :din]
  port [:async_flush_req_latch, :scout] => :async_flush_req_latch_scout
  port [:async_flush_req_latch, :dout] => :async_flush_req_q

  instance :async_flush_req_2_latch, TriRlmregP29
  port :vdd => [:async_flush_req_2_latch, :vd]
  port :gnd => [:async_flush_req_2_latch, :gd]
  port :clk => [:async_flush_req_2_latch, :clk]
  port :rst => [:async_flush_req_2_latch, :rst]
  port :async_flush_req_2_latch_act => [:async_flush_req_2_latch, :act]
  port :func_sl_force => [:async_flush_req_2_latch, :force_t]
  port :func_sl_thold_0_b => [:async_flush_req_2_latch, :thold_b]
  port :d_mode_dc => [:async_flush_req_2_latch, :d_mode]
  port :sg_0 => [:async_flush_req_2_latch, :sg]
  port :delay_lclkr_dc => [:async_flush_req_2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:async_flush_req_2_latch, :mpw1_b]
  port :mpw2_dc_b => [:async_flush_req_2_latch, :mpw2_b]
  port :async_flush_req_2_latch_scin => [:async_flush_req_2_latch, :scin]
  port :async_flush_req_q => [:async_flush_req_2_latch, :din]
  port [:async_flush_req_2_latch, :scout] => :async_flush_req_2_latch_scout
  port [:async_flush_req_2_latch, :dout] => :async_flush_req_2_q

  instance :iu_async_complete_latch, TriRlmregP29
  port :vdd => [:iu_async_complete_latch, :vd]
  port :gnd => [:iu_async_complete_latch, :gd]
  port :clk => [:iu_async_complete_latch, :clk]
  port :rst => [:iu_async_complete_latch, :rst]
  port :iu_async_complete_latch_act => [:iu_async_complete_latch, :act]
  port :func_sl_force => [:iu_async_complete_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_async_complete_latch, :thold_b]
  port :d_mode_dc => [:iu_async_complete_latch, :d_mode]
  port :sg_0 => [:iu_async_complete_latch, :sg]
  port :delay_lclkr_dc => [:iu_async_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_async_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_async_complete_latch, :mpw2_b]
  port :iu_async_complete_latch_scin => [:iu_async_complete_latch, :scin]
  port :iu_xu_async_complete => [:iu_async_complete_latch, :din]
  port [:iu_async_complete_latch, :scout] => :iu_async_complete_latch_scout
  port [:iu_async_complete_latch, :dout] => :iu_async_complete_q

  instance :iu_xu_credits_returned_latch, TriRlmlatchP
  port :vdd => [:iu_xu_credits_returned_latch, :vd]
  port :gnd => [:iu_xu_credits_returned_latch, :gd]
  port :clk => [:iu_xu_credits_returned_latch, :clk]
  port :rst => [:iu_xu_credits_returned_latch, :rst]
  port :iu_xu_credits_returned_latch_act => [:iu_xu_credits_returned_latch, :act]
  port :func_sl_force => [:iu_xu_credits_returned_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_xu_credits_returned_latch, :thold_b]
  port :d_mode_dc => [:iu_xu_credits_returned_latch, :d_mode]
  port :sg_0 => [:iu_xu_credits_returned_latch, :sg]
  port :delay_lclkr_dc => [:iu_xu_credits_returned_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_xu_credits_returned_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_xu_credits_returned_latch, :mpw2_b]
  port :iu_xu_credits_returned_latch_scin => [:iu_xu_credits_returned_latch, :scin]
  port :iu_xu_credits_returned => [:iu_xu_credits_returned_latch, :din]
  port [:iu_xu_credits_returned_latch, :scout] => :iu_xu_credits_returned_latch_scout
  port [:iu_xu_credits_returned_latch, :dout] => :iu_xu_credits_returned_q

  instance :ex2_any_mfspr_latch, TriRlmlatchP
  port :vdd => [:ex2_any_mfspr_latch, :vd]
  port :gnd => [:ex2_any_mfspr_latch, :gd]
  port :clk => [:ex2_any_mfspr_latch, :clk]
  port :rst => [:ex2_any_mfspr_latch, :rst]
  port :ex2_any_mfspr_latch_act => [:ex2_any_mfspr_latch, :act]
  port :func_sl_force => [:ex2_any_mfspr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_any_mfspr_latch, :thold_b]
  port :d_mode_dc => [:ex2_any_mfspr_latch, :d_mode]
  port :sg_0 => [:ex2_any_mfspr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_any_mfspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_any_mfspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_any_mfspr_latch, :mpw2_b]
  port :ex2_any_mfspr_latch_scin => [:ex2_any_mfspr_latch, :scin]
  port :ex1_any_mfspr => [:ex2_any_mfspr_latch, :din]
  port [:ex2_any_mfspr_latch, :scout] => :ex2_any_mfspr_latch_scout
  port [:ex2_any_mfspr_latch, :dout] => :ex2_any_mfspr_q

  instance :ex3_any_mfspr_latch, TriRlmlatchP
  port :vdd => [:ex3_any_mfspr_latch, :vd]
  port :gnd => [:ex3_any_mfspr_latch, :gd]
  port :clk => [:ex3_any_mfspr_latch, :clk]
  port :rst => [:ex3_any_mfspr_latch, :rst]
  port :ex3_any_mfspr_latch_act => [:ex3_any_mfspr_latch, :act]
  port :func_sl_force => [:ex3_any_mfspr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_any_mfspr_latch, :thold_b]
  port :d_mode_dc => [:ex3_any_mfspr_latch, :d_mode]
  port :sg_0 => [:ex3_any_mfspr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_any_mfspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_any_mfspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_any_mfspr_latch, :mpw2_b]
  port :ex3_any_mfspr_latch_scin => [:ex3_any_mfspr_latch, :scin]
  port :ex2_any_mfspr => [:ex3_any_mfspr_latch, :din]
  port [:ex3_any_mfspr_latch, :scout] => :ex3_any_mfspr_latch_scout
  port [:ex3_any_mfspr_latch, :dout] => :ex3_any_mfspr_q

  instance :ex2_any_mtspr_latch, TriRlmlatchP
  port :vdd => [:ex2_any_mtspr_latch, :vd]
  port :gnd => [:ex2_any_mtspr_latch, :gd]
  port :clk => [:ex2_any_mtspr_latch, :clk]
  port :rst => [:ex2_any_mtspr_latch, :rst]
  port :ex2_any_mtspr_latch_act => [:ex2_any_mtspr_latch, :act]
  port :func_sl_force => [:ex2_any_mtspr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_any_mtspr_latch, :thold_b]
  port :d_mode_dc => [:ex2_any_mtspr_latch, :d_mode]
  port :sg_0 => [:ex2_any_mtspr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_any_mtspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_any_mtspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_any_mtspr_latch, :mpw2_b]
  port :ex2_any_mtspr_latch_scin => [:ex2_any_mtspr_latch, :scin]
  port :ex1_any_mtspr => [:ex2_any_mtspr_latch, :din]
  port [:ex2_any_mtspr_latch, :scout] => :ex2_any_mtspr_latch_scout
  port [:ex2_any_mtspr_latch, :dout] => :ex2_any_mtspr_q

  instance :ex3_any_mtspr_latch, TriRlmlatchP
  port :vdd => [:ex3_any_mtspr_latch, :vd]
  port :gnd => [:ex3_any_mtspr_latch, :gd]
  port :clk => [:ex3_any_mtspr_latch, :clk]
  port :rst => [:ex3_any_mtspr_latch, :rst]
  port :ex3_any_mtspr_latch_act => [:ex3_any_mtspr_latch, :act]
  port :func_sl_force => [:ex3_any_mtspr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_any_mtspr_latch, :thold_b]
  port :d_mode_dc => [:ex3_any_mtspr_latch, :d_mode]
  port :sg_0 => [:ex3_any_mtspr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_any_mtspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_any_mtspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_any_mtspr_latch, :mpw2_b]
  port :ex3_any_mtspr_latch_scin => [:ex3_any_mtspr_latch, :scin]
  port :ex2_any_mtspr => [:ex3_any_mtspr_latch, :din]
  port [:ex3_any_mtspr_latch, :scout] => :ex3_any_mtspr_latch_scout
  port [:ex3_any_mtspr_latch, :dout] => :ex3_any_mtspr_q

  instance :ex4_perf_event_latch, TriRlmregP14
  port :vdd => [:ex4_perf_event_latch, :vd]
  port :gnd => [:ex4_perf_event_latch, :gd]
  port :clk => [:ex4_perf_event_latch, :clk]
  port :rst => [:ex4_perf_event_latch, :rst]
  port :ex4_perf_event_latch_act => [:ex4_perf_event_latch, :act]
  port :func_sl_force => [:ex4_perf_event_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_perf_event_latch, :thold_b]
  port :d_mode_dc => [:ex4_perf_event_latch, :d_mode]
  port :sg_0 => [:ex4_perf_event_latch, :sg]
  port :delay_lclkr_dc => [:ex4_perf_event_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_perf_event_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_perf_event_latch, :mpw2_b]
  port :ex4_perf_event_latch_scin => [:ex4_perf_event_latch, :scin]
  port :ex3_perf_event => [:ex4_perf_event_latch, :din]
  port [:ex4_perf_event_latch, :scout] => :ex4_perf_event_latch_scout
  port [:ex4_perf_event_latch, :dout] => :ex4_perf_event_q

  instance :ord_any_mfspr_latch, TriRlmlatchP
  port :vdd => [:ord_any_mfspr_latch, :vd]
  port :gnd => [:ord_any_mfspr_latch, :gd]
  port :clk => [:ord_any_mfspr_latch, :clk]
  port :rst => [:ord_any_mfspr_latch, :rst]
  port :ex1_ord_act => [:ord_any_mfspr_latch, :act]
  port :func_sl_force => [:ord_any_mfspr_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_any_mfspr_latch, :thold_b]
  port :d_mode_dc => [:ord_any_mfspr_latch, :d_mode]
  port :sg_0 => [:ord_any_mfspr_latch, :sg]
  port :delay_lclkr_dc => [:ord_any_mfspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_any_mfspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_any_mfspr_latch, :mpw2_b]
  port :ord_any_mfspr_latch_scin => [:ord_any_mfspr_latch, :scin]
  port :ex1_any_mfspr => [:ord_any_mfspr_latch, :din]
  port [:ord_any_mfspr_latch, :scout] => :ord_any_mfspr_latch_scout
  port [:ord_any_mfspr_latch, :dout] => :ord_any_mfspr_q

  instance :ord_any_mtspr_latch, TriRlmlatchP
  port :vdd => [:ord_any_mtspr_latch, :vd]
  port :gnd => [:ord_any_mtspr_latch, :gd]
  port :clk => [:ord_any_mtspr_latch, :clk]
  port :rst => [:ord_any_mtspr_latch, :rst]
  port :ex1_ord_act => [:ord_any_mtspr_latch, :act]
  port :func_sl_force => [:ord_any_mtspr_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_any_mtspr_latch, :thold_b]
  port :d_mode_dc => [:ord_any_mtspr_latch, :d_mode]
  port :sg_0 => [:ord_any_mtspr_latch, :sg]
  port :delay_lclkr_dc => [:ord_any_mtspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_any_mtspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_any_mtspr_latch, :mpw2_b]
  port :ord_any_mtspr_latch_scin => [:ord_any_mtspr_latch, :scin]
  port :ex1_any_mtspr => [:ord_any_mtspr_latch, :din]
  port [:ord_any_mtspr_latch, :scout] => :ord_any_mtspr_latch_scout
  port [:ord_any_mtspr_latch, :dout] => :ord_any_mtspr_q

  instance :ord_timer_latch, TriRlmregP3
  port :vdd => [:ord_timer_latch, :vd]
  port :gnd => [:ord_timer_latch, :gd]
  port :clk => [:ord_timer_latch, :clk]
  port :rst => [:ord_timer_latch, :rst]
  port :ord_outstanding_act => [:ord_timer_latch, :act]
  port :func_sl_force => [:ord_timer_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_timer_latch, :thold_b]
  port :d_mode_dc => [:ord_timer_latch, :d_mode]
  port :sg_0 => [:ord_timer_latch, :sg]
  port :delay_lclkr_dc => [:ord_timer_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_timer_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_timer_latch, :mpw2_b]
  port :ord_timer_latch_scin => [:ord_timer_latch, :scin]
  port :ord_timer_d => [:ord_timer_latch, :din]
  port [:ord_timer_latch, :scout] => :ord_timer_latch_scout
  port [:ord_timer_latch, :dout] => :ord_timer_q

  instance :ord_timeout_latch, TriRlmregP13
  port :vdd => [:ord_timeout_latch, :vd]
  port :gnd => [:ord_timeout_latch, :gd]
  port :clk => [:ord_timeout_latch, :clk]
  port :rst => [:ord_timeout_latch, :rst]
  port :ord_timeout_latch_act => [:ord_timeout_latch, :act]
  port :func_sl_force => [:ord_timeout_latch, :force_t]
  port :func_sl_thold_0_b => [:ord_timeout_latch, :thold_b]
  port :d_mode_dc => [:ord_timeout_latch, :d_mode]
  port :sg_0 => [:ord_timeout_latch, :sg]
  port :delay_lclkr_dc => [:ord_timeout_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ord_timeout_latch, :mpw1_b]
  port :mpw2_dc_b => [:ord_timeout_latch, :mpw2_b]
  port :ord_timeout_latch_scin => [:ord_timeout_latch, :scin]
  port :ord_timeout_d => [:ord_timeout_latch, :din]
  port [:ord_timeout_latch, :scout] => :ord_timeout_latch_scout
  port [:ord_timeout_latch, :dout] => :ord_timeout_q

  behavior do
    dec_ex0_flush <= ex0_flush
    dec_ex1_flush <= ex1_flush
    dec_ex2_flush <= ex2_flush
    dec_ex3_flush <= ex3_flush
    dec_cp_flush <= cp_flush_q
    ex0_flush <= cp_flush_q
    ex1_flush <= (cp_flush_q | ex1_spec_flush_q)
    ex2_flush <= ((cp_flush_q | ex2_spec_flush_q) | byp_dec_ex2_abort.replicate(1))
    ex3_flush <= (cp_flush_q | ex3_spec_flush_q)
    rv2_val <= (rv_xu0_vld & (~cp_flush_q))
    ex0_val <= ((ex0_val_q & (~ex0_flush)) & (~rv_xu0_ex0_ord.replicate(1)))
    ex1_val <= (ex1_val_q & (~ex1_flush))
    ex2_val <= (ex2_val_q & (~ex2_flush))
    ex3_val <= (((ex3_val_q & (~ex3_flush)) & (~ex3_mul_multicyc_q.replicate(1))) | (exx_mul_tid_q & ex3_mul_insert.replicate(1)))
    ex4_val <= (ex4_val_q & (~cp_flush_q))
    ex5_val <= (ex5_val_q & (~cp_flush_q))
    ex6_val <= (ex6_val_q & (~cp_flush_q))
    exx_mul_tid_d <= mux(ex3_mul_multicyc_q, ex3_val_q, exx_mul_tid_q)
    ex0_ord_val <= ((ex0_val_q & (~ex0_flush)) & rv_xu0_ex0_ord.replicate(1))
    ex1_ord_val <= (ex1_ord_val_q & (~ex1_flush))
    ex2_ord_val <= (ex2_ord_val_q & (~ex2_flush))
    ex3_ord_val <= (ex3_ord_val_q & (~ex3_flush))
    ex0_ord <= (reduce_or(ex0_val_q) & rv_xu0_ex0_ord)
    ex1_valid <= reduce_or(ex1_val)
    ex3_valid <= reduce_or(ex3_val)
    ex5_valid <= reduce_or(ex5_val)
    ex6_valid <= reduce_or(ex6_val)
    ex1_ord_act <= ex1_ord_q
    ex4_ord_act <= reduce_or(ex4_ord_val_q)
    ex1_ord_valid <= reduce_or(ex1_ord_val)
    ex2_ord_valid <= reduce_or(ex2_ord_val)
    cp_flush_ord_tid <= reduce_or((cp_flush_q & ex2_ord_tid_q))
    cp_flush_ord <= (ord_outstanding_q & cp_flush_ord_tid)
    _ord_spec_flush_1 = ((reduce_or((ex1_spec_flush_q & ex1_ord_val_q)) | reduce_or((ex2_spec_flush_q & ex2_ord_val_q))) | reduce_or((ex3_spec_flush_q & ex3_ord_val_q)))
    ord_spec_flush <= (_ord_spec_flush_1 | (byp_dec_ex2_abort & reduce_or(ex2_ord_val_q)))
    ord_flush <= (ord_spec_flush | cp_flush_ord)
    dec_ord_flush <= ord_flush.replicate(1)
    xu_spr_ord_flush <= ord_spec_flush
    exx_act_d <= cat(exx_act_5_5, exx_act_4_4, exx_act_3_3, exx_act_2_2, exx_act_1_1)
    xu0_xu1_ex3_act <= exx_act_q[2]
    dec_br_ex0_act <= (((ex0_opcode_is_19 | ex0_is_b) | ex0_is_bc) | rv_xu0_ex0_fusion[19])
    ex1_spr_msr_cm_int <= reduce_or(((ex1_val_q | ex1_ord_val_q) & spr_msr_cm_q))
    ex1_spr_msr_cm <= ex1_spr_msr_cm_int
    ex4_spr_msr_cm <= reduce_or(((ex4_val_q | ex4_ord_val_q) & spr_msr_cm_q))
    dec_pop_ex1_act <= exx_act_4_4
    dec_alu_ex1_act <= exx_act_4_4
    dec_alu_ex1_instr <= ex1_instr_q
    dec_alu_ex1_sel_isel <= ex1_is_isel
    dec_alu_ex2_add_ci_sel <= ex2_add_ci_sel_q
    dec_alu_ex1_add_rs1_inv <= ex1_add_rs1_inv.replicate(8)
    dec_alu_ex1_sel_trap <= ex1_any_trap
    dec_alu_ex1_sel_cmpl <= ex1_any_cmpl
    dec_alu_ex1_sel_cmp <= ex1_any_cmp
    dec_byp_ex0_act <= exx_act_5_5
    dec_byp_ex1_instr <= ex1_instr_q[7..6]
    dec_byp_ex3_is_mtspr <= ex3_is_mtspr_q
    dec_byp_ex0_rs1_sel_zero <= (ex0_rs1_sel_zero_trm1 | (ex0_is_eratsx & (~ex0_tlbsel[0])))
    ex0_rs1_sel_zero_trm1 <= mux((reduce_or(ex1_ord_val_q) & ex1_is_erativax), (~ex1_s3_v_q), (~rv_xu0_ex0_s1_v))
    ex1_add_rs1_inv <= (((ex1_add_ci_sel_0_0 | ex1_is_subfme) | ex1_is_subfze) | ex1_is_subfe)
    ex1_any_tw <= (ex1_is_tw | ex1_is_twi)
    ex1_any_td <= (ex1_is_td | ex1_is_tdi)
    ex1_any_trap <= (ex1_any_tw | ex1_any_td)
    ex1_any_cmp <= (ex1_is_cmp | ex1_is_cmpi)
    ex1_any_cmpl <= (ex1_is_cmpl | ex1_is_cmpli)
    ex1_alu_cmp <= (ex1_any_cmp | ex1_any_cmpl)
    ex1_force_64b_cmp <= (ex1_any_td | (ex1_alu_cmp & ex1_instr_q[21]))
    ex1_force_32b_cmp <= (ex1_any_tw | (ex1_alu_cmp & (~ex1_instr_q[21])))
    dec_alu_ex1_msb_64b_sel <= ((ex1_spr_msr_cm_int & (~ex1_force_32b_cmp)) | ex1_force_64b_cmp)
    _dec_alu_ex1_xer_ca_en_2 = (((((ex1_is_addc | ex1_is_addic) | ex1_is_addicr) | ex1_is_adde) | ex1_is_addme) | ex1_is_addze)
    _dec_alu_ex1_xer_ca_en_3 = (((((_dec_alu_ex1_xer_ca_en_2 | ex1_is_subfc) | ex1_is_subfic) | ex1_is_subfme) | ex1_is_subfe) | ex1_is_subfze)
    dec_alu_ex1_xer_ca_en <= ((((_dec_alu_ex1_xer_ca_en_3 | ex1_is_srad) | ex1_is_sradi) | ex1_is_sraw) | ex1_is_srawi)
    _dec_alu_ex1_xer_ov_en_4 = ((((((ex1_is_add | ex1_is_addc) | ex1_is_adde) | ex1_is_addme) | ex1_is_addze) | ex1_is_subf) | ex1_is_subfc)
    dec_alu_ex1_xer_ov_en <= (ex1_instr_q[10] & ((((_dec_alu_ex1_xer_ov_en_4 | ex1_is_subfe) | ex1_is_subfme) | ex1_is_subfze) | ex1_is_neg))
    ex1_any_popcnt <= ((ex1_is_popcntb | ex1_is_popcntw) | ex1_is_popcntd)
    ex1_any_cntlz <= (ex1_is_cntlzw | ex1_is_cntlzd)
    dec_byp_ex4_pop_done <= ex4_any_popcnt_q
    dec_byp_ex3_cnt_done <= ex3_any_cntlz_q
    dec_byp_ex3_prm_done <= ex3_is_bpermd_q
    dec_byp_ex3_dlm_done <= ex3_is_dlmzb_q
    dec_cnt_ex2_instr <= ex2_instr_q[6]
    _ex0_use_imm_5 = ((((((ex0_is_b | ex0_is_bc) | ex0_is_addi) | ex0_is_addic) | ex0_is_addicr) | ex0_is_addme) | ex0_is_addis)
    _ex0_use_imm_6 = (((((_ex0_use_imm_5 | ex0_is_addze) | ex0_is_andir) | ex0_is_andisr) | ex0_is_cmpi) | ex0_is_cmpli)
    _ex0_use_imm_7 = ((((((_ex0_use_imm_6 | ex0_is_mulli) | ex0_is_neg) | ex0_is_ori) | ex0_is_oris) | ex0_is_subfic) | ex0_is_subfze)
    _ex0_use_imm_8 = ((((((_ex0_use_imm_7 | ex0_is_twi) | ex0_is_tdi) | ex0_is_xori) | ex0_is_xoris) | ex0_is_subfme) | ex0_is_mtcrf)
    ex0_use_imm <= (((((_ex0_use_imm_8 | ex0_is_mtmsr) | ex0_is_mtspr) | ex0_is_wrteei) | ex0_is_wrtee) | ex0_is_eratwe)
    _ex1_imm_size_9 = (((((ex1_is_addi | ex1_is_addis) | ex1_is_subfic) | ex1_is_addic) | ex1_is_addicr) | ex1_is_mulli)
    _ex1_imm_size_10 = (((((_ex1_imm_size_9 | ex1_is_ori) | ex1_is_oris) | ex1_is_andir) | ex1_is_andisr) | ex1_is_xori)
    _ex1_imm_size_11 = ((((((_ex1_imm_size_10 | ex1_is_xoris) | ex1_is_bc) | ex1_is_cmpli) | ex1_is_cmpi) | ex1_is_twi) | ex1_is_tdi)
    ex1_imm_size <= (_ex1_imm_size_11 | ex1_is_wrteei)
    ex1_imm_signext <= ((((_ex1_imm_size_9 | ex1_is_bc) | ex1_is_cmpi) | ex1_is_twi) | ex1_is_tdi)
    ex1_shift_imm <= (((ex1_is_addis | ex1_is_oris) | ex1_is_andisr) | ex1_is_xoris)
    _ex1_zero_imm_12 = ((((((ex1_is_mtcrf | ex1_is_mtmsr) | ex1_is_mtspr) | ex1_is_wrtee) | ex1_is_neg) | ex1_is_addze) | ex1_is_subfze)
    ex1_zero_imm <= ((_ex1_zero_imm_12 | ex1_is_eratwe) | ex1_is_mtiar)
    ex1_ones_imm <= (ex1_is_addme | ex1_is_subfme)
    ex1_extd_imm <= case_expr(cat(ex1_imm_size, ex1_imm_signext), {
      3 => cat(ex1_instr_q[15].replicate(10), ex1_instr_q[15..0]),
      2 => cat(lit(0, width: 10), ex1_instr_q[15..0])
    }, default: ex1_instr_q[25..0], width: 26)
    ex1_shifted_imm <= mux((ex1_shift_imm == lit(0, width: 1)), cat(ex1_extd_imm[25].replicate(38), ex1_extd_imm), cat(ex1_extd_imm[16].replicate(32), ex1_extd_imm[15..0], lit(0, width: 16)))
    dec_byp_ex1_imm <= ((ex1_shifted_imm & (~ex1_zero_imm).replicate(64)) | ex1_ones_imm.replicate(64))
    dec_byp_ex0_rs2_sel_imm <= ex0_use_imm
    ex1_tlb_illeg_ws <= ((ex1_is_eratwe | ex1_is_eratre) & (ex1_instr_q[15..13] != lit(0, width: 3)))
    ex1_tlb_illeg_ws2 <= (((ex1_is_eratwe | ex1_is_eratre) & (ex1_instr_q[12..11] == lit(2, width: 2))) & ex1_spr_msr_cm_int)
    ex1_tlb_illeg_ws3 <= ((ex1_is_eratwe & (ex1_instr_q[12..11] == lit(3, width: 2))) & (ex1_tlbsel[1] == lit(0, width: 1)))
    ex1_tlb_illeg_t <= (ex1_is_tlbilx & (ex1_instr_q[23..21] == lit(2, width: 3)))
    _ex1_tlb_illeg_sel_13 = (((((ex1_is_tlbwe | ex1_is_tlbre) | ex1_is_tlbsx) | ex1_is_tlbsxr) | ex1_is_tlbsrx) | ex1_is_tlbilx)
    _ex1_tlb_illeg_sel_14 = (((_ex1_tlb_illeg_sel_13 | ex1_is_tlbivax) & spr_ccr2_notlb_q) | (((ex1_is_eratwe | ex1_is_eratre) | ex1_is_eratsx) & (~ex1_tlbsel[1])))
    ex1_tlb_illeg_sel <= (_ex1_tlb_illeg_sel_14 | (ex1_is_erativax & (~spr_ccr2_notlb_q)))
    ex1_tlb_illeg <= ((((ex1_tlb_illeg_ws | ex1_tlb_illeg_ws2) | ex1_tlb_illeg_ws3) | ex1_tlb_illeg_sel) | ex1_tlb_illeg_t)
    dec_mul_ex1_mul_val <= ((ex1_ord_val | ex1_val) & ex1_mul_val.replicate(1))
    _ex1_mul_val_15 = (((((ex1_is_mulhw | ex1_is_mulhwu) | ex1_is_mullw) | ex1_is_mulhd) | ex1_is_mulhdu) | ex1_is_mulld)
    ex1_mul_val <= ((_ex1_mul_val_15 | ex1_is_mulldo) | ex1_is_mulli)
    dec_mul_ex1_mul_ord <= ex1_ord_q
    _dec_mul_ex1_mul_recform_16 = (((((ex1_is_mulhd | ex1_is_mulhdu) | ex1_is_mulhw) | ex1_is_mulhwu) | ex1_is_mulld) | ex1_is_mulldo)
    dec_mul_ex1_mul_recform <= (ex1_instr_q[0] & (_dec_mul_ex1_mul_recform_16 | ex1_is_mullw))
    dec_mul_ex1_mul_ret <= (((ex1_is_mulhw | ex1_is_mulhwu) | ex1_is_mulhd) | ex1_is_mulhdu)
    dec_mul_ex1_mul_size <= ((((ex1_is_mulld | ex1_is_mulldo) | ex1_is_mulhd) | ex1_is_mulhdu) | ex1_is_mulli)
    dec_mul_ex1_mul_sign <= (~(ex1_is_mulhdu | ex1_is_mulhwu))
    dec_mul_ex1_mul_imm <= ex1_is_mulli
    dec_mul_ex1_xer_ov_update <= (((ex1_is_mulld | ex1_is_mulldo) | ex1_is_mullw) & ex1_instr_q[10])
    ex1_mul_2c <= (ex1_valid & ex1_is_mulli)
    ex1_mul_3c <= (ex1_valid & ex1_is_mulld)
    ex1_mul_4c <= (ex1_valid & ((ex1_is_mulldo | ex1_is_mulhd) | ex1_is_mulhdu))
    ex1_mul_multicyc <= ((ex1_mul_2c | ex1_mul_3c) | ex1_mul_4c)
    ex4_mul_2c_d <= (ex3_mul_2c_q & reduce_or((ex3_val_q & (~ex3_flush))))
    ex4_mul_3c_d <= (ex3_mul_3c_q & reduce_or((ex3_val_q & (~ex3_flush))))
    ex4_mul_4c_d <= (ex3_mul_4c_q & reduce_or((ex3_val_q & (~ex3_flush))))
    ex5_mul_3c_d <= (ex4_mul_3c_q & reduce_or((exx_mul_tid_q & (~cp_flush_q))))
    ex5_mul_4c_d <= (ex4_mul_4c_q & reduce_or((exx_mul_tid_q & (~cp_flush_q))))
    ex6_mul_4c_d <= (ex5_mul_4c_q & reduce_or((exx_mul_tid_q & (~cp_flush_q))))
    ex0_mul_insert <= ((ex1_mul_2c | ex2_mul_3c_q) | ex3_mul_4c_q)
    ex3_mul_insert <= (((ex4_mul_2c_q | ex5_mul_3c_q) | ex6_mul_4c_q) & reduce_or((exx_mul_tid_q & (~cp_flush_q))))
    dec_div_ex1_div_act <= (reduce_or(ex1_ord_val_q) & ex1_div_val)
    dec_div_ex1_div_val <= (ex1_ord_val & ex1_div_val.replicate(1))
    _ex1_div_val_17 = (((((ex1_is_divd | ex1_is_divdu) | ex1_is_divw) | ex1_is_divwu) | ex1_is_divde) | ex1_is_divdeu)
    ex1_div_val <= ((_ex1_div_val_17 | ex1_is_divwe) | ex1_is_divweu)
    dec_div_ex1_div_sign <= (((ex1_is_divw | ex1_is_divd) | ex1_is_divwe) | ex1_is_divde)
    dec_div_ex1_div_size <= (((ex1_is_divd | ex1_is_divdu) | ex1_is_divde) | ex1_is_divdeu)
    dec_div_ex1_div_extd <= (((ex1_is_divde | ex1_is_divdeu) | ex1_is_divwe) | ex1_is_divweu)
    dec_div_ex1_div_recform <= (((_ex1_div_val_17 | ex1_is_divwe) | ex1_is_divweu) & ex1_instr_q[0])
    dec_div_ex1_div_ctr <= case_expr(ex1_div_ctr_sel, {
      4 => lit(66, width: 8),
      2 => lit(34, width: 8),
      1 => lit(18, width: 8)
    }, default: lit(0, width: 8), width: 8)
    _dec_div_ex1_xer_ov_update_18 = (((((ex1_is_divd | ex1_is_divde) | ex1_is_divdeu) | ex1_is_divdu) | ex1_is_divw) | ex1_is_divwe)
    dec_div_ex1_xer_ov_update <= (((_dec_div_ex1_xer_ov_update_18 | ex1_is_divweu) | ex1_is_divwu) & ex1_instr_q[10])
    dec_bcd_ex1_val <= (ex1_valid & ((ex1_is_cdtbcd | ex1_is_cbcdtd) | ex1_is_addg6s))
    dec_bcd_ex1_is_addg6s <= ex1_is_addg6s
    dec_bcd_ex1_is_cdtbcd <= ex1_is_cdtbcd
    dec_byp_ex1_is_mflr <= (ex1_is_mflr | ex1_is_mftar)
    dec_byp_ex1_is_mfxer <= ex1_is_mfxer
    dec_byp_ex1_is_mtxer <= ex1_is_mtxer
    dec_byp_ex1_is_mfctr <= ex1_is_mfctr
    dec_byp_ex1_is_mfcr <= (ex1_instr_q[19..12] & ex1_is_mfcr.replicate(8))
    dec_byp_ex1_is_mtcr <= (ex1_instr_q[19..12] & ex1_is_mtcrf.replicate(8))
    dec_byp_ex1_is_mfcr_sel <= ex1_is_mfcr
    ex1_tid <= (ex1_val_q | ex1_ord_val_q)
    _ex1_priv_excep_19 = (((((ex1_is_eratilx | ex1_is_erativax) | ex1_is_eratre) | ex1_is_eratsx) | ex1_is_eratwe) | ex1_is_tlbilx)
    _ex1_priv_excep_20 = (((((_ex1_priv_excep_19 | ex1_is_tlbivax) | ex1_is_tlbre) | ex1_is_tlbwe) | ex1_is_tlbsrx) | ex1_is_tlbsx)
    ex1_priv_excep <= ((_ex1_priv_excep_20 | ex1_is_tlbsxr) & reduce_or((ex1_tid & spr_msr_pr_q)))
    _ex1_hyp_priv_excep_21 = (((((ex1_is_eratilx | ex1_is_erativax) | ex1_is_eratre) | ex1_is_eratsx) | ex1_is_eratwe) | ex1_is_tlbsx)
    _ex1_hyp_priv_excep_22 = ((((_ex1_hyp_priv_excep_21 | ex1_is_tlbsxr) | ex1_is_tlbivax) | ex1_is_tlbre) | (((ex1_is_tlbwe | ex1_is_tlbsrx) | ex1_is_tlbilx) & reduce_or((ex1_tid & spr_epcr_dgtmi_q))))
    ex1_hyp_priv_excep <= (_ex1_hyp_priv_excep_22 & reduce_or((ex1_tid & (spr_msr_pr_q | spr_msr_gs_q))))
    ex1_illegal_op <= ((ex1_is_attn & (~spr_ccr2_en_attn_q)) | (ex1_is_dnh & (~spr_ccr4_en_dnh_q)))
    _ex1_flush2ucode_23 = (((ex1_instr_q[19..12] == lit(128, width: 8)) | (ex1_instr_q[19..12] == lit(64, width: 8))) | (ex1_instr_q[19..12] == lit(32, width: 8)))
    _ex1_flush2ucode_24 = ((_ex1_flush2ucode_23 | (ex1_instr_q[19..12] == lit(16, width: 8))) | (ex1_instr_q[19..12] == lit(8, width: 8)))
    _ex1_flush2ucode_25 = ((_ex1_flush2ucode_24 | (ex1_instr_q[19..12] == lit(4, width: 8))) | (ex1_instr_q[19..12] == lit(2, width: 8)))
    _ex1_flush2ucode_26 = ((_ex1_flush2ucode_25 | (ex1_instr_q[19..12] == lit(1, width: 8))) | (ex1_instr_q[19..12] == lit(0, width: 8)))
    ex1_flush2ucode <= (ex1_is_mtcrf & (~_ex1_flush2ucode_26))
    _ex1_async_flush_after_27 = ((ex1_instr_q[20..11] == lit(0x21f, width: 10)) | (ex1_instr_q[20..11] == lit(0x2ed, width: 10)))
    ex1_async_flush_after <= (ex1_is_mtspr & _ex1_async_flush_after_27)
    _ex1_async_flush_before_28 = ((ex1_instr_q[20..11] == lit(0x2df, width: 10)) | (ex1_instr_q[20..11] == lit(0x219, width: 10)))
    _ex1_async_flush_before_29 = ((_ex1_async_flush_before_28 | (ex1_instr_q[20..11] == lit(0x239, width: 10))) | (ex1_instr_q[20..11] == lit(0x259, width: 10)))
    _ex1_async_flush_before_30 = ((_ex1_async_flush_before_29 | (ex1_instr_q[20..11] == lit(0x299, width: 10))) | (ex1_instr_q[20..11] == lit(0x2b9, width: 10)))
    ex1_async_flush_before <= ((((ex1_is_eratilx | ex1_is_tlbilx) | ex1_is_tlbivax) | (ex1_is_tlbwe & mm_xu_tlbwe_binv_q)) | (ex1_is_mtspr & (_ex1_async_flush_before_30 | (ex1_instr_q[20..11] == lit(0x2d9, width: 10)))))
    ex1_is_credit_wait <= (ex1_is_mtspr & (_ex1_async_flush_before_30 | (ex1_instr_q[20..11] == lit(0x2d9, width: 10))))
    ex2_mtiar_sel <= (ex2_ord_valid & ex2_is_mtiar_q)
    dec_byp_ex3_mtiar <= ex3_mtiar_sel_q
    ex1_any_pri <= ((((((ex1_is_pri1 | ex1_is_pri2) | ex1_is_pri3) | ex1_is_pri4) | ex1_is_pri5) | ex1_is_pri6) | ex1_is_pri7)
    xu_iu_pri_val <= xu_iu_pri_val_int
    xu_iu_pri_val_int <= (xu_iu_pri_val_q & ord_is_cp_next_q.replicate(1))
    xu_iu_pri_val_d <= ((((ex1_ord_val & ex1_any_pri.replicate(1)) | xu_iu_pri_val_q) & (~xu_iu_pri_val_int)) & (~cp_flush_q))
    xu_iu_pri <= xu_iu_pri_q
    _xu_iu_pri_d_31 = ((lit(1, width: 3) & (ex1_ord_capt & ex1_is_pri1).replicate(3)) | (lit(2, width: 3) & (ex1_ord_capt & ex1_is_pri2).replicate(3)))
    _xu_iu_pri_d_32 = ((_xu_iu_pri_d_31 | (lit(3, width: 3) & (ex1_ord_capt & ex1_is_pri3).replicate(3))) | (lit(4, width: 3) & (ex1_ord_capt & ex1_is_pri4).replicate(3)))
    _xu_iu_pri_d_33 = ((_xu_iu_pri_d_32 | (lit(5, width: 3) & (ex1_ord_capt & ex1_is_pri5).replicate(3))) | (lit(6, width: 3) & (ex1_ord_capt & ex1_is_pri6).replicate(3)))
    xu_iu_pri_d <= (_xu_iu_pri_d_33 | (lit(7, width: 3) & (ex1_ord_capt & ex1_is_pri7).replicate(3)))
    ex2_ord_erat_val <= (((ex2_ord_is_eratre_q | ex2_ord_is_eratwe_q) | ex2_ord_is_eratsx_q) & (~((ex2_priv_excep_q | ex2_hyp_priv_excep_q) | ex2_tlb_illeg_q)))
    _ex2_ord_mmu_val_34 = ((((ex2_ord_is_tlbre_q | ex2_ord_is_tlbwe_q) | ex2_ord_is_tlbsx_q) | ex2_ord_is_tlbsxr_q) | ex2_ord_is_tlbsrx_q)
    _ex2_ord_mmu_val_35 = ((((_ex2_ord_mmu_val_34 | ex2_ord_is_tlbilx_q) | ex2_ord_is_tlbivax_q) | ex2_ord_is_eratilx_q) | ex2_ord_is_erativax_q)
    ex2_ord_mmu_val <= (_ex2_ord_mmu_val_35 & (~((ex2_priv_excep_q | ex2_hyp_priv_excep_q) | ex2_tlb_illeg_q)))
    xu_iu_hold_val_d <= mux((ex2_ord_valid == lit(1, width: 1)), ((ex2_tlbsel == lit(2, width: 2)) & ex2_ord_erat_val), (xu_iu_hold_val_q & (~ord_mmu_req_sent_q)))
    xu_lq_hold_val_d <= mux((ex2_ord_valid == lit(1, width: 1)), ((ex2_tlbsel == lit(3, width: 2)) & ex2_ord_erat_val), (xu_lq_hold_val_q & (~ord_mmu_req_sent_q)))
    xu_mm_hold_val_d <= mux((ex2_ord_valid == lit(1, width: 1)), ex2_ord_mmu_val, (xu_mm_hold_val_q & (~ord_mmu_req_sent_q)))
    ord_mmu_req_sent_d <= ((((xu_iu_val_d | xu_lq_val_d) | xu_mm_val_d) & ord_outstanding_q) & ord_is_cp_next_q)
    _xu_iu_val_d_36 = ((((xu_iu_hold_val_q & ord_outstanding_q) & ord_is_cp_next_q) & (~ord_mmu_req_sent_q)) & (~cp_flush_ord_tid))
    xu_iu_val_d <= (_xu_iu_val_d_36 | iu_ord_n_flush_req_q[0])
    _xu_lq_val_d_37 = ((((xu_lq_hold_val_q & ord_outstanding_q) & ord_is_cp_next_q) & (~ord_mmu_req_sent_q)) & (~cp_flush_ord_tid))
    xu_lq_val_d <= (_xu_lq_val_d_37 | lq_ord_n_flush_req_q[0])
    _xu_mm_val_d_38 = ((((xu_mm_hold_val_q & ord_outstanding_q) & ord_is_cp_next_q) & (~ord_mmu_req_sent_q)) & (~cp_flush_ord_tid))
    xu_mm_val_d <= (_xu_mm_val_d_38 | mmu_ord_n_flush_req_q[0])
    xu_iu_act <= xu_iu_val_q
    xu_lq_act <= xu_lq_val_q
    xu_mm_act <= xu_mm_val_q
    xu_iu_val_2_d <= ((ex2_ord_tid_q & xu_iu_val_q.replicate(1)) & (~cp_flush_q))
    xu_lq_val_2_d <= ((ex2_ord_tid_q & xu_lq_val_q.replicate(1)) & (~cp_flush_q))
    xu_mm_val_2_d <= ((ex2_ord_tid_q & xu_mm_val_q.replicate(1)) & (~cp_flush_q))
    xu_iu_val <= xu_iu_val_2_q
    xu_lq_val <= xu_lq_val_2_q
    xu_mm_val <= xu_mm_val_2_q
    xu_mm_itag <= ex2_ord_itag_q
    xu_lq_hold_req <= ord_hold_lq_q
    xu_iu_ord_ready <= ord_is_cp_next_q
    xu_lq_ord_ready <= ord_is_cp_next_q
    xu_mm_ord_ready <= ord_is_cp_next_q
    xu_spr_ord_ready <= ord_is_cp_next_q
    ex2_ord_cp_next_cmp <= ((cp_next_itag_t0 == ex2_ord_itag_q) & ex2_ord_tid_q)
    ord_async_flush_before_set <= ((~ex1_ord_val_q) & (ex1_ord_valid & ex1_async_flush_before).replicate(1))
    ord_async_flush_before_d <= ((ord_async_flush_before_set | ord_async_flush_before_q) & (~(iu_async_complete_q | ord_flush.replicate(1))))
    ord_async_flush_after_set <= ((~ex1_ord_val_q) & (ex1_ord_valid & ex1_async_flush_after).replicate(1))
    ord_async_flush_after_d <= ((ord_async_flush_after_set | ord_async_flush_after_q) & (~(iu_async_complete_q | ord_flush.replicate(1))))
    ord_async_credit_wait_set <= (ex1_ord_valid & ex1_is_credit_wait)
    ord_async_credit_wait_d <= ((ord_async_credit_wait_set | ord_async_credit_wait_q) & (~(iu_xu_credits_returned_q | ord_flush)))
    xu_iu_np1_async_flush <= (async_flush_req_q & (~async_flush_req_2_q))
    async_flush_req_d <= ((ord_async_flush_after_q & (reduce_or(ex2_ord_cp_next_cmp) & ord_done_q).replicate(1)) | (ord_async_flush_before_q & reduce_or(ex2_ord_cp_next_cmp).replicate(1)))
    ord_is_cp_next <= ((reduce_or(ex2_ord_cp_next_cmp) & ord_outstanding_q) & (~(reduce_or(ord_async_flush_before_q) | ord_async_credit_wait_q)))
    mmu_ord_itag_match <= ((mm_xu_itag == ex2_ord_itag_q) & ord_outstanding_q)
    spr_ord_done <= ((spr_xu_ord_write_done | spr_xu_ord_read_done) | xu_slowspr_val_in)
    ex1_ord_capt <= reduce_or(ex1_ord_val_q)
    ord_instr_d <= ex1_instr_q
    ord_mtiar_d <= (((ex2_ord_valid & ex2_is_mtiar_q) | ord_mtiar_q) & (~ex1_ord_capt))
    ord_tlb_miss_d <= (((mm_xu_tlb_miss & mmu_ord_itag_match) | ord_tlb_miss_q) & (~ex1_ord_capt))
    ord_lrat_miss_d <= (((mm_xu_lrat_miss & mmu_ord_itag_match) | ord_lrat_miss_q) & (~ex1_ord_capt))
    ord_tlb_inelig_d <= (((mm_xu_tlb_inelig & mmu_ord_itag_match) | ord_tlb_inelig_q) & (~ex1_ord_capt))
    ord_pt_fault_d <= (((mm_xu_pt_fault & mmu_ord_itag_match) | ord_pt_fault_q) & (~ex1_ord_capt))
    ord_hv_priv_d <= (((mm_xu_hv_priv & mmu_ord_itag_match) | ord_hv_priv_q) & (~ex1_ord_capt))
    ord_illeg_mmu_d <= ((mm_xu_illeg_instr | ord_illeg_mmu_q) & (~ex1_ord_capt))
    ord_lq_flush_d <= ((lq_xu_ord_n_flush_req | ord_lq_flush_q) & (~ex1_ord_capt))
    ord_spr_priv_d <= (((spr_dec_ex4_spr_priv & spr_ord_done) | ord_spr_priv_q) & (~ex1_ord_capt))
    _ord_spr_illegal_spr_d_39 = (((spr_dec_ex4_spr_illeg & spr_ord_done) | (ex2_ord_valid & ex2_illegal_op_q)) | ord_spr_illegal_spr_q)
    ord_spr_illegal_spr_d <= (_ord_spr_illegal_spr_d_39 & (~ex1_ord_capt))
    ord_hyp_priv_spr_d <= (((spr_dec_ex4_spr_hypv & spr_ord_done) | ord_hyp_priv_spr_q) & (~ex1_ord_capt))
    ord_ex3_np1_flush_d <= (((spr_dec_ex4_np1_flush & spr_ord_done) | ord_ex3_np1_flush_q) & (~ex1_ord_capt))
    ord_ill_tlb_d <= (((ex2_ord_valid & ex2_tlb_illeg_q) | ord_ill_tlb_q) & (~ex1_ord_capt))
    ord_priv_d <= (((ex2_ord_valid & ex2_priv_excep_q) | ord_priv_q) & (~ex1_ord_capt))
    ord_hyp_priv_d <= (((ex2_ord_valid & ex2_hyp_priv_excep_q) | ord_hyp_priv_q) & (~ex1_ord_capt))
    ord_ierat_par_err_d <= ((((iu_xu_ord_read_done | iu_xu_ord_write_done) & iu_xu_ord_par_err) | ord_ierat_par_err_q) & (~ex1_ord_capt))
    ord_derat_par_err_d <= ((((lq_xu_ord_read_done | lq_xu_ord_write_done) & lq_xu_ord_par_err) | ord_derat_par_err_q) & (~ex1_ord_capt))
    ord_tlb_multihit_d <= (((mmu_ord_itag_match & mm_xu_tlb_multihit) | ord_tlb_multihit_q) & (~ex1_ord_capt))
    ord_tlb_par_err_d <= (((mmu_ord_itag_match & mm_xu_tlb_par_err) | ord_tlb_par_err_q) & (~ex1_ord_capt))
    ord_tlb_lru_par_err_d <= (((mmu_ord_itag_match & mm_xu_lru_par_err) | ord_tlb_lru_par_err_q) & (~ex1_ord_capt))
    ord_local_snoop_reject_d <= (((mmu_ord_itag_match & mm_xu_local_snoop_reject) | ord_local_snoop_reject_q) & (~ex1_ord_capt))
    ord_hold_lq_d <= ((((mmu_ord_n_flush_req_q[1] & (~ord_core_block_q)) | ord_hold_lq_q) & (~ex1_ord_capt)) & ord_outstanding_q)
    _mmu_error_40 = (((((mm_xu_tlb_miss | mm_xu_lrat_miss) | mm_xu_tlb_inelig) | mm_xu_pt_fault) | mm_xu_hv_priv) | mm_xu_illeg_instr)
    mmu_error <= (_mmu_error_40 & mmu_ord_itag_match)
    mmu_ord_n_flush_req_d <= cat(
      ((mm_xu_ord_n_flush_req & mmu_ord_itag_match) & ord_outstanding_q), mmu_ord_n_flush_req_q[1]
    )
    iu_ord_n_flush_req_d <= cat((iu_xu_ord_n_flush_req & ord_outstanding_q), iu_ord_n_flush_req_q[1])
    lq_ord_n_flush_req_d <= cat((lq_xu_ord_n_flush_req & ord_outstanding_q), lq_ord_n_flush_req_q[1])
    _ord_outstanding_act_41 = ((((reduce_or(ex1_ord_val_q) | ord_outstanding_q) | ex1_ord_complete_q) | ex2_ord_complete_q) | ex3_ord_complete_q)
    ord_outstanding_act <= (((_ord_outstanding_act_41 | ex4_ord_complete_q) | ex5_ord_complete_q) | ex6_ord_complete_q)
    ord_outstanding_d <= ((ex1_ord_valid | ord_outstanding_q) & (~(ex0_ord_complete | ord_flush)))
    _ord_done_d_42 = (((ord_outstanding_q & ((ord_write_gpr | ord_read_gpr) | ord_other)) | ord_done_q) & (~ex0_ord_complete))
    ord_done_d <= (_ord_done_d_42 & (~cp_flush_ord))
    ord_flushed_d <= (((~ex1_ord_valid) & ord_flushed_q) | (ord_flush & ord_outstanding_q))
    ord_async_done <= (~(reduce_or((ord_async_flush_before_q | ord_async_flush_after_q)) | ord_async_credit_wait_q))
    ord_waiting <= ((ord_outstanding_q & ord_done_q) & ord_async_done)
    ord_timer_d <= mux(ord_waiting, (ord_timer_q + lit(1, width: 6)).resize(6), lit(0, width: 6))
    xu0_rv_hold_all <= reduce_or(ord_timeout_q)
    ex0_ord_complete <= (((ord_waiting & (~reduce_or(ex0_val_q))) & (~ex0_mul_insert)) & (~cp_flush_ord))
    ex1_ord_complete <= (ex1_ord_complete_q & (~cp_flush_ord_tid))
    ex2_ord_complete <= (ex2_ord_complete_q & (~cp_flush_ord_tid))
    ex3_ord_complete <= (ex3_ord_complete_q & (~cp_flush_ord_tid))
    ex4_ord_complete <= (ex4_ord_complete_q & (~cp_flush_ord_tid))
    ex5_ord_complete <= (ex5_ord_complete_q & (~cp_flush_ord_tid))
    ex6_ord_complete <= (ex6_ord_complete_q & (~cp_flush_ord_tid))
    _ord_other_43 = (((((ord_ill_tlb_q | ord_priv_q) | ord_hyp_priv_q) | ord_illeg_mmu_q) | ord_ierat_par_err_q) | ord_derat_par_err_q)
    ord_other <= ((((_ord_other_43 | ord_tlb_multihit_q) | ord_tlb_par_err_q) | ord_tlb_lru_par_err_q) | ord_local_snoop_reject_q)
    _ord_write_gpr_44 = ((((xu_slowspr_val_in & xu_slowspr_rw_in) | spr_xu_ord_write_done) | iu_xu_ord_read_done) | lq_xu_ord_read_done)
    _ord_write_gpr_45 = ((_ord_write_gpr_44 | (mm_xu_ord_read_done & ((~mm_xu_ord_n_flush_req) | mmu_error))) | div_dec_ex4_done)
    ord_write_gpr <= ((_ord_write_gpr_45 | mul_dec_ex6_ord_done) & (~cp_flush_ord_tid))
    _ord_read_gpr_46 = ((((xu_slowspr_val_in & (~xu_slowspr_rw_in)) | spr_xu_ord_read_done) | iu_xu_ord_write_done) | (mm_xu_ord_write_done & ((~mm_xu_ord_n_flush_req) | mmu_error)))
    _ord_read_gpr_47 = (((_ord_read_gpr_46 | lq_xu_ord_write_done) | lq_xu_ord_n_flush_req) | reduce_or(xu_iu_pri_val_int))
    ord_read_gpr <= (_ord_read_gpr_47 & (~cp_flush_ord_tid))
    dec_byp_ex1_rs_capt <= (ex1_ord_q | (reduce_or(ex2_ord_val_q) & ex2_is_erativax_q))
    dec_byp_ex1_ra_capt <= ex1_ord_q
    dec_byp_ex5_ord_sel <= ex5_ord_complete_q
    xu0_rv_ord_complete <= ex2_ord_complete
    xu0_rv_ord_itag <= ex2_ord_itag_q
    ex3_hpriv <= reduce_or(cat(ex3_excep_cond_7_7, ex3_excep_cond_6_6, ex3_excep_cond_5_5))
    dec_byp_ex4_hpriv <= ex4_hpriv_q
    dec_byp_ex4_instr <= ((ex4_instr_q & (~ex4_ord_complete).replicate(32)) | (ord_instr_q & ex4_ord_complete.replicate(32)))
    ex3_ord_np1_flush <= (ex3_ord_complete & ord_ex3_np1_flush_q)
    _ex3_excep_vector_48 = ((lit(0, width: 5) & ex3_excep_pri[16].replicate(5)) | (lit(1, width: 5) & ex3_excep_pri[15].replicate(5)))
    _ex3_excep_vector_49 = ((_ex3_excep_vector_48 | (lit(2, width: 5) & ex3_excep_pri[14].replicate(5))) | (lit(3, width: 5) & ex3_excep_pri[13].replicate(5)))
    _ex3_excep_vector_50 = ((_ex3_excep_vector_49 | (lit(4, width: 5) & ex3_excep_pri[12].replicate(5))) | (lit(5, width: 5) & ex3_excep_pri[11].replicate(5)))
    _ex3_excep_vector_51 = ((_ex3_excep_vector_50 | (lit(6, width: 5) & ex3_excep_pri[10].replicate(5))) | (lit(7, width: 5) & ex3_excep_pri[9].replicate(5)))
    _ex3_excep_vector_52 = ((_ex3_excep_vector_51 | (lit(8, width: 5) & ex3_excep_pri[8].replicate(5))) | (lit(9, width: 5) & ex3_excep_pri[7].replicate(5)))
    _ex3_excep_vector_53 = ((_ex3_excep_vector_52 | (lit(10, width: 5) & ex3_excep_pri[6].replicate(5))) | (lit(11, width: 5) & ex3_excep_pri[5].replicate(5)))
    _ex3_excep_vector_54 = ((_ex3_excep_vector_53 | (lit(12, width: 5) & ex3_excep_pri[4].replicate(5))) | (lit(13, width: 5) & ex3_excep_pri[3].replicate(5)))
    _ex3_excep_vector_55 = ((_ex3_excep_vector_54 | (lit(14, width: 5) & ex3_excep_pri[2].replicate(5))) | (lit(15, width: 5) & ex3_excep_pri[1].replicate(5)))
    ex3_excep_vector <= (_ex3_excep_vector_55 | (lit(16, width: 5) & ex3_excep_pri[0].replicate(5)))
    ex3_n_flush <= (ex3_excep_val | ex3_flush2ucode)
    ex3_np1_flush <= ex3_ord_np1_flush
    ex2_flush2ucode <= (ex2_flush2ucode_q & (ex2_ucode_q != lit(2, width: 3)))
    ex3_flush2ucode <= (ex3_flush2ucode_q & (~ex3_ord_complete))
    xu0_iu_exception_val <= ex4_excep_val_q
    xu0_iu_exception <= ex4_excep_vector_q
    xu0_iu_n_flush <= ex4_n_flush_q
    xu0_iu_np1_flush <= ex4_np1_flush_q
    xu0_iu_flush2ucode <= ex4_flush2ucode_q
    xu0_iu_perf_events <= ex4_perf_event_q
    xu_iu_is_eratre <= ex2_ord_is_eratre_q
    xu_iu_is_eratwe <= ex2_ord_is_eratwe_q
    xu_iu_is_eratsx <= ex2_ord_is_eratsx_q
    xu_iu_is_eratilx <= ex2_ord_is_eratilx_q
    xu_iu_is_erativax <= ex2_ord_is_erativax_q
    xu_iu_ws <= ex2_ord_tlb_ws_q
    xu_iu_t <= ex2_ord_tlb_t_q
    xu_lq_is_eratre <= ex2_ord_is_eratre_q
    xu_lq_is_eratwe <= ex2_ord_is_eratwe_q
    xu_lq_is_eratsx <= ex2_ord_is_eratsx_q
    xu_lq_is_eratilx <= ex2_ord_is_eratilx_q
    xu_lq_ws <= ex2_ord_tlb_ws_q
    xu_lq_t <= ex2_ord_tlb_t_q
    xu_mm_is_tlbre <= ex2_ord_is_tlbre_q
    xu_mm_is_tlbwe <= ex2_ord_is_tlbwe_q
    xu_mm_is_tlbsx <= ex2_ord_is_tlbsx_q
    xu_mm_is_tlbsxr <= ex2_ord_is_tlbsxr_q
    xu_mm_is_tlbsrx <= ex2_ord_is_tlbsrx_q
    xu_mm_is_tlbivax <= ex2_ord_is_tlbivax_q
    xu_mm_is_tlbilx <= ex2_ord_is_tlbilx_q
    spr_mmucr0_tlbsel_d_0 <= mm_xu_mmucr0_tlbsel_t0
    ex0_tlbsel <= mux((ex0_val_q == lit(1, width: 1)), spr_mmucr0_tlbsel_q_0, lit(0, width: 2))
    ex1_tlbsel <= mux((ex1_ord_val == lit(1, width: 1)), spr_mmucr0_tlbsel_q_0, lit(0, width: 2))
    ex2_tlbsel <= mux((ex2_ord_tid_q == lit(1, width: 1)), spr_mmucr0_tlbsel_q_0, lit(0, width: 2))
    ex5_t1_v <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex5_ord_t1_v_q, ex5_t1_v_q)
    ex5_t1_t <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex5_ord_t1_t_q, ex5_t1_t_q)
    ex5_t1_p <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex5_ord_t1_p_q, ex5_t1_p_q)
    ex5_t2_v <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex5_ord_t2_v_q, ex5_t2_v_q)
    ex5_t2_t <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex5_ord_t2_t_q, ex5_t2_t_q)
    ex5_t2_p <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex5_ord_t2_p_q, ex5_t2_p_q)
    ex5_t3_v <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex5_ord_t3_v_q, ex5_t3_v_q)
    ex5_t3_t <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex5_ord_t3_t_q, ex5_t3_t_q)
    ex5_t3_p <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex5_ord_t3_p_q, ex5_t3_p_q)
    ex3_itag <= mux((ex3_ord_complete == lit(1, width: 1)), ex2_ord_itag_q, ex3_itag_q)
    ex6_tid_d <= mux((ex5_ord_complete_q == lit(1, width: 1)), ex2_ord_tid_q, ex5_val_q)
    ex5_cr1_we <= (ex5_t1_v & (ex5_t1_t == lit(1, width: 3)))
    ex5_cr3_we <= (ex5_t3_v & (ex5_t3_t == lit(1, width: 3)))
    ex5_cr_we <= ((ex5_valid | ex5_ord_complete) & (ex5_cr1_we | ex5_cr3_we))
    ex5_gpr_we <= (((ex5_valid | ex5_ord_complete) & ex5_t1_v) & (ex5_t1_t == lit(0, width: 3)))
    ex5_xer_we <= (((ex5_valid | ex5_ord_complete) & ex5_t2_v) & (ex5_t2_t == lit(4, width: 3)))
    ex3_ctr_we <= ((ex3_valid & ex3_t2_v_q) & (ex3_t2_t_q == lit(3, width: 3)))
    ex3_lr_we <= ((ex3_valid & ex3_t3_v_q) & (ex3_t3_t_q == lit(2, width: 3)))
    ex5_cr_wa <= ((ex5_t1_p[4..0] & ex5_cr1_we.replicate(5)) | (ex5_t3_p & ex5_cr3_we.replicate(5)))
    xu0_gpr_ex6_we <= ex6_gpr_we_q
    xu0_xer_ex6_we <= ex6_xer_we_q
    xu0_cr_ex6_we <= ex6_cr_we_q
    xu0_ctr_ex4_we <= ex4_ctr_we_q
    xu0_lr_ex4_we <= ex4_lr_we_q
    xu0_iu_mtiar_d <= ((ex2_ord_tid_q & ex3_ord_complete) & ord_mtiar_q)
    xu0_gpr_ex6_wa <= ex6_t1_p_q
    xu0_xer_ex6_wa <= ex6_t2_p_q
    xu0_cr_ex6_wa <= ex6_cr_wa_q
    xu0_ctr_ex4_wa <= ex4_t2_p_q[2..0]
    xu0_lr_ex4_wa <= ex4_t3_p_q[2..0]
    xu0_iu_execute_vld <= ((ex4_val | (ex2_ord_tid_q & ex4_ord_complete.replicate(1))) & (~ex4_br_val_q))
    xu0_iu_itag <= ex4_itag_q
    xu0_iu_mtiar <= xu0_iu_mtiar_q
    ex6_ram_active_d <= reduce_or((ex6_tid_d & pc_xu_ram_active))
    xu0_pc_ram_done <= ((ex6_valid | ex6_ord_complete) & ex6_ram_active_q)
    ex1_any_mfspr <= (((ex1_is_mfspr | ex1_is_mfmsr) | ex1_is_mftb) | ex1_is_mfcr)
    ex1_any_mtspr <= ((((ex1_is_mtspr | ex1_is_mtmsr) | ex1_is_mtcrf) | ex1_is_wrtee) | ex1_is_wrteei)
    ex2_any_mfspr <= mux(ex2_ord_complete_q, ord_any_mfspr_q, ex2_any_mfspr_q)
    ex2_any_mtspr <= mux(ex2_ord_complete_q, ord_any_mtspr_q, ex2_any_mtspr_q)
    ex3_tid <= (ex3_val_q | (ex2_ord_tid_q & ex3_ord_complete_q.replicate(1)))
    ex0_opcode_is_31 <= ((rv_xu0_ex0_instr[31..26] == lit(31, width: 6)) & (rv_xu0_ex0_fusion[19] == lit(0, width: 1)))
    ex0_opcode_is_19 <= (rv_xu0_ex0_instr[31..26] == lit(19, width: 6))
    ex0_is_b <= (rv_xu0_ex0_instr[31..26] == lit(18, width: 6))
    ex0_is_bc <= (ex0_instr_31_26 == lit(16, width: 6))
    ex0_is_addi <= (rv_xu0_ex0_instr[31..26] == lit(14, width: 6))
    ex0_is_addic <= (rv_xu0_ex0_instr[31..26] == lit(12, width: 6))
    ex0_is_addicr <= (rv_xu0_ex0_instr[31..26] == lit(13, width: 6))
    ex0_is_addme <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[9..1] == lit(234, width: 9)))
    ex0_is_addis <= (rv_xu0_ex0_instr[31..26] == lit(15, width: 6))
    ex0_is_addze <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[9..1] == lit(202, width: 9)))
    ex0_is_andir <= (rv_xu0_ex0_instr[31..26] == lit(28, width: 6))
    ex0_is_andisr <= (rv_xu0_ex0_instr[31..26] == lit(29, width: 6))
    ex0_is_cmpi <= (ex0_instr_31_26 == lit(11, width: 6))
    ex0_is_cmpli <= (ex0_instr_31_26 == lit(10, width: 6))
    ex0_is_mulli <= (rv_xu0_ex0_instr[31..26] == lit(7, width: 6))
    ex0_is_neg <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[9..1] == lit(104, width: 9)))
    ex0_is_ori <= (rv_xu0_ex0_instr[31..26] == lit(24, width: 6))
    ex0_is_oris <= (rv_xu0_ex0_instr[31..26] == lit(25, width: 6))
    ex0_is_subfic <= (rv_xu0_ex0_instr[31..26] == lit(8, width: 6))
    ex0_is_subfze <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[9..1] == lit(200, width: 9)))
    ex0_is_twi <= (rv_xu0_ex0_instr[31..26] == lit(3, width: 6))
    ex0_is_tdi <= (rv_xu0_ex0_instr[31..26] == lit(2, width: 6))
    ex0_is_xori <= (rv_xu0_ex0_instr[31..26] == lit(26, width: 6))
    ex0_is_xoris <= (rv_xu0_ex0_instr[31..26] == lit(27, width: 6))
    ex0_is_subfme <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[9..1] == lit(232, width: 9)))
    ex0_is_mtcrf <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[10..1] == lit(144, width: 10)))
    ex0_is_mtmsr <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[10..1] == lit(146, width: 10)))
    ex0_is_mtspr <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[10..1] == lit(0x1d3, width: 10)))
    ex0_is_wrtee <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[10..1] == lit(131, width: 10)))
    ex0_is_wrteei <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[10..1] == lit(163, width: 10)))
    ex0_is_eratwe <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[10..1] == lit(211, width: 10)))
    ex0_is_erativax <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[10..1] == lit(0x333, width: 10)))
    ex0_is_eratsx <= (ex0_opcode_is_31 & (rv_xu0_ex0_instr[10..1] == lit(147, width: 10)))
    ex1_opcode_is_0 <= (ex1_instr_q[31..26] == lit(0, width: 6))
    ex1_opcode_is_19 <= (ex1_instr_q[31..26] == lit(19, width: 6))
    ex1_opcode_is_31 <= (ex1_instr_q[31..26] == lit(31, width: 6))
    ex1_is_add <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x10a, width: 9)))
    ex1_is_addc <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(10, width: 9)))
    ex1_is_adde <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(138, width: 9)))
    ex1_is_addi <= (ex1_instr_q[31..26] == lit(14, width: 6))
    ex1_is_addic <= (ex1_instr_q[31..26] == lit(12, width: 6))
    ex1_is_addicr <= (ex1_instr_q[31..26] == lit(13, width: 6))
    ex1_is_addis <= (ex1_instr_q[31..26] == lit(15, width: 6))
    ex1_is_addme <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(234, width: 9)))
    ex1_is_addze <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(202, width: 9)))
    ex1_is_andir <= (ex1_instr_q[31..26] == lit(28, width: 6))
    ex1_is_andisr <= (ex1_instr_q[31..26] == lit(29, width: 6))
    ex1_is_addg6s <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(74, width: 9)))
    ex1_is_attn <= (ex1_opcode_is_0 & (ex1_instr_q[10..1] == lit(0x100, width: 10)))
    ex1_is_bc <= (ex1_instr_q[31..26] == lit(16, width: 6))
    ex1_is_bpermd <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(252, width: 10)))
    ex1_is_cdtbcd <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x11a, width: 10)))
    ex1_is_cbcdtd <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x13a, width: 10)))
    ex1_is_cmp <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0, width: 10)))
    ex1_is_cmpi <= (ex1_instr_q[31..26] == lit(11, width: 6))
    ex1_is_cmpl <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(32, width: 10)))
    ex1_is_cmpli <= (ex1_instr_q[31..26] == lit(10, width: 6))
    ex1_is_cntlzw <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(26, width: 10)))
    ex1_is_cntlzd <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(58, width: 10)))
    ex1_is_divd <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x1e9, width: 9)))
    ex1_is_divdu <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x1c9, width: 9)))
    ex1_is_divw <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x1eb, width: 9)))
    ex1_is_divwu <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x1cb, width: 9)))
    ex1_is_divwe <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x1ab, width: 9)))
    ex1_is_divweu <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x18b, width: 9)))
    ex1_is_divde <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x1a9, width: 9)))
    ex1_is_divdeu <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(0x189, width: 9)))
    ex1_is_dlmzb <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(78, width: 9)))
    ex1_is_dnh <= (ex1_opcode_is_19 & (ex1_instr_q[10..1] == lit(198, width: 10)))
    ex1_is_ehpriv <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x10e, width: 10)))
    ex1_is_eratilx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(51, width: 10)))
    ex1_is_erativax <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x333, width: 10)))
    ex1_is_eratre <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(179, width: 10)))
    ex1_is_eratsx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(147, width: 10)))
    ex1_is_eratwe <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(211, width: 10)))
    ex1_is_isel <= (ex1_opcode_is_31 & (ex1_instr_q[5..1] == lit(15, width: 5)))
    ex1_is_mtxer <= (ex1_opcode_is_31 & (ex1_instr_q[20..1] == lit(0x81d3, width: 20)))
    ex1_is_mfxer <= (ex1_opcode_is_31 & (ex1_instr_q[20..1] == lit(0x8153, width: 20)))
    ex1_is_mflr <= (ex1_opcode_is_31 & (ex1_instr_q[20..1] == lit(0x40153, width: 20)))
    ex1_is_mftar <= (ex1_opcode_is_31 & (ex1_instr_q[20..1] == lit(0x7e553, width: 20)))
    ex1_is_mfctr <= (ex1_opcode_is_31 & (ex1_instr_q[20..1] == lit(0x48153, width: 20)))
    ex1_is_msgclr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(238, width: 10)))
    ex1_is_mtiar <= (ex1_opcode_is_31 & (ex1_instr_q[20..1] == lit(0x96dd3, width: 20)))
    ex1_is_mfcr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(19, width: 10)))
    ex1_is_mtcrf <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(144, width: 10)))
    ex1_is_mtmsr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(146, width: 10)))
    ex1_is_mtspr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x1d3, width: 10)))
    ex1_is_mulhd <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(73, width: 9)))
    ex1_is_mulhdu <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(9, width: 9)))
    ex1_is_mulhw <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(75, width: 9)))
    ex1_is_mulhwu <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(11, width: 9)))
    ex1_is_mulld <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(233, width: 10)))
    ex1_is_mulldo <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x2e9, width: 10)))
    ex1_is_mulli <= (ex1_instr_q[31..26] == lit(7, width: 6))
    ex1_is_mullw <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(235, width: 9)))
    ex1_is_neg <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(104, width: 9)))
    ex1_is_ori <= (ex1_instr_q[31..26] == lit(24, width: 6))
    ex1_is_oris <= (ex1_instr_q[31..26] == lit(25, width: 6))
    ex1_is_popcntb <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(122, width: 10)))
    ex1_is_popcntw <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x17a, width: 10)))
    ex1_is_popcntd <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x1fa, width: 10)))
    ex1_is_srad <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x31a, width: 10)))
    ex1_is_sradi <= (ex1_opcode_is_31 & (ex1_instr_q[10..2] == lit(0x19d, width: 9)))
    ex1_is_sraw <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x318, width: 10)))
    ex1_is_srawi <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x338, width: 10)))
    ex1_is_subf <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(40, width: 9)))
    ex1_is_subfc <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(8, width: 9)))
    ex1_is_subfe <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(136, width: 9)))
    ex1_is_subfic <= (ex1_instr_q[31..26] == lit(8, width: 6))
    ex1_is_subfme <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(232, width: 9)))
    ex1_is_subfze <= (ex1_opcode_is_31 & (ex1_instr_q[9..1] == lit(200, width: 9)))
    ex1_is_tlbilx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(18, width: 10)))
    ex1_is_tlbivax <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x312, width: 10)))
    ex1_is_tlbre <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3b2, width: 10)))
    ex1_is_tlbsx <= (ex1_opcode_is_31 & (ex1_instr_q[10..0] == lit(0x724, width: 11)))
    ex1_is_tlbsxr <= (ex1_opcode_is_31 & (ex1_instr_q[10..0] == lit(0x725, width: 11)))
    ex1_is_tlbsrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x352, width: 10)))
    ex1_is_tlbwe <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3d2, width: 10)))
    ex1_is_td <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(68, width: 10)))
    ex1_is_tdi <= (ex1_instr_q[31..26] == lit(2, width: 6))
    ex1_is_tw <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(4, width: 10)))
    ex1_is_twi <= (ex1_instr_q[31..26] == lit(3, width: 6))
    ex1_is_wrtee <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(131, width: 10)))
    ex1_is_wrteei <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(163, width: 10)))
    ex1_is_xori <= (ex1_instr_q[31..26] == lit(26, width: 6))
    ex1_is_xoris <= (ex1_instr_q[31..26] == lit(27, width: 6))
    ex1_is_mfspr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x153, width: 10)))
    ex1_is_mfmsr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(83, width: 10)))
    ex1_is_mftb <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x173, width: 10)))
    ex1_is_pri1 <= (ex1_opcode_is_31 & (ex1_instr_q[25..0] == lit(0x3fffb78, width: 26)))
    ex1_is_pri2 <= (ex1_opcode_is_31 & (ex1_instr_q[25..0] == lit(0x210b78, width: 26)))
    ex1_is_pri3 <= (ex1_opcode_is_31 & (ex1_instr_q[25..0] == lit(0xc63378, width: 26)))
    ex1_is_pri4 <= (ex1_opcode_is_31 & (ex1_instr_q[25..0] == lit(0x421378, width: 26)))
    ex1_is_pri5 <= (ex1_opcode_is_31 & (ex1_instr_q[25..0] == lit(0xa52b78, width: 26)))
    ex1_is_pri6 <= (ex1_opcode_is_31 & (ex1_instr_q[25..0] == lit(0x631b78, width: 26)))
    ex1_is_pri7 <= (ex1_opcode_is_31 & (ex1_instr_q[25..0] == lit(0xe73b78, width: 26)))
    _siv_56 = cat(
      exx_act_latch_scout[3..0], ex1_s2_v_latch_scout, ex1_s2_t_latch_scout, ex1_s3_v_latch_scout,
      ex1_s3_t_latch_scout, ex1_t1_t_latch_scout, ex1_t2_t_latch_scout, ex1_t3_t_latch_scout,
      ex1_t1_v_latch_scout, ex1_t2_v_latch_scout, ex1_t3_v_latch_scout, ex1_t1_p_latch_scout,
      ex1_t2_p_latch_scout, ex1_t3_p_latch_scout, ex1_instr_latch_scout, ex1_ucode_latch_scout,
      ex1_itag_latch_scout, ex2_add_ci_sel_latch_scout, ex2_itag_latch_scout, ex2_t1_p_latch_scout,
      ex2_t2_p_latch_scout, ex2_t3_p_latch_scout, ex3_t1_p_latch_scout, ex3_t2_p_latch_scout,
      ex3_t3_p_latch_scout, ex3_itag_latch_scout, ex4_itag_latch_scout, cp_flush_latch_scout,
      ex0_val_latch_scout, ex1_val_latch_scout, ex2_val_latch_scout, ex3_val_latch_scout,
      ex4_val_latch_scout, ex5_val_latch_scout, ex6_val_latch_scout, ex1_ord_val_latch_scout,
      ex2_ord_val_latch_scout, ex3_ord_val_latch_scout, ex4_ord_val_latch_scout,
      spr_msr_cm_latch_scout, spr_msr_gs_latch_scout, spr_msr_pr_latch_scout,
      spr_epcr_dgtmi_latch_scout, spr_ccr2_notlb_latch_scout, ex4_br_val_latch_scout,
      ex1_ord_latch_scout, ex2_ord_latch_scout, ex3_ord_latch_scout, ex2_t1_v_latch_scout,
      ex2_t2_v_latch_scout, ex2_t3_v_latch_scout, ex2_t1_t_latch_scout, ex2_t2_t_latch_scout,
      ex2_t3_t_latch_scout, ex3_t1_v_latch_scout, ex3_t2_v_latch_scout, ex3_t3_v_latch_scout,
      ex3_t1_t_latch_scout, ex3_t2_t_latch_scout, ex3_t3_t_latch_scout, ex4_t1_v_latch_scout,
      ex4_t2_v_latch_scout, ex4_t3_v_latch_scout, ex4_t1_t_latch_scout, ex4_t2_t_latch_scout,
      ex4_t3_t_latch_scout, ex4_t1_p_latch_scout, ex4_t2_p_latch_scout, ex4_t3_p_latch_scout,
      ex5_t1_v_latch_scout, ex5_t2_v_latch_scout, ex5_t3_v_latch_scout, ex5_t1_t_latch_scout,
      ex5_t2_t_latch_scout, ex5_t3_t_latch_scout, ex5_t1_p_latch_scout, ex5_t2_p_latch_scout,
      ex5_t3_p_latch_scout, ex5_ord_t1_v_latch_scout, ex5_ord_t2_v_latch_scout,
      ex5_ord_t3_v_latch_scout, ex5_ord_t1_t_latch_scout, ex5_ord_t2_t_latch_scout,
      ex5_ord_t3_t_latch_scout, ex5_ord_t1_p_latch_scout, ex5_ord_t2_p_latch_scout,
      ex5_ord_t3_p_latch_scout, ex6_gpr_we_latch_scout, ex6_xer_we_latch_scout, ex6_cr_we_latch_scout,
      ex6_cr_wa_latch_scout, ex4_ctr_we_latch_scout, ex4_lr_we_latch_scout, ex6_t1_p_latch_scout,
      ex6_t2_p_latch_scout, spr_ccr2_en_attn_latch_scout, spr_ccr4_en_dnh_latch_scout,
      spr_ccr2_en_pc_latch_scout, ex2_ord_tid_latch_scout, ex2_ord_itag_latch_scout,
      ex2_ord_is_eratre_latch_scout, ex2_ord_is_eratwe_latch_scout, ex2_ord_is_eratsx_latch_scout,
      ex2_ord_is_eratilx_latch_scout, ex2_ord_is_erativax_latch_scout, ex2_ord_is_tlbre_latch_scout,
      ex2_ord_is_tlbwe_latch_scout, ex2_ord_is_tlbsx_latch_scout, ex2_ord_is_tlbsxr_latch_scout,
      ex2_ord_is_tlbsrx_latch_scout, ex2_ord_is_tlbivax_latch_scout, ex2_ord_is_tlbilx_latch_scout,
      ex2_ord_tlb_ws_latch_scout, ex2_ord_tlb_t_latch_scout, ex2_priv_excep_latch_scout,
      ex2_hyp_priv_excep_latch_scout, ex2_illegal_op_latch_scout, ex2_flush2ucode_latch_scout,
      ex2_tlb_illeg_latch_scout, ex3_priv_excep_latch_scout, ex3_hyp_priv_excep_latch_scout,
      ex3_illegal_op_latch_scout, ex3_flush2ucode_latch_scout, ex4_flush2ucode_latch_scout,
      ex1_ord_complete_latch_scout, ex2_ord_complete_latch_scout, ex3_ord_complete_latch_scout,
      ex4_ord_complete_latch_scout, ex5_ord_complete_latch_scout, ex6_ord_complete_latch_scout,
      xu_iu_pri_latch_scout, xu_iu_pri_val_latch_scout, xu_iu_hold_val_latch_scout,
      xu_lq_hold_val_latch_scout, xu_mm_hold_val_latch_scout, xu_iu_val_latch_scout,
      xu_lq_val_latch_scout, xu_mm_val_latch_scout, xu_iu_val_2_latch_scout, xu_lq_val_2_latch_scout,
      xu_mm_val_2_latch_scout, ord_tlb_miss_latch_scout, ord_lrat_miss_latch_scout,
      ord_tlb_inelig_latch_scout, ord_pt_fault_latch_scout, ord_hv_priv_latch_scout,
      ord_illeg_mmu_latch_scout, ord_lq_flush_latch_scout, ord_spr_priv_latch_scout,
      ord_spr_illegal_spr_latch_scout, ord_hyp_priv_spr_latch_scout, ord_ex3_np1_flush_latch_scout,
      ord_ill_tlb_latch_scout, ord_priv_latch_scout, ord_hyp_priv_latch_scout,
      ord_hold_lq_latch_scout, ord_outstanding_latch_scout, ord_flushed_latch_scout,
      ord_done_latch_scout, ord_mmu_req_sent_latch_scout, ord_core_block_latch_scout,
      ord_ierat_par_err_latch_scout, ord_derat_par_err_latch_scout, ord_tlb_multihit_latch_scout,
      ord_tlb_par_err_latch_scout, ord_tlb_lru_par_err_latch_scout,
      ord_local_snoop_reject_latch_scout, mmu_ord_n_flush_req_latch_scout,
      iu_ord_n_flush_req_latch_scout, lq_ord_n_flush_req_latch_scout, ex4_np1_flush_latch_scout,
      ex4_n_flush_latch_scout, ex4_excep_val_latch_scout, ex4_excep_vector_latch_scout,
      ex2_ucode_latch_scout, ex2_is_ehpriv_latch_scout, ex3_is_ehpriv_latch_scout,
      ex2_is_mtiar_latch_scout, ex3_mtiar_sel_latch_scout, ord_mtiar_latch_scout,
      ord_instr_latch_scout, ex2_is_erativax_latch_scout, xu0_iu_mtiar_latch_scout,
      ord_is_cp_next_latch_scout, ord_flush_1_latch_scout, ord_flush_2_latch_scout,
      spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_scout,
      mm_xu_tlbwe_binv_latch_scout, ex2_instr_latch_scout, ex3_instr_latch_scout,
      ex4_instr_latch_scout, ex4_hpriv_latch_scout, ex2_any_popcnt_latch_scout,
      ex3_any_popcnt_latch_scout, ex4_any_popcnt_latch_scout, ex2_any_cntlz_latch_scout,
      ex3_any_cntlz_latch_scout, ex2_is_bpermd_latch_scout, ex3_is_bpermd_latch_scout,
      ex2_is_dlmzb_latch_scout, ex3_is_dlmzb_latch_scout, ex2_mul_multicyc_latch_scout,
      ex3_mul_multicyc_latch_scout, ex2_mul_2c_latch_scout, ex2_mul_3c_latch_scout,
      ex2_mul_4c_latch_scout, ex3_mul_2c_latch_scout, ex3_mul_3c_latch_scout, ex3_mul_4c_latch_scout,
      ex4_mul_2c_latch_scout, ex4_mul_3c_latch_scout, ex4_mul_4c_latch_scout, ex5_mul_3c_latch_scout,
      ex5_mul_4c_latch_scout, ex6_mul_4c_latch_scout, exx_mul_tid_latch_scout,
      ex2_is_mtspr_latch_scout, ex3_is_mtspr_latch_scout, ex6_ram_active_latch_scout,
      ex6_tid_latch_scout, ex1_spec_flush_latch_scout, ex2_spec_flush_latch_scout,
      ex3_spec_flush_latch_scout, ord_async_flush_before_latch_scout,
      ord_async_flush_after_latch_scout, ord_async_credit_wait_latch_scout,
      async_flush_req_latch_scout, async_flush_req_2_latch_scout, iu_async_complete_latch_scout,
      iu_xu_credits_returned_latch_scout, ex2_any_mfspr_latch_scout, ex3_any_mfspr_latch_scout,
      ex2_any_mtspr_latch_scout, ex3_any_mtspr_latch_scout, ex4_perf_event_latch_scout,
      ord_any_mfspr_latch_scout, ord_any_mtspr_latch_scout, ord_timer_latch_scout,
      ord_timeout_latch_scout
    )
    siv <= cat(_siv_56, scan_in)
    scan_out <= exx_act_latch_scout[4]
    unused <= reduce_or(cat(rv_xu0_ex0_t2_p[5..4], rv_xu0_ex0_t3_p[5]))
    ord_core_block_d <= lit(0, width: 1)
    exx_act_latch_act <= lit(1, width: 1)
    exx_act_latch_scin <= cat(exx_act_latch_scout[3..0], ex1_s2_v_latch_scout)
    ex1_s2_v_latch_act <= exx_act_5_5
    ex1_s2_v_latch_scin <= ex1_s2_t_latch_scout[2]
    ex1_s2_t_latch_act <= exx_act_5_5
    ex1_s2_t_latch_scin <= cat(ex1_s2_t_latch_scout[1..0], ex1_s3_v_latch_scout)
    ex1_s3_v_latch_act <= exx_act_5_5
    ex1_s3_v_latch_scin <= ex1_s3_t_latch_scout[2]
    ex1_s3_t_latch_act <= exx_act_5_5
    ex1_s3_t_latch_scin <= cat(ex1_s3_t_latch_scout[1..0], ex1_t1_t_latch_scout[2])
    ex1_t1_t_latch_act <= exx_act_5_5
    ex1_t1_t_latch_scin <= cat(ex1_t1_t_latch_scout[1..0], ex1_t2_t_latch_scout[2])
    ex1_t2_t_latch_act <= exx_act_5_5
    ex1_t2_t_latch_scin <= cat(ex1_t2_t_latch_scout[1..0], ex1_t3_t_latch_scout[2])
    ex1_t3_t_latch_act <= exx_act_5_5
    ex1_t3_t_latch_scin <= cat(ex1_t3_t_latch_scout[1..0], ex1_t1_v_latch_scout)
    ex1_t1_v_latch_act <= exx_act_5_5
    ex1_t1_v_latch_scin <= ex1_t2_v_latch_scout
    ex1_t2_v_latch_act <= exx_act_5_5
    ex1_t2_v_latch_scin <= ex1_t3_v_latch_scout
    ex1_t3_v_latch_act <= exx_act_5_5
    ex1_t3_v_latch_scin <= ex1_t1_p_latch_scout[5]
    ex1_t1_p_latch_act <= exx_act_5_5
    ex1_t1_p_latch_scin <= cat(ex1_t1_p_latch_scout[4..0], ex1_t2_p_latch_scout[3])
    ex1_t2_p_latch_act <= exx_act_5_5
    ex1_t2_p_latch_scin <= cat(ex1_t2_p_latch_scout[2..0], ex1_t3_p_latch_scout[4])
    ex1_t2_p_latch_din <= rv_xu0_ex0_t2_p[3..0]
    ex1_t3_p_latch_act <= exx_act_5_5
    ex1_t3_p_latch_scin <= cat(ex1_t3_p_latch_scout[3..0], ex1_instr_latch_scout[31])
    ex1_t3_p_latch_din <= rv_xu0_ex0_t3_p[4..0]
    ex1_instr_latch_act <= exx_act_5_5
    ex1_instr_latch_scin <= cat(ex1_instr_latch_scout[30..0], ex1_ucode_latch_scout[2])
    ex1_ucode_latch_act <= exx_act_5_5
    ex1_ucode_latch_scin <= cat(ex1_ucode_latch_scout[1..0], ex1_itag_latch_scout[6])
    ex1_itag_latch_act <= exx_act_5_5
    ex1_itag_latch_scin <= cat(ex1_itag_latch_scout[5..0], ex2_add_ci_sel_latch_scout[1])
    ex2_add_ci_sel_latch_act <= exx_act_4_4
    ex2_add_ci_sel_latch_scin <= cat(ex2_add_ci_sel_latch_scout[0], ex2_itag_latch_scout[6])
    ex2_itag_latch_act <= exx_act_4_4
    ex2_itag_latch_scin <= cat(ex2_itag_latch_scout[5..0], ex2_t1_p_latch_scout[5])
    ex2_t1_p_latch_act <= exx_act_4_4
    ex2_t1_p_latch_scin <= cat(ex2_t1_p_latch_scout[4..0], ex2_t2_p_latch_scout[3])
    ex2_t2_p_latch_act <= exx_act_4_4
    ex2_t2_p_latch_scin <= cat(ex2_t2_p_latch_scout[2..0], ex2_t3_p_latch_scout[4])
    ex2_t3_p_latch_act <= exx_act_4_4
    ex2_t3_p_latch_scin <= cat(ex2_t3_p_latch_scout[3..0], ex3_t1_p_latch_scout[5])
    ex3_t1_p_latch_act <= exx_act_3_3
    ex3_t1_p_latch_scin <= cat(ex3_t1_p_latch_scout[4..0], ex3_t2_p_latch_scout[3])
    ex3_t2_p_latch_act <= exx_act_3_3
    ex3_t2_p_latch_scin <= cat(ex3_t2_p_latch_scout[2..0], ex3_t3_p_latch_scout[4])
    ex3_t3_p_latch_act <= exx_act_3_3
    ex3_t3_p_latch_scin <= cat(ex3_t3_p_latch_scout[3..0], ex3_itag_latch_scout[6])
    ex3_itag_latch_act <= exx_act_3_3
    ex3_itag_latch_scin <= cat(ex3_itag_latch_scout[5..0], ex4_itag_latch_scout[6])
    ex4_itag_latch_act <= exx_act_2_2
    ex4_itag_latch_scin <= cat(ex4_itag_latch_scout[5..0], cp_flush_latch_scout)
    cp_flush_latch_act <= lit(1, width: 1)
    cp_flush_latch_scin <= ex0_val_latch_scout
    ex0_val_latch_act <= lit(1, width: 1)
    ex0_val_latch_scin <= ex1_val_latch_scout
    ex1_val_latch_act <= lit(1, width: 1)
    ex1_val_latch_scin <= ex2_val_latch_scout
    ex2_val_latch_act <= lit(1, width: 1)
    ex2_val_latch_scin <= ex3_val_latch_scout
    ex3_val_latch_act <= lit(1, width: 1)
    ex3_val_latch_scin <= ex4_val_latch_scout
    ex4_val_latch_act <= lit(1, width: 1)
    ex4_val_latch_scin <= ex5_val_latch_scout
    ex5_val_latch_act <= lit(1, width: 1)
    ex5_val_latch_scin <= ex6_val_latch_scout
    ex6_val_latch_act <= lit(1, width: 1)
    ex6_val_latch_scin <= ex1_ord_val_latch_scout
    ex1_ord_val_latch_act <= lit(1, width: 1)
    ex1_ord_val_latch_scin <= ex2_ord_val_latch_scout
    ex2_ord_val_latch_act <= lit(1, width: 1)
    ex2_ord_val_latch_scin <= ex3_ord_val_latch_scout
    ex3_ord_val_latch_act <= lit(1, width: 1)
    ex3_ord_val_latch_scin <= ex4_ord_val_latch_scout
    ex4_ord_val_latch_act <= lit(1, width: 1)
    ex4_ord_val_latch_scin <= spr_msr_cm_latch_scout
    spr_msr_cm_latch_act <= lit(1, width: 1)
    spr_msr_cm_latch_scin <= spr_msr_gs_latch_scout
    spr_msr_gs_latch_act <= lit(1, width: 1)
    spr_msr_gs_latch_scin <= spr_msr_pr_latch_scout
    spr_msr_pr_latch_act <= lit(1, width: 1)
    spr_msr_pr_latch_scin <= spr_epcr_dgtmi_latch_scout
    spr_epcr_dgtmi_latch_act <= lit(1, width: 1)
    spr_epcr_dgtmi_latch_scin <= spr_ccr2_notlb_latch_scout
    spr_ccr2_notlb_latch_act <= lit(1, width: 1)
    spr_ccr2_notlb_latch_scin <= ex4_br_val_latch_scout
    ex4_br_val_latch_act <= lit(1, width: 1)
    ex4_br_val_latch_scin <= ex1_ord_latch_scout
    ex1_ord_latch_act <= lit(1, width: 1)
    ex1_ord_latch_scin <= ex2_ord_latch_scout
    ex2_ord_latch_act <= lit(1, width: 1)
    ex2_ord_latch_scin <= ex3_ord_latch_scout
    ex3_ord_latch_act <= exx_act_3_3
    ex3_ord_latch_scin <= ex2_t1_v_latch_scout
    ex2_t1_v_latch_act <= exx_act_4_4
    ex2_t1_v_latch_scin <= ex2_t2_v_latch_scout
    ex2_t2_v_latch_act <= exx_act_4_4
    ex2_t2_v_latch_scin <= ex2_t3_v_latch_scout
    ex2_t3_v_latch_act <= exx_act_4_4
    ex2_t3_v_latch_scin <= ex2_t1_t_latch_scout[2]
    ex2_t1_t_latch_act <= exx_act_4_4
    ex2_t1_t_latch_scin <= cat(ex2_t1_t_latch_scout[1..0], ex2_t2_t_latch_scout[2])
    ex2_t2_t_latch_act <= exx_act_4_4
    ex2_t2_t_latch_scin <= cat(ex2_t2_t_latch_scout[1..0], ex2_t3_t_latch_scout[2])
    ex2_t3_t_latch_act <= exx_act_4_4
    ex2_t3_t_latch_scin <= cat(ex2_t3_t_latch_scout[1..0], ex3_t1_v_latch_scout)
    ex3_t1_v_latch_act <= exx_act_3_3
    ex3_t1_v_latch_scin <= ex3_t2_v_latch_scout
    ex3_t2_v_latch_act <= exx_act_3_3
    ex3_t2_v_latch_scin <= ex3_t3_v_latch_scout
    ex3_t3_v_latch_act <= exx_act_3_3
    ex3_t3_v_latch_scin <= ex3_t1_t_latch_scout[2]
    ex3_t1_t_latch_act <= exx_act_3_3
    ex3_t1_t_latch_scin <= cat(ex3_t1_t_latch_scout[1..0], ex3_t2_t_latch_scout[2])
    ex3_t2_t_latch_act <= exx_act_3_3
    ex3_t2_t_latch_scin <= cat(ex3_t2_t_latch_scout[1..0], ex3_t3_t_latch_scout[2])
    ex3_t3_t_latch_act <= exx_act_3_3
    ex3_t3_t_latch_scin <= cat(ex3_t3_t_latch_scout[1..0], ex4_t1_v_latch_scout)
    ex4_t1_v_latch_act <= exx_act_2_2
    ex4_t1_v_latch_scin <= ex4_t2_v_latch_scout
    ex4_t2_v_latch_act <= exx_act_2_2
    ex4_t2_v_latch_scin <= ex4_t3_v_latch_scout
    ex4_t3_v_latch_act <= exx_act_2_2
    ex4_t3_v_latch_scin <= ex4_t1_t_latch_scout[2]
    ex4_t1_t_latch_act <= exx_act_2_2
    ex4_t1_t_latch_scin <= cat(ex4_t1_t_latch_scout[1..0], ex4_t2_t_latch_scout[2])
    ex4_t2_t_latch_act <= exx_act_2_2
    ex4_t2_t_latch_scin <= cat(ex4_t2_t_latch_scout[1..0], ex4_t3_t_latch_scout[2])
    ex4_t3_t_latch_act <= exx_act_2_2
    ex4_t3_t_latch_scin <= cat(ex4_t3_t_latch_scout[1..0], ex4_t1_p_latch_scout[5])
    ex4_t1_p_latch_act <= exx_act_2_2
    ex4_t1_p_latch_scin <= cat(ex4_t1_p_latch_scout[4..0], ex4_t2_p_latch_scout[3])
    ex4_t2_p_latch_act <= exx_act_2_2
    ex4_t2_p_latch_scin <= cat(ex4_t2_p_latch_scout[2..0], ex4_t3_p_latch_scout[4])
    ex4_t3_p_latch_act <= exx_act_2_2
    ex4_t3_p_latch_scin <= cat(ex4_t3_p_latch_scout[3..0], ex5_t1_v_latch_scout)
    ex5_t1_v_latch_act <= exx_act_1_1
    ex5_t1_v_latch_scin <= ex5_t2_v_latch_scout
    ex5_t2_v_latch_act <= exx_act_1_1
    ex5_t2_v_latch_scin <= ex5_t3_v_latch_scout
    ex5_t3_v_latch_act <= exx_act_1_1
    ex5_t3_v_latch_scin <= ex5_t1_t_latch_scout[2]
    ex5_t1_t_latch_act <= exx_act_1_1
    ex5_t1_t_latch_scin <= cat(ex5_t1_t_latch_scout[1..0], ex5_t2_t_latch_scout[2])
    ex5_t2_t_latch_act <= exx_act_1_1
    ex5_t2_t_latch_scin <= cat(ex5_t2_t_latch_scout[1..0], ex5_t3_t_latch_scout[2])
    ex5_t3_t_latch_act <= exx_act_1_1
    ex5_t3_t_latch_scin <= cat(ex5_t3_t_latch_scout[1..0], ex5_t1_p_latch_scout[5])
    ex5_t1_p_latch_act <= exx_act_1_1
    ex5_t1_p_latch_scin <= cat(ex5_t1_p_latch_scout[4..0], ex5_t2_p_latch_scout[3])
    ex5_t2_p_latch_act <= exx_act_1_1
    ex5_t2_p_latch_scin <= cat(ex5_t2_p_latch_scout[2..0], ex5_t3_p_latch_scout[4])
    ex5_t3_p_latch_act <= exx_act_1_1
    ex5_t3_p_latch_scin <= cat(ex5_t3_p_latch_scout[3..0], ex5_ord_t1_v_latch_scout)
    ex5_ord_t1_v_latch_scin <= ex5_ord_t2_v_latch_scout
    ex5_ord_t2_v_latch_scin <= ex5_ord_t3_v_latch_scout
    ex5_ord_t3_v_latch_scin <= ex5_ord_t1_t_latch_scout[2]
    ex5_ord_t1_t_latch_scin <= cat(ex5_ord_t1_t_latch_scout[1..0], ex5_ord_t2_t_latch_scout[2])
    ex5_ord_t2_t_latch_scin <= cat(ex5_ord_t2_t_latch_scout[1..0], ex5_ord_t3_t_latch_scout[2])
    ex5_ord_t3_t_latch_scin <= cat(ex5_ord_t3_t_latch_scout[1..0], ex5_ord_t1_p_latch_scout[5])
    ex5_ord_t1_p_latch_scin <= cat(ex5_ord_t1_p_latch_scout[4..0], ex5_ord_t2_p_latch_scout[3])
    ex5_ord_t2_p_latch_scin <= cat(ex5_ord_t2_p_latch_scout[2..0], ex5_ord_t3_p_latch_scout[4])
    ex5_ord_t3_p_latch_scin <= cat(ex5_ord_t3_p_latch_scout[3..0], ex6_gpr_we_latch_scout)
    ex6_gpr_we_latch_act <= lit(1, width: 1)
    ex6_gpr_we_latch_scin <= ex6_xer_we_latch_scout
    ex6_xer_we_latch_act <= lit(1, width: 1)
    ex6_xer_we_latch_scin <= ex6_cr_we_latch_scout
    ex6_cr_we_latch_act <= lit(1, width: 1)
    ex6_cr_we_latch_scin <= ex6_cr_wa_latch_scout[4]
    ex6_cr_wa_latch_act <= exx_act_0_0
    ex6_cr_wa_latch_scin <= cat(ex6_cr_wa_latch_scout[3..0], ex4_ctr_we_latch_scout)
    ex4_ctr_we_latch_act <= lit(1, width: 1)
    ex4_ctr_we_latch_scin <= ex4_lr_we_latch_scout
    ex4_lr_we_latch_act <= lit(1, width: 1)
    ex4_lr_we_latch_scin <= ex6_t1_p_latch_scout[5]
    ex6_t1_p_latch_act <= exx_act_0_0
    ex6_t1_p_latch_scin <= cat(ex6_t1_p_latch_scout[4..0], ex6_t2_p_latch_scout[3])
    ex6_t2_p_latch_act <= exx_act_0_0
    ex6_t2_p_latch_scin <= cat(ex6_t2_p_latch_scout[2..0], spr_ccr2_en_attn_latch_scout)
    spr_ccr2_en_attn_latch_act <= lit(1, width: 1)
    spr_ccr2_en_attn_latch_scin <= spr_ccr4_en_dnh_latch_scout
    spr_ccr4_en_dnh_latch_act <= lit(1, width: 1)
    spr_ccr4_en_dnh_latch_scin <= spr_ccr2_en_pc_latch_scout
    spr_ccr2_en_pc_latch_act <= lit(1, width: 1)
    spr_ccr2_en_pc_latch_scin <= ex2_ord_tid_latch_scout
    ex2_ord_tid_latch_scin <= ex2_ord_itag_latch_scout[6]
    ex2_ord_itag_latch_scin <= cat(ex2_ord_itag_latch_scout[5..0], ex2_ord_is_eratre_latch_scout)
    ex2_ord_is_eratre_latch_scin <= ex2_ord_is_eratwe_latch_scout
    ex2_ord_is_eratwe_latch_scin <= ex2_ord_is_eratsx_latch_scout
    ex2_ord_is_eratsx_latch_scin <= ex2_ord_is_eratilx_latch_scout
    ex2_ord_is_eratilx_latch_scin <= ex2_ord_is_erativax_latch_scout
    ex2_ord_is_erativax_latch_scin <= ex2_ord_is_tlbre_latch_scout
    ex2_ord_is_tlbre_latch_scin <= ex2_ord_is_tlbwe_latch_scout
    ex2_ord_is_tlbwe_latch_scin <= ex2_ord_is_tlbsx_latch_scout
    ex2_ord_is_tlbsx_latch_scin <= ex2_ord_is_tlbsxr_latch_scout
    ex2_ord_is_tlbsxr_latch_scin <= ex2_ord_is_tlbsrx_latch_scout
    ex2_ord_is_tlbsrx_latch_scin <= ex2_ord_is_tlbivax_latch_scout
    ex2_ord_is_tlbivax_latch_scin <= ex2_ord_is_tlbilx_latch_scout
    ex2_ord_is_tlbilx_latch_scin <= ex2_ord_tlb_ws_latch_scout[1]
    ex2_ord_tlb_ws_latch_scin <= cat(ex2_ord_tlb_ws_latch_scout[0], ex2_ord_tlb_t_latch_scout[2])
    ex2_ord_tlb_ws_latch_din <= ex1_instr_q[12..11]
    ex2_ord_tlb_t_latch_scin <= cat(ex2_ord_tlb_t_latch_scout[1..0], ex2_priv_excep_latch_scout)
    ex2_ord_tlb_t_latch_din <= ex1_instr_q[23..21]
    ex2_priv_excep_latch_act <= exx_act_4_4
    ex2_priv_excep_latch_scin <= ex2_hyp_priv_excep_latch_scout
    ex2_hyp_priv_excep_latch_act <= exx_act_4_4
    ex2_hyp_priv_excep_latch_scin <= ex2_illegal_op_latch_scout
    ex2_illegal_op_latch_act <= exx_act_4_4
    ex2_illegal_op_latch_scin <= ex2_flush2ucode_latch_scout
    ex2_flush2ucode_latch_act <= lit(1, width: 1)
    ex2_flush2ucode_latch_scin <= ex2_tlb_illeg_latch_scout
    ex2_tlb_illeg_latch_act <= exx_act_4_4
    ex2_tlb_illeg_latch_scin <= ex3_priv_excep_latch_scout
    ex3_priv_excep_latch_act <= exx_act_3_3
    ex3_priv_excep_latch_scin <= ex3_hyp_priv_excep_latch_scout
    ex3_hyp_priv_excep_latch_act <= exx_act_3_3
    ex3_hyp_priv_excep_latch_scin <= ex3_illegal_op_latch_scout
    ex3_illegal_op_latch_act <= exx_act_3_3
    ex3_illegal_op_latch_scin <= ex3_flush2ucode_latch_scout
    ex3_flush2ucode_latch_act <= lit(1, width: 1)
    ex3_flush2ucode_latch_scin <= ex4_flush2ucode_latch_scout
    ex4_flush2ucode_latch_act <= lit(1, width: 1)
    ex4_flush2ucode_latch_scin <= ex1_ord_complete_latch_scout
    ex1_ord_complete_latch_act <= lit(1, width: 1)
    ex1_ord_complete_latch_scin <= ex2_ord_complete_latch_scout
    ex2_ord_complete_latch_act <= lit(1, width: 1)
    ex2_ord_complete_latch_scin <= ex3_ord_complete_latch_scout
    ex3_ord_complete_latch_act <= lit(1, width: 1)
    ex3_ord_complete_latch_scin <= ex4_ord_complete_latch_scout
    ex4_ord_complete_latch_act <= lit(1, width: 1)
    ex4_ord_complete_latch_scin <= ex5_ord_complete_latch_scout
    ex5_ord_complete_latch_act <= lit(1, width: 1)
    ex5_ord_complete_latch_scin <= ex6_ord_complete_latch_scout
    ex6_ord_complete_latch_act <= lit(1, width: 1)
    ex6_ord_complete_latch_scin <= xu_iu_pri_latch_scout[2]
    xu_iu_pri_latch_scin <= cat(xu_iu_pri_latch_scout[1..0], xu_iu_pri_val_latch_scout)
    xu_iu_pri_val_latch_act <= lit(1, width: 1)
    xu_iu_pri_val_latch_scin <= xu_iu_hold_val_latch_scout
    xu_iu_hold_val_latch_act <= lit(1, width: 1)
    xu_iu_hold_val_latch_scin <= xu_lq_hold_val_latch_scout
    xu_lq_hold_val_latch_act <= lit(1, width: 1)
    xu_lq_hold_val_latch_scin <= xu_mm_hold_val_latch_scout
    xu_mm_hold_val_latch_act <= lit(1, width: 1)
    xu_mm_hold_val_latch_scin <= xu_iu_val_latch_scout
    xu_iu_val_latch_act <= lit(1, width: 1)
    xu_iu_val_latch_scin <= xu_lq_val_latch_scout
    xu_lq_val_latch_act <= lit(1, width: 1)
    xu_lq_val_latch_scin <= xu_mm_val_latch_scout
    xu_mm_val_latch_act <= lit(1, width: 1)
    xu_mm_val_latch_scin <= xu_iu_val_2_latch_scout
    xu_iu_val_2_latch_act <= lit(1, width: 1)
    xu_iu_val_2_latch_scin <= xu_lq_val_2_latch_scout
    xu_lq_val_2_latch_act <= lit(1, width: 1)
    xu_lq_val_2_latch_scin <= xu_mm_val_2_latch_scout
    xu_mm_val_2_latch_act <= lit(1, width: 1)
    xu_mm_val_2_latch_scin <= ord_tlb_miss_latch_scout
    ord_tlb_miss_latch_scin <= ord_lrat_miss_latch_scout
    ord_lrat_miss_latch_scin <= ord_tlb_inelig_latch_scout
    ord_tlb_inelig_latch_scin <= ord_pt_fault_latch_scout
    ord_pt_fault_latch_scin <= ord_hv_priv_latch_scout
    ord_hv_priv_latch_scin <= ord_illeg_mmu_latch_scout
    ord_illeg_mmu_latch_scin <= ord_lq_flush_latch_scout
    ord_lq_flush_latch_scin <= ord_spr_priv_latch_scout
    ord_spr_priv_latch_scin <= ord_spr_illegal_spr_latch_scout
    ord_spr_illegal_spr_latch_scin <= ord_hyp_priv_spr_latch_scout
    ord_hyp_priv_spr_latch_scin <= ord_ex3_np1_flush_latch_scout
    ord_ex3_np1_flush_latch_scin <= ord_ill_tlb_latch_scout
    ord_ill_tlb_latch_scin <= ord_priv_latch_scout
    ord_priv_latch_act <= lit(1, width: 1)
    ord_priv_latch_scin <= ord_hyp_priv_latch_scout
    ord_hyp_priv_latch_act <= lit(1, width: 1)
    ord_hyp_priv_latch_scin <= ord_hold_lq_latch_scout
    ord_hold_lq_latch_scin <= ord_outstanding_latch_scout
    ord_outstanding_latch_scin <= ord_flushed_latch_scout
    ord_flushed_latch_scin <= ord_done_latch_scout
    ord_done_latch_act <= lit(1, width: 1)
    ord_done_latch_scin <= ord_mmu_req_sent_latch_scout
    ord_mmu_req_sent_latch_scin <= ord_core_block_latch_scout
    ord_core_block_latch_scin <= ord_ierat_par_err_latch_scout
    ord_ierat_par_err_latch_scin <= ord_derat_par_err_latch_scout
    ord_derat_par_err_latch_scin <= ord_tlb_multihit_latch_scout
    ord_tlb_multihit_latch_scin <= ord_tlb_par_err_latch_scout
    ord_tlb_par_err_latch_scin <= ord_tlb_lru_par_err_latch_scout
    ord_tlb_lru_par_err_latch_scin <= ord_local_snoop_reject_latch_scout
    ord_local_snoop_reject_latch_scin <= mmu_ord_n_flush_req_latch_scout[1]
    mmu_ord_n_flush_req_latch_act <= lit(1, width: 1)
    mmu_ord_n_flush_req_latch_scin <= cat(mmu_ord_n_flush_req_latch_scout[0], iu_ord_n_flush_req_latch_scout[1])
    iu_ord_n_flush_req_latch_act <= lit(1, width: 1)
    iu_ord_n_flush_req_latch_scin <= cat(iu_ord_n_flush_req_latch_scout[0], lq_ord_n_flush_req_latch_scout[1])
    lq_ord_n_flush_req_latch_act <= lit(1, width: 1)
    lq_ord_n_flush_req_latch_scin <= cat(lq_ord_n_flush_req_latch_scout[0], ex4_np1_flush_latch_scout)
    ex4_np1_flush_latch_act <= lit(1, width: 1)
    ex4_np1_flush_latch_scin <= ex4_n_flush_latch_scout
    ex4_n_flush_latch_act <= lit(1, width: 1)
    ex4_n_flush_latch_scin <= ex4_excep_val_latch_scout
    ex4_excep_val_latch_act <= lit(1, width: 1)
    ex4_excep_val_latch_scin <= ex4_excep_vector_latch_scout[4]
    ex4_excep_vector_latch_act <= lit(1, width: 1)
    ex4_excep_vector_latch_scin <= cat(ex4_excep_vector_latch_scout[3..0], ex2_ucode_latch_scout[2])
    ex2_ucode_latch_act <= exx_act_4_4
    ex2_ucode_latch_scin <= cat(ex2_ucode_latch_scout[1..0], ex2_is_ehpriv_latch_scout)
    ex2_is_ehpriv_latch_act <= exx_act_4_4
    ex2_is_ehpriv_latch_scin <= ex3_is_ehpriv_latch_scout
    ex3_is_ehpriv_latch_act <= exx_act_3_3
    ex3_is_ehpriv_latch_scin <= ex2_is_mtiar_latch_scout
    ex2_is_mtiar_latch_act <= exx_act_4_4
    ex2_is_mtiar_latch_scin <= ex3_mtiar_sel_latch_scout
    ex3_mtiar_sel_latch_act <= lit(1, width: 1)
    ex3_mtiar_sel_latch_scin <= ord_mtiar_latch_scout
    ord_mtiar_latch_act <= lit(1, width: 1)
    ord_mtiar_latch_scin <= ord_instr_latch_scout[31]
    ord_instr_latch_scin <= cat(ord_instr_latch_scout[30..0], ex2_is_erativax_latch_scout)
    ex2_is_erativax_latch_scin <= xu0_iu_mtiar_latch_scout
    xu0_iu_mtiar_latch_act <= lit(1, width: 1)
    xu0_iu_mtiar_latch_scin <= ord_is_cp_next_latch_scout
    ord_is_cp_next_latch_act <= lit(1, width: 1)
    ord_is_cp_next_latch_scin <= ord_flush_1_latch_scout
    ord_flush_1_latch_act <= lit(1, width: 1)
    ord_flush_1_latch_scin <= ord_flush_2_latch_scout
    ord_flush_2_latch_act <= lit(1, width: 1)
    ord_flush_2_latch_scin <= spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_scout[1]
    spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_act <= lit(1, width: 1)
    spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_scin <= cat(
      spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_scout[0],
      mm_xu_tlbwe_binv_latch_scout
    )
    spr_mmucr0_tlbsel_q_0 <= spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_dout
    mm_xu_tlbwe_binv_latch_act <= lit(1, width: 1)
    mm_xu_tlbwe_binv_latch_scin <= ex2_instr_latch_scout[31]
    ex2_instr_latch_act <= exx_act_4_4
    ex2_instr_latch_scin <= cat(ex2_instr_latch_scout[30..0], ex3_instr_latch_scout[31])
    ex3_instr_latch_act <= exx_act_3_3
    ex3_instr_latch_scin <= cat(ex3_instr_latch_scout[30..0], ex4_instr_latch_scout[31])
    ex4_instr_latch_act <= exx_act_2_2
    ex4_instr_latch_scin <= cat(ex4_instr_latch_scout[30..0], ex4_hpriv_latch_scout)
    ex4_hpriv_latch_act <= lit(1, width: 1)
    ex4_hpriv_latch_scin <= ex2_any_popcnt_latch_scout
    ex2_any_popcnt_latch_act <= exx_act_4_4
    ex2_any_popcnt_latch_scin <= ex3_any_popcnt_latch_scout
    ex3_any_popcnt_latch_act <= exx_act_3_3
    ex3_any_popcnt_latch_scin <= ex4_any_popcnt_latch_scout
    ex4_any_popcnt_latch_act <= exx_act_2_2
    ex4_any_popcnt_latch_scin <= ex2_any_cntlz_latch_scout
    ex2_any_cntlz_latch_act <= exx_act_4_4
    ex2_any_cntlz_latch_scin <= ex3_any_cntlz_latch_scout
    ex3_any_cntlz_latch_act <= exx_act_3_3
    ex3_any_cntlz_latch_scin <= ex2_is_bpermd_latch_scout
    ex2_is_bpermd_latch_act <= exx_act_4_4
    ex2_is_bpermd_latch_scin <= ex3_is_bpermd_latch_scout
    ex3_is_bpermd_latch_act <= exx_act_3_3
    ex3_is_bpermd_latch_scin <= ex2_is_dlmzb_latch_scout
    ex2_is_dlmzb_latch_act <= exx_act_4_4
    ex2_is_dlmzb_latch_scin <= ex3_is_dlmzb_latch_scout
    ex3_is_dlmzb_latch_act <= exx_act_3_3
    ex3_is_dlmzb_latch_scin <= ex2_mul_multicyc_latch_scout
    ex2_mul_multicyc_latch_act <= lit(1, width: 1)
    ex2_mul_multicyc_latch_scin <= ex3_mul_multicyc_latch_scout
    ex3_mul_multicyc_latch_act <= lit(1, width: 1)
    ex3_mul_multicyc_latch_scin <= ex2_mul_2c_latch_scout
    ex2_mul_2c_latch_act <= lit(1, width: 1)
    ex2_mul_2c_latch_scin <= ex2_mul_3c_latch_scout
    ex2_mul_3c_latch_act <= lit(1, width: 1)
    ex2_mul_3c_latch_scin <= ex2_mul_4c_latch_scout
    ex2_mul_4c_latch_act <= lit(1, width: 1)
    ex2_mul_4c_latch_scin <= ex3_mul_2c_latch_scout
    ex3_mul_2c_latch_act <= lit(1, width: 1)
    ex3_mul_2c_latch_scin <= ex3_mul_3c_latch_scout
    ex3_mul_3c_latch_act <= lit(1, width: 1)
    ex3_mul_3c_latch_scin <= ex3_mul_4c_latch_scout
    ex3_mul_4c_latch_act <= lit(1, width: 1)
    ex3_mul_4c_latch_scin <= ex4_mul_2c_latch_scout
    ex4_mul_2c_latch_act <= lit(1, width: 1)
    ex4_mul_2c_latch_scin <= ex4_mul_3c_latch_scout
    ex4_mul_3c_latch_act <= lit(1, width: 1)
    ex4_mul_3c_latch_scin <= ex4_mul_4c_latch_scout
    ex4_mul_4c_latch_act <= lit(1, width: 1)
    ex4_mul_4c_latch_scin <= ex5_mul_3c_latch_scout
    ex5_mul_3c_latch_act <= lit(1, width: 1)
    ex5_mul_3c_latch_scin <= ex5_mul_4c_latch_scout
    ex5_mul_4c_latch_act <= lit(1, width: 1)
    ex5_mul_4c_latch_scin <= ex6_mul_4c_latch_scout
    ex6_mul_4c_latch_act <= lit(1, width: 1)
    ex6_mul_4c_latch_scin <= exx_mul_tid_latch_scout
    exx_mul_tid_latch_act <= lit(1, width: 1)
    exx_mul_tid_latch_scin <= ex2_is_mtspr_latch_scout
    ex2_is_mtspr_latch_act <= exx_act_4_4
    ex2_is_mtspr_latch_scin <= ex3_is_mtspr_latch_scout
    ex3_is_mtspr_latch_act <= exx_act_3_3
    ex3_is_mtspr_latch_scin <= ex6_ram_active_latch_scout
    ex6_ram_active_latch_act <= lit(1, width: 1)
    ex6_ram_active_latch_scin <= ex6_tid_latch_scout
    ex6_tid_latch_act <= lit(1, width: 1)
    ex6_tid_latch_scin <= ex1_spec_flush_latch_scout
    ex1_spec_flush_latch_act <= lit(1, width: 1)
    ex1_spec_flush_latch_scin <= ex2_spec_flush_latch_scout
    ex2_spec_flush_latch_act <= lit(1, width: 1)
    ex2_spec_flush_latch_scin <= ex3_spec_flush_latch_scout
    ex3_spec_flush_latch_act <= lit(1, width: 1)
    ex3_spec_flush_latch_scin <= ord_async_flush_before_latch_scout
    ord_async_flush_before_latch_act <= lit(1, width: 1)
    ord_async_flush_before_latch_scin <= ord_async_flush_after_latch_scout
    ord_async_flush_after_latch_act <= lit(1, width: 1)
    ord_async_flush_after_latch_scin <= ord_async_credit_wait_latch_scout
    ord_async_credit_wait_latch_act <= lit(1, width: 1)
    ord_async_credit_wait_latch_scin <= async_flush_req_latch_scout
    async_flush_req_latch_act <= lit(1, width: 1)
    async_flush_req_latch_scin <= async_flush_req_2_latch_scout
    async_flush_req_2_latch_act <= lit(1, width: 1)
    async_flush_req_2_latch_scin <= iu_async_complete_latch_scout
    iu_async_complete_latch_act <= lit(1, width: 1)
    iu_async_complete_latch_scin <= iu_xu_credits_returned_latch_scout
    iu_xu_credits_returned_latch_act <= lit(1, width: 1)
    iu_xu_credits_returned_latch_scin <= ex2_any_mfspr_latch_scout
    ex2_any_mfspr_latch_act <= exx_act_4_4
    ex2_any_mfspr_latch_scin <= ex3_any_mfspr_latch_scout
    ex3_any_mfspr_latch_act <= exx_act_3_3
    ex3_any_mfspr_latch_scin <= ex2_any_mtspr_latch_scout
    ex2_any_mtspr_latch_act <= exx_act_4_4
    ex2_any_mtspr_latch_scin <= ex3_any_mtspr_latch_scout
    ex3_any_mtspr_latch_act <= exx_act_3_3
    ex3_any_mtspr_latch_scin <= ex4_perf_event_latch_scout[3]
    ex4_perf_event_latch_act <= exx_act_2_2
    ex4_perf_event_latch_scin <= cat(ex4_perf_event_latch_scout[2..0], ord_any_mfspr_latch_scout)
    ord_any_mfspr_latch_scin <= ord_any_mtspr_latch_scout
    ord_any_mtspr_latch_scin <= ord_timer_latch_scout[5]
    ord_timer_latch_scin <= cat(ord_timer_latch_scout[4..0], ord_timeout_latch_scout[1])
    ord_timeout_latch_act <= lit(1, width: 1)
    ord_timeout_latch_scin <= cat(ord_timeout_latch_scout[0], scan_in)
    exx_act_0_0 <= exx_act_q[0]
    exx_act_1_1 <= exx_act_q[1]
    exx_act_2_2 <= (exx_act_q[2] | ex3_mul_insert)
    exx_act_3_3 <= (exx_act_q[3] | ex2_ord_complete_q)
    exx_act_4_4 <= exx_act_q[4]
    exx_act_5_5 <= reduce_or(ex0_val_q)
    exx_act <= cat(exx_act_5_5, exx_act_4_4, exx_act_3_3, exx_act_2_2, exx_act_1_1, exx_act_0_0)
    ex1_add_ci_sel_0_0 <= (((((ex1_is_subf | ex1_is_subfc) | ex1_is_subfic) | ex1_is_neg) | ex1_alu_cmp) | ex1_any_trap)
    ex1_add_ci_sel_1_1 <= (((((ex1_is_adde | ex1_is_addme) | ex1_is_addze) | ex1_is_subfme) | ex1_is_subfze) | ex1_is_subfe)
    ex1_add_ci_sel <= cat(ex1_add_ci_sel_1_1, ex1_add_ci_sel_0_0)
    ex1_div_ctr_sel_0_0 <= (ex1_is_divw | ex1_is_divwu)
    ex1_div_ctr_sel_1_1 <= (((ex1_is_divd | ex1_is_divdu) | ex1_is_divwe) | ex1_is_divweu)
    ex1_div_ctr_sel_2_2 <= (ex1_is_divde | ex1_is_divdeu)
    ex1_div_ctr_sel <= cat(ex1_div_ctr_sel_2_2, ex1_div_ctr_sel_1_1, ex1_div_ctr_sel_0_0)
    dec_byp_ex1_cr_sel_0_0 <= (ex1_s3_v_q & (ex1_s3_t_q == lit(1, width: 3)))
    dec_byp_ex1_cr_sel_1_1 <= (ex1_s2_v_q & (ex1_s2_t_q == lit(1, width: 3)))
    dec_byp_ex1_cr_sel <= cat(dec_byp_ex1_cr_sel_1_1, dec_byp_ex1_cr_sel_0_0)
    dec_byp_ex1_xer_sel_0_0 <= (ex1_s3_v_q & (ex1_s3_t_q == lit(4, width: 3)))
    dec_byp_ex1_xer_sel_1_1 <= (ex1_s2_v_q & (ex1_s2_t_q == lit(4, width: 3)))
    dec_byp_ex1_xer_sel <= cat(dec_byp_ex1_xer_sel_1_1, dec_byp_ex1_xer_sel_0_0)
    ord_timeout_d_0_0 <= ord_timeout_q[1]
    ord_timeout_d_1_1 <= (ord_timer_q == lit(63, width: 6))
    ord_timeout_d <= cat(ord_timeout_d_1_1, ord_timeout_d_0_0)
    ex3_excep_cond_0_0 <= (ex3_ord_complete & ord_local_snoop_reject_q)
    ex3_excep_cond_1_1 <= (ex3_ord_complete & ord_lrat_miss_q)
    ex3_excep_cond_2_2 <= (ex3_valid & alu_dec_ex3_trap_val)
    ex3_excep_cond_3_3 <= (ex3_ord_complete & ord_illeg_mmu_q)
    ex3_excep_cond_4_4 <= (ex3_ord_complete & ord_tlb_inelig_q)
    ex3_excep_cond_5_5 <= ((ex3_valid & ex3_hyp_priv_excep_q) | (ex3_ord_complete & (ord_hyp_priv_q | ord_hv_priv_q)))
    ex3_excep_cond_6_6 <= (ex3_valid & ex3_is_ehpriv_q)
    ex3_excep_cond_7_7 <= (ex3_ord_complete & ord_hyp_priv_spr_q)
    ex3_excep_cond_8_8 <= (ex3_ord_complete & ord_spr_priv_q)
    ex3_excep_cond_9_9 <= ((ex3_valid & ex3_priv_excep_q) | (ex3_ord_complete & ord_priv_q))
    ex3_excep_cond_10_10 <= (ex3_ord_complete & ord_spr_illegal_spr_q)
    ex3_excep_cond_11_11 <= ((ex3_valid & ex3_illegal_op_q) | (ex3_ord_complete & ord_ill_tlb_q))
    ex3_excep_cond_12_12 <= (ex3_ord_complete & ord_derat_par_err_q)
    ex3_excep_cond_13_13 <= (ex3_ord_complete & ord_ierat_par_err_q)
    ex3_excep_cond_14_14 <= (ex3_ord_complete & ord_tlb_multihit_q)
    ex3_excep_cond_15_15 <= (ex3_ord_complete & ord_tlb_lru_par_err_q)
    ex3_excep_cond_16_16 <= (ex3_ord_complete & ord_tlb_par_err_q)
    ex3_excep_cond <= cat(
      ex3_excep_cond_16_16, ex3_excep_cond_15_15, ex3_excep_cond_14_14, ex3_excep_cond_13_13,
      ex3_excep_cond_12_12, ex3_excep_cond_11_11, ex3_excep_cond_10_10, ex3_excep_cond_9_9,
      ex3_excep_cond_8_8, ex3_excep_cond_7_7, ex3_excep_cond_6_6, ex3_excep_cond_5_5,
      ex3_excep_cond_4_4, ex3_excep_cond_3_3, ex3_excep_cond_2_2, ex3_excep_cond_1_1,
      ex3_excep_cond_0_0
    )
    _ex3_perf_event_0_0_57 = mux((spr_xesr1[19..16] == lit(10, width: 4)), ((ex3_tid & perf_event_en) & ex3_any_mfspr_q), lit(0, width: 1))
    _ex3_perf_event_0_0_58 = mux((spr_xesr1[19..16] == lit(11, width: 4)), ((ex3_tid & perf_event_en) & ex3_any_mtspr_q), lit(0, width: 1))
    ex3_perf_event_0_0 <= (_ex3_perf_event_0_0_57 | _ex3_perf_event_0_0_58)
    _ex3_perf_event_1_1_59 = mux((spr_xesr1[23..20] == lit(10, width: 4)), ((ex3_tid & perf_event_en) & ex3_any_mfspr_q), lit(0, width: 1))
    _ex3_perf_event_1_1_60 = mux((spr_xesr1[23..20] == lit(11, width: 4)), ((ex3_tid & perf_event_en) & ex3_any_mtspr_q), lit(0, width: 1))
    ex3_perf_event_1_1 <= (_ex3_perf_event_1_1_59 | _ex3_perf_event_1_1_60)
    _ex3_perf_event_2_2_61 = mux((spr_xesr1[27..24] == lit(10, width: 4)), ((ex3_tid & perf_event_en) & ex3_any_mfspr_q), lit(0, width: 1))
    _ex3_perf_event_2_2_62 = mux((spr_xesr1[27..24] == lit(11, width: 4)), ((ex3_tid & perf_event_en) & ex3_any_mtspr_q), lit(0, width: 1))
    ex3_perf_event_2_2 <= (_ex3_perf_event_2_2_61 | _ex3_perf_event_2_2_62)
    _ex3_perf_event_3_3_63 = mux((spr_xesr1[31..28] == lit(10, width: 4)), ((ex3_tid & perf_event_en) & ex3_any_mfspr_q), lit(0, width: 1))
    _ex3_perf_event_3_3_64 = mux((spr_xesr1[31..28] == lit(11, width: 4)), ((ex3_tid & perf_event_en) & ex3_any_mtspr_q), lit(0, width: 1))
    ex3_perf_event_3_3 <= (_ex3_perf_event_3_3_63 | _ex3_perf_event_3_3_64)
    ex3_perf_event <= cat(ex3_perf_event_3_3, ex3_perf_event_2_2, ex3_perf_event_1_1, ex3_perf_event_0_0)
    ex0_instr_0_0 <= case_expr(rv_xu0_ex0_fusion[19..17], {
      4 => lit(0, width: 1),
      5 => rv_xu0_ex0_fusion[0],
      6 => lit(0, width: 1),
      7 => rv_xu0_ex0_fusion[0]
    }, default: rv_xu0_ex0_instr[0], width: 1)
    ex0_instr_10_1 <= case_expr(rv_xu0_ex0_fusion[19..17], {
      4 => lit(0, width: 10),
      5 => rv_xu0_ex0_fusion[10..1],
      6 => lit(32, width: 10),
      7 => rv_xu0_ex0_fusion[10..1]
    }, default: rv_xu0_ex0_instr[10..1], width: 10)
    ex0_instr_15_11 <= case_expr(rv_xu0_ex0_fusion[19..17], {
      4 => lit(0, width: 5),
      5 => rv_xu0_ex0_fusion[15..11],
      6 => lit(0, width: 5),
      7 => rv_xu0_ex0_fusion[15..11]
    }, default: rv_xu0_ex0_instr[15..11], width: 5)
    ex0_instr_20_16 <= mux((rv_xu0_ex0_fusion[19] == lit(1, width: 1)), lit(0, width: 5), rv_xu0_ex0_instr[20..16])
    ex0_instr_21_21 <= mux((rv_xu0_ex0_fusion[19] == lit(1, width: 1)), rv_xu0_ex0_fusion[16], rv_xu0_ex0_instr[21])
    ex0_instr_25_22 <= mux((rv_xu0_ex0_fusion[19] == lit(1, width: 1)), lit(0, width: 4), rv_xu0_ex0_instr[25..22])
    ex0_instr_31_26 <= case_expr(rv_xu0_ex0_fusion[19..17], {
      4 => lit(31, width: 6),
      5 => lit(11, width: 6),
      6 => lit(31, width: 6),
      7 => lit(10, width: 6)
    }, default: rv_xu0_ex0_instr[31..26], width: 6)
    ex0_instr <= cat(
      ex0_instr_31_26, ex0_instr_25_22, ex0_instr_21_21, ex0_instr_20_16, ex0_instr_15_11,
      ex0_instr_10_1, ex0_instr_0_0
    )
    sov <= cat(
      exx_act_latch_scout, ex1_s2_v_latch_scout, ex1_s2_t_latch_scout, ex1_s3_v_latch_scout,
      ex1_s3_t_latch_scout, ex1_t1_t_latch_scout, ex1_t2_t_latch_scout, ex1_t3_t_latch_scout,
      ex1_t1_v_latch_scout, ex1_t2_v_latch_scout, ex1_t3_v_latch_scout, ex1_t1_p_latch_scout,
      ex1_t2_p_latch_scout, ex1_t3_p_latch_scout, ex1_instr_latch_scout, ex1_ucode_latch_scout,
      ex1_itag_latch_scout, ex2_add_ci_sel_latch_scout, ex2_itag_latch_scout, ex2_t1_p_latch_scout,
      ex2_t2_p_latch_scout, ex2_t3_p_latch_scout, ex3_t1_p_latch_scout, ex3_t2_p_latch_scout,
      ex3_t3_p_latch_scout, ex3_itag_latch_scout, ex4_itag_latch_scout, cp_flush_latch_scout,
      ex0_val_latch_scout, ex1_val_latch_scout, ex2_val_latch_scout, ex3_val_latch_scout,
      ex4_val_latch_scout, ex5_val_latch_scout, ex6_val_latch_scout, ex1_ord_val_latch_scout,
      ex2_ord_val_latch_scout, ex3_ord_val_latch_scout, ex4_ord_val_latch_scout,
      spr_msr_cm_latch_scout, spr_msr_gs_latch_scout, spr_msr_pr_latch_scout,
      spr_epcr_dgtmi_latch_scout, spr_ccr2_notlb_latch_scout, ex4_br_val_latch_scout,
      ex1_ord_latch_scout, ex2_ord_latch_scout, ex3_ord_latch_scout, ex2_t1_v_latch_scout,
      ex2_t2_v_latch_scout, ex2_t3_v_latch_scout, ex2_t1_t_latch_scout, ex2_t2_t_latch_scout,
      ex2_t3_t_latch_scout, ex3_t1_v_latch_scout, ex3_t2_v_latch_scout, ex3_t3_v_latch_scout,
      ex3_t1_t_latch_scout, ex3_t2_t_latch_scout, ex3_t3_t_latch_scout, ex4_t1_v_latch_scout,
      ex4_t2_v_latch_scout, ex4_t3_v_latch_scout, ex4_t1_t_latch_scout, ex4_t2_t_latch_scout,
      ex4_t3_t_latch_scout, ex4_t1_p_latch_scout, ex4_t2_p_latch_scout, ex4_t3_p_latch_scout,
      ex5_t1_v_latch_scout, ex5_t2_v_latch_scout, ex5_t3_v_latch_scout, ex5_t1_t_latch_scout,
      ex5_t2_t_latch_scout, ex5_t3_t_latch_scout, ex5_t1_p_latch_scout, ex5_t2_p_latch_scout,
      ex5_t3_p_latch_scout, ex5_ord_t1_v_latch_scout, ex5_ord_t2_v_latch_scout,
      ex5_ord_t3_v_latch_scout, ex5_ord_t1_t_latch_scout, ex5_ord_t2_t_latch_scout,
      ex5_ord_t3_t_latch_scout, ex5_ord_t1_p_latch_scout, ex5_ord_t2_p_latch_scout,
      ex5_ord_t3_p_latch_scout, ex6_gpr_we_latch_scout, ex6_xer_we_latch_scout, ex6_cr_we_latch_scout,
      ex6_cr_wa_latch_scout, ex4_ctr_we_latch_scout, ex4_lr_we_latch_scout, ex6_t1_p_latch_scout,
      ex6_t2_p_latch_scout, spr_ccr2_en_attn_latch_scout, spr_ccr4_en_dnh_latch_scout,
      spr_ccr2_en_pc_latch_scout, ex2_ord_tid_latch_scout, ex2_ord_itag_latch_scout,
      ex2_ord_is_eratre_latch_scout, ex2_ord_is_eratwe_latch_scout, ex2_ord_is_eratsx_latch_scout,
      ex2_ord_is_eratilx_latch_scout, ex2_ord_is_erativax_latch_scout, ex2_ord_is_tlbre_latch_scout,
      ex2_ord_is_tlbwe_latch_scout, ex2_ord_is_tlbsx_latch_scout, ex2_ord_is_tlbsxr_latch_scout,
      ex2_ord_is_tlbsrx_latch_scout, ex2_ord_is_tlbivax_latch_scout, ex2_ord_is_tlbilx_latch_scout,
      ex2_ord_tlb_ws_latch_scout, ex2_ord_tlb_t_latch_scout, ex2_priv_excep_latch_scout,
      ex2_hyp_priv_excep_latch_scout, ex2_illegal_op_latch_scout, ex2_flush2ucode_latch_scout,
      ex2_tlb_illeg_latch_scout, ex3_priv_excep_latch_scout, ex3_hyp_priv_excep_latch_scout,
      ex3_illegal_op_latch_scout, ex3_flush2ucode_latch_scout, ex4_flush2ucode_latch_scout,
      ex1_ord_complete_latch_scout, ex2_ord_complete_latch_scout, ex3_ord_complete_latch_scout,
      ex4_ord_complete_latch_scout, ex5_ord_complete_latch_scout, ex6_ord_complete_latch_scout,
      xu_iu_pri_latch_scout, xu_iu_pri_val_latch_scout, xu_iu_hold_val_latch_scout,
      xu_lq_hold_val_latch_scout, xu_mm_hold_val_latch_scout, xu_iu_val_latch_scout,
      xu_lq_val_latch_scout, xu_mm_val_latch_scout, xu_iu_val_2_latch_scout, xu_lq_val_2_latch_scout,
      xu_mm_val_2_latch_scout, ord_tlb_miss_latch_scout, ord_lrat_miss_latch_scout,
      ord_tlb_inelig_latch_scout, ord_pt_fault_latch_scout, ord_hv_priv_latch_scout,
      ord_illeg_mmu_latch_scout, ord_lq_flush_latch_scout, ord_spr_priv_latch_scout,
      ord_spr_illegal_spr_latch_scout, ord_hyp_priv_spr_latch_scout, ord_ex3_np1_flush_latch_scout,
      ord_ill_tlb_latch_scout, ord_priv_latch_scout, ord_hyp_priv_latch_scout,
      ord_hold_lq_latch_scout, ord_outstanding_latch_scout, ord_flushed_latch_scout,
      ord_done_latch_scout, ord_mmu_req_sent_latch_scout, ord_core_block_latch_scout,
      ord_ierat_par_err_latch_scout, ord_derat_par_err_latch_scout, ord_tlb_multihit_latch_scout,
      ord_tlb_par_err_latch_scout, ord_tlb_lru_par_err_latch_scout,
      ord_local_snoop_reject_latch_scout, mmu_ord_n_flush_req_latch_scout,
      iu_ord_n_flush_req_latch_scout, lq_ord_n_flush_req_latch_scout, ex4_np1_flush_latch_scout,
      ex4_n_flush_latch_scout, ex4_excep_val_latch_scout, ex4_excep_vector_latch_scout,
      ex2_ucode_latch_scout, ex2_is_ehpriv_latch_scout, ex3_is_ehpriv_latch_scout,
      ex2_is_mtiar_latch_scout, ex3_mtiar_sel_latch_scout, ord_mtiar_latch_scout,
      ord_instr_latch_scout, ex2_is_erativax_latch_scout, xu0_iu_mtiar_latch_scout,
      ord_is_cp_next_latch_scout, ord_flush_1_latch_scout, ord_flush_2_latch_scout,
      spr_mmucr0_tlbsel_gen_spr_mmucr0_tlbsel_entry_0_spr_mmucr0_tlbsel_latch_scout,
      mm_xu_tlbwe_binv_latch_scout, ex2_instr_latch_scout, ex3_instr_latch_scout,
      ex4_instr_latch_scout, ex4_hpriv_latch_scout, ex2_any_popcnt_latch_scout,
      ex3_any_popcnt_latch_scout, ex4_any_popcnt_latch_scout, ex2_any_cntlz_latch_scout,
      ex3_any_cntlz_latch_scout, ex2_is_bpermd_latch_scout, ex3_is_bpermd_latch_scout,
      ex2_is_dlmzb_latch_scout, ex3_is_dlmzb_latch_scout, ex2_mul_multicyc_latch_scout,
      ex3_mul_multicyc_latch_scout, ex2_mul_2c_latch_scout, ex2_mul_3c_latch_scout,
      ex2_mul_4c_latch_scout, ex3_mul_2c_latch_scout, ex3_mul_3c_latch_scout, ex3_mul_4c_latch_scout,
      ex4_mul_2c_latch_scout, ex4_mul_3c_latch_scout, ex4_mul_4c_latch_scout, ex5_mul_3c_latch_scout,
      ex5_mul_4c_latch_scout, ex6_mul_4c_latch_scout, exx_mul_tid_latch_scout,
      ex2_is_mtspr_latch_scout, ex3_is_mtspr_latch_scout, ex6_ram_active_latch_scout,
      ex6_tid_latch_scout, ex1_spec_flush_latch_scout, ex2_spec_flush_latch_scout,
      ex3_spec_flush_latch_scout, ord_async_flush_before_latch_scout,
      ord_async_flush_after_latch_scout, ord_async_credit_wait_latch_scout,
      async_flush_req_latch_scout, async_flush_req_2_latch_scout, iu_async_complete_latch_scout,
      iu_xu_credits_returned_latch_scout, ex2_any_mfspr_latch_scout, ex3_any_mfspr_latch_scout,
      ex2_any_mtspr_latch_scout, ex3_any_mtspr_latch_scout, ex4_perf_event_latch_scout,
      ord_any_mfspr_latch_scout, ord_any_mtspr_latch_scout, ord_timer_latch_scout,
      ord_timeout_latch_scout
    )
  end
end
