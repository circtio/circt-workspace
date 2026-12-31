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
# // VHDL 1076 Macro Expander C version 07/11/00
# // job was run on Fri Apr 15 16:09:08 2011
#
# //********************************************************************
# //*
# //* TITLE:
# //*
# //* NAME: iuq_cpl_table.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_cpl_table.v:44 (fixed configuration)
class IuqCplTable < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_cpl_table"
  end

  input :i0_complete
  input :i0_bp_pred
  input :i0_br_miss
  input :i0_ucode, width: 3
  input :i0_isram
  input :i0_mtiar
  input :i0_rollover
  input :i0_rfi
  input :i0_n_np1_flush
  input :i1_complete
  input :i1_bp_pred
  input :i1_br_miss
  input :i1_ucode, width: 3
  input :i1_isram
  input :i1_mtiar
  input :i1_rollover
  input :i1_rfi
  input :i1_n_np1_flush
  output :iu_pc_i0_comp
  output :iu_pc_i1_comp
  input :icmp_enable
  input :irpt_enable
  output :select_i0_p1
  output :select_i1_p1
  output :select_i0_bta
  output :select_i1_bta
  output :select_i0_bp_bta
  output :select_i1_bp_bta
  output :select_ucode_p1
  output :select_reset
  output :select_mtiar
  input :cp3_async_int_val
  input :cp3_async_int, width: 32
  input :cp3_iu_excvec_val
  input :cp3_iu_excvec, width: 4
  input :cp3_lq_excvec_val
  input :cp3_lq_excvec, width: 6
  input :cp3_xu_excvec_val
  input :cp3_xu_excvec, width: 5
  input :cp3_axu_excvec_val
  input :cp3_axu_excvec, width: 4
  input :cp3_db_val
  input :cp3_db_events, width: 19
  input :cp3_ld
  input :cp3_st
  input :cp3_fp
  input :cp3_ap
  input :cp3_spv
  input :cp3_epid
  input :cp3_rfi
  input :cp3_attn
  input :cp3_sc
  input :cp3_icmp_block
  output :cp3_asyn_irpt_taken
  output :cp3_asyn_irpt_needed
  output :cp3_asyn_icmp_taken
  output :cp3_asyn_icmp_needed
  output :cp3_db_events_masked_reduced
  output :cp3_exc_nia, width: 62
  output :cp3_mchk_disabled
  input :spr_ivpr, width: 52
  input :spr_givpr, width: 52
  input :msr_gs
  input :msr_me
  input :dbg_int_en
  input :dbcr0_irpt
  input :epcr_duvd
  input :epcr_extgs
  input :epcr_dtlbgs
  input :epcr_itlbgs
  input :epcr_dsigs
  input :epcr_isigs
  input :epcr_icm
  input :epcr_gicm
  output :dp_cp_async_flush
  output :dp_cp_async_bus_snoop_flush
  output :async_np1_flush
  output :async_n_flush
  output :mm_iu_exception
  output :pc_iu_stop
  output :mc_int
  output :g_int
  output :c_int
  output :dear_update
  output :dbsr_update
  output :eheir_update
  output :cp3_dbsr, width: 19
  output :dbell_taken
  output :cdbell_taken
  output :gdbell_taken
  output :gcdbell_taken
  output :gmcdbell_taken
  output :esr_update
  output :cp3_exc_esr, width: 17
  output :cp3_exc_mcsr, width: 15
  output :cp_mm_itlb_miss
  output :cp_mm_dtlb_miss
  output :cp_mm_isi
  output :cp_mm_dsi
  output :cp_mm_ilrat_miss
  output :cp_mm_dlrat_miss
  output :cp_mm_imchk
  output :cp_mm_dmchk
  input :dis_mm_mchk

  wire :ap_async
  wire :ap_axu
  wire :ap_iu
  wire :ap_lq
  wire :ap_xu
  wire :bo_async
  wire :bo_axu
  wire :bo_iu
  wire :bo_lq
  wire :bo_xu
  wire :data_async
  wire :data_axu
  wire :data_iu
  wire :data_lq
  wire :data_xu
  wire :dcache_dir_multi_lq
  wire :dcache_dir_par_lq
  wire :dcache_l2_ecc_lq
  wire :dcache_par_lq
  wire :derat_multi_lq
  wire :derat_par_lq
  wire :derat_par_xu
  wire :dlk_async, width: 2
  wire :dlk_axu, width: 2
  wire :dlk_iu, width: 2
  wire :dlk_lq, width: 2
  wire :dlk_xu, width: 2
  wire :epid_async
  wire :epid_axu
  wire :epid_iu
  wire :epid_lq
  wire :epid_xu
  wire :esr_async
  wire :esr_axu
  wire :esr_iu
  wire :esr_lq
  wire :esr_xu
  wire :fp_async
  wire :fp_axu
  wire :fp_iu
  wire :fp_lq
  wire :fp_xu
  wire :icache_l2_ecc_iu
  wire :ierat_multi_iu
  wire :ierat_par_iu
  wire :ierat_par_xu
  wire :nia0_pt, width: 10
  wire :nia1_pt, width: 10
  wire :pie_async
  wire :pie_axu
  wire :pie_iu
  wire :pie_lq
  wire :pie_xu
  wire :pil_async
  wire :pil_axu
  wire :pil_iu
  wire :pil_lq
  wire :pil_xu
  wire :ppr_async
  wire :ppr_axu
  wire :ppr_iu
  wire :ppr_lq
  wire :ppr_xu
  wire :ptr_async
  wire :ptr_axu
  wire :ptr_iu
  wire :ptr_lq
  wire :ptr_xu
  wire :pt_async
  wire :pt_axu
  wire :pt_iu
  wire :pt_lq
  wire :pt_xu
  wire :puo_async
  wire :puo_axu
  wire :puo_iu
  wire :puo_lq
  wire :puo_xu
  wire :spv_async
  wire :spv_axu
  wire :spv_iu
  wire :spv_lq
  wire :spv_xu
  wire :st_async
  wire :st_axu
  wire :st_iu
  wire :st_lq
  wire :st_xu
  wire :tbl_async_exection_list_pt, width: 35
  wire :tbl_axu_exection_list_pt, width: 6
  wire :tbl_iu_exection_list_pt, width: 14
  wire :tbl_lq_exection_list_pt, width: 28
  wire :tbl_xu_exection_list_pt, width: 18
  wire :tlbi_async
  wire :tlbi_axu
  wire :tlbi_iu
  wire :tlbi_lq
  wire :tlbi_xu
  wire :tlb_lru_par_async
  wire :tlb_lru_par_lq
  wire :tlb_lru_par_xu
  wire :tlb_multi_async
  wire :tlb_multi_lq
  wire :tlb_multi_xu
  wire :tlb_par_async
  wire :tlb_par_lq
  wire :tlb_par_xu
  wire :tlb_snoop_rej_async
  wire :uct_async
  wire :uct_axu
  wire :uct_iu
  wire :uct_lq
  wire :uct_xu
  wire :ude_input_async
  wire :alignment_lq
  wire :ap_unavailable_axu
  wire :ap_unavailable_lq
  wire :async_np1
  wire :async_n
  wire :axu_db_mask, width: 19
  wire :cp3_icmp_excep
  wire :crit_async
  wire :crit_input_async
  wire :data_storage_hv_lq
  wire :data_storage_lq
  wire :data_storage_xu
  wire :data_tlb_lq
  wire :dbell_async
  wire :dbell_crit_async
  wire :debug_async
  wire :debug_icmp
  wire :debug_irpt
  wire :dec_async
  wire :dp_cp_async
  wire :dp_cp_async_bus_snoop
  wire :external_async
  wire :fit_async
  wire :fp_unavailable_axu
  wire :fp_unavailable_lq
  wire :guest_async
  wire :guest_dbell_async
  wire :guest_dbell_crit_async
  wire :guest_dbell_mchk_async
  wire :guest_dec_async
  wire :guest_fit_async
  wire :guest_wdog_async
  wire :hyp_priv_iu
  wire :n_flush_iu
  wire :hyp_priv_lq
  wire :hyp_priv_xu
  wire :i0_bp_bta
  wire :i0_bta
  wire :i0_check_next
  wire :i0_comp
  wire :i0_p1
  wire :i0_reset
  wire :i0_ucode_p1
  wire :i1_bp_bta
  wire :i1_bta
  wire :i1_check_next
  wire :i1_comp
  wire :i1_p1
  wire :i1_reset
  wire :i1_ucode_p1
  wire :instruction_storage_hv_iu
  wire :instruction_storage_iu
  wire :instruction_tlb_iu
  wire :instr_tlb_async
  wire :irpt_taken_async
  wire :iu_db_mask, width: 19
  wire :lq_db_mask, width: 19
  wire :lrat_lq
  wire :lrat_miss_async
  wire :lrat_xu
  wire :mcheck_async
  wire :mcheck_iu
  wire :mcheck_lq
  wire :mcheck_xu
  wire :mchk_ext_async
  wire :perf_async
  wire :program_ap_axu
  wire :program_fp_axu
  wire :program_fp_en_async
  wire :program_iu
  wire :program_lq
  wire :program_xu
  wire :pt_fault_async
  wire :system_call_hyp_iu
  wire :system_call_iu
  wire :tlb_inelig_async
  wire :tlb_xu
  wire :user_dec_async
  wire :vec_unavailable_axu
  wire :vec_unavailable_lq
  wire :wdog_async
  wire :xu_db_mask, width: 19
  wire :guest_int
  wire :cp3_db_events_masked, width: 19
  wire :cp3_db_int_events_val
  wire :db_mask, width: 19
  wire :debug_irpt_int_dis
  wire :debug_icmp_excep
  wire :pc_stop
  wire :nia0_pt_0_0
  wire :nia0_pt_1_1
  wire :nia0_pt_2_2
  wire :nia0_pt_3_3
  wire :nia0_pt_4_4
  wire :nia0_pt_5_5
  wire :nia0_pt_6_6
  wire :nia0_pt_7_7
  wire :nia0_pt_8_8
  wire :nia0_pt_9_9
  wire :nia1_pt_0_0
  wire :nia1_pt_1_1
  wire :nia1_pt_2_2
  wire :nia1_pt_3_3
  wire :nia1_pt_4_4
  wire :nia1_pt_5_5
  wire :nia1_pt_6_6
  wire :nia1_pt_7_7
  wire :nia1_pt_8_8
  wire :nia1_pt_9_9
  wire :tbl_iu_exection_list_pt_0_0
  wire :tbl_iu_exection_list_pt_1_1
  wire :tbl_iu_exection_list_pt_2_2
  wire :tbl_iu_exection_list_pt_3_3
  wire :tbl_iu_exection_list_pt_4_4
  wire :tbl_iu_exection_list_pt_5_5
  wire :tbl_iu_exection_list_pt_6_6
  wire :tbl_iu_exection_list_pt_7_7
  wire :tbl_iu_exection_list_pt_8_8
  wire :tbl_iu_exection_list_pt_9_9
  wire :tbl_iu_exection_list_pt_10_10
  wire :tbl_iu_exection_list_pt_11_11
  wire :tbl_iu_exection_list_pt_12_12
  wire :tbl_iu_exection_list_pt_13_13
  wire :iu_db_mask_0_0
  wire :iu_db_mask_1_1
  wire :iu_db_mask_2_2
  wire :iu_db_mask_3_3
  wire :iu_db_mask_4_4
  wire :iu_db_mask_5_5
  wire :iu_db_mask_6_6
  wire :iu_db_mask_7_7
  wire :iu_db_mask_8_8
  wire :iu_db_mask_9_9
  wire :iu_db_mask_10_10
  wire :iu_db_mask_11_11
  wire :iu_db_mask_12_12
  wire :iu_db_mask_13_13
  wire :iu_db_mask_14_14
  wire :iu_db_mask_15_15
  wire :iu_db_mask_16_16
  wire :iu_db_mask_17_17
  wire :iu_db_mask_18_18
  wire :tbl_lq_exection_list_pt_0_0
  wire :tbl_lq_exection_list_pt_1_1
  wire :tbl_lq_exection_list_pt_2_2
  wire :tbl_lq_exection_list_pt_3_3
  wire :tbl_lq_exection_list_pt_4_4
  wire :tbl_lq_exection_list_pt_5_5
  wire :tbl_lq_exection_list_pt_6_6
  wire :tbl_lq_exection_list_pt_7_7
  wire :tbl_lq_exection_list_pt_8_8
  wire :tbl_lq_exection_list_pt_9_9
  wire :tbl_lq_exection_list_pt_10_10
  wire :tbl_lq_exection_list_pt_11_11
  wire :tbl_lq_exection_list_pt_12_12
  wire :tbl_lq_exection_list_pt_13_13
  wire :tbl_lq_exection_list_pt_14_14
  wire :tbl_lq_exection_list_pt_15_15
  wire :tbl_lq_exection_list_pt_16_16
  wire :tbl_lq_exection_list_pt_17_17
  wire :tbl_lq_exection_list_pt_18_18
  wire :tbl_lq_exection_list_pt_19_19
  wire :tbl_lq_exection_list_pt_20_20
  wire :tbl_lq_exection_list_pt_21_21
  wire :tbl_lq_exection_list_pt_22_22
  wire :tbl_lq_exection_list_pt_23_23
  wire :tbl_lq_exection_list_pt_24_24
  wire :tbl_lq_exection_list_pt_25_25
  wire :tbl_lq_exection_list_pt_26_26
  wire :tbl_lq_exection_list_pt_27_27
  wire :dlk_lq_0_0
  wire :dlk_lq_1_1
  wire :lq_db_mask_0_0
  wire :lq_db_mask_1_1
  wire :lq_db_mask_2_2
  wire :lq_db_mask_3_3
  wire :lq_db_mask_4_4
  wire :lq_db_mask_5_5
  wire :lq_db_mask_6_6
  wire :lq_db_mask_7_7
  wire :lq_db_mask_8_8
  wire :lq_db_mask_9_9
  wire :lq_db_mask_10_10
  wire :lq_db_mask_11_11
  wire :lq_db_mask_12_12
  wire :lq_db_mask_13_13
  wire :lq_db_mask_14_14
  wire :lq_db_mask_15_15
  wire :lq_db_mask_16_16
  wire :lq_db_mask_17_17
  wire :lq_db_mask_18_18
  wire :tbl_xu_exection_list_pt_2_2
  wire :tbl_xu_exection_list_pt_3_3
  wire :tbl_xu_exection_list_pt_4_4
  wire :tbl_xu_exection_list_pt_5_5
  wire :tbl_xu_exection_list_pt_6_6
  wire :tbl_xu_exection_list_pt_7_7
  wire :tbl_xu_exection_list_pt_8_8
  wire :tbl_xu_exection_list_pt_9_9
  wire :tbl_xu_exection_list_pt_10_10
  wire :tbl_xu_exection_list_pt_11_11
  wire :tbl_xu_exection_list_pt_12_12
  wire :tbl_xu_exection_list_pt_13_13
  wire :tbl_xu_exection_list_pt_14_14
  wire :tbl_xu_exection_list_pt_15_15
  wire :tbl_xu_exection_list_pt_16_16
  wire :tbl_xu_exection_list_pt_17_17
  wire :xu_db_mask_0_0
  wire :xu_db_mask_1_1
  wire :xu_db_mask_2_2
  wire :xu_db_mask_3_3
  wire :xu_db_mask_4_4
  wire :xu_db_mask_5_5
  wire :xu_db_mask_6_6
  wire :xu_db_mask_7_7
  wire :xu_db_mask_8_8
  wire :xu_db_mask_9_9
  wire :xu_db_mask_10_10
  wire :xu_db_mask_11_11
  wire :xu_db_mask_12_12
  wire :xu_db_mask_13_13
  wire :xu_db_mask_14_14
  wire :xu_db_mask_15_15
  wire :xu_db_mask_16_16
  wire :xu_db_mask_17_17
  wire :xu_db_mask_18_18
  wire :tbl_axu_exection_list_pt_0_0
  wire :tbl_axu_exection_list_pt_1_1
  wire :tbl_axu_exection_list_pt_2_2
  wire :tbl_axu_exection_list_pt_3_3
  wire :tbl_axu_exection_list_pt_4_4
  wire :tbl_axu_exection_list_pt_5_5
  wire :axu_db_mask_0_0
  wire :axu_db_mask_1_1
  wire :axu_db_mask_2_2
  wire :axu_db_mask_3_3
  wire :axu_db_mask_4_4
  wire :axu_db_mask_5_5
  wire :axu_db_mask_6_6
  wire :axu_db_mask_7_7
  wire :axu_db_mask_8_8
  wire :axu_db_mask_9_9
  wire :axu_db_mask_10_10
  wire :axu_db_mask_11_11
  wire :axu_db_mask_12_12
  wire :axu_db_mask_13_13
  wire :axu_db_mask_14_14
  wire :axu_db_mask_15_15
  wire :axu_db_mask_16_16
  wire :axu_db_mask_17_17
  wire :axu_db_mask_18_18
  wire :tbl_async_exection_list_pt_0_0
  wire :tbl_async_exection_list_pt_1_1
  wire :tbl_async_exection_list_pt_2_2
  wire :tbl_async_exection_list_pt_3_3
  wire :tbl_async_exection_list_pt_4_4
  wire :tbl_async_exection_list_pt_5_5
  wire :tbl_async_exection_list_pt_6_6
  wire :tbl_async_exection_list_pt_7_7
  wire :tbl_async_exection_list_pt_8_8
  wire :tbl_async_exection_list_pt_9_9
  wire :tbl_async_exection_list_pt_10_10
  wire :tbl_async_exection_list_pt_11_11
  wire :tbl_async_exection_list_pt_12_12
  wire :tbl_async_exection_list_pt_13_13
  wire :tbl_async_exection_list_pt_14_14
  wire :tbl_async_exection_list_pt_15_15
  wire :tbl_async_exection_list_pt_16_16
  wire :tbl_async_exection_list_pt_17_17
  wire :tbl_async_exection_list_pt_18_18
  wire :tbl_async_exection_list_pt_19_19
  wire :tbl_async_exection_list_pt_20_20
  wire :tbl_async_exection_list_pt_21_21
  wire :tbl_async_exection_list_pt_22_22
  wire :tbl_async_exection_list_pt_23_23
  wire :tbl_async_exection_list_pt_24_24
  wire :tbl_async_exection_list_pt_25_25
  wire :tbl_async_exection_list_pt_26_26
  wire :tbl_async_exection_list_pt_27_27
  wire :tbl_async_exection_list_pt_28_28
  wire :tbl_async_exection_list_pt_29_29
  wire :tbl_async_exection_list_pt_30_30
  wire :tbl_async_exection_list_pt_31_31
  wire :tbl_async_exection_list_pt_32_32
  wire :tbl_async_exection_list_pt_33_33
  wire :tbl_async_exection_list_pt_34_34
  wire :cp3_db_events_masked_0_0
  wire :cp3_db_events_masked_1_1
  wire :cp3_db_events_masked_2_2
  wire :cp3_db_events_masked_3_3
  wire :cp3_db_events_masked_4_4
  wire :cp3_db_events_masked_5_5
  wire :cp3_db_events_masked_6_6
  wire :cp3_db_events_masked_7_7
  wire :cp3_db_events_masked_8_8
  wire :cp3_db_events_masked_9_9
  wire :cp3_db_events_masked_10_10
  wire :cp3_db_events_masked_11_11
  wire :cp3_db_events_masked_12_12
  wire :cp3_db_events_masked_13_13
  wire :cp3_db_events_masked_14_14
  wire :cp3_db_events_masked_16_16
  wire :cp3_db_events_masked_17_17
  wire :cp3_db_events_masked_18_18
  wire :cp3_exc_nia_9_0, width: 10
  wire :cp3_exc_nia_61_10, width: 52
  wire :cp3_exc_esr_0_0
  wire :cp3_exc_esr_1_1
  wire :cp3_exc_esr_2_2
  wire :cp3_exc_esr_3_3
  wire :cp3_exc_esr_4_4
  wire :cp3_exc_esr_5_5
  wire :cp3_exc_esr_6_6
  wire :cp3_exc_esr_7_7
  wire :cp3_exc_esr_8_8
  wire :cp3_exc_esr_9_9
  wire :cp3_exc_esr_11_10, width: 2
  wire :cp3_exc_esr_12_12
  wire :cp3_exc_esr_13_13
  wire :cp3_exc_esr_14_14
  wire :cp3_exc_esr_15_15
  wire :cp3_exc_esr_16_16
  wire :cp3_exc_mcsr_0_0
  wire :cp3_exc_mcsr_1_1
  wire :cp3_exc_mcsr_2_2
  wire :cp3_exc_mcsr_3_3
  wire :cp3_exc_mcsr_4_4
  wire :cp3_exc_mcsr_5_5
  wire :cp3_exc_mcsr_6_6
  wire :cp3_exc_mcsr_7_7
  wire :cp3_exc_mcsr_8_8
  wire :cp3_exc_mcsr_9_9
  wire :cp3_exc_mcsr_10_10
  wire :cp3_exc_mcsr_11_11
  wire :cp3_exc_mcsr_12_12
  wire :cp3_exc_mcsr_13_13

  behavior do
    i0_p1 <= nia0_pt_9_9
    i0_bta <= (nia0_pt_2_2 | nia0_pt_1_1)
    i0_bp_bta <= nia0_pt_3_3
    i0_ucode_p1 <= nia0_pt_8_8
    i0_reset <= nia0_pt_4_4
    i0_check_next <= (((((nia0_pt_9_9 | nia0_pt_8_8) | nia0_pt_7_7) | nia0_pt_6_6) | nia0_pt_3_3) | nia0_pt_0_0)
    i0_comp <= ((((nia0_pt_9_9 | nia0_pt_8_8) | nia0_pt_5_5) | nia0_pt_3_3) | nia0_pt_2_2)
    i1_p1 <= nia1_pt_9_9
    i1_bta <= (nia1_pt_2_2 | nia1_pt_1_1)
    i1_bp_bta <= nia1_pt_3_3
    i1_ucode_p1 <= nia1_pt_8_8
    i1_reset <= nia1_pt_4_4
    i1_check_next <= (((((nia1_pt_9_9 | nia1_pt_8_8) | nia1_pt_7_7) | nia1_pt_6_6) | nia1_pt_3_3) | nia1_pt_0_0)
    i1_comp <= ((((nia1_pt_9_9 | nia1_pt_8_8) | nia1_pt_5_5) | nia1_pt_3_3) | nia1_pt_2_2)
    mcheck_iu <= ((tbl_iu_exection_list_pt_13_13 | tbl_iu_exection_list_pt_11_11) | tbl_iu_exection_list_pt_5_5)
    instruction_tlb_iu <= tbl_iu_exection_list_pt_9_9
    instruction_storage_iu <= tbl_iu_exection_list_pt_7_7
    instruction_storage_hv_iu <= lit(0, width: 1)
    system_call_iu <= tbl_iu_exection_list_pt_4_4
    system_call_hyp_iu <= tbl_iu_exection_list_pt_1_1
    program_iu <= ((tbl_iu_exection_list_pt_8_8 | tbl_iu_exection_list_pt_6_6) | tbl_iu_exection_list_pt_2_2)
    hyp_priv_iu <= tbl_iu_exection_list_pt_3_3
    n_flush_iu <= (tbl_iu_exection_list_pt_12_12 | tbl_iu_exection_list_pt_10_10)
    fp_iu <= tbl_iu_exection_list_pt_2_2
    st_iu <= lit(0, width: 1)
    ap_iu <= tbl_iu_exection_list_pt_2_2
    bo_iu <= lit(0, width: 1)
    tlbi_iu <= lit(0, width: 1)
    pt_iu <= lit(0, width: 1)
    spv_iu <= tbl_iu_exection_list_pt_2_2
    epid_iu <= lit(0, width: 1)
    pil_iu <= tbl_iu_exection_list_pt_6_6
    ppr_iu <= tbl_iu_exection_list_pt_8_8
    ptr_iu <= lit(0, width: 1)
    puo_iu <= tbl_iu_exection_list_pt_2_2
    pie_iu <= lit(0, width: 1)
    uct_iu <= lit(0, width: 1)
    data_iu <= lit(0, width: 1)
    esr_iu <= (((tbl_iu_exection_list_pt_8_8 | tbl_iu_exection_list_pt_7_7) | tbl_iu_exection_list_pt_6_6) | tbl_iu_exection_list_pt_2_2)
    icache_l2_ecc_iu <= tbl_iu_exection_list_pt_5_5
    ierat_multi_iu <= (tbl_iu_exection_list_pt_13_13 | tbl_iu_exection_list_pt_12_12)
    ierat_par_iu <= (tbl_iu_exection_list_pt_11_11 | tbl_iu_exection_list_pt_10_10)
    lrat_lq <= tbl_lq_exection_list_pt_4_4
    fp_unavailable_lq <= tbl_lq_exection_list_pt_14_14
    ap_unavailable_lq <= tbl_lq_exection_list_pt_15_15
    vec_unavailable_lq <= tbl_lq_exection_list_pt_16_16
    program_lq <= ((tbl_lq_exection_list_pt_11_11 | tbl_lq_exection_list_pt_9_9) | tbl_lq_exection_list_pt_8_8)
    _mcheck_lq_1 = ((tbl_lq_exection_list_pt_26_26 | tbl_lq_exection_list_pt_25_25) | tbl_lq_exection_list_pt_24_24)
    _mcheck_lq_2 = (((_mcheck_lq_1 | tbl_lq_exection_list_pt_23_23) | tbl_lq_exection_list_pt_22_22) | tbl_lq_exection_list_pt_21_21)
    mcheck_lq <= (((_mcheck_lq_2 | tbl_lq_exection_list_pt_20_20) | tbl_lq_exection_list_pt_19_19) | tbl_lq_exection_list_pt_18_18)
    data_tlb_lq <= tbl_lq_exection_list_pt_7_7
    _data_storage_lq_3 = ((tbl_lq_exection_list_pt_13_13 | tbl_lq_exection_list_pt_12_12) | tbl_lq_exection_list_pt_10_10)
    data_storage_lq <= ((_data_storage_lq_3 | tbl_lq_exection_list_pt_3_3) | tbl_lq_exection_list_pt_0_0)
    data_storage_hv_lq <= (tbl_lq_exection_list_pt_5_5 | tbl_lq_exection_list_pt_1_1)
    alignment_lq <= tbl_lq_exection_list_pt_6_6
    hyp_priv_lq <= tbl_lq_exection_list_pt_17_17
    _fp_lq_4 = (((tbl_lq_exection_list_pt_11_11 | tbl_lq_exection_list_pt_9_9) | tbl_lq_exection_list_pt_8_8) | tbl_lq_exection_list_pt_7_7)
    _fp_lq_5 = (((_fp_lq_4 | tbl_lq_exection_list_pt_6_6) | tbl_lq_exection_list_pt_5_5) | tbl_lq_exection_list_pt_4_4)
    fp_lq <= (((_fp_lq_5 | tbl_lq_exection_list_pt_3_3) | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    _st_lq_6 = (((tbl_lq_exection_list_pt_12_12 | tbl_lq_exection_list_pt_10_10) | tbl_lq_exection_list_pt_7_7) | tbl_lq_exection_list_pt_6_6)
    _st_lq_7 = (((_st_lq_6 | tbl_lq_exection_list_pt_5_5) | tbl_lq_exection_list_pt_4_4) | tbl_lq_exection_list_pt_3_3)
    st_lq <= ((_st_lq_7 | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    _ap_lq_8 = (((tbl_lq_exection_list_pt_9_9 | tbl_lq_exection_list_pt_8_8) | tbl_lq_exection_list_pt_7_7) | tbl_lq_exection_list_pt_6_6)
    _ap_lq_9 = (((_ap_lq_8 | tbl_lq_exection_list_pt_5_5) | tbl_lq_exection_list_pt_4_4) | tbl_lq_exection_list_pt_3_3)
    ap_lq <= ((_ap_lq_9 | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    bo_lq <= lit(0, width: 1)
    tlbi_lq <= tbl_lq_exection_list_pt_1_1
    pt_lq <= (tbl_lq_exection_list_pt_4_4 | tbl_lq_exection_list_pt_0_0)
    spv_lq <= ((_ap_lq_9 | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    _epid_lq_10 = (((tbl_lq_exection_list_pt_13_13 | tbl_lq_exection_list_pt_7_7) | tbl_lq_exection_list_pt_6_6) | tbl_lq_exection_list_pt_5_5)
    _epid_lq_11 = (((_epid_lq_10 | tbl_lq_exection_list_pt_4_4) | tbl_lq_exection_list_pt_3_3) | tbl_lq_exection_list_pt_1_1)
    epid_lq <= (_epid_lq_11 | tbl_lq_exection_list_pt_0_0)
    pil_lq <= tbl_lq_exection_list_pt_11_11
    ppr_lq <= tbl_lq_exection_list_pt_8_8
    ptr_lq <= lit(0, width: 1)
    puo_lq <= tbl_lq_exection_list_pt_9_9
    pie_lq <= lit(0, width: 1)
    uct_lq <= tbl_lq_exection_list_pt_13_13
    data_lq <= tbl_lq_exection_list_pt_4_4
    _esr_lq_12 = ((tbl_lq_exection_list_pt_13_13 | tbl_lq_exection_list_pt_12_12) | tbl_lq_exection_list_pt_11_11)
    _esr_lq_13 = (((_esr_lq_12 | tbl_lq_exection_list_pt_10_10) | tbl_lq_exection_list_pt_9_9) | tbl_lq_exection_list_pt_8_8)
    _esr_lq_14 = (((_esr_lq_13 | tbl_lq_exection_list_pt_7_7) | tbl_lq_exection_list_pt_6_6) | tbl_lq_exection_list_pt_5_5)
    _esr_lq_15 = (((_esr_lq_14 | tbl_lq_exection_list_pt_4_4) | tbl_lq_exection_list_pt_3_3) | tbl_lq_exection_list_pt_1_1)
    esr_lq <= (_esr_lq_15 | tbl_lq_exection_list_pt_0_0)
    dcache_dir_multi_lq <= tbl_lq_exection_list_pt_22_22
    tlb_lru_par_lq <= tbl_lq_exection_list_pt_25_25
    dcache_l2_ecc_lq <= tbl_lq_exection_list_pt_26_26
    dcache_dir_par_lq <= tbl_lq_exection_list_pt_18_18
    dcache_par_lq <= tbl_lq_exection_list_pt_21_21
    derat_multi_lq <= tbl_lq_exection_list_pt_20_20
    tlb_multi_lq <= tbl_lq_exection_list_pt_24_24
    derat_par_lq <= tbl_lq_exection_list_pt_19_19
    tlb_par_lq <= tbl_lq_exection_list_pt_23_23
    _mcheck_xu_16 = ((tbl_xu_exection_list_pt_17_17 | tbl_xu_exection_list_pt_16_16) | tbl_xu_exection_list_pt_15_15)
    mcheck_xu <= (((_mcheck_xu_16 | tbl_xu_exection_list_pt_13_13) | tbl_xu_exection_list_pt_11_11) | tbl_xu_exection_list_pt_5_5)
    _program_xu_17 = (((tbl_xu_exection_list_pt_12_12 | tbl_xu_exection_list_pt_8_8) | tbl_xu_exection_list_pt_7_7) | tbl_xu_exection_list_pt_6_6)
    program_xu <= (_program_xu_17 | tbl_xu_exection_list_pt_4_4)
    cp3_icmp_excep <= tbl_xu_exection_list_pt_10_10
    hyp_priv_xu <= (tbl_xu_exection_list_pt_14_14 | tbl_xu_exection_list_pt_10_10)
    data_storage_xu <= lit(0, width: 1)
    tlb_xu <= tbl_xu_exection_list_pt_3_3
    lrat_xu <= tbl_xu_exection_list_pt_9_9
    fp_xu <= (tbl_xu_exection_list_pt_9_9 | tbl_xu_exection_list_pt_3_3)
    st_xu <= (tbl_xu_exection_list_pt_9_9 | tbl_xu_exection_list_pt_3_3)
    ap_xu <= (tbl_xu_exection_list_pt_9_9 | tbl_xu_exection_list_pt_3_3)
    bo_xu <= lit(0, width: 1)
    tlbi_xu <= lit(0, width: 1)
    pt_xu <= lit(0, width: 1)
    spv_xu <= (tbl_xu_exection_list_pt_9_9 | tbl_xu_exection_list_pt_3_3)
    epid_xu <= (tbl_xu_exection_list_pt_9_9 | tbl_xu_exection_list_pt_3_3)
    pil_xu <= (tbl_xu_exection_list_pt_8_8 | tbl_xu_exection_list_pt_7_7)
    ppr_xu <= (tbl_xu_exection_list_pt_12_12 | tbl_xu_exection_list_pt_6_6)
    ptr_xu <= tbl_xu_exection_list_pt_4_4
    puo_xu <= lit(0, width: 1)
    pie_xu <= lit(0, width: 1)
    uct_xu <= lit(0, width: 1)
    data_xu <= lit(0, width: 1)
    _esr_xu_18 = (((tbl_xu_exection_list_pt_12_12 | tbl_xu_exection_list_pt_9_9) | tbl_xu_exection_list_pt_8_8) | tbl_xu_exection_list_pt_7_7)
    esr_xu <= (((_esr_xu_18 | tbl_xu_exection_list_pt_6_6) | tbl_xu_exection_list_pt_4_4) | tbl_xu_exection_list_pt_3_3)
    tlb_lru_par_xu <= tbl_xu_exection_list_pt_15_15
    tlb_multi_xu <= tbl_xu_exection_list_pt_13_13
    ierat_par_xu <= tbl_xu_exection_list_pt_16_16
    derat_par_xu <= tbl_xu_exection_list_pt_5_5
    tlb_par_xu <= tbl_xu_exection_list_pt_11_11
    tlb_snoop_rej_async <= tbl_xu_exection_list_pt_17_17
    ap_unavailable_axu <= tbl_axu_exection_list_pt_2_2
    fp_unavailable_axu <= tbl_axu_exection_list_pt_1_1
    vec_unavailable_axu <= tbl_axu_exection_list_pt_5_5
    program_fp_axu <= tbl_axu_exection_list_pt_3_3
    program_ap_axu <= tbl_axu_exection_list_pt_4_4
    fp_axu <= tbl_axu_exection_list_pt_3_3
    st_axu <= lit(0, width: 1)
    ap_axu <= tbl_axu_exection_list_pt_4_4
    bo_axu <= lit(0, width: 1)
    tlbi_axu <= lit(0, width: 1)
    pt_axu <= lit(0, width: 1)
    spv_axu <= lit(0, width: 1)
    epid_axu <= lit(0, width: 1)
    pil_axu <= lit(0, width: 1)
    ppr_axu <= lit(0, width: 1)
    ptr_axu <= lit(0, width: 1)
    puo_axu <= lit(0, width: 1)
    pie_axu <= lit(0, width: 1)
    uct_axu <= lit(0, width: 1)
    data_axu <= lit(0, width: 1)
    esr_axu <= tbl_axu_exection_list_pt_3_3
    instr_tlb_async <= tbl_async_exection_list_pt_0_0
    pt_fault_async <= tbl_async_exection_list_pt_1_1
    lrat_miss_async <= tbl_async_exection_list_pt_3_3
    tlb_inelig_async <= tbl_async_exection_list_pt_2_2
    tlb_multi_async <= (tbl_async_exection_list_pt_10_10 | tbl_async_exection_list_pt_9_9)
    tlb_par_async <= (tbl_async_exection_list_pt_8_8 | tbl_async_exection_list_pt_7_7)
    tlb_lru_par_async <= (tbl_async_exection_list_pt_5_5 | tbl_async_exection_list_pt_4_4)
    debug_icmp <= tbl_async_exection_list_pt_6_6
    debug_irpt <= tbl_async_exection_list_pt_11_11
    _debug_async_19 = ((tbl_async_exection_list_pt_20_20 | tbl_async_exection_list_pt_14_14) | tbl_async_exection_list_pt_11_11)
    debug_async <= (_debug_async_19 | tbl_async_exection_list_pt_6_6)
    mchk_ext_async <= tbl_async_exection_list_pt_18_18
    program_fp_en_async <= tbl_async_exection_list_pt_17_17
    guest_dbell_mchk_async <= tbl_async_exection_list_pt_19_19
    perf_async <= tbl_async_exection_list_pt_34_34
    ude_input_async <= tbl_async_exection_list_pt_20_20
    crit_input_async <= tbl_async_exection_list_pt_21_21
    wdog_async <= tbl_async_exection_list_pt_22_22
    guest_wdog_async <= tbl_async_exection_list_pt_23_23
    dbell_crit_async <= tbl_async_exection_list_pt_24_24
    guest_dbell_crit_async <= tbl_async_exection_list_pt_25_25
    external_async <= tbl_async_exection_list_pt_26_26
    fit_async <= tbl_async_exection_list_pt_27_27
    guest_fit_async <= tbl_async_exection_list_pt_28_28
    dec_async <= tbl_async_exection_list_pt_29_29
    guest_dec_async <= tbl_async_exection_list_pt_30_30
    dbell_async <= tbl_async_exection_list_pt_31_31
    guest_dbell_async <= tbl_async_exection_list_pt_32_32
    user_dec_async <= tbl_async_exection_list_pt_33_33
    dp_cp_async <= tbl_async_exection_list_pt_12_12
    dp_cp_async_bus_snoop <= tbl_async_exection_list_pt_13_13
    async_np1 <= tbl_async_exection_list_pt_15_15
    pc_stop <= tbl_async_exection_list_pt_16_16
    _async_n_20 = ((tbl_async_exection_list_pt_16_16 | tbl_async_exection_list_pt_10_10) | tbl_async_exection_list_pt_8_8)
    async_n <= (_async_n_20 | tbl_async_exection_list_pt_5_5)
    fp_async <= tbl_async_exection_list_pt_17_17
    st_async <= lit(0, width: 1)
    ap_async <= lit(0, width: 1)
    bo_async <= lit(0, width: 1)
    tlbi_async <= tbl_async_exection_list_pt_2_2
    pt_async <= (tbl_async_exection_list_pt_3_3 | tbl_async_exection_list_pt_1_1)
    spv_async <= lit(0, width: 1)
    epid_async <= lit(0, width: 1)
    pil_async <= lit(0, width: 1)
    ppr_async <= lit(0, width: 1)
    ptr_async <= lit(0, width: 1)
    puo_async <= lit(0, width: 1)
    pie_async <= tbl_async_exection_list_pt_17_17
    uct_async <= lit(0, width: 1)
    data_async <= lit(0, width: 1)
    _esr_async_21 = ((tbl_async_exection_list_pt_17_17 | tbl_async_exection_list_pt_3_3) | tbl_async_exection_list_pt_2_2)
    esr_async <= (_esr_async_21 | tbl_async_exection_list_pt_1_1)
    _crit_async_22 = ((tbl_async_exection_list_pt_25_25 | tbl_async_exection_list_pt_24_24) | tbl_async_exection_list_pt_23_23)
    _crit_async_23 = (((_crit_async_22 | tbl_async_exection_list_pt_22_22) | tbl_async_exection_list_pt_21_21) | tbl_async_exection_list_pt_20_20)
    _crit_async_24 = (((_crit_async_23 | tbl_async_exection_list_pt_19_19) | tbl_async_exection_list_pt_14_14) | tbl_async_exection_list_pt_11_11)
    crit_async <= (_crit_async_24 | tbl_async_exection_list_pt_6_6)
    _mcheck_async_25 = ((tbl_async_exection_list_pt_18_18 | tbl_async_exection_list_pt_9_9) | tbl_async_exection_list_pt_7_7)
    mcheck_async <= (_mcheck_async_25 | tbl_async_exection_list_pt_4_4)
    guest_async <= (tbl_async_exection_list_pt_30_30 | tbl_async_exection_list_pt_28_28)
    _irpt_taken_async_26 = ((tbl_async_exection_list_pt_34_34 | tbl_async_exection_list_pt_33_33) | tbl_async_exection_list_pt_32_32)
    _irpt_taken_async_27 = (((_irpt_taken_async_26 | tbl_async_exection_list_pt_31_31) | tbl_async_exection_list_pt_30_30) | tbl_async_exection_list_pt_29_29)
    _irpt_taken_async_28 = (((_irpt_taken_async_27 | tbl_async_exection_list_pt_28_28) | tbl_async_exection_list_pt_27_27) | tbl_async_exection_list_pt_26_26)
    _irpt_taken_async_29 = (((_irpt_taken_async_28 | tbl_async_exection_list_pt_17_17) | tbl_async_exection_list_pt_3_3) | tbl_async_exection_list_pt_2_2)
    irpt_taken_async <= ((_irpt_taken_async_29 | tbl_async_exection_list_pt_1_1) | tbl_async_exection_list_pt_0_0)
    select_i0_p1 <= (i0_p1 & ((~i0_check_next) | (~i1_comp)))
    select_i1_p1 <= (i1_p1 & i0_check_next)
    select_i0_bta <= (i0_bta & ((~i0_check_next) | (~i1_comp)))
    select_i1_bta <= (i1_bta & i0_check_next)
    select_i0_bp_bta <= (i0_bp_bta & ((~i0_check_next) | (~i1_comp)))
    select_i1_bp_bta <= (i1_bp_bta & i0_check_next)
    select_ucode_p1 <= ((i0_ucode_p1 & ((~i0_check_next) | (~i1_comp))) | (i1_ucode_p1 & i0_check_next))
    select_reset <= ((i0_reset & ((~i0_check_next) | (~i1_comp))) | (i1_reset & i0_check_next))
    select_mtiar <= ((i0_complete & i0_mtiar) | ((i1_complete & i1_mtiar) & i0_check_next))
    iu_pc_i0_comp <= i0_comp
    iu_pc_i1_comp <= (i1_comp & i0_check_next)
    _db_mask_30 = ((((cp3_async_int_val | cp3_iu_excvec_val) | cp3_lq_excvec_val) | cp3_xu_excvec_val) | cp3_axu_excvec_val)
    _db_mask_31 = (((~_db_mask_30).replicate(19) & lit(0x7ffff, width: 19)) | (cp3_iu_excvec_val.replicate(19) & iu_db_mask))
    _db_mask_32 = ((_db_mask_31 | (cp3_lq_excvec_val.replicate(19) & lq_db_mask)) | (cp3_xu_excvec_val.replicate(19) & xu_db_mask))
    db_mask <= (_db_mask_32 | (cp3_axu_excvec_val.replicate(19) & axu_db_mask))
    _cp3_db_int_events_val_33 = cat(
      cp3_db_events_masked_16_16, lit(0, width: 1), cp3_db_events_masked_14_14,
      cp3_db_events_masked_13_13, cp3_db_events_masked_12_12, cp3_db_events_masked_11_11,
      cp3_db_events_masked_10_10, cp3_db_events_masked_9_9, cp3_db_events_masked_8_8,
      cp3_db_events_masked_7_7, cp3_db_events_masked_6_6, cp3_db_events_masked_5_5,
      cp3_db_events_masked_4_4, cp3_db_events_masked_3_3, cp3_db_events_masked_2_2,
      cp3_db_events_masked_1_1, cp3_db_events_masked_0_0
    )
    _cp3_db_int_events_val_34 = cat(
      cp3_db_events_masked_18_18, (cp3_db_events_masked_17_17 & (~cp3_icmp_block)),
      _cp3_db_int_events_val_33
    )
    cp3_db_int_events_val <= ((dbg_int_en & cp3_db_val) & reduce_or(_cp3_db_int_events_val_34))
    cp3_db_events_masked_reduced <= cp3_db_int_events_val
    _cp3_asyn_irpt_needed_35 = ((((dbg_int_en & cp3_db_val) & cp3_db_events[15]) & db_mask[15]) & (~cp3_db_events_masked_14_14))
    cp3_asyn_irpt_needed <= (_cp3_asyn_irpt_needed_35 | ((dbg_int_en & irpt_enable) & irpt_taken_async))
    cp3_asyn_irpt_taken <= debug_irpt
    cp3_asyn_icmp_needed <= (((dbg_int_en & cp3_db_val) & cp3_db_events[17]) & (cp3_rfi | cp3_attn))
    cp3_asyn_icmp_taken <= debug_icmp
    _debug_irpt_int_dis_36 = (((db_mask[15] & cp3_db_events[15]) & (~dbg_int_en)) | (((~dbg_int_en) & irpt_enable) & irpt_taken_async))
    debug_irpt_int_dis <= (_debug_irpt_int_dis_36 & (~(epcr_duvd & (~guest_int))))
    debug_icmp_excep <= ((((dbg_int_en & icmp_enable) & cp3_db_val) & cp3_icmp_excep) & (~cp3_db_int_events_val))
    _dbsr_update_37 = ((((reduce_or(cp3_db_events_masked) | debug_icmp) | debug_irpt) | debug_irpt_int_dis) | debug_icmp_excep)
    dbsr_update <= (_dbsr_update_37 | ude_input_async)
    _cp3_dbsr_38 = (((~(debug_icmp | debug_irpt)).replicate(19) & cp3_db_events_masked) | (debug_icmp.replicate(19) & lit(0x20000, width: 19)))
    _cp3_dbsr_39 = ((_cp3_dbsr_38 | ((debug_irpt | debug_irpt_int_dis).replicate(19) & lit(0x8000, width: 19))) | (debug_icmp_excep.replicate(19) & lit(0x20000, width: 19)))
    cp3_dbsr <= (_cp3_dbsr_39 | (ude_input_async.replicate(19) & lit(0x40000, width: 19)))
    _dear_update_40 = (((((lrat_lq | data_tlb_lq) | data_storage_lq) | data_storage_hv_lq) | data_storage_xu) | alignment_lq)
    dear_update <= ((~cp3_db_int_events_val) & _dear_update_40)
    esr_update <= ((~cp3_db_int_events_val) & ((((esr_iu | esr_lq) | esr_xu) | esr_axu) | esr_async))
    eheir_update <= ((hyp_priv_iu | hyp_priv_lq) | hyp_priv_xu)
    dp_cp_async_flush <= dp_cp_async
    dp_cp_async_bus_snoop_flush <= dp_cp_async_bus_snoop
    async_np1_flush <= async_np1
    async_n_flush <= (async_n | n_flush_iu)
    _mm_iu_exception_41 = (((((instr_tlb_async | instr_tlb_async) | pt_fault_async) | lrat_miss_async) | tlb_inelig_async) | tlb_multi_async)
    mm_iu_exception <= ((_mm_iu_exception_41 | tlb_par_async) | tlb_lru_par_async)
    pc_iu_stop <= pc_stop
    mc_int <= (((~cp3_db_int_events_val) & (((mcheck_iu | mcheck_lq) | mcheck_xu) | mcheck_async)) & (msr_me | msr_gs))
    cp3_mchk_disabled <= (((~cp3_db_int_events_val) & (((mcheck_iu | mcheck_lq) | mcheck_xu) | mcheck_async)) & (~(msr_me | msr_gs)))
    g_int <= guest_int
    _guest_int_42 = ((((instr_tlb_async | instruction_tlb_iu) & msr_gs) & epcr_itlbgs) | ((((instruction_storage_iu | pt_fault_async) | tlb_inelig_async) & msr_gs) & epcr_isigs))
    _guest_int_43 = ((_guest_int_42 | (((data_tlb_lq | tlb_xu) & msr_gs) & epcr_dtlbgs)) | (((data_storage_lq | data_storage_xu) & msr_gs) & epcr_dsigs))
    guest_int <= ((~cp3_db_int_events_val) & (((_guest_int_43 | (external_async & epcr_extgs)) | (system_call_iu & msr_gs)) | guest_async))
    c_int <= (cp3_db_int_events_val | crit_async)
    dbell_taken <= dbell_async
    cdbell_taken <= dbell_crit_async
    gdbell_taken <= guest_dbell_async
    gcdbell_taken <= guest_dbell_crit_async
    gmcdbell_taken <= guest_dbell_mchk_async
    cp_mm_itlb_miss <= (instruction_tlb_iu | instr_tlb_async)
    cp_mm_dtlb_miss <= (data_tlb_lq | tlb_xu)
    cp_mm_isi <= ((instruction_storage_iu | pt_fault_async) | tlb_inelig_async)
    _cp_mm_dsi_44 = (((cp3_lq_excvec == lit(16, width: 6)) | (cp3_lq_excvec == lit(17, width: 6))) | (cp3_lq_excvec == lit(21, width: 6)))
    cp_mm_dsi <= (data_storage_xu | (cp3_lq_excvec_val & (_cp_mm_dsi_44 | (cp3_lq_excvec == lit(22, width: 6)))))
    cp_mm_ilrat_miss <= lrat_miss_async
    cp_mm_dlrat_miss <= (lrat_lq | lrat_xu)
    cp_mm_imchk <= (((((ierat_multi_iu | ierat_par_iu) | ierat_par_xu) | tlb_multi_async) | tlb_par_async) | tlb_lru_par_async)
    _cp_mm_dmchk_45 = (((((derat_par_lq | derat_multi_lq) | derat_par_xu) | tlb_lru_par_lq) | tlb_multi_lq) | tlb_par_lq)
    cp_mm_dmchk <= ((((_cp_mm_dmchk_45 | tlb_lru_par_xu) | tlb_multi_xu) | tlb_par_xu) | tlb_snoop_rej_async)
    nia0_pt_0_0 <= (cat(i0_complete, i0_isram, i0_mtiar) == lit(6, width: 3))
    nia0_pt_1_1 <= (cat(i0_complete, i0_mtiar) == lit(3, width: 2))
    nia0_pt_2_2 <= (cat(i0_complete, i0_br_miss, i0_isram, i0_mtiar, i0_rfi) == lit(24, width: 5))
    nia0_pt_3_3 <= (cat(i0_complete, i0_bp_pred, i0_br_miss, i0_isram, i0_mtiar, i0_rfi) == lit(48, width: 6))
    nia0_pt_4_4 <= (cat(i0_complete, i0_rfi) == lit(1, width: 2))
    nia0_pt_5_5 <= (cat(i0_complete, i0_bp_pred, i0_br_miss, i0_isram, i0_rfi) == lit(20, width: 5))
    nia0_pt_6_6 <= (cat(i0_complete, i0_ucode[2], i0_ucode[1], i0_ucode[0], i0_mtiar, i0_rfi) == lit(48, width: 6))
    nia0_pt_7_7 <= (cat(i0_complete, i0_ucode[2], i0_ucode[1], i0_ucode[0], i0_mtiar, i0_rfi) == lit(40, width: 6))
    _nia0_pt_8_8_46 = cat(
      i0_complete, i0_ucode[2], i0_ucode[1], i0_ucode[0], i0_isram, i0_mtiar, i0_rfi, i0_n_np1_flush
    )
    nia0_pt_8_8 <= (_nia0_pt_8_8_46 == lit(208, width: 8))
    _nia0_pt_9_9_47 = cat(
      i0_complete, i0_bp_pred, i0_br_miss, i0_ucode[2], i0_ucode[1], i0_ucode[0], i0_isram, i0_mtiar,
      i0_rfi, i0_n_np1_flush
    )
    nia0_pt_9_9 <= (_nia0_pt_9_9_47 == lit(0x200, width: 10))
    nia0_pt <= cat(
      nia0_pt_9_9, nia0_pt_8_8, nia0_pt_7_7, nia0_pt_6_6, nia0_pt_5_5, nia0_pt_4_4, nia0_pt_3_3,
      nia0_pt_2_2, nia0_pt_1_1, nia0_pt_0_0
    )
    nia1_pt_0_0 <= (cat(i1_complete, i1_isram, i1_mtiar) == lit(6, width: 3))
    nia1_pt_1_1 <= (cat(i1_complete, i1_mtiar) == lit(3, width: 2))
    nia1_pt_2_2 <= (cat(i1_complete, i1_br_miss, i1_isram, i1_mtiar, i1_rfi) == lit(24, width: 5))
    nia1_pt_3_3 <= (cat(i1_complete, i1_bp_pred, i1_br_miss, i1_isram, i1_mtiar, i1_rfi) == lit(48, width: 6))
    nia1_pt_4_4 <= (cat(i1_complete, i1_rfi) == lit(1, width: 2))
    nia1_pt_5_5 <= (cat(i1_complete, i1_bp_pred, i1_br_miss, i1_isram, i1_rfi) == lit(20, width: 5))
    nia1_pt_6_6 <= (cat(i1_complete, i1_ucode[2], i1_ucode[1], i1_ucode[0], i1_mtiar, i1_rfi) == lit(48, width: 6))
    nia1_pt_7_7 <= (cat(i1_complete, i1_ucode[2], i1_ucode[1], i1_ucode[0], i1_mtiar, i1_rfi) == lit(40, width: 6))
    _nia1_pt_8_8_48 = cat(
      i1_complete, i1_ucode[2], i1_ucode[1], i1_ucode[0], i1_isram, i1_mtiar, i1_rfi, i1_n_np1_flush
    )
    nia1_pt_8_8 <= (_nia1_pt_8_8_48 == lit(208, width: 8))
    _nia1_pt_9_9_49 = cat(
      i1_complete, i1_bp_pred, i1_br_miss, i1_ucode[2], i1_ucode[1], i1_ucode[0], i1_isram, i1_mtiar,
      i1_rfi, i1_n_np1_flush
    )
    nia1_pt_9_9 <= (_nia1_pt_9_9_49 == lit(0x200, width: 10))
    nia1_pt <= cat(
      nia1_pt_9_9, nia1_pt_8_8, nia1_pt_7_7, nia1_pt_6_6, nia1_pt_5_5, nia1_pt_4_4, nia1_pt_3_3,
      nia1_pt_2_2, nia1_pt_1_1, nia1_pt_0_0
    )
    tbl_iu_exection_list_pt_0_0 <= (cp3_iu_excvec_val == lit(0, width: 1))
    tbl_iu_exection_list_pt_1_1 <= (cat(cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0]) == lit(26, width: 5))
    tbl_iu_exection_list_pt_2_2 <= (cat(cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0]) == lit(27, width: 5))
    tbl_iu_exection_list_pt_3_3 <= (cat(cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0]) == lit(24, width: 5))
    tbl_iu_exection_list_pt_4_4 <= (cat(cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0]) == lit(25, width: 5))
    tbl_iu_exection_list_pt_5_5 <= (cat(cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0]) == lit(17, width: 5))
    tbl_iu_exection_list_pt_6_6 <= (cat(cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0]) == lit(28, width: 5))
    tbl_iu_exection_list_pt_7_7 <= (cat(cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0]) == lit(22, width: 5))
    tbl_iu_exection_list_pt_8_8 <= (cat(cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0]) == lit(23, width: 5))
    tbl_iu_exection_list_pt_9_9 <= (cat(cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0]) == lit(21, width: 5))
    _tbl_iu_exection_list_pt_10_10_50 = cat(
      cp3_iu_excvec_val, cp3_iu_excvec[3], cp3_iu_excvec[2], cp3_iu_excvec[1], cp3_iu_excvec[0],
      dis_mm_mchk
    )
    tbl_iu_exection_list_pt_10_10 <= (_tbl_iu_exection_list_pt_10_10_50 == lit(33, width: 6))
    tbl_iu_exection_list_pt_11_11 <= (_tbl_iu_exection_list_pt_10_10_50 == lit(32, width: 6))
    tbl_iu_exection_list_pt_12_12 <= (_tbl_iu_exection_list_pt_10_10_50 == lit(37, width: 6))
    tbl_iu_exection_list_pt_13_13 <= (_tbl_iu_exection_list_pt_10_10_50 == lit(36, width: 6))
    tbl_iu_exection_list_pt <= cat(
      tbl_iu_exection_list_pt_13_13, tbl_iu_exection_list_pt_12_12, tbl_iu_exection_list_pt_11_11,
      tbl_iu_exection_list_pt_10_10, tbl_iu_exection_list_pt_9_9, tbl_iu_exection_list_pt_8_8,
      tbl_iu_exection_list_pt_7_7, tbl_iu_exection_list_pt_6_6, tbl_iu_exection_list_pt_5_5,
      tbl_iu_exection_list_pt_4_4, tbl_iu_exection_list_pt_3_3, tbl_iu_exection_list_pt_2_2,
      tbl_iu_exection_list_pt_1_1, tbl_iu_exection_list_pt_0_0
    )
    dlk_iu <= lit(0, width: 2)
    _iu_db_mask_0_0_51 = (((tbl_iu_exection_list_pt_9_9 | tbl_iu_exection_list_pt_8_8) | tbl_iu_exection_list_pt_7_7) | tbl_iu_exection_list_pt_6_6)
    _iu_db_mask_0_0_52 = (((_iu_db_mask_0_0_51 | tbl_iu_exection_list_pt_4_4) | tbl_iu_exection_list_pt_3_3) | tbl_iu_exection_list_pt_2_2)
    iu_db_mask_0_0 <= ((_iu_db_mask_0_0_52 | tbl_iu_exection_list_pt_1_1) | tbl_iu_exection_list_pt_0_0)
    iu_db_mask_1_1 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_2_2 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_3_3 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_4_4 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_5_5 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_6_6 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_7_7 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_8_8 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_9_9 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_10_10 <= ((_iu_db_mask_0_0_52 | tbl_iu_exection_list_pt_1_1) | tbl_iu_exection_list_pt_0_0)
    iu_db_mask_11_11 <= ((_iu_db_mask_0_0_52 | tbl_iu_exection_list_pt_1_1) | tbl_iu_exection_list_pt_0_0)
    iu_db_mask_12_12 <= ((_iu_db_mask_0_0_52 | tbl_iu_exection_list_pt_1_1) | tbl_iu_exection_list_pt_0_0)
    iu_db_mask_13_13 <= ((_iu_db_mask_0_0_52 | tbl_iu_exection_list_pt_1_1) | tbl_iu_exection_list_pt_0_0)
    iu_db_mask_14_14 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_15_15 <= ((_iu_db_mask_0_0_52 | tbl_iu_exection_list_pt_1_1) | tbl_iu_exection_list_pt_0_0)
    iu_db_mask_16_16 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask_17_17 <= ((tbl_iu_exection_list_pt_4_4 | tbl_iu_exection_list_pt_1_1) | tbl_iu_exection_list_pt_0_0)
    iu_db_mask_18_18 <= tbl_iu_exection_list_pt_0_0
    iu_db_mask <= cat(
      iu_db_mask_18_18, iu_db_mask_17_17, iu_db_mask_16_16, iu_db_mask_15_15, iu_db_mask_14_14,
      iu_db_mask_13_13, iu_db_mask_12_12, iu_db_mask_11_11, iu_db_mask_10_10, iu_db_mask_9_9,
      iu_db_mask_8_8, iu_db_mask_7_7, iu_db_mask_6_6, iu_db_mask_5_5, iu_db_mask_4_4, iu_db_mask_3_3,
      iu_db_mask_2_2, iu_db_mask_1_1, iu_db_mask_0_0
    )
    _tbl_lq_exection_list_pt_0_0_53 = cat(
      cp3_lq_excvec_val, cp3_lq_excvec[5], cp3_lq_excvec[4], cp3_lq_excvec[3], cp3_lq_excvec[2],
      cp3_lq_excvec[1], cp3_lq_excvec[0]
    )
    tbl_lq_exection_list_pt_0_0 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(80, width: 7))
    tbl_lq_exection_list_pt_1_1 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(81, width: 7))
    tbl_lq_exection_list_pt_2_2 <= (cp3_lq_excvec_val == lit(0, width: 1))
    tbl_lq_exection_list_pt_3_3 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(85, width: 7))
    tbl_lq_exection_list_pt_4_4 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(89, width: 7))
    tbl_lq_exection_list_pt_5_5 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(84, width: 7))
    tbl_lq_exection_list_pt_6_6 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(88, width: 7))
    tbl_lq_exection_list_pt_7_7 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(79, width: 7))
    tbl_lq_exection_list_pt_8_8 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(65, width: 7))
    tbl_lq_exection_list_pt_9_9 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(69, width: 7))
    _tbl_lq_exection_list_pt_10_10_54 = cat(
      cp3_lq_excvec_val, cp3_lq_excvec[5], cp3_lq_excvec[4], cp3_lq_excvec[3], cp3_lq_excvec[1],
      cp3_lq_excvec[0]
    )
    tbl_lq_exection_list_pt_10_10 <= (_tbl_lq_exection_list_pt_10_10_54 == lit(42, width: 6))
    tbl_lq_exection_list_pt_11_11 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(64, width: 7))
    tbl_lq_exection_list_pt_12_12 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(83, width: 7))
    tbl_lq_exection_list_pt_13_13 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(87, width: 7))
    tbl_lq_exection_list_pt_14_14 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(66, width: 7))
    tbl_lq_exection_list_pt_15_15 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(67, width: 7))
    tbl_lq_exection_list_pt_16_16 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(68, width: 7))
    tbl_lq_exection_list_pt_17_17 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(70, width: 7))
    tbl_lq_exection_list_pt_18_18 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(72, width: 7))
    tbl_lq_exection_list_pt_19_19 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(71, width: 7))
    tbl_lq_exection_list_pt_20_20 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(74, width: 7))
    tbl_lq_exection_list_pt_21_21 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(73, width: 7))
    tbl_lq_exection_list_pt_22_22 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(75, width: 7))
    tbl_lq_exection_list_pt_23_23 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(76, width: 7))
    tbl_lq_exection_list_pt_24_24 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(78, width: 7))
    tbl_lq_exection_list_pt_25_25 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(77, width: 7))
    tbl_lq_exection_list_pt_26_26 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(90, width: 7))
    tbl_lq_exection_list_pt_27_27 <= (_tbl_lq_exection_list_pt_0_0_53 == lit(82, width: 7))
    tbl_lq_exection_list_pt <= cat(
      tbl_lq_exection_list_pt_27_27, tbl_lq_exection_list_pt_26_26, tbl_lq_exection_list_pt_25_25,
      tbl_lq_exection_list_pt_24_24, tbl_lq_exection_list_pt_23_23, tbl_lq_exection_list_pt_22_22,
      tbl_lq_exection_list_pt_21_21, tbl_lq_exection_list_pt_20_20, tbl_lq_exection_list_pt_19_19,
      tbl_lq_exection_list_pt_18_18, tbl_lq_exection_list_pt_17_17, tbl_lq_exection_list_pt_16_16,
      tbl_lq_exection_list_pt_15_15, tbl_lq_exection_list_pt_14_14, tbl_lq_exection_list_pt_13_13,
      tbl_lq_exection_list_pt_12_12, tbl_lq_exection_list_pt_11_11, tbl_lq_exection_list_pt_10_10,
      tbl_lq_exection_list_pt_9_9, tbl_lq_exection_list_pt_8_8, tbl_lq_exection_list_pt_7_7,
      tbl_lq_exection_list_pt_6_6, tbl_lq_exection_list_pt_5_5, tbl_lq_exection_list_pt_4_4,
      tbl_lq_exection_list_pt_3_3, tbl_lq_exection_list_pt_2_2, tbl_lq_exection_list_pt_1_1,
      tbl_lq_exection_list_pt_0_0
    )
    dlk_lq_0_0 <= tbl_lq_exection_list_pt_12_12
    dlk_lq_1_1 <= tbl_lq_exection_list_pt_27_27
    dlk_lq <= cat(dlk_lq_1_1, dlk_lq_0_0)
    _lq_db_mask_0_0_55 = (((_mcheck_lq_2 | tbl_lq_exection_list_pt_20_20) | tbl_lq_exection_list_pt_19_19) | tbl_lq_exection_list_pt_18_18)
    _lq_db_mask_0_0_56 = (((_lq_db_mask_0_0_55 | tbl_lq_exection_list_pt_17_17) | tbl_lq_exection_list_pt_16_16) | tbl_lq_exection_list_pt_15_15)
    _lq_db_mask_0_0_57 = (((_lq_db_mask_0_0_56 | tbl_lq_exection_list_pt_14_14) | tbl_lq_exection_list_pt_13_13) | tbl_lq_exection_list_pt_12_12)
    _lq_db_mask_0_0_58 = (((_lq_db_mask_0_0_57 | tbl_lq_exection_list_pt_11_11) | tbl_lq_exection_list_pt_10_10) | tbl_lq_exection_list_pt_9_9)
    _lq_db_mask_0_0_59 = (((_lq_db_mask_0_0_58 | tbl_lq_exection_list_pt_8_8) | tbl_lq_exection_list_pt_7_7) | tbl_lq_exection_list_pt_6_6)
    _lq_db_mask_0_0_60 = (((_lq_db_mask_0_0_59 | tbl_lq_exection_list_pt_5_5) | tbl_lq_exection_list_pt_4_4) | tbl_lq_exection_list_pt_3_3)
    lq_db_mask_0_0 <= (((_lq_db_mask_0_0_60 | tbl_lq_exection_list_pt_2_2) | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    lq_db_mask_1_1 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_2_2 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_3_3 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_4_4 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_5_5 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_6_6 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_7_7 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_8_8 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_9_9 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_10_10 <= (((_lq_db_mask_0_0_60 | tbl_lq_exection_list_pt_2_2) | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    lq_db_mask_11_11 <= (((_lq_db_mask_0_0_60 | tbl_lq_exection_list_pt_2_2) | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    lq_db_mask_12_12 <= (((_lq_db_mask_0_0_60 | tbl_lq_exection_list_pt_2_2) | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    lq_db_mask_13_13 <= (((_lq_db_mask_0_0_60 | tbl_lq_exection_list_pt_2_2) | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    lq_db_mask_14_14 <= tbl_lq_exection_list_pt_2_2
    _lq_db_mask_15_15_61 = ((tbl_lq_exection_list_pt_17_17 | tbl_lq_exection_list_pt_16_16) | tbl_lq_exection_list_pt_15_15)
    _lq_db_mask_15_15_62 = (((_lq_db_mask_15_15_61 | tbl_lq_exection_list_pt_14_14) | tbl_lq_exection_list_pt_13_13) | tbl_lq_exection_list_pt_12_12)
    _lq_db_mask_15_15_63 = (((_lq_db_mask_15_15_62 | tbl_lq_exection_list_pt_11_11) | tbl_lq_exection_list_pt_10_10) | tbl_lq_exection_list_pt_9_9)
    _lq_db_mask_15_15_64 = (((_lq_db_mask_15_15_63 | tbl_lq_exection_list_pt_8_8) | tbl_lq_exection_list_pt_7_7) | tbl_lq_exection_list_pt_6_6)
    _lq_db_mask_15_15_65 = (((_lq_db_mask_15_15_64 | tbl_lq_exection_list_pt_5_5) | tbl_lq_exection_list_pt_4_4) | tbl_lq_exection_list_pt_3_3)
    lq_db_mask_15_15 <= (((_lq_db_mask_15_15_65 | tbl_lq_exection_list_pt_2_2) | tbl_lq_exection_list_pt_1_1) | tbl_lq_exection_list_pt_0_0)
    lq_db_mask_16_16 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_17_17 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask_18_18 <= tbl_lq_exection_list_pt_2_2
    lq_db_mask <= cat(
      lq_db_mask_18_18, lq_db_mask_17_17, lq_db_mask_16_16, lq_db_mask_15_15, lq_db_mask_14_14,
      lq_db_mask_13_13, lq_db_mask_12_12, lq_db_mask_11_11, lq_db_mask_10_10, lq_db_mask_9_9,
      lq_db_mask_8_8, lq_db_mask_7_7, lq_db_mask_6_6, lq_db_mask_5_5, lq_db_mask_4_4, lq_db_mask_3_3,
      lq_db_mask_2_2, lq_db_mask_1_1, lq_db_mask_0_0
    )
    tbl_xu_exection_list_pt_2_2 <= (cp3_xu_excvec_val == lit(0, width: 1))
    _tbl_xu_exection_list_pt_3_3_66 = cat(
      cp3_xu_excvec_val, cp3_xu_excvec[4], cp3_xu_excvec[3], cp3_xu_excvec[2], cp3_xu_excvec[1],
      cp3_xu_excvec[0]
    )
    tbl_xu_exection_list_pt_3_3 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(44, width: 6))
    tbl_xu_exection_list_pt_4_4 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(46, width: 6))
    tbl_xu_exection_list_pt_5_5 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(36, width: 6))
    tbl_xu_exection_list_pt_6_6 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(40, width: 6))
    tbl_xu_exection_list_pt_7_7 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(38, width: 6))
    tbl_xu_exection_list_pt_8_8 <= (cat(cp3_xu_excvec_val, cp3_xu_excvec[4], cp3_xu_excvec[2], cp3_xu_excvec[1], cp3_xu_excvec[0]) == lit(21, width: 5))
    tbl_xu_exection_list_pt_9_9 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(47, width: 6))
    tbl_xu_exection_list_pt_10_10 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(42, width: 6))
    tbl_xu_exection_list_pt_11_11 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(32, width: 6))
    tbl_xu_exection_list_pt_12_12 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(39, width: 6))
    tbl_xu_exection_list_pt_13_13 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(34, width: 6))
    tbl_xu_exection_list_pt_14_14 <= (cat(cp3_xu_excvec_val, cp3_xu_excvec[4], cp3_xu_excvec[3], cp3_xu_excvec[2], cp3_xu_excvec[0]) == lit(21, width: 5))
    tbl_xu_exection_list_pt_15_15 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(33, width: 6))
    tbl_xu_exection_list_pt_16_16 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(35, width: 6))
    tbl_xu_exection_list_pt_17_17 <= (_tbl_xu_exection_list_pt_3_3_66 == lit(48, width: 6))
    tbl_xu_exection_list_pt <= cat(
      tbl_xu_exection_list_pt_17_17, tbl_xu_exection_list_pt_16_16, tbl_xu_exection_list_pt_15_15,
      tbl_xu_exection_list_pt_14_14, tbl_xu_exection_list_pt_13_13, tbl_xu_exection_list_pt_12_12,
      tbl_xu_exection_list_pt_11_11, tbl_xu_exection_list_pt_10_10, tbl_xu_exection_list_pt_9_9,
      tbl_xu_exection_list_pt_8_8, tbl_xu_exection_list_pt_7_7, tbl_xu_exection_list_pt_6_6,
      tbl_xu_exection_list_pt_5_5, tbl_xu_exection_list_pt_4_4, tbl_xu_exection_list_pt_3_3,
      tbl_xu_exection_list_pt_2_2, lit(0, width: 2)
    )
    dlk_xu <= lit(0, width: 2)
    _xu_db_mask_0_0_67 = (((_mcheck_xu_16 | tbl_xu_exection_list_pt_14_14) | tbl_xu_exection_list_pt_13_13) | tbl_xu_exection_list_pt_12_12)
    _xu_db_mask_0_0_68 = (((_xu_db_mask_0_0_67 | tbl_xu_exection_list_pt_11_11) | tbl_xu_exection_list_pt_10_10) | tbl_xu_exection_list_pt_9_9)
    _xu_db_mask_0_0_69 = (((_xu_db_mask_0_0_68 | tbl_xu_exection_list_pt_8_8) | tbl_xu_exection_list_pt_7_7) | tbl_xu_exection_list_pt_6_6)
    _xu_db_mask_0_0_70 = (((_xu_db_mask_0_0_69 | tbl_xu_exection_list_pt_5_5) | tbl_xu_exection_list_pt_4_4) | tbl_xu_exection_list_pt_3_3)
    xu_db_mask_0_0 <= (_xu_db_mask_0_0_70 | tbl_xu_exection_list_pt_2_2)
    xu_db_mask_1_1 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_2_2 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_3_3 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_4_4 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_5_5 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_6_6 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_7_7 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_8_8 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_9_9 <= (tbl_xu_exection_list_pt_10_10 | tbl_xu_exection_list_pt_2_2)
    xu_db_mask_10_10 <= (_xu_db_mask_0_0_70 | tbl_xu_exection_list_pt_2_2)
    xu_db_mask_11_11 <= (_xu_db_mask_0_0_70 | tbl_xu_exection_list_pt_2_2)
    xu_db_mask_12_12 <= (_xu_db_mask_0_0_70 | tbl_xu_exection_list_pt_2_2)
    xu_db_mask_13_13 <= (_xu_db_mask_0_0_70 | tbl_xu_exection_list_pt_2_2)
    xu_db_mask_14_14 <= (tbl_xu_exection_list_pt_4_4 | tbl_xu_exection_list_pt_2_2)
    _xu_db_mask_15_15_71 = ((tbl_xu_exection_list_pt_17_17 | tbl_xu_exection_list_pt_14_14) | tbl_xu_exection_list_pt_12_12)
    _xu_db_mask_15_15_72 = (((_xu_db_mask_15_15_71 | tbl_xu_exection_list_pt_10_10) | tbl_xu_exection_list_pt_9_9) | tbl_xu_exection_list_pt_8_8)
    _xu_db_mask_15_15_73 = (((_xu_db_mask_15_15_72 | tbl_xu_exection_list_pt_7_7) | tbl_xu_exection_list_pt_6_6) | tbl_xu_exection_list_pt_4_4)
    xu_db_mask_15_15 <= ((_xu_db_mask_15_15_73 | tbl_xu_exection_list_pt_3_3) | tbl_xu_exection_list_pt_2_2)
    xu_db_mask_16_16 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_17_17 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask_18_18 <= tbl_xu_exection_list_pt_2_2
    xu_db_mask <= cat(
      xu_db_mask_18_18, xu_db_mask_17_17, xu_db_mask_16_16, xu_db_mask_15_15, xu_db_mask_14_14,
      xu_db_mask_13_13, xu_db_mask_12_12, xu_db_mask_11_11, xu_db_mask_10_10, xu_db_mask_9_9,
      xu_db_mask_8_8, xu_db_mask_7_7, xu_db_mask_6_6, xu_db_mask_5_5, xu_db_mask_4_4, xu_db_mask_3_3,
      xu_db_mask_2_2, xu_db_mask_1_1, xu_db_mask_0_0
    )
    tbl_axu_exection_list_pt_0_0 <= (cp3_axu_excvec_val == lit(0, width: 1))
    _tbl_axu_exection_list_pt_1_1_74 = cat(
      cp3_axu_excvec_val, cp3_axu_excvec[3], cp3_axu_excvec[2], cp3_axu_excvec[1], cp3_axu_excvec[0]
    )
    tbl_axu_exection_list_pt_1_1 <= (_tbl_axu_exection_list_pt_1_1_74 == lit(17, width: 5))
    tbl_axu_exection_list_pt_2_2 <= (_tbl_axu_exection_list_pt_1_1_74 == lit(16, width: 5))
    tbl_axu_exection_list_pt_3_3 <= (cat(cp3_axu_excvec_val, cp3_axu_excvec[3], cp3_axu_excvec[2], cp3_axu_excvec[1]) == lit(10, width: 4))
    tbl_axu_exection_list_pt_4_4 <= (_tbl_axu_exection_list_pt_1_1_74 == lit(19, width: 5))
    tbl_axu_exection_list_pt_5_5 <= (_tbl_axu_exection_list_pt_1_1_74 == lit(18, width: 5))
    tbl_axu_exection_list_pt <= cat(
      tbl_axu_exection_list_pt_5_5, tbl_axu_exection_list_pt_4_4, tbl_axu_exection_list_pt_3_3,
      tbl_axu_exection_list_pt_2_2, tbl_axu_exection_list_pt_1_1, tbl_axu_exection_list_pt_0_0
    )
    dlk_axu <= lit(0, width: 2)
    _axu_db_mask_0_0_75 = (((tbl_axu_exection_list_pt_5_5 | tbl_axu_exection_list_pt_4_4) | tbl_axu_exection_list_pt_3_3) | tbl_axu_exection_list_pt_2_2)
    axu_db_mask_0_0 <= ((_axu_db_mask_0_0_75 | tbl_axu_exection_list_pt_1_1) | tbl_axu_exection_list_pt_0_0)
    axu_db_mask_1_1 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_2_2 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_3_3 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_4_4 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_5_5 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_6_6 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_7_7 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_8_8 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_9_9 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_10_10 <= ((_axu_db_mask_0_0_75 | tbl_axu_exection_list_pt_1_1) | tbl_axu_exection_list_pt_0_0)
    axu_db_mask_11_11 <= ((_axu_db_mask_0_0_75 | tbl_axu_exection_list_pt_1_1) | tbl_axu_exection_list_pt_0_0)
    axu_db_mask_12_12 <= ((_axu_db_mask_0_0_75 | tbl_axu_exection_list_pt_1_1) | tbl_axu_exection_list_pt_0_0)
    axu_db_mask_13_13 <= ((_axu_db_mask_0_0_75 | tbl_axu_exection_list_pt_1_1) | tbl_axu_exection_list_pt_0_0)
    axu_db_mask_14_14 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_15_15 <= ((_axu_db_mask_0_0_75 | tbl_axu_exection_list_pt_1_1) | tbl_axu_exection_list_pt_0_0)
    axu_db_mask_16_16 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_17_17 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask_18_18 <= tbl_axu_exection_list_pt_0_0
    axu_db_mask <= cat(
      axu_db_mask_18_18, axu_db_mask_17_17, axu_db_mask_16_16, axu_db_mask_15_15, axu_db_mask_14_14,
      axu_db_mask_13_13, axu_db_mask_12_12, axu_db_mask_11_11, axu_db_mask_10_10, axu_db_mask_9_9,
      axu_db_mask_8_8, axu_db_mask_7_7, axu_db_mask_6_6, axu_db_mask_5_5, axu_db_mask_4_4,
      axu_db_mask_3_3, axu_db_mask_2_2, axu_db_mask_1_1, axu_db_mask_0_0
    )
    tbl_async_exection_list_pt_0_0 <= (cat(cp3_async_int_val, cp3_async_int[31]) == lit(3, width: 2))
    _tbl_async_exection_list_pt_1_1_76 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27]
    )
    tbl_async_exection_list_pt_1_1 <= (_tbl_async_exection_list_pt_1_1_76 == lit(33, width: 6))
    _tbl_async_exection_list_pt_2_2_77 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26]
    )
    tbl_async_exection_list_pt_2_2 <= (_tbl_async_exection_list_pt_2_2_77 == lit(65, width: 7))
    _tbl_async_exection_list_pt_3_3_78 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25]
    )
    tbl_async_exection_list_pt_3_3 <= (_tbl_async_exection_list_pt_3_3_78 == lit(129, width: 8))
    tbl_async_exection_list_pt_4_4 <= (cat(cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], dis_mm_mchk) == lit(10, width: 4))
    tbl_async_exection_list_pt_5_5 <= (cat(cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], dis_mm_mchk) == lit(11, width: 4))
    _tbl_async_exection_list_pt_6_6_79 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24]
    )
    tbl_async_exection_list_pt_6_6 <= (_tbl_async_exection_list_pt_6_6_79 == lit(0x101, width: 9))
    tbl_async_exection_list_pt_7_7 <= (cat(cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], dis_mm_mchk) == lit(18, width: 5))
    tbl_async_exection_list_pt_8_8 <= (cat(cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], dis_mm_mchk) == lit(19, width: 5))
    _tbl_async_exection_list_pt_9_9_80 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      dis_mm_mchk
    )
    tbl_async_exection_list_pt_9_9 <= (_tbl_async_exection_list_pt_9_9_80 == lit(34, width: 6))
    tbl_async_exection_list_pt_10_10 <= (_tbl_async_exection_list_pt_9_9_80 == lit(35, width: 6))
    _tbl_async_exection_list_pt_11_11_81 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23]
    )
    tbl_async_exection_list_pt_11_11 <= (_tbl_async_exection_list_pt_11_11_81 == lit(0x201, width: 10))
    _tbl_async_exection_list_pt_12_12_82 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22]
    )
    tbl_async_exection_list_pt_12_12 <= (_tbl_async_exection_list_pt_12_12_82 == lit(0x401, width: 11))
    _tbl_async_exection_list_pt_13_13_83 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21]
    )
    tbl_async_exection_list_pt_13_13 <= (_tbl_async_exection_list_pt_13_13_83 == lit(0x801, width: 12))
    _tbl_async_exection_list_pt_14_14_84 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[22], cp3_async_int[21],
      cp3_async_int[20], cp3_async_int[19], cp3_async_int[18]
    )
    tbl_async_exection_list_pt_14_14 <= (_tbl_async_exection_list_pt_14_14_84 == lit(0x1001, width: 13))
    _tbl_async_exection_list_pt_15_15_85 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20]
    )
    tbl_async_exection_list_pt_15_15 <= (_tbl_async_exection_list_pt_15_15_85 == lit(0x1001, width: 13))
    _tbl_async_exection_list_pt_16_16_86 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19]
    )
    tbl_async_exection_list_pt_16_16 <= (_tbl_async_exection_list_pt_16_16_86 == lit(0x2001, width: 14))
    _tbl_async_exection_list_pt_17_17_87 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17]
    )
    tbl_async_exection_list_pt_17_17 <= (_tbl_async_exection_list_pt_17_17_87 == lit(0x8001, width: 16))
    _tbl_async_exection_list_pt_18_18_88 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16]
    )
    tbl_async_exection_list_pt_18_18 <= (_tbl_async_exection_list_pt_18_18_88 == lit(0x10001, width: 17))
    _tbl_async_exection_list_pt_19_19_89 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15]
    )
    tbl_async_exection_list_pt_19_19 <= (_tbl_async_exection_list_pt_19_19_89 == lit(0x20001, width: 18))
    _tbl_async_exection_list_pt_20_20_90 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14]
    )
    tbl_async_exection_list_pt_20_20 <= (_tbl_async_exection_list_pt_20_20_90 == lit(0x40001, width: 19))
    _tbl_async_exection_list_pt_21_21_91 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13]
    )
    tbl_async_exection_list_pt_21_21 <= (_tbl_async_exection_list_pt_21_21_91 == lit(0x80001, width: 20))
    _tbl_async_exection_list_pt_22_22_92 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12]
    )
    tbl_async_exection_list_pt_22_22 <= (_tbl_async_exection_list_pt_22_22_92 == lit(0x100001, width: 21))
    _tbl_async_exection_list_pt_23_23_93 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11]
    )
    tbl_async_exection_list_pt_23_23 <= (_tbl_async_exection_list_pt_23_23_93 == lit(0x200001, width: 22))
    _tbl_async_exection_list_pt_24_24_94 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10]
    )
    tbl_async_exection_list_pt_24_24 <= (_tbl_async_exection_list_pt_24_24_94 == lit(0x400001, width: 23))
    _tbl_async_exection_list_pt_25_25_95 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9]
    )
    tbl_async_exection_list_pt_25_25 <= (_tbl_async_exection_list_pt_25_25_95 == lit(0x800001, width: 24))
    _tbl_async_exection_list_pt_26_26_96 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9], cp3_async_int[8]
    )
    tbl_async_exection_list_pt_26_26 <= (_tbl_async_exection_list_pt_26_26_96 == lit(0x1000001, width: 25))
    _tbl_async_exection_list_pt_27_27_97 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9], cp3_async_int[8],
      cp3_async_int[7]
    )
    tbl_async_exection_list_pt_27_27 <= (_tbl_async_exection_list_pt_27_27_97 == lit(0x2000001, width: 26))
    _tbl_async_exection_list_pt_28_28_98 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9], cp3_async_int[8],
      cp3_async_int[7], cp3_async_int[6]
    )
    tbl_async_exection_list_pt_28_28 <= (_tbl_async_exection_list_pt_28_28_98 == lit(0x4000001, width: 27))
    _tbl_async_exection_list_pt_29_29_99 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9], cp3_async_int[8],
      cp3_async_int[7], cp3_async_int[6], cp3_async_int[5]
    )
    tbl_async_exection_list_pt_29_29 <= (_tbl_async_exection_list_pt_29_29_99 == lit(0x8000001, width: 28))
    _tbl_async_exection_list_pt_30_30_100 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9], cp3_async_int[8],
      cp3_async_int[7], cp3_async_int[6], cp3_async_int[5], cp3_async_int[4]
    )
    tbl_async_exection_list_pt_30_30 <= (_tbl_async_exection_list_pt_30_30_100 == lit(0x10000001, width: 29))
    _tbl_async_exection_list_pt_31_31_101 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9], cp3_async_int[8],
      cp3_async_int[7], cp3_async_int[6], cp3_async_int[5], cp3_async_int[4], cp3_async_int[3]
    )
    tbl_async_exection_list_pt_31_31 <= (_tbl_async_exection_list_pt_31_31_101 == lit(0x20000001, width: 30))
    _tbl_async_exection_list_pt_32_32_102 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9], cp3_async_int[8],
      cp3_async_int[7], cp3_async_int[6], cp3_async_int[5], cp3_async_int[4], cp3_async_int[3],
      cp3_async_int[2]
    )
    tbl_async_exection_list_pt_32_32 <= (_tbl_async_exection_list_pt_32_32_102 == lit(0x40000001, width: 31))
    _tbl_async_exection_list_pt_33_33_103 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9], cp3_async_int[8],
      cp3_async_int[7], cp3_async_int[6], cp3_async_int[5], cp3_async_int[4], cp3_async_int[3],
      cp3_async_int[2], cp3_async_int[1]
    )
    tbl_async_exection_list_pt_33_33 <= (_tbl_async_exection_list_pt_33_33_103 == lit(0x80000001, width: 32))
    _tbl_async_exection_list_pt_34_34_104 = cat(
      cp3_async_int_val, cp3_async_int[31], cp3_async_int[30], cp3_async_int[29], cp3_async_int[28],
      cp3_async_int[27], cp3_async_int[26], cp3_async_int[25], cp3_async_int[24], cp3_async_int[23],
      cp3_async_int[22], cp3_async_int[21], cp3_async_int[20], cp3_async_int[19], cp3_async_int[18],
      cp3_async_int[17], cp3_async_int[16], cp3_async_int[15], cp3_async_int[14], cp3_async_int[13],
      cp3_async_int[12], cp3_async_int[11], cp3_async_int[10], cp3_async_int[9], cp3_async_int[8],
      cp3_async_int[7], cp3_async_int[6], cp3_async_int[5], cp3_async_int[4], cp3_async_int[3],
      cp3_async_int[2], cp3_async_int[1], cp3_async_int[0]
    )
    tbl_async_exection_list_pt_34_34 <= (_tbl_async_exection_list_pt_34_34_104 == lit(0x100000001, width: 33))
    tbl_async_exection_list_pt <= cat(
      tbl_async_exection_list_pt_34_34, tbl_async_exection_list_pt_33_33,
      tbl_async_exection_list_pt_32_32, tbl_async_exection_list_pt_31_31,
      tbl_async_exection_list_pt_30_30, tbl_async_exection_list_pt_29_29,
      tbl_async_exection_list_pt_28_28, tbl_async_exection_list_pt_27_27,
      tbl_async_exection_list_pt_26_26, tbl_async_exection_list_pt_25_25,
      tbl_async_exection_list_pt_24_24, tbl_async_exection_list_pt_23_23,
      tbl_async_exection_list_pt_22_22, tbl_async_exection_list_pt_21_21,
      tbl_async_exection_list_pt_20_20, tbl_async_exection_list_pt_19_19,
      tbl_async_exection_list_pt_18_18, tbl_async_exection_list_pt_17_17,
      tbl_async_exection_list_pt_16_16, tbl_async_exection_list_pt_15_15,
      tbl_async_exection_list_pt_14_14, tbl_async_exection_list_pt_13_13,
      tbl_async_exection_list_pt_12_12, tbl_async_exection_list_pt_11_11,
      tbl_async_exection_list_pt_10_10, tbl_async_exection_list_pt_9_9,
      tbl_async_exection_list_pt_8_8, tbl_async_exection_list_pt_7_7, tbl_async_exection_list_pt_6_6,
      tbl_async_exection_list_pt_5_5, tbl_async_exection_list_pt_4_4, tbl_async_exection_list_pt_3_3,
      tbl_async_exection_list_pt_2_2, tbl_async_exection_list_pt_1_1, tbl_async_exection_list_pt_0_0
    )
    dlk_async <= lit(0, width: 2)
    cp3_db_events_masked_0_0 <= (db_mask[0] & cp3_db_events[0])
    cp3_db_events_masked_1_1 <= (db_mask[1] & cp3_db_events[1])
    cp3_db_events_masked_2_2 <= (db_mask[2] & cp3_db_events[2])
    cp3_db_events_masked_3_3 <= (db_mask[3] & cp3_db_events[3])
    cp3_db_events_masked_4_4 <= (db_mask[4] & cp3_db_events[4])
    cp3_db_events_masked_5_5 <= (db_mask[5] & cp3_db_events[5])
    cp3_db_events_masked_6_6 <= (db_mask[6] & cp3_db_events[6])
    cp3_db_events_masked_7_7 <= (db_mask[7] & cp3_db_events[7])
    cp3_db_events_masked_8_8 <= (db_mask[8] & cp3_db_events[8])
    cp3_db_events_masked_9_9 <= (db_mask[9] & cp3_db_events[9])
    cp3_db_events_masked_10_10 <= (db_mask[10] & cp3_db_events[10])
    cp3_db_events_masked_11_11 <= (db_mask[11] & cp3_db_events[11])
    cp3_db_events_masked_12_12 <= (db_mask[12] & cp3_db_events[12])
    cp3_db_events_masked_13_13 <= (db_mask[13] & cp3_db_events[13])
    cp3_db_events_masked_14_14 <= (db_mask[14] & cp3_db_events[14])
    cp3_db_events_masked_16_16 <= (db_mask[16] & cp3_db_events[16])
    cp3_db_events_masked_17_17 <= ((db_mask[17] & cp3_db_events[17]) & (~(cp3_rfi | cp3_attn)))
    cp3_db_events_masked_18_18 <= (db_mask[18] & cp3_db_events[18])
    cp3_db_events_masked <= cat(
      cp3_db_events_masked_18_18, cp3_db_events_masked_17_17, cp3_db_events_masked_16_16,
      lit(0, width: 1), cp3_db_events_masked_14_14, cp3_db_events_masked_13_13,
      cp3_db_events_masked_12_12, cp3_db_events_masked_11_11, cp3_db_events_masked_10_10,
      cp3_db_events_masked_9_9, cp3_db_events_masked_8_8, cp3_db_events_masked_7_7,
      cp3_db_events_masked_6_6, cp3_db_events_masked_5_5, cp3_db_events_masked_4_4,
      cp3_db_events_masked_3_3, cp3_db_events_masked_2_2, cp3_db_events_masked_1_1,
      cp3_db_events_masked_0_0
    )
    _cp3_exc_nia_9_0_105 = mux(((~cp3_db_int_events_val) & (instr_tlb_async | instruction_tlb_iu)), lit(120, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_106 = ((lit(0, width: 10) | mux(cp3_db_int_events_val, lit(16, width: 10), lit(0, width: 10))) | _cp3_exc_nia_9_0_105)
    _cp3_exc_nia_9_0_107 = mux(((~cp3_db_int_events_val) & ((instruction_storage_iu | pt_fault_async) | tlb_inelig_async)), lit(32, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_108 = mux(((~cp3_db_int_events_val) & instruction_storage_hv_iu), lit(32, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_109 = (((_cp3_exc_nia_9_0_106 | _cp3_exc_nia_9_0_107) | _cp3_exc_nia_9_0_108) | mux(((~cp3_db_int_events_val) & system_call_iu), lit(72, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_110 = (_cp3_exc_nia_9_0_109 | mux(((~cp3_db_int_events_val) & system_call_hyp_iu), lit(192, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_111 = mux(((~cp3_db_int_events_val) & ((lrat_lq | lrat_xu) | lrat_miss_async)), lit(208, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_112 = mux(((~cp3_db_int_events_val) & (fp_unavailable_lq | fp_unavailable_axu)), lit(64, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_113 = mux(((~cp3_db_int_events_val) & (ap_unavailable_lq | ap_unavailable_axu)), lit(80, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_114 = mux(((~cp3_db_int_events_val) & (vec_unavailable_lq | vec_unavailable_axu)), lit(128, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_115 = ((((_cp3_exc_nia_9_0_110 | _cp3_exc_nia_9_0_111) | _cp3_exc_nia_9_0_112) | _cp3_exc_nia_9_0_113) | _cp3_exc_nia_9_0_114)
    _cp3_exc_nia_9_0_116 = ((~cp3_db_int_events_val) & ((((program_iu | program_lq) | program_xu) | program_fp_axu) | program_ap_axu))
    _cp3_exc_nia_9_0_117 = mux(((~cp3_db_int_events_val) & (data_tlb_lq | tlb_xu)), lit(112, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_118 = ((_cp3_exc_nia_9_0_115 | mux(_cp3_exc_nia_9_0_116, lit(56, width: 10), lit(0, width: 10))) | _cp3_exc_nia_9_0_117)
    _cp3_exc_nia_9_0_119 = mux(((~cp3_db_int_events_val) & (data_storage_lq | data_storage_xu)), lit(24, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_120 = ((_cp3_exc_nia_9_0_118 | _cp3_exc_nia_9_0_119) | mux(((~cp3_db_int_events_val) & data_storage_hv_lq), lit(24, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_121 = (_cp3_exc_nia_9_0_120 | mux(((~cp3_db_int_events_val) & alignment_lq), lit(48, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_122 = mux(((~cp3_db_int_events_val) & ((hyp_priv_iu | hyp_priv_lq) | hyp_priv_xu)), lit(200, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_123 = ((_cp3_exc_nia_9_0_121 | _cp3_exc_nia_9_0_122) | mux(((~cp3_db_int_events_val) & program_fp_en_async), lit(56, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_124 = mux(((~cp3_db_int_events_val) & guest_dbell_mchk_async), lit(184, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_125 = ((_cp3_exc_nia_9_0_123 | _cp3_exc_nia_9_0_124) | mux(((~cp3_db_int_events_val) & debug_async), lit(16, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_126 = (_cp3_exc_nia_9_0_125 | mux(((~cp3_db_int_events_val) & perf_async), lit(0x208, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_127 = (_cp3_exc_nia_9_0_126 | mux(((~cp3_db_int_events_val) & crit_input_async), lit(8, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_128 = mux(((~cp3_db_int_events_val) & (wdog_async | guest_wdog_async)), lit(104, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_129 = ((_cp3_exc_nia_9_0_127 | _cp3_exc_nia_9_0_128) | mux(((~cp3_db_int_events_val) & dbell_crit_async), lit(168, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_130 = mux(((~cp3_db_int_events_val) & guest_dbell_crit_async), lit(184, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_131 = ((_cp3_exc_nia_9_0_129 | _cp3_exc_nia_9_0_130) | mux(((~cp3_db_int_events_val) & external_async), lit(40, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_132 = mux(((~cp3_db_int_events_val) & (fit_async | guest_fit_async)), lit(96, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_133 = mux(((~cp3_db_int_events_val) & (dec_async | guest_dec_async)), lit(88, width: 10), lit(0, width: 10))
    _cp3_exc_nia_9_0_134 = (((_cp3_exc_nia_9_0_131 | _cp3_exc_nia_9_0_132) | _cp3_exc_nia_9_0_133) | mux(((~cp3_db_int_events_val) & dbell_async), lit(160, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_9_0_135 = (_cp3_exc_nia_9_0_134 | mux(((~cp3_db_int_events_val) & guest_dbell_async), lit(176, width: 10), lit(0, width: 10)))
    cp3_exc_nia_9_0 <= (_cp3_exc_nia_9_0_135 | mux(((~cp3_db_int_events_val) & user_dec_async), lit(0x200, width: 10), lit(0, width: 10)))
    _cp3_exc_nia_61_10_136 = mux((~guest_int), cat((epcr_icm.replicate(32) & spr_ivpr[51..20]), spr_ivpr[19..0]), lit(0, width: 52))
    _cp3_exc_nia_61_10_137 = mux((guest_int | guest_wdog_async), cat((epcr_gicm.replicate(32) & spr_givpr[51..20]), spr_givpr[19..0]), lit(0, width: 52))
    cp3_exc_nia_61_10 <= (_cp3_exc_nia_61_10_136 | _cp3_exc_nia_61_10_137)
    cp3_exc_nia <= cat(cp3_exc_nia_61_10, cp3_exc_nia_9_0)
    cp3_exc_esr_0_0 <= ((~cp3_db_int_events_val) & (((((epid_iu | epid_lq) | epid_xu) | epid_axu) | epid_async) & cp3_epid))
    cp3_exc_esr_1_1 <= ((~cp3_db_int_events_val) & (((((spv_iu | spv_lq) | spv_xu) | spv_axu) | spv_async) & cp3_spv))
    cp3_exc_esr_2_2 <= ((~cp3_db_int_events_val) & ((((pt_iu | pt_lq) | pt_xu) | pt_axu) | pt_async))
    cp3_exc_esr_3_3 <= ((~cp3_db_int_events_val) & ((((tlbi_iu | tlbi_lq) | tlbi_xu) | tlbi_axu) | tlbi_async))
    cp3_exc_esr_4_4 <= ((~cp3_db_int_events_val) & ((((data_iu | data_lq) | data_xu) | data_axu) | data_async))
    cp3_exc_esr_5_5 <= ((~cp3_db_int_events_val) & ((((uct_iu | uct_lq) | uct_xu) | uct_axu) | uct_async))
    cp3_exc_esr_6_6 <= ((~cp3_db_int_events_val) & ((((pie_iu | pie_lq) | pie_xu) | pie_axu) | pie_async))
    cp3_exc_esr_7_7 <= ((~cp3_db_int_events_val) & ((((bo_iu | bo_lq) | bo_xu) | bo_axu) | bo_async))
    cp3_exc_esr_8_8 <= ((~cp3_db_int_events_val) & ((((puo_iu | puo_lq) | puo_xu) | puo_axu) | puo_async))
    cp3_exc_esr_9_9 <= ((~cp3_db_int_events_val) & (((((ap_iu | ap_lq) | ap_xu) | ap_axu) | ap_async) & cp3_ap))
    cp3_exc_esr_11_10 <= ((~cp3_db_int_events_val).replicate(2) & ((((dlk_iu | dlk_lq) | dlk_xu) | dlk_axu) | dlk_async))
    cp3_exc_esr_12_12 <= ((~cp3_db_int_events_val) & (((((st_iu | st_lq) | st_xu) | st_axu) | st_async) & cp3_st))
    cp3_exc_esr_13_13 <= ((~cp3_db_int_events_val) & (((((fp_iu | fp_lq) | fp_xu) | fp_axu) & cp3_fp) | fp_async))
    cp3_exc_esr_14_14 <= ((~cp3_db_int_events_val) & ((((ptr_iu | ptr_lq) | ptr_xu) | ptr_axu) | ptr_async))
    cp3_exc_esr_15_15 <= ((~cp3_db_int_events_val) & ((((ppr_iu | ppr_lq) | ppr_xu) | ppr_axu) | ppr_async))
    cp3_exc_esr_16_16 <= ((~cp3_db_int_events_val) & ((((pil_iu | pil_lq) | pil_xu) | pil_axu) | pil_async))
    cp3_exc_esr <= cat(
      cp3_exc_esr_16_16, cp3_exc_esr_15_15, cp3_exc_esr_14_14, cp3_exc_esr_13_13, cp3_exc_esr_12_12,
      cp3_exc_esr_11_10, cp3_exc_esr_9_9, cp3_exc_esr_8_8, cp3_exc_esr_7_7, cp3_exc_esr_6_6,
      cp3_exc_esr_5_5, cp3_exc_esr_4_4, cp3_exc_esr_3_3, cp3_exc_esr_2_2, cp3_exc_esr_1_1,
      cp3_exc_esr_0_0
    )
    cp3_exc_mcsr_0_0 <= ((~cp3_db_int_events_val) & ((tlb_par_async | tlb_par_lq) | tlb_par_xu))
    cp3_exc_mcsr_1_1 <= ((~cp3_db_int_events_val) & (derat_par_lq | derat_par_xu))
    cp3_exc_mcsr_2_2 <= ((~cp3_db_int_events_val) & (ierat_par_iu | ierat_par_xu))
    cp3_exc_mcsr_3_3 <= ((~cp3_db_int_events_val) & ((tlb_multi_async | tlb_multi_lq) | tlb_multi_xu))
    cp3_exc_mcsr_4_4 <= ((~cp3_db_int_events_val) & derat_multi_lq)
    cp3_exc_mcsr_5_5 <= ((~cp3_db_int_events_val) & ierat_multi_iu)
    cp3_exc_mcsr_6_6 <= ((~cp3_db_int_events_val) & dcache_par_lq)
    cp3_exc_mcsr_7_7 <= ((~cp3_db_int_events_val) & mchk_ext_async)
    cp3_exc_mcsr_8_8 <= ((~cp3_db_int_events_val) & dcache_dir_par_lq)
    cp3_exc_mcsr_9_9 <= ((~cp3_db_int_events_val) & dcache_l2_ecc_lq)
    cp3_exc_mcsr_10_10 <= ((~cp3_db_int_events_val) & icache_l2_ecc_iu)
    cp3_exc_mcsr_11_11 <= ((~cp3_db_int_events_val) & ((tlb_lru_par_async | tlb_lru_par_lq) | tlb_lru_par_xu))
    cp3_exc_mcsr_12_12 <= ((~cp3_db_int_events_val) & tlb_snoop_rej_async)
    cp3_exc_mcsr_13_13 <= ((~cp3_db_int_events_val) & dcache_dir_multi_lq)
    cp3_exc_mcsr <= cat(
      lit(0, width: 1), cp3_exc_mcsr_13_13, cp3_exc_mcsr_12_12, cp3_exc_mcsr_11_11,
      cp3_exc_mcsr_10_10, cp3_exc_mcsr_9_9, cp3_exc_mcsr_8_8, cp3_exc_mcsr_7_7, cp3_exc_mcsr_6_6,
      cp3_exc_mcsr_5_5, cp3_exc_mcsr_4_4, cp3_exc_mcsr_3_3, cp3_exc_mcsr_2_2, cp3_exc_mcsr_1_1,
      cp3_exc_mcsr_0_0
    )
  end
end
