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
# // job was run on Thu Apr 14 13:14:38 2011
#
# //********************************************************************
# //*
# //* TITLE:
# //*
# //* NAME: iuq_idec.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_idec.v:42 (fixed configuration)
class IuqIdec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_idec"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_iu_sg_2
  input :pc_iu_func_sl_thold_2
  input :clkoff_b
  input :act_dis
  input :tc_ac_ccflush_dc
  input :d_mode
  input :delay_lclkr
  input :mpw1_b
  input :mpw2_b
  input :scan_in
  output :scan_out
  input :xu_iu_epcr_dgtmi
  input :xu_iu_msrp_uclep
  input :xu_iu_msr_pr
  input :xu_iu_msr_gs
  input :xu_iu_msr_ucle
  input :xu_iu_ccr2_ucode_dis
  input :mm_iu_tlbwe_binv
  input :spr_dec_mask, width: 32
  input :spr_dec_match, width: 32
  input :cp_iu_iu4_flush
  input :uc_ib_iu3_flush_all
  input :br_iu_redirect
  input :ib_id_iu4_valid
  input :ib_id_iu4_ifar, width: 20
  input :ib_id_iu4_bta, width: 20
  input :ib_id_iu4_instr, width: 70
  input :ib_id_iu4_ucode, width: 3
  input :ib_id_iu4_ucode_ext, width: 4
  input :ib_id_iu4_isram
  input :ib_id_iu4_fuse_val
  input :ib_id_iu4_fuse_data, width: 32
  input :au_iu_iu4_i_dec_b
  input :au_iu_iu4_ucode, width: 3
  input :au_iu_iu4_t1_v
  input :au_iu_iu4_t1_t, width: 3
  input :au_iu_iu4_t1_a, width: 6
  input :au_iu_iu4_t2_v
  input :au_iu_iu4_t2_a, width: 6
  input :au_iu_iu4_t2_t, width: 3
  input :au_iu_iu4_t3_v
  input :au_iu_iu4_t3_a, width: 6
  input :au_iu_iu4_t3_t, width: 3
  input :au_iu_iu4_s1_v
  input :au_iu_iu4_s1_a, width: 6
  input :au_iu_iu4_s1_t, width: 3
  input :au_iu_iu4_s2_v
  input :au_iu_iu4_s2_a, width: 6
  input :au_iu_iu4_s2_t, width: 3
  input :au_iu_iu4_s3_v
  input :au_iu_iu4_s3_a, width: 6
  input :au_iu_iu4_s3_t, width: 3
  input :au_iu_iu4_ilat, width: 3
  input :au_iu_iu4_ord
  input :au_iu_iu4_cord
  input :au_iu_iu4_spec
  input :au_iu_iu4_type_fp
  input :au_iu_iu4_type_ap
  input :au_iu_iu4_type_spv
  input :au_iu_iu4_type_st
  input :au_iu_iu4_async_block
  input :au_iu_iu4_isload
  input :au_iu_iu4_isstore
  input :au_iu_iu4_rte_lq
  input :au_iu_iu4_rte_sq
  input :au_iu_iu4_rte_axu0
  input :au_iu_iu4_rte_axu1
  input :au_iu_iu4_no_ram
  output :fdec_frn_iu5_ix_vld
  output :fdec_frn_iu5_ix_ucode, width: 3
  output :fdec_frn_iu5_ix_2ucode
  output :fdec_frn_iu5_ix_fuse_nop
  output :fdec_frn_iu5_ix_rte_lq
  output :fdec_frn_iu5_ix_rte_sq
  output :fdec_frn_iu5_ix_rte_fx0
  output :fdec_frn_iu5_ix_rte_fx1
  output :fdec_frn_iu5_ix_rte_axu0
  output :fdec_frn_iu5_ix_rte_axu1
  output :fdec_frn_iu5_ix_valop
  output :fdec_frn_iu5_ix_ord
  output :fdec_frn_iu5_ix_cord
  output :fdec_frn_iu5_ix_error, width: 3
  output :fdec_frn_iu5_ix_fusion, width: 20
  output :fdec_frn_iu5_ix_spec
  output :fdec_frn_iu5_ix_type_fp
  output :fdec_frn_iu5_ix_type_ap
  output :fdec_frn_iu5_ix_type_spv
  output :fdec_frn_iu5_ix_type_st
  output :fdec_frn_iu5_ix_async_block
  output :fdec_frn_iu5_ix_np1_flush
  output :fdec_frn_iu5_ix_core_block
  output :fdec_frn_iu5_ix_isram
  output :fdec_frn_iu5_ix_isload
  output :fdec_frn_iu5_ix_isstore
  output :fdec_frn_iu5_ix_instr, width: 32
  output :fdec_frn_iu5_ix_ifar, width: 20
  output :fdec_frn_iu5_ix_bta, width: 20
  output :fdec_frn_iu5_ix_ilat, width: 4
  output :fdec_frn_iu5_ix_t1_v
  output :fdec_frn_iu5_ix_t1_t, width: 3
  output :fdec_frn_iu5_ix_t1_a, width: 6
  output :fdec_frn_iu5_ix_t2_v
  output :fdec_frn_iu5_ix_t2_a, width: 6
  output :fdec_frn_iu5_ix_t2_t, width: 3
  output :fdec_frn_iu5_ix_t3_v
  output :fdec_frn_iu5_ix_t3_a, width: 6
  output :fdec_frn_iu5_ix_t3_t, width: 3
  output :fdec_frn_iu5_ix_s1_v
  output :fdec_frn_iu5_ix_s1_a, width: 6
  output :fdec_frn_iu5_ix_s1_t, width: 3
  output :fdec_frn_iu5_ix_s2_v
  output :fdec_frn_iu5_ix_s2_a, width: 6
  output :fdec_frn_iu5_ix_s2_t, width: 3
  output :fdec_frn_iu5_ix_s3_v
  output :fdec_frn_iu5_ix_s3_a, width: 6
  output :fdec_frn_iu5_ix_s3_t, width: 3
  output :fdec_frn_iu5_ix_br_pred
  output :fdec_frn_iu5_ix_bh_update
  output :fdec_frn_iu5_ix_bh0_hist, width: 2
  output :fdec_frn_iu5_ix_bh1_hist, width: 2
  output :fdec_frn_iu5_ix_bh2_hist, width: 2
  output :fdec_frn_iu5_ix_gshare, width: 18
  output :fdec_frn_iu5_ix_ls_ptr, width: 3
  output :fdec_frn_iu5_ix_match
  output :fdec_frn_iu5_ix_btb_entry
  output :fdec_frn_iu5_ix_btb_hist, width: 2
  output :fdec_frn_iu5_ix_bta_val
  input :frn_fdec_iu5_stall

  wire :br_dep_pt, width: 107
  wire :instruction_decoder_pt, width: 223
  wire :updatescr
  wire :updatescr_sel, width: 2
  wire :updatesctr
  wire :updateslr
  wire :updatesxer
  wire :usescr
  wire :usescr2
  wire :usescr_sel, width: 2
  wire :usesctr
  wire :useslr
  wire :usestar
  wire :usesxer
  wire :async_block
  wire :core_block
  wire :dec_val
  wire :isload
  wire :issue_fx0
  wire :issue_fx1
  wire :issue_lq
  wire :issue_sq
  wire :latency, width: 4
  wire :no_pre
  wire :no_ram
  wire :np1_flush
  wire :ordered
  wire :s1_sel
  wire :s1_vld
  wire :s2_sel
  wire :s2_vld
  wire :s3_vld
  wire :spec
  wire :ta_sel
  wire :ta_vld
  wire :zero_r0
  wire :siv, width: 226
  wire :sov, width: 226
  wire :tiup
  wire :core64
  wire :cp_flush_d
  wire :cp_flush_q
  wire :iu4_instr_vld
  wire :iu4_ifar, width: 20
  wire :iu4_bta, width: 20
  wire :iu4_instr, width: 32
  wire :iu4_instr_ucode_ext, width: 4
  wire :iu4_instr_br_pred
  wire :iu4_instr_bh_update
  wire :iu4_instr_bh0_hist, width: 2
  wire :iu4_instr_bh1_hist, width: 2
  wire :iu4_instr_bh2_hist, width: 2
  wire :iu4_instr_gshare, width: 18
  wire :iu4_instr_ls_ptr, width: 3
  wire :iu4_instr_match
  wire :iu4_instr_error, width: 3
  wire :iu4_instr_btb_entry
  wire :iu4_instr_btb_hist, width: 2
  wire :iu4_instr_bta_val
  wire :iu4_instr_ucode, width: 3
  wire :iu4_instr_2ucode
  wire :iu4_instr_isram
  wire :iu4_fuse_val
  wire :iu4_fuse_cmp, width: 32
  wire :iu4_fuse_nop
  wire :iu4_is_mtcpcr
  wire :iu5_vld_d
  wire :iu5_ucode_d, width: 3
  wire :iu5_2ucode_d
  wire :iu5_fuse_nop_d
  wire :iu5_error_d, width: 3
  wire :iu5_btb_entry_d
  wire :iu5_btb_hist_d, width: 2
  wire :iu5_bta_val_d
  wire :iu5_fusion_d, width: 20
  wire :iu5_rte_lq_d
  wire :iu5_rte_sq_d
  wire :iu5_rte_fx0_d
  wire :iu5_rte_fx1_d
  wire :iu5_rte_axu0_d
  wire :iu5_rte_axu1_d
  wire :iu5_valop_d
  wire :iu5_ord_d
  wire :iu5_cord_d
  wire :iu5_spec_d
  wire :iu5_type_fp_d
  wire :iu5_type_ap_d
  wire :iu5_type_spv_d
  wire :iu5_type_st_d
  wire :iu5_async_block_d
  wire :iu5_np1_flush_d
  wire :iu5_core_block_d
  wire :iu5_isram_d
  wire :iu5_isload_d
  wire :iu5_isstore_d
  wire :iu5_instr_d, width: 32
  wire :iu5_ifar_d, width: 20
  wire :iu5_bta_d, width: 20
  wire :iu5_ilat_d, width: 4
  wire :iu5_t1_v_d
  wire :iu5_t1_t_d, width: 3
  wire :iu5_t1_a_d, width: 6
  wire :iu5_t2_v_d
  wire :iu5_t2_a_d, width: 6
  wire :iu5_t2_t_d, width: 3
  wire :iu5_t3_v_d
  wire :iu5_t3_a_d, width: 6
  wire :iu5_t3_t_d, width: 3
  wire :iu5_s1_v_d
  wire :iu5_s1_a_d, width: 6
  wire :iu5_s1_t_d, width: 3
  wire :iu5_s2_v_d
  wire :iu5_s2_a_d, width: 6
  wire :iu5_s2_t_d, width: 3
  wire :iu5_s3_v_d
  wire :iu5_s3_a_d, width: 6
  wire :iu5_s3_t_d, width: 3
  wire :iu5_br_pred_d
  wire :iu5_bh_update_d
  wire :iu5_bh0_hist_d, width: 2
  wire :iu5_bh1_hist_d, width: 2
  wire :iu5_bh2_hist_d, width: 2
  wire :iu5_gshare_d, width: 18
  wire :iu5_ls_ptr_d, width: 3
  wire :iu5_match_d
  wire :iu5_vld_q
  wire :iu5_ucode_q, width: 3
  wire :iu5_2ucode_q
  wire :iu5_fuse_nop_q
  wire :iu5_error_q, width: 3
  wire :iu5_btb_entry_q
  wire :iu5_btb_hist_q, width: 2
  wire :iu5_bta_val_q
  wire :iu5_fusion_q, width: 20
  wire :iu5_rte_lq_q
  wire :iu5_rte_sq_q
  wire :iu5_rte_fx0_q
  wire :iu5_rte_fx1_q
  wire :iu5_rte_axu0_q
  wire :iu5_rte_axu1_q
  wire :iu5_valop_q
  wire :iu5_ord_q
  wire :iu5_cord_q
  wire :iu5_spec_q
  wire :iu5_type_fp_q
  wire :iu5_type_ap_q
  wire :iu5_type_spv_q
  wire :iu5_type_st_q
  wire :iu5_async_block_q
  wire :iu5_np1_flush_q
  wire :iu5_core_block_q
  wire :iu5_isram_q
  wire :iu5_isload_q
  wire :iu5_isstore_q
  wire :iu5_instr_q, width: 32
  wire :iu5_ifar_q, width: 20
  wire :iu5_bta_q, width: 20
  wire :iu5_ilat_q, width: 4
  wire :iu5_t1_v_q
  wire :iu5_t1_t_q, width: 3
  wire :iu5_t1_a_q, width: 6
  wire :iu5_t2_v_q
  wire :iu5_t2_a_q, width: 6
  wire :iu5_t2_t_q, width: 3
  wire :iu5_t3_v_q
  wire :iu5_t3_a_q, width: 6
  wire :iu5_t3_t_q, width: 3
  wire :iu5_s1_v_q
  wire :iu5_s1_a_q, width: 6
  wire :iu5_s1_t_q, width: 3
  wire :iu5_s2_v_q
  wire :iu5_s2_a_q, width: 6
  wire :iu5_s2_t_q, width: 3
  wire :iu5_s3_v_q
  wire :iu5_s3_a_q, width: 6
  wire :iu5_s3_t_q, width: 3
  wire :iu5_br_pred_q
  wire :iu5_bh_update_q
  wire :iu5_bh0_hist_q, width: 2
  wire :iu5_bh1_hist_q, width: 2
  wire :iu5_bh2_hist_q, width: 2
  wire :iu5_gshare_q, width: 18
  wire :iu5_ls_ptr_q, width: 3
  wire :iu5_match_q
  wire :iu5_vld_din
  wire :iu5_ucode_din, width: 3
  wire :iu5_2ucode_din
  wire :iu5_fuse_nop_din
  wire :iu5_error_din, width: 3
  wire :iu5_btb_entry_din
  wire :iu5_btb_hist_din, width: 2
  wire :iu5_bta_val_din
  wire :iu5_fusion_din, width: 20
  wire :iu5_rte_lq_din
  wire :iu5_rte_sq_din
  wire :iu5_rte_fx0_din
  wire :iu5_rte_fx1_din
  wire :iu5_rte_axu0_din
  wire :iu5_rte_axu1_din
  wire :iu5_valop_din
  wire :iu5_ord_din
  wire :iu5_cord_din
  wire :iu5_spec_din
  wire :iu5_type_fp_din
  wire :iu5_type_ap_din
  wire :iu5_type_spv_din
  wire :iu5_type_st_din
  wire :iu5_async_block_din
  wire :iu5_np1_flush_din
  wire :iu5_core_block_din
  wire :iu5_isram_din
  wire :iu5_isload_din
  wire :iu5_isstore_din
  wire :iu5_instr_din, width: 32
  wire :iu5_ifar_din, width: 20
  wire :iu5_bta_din, width: 20
  wire :iu5_ilat_din, width: 4
  wire :iu5_t1_v_din
  wire :iu5_t1_t_din, width: 3
  wire :iu5_t1_a_din, width: 6
  wire :iu5_t2_v_din
  wire :iu5_t2_a_din, width: 6
  wire :iu5_t2_t_din, width: 3
  wire :iu5_t3_v_din
  wire :iu5_t3_a_din, width: 6
  wire :iu5_t3_t_din, width: 3
  wire :iu5_s1_v_din
  wire :iu5_s1_a_din, width: 6
  wire :iu5_s1_t_din, width: 3
  wire :iu5_s2_v_din
  wire :iu5_s2_a_din, width: 6
  wire :iu5_s2_t_din, width: 3
  wire :iu5_s3_v_din
  wire :iu5_s3_a_din, width: 6
  wire :iu5_s3_t_din, width: 3
  wire :iu5_br_pred_din
  wire :iu5_bh_update_din
  wire :iu5_bh0_hist_din, width: 2
  wire :iu5_bh1_hist_din, width: 2
  wire :iu5_bh2_hist_din, width: 2
  wire :iu5_gshare_din, width: 18
  wire :iu5_ls_ptr_din, width: 3
  wire :iu5_match_din
  wire :iu5_vld_woaxu
  wire :iu5_ucode_woaxu, width: 3
  wire :iu5_2ucode_woaxu
  wire :iu5_fuse_nop_woaxu
  wire :iu5_error_woaxu, width: 3
  wire :iu5_btb_entry_woaxu
  wire :iu5_btb_hist_woaxu, width: 2
  wire :iu5_bta_val_woaxu
  wire :iu5_fusion_woaxu, width: 20
  wire :iu5_rte_lq_woaxu
  wire :iu5_rte_sq_woaxu
  wire :iu5_rte_fx0_woaxu
  wire :iu5_rte_fx1_woaxu
  wire :iu5_rte_axu0_woaxu
  wire :iu5_rte_axu1_woaxu
  wire :iu5_valop_woaxu
  wire :iu5_ord_woaxu
  wire :iu5_cord_woaxu
  wire :iu5_spec_woaxu
  wire :iu5_type_fp_woaxu
  wire :iu5_type_ap_woaxu
  wire :iu5_type_spv_woaxu
  wire :iu5_type_st_woaxu
  wire :iu5_async_block_woaxu
  wire :iu5_np1_flush_woaxu
  wire :iu5_core_block_woaxu
  wire :iu5_isram_woaxu
  wire :iu5_isload_woaxu
  wire :iu5_isstore_woaxu
  wire :iu5_instr_woaxu, width: 32
  wire :iu5_ifar_woaxu, width: 20
  wire :iu5_bta_woaxu, width: 20
  wire :iu5_ilat_woaxu, width: 4
  wire :iu5_t1_v_woaxu
  wire :iu5_t1_t_woaxu, width: 3
  wire :iu5_t1_a_woaxu, width: 6
  wire :iu5_t2_v_woaxu
  wire :iu5_t2_a_woaxu, width: 6
  wire :iu5_t2_t_woaxu, width: 3
  wire :iu5_t3_v_woaxu
  wire :iu5_t3_a_woaxu, width: 6
  wire :iu5_t3_t_woaxu, width: 3
  wire :iu5_s1_v_woaxu
  wire :iu5_s1_a_woaxu, width: 6
  wire :iu5_s1_t_woaxu, width: 3
  wire :iu5_s2_v_woaxu
  wire :iu5_s2_a_woaxu, width: 6
  wire :iu5_s2_t_woaxu, width: 3
  wire :iu5_s3_v_woaxu
  wire :iu5_s3_a_woaxu, width: 6
  wire :iu5_s3_t_woaxu, width: 3
  wire :iu5_br_pred_woaxu
  wire :iu5_bh_update_woaxu
  wire :iu5_bh0_hist_woaxu, width: 2
  wire :iu5_bh1_hist_woaxu, width: 2
  wire :iu5_bh2_hist_woaxu, width: 2
  wire :iu5_gshare_woaxu, width: 18
  wire :iu5_ls_ptr_woaxu, width: 3
  wire :iu5_match_woaxu
  wire :iu5_t1_a_woaxu6, width: 6
  wire :iu5_t2_a_woaxu6, width: 6
  wire :iu5_t3_a_woaxu6, width: 6
  wire :iu5_s1_a_woaxu6, width: 6
  wire :iu5_s2_a_woaxu6, width: 6
  wire :iu5_s3_a_woaxu6, width: 6
  wire :iu5_valid_act
  wire :iu5_instr_act
  wire :iu4_is_mtiar
  wire :spr_epcr_dgtmi_q
  wire :spr_msrp_uclep_q
  wire :spr_msr_pr_q
  wire :spr_msr_gs_q
  wire :spr_msr_ucle_q
  wire :spr_ccr2_ucode_dis_q
  wire :pc_iu_func_sl_thold_1
  wire :pc_iu_func_sl_thold_0
  wire :pc_iu_func_sl_thold_0_b
  wire :pc_iu_sg_1
  wire :pc_iu_sg_0
  wire :force_t
  wire :axu
  wire :naxu
  wire :multi_cr
  wire :or_ppr32_val
  wire :or_ppr32
  wire :mtspr_trace_val
  wire :erativax_val
  wire :tlbwe_with_binv
  wire :mtspr_nop
  wire :mfspr_nop
  wire :spr_nop
  wire :mtspr_tar
  wire :mfspr_tar
  wire :mtspr_tenc
  wire :mtspr_xucr0
  wire :mtspr_ccr0
  wire :mfspr_mmucr1
  wire :SPR_addr, width: 6
  wire :iu5_vld_scin
  wire :iu5_vld_scout
  wire :iu5_ucode_scin, width: 3
  wire :iu5_ucode_scout, width: 3
  wire :iu5_2ucode_scin
  wire :iu5_2ucode_scout
  wire :iu5_fuse_nop_scin
  wire :iu5_fuse_nop_scout
  wire :iu5_error_scin, width: 3
  wire :iu5_error_scout, width: 3
  wire :iu5_btb_entry_scin
  wire :iu5_btb_entry_scout
  wire :iu5_btb_hist_scin, width: 2
  wire :iu5_btb_hist_scout, width: 2
  wire :iu5_bta_val_scin
  wire :iu5_bta_val_scout
  wire :iu5_fusion_scin, width: 20
  wire :iu5_fusion_scout, width: 20
  wire :iu5_rte_lq_scin
  wire :iu5_rte_lq_scout
  wire :iu5_rte_sq_scin
  wire :iu5_rte_sq_scout
  wire :iu5_rte_fx0_scin
  wire :iu5_rte_fx0_scout
  wire :iu5_rte_fx1_scin
  wire :iu5_rte_fx1_scout
  wire :iu5_rte_axu0_scin
  wire :iu5_rte_axu0_scout
  wire :iu5_rte_axu1_scin
  wire :iu5_rte_axu1_scout
  wire :iu5_valop_scin
  wire :iu5_valop_scout
  wire :iu5_ord_scin
  wire :iu5_ord_scout
  wire :iu5_cord_scin
  wire :iu5_cord_scout
  wire :iu5_spec_scin
  wire :iu5_spec_scout
  wire :iu5_type_fp_scin
  wire :iu5_type_fp_scout
  wire :iu5_type_ap_scin
  wire :iu5_type_ap_scout
  wire :iu5_type_spv_scin
  wire :iu5_type_spv_scout
  wire :iu5_type_st_scin
  wire :iu5_type_st_scout
  wire :iu5_async_block_scin
  wire :iu5_async_block_scout
  wire :iu5_np1_flush_scin
  wire :iu5_np1_flush_scout
  wire :iu5_core_block_scin
  wire :iu5_core_block_scout
  wire :iu5_isram_scin
  wire :iu5_isram_scout
  wire :iu5_isload_scin
  wire :iu5_isload_scout
  wire :iu5_isstore_scin
  wire :iu5_isstore_scout
  wire :iu5_instr_scin, width: 32
  wire :iu5_instr_scout, width: 32
  wire :iu5_ifar_scin, width: 20
  wire :iu5_ifar_scout, width: 20
  wire :iu5_bta_scin, width: 20
  wire :iu5_bta_scout, width: 20
  wire :iu5_ilat_scin, width: 4
  wire :iu5_ilat_scout, width: 4
  wire :iu5_t1_v_scin
  wire :iu5_t1_v_scout
  wire :iu5_t1_t_scin, width: 3
  wire :iu5_t1_t_scout, width: 3
  wire :iu5_t1_a_scin, width: 6
  wire :iu5_t1_a_scout, width: 6
  wire :iu5_t2_v_scin
  wire :iu5_t2_v_scout
  wire :iu5_t2_a_scin, width: 6
  wire :iu5_t2_a_scout, width: 6
  wire :iu5_t2_t_scin, width: 3
  wire :iu5_t2_t_scout, width: 3
  wire :iu5_t3_v_scin
  wire :iu5_t3_v_scout
  wire :iu5_t3_a_scin, width: 6
  wire :iu5_t3_a_scout, width: 6
  wire :iu5_t3_t_scin, width: 3
  wire :iu5_t3_t_scout, width: 3
  wire :iu5_s1_v_scin
  wire :iu5_s1_v_scout
  wire :iu5_s1_a_scin, width: 6
  wire :iu5_s1_a_scout, width: 6
  wire :iu5_s1_t_scin, width: 3
  wire :iu5_s1_t_scout, width: 3
  wire :iu5_s2_v_scin
  wire :iu5_s2_v_scout
  wire :iu5_s2_a_scin, width: 6
  wire :iu5_s2_a_scout, width: 6
  wire :iu5_s2_t_scin, width: 3
  wire :iu5_s2_t_scout, width: 3
  wire :iu5_s3_v_scin
  wire :iu5_s3_v_scout
  wire :iu5_s3_a_scin, width: 6
  wire :iu5_s3_a_scout, width: 6
  wire :iu5_s3_t_scin, width: 3
  wire :iu5_s3_t_scout, width: 3
  wire :iu5_br_pred_scin
  wire :iu5_br_pred_scout
  wire :iu5_bh_update_scin
  wire :iu5_bh_update_scout
  wire :iu5_bh0_hist_scin, width: 2
  wire :iu5_bh0_hist_scout, width: 2
  wire :iu5_bh1_hist_scin, width: 2
  wire :iu5_bh1_hist_scout, width: 2
  wire :iu5_bh2_hist_scin, width: 2
  wire :iu5_bh2_hist_scout, width: 2
  wire :iu5_gshare_scin, width: 18
  wire :iu5_gshare_scout, width: 18
  wire :iu5_ls_ptr_scin, width: 3
  wire :iu5_ls_ptr_scout, width: 3
  wire :iu5_match_scin
  wire :iu5_match_scout
  wire :spr_epcr_dgtmi_latch_scin
  wire :spr_epcr_dgtmi_latch_scout
  wire :spr_msrp_uclep_latch_scin
  wire :spr_msrp_uclep_latch_scout
  wire :spr_msr_pr_latch_scin
  wire :spr_msr_pr_latch_scout
  wire :spr_msr_gs_latch_scin
  wire :spr_msr_gs_latch_scout
  wire :spr_msr_ucle_latch_scin
  wire :spr_msr_ucle_latch_scout
  wire :spr_ccr2_ucode_dis_latch_scin
  wire :spr_ccr2_ucode_dis_latch_scout
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :perv_2to1_reg_din, width: 2
  wire :perv_2to1_reg_q, width: 2
  wire :perv_1to0_reg_din, width: 2
  wire :perv_1to0_reg_q, width: 2
  wire :br_dep_pt_0_0
  wire :br_dep_pt_1_1
  wire :br_dep_pt_2_2
  wire :br_dep_pt_3_3
  wire :br_dep_pt_4_4
  wire :br_dep_pt_5_5
  wire :br_dep_pt_6_6
  wire :br_dep_pt_7_7
  wire :br_dep_pt_8_8
  wire :br_dep_pt_9_9
  wire :br_dep_pt_10_10
  wire :br_dep_pt_11_11
  wire :br_dep_pt_12_12
  wire :br_dep_pt_13_13
  wire :br_dep_pt_14_14
  wire :br_dep_pt_15_15
  wire :br_dep_pt_16_16
  wire :br_dep_pt_17_17
  wire :br_dep_pt_18_18
  wire :br_dep_pt_19_19
  wire :br_dep_pt_20_20
  wire :br_dep_pt_21_21
  wire :br_dep_pt_22_22
  wire :br_dep_pt_23_23
  wire :br_dep_pt_24_24
  wire :br_dep_pt_25_25
  wire :br_dep_pt_26_26
  wire :br_dep_pt_27_27
  wire :br_dep_pt_28_28
  wire :br_dep_pt_29_29
  wire :br_dep_pt_30_30
  wire :br_dep_pt_31_31
  wire :br_dep_pt_32_32
  wire :br_dep_pt_33_33
  wire :br_dep_pt_34_34
  wire :br_dep_pt_35_35
  wire :br_dep_pt_36_36
  wire :br_dep_pt_37_37
  wire :br_dep_pt_38_38
  wire :br_dep_pt_39_39
  wire :br_dep_pt_40_40
  wire :br_dep_pt_41_41
  wire :br_dep_pt_42_42
  wire :br_dep_pt_43_43
  wire :br_dep_pt_44_44
  wire :br_dep_pt_45_45
  wire :br_dep_pt_46_46
  wire :br_dep_pt_47_47
  wire :br_dep_pt_48_48
  wire :br_dep_pt_49_49
  wire :br_dep_pt_50_50
  wire :br_dep_pt_51_51
  wire :br_dep_pt_52_52
  wire :br_dep_pt_53_53
  wire :br_dep_pt_54_54
  wire :br_dep_pt_55_55
  wire :br_dep_pt_56_56
  wire :br_dep_pt_57_57
  wire :br_dep_pt_58_58
  wire :br_dep_pt_59_59
  wire :br_dep_pt_60_60
  wire :br_dep_pt_61_61
  wire :br_dep_pt_62_62
  wire :br_dep_pt_63_63
  wire :br_dep_pt_64_64
  wire :br_dep_pt_65_65
  wire :br_dep_pt_66_66
  wire :br_dep_pt_67_67
  wire :br_dep_pt_68_68
  wire :br_dep_pt_69_69
  wire :br_dep_pt_70_70
  wire :br_dep_pt_71_71
  wire :br_dep_pt_72_72
  wire :br_dep_pt_73_73
  wire :br_dep_pt_74_74
  wire :br_dep_pt_75_75
  wire :br_dep_pt_76_76
  wire :br_dep_pt_77_77
  wire :br_dep_pt_78_78
  wire :br_dep_pt_79_79
  wire :br_dep_pt_80_80
  wire :br_dep_pt_81_81
  wire :br_dep_pt_82_82
  wire :br_dep_pt_83_83
  wire :br_dep_pt_84_84
  wire :br_dep_pt_85_85
  wire :br_dep_pt_86_86
  wire :br_dep_pt_87_87
  wire :br_dep_pt_88_88
  wire :br_dep_pt_89_89
  wire :br_dep_pt_90_90
  wire :br_dep_pt_91_91
  wire :br_dep_pt_92_92
  wire :br_dep_pt_93_93
  wire :br_dep_pt_94_94
  wire :br_dep_pt_95_95
  wire :br_dep_pt_96_96
  wire :br_dep_pt_97_97
  wire :br_dep_pt_98_98
  wire :br_dep_pt_99_99
  wire :br_dep_pt_100_100
  wire :br_dep_pt_101_101
  wire :br_dep_pt_102_102
  wire :br_dep_pt_103_103
  wire :br_dep_pt_104_104
  wire :br_dep_pt_105_105
  wire :br_dep_pt_106_106
  wire :usescr_sel_0_0
  wire :usescr_sel_1_1
  wire :updatescr_sel_0_0
  wire :updatescr_sel_1_1
  wire :instruction_decoder_pt_0_0
  wire :instruction_decoder_pt_1_1
  wire :instruction_decoder_pt_2_2
  wire :instruction_decoder_pt_3_3
  wire :instruction_decoder_pt_4_4
  wire :instruction_decoder_pt_5_5
  wire :instruction_decoder_pt_6_6
  wire :instruction_decoder_pt_7_7
  wire :instruction_decoder_pt_8_8
  wire :instruction_decoder_pt_9_9
  wire :instruction_decoder_pt_10_10
  wire :instruction_decoder_pt_11_11
  wire :instruction_decoder_pt_12_12
  wire :instruction_decoder_pt_13_13
  wire :instruction_decoder_pt_14_14
  wire :instruction_decoder_pt_15_15
  wire :instruction_decoder_pt_16_16
  wire :instruction_decoder_pt_17_17
  wire :instruction_decoder_pt_18_18
  wire :instruction_decoder_pt_19_19
  wire :instruction_decoder_pt_20_20
  wire :instruction_decoder_pt_21_21
  wire :instruction_decoder_pt_22_22
  wire :instruction_decoder_pt_23_23
  wire :instruction_decoder_pt_24_24
  wire :instruction_decoder_pt_25_25
  wire :instruction_decoder_pt_26_26
  wire :instruction_decoder_pt_27_27
  wire :instruction_decoder_pt_28_28
  wire :instruction_decoder_pt_29_29
  wire :instruction_decoder_pt_30_30
  wire :instruction_decoder_pt_31_31
  wire :instruction_decoder_pt_32_32
  wire :instruction_decoder_pt_33_33
  wire :instruction_decoder_pt_34_34
  wire :instruction_decoder_pt_35_35
  wire :instruction_decoder_pt_36_36
  wire :instruction_decoder_pt_37_37
  wire :instruction_decoder_pt_38_38
  wire :instruction_decoder_pt_39_39
  wire :instruction_decoder_pt_40_40
  wire :instruction_decoder_pt_41_41
  wire :instruction_decoder_pt_42_42
  wire :instruction_decoder_pt_43_43
  wire :instruction_decoder_pt_44_44
  wire :instruction_decoder_pt_45_45
  wire :instruction_decoder_pt_46_46
  wire :instruction_decoder_pt_47_47
  wire :instruction_decoder_pt_48_48
  wire :instruction_decoder_pt_49_49
  wire :instruction_decoder_pt_50_50
  wire :instruction_decoder_pt_51_51
  wire :instruction_decoder_pt_52_52
  wire :instruction_decoder_pt_53_53
  wire :instruction_decoder_pt_54_54
  wire :instruction_decoder_pt_55_55
  wire :instruction_decoder_pt_56_56
  wire :instruction_decoder_pt_57_57
  wire :instruction_decoder_pt_58_58
  wire :instruction_decoder_pt_59_59
  wire :instruction_decoder_pt_60_60
  wire :instruction_decoder_pt_61_61
  wire :instruction_decoder_pt_62_62
  wire :instruction_decoder_pt_63_63
  wire :instruction_decoder_pt_64_64
  wire :instruction_decoder_pt_65_65
  wire :instruction_decoder_pt_66_66
  wire :instruction_decoder_pt_67_67
  wire :instruction_decoder_pt_68_68
  wire :instruction_decoder_pt_69_69
  wire :instruction_decoder_pt_70_70
  wire :instruction_decoder_pt_71_71
  wire :instruction_decoder_pt_72_72
  wire :instruction_decoder_pt_73_73
  wire :instruction_decoder_pt_74_74
  wire :instruction_decoder_pt_75_75
  wire :instruction_decoder_pt_76_76
  wire :instruction_decoder_pt_77_77
  wire :instruction_decoder_pt_78_78
  wire :instruction_decoder_pt_79_79
  wire :instruction_decoder_pt_80_80
  wire :instruction_decoder_pt_81_81
  wire :instruction_decoder_pt_82_82
  wire :instruction_decoder_pt_83_83
  wire :instruction_decoder_pt_84_84
  wire :instruction_decoder_pt_85_85
  wire :instruction_decoder_pt_86_86
  wire :instruction_decoder_pt_87_87
  wire :instruction_decoder_pt_88_88
  wire :instruction_decoder_pt_89_89
  wire :instruction_decoder_pt_90_90
  wire :instruction_decoder_pt_91_91
  wire :instruction_decoder_pt_92_92
  wire :instruction_decoder_pt_93_93
  wire :instruction_decoder_pt_94_94
  wire :instruction_decoder_pt_95_95
  wire :instruction_decoder_pt_96_96
  wire :instruction_decoder_pt_97_97
  wire :instruction_decoder_pt_98_98
  wire :instruction_decoder_pt_99_99
  wire :instruction_decoder_pt_100_100
  wire :instruction_decoder_pt_101_101
  wire :instruction_decoder_pt_102_102
  wire :instruction_decoder_pt_103_103
  wire :instruction_decoder_pt_104_104
  wire :instruction_decoder_pt_105_105
  wire :instruction_decoder_pt_106_106
  wire :instruction_decoder_pt_107_107
  wire :instruction_decoder_pt_108_108
  wire :instruction_decoder_pt_109_109
  wire :instruction_decoder_pt_110_110
  wire :instruction_decoder_pt_111_111
  wire :instruction_decoder_pt_112_112
  wire :instruction_decoder_pt_113_113
  wire :instruction_decoder_pt_114_114
  wire :instruction_decoder_pt_115_115
  wire :instruction_decoder_pt_116_116
  wire :instruction_decoder_pt_117_117
  wire :instruction_decoder_pt_118_118
  wire :instruction_decoder_pt_119_119
  wire :instruction_decoder_pt_120_120
  wire :instruction_decoder_pt_121_121
  wire :instruction_decoder_pt_122_122
  wire :instruction_decoder_pt_123_123
  wire :instruction_decoder_pt_124_124
  wire :instruction_decoder_pt_125_125
  wire :instruction_decoder_pt_126_126
  wire :instruction_decoder_pt_127_127
  wire :instruction_decoder_pt_128_128
  wire :instruction_decoder_pt_129_129
  wire :instruction_decoder_pt_130_130
  wire :instruction_decoder_pt_131_131
  wire :instruction_decoder_pt_132_132
  wire :instruction_decoder_pt_133_133
  wire :instruction_decoder_pt_134_134
  wire :instruction_decoder_pt_135_135
  wire :instruction_decoder_pt_136_136
  wire :instruction_decoder_pt_137_137
  wire :instruction_decoder_pt_138_138
  wire :instruction_decoder_pt_139_139
  wire :instruction_decoder_pt_140_140
  wire :instruction_decoder_pt_141_141
  wire :instruction_decoder_pt_142_142
  wire :instruction_decoder_pt_143_143
  wire :instruction_decoder_pt_144_144
  wire :instruction_decoder_pt_145_145
  wire :instruction_decoder_pt_146_146
  wire :instruction_decoder_pt_147_147
  wire :instruction_decoder_pt_148_148
  wire :instruction_decoder_pt_149_149
  wire :instruction_decoder_pt_150_150
  wire :instruction_decoder_pt_151_151
  wire :instruction_decoder_pt_152_152
  wire :instruction_decoder_pt_153_153
  wire :instruction_decoder_pt_154_154
  wire :instruction_decoder_pt_155_155
  wire :instruction_decoder_pt_156_156
  wire :instruction_decoder_pt_157_157
  wire :instruction_decoder_pt_158_158
  wire :instruction_decoder_pt_159_159
  wire :instruction_decoder_pt_160_160
  wire :instruction_decoder_pt_161_161
  wire :instruction_decoder_pt_162_162
  wire :instruction_decoder_pt_163_163
  wire :instruction_decoder_pt_164_164
  wire :instruction_decoder_pt_165_165
  wire :instruction_decoder_pt_166_166
  wire :instruction_decoder_pt_167_167
  wire :instruction_decoder_pt_168_168
  wire :instruction_decoder_pt_169_169
  wire :instruction_decoder_pt_170_170
  wire :instruction_decoder_pt_171_171
  wire :instruction_decoder_pt_172_172
  wire :instruction_decoder_pt_173_173
  wire :instruction_decoder_pt_174_174
  wire :instruction_decoder_pt_175_175
  wire :instruction_decoder_pt_176_176
  wire :instruction_decoder_pt_177_177
  wire :instruction_decoder_pt_178_178
  wire :instruction_decoder_pt_179_179
  wire :instruction_decoder_pt_180_180
  wire :instruction_decoder_pt_181_181
  wire :instruction_decoder_pt_182_182
  wire :instruction_decoder_pt_183_183
  wire :instruction_decoder_pt_184_184
  wire :instruction_decoder_pt_185_185
  wire :instruction_decoder_pt_186_186
  wire :instruction_decoder_pt_187_187
  wire :instruction_decoder_pt_188_188
  wire :instruction_decoder_pt_189_189
  wire :instruction_decoder_pt_190_190
  wire :instruction_decoder_pt_191_191
  wire :instruction_decoder_pt_192_192
  wire :instruction_decoder_pt_193_193
  wire :instruction_decoder_pt_194_194
  wire :instruction_decoder_pt_195_195
  wire :instruction_decoder_pt_196_196
  wire :instruction_decoder_pt_197_197
  wire :instruction_decoder_pt_198_198
  wire :instruction_decoder_pt_199_199
  wire :instruction_decoder_pt_200_200
  wire :instruction_decoder_pt_201_201
  wire :instruction_decoder_pt_202_202
  wire :instruction_decoder_pt_203_203
  wire :instruction_decoder_pt_204_204
  wire :instruction_decoder_pt_205_205
  wire :instruction_decoder_pt_206_206
  wire :instruction_decoder_pt_207_207
  wire :instruction_decoder_pt_208_208
  wire :instruction_decoder_pt_209_209
  wire :instruction_decoder_pt_210_210
  wire :instruction_decoder_pt_211_211
  wire :instruction_decoder_pt_212_212
  wire :instruction_decoder_pt_213_213
  wire :instruction_decoder_pt_214_214
  wire :instruction_decoder_pt_215_215
  wire :instruction_decoder_pt_216_216
  wire :instruction_decoder_pt_217_217
  wire :instruction_decoder_pt_218_218
  wire :instruction_decoder_pt_219_219
  wire :instruction_decoder_pt_220_220
  wire :instruction_decoder_pt_221_221
  wire :instruction_decoder_pt_222_222
  wire :latency_0_0
  wire :latency_1_1
  wire :latency_2_2
  wire :iu5_fusion_woaxu_15_0, width: 16
  wire :iu5_fusion_woaxu_16_16
  wire :iu5_fusion_woaxu_18_17, width: 2

  instance :iu5_vld, TriRlmlatchP
  port :vdd => [:iu5_vld, :vd]
  port :gnd => [:iu5_vld, :gd]
  port :clk => [:iu5_vld, :clk]
  port :rst => [:iu5_vld, :rst]
  port :iu5_valid_act => [:iu5_vld, :act]
  port :force_t => [:iu5_vld, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_vld, :thold_b]
  port :d_mode => [:iu5_vld, :d_mode]
  port :pc_iu_sg_0 => [:iu5_vld, :sg]
  port :delay_lclkr => [:iu5_vld, :delay_lclkr]
  port :mpw1_b => [:iu5_vld, :mpw1_b]
  port :mpw2_b => [:iu5_vld, :mpw2_b]
  port :iu5_vld_scin => [:iu5_vld, :scin]
  port :iu5_vld_d => [:iu5_vld, :din]
  port [:iu5_vld, :scout] => :iu5_vld_scout
  port [:iu5_vld, :dout] => :iu5_vld_q

  instance :iu5_ucode, TriRlmregP22
  port :vdd => [:iu5_ucode, :vd]
  port :gnd => [:iu5_ucode, :gd]
  port :clk => [:iu5_ucode, :clk]
  port :rst => [:iu5_ucode, :rst]
  port :iu5_valid_act => [:iu5_ucode, :act]
  port :force_t => [:iu5_ucode, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ucode, :thold_b]
  port :d_mode => [:iu5_ucode, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ucode, :sg]
  port :delay_lclkr => [:iu5_ucode, :delay_lclkr]
  port :mpw1_b => [:iu5_ucode, :mpw1_b]
  port :mpw2_b => [:iu5_ucode, :mpw2_b]
  port :iu5_ucode_scin => [:iu5_ucode, :scin]
  port :iu5_ucode_d => [:iu5_ucode, :din]
  port [:iu5_ucode, :scout] => :iu5_ucode_scout
  port [:iu5_ucode, :dout] => :iu5_ucode_q

  instance :iu5_2ucode, TriRlmlatchP
  port :vdd => [:iu5_2ucode, :vd]
  port :gnd => [:iu5_2ucode, :gd]
  port :clk => [:iu5_2ucode, :clk]
  port :rst => [:iu5_2ucode, :rst]
  port :iu5_instr_act => [:iu5_2ucode, :act]
  port :force_t => [:iu5_2ucode, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_2ucode, :thold_b]
  port :d_mode => [:iu5_2ucode, :d_mode]
  port :pc_iu_sg_0 => [:iu5_2ucode, :sg]
  port :delay_lclkr => [:iu5_2ucode, :delay_lclkr]
  port :mpw1_b => [:iu5_2ucode, :mpw1_b]
  port :mpw2_b => [:iu5_2ucode, :mpw2_b]
  port :iu5_2ucode_scin => [:iu5_2ucode, :scin]
  port :iu5_2ucode_d => [:iu5_2ucode, :din]
  port [:iu5_2ucode, :scout] => :iu5_2ucode_scout
  port [:iu5_2ucode, :dout] => :iu5_2ucode_q

  instance :iu5_fuse_nop, TriRlmlatchP
  port :vdd => [:iu5_fuse_nop, :vd]
  port :gnd => [:iu5_fuse_nop, :gd]
  port :clk => [:iu5_fuse_nop, :clk]
  port :rst => [:iu5_fuse_nop, :rst]
  port :iu5_instr_act => [:iu5_fuse_nop, :act]
  port :force_t => [:iu5_fuse_nop, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_fuse_nop, :thold_b]
  port :d_mode => [:iu5_fuse_nop, :d_mode]
  port :pc_iu_sg_0 => [:iu5_fuse_nop, :sg]
  port :delay_lclkr => [:iu5_fuse_nop, :delay_lclkr]
  port :mpw1_b => [:iu5_fuse_nop, :mpw1_b]
  port :mpw2_b => [:iu5_fuse_nop, :mpw2_b]
  port :iu5_fuse_nop_scin => [:iu5_fuse_nop, :scin]
  port :iu5_fuse_nop_d => [:iu5_fuse_nop, :din]
  port [:iu5_fuse_nop, :scout] => :iu5_fuse_nop_scout
  port [:iu5_fuse_nop, :dout] => :iu5_fuse_nop_q

  instance :iu5_error, TriRlmregP22
  port :vdd => [:iu5_error, :vd]
  port :gnd => [:iu5_error, :gd]
  port :clk => [:iu5_error, :clk]
  port :rst => [:iu5_error, :rst]
  port :iu5_instr_act => [:iu5_error, :act]
  port :force_t => [:iu5_error, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_error, :thold_b]
  port :d_mode => [:iu5_error, :d_mode]
  port :pc_iu_sg_0 => [:iu5_error, :sg]
  port :delay_lclkr => [:iu5_error, :delay_lclkr]
  port :mpw1_b => [:iu5_error, :mpw1_b]
  port :mpw2_b => [:iu5_error, :mpw2_b]
  port :iu5_error_scin => [:iu5_error, :scin]
  port :iu5_error_d => [:iu5_error, :din]
  port [:iu5_error, :scout] => :iu5_error_scout
  port [:iu5_error, :dout] => :iu5_error_q

  instance :iu5_btb_entry, TriRlmlatchP
  port :vdd => [:iu5_btb_entry, :vd]
  port :gnd => [:iu5_btb_entry, :gd]
  port :clk => [:iu5_btb_entry, :clk]
  port :rst => [:iu5_btb_entry, :rst]
  port :iu5_instr_act => [:iu5_btb_entry, :act]
  port :force_t => [:iu5_btb_entry, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_btb_entry, :thold_b]
  port :d_mode => [:iu5_btb_entry, :d_mode]
  port :pc_iu_sg_0 => [:iu5_btb_entry, :sg]
  port :delay_lclkr => [:iu5_btb_entry, :delay_lclkr]
  port :mpw1_b => [:iu5_btb_entry, :mpw1_b]
  port :mpw2_b => [:iu5_btb_entry, :mpw2_b]
  port :iu5_btb_entry_scin => [:iu5_btb_entry, :scin]
  port :iu5_btb_entry_d => [:iu5_btb_entry, :din]
  port [:iu5_btb_entry, :scout] => :iu5_btb_entry_scout
  port [:iu5_btb_entry, :dout] => :iu5_btb_entry_q

  instance :iu5_btb_hist, TriRlmregP13
  port :vdd => [:iu5_btb_hist, :vd]
  port :gnd => [:iu5_btb_hist, :gd]
  port :clk => [:iu5_btb_hist, :clk]
  port :rst => [:iu5_btb_hist, :rst]
  port :iu5_instr_act => [:iu5_btb_hist, :act]
  port :force_t => [:iu5_btb_hist, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_btb_hist, :thold_b]
  port :d_mode => [:iu5_btb_hist, :d_mode]
  port :pc_iu_sg_0 => [:iu5_btb_hist, :sg]
  port :delay_lclkr => [:iu5_btb_hist, :delay_lclkr]
  port :mpw1_b => [:iu5_btb_hist, :mpw1_b]
  port :mpw2_b => [:iu5_btb_hist, :mpw2_b]
  port :iu5_btb_hist_scin => [:iu5_btb_hist, :scin]
  port :iu5_btb_hist_d => [:iu5_btb_hist, :din]
  port [:iu5_btb_hist, :scout] => :iu5_btb_hist_scout
  port [:iu5_btb_hist, :dout] => :iu5_btb_hist_q

  instance :iu5_bta_val, TriRlmlatchP
  port :vdd => [:iu5_bta_val, :vd]
  port :gnd => [:iu5_bta_val, :gd]
  port :clk => [:iu5_bta_val, :clk]
  port :rst => [:iu5_bta_val, :rst]
  port :iu5_instr_act => [:iu5_bta_val, :act]
  port :force_t => [:iu5_bta_val, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_bta_val, :thold_b]
  port :d_mode => [:iu5_bta_val, :d_mode]
  port :pc_iu_sg_0 => [:iu5_bta_val, :sg]
  port :delay_lclkr => [:iu5_bta_val, :delay_lclkr]
  port :mpw1_b => [:iu5_bta_val, :mpw1_b]
  port :mpw2_b => [:iu5_bta_val, :mpw2_b]
  port :iu5_bta_val_scin => [:iu5_bta_val, :scin]
  port :iu5_bta_val_d => [:iu5_bta_val, :din]
  port [:iu5_bta_val, :scout] => :iu5_bta_val_scout
  port [:iu5_bta_val, :dout] => :iu5_bta_val_q

  instance :iu5_fusion, TriRlmregP30
  port :vdd => [:iu5_fusion, :vd]
  port :gnd => [:iu5_fusion, :gd]
  port :clk => [:iu5_fusion, :clk]
  port :rst => [:iu5_fusion, :rst]
  port :iu5_instr_act => [:iu5_fusion, :act]
  port :force_t => [:iu5_fusion, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_fusion, :thold_b]
  port :d_mode => [:iu5_fusion, :d_mode]
  port :pc_iu_sg_0 => [:iu5_fusion, :sg]
  port :delay_lclkr => [:iu5_fusion, :delay_lclkr]
  port :mpw1_b => [:iu5_fusion, :mpw1_b]
  port :mpw2_b => [:iu5_fusion, :mpw2_b]
  port :iu5_fusion_scin => [:iu5_fusion, :scin]
  port :iu5_fusion_d => [:iu5_fusion, :din]
  port [:iu5_fusion, :scout] => :iu5_fusion_scout
  port [:iu5_fusion, :dout] => :iu5_fusion_q

  instance :iu5_rte_lq, TriRlmlatchP
  port :vdd => [:iu5_rte_lq, :vd]
  port :gnd => [:iu5_rte_lq, :gd]
  port :clk => [:iu5_rte_lq, :clk]
  port :rst => [:iu5_rte_lq, :rst]
  port :iu5_valid_act => [:iu5_rte_lq, :act]
  port :force_t => [:iu5_rte_lq, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_rte_lq, :thold_b]
  port :d_mode => [:iu5_rte_lq, :d_mode]
  port :pc_iu_sg_0 => [:iu5_rte_lq, :sg]
  port :delay_lclkr => [:iu5_rte_lq, :delay_lclkr]
  port :mpw1_b => [:iu5_rte_lq, :mpw1_b]
  port :mpw2_b => [:iu5_rte_lq, :mpw2_b]
  port :iu5_rte_lq_scin => [:iu5_rte_lq, :scin]
  port :iu5_rte_lq_d => [:iu5_rte_lq, :din]
  port [:iu5_rte_lq, :scout] => :iu5_rte_lq_scout
  port [:iu5_rte_lq, :dout] => :iu5_rte_lq_q

  instance :iu5_rte_sq, TriRlmlatchP
  port :vdd => [:iu5_rte_sq, :vd]
  port :gnd => [:iu5_rte_sq, :gd]
  port :clk => [:iu5_rte_sq, :clk]
  port :rst => [:iu5_rte_sq, :rst]
  port :iu5_valid_act => [:iu5_rte_sq, :act]
  port :force_t => [:iu5_rte_sq, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_rte_sq, :thold_b]
  port :d_mode => [:iu5_rte_sq, :d_mode]
  port :pc_iu_sg_0 => [:iu5_rte_sq, :sg]
  port :delay_lclkr => [:iu5_rte_sq, :delay_lclkr]
  port :mpw1_b => [:iu5_rte_sq, :mpw1_b]
  port :mpw2_b => [:iu5_rte_sq, :mpw2_b]
  port :iu5_rte_sq_scin => [:iu5_rte_sq, :scin]
  port :iu5_rte_sq_d => [:iu5_rte_sq, :din]
  port [:iu5_rte_sq, :scout] => :iu5_rte_sq_scout
  port [:iu5_rte_sq, :dout] => :iu5_rte_sq_q

  instance :iu5_rte_fx0, TriRlmlatchP
  port :vdd => [:iu5_rte_fx0, :vd]
  port :gnd => [:iu5_rte_fx0, :gd]
  port :clk => [:iu5_rte_fx0, :clk]
  port :rst => [:iu5_rte_fx0, :rst]
  port :iu5_valid_act => [:iu5_rte_fx0, :act]
  port :force_t => [:iu5_rte_fx0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_rte_fx0, :thold_b]
  port :d_mode => [:iu5_rte_fx0, :d_mode]
  port :pc_iu_sg_0 => [:iu5_rte_fx0, :sg]
  port :delay_lclkr => [:iu5_rte_fx0, :delay_lclkr]
  port :mpw1_b => [:iu5_rte_fx0, :mpw1_b]
  port :mpw2_b => [:iu5_rte_fx0, :mpw2_b]
  port :iu5_rte_fx0_scin => [:iu5_rte_fx0, :scin]
  port :iu5_rte_fx0_d => [:iu5_rte_fx0, :din]
  port [:iu5_rte_fx0, :scout] => :iu5_rte_fx0_scout
  port [:iu5_rte_fx0, :dout] => :iu5_rte_fx0_q

  instance :iu5_rte_fx1, TriRlmlatchP
  port :vdd => [:iu5_rte_fx1, :vd]
  port :gnd => [:iu5_rte_fx1, :gd]
  port :clk => [:iu5_rte_fx1, :clk]
  port :rst => [:iu5_rte_fx1, :rst]
  port :iu5_valid_act => [:iu5_rte_fx1, :act]
  port :force_t => [:iu5_rte_fx1, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_rte_fx1, :thold_b]
  port :d_mode => [:iu5_rte_fx1, :d_mode]
  port :pc_iu_sg_0 => [:iu5_rte_fx1, :sg]
  port :delay_lclkr => [:iu5_rte_fx1, :delay_lclkr]
  port :mpw1_b => [:iu5_rte_fx1, :mpw1_b]
  port :mpw2_b => [:iu5_rte_fx1, :mpw2_b]
  port :iu5_rte_fx1_scin => [:iu5_rte_fx1, :scin]
  port :iu5_rte_fx1_d => [:iu5_rte_fx1, :din]
  port [:iu5_rte_fx1, :scout] => :iu5_rte_fx1_scout
  port [:iu5_rte_fx1, :dout] => :iu5_rte_fx1_q

  instance :iu5_rte_axu0, TriRlmlatchP
  port :vdd => [:iu5_rte_axu0, :vd]
  port :gnd => [:iu5_rte_axu0, :gd]
  port :clk => [:iu5_rte_axu0, :clk]
  port :rst => [:iu5_rte_axu0, :rst]
  port :iu5_valid_act => [:iu5_rte_axu0, :act]
  port :force_t => [:iu5_rte_axu0, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_rte_axu0, :thold_b]
  port :d_mode => [:iu5_rte_axu0, :d_mode]
  port :pc_iu_sg_0 => [:iu5_rte_axu0, :sg]
  port :delay_lclkr => [:iu5_rte_axu0, :delay_lclkr]
  port :mpw1_b => [:iu5_rte_axu0, :mpw1_b]
  port :mpw2_b => [:iu5_rte_axu0, :mpw2_b]
  port :iu5_rte_axu0_scin => [:iu5_rte_axu0, :scin]
  port :iu5_rte_axu0_d => [:iu5_rte_axu0, :din]
  port [:iu5_rte_axu0, :scout] => :iu5_rte_axu0_scout
  port [:iu5_rte_axu0, :dout] => :iu5_rte_axu0_q

  instance :iu5_rte_axu1, TriRlmlatchP
  port :vdd => [:iu5_rte_axu1, :vd]
  port :gnd => [:iu5_rte_axu1, :gd]
  port :clk => [:iu5_rte_axu1, :clk]
  port :rst => [:iu5_rte_axu1, :rst]
  port :iu5_valid_act => [:iu5_rte_axu1, :act]
  port :force_t => [:iu5_rte_axu1, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_rte_axu1, :thold_b]
  port :d_mode => [:iu5_rte_axu1, :d_mode]
  port :pc_iu_sg_0 => [:iu5_rte_axu1, :sg]
  port :delay_lclkr => [:iu5_rte_axu1, :delay_lclkr]
  port :mpw1_b => [:iu5_rte_axu1, :mpw1_b]
  port :mpw2_b => [:iu5_rte_axu1, :mpw2_b]
  port :iu5_rte_axu1_scin => [:iu5_rte_axu1, :scin]
  port :iu5_rte_axu1_d => [:iu5_rte_axu1, :din]
  port [:iu5_rte_axu1, :scout] => :iu5_rte_axu1_scout
  port [:iu5_rte_axu1, :dout] => :iu5_rte_axu1_q

  instance :iu5_valop, TriRlmlatchP
  port :vdd => [:iu5_valop, :vd]
  port :gnd => [:iu5_valop, :gd]
  port :clk => [:iu5_valop, :clk]
  port :rst => [:iu5_valop, :rst]
  port :iu5_instr_act => [:iu5_valop, :act]
  port :force_t => [:iu5_valop, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_valop, :thold_b]
  port :d_mode => [:iu5_valop, :d_mode]
  port :pc_iu_sg_0 => [:iu5_valop, :sg]
  port :delay_lclkr => [:iu5_valop, :delay_lclkr]
  port :mpw1_b => [:iu5_valop, :mpw1_b]
  port :mpw2_b => [:iu5_valop, :mpw2_b]
  port :iu5_valop_scin => [:iu5_valop, :scin]
  port :iu5_valop_d => [:iu5_valop, :din]
  port [:iu5_valop, :scout] => :iu5_valop_scout
  port [:iu5_valop, :dout] => :iu5_valop_q

  instance :iu5_ord, TriRlmlatchP
  port :vdd => [:iu5_ord, :vd]
  port :gnd => [:iu5_ord, :gd]
  port :clk => [:iu5_ord, :clk]
  port :rst => [:iu5_ord, :rst]
  port :iu5_instr_act => [:iu5_ord, :act]
  port :force_t => [:iu5_ord, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ord, :thold_b]
  port :d_mode => [:iu5_ord, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ord, :sg]
  port :delay_lclkr => [:iu5_ord, :delay_lclkr]
  port :mpw1_b => [:iu5_ord, :mpw1_b]
  port :mpw2_b => [:iu5_ord, :mpw2_b]
  port :iu5_ord_scin => [:iu5_ord, :scin]
  port :iu5_ord_d => [:iu5_ord, :din]
  port [:iu5_ord, :scout] => :iu5_ord_scout
  port [:iu5_ord, :dout] => :iu5_ord_q

  instance :iu5_cord, TriRlmlatchP
  port :vdd => [:iu5_cord, :vd]
  port :gnd => [:iu5_cord, :gd]
  port :clk => [:iu5_cord, :clk]
  port :rst => [:iu5_cord, :rst]
  port :iu5_instr_act => [:iu5_cord, :act]
  port :force_t => [:iu5_cord, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_cord, :thold_b]
  port :d_mode => [:iu5_cord, :d_mode]
  port :pc_iu_sg_0 => [:iu5_cord, :sg]
  port :delay_lclkr => [:iu5_cord, :delay_lclkr]
  port :mpw1_b => [:iu5_cord, :mpw1_b]
  port :mpw2_b => [:iu5_cord, :mpw2_b]
  port :iu5_cord_scin => [:iu5_cord, :scin]
  port :iu5_cord_d => [:iu5_cord, :din]
  port [:iu5_cord, :scout] => :iu5_cord_scout
  port [:iu5_cord, :dout] => :iu5_cord_q

  instance :iu5_spec, TriRlmlatchP
  port :vdd => [:iu5_spec, :vd]
  port :gnd => [:iu5_spec, :gd]
  port :clk => [:iu5_spec, :clk]
  port :rst => [:iu5_spec, :rst]
  port :iu5_instr_act => [:iu5_spec, :act]
  port :force_t => [:iu5_spec, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_spec, :thold_b]
  port :d_mode => [:iu5_spec, :d_mode]
  port :pc_iu_sg_0 => [:iu5_spec, :sg]
  port :delay_lclkr => [:iu5_spec, :delay_lclkr]
  port :mpw1_b => [:iu5_spec, :mpw1_b]
  port :mpw2_b => [:iu5_spec, :mpw2_b]
  port :iu5_spec_scin => [:iu5_spec, :scin]
  port :iu5_spec_d => [:iu5_spec, :din]
  port [:iu5_spec, :scout] => :iu5_spec_scout
  port [:iu5_spec, :dout] => :iu5_spec_q

  instance :iu5_type_fp, TriRlmlatchP
  port :vdd => [:iu5_type_fp, :vd]
  port :gnd => [:iu5_type_fp, :gd]
  port :clk => [:iu5_type_fp, :clk]
  port :rst => [:iu5_type_fp, :rst]
  port :iu5_instr_act => [:iu5_type_fp, :act]
  port :force_t => [:iu5_type_fp, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_type_fp, :thold_b]
  port :d_mode => [:iu5_type_fp, :d_mode]
  port :pc_iu_sg_0 => [:iu5_type_fp, :sg]
  port :delay_lclkr => [:iu5_type_fp, :delay_lclkr]
  port :mpw1_b => [:iu5_type_fp, :mpw1_b]
  port :mpw2_b => [:iu5_type_fp, :mpw2_b]
  port :iu5_type_fp_scin => [:iu5_type_fp, :scin]
  port :iu5_type_fp_d => [:iu5_type_fp, :din]
  port [:iu5_type_fp, :scout] => :iu5_type_fp_scout
  port [:iu5_type_fp, :dout] => :iu5_type_fp_q

  instance :iu5_type_ap, TriRlmlatchP
  port :vdd => [:iu5_type_ap, :vd]
  port :gnd => [:iu5_type_ap, :gd]
  port :clk => [:iu5_type_ap, :clk]
  port :rst => [:iu5_type_ap, :rst]
  port :iu5_instr_act => [:iu5_type_ap, :act]
  port :force_t => [:iu5_type_ap, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_type_ap, :thold_b]
  port :d_mode => [:iu5_type_ap, :d_mode]
  port :pc_iu_sg_0 => [:iu5_type_ap, :sg]
  port :delay_lclkr => [:iu5_type_ap, :delay_lclkr]
  port :mpw1_b => [:iu5_type_ap, :mpw1_b]
  port :mpw2_b => [:iu5_type_ap, :mpw2_b]
  port :iu5_type_ap_scin => [:iu5_type_ap, :scin]
  port :iu5_type_ap_d => [:iu5_type_ap, :din]
  port [:iu5_type_ap, :scout] => :iu5_type_ap_scout
  port [:iu5_type_ap, :dout] => :iu5_type_ap_q

  instance :iu5_type_spv, TriRlmlatchP
  port :vdd => [:iu5_type_spv, :vd]
  port :gnd => [:iu5_type_spv, :gd]
  port :clk => [:iu5_type_spv, :clk]
  port :rst => [:iu5_type_spv, :rst]
  port :iu5_instr_act => [:iu5_type_spv, :act]
  port :force_t => [:iu5_type_spv, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_type_spv, :thold_b]
  port :d_mode => [:iu5_type_spv, :d_mode]
  port :pc_iu_sg_0 => [:iu5_type_spv, :sg]
  port :delay_lclkr => [:iu5_type_spv, :delay_lclkr]
  port :mpw1_b => [:iu5_type_spv, :mpw1_b]
  port :mpw2_b => [:iu5_type_spv, :mpw2_b]
  port :iu5_type_spv_scin => [:iu5_type_spv, :scin]
  port :iu5_type_spv_d => [:iu5_type_spv, :din]
  port [:iu5_type_spv, :scout] => :iu5_type_spv_scout
  port [:iu5_type_spv, :dout] => :iu5_type_spv_q

  instance :iu5_type_st, TriRlmlatchP
  port :vdd => [:iu5_type_st, :vd]
  port :gnd => [:iu5_type_st, :gd]
  port :clk => [:iu5_type_st, :clk]
  port :rst => [:iu5_type_st, :rst]
  port :iu5_instr_act => [:iu5_type_st, :act]
  port :force_t => [:iu5_type_st, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_type_st, :thold_b]
  port :d_mode => [:iu5_type_st, :d_mode]
  port :pc_iu_sg_0 => [:iu5_type_st, :sg]
  port :delay_lclkr => [:iu5_type_st, :delay_lclkr]
  port :mpw1_b => [:iu5_type_st, :mpw1_b]
  port :mpw2_b => [:iu5_type_st, :mpw2_b]
  port :iu5_type_st_scin => [:iu5_type_st, :scin]
  port :iu5_type_st_d => [:iu5_type_st, :din]
  port [:iu5_type_st, :scout] => :iu5_type_st_scout
  port [:iu5_type_st, :dout] => :iu5_type_st_q

  instance :iu5_async_block, TriRlmlatchP
  port :vdd => [:iu5_async_block, :vd]
  port :gnd => [:iu5_async_block, :gd]
  port :clk => [:iu5_async_block, :clk]
  port :rst => [:iu5_async_block, :rst]
  port :iu5_instr_act => [:iu5_async_block, :act]
  port :force_t => [:iu5_async_block, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_async_block, :thold_b]
  port :d_mode => [:iu5_async_block, :d_mode]
  port :pc_iu_sg_0 => [:iu5_async_block, :sg]
  port :delay_lclkr => [:iu5_async_block, :delay_lclkr]
  port :mpw1_b => [:iu5_async_block, :mpw1_b]
  port :mpw2_b => [:iu5_async_block, :mpw2_b]
  port :iu5_async_block_scin => [:iu5_async_block, :scin]
  port :iu5_async_block_d => [:iu5_async_block, :din]
  port [:iu5_async_block, :scout] => :iu5_async_block_scout
  port [:iu5_async_block, :dout] => :iu5_async_block_q

  instance :iu5_np1_flush, TriRlmlatchP
  port :vdd => [:iu5_np1_flush, :vd]
  port :gnd => [:iu5_np1_flush, :gd]
  port :clk => [:iu5_np1_flush, :clk]
  port :rst => [:iu5_np1_flush, :rst]
  port :iu5_instr_act => [:iu5_np1_flush, :act]
  port :force_t => [:iu5_np1_flush, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_np1_flush, :thold_b]
  port :d_mode => [:iu5_np1_flush, :d_mode]
  port :pc_iu_sg_0 => [:iu5_np1_flush, :sg]
  port :delay_lclkr => [:iu5_np1_flush, :delay_lclkr]
  port :mpw1_b => [:iu5_np1_flush, :mpw1_b]
  port :mpw2_b => [:iu5_np1_flush, :mpw2_b]
  port :iu5_np1_flush_scin => [:iu5_np1_flush, :scin]
  port :iu5_np1_flush_d => [:iu5_np1_flush, :din]
  port [:iu5_np1_flush, :scout] => :iu5_np1_flush_scout
  port [:iu5_np1_flush, :dout] => :iu5_np1_flush_q

  instance :iu5_core_block, TriRlmlatchP
  port :vdd => [:iu5_core_block, :vd]
  port :gnd => [:iu5_core_block, :gd]
  port :clk => [:iu5_core_block, :clk]
  port :rst => [:iu5_core_block, :rst]
  port :iu5_valid_act => [:iu5_core_block, :act]
  port :force_t => [:iu5_core_block, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_core_block, :thold_b]
  port :d_mode => [:iu5_core_block, :d_mode]
  port :pc_iu_sg_0 => [:iu5_core_block, :sg]
  port :delay_lclkr => [:iu5_core_block, :delay_lclkr]
  port :mpw1_b => [:iu5_core_block, :mpw1_b]
  port :mpw2_b => [:iu5_core_block, :mpw2_b]
  port :iu5_core_block_scin => [:iu5_core_block, :scin]
  port :iu5_core_block_d => [:iu5_core_block, :din]
  port [:iu5_core_block, :scout] => :iu5_core_block_scout
  port [:iu5_core_block, :dout] => :iu5_core_block_q

  instance :iu5_isram, TriRlmlatchP
  port :vdd => [:iu5_isram, :vd]
  port :gnd => [:iu5_isram, :gd]
  port :clk => [:iu5_isram, :clk]
  port :rst => [:iu5_isram, :rst]
  port :iu5_instr_act => [:iu5_isram, :act]
  port :force_t => [:iu5_isram, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_isram, :thold_b]
  port :d_mode => [:iu5_isram, :d_mode]
  port :pc_iu_sg_0 => [:iu5_isram, :sg]
  port :delay_lclkr => [:iu5_isram, :delay_lclkr]
  port :mpw1_b => [:iu5_isram, :mpw1_b]
  port :mpw2_b => [:iu5_isram, :mpw2_b]
  port :iu5_isram_scin => [:iu5_isram, :scin]
  port :iu5_isram_d => [:iu5_isram, :din]
  port [:iu5_isram, :scout] => :iu5_isram_scout
  port [:iu5_isram, :dout] => :iu5_isram_q

  instance :iu5_isload, TriRlmlatchP
  port :vdd => [:iu5_isload, :vd]
  port :gnd => [:iu5_isload, :gd]
  port :clk => [:iu5_isload, :clk]
  port :rst => [:iu5_isload, :rst]
  port :iu5_valid_act => [:iu5_isload, :act]
  port :force_t => [:iu5_isload, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_isload, :thold_b]
  port :d_mode => [:iu5_isload, :d_mode]
  port :pc_iu_sg_0 => [:iu5_isload, :sg]
  port :delay_lclkr => [:iu5_isload, :delay_lclkr]
  port :mpw1_b => [:iu5_isload, :mpw1_b]
  port :mpw2_b => [:iu5_isload, :mpw2_b]
  port :iu5_isload_scin => [:iu5_isload, :scin]
  port :iu5_isload_d => [:iu5_isload, :din]
  port [:iu5_isload, :scout] => :iu5_isload_scout
  port [:iu5_isload, :dout] => :iu5_isload_q

  instance :iu5_isstore, TriRlmlatchP
  port :vdd => [:iu5_isstore, :vd]
  port :gnd => [:iu5_isstore, :gd]
  port :clk => [:iu5_isstore, :clk]
  port :rst => [:iu5_isstore, :rst]
  port :iu5_valid_act => [:iu5_isstore, :act]
  port :force_t => [:iu5_isstore, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_isstore, :thold_b]
  port :d_mode => [:iu5_isstore, :d_mode]
  port :pc_iu_sg_0 => [:iu5_isstore, :sg]
  port :delay_lclkr => [:iu5_isstore, :delay_lclkr]
  port :mpw1_b => [:iu5_isstore, :mpw1_b]
  port :mpw2_b => [:iu5_isstore, :mpw2_b]
  port :iu5_isstore_scin => [:iu5_isstore, :scin]
  port :iu5_isstore_d => [:iu5_isstore, :din]
  port [:iu5_isstore, :scout] => :iu5_isstore_scout
  port [:iu5_isstore, :dout] => :iu5_isstore_q

  instance :iu5_instr, TriRlmregP26
  port :vdd => [:iu5_instr, :vd]
  port :gnd => [:iu5_instr, :gd]
  port :clk => [:iu5_instr, :clk]
  port :rst => [:iu5_instr, :rst]
  port :iu5_instr_act => [:iu5_instr, :act]
  port :force_t => [:iu5_instr, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_instr, :thold_b]
  port :d_mode => [:iu5_instr, :d_mode]
  port :pc_iu_sg_0 => [:iu5_instr, :sg]
  port :delay_lclkr => [:iu5_instr, :delay_lclkr]
  port :mpw1_b => [:iu5_instr, :mpw1_b]
  port :mpw2_b => [:iu5_instr, :mpw2_b]
  port :iu5_instr_scin => [:iu5_instr, :scin]
  port :iu5_instr_d => [:iu5_instr, :din]
  port [:iu5_instr, :scout] => :iu5_instr_scout
  port [:iu5_instr, :dout] => :iu5_instr_q

  instance :iu5_ifar, TriRlmregP30
  port :vdd => [:iu5_ifar, :vd]
  port :gnd => [:iu5_ifar, :gd]
  port :clk => [:iu5_ifar, :clk]
  port :rst => [:iu5_ifar, :rst]
  port :iu5_instr_act => [:iu5_ifar, :act]
  port :force_t => [:iu5_ifar, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ifar, :thold_b]
  port :d_mode => [:iu5_ifar, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ifar, :sg]
  port :delay_lclkr => [:iu5_ifar, :delay_lclkr]
  port :mpw1_b => [:iu5_ifar, :mpw1_b]
  port :mpw2_b => [:iu5_ifar, :mpw2_b]
  port :iu5_ifar_scin => [:iu5_ifar, :scin]
  port :iu5_ifar_d => [:iu5_ifar, :din]
  port [:iu5_ifar, :scout] => :iu5_ifar_scout
  port [:iu5_ifar, :dout] => :iu5_ifar_q

  instance :iu5_bta, TriRlmregP30
  port :vdd => [:iu5_bta, :vd]
  port :gnd => [:iu5_bta, :gd]
  port :clk => [:iu5_bta, :clk]
  port :rst => [:iu5_bta, :rst]
  port :iu5_instr_act => [:iu5_bta, :act]
  port :force_t => [:iu5_bta, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_bta, :thold_b]
  port :d_mode => [:iu5_bta, :d_mode]
  port :pc_iu_sg_0 => [:iu5_bta, :sg]
  port :delay_lclkr => [:iu5_bta, :delay_lclkr]
  port :mpw1_b => [:iu5_bta, :mpw1_b]
  port :mpw2_b => [:iu5_bta, :mpw2_b]
  port :iu5_bta_scin => [:iu5_bta, :scin]
  port :iu5_bta_d => [:iu5_bta, :din]
  port [:iu5_bta, :scout] => :iu5_bta_scout
  port [:iu5_bta, :dout] => :iu5_bta_q

  instance :iu5_ilat, TriRlmregP14
  port :vdd => [:iu5_ilat, :vd]
  port :gnd => [:iu5_ilat, :gd]
  port :clk => [:iu5_ilat, :clk]
  port :rst => [:iu5_ilat, :rst]
  port :iu5_instr_act => [:iu5_ilat, :act]
  port :force_t => [:iu5_ilat, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ilat, :thold_b]
  port :d_mode => [:iu5_ilat, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ilat, :sg]
  port :delay_lclkr => [:iu5_ilat, :delay_lclkr]
  port :mpw1_b => [:iu5_ilat, :mpw1_b]
  port :mpw2_b => [:iu5_ilat, :mpw2_b]
  port :iu5_ilat_scin => [:iu5_ilat, :scin]
  port :iu5_ilat_d => [:iu5_ilat, :din]
  port [:iu5_ilat, :scout] => :iu5_ilat_scout
  port [:iu5_ilat, :dout] => :iu5_ilat_q

  instance :iu5_t1_v, TriRlmlatchP
  port :vdd => [:iu5_t1_v, :vd]
  port :gnd => [:iu5_t1_v, :gd]
  port :clk => [:iu5_t1_v, :clk]
  port :rst => [:iu5_t1_v, :rst]
  port :iu5_valid_act => [:iu5_t1_v, :act]
  port :force_t => [:iu5_t1_v, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_t1_v, :thold_b]
  port :d_mode => [:iu5_t1_v, :d_mode]
  port :pc_iu_sg_0 => [:iu5_t1_v, :sg]
  port :delay_lclkr => [:iu5_t1_v, :delay_lclkr]
  port :mpw1_b => [:iu5_t1_v, :mpw1_b]
  port :mpw2_b => [:iu5_t1_v, :mpw2_b]
  port :iu5_t1_v_scin => [:iu5_t1_v, :scin]
  port :iu5_t1_v_d => [:iu5_t1_v, :din]
  port [:iu5_t1_v, :scout] => :iu5_t1_v_scout
  port [:iu5_t1_v, :dout] => :iu5_t1_v_q

  instance :iu5_t1_t, TriRlmregP22
  port :vdd => [:iu5_t1_t, :vd]
  port :gnd => [:iu5_t1_t, :gd]
  port :clk => [:iu5_t1_t, :clk]
  port :rst => [:iu5_t1_t, :rst]
  port :iu5_instr_act => [:iu5_t1_t, :act]
  port :force_t => [:iu5_t1_t, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_t1_t, :thold_b]
  port :d_mode => [:iu5_t1_t, :d_mode]
  port :pc_iu_sg_0 => [:iu5_t1_t, :sg]
  port :delay_lclkr => [:iu5_t1_t, :delay_lclkr]
  port :mpw1_b => [:iu5_t1_t, :mpw1_b]
  port :mpw2_b => [:iu5_t1_t, :mpw2_b]
  port :iu5_t1_t_scin => [:iu5_t1_t, :scin]
  port :iu5_t1_t_d => [:iu5_t1_t, :din]
  port [:iu5_t1_t, :scout] => :iu5_t1_t_scout
  port [:iu5_t1_t, :dout] => :iu5_t1_t_q

  instance :iu5_t1_a, TriRlmregP3
  port :vdd => [:iu5_t1_a, :vd]
  port :gnd => [:iu5_t1_a, :gd]
  port :clk => [:iu5_t1_a, :clk]
  port :rst => [:iu5_t1_a, :rst]
  port :iu5_instr_act => [:iu5_t1_a, :act]
  port :force_t => [:iu5_t1_a, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_t1_a, :thold_b]
  port :d_mode => [:iu5_t1_a, :d_mode]
  port :pc_iu_sg_0 => [:iu5_t1_a, :sg]
  port :delay_lclkr => [:iu5_t1_a, :delay_lclkr]
  port :mpw1_b => [:iu5_t1_a, :mpw1_b]
  port :mpw2_b => [:iu5_t1_a, :mpw2_b]
  port :iu5_t1_a_scin => [:iu5_t1_a, :scin]
  port :iu5_t1_a_d => [:iu5_t1_a, :din]
  port [:iu5_t1_a, :scout] => :iu5_t1_a_scout
  port [:iu5_t1_a, :dout] => :iu5_t1_a_q

  instance :iu5_t2_v, TriRlmlatchP
  port :vdd => [:iu5_t2_v, :vd]
  port :gnd => [:iu5_t2_v, :gd]
  port :clk => [:iu5_t2_v, :clk]
  port :rst => [:iu5_t2_v, :rst]
  port :iu5_valid_act => [:iu5_t2_v, :act]
  port :force_t => [:iu5_t2_v, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_t2_v, :thold_b]
  port :d_mode => [:iu5_t2_v, :d_mode]
  port :pc_iu_sg_0 => [:iu5_t2_v, :sg]
  port :delay_lclkr => [:iu5_t2_v, :delay_lclkr]
  port :mpw1_b => [:iu5_t2_v, :mpw1_b]
  port :mpw2_b => [:iu5_t2_v, :mpw2_b]
  port :iu5_t2_v_scin => [:iu5_t2_v, :scin]
  port :iu5_t2_v_d => [:iu5_t2_v, :din]
  port [:iu5_t2_v, :scout] => :iu5_t2_v_scout
  port [:iu5_t2_v, :dout] => :iu5_t2_v_q

  instance :iu5_t2_a, TriRlmregP3
  port :vdd => [:iu5_t2_a, :vd]
  port :gnd => [:iu5_t2_a, :gd]
  port :clk => [:iu5_t2_a, :clk]
  port :rst => [:iu5_t2_a, :rst]
  port :iu5_instr_act => [:iu5_t2_a, :act]
  port :force_t => [:iu5_t2_a, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_t2_a, :thold_b]
  port :d_mode => [:iu5_t2_a, :d_mode]
  port :pc_iu_sg_0 => [:iu5_t2_a, :sg]
  port :delay_lclkr => [:iu5_t2_a, :delay_lclkr]
  port :mpw1_b => [:iu5_t2_a, :mpw1_b]
  port :mpw2_b => [:iu5_t2_a, :mpw2_b]
  port :iu5_t2_a_scin => [:iu5_t2_a, :scin]
  port :iu5_t2_a_d => [:iu5_t2_a, :din]
  port [:iu5_t2_a, :scout] => :iu5_t2_a_scout
  port [:iu5_t2_a, :dout] => :iu5_t2_a_q

  instance :iu5_t2_t, TriRlmregP22
  port :vdd => [:iu5_t2_t, :vd]
  port :gnd => [:iu5_t2_t, :gd]
  port :clk => [:iu5_t2_t, :clk]
  port :rst => [:iu5_t2_t, :rst]
  port :iu5_instr_act => [:iu5_t2_t, :act]
  port :force_t => [:iu5_t2_t, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_t2_t, :thold_b]
  port :d_mode => [:iu5_t2_t, :d_mode]
  port :pc_iu_sg_0 => [:iu5_t2_t, :sg]
  port :delay_lclkr => [:iu5_t2_t, :delay_lclkr]
  port :mpw1_b => [:iu5_t2_t, :mpw1_b]
  port :mpw2_b => [:iu5_t2_t, :mpw2_b]
  port :iu5_t2_t_scin => [:iu5_t2_t, :scin]
  port :iu5_t2_t_d => [:iu5_t2_t, :din]
  port [:iu5_t2_t, :scout] => :iu5_t2_t_scout
  port [:iu5_t2_t, :dout] => :iu5_t2_t_q

  instance :iu5_t3_v, TriRlmlatchP
  port :vdd => [:iu5_t3_v, :vd]
  port :gnd => [:iu5_t3_v, :gd]
  port :clk => [:iu5_t3_v, :clk]
  port :rst => [:iu5_t3_v, :rst]
  port :iu5_valid_act => [:iu5_t3_v, :act]
  port :force_t => [:iu5_t3_v, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_t3_v, :thold_b]
  port :d_mode => [:iu5_t3_v, :d_mode]
  port :pc_iu_sg_0 => [:iu5_t3_v, :sg]
  port :delay_lclkr => [:iu5_t3_v, :delay_lclkr]
  port :mpw1_b => [:iu5_t3_v, :mpw1_b]
  port :mpw2_b => [:iu5_t3_v, :mpw2_b]
  port :iu5_t3_v_scin => [:iu5_t3_v, :scin]
  port :iu5_t3_v_d => [:iu5_t3_v, :din]
  port [:iu5_t3_v, :scout] => :iu5_t3_v_scout
  port [:iu5_t3_v, :dout] => :iu5_t3_v_q

  instance :iu5_t3_a, TriRlmregP3
  port :vdd => [:iu5_t3_a, :vd]
  port :gnd => [:iu5_t3_a, :gd]
  port :clk => [:iu5_t3_a, :clk]
  port :rst => [:iu5_t3_a, :rst]
  port :iu5_instr_act => [:iu5_t3_a, :act]
  port :force_t => [:iu5_t3_a, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_t3_a, :thold_b]
  port :d_mode => [:iu5_t3_a, :d_mode]
  port :pc_iu_sg_0 => [:iu5_t3_a, :sg]
  port :delay_lclkr => [:iu5_t3_a, :delay_lclkr]
  port :mpw1_b => [:iu5_t3_a, :mpw1_b]
  port :mpw2_b => [:iu5_t3_a, :mpw2_b]
  port :iu5_t3_a_scin => [:iu5_t3_a, :scin]
  port :iu5_t3_a_d => [:iu5_t3_a, :din]
  port [:iu5_t3_a, :scout] => :iu5_t3_a_scout
  port [:iu5_t3_a, :dout] => :iu5_t3_a_q

  instance :iu5_t3_t, TriRlmregP22
  port :vdd => [:iu5_t3_t, :vd]
  port :gnd => [:iu5_t3_t, :gd]
  port :clk => [:iu5_t3_t, :clk]
  port :rst => [:iu5_t3_t, :rst]
  port :iu5_instr_act => [:iu5_t3_t, :act]
  port :force_t => [:iu5_t3_t, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_t3_t, :thold_b]
  port :d_mode => [:iu5_t3_t, :d_mode]
  port :pc_iu_sg_0 => [:iu5_t3_t, :sg]
  port :delay_lclkr => [:iu5_t3_t, :delay_lclkr]
  port :mpw1_b => [:iu5_t3_t, :mpw1_b]
  port :mpw2_b => [:iu5_t3_t, :mpw2_b]
  port :iu5_t3_t_scin => [:iu5_t3_t, :scin]
  port :iu5_t3_t_d => [:iu5_t3_t, :din]
  port [:iu5_t3_t, :scout] => :iu5_t3_t_scout
  port [:iu5_t3_t, :dout] => :iu5_t3_t_q

  instance :iu5_s1_v, TriRlmlatchP
  port :vdd => [:iu5_s1_v, :vd]
  port :gnd => [:iu5_s1_v, :gd]
  port :clk => [:iu5_s1_v, :clk]
  port :rst => [:iu5_s1_v, :rst]
  port :iu5_instr_act => [:iu5_s1_v, :act]
  port :force_t => [:iu5_s1_v, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_s1_v, :thold_b]
  port :d_mode => [:iu5_s1_v, :d_mode]
  port :pc_iu_sg_0 => [:iu5_s1_v, :sg]
  port :delay_lclkr => [:iu5_s1_v, :delay_lclkr]
  port :mpw1_b => [:iu5_s1_v, :mpw1_b]
  port :mpw2_b => [:iu5_s1_v, :mpw2_b]
  port :iu5_s1_v_scin => [:iu5_s1_v, :scin]
  port :iu5_s1_v_d => [:iu5_s1_v, :din]
  port [:iu5_s1_v, :scout] => :iu5_s1_v_scout
  port [:iu5_s1_v, :dout] => :iu5_s1_v_q

  instance :iu5_s1_a, TriRlmregP3
  port :vdd => [:iu5_s1_a, :vd]
  port :gnd => [:iu5_s1_a, :gd]
  port :clk => [:iu5_s1_a, :clk]
  port :rst => [:iu5_s1_a, :rst]
  port :iu5_instr_act => [:iu5_s1_a, :act]
  port :force_t => [:iu5_s1_a, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_s1_a, :thold_b]
  port :d_mode => [:iu5_s1_a, :d_mode]
  port :pc_iu_sg_0 => [:iu5_s1_a, :sg]
  port :delay_lclkr => [:iu5_s1_a, :delay_lclkr]
  port :mpw1_b => [:iu5_s1_a, :mpw1_b]
  port :mpw2_b => [:iu5_s1_a, :mpw2_b]
  port :iu5_s1_a_scin => [:iu5_s1_a, :scin]
  port :iu5_s1_a_d => [:iu5_s1_a, :din]
  port [:iu5_s1_a, :scout] => :iu5_s1_a_scout
  port [:iu5_s1_a, :dout] => :iu5_s1_a_q

  instance :iu5_s1_t, TriRlmregP22
  port :vdd => [:iu5_s1_t, :vd]
  port :gnd => [:iu5_s1_t, :gd]
  port :clk => [:iu5_s1_t, :clk]
  port :rst => [:iu5_s1_t, :rst]
  port :iu5_instr_act => [:iu5_s1_t, :act]
  port :force_t => [:iu5_s1_t, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_s1_t, :thold_b]
  port :d_mode => [:iu5_s1_t, :d_mode]
  port :pc_iu_sg_0 => [:iu5_s1_t, :sg]
  port :delay_lclkr => [:iu5_s1_t, :delay_lclkr]
  port :mpw1_b => [:iu5_s1_t, :mpw1_b]
  port :mpw2_b => [:iu5_s1_t, :mpw2_b]
  port :iu5_s1_t_scin => [:iu5_s1_t, :scin]
  port :iu5_s1_t_d => [:iu5_s1_t, :din]
  port [:iu5_s1_t, :scout] => :iu5_s1_t_scout
  port [:iu5_s1_t, :dout] => :iu5_s1_t_q

  instance :iu5_s2_v, TriRlmlatchP
  port :vdd => [:iu5_s2_v, :vd]
  port :gnd => [:iu5_s2_v, :gd]
  port :clk => [:iu5_s2_v, :clk]
  port :rst => [:iu5_s2_v, :rst]
  port :iu5_instr_act => [:iu5_s2_v, :act]
  port :force_t => [:iu5_s2_v, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_s2_v, :thold_b]
  port :d_mode => [:iu5_s2_v, :d_mode]
  port :pc_iu_sg_0 => [:iu5_s2_v, :sg]
  port :delay_lclkr => [:iu5_s2_v, :delay_lclkr]
  port :mpw1_b => [:iu5_s2_v, :mpw1_b]
  port :mpw2_b => [:iu5_s2_v, :mpw2_b]
  port :iu5_s2_v_scin => [:iu5_s2_v, :scin]
  port :iu5_s2_v_d => [:iu5_s2_v, :din]
  port [:iu5_s2_v, :scout] => :iu5_s2_v_scout
  port [:iu5_s2_v, :dout] => :iu5_s2_v_q

  instance :iu5_s2_a, TriRlmregP3
  port :vdd => [:iu5_s2_a, :vd]
  port :gnd => [:iu5_s2_a, :gd]
  port :clk => [:iu5_s2_a, :clk]
  port :rst => [:iu5_s2_a, :rst]
  port :iu5_instr_act => [:iu5_s2_a, :act]
  port :force_t => [:iu5_s2_a, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_s2_a, :thold_b]
  port :d_mode => [:iu5_s2_a, :d_mode]
  port :pc_iu_sg_0 => [:iu5_s2_a, :sg]
  port :delay_lclkr => [:iu5_s2_a, :delay_lclkr]
  port :mpw1_b => [:iu5_s2_a, :mpw1_b]
  port :mpw2_b => [:iu5_s2_a, :mpw2_b]
  port :iu5_s2_a_scin => [:iu5_s2_a, :scin]
  port :iu5_s2_a_d => [:iu5_s2_a, :din]
  port [:iu5_s2_a, :scout] => :iu5_s2_a_scout
  port [:iu5_s2_a, :dout] => :iu5_s2_a_q

  instance :iu5_s2_t, TriRlmregP22
  port :vdd => [:iu5_s2_t, :vd]
  port :gnd => [:iu5_s2_t, :gd]
  port :clk => [:iu5_s2_t, :clk]
  port :rst => [:iu5_s2_t, :rst]
  port :iu5_instr_act => [:iu5_s2_t, :act]
  port :force_t => [:iu5_s2_t, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_s2_t, :thold_b]
  port :d_mode => [:iu5_s2_t, :d_mode]
  port :pc_iu_sg_0 => [:iu5_s2_t, :sg]
  port :delay_lclkr => [:iu5_s2_t, :delay_lclkr]
  port :mpw1_b => [:iu5_s2_t, :mpw1_b]
  port :mpw2_b => [:iu5_s2_t, :mpw2_b]
  port :iu5_s2_t_scin => [:iu5_s2_t, :scin]
  port :iu5_s2_t_d => [:iu5_s2_t, :din]
  port [:iu5_s2_t, :scout] => :iu5_s2_t_scout
  port [:iu5_s2_t, :dout] => :iu5_s2_t_q

  instance :iu5_s3_v, TriRlmlatchP
  port :vdd => [:iu5_s3_v, :vd]
  port :gnd => [:iu5_s3_v, :gd]
  port :clk => [:iu5_s3_v, :clk]
  port :rst => [:iu5_s3_v, :rst]
  port :iu5_instr_act => [:iu5_s3_v, :act]
  port :force_t => [:iu5_s3_v, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_s3_v, :thold_b]
  port :d_mode => [:iu5_s3_v, :d_mode]
  port :pc_iu_sg_0 => [:iu5_s3_v, :sg]
  port :delay_lclkr => [:iu5_s3_v, :delay_lclkr]
  port :mpw1_b => [:iu5_s3_v, :mpw1_b]
  port :mpw2_b => [:iu5_s3_v, :mpw2_b]
  port :iu5_s3_v_scin => [:iu5_s3_v, :scin]
  port :iu5_s3_v_d => [:iu5_s3_v, :din]
  port [:iu5_s3_v, :scout] => :iu5_s3_v_scout
  port [:iu5_s3_v, :dout] => :iu5_s3_v_q

  instance :iu5_s3_a, TriRlmregP3
  port :vdd => [:iu5_s3_a, :vd]
  port :gnd => [:iu5_s3_a, :gd]
  port :clk => [:iu5_s3_a, :clk]
  port :rst => [:iu5_s3_a, :rst]
  port :iu5_instr_act => [:iu5_s3_a, :act]
  port :force_t => [:iu5_s3_a, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_s3_a, :thold_b]
  port :d_mode => [:iu5_s3_a, :d_mode]
  port :pc_iu_sg_0 => [:iu5_s3_a, :sg]
  port :delay_lclkr => [:iu5_s3_a, :delay_lclkr]
  port :mpw1_b => [:iu5_s3_a, :mpw1_b]
  port :mpw2_b => [:iu5_s3_a, :mpw2_b]
  port :iu5_s3_a_scin => [:iu5_s3_a, :scin]
  port :iu5_s3_a_d => [:iu5_s3_a, :din]
  port [:iu5_s3_a, :scout] => :iu5_s3_a_scout
  port [:iu5_s3_a, :dout] => :iu5_s3_a_q

  instance :iu5_s3_t, TriRlmregP22
  port :vdd => [:iu5_s3_t, :vd]
  port :gnd => [:iu5_s3_t, :gd]
  port :clk => [:iu5_s3_t, :clk]
  port :rst => [:iu5_s3_t, :rst]
  port :iu5_instr_act => [:iu5_s3_t, :act]
  port :force_t => [:iu5_s3_t, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_s3_t, :thold_b]
  port :d_mode => [:iu5_s3_t, :d_mode]
  port :pc_iu_sg_0 => [:iu5_s3_t, :sg]
  port :delay_lclkr => [:iu5_s3_t, :delay_lclkr]
  port :mpw1_b => [:iu5_s3_t, :mpw1_b]
  port :mpw2_b => [:iu5_s3_t, :mpw2_b]
  port :iu5_s3_t_scin => [:iu5_s3_t, :scin]
  port :iu5_s3_t_d => [:iu5_s3_t, :din]
  port [:iu5_s3_t, :scout] => :iu5_s3_t_scout
  port [:iu5_s3_t, :dout] => :iu5_s3_t_q

  instance :iu5_br_pred, TriRlmlatchP
  port :vdd => [:iu5_br_pred, :vd]
  port :gnd => [:iu5_br_pred, :gd]
  port :clk => [:iu5_br_pred, :clk]
  port :rst => [:iu5_br_pred, :rst]
  port :iu5_instr_act => [:iu5_br_pred, :act]
  port :force_t => [:iu5_br_pred, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_br_pred, :thold_b]
  port :d_mode => [:iu5_br_pred, :d_mode]
  port :pc_iu_sg_0 => [:iu5_br_pred, :sg]
  port :delay_lclkr => [:iu5_br_pred, :delay_lclkr]
  port :mpw1_b => [:iu5_br_pred, :mpw1_b]
  port :mpw2_b => [:iu5_br_pred, :mpw2_b]
  port :iu5_br_pred_scin => [:iu5_br_pred, :scin]
  port :iu5_br_pred_d => [:iu5_br_pred, :din]
  port [:iu5_br_pred, :scout] => :iu5_br_pred_scout
  port [:iu5_br_pred, :dout] => :iu5_br_pred_q

  instance :iu5_bh_update, TriRlmlatchP
  port :vdd => [:iu5_bh_update, :vd]
  port :gnd => [:iu5_bh_update, :gd]
  port :clk => [:iu5_bh_update, :clk]
  port :rst => [:iu5_bh_update, :rst]
  port :iu5_instr_act => [:iu5_bh_update, :act]
  port :force_t => [:iu5_bh_update, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_bh_update, :thold_b]
  port :d_mode => [:iu5_bh_update, :d_mode]
  port :pc_iu_sg_0 => [:iu5_bh_update, :sg]
  port :delay_lclkr => [:iu5_bh_update, :delay_lclkr]
  port :mpw1_b => [:iu5_bh_update, :mpw1_b]
  port :mpw2_b => [:iu5_bh_update, :mpw2_b]
  port :iu5_bh_update_scin => [:iu5_bh_update, :scin]
  port :iu5_bh_update_d => [:iu5_bh_update, :din]
  port [:iu5_bh_update, :scout] => :iu5_bh_update_scout
  port [:iu5_bh_update, :dout] => :iu5_bh_update_q

  instance :iu5_bh0_hist, TriRlmregP13
  port :vdd => [:iu5_bh0_hist, :vd]
  port :gnd => [:iu5_bh0_hist, :gd]
  port :clk => [:iu5_bh0_hist, :clk]
  port :rst => [:iu5_bh0_hist, :rst]
  port :iu5_instr_act => [:iu5_bh0_hist, :act]
  port :force_t => [:iu5_bh0_hist, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_bh0_hist, :thold_b]
  port :d_mode => [:iu5_bh0_hist, :d_mode]
  port :pc_iu_sg_0 => [:iu5_bh0_hist, :sg]
  port :delay_lclkr => [:iu5_bh0_hist, :delay_lclkr]
  port :mpw1_b => [:iu5_bh0_hist, :mpw1_b]
  port :mpw2_b => [:iu5_bh0_hist, :mpw2_b]
  port :iu5_bh0_hist_scin => [:iu5_bh0_hist, :scin]
  port :iu5_bh0_hist_d => [:iu5_bh0_hist, :din]
  port [:iu5_bh0_hist, :scout] => :iu5_bh0_hist_scout
  port [:iu5_bh0_hist, :dout] => :iu5_bh0_hist_q

  instance :iu5_bh1_hist, TriRlmregP13
  port :vdd => [:iu5_bh1_hist, :vd]
  port :gnd => [:iu5_bh1_hist, :gd]
  port :clk => [:iu5_bh1_hist, :clk]
  port :rst => [:iu5_bh1_hist, :rst]
  port :iu5_instr_act => [:iu5_bh1_hist, :act]
  port :force_t => [:iu5_bh1_hist, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_bh1_hist, :thold_b]
  port :d_mode => [:iu5_bh1_hist, :d_mode]
  port :pc_iu_sg_0 => [:iu5_bh1_hist, :sg]
  port :delay_lclkr => [:iu5_bh1_hist, :delay_lclkr]
  port :mpw1_b => [:iu5_bh1_hist, :mpw1_b]
  port :mpw2_b => [:iu5_bh1_hist, :mpw2_b]
  port :iu5_bh1_hist_scin => [:iu5_bh1_hist, :scin]
  port :iu5_bh1_hist_d => [:iu5_bh1_hist, :din]
  port [:iu5_bh1_hist, :scout] => :iu5_bh1_hist_scout
  port [:iu5_bh1_hist, :dout] => :iu5_bh1_hist_q

  instance :iu5_bh2_hist, TriRlmregP13
  port :vdd => [:iu5_bh2_hist, :vd]
  port :gnd => [:iu5_bh2_hist, :gd]
  port :clk => [:iu5_bh2_hist, :clk]
  port :rst => [:iu5_bh2_hist, :rst]
  port :iu5_instr_act => [:iu5_bh2_hist, :act]
  port :force_t => [:iu5_bh2_hist, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_bh2_hist, :thold_b]
  port :d_mode => [:iu5_bh2_hist, :d_mode]
  port :pc_iu_sg_0 => [:iu5_bh2_hist, :sg]
  port :delay_lclkr => [:iu5_bh2_hist, :delay_lclkr]
  port :mpw1_b => [:iu5_bh2_hist, :mpw1_b]
  port :mpw2_b => [:iu5_bh2_hist, :mpw2_b]
  port :iu5_bh2_hist_scin => [:iu5_bh2_hist, :scin]
  port :iu5_bh2_hist_d => [:iu5_bh2_hist, :din]
  port [:iu5_bh2_hist, :scout] => :iu5_bh2_hist_scout
  port [:iu5_bh2_hist, :dout] => :iu5_bh2_hist_q

  instance :iu5_gshare, TriRlmregP120
  port :vdd => [:iu5_gshare, :vd]
  port :gnd => [:iu5_gshare, :gd]
  port :clk => [:iu5_gshare, :clk]
  port :rst => [:iu5_gshare, :rst]
  port :iu5_instr_act => [:iu5_gshare, :act]
  port :force_t => [:iu5_gshare, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_gshare, :thold_b]
  port :d_mode => [:iu5_gshare, :d_mode]
  port :pc_iu_sg_0 => [:iu5_gshare, :sg]
  port :delay_lclkr => [:iu5_gshare, :delay_lclkr]
  port :mpw1_b => [:iu5_gshare, :mpw1_b]
  port :mpw2_b => [:iu5_gshare, :mpw2_b]
  port :iu5_gshare_scin => [:iu5_gshare, :scin]
  port :iu5_gshare_d => [:iu5_gshare, :din]
  port [:iu5_gshare, :scout] => :iu5_gshare_scout
  port [:iu5_gshare, :dout] => :iu5_gshare_q

  instance :iu5_ls_ptr, TriRlmregP22
  port :vdd => [:iu5_ls_ptr, :vd]
  port :gnd => [:iu5_ls_ptr, :gd]
  port :clk => [:iu5_ls_ptr, :clk]
  port :rst => [:iu5_ls_ptr, :rst]
  port :iu5_instr_act => [:iu5_ls_ptr, :act]
  port :force_t => [:iu5_ls_ptr, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_ls_ptr, :thold_b]
  port :d_mode => [:iu5_ls_ptr, :d_mode]
  port :pc_iu_sg_0 => [:iu5_ls_ptr, :sg]
  port :delay_lclkr => [:iu5_ls_ptr, :delay_lclkr]
  port :mpw1_b => [:iu5_ls_ptr, :mpw1_b]
  port :mpw2_b => [:iu5_ls_ptr, :mpw2_b]
  port :iu5_ls_ptr_scin => [:iu5_ls_ptr, :scin]
  port :iu5_ls_ptr_d => [:iu5_ls_ptr, :din]
  port [:iu5_ls_ptr, :scout] => :iu5_ls_ptr_scout
  port [:iu5_ls_ptr, :dout] => :iu5_ls_ptr_q

  instance :iu5_match, TriRlmlatchP
  port :vdd => [:iu5_match, :vd]
  port :gnd => [:iu5_match, :gd]
  port :clk => [:iu5_match, :clk]
  port :rst => [:iu5_match, :rst]
  port :iu5_instr_act => [:iu5_match, :act]
  port :force_t => [:iu5_match, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:iu5_match, :thold_b]
  port :d_mode => [:iu5_match, :d_mode]
  port :pc_iu_sg_0 => [:iu5_match, :sg]
  port :delay_lclkr => [:iu5_match, :delay_lclkr]
  port :mpw1_b => [:iu5_match, :mpw1_b]
  port :mpw2_b => [:iu5_match, :mpw2_b]
  port :iu5_match_scin => [:iu5_match, :scin]
  port :iu5_match_d => [:iu5_match, :din]
  port [:iu5_match, :scout] => :iu5_match_scout
  port [:iu5_match, :dout] => :iu5_match_q

  instance :spr_epcr_dgtmi_latch, TriRlmlatchP
  port :vdd => [:spr_epcr_dgtmi_latch, :vd]
  port :gnd => [:spr_epcr_dgtmi_latch, :gd]
  port :clk => [:spr_epcr_dgtmi_latch, :clk]
  port :rst => [:spr_epcr_dgtmi_latch, :rst]
  port :tiup => [:spr_epcr_dgtmi_latch, :act]
  port :force_t => [:spr_epcr_dgtmi_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:spr_epcr_dgtmi_latch, :thold_b]
  port :d_mode => [:spr_epcr_dgtmi_latch, :d_mode]
  port :pc_iu_sg_0 => [:spr_epcr_dgtmi_latch, :sg]
  port :delay_lclkr => [:spr_epcr_dgtmi_latch, :delay_lclkr]
  port :mpw1_b => [:spr_epcr_dgtmi_latch, :mpw1_b]
  port :mpw2_b => [:spr_epcr_dgtmi_latch, :mpw2_b]
  port :spr_epcr_dgtmi_latch_scin => [:spr_epcr_dgtmi_latch, :scin]
  port :xu_iu_epcr_dgtmi => [:spr_epcr_dgtmi_latch, :din]
  port [:spr_epcr_dgtmi_latch, :scout] => :spr_epcr_dgtmi_latch_scout
  port [:spr_epcr_dgtmi_latch, :dout] => :spr_epcr_dgtmi_q

  instance :spr_msrp_uclep_latch, TriRlmlatchP
  port :vdd => [:spr_msrp_uclep_latch, :vd]
  port :gnd => [:spr_msrp_uclep_latch, :gd]
  port :clk => [:spr_msrp_uclep_latch, :clk]
  port :rst => [:spr_msrp_uclep_latch, :rst]
  port :tiup => [:spr_msrp_uclep_latch, :act]
  port :force_t => [:spr_msrp_uclep_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:spr_msrp_uclep_latch, :thold_b]
  port :d_mode => [:spr_msrp_uclep_latch, :d_mode]
  port :pc_iu_sg_0 => [:spr_msrp_uclep_latch, :sg]
  port :delay_lclkr => [:spr_msrp_uclep_latch, :delay_lclkr]
  port :mpw1_b => [:spr_msrp_uclep_latch, :mpw1_b]
  port :mpw2_b => [:spr_msrp_uclep_latch, :mpw2_b]
  port :spr_msrp_uclep_latch_scin => [:spr_msrp_uclep_latch, :scin]
  port :xu_iu_msrp_uclep => [:spr_msrp_uclep_latch, :din]
  port [:spr_msrp_uclep_latch, :scout] => :spr_msrp_uclep_latch_scout
  port [:spr_msrp_uclep_latch, :dout] => :spr_msrp_uclep_q

  instance :spr_msr_pr_latch, TriRlmlatchP
  port :vdd => [:spr_msr_pr_latch, :vd]
  port :gnd => [:spr_msr_pr_latch, :gd]
  port :clk => [:spr_msr_pr_latch, :clk]
  port :rst => [:spr_msr_pr_latch, :rst]
  port :tiup => [:spr_msr_pr_latch, :act]
  port :force_t => [:spr_msr_pr_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:spr_msr_pr_latch, :thold_b]
  port :d_mode => [:spr_msr_pr_latch, :d_mode]
  port :pc_iu_sg_0 => [:spr_msr_pr_latch, :sg]
  port :delay_lclkr => [:spr_msr_pr_latch, :delay_lclkr]
  port :mpw1_b => [:spr_msr_pr_latch, :mpw1_b]
  port :mpw2_b => [:spr_msr_pr_latch, :mpw2_b]
  port :spr_msr_pr_latch_scin => [:spr_msr_pr_latch, :scin]
  port :xu_iu_msr_pr => [:spr_msr_pr_latch, :din]
  port [:spr_msr_pr_latch, :scout] => :spr_msr_pr_latch_scout
  port [:spr_msr_pr_latch, :dout] => :spr_msr_pr_q

  instance :spr_msr_gs_latch, TriRlmlatchP
  port :vdd => [:spr_msr_gs_latch, :vd]
  port :gnd => [:spr_msr_gs_latch, :gd]
  port :clk => [:spr_msr_gs_latch, :clk]
  port :rst => [:spr_msr_gs_latch, :rst]
  port :tiup => [:spr_msr_gs_latch, :act]
  port :force_t => [:spr_msr_gs_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:spr_msr_gs_latch, :thold_b]
  port :d_mode => [:spr_msr_gs_latch, :d_mode]
  port :pc_iu_sg_0 => [:spr_msr_gs_latch, :sg]
  port :delay_lclkr => [:spr_msr_gs_latch, :delay_lclkr]
  port :mpw1_b => [:spr_msr_gs_latch, :mpw1_b]
  port :mpw2_b => [:spr_msr_gs_latch, :mpw2_b]
  port :spr_msr_gs_latch_scin => [:spr_msr_gs_latch, :scin]
  port :xu_iu_msr_gs => [:spr_msr_gs_latch, :din]
  port [:spr_msr_gs_latch, :scout] => :spr_msr_gs_latch_scout
  port [:spr_msr_gs_latch, :dout] => :spr_msr_gs_q

  instance :spr_msr_ucle_latch, TriRlmlatchP
  port :vdd => [:spr_msr_ucle_latch, :vd]
  port :gnd => [:spr_msr_ucle_latch, :gd]
  port :clk => [:spr_msr_ucle_latch, :clk]
  port :rst => [:spr_msr_ucle_latch, :rst]
  port :tiup => [:spr_msr_ucle_latch, :act]
  port :force_t => [:spr_msr_ucle_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:spr_msr_ucle_latch, :thold_b]
  port :d_mode => [:spr_msr_ucle_latch, :d_mode]
  port :pc_iu_sg_0 => [:spr_msr_ucle_latch, :sg]
  port :delay_lclkr => [:spr_msr_ucle_latch, :delay_lclkr]
  port :mpw1_b => [:spr_msr_ucle_latch, :mpw1_b]
  port :mpw2_b => [:spr_msr_ucle_latch, :mpw2_b]
  port :spr_msr_ucle_latch_scin => [:spr_msr_ucle_latch, :scin]
  port :xu_iu_msr_ucle => [:spr_msr_ucle_latch, :din]
  port [:spr_msr_ucle_latch, :scout] => :spr_msr_ucle_latch_scout
  port [:spr_msr_ucle_latch, :dout] => :spr_msr_ucle_q

  instance :spr_ccr2_ucode_dis_latch, TriRlmlatchP
  port :vdd => [:spr_ccr2_ucode_dis_latch, :vd]
  port :gnd => [:spr_ccr2_ucode_dis_latch, :gd]
  port :clk => [:spr_ccr2_ucode_dis_latch, :clk]
  port :rst => [:spr_ccr2_ucode_dis_latch, :rst]
  port :tiup => [:spr_ccr2_ucode_dis_latch, :act]
  port :force_t => [:spr_ccr2_ucode_dis_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:spr_ccr2_ucode_dis_latch, :thold_b]
  port :d_mode => [:spr_ccr2_ucode_dis_latch, :d_mode]
  port :pc_iu_sg_0 => [:spr_ccr2_ucode_dis_latch, :sg]
  port :delay_lclkr => [:spr_ccr2_ucode_dis_latch, :delay_lclkr]
  port :mpw1_b => [:spr_ccr2_ucode_dis_latch, :mpw1_b]
  port :mpw2_b => [:spr_ccr2_ucode_dis_latch, :mpw2_b]
  port :spr_ccr2_ucode_dis_latch_scin => [:spr_ccr2_ucode_dis_latch, :scin]
  port :xu_iu_ccr2_ucode_dis => [:spr_ccr2_ucode_dis_latch, :din]
  port [:spr_ccr2_ucode_dis_latch, :scout] => :spr_ccr2_ucode_dis_latch_scout
  port [:spr_ccr2_ucode_dis_latch, :dout] => :spr_ccr2_ucode_dis_q

  instance :cp_flush_latch, TriRlmlatchP
  port :vdd => [:cp_flush_latch, :vd]
  port :gnd => [:cp_flush_latch, :gd]
  port :clk => [:cp_flush_latch, :clk]
  port :rst => [:cp_flush_latch, :rst]
  port :tiup => [:cp_flush_latch, :act]
  port :force_t => [:cp_flush_latch, :force_t]
  port :pc_iu_func_sl_thold_0_b => [:cp_flush_latch, :thold_b]
  port :d_mode => [:cp_flush_latch, :d_mode]
  port :pc_iu_sg_0 => [:cp_flush_latch, :sg]
  port :delay_lclkr => [:cp_flush_latch, :delay_lclkr]
  port :mpw1_b => [:cp_flush_latch, :mpw1_b]
  port :mpw2_b => [:cp_flush_latch, :mpw2_b]
  port :cp_flush_latch_scin => [:cp_flush_latch, :scin]
  port :cp_flush_d => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_q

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
  port :pc_iu_func_sl_thold_0 => [:perv_lcbor, :thold]
  port :pc_iu_sg_0 => [:perv_lcbor, :sg]
  port :act_dis => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :pc_iu_func_sl_thold_0_b

  behavior do
    tiup <= lit(1, width: 1)
    cp_flush_d <= ((cp_iu_iu4_flush | br_iu_redirect) | uc_ib_iu3_flush_all)
    iu4_instr_vld <= ib_id_iu4_valid
    iu4_ifar <= ib_id_iu4_ifar
    iu4_bta <= ib_id_iu4_bta
    iu4_instr <= ib_id_iu4_instr[69..38]
    iu4_instr_br_pred <= ib_id_iu4_instr[37]
    iu4_instr_bh_update <= ib_id_iu4_instr[36]
    iu4_instr_bh0_hist <= ib_id_iu4_instr[35..34]
    iu4_instr_bh1_hist <= ib_id_iu4_instr[33..32]
    iu4_instr_bh2_hist <= ib_id_iu4_instr[31..30]
    iu4_instr_gshare <= cat(ib_id_iu4_instr[29..20], ib_id_iu4_instr[7..0])
    iu4_instr_ls_ptr <= ib_id_iu4_instr[19..17]
    iu4_instr_match <= ((spr_dec_mask & iu4_instr) == (spr_dec_mask & spr_dec_match))
    iu4_instr_error <= ib_id_iu4_instr[16..14]
    iu4_fuse_nop <= ib_id_iu4_instr[12]
    iu4_instr_btb_entry <= ib_id_iu4_instr[11]
    iu4_instr_btb_hist <= ib_id_iu4_instr[10..9]
    iu4_instr_bta_val <= ib_id_iu4_instr[8]
    iu4_instr_ucode_ext <= ib_id_iu4_ucode_ext
    iu4_instr_ucode <= ib_id_iu4_ucode
    iu4_instr_2ucode <= ib_id_iu4_instr[10]
    iu4_instr_isram <= ib_id_iu4_isram
    iu4_is_mtiar <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..11] == lit(0x25b, width: 10))) & (iu4_instr[10..1] == lit(0x1d3, width: 10)))
    iu4_fuse_val <= ib_id_iu4_fuse_val
    iu4_fuse_cmp <= ib_id_iu4_fuse_data
    _iu4_is_mtcpcr_1 = (((~iu4_fuse_val) & (iu4_instr[31..26] == lit(31, width: 6))) & (iu4_instr[10..1] == lit(0x1d3, width: 10)))
    _iu4_is_mtcpcr_2 = (((iu4_instr[20..11] == lit(0x219, width: 10)) | (iu4_instr[20..11] == lit(0x239, width: 10))) | (iu4_instr[20..11] == lit(0x259, width: 10)))
    _iu4_is_mtcpcr_3 = ((_iu4_is_mtcpcr_2 | (iu4_instr[20..11] == lit(0x299, width: 10))) | (iu4_instr[20..11] == lit(0x2b9, width: 10)))
    iu4_is_mtcpcr <= (_iu4_is_mtcpcr_1 & (_iu4_is_mtcpcr_3 | (iu4_instr[20..11] == lit(0x2d9, width: 10))))
    core64 <= lit(1, width: 1)
    _multi_cr_4 = (((iu4_instr[19..12] == lit(0, width: 8)) | (iu4_instr[19..12] == lit(128, width: 8))) | (iu4_instr[19..12] == lit(64, width: 8)))
    _multi_cr_5 = ((_multi_cr_4 | (iu4_instr[19..12] == lit(32, width: 8))) | (iu4_instr[19..12] == lit(16, width: 8)))
    _multi_cr_6 = ((_multi_cr_5 | (iu4_instr[19..12] == lit(8, width: 8))) | (iu4_instr[19..12] == lit(4, width: 8)))
    _multi_cr_7 = ((_multi_cr_6 | (iu4_instr[19..12] == lit(2, width: 8))) | (iu4_instr[19..12] == lit(1, width: 8)))
    multi_cr <= (~_multi_cr_7)
    or_ppr32 <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[10..0] == lit(0x378, width: 11))) & ((iu4_instr[25..21] == iu4_instr[20..16]) & (iu4_instr[20..16] == iu4_instr[15..11])))
    _or_ppr32_val_8 = (((iu4_instr[15..11] == lit(31, width: 5)) | (iu4_instr[15..11] == lit(1, width: 5))) | (iu4_instr[15..11] == lit(6, width: 5)))
    _or_ppr32_val_9 = ((_or_ppr32_val_8 | (iu4_instr[15..11] == lit(2, width: 5))) | (iu4_instr[15..11] == lit(5, width: 5)))
    _or_ppr32_val_10 = ((_or_ppr32_val_9 | (iu4_instr[15..11] == lit(3, width: 5))) | (iu4_instr[15..11] == lit(7, width: 5)))
    or_ppr32_val <= ((_or_ppr32_val_10 & or_ppr32) & (~reduce_or(iu4_instr_ucode)))
    mtspr_trace_val <= ((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..1] == lit(0x77dd3, width: 20)))
    erativax_val <= ((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[10..1] == lit(0x333, width: 10)))
    tlbwe_with_binv <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[10..1] == lit(0x3d2, width: 10))) & mm_iu_tlbwe_binv)
    mtspr_nop <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..18] == lit(2, width: 3))) & (iu4_instr[15..1] == lit(0x65d3, width: 15)))
    mfspr_nop <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..18] == lit(2, width: 3))) & (iu4_instr[15..1] == lit(0x6553, width: 15)))
    spr_nop <= (mtspr_nop | mfspr_nop)
    mtspr_tar <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..11] == lit(0x1f9, width: 10))) & (iu4_instr[10..1] == lit(0x1d3, width: 10)))
    mfspr_tar <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..11] == lit(0x1f9, width: 10))) & (iu4_instr[10..1] == lit(0x153, width: 10)))
    mtspr_tenc <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..11] == lit(0x2ed, width: 10))) & (iu4_instr[10..1] == lit(0x1d3, width: 10)))
    mtspr_xucr0 <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..11] == lit(0x2df, width: 10))) & (iu4_instr[10..1] == lit(0x1d3, width: 10)))
    mtspr_ccr0 <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..11] == lit(0x21f, width: 10))) & (iu4_instr[10..1] == lit(0x1d3, width: 10)))
    mfspr_mmucr1 <= (((iu4_instr[31..26] == lit(31, width: 6)) & (iu4_instr[20..11] == lit(0x3bf, width: 10))) & (iu4_instr[10..1] == lit(0x153, width: 10)))
    _updateslr_11 = ((((br_dep_pt_106_106 | br_dep_pt_103_103) | br_dep_pt_98_98) | br_dep_pt_97_97) | br_dep_pt_92_92)
    updateslr <= ((((_updateslr_11 | br_dep_pt_90_90) | br_dep_pt_86_86) | br_dep_pt_81_81) | br_dep_pt_7_7)
    _updatescr_12 = ((((br_dep_pt_105_105 | br_dep_pt_96_96) | br_dep_pt_95_95) | br_dep_pt_94_94) | br_dep_pt_85_85)
    _updatescr_13 = (((((_updatescr_12 | br_dep_pt_84_84) | br_dep_pt_79_79) | br_dep_pt_78_78) | br_dep_pt_77_77) | br_dep_pt_76_76)
    _updatescr_14 = (((((_updatescr_13 | br_dep_pt_75_75) | br_dep_pt_74_74) | br_dep_pt_73_73) | br_dep_pt_72_72) | br_dep_pt_71_71)
    _updatescr_15 = (((((_updatescr_14 | br_dep_pt_67_67) | br_dep_pt_64_64) | br_dep_pt_61_61) | br_dep_pt_60_60) | br_dep_pt_59_59)
    _updatescr_16 = (((((_updatescr_15 | br_dep_pt_58_58) | br_dep_pt_57_57) | br_dep_pt_56_56) | br_dep_pt_54_54) | br_dep_pt_53_53)
    _updatescr_17 = (((((_updatescr_16 | br_dep_pt_52_52) | br_dep_pt_51_51) | br_dep_pt_49_49) | br_dep_pt_46_46) | br_dep_pt_45_45)
    _updatescr_18 = (((((_updatescr_17 | br_dep_pt_44_44) | br_dep_pt_42_42) | br_dep_pt_41_41) | br_dep_pt_38_38) | br_dep_pt_37_37)
    _updatescr_19 = (((((_updatescr_18 | br_dep_pt_36_36) | br_dep_pt_35_35) | br_dep_pt_34_34) | br_dep_pt_33_33) | br_dep_pt_32_32)
    _updatescr_20 = (((((_updatescr_19 | br_dep_pt_31_31) | br_dep_pt_30_30) | br_dep_pt_29_29) | br_dep_pt_28_28) | br_dep_pt_26_26)
    _updatescr_21 = (((((_updatescr_20 | br_dep_pt_24_24) | br_dep_pt_23_23) | br_dep_pt_22_22) | br_dep_pt_21_21) | br_dep_pt_20_20)
    _updatescr_22 = (((((_updatescr_21 | br_dep_pt_19_19) | br_dep_pt_18_18) | br_dep_pt_17_17) | br_dep_pt_16_16) | br_dep_pt_14_14)
    _updatescr_23 = (((((_updatescr_22 | br_dep_pt_11_11) | br_dep_pt_10_10) | br_dep_pt_8_8) | br_dep_pt_5_5) | br_dep_pt_4_4)
    updatescr <= ((((_updatescr_23 | br_dep_pt_3_3) | br_dep_pt_2_2) | br_dep_pt_1_1) | br_dep_pt_0_0)
    updatesctr <= ((((br_dep_pt_104_104 | br_dep_pt_93_93) | br_dep_pt_88_88) | br_dep_pt_82_82) | br_dep_pt_12_12)
    _updatesxer_24 = ((((br_dep_pt_101_101 | br_dep_pt_70_70) | br_dep_pt_68_68) | br_dep_pt_66_66) | br_dep_pt_63_63)
    _updatesxer_25 = (((((_updatesxer_24 | br_dep_pt_55_55) | br_dep_pt_50_50) | br_dep_pt_48_48) | br_dep_pt_47_47) | br_dep_pt_40_40)
    _updatesxer_26 = (((((_updatesxer_25 | br_dep_pt_39_39) | br_dep_pt_32_32) | br_dep_pt_25_25) | br_dep_pt_15_15) | br_dep_pt_6_6)
    updatesxer <= (_updatesxer_26 | br_dep_pt_4_4)
    useslr <= ((br_dep_pt_102_102 | br_dep_pt_94_94) | br_dep_pt_65_65)
    _usescr_27 = (((((br_dep_pt_91_91 | br_dep_pt_89_89) | br_dep_pt_87_87) | br_dep_pt_62_62) | br_dep_pt_58_58) | br_dep_pt_56_56)
    _usescr_28 = (((((_usescr_27 | br_dep_pt_54_54) | br_dep_pt_52_52) | br_dep_pt_49_49) | br_dep_pt_45_45) | br_dep_pt_44_44)
    usescr <= ((_usescr_28 | br_dep_pt_27_27) | br_dep_pt_13_13)
    _usesctr_29 = ((((br_dep_pt_100_100 | br_dep_pt_95_95) | br_dep_pt_93_93) | br_dep_pt_88_88) | br_dep_pt_83_83)
    usesctr <= ((_usesctr_29 | br_dep_pt_82_82) | br_dep_pt_12_12)
    _usesxer_30 = ((((br_dep_pt_105_105 | br_dep_pt_99_99) | br_dep_pt_96_96) | br_dep_pt_95_95) | br_dep_pt_94_94)
    _usesxer_31 = (((((_usesxer_30 | br_dep_pt_71_71) | br_dep_pt_70_70) | br_dep_pt_68_68) | br_dep_pt_66_66) | br_dep_pt_63_63)
    _usesxer_32 = (((((_usesxer_31 | br_dep_pt_60_60) | br_dep_pt_55_55) | br_dep_pt_50_50) | br_dep_pt_48_48) | br_dep_pt_47_47)
    _usesxer_33 = (((((_usesxer_32 | br_dep_pt_46_46) | br_dep_pt_43_43) | br_dep_pt_42_42) | br_dep_pt_40_40) | br_dep_pt_39_39)
    _usesxer_34 = (((((_usesxer_33 | br_dep_pt_37_37) | br_dep_pt_35_35) | br_dep_pt_33_33) | br_dep_pt_32_32) | br_dep_pt_31_31)
    _usesxer_35 = (((((_usesxer_34 | br_dep_pt_30_30) | br_dep_pt_29_29) | br_dep_pt_28_28) | br_dep_pt_25_25) | br_dep_pt_24_24)
    _usesxer_36 = (((((_usesxer_35 | br_dep_pt_23_23) | br_dep_pt_22_22) | br_dep_pt_21_21) | br_dep_pt_20_20) | br_dep_pt_19_19)
    _usesxer_37 = (((((_usesxer_36 | br_dep_pt_18_18) | br_dep_pt_17_17) | br_dep_pt_16_16) | br_dep_pt_15_15) | br_dep_pt_14_14)
    _usesxer_38 = (((((_usesxer_37 | br_dep_pt_11_11) | br_dep_pt_10_10) | br_dep_pt_8_8) | br_dep_pt_6_6) | br_dep_pt_5_5)
    usesxer <= (((((_usesxer_38 | br_dep_pt_4_4) | br_dep_pt_3_3) | br_dep_pt_2_2) | br_dep_pt_1_1) | br_dep_pt_0_0)
    usestar <= (br_dep_pt_96_96 | br_dep_pt_69_69)
    usescr2 <= (((((br_dep_pt_58_58 | br_dep_pt_56_56) | br_dep_pt_54_54) | br_dep_pt_52_52) | br_dep_pt_49_49) | br_dep_pt_44_44)
    _ta_vld_39 = ((instruction_decoder_pt_207_207 | instruction_decoder_pt_203_203) | instruction_decoder_pt_192_192)
    _ta_vld_40 = (((_ta_vld_39 | instruction_decoder_pt_189_189) | instruction_decoder_pt_167_167) | instruction_decoder_pt_164_164)
    _ta_vld_41 = (((_ta_vld_40 | instruction_decoder_pt_151_151) | instruction_decoder_pt_143_143) | instruction_decoder_pt_139_139)
    _ta_vld_42 = (((_ta_vld_41 | instruction_decoder_pt_135_135) | instruction_decoder_pt_133_133) | instruction_decoder_pt_130_130)
    _ta_vld_43 = (((_ta_vld_42 | instruction_decoder_pt_129_129) | instruction_decoder_pt_128_128) | instruction_decoder_pt_125_125)
    _ta_vld_44 = (((_ta_vld_43 | instruction_decoder_pt_124_124) | instruction_decoder_pt_122_122) | instruction_decoder_pt_120_120)
    _ta_vld_45 = (((_ta_vld_44 | instruction_decoder_pt_119_119) | instruction_decoder_pt_118_118) | instruction_decoder_pt_117_117)
    _ta_vld_46 = (((_ta_vld_45 | instruction_decoder_pt_115_115) | instruction_decoder_pt_111_111) | instruction_decoder_pt_110_110)
    _ta_vld_47 = (((_ta_vld_46 | instruction_decoder_pt_108_108) | instruction_decoder_pt_106_106) | instruction_decoder_pt_105_105)
    _ta_vld_48 = (((_ta_vld_47 | instruction_decoder_pt_102_102) | instruction_decoder_pt_100_100) | instruction_decoder_pt_99_99)
    _ta_vld_49 = (((_ta_vld_48 | instruction_decoder_pt_97_97) | instruction_decoder_pt_93_93) | instruction_decoder_pt_91_91)
    _ta_vld_50 = (((_ta_vld_49 | instruction_decoder_pt_88_88) | instruction_decoder_pt_87_87) | instruction_decoder_pt_86_86)
    _ta_vld_51 = (((_ta_vld_50 | instruction_decoder_pt_85_85) | instruction_decoder_pt_84_84) | instruction_decoder_pt_82_82)
    _ta_vld_52 = (((_ta_vld_51 | instruction_decoder_pt_81_81) | instruction_decoder_pt_79_79) | instruction_decoder_pt_77_77)
    _ta_vld_53 = (((_ta_vld_52 | instruction_decoder_pt_74_74) | instruction_decoder_pt_73_73) | instruction_decoder_pt_72_72)
    _ta_vld_54 = (((_ta_vld_53 | instruction_decoder_pt_70_70) | instruction_decoder_pt_69_69) | instruction_decoder_pt_68_68)
    _ta_vld_55 = (((_ta_vld_54 | instruction_decoder_pt_66_66) | instruction_decoder_pt_64_64) | instruction_decoder_pt_63_63)
    _ta_vld_56 = (((_ta_vld_55 | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61) | instruction_decoder_pt_60_60)
    _ta_vld_57 = (((_ta_vld_56 | instruction_decoder_pt_58_58) | instruction_decoder_pt_57_57) | instruction_decoder_pt_56_56)
    _ta_vld_58 = (((_ta_vld_57 | instruction_decoder_pt_53_53) | instruction_decoder_pt_52_52) | instruction_decoder_pt_51_51)
    _ta_vld_59 = (((_ta_vld_58 | instruction_decoder_pt_50_50) | instruction_decoder_pt_49_49) | instruction_decoder_pt_48_48)
    _ta_vld_60 = (((_ta_vld_59 | instruction_decoder_pt_47_47) | instruction_decoder_pt_46_46) | instruction_decoder_pt_45_45)
    _ta_vld_61 = (((_ta_vld_60 | instruction_decoder_pt_43_43) | instruction_decoder_pt_42_42) | instruction_decoder_pt_41_41)
    _ta_vld_62 = (((_ta_vld_61 | instruction_decoder_pt_39_39) | instruction_decoder_pt_38_38) | instruction_decoder_pt_37_37)
    _ta_vld_63 = (((_ta_vld_62 | instruction_decoder_pt_36_36) | instruction_decoder_pt_35_35) | instruction_decoder_pt_34_34)
    _ta_vld_64 = (((_ta_vld_63 | instruction_decoder_pt_33_33) | instruction_decoder_pt_32_32) | instruction_decoder_pt_31_31)
    _ta_vld_65 = (((_ta_vld_64 | instruction_decoder_pt_30_30) | instruction_decoder_pt_29_29) | instruction_decoder_pt_28_28)
    _ta_vld_66 = (((_ta_vld_65 | instruction_decoder_pt_27_27) | instruction_decoder_pt_26_26) | instruction_decoder_pt_25_25)
    _ta_vld_67 = (((_ta_vld_66 | instruction_decoder_pt_24_24) | instruction_decoder_pt_23_23) | instruction_decoder_pt_21_21)
    _ta_vld_68 = (((_ta_vld_67 | instruction_decoder_pt_20_20) | instruction_decoder_pt_19_19) | instruction_decoder_pt_18_18)
    _ta_vld_69 = (((_ta_vld_68 | instruction_decoder_pt_17_17) | instruction_decoder_pt_14_14) | instruction_decoder_pt_13_13)
    _ta_vld_70 = (((_ta_vld_69 | instruction_decoder_pt_12_12) | instruction_decoder_pt_10_10) | instruction_decoder_pt_9_9)
    _ta_vld_71 = (((_ta_vld_70 | instruction_decoder_pt_7_7) | instruction_decoder_pt_6_6) | instruction_decoder_pt_5_5)
    ta_vld <= (((_ta_vld_71 | instruction_decoder_pt_2_2) | instruction_decoder_pt_1_1) | instruction_decoder_pt_0_0)
    _ta_sel_72 = ((instruction_decoder_pt_167_167 | instruction_decoder_pt_135_135) | instruction_decoder_pt_129_129)
    _ta_sel_73 = (((_ta_sel_72 | instruction_decoder_pt_128_128) | instruction_decoder_pt_125_125) | instruction_decoder_pt_118_118)
    _ta_sel_74 = (((_ta_sel_73 | instruction_decoder_pt_108_108) | instruction_decoder_pt_106_106) | instruction_decoder_pt_105_105)
    _ta_sel_75 = (((_ta_sel_74 | instruction_decoder_pt_97_97) | instruction_decoder_pt_93_93) | instruction_decoder_pt_91_91)
    _ta_sel_76 = (((_ta_sel_75 | instruction_decoder_pt_88_88) | instruction_decoder_pt_87_87) | instruction_decoder_pt_85_85)
    _ta_sel_77 = (((_ta_sel_76 | instruction_decoder_pt_82_82) | instruction_decoder_pt_81_81) | instruction_decoder_pt_79_79)
    _ta_sel_78 = (((_ta_sel_77 | instruction_decoder_pt_77_77) | instruction_decoder_pt_72_72) | instruction_decoder_pt_68_68)
    _ta_sel_79 = (((_ta_sel_78 | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61) | instruction_decoder_pt_41_41)
    _ta_sel_80 = (((_ta_sel_79 | instruction_decoder_pt_38_38) | instruction_decoder_pt_10_10) | instruction_decoder_pt_7_7)
    _ta_sel_81 = (((_ta_sel_80 | instruction_decoder_pt_6_6) | instruction_decoder_pt_4_4) | instruction_decoder_pt_3_3)
    ta_sel <= ((_ta_sel_81 | instruction_decoder_pt_1_1) | instruction_decoder_pt_0_0)
    _s1_vld_82 = ((instruction_decoder_pt_222_222 | instruction_decoder_pt_215_215) | instruction_decoder_pt_200_200)
    _s1_vld_83 = (((_s1_vld_82 | instruction_decoder_pt_199_199) | instruction_decoder_pt_198_198) | instruction_decoder_pt_197_197)
    _s1_vld_84 = (((_s1_vld_83 | instruction_decoder_pt_196_196) | instruction_decoder_pt_195_195) | instruction_decoder_pt_194_194)
    _s1_vld_85 = (((_s1_vld_84 | instruction_decoder_pt_193_193) | instruction_decoder_pt_168_168) | instruction_decoder_pt_167_167)
    _s1_vld_86 = (((_s1_vld_85 | instruction_decoder_pt_165_165) | instruction_decoder_pt_162_162) | instruction_decoder_pt_161_161)
    _s1_vld_87 = (((_s1_vld_86 | instruction_decoder_pt_157_157) | instruction_decoder_pt_155_155) | instruction_decoder_pt_151_151)
    _s1_vld_88 = (((_s1_vld_87 | instruction_decoder_pt_148_148) | instruction_decoder_pt_145_145) | instruction_decoder_pt_144_144)
    _s1_vld_89 = (((_s1_vld_88 | instruction_decoder_pt_142_142) | instruction_decoder_pt_140_140) | instruction_decoder_pt_139_139)
    _s1_vld_90 = (((_s1_vld_89 | instruction_decoder_pt_138_138) | instruction_decoder_pt_137_137) | instruction_decoder_pt_136_136)
    _s1_vld_91 = (((_s1_vld_90 | instruction_decoder_pt_135_135) | instruction_decoder_pt_134_134) | instruction_decoder_pt_130_130)
    _s1_vld_92 = (((_s1_vld_91 | instruction_decoder_pt_129_129) | instruction_decoder_pt_128_128) | instruction_decoder_pt_126_126)
    _s1_vld_93 = (((_s1_vld_92 | instruction_decoder_pt_125_125) | instruction_decoder_pt_124_124) | instruction_decoder_pt_123_123)
    _s1_vld_94 = (((_s1_vld_93 | instruction_decoder_pt_122_122) | instruction_decoder_pt_121_121) | instruction_decoder_pt_118_118)
    _s1_vld_95 = (((_s1_vld_94 | instruction_decoder_pt_115_115) | instruction_decoder_pt_114_114) | instruction_decoder_pt_113_113)
    _s1_vld_96 = (((_s1_vld_95 | instruction_decoder_pt_112_112) | instruction_decoder_pt_111_111) | instruction_decoder_pt_110_110)
    _s1_vld_97 = (((_s1_vld_96 | instruction_decoder_pt_108_108) | instruction_decoder_pt_107_107) | instruction_decoder_pt_106_106)
    _s1_vld_98 = (((_s1_vld_97 | instruction_decoder_pt_105_105) | instruction_decoder_pt_104_104) | instruction_decoder_pt_103_103)
    _s1_vld_99 = (((_s1_vld_98 | instruction_decoder_pt_102_102) | instruction_decoder_pt_101_101) | instruction_decoder_pt_100_100)
    _s1_vld_100 = (((_s1_vld_99 | instruction_decoder_pt_99_99) | instruction_decoder_pt_98_98) | instruction_decoder_pt_97_97)
    _s1_vld_101 = (((_s1_vld_100 | instruction_decoder_pt_96_96) | instruction_decoder_pt_95_95) | instruction_decoder_pt_94_94)
    _s1_vld_102 = (((_s1_vld_101 | instruction_decoder_pt_93_93) | instruction_decoder_pt_92_92) | instruction_decoder_pt_91_91)
    _s1_vld_103 = (((_s1_vld_102 | instruction_decoder_pt_89_89) | instruction_decoder_pt_88_88) | instruction_decoder_pt_87_87)
    _s1_vld_104 = (((_s1_vld_103 | instruction_decoder_pt_86_86) | instruction_decoder_pt_85_85) | instruction_decoder_pt_84_84)
    _s1_vld_105 = (((_s1_vld_104 | instruction_decoder_pt_83_83) | instruction_decoder_pt_82_82) | instruction_decoder_pt_81_81)
    _s1_vld_106 = (((_s1_vld_105 | instruction_decoder_pt_80_80) | instruction_decoder_pt_79_79) | instruction_decoder_pt_78_78)
    _s1_vld_107 = (((_s1_vld_106 | instruction_decoder_pt_77_77) | instruction_decoder_pt_76_76) | instruction_decoder_pt_75_75)
    _s1_vld_108 = (((_s1_vld_107 | instruction_decoder_pt_74_74) | instruction_decoder_pt_72_72) | instruction_decoder_pt_70_70)
    _s1_vld_109 = (((_s1_vld_108 | instruction_decoder_pt_69_69) | instruction_decoder_pt_68_68) | instruction_decoder_pt_67_67)
    _s1_vld_110 = (((_s1_vld_109 | instruction_decoder_pt_66_66) | instruction_decoder_pt_64_64) | instruction_decoder_pt_63_63)
    _s1_vld_111 = (((_s1_vld_110 | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61) | instruction_decoder_pt_60_60)
    _s1_vld_112 = (((_s1_vld_111 | instruction_decoder_pt_59_59) | instruction_decoder_pt_58_58) | instruction_decoder_pt_57_57)
    _s1_vld_113 = (((_s1_vld_112 | instruction_decoder_pt_56_56) | instruction_decoder_pt_55_55) | instruction_decoder_pt_54_54)
    _s1_vld_114 = (((_s1_vld_113 | instruction_decoder_pt_53_53) | instruction_decoder_pt_52_52) | instruction_decoder_pt_51_51)
    _s1_vld_115 = (((_s1_vld_114 | instruction_decoder_pt_50_50) | instruction_decoder_pt_49_49) | instruction_decoder_pt_48_48)
    _s1_vld_116 = (((_s1_vld_115 | instruction_decoder_pt_47_47) | instruction_decoder_pt_46_46) | instruction_decoder_pt_45_45)
    _s1_vld_117 = (((_s1_vld_116 | instruction_decoder_pt_44_44) | instruction_decoder_pt_42_42) | instruction_decoder_pt_41_41)
    _s1_vld_118 = (((_s1_vld_117 | instruction_decoder_pt_40_40) | instruction_decoder_pt_39_39) | instruction_decoder_pt_38_38)
    _s1_vld_119 = (((_s1_vld_118 | instruction_decoder_pt_37_37) | instruction_decoder_pt_36_36) | instruction_decoder_pt_35_35)
    _s1_vld_120 = (((_s1_vld_119 | instruction_decoder_pt_34_34) | instruction_decoder_pt_33_33) | instruction_decoder_pt_32_32)
    _s1_vld_121 = (((_s1_vld_120 | instruction_decoder_pt_31_31) | instruction_decoder_pt_30_30) | instruction_decoder_pt_29_29)
    _s1_vld_122 = (((_s1_vld_121 | instruction_decoder_pt_27_27) | instruction_decoder_pt_26_26) | instruction_decoder_pt_25_25)
    _s1_vld_123 = (((_s1_vld_122 | instruction_decoder_pt_24_24) | instruction_decoder_pt_23_23) | instruction_decoder_pt_21_21)
    _s1_vld_124 = (((_s1_vld_123 | instruction_decoder_pt_20_20) | instruction_decoder_pt_19_19) | instruction_decoder_pt_18_18)
    _s1_vld_125 = (((_s1_vld_124 | instruction_decoder_pt_17_17) | instruction_decoder_pt_16_16) | instruction_decoder_pt_15_15)
    _s1_vld_126 = (((_s1_vld_125 | instruction_decoder_pt_14_14) | instruction_decoder_pt_13_13) | instruction_decoder_pt_12_12)
    _s1_vld_127 = (((_s1_vld_126 | instruction_decoder_pt_11_11) | instruction_decoder_pt_10_10) | instruction_decoder_pt_9_9)
    _s1_vld_128 = (((_s1_vld_127 | instruction_decoder_pt_8_8) | instruction_decoder_pt_7_7) | instruction_decoder_pt_6_6)
    _s1_vld_129 = (((_s1_vld_128 | instruction_decoder_pt_5_5) | instruction_decoder_pt_3_3) | instruction_decoder_pt_2_2)
    s1_vld <= ((_s1_vld_129 | instruction_decoder_pt_1_1) | instruction_decoder_pt_0_0)
    _s1_sel_130 = ((instruction_decoder_pt_167_167 | instruction_decoder_pt_162_162) | instruction_decoder_pt_161_161)
    _s1_sel_131 = (((_s1_sel_130 | instruction_decoder_pt_155_155) | instruction_decoder_pt_135_135) | instruction_decoder_pt_132_132)
    _s1_sel_132 = (((_s1_sel_131 | instruction_decoder_pt_129_129) | instruction_decoder_pt_128_128) | instruction_decoder_pt_125_125)
    _s1_sel_133 = (((_s1_sel_132 | instruction_decoder_pt_121_121) | instruction_decoder_pt_118_118) | instruction_decoder_pt_108_108)
    _s1_sel_134 = (((_s1_sel_133 | instruction_decoder_pt_106_106) | instruction_decoder_pt_105_105) | instruction_decoder_pt_97_97)
    _s1_sel_135 = (((_s1_sel_134 | instruction_decoder_pt_93_93) | instruction_decoder_pt_91_91) | instruction_decoder_pt_88_88)
    _s1_sel_136 = (((_s1_sel_135 | instruction_decoder_pt_87_87) | instruction_decoder_pt_82_82) | instruction_decoder_pt_81_81)
    _s1_sel_137 = (((_s1_sel_136 | instruction_decoder_pt_79_79) | instruction_decoder_pt_77_77) | instruction_decoder_pt_72_72)
    _s1_sel_138 = (((_s1_sel_137 | instruction_decoder_pt_68_68) | instruction_decoder_pt_41_41) | instruction_decoder_pt_28_28)
    _s1_sel_139 = (((_s1_sel_138 | instruction_decoder_pt_10_10) | instruction_decoder_pt_4_4) | instruction_decoder_pt_1_1)
    s1_sel <= (_s1_sel_139 | instruction_decoder_pt_0_0)
    _s2_vld_140 = ((instruction_decoder_pt_222_222 | instruction_decoder_pt_192_192) | instruction_decoder_pt_190_190)
    _s2_vld_141 = (((_s2_vld_140 | instruction_decoder_pt_168_168) | instruction_decoder_pt_167_167) | instruction_decoder_pt_165_165)
    _s2_vld_142 = (((_s2_vld_141 | instruction_decoder_pt_159_159) | instruction_decoder_pt_158_158) | instruction_decoder_pt_157_157)
    _s2_vld_143 = (((_s2_vld_142 | instruction_decoder_pt_156_156) | instruction_decoder_pt_153_153) | instruction_decoder_pt_151_151)
    _s2_vld_144 = (((_s2_vld_143 | instruction_decoder_pt_145_145) | instruction_decoder_pt_144_144) | instruction_decoder_pt_142_142)
    _s2_vld_145 = (((_s2_vld_144 | instruction_decoder_pt_140_140) | instruction_decoder_pt_139_139) | instruction_decoder_pt_137_137)
    _s2_vld_146 = (((_s2_vld_145 | instruction_decoder_pt_136_136) | instruction_decoder_pt_134_134) | instruction_decoder_pt_130_130)
    _s2_vld_147 = (((_s2_vld_146 | instruction_decoder_pt_128_128) | instruction_decoder_pt_126_126) | instruction_decoder_pt_125_125)
    _s2_vld_148 = (((_s2_vld_147 | instruction_decoder_pt_124_124) | instruction_decoder_pt_123_123) | instruction_decoder_pt_122_122)
    _s2_vld_149 = (((_s2_vld_148 | instruction_decoder_pt_116_116) | instruction_decoder_pt_115_115) | instruction_decoder_pt_114_114)
    _s2_vld_150 = (((_s2_vld_149 | instruction_decoder_pt_113_113) | instruction_decoder_pt_112_112) | instruction_decoder_pt_111_111)
    _s2_vld_151 = (((_s2_vld_150 | instruction_decoder_pt_110_110) | instruction_decoder_pt_107_107) | instruction_decoder_pt_105_105)
    _s2_vld_152 = (((_s2_vld_151 | instruction_decoder_pt_104_104) | instruction_decoder_pt_103_103) | instruction_decoder_pt_102_102)
    _s2_vld_153 = (((_s2_vld_152 | instruction_decoder_pt_101_101) | instruction_decoder_pt_100_100) | instruction_decoder_pt_99_99)
    _s2_vld_154 = (((_s2_vld_153 | instruction_decoder_pt_98_98) | instruction_decoder_pt_96_96) | instruction_decoder_pt_95_95)
    _s2_vld_155 = (((_s2_vld_154 | instruction_decoder_pt_94_94) | instruction_decoder_pt_92_92) | instruction_decoder_pt_89_89)
    _s2_vld_156 = (((_s2_vld_155 | instruction_decoder_pt_88_88) | instruction_decoder_pt_87_87) | instruction_decoder_pt_86_86)
    _s2_vld_157 = (((_s2_vld_156 | instruction_decoder_pt_85_85) | instruction_decoder_pt_80_80) | instruction_decoder_pt_78_78)
    _s2_vld_158 = (((_s2_vld_157 | instruction_decoder_pt_77_77) | instruction_decoder_pt_75_75) | instruction_decoder_pt_74_74)
    _s2_vld_159 = (((_s2_vld_158 | instruction_decoder_pt_72_72) | instruction_decoder_pt_70_70) | instruction_decoder_pt_69_69)
    _s2_vld_160 = (((_s2_vld_159 | instruction_decoder_pt_68_68) | instruction_decoder_pt_67_67) | instruction_decoder_pt_66_66)
    _s2_vld_161 = (((_s2_vld_160 | instruction_decoder_pt_65_65) | instruction_decoder_pt_64_64) | instruction_decoder_pt_63_63)
    _s2_vld_162 = (((_s2_vld_161 | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61) | instruction_decoder_pt_59_59)
    _s2_vld_163 = (((_s2_vld_162 | instruction_decoder_pt_57_57) | instruction_decoder_pt_56_56) | instruction_decoder_pt_55_55)
    _s2_vld_164 = (((_s2_vld_163 | instruction_decoder_pt_54_54) | instruction_decoder_pt_53_53) | instruction_decoder_pt_52_52)
    s2_vld <= (((_s2_vld_164 | instruction_decoder_pt_41_41) | instruction_decoder_pt_39_39) | instruction_decoder_pt_1_1)
    _s2_sel_165 = ((instruction_decoder_pt_192_192 | instruction_decoder_pt_153_153) | instruction_decoder_pt_121_121)
    s2_sel <= ((_s2_sel_165 | instruction_decoder_pt_10_10) | instruction_decoder_pt_0_0)
    _s3_vld_166 = ((instruction_decoder_pt_201_201 | instruction_decoder_pt_188_188) | instruction_decoder_pt_149_149)
    _s3_vld_167 = (((_s3_vld_166 | instruction_decoder_pt_134_134) | instruction_decoder_pt_126_126) | instruction_decoder_pt_113_113)
    _s3_vld_168 = (((_s3_vld_167 | instruction_decoder_pt_107_107) | instruction_decoder_pt_103_103) | instruction_decoder_pt_101_101)
    _s3_vld_169 = (((_s3_vld_168 | instruction_decoder_pt_85_85) | instruction_decoder_pt_75_75) | instruction_decoder_pt_67_67)
    _s3_vld_170 = (((_s3_vld_169 | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61) | instruction_decoder_pt_55_55)
    _s3_vld_171 = (((_s3_vld_170 | instruction_decoder_pt_54_54) | instruction_decoder_pt_44_44) | instruction_decoder_pt_38_38)
    _s3_vld_172 = (((_s3_vld_171 | instruction_decoder_pt_16_16) | instruction_decoder_pt_15_15) | instruction_decoder_pt_7_7)
    s3_vld <= (_s3_vld_172 | instruction_decoder_pt_6_6)
    _issue_lq_173 = ((instruction_decoder_pt_160_160 | instruction_decoder_pt_159_159) | instruction_decoder_pt_149_149)
    _issue_lq_174 = (((_issue_lq_173 | instruction_decoder_pt_147_147) | instruction_decoder_pt_146_146) | instruction_decoder_pt_141_141)
    _issue_lq_175 = (((_issue_lq_174 | instruction_decoder_pt_140_140) | instruction_decoder_pt_139_139) | instruction_decoder_pt_136_136)
    _issue_lq_176 = (((_issue_lq_175 | instruction_decoder_pt_134_134) | instruction_decoder_pt_131_131) | instruction_decoder_pt_130_130)
    _issue_lq_177 = (((_issue_lq_176 | instruction_decoder_pt_127_127) | instruction_decoder_pt_126_126) | instruction_decoder_pt_123_123)
    _issue_lq_178 = (((_issue_lq_177 | instruction_decoder_pt_120_120) | instruction_decoder_pt_117_117) | instruction_decoder_pt_115_115)
    _issue_lq_179 = (((_issue_lq_178 | instruction_decoder_pt_114_114) | instruction_decoder_pt_113_113) | instruction_decoder_pt_112_112)
    _issue_lq_180 = (((_issue_lq_179 | instruction_decoder_pt_110_110) | instruction_decoder_pt_103_103) | instruction_decoder_pt_101_101)
    _issue_lq_181 = (((_issue_lq_180 | instruction_decoder_pt_99_99) | instruction_decoder_pt_96_96) | instruction_decoder_pt_94_94)
    _issue_lq_182 = (((_issue_lq_181 | instruction_decoder_pt_92_92) | instruction_decoder_pt_85_85) | instruction_decoder_pt_83_83)
    _issue_lq_183 = (((_issue_lq_182 | instruction_decoder_pt_80_80) | instruction_decoder_pt_78_78) | instruction_decoder_pt_75_75)
    _issue_lq_184 = (((_issue_lq_183 | instruction_decoder_pt_74_74) | instruction_decoder_pt_70_70) | instruction_decoder_pt_69_69)
    _issue_lq_185 = (((_issue_lq_184 | instruction_decoder_pt_67_67) | instruction_decoder_pt_66_66) | instruction_decoder_pt_63_63)
    _issue_lq_186 = (((_issue_lq_185 | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61) | instruction_decoder_pt_59_59)
    _issue_lq_187 = (((_issue_lq_186 | instruction_decoder_pt_58_58) | instruction_decoder_pt_55_55) | instruction_decoder_pt_54_54)
    _issue_lq_188 = (((_issue_lq_187 | instruction_decoder_pt_53_53) | instruction_decoder_pt_52_52) | instruction_decoder_pt_44_44)
    _issue_lq_189 = (((_issue_lq_188 | instruction_decoder_pt_42_42) | instruction_decoder_pt_38_38) | instruction_decoder_pt_16_16)
    _issue_lq_190 = (((_issue_lq_189 | instruction_decoder_pt_15_15) | instruction_decoder_pt_13_13) | instruction_decoder_pt_9_9)
    issue_lq <= (((_issue_lq_190 | instruction_decoder_pt_8_8) | instruction_decoder_pt_7_7) | instruction_decoder_pt_6_6)
    _issue_sq_191 = ((instruction_decoder_pt_190_190 | instruction_decoder_pt_168_168) | instruction_decoder_pt_160_160)
    _issue_sq_192 = (((_issue_sq_191 | instruction_decoder_pt_159_159) | instruction_decoder_pt_147_147) | instruction_decoder_pt_146_146)
    _issue_sq_193 = (((_issue_sq_192 | instruction_decoder_pt_141_141) | instruction_decoder_pt_134_134) | instruction_decoder_pt_131_131)
    _issue_sq_194 = (((_issue_sq_193 | instruction_decoder_pt_126_126) | instruction_decoder_pt_123_123) | instruction_decoder_pt_114_114)
    _issue_sq_195 = (((_issue_sq_194 | instruction_decoder_pt_113_113) | instruction_decoder_pt_103_103) | instruction_decoder_pt_101_101)
    _issue_sq_196 = (((_issue_sq_195 | instruction_decoder_pt_96_96) | instruction_decoder_pt_92_92) | instruction_decoder_pt_85_85)
    _issue_sq_197 = (((_issue_sq_196 | instruction_decoder_pt_78_78) | instruction_decoder_pt_75_75) | instruction_decoder_pt_67_67)
    _issue_sq_198 = (((_issue_sq_197 | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61) | instruction_decoder_pt_55_55)
    _issue_sq_199 = (((_issue_sq_198 | instruction_decoder_pt_54_54) | instruction_decoder_pt_44_44) | instruction_decoder_pt_38_38)
    _issue_sq_200 = (((_issue_sq_199 | instruction_decoder_pt_16_16) | instruction_decoder_pt_15_15) | instruction_decoder_pt_7_7)
    issue_sq <= (_issue_sq_200 | instruction_decoder_pt_6_6)
    _issue_fx0_201 = ((instruction_decoder_pt_222_222 | instruction_decoder_pt_221_221) | instruction_decoder_pt_204_204)
    _issue_fx0_202 = (((_issue_fx0_201 | instruction_decoder_pt_202_202) | instruction_decoder_pt_200_200) | instruction_decoder_pt_199_199)
    _issue_fx0_203 = (((_issue_fx0_202 | instruction_decoder_pt_198_198) | instruction_decoder_pt_197_197) | instruction_decoder_pt_196_196)
    _issue_fx0_204 = (((_issue_fx0_203 | instruction_decoder_pt_195_195) | instruction_decoder_pt_194_194) | instruction_decoder_pt_193_193)
    _issue_fx0_205 = (((_issue_fx0_204 | instruction_decoder_pt_187_187) | instruction_decoder_pt_186_186) | instruction_decoder_pt_183_183)
    _issue_fx0_206 = (((_issue_fx0_205 | instruction_decoder_pt_182_182) | instruction_decoder_pt_181_181) | instruction_decoder_pt_180_180)
    _issue_fx0_207 = (((_issue_fx0_206 | instruction_decoder_pt_179_179) | instruction_decoder_pt_169_169) | instruction_decoder_pt_167_167)
    _issue_fx0_208 = (((_issue_fx0_207 | instruction_decoder_pt_166_166) | instruction_decoder_pt_165_165) | instruction_decoder_pt_156_156)
    _issue_fx0_209 = (((_issue_fx0_208 | instruction_decoder_pt_154_154) | instruction_decoder_pt_152_152) | instruction_decoder_pt_151_151)
    _issue_fx0_210 = (((_issue_fx0_209 | instruction_decoder_pt_150_150) | instruction_decoder_pt_145_145) | instruction_decoder_pt_143_143)
    _issue_fx0_211 = (((_issue_fx0_210 | instruction_decoder_pt_142_142) | instruction_decoder_pt_138_138) | instruction_decoder_pt_135_135)
    _issue_fx0_212 = (((_issue_fx0_211 | instruction_decoder_pt_133_133) | instruction_decoder_pt_129_129) | instruction_decoder_pt_128_128)
    _issue_fx0_213 = (((_issue_fx0_212 | instruction_decoder_pt_125_125) | instruction_decoder_pt_124_124) | instruction_decoder_pt_122_122)
    _issue_fx0_214 = (((_issue_fx0_213 | instruction_decoder_pt_121_121) | instruction_decoder_pt_119_119) | instruction_decoder_pt_118_118)
    _issue_fx0_215 = (((_issue_fx0_214 | instruction_decoder_pt_111_111) | instruction_decoder_pt_108_108) | instruction_decoder_pt_107_107)
    _issue_fx0_216 = (((_issue_fx0_215 | instruction_decoder_pt_106_106) | instruction_decoder_pt_105_105) | instruction_decoder_pt_104_104)
    _issue_fx0_217 = (((_issue_fx0_216 | instruction_decoder_pt_102_102) | instruction_decoder_pt_100_100) | instruction_decoder_pt_98_98)
    _issue_fx0_218 = (((_issue_fx0_217 | instruction_decoder_pt_97_97) | instruction_decoder_pt_95_95) | instruction_decoder_pt_93_93)
    _issue_fx0_219 = (((_issue_fx0_218 | instruction_decoder_pt_91_91) | instruction_decoder_pt_90_90) | instruction_decoder_pt_89_89)
    _issue_fx0_220 = (((_issue_fx0_219 | instruction_decoder_pt_88_88) | instruction_decoder_pt_87_87) | instruction_decoder_pt_86_86)
    _issue_fx0_221 = (((_issue_fx0_220 | instruction_decoder_pt_84_84) | instruction_decoder_pt_82_82) | instruction_decoder_pt_81_81)
    _issue_fx0_222 = (((_issue_fx0_221 | instruction_decoder_pt_79_79) | instruction_decoder_pt_77_77) | instruction_decoder_pt_76_76)
    _issue_fx0_223 = (((_issue_fx0_222 | instruction_decoder_pt_72_72) | instruction_decoder_pt_68_68) | instruction_decoder_pt_64_64)
    _issue_fx0_224 = (((_issue_fx0_223 | instruction_decoder_pt_60_60) | instruction_decoder_pt_57_57) | instruction_decoder_pt_56_56)
    _issue_fx0_225 = (((_issue_fx0_224 | instruction_decoder_pt_41_41) | instruction_decoder_pt_40_40) | instruction_decoder_pt_39_39)
    _issue_fx0_226 = (((_issue_fx0_225 | instruction_decoder_pt_22_22) | instruction_decoder_pt_12_12) | instruction_decoder_pt_11_11)
    _issue_fx0_227 = (((_issue_fx0_226 | instruction_decoder_pt_10_10) | instruction_decoder_pt_5_5) | instruction_decoder_pt_4_4)
    _issue_fx0_228 = (((_issue_fx0_227 | instruction_decoder_pt_3_3) | instruction_decoder_pt_2_2) | instruction_decoder_pt_1_1)
    issue_fx0 <= (_issue_fx0_228 | instruction_decoder_pt_0_0)
    _issue_fx1_229 = ((instruction_decoder_pt_201_201 | instruction_decoder_pt_190_190) | instruction_decoder_pt_188_188)
    _issue_fx1_230 = (((_issue_fx1_229 | instruction_decoder_pt_134_134) | instruction_decoder_pt_129_129) | instruction_decoder_pt_128_128)
    _issue_fx1_231 = (((_issue_fx1_230 | instruction_decoder_pt_126_126) | instruction_decoder_pt_118_118) | instruction_decoder_pt_113_113)
    _issue_fx1_232 = (((_issue_fx1_231 | instruction_decoder_pt_105_105) | instruction_decoder_pt_104_104) | instruction_decoder_pt_103_103)
    _issue_fx1_233 = (((_issue_fx1_232 | instruction_decoder_pt_101_101) | instruction_decoder_pt_100_100) | instruction_decoder_pt_93_93)
    _issue_fx1_234 = (((_issue_fx1_233 | instruction_decoder_pt_91_91) | instruction_decoder_pt_88_88) | instruction_decoder_pt_87_87)
    _issue_fx1_235 = (((_issue_fx1_234 | instruction_decoder_pt_86_86) | instruction_decoder_pt_85_85) | instruction_decoder_pt_84_84)
    _issue_fx1_236 = (((_issue_fx1_235 | instruction_decoder_pt_81_81) | instruction_decoder_pt_79_79) | instruction_decoder_pt_77_77)
    _issue_fx1_237 = (((_issue_fx1_236 | instruction_decoder_pt_75_75) | instruction_decoder_pt_72_72) | instruction_decoder_pt_68_68)
    _issue_fx1_238 = (((_issue_fx1_237 | instruction_decoder_pt_67_67) | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61)
    _issue_fx1_239 = (((_issue_fx1_238 | instruction_decoder_pt_60_60) | instruction_decoder_pt_57_57) | instruction_decoder_pt_55_55)
    _issue_fx1_240 = (((_issue_fx1_239 | instruction_decoder_pt_54_54) | instruction_decoder_pt_44_44) | instruction_decoder_pt_41_41)
    _issue_fx1_241 = (((_issue_fx1_240 | instruction_decoder_pt_39_39) | instruction_decoder_pt_38_38) | instruction_decoder_pt_16_16)
    _issue_fx1_242 = (((_issue_fx1_241 | instruction_decoder_pt_15_15) | instruction_decoder_pt_12_12) | instruction_decoder_pt_10_10)
    _issue_fx1_243 = (((_issue_fx1_242 | instruction_decoder_pt_7_7) | instruction_decoder_pt_6_6) | instruction_decoder_pt_5_5)
    _issue_fx1_244 = (((_issue_fx1_243 | instruction_decoder_pt_4_4) | instruction_decoder_pt_3_3) | instruction_decoder_pt_2_2)
    issue_fx1 <= ((_issue_fx1_244 | instruction_decoder_pt_1_1) | instruction_decoder_pt_0_0)
    _ordered_245 = ((instruction_decoder_pt_213_213 | instruction_decoder_pt_210_210) | instruction_decoder_pt_208_208)
    _ordered_246 = (((_ordered_245 | instruction_decoder_pt_205_205) | instruction_decoder_pt_186_186) | instruction_decoder_pt_183_183)
    _ordered_247 = (((_ordered_246 | instruction_decoder_pt_178_178) | instruction_decoder_pt_177_177) | instruction_decoder_pt_176_176)
    _ordered_248 = (((_ordered_247 | instruction_decoder_pt_175_175) | instruction_decoder_pt_174_174) | instruction_decoder_pt_173_173)
    _ordered_249 = (((_ordered_248 | instruction_decoder_pt_172_172) | instruction_decoder_pt_170_170) | instruction_decoder_pt_166_166)
    _ordered_250 = (((_ordered_249 | instruction_decoder_pt_163_163) | instruction_decoder_pt_158_158) | instruction_decoder_pt_156_156)
    _ordered_251 = (((_ordered_250 | instruction_decoder_pt_153_153) | instruction_decoder_pt_150_150) | instruction_decoder_pt_142_142)
    _ordered_252 = (((_ordered_251 | instruction_decoder_pt_138_138) | instruction_decoder_pt_133_133) | instruction_decoder_pt_107_107)
    _ordered_253 = (((_ordered_252 | instruction_decoder_pt_98_98) | instruction_decoder_pt_95_95) | instruction_decoder_pt_90_90)
    _ordered_254 = (((_ordered_253 | instruction_decoder_pt_89_89) | instruction_decoder_pt_71_71) | instruction_decoder_pt_64_64)
    ordered <= (_ordered_254 | instruction_decoder_pt_56_56)
    _spec_255 = ((instruction_decoder_pt_146_146 | instruction_decoder_pt_144_144) | instruction_decoder_pt_140_140)
    _spec_256 = (((_spec_255 | instruction_decoder_pt_139_139) | instruction_decoder_pt_137_137) | instruction_decoder_pt_136_136)
    _spec_257 = (((_spec_256 | instruction_decoder_pt_134_134) | instruction_decoder_pt_130_130) | instruction_decoder_pt_127_127)
    _spec_258 = (((_spec_257 | instruction_decoder_pt_126_126) | instruction_decoder_pt_123_123) | instruction_decoder_pt_115_115)
    _spec_259 = (((_spec_258 | instruction_decoder_pt_114_114) | instruction_decoder_pt_113_113) | instruction_decoder_pt_112_112)
    _spec_260 = (((_spec_259 | instruction_decoder_pt_110_110) | instruction_decoder_pt_103_103) | instruction_decoder_pt_101_101)
    _spec_261 = (((_spec_260 | instruction_decoder_pt_99_99) | instruction_decoder_pt_96_96) | instruction_decoder_pt_94_94)
    _spec_262 = (((_spec_261 | instruction_decoder_pt_92_92) | instruction_decoder_pt_85_85) | instruction_decoder_pt_83_83)
    _spec_263 = (((_spec_262 | instruction_decoder_pt_80_80) | instruction_decoder_pt_78_78) | instruction_decoder_pt_75_75)
    _spec_264 = (((_spec_263 | instruction_decoder_pt_74_74) | instruction_decoder_pt_70_70) | instruction_decoder_pt_69_69)
    _spec_265 = (((_spec_264 | instruction_decoder_pt_67_67) | instruction_decoder_pt_66_66) | instruction_decoder_pt_63_63)
    _spec_266 = (((_spec_265 | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61) | instruction_decoder_pt_59_59)
    _spec_267 = (((_spec_266 | instruction_decoder_pt_58_58) | instruction_decoder_pt_55_55) | instruction_decoder_pt_54_54)
    _spec_268 = (((_spec_267 | instruction_decoder_pt_53_53) | instruction_decoder_pt_52_52) | instruction_decoder_pt_44_44)
    _spec_269 = (((_spec_268 | instruction_decoder_pt_42_42) | instruction_decoder_pt_38_38) | instruction_decoder_pt_16_16)
    _spec_270 = (((_spec_269 | instruction_decoder_pt_15_15) | instruction_decoder_pt_13_13) | instruction_decoder_pt_9_9)
    spec <= (((_spec_270 | instruction_decoder_pt_8_8) | instruction_decoder_pt_7_7) | instruction_decoder_pt_6_6)
    _isload_271 = ((instruction_decoder_pt_140_140 | instruction_decoder_pt_136_136) | instruction_decoder_pt_130_130)
    _isload_272 = (((_isload_271 | instruction_decoder_pt_117_117) | instruction_decoder_pt_112_112) | instruction_decoder_pt_110_110)
    _isload_273 = (((_isload_272 | instruction_decoder_pt_99_99) | instruction_decoder_pt_94_94) | instruction_decoder_pt_80_80)
    _isload_274 = (((_isload_273 | instruction_decoder_pt_74_74) | instruction_decoder_pt_73_73) | instruction_decoder_pt_70_70)
    _isload_275 = (((_isload_274 | instruction_decoder_pt_69_69) | instruction_decoder_pt_66_66) | instruction_decoder_pt_59_59)
    _isload_276 = (((_isload_275 | instruction_decoder_pt_53_53) | instruction_decoder_pt_52_52) | instruction_decoder_pt_42_42)
    isload <= (_isload_276 | instruction_decoder_pt_13_13)
    _zero_r0_277 = ((instruction_decoder_pt_189_189 | instruction_decoder_pt_168_168) | instruction_decoder_pt_157_157)
    _zero_r0_278 = (((_zero_r0_277 | instruction_decoder_pt_144_144) | instruction_decoder_pt_142_142) | instruction_decoder_pt_140_140)
    _zero_r0_279 = (((_zero_r0_278 | instruction_decoder_pt_137_137) | instruction_decoder_pt_136_136) | instruction_decoder_pt_134_134)
    _zero_r0_280 = (((_zero_r0_279 | instruction_decoder_pt_130_130) | instruction_decoder_pt_126_126) | instruction_decoder_pt_123_123)
    _zero_r0_281 = (((_zero_r0_280 | instruction_decoder_pt_114_114) | instruction_decoder_pt_113_113) | instruction_decoder_pt_112_112)
    _zero_r0_282 = (((_zero_r0_281 | instruction_decoder_pt_110_110) | instruction_decoder_pt_107_107) | instruction_decoder_pt_103_103)
    _zero_r0_283 = (((_zero_r0_282 | instruction_decoder_pt_101_101) | instruction_decoder_pt_99_99) | instruction_decoder_pt_98_98)
    _zero_r0_284 = (((_zero_r0_283 | instruction_decoder_pt_96_96) | instruction_decoder_pt_95_95) | instruction_decoder_pt_94_94)
    _zero_r0_285 = (((_zero_r0_284 | instruction_decoder_pt_92_92) | instruction_decoder_pt_89_89) | instruction_decoder_pt_83_83)
    _zero_r0_286 = (((_zero_r0_285 | instruction_decoder_pt_80_80) | instruction_decoder_pt_78_78) | instruction_decoder_pt_75_75)
    _zero_r0_287 = (((_zero_r0_286 | instruction_decoder_pt_74_74) | instruction_decoder_pt_70_70) | instruction_decoder_pt_69_69)
    _zero_r0_288 = (((_zero_r0_287 | instruction_decoder_pt_67_67) | instruction_decoder_pt_66_66) | instruction_decoder_pt_59_59)
    _zero_r0_289 = (((_zero_r0_288 | instruction_decoder_pt_55_55) | instruction_decoder_pt_54_54) | instruction_decoder_pt_53_53)
    _zero_r0_290 = (((_zero_r0_289 | instruction_decoder_pt_52_52) | instruction_decoder_pt_44_44) | instruction_decoder_pt_42_42)
    _zero_r0_291 = (((_zero_r0_290 | instruction_decoder_pt_39_39) | instruction_decoder_pt_16_16) | instruction_decoder_pt_15_15)
    zero_r0 <= (((_zero_r0_291 | instruction_decoder_pt_13_13) | instruction_decoder_pt_8_8) | instruction_decoder_pt_5_5)
    _dec_val_292 = ((instruction_decoder_pt_222_222 | instruction_decoder_pt_221_221) | instruction_decoder_pt_216_216)
    _dec_val_293 = (((_dec_val_292 | instruction_decoder_pt_213_213) | instruction_decoder_pt_209_209) | instruction_decoder_pt_208_208)
    _dec_val_294 = (((_dec_val_293 | instruction_decoder_pt_207_207) | instruction_decoder_pt_204_204) | instruction_decoder_pt_202_202)
    _dec_val_295 = (((_dec_val_294 | instruction_decoder_pt_187_187) | instruction_decoder_pt_186_186) | instruction_decoder_pt_183_183)
    _dec_val_296 = (((_dec_val_295 | instruction_decoder_pt_182_182) | instruction_decoder_pt_181_181) | instruction_decoder_pt_180_180)
    _dec_val_297 = (((_dec_val_296 | instruction_decoder_pt_179_179) | instruction_decoder_pt_169_169) | instruction_decoder_pt_167_167)
    _dec_val_298 = (((_dec_val_297 | instruction_decoder_pt_166_166) | instruction_decoder_pt_165_165) | instruction_decoder_pt_163_163)
    _dec_val_299 = (((_dec_val_298 | instruction_decoder_pt_160_160) | instruction_decoder_pt_159_159) | instruction_decoder_pt_157_157)
    _dec_val_300 = (((_dec_val_299 | instruction_decoder_pt_156_156) | instruction_decoder_pt_154_154) | instruction_decoder_pt_153_153)
    _dec_val_301 = (((_dec_val_300 | instruction_decoder_pt_152_152) | instruction_decoder_pt_151_151) | instruction_decoder_pt_150_150)
    _dec_val_302 = (((_dec_val_301 | instruction_decoder_pt_149_149) | instruction_decoder_pt_147_147) | instruction_decoder_pt_145_145)
    _dec_val_303 = (((_dec_val_302 | instruction_decoder_pt_143_143) | instruction_decoder_pt_142_142) | instruction_decoder_pt_141_141)
    _dec_val_304 = (((_dec_val_303 | instruction_decoder_pt_140_140) | instruction_decoder_pt_139_139) | instruction_decoder_pt_136_136)
    _dec_val_305 = (((_dec_val_304 | instruction_decoder_pt_135_135) | instruction_decoder_pt_134_134) | instruction_decoder_pt_133_133)
    _dec_val_306 = (((_dec_val_305 | instruction_decoder_pt_132_132) | instruction_decoder_pt_131_131) | instruction_decoder_pt_130_130)
    _dec_val_307 = (((_dec_val_306 | instruction_decoder_pt_129_129) | instruction_decoder_pt_128_128) | instruction_decoder_pt_127_127)
    _dec_val_308 = (((_dec_val_307 | instruction_decoder_pt_126_126) | instruction_decoder_pt_125_125) | instruction_decoder_pt_124_124)
    _dec_val_309 = (((_dec_val_308 | instruction_decoder_pt_123_123) | instruction_decoder_pt_122_122) | instruction_decoder_pt_121_121)
    _dec_val_310 = (((_dec_val_309 | instruction_decoder_pt_120_120) | instruction_decoder_pt_119_119) | instruction_decoder_pt_118_118)
    _dec_val_311 = (((_dec_val_310 | instruction_decoder_pt_117_117) | instruction_decoder_pt_115_115) | instruction_decoder_pt_114_114)
    _dec_val_312 = (((_dec_val_311 | instruction_decoder_pt_113_113) | instruction_decoder_pt_112_112) | instruction_decoder_pt_111_111)
    _dec_val_313 = (((_dec_val_312 | instruction_decoder_pt_110_110) | instruction_decoder_pt_109_109) | instruction_decoder_pt_108_108)
    _dec_val_314 = (((_dec_val_313 | instruction_decoder_pt_107_107) | instruction_decoder_pt_106_106) | instruction_decoder_pt_105_105)
    _dec_val_315 = (((_dec_val_314 | instruction_decoder_pt_104_104) | instruction_decoder_pt_103_103) | instruction_decoder_pt_102_102)
    _dec_val_316 = (((_dec_val_315 | instruction_decoder_pt_101_101) | instruction_decoder_pt_100_100) | instruction_decoder_pt_99_99)
    _dec_val_317 = (((_dec_val_316 | instruction_decoder_pt_98_98) | instruction_decoder_pt_97_97) | instruction_decoder_pt_96_96)
    _dec_val_318 = (((_dec_val_317 | instruction_decoder_pt_95_95) | instruction_decoder_pt_94_94) | instruction_decoder_pt_93_93)
    _dec_val_319 = (((_dec_val_318 | instruction_decoder_pt_92_92) | instruction_decoder_pt_91_91) | instruction_decoder_pt_90_90)
    _dec_val_320 = (((_dec_val_319 | instruction_decoder_pt_89_89) | instruction_decoder_pt_88_88) | instruction_decoder_pt_87_87)
    _dec_val_321 = (((_dec_val_320 | instruction_decoder_pt_86_86) | instruction_decoder_pt_85_85) | instruction_decoder_pt_84_84)
    _dec_val_322 = (((_dec_val_321 | instruction_decoder_pt_83_83) | instruction_decoder_pt_82_82) | instruction_decoder_pt_81_81)
    _dec_val_323 = (((_dec_val_322 | instruction_decoder_pt_80_80) | instruction_decoder_pt_79_79) | instruction_decoder_pt_78_78)
    _dec_val_324 = (((_dec_val_323 | instruction_decoder_pt_77_77) | instruction_decoder_pt_76_76) | instruction_decoder_pt_75_75)
    _dec_val_325 = (((_dec_val_324 | instruction_decoder_pt_74_74) | instruction_decoder_pt_72_72) | instruction_decoder_pt_71_71)
    _dec_val_326 = (((_dec_val_325 | instruction_decoder_pt_70_70) | instruction_decoder_pt_69_69) | instruction_decoder_pt_68_68)
    _dec_val_327 = (((_dec_val_326 | instruction_decoder_pt_67_67) | instruction_decoder_pt_66_66) | instruction_decoder_pt_64_64)
    _dec_val_328 = (((_dec_val_327 | instruction_decoder_pt_63_63) | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61)
    _dec_val_329 = (((_dec_val_328 | instruction_decoder_pt_60_60) | instruction_decoder_pt_59_59) | instruction_decoder_pt_58_58)
    _dec_val_330 = (((_dec_val_329 | instruction_decoder_pt_57_57) | instruction_decoder_pt_56_56) | instruction_decoder_pt_55_55)
    _dec_val_331 = (((_dec_val_330 | instruction_decoder_pt_54_54) | instruction_decoder_pt_53_53) | instruction_decoder_pt_52_52)
    _dec_val_332 = (((_dec_val_331 | instruction_decoder_pt_44_44) | instruction_decoder_pt_42_42) | instruction_decoder_pt_41_41)
    _dec_val_333 = (((_dec_val_332 | instruction_decoder_pt_40_40) | instruction_decoder_pt_39_39) | instruction_decoder_pt_38_38)
    _dec_val_334 = (((_dec_val_333 | instruction_decoder_pt_22_22) | instruction_decoder_pt_16_16) | instruction_decoder_pt_15_15)
    _dec_val_335 = (((_dec_val_334 | instruction_decoder_pt_13_13) | instruction_decoder_pt_12_12) | instruction_decoder_pt_11_11)
    _dec_val_336 = (((_dec_val_335 | instruction_decoder_pt_10_10) | instruction_decoder_pt_9_9) | instruction_decoder_pt_8_8)
    _dec_val_337 = (((_dec_val_336 | instruction_decoder_pt_7_7) | instruction_decoder_pt_6_6) | instruction_decoder_pt_5_5)
    _dec_val_338 = (((_dec_val_337 | instruction_decoder_pt_4_4) | instruction_decoder_pt_3_3) | instruction_decoder_pt_2_2)
    dec_val <= ((_dec_val_338 | instruction_decoder_pt_1_1) | instruction_decoder_pt_0_0)
    _async_block_339 = ((instruction_decoder_pt_186_186 | instruction_decoder_pt_183_183) | instruction_decoder_pt_166_166)
    _async_block_340 = (((_async_block_339 | instruction_decoder_pt_156_156) | instruction_decoder_pt_150_150) | instruction_decoder_pt_142_142)
    _async_block_341 = (((_async_block_340 | instruction_decoder_pt_138_138) | instruction_decoder_pt_121_121) | instruction_decoder_pt_107_107)
    _async_block_342 = (((_async_block_341 | instruction_decoder_pt_98_98) | instruction_decoder_pt_95_95) | instruction_decoder_pt_90_90)
    async_block <= (_async_block_342 | instruction_decoder_pt_89_89)
    _np1_flush_343 = ((instruction_decoder_pt_221_221 | instruction_decoder_pt_220_220) | instruction_decoder_pt_219_219)
    _np1_flush_344 = (((_np1_flush_343 | instruction_decoder_pt_218_218) | instruction_decoder_pt_216_216) | instruction_decoder_pt_212_212)
    _np1_flush_345 = (((_np1_flush_344 | instruction_decoder_pt_211_211) | instruction_decoder_pt_183_183) | instruction_decoder_pt_166_166)
    _np1_flush_346 = (((_np1_flush_345 | instruction_decoder_pt_160_160) | instruction_decoder_pt_126_126) | instruction_decoder_pt_113_113)
    np1_flush <= (((_np1_flush_346 | instruction_decoder_pt_107_107) | instruction_decoder_pt_98_98) | instruction_decoder_pt_89_89)
    _core_block_347 = ((instruction_decoder_pt_212_212 | instruction_decoder_pt_107_107) | instruction_decoder_pt_98_98)
    core_block <= (_core_block_347 | instruction_decoder_pt_89_89)
    _no_ram_348 = ((instruction_decoder_pt_215_215 | instruction_decoder_pt_209_209) | instruction_decoder_pt_207_207)
    _no_ram_349 = (((_no_ram_348 | instruction_decoder_pt_139_139) | instruction_decoder_pt_115_115) | instruction_decoder_pt_83_83)
    _no_ram_350 = (((_no_ram_349 | instruction_decoder_pt_63_63) | instruction_decoder_pt_58_58) | instruction_decoder_pt_9_9)
    no_ram <= (_no_ram_350 | instruction_decoder_pt_8_8)
    _no_pre_351 = ((instruction_decoder_pt_134_134 | instruction_decoder_pt_126_126) | instruction_decoder_pt_113_113)
    _no_pre_352 = (((_no_pre_351 | instruction_decoder_pt_103_103) | instruction_decoder_pt_101_101) | instruction_decoder_pt_85_85)
    _no_pre_353 = (((_no_pre_352 | instruction_decoder_pt_75_75) | instruction_decoder_pt_67_67) | instruction_decoder_pt_62_62)
    _no_pre_354 = (((_no_pre_353 | instruction_decoder_pt_61_61) | instruction_decoder_pt_55_55) | instruction_decoder_pt_54_54)
    _no_pre_355 = (((_no_pre_354 | instruction_decoder_pt_44_44) | instruction_decoder_pt_38_38) | instruction_decoder_pt_16_16)
    no_pre <= (((_no_pre_355 | instruction_decoder_pt_15_15) | instruction_decoder_pt_7_7) | instruction_decoder_pt_6_6)
    self.SPR_addr <= lit(0, width: 6)
    iu5_vld_woaxu <= iu4_instr_vld
    iu5_ucode_woaxu <= iu4_instr_ucode
    iu5_2ucode_woaxu <= iu4_instr_2ucode
    iu5_fuse_nop_woaxu <= iu4_fuse_nop
    iu5_rte_lq_woaxu <= (issue_lq | mtspr_trace_val)
    iu5_rte_sq_woaxu <= (issue_sq | mtspr_trace_val)
    iu5_rte_fx0_woaxu <= ((((issue_fx0 | or_ppr32_val) & (~mtspr_trace_val)) & (~iu4_fuse_nop)) & (~spr_nop))
    iu5_rte_fx1_woaxu <= ((issue_fx1 & (~or_ppr32_val)) & (~iu4_fuse_nop))
    iu5_rte_axu0_woaxu <= lit(0, width: 1)
    iu5_rte_axu1_woaxu <= lit(0, width: 1)
    iu5_valop_woaxu <= dec_val
    iu5_ord_woaxu <= ((((ordered | or_ppr32_val) | iu4_is_mtcpcr) & (~(mfspr_tar | mtspr_tar))) & (~mtspr_trace_val))
    iu5_cord_woaxu <= erativax_val
    iu5_spec_woaxu <= spec
    iu5_type_fp_woaxu <= lit(0, width: 1)
    iu5_type_ap_woaxu <= lit(0, width: 1)
    iu5_type_spv_woaxu <= lit(0, width: 1)
    iu5_type_st_woaxu <= lit(0, width: 1)
    iu5_async_block_woaxu <= (((((iu4_fuse_nop | iu4_fuse_val) | iu4_instr_ucode[2]) | async_block) | or_ppr32_val) | mfspr_mmucr1)
    iu5_np1_flush_woaxu <= ((((mtspr_tenc | mtspr_xucr0) | mtspr_ccr0) | np1_flush) | iu4_is_mtcpcr)
    iu5_core_block_woaxu <= (((((tlbwe_with_binv | mtspr_tenc) | mtspr_xucr0) | mtspr_ccr0) | core_block) | iu4_is_mtcpcr)
    iu5_isram_woaxu <= iu4_instr_isram
    iu5_isload_woaxu <= isload
    iu5_isstore_woaxu <= (issue_sq | mtspr_trace_val)
    iu5_instr_woaxu <= iu4_instr
    iu5_ifar_woaxu <= iu4_ifar
    iu5_bta_woaxu <= iu4_bta
    iu5_ilat_woaxu <= mux(((mfspr_tar | mtspr_tar) == lit(1, width: 1)), lit(1, width: 4), latency)
    iu5_t1_v_woaxu <= ((((ta_vld | iu4_fuse_val) & (~(iu4_instr_ucode[1] | or_ppr32_val))) & (~iu4_fuse_nop)) & (~spr_nop))
    _iu5_t1_a_woaxu6_356 = mux((ta_sel == lit(0, width: 1)), cat(iu4_instr_ucode_ext[3], iu4_instr[25..21]), cat(iu4_instr_ucode_ext[3], iu4_instr[20..16]))
    iu5_t1_a_woaxu6 <= mux((iu4_fuse_val == lit(1, width: 1)), cat(lit(0, width: 3), iu4_fuse_cmp[25..23]), _iu5_t1_a_woaxu6_356)
    iu5_t1_t_woaxu <= mux((iu4_fuse_val == lit(1, width: 1)), lit(1, width: 3), lit(0, width: 3))
    iu5_t2_v_woaxu <= (((updatesxer | updatesctr) & (~(iu4_instr_ucode[1] | or_ppr32_val))) & (~iu4_fuse_nop))
    iu5_t2_a_woaxu6 <= self.SPR_addr
    _iu5_t2_t_woaxu_357 = (mux(updatesxer, lit(4, width: 32), lit(0, width: 32)) | mux(updatesctr, lit(3, width: 32), lit(0, width: 32)))
    iu5_t2_t_woaxu <= _iu5_t2_t_woaxu_357.resize(3)
    _iu5_t3_v_woaxu_358 = ((((updatescr & (~iu4_fuse_val)) | updateslr) | mtspr_tar) & (~(iu4_instr_ucode[1] | or_ppr32_val)))
    iu5_t3_v_woaxu <= (_iu5_t3_v_woaxu_358 & (~iu4_fuse_nop))
    _iu5_t3_a_woaxu6_359 = mux((updatescr_sel == lit(2, width: 2)), cat(lit(0, width: 3), iu4_instr[25..23]).resize(32), lit(0, width: 32))
    _iu5_t3_a_woaxu6_360 = mux((iu4_instr[18] & (updatescr_sel == lit(3, width: 2))), lit(1, width: 32), lit(0, width: 32))
    _iu5_t3_a_woaxu6_361 = mux((iu4_instr[17] & (updatescr_sel == lit(3, width: 2))), lit(2, width: 32), lit(0, width: 32))
    _iu5_t3_a_woaxu6_362 = mux((iu4_instr[16] & (updatescr_sel == lit(3, width: 2))), lit(3, width: 32), lit(0, width: 32))
    _iu5_t3_a_woaxu6_363 = mux((iu4_instr[15] & (updatescr_sel == lit(3, width: 2))), lit(4, width: 32), lit(0, width: 32))
    _iu5_t3_a_woaxu6_364 = ((((_iu5_t3_a_woaxu6_359 | _iu5_t3_a_woaxu6_360) | _iu5_t3_a_woaxu6_361) | _iu5_t3_a_woaxu6_362) | _iu5_t3_a_woaxu6_363)
    _iu5_t3_a_woaxu6_365 = mux((iu4_instr[14] & (updatescr_sel == lit(3, width: 2))), lit(5, width: 32), lit(0, width: 32))
    _iu5_t3_a_woaxu6_366 = mux((iu4_instr[13] & (updatescr_sel == lit(3, width: 2))), lit(6, width: 32), lit(0, width: 32))
    _iu5_t3_a_woaxu6_367 = mux((iu4_instr[12] & (updatescr_sel == lit(3, width: 2))), lit(7, width: 32), lit(0, width: 32))
    _iu5_t3_a_woaxu6_368 = ((((_iu5_t3_a_woaxu6_364 | _iu5_t3_a_woaxu6_365) | _iu5_t3_a_woaxu6_366) | _iu5_t3_a_woaxu6_367) | mux(mtspr_tar, lit(1, width: 32), lit(0, width: 32)))
    iu5_t3_a_woaxu6 <= _iu5_t3_a_woaxu6_368.resize(6)
    _iu5_t3_t_woaxu_369 = (mux((updatescr & (~iu4_fuse_val)), lit(1, width: 32), lit(0, width: 32)) | mux((updateslr | mtspr_tar), lit(2, width: 32), lit(0, width: 32)))
    iu5_t3_t_woaxu <= _iu5_t3_t_woaxu_369.resize(3)
    _iu5_s1_v_woaxu_370 = ((((s1_vld & (~(zero_r0 & (iu5_s1_a_woaxu == lit(0, width: 6))))) | useslr) | mfspr_tar) | usescr2)
    iu5_s1_v_woaxu <= (_iu5_s1_v_woaxu_370 | usestar)
    _iu5_s1_a_woaxu6_371 = (((s1_vld == lit(1, width: 1)) & (s1_sel == lit(0, width: 1))) & (iu4_fuse_val == lit(1, width: 1)))
    _iu5_s1_a_woaxu6_372 = (((s1_vld == lit(1, width: 1)) & (s1_sel == lit(0, width: 1))) & (iu4_fuse_val == lit(0, width: 1)))
    _iu5_s1_a_woaxu6_373 = mux((usescr2 == lit(1, width: 1)), cat(lit(0, width: 3), iu4_instr[25..23]).resize(32), mux(((usestar | mfspr_tar) == lit(1, width: 1)), lit(1, width: 32), lit(0, width: 32)))
    _iu5_s1_a_woaxu6_374 = mux(((s1_vld == lit(1, width: 1)) & (s1_sel == lit(1, width: 1))), cat(iu4_instr_ucode_ext[2], iu4_instr[25..21]).resize(32), _iu5_s1_a_woaxu6_373)
    _iu5_s1_a_woaxu6_375 = mux(_iu5_s1_a_woaxu6_372, cat(iu4_instr_ucode_ext[2], iu4_instr[20..16]).resize(32), _iu5_s1_a_woaxu6_374)
    _iu5_s1_a_woaxu6_376 = mux(_iu5_s1_a_woaxu6_371, cat(iu4_instr_ucode_ext[2], iu4_fuse_cmp[20..16]).resize(32), _iu5_s1_a_woaxu6_375)
    iu5_s1_a_woaxu6 <= _iu5_s1_a_woaxu6_376.resize(6)
    _iu5_s1_t_woaxu_377 = mux(((usestar | mfspr_tar) == lit(1, width: 1)), lit(2, width: 3), mux((usescr2 == lit(1, width: 1)), lit(1, width: 3), lit(5, width: 3)))
    iu5_s1_t_woaxu <= mux((s1_vld == lit(1, width: 1)), lit(0, width: 3), mux(((useslr | mfspr_tar) == lit(1, width: 1)), lit(2, width: 3), _iu5_s1_t_woaxu_377))
    iu5_s2_v_woaxu <= ((((s2_vld | usesctr) | usescr2) | (usesxer & s3_vld)) | ((useslr | usestar) & iu4_fuse_val))
    _iu5_s2_a_woaxu6_378 = (((s2_vld == lit(1, width: 1)) & (s2_sel == lit(0, width: 1))) & (iu4_fuse_val == lit(1, width: 1)))
    _iu5_s2_a_woaxu6_379 = (((s2_vld == lit(1, width: 1)) & (s2_sel == lit(0, width: 1))) & (iu4_fuse_val == lit(0, width: 1)))
    _iu5_s2_a_woaxu6_380 = mux(((usestar == lit(1, width: 1)) & (iu4_fuse_val == lit(1, width: 1))), lit(1, width: 32), lit(0, width: 32))
    _iu5_s2_a_woaxu6_381 = mux((usescr2 == lit(1, width: 1)), cat(lit(0, width: 3), iu4_instr[15..13]).resize(32), _iu5_s2_a_woaxu6_380)
    _iu5_s2_a_woaxu6_382 = mux(((s2_vld == lit(1, width: 1)) & (s2_sel == lit(1, width: 1))), cat(iu4_instr_ucode_ext[1], iu4_instr[20..16]).resize(32), _iu5_s2_a_woaxu6_381)
    _iu5_s2_a_woaxu6_383 = mux(_iu5_s2_a_woaxu6_379, cat(iu4_instr_ucode_ext[1], iu4_instr[15..11]).resize(32), _iu5_s2_a_woaxu6_382)
    _iu5_s2_a_woaxu6_384 = mux(_iu5_s2_a_woaxu6_378, cat(iu4_instr_ucode_ext[1], iu4_fuse_cmp[15..11]).resize(32), _iu5_s2_a_woaxu6_383)
    iu5_s2_a_woaxu6 <= _iu5_s2_a_woaxu6_384.resize(6)
    _iu5_s2_t_woaxu_385 = mux(((usestar == lit(1, width: 1)) & (iu4_fuse_val == lit(1, width: 1))), lit(2, width: 3), lit(4, width: 3))
    _iu5_s2_t_woaxu_386 = mux(((useslr == lit(1, width: 1)) & (iu4_fuse_val == lit(1, width: 1))), lit(2, width: 3), _iu5_s2_t_woaxu_385)
    _iu5_s2_t_woaxu_387 = mux((usesctr == lit(1, width: 1)), lit(3, width: 3), mux((usescr2 == lit(1, width: 1)), lit(1, width: 3), _iu5_s2_t_woaxu_386))
    iu5_s2_t_woaxu <= mux((s2_vld == lit(1, width: 1)), lit(0, width: 3), _iu5_s2_t_woaxu_387)
    iu5_s3_v_woaxu <= ((s3_vld | usescr) | usesxer)
    _iu5_s3_a_woaxu6_388 = mux((usescr_sel == lit(1, width: 2)), cat(lit(0, width: 3), iu4_instr[20..18]).resize(32), lit(0, width: 32))
    _iu5_s3_a_woaxu6_389 = mux((usescr_sel == lit(2, width: 2)), cat(lit(0, width: 3), iu4_instr[10..8]).resize(32), lit(0, width: 32))
    _iu5_s3_a_woaxu6_390 = mux(((iu4_instr[18] & (~multi_cr)) & (usescr_sel == lit(3, width: 2))), lit(1, width: 32), lit(0, width: 32))
    _iu5_s3_a_woaxu6_391 = mux(((iu4_instr[17] & (~multi_cr)) & (usescr_sel == lit(3, width: 2))), lit(2, width: 32), lit(0, width: 32))
    _iu5_s3_a_woaxu6_392 = mux(((iu4_instr[16] & (~multi_cr)) & (usescr_sel == lit(3, width: 2))), lit(3, width: 32), lit(0, width: 32))
    _iu5_s3_a_woaxu6_393 = ((((_iu5_s3_a_woaxu6_388 | _iu5_s3_a_woaxu6_389) | _iu5_s3_a_woaxu6_390) | _iu5_s3_a_woaxu6_391) | _iu5_s3_a_woaxu6_392)
    _iu5_s3_a_woaxu6_394 = mux(((iu4_instr[15] & (~multi_cr)) & (usescr_sel == lit(3, width: 2))), lit(4, width: 32), lit(0, width: 32))
    _iu5_s3_a_woaxu6_395 = mux(((iu4_instr[14] & (~multi_cr)) & (usescr_sel == lit(3, width: 2))), lit(5, width: 32), lit(0, width: 32))
    _iu5_s3_a_woaxu6_396 = mux(((iu4_instr[13] & (~multi_cr)) & (usescr_sel == lit(3, width: 2))), lit(6, width: 32), lit(0, width: 32))
    _iu5_s3_a_woaxu6_397 = mux(((iu4_instr[12] & (~multi_cr)) & (usescr_sel == lit(3, width: 2))), lit(7, width: 32), lit(0, width: 32))
    _iu5_s3_a_woaxu6_398 = ((((_iu5_s3_a_woaxu6_393 | _iu5_s3_a_woaxu6_394) | _iu5_s3_a_woaxu6_395) | _iu5_s3_a_woaxu6_396) | _iu5_s3_a_woaxu6_397)
    _iu5_s3_a_woaxu6_399 = mux((s3_vld == lit(1, width: 1)), cat(iu4_instr_ucode_ext[0], iu4_instr[25..21]).resize(32), mux((usescr == lit(1, width: 1)), _iu5_s3_a_woaxu6_398, lit(0, width: 32)))
    iu5_s3_a_woaxu6 <= mux((usesxer == lit(1, width: 1)), lit(0, width: 32), _iu5_s3_a_woaxu6_399).resize(6)
    iu5_s3_t_woaxu <= mux((usesxer == lit(1, width: 1)), lit(4, width: 3), mux((usescr == lit(1, width: 1)), lit(1, width: 3), lit(0, width: 3)))
    iu5_t1_a_woaxu <= iu5_t1_a_woaxu6
    iu5_t2_a_woaxu <= iu5_t2_a_woaxu6
    iu5_t3_a_woaxu <= iu5_t3_a_woaxu6
    iu5_s1_a_woaxu <= iu5_s1_a_woaxu6
    iu5_s2_a_woaxu <= iu5_s2_a_woaxu6
    iu5_s3_a_woaxu <= iu5_s3_a_woaxu6
    iu5_br_pred_woaxu <= iu4_instr_br_pred
    iu5_bh_update_woaxu <= iu4_instr_bh_update
    iu5_bh0_hist_woaxu <= iu4_instr_bh0_hist
    iu5_bh1_hist_woaxu <= iu4_instr_bh1_hist
    iu5_bh2_hist_woaxu <= iu4_instr_bh2_hist
    iu5_gshare_woaxu <= iu4_instr_gshare
    iu5_ls_ptr_woaxu <= iu4_instr_ls_ptr
    iu5_match_woaxu <= iu4_instr_match
    iu5_error_woaxu <= ((iu4_instr_error | ((iu4_instr_isram & no_ram) & naxu).replicate(3)) | ((iu4_instr_isram & au_iu_iu4_no_ram) & axu).replicate(3))
    iu5_btb_entry_woaxu <= iu4_instr_btb_entry
    iu5_btb_hist_woaxu <= iu4_instr_btb_hist
    iu5_bta_val_woaxu <= iu4_instr_bta_val
    naxu <= au_iu_iu4_i_dec_b
    axu <= (~au_iu_iu4_i_dec_b)
    iu5_vld_din <= iu5_vld_woaxu
    _iu5_ucode_din_400 = (mux((naxu == lit(1, width: 1)), iu5_ucode_woaxu.resize(32), lit(0, width: 32)) | mux((axu == lit(1, width: 1)), au_iu_iu4_ucode.resize(32), lit(0, width: 32)))
    iu5_ucode_din <= mux(iu4_instr_vld, _iu5_ucode_din_400, lit(0, width: 32)).resize(3)
    iu5_2ucode_din <= iu5_2ucode_woaxu
    iu5_fuse_nop_din <= iu5_fuse_nop_woaxu
    iu5_rte_lq_din <= ((((~reduce_or(iu5_error_din)) & iu4_instr_vld) & (~(spr_ccr2_ucode_dis_q & iu5_ucode_din[1]))) & ((iu5_rte_lq_woaxu & naxu) | (au_iu_iu4_rte_lq & axu)))
    iu5_rte_sq_din <= ((((~reduce_or(iu5_error_din)) & iu4_instr_vld) & (~(spr_ccr2_ucode_dis_q & iu5_ucode_din[1]))) & ((iu5_rte_sq_woaxu & naxu) | (au_iu_iu4_rte_sq & axu)))
    iu5_rte_fx0_din <= ((((~reduce_or(iu5_error_din)) & iu4_instr_vld) & (~(spr_ccr2_ucode_dis_q & iu5_ucode_din[1]))) & (iu5_rte_fx0_woaxu & (~axu)))
    _iu5_rte_fx1_din_401 = (((~reduce_or(iu5_error_din)) & iu4_instr_vld) & (~((spr_ccr2_ucode_dis_q | no_pre) & iu5_ucode_din[1])))
    iu5_rte_fx1_din <= (_iu5_rte_fx1_din_401 & (iu5_rte_fx1_woaxu & (~axu)))
    iu5_rte_axu0_din <= ((((~reduce_or(iu5_error_din)) & iu4_instr_vld) & (~(spr_ccr2_ucode_dis_q & iu5_ucode_din[1]))) & ((iu5_rte_axu0_woaxu & naxu) | (au_iu_iu4_rte_axu0 & axu)))
    iu5_rte_axu1_din <= ((((~reduce_or(iu5_error_din)) & iu4_instr_vld) & (~(spr_ccr2_ucode_dis_q & iu5_ucode_din[1]))) & ((iu5_rte_axu1_woaxu & naxu) | (au_iu_iu4_rte_axu1 & axu)))
    iu5_valop_din <= (iu5_valop_woaxu | axu)
    iu5_ord_din <= ((iu5_ord_woaxu & naxu) | (au_iu_iu4_ord & axu))
    iu5_cord_din <= ((iu5_cord_woaxu & naxu) | (au_iu_iu4_cord & axu))
    iu5_spec_din <= ((iu5_spec_woaxu & naxu) | (au_iu_iu4_spec & axu))
    iu5_type_fp_din <= ((iu5_type_fp_woaxu & naxu) | (au_iu_iu4_type_fp & axu))
    iu5_type_ap_din <= ((iu5_type_ap_woaxu & naxu) | (au_iu_iu4_type_ap & axu))
    iu5_type_spv_din <= ((iu5_type_spv_woaxu & naxu) | (au_iu_iu4_type_spv & axu))
    iu5_type_st_din <= ((iu5_type_st_woaxu & naxu) | (au_iu_iu4_type_st & axu))
    iu5_async_block_din <= ((iu5_async_block_woaxu & naxu) | (au_iu_iu4_async_block & axu))
    iu5_np1_flush_din <= iu5_np1_flush_woaxu
    iu5_core_block_din <= (iu4_instr_vld & iu5_core_block_woaxu)
    iu5_isram_din <= iu5_isram_woaxu
    iu5_isload_din <= (((~reduce_or(iu5_error_din)) & (~iu4_instr_ucode[1])) & ((iu5_isload_woaxu & naxu) | (au_iu_iu4_isload & axu)))
    iu5_isstore_din <= (((~reduce_or(iu5_error_din)) & (~iu4_instr_ucode[1])) & ((iu5_isstore_woaxu & naxu) | (au_iu_iu4_isstore & axu)))
    iu5_instr_din <= iu5_instr_woaxu
    iu5_ifar_din <= iu5_ifar_woaxu
    iu5_bta_din <= iu5_bta_woaxu
    iu5_ilat_din <= (mux(naxu, iu5_ilat_woaxu, lit(0, width: 4)) | cat(lit(0, width: 1), mux(axu, au_iu_iu4_ilat, lit(0, width: 3))))
    iu5_t1_v_din <= (iu4_instr_vld & ((iu5_t1_v_woaxu & naxu) | (au_iu_iu4_t1_v & axu)))
    iu5_t1_t_din <= ((iu5_t1_t_woaxu & naxu.replicate(3)) | (au_iu_iu4_t1_t & axu.replicate(3)))
    _iu5_t1_a_din_402 = (mux(naxu, iu5_t1_a_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_t1_a.resize(32), lit(0, width: 32)))
    iu5_t1_a_din <= _iu5_t1_a_din_402.resize(6)
    iu5_t2_v_din <= (iu4_instr_vld & ((iu5_t2_v_woaxu & naxu) | (au_iu_iu4_t2_v & axu)))
    _iu5_t2_a_din_403 = (mux(naxu, iu5_t2_a_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_t2_a.resize(32), lit(0, width: 32)))
    iu5_t2_a_din <= _iu5_t2_a_din_403.resize(6)
    _iu5_t2_t_din_404 = (mux(naxu, iu5_t2_t_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_t2_t.resize(32), lit(0, width: 32)))
    iu5_t2_t_din <= _iu5_t2_t_din_404.resize(3)
    iu5_t3_v_din <= (iu4_instr_vld & ((iu5_t3_v_woaxu & naxu) | (au_iu_iu4_t3_v & axu)))
    _iu5_t3_a_din_405 = (mux(naxu, iu5_t3_a_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_t3_a.resize(32), lit(0, width: 32)))
    iu5_t3_a_din <= _iu5_t3_a_din_405.resize(6)
    _iu5_t3_t_din_406 = (mux(naxu, iu5_t3_t_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_t3_t.resize(32), lit(0, width: 32)))
    iu5_t3_t_din <= _iu5_t3_t_din_406.resize(3)
    iu5_s1_v_din <= ((iu5_s1_v_woaxu & naxu) | (au_iu_iu4_s1_v & axu))
    _iu5_s1_a_din_407 = (mux(naxu, iu5_s1_a_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_s1_a.resize(32), lit(0, width: 32)))
    iu5_s1_a_din <= _iu5_s1_a_din_407.resize(6)
    _iu5_s1_t_din_408 = (mux(naxu, iu5_s1_t_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_s1_t.resize(32), lit(0, width: 32)))
    iu5_s1_t_din <= _iu5_s1_t_din_408.resize(3)
    iu5_s2_v_din <= ((iu5_s2_v_woaxu & naxu) | (au_iu_iu4_s2_v & axu))
    _iu5_s2_a_din_409 = (mux(naxu, iu5_s2_a_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_s2_a.resize(32), lit(0, width: 32)))
    iu5_s2_a_din <= _iu5_s2_a_din_409.resize(6)
    _iu5_s2_t_din_410 = (mux(naxu, iu5_s2_t_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_s2_t.resize(32), lit(0, width: 32)))
    iu5_s2_t_din <= _iu5_s2_t_din_410.resize(3)
    iu5_s3_v_din <= ((iu5_s3_v_woaxu & naxu) | (au_iu_iu4_s3_v & axu))
    _iu5_s3_a_din_411 = (mux(naxu, iu5_s3_a_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_s3_a.resize(32), lit(0, width: 32)))
    iu5_s3_a_din <= _iu5_s3_a_din_411.resize(6)
    _iu5_s3_t_din_412 = (mux(naxu, iu5_s3_t_woaxu.resize(32), lit(0, width: 32)) | mux(axu, au_iu_iu4_s3_t.resize(32), lit(0, width: 32)))
    iu5_s3_t_din <= _iu5_s3_t_din_412.resize(3)
    iu5_br_pred_din <= iu5_br_pred_woaxu
    iu5_bh_update_din <= iu5_bh_update_woaxu
    iu5_bh0_hist_din <= iu5_bh0_hist_woaxu
    iu5_bh1_hist_din <= iu5_bh1_hist_woaxu
    iu5_bh2_hist_din <= iu5_bh2_hist_woaxu
    iu5_gshare_din <= iu5_gshare_woaxu
    iu5_ls_ptr_din <= iu5_ls_ptr_woaxu
    iu5_match_din <= iu5_match_woaxu
    iu5_error_din <= iu5_error_woaxu
    iu5_btb_entry_din <= iu5_btb_entry_woaxu
    iu5_btb_hist_din <= iu5_btb_hist_woaxu
    iu5_bta_val_din <= iu5_bta_val_woaxu
    iu5_fusion_din <= iu5_fusion_woaxu
    iu5_vld_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_vld_q, iu5_vld_din))
    iu5_ucode_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 3), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_ucode_q, iu5_ucode_din))
    iu5_2ucode_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_2ucode_q, iu5_2ucode_din))
    iu5_fuse_nop_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_fuse_nop_q, iu5_fuse_nop_din)
    iu5_error_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_error_q, iu5_error_din)
    iu5_btb_entry_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_btb_entry_q, iu5_btb_entry_din)
    iu5_btb_hist_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_btb_hist_q, iu5_btb_hist_din)
    iu5_bta_val_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_bta_val_q, iu5_bta_val_din)
    iu5_fusion_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_fusion_q, iu5_fusion_din)
    iu5_rte_lq_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_rte_lq_q, iu5_rte_lq_din))
    iu5_rte_sq_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_rte_sq_q, iu5_rte_sq_din))
    iu5_rte_fx0_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_rte_fx0_q, iu5_rte_fx0_din))
    iu5_rte_fx1_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_rte_fx1_q, iu5_rte_fx1_din))
    iu5_rte_axu0_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_rte_axu0_q, iu5_rte_axu0_din))
    iu5_rte_axu1_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_rte_axu1_q, iu5_rte_axu1_din))
    iu5_valop_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_valop_q, iu5_valop_din)
    iu5_ord_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_ord_q, iu5_ord_din)
    iu5_cord_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_cord_q, iu5_cord_din)
    iu5_spec_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_spec_q, iu5_spec_din)
    iu5_isram_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_isram_q, iu5_isram_din)
    iu5_isload_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_isload_q, iu5_isload_din))
    iu5_isstore_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_isstore_q, iu5_isstore_din))
    iu5_instr_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_instr_q, iu5_instr_din)
    iu5_ifar_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_ifar_q, iu5_ifar_din)
    iu5_bta_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_bta_q, iu5_bta_din)
    iu5_ilat_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_ilat_q, iu5_ilat_din)
    iu5_t1_v_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_t1_v_q, iu5_t1_v_din))
    iu5_t1_t_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_t1_t_q, iu5_t1_t_din)
    iu5_t1_a_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_t1_a_q, iu5_t1_a_din)
    iu5_t2_v_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_t2_v_q, iu5_t2_v_din))
    iu5_t2_a_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_t2_a_q, iu5_t2_a_din)
    iu5_t2_t_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_t2_t_q, iu5_t2_t_din)
    iu5_t3_v_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_t3_v_q, iu5_t3_v_din))
    iu5_t3_a_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_t3_a_q, iu5_t3_a_din)
    iu5_t3_t_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_t3_t_q, iu5_t3_t_din)
    iu5_s1_v_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_s1_v_q, iu5_s1_v_din)
    iu5_s1_a_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_s1_a_q, iu5_s1_a_din)
    iu5_s1_t_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_s1_t_q, iu5_s1_t_din)
    iu5_s2_v_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_s2_v_q, iu5_s2_v_din)
    iu5_s2_a_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_s2_a_q, iu5_s2_a_din)
    iu5_s2_t_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_s2_t_q, iu5_s2_t_din)
    iu5_s3_v_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_s3_v_q, iu5_s3_v_din)
    iu5_s3_a_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_s3_a_q, iu5_s3_a_din)
    iu5_s3_t_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_s3_t_q, iu5_s3_t_din)
    iu5_br_pred_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_br_pred_q, iu5_br_pred_din)
    iu5_bh_update_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_bh_update_q, iu5_bh_update_din)
    iu5_bh0_hist_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_bh0_hist_q, iu5_bh0_hist_din)
    iu5_bh1_hist_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_bh1_hist_q, iu5_bh1_hist_din)
    iu5_bh2_hist_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_bh2_hist_q, iu5_bh2_hist_din)
    iu5_gshare_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_gshare_q, iu5_gshare_din)
    iu5_ls_ptr_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_ls_ptr_q, iu5_ls_ptr_din)
    iu5_match_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_match_q, iu5_match_din)
    iu5_async_block_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_async_block_q, iu5_async_block_din)
    iu5_np1_flush_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_np1_flush_q, iu5_np1_flush_din)
    iu5_core_block_d <= mux((cp_flush_q == lit(1, width: 1)), lit(0, width: 1), mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_core_block_q, iu5_core_block_din))
    iu5_type_fp_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_type_fp_q, iu5_type_fp_din)
    iu5_type_ap_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_type_ap_q, iu5_type_ap_din)
    iu5_type_spv_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_type_spv_q, iu5_type_spv_din)
    iu5_type_st_d <= mux((frn_fdec_iu5_stall == lit(1, width: 1)), iu5_type_st_q, iu5_type_st_din)
    iu5_valid_act <= ((iu5_vld_din | iu5_vld_q) | cp_flush_q)
    iu5_instr_act <= iu5_vld_din
    fdec_frn_iu5_ix_vld <= iu5_vld_q
    fdec_frn_iu5_ix_ucode <= iu5_ucode_q
    fdec_frn_iu5_ix_2ucode <= iu5_2ucode_q
    fdec_frn_iu5_ix_fuse_nop <= iu5_fuse_nop_q
    fdec_frn_iu5_ix_error <= iu5_error_q
    fdec_frn_iu5_ix_fusion <= iu5_fusion_q
    fdec_frn_iu5_ix_rte_lq <= iu5_rte_lq_q
    fdec_frn_iu5_ix_rte_sq <= iu5_rte_sq_q
    fdec_frn_iu5_ix_rte_fx0 <= iu5_rte_fx0_q
    fdec_frn_iu5_ix_rte_fx1 <= iu5_rte_fx1_q
    fdec_frn_iu5_ix_rte_axu0 <= iu5_rte_axu0_q
    fdec_frn_iu5_ix_rte_axu1 <= iu5_rte_axu1_q
    fdec_frn_iu5_ix_valop <= iu5_valop_q
    fdec_frn_iu5_ix_ord <= iu5_ord_q
    fdec_frn_iu5_ix_cord <= iu5_cord_q
    fdec_frn_iu5_ix_spec <= iu5_spec_q
    fdec_frn_iu5_ix_type_fp <= iu5_type_fp_q
    fdec_frn_iu5_ix_type_ap <= iu5_type_ap_q
    fdec_frn_iu5_ix_type_spv <= iu5_type_spv_q
    fdec_frn_iu5_ix_type_st <= iu5_type_st_q
    fdec_frn_iu5_ix_async_block <= iu5_async_block_q
    fdec_frn_iu5_ix_np1_flush <= iu5_np1_flush_q
    fdec_frn_iu5_ix_core_block <= iu5_core_block_q
    fdec_frn_iu5_ix_isram <= iu5_isram_q
    fdec_frn_iu5_ix_isload <= iu5_isload_q
    fdec_frn_iu5_ix_isstore <= iu5_isstore_q
    fdec_frn_iu5_ix_instr <= iu5_instr_q
    fdec_frn_iu5_ix_ifar <= iu5_ifar_q
    fdec_frn_iu5_ix_bta <= iu5_bta_q
    fdec_frn_iu5_ix_ilat <= iu5_ilat_q
    fdec_frn_iu5_ix_t1_v <= iu5_t1_v_q
    fdec_frn_iu5_ix_t1_t <= iu5_t1_t_q
    fdec_frn_iu5_ix_t1_a <= iu5_t1_a_q
    fdec_frn_iu5_ix_t2_v <= iu5_t2_v_q
    fdec_frn_iu5_ix_t2_a <= iu5_t2_a_q
    fdec_frn_iu5_ix_t2_t <= iu5_t2_t_q
    fdec_frn_iu5_ix_t3_v <= iu5_t3_v_q
    fdec_frn_iu5_ix_t3_a <= iu5_t3_a_q
    fdec_frn_iu5_ix_t3_t <= iu5_t3_t_q
    fdec_frn_iu5_ix_s1_v <= iu5_s1_v_q
    fdec_frn_iu5_ix_s1_a <= iu5_s1_a_q
    fdec_frn_iu5_ix_s1_t <= iu5_s1_t_q
    fdec_frn_iu5_ix_s2_v <= iu5_s2_v_q
    fdec_frn_iu5_ix_s2_a <= iu5_s2_a_q
    fdec_frn_iu5_ix_s2_t <= iu5_s2_t_q
    fdec_frn_iu5_ix_s3_v <= iu5_s3_v_q
    fdec_frn_iu5_ix_s3_a <= iu5_s3_a_q
    fdec_frn_iu5_ix_s3_t <= iu5_s3_t_q
    fdec_frn_iu5_ix_br_pred <= iu5_br_pred_q
    fdec_frn_iu5_ix_bh_update <= iu5_bh_update_q
    fdec_frn_iu5_ix_bh0_hist <= iu5_bh0_hist_q
    fdec_frn_iu5_ix_bh1_hist <= iu5_bh1_hist_q
    fdec_frn_iu5_ix_bh2_hist <= iu5_bh2_hist_q
    fdec_frn_iu5_ix_gshare <= iu5_gshare_q
    fdec_frn_iu5_ix_ls_ptr <= iu5_ls_ptr_q
    fdec_frn_iu5_ix_match <= iu5_match_q
    fdec_frn_iu5_ix_btb_entry <= iu5_btb_entry_q
    fdec_frn_iu5_ix_btb_hist <= iu5_btb_hist_q
    fdec_frn_iu5_ix_bta_val <= iu5_bta_val_q
    _siv_413 = cat(
      iu5_ucode_scout, iu5_2ucode_scout, iu5_fuse_nop_scout, iu5_error_scout, iu5_btb_entry_scout,
      iu5_btb_hist_scout, iu5_bta_val_scout, iu5_fusion_scout, iu5_rte_lq_scout, iu5_rte_sq_scout,
      iu5_rte_fx0_scout, iu5_rte_fx1_scout, iu5_rte_axu0_scout, iu5_rte_axu1_scout, iu5_valop_scout,
      iu5_ord_scout, iu5_cord_scout, iu5_spec_scout, iu5_isram_scout, iu5_type_fp_scout,
      iu5_type_ap_scout, iu5_type_spv_scout, iu5_type_st_scout, iu5_async_block_scout,
      iu5_np1_flush_scout, iu5_core_block_scout, iu5_isload_scout, iu5_isstore_scout, iu5_instr_scout,
      iu5_ifar_scout, iu5_bta_scout, iu5_ilat_scout, iu5_t1_v_scout, iu5_t1_t_scout, iu5_t1_a_scout,
      iu5_t2_v_scout, iu5_t2_a_scout, iu5_t2_t_scout, iu5_t3_v_scout, iu5_t3_a_scout, iu5_t3_t_scout,
      iu5_s1_v_scout, iu5_s1_a_scout, iu5_s1_t_scout, iu5_s2_v_scout, iu5_s2_a_scout, iu5_s2_t_scout,
      iu5_s3_v_scout, iu5_s3_a_scout, iu5_s3_t_scout, iu5_br_pred_scout, iu5_bh_update_scout,
      iu5_bh0_hist_scout, iu5_bh1_hist_scout, iu5_bh2_hist_scout, iu5_gshare_scout, iu5_ls_ptr_scout,
      iu5_match_scout, spr_epcr_dgtmi_latch_scout, spr_msrp_uclep_latch_scout, spr_msr_pr_latch_scout,
      spr_msr_gs_latch_scout, spr_msr_ucle_latch_scout, spr_ccr2_ucode_dis_latch_scout,
      cp_flush_latch_scout
    )
    siv <= cat(_siv_413, scan_in)
    scan_out <= iu5_vld_scout
    iu5_vld_scin <= iu5_ucode_scout[2]
    iu5_ucode_scin <= cat(iu5_ucode_scout[1..0], iu5_2ucode_scout)
    iu5_2ucode_scin <= iu5_fuse_nop_scout
    iu5_fuse_nop_scin <= iu5_error_scout[2]
    iu5_error_scin <= cat(iu5_error_scout[1..0], iu5_btb_entry_scout)
    iu5_btb_entry_scin <= iu5_btb_hist_scout[1]
    iu5_btb_hist_scin <= cat(iu5_btb_hist_scout[0], iu5_bta_val_scout)
    iu5_bta_val_scin <= iu5_fusion_scout[19]
    iu5_fusion_scin <= cat(iu5_fusion_scout[18..0], iu5_rte_lq_scout)
    iu5_rte_lq_scin <= iu5_rte_sq_scout
    iu5_rte_sq_scin <= iu5_rte_fx0_scout
    iu5_rte_fx0_scin <= iu5_rte_fx1_scout
    iu5_rte_fx1_scin <= iu5_rte_axu0_scout
    iu5_rte_axu0_scin <= iu5_rte_axu1_scout
    iu5_rte_axu1_scin <= iu5_valop_scout
    iu5_valop_scin <= iu5_ord_scout
    iu5_ord_scin <= iu5_cord_scout
    iu5_cord_scin <= iu5_spec_scout
    iu5_spec_scin <= iu5_isram_scout
    iu5_type_fp_scin <= iu5_type_ap_scout
    iu5_type_ap_scin <= iu5_type_spv_scout
    iu5_type_spv_scin <= iu5_type_st_scout
    iu5_type_st_scin <= iu5_async_block_scout
    iu5_async_block_scin <= iu5_np1_flush_scout
    iu5_np1_flush_scin <= iu5_core_block_scout
    iu5_core_block_scin <= iu5_isload_scout
    iu5_isram_scin <= iu5_type_fp_scout
    iu5_isload_scin <= iu5_isstore_scout
    iu5_isstore_scin <= iu5_instr_scout[31]
    iu5_instr_scin <= cat(iu5_instr_scout[30..0], iu5_ifar_scout[19])
    iu5_ifar_scin <= cat(iu5_ifar_scout[18..0], iu5_bta_scout[19])
    iu5_bta_scin <= cat(iu5_bta_scout[18..0], iu5_ilat_scout[3])
    iu5_ilat_scin <= cat(iu5_ilat_scout[2..0], iu5_t1_v_scout)
    iu5_t1_v_scin <= iu5_t1_t_scout[2]
    iu5_t1_t_scin <= cat(iu5_t1_t_scout[1..0], iu5_t1_a_scout[5])
    iu5_t1_a_scin <= cat(iu5_t1_a_scout[4..0], iu5_t2_v_scout)
    iu5_t2_v_scin <= iu5_t2_a_scout[5]
    iu5_t2_a_scin <= cat(iu5_t2_a_scout[4..0], iu5_t2_t_scout[2])
    iu5_t2_t_scin <= cat(iu5_t2_t_scout[1..0], iu5_t3_v_scout)
    iu5_t3_v_scin <= iu5_t3_a_scout[5]
    iu5_t3_a_scin <= cat(iu5_t3_a_scout[4..0], iu5_t3_t_scout[2])
    iu5_t3_t_scin <= cat(iu5_t3_t_scout[1..0], iu5_s1_v_scout)
    iu5_s1_v_scin <= iu5_s1_a_scout[5]
    iu5_s1_a_scin <= cat(iu5_s1_a_scout[4..0], iu5_s1_t_scout[2])
    iu5_s1_t_scin <= cat(iu5_s1_t_scout[1..0], iu5_s2_v_scout)
    iu5_s2_v_scin <= iu5_s2_a_scout[5]
    iu5_s2_a_scin <= cat(iu5_s2_a_scout[4..0], iu5_s2_t_scout[2])
    iu5_s2_t_scin <= cat(iu5_s2_t_scout[1..0], iu5_s3_v_scout)
    iu5_s3_v_scin <= iu5_s3_a_scout[5]
    iu5_s3_a_scin <= cat(iu5_s3_a_scout[4..0], iu5_s3_t_scout[2])
    iu5_s3_t_scin <= cat(iu5_s3_t_scout[1..0], iu5_br_pred_scout)
    iu5_br_pred_scin <= iu5_bh_update_scout
    iu5_bh_update_scin <= iu5_bh0_hist_scout[1]
    iu5_bh0_hist_scin <= cat(iu5_bh0_hist_scout[0], iu5_bh1_hist_scout[1])
    iu5_bh1_hist_scin <= cat(iu5_bh1_hist_scout[0], iu5_bh2_hist_scout[1])
    iu5_bh2_hist_scin <= cat(iu5_bh2_hist_scout[0], iu5_gshare_scout[17])
    iu5_gshare_scin <= cat(iu5_gshare_scout[16..0], iu5_ls_ptr_scout[2])
    iu5_ls_ptr_scin <= cat(iu5_ls_ptr_scout[1..0], iu5_match_scout)
    iu5_match_scin <= spr_epcr_dgtmi_latch_scout
    spr_epcr_dgtmi_latch_scin <= spr_msrp_uclep_latch_scout
    spr_msrp_uclep_latch_scin <= spr_msr_pr_latch_scout
    spr_msr_pr_latch_scin <= spr_msr_gs_latch_scout
    spr_msr_gs_latch_scin <= spr_msr_ucle_latch_scout
    spr_msr_ucle_latch_scin <= spr_ccr2_ucode_dis_latch_scout
    spr_ccr2_ucode_dis_latch_scin <= cp_flush_latch_scout
    cp_flush_latch_scin <= scan_in
    perv_2to1_reg_din <= cat(pc_iu_func_sl_thold_2, pc_iu_sg_2)
    pc_iu_sg_1 <= perv_2to1_reg_q[0]
    pc_iu_func_sl_thold_1 <= perv_2to1_reg_q[1]
    perv_1to0_reg_din <= cat(pc_iu_func_sl_thold_1, pc_iu_sg_1)
    pc_iu_sg_0 <= perv_1to0_reg_q[0]
    pc_iu_func_sl_thold_0 <= perv_1to0_reg_q[1]
    _br_dep_pt_0_0_414 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_instr[0],
      iu4_fuse_val
    )
    br_dep_pt_0_0 <= (_br_dep_pt_0_0_414 == lit(46, width: 7))
    br_dep_pt_1_1 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_fuse_val) == lit(28, width: 6))
    br_dep_pt_2_2 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[0], iu4_fuse_val) == lit(26, width: 6))
    br_dep_pt_3_3 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_fuse_val) == lit(10, width: 6))
    _br_dep_pt_4_4_415 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_fuse_val
    )
    br_dep_pt_4_4 <= (_br_dep_pt_4_4_415 == lit(26, width: 7))
    _br_dep_pt_5_5_416 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_instr[4],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_5_5 <= (_br_dep_pt_5_5_416 == lit(0x172, width: 9))
    br_dep_pt_6_6 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_fuse_val) == lit(8, width: 6))
    br_dep_pt_7_7 <= (_br_dep_pt_0_0_414 == lit(34, width: 7))
    _br_dep_pt_8_8_417 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_instr[3],
      iu4_instr[2], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_8_8 <= (_br_dep_pt_8_8_417 == lit(0x2e2, width: 10))
    br_dep_pt_9_9 <= (_br_dep_pt_4_4_415 == lit(32, width: 7))
    _br_dep_pt_10_10_418 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_10_10 <= (_br_dep_pt_10_10_418 == lit(0x1c22, width: 14))
    _br_dep_pt_11_11_419 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[4], iu4_instr[3], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_11_11 <= (_br_dep_pt_11_11_419 == lit(0x1c12, width: 14))
    _br_dep_pt_12_12_420 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[23], iu4_fuse_val
    )
    br_dep_pt_12_12 <= (_br_dep_pt_12_12_420 == lit(64, width: 8))
    _br_dep_pt_13_13_421 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[25], iu4_fuse_val
    )
    br_dep_pt_13_13 <= (_br_dep_pt_13_13_421 == lit(64, width: 8))
    _br_dep_pt_14_14_422 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_14_14 <= (_br_dep_pt_14_14_422 == lit(0x1c2a, width: 14))
    _br_dep_pt_15_15_423 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[9], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_15_15 <= (_br_dep_pt_15_15_423 == lit(0x1f08, width: 14))
    _br_dep_pt_16_16_424 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_16_16 <= (_br_dep_pt_16_16_424 == lit(0x1ca2, width: 14))
    _br_dep_pt_17_17_425 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_instr[0],
      iu4_fuse_val
    )
    br_dep_pt_17_17 <= (_br_dep_pt_17_17_425 == lit(0xfae, width: 13))
    _br_dep_pt_18_18_426 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_18_18 <= (_br_dep_pt_18_18_426 == lit(0x1c0e, width: 14))
    br_dep_pt_19_19 <= (_br_dep_pt_16_16_424 == lit(0x1c2e, width: 14))
    _br_dep_pt_20_20_427 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[8],
      iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_20_20 <= (_br_dep_pt_20_20_427 == lit(0x1c72, width: 14))
    _br_dep_pt_21_21_428 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_21_21 <= (_br_dep_pt_21_21_428 == lit(0x17d6, width: 13))
    _br_dep_pt_22_22_429 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_instr[0],
      iu4_fuse_val
    )
    br_dep_pt_22_22 <= (_br_dep_pt_22_22_429 == lit(0x2e16, width: 14))
    _br_dep_pt_23_23_430 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_23_23 <= (_br_dep_pt_23_23_430 == lit(0x7c00, width: 16))
    _br_dep_pt_24_24_431 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_24_24 <= (_br_dep_pt_24_24_431 == lit(0x1d72, width: 14))
    _br_dep_pt_25_25_432 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_25_25 <= (_br_dep_pt_25_25_432 == lit(0x1f68, width: 14))
    _br_dep_pt_26_26_433 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_instr[0],
      iu4_fuse_val
    )
    br_dep_pt_26_26 <= (_br_dep_pt_26_26_433 == lit(0xe12, width: 13))
    _br_dep_pt_27_27_434 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_27_27 <= (_br_dep_pt_27_27_434 == lit(0x7de, width: 12))
    _br_dep_pt_28_28_435 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_28_28 <= (_br_dep_pt_28_28_435 == lit(0x1dd6, width: 14))
    _br_dep_pt_29_29_436 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_29_29 <= (_br_dep_pt_29_29_436 == lit(0x3f6a, width: 15))
    _br_dep_pt_30_30_437 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_30_30 <= (_br_dep_pt_30_30_437 == lit(0x5c2e, width: 15))
    _br_dep_pt_31_31_438 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[0],
      iu4_fuse_val
    )
    br_dep_pt_31_31 <= (_br_dep_pt_31_31_438 == lit(0x2eea, width: 14))
    _br_dep_pt_32_32_439 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_32_32 <= (_br_dep_pt_32_32_439 == lit(0xfc00, width: 17))
    _br_dep_pt_33_33_440 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_33_33 <= (_br_dep_pt_33_33_440 == lit(0x38f2, width: 15))
    _br_dep_pt_34_34_441 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_instr[0],
      iu4_fuse_val
    )
    br_dep_pt_34_34 <= (_br_dep_pt_34_34_441 == lit(0xed2, width: 13))
    _br_dep_pt_35_35_442 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_35_35 <= (_br_dep_pt_35_35_442 == lit(0xb86a, width: 16))
    _br_dep_pt_36_36_443 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_36_36 <= (_br_dep_pt_36_36_443 == lit(0x3f2a, width: 15))
    br_dep_pt_37_37 <= (_br_dep_pt_33_33_440 == lit(0x3b72, width: 15))
    _br_dep_pt_38_38_444 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_38_38 <= (_br_dep_pt_38_38_444 == lit(0x3a5a, width: 15))
    br_dep_pt_39_39 <= (_br_dep_pt_23_23_430 == lit(0x7f30, width: 16))
    _br_dep_pt_40_40_445 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_40_40 <= (_br_dep_pt_40_40_445 == lit(0x7e14, width: 16))
    _br_dep_pt_41_41_446 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_41_41 <= (_br_dep_pt_41_41_446 == lit(0x724e, width: 16))
    br_dep_pt_42_42 <= (_br_dep_pt_41_41_446 == lit(0x7352, width: 16))
    _br_dep_pt_43_43_447 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_instr[10],
      iu4_instr[9], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_43_43 <= (_br_dep_pt_43_43_447 == lit(0x3e2a, width: 15))
    _br_dep_pt_44_44_448 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_44_44 <= (_br_dep_pt_44_44_448 == lit(0x4c82, width: 16))
    br_dep_pt_45_45 <= (_br_dep_pt_32_32_439 == lit(0x9800, width: 17))
    _br_dep_pt_46_46_449 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_46_46 <= (_br_dep_pt_46_46_449 == lit(0xbf6a, width: 16))
    br_dep_pt_47_47 <= (_br_dep_pt_44_44_448 == lit(0x7e50, width: 16))
    _br_dep_pt_48_48_450 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_48_48 <= (_br_dep_pt_48_48_450 == lit(0xbf98, width: 16))
    br_dep_pt_49_49 <= (_br_dep_pt_23_23_430 == lit(0x4d02, width: 16))
    _br_dep_pt_50_50_451 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_50_50 <= (_br_dep_pt_50_50_451 == lit(0x3fd6, width: 15))
    br_dep_pt_51_51 <= (_br_dep_pt_38_38_444 == lit(0x3eda, width: 15))
    br_dep_pt_52_52 <= (_br_dep_pt_40_40_445 == lit(0x4c42, width: 16))
    br_dep_pt_53_53 <= (_br_dep_pt_41_41_446 == lit(0x7d4a, width: 16))
    br_dep_pt_54_54 <= (_br_dep_pt_23_23_430 == lit(0x4cc2, width: 16))
    _br_dep_pt_55_55_452 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_55_55 <= (_br_dep_pt_55_55_452 == lit(0x5fea, width: 15))
    br_dep_pt_56_56 <= (_br_dep_pt_40_40_445 == lit(0x4d82, width: 16))
    _br_dep_pt_57_57_453 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_instr[20],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_57_57 <= (_br_dep_pt_57_57_453 == lit(0xf120, width: 17))
    _br_dep_pt_58_58_454 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_58_58 <= (_br_dep_pt_58_58_454 == lit(0x4d42, width: 16))
    br_dep_pt_59_59 <= (_br_dep_pt_29_29_436 == lit(0x3e62, width: 15))
    br_dep_pt_60_60 <= (_br_dep_pt_32_32_439 == lit(0xff0c, width: 17))
    br_dep_pt_61_61 <= (_br_dep_pt_41_41_446 == lit(0x7b5a, width: 16))
    br_dep_pt_62_62 <= (_br_dep_pt_32_32_439 == lit(0xf826, width: 17))
    _br_dep_pt_63_63_455 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_fuse_val
    )
    br_dep_pt_63_63 <= (_br_dep_pt_63_63_455 == lit(0x7eea, width: 16))
    _br_dep_pt_64_64_456 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_64_64 <= (_br_dep_pt_64_64_456 == lit(0x5f32, width: 15))
    br_dep_pt_65_65 <= (_br_dep_pt_32_32_439 == lit(0x9820, width: 17))
    _br_dep_pt_66_66_457 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_fuse_val
    )
    br_dep_pt_66_66 <= (_br_dep_pt_66_66_457 == lit(0xbf74, width: 16))
    _br_dep_pt_67_67_458 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_67_67 <= (_br_dep_pt_67_67_458 == lit(0xb9aa, width: 16))
    br_dep_pt_68_68 <= (_br_dep_pt_32_32_439 == lit(0xf89c, width: 17))
    br_dep_pt_69_69 <= (_br_dep_pt_32_32_439 == lit(0x9c60, width: 17))
    _br_dep_pt_70_70_459 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_fuse_val
    )
    br_dep_pt_70_70 <= (_br_dep_pt_70_70_459 == lit(0x17f3a, width: 17))
    _br_dep_pt_71_71_460 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_fuse_val, iu4_fuse_cmp[31], iu4_fuse_cmp[30], iu4_fuse_cmp[29], iu4_fuse_cmp[28],
      iu4_fuse_cmp[27]
    )
    br_dep_pt_71_71 <= (_br_dep_pt_71_71_460 == lit(0x425, width: 12))
    _br_dep_pt_72_72_461 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[19], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    br_dep_pt_72_72 <= (_br_dep_pt_72_72_461 == lit(0x3f920, width: 19))
    _br_dep_pt_73_73_462 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[16], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    br_dep_pt_73_73 <= (_br_dep_pt_73_73_462 == lit(0x3f920, width: 19))
    _br_dep_pt_74_74_463 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[18], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    br_dep_pt_74_74 <= (_br_dep_pt_74_74_463 == lit(0x3f920, width: 19))
    _br_dep_pt_75_75_464 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[17], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    br_dep_pt_75_75 <= (_br_dep_pt_75_75_464 == lit(0x3f920, width: 19))
    _br_dep_pt_76_76_465 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[15], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    br_dep_pt_76_76 <= (_br_dep_pt_76_76_465 == lit(0x3f920, width: 19))
    _br_dep_pt_77_77_466 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[14], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    br_dep_pt_77_77 <= (_br_dep_pt_77_77_466 == lit(0x3f920, width: 19))
    _br_dep_pt_78_78_467 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[13], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    br_dep_pt_78_78 <= (_br_dep_pt_78_78_467 == lit(0x3f920, width: 19))
    _br_dep_pt_79_79_468 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[12], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    br_dep_pt_79_79 <= (_br_dep_pt_79_79_468 == lit(0x3f920, width: 19))
    _br_dep_pt_80_80_469 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_80_80 <= (_br_dep_pt_80_80_469 == lit(0x1f826, width: 18))
    _br_dep_pt_81_81_470 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[23],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_81_81 <= (_br_dep_pt_81_81_470 == lit(0x9842, width: 17))
    _br_dep_pt_82_82_471 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[23], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_82_82 <= (_br_dep_pt_82_82_471 == lit(0x13020, width: 18))
    br_dep_pt_83_83 <= (_br_dep_pt_82_82_471 == lit(0x13c20, width: 18))
    br_dep_pt_84_84 <= (_br_dep_pt_41_41_446 == lit(0x713a, width: 16))
    _br_dep_pt_85_85_472 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_85_85 <= (_br_dep_pt_85_85_472 == lit(0xbe76, width: 16))
    _br_dep_pt_86_86_473 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    br_dep_pt_86_86 <= (_br_dep_pt_86_86_473 == lit(0x98c2, width: 17))
    _br_dep_pt_87_87_474 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[25], iu4_instr[23], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_87_87 <= (_br_dep_pt_87_87_474 == lit(0x13420, width: 18))
    br_dep_pt_88_88 <= (_br_dep_pt_82_82_471 == lit(0x13460, width: 18))
    _br_dep_pt_89_89_475 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[25], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_89_89 <= (_br_dep_pt_89_89_475 == lit(0x13460, width: 18))
    br_dep_pt_90_90 <= (_br_dep_pt_86_86_473 == lit(0x9042, width: 17))
    _br_dep_pt_91_91_476 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[25], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_91_91 <= (_br_dep_pt_91_91_476 == lit(0x9800, width: 17))
    _br_dep_pt_92_92_477 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[0], iu4_fuse_cmp[31], iu4_fuse_cmp[30], iu4_fuse_cmp[29], iu4_fuse_cmp[28],
      iu4_fuse_cmp[27]
    )
    br_dep_pt_92_92 <= (_br_dep_pt_92_92_477 == lit(0x425, width: 12))
    _br_dep_pt_93_93_478 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[23], iu4_fuse_cmp[31], iu4_fuse_cmp[30], iu4_fuse_cmp[29], iu4_fuse_cmp[28],
      iu4_fuse_cmp[27]
    )
    br_dep_pt_93_93 <= (_br_dep_pt_93_93_478 == lit(0x405, width: 12))
    _br_dep_pt_94_94_479 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[23], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val,
      iu4_fuse_cmp[31], iu4_fuse_cmp[30], iu4_fuse_cmp[29], iu4_fuse_cmp[28], iu4_fuse_cmp[27]
    )
    br_dep_pt_94_94 <= (_br_dep_pt_94_94_479 == lit(0x270425, width: 23))
    br_dep_pt_95_95 <= (_br_dep_pt_94_94_479 == lit(0x278425, width: 23))
    br_dep_pt_96_96 <= (_br_dep_pt_94_94_479 == lit(0x278c25, width: 23))
    _br_dep_pt_97_97_480 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[23], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_cmp[31],
      iu4_fuse_cmp[30], iu4_fuse_cmp[29], iu4_fuse_cmp[28], iu4_fuse_cmp[27]
    )
    br_dep_pt_97_97 <= (_br_dep_pt_97_97_480 == lit(0x13c425, width: 22))
    _br_dep_pt_98_98_481 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[23], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_cmp[31],
      iu4_fuse_cmp[30], iu4_fuse_cmp[29], iu4_fuse_cmp[28], iu4_fuse_cmp[27]
    )
    br_dep_pt_98_98 <= (_br_dep_pt_98_98_481 == lit(0x138425, width: 22))
    _br_dep_pt_99_99_482 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_instr[20],
      iu4_instr[19], iu4_instr[18], iu4_instr[17], iu4_instr[16], iu4_instr[15], iu4_instr[14],
      iu4_instr[13], iu4_instr[12], iu4_instr[11], iu4_instr[10], iu4_instr[9], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_99_99 <= (_br_dep_pt_99_99_482 == lit(0x1e102a6, width: 26))
    _br_dep_pt_100_100_483 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[19], iu4_instr[18], iu4_instr[17], iu4_instr[16], iu4_instr[15],
      iu4_instr[14], iu4_instr[13], iu4_instr[12], iu4_instr[11], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    br_dep_pt_100_100 <= (_br_dep_pt_100_100_483 == lit(0x3e902a6, width: 27))
    br_dep_pt_101_101 <= (_br_dep_pt_100_100_483 == lit(0x3e103a6, width: 27))
    br_dep_pt_102_102 <= (_br_dep_pt_100_100_483 == lit(0x3e802a6, width: 27))
    br_dep_pt_103_103 <= (_br_dep_pt_100_100_483 == lit(0x3e803a6, width: 27))
    br_dep_pt_104_104 <= (_br_dep_pt_100_100_483 == lit(0x3e903a6, width: 27))
    _br_dep_pt_105_105_484 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[23], iu4_fuse_val, iu4_fuse_cmp[31], iu4_fuse_cmp[30], iu4_fuse_cmp[29],
      iu4_fuse_cmp[28], iu4_fuse_cmp[27], iu4_fuse_cmp[26], iu4_fuse_cmp[10], iu4_fuse_cmp[9],
      iu4_fuse_cmp[8], iu4_fuse_cmp[7], iu4_fuse_cmp[5], iu4_fuse_cmp[4], iu4_fuse_cmp[3],
      iu4_fuse_cmp[2], iu4_fuse_cmp[1]
    )
    br_dep_pt_105_105 <= (_br_dep_pt_105_105_484 == lit(0x21be00, width: 23))
    _br_dep_pt_106_106_485 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[23], iu4_instr[0], iu4_fuse_cmp[31], iu4_fuse_cmp[30], iu4_fuse_cmp[29],
      iu4_fuse_cmp[28], iu4_fuse_cmp[27], iu4_fuse_cmp[26], iu4_fuse_cmp[10], iu4_fuse_cmp[9],
      iu4_fuse_cmp[8], iu4_fuse_cmp[7], iu4_fuse_cmp[5], iu4_fuse_cmp[4], iu4_fuse_cmp[3],
      iu4_fuse_cmp[2], iu4_fuse_cmp[1]
    )
    br_dep_pt_106_106 <= (_br_dep_pt_106_106_485 == lit(0x21be00, width: 23))
    br_dep_pt <= cat(
      br_dep_pt_106_106, br_dep_pt_105_105, br_dep_pt_104_104, br_dep_pt_103_103, br_dep_pt_102_102,
      br_dep_pt_101_101, br_dep_pt_100_100, br_dep_pt_99_99, br_dep_pt_98_98, br_dep_pt_97_97,
      br_dep_pt_96_96, br_dep_pt_95_95, br_dep_pt_94_94, br_dep_pt_93_93, br_dep_pt_92_92,
      br_dep_pt_91_91, br_dep_pt_90_90, br_dep_pt_89_89, br_dep_pt_88_88, br_dep_pt_87_87,
      br_dep_pt_86_86, br_dep_pt_85_85, br_dep_pt_84_84, br_dep_pt_83_83, br_dep_pt_82_82,
      br_dep_pt_81_81, br_dep_pt_80_80, br_dep_pt_79_79, br_dep_pt_78_78, br_dep_pt_77_77,
      br_dep_pt_76_76, br_dep_pt_75_75, br_dep_pt_74_74, br_dep_pt_73_73, br_dep_pt_72_72,
      br_dep_pt_71_71, br_dep_pt_70_70, br_dep_pt_69_69, br_dep_pt_68_68, br_dep_pt_67_67,
      br_dep_pt_66_66, br_dep_pt_65_65, br_dep_pt_64_64, br_dep_pt_63_63, br_dep_pt_62_62,
      br_dep_pt_61_61, br_dep_pt_60_60, br_dep_pt_59_59, br_dep_pt_58_58, br_dep_pt_57_57,
      br_dep_pt_56_56, br_dep_pt_55_55, br_dep_pt_54_54, br_dep_pt_53_53, br_dep_pt_52_52,
      br_dep_pt_51_51, br_dep_pt_50_50, br_dep_pt_49_49, br_dep_pt_48_48, br_dep_pt_47_47,
      br_dep_pt_46_46, br_dep_pt_45_45, br_dep_pt_44_44, br_dep_pt_43_43, br_dep_pt_42_42,
      br_dep_pt_41_41, br_dep_pt_40_40, br_dep_pt_39_39, br_dep_pt_38_38, br_dep_pt_37_37,
      br_dep_pt_36_36, br_dep_pt_35_35, br_dep_pt_34_34, br_dep_pt_33_33, br_dep_pt_32_32,
      br_dep_pt_31_31, br_dep_pt_30_30, br_dep_pt_29_29, br_dep_pt_28_28, br_dep_pt_27_27,
      br_dep_pt_26_26, br_dep_pt_25_25, br_dep_pt_24_24, br_dep_pt_23_23, br_dep_pt_22_22,
      br_dep_pt_21_21, br_dep_pt_20_20, br_dep_pt_19_19, br_dep_pt_18_18, br_dep_pt_17_17,
      br_dep_pt_16_16, br_dep_pt_15_15, br_dep_pt_14_14, br_dep_pt_13_13, br_dep_pt_12_12,
      br_dep_pt_11_11, br_dep_pt_10_10, br_dep_pt_9_9, br_dep_pt_8_8, br_dep_pt_7_7, br_dep_pt_6_6,
      br_dep_pt_5_5, br_dep_pt_4_4, br_dep_pt_3_3, br_dep_pt_2_2, br_dep_pt_1_1, br_dep_pt_0_0
    )
    _usescr_sel_0_0_486 = (((((br_dep_pt_83_83 | br_dep_pt_80_80) | br_dep_pt_69_69) | br_dep_pt_65_65) | br_dep_pt_58_58) | br_dep_pt_56_56)
    _usescr_sel_0_0_487 = ((((_usescr_sel_0_0_486 | br_dep_pt_54_54) | br_dep_pt_52_52) | br_dep_pt_49_49) | br_dep_pt_45_45)
    usescr_sel_0_0 <= ((_usescr_sel_0_0_487 | br_dep_pt_44_44) | br_dep_pt_9_9)
    usescr_sel_1_1 <= (br_dep_pt_80_80 | br_dep_pt_27_27)
    usescr_sel <= cat(usescr_sel_1_1, usescr_sel_0_0)
    _updatescr_sel_0_0_488 = ((((br_dep_pt_105_105 | br_dep_pt_96_96) | br_dep_pt_95_95) | br_dep_pt_94_94) | br_dep_pt_79_79)
    _updatescr_sel_0_0_489 = ((((_updatescr_sel_0_0_488 | br_dep_pt_78_78) | br_dep_pt_77_77) | br_dep_pt_76_76) | br_dep_pt_75_75)
    updatescr_sel_0_0 <= ((((_updatescr_sel_0_0_489 | br_dep_pt_74_74) | br_dep_pt_73_73) | br_dep_pt_72_72) | br_dep_pt_71_71)
    _updatescr_sel_1_1_490 = (((((br_dep_pt_79_79 | br_dep_pt_78_78) | br_dep_pt_77_77) | br_dep_pt_76_76) | br_dep_pt_75_75) | br_dep_pt_74_74)
    _updatescr_sel_1_1_491 = ((((_updatescr_sel_1_1_490 | br_dep_pt_73_73) | br_dep_pt_72_72) | br_dep_pt_60_60) | br_dep_pt_58_58)
    _updatescr_sel_1_1_492 = ((((_updatescr_sel_1_1_491 | br_dep_pt_56_56) | br_dep_pt_54_54) | br_dep_pt_52_52) | br_dep_pt_49_49)
    _updatescr_sel_1_1_493 = ((((_updatescr_sel_1_1_492 | br_dep_pt_45_45) | br_dep_pt_44_44) | br_dep_pt_32_32) | br_dep_pt_23_23)
    updatescr_sel_1_1 <= (_updatescr_sel_1_1_493 | br_dep_pt_3_3)
    updatescr_sel <= cat(updatescr_sel_1_1, updatescr_sel_0_0)
    instruction_decoder_pt_0_0 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_fuse_val) == lit(12, width: 5))
    instruction_decoder_pt_1_1 <= (_br_dep_pt_4_4_415 == lit(46, width: 7))
    instruction_decoder_pt_2_2 <= (cat(iu4_instr[31], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_fuse_val) == lit(12, width: 5))
    instruction_decoder_pt_3_3 <= (cat(iu4_instr[31], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_fuse_val) == lit(10, width: 5))
    instruction_decoder_pt_4_4 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_fuse_val) == lit(12, width: 5))
    instruction_decoder_pt_5_5 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_fuse_val) == lit(14, width: 6))
    instruction_decoder_pt_6_6 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_fuse_val) == lit(42, width: 6))
    instruction_decoder_pt_7_7 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_fuse_val) == lit(38, width: 6))
    instruction_decoder_pt_8_8 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_fuse_val) == lit(46, width: 6))
    instruction_decoder_pt_9_9 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_fuse_val) == lit(18, width: 5))
    _instruction_decoder_pt_10_10_494 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_instr[4],
      iu4_fuse_val
    )
    instruction_decoder_pt_10_10 <= (_instruction_decoder_pt_10_10_494 == lit(184, width: 8))
    instruction_decoder_pt_11_11 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[27], iu4_instr[26], iu4_fuse_val) == lit(6, width: 5))
    instruction_decoder_pt_12_12 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_fuse_val) == lit(8, width: 6))
    instruction_decoder_pt_13_13 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_fuse_val) == lit(16, width: 5))
    instruction_decoder_pt_14_14 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_15_15 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_fuse_val) == lit(40, width: 6))
    instruction_decoder_pt_16_16 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_fuse_val) == lit(36, width: 6))
    instruction_decoder_pt_17_17 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[5], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_18_18 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[2], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_19_19 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[8], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_20_20 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[3], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_21_21 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[1], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_22_22 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[26], iu4_fuse_val) == lit(16, width: 6))
    instruction_decoder_pt_23_23 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[4], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_24_24 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[7], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_25_25 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[9], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_26_26 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[10], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_27_27 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[6], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_28_28 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_29_29 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[20], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_30_30 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[18], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_31_31 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[17], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_32_32 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[15], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_33_33 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[14], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_34_34 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[13], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_35_35 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[12], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_36_36 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[19], iu4_fuse_val) == lit(26, width: 6))
    instruction_decoder_pt_37_37 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[16], iu4_fuse_val) == lit(26, width: 6))
    _instruction_decoder_pt_38_38_495 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    instruction_decoder_pt_38_38 <= (_instruction_decoder_pt_38_38_495 == lit(0x3f2, width: 10))
    instruction_decoder_pt_39_39 <= (_br_dep_pt_27_27_434 == lit(0x7de, width: 12))
    instruction_decoder_pt_40_40 <= (cat(core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_fuse_val) == lit(34, width: 6))
    _instruction_decoder_pt_41_41_496 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_fuse_val
    )
    instruction_decoder_pt_41_41 <= (_instruction_decoder_pt_41_41_496 == lit(0x5e8, width: 11))
    _instruction_decoder_pt_42_42_497 = cat(
      core64, iu4_instr[31], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[0],
      iu4_fuse_val
    )
    instruction_decoder_pt_42_42 <= (_instruction_decoder_pt_42_42_497 == lit(232, width: 8))
    instruction_decoder_pt_43_43 <= (_br_dep_pt_4_4_415 == lit(14, width: 7))
    instruction_decoder_pt_44_44 <= (_instruction_decoder_pt_38_38_495 == lit(0x3f0, width: 10))
    instruction_decoder_pt_45_45 <= (cat(iu4_instr[31], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_instr[0], iu4_fuse_val) == lit(18, width: 6))
    instruction_decoder_pt_46_46 <= (cat(iu4_instr[31], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_instr[23], iu4_fuse_val) == lit(18, width: 6))
    instruction_decoder_pt_47_47 <= (cat(iu4_instr[31], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_instr[22], iu4_fuse_val) == lit(18, width: 6))
    instruction_decoder_pt_48_48 <= (cat(iu4_instr[31], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_instr[11], iu4_fuse_val) == lit(18, width: 6))
    instruction_decoder_pt_49_49 <= (cat(iu4_instr[31], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_instr[25], iu4_fuse_val) == lit(18, width: 6))
    instruction_decoder_pt_50_50 <= (cat(iu4_instr[31], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_instr[24], iu4_fuse_val) == lit(18, width: 6))
    instruction_decoder_pt_51_51 <= (cat(iu4_instr[31], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_instr[21], iu4_fuse_val) == lit(18, width: 6))
    _instruction_decoder_pt_52_52_498 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_52_52 <= (_instruction_decoder_pt_52_52_498 == lit(0x3e2e, width: 15))
    _instruction_decoder_pt_53_53_499 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_53_53 <= (_instruction_decoder_pt_53_53_499 == lit(0x3e1e, width: 15))
    instruction_decoder_pt_54_54 <= (_instruction_decoder_pt_53_53_499 == lit(0x3e5e, width: 15))
    _instruction_decoder_pt_55_55_500 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_55_55 <= (_instruction_decoder_pt_55_55_500 == lit(0x3e9e, width: 15))
    _instruction_decoder_pt_56_56_501 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[9], iu4_instr[8], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_56_56 <= (_instruction_decoder_pt_56_56_501 == lit(0x1fd6, width: 14))
    _instruction_decoder_pt_57_57_502 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[9],
      iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[1],
      iu4_fuse_val
    )
    instruction_decoder_pt_57_57 <= (_instruction_decoder_pt_57_57_502 == lit(0xf08, width: 13))
    instruction_decoder_pt_58_58 <= (_instruction_decoder_pt_38_38_495 == lit(0x3d2, width: 10))
    _instruction_decoder_pt_59_59_503 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_fuse_val
    )
    instruction_decoder_pt_59_59 <= (_instruction_decoder_pt_59_59_503 == lit(0x3e16, width: 15))
    _instruction_decoder_pt_60_60_504 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_60_60 <= (_instruction_decoder_pt_60_60_504 == lit(0x768, width: 12))
    instruction_decoder_pt_61_61 <= (_br_dep_pt_44_44_448 == lit(0x7cee, width: 16))
    instruction_decoder_pt_62_62 <= (_br_dep_pt_40_40_445 == lit(0x7d6e, width: 16))
    instruction_decoder_pt_63_63 <= (_instruction_decoder_pt_52_52_498 == lit(0x3e6e, width: 15))
    _instruction_decoder_pt_64_64_505 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[9], iu4_instr[8], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_64_64 <= (_instruction_decoder_pt_64_64_505 == lit(0x2fea, width: 14))
    instruction_decoder_pt_65_65 <= (_br_dep_pt_4_4_415 == lit(40, width: 7))
    instruction_decoder_pt_66_66 <= (_br_dep_pt_40_40_445 == lit(0x7e2c, width: 16))
    instruction_decoder_pt_67_67 <= (_br_dep_pt_40_40_445 == lit(0x7f2c, width: 16))
    _instruction_decoder_pt_68_68_506 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[10],
      iu4_instr[9], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_68_68 <= (_instruction_decoder_pt_68_68_506 == lit(0x1eb8, width: 14))
    instruction_decoder_pt_69_69 <= (_br_dep_pt_44_44_448 == lit(0x7c68, width: 16))
    _instruction_decoder_pt_70_70_507 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_70_70 <= (_instruction_decoder_pt_70_70_507 == lit(0xbe28, width: 16))
    _instruction_decoder_pt_71_71_508 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_71_71 <= (_instruction_decoder_pt_71_71_508 == lit(70, width: 8))
    _instruction_decoder_pt_72_72_509 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_72_72 <= (_instruction_decoder_pt_72_72_509 == lit(0x1ef8, width: 14))
    instruction_decoder_pt_73_73 <= (cat(iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[27], iu4_instr[26], iu4_fuse_val) == lit(44, width: 6))
    _instruction_decoder_pt_74_74_510 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_74_74 <= (_instruction_decoder_pt_74_74_510 == lit(0xbe0e, width: 16))
    instruction_decoder_pt_75_75 <= (_instruction_decoder_pt_74_74_510 == lit(0xbe4e, width: 16))
    _instruction_decoder_pt_76_76_511 = cat(
      iu4_fuse_val, iu4_fuse_cmp[31], iu4_fuse_cmp[30], iu4_fuse_cmp[29], iu4_fuse_cmp[28],
      iu4_fuse_cmp[27]
    )
    instruction_decoder_pt_76_76 <= (_instruction_decoder_pt_76_76_511 == lit(37, width: 6))
    _instruction_decoder_pt_77_77_512 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_77_77 <= (_instruction_decoder_pt_77_77_512 == lit(0x3c18, width: 15))
    _instruction_decoder_pt_78_78_513 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_78_78 <= (_instruction_decoder_pt_78_78_513 == lit(0x7d8c, width: 16))
    _instruction_decoder_pt_79_79_514 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_79_79 <= (_instruction_decoder_pt_79_79_514 == lit(0x1fb4, width: 14))
    instruction_decoder_pt_80_80 <= (_br_dep_pt_23_23_430 == lit(0x7c8c, width: 16))
    _instruction_decoder_pt_81_81_515 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_81_81 <= (_instruction_decoder_pt_81_81_515 == lit(0x3934, width: 15))
    instruction_decoder_pt_82_82 <= (_br_dep_pt_40_40_445 == lit(0x7cf4, width: 16))
    _instruction_decoder_pt_83_83_516 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_83_83 <= (_instruction_decoder_pt_83_83_516 == lit(0x3f2a, width: 15))
    _instruction_decoder_pt_84_84_517 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[9], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    instruction_decoder_pt_84_84 <= (_instruction_decoder_pt_84_84_517 == lit(0xed0, width: 13))
    _instruction_decoder_pt_85_85_518 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_85_85 <= (_instruction_decoder_pt_85_85_518 == lit(0x17cb6, width: 17))
    _instruction_decoder_pt_86_86_519 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_86_86 <= (_instruction_decoder_pt_86_86_519 == lit(0x1e14, width: 14))
    _instruction_decoder_pt_87_87_520 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[10],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_87_87 <= (_instruction_decoder_pt_87_87_520 == lit(0x3e30, width: 15))
    _instruction_decoder_pt_88_88_521 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_88_88 <= (_instruction_decoder_pt_88_88_521 == lit(0x3c78, width: 15))
    instruction_decoder_pt_89_89 <= (_br_dep_pt_32_32_439 == lit(0xf866, width: 17))
    _instruction_decoder_pt_90_90_522 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_90_90 <= (_instruction_decoder_pt_90_90_522 == lit(0x3e46, width: 15))
    instruction_decoder_pt_91_91 <= (_instruction_decoder_pt_79_79_514 == lit(0x1f30, width: 14))
    instruction_decoder_pt_92_92 <= (_br_dep_pt_44_44_448 == lit(0x7c7e, width: 16))
    _instruction_decoder_pt_93_93_523 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_93_93 <= (_instruction_decoder_pt_93_93_523 == lit(0x5cb4, width: 15))
    instruction_decoder_pt_94_94 <= (_br_dep_pt_23_23_430 == lit(0x7d3e, width: 16))
    instruction_decoder_pt_95_95 <= (_br_dep_pt_58_58_454 == lit(0x7f24, width: 16))
    instruction_decoder_pt_96_96 <= (_br_dep_pt_32_32_439 == lit(0xf8ac, width: 17))
    instruction_decoder_pt_97_97 <= (_br_dep_pt_40_40_445 == lit(0x7c34, width: 16))
    instruction_decoder_pt_98_98 <= (_br_dep_pt_32_32_439 == lit(0xf824, width: 17))
    instruction_decoder_pt_99_99 <= (_instruction_decoder_pt_85_85_518 == lit(0x17e14, width: 17))
    _instruction_decoder_pt_100_100_524 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_100_100 <= (_instruction_decoder_pt_100_100_524 == lit(0x1e10, width: 14))
    instruction_decoder_pt_101_101 <= (_instruction_decoder_pt_85_85_518 == lit(0x17e94, width: 17))
    _instruction_decoder_pt_102_102_525 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_102_102 <= (_instruction_decoder_pt_102_102_525 == lit(0x3e16, width: 15))
    _instruction_decoder_pt_103_103_526 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    instruction_decoder_pt_103_103 <= (_instruction_decoder_pt_103_103_526 == lit(0x1f25a, width: 18))
    _instruction_decoder_pt_104_104_527 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_104_104 <= (_instruction_decoder_pt_104_104_527 == lit(0x3c00, width: 15))
    _instruction_decoder_pt_105_105_528 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_105_105 <= (_instruction_decoder_pt_105_105_528 == lit(0xbc36, width: 16))
    instruction_decoder_pt_106_106 <= (_br_dep_pt_23_23_430 == lit(0x7d34, width: 16))
    instruction_decoder_pt_107_107 <= (_br_dep_pt_32_32_439 == lit(0xfe66, width: 17))
    _instruction_decoder_pt_108_108_529 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_108_108 <= (_instruction_decoder_pt_108_108_529 == lit(0xbe34, width: 16))
    _instruction_decoder_pt_109_109_530 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_109_109 <= (_instruction_decoder_pt_109_109_530 == lit(0x7a4, width: 12))
    instruction_decoder_pt_110_110 <= (_instruction_decoder_pt_85_85_518 == lit(0x17d56, width: 17))
    _instruction_decoder_pt_111_111_531 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_111_111 <= (_instruction_decoder_pt_111_111_531 == lit(0xbe12, width: 16))
    instruction_decoder_pt_112_112 <= (_br_dep_pt_32_32_439 == lit(0xf9ec, width: 17))
    _instruction_decoder_pt_113_113_532 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    instruction_decoder_pt_113_113 <= (_instruction_decoder_pt_113_113_532 == lit(0x2f95a, width: 18))
    instruction_decoder_pt_114_114 <= (_br_dep_pt_23_23_430 == lit(0x7ffe, width: 16))
    instruction_decoder_pt_115_115 <= (_instruction_decoder_pt_85_85_518 == lit(0x17c36, width: 17))
    instruction_decoder_pt_116_116 <= (_instruction_decoder_pt_41_41_496 == lit(0x5e6, width: 11))
    instruction_decoder_pt_117_117 <= (_br_dep_pt_23_23_430 == lit(0x7c28, width: 16))
    _instruction_decoder_pt_118_118_533 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_118_118 <= (_instruction_decoder_pt_118_118_533 == lit(0x5fb4, width: 15))
    instruction_decoder_pt_119_119 <= (_instruction_decoder_pt_79_79_514 == lit(0x1d66, width: 14))
    instruction_decoder_pt_120_120 <= (_br_dep_pt_23_23_430 == lit(0x7c06, width: 16))
    instruction_decoder_pt_121_121 <= (_br_dep_pt_40_40_445 == lit(0x7da6, width: 16))
    _instruction_decoder_pt_122_122_534 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_122_122 <= (_instruction_decoder_pt_122_122_534 == lit(0x7c94, width: 16))
    instruction_decoder_pt_123_123 <= (_br_dep_pt_32_32_439 == lit(0xf9cc, width: 17))
    _instruction_decoder_pt_124_124_535 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_124_124 <= (_instruction_decoder_pt_124_124_535 == lit(0x3fd6, width: 15))
    _instruction_decoder_pt_125_125_536 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_125_125 <= (_instruction_decoder_pt_125_125_536 == lit(0x789c, width: 16))
    instruction_decoder_pt_126_126 <= (_instruction_decoder_pt_103_103_526 == lit(0x1fb5a, width: 18))
    instruction_decoder_pt_127_127 <= (_instruction_decoder_pt_90_90_522 == lit(0x3fcc, width: 15))
    _instruction_decoder_pt_128_128_537 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_128_128 <= (_instruction_decoder_pt_128_128_537 == lit(0xbf18, width: 16))
    _instruction_decoder_pt_129_129_538 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_fuse_val
    )
    instruction_decoder_pt_129_129 <= (_instruction_decoder_pt_129_129_538 == lit(0x5f3a, width: 15))
    instruction_decoder_pt_130_130 <= (_instruction_decoder_pt_103_103_526 == lit(0x1f352, width: 18))
    _instruction_decoder_pt_131_131_539 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_131_131 <= (_instruction_decoder_pt_131_131_539 == lit(0x3fcc, width: 15))
    _instruction_decoder_pt_132_132_540 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_132_132 <= (_instruction_decoder_pt_132_132_540 == lit(0x1c90, width: 14))
    instruction_decoder_pt_133_133 <= (_br_dep_pt_32_32_439 == lit(0xf8a6, width: 17))
    instruction_decoder_pt_134_134 <= (_instruction_decoder_pt_103_103_526 == lit(0x1fada, width: 18))
    _instruction_decoder_pt_135_135_541 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_135_135 <= (_instruction_decoder_pt_135_135_541 == lit(0x17df4, width: 17))
    instruction_decoder_pt_136_136 <= (_br_dep_pt_32_32_439 == lit(0xf9fe, width: 17))
    _instruction_decoder_pt_137_137_542 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_137_137 <= (_instruction_decoder_pt_137_137_542 == lit(0x3e14, width: 15))
    instruction_decoder_pt_138_138 <= (_br_dep_pt_63_63_455 == lit(0x7c92, width: 16))
    instruction_decoder_pt_139_139 <= (_instruction_decoder_pt_85_85_518 == lit(0x17d76, width: 17))
    instruction_decoder_pt_140_140 <= (_br_dep_pt_32_32_439 == lit(0xfbcc, width: 17))
    _instruction_decoder_pt_141_141_543 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_141_141 <= (_instruction_decoder_pt_141_141_543 == lit(0x7c34, width: 16))
    _instruction_decoder_pt_142_142_544 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    instruction_decoder_pt_142_142 <= (_instruction_decoder_pt_142_142_544 == lit(0xfe4a, width: 17))
    _instruction_decoder_pt_143_143_545 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[20], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_143_143 <= (_instruction_decoder_pt_143_143_545 == lit(0x3c26, width: 15))
    instruction_decoder_pt_144_144 <= (_instruction_decoder_pt_102_102_525 == lit(0x3fac, width: 15))
    instruction_decoder_pt_145_145 <= (_instruction_decoder_pt_77_77_512 == lit(0x3c00, width: 15))
    instruction_decoder_pt_146_146 <= (_br_dep_pt_50_50_451 == lit(0x3fec, width: 15))
    instruction_decoder_pt_147_147 <= (_br_dep_pt_40_40_445 == lit(0x7eac, width: 16))
    _instruction_decoder_pt_148_148_546 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    instruction_decoder_pt_148_148 <= (_instruction_decoder_pt_148_148_546 == lit(0xe06, width: 13))
    instruction_decoder_pt_149_149 <= (_br_dep_pt_23_23_430 == lit(0x7c46, width: 16))
    instruction_decoder_pt_150_150 <= (_br_dep_pt_23_23_430 == lit(0x7fa4, width: 16))
    _instruction_decoder_pt_151_151_547 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_151_151 <= (_instruction_decoder_pt_151_151_547 == lit(0xbfd2, width: 16))
    _instruction_decoder_pt_152_152_548 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_fuse_val
    )
    instruction_decoder_pt_152_152 <= (_instruction_decoder_pt_152_152_548 == lit(0x1d0e, width: 14))
    _instruction_decoder_pt_153_153_549 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_153_153 <= (_instruction_decoder_pt_153_153_549 == lit(0x3e86, width: 15))
    _instruction_decoder_pt_154_154_550 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_154_154 <= (_instruction_decoder_pt_154_154_550 == lit(0x1400, width: 14))
    _instruction_decoder_pt_155_155_551 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_155_155 <= (_instruction_decoder_pt_155_155_551 == lit(0x1d06, width: 14))
    instruction_decoder_pt_156_156 <= (_br_dep_pt_32_32_439 == lit(0xf9dc, width: 17))
    instruction_decoder_pt_157_157 <= (_br_dep_pt_40_40_445 == lit(0x7fec, width: 16))
    instruction_decoder_pt_158_158 <= (_br_dep_pt_44_44_448 == lit(0x7ca6, width: 16))
    instruction_decoder_pt_159_159 <= (_br_dep_pt_32_32_439 == lit(0xf99c, width: 17))
    instruction_decoder_pt_160_160 <= (_br_dep_pt_32_32_439 == lit(0xfc6c, width: 17))
    _instruction_decoder_pt_161_161_552 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_161_161 <= (_instruction_decoder_pt_161_161_552 == lit(0x1d86, width: 14))
    instruction_decoder_pt_162_162 <= (_instruction_decoder_pt_79_79_514 == lit(0x1d86, width: 14))
    instruction_decoder_pt_163_163 <= (_instruction_decoder_pt_83_83_516 == lit(0x3e86, width: 15))
    _instruction_decoder_pt_164_164_553 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    instruction_decoder_pt_164_164 <= (_instruction_decoder_pt_164_164_553 == lit(0xe1e, width: 13))
    _instruction_decoder_pt_165_165_554 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_165_165 <= (_instruction_decoder_pt_165_165_554 == lit(0xbc08, width: 16))
    instruction_decoder_pt_166_166 <= (_br_dep_pt_32_32_439 == lit(0xffa4, width: 17))
    _instruction_decoder_pt_167_167_555 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27],
      iu4_instr[26], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_167_167 <= (_instruction_decoder_pt_167_167_555 == lit(0x2f9f8, width: 18))
    instruction_decoder_pt_168_168 <= (_instruction_decoder_pt_78_78_513 == lit(0x7fac, width: 16))
    _instruction_decoder_pt_169_169_556 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_169_169 <= (_instruction_decoder_pt_169_169_556 == lit(0x2482, width: 15))
    _instruction_decoder_pt_170_170_557 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[20], iu4_instr[10], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_170_170 <= (_instruction_decoder_pt_170_170_557 == lit(0x7ea6, width: 16))
    _instruction_decoder_pt_171_171_558 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[8],
      iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_171_171 <= (_instruction_decoder_pt_171_171_558 == lit(0x1e14, width: 14))
    _instruction_decoder_pt_172_172_559 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[18], iu4_instr[10], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_172_172 <= (_instruction_decoder_pt_172_172_559 == lit(0x7ea6, width: 16))
    _instruction_decoder_pt_173_173_560 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[17], iu4_instr[10], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_173_173 <= (_instruction_decoder_pt_173_173_560 == lit(0x7ea6, width: 16))
    _instruction_decoder_pt_174_174_561 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[15], iu4_instr[10], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_174_174 <= (_instruction_decoder_pt_174_174_561 == lit(0x7ea6, width: 16))
    _instruction_decoder_pt_175_175_562 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[14], iu4_instr[10], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_175_175 <= (_instruction_decoder_pt_175_175_562 == lit(0x7ea6, width: 16))
    _instruction_decoder_pt_176_176_563 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[13], iu4_instr[10], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_176_176 <= (_instruction_decoder_pt_176_176_563 == lit(0x7ea6, width: 16))
    _instruction_decoder_pt_177_177_564 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[12], iu4_instr[10], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_177_177 <= (_instruction_decoder_pt_177_177_564 == lit(0x7ea6, width: 16))
    _instruction_decoder_pt_178_178_565 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[11], iu4_instr[10], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_178_178 <= (_instruction_decoder_pt_178_178_565 == lit(0x7ea6, width: 16))
    _instruction_decoder_pt_179_179_566 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[10],
      iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_179_179 <= (_instruction_decoder_pt_179_179_566 == lit(0x2582, width: 15))
    _instruction_decoder_pt_180_180_567 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_180_180 <= (_instruction_decoder_pt_180_180_567 == lit(0x24c2, width: 15))
    instruction_decoder_pt_181_181 <= (_instruction_decoder_pt_180_180_567 == lit(0x2502, width: 15))
    instruction_decoder_pt_182_182 <= (_instruction_decoder_pt_179_179_566 == lit(0x2442, width: 15))
    instruction_decoder_pt_183_183 <= (_br_dep_pt_32_32_439 == lit(0x998c, width: 17))
    instruction_decoder_pt_184_184 <= (_br_dep_pt_14_14_422 == lit(0x1c2a, width: 14))
    instruction_decoder_pt_185_185 <= (_instruction_decoder_pt_79_79_514 == lit(0x1e10, width: 14))
    instruction_decoder_pt_186_186 <= (_br_dep_pt_32_32_439 == lit(0xf87c, width: 17))
    _instruction_decoder_pt_187_187_568 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[10],
      iu4_instr[9], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_187_187 <= (_instruction_decoder_pt_187_187_568 == lit(0x2542, width: 15))
    instruction_decoder_pt_188_188 <= (_br_dep_pt_63_63_455 == lit(0x7d96, width: 16))
    _instruction_decoder_pt_189_189_569 = cat(
      iu4_instr[31], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_189_189 <= (_instruction_decoder_pt_189_189_569 == lit(0x7926, width: 16))
    instruction_decoder_pt_190_190 <= (_br_dep_pt_58_58_454 == lit(0x7e2a, width: 16))
    _instruction_decoder_pt_191_191_570 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[9], iu4_instr[8],
      iu4_instr[7], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_instr[0], iu4_fuse_val
    )
    instruction_decoder_pt_191_191 <= (_instruction_decoder_pt_191_191_570 == lit(0x1c22, width: 14))
    instruction_decoder_pt_192_192 <= (_br_dep_pt_32_32_439 == lit(0xf966, width: 17))
    _instruction_decoder_pt_193_193_571 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[20], iu4_instr[18],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_193_193 <= (_instruction_decoder_pt_193_193_571 == lit(0x7c90, width: 16))
    _instruction_decoder_pt_194_194_572 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[20], iu4_instr[17],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_194_194 <= (_instruction_decoder_pt_194_194_572 == lit(0x7c90, width: 16))
    _instruction_decoder_pt_195_195_573 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[20], iu4_instr[15],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_195_195 <= (_instruction_decoder_pt_195_195_573 == lit(0x7c90, width: 16))
    _instruction_decoder_pt_196_196_574 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[20], iu4_instr[14],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_196_196 <= (_instruction_decoder_pt_196_196_574 == lit(0x7c90, width: 16))
    _instruction_decoder_pt_197_197_575 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[20], iu4_instr[13],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_197_197 <= (_instruction_decoder_pt_197_197_575 == lit(0x7c90, width: 16))
    _instruction_decoder_pt_198_198_576 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[20], iu4_instr[12],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_198_198 <= (_instruction_decoder_pt_198_198_576 == lit(0x7c90, width: 16))
    _instruction_decoder_pt_199_199_577 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[20], iu4_instr[19],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_199_199 <= (_instruction_decoder_pt_199_199_577 == lit(0x7c90, width: 16))
    _instruction_decoder_pt_200_200_578 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[26], iu4_instr[20], iu4_instr[16],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_200_200 <= (_instruction_decoder_pt_200_200_578 == lit(0x7c90, width: 16))
    instruction_decoder_pt_201_201 <= (_br_dep_pt_23_23_430 == lit(0x7fac, width: 16))
    _instruction_decoder_pt_202_202_579 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[10],
      iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_202_202 <= (_instruction_decoder_pt_202_202_579 == lit(0x4c60, width: 16))
    _instruction_decoder_pt_203_203_580 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[28], iu4_instr[26], iu4_instr[10], iu4_instr[9],
      iu4_instr[8], iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2],
      iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_203_203 <= (_instruction_decoder_pt_203_203_580 == lit(0x1e2a, width: 14))
    _instruction_decoder_pt_204_204_581 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[23],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_204_204 <= (_instruction_decoder_pt_204_204_581 == lit(0x4e20, width: 16))
    instruction_decoder_pt_205_205 <= (_br_dep_pt_32_32_439 == lit(0xfae6, width: 17))
    _instruction_decoder_pt_206_206_582 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[5], iu4_instr[4], iu4_instr[3],
      iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    instruction_decoder_pt_206_206 <= (_instruction_decoder_pt_206_206_582 == lit(0x7c0e, width: 16))
    instruction_decoder_pt_207_207 <= (_br_dep_pt_80_80_469 == lit(0x1f026, width: 18))
    instruction_decoder_pt_208_208 <= (_br_dep_pt_63_63_455 == lit(0x4c32, width: 16))
    instruction_decoder_pt_209_209 <= (_br_dep_pt_32_32_439 == lit(0xfc00, width: 17))
    _instruction_decoder_pt_210_210_583 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[19], iu4_instr[16], iu4_instr[10], iu4_instr[7], iu4_instr[6], iu4_instr[5],
      iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_210_210 <= (_instruction_decoder_pt_210_210_583 == lit(0xf8a6, width: 17))
    _instruction_decoder_pt_211_211_584 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[10], iu4_instr[8], iu4_instr[7], iu4_instr[6], iu4_instr[5], iu4_instr[4],
      iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_instr[0], iu4_fuse_val
    )
    instruction_decoder_pt_211_211 <= (_instruction_decoder_pt_211_211_584 == lit(0xfa5a, width: 17))
    instruction_decoder_pt_212_212 <= (_br_dep_pt_32_32_439 == lit(0xfe24, width: 17))
    instruction_decoder_pt_213_213 <= (_br_dep_pt_44_44_448 == lit(0x4c4c, width: 16))
    _instruction_decoder_pt_214_214_585 = cat(
      core64, iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[10], iu4_instr[8], iu4_instr[7],
      iu4_instr[6], iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1],
      iu4_fuse_val
    )
    instruction_decoder_pt_214_214 <= (_instruction_decoder_pt_214_214_585 == lit(0x2fd2, width: 14))
    instruction_decoder_pt_215_215 <= (_br_dep_pt_80_80_469 == lit(0x1f120, width: 18))
    instruction_decoder_pt_216_216 <= (_br_dep_pt_32_32_439 == lit(0x992c, width: 17))
    instruction_decoder_pt_217_217 <= (_instruction_decoder_pt_202_202_579 == lit(0x4820, width: 16))
    instruction_decoder_pt_218_218 <= (_instruction_decoder_pt_211_211_584 == lit(0xfeda, width: 17))
    _instruction_decoder_pt_219_219_586 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[22], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_219_219 <= (_instruction_decoder_pt_219_219_586 == lit(0x1fcac, width: 18))
    _instruction_decoder_pt_220_220_587 = cat(
      iu4_instr[31], iu4_instr[30], iu4_instr[29], iu4_instr[28], iu4_instr[27], iu4_instr[26],
      iu4_instr[21], iu4_instr[10], iu4_instr[9], iu4_instr[8], iu4_instr[7], iu4_instr[6],
      iu4_instr[5], iu4_instr[4], iu4_instr[3], iu4_instr[2], iu4_instr[1], iu4_fuse_val
    )
    instruction_decoder_pt_220_220 <= (_instruction_decoder_pt_220_220_587 == lit(0x1f4ac, width: 18))
    instruction_decoder_pt_221_221 <= (_br_dep_pt_32_32_439 == lit(0x200, width: 17))
    _instruction_decoder_pt_222_222_588 = cat(
      iu4_fuse_val, iu4_fuse_cmp[31], iu4_fuse_cmp[30], iu4_fuse_cmp[29], iu4_fuse_cmp[28],
      iu4_fuse_cmp[27], iu4_fuse_cmp[26], iu4_fuse_cmp[10], iu4_fuse_cmp[9], iu4_fuse_cmp[8],
      iu4_fuse_cmp[7], iu4_fuse_cmp[5], iu4_fuse_cmp[4], iu4_fuse_cmp[3], iu4_fuse_cmp[2],
      iu4_fuse_cmp[1]
    )
    instruction_decoder_pt_222_222 <= (_instruction_decoder_pt_222_222_588 == lit(0xbe00, width: 16))
    instruction_decoder_pt <= cat(
      instruction_decoder_pt_222_222, instruction_decoder_pt_221_221, instruction_decoder_pt_220_220,
      instruction_decoder_pt_219_219, instruction_decoder_pt_218_218, instruction_decoder_pt_217_217,
      instruction_decoder_pt_216_216, instruction_decoder_pt_215_215, instruction_decoder_pt_214_214,
      instruction_decoder_pt_213_213, instruction_decoder_pt_212_212, instruction_decoder_pt_211_211,
      instruction_decoder_pt_210_210, instruction_decoder_pt_209_209, instruction_decoder_pt_208_208,
      instruction_decoder_pt_207_207, instruction_decoder_pt_206_206, instruction_decoder_pt_205_205,
      instruction_decoder_pt_204_204, instruction_decoder_pt_203_203, instruction_decoder_pt_202_202,
      instruction_decoder_pt_201_201, instruction_decoder_pt_200_200, instruction_decoder_pt_199_199,
      instruction_decoder_pt_198_198, instruction_decoder_pt_197_197, instruction_decoder_pt_196_196,
      instruction_decoder_pt_195_195, instruction_decoder_pt_194_194, instruction_decoder_pt_193_193,
      instruction_decoder_pt_192_192, instruction_decoder_pt_191_191, instruction_decoder_pt_190_190,
      instruction_decoder_pt_189_189, instruction_decoder_pt_188_188, instruction_decoder_pt_187_187,
      instruction_decoder_pt_186_186, instruction_decoder_pt_185_185, instruction_decoder_pt_184_184,
      instruction_decoder_pt_183_183, instruction_decoder_pt_182_182, instruction_decoder_pt_181_181,
      instruction_decoder_pt_180_180, instruction_decoder_pt_179_179, instruction_decoder_pt_178_178,
      instruction_decoder_pt_177_177, instruction_decoder_pt_176_176, instruction_decoder_pt_175_175,
      instruction_decoder_pt_174_174, instruction_decoder_pt_173_173, instruction_decoder_pt_172_172,
      instruction_decoder_pt_171_171, instruction_decoder_pt_170_170, instruction_decoder_pt_169_169,
      instruction_decoder_pt_168_168, instruction_decoder_pt_167_167, instruction_decoder_pt_166_166,
      instruction_decoder_pt_165_165, instruction_decoder_pt_164_164, instruction_decoder_pt_163_163,
      instruction_decoder_pt_162_162, instruction_decoder_pt_161_161, instruction_decoder_pt_160_160,
      instruction_decoder_pt_159_159, instruction_decoder_pt_158_158, instruction_decoder_pt_157_157,
      instruction_decoder_pt_156_156, instruction_decoder_pt_155_155, instruction_decoder_pt_154_154,
      instruction_decoder_pt_153_153, instruction_decoder_pt_152_152, instruction_decoder_pt_151_151,
      instruction_decoder_pt_150_150, instruction_decoder_pt_149_149, instruction_decoder_pt_148_148,
      instruction_decoder_pt_147_147, instruction_decoder_pt_146_146, instruction_decoder_pt_145_145,
      instruction_decoder_pt_144_144, instruction_decoder_pt_143_143, instruction_decoder_pt_142_142,
      instruction_decoder_pt_141_141, instruction_decoder_pt_140_140, instruction_decoder_pt_139_139,
      instruction_decoder_pt_138_138, instruction_decoder_pt_137_137, instruction_decoder_pt_136_136,
      instruction_decoder_pt_135_135, instruction_decoder_pt_134_134, instruction_decoder_pt_133_133,
      instruction_decoder_pt_132_132, instruction_decoder_pt_131_131, instruction_decoder_pt_130_130,
      instruction_decoder_pt_129_129, instruction_decoder_pt_128_128, instruction_decoder_pt_127_127,
      instruction_decoder_pt_126_126, instruction_decoder_pt_125_125, instruction_decoder_pt_124_124,
      instruction_decoder_pt_123_123, instruction_decoder_pt_122_122, instruction_decoder_pt_121_121,
      instruction_decoder_pt_120_120, instruction_decoder_pt_119_119, instruction_decoder_pt_118_118,
      instruction_decoder_pt_117_117, instruction_decoder_pt_116_116, instruction_decoder_pt_115_115,
      instruction_decoder_pt_114_114, instruction_decoder_pt_113_113, instruction_decoder_pt_112_112,
      instruction_decoder_pt_111_111, instruction_decoder_pt_110_110, instruction_decoder_pt_109_109,
      instruction_decoder_pt_108_108, instruction_decoder_pt_107_107, instruction_decoder_pt_106_106,
      instruction_decoder_pt_105_105, instruction_decoder_pt_104_104, instruction_decoder_pt_103_103,
      instruction_decoder_pt_102_102, instruction_decoder_pt_101_101, instruction_decoder_pt_100_100,
      instruction_decoder_pt_99_99, instruction_decoder_pt_98_98, instruction_decoder_pt_97_97,
      instruction_decoder_pt_96_96, instruction_decoder_pt_95_95, instruction_decoder_pt_94_94,
      instruction_decoder_pt_93_93, instruction_decoder_pt_92_92, instruction_decoder_pt_91_91,
      instruction_decoder_pt_90_90, instruction_decoder_pt_89_89, instruction_decoder_pt_88_88,
      instruction_decoder_pt_87_87, instruction_decoder_pt_86_86, instruction_decoder_pt_85_85,
      instruction_decoder_pt_84_84, instruction_decoder_pt_83_83, instruction_decoder_pt_82_82,
      instruction_decoder_pt_81_81, instruction_decoder_pt_80_80, instruction_decoder_pt_79_79,
      instruction_decoder_pt_78_78, instruction_decoder_pt_77_77, instruction_decoder_pt_76_76,
      instruction_decoder_pt_75_75, instruction_decoder_pt_74_74, instruction_decoder_pt_73_73,
      instruction_decoder_pt_72_72, instruction_decoder_pt_71_71, instruction_decoder_pt_70_70,
      instruction_decoder_pt_69_69, instruction_decoder_pt_68_68, instruction_decoder_pt_67_67,
      instruction_decoder_pt_66_66, instruction_decoder_pt_65_65, instruction_decoder_pt_64_64,
      instruction_decoder_pt_63_63, instruction_decoder_pt_62_62, instruction_decoder_pt_61_61,
      instruction_decoder_pt_60_60, instruction_decoder_pt_59_59, instruction_decoder_pt_58_58,
      instruction_decoder_pt_57_57, instruction_decoder_pt_56_56, instruction_decoder_pt_55_55,
      instruction_decoder_pt_54_54, instruction_decoder_pt_53_53, instruction_decoder_pt_52_52,
      instruction_decoder_pt_51_51, instruction_decoder_pt_50_50, instruction_decoder_pt_49_49,
      instruction_decoder_pt_48_48, instruction_decoder_pt_47_47, instruction_decoder_pt_46_46,
      instruction_decoder_pt_45_45, instruction_decoder_pt_44_44, instruction_decoder_pt_43_43,
      instruction_decoder_pt_42_42, instruction_decoder_pt_41_41, instruction_decoder_pt_40_40,
      instruction_decoder_pt_39_39, instruction_decoder_pt_38_38, instruction_decoder_pt_37_37,
      instruction_decoder_pt_36_36, instruction_decoder_pt_35_35, instruction_decoder_pt_34_34,
      instruction_decoder_pt_33_33, instruction_decoder_pt_32_32, instruction_decoder_pt_31_31,
      instruction_decoder_pt_30_30, instruction_decoder_pt_29_29, instruction_decoder_pt_28_28,
      instruction_decoder_pt_27_27, instruction_decoder_pt_26_26, instruction_decoder_pt_25_25,
      instruction_decoder_pt_24_24, instruction_decoder_pt_23_23, instruction_decoder_pt_22_22,
      instruction_decoder_pt_21_21, instruction_decoder_pt_20_20, instruction_decoder_pt_19_19,
      instruction_decoder_pt_18_18, instruction_decoder_pt_17_17, instruction_decoder_pt_16_16,
      instruction_decoder_pt_15_15, instruction_decoder_pt_14_14, instruction_decoder_pt_13_13,
      instruction_decoder_pt_12_12, instruction_decoder_pt_11_11, instruction_decoder_pt_10_10,
      instruction_decoder_pt_9_9, instruction_decoder_pt_8_8, instruction_decoder_pt_7_7,
      instruction_decoder_pt_6_6, instruction_decoder_pt_5_5, instruction_decoder_pt_4_4,
      instruction_decoder_pt_3_3, instruction_decoder_pt_2_2, instruction_decoder_pt_1_1,
      instruction_decoder_pt_0_0
    )
    _latency_0_0_589 = ((instruction_decoder_pt_222_222 | instruction_decoder_pt_214_214) | instruction_decoder_pt_204_204)
    _latency_0_0_590 = (((_latency_0_0_589 | instruction_decoder_pt_202_202) | instruction_decoder_pt_191_191) | instruction_decoder_pt_187_187)
    _latency_0_0_591 = (((_latency_0_0_590 | instruction_decoder_pt_185_185) | instruction_decoder_pt_184_184) | instruction_decoder_pt_183_183)
    _latency_0_0_592 = (((_latency_0_0_591 | instruction_decoder_pt_182_182) | instruction_decoder_pt_181_181) | instruction_decoder_pt_180_180)
    _latency_0_0_593 = (((_latency_0_0_592 | instruction_decoder_pt_179_179) | instruction_decoder_pt_171_171) | instruction_decoder_pt_169_169)
    _latency_0_0_594 = (((_latency_0_0_593 | instruction_decoder_pt_160_160) | instruction_decoder_pt_159_159) | instruction_decoder_pt_156_156)
    _latency_0_0_595 = (((_latency_0_0_594 | instruction_decoder_pt_154_154) | instruction_decoder_pt_152_152) | instruction_decoder_pt_149_149)
    _latency_0_0_596 = (((_latency_0_0_595 | instruction_decoder_pt_147_147) | instruction_decoder_pt_146_146) | instruction_decoder_pt_143_143)
    _latency_0_0_597 = (((_latency_0_0_596 | instruction_decoder_pt_141_141) | instruction_decoder_pt_140_140) | instruction_decoder_pt_139_139)
    _latency_0_0_598 = (((_latency_0_0_597 | instruction_decoder_pt_136_136) | instruction_decoder_pt_135_135) | instruction_decoder_pt_134_134)
    _latency_0_0_599 = (((_latency_0_0_598 | instruction_decoder_pt_133_133) | instruction_decoder_pt_132_132) | instruction_decoder_pt_131_131)
    _latency_0_0_600 = (((_latency_0_0_599 | instruction_decoder_pt_130_130) | instruction_decoder_pt_129_129) | instruction_decoder_pt_128_128)
    _latency_0_0_601 = (((_latency_0_0_600 | instruction_decoder_pt_127_127) | instruction_decoder_pt_126_126) | instruction_decoder_pt_125_125)
    _latency_0_0_602 = (((_latency_0_0_601 | instruction_decoder_pt_123_123) | instruction_decoder_pt_121_121) | instruction_decoder_pt_120_120)
    _latency_0_0_603 = (((_latency_0_0_602 | instruction_decoder_pt_119_119) | instruction_decoder_pt_118_118) | instruction_decoder_pt_117_117)
    _latency_0_0_604 = (((_latency_0_0_603 | instruction_decoder_pt_115_115) | instruction_decoder_pt_114_114) | instruction_decoder_pt_113_113)
    _latency_0_0_605 = (((_latency_0_0_604 | instruction_decoder_pt_112_112) | instruction_decoder_pt_111_111) | instruction_decoder_pt_110_110)
    _latency_0_0_606 = (((_latency_0_0_605 | instruction_decoder_pt_107_107) | instruction_decoder_pt_105_105) | instruction_decoder_pt_104_104)
    _latency_0_0_607 = (((_latency_0_0_606 | instruction_decoder_pt_103_103) | instruction_decoder_pt_101_101) | instruction_decoder_pt_99_99)
    _latency_0_0_608 = (((_latency_0_0_607 | instruction_decoder_pt_96_96) | instruction_decoder_pt_94_94) | instruction_decoder_pt_93_93)
    _latency_0_0_609 = (((_latency_0_0_608 | instruction_decoder_pt_92_92) | instruction_decoder_pt_91_91) | instruction_decoder_pt_90_90)
    _latency_0_0_610 = (((_latency_0_0_609 | instruction_decoder_pt_89_89) | instruction_decoder_pt_88_88) | instruction_decoder_pt_87_87)
    _latency_0_0_611 = (((_latency_0_0_610 | instruction_decoder_pt_85_85) | instruction_decoder_pt_84_84) | instruction_decoder_pt_83_83)
    _latency_0_0_612 = (((_latency_0_0_611 | instruction_decoder_pt_82_82) | instruction_decoder_pt_81_81) | instruction_decoder_pt_80_80)
    _latency_0_0_613 = (((_latency_0_0_612 | instruction_decoder_pt_79_79) | instruction_decoder_pt_78_78) | instruction_decoder_pt_77_77)
    _latency_0_0_614 = (((_latency_0_0_613 | instruction_decoder_pt_76_76) | instruction_decoder_pt_75_75) | instruction_decoder_pt_74_74)
    _latency_0_0_615 = (((_latency_0_0_614 | instruction_decoder_pt_72_72) | instruction_decoder_pt_70_70) | instruction_decoder_pt_69_69)
    _latency_0_0_616 = (((_latency_0_0_615 | instruction_decoder_pt_68_68) | instruction_decoder_pt_67_67) | instruction_decoder_pt_66_66)
    _latency_0_0_617 = (((_latency_0_0_616 | instruction_decoder_pt_64_64) | instruction_decoder_pt_63_63) | instruction_decoder_pt_62_62)
    _latency_0_0_618 = (((_latency_0_0_617 | instruction_decoder_pt_61_61) | instruction_decoder_pt_60_60) | instruction_decoder_pt_59_59)
    _latency_0_0_619 = (((_latency_0_0_618 | instruction_decoder_pt_58_58) | instruction_decoder_pt_57_57) | instruction_decoder_pt_56_56)
    _latency_0_0_620 = (((_latency_0_0_619 | instruction_decoder_pt_55_55) | instruction_decoder_pt_54_54) | instruction_decoder_pt_53_53)
    _latency_0_0_621 = (((_latency_0_0_620 | instruction_decoder_pt_52_52) | instruction_decoder_pt_44_44) | instruction_decoder_pt_43_43)
    _latency_0_0_622 = (((_latency_0_0_621 | instruction_decoder_pt_42_42) | instruction_decoder_pt_41_41) | instruction_decoder_pt_39_39)
    _latency_0_0_623 = (((_latency_0_0_622 | instruction_decoder_pt_38_38) | instruction_decoder_pt_22_22) | instruction_decoder_pt_16_16)
    _latency_0_0_624 = (((_latency_0_0_623 | instruction_decoder_pt_15_15) | instruction_decoder_pt_13_13) | instruction_decoder_pt_12_12)
    _latency_0_0_625 = (((_latency_0_0_624 | instruction_decoder_pt_10_10) | instruction_decoder_pt_9_9) | instruction_decoder_pt_8_8)
    _latency_0_0_626 = (((_latency_0_0_625 | instruction_decoder_pt_7_7) | instruction_decoder_pt_6_6) | instruction_decoder_pt_4_4)
    _latency_0_0_627 = (((_latency_0_0_626 | instruction_decoder_pt_3_3) | instruction_decoder_pt_2_2) | instruction_decoder_pt_1_1)
    latency_0_0 <= (_latency_0_0_627 | instruction_decoder_pt_0_0)
    _latency_1_1_628 = ((instruction_decoder_pt_222_222 | instruction_decoder_pt_221_221) | instruction_decoder_pt_217_217)
    _latency_1_1_629 = (((_latency_1_1_628 | instruction_decoder_pt_210_210) | instruction_decoder_pt_205_205) | instruction_decoder_pt_204_204)
    _latency_1_1_630 = (((_latency_1_1_629 | instruction_decoder_pt_202_202) | instruction_decoder_pt_187_187) | instruction_decoder_pt_183_183)
    _latency_1_1_631 = (((_latency_1_1_630 | instruction_decoder_pt_182_182) | instruction_decoder_pt_181_181) | instruction_decoder_pt_180_180)
    _latency_1_1_632 = (((_latency_1_1_631 | instruction_decoder_pt_179_179) | instruction_decoder_pt_178_178) | instruction_decoder_pt_177_177)
    _latency_1_1_633 = (((_latency_1_1_632 | instruction_decoder_pt_176_176) | instruction_decoder_pt_175_175) | instruction_decoder_pt_174_174)
    _latency_1_1_634 = (((_latency_1_1_633 | instruction_decoder_pt_173_173) | instruction_decoder_pt_172_172) | instruction_decoder_pt_170_170)
    _latency_1_1_635 = (((_latency_1_1_634 | instruction_decoder_pt_169_169) | instruction_decoder_pt_167_167) | instruction_decoder_pt_166_166)
    _latency_1_1_636 = (((_latency_1_1_635 | instruction_decoder_pt_160_160) | instruction_decoder_pt_159_159) | instruction_decoder_pt_158_158)
    _latency_1_1_637 = (((_latency_1_1_636 | instruction_decoder_pt_156_156) | instruction_decoder_pt_151_151) | instruction_decoder_pt_150_150)
    _latency_1_1_638 = (((_latency_1_1_637 | instruction_decoder_pt_149_149) | instruction_decoder_pt_147_147) | instruction_decoder_pt_146_146)
    _latency_1_1_639 = (((_latency_1_1_638 | instruction_decoder_pt_142_142) | instruction_decoder_pt_141_141) | instruction_decoder_pt_140_140)
    _latency_1_1_640 = (((_latency_1_1_639 | instruction_decoder_pt_139_139) | instruction_decoder_pt_138_138) | instruction_decoder_pt_136_136)
    _latency_1_1_641 = (((_latency_1_1_640 | instruction_decoder_pt_135_135) | instruction_decoder_pt_134_134) | instruction_decoder_pt_133_133)
    _latency_1_1_642 = (((_latency_1_1_641 | instruction_decoder_pt_131_131) | instruction_decoder_pt_130_130) | instruction_decoder_pt_127_127)
    _latency_1_1_643 = (((_latency_1_1_642 | instruction_decoder_pt_126_126) | instruction_decoder_pt_123_123) | instruction_decoder_pt_122_122)
    _latency_1_1_644 = (((_latency_1_1_643 | instruction_decoder_pt_120_120) | instruction_decoder_pt_117_117) | instruction_decoder_pt_115_115)
    _latency_1_1_645 = (((_latency_1_1_644 | instruction_decoder_pt_114_114) | instruction_decoder_pt_113_113) | instruction_decoder_pt_112_112)
    _latency_1_1_646 = (((_latency_1_1_645 | instruction_decoder_pt_111_111) | instruction_decoder_pt_110_110) | instruction_decoder_pt_108_108)
    _latency_1_1_647 = (((_latency_1_1_646 | instruction_decoder_pt_107_107) | instruction_decoder_pt_106_106) | instruction_decoder_pt_103_103)
    _latency_1_1_648 = (((_latency_1_1_647 | instruction_decoder_pt_101_101) | instruction_decoder_pt_99_99) | instruction_decoder_pt_98_98)
    _latency_1_1_649 = (((_latency_1_1_648 | instruction_decoder_pt_97_97) | instruction_decoder_pt_96_96) | instruction_decoder_pt_95_95)
    _latency_1_1_650 = (((_latency_1_1_649 | instruction_decoder_pt_94_94) | instruction_decoder_pt_92_92) | instruction_decoder_pt_90_90)
    _latency_1_1_651 = (((_latency_1_1_650 | instruction_decoder_pt_89_89) | instruction_decoder_pt_85_85) | instruction_decoder_pt_83_83)
    _latency_1_1_652 = (((_latency_1_1_651 | instruction_decoder_pt_82_82) | instruction_decoder_pt_80_80) | instruction_decoder_pt_78_78)
    _latency_1_1_653 = (((_latency_1_1_652 | instruction_decoder_pt_76_76) | instruction_decoder_pt_75_75) | instruction_decoder_pt_74_74)
    _latency_1_1_654 = (((_latency_1_1_653 | instruction_decoder_pt_70_70) | instruction_decoder_pt_69_69) | instruction_decoder_pt_67_67)
    _latency_1_1_655 = (((_latency_1_1_654 | instruction_decoder_pt_66_66) | instruction_decoder_pt_64_64) | instruction_decoder_pt_63_63)
    _latency_1_1_656 = (((_latency_1_1_655 | instruction_decoder_pt_62_62) | instruction_decoder_pt_61_61) | instruction_decoder_pt_59_59)
    _latency_1_1_657 = (((_latency_1_1_656 | instruction_decoder_pt_58_58) | instruction_decoder_pt_56_56) | instruction_decoder_pt_55_55)
    _latency_1_1_658 = (((_latency_1_1_657 | instruction_decoder_pt_54_54) | instruction_decoder_pt_53_53) | instruction_decoder_pt_52_52)
    _latency_1_1_659 = (((_latency_1_1_658 | instruction_decoder_pt_44_44) | instruction_decoder_pt_42_42) | instruction_decoder_pt_38_38)
    _latency_1_1_660 = (((_latency_1_1_659 | instruction_decoder_pt_22_22) | instruction_decoder_pt_16_16) | instruction_decoder_pt_15_15)
    _latency_1_1_661 = (((_latency_1_1_660 | instruction_decoder_pt_13_13) | instruction_decoder_pt_9_9) | instruction_decoder_pt_8_8)
    latency_1_1 <= ((_latency_1_1_661 | instruction_decoder_pt_7_7) | instruction_decoder_pt_6_6)
    _latency_2_2_662 = ((instruction_decoder_pt_221_221 | instruction_decoder_pt_210_210) | instruction_decoder_pt_206_206)
    _latency_2_2_663 = (((_latency_2_2_662 | instruction_decoder_pt_205_205) | instruction_decoder_pt_183_183) | instruction_decoder_pt_178_178)
    _latency_2_2_664 = (((_latency_2_2_663 | instruction_decoder_pt_177_177) | instruction_decoder_pt_176_176) | instruction_decoder_pt_175_175)
    _latency_2_2_665 = (((_latency_2_2_664 | instruction_decoder_pt_174_174) | instruction_decoder_pt_173_173) | instruction_decoder_pt_172_172)
    _latency_2_2_666 = (((_latency_2_2_665 | instruction_decoder_pt_170_170) | instruction_decoder_pt_166_166) | instruction_decoder_pt_158_158)
    _latency_2_2_667 = (((_latency_2_2_666 | instruction_decoder_pt_156_156) | instruction_decoder_pt_151_151) | instruction_decoder_pt_150_150)
    _latency_2_2_668 = (((_latency_2_2_667 | instruction_decoder_pt_142_142) | instruction_decoder_pt_138_138) | instruction_decoder_pt_135_135)
    _latency_2_2_669 = (((_latency_2_2_668 | instruction_decoder_pt_134_134) | instruction_decoder_pt_133_133) | instruction_decoder_pt_130_130)
    _latency_2_2_670 = (((_latency_2_2_669 | instruction_decoder_pt_126_126) | instruction_decoder_pt_124_124) | instruction_decoder_pt_120_120)
    _latency_2_2_671 = (((_latency_2_2_670 | instruction_decoder_pt_117_117) | instruction_decoder_pt_113_113) | instruction_decoder_pt_111_111)
    _latency_2_2_672 = (((_latency_2_2_671 | instruction_decoder_pt_107_107) | instruction_decoder_pt_103_103) | instruction_decoder_pt_102_102)
    _latency_2_2_673 = (((_latency_2_2_672 | instruction_decoder_pt_98_98) | instruction_decoder_pt_95_95) | instruction_decoder_pt_90_90)
    _latency_2_2_674 = (((_latency_2_2_673 | instruction_decoder_pt_89_89) | instruction_decoder_pt_82_82) | instruction_decoder_pt_70_70)
    _latency_2_2_675 = (((_latency_2_2_674 | instruction_decoder_pt_69_69) | instruction_decoder_pt_64_64) | instruction_decoder_pt_56_56)
    latency_2_2 <= (_latency_2_2_675 | instruction_decoder_pt_43_43)
    latency <= cat(lit(0, width: 1), latency_2_2, latency_1_1, latency_0_0)
    iu5_fusion_woaxu_15_0 <= iu4_fuse_cmp[15..0]
    iu5_fusion_woaxu_16_16 <= iu4_fuse_cmp[21]
    _iu5_fusion_woaxu_18_17_676 = (lit(0, width: 32) | mux((iu4_fuse_cmp[31..26] == lit(11, width: 6)), lit(1, width: 32), lit(0, width: 32)))
    _iu5_fusion_woaxu_18_17_677 = mux(((iu4_fuse_cmp[31..26] == lit(31, width: 6)) & (iu4_fuse_cmp[10..1] == lit(32, width: 10))), lit(2, width: 32), lit(0, width: 32))
    _iu5_fusion_woaxu_18_17_678 = ((_iu5_fusion_woaxu_18_17_676 | _iu5_fusion_woaxu_18_17_677) | mux((iu4_fuse_cmp[31..26] == lit(10, width: 6)), lit(3, width: 32), lit(0, width: 32)))
    iu5_fusion_woaxu_18_17 <= _iu5_fusion_woaxu_18_17_678.resize(2)
    iu5_fusion_woaxu <= cat(iu4_fuse_val, iu5_fusion_woaxu_18_17, iu5_fusion_woaxu_16_16, iu5_fusion_woaxu_15_0)
    sov <= cat(
      iu5_vld_scout, iu5_ucode_scout, iu5_2ucode_scout, iu5_fuse_nop_scout, iu5_error_scout,
      iu5_btb_entry_scout, iu5_btb_hist_scout, iu5_bta_val_scout, iu5_fusion_scout, iu5_rte_lq_scout,
      iu5_rte_sq_scout, iu5_rte_fx0_scout, iu5_rte_fx1_scout, iu5_rte_axu0_scout, iu5_rte_axu1_scout,
      iu5_valop_scout, iu5_ord_scout, iu5_cord_scout, iu5_spec_scout, iu5_isram_scout,
      iu5_type_fp_scout, iu5_type_ap_scout, iu5_type_spv_scout, iu5_type_st_scout,
      iu5_async_block_scout, iu5_np1_flush_scout, iu5_core_block_scout, iu5_isload_scout,
      iu5_isstore_scout, iu5_instr_scout, iu5_ifar_scout, iu5_bta_scout, iu5_ilat_scout,
      iu5_t1_v_scout, iu5_t1_t_scout, iu5_t1_a_scout, iu5_t2_v_scout, iu5_t2_a_scout, iu5_t2_t_scout,
      iu5_t3_v_scout, iu5_t3_a_scout, iu5_t3_t_scout, iu5_s1_v_scout, iu5_s1_a_scout, iu5_s1_t_scout,
      iu5_s2_v_scout, iu5_s2_a_scout, iu5_s2_t_scout, iu5_s3_v_scout, iu5_s3_a_scout, iu5_s3_t_scout,
      iu5_br_pred_scout, iu5_bh_update_scout, iu5_bh0_hist_scout, iu5_bh1_hist_scout,
      iu5_bh2_hist_scout, iu5_gshare_scout, iu5_ls_ptr_scout, iu5_match_scout,
      spr_epcr_dgtmi_latch_scout, spr_msrp_uclep_latch_scout, spr_msr_pr_latch_scout,
      spr_msr_gs_latch_scout, spr_msr_ucle_latch_scout, spr_ccr2_ucode_dis_latch_scout,
      cp_flush_latch_scout
    )
  end
end
