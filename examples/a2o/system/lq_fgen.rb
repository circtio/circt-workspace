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
# //
# //  Description:  XU LSU Flush Generation
# //
# //*****************************************************************************
#
# // ##########################################################################################
# // VHDL Contents
# // 1) Reload Flush generation
# // 2) Back-Invalidate Flush generation
# // 4) Instruction Flush Handling
# // ##########################################################################################

# dev/verilog/work/lq_fgen.v:45 (fixed configuration)
class LqFgen < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_fgen"
  end

  input :ex0_i0_vld
  input :ex0_i0_ucode_preissue
  input :ex0_i0_2ucode
  input :ex0_i0_ucode_cnt, width: 3
  input :ex0_i1_vld
  input :ex0_i1_ucode_preissue
  input :ex0_i1_2ucode
  input :ex0_i1_ucode_cnt, width: 3
  input :dec_dcc_ex1_expt_det
  input :dec_dcc_ex1_priv_prog
  input :dec_dcc_ex1_hypv_prog
  input :dec_dcc_ex1_illeg_prog
  input :dec_dcc_ex1_dlock_excp
  input :dec_dcc_ex1_ilock_excp
  input :dec_dcc_ex1_ehpriv_excp
  input :byp_dcc_ex2_req_aborted
  input :ex3_stg_act
  input :ex4_stg_act
  input :ex1_thrd_id
  input :ex2_thrd_id
  input :ex3_thrd_id
  input :ex4_thrd_id
  input :ex5_thrd_id
  input :ex3_cache_acc
  input :ex3_ucode_val
  input :ex3_ucode_cnt, width: 3
  input :ex4_ucode_op
  input :ex4_mem_attr, width: 9
  input :ex4_blkable_touch
  input :ex3_ldst_fexcpt
  input :ex3_axu_op_val
  input :ex3_axu_instr_type, width: 3
  input :ex3_optype16
  input :ex3_optype8
  input :ex3_optype4
  input :ex3_optype2
  input :ex3_eff_addr, width: 7
  input :ex3_icswx_type
  input :ex3_dcbz_instr
  input :ex3_resv_instr
  input :ex3_mword_instr
  input :ex3_ldawx_instr
  input :ex3_illeg_lswx
  input :ex4_icswx_dsi
  input :ex4_wclr_all_val
  input :ex4_wNComp_rcvd
  input :ex4_dac_int_det
  input :ex4_strg_gate
  input :ex4_restart_val
  input :ex5_restart_val
  input :spr_ccr2_ucode_dis
  input :spr_ccr2_notlb
  input :spr_xucr0_mddp
  input :spr_xucr0_mdcp
  input :spr_xucr4_mmu_mchk
  input :spr_xucr4_mddmh
  input :derat_dcc_ex4_restart
  input :derat_dcc_ex4_wimge_w
  input :derat_dcc_ex4_wimge_i
  input :derat_dcc_ex4_miss
  input :derat_dcc_ex4_tlb_err
  input :derat_dcc_ex4_dsi
  input :derat_dcc_ex4_vf
  input :derat_dcc_ex4_multihit_err_det
  input :derat_dcc_ex4_multihit_err_flush
  input :derat_dcc_ex4_tlb_inelig
  input :derat_dcc_ex4_pt_fault
  input :derat_dcc_ex4_lrat_miss
  input :derat_dcc_ex4_tlb_multihit
  input :derat_dcc_ex4_tlb_par_err
  input :derat_dcc_ex4_lru_par_err
  input :derat_dcc_ex4_par_err_det
  input :derat_dcc_ex4_par_err_flush
  input :derat_fir_par_err
  input :derat_fir_multihit
  input :dir_dcc_ex5_dir_perr_det
  input :dir_dcc_ex5_dc_perr_det
  input :dir_dcc_ex5_dir_perr_flush
  input :dir_dcc_ex5_dc_perr_flush
  input :dir_dcc_ex5_multihit_det
  input :dir_dcc_ex5_multihit_flush
  input :dir_dcc_stq4_dir_perr_det
  input :dir_dcc_stq4_multihit_det
  input :dir_dcc_ex5_stp_flush
  input :spr_xucr0_aflsta
  input :spr_xucr0_flsta
  input :spr_ccr2_ap
  input :spr_msr_fp
  input :spr_msr_spv
  input :iu_lq_cp_flush
  output :ex4_ucode_restart
  output :ex4_sfx_excpt_det
  output :ex4_excp_det
  output :ex4_wNComp_excp
  output :ex4_wNComp_excp_restart
  output :ex5_flush_req
  output :ex5_blk_tlb_req
  output :ex5_flush_pfetch
  output :fgen_ex4_cp_flush
  output :fgen_ex5_cp_flush
  output :fgen_ex1_stg_flush
  output :fgen_ex2_stg_flush
  output :fgen_ex3_stg_flush
  output :fgen_ex4_stg_flush
  output :fgen_ex5_stg_flush
  output :ex5_flush2ucode
  output :ex5_n_flush
  output :ex5_np1_flush
  output :ex5_exception_val
  output :ex5_exception, width: 6
  output :ex5_dear_val
  output :ex5_misalign_flush
  output :lq_pc_err_derat_parity
  output :lq_pc_err_dir_ldp_parity
  output :lq_pc_err_dir_stp_parity
  output :lq_pc_err_dcache_parity
  output :lq_pc_err_derat_multihit
  output :lq_pc_err_dir_ldp_multihit
  output :lq_pc_err_dir_stp_multihit
  input :vdd
  input :gnd
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in
  output :scan_out

  wire :ex3_16Bop16_unal
  wire :ex3_16Bop8_unal
  wire :ex3_16Bop4_unal
  wire :ex3_16Bop2_unal
  wire :ex3_16Bunal_op
  wire :ex4_wt_ci_trans
  wire :ex3_valid_resv
  wire :ex1_cp_flush_val
  wire :ex2_cp_flush_val
  wire :ex3_cp_flush_val
  wire :ex4_cp_flush_val
  wire :ex5_cp_flush_val
  wire :ex4_local_flush
  wire :ex4_valid_resv_d
  wire :ex4_valid_resv_q
  wire :ex4_prealign_int_d
  wire :ex4_prealign_int_q
  wire :force_align_int_a
  wire :force_align_int_x
  wire :force_align_int
  wire :ex3_flush_2ucode_chk
  wire :ex3_flush_2ucode
  wire :ex4_flush_2ucode_d
  wire :ex4_flush_2ucode_q
  wire :ex5_flush_2ucode_d
  wire :ex5_flush_2ucode_q
  wire :ex4_ucode_dis_prog_d
  wire :ex4_ucode_dis_prog_q
  wire :ex3_op16_unal
  wire :ex3_op8_unal
  wire :ex3_op4_unal
  wire :ex3_op2_unal
  wire :ex3_unal_op
  wire :ex5_misalign_flush_d
  wire :ex5_misalign_flush_q
  wire :ex4_n_flush_req
  wire :ex4_tlb_flush_req
  wire :ex5_tlb_flush_req_d
  wire :ex5_tlb_flush_req_q
  wire :ex5_tlb_mchk_req_d
  wire :ex5_tlb_mchk_req_q
  wire :ex5_flush_req_mchk
  wire :ex5_flush_req_int
  wire :ex3_icswx_unal
  wire :ex4_is_dcbz_d
  wire :ex4_is_dcbz_q
  wire :ex4_dsi_int
  wire :ex4_align_int
  wire :ex4_dcbz_err
  wire :ex4_axu_ap_unavail_d
  wire :ex4_axu_ap_unavail_q
  wire :ex4_axu_fp_unavail_d
  wire :ex4_axu_fp_unavail_q
  wire :ex4_axu_spv_unavail_d
  wire :ex4_axu_spv_unavail_q
  wire :ex5_local_flush
  wire :ex5_local_flush_d
  wire :ex5_local_flush_q
  wire :ex4_excp_pri, width: 26
  wire :ex5_excp_pri, width: 5
  wire :ex4_tlb_perr_mchk
  wire :ex4_tlb_lru_perr_mchk
  wire :ex4_tlb_multihit_mchk
  wire :ex5_derat_perr_mchk
  wire :ex5_dir_perr_mchk
  wire :ex5_dc_perr_mchk
  wire :ex5_derat_multihit_mchk
  wire :ex5_dir_multihit_mchk
  wire :ex4_tlb_perr_flush
  wire :ex4_tlb_lru_perr_flush
  wire :ex4_tlb_multihit_flush
  wire :ex5_derat_perr_flush
  wire :ex5_dir_perr_flush
  wire :ex5_dc_perr_flush
  wire :ex5_derat_multihit_flush
  wire :ex5_dir_multihit_flush
  wire :ex4_non_cp_next_excp
  wire :ex5_high_pri_excp_d
  wire :ex5_high_pri_excp_q
  wire :ex4_cp_next_excp
  wire :ex4_cp_next_excp_det
  wire :ex4_cp_next_excp_rpt
  wire :ex5_low_pri_excp_d
  wire :ex5_low_pri_excp_q
  wire :ex4_exception, width: 6
  wire :ex5_sel_mid_pri_excp
  wire :ex5_mid_pri_excp, width: 6
  wire :ex5_exception_d, width: 6
  wire :ex5_exception_q, width: 6
  wire :ex5_exception_int, width: 6
  wire :ex5_dear_val_d
  wire :ex5_dear_val_q
  wire :ex5_derat_multihit_flush_d
  wire :ex5_derat_multihit_flush_q
  wire :ex5_derat_multihit_det_d
  wire :ex5_derat_multihit_det_q
  wire :ex5_derat_perr_flush_d
  wire :ex5_derat_perr_flush_q
  wire :ex5_derat_perr_det_d
  wire :ex5_derat_perr_det_q
  wire :ex2_sfx_excpt_det_d
  wire :ex2_sfx_excpt_det_q
  wire :ex3_sfx_excpt_det_d
  wire :ex3_sfx_excpt_det_q
  wire :ex4_sfx_excpt_det_d
  wire :ex4_sfx_excpt_det_q
  wire :ex2_priv_prog_d
  wire :ex2_priv_prog_q
  wire :ex3_priv_prog_d
  wire :ex3_priv_prog_q
  wire :ex4_priv_prog_d
  wire :ex4_priv_prog_q
  wire :ex2_hypv_prog_d
  wire :ex2_hypv_prog_q
  wire :ex3_hypv_prog_d
  wire :ex3_hypv_prog_q
  wire :ex4_hypv_prog_d
  wire :ex4_hypv_prog_q
  wire :ex2_illeg_prog_d
  wire :ex2_illeg_prog_q
  wire :ex3_illeg_prog_d
  wire :ex3_illeg_prog_q
  wire :ex4_illeg_prog_d
  wire :ex4_illeg_prog_q
  wire :ex2_dlock_excp_d
  wire :ex2_dlock_excp_q
  wire :ex3_dlock_excp_d
  wire :ex3_dlock_excp_q
  wire :ex4_dlock_excp_d
  wire :ex4_dlock_excp_q
  wire :ex2_ilock_excp_d
  wire :ex2_ilock_excp_q
  wire :ex3_ilock_excp_d
  wire :ex3_ilock_excp_q
  wire :ex4_ilock_excp_d
  wire :ex4_ilock_excp_q
  wire :ex2_ehpriv_excp_d
  wire :ex2_ehpriv_excp_q
  wire :ex3_ehpriv_excp_d
  wire :ex3_ehpriv_excp_q
  wire :ex4_ucode_val_d
  wire :ex4_ucode_val_q
  wire :ex4_ucode_cnt_d, width: 3
  wire :ex4_ucode_cnt_q, width: 3
  wire :ex0_i0_tid_ucode_cnt, width: 3
  wire :ex0_i1_tid_ucode_cnt, width: 3
  wire :ex3_tid_ucode_cnt, width: 3
  wire :ex4_tid_ucode_cnt, width: 3
  wire :ex0_i0_ucode_cnt_entry, width: 8
  wire :ex0_i0_ucode_cnt_start, width: 8
  wire :ex0_i1_ucode_cnt_entry, width: 8
  wire :ex0_i1_ucode_cnt_start, width: 8
  wire :ex0_ucode_cnt_rst, width: 8
  wire :ex3_ucode_cnt_entry, width: 8
  wire :ex4_ucode_cnt_entry, width: 8
  wire :ex4_ucode_cnt_set, width: 8
  wire :ucode_cnt_ctrl, width: 16
  wire :ucode_cnt_2ucode_ctrl, width: 16
  wire :ucode_cnt_val_d, width: 8
  wire :ucode_cnt_val_q, width: 8
  wire :ucode_cnt_2ucode_d, width: 8
  wire :ucode_cnt_2ucode_q, width: 8
  wire :ucode_cnt_memAttr_d, width: 72
  wire :ucode_cnt_memAttr_q, width: 72
  wire :ex4_cache_acc_d
  wire :ex4_cache_acc_q
  wire :ex3_2ucode_cnt_set, width: 8
  wire :ex3_2ucode_set
  wire :ex4_ucode_align_int, width: 8
  wire :ex4_ucode_align_val
  wire :ex4_ucode_cnt_restart, width: 8
  wire :ex4_derat_vf_int
  wire :ex5_wNComp_rcvd_d
  wire :ex5_wNComp_rcvd_q
  wire :ex5_wNComp_excp
  wire :ex6_wNComp_excp_d
  wire :ex6_wNComp_excp_q
  wire :ex5_dac_int_det_d
  wire :ex5_dac_int_det_q
  wire :perv_fir_rpt, width: 7
  wire :perv_fir_rpt_d, width: 7
  wire :perv_fir_rpt_q, width: 7
  wire :tiup
  wire :tidn
  wire :siv, width: 149
  wire :sov, width: 149
  wire :unused
  wire :tid1_ex0_i0_enc_tid
  wire :tid1_ex0_i1_enc_tid
  wire :tid1_ex3_enc_tid
  wire :tid1_ex4_enc_tid
  wire :memAttrQ_memAttrQ_0_ucodeEntryDummy, width: 3
  wire :memAttrQ_memAttrQ_1_ucodeEntryDummy, width: 3
  wire :memAttrQ_memAttrQ_2_ucodeEntryDummy, width: 3
  wire :memAttrQ_memAttrQ_3_ucodeEntryDummy, width: 3
  wire :memAttrQ_memAttrQ_4_ucodeEntryDummy, width: 3
  wire :memAttrQ_memAttrQ_5_ucodeEntryDummy, width: 3
  wire :memAttrQ_memAttrQ_6_ucodeEntryDummy, width: 3
  wire :memAttrQ_memAttrQ_7_ucodeEntryDummy, width: 3
  wire :ex4_valid_resv_reg_scin
  wire :ex4_valid_resv_reg_scout
  wire :ex4_prealign_int_reg_scin
  wire :ex4_prealign_int_reg_scout
  wire :ex4_flush_2ucode_reg_scin
  wire :ex4_flush_2ucode_reg_scout
  wire :ex5_flush_2ucode_reg_scin
  wire :ex5_flush_2ucode_reg_scout
  wire :ex4_ucode_dis_prog_reg_scin
  wire :ex4_ucode_dis_prog_reg_scout
  wire :ex4_is_dcbz_reg_scin
  wire :ex4_is_dcbz_reg_scout
  wire :ex5_misalign_flush_reg_scin
  wire :ex5_misalign_flush_reg_scout
  wire :ex4_axu_ap_unavail_reg_scin
  wire :ex4_axu_ap_unavail_reg_scout
  wire :ex4_axu_fp_unavail_reg_scin
  wire :ex4_axu_fp_unavail_reg_scout
  wire :ex4_axu_spv_unavail_reg_scin
  wire :ex4_axu_spv_unavail_reg_scout
  wire :ex5_local_flush_reg_scin
  wire :ex5_local_flush_reg_scout
  wire :ex5_tlb_flush_req_reg_scin
  wire :ex5_tlb_flush_req_reg_scout
  wire :ex5_tlb_mchk_req_reg_scin
  wire :ex5_tlb_mchk_req_reg_scout
  wire :ex5_low_pri_excp_reg_scin
  wire :ex5_low_pri_excp_reg_scout
  wire :ex5_high_pri_excp_reg_scin
  wire :ex5_high_pri_excp_reg_scout
  wire :ex5_exception_reg_scin, width: 6
  wire :ex5_exception_reg_scout, width: 6
  wire :ex5_dear_val_reg_scin
  wire :ex5_dear_val_reg_scout
  wire :ex5_derat_multihit_flush_reg_scin
  wire :ex5_derat_multihit_flush_reg_scout
  wire :ex5_derat_multihit_det_reg_scin
  wire :ex5_derat_multihit_det_reg_scout
  wire :ex5_derat_perr_flush_reg_scin
  wire :ex5_derat_perr_flush_reg_scout
  wire :ex5_derat_perr_det_reg_scin
  wire :ex5_derat_perr_det_reg_scout
  wire :ex2_sfx_excpt_det_reg_scin
  wire :ex2_sfx_excpt_det_reg_scout
  wire :ex3_sfx_excpt_det_reg_scin
  wire :ex3_sfx_excpt_det_reg_scout
  wire :ex4_sfx_excpt_det_reg_scin
  wire :ex4_sfx_excpt_det_reg_scout
  wire :ex2_priv_prog_reg_scin
  wire :ex2_priv_prog_reg_scout
  wire :ex3_priv_prog_reg_scin
  wire :ex3_priv_prog_reg_scout
  wire :ex4_priv_prog_reg_scin
  wire :ex4_priv_prog_reg_scout
  wire :ex2_hypv_prog_reg_scin
  wire :ex2_hypv_prog_reg_scout
  wire :ex3_hypv_prog_reg_scin
  wire :ex3_hypv_prog_reg_scout
  wire :ex4_hypv_prog_reg_scin
  wire :ex4_hypv_prog_reg_scout
  wire :ex2_illeg_prog_reg_scin
  wire :ex2_illeg_prog_reg_scout
  wire :ex3_illeg_prog_reg_scin
  wire :ex3_illeg_prog_reg_scout
  wire :ex4_illeg_prog_reg_scin
  wire :ex4_illeg_prog_reg_scout
  wire :ex2_dlock_excp_reg_scin
  wire :ex2_dlock_excp_reg_scout
  wire :ex3_dlock_excp_reg_scin
  wire :ex3_dlock_excp_reg_scout
  wire :ex4_dlock_excp_reg_scin
  wire :ex4_dlock_excp_reg_scout
  wire :ex2_ilock_excp_reg_scin
  wire :ex2_ilock_excp_reg_scout
  wire :ex3_ilock_excp_reg_scin
  wire :ex3_ilock_excp_reg_scout
  wire :ex4_ilock_excp_reg_scin
  wire :ex4_ilock_excp_reg_scout
  wire :ex2_ehpriv_excp_reg_scin
  wire :ex2_ehpriv_excp_reg_scout
  wire :ex3_ehpriv_excp_reg_scin
  wire :ex3_ehpriv_excp_reg_scout
  wire :ex4_cache_acc_reg_scin
  wire :ex4_cache_acc_reg_scout
  wire :ex4_ucode_val_reg_scin
  wire :ex4_ucode_val_reg_scout
  wire :ex4_ucode_cnt_reg_scin, width: 3
  wire :ex4_ucode_cnt_reg_scout, width: 3
  wire :ex5_wNComp_rcvd_reg_scin
  wire :ex5_wNComp_rcvd_reg_scout
  wire :ex6_wNComp_excp_reg_scin
  wire :ex6_wNComp_excp_reg_scout
  wire :ex5_dac_int_det_reg_scin
  wire :ex5_dac_int_det_reg_scout
  wire :perv_fir_rpt_reg_scin, width: 7
  wire :perv_fir_rpt_reg_scout, width: 7
  wire :ucode_cnt_val_reg_scin, width: 8
  wire :ucode_cnt_val_reg_scout, width: 8
  wire :ucode_cnt_2ucode_reg_scin, width: 8
  wire :ucode_cnt_2ucode_reg_scout, width: 8
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_act
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_scin, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_din, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_scout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_dout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_act
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_scin, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_din, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_scout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_dout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_act
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_scin, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_din, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_scout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_dout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_act
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_scin, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_din, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_scout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_dout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_act
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_scin, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_din, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_scout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_dout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_act
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_scin, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_din, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_scout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_dout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_act
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_scin, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_din, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_scout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_dout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_act
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_scin, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_din, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_scout, width: 9
  wire :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_dout, width: 9
  wire :ex0_i0_ucode_cnt_entry_0_0
  wire :ex0_i0_ucode_cnt_entry_1_1
  wire :ex0_i0_ucode_cnt_entry_2_2
  wire :ex0_i0_ucode_cnt_entry_3_3
  wire :ex0_i0_ucode_cnt_entry_4_4
  wire :ex0_i0_ucode_cnt_entry_5_5
  wire :ex0_i0_ucode_cnt_entry_6_6
  wire :ex0_i0_ucode_cnt_entry_7_7
  wire :ex0_i0_ucode_cnt_start_0_0
  wire :ex0_i0_ucode_cnt_start_1_1
  wire :ex0_i0_ucode_cnt_start_2_2
  wire :ex0_i0_ucode_cnt_start_3_3
  wire :ex0_i0_ucode_cnt_start_4_4
  wire :ex0_i0_ucode_cnt_start_5_5
  wire :ex0_i0_ucode_cnt_start_6_6
  wire :ex0_i0_ucode_cnt_start_7_7
  wire :ex0_i1_ucode_cnt_entry_0_0
  wire :ex0_i1_ucode_cnt_entry_1_1
  wire :ex0_i1_ucode_cnt_entry_2_2
  wire :ex0_i1_ucode_cnt_entry_3_3
  wire :ex0_i1_ucode_cnt_entry_4_4
  wire :ex0_i1_ucode_cnt_entry_5_5
  wire :ex0_i1_ucode_cnt_entry_6_6
  wire :ex0_i1_ucode_cnt_entry_7_7
  wire :ex0_i1_ucode_cnt_start_0_0
  wire :ex0_i1_ucode_cnt_start_1_1
  wire :ex0_i1_ucode_cnt_start_2_2
  wire :ex0_i1_ucode_cnt_start_3_3
  wire :ex0_i1_ucode_cnt_start_4_4
  wire :ex0_i1_ucode_cnt_start_5_5
  wire :ex0_i1_ucode_cnt_start_6_6
  wire :ex0_i1_ucode_cnt_start_7_7
  wire :ex0_ucode_cnt_rst_0_0
  wire :ex0_ucode_cnt_rst_1_1
  wire :ex0_ucode_cnt_rst_2_2
  wire :ex0_ucode_cnt_rst_3_3
  wire :ex0_ucode_cnt_rst_4_4
  wire :ex0_ucode_cnt_rst_5_5
  wire :ex0_ucode_cnt_rst_6_6
  wire :ex0_ucode_cnt_rst_7_7
  wire :ex3_ucode_cnt_entry_0_0
  wire :ex3_ucode_cnt_entry_1_1
  wire :ex3_ucode_cnt_entry_2_2
  wire :ex3_ucode_cnt_entry_3_3
  wire :ex3_ucode_cnt_entry_4_4
  wire :ex3_ucode_cnt_entry_5_5
  wire :ex3_ucode_cnt_entry_6_6
  wire :ex3_ucode_cnt_entry_7_7
  wire :ex4_ucode_cnt_entry_0_0
  wire :ex4_ucode_cnt_entry_1_1
  wire :ex4_ucode_cnt_entry_2_2
  wire :ex4_ucode_cnt_entry_3_3
  wire :ex4_ucode_cnt_entry_4_4
  wire :ex4_ucode_cnt_entry_5_5
  wire :ex4_ucode_cnt_entry_6_6
  wire :ex4_ucode_cnt_entry_7_7
  wire :ex4_ucode_cnt_set_0_0
  wire :ex4_ucode_cnt_set_1_1
  wire :ex4_ucode_cnt_set_2_2
  wire :ex4_ucode_cnt_set_3_3
  wire :ex4_ucode_cnt_set_4_4
  wire :ex4_ucode_cnt_set_5_5
  wire :ex4_ucode_cnt_set_6_6
  wire :ex4_ucode_cnt_set_7_7
  wire :ucode_cnt_ctrl_1_0, width: 2
  wire :ucode_cnt_ctrl_3_2, width: 2
  wire :ucode_cnt_ctrl_5_4, width: 2
  wire :ucode_cnt_ctrl_7_6, width: 2
  wire :ucode_cnt_ctrl_9_8, width: 2
  wire :ucode_cnt_ctrl_11_10, width: 2
  wire :ucode_cnt_ctrl_13_12, width: 2
  wire :ucode_cnt_ctrl_15_14, width: 2
  wire :ucode_cnt_val_d_0_0
  wire :ucode_cnt_val_d_1_1
  wire :ucode_cnt_val_d_2_2
  wire :ucode_cnt_val_d_3_3
  wire :ucode_cnt_val_d_4_4
  wire :ucode_cnt_val_d_5_5
  wire :ucode_cnt_val_d_6_6
  wire :ucode_cnt_val_d_7_7
  wire :ucode_cnt_2ucode_ctrl_1_0, width: 2
  wire :ucode_cnt_2ucode_ctrl_3_2, width: 2
  wire :ucode_cnt_2ucode_ctrl_5_4, width: 2
  wire :ucode_cnt_2ucode_ctrl_7_6, width: 2
  wire :ucode_cnt_2ucode_ctrl_9_8, width: 2
  wire :ucode_cnt_2ucode_ctrl_11_10, width: 2
  wire :ucode_cnt_2ucode_ctrl_13_12, width: 2
  wire :ucode_cnt_2ucode_ctrl_15_14, width: 2
  wire :ucode_cnt_2ucode_d_0_0
  wire :ucode_cnt_2ucode_d_1_1
  wire :ucode_cnt_2ucode_d_2_2
  wire :ucode_cnt_2ucode_d_3_3
  wire :ucode_cnt_2ucode_d_4_4
  wire :ucode_cnt_2ucode_d_5_5
  wire :ucode_cnt_2ucode_d_6_6
  wire :ucode_cnt_2ucode_d_7_7
  wire :ex3_2ucode_cnt_set_0_0
  wire :ex3_2ucode_cnt_set_1_1
  wire :ex3_2ucode_cnt_set_2_2
  wire :ex3_2ucode_cnt_set_3_3
  wire :ex3_2ucode_cnt_set_4_4
  wire :ex3_2ucode_cnt_set_5_5
  wire :ex3_2ucode_cnt_set_6_6
  wire :ex3_2ucode_cnt_set_7_7
  wire :ex4_ucode_align_int_0_0
  wire :ex4_ucode_align_int_1_1
  wire :ex4_ucode_align_int_2_2
  wire :ex4_ucode_align_int_3_3
  wire :ex4_ucode_align_int_4_4
  wire :ex4_ucode_align_int_5_5
  wire :ex4_ucode_align_int_6_6
  wire :ex4_ucode_align_int_7_7
  wire :ex4_ucode_cnt_restart_0_0
  wire :ex4_ucode_cnt_restart_1_1
  wire :ex4_ucode_cnt_restart_2_2
  wire :ex4_ucode_cnt_restart_3_3
  wire :ex4_ucode_cnt_restart_4_4
  wire :ex4_ucode_cnt_restart_5_5
  wire :ex4_ucode_cnt_restart_6_6
  wire :ex4_ucode_cnt_restart_7_7

  instance :pervFir, TriDirectErrRpt353
  port :vdd => [:pervFir, :vd]
  port :gnd => [:pervFir, :gd]
  port :perv_fir_rpt_q => [:pervFir, :err_in]
  port [:pervFir, :err_out] => :perv_fir_rpt

  instance :ex4_valid_resv_reg, TriRlmlatchP
  port :vdd => [:ex4_valid_resv_reg, :vd]
  port :gnd => [:ex4_valid_resv_reg, :gd]
  port :clk => [:ex4_valid_resv_reg, :clk]
  port :rst => [:ex4_valid_resv_reg, :rst]
  port :tiup => [:ex4_valid_resv_reg, :act]
  port :func_sl_force => [:ex4_valid_resv_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_valid_resv_reg, :thold_b]
  port :d_mode_dc => [:ex4_valid_resv_reg, :d_mode]
  port :sg_0 => [:ex4_valid_resv_reg, :sg]
  port :delay_lclkr_dc => [:ex4_valid_resv_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_valid_resv_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_valid_resv_reg, :mpw2_b]
  port :ex4_valid_resv_reg_scin => [:ex4_valid_resv_reg, :scin]
  port :ex4_valid_resv_d => [:ex4_valid_resv_reg, :din]
  port [:ex4_valid_resv_reg, :scout] => :ex4_valid_resv_reg_scout
  port [:ex4_valid_resv_reg, :dout] => :ex4_valid_resv_q

  instance :ex4_prealign_int_reg, TriRlmlatchP
  port :vdd => [:ex4_prealign_int_reg, :vd]
  port :gnd => [:ex4_prealign_int_reg, :gd]
  port :clk => [:ex4_prealign_int_reg, :clk]
  port :rst => [:ex4_prealign_int_reg, :rst]
  port :tiup => [:ex4_prealign_int_reg, :act]
  port :func_sl_force => [:ex4_prealign_int_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_prealign_int_reg, :thold_b]
  port :d_mode_dc => [:ex4_prealign_int_reg, :d_mode]
  port :sg_0 => [:ex4_prealign_int_reg, :sg]
  port :delay_lclkr_dc => [:ex4_prealign_int_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_prealign_int_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_prealign_int_reg, :mpw2_b]
  port :ex4_prealign_int_reg_scin => [:ex4_prealign_int_reg, :scin]
  port :ex4_prealign_int_d => [:ex4_prealign_int_reg, :din]
  port [:ex4_prealign_int_reg, :scout] => :ex4_prealign_int_reg_scout
  port [:ex4_prealign_int_reg, :dout] => :ex4_prealign_int_q

  instance :ex4_flush_2ucode_reg, TriRlmlatchP
  port :vdd => [:ex4_flush_2ucode_reg, :vd]
  port :gnd => [:ex4_flush_2ucode_reg, :gd]
  port :clk => [:ex4_flush_2ucode_reg, :clk]
  port :rst => [:ex4_flush_2ucode_reg, :rst]
  port :tiup => [:ex4_flush_2ucode_reg, :act]
  port :func_sl_force => [:ex4_flush_2ucode_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_flush_2ucode_reg, :thold_b]
  port :d_mode_dc => [:ex4_flush_2ucode_reg, :d_mode]
  port :sg_0 => [:ex4_flush_2ucode_reg, :sg]
  port :delay_lclkr_dc => [:ex4_flush_2ucode_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_flush_2ucode_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_flush_2ucode_reg, :mpw2_b]
  port :ex4_flush_2ucode_reg_scin => [:ex4_flush_2ucode_reg, :scin]
  port :ex4_flush_2ucode_d => [:ex4_flush_2ucode_reg, :din]
  port [:ex4_flush_2ucode_reg, :scout] => :ex4_flush_2ucode_reg_scout
  port [:ex4_flush_2ucode_reg, :dout] => :ex4_flush_2ucode_q

  instance :ex5_flush_2ucode_reg, TriRlmlatchP
  port :vdd => [:ex5_flush_2ucode_reg, :vd]
  port :gnd => [:ex5_flush_2ucode_reg, :gd]
  port :clk => [:ex5_flush_2ucode_reg, :clk]
  port :rst => [:ex5_flush_2ucode_reg, :rst]
  port :tiup => [:ex5_flush_2ucode_reg, :act]
  port :func_sl_force => [:ex5_flush_2ucode_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_flush_2ucode_reg, :thold_b]
  port :d_mode_dc => [:ex5_flush_2ucode_reg, :d_mode]
  port :sg_0 => [:ex5_flush_2ucode_reg, :sg]
  port :delay_lclkr_dc => [:ex5_flush_2ucode_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_flush_2ucode_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_flush_2ucode_reg, :mpw2_b]
  port :ex5_flush_2ucode_reg_scin => [:ex5_flush_2ucode_reg, :scin]
  port :ex5_flush_2ucode_d => [:ex5_flush_2ucode_reg, :din]
  port [:ex5_flush_2ucode_reg, :scout] => :ex5_flush_2ucode_reg_scout
  port [:ex5_flush_2ucode_reg, :dout] => :ex5_flush_2ucode_q

  instance :ex4_ucode_dis_prog_reg, TriRlmlatchP
  port :vdd => [:ex4_ucode_dis_prog_reg, :vd]
  port :gnd => [:ex4_ucode_dis_prog_reg, :gd]
  port :clk => [:ex4_ucode_dis_prog_reg, :clk]
  port :rst => [:ex4_ucode_dis_prog_reg, :rst]
  port :tiup => [:ex4_ucode_dis_prog_reg, :act]
  port :func_sl_force => [:ex4_ucode_dis_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_ucode_dis_prog_reg, :thold_b]
  port :d_mode_dc => [:ex4_ucode_dis_prog_reg, :d_mode]
  port :sg_0 => [:ex4_ucode_dis_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex4_ucode_dis_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ucode_dis_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ucode_dis_prog_reg, :mpw2_b]
  port :ex4_ucode_dis_prog_reg_scin => [:ex4_ucode_dis_prog_reg, :scin]
  port :ex4_ucode_dis_prog_d => [:ex4_ucode_dis_prog_reg, :din]
  port [:ex4_ucode_dis_prog_reg, :scout] => :ex4_ucode_dis_prog_reg_scout
  port [:ex4_ucode_dis_prog_reg, :dout] => :ex4_ucode_dis_prog_q

  instance :ex4_is_dcbz_reg, TriRlmlatchP
  port :vdd => [:ex4_is_dcbz_reg, :vd]
  port :gnd => [:ex4_is_dcbz_reg, :gd]
  port :clk => [:ex4_is_dcbz_reg, :clk]
  port :rst => [:ex4_is_dcbz_reg, :rst]
  port :tiup => [:ex4_is_dcbz_reg, :act]
  port :func_sl_force => [:ex4_is_dcbz_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_is_dcbz_reg, :thold_b]
  port :d_mode_dc => [:ex4_is_dcbz_reg, :d_mode]
  port :sg_0 => [:ex4_is_dcbz_reg, :sg]
  port :delay_lclkr_dc => [:ex4_is_dcbz_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_is_dcbz_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_is_dcbz_reg, :mpw2_b]
  port :ex4_is_dcbz_reg_scin => [:ex4_is_dcbz_reg, :scin]
  port :ex4_is_dcbz_d => [:ex4_is_dcbz_reg, :din]
  port [:ex4_is_dcbz_reg, :scout] => :ex4_is_dcbz_reg_scout
  port [:ex4_is_dcbz_reg, :dout] => :ex4_is_dcbz_q

  instance :ex5_misalign_flush_reg, TriRlmlatchP
  port :vdd => [:ex5_misalign_flush_reg, :vd]
  port :gnd => [:ex5_misalign_flush_reg, :gd]
  port :clk => [:ex5_misalign_flush_reg, :clk]
  port :rst => [:ex5_misalign_flush_reg, :rst]
  port :tiup => [:ex5_misalign_flush_reg, :act]
  port :func_sl_force => [:ex5_misalign_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_misalign_flush_reg, :thold_b]
  port :d_mode_dc => [:ex5_misalign_flush_reg, :d_mode]
  port :sg_0 => [:ex5_misalign_flush_reg, :sg]
  port :delay_lclkr_dc => [:ex5_misalign_flush_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_misalign_flush_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_misalign_flush_reg, :mpw2_b]
  port :ex5_misalign_flush_reg_scin => [:ex5_misalign_flush_reg, :scin]
  port :ex5_misalign_flush_d => [:ex5_misalign_flush_reg, :din]
  port [:ex5_misalign_flush_reg, :scout] => :ex5_misalign_flush_reg_scout
  port [:ex5_misalign_flush_reg, :dout] => :ex5_misalign_flush_q

  instance :ex4_axu_ap_unavail_reg, TriRlmlatchP
  port :vdd => [:ex4_axu_ap_unavail_reg, :vd]
  port :gnd => [:ex4_axu_ap_unavail_reg, :gd]
  port :clk => [:ex4_axu_ap_unavail_reg, :clk]
  port :rst => [:ex4_axu_ap_unavail_reg, :rst]
  port :tiup => [:ex4_axu_ap_unavail_reg, :act]
  port :func_sl_force => [:ex4_axu_ap_unavail_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_axu_ap_unavail_reg, :thold_b]
  port :d_mode_dc => [:ex4_axu_ap_unavail_reg, :d_mode]
  port :sg_0 => [:ex4_axu_ap_unavail_reg, :sg]
  port :delay_lclkr_dc => [:ex4_axu_ap_unavail_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_axu_ap_unavail_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_axu_ap_unavail_reg, :mpw2_b]
  port :ex4_axu_ap_unavail_reg_scin => [:ex4_axu_ap_unavail_reg, :scin]
  port :ex4_axu_ap_unavail_d => [:ex4_axu_ap_unavail_reg, :din]
  port [:ex4_axu_ap_unavail_reg, :scout] => :ex4_axu_ap_unavail_reg_scout
  port [:ex4_axu_ap_unavail_reg, :dout] => :ex4_axu_ap_unavail_q

  instance :ex4_axu_fp_unavail_reg, TriRlmlatchP
  port :vdd => [:ex4_axu_fp_unavail_reg, :vd]
  port :gnd => [:ex4_axu_fp_unavail_reg, :gd]
  port :clk => [:ex4_axu_fp_unavail_reg, :clk]
  port :rst => [:ex4_axu_fp_unavail_reg, :rst]
  port :tiup => [:ex4_axu_fp_unavail_reg, :act]
  port :func_sl_force => [:ex4_axu_fp_unavail_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_axu_fp_unavail_reg, :thold_b]
  port :d_mode_dc => [:ex4_axu_fp_unavail_reg, :d_mode]
  port :sg_0 => [:ex4_axu_fp_unavail_reg, :sg]
  port :delay_lclkr_dc => [:ex4_axu_fp_unavail_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_axu_fp_unavail_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_axu_fp_unavail_reg, :mpw2_b]
  port :ex4_axu_fp_unavail_reg_scin => [:ex4_axu_fp_unavail_reg, :scin]
  port :ex4_axu_fp_unavail_d => [:ex4_axu_fp_unavail_reg, :din]
  port [:ex4_axu_fp_unavail_reg, :scout] => :ex4_axu_fp_unavail_reg_scout
  port [:ex4_axu_fp_unavail_reg, :dout] => :ex4_axu_fp_unavail_q

  instance :ex4_axu_spv_unavail_reg, TriRlmlatchP
  port :vdd => [:ex4_axu_spv_unavail_reg, :vd]
  port :gnd => [:ex4_axu_spv_unavail_reg, :gd]
  port :clk => [:ex4_axu_spv_unavail_reg, :clk]
  port :rst => [:ex4_axu_spv_unavail_reg, :rst]
  port :tiup => [:ex4_axu_spv_unavail_reg, :act]
  port :func_sl_force => [:ex4_axu_spv_unavail_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_axu_spv_unavail_reg, :thold_b]
  port :d_mode_dc => [:ex4_axu_spv_unavail_reg, :d_mode]
  port :sg_0 => [:ex4_axu_spv_unavail_reg, :sg]
  port :delay_lclkr_dc => [:ex4_axu_spv_unavail_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_axu_spv_unavail_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_axu_spv_unavail_reg, :mpw2_b]
  port :ex4_axu_spv_unavail_reg_scin => [:ex4_axu_spv_unavail_reg, :scin]
  port :ex4_axu_spv_unavail_d => [:ex4_axu_spv_unavail_reg, :din]
  port [:ex4_axu_spv_unavail_reg, :scout] => :ex4_axu_spv_unavail_reg_scout
  port [:ex4_axu_spv_unavail_reg, :dout] => :ex4_axu_spv_unavail_q

  instance :ex5_local_flush_reg, TriRlmlatchP
  port :vdd => [:ex5_local_flush_reg, :vd]
  port :gnd => [:ex5_local_flush_reg, :gd]
  port :clk => [:ex5_local_flush_reg, :clk]
  port :rst => [:ex5_local_flush_reg, :rst]
  port :tiup => [:ex5_local_flush_reg, :act]
  port :func_sl_force => [:ex5_local_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_local_flush_reg, :thold_b]
  port :d_mode_dc => [:ex5_local_flush_reg, :d_mode]
  port :sg_0 => [:ex5_local_flush_reg, :sg]
  port :delay_lclkr_dc => [:ex5_local_flush_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_local_flush_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_local_flush_reg, :mpw2_b]
  port :ex5_local_flush_reg_scin => [:ex5_local_flush_reg, :scin]
  port :ex5_local_flush_d => [:ex5_local_flush_reg, :din]
  port [:ex5_local_flush_reg, :scout] => :ex5_local_flush_reg_scout
  port [:ex5_local_flush_reg, :dout] => :ex5_local_flush_q

  instance :ex5_tlb_flush_req_reg, TriRlmlatchP
  port :vdd => [:ex5_tlb_flush_req_reg, :vd]
  port :gnd => [:ex5_tlb_flush_req_reg, :gd]
  port :clk => [:ex5_tlb_flush_req_reg, :clk]
  port :rst => [:ex5_tlb_flush_req_reg, :rst]
  port :tiup => [:ex5_tlb_flush_req_reg, :act]
  port :func_sl_force => [:ex5_tlb_flush_req_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_tlb_flush_req_reg, :thold_b]
  port :d_mode_dc => [:ex5_tlb_flush_req_reg, :d_mode]
  port :sg_0 => [:ex5_tlb_flush_req_reg, :sg]
  port :delay_lclkr_dc => [:ex5_tlb_flush_req_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_tlb_flush_req_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_tlb_flush_req_reg, :mpw2_b]
  port :ex5_tlb_flush_req_reg_scin => [:ex5_tlb_flush_req_reg, :scin]
  port :ex5_tlb_flush_req_d => [:ex5_tlb_flush_req_reg, :din]
  port [:ex5_tlb_flush_req_reg, :scout] => :ex5_tlb_flush_req_reg_scout
  port [:ex5_tlb_flush_req_reg, :dout] => :ex5_tlb_flush_req_q

  instance :ex5_tlb_mchk_req_reg, TriRlmlatchP
  port :vdd => [:ex5_tlb_mchk_req_reg, :vd]
  port :gnd => [:ex5_tlb_mchk_req_reg, :gd]
  port :clk => [:ex5_tlb_mchk_req_reg, :clk]
  port :rst => [:ex5_tlb_mchk_req_reg, :rst]
  port :tiup => [:ex5_tlb_mchk_req_reg, :act]
  port :func_sl_force => [:ex5_tlb_mchk_req_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_tlb_mchk_req_reg, :thold_b]
  port :d_mode_dc => [:ex5_tlb_mchk_req_reg, :d_mode]
  port :sg_0 => [:ex5_tlb_mchk_req_reg, :sg]
  port :delay_lclkr_dc => [:ex5_tlb_mchk_req_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_tlb_mchk_req_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_tlb_mchk_req_reg, :mpw2_b]
  port :ex5_tlb_mchk_req_reg_scin => [:ex5_tlb_mchk_req_reg, :scin]
  port :ex5_tlb_mchk_req_d => [:ex5_tlb_mchk_req_reg, :din]
  port [:ex5_tlb_mchk_req_reg, :scout] => :ex5_tlb_mchk_req_reg_scout
  port [:ex5_tlb_mchk_req_reg, :dout] => :ex5_tlb_mchk_req_q

  instance :ex5_low_pri_excp_reg, TriRlmlatchP
  port :vdd => [:ex5_low_pri_excp_reg, :vd]
  port :gnd => [:ex5_low_pri_excp_reg, :gd]
  port :clk => [:ex5_low_pri_excp_reg, :clk]
  port :rst => [:ex5_low_pri_excp_reg, :rst]
  port :tiup => [:ex5_low_pri_excp_reg, :act]
  port :func_sl_force => [:ex5_low_pri_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_low_pri_excp_reg, :thold_b]
  port :d_mode_dc => [:ex5_low_pri_excp_reg, :d_mode]
  port :sg_0 => [:ex5_low_pri_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex5_low_pri_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_low_pri_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_low_pri_excp_reg, :mpw2_b]
  port :ex5_low_pri_excp_reg_scin => [:ex5_low_pri_excp_reg, :scin]
  port :ex5_low_pri_excp_d => [:ex5_low_pri_excp_reg, :din]
  port [:ex5_low_pri_excp_reg, :scout] => :ex5_low_pri_excp_reg_scout
  port [:ex5_low_pri_excp_reg, :dout] => :ex5_low_pri_excp_q

  instance :ex5_high_pri_excp_reg, TriRlmlatchP
  port :vdd => [:ex5_high_pri_excp_reg, :vd]
  port :gnd => [:ex5_high_pri_excp_reg, :gd]
  port :clk => [:ex5_high_pri_excp_reg, :clk]
  port :rst => [:ex5_high_pri_excp_reg, :rst]
  port :tiup => [:ex5_high_pri_excp_reg, :act]
  port :func_sl_force => [:ex5_high_pri_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_high_pri_excp_reg, :thold_b]
  port :d_mode_dc => [:ex5_high_pri_excp_reg, :d_mode]
  port :sg_0 => [:ex5_high_pri_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex5_high_pri_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_high_pri_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_high_pri_excp_reg, :mpw2_b]
  port :ex5_high_pri_excp_reg_scin => [:ex5_high_pri_excp_reg, :scin]
  port :ex5_high_pri_excp_d => [:ex5_high_pri_excp_reg, :din]
  port [:ex5_high_pri_excp_reg, :scout] => :ex5_high_pri_excp_reg_scout
  port [:ex5_high_pri_excp_reg, :dout] => :ex5_high_pri_excp_q

  instance :ex5_exception_reg, TriRlmregP3
  port :vdd => [:ex5_exception_reg, :vd]
  port :gnd => [:ex5_exception_reg, :gd]
  port :clk => [:ex5_exception_reg, :clk]
  port :rst => [:ex5_exception_reg, :rst]
  port :ex4_stg_act => [:ex5_exception_reg, :act]
  port :func_sl_force => [:ex5_exception_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_exception_reg, :thold_b]
  port :d_mode_dc => [:ex5_exception_reg, :d_mode]
  port :sg_0 => [:ex5_exception_reg, :sg]
  port :delay_lclkr_dc => [:ex5_exception_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_exception_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_exception_reg, :mpw2_b]
  port :ex5_exception_reg_scin => [:ex5_exception_reg, :scin]
  port :ex5_exception_d => [:ex5_exception_reg, :din]
  port [:ex5_exception_reg, :scout] => :ex5_exception_reg_scout
  port [:ex5_exception_reg, :dout] => :ex5_exception_q

  instance :ex5_dear_val_reg, TriRlmregP29
  port :vdd => [:ex5_dear_val_reg, :vd]
  port :gnd => [:ex5_dear_val_reg, :gd]
  port :clk => [:ex5_dear_val_reg, :clk]
  port :rst => [:ex5_dear_val_reg, :rst]
  port :tiup => [:ex5_dear_val_reg, :act]
  port :func_sl_force => [:ex5_dear_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_dear_val_reg, :thold_b]
  port :d_mode_dc => [:ex5_dear_val_reg, :d_mode]
  port :sg_0 => [:ex5_dear_val_reg, :sg]
  port :delay_lclkr_dc => [:ex5_dear_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_dear_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_dear_val_reg, :mpw2_b]
  port :ex5_dear_val_reg_scin => [:ex5_dear_val_reg, :scin]
  port :ex5_dear_val_d => [:ex5_dear_val_reg, :din]
  port [:ex5_dear_val_reg, :scout] => :ex5_dear_val_reg_scout
  port [:ex5_dear_val_reg, :dout] => :ex5_dear_val_q

  instance :ex5_derat_multihit_flush_reg, TriRlmlatchP
  port :vdd => [:ex5_derat_multihit_flush_reg, :vd]
  port :gnd => [:ex5_derat_multihit_flush_reg, :gd]
  port :clk => [:ex5_derat_multihit_flush_reg, :clk]
  port :rst => [:ex5_derat_multihit_flush_reg, :rst]
  port :tiup => [:ex5_derat_multihit_flush_reg, :act]
  port :func_sl_force => [:ex5_derat_multihit_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_derat_multihit_flush_reg, :thold_b]
  port :d_mode_dc => [:ex5_derat_multihit_flush_reg, :d_mode]
  port :sg_0 => [:ex5_derat_multihit_flush_reg, :sg]
  port :delay_lclkr_dc => [:ex5_derat_multihit_flush_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_derat_multihit_flush_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_derat_multihit_flush_reg, :mpw2_b]
  port :ex5_derat_multihit_flush_reg_scin => [:ex5_derat_multihit_flush_reg, :scin]
  port :ex5_derat_multihit_flush_d => [:ex5_derat_multihit_flush_reg, :din]
  port [:ex5_derat_multihit_flush_reg, :scout] => :ex5_derat_multihit_flush_reg_scout
  port [:ex5_derat_multihit_flush_reg, :dout] => :ex5_derat_multihit_flush_q

  instance :ex5_derat_multihit_det_reg, TriRlmlatchP
  port :vdd => [:ex5_derat_multihit_det_reg, :vd]
  port :gnd => [:ex5_derat_multihit_det_reg, :gd]
  port :clk => [:ex5_derat_multihit_det_reg, :clk]
  port :rst => [:ex5_derat_multihit_det_reg, :rst]
  port :tiup => [:ex5_derat_multihit_det_reg, :act]
  port :func_sl_force => [:ex5_derat_multihit_det_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_derat_multihit_det_reg, :thold_b]
  port :d_mode_dc => [:ex5_derat_multihit_det_reg, :d_mode]
  port :sg_0 => [:ex5_derat_multihit_det_reg, :sg]
  port :delay_lclkr_dc => [:ex5_derat_multihit_det_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_derat_multihit_det_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_derat_multihit_det_reg, :mpw2_b]
  port :ex5_derat_multihit_det_reg_scin => [:ex5_derat_multihit_det_reg, :scin]
  port :ex5_derat_multihit_det_d => [:ex5_derat_multihit_det_reg, :din]
  port [:ex5_derat_multihit_det_reg, :scout] => :ex5_derat_multihit_det_reg_scout
  port [:ex5_derat_multihit_det_reg, :dout] => :ex5_derat_multihit_det_q

  instance :ex5_derat_perr_flush_reg, TriRlmlatchP
  port :vdd => [:ex5_derat_perr_flush_reg, :vd]
  port :gnd => [:ex5_derat_perr_flush_reg, :gd]
  port :clk => [:ex5_derat_perr_flush_reg, :clk]
  port :rst => [:ex5_derat_perr_flush_reg, :rst]
  port :tiup => [:ex5_derat_perr_flush_reg, :act]
  port :func_sl_force => [:ex5_derat_perr_flush_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_derat_perr_flush_reg, :thold_b]
  port :d_mode_dc => [:ex5_derat_perr_flush_reg, :d_mode]
  port :sg_0 => [:ex5_derat_perr_flush_reg, :sg]
  port :delay_lclkr_dc => [:ex5_derat_perr_flush_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_derat_perr_flush_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_derat_perr_flush_reg, :mpw2_b]
  port :ex5_derat_perr_flush_reg_scin => [:ex5_derat_perr_flush_reg, :scin]
  port :ex5_derat_perr_flush_d => [:ex5_derat_perr_flush_reg, :din]
  port [:ex5_derat_perr_flush_reg, :scout] => :ex5_derat_perr_flush_reg_scout
  port [:ex5_derat_perr_flush_reg, :dout] => :ex5_derat_perr_flush_q

  instance :ex5_derat_perr_det_reg, TriRlmlatchP
  port :vdd => [:ex5_derat_perr_det_reg, :vd]
  port :gnd => [:ex5_derat_perr_det_reg, :gd]
  port :clk => [:ex5_derat_perr_det_reg, :clk]
  port :rst => [:ex5_derat_perr_det_reg, :rst]
  port :tiup => [:ex5_derat_perr_det_reg, :act]
  port :func_sl_force => [:ex5_derat_perr_det_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_derat_perr_det_reg, :thold_b]
  port :d_mode_dc => [:ex5_derat_perr_det_reg, :d_mode]
  port :sg_0 => [:ex5_derat_perr_det_reg, :sg]
  port :delay_lclkr_dc => [:ex5_derat_perr_det_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_derat_perr_det_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_derat_perr_det_reg, :mpw2_b]
  port :ex5_derat_perr_det_reg_scin => [:ex5_derat_perr_det_reg, :scin]
  port :ex5_derat_perr_det_d => [:ex5_derat_perr_det_reg, :din]
  port [:ex5_derat_perr_det_reg, :scout] => :ex5_derat_perr_det_reg_scout
  port [:ex5_derat_perr_det_reg, :dout] => :ex5_derat_perr_det_q

  instance :ex2_sfx_excpt_det_reg, TriRlmlatchP
  port :vdd => [:ex2_sfx_excpt_det_reg, :vd]
  port :gnd => [:ex2_sfx_excpt_det_reg, :gd]
  port :clk => [:ex2_sfx_excpt_det_reg, :clk]
  port :rst => [:ex2_sfx_excpt_det_reg, :rst]
  port :tiup => [:ex2_sfx_excpt_det_reg, :act]
  port :func_sl_force => [:ex2_sfx_excpt_det_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_sfx_excpt_det_reg, :thold_b]
  port :d_mode_dc => [:ex2_sfx_excpt_det_reg, :d_mode]
  port :sg_0 => [:ex2_sfx_excpt_det_reg, :sg]
  port :delay_lclkr_dc => [:ex2_sfx_excpt_det_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_sfx_excpt_det_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_sfx_excpt_det_reg, :mpw2_b]
  port :ex2_sfx_excpt_det_reg_scin => [:ex2_sfx_excpt_det_reg, :scin]
  port :ex2_sfx_excpt_det_d => [:ex2_sfx_excpt_det_reg, :din]
  port [:ex2_sfx_excpt_det_reg, :scout] => :ex2_sfx_excpt_det_reg_scout
  port [:ex2_sfx_excpt_det_reg, :dout] => :ex2_sfx_excpt_det_q

  instance :ex3_sfx_excpt_det_reg, TriRlmlatchP
  port :vdd => [:ex3_sfx_excpt_det_reg, :vd]
  port :gnd => [:ex3_sfx_excpt_det_reg, :gd]
  port :clk => [:ex3_sfx_excpt_det_reg, :clk]
  port :rst => [:ex3_sfx_excpt_det_reg, :rst]
  port :tiup => [:ex3_sfx_excpt_det_reg, :act]
  port :func_sl_force => [:ex3_sfx_excpt_det_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_sfx_excpt_det_reg, :thold_b]
  port :d_mode_dc => [:ex3_sfx_excpt_det_reg, :d_mode]
  port :sg_0 => [:ex3_sfx_excpt_det_reg, :sg]
  port :delay_lclkr_dc => [:ex3_sfx_excpt_det_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sfx_excpt_det_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sfx_excpt_det_reg, :mpw2_b]
  port :ex3_sfx_excpt_det_reg_scin => [:ex3_sfx_excpt_det_reg, :scin]
  port :ex3_sfx_excpt_det_d => [:ex3_sfx_excpt_det_reg, :din]
  port [:ex3_sfx_excpt_det_reg, :scout] => :ex3_sfx_excpt_det_reg_scout
  port [:ex3_sfx_excpt_det_reg, :dout] => :ex3_sfx_excpt_det_q

  instance :ex4_sfx_excpt_det_reg, TriRlmlatchP
  port :vdd => [:ex4_sfx_excpt_det_reg, :vd]
  port :gnd => [:ex4_sfx_excpt_det_reg, :gd]
  port :clk => [:ex4_sfx_excpt_det_reg, :clk]
  port :rst => [:ex4_sfx_excpt_det_reg, :rst]
  port :tiup => [:ex4_sfx_excpt_det_reg, :act]
  port :func_sl_force => [:ex4_sfx_excpt_det_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_sfx_excpt_det_reg, :thold_b]
  port :d_mode_dc => [:ex4_sfx_excpt_det_reg, :d_mode]
  port :sg_0 => [:ex4_sfx_excpt_det_reg, :sg]
  port :delay_lclkr_dc => [:ex4_sfx_excpt_det_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_sfx_excpt_det_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_sfx_excpt_det_reg, :mpw2_b]
  port :ex4_sfx_excpt_det_reg_scin => [:ex4_sfx_excpt_det_reg, :scin]
  port :ex4_sfx_excpt_det_d => [:ex4_sfx_excpt_det_reg, :din]
  port [:ex4_sfx_excpt_det_reg, :scout] => :ex4_sfx_excpt_det_reg_scout
  port [:ex4_sfx_excpt_det_reg, :dout] => :ex4_sfx_excpt_det_q

  instance :ex2_priv_prog_reg, TriRlmlatchP
  port :vdd => [:ex2_priv_prog_reg, :vd]
  port :gnd => [:ex2_priv_prog_reg, :gd]
  port :clk => [:ex2_priv_prog_reg, :clk]
  port :rst => [:ex2_priv_prog_reg, :rst]
  port :tiup => [:ex2_priv_prog_reg, :act]
  port :func_sl_force => [:ex2_priv_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_priv_prog_reg, :thold_b]
  port :d_mode_dc => [:ex2_priv_prog_reg, :d_mode]
  port :sg_0 => [:ex2_priv_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex2_priv_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_priv_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_priv_prog_reg, :mpw2_b]
  port :ex2_priv_prog_reg_scin => [:ex2_priv_prog_reg, :scin]
  port :ex2_priv_prog_d => [:ex2_priv_prog_reg, :din]
  port [:ex2_priv_prog_reg, :scout] => :ex2_priv_prog_reg_scout
  port [:ex2_priv_prog_reg, :dout] => :ex2_priv_prog_q

  instance :ex3_priv_prog_reg, TriRlmlatchP
  port :vdd => [:ex3_priv_prog_reg, :vd]
  port :gnd => [:ex3_priv_prog_reg, :gd]
  port :clk => [:ex3_priv_prog_reg, :clk]
  port :rst => [:ex3_priv_prog_reg, :rst]
  port :tiup => [:ex3_priv_prog_reg, :act]
  port :func_sl_force => [:ex3_priv_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_priv_prog_reg, :thold_b]
  port :d_mode_dc => [:ex3_priv_prog_reg, :d_mode]
  port :sg_0 => [:ex3_priv_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex3_priv_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_priv_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_priv_prog_reg, :mpw2_b]
  port :ex3_priv_prog_reg_scin => [:ex3_priv_prog_reg, :scin]
  port :ex3_priv_prog_d => [:ex3_priv_prog_reg, :din]
  port [:ex3_priv_prog_reg, :scout] => :ex3_priv_prog_reg_scout
  port [:ex3_priv_prog_reg, :dout] => :ex3_priv_prog_q

  instance :ex4_priv_prog_reg, TriRlmlatchP
  port :vdd => [:ex4_priv_prog_reg, :vd]
  port :gnd => [:ex4_priv_prog_reg, :gd]
  port :clk => [:ex4_priv_prog_reg, :clk]
  port :rst => [:ex4_priv_prog_reg, :rst]
  port :tiup => [:ex4_priv_prog_reg, :act]
  port :func_sl_force => [:ex4_priv_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_priv_prog_reg, :thold_b]
  port :d_mode_dc => [:ex4_priv_prog_reg, :d_mode]
  port :sg_0 => [:ex4_priv_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex4_priv_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_priv_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_priv_prog_reg, :mpw2_b]
  port :ex4_priv_prog_reg_scin => [:ex4_priv_prog_reg, :scin]
  port :ex4_priv_prog_d => [:ex4_priv_prog_reg, :din]
  port [:ex4_priv_prog_reg, :scout] => :ex4_priv_prog_reg_scout
  port [:ex4_priv_prog_reg, :dout] => :ex4_priv_prog_q

  instance :ex2_hypv_prog_reg, TriRlmlatchP
  port :vdd => [:ex2_hypv_prog_reg, :vd]
  port :gnd => [:ex2_hypv_prog_reg, :gd]
  port :clk => [:ex2_hypv_prog_reg, :clk]
  port :rst => [:ex2_hypv_prog_reg, :rst]
  port :tiup => [:ex2_hypv_prog_reg, :act]
  port :func_sl_force => [:ex2_hypv_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_hypv_prog_reg, :thold_b]
  port :d_mode_dc => [:ex2_hypv_prog_reg, :d_mode]
  port :sg_0 => [:ex2_hypv_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex2_hypv_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_hypv_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_hypv_prog_reg, :mpw2_b]
  port :ex2_hypv_prog_reg_scin => [:ex2_hypv_prog_reg, :scin]
  port :ex2_hypv_prog_d => [:ex2_hypv_prog_reg, :din]
  port [:ex2_hypv_prog_reg, :scout] => :ex2_hypv_prog_reg_scout
  port [:ex2_hypv_prog_reg, :dout] => :ex2_hypv_prog_q

  instance :ex3_hypv_prog_reg, TriRlmlatchP
  port :vdd => [:ex3_hypv_prog_reg, :vd]
  port :gnd => [:ex3_hypv_prog_reg, :gd]
  port :clk => [:ex3_hypv_prog_reg, :clk]
  port :rst => [:ex3_hypv_prog_reg, :rst]
  port :tiup => [:ex3_hypv_prog_reg, :act]
  port :func_sl_force => [:ex3_hypv_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_hypv_prog_reg, :thold_b]
  port :d_mode_dc => [:ex3_hypv_prog_reg, :d_mode]
  port :sg_0 => [:ex3_hypv_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex3_hypv_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_hypv_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_hypv_prog_reg, :mpw2_b]
  port :ex3_hypv_prog_reg_scin => [:ex3_hypv_prog_reg, :scin]
  port :ex3_hypv_prog_d => [:ex3_hypv_prog_reg, :din]
  port [:ex3_hypv_prog_reg, :scout] => :ex3_hypv_prog_reg_scout
  port [:ex3_hypv_prog_reg, :dout] => :ex3_hypv_prog_q

  instance :ex4_hypv_prog_reg, TriRlmlatchP
  port :vdd => [:ex4_hypv_prog_reg, :vd]
  port :gnd => [:ex4_hypv_prog_reg, :gd]
  port :clk => [:ex4_hypv_prog_reg, :clk]
  port :rst => [:ex4_hypv_prog_reg, :rst]
  port :tiup => [:ex4_hypv_prog_reg, :act]
  port :func_sl_force => [:ex4_hypv_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_hypv_prog_reg, :thold_b]
  port :d_mode_dc => [:ex4_hypv_prog_reg, :d_mode]
  port :sg_0 => [:ex4_hypv_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex4_hypv_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_hypv_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_hypv_prog_reg, :mpw2_b]
  port :ex4_hypv_prog_reg_scin => [:ex4_hypv_prog_reg, :scin]
  port :ex4_hypv_prog_d => [:ex4_hypv_prog_reg, :din]
  port [:ex4_hypv_prog_reg, :scout] => :ex4_hypv_prog_reg_scout
  port [:ex4_hypv_prog_reg, :dout] => :ex4_hypv_prog_q

  instance :ex2_illeg_prog_reg, TriRlmlatchP
  port :vdd => [:ex2_illeg_prog_reg, :vd]
  port :gnd => [:ex2_illeg_prog_reg, :gd]
  port :clk => [:ex2_illeg_prog_reg, :clk]
  port :rst => [:ex2_illeg_prog_reg, :rst]
  port :tiup => [:ex2_illeg_prog_reg, :act]
  port :func_sl_force => [:ex2_illeg_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_illeg_prog_reg, :thold_b]
  port :d_mode_dc => [:ex2_illeg_prog_reg, :d_mode]
  port :sg_0 => [:ex2_illeg_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex2_illeg_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_illeg_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_illeg_prog_reg, :mpw2_b]
  port :ex2_illeg_prog_reg_scin => [:ex2_illeg_prog_reg, :scin]
  port :ex2_illeg_prog_d => [:ex2_illeg_prog_reg, :din]
  port [:ex2_illeg_prog_reg, :scout] => :ex2_illeg_prog_reg_scout
  port [:ex2_illeg_prog_reg, :dout] => :ex2_illeg_prog_q

  instance :ex3_illeg_prog_reg, TriRlmlatchP
  port :vdd => [:ex3_illeg_prog_reg, :vd]
  port :gnd => [:ex3_illeg_prog_reg, :gd]
  port :clk => [:ex3_illeg_prog_reg, :clk]
  port :rst => [:ex3_illeg_prog_reg, :rst]
  port :tiup => [:ex3_illeg_prog_reg, :act]
  port :func_sl_force => [:ex3_illeg_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_illeg_prog_reg, :thold_b]
  port :d_mode_dc => [:ex3_illeg_prog_reg, :d_mode]
  port :sg_0 => [:ex3_illeg_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex3_illeg_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_illeg_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_illeg_prog_reg, :mpw2_b]
  port :ex3_illeg_prog_reg_scin => [:ex3_illeg_prog_reg, :scin]
  port :ex3_illeg_prog_d => [:ex3_illeg_prog_reg, :din]
  port [:ex3_illeg_prog_reg, :scout] => :ex3_illeg_prog_reg_scout
  port [:ex3_illeg_prog_reg, :dout] => :ex3_illeg_prog_q

  instance :ex4_illeg_prog_reg, TriRlmlatchP
  port :vdd => [:ex4_illeg_prog_reg, :vd]
  port :gnd => [:ex4_illeg_prog_reg, :gd]
  port :clk => [:ex4_illeg_prog_reg, :clk]
  port :rst => [:ex4_illeg_prog_reg, :rst]
  port :tiup => [:ex4_illeg_prog_reg, :act]
  port :func_sl_force => [:ex4_illeg_prog_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_illeg_prog_reg, :thold_b]
  port :d_mode_dc => [:ex4_illeg_prog_reg, :d_mode]
  port :sg_0 => [:ex4_illeg_prog_reg, :sg]
  port :delay_lclkr_dc => [:ex4_illeg_prog_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_illeg_prog_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_illeg_prog_reg, :mpw2_b]
  port :ex4_illeg_prog_reg_scin => [:ex4_illeg_prog_reg, :scin]
  port :ex4_illeg_prog_d => [:ex4_illeg_prog_reg, :din]
  port [:ex4_illeg_prog_reg, :scout] => :ex4_illeg_prog_reg_scout
  port [:ex4_illeg_prog_reg, :dout] => :ex4_illeg_prog_q

  instance :ex2_dlock_excp_reg, TriRlmlatchP
  port :vdd => [:ex2_dlock_excp_reg, :vd]
  port :gnd => [:ex2_dlock_excp_reg, :gd]
  port :clk => [:ex2_dlock_excp_reg, :clk]
  port :rst => [:ex2_dlock_excp_reg, :rst]
  port :tiup => [:ex2_dlock_excp_reg, :act]
  port :func_sl_force => [:ex2_dlock_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_dlock_excp_reg, :thold_b]
  port :d_mode_dc => [:ex2_dlock_excp_reg, :d_mode]
  port :sg_0 => [:ex2_dlock_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex2_dlock_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dlock_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dlock_excp_reg, :mpw2_b]
  port :ex2_dlock_excp_reg_scin => [:ex2_dlock_excp_reg, :scin]
  port :ex2_dlock_excp_d => [:ex2_dlock_excp_reg, :din]
  port [:ex2_dlock_excp_reg, :scout] => :ex2_dlock_excp_reg_scout
  port [:ex2_dlock_excp_reg, :dout] => :ex2_dlock_excp_q

  instance :ex3_dlock_excp_reg, TriRlmlatchP
  port :vdd => [:ex3_dlock_excp_reg, :vd]
  port :gnd => [:ex3_dlock_excp_reg, :gd]
  port :clk => [:ex3_dlock_excp_reg, :clk]
  port :rst => [:ex3_dlock_excp_reg, :rst]
  port :tiup => [:ex3_dlock_excp_reg, :act]
  port :func_sl_force => [:ex3_dlock_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_dlock_excp_reg, :thold_b]
  port :d_mode_dc => [:ex3_dlock_excp_reg, :d_mode]
  port :sg_0 => [:ex3_dlock_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex3_dlock_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_dlock_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_dlock_excp_reg, :mpw2_b]
  port :ex3_dlock_excp_reg_scin => [:ex3_dlock_excp_reg, :scin]
  port :ex3_dlock_excp_d => [:ex3_dlock_excp_reg, :din]
  port [:ex3_dlock_excp_reg, :scout] => :ex3_dlock_excp_reg_scout
  port [:ex3_dlock_excp_reg, :dout] => :ex3_dlock_excp_q

  instance :ex4_dlock_excp_reg, TriRlmlatchP
  port :vdd => [:ex4_dlock_excp_reg, :vd]
  port :gnd => [:ex4_dlock_excp_reg, :gd]
  port :clk => [:ex4_dlock_excp_reg, :clk]
  port :rst => [:ex4_dlock_excp_reg, :rst]
  port :tiup => [:ex4_dlock_excp_reg, :act]
  port :func_sl_force => [:ex4_dlock_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_dlock_excp_reg, :thold_b]
  port :d_mode_dc => [:ex4_dlock_excp_reg, :d_mode]
  port :sg_0 => [:ex4_dlock_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex4_dlock_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_dlock_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_dlock_excp_reg, :mpw2_b]
  port :ex4_dlock_excp_reg_scin => [:ex4_dlock_excp_reg, :scin]
  port :ex4_dlock_excp_d => [:ex4_dlock_excp_reg, :din]
  port [:ex4_dlock_excp_reg, :scout] => :ex4_dlock_excp_reg_scout
  port [:ex4_dlock_excp_reg, :dout] => :ex4_dlock_excp_q

  instance :ex2_ilock_excp_reg, TriRlmlatchP
  port :vdd => [:ex2_ilock_excp_reg, :vd]
  port :gnd => [:ex2_ilock_excp_reg, :gd]
  port :clk => [:ex2_ilock_excp_reg, :clk]
  port :rst => [:ex2_ilock_excp_reg, :rst]
  port :tiup => [:ex2_ilock_excp_reg, :act]
  port :func_sl_force => [:ex2_ilock_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_ilock_excp_reg, :thold_b]
  port :d_mode_dc => [:ex2_ilock_excp_reg, :d_mode]
  port :sg_0 => [:ex2_ilock_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex2_ilock_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ilock_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ilock_excp_reg, :mpw2_b]
  port :ex2_ilock_excp_reg_scin => [:ex2_ilock_excp_reg, :scin]
  port :ex2_ilock_excp_d => [:ex2_ilock_excp_reg, :din]
  port [:ex2_ilock_excp_reg, :scout] => :ex2_ilock_excp_reg_scout
  port [:ex2_ilock_excp_reg, :dout] => :ex2_ilock_excp_q

  instance :ex3_ilock_excp_reg, TriRlmlatchP
  port :vdd => [:ex3_ilock_excp_reg, :vd]
  port :gnd => [:ex3_ilock_excp_reg, :gd]
  port :clk => [:ex3_ilock_excp_reg, :clk]
  port :rst => [:ex3_ilock_excp_reg, :rst]
  port :tiup => [:ex3_ilock_excp_reg, :act]
  port :func_sl_force => [:ex3_ilock_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_ilock_excp_reg, :thold_b]
  port :d_mode_dc => [:ex3_ilock_excp_reg, :d_mode]
  port :sg_0 => [:ex3_ilock_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex3_ilock_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ilock_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ilock_excp_reg, :mpw2_b]
  port :ex3_ilock_excp_reg_scin => [:ex3_ilock_excp_reg, :scin]
  port :ex3_ilock_excp_d => [:ex3_ilock_excp_reg, :din]
  port [:ex3_ilock_excp_reg, :scout] => :ex3_ilock_excp_reg_scout
  port [:ex3_ilock_excp_reg, :dout] => :ex3_ilock_excp_q

  instance :ex4_ilock_excp_reg, TriRlmlatchP
  port :vdd => [:ex4_ilock_excp_reg, :vd]
  port :gnd => [:ex4_ilock_excp_reg, :gd]
  port :clk => [:ex4_ilock_excp_reg, :clk]
  port :rst => [:ex4_ilock_excp_reg, :rst]
  port :tiup => [:ex4_ilock_excp_reg, :act]
  port :func_sl_force => [:ex4_ilock_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_ilock_excp_reg, :thold_b]
  port :d_mode_dc => [:ex4_ilock_excp_reg, :d_mode]
  port :sg_0 => [:ex4_ilock_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex4_ilock_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ilock_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ilock_excp_reg, :mpw2_b]
  port :ex4_ilock_excp_reg_scin => [:ex4_ilock_excp_reg, :scin]
  port :ex4_ilock_excp_d => [:ex4_ilock_excp_reg, :din]
  port [:ex4_ilock_excp_reg, :scout] => :ex4_ilock_excp_reg_scout
  port [:ex4_ilock_excp_reg, :dout] => :ex4_ilock_excp_q

  instance :ex2_ehpriv_excp_reg, TriRlmlatchP
  port :vdd => [:ex2_ehpriv_excp_reg, :vd]
  port :gnd => [:ex2_ehpriv_excp_reg, :gd]
  port :clk => [:ex2_ehpriv_excp_reg, :clk]
  port :rst => [:ex2_ehpriv_excp_reg, :rst]
  port :tiup => [:ex2_ehpriv_excp_reg, :act]
  port :func_sl_force => [:ex2_ehpriv_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex2_ehpriv_excp_reg, :thold_b]
  port :d_mode_dc => [:ex2_ehpriv_excp_reg, :d_mode]
  port :sg_0 => [:ex2_ehpriv_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex2_ehpriv_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ehpriv_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ehpriv_excp_reg, :mpw2_b]
  port :ex2_ehpriv_excp_reg_scin => [:ex2_ehpriv_excp_reg, :scin]
  port :ex2_ehpriv_excp_d => [:ex2_ehpriv_excp_reg, :din]
  port [:ex2_ehpriv_excp_reg, :scout] => :ex2_ehpriv_excp_reg_scout
  port [:ex2_ehpriv_excp_reg, :dout] => :ex2_ehpriv_excp_q

  instance :ex3_ehpriv_excp_reg, TriRlmlatchP
  port :vdd => [:ex3_ehpriv_excp_reg, :vd]
  port :gnd => [:ex3_ehpriv_excp_reg, :gd]
  port :clk => [:ex3_ehpriv_excp_reg, :clk]
  port :rst => [:ex3_ehpriv_excp_reg, :rst]
  port :tiup => [:ex3_ehpriv_excp_reg, :act]
  port :func_sl_force => [:ex3_ehpriv_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex3_ehpriv_excp_reg, :thold_b]
  port :d_mode_dc => [:ex3_ehpriv_excp_reg, :d_mode]
  port :sg_0 => [:ex3_ehpriv_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex3_ehpriv_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_ehpriv_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex3_ehpriv_excp_reg, :mpw2_b]
  port :ex3_ehpriv_excp_reg_scin => [:ex3_ehpriv_excp_reg, :scin]
  port :ex3_ehpriv_excp_d => [:ex3_ehpriv_excp_reg, :din]
  port [:ex3_ehpriv_excp_reg, :scout] => :ex3_ehpriv_excp_reg_scout
  port [:ex3_ehpriv_excp_reg, :dout] => :ex3_ehpriv_excp_q

  instance :ex4_cache_acc_reg, TriRlmlatchP
  port :vdd => [:ex4_cache_acc_reg, :vd]
  port :gnd => [:ex4_cache_acc_reg, :gd]
  port :clk => [:ex4_cache_acc_reg, :clk]
  port :rst => [:ex4_cache_acc_reg, :rst]
  port :tiup => [:ex4_cache_acc_reg, :act]
  port :func_sl_force => [:ex4_cache_acc_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_cache_acc_reg, :thold_b]
  port :d_mode_dc => [:ex4_cache_acc_reg, :d_mode]
  port :sg_0 => [:ex4_cache_acc_reg, :sg]
  port :delay_lclkr_dc => [:ex4_cache_acc_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_cache_acc_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_cache_acc_reg, :mpw2_b]
  port :ex4_cache_acc_reg_scin => [:ex4_cache_acc_reg, :scin]
  port :ex4_cache_acc_d => [:ex4_cache_acc_reg, :din]
  port [:ex4_cache_acc_reg, :scout] => :ex4_cache_acc_reg_scout
  port [:ex4_cache_acc_reg, :dout] => :ex4_cache_acc_q

  instance :ex4_ucode_val_reg, TriRlmlatchP
  port :vdd => [:ex4_ucode_val_reg, :vd]
  port :gnd => [:ex4_ucode_val_reg, :gd]
  port :clk => [:ex4_ucode_val_reg, :clk]
  port :rst => [:ex4_ucode_val_reg, :rst]
  port :tiup => [:ex4_ucode_val_reg, :act]
  port :func_sl_force => [:ex4_ucode_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_ucode_val_reg, :thold_b]
  port :d_mode_dc => [:ex4_ucode_val_reg, :d_mode]
  port :sg_0 => [:ex4_ucode_val_reg, :sg]
  port :delay_lclkr_dc => [:ex4_ucode_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ucode_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ucode_val_reg, :mpw2_b]
  port :ex4_ucode_val_reg_scin => [:ex4_ucode_val_reg, :scin]
  port :ex4_ucode_val_d => [:ex4_ucode_val_reg, :din]
  port [:ex4_ucode_val_reg, :scout] => :ex4_ucode_val_reg_scout
  port [:ex4_ucode_val_reg, :dout] => :ex4_ucode_val_q

  instance :ex4_ucode_cnt_reg, TriRlmregP22
  port :vdd => [:ex4_ucode_cnt_reg, :vd]
  port :gnd => [:ex4_ucode_cnt_reg, :gd]
  port :clk => [:ex4_ucode_cnt_reg, :clk]
  port :rst => [:ex4_ucode_cnt_reg, :rst]
  port :ex3_stg_act => [:ex4_ucode_cnt_reg, :act]
  port :func_sl_force => [:ex4_ucode_cnt_reg, :force_t]
  port :func_sl_thold_0_b => [:ex4_ucode_cnt_reg, :thold_b]
  port :d_mode_dc => [:ex4_ucode_cnt_reg, :d_mode]
  port :sg_0 => [:ex4_ucode_cnt_reg, :sg]
  port :delay_lclkr_dc => [:ex4_ucode_cnt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_ucode_cnt_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex4_ucode_cnt_reg, :mpw2_b]
  port :ex4_ucode_cnt_reg_scin => [:ex4_ucode_cnt_reg, :scin]
  port :ex4_ucode_cnt_d => [:ex4_ucode_cnt_reg, :din]
  port [:ex4_ucode_cnt_reg, :scout] => :ex4_ucode_cnt_reg_scout
  port [:ex4_ucode_cnt_reg, :dout] => :ex4_ucode_cnt_q

  instance :ex5_wNComp_rcvd_reg, TriRlmlatchP
  port :vdd => [:ex5_wNComp_rcvd_reg, :vd]
  port :gnd => [:ex5_wNComp_rcvd_reg, :gd]
  port :clk => [:ex5_wNComp_rcvd_reg, :clk]
  port :rst => [:ex5_wNComp_rcvd_reg, :rst]
  port :tiup => [:ex5_wNComp_rcvd_reg, :act]
  port :func_sl_force => [:ex5_wNComp_rcvd_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_wNComp_rcvd_reg, :thold_b]
  port :d_mode_dc => [:ex5_wNComp_rcvd_reg, :d_mode]
  port :sg_0 => [:ex5_wNComp_rcvd_reg, :sg]
  port :delay_lclkr_dc => [:ex5_wNComp_rcvd_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_wNComp_rcvd_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_wNComp_rcvd_reg, :mpw2_b]
  port :ex5_wNComp_rcvd_reg_scin => [:ex5_wNComp_rcvd_reg, :scin]
  port :ex5_wNComp_rcvd_d => [:ex5_wNComp_rcvd_reg, :din]
  port [:ex5_wNComp_rcvd_reg, :scout] => :ex5_wNComp_rcvd_reg_scout
  port [:ex5_wNComp_rcvd_reg, :dout] => :ex5_wNComp_rcvd_q

  instance :ex6_wNComp_excp_reg, TriRlmlatchP
  port :vdd => [:ex6_wNComp_excp_reg, :vd]
  port :gnd => [:ex6_wNComp_excp_reg, :gd]
  port :clk => [:ex6_wNComp_excp_reg, :clk]
  port :rst => [:ex6_wNComp_excp_reg, :rst]
  port :tiup => [:ex6_wNComp_excp_reg, :act]
  port :func_sl_force => [:ex6_wNComp_excp_reg, :force_t]
  port :func_sl_thold_0_b => [:ex6_wNComp_excp_reg, :thold_b]
  port :d_mode_dc => [:ex6_wNComp_excp_reg, :d_mode]
  port :sg_0 => [:ex6_wNComp_excp_reg, :sg]
  port :delay_lclkr_dc => [:ex6_wNComp_excp_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_wNComp_excp_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex6_wNComp_excp_reg, :mpw2_b]
  port :ex6_wNComp_excp_reg_scin => [:ex6_wNComp_excp_reg, :scin]
  port :ex6_wNComp_excp_d => [:ex6_wNComp_excp_reg, :din]
  port [:ex6_wNComp_excp_reg, :scout] => :ex6_wNComp_excp_reg_scout
  port [:ex6_wNComp_excp_reg, :dout] => :ex6_wNComp_excp_q

  instance :ex5_dac_int_det_reg, TriRlmlatchP
  port :vdd => [:ex5_dac_int_det_reg, :vd]
  port :gnd => [:ex5_dac_int_det_reg, :gd]
  port :clk => [:ex5_dac_int_det_reg, :clk]
  port :rst => [:ex5_dac_int_det_reg, :rst]
  port :tiup => [:ex5_dac_int_det_reg, :act]
  port :func_sl_force => [:ex5_dac_int_det_reg, :force_t]
  port :func_sl_thold_0_b => [:ex5_dac_int_det_reg, :thold_b]
  port :d_mode_dc => [:ex5_dac_int_det_reg, :d_mode]
  port :sg_0 => [:ex5_dac_int_det_reg, :sg]
  port :delay_lclkr_dc => [:ex5_dac_int_det_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_dac_int_det_reg, :mpw1_b]
  port :mpw2_dc_b => [:ex5_dac_int_det_reg, :mpw2_b]
  port :ex5_dac_int_det_reg_scin => [:ex5_dac_int_det_reg, :scin]
  port :ex5_dac_int_det_d => [:ex5_dac_int_det_reg, :din]
  port [:ex5_dac_int_det_reg, :scout] => :ex5_dac_int_det_reg_scout
  port [:ex5_dac_int_det_reg, :dout] => :ex5_dac_int_det_q

  instance :perv_fir_rpt_reg, TriRlmregP31
  port :vdd => [:perv_fir_rpt_reg, :vd]
  port :gnd => [:perv_fir_rpt_reg, :gd]
  port :clk => [:perv_fir_rpt_reg, :clk]
  port :rst => [:perv_fir_rpt_reg, :rst]
  port :tiup => [:perv_fir_rpt_reg, :act]
  port :func_sl_force => [:perv_fir_rpt_reg, :force_t]
  port :func_sl_thold_0_b => [:perv_fir_rpt_reg, :thold_b]
  port :d_mode_dc => [:perv_fir_rpt_reg, :d_mode]
  port :sg_0 => [:perv_fir_rpt_reg, :sg]
  port :delay_lclkr_dc => [:perv_fir_rpt_reg, :delay_lclkr]
  port :mpw1_dc_b => [:perv_fir_rpt_reg, :mpw1_b]
  port :mpw2_dc_b => [:perv_fir_rpt_reg, :mpw2_b]
  port :perv_fir_rpt_reg_scin => [:perv_fir_rpt_reg, :scin]
  port :perv_fir_rpt_d => [:perv_fir_rpt_reg, :din]
  port [:perv_fir_rpt_reg, :scout] => :perv_fir_rpt_reg_scout
  port [:perv_fir_rpt_reg, :dout] => :perv_fir_rpt_q

  instance :ucode_cnt_val_reg, TriRlmregP16
  port :vdd => [:ucode_cnt_val_reg, :vd]
  port :gnd => [:ucode_cnt_val_reg, :gd]
  port :clk => [:ucode_cnt_val_reg, :clk]
  port :rst => [:ucode_cnt_val_reg, :rst]
  port :tiup => [:ucode_cnt_val_reg, :act]
  port :func_sl_force => [:ucode_cnt_val_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_val_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_val_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_val_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_val_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_val_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_val_reg, :mpw2_b]
  port :ucode_cnt_val_reg_scin => [:ucode_cnt_val_reg, :scin]
  port :ucode_cnt_val_d => [:ucode_cnt_val_reg, :din]
  port [:ucode_cnt_val_reg, :scout] => :ucode_cnt_val_reg_scout
  port [:ucode_cnt_val_reg, :dout] => :ucode_cnt_val_q

  instance :ucode_cnt_2ucode_reg, TriRlmregP16
  port :vdd => [:ucode_cnt_2ucode_reg, :vd]
  port :gnd => [:ucode_cnt_2ucode_reg, :gd]
  port :clk => [:ucode_cnt_2ucode_reg, :clk]
  port :rst => [:ucode_cnt_2ucode_reg, :rst]
  port :tiup => [:ucode_cnt_2ucode_reg, :act]
  port :func_sl_force => [:ucode_cnt_2ucode_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_2ucode_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_2ucode_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_2ucode_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_2ucode_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_2ucode_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_2ucode_reg, :mpw2_b]
  port :ucode_cnt_2ucode_reg_scin => [:ucode_cnt_2ucode_reg, :scin]
  port :ucode_cnt_2ucode_d => [:ucode_cnt_2ucode_reg, :din]
  port [:ucode_cnt_2ucode_reg, :scout] => :ucode_cnt_2ucode_reg_scout
  port [:ucode_cnt_2ucode_reg, :dout] => :ucode_cnt_2ucode_q

  instance :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, TriRlmregP354
  port :vdd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :vd]
  port :gnd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :gd]
  port :clk => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :clk]
  port :rst => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :rst]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_act => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :act]
  port :func_sl_force => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :mpw2_b]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_scin => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :scin]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_din => [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :din]
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :scout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_scout
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg, :dout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_dout

  instance :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, TriRlmregP354
  port :vdd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :vd]
  port :gnd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :gd]
  port :clk => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :clk]
  port :rst => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :rst]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_act => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :act]
  port :func_sl_force => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :mpw2_b]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_scin => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :scin]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_din => [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :din]
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :scout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_scout
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg, :dout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_dout

  instance :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, TriRlmregP354
  port :vdd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :vd]
  port :gnd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :gd]
  port :clk => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :clk]
  port :rst => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :rst]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_act => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :act]
  port :func_sl_force => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :mpw2_b]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_scin => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :scin]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_din => [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :din]
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :scout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_scout
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg, :dout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_dout

  instance :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, TriRlmregP354
  port :vdd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :vd]
  port :gnd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :gd]
  port :clk => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :clk]
  port :rst => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :rst]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_act => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :act]
  port :func_sl_force => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :mpw2_b]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_scin => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :scin]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_din => [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :din]
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :scout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_scout
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg, :dout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_dout

  instance :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, TriRlmregP354
  port :vdd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :vd]
  port :gnd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :gd]
  port :clk => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :clk]
  port :rst => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :rst]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_act => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :act]
  port :func_sl_force => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :mpw2_b]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_scin => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :scin]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_din => [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :din]
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :scout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_scout
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg, :dout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_dout

  instance :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, TriRlmregP354
  port :vdd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :vd]
  port :gnd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :gd]
  port :clk => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :clk]
  port :rst => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :rst]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_act => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :act]
  port :func_sl_force => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :mpw2_b]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_scin => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :scin]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_din => [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :din]
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :scout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_scout
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg, :dout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_dout

  instance :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, TriRlmregP354
  port :vdd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :vd]
  port :gnd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :gd]
  port :clk => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :clk]
  port :rst => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :rst]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_act => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :act]
  port :func_sl_force => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :mpw2_b]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_scin => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :scin]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_din => [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :din]
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :scout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_scout
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg, :dout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_dout

  instance :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, TriRlmregP354
  port :vdd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :vd]
  port :gnd => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :gd]
  port :clk => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :clk]
  port :rst => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :rst]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_act => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :act]
  port :func_sl_force => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :force_t]
  port :func_sl_thold_0_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :thold_b]
  port :d_mode_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :d_mode]
  port :sg_0 => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :sg]
  port :delay_lclkr_dc => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :delay_lclkr]
  port :mpw1_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :mpw1_b]
  port :mpw2_dc_b => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :mpw2_b]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_scin => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :scin]
  port :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_din => [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :din]
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :scout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_scout
  port [:ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg, :dout] => :ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_dout

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    ex4_derat_vf_int <= (((ex4_cache_acc_q | ex4_ucode_val_q) & derat_dcc_ex4_vf) & (~((ex4_blkable_touch | ex4_strg_gate) | ex4_wclr_all_val)))
    ex5_derat_multihit_flush_d <= (derat_dcc_ex4_multihit_err_flush & (~ex4_cp_flush_val))
    ex5_derat_multihit_det_d <= derat_dcc_ex4_multihit_err_det
    ex5_derat_perr_flush_d <= (derat_dcc_ex4_par_err_flush & (~ex4_cp_flush_val))
    ex5_derat_perr_det_d <= derat_dcc_ex4_par_err_det
    ex2_sfx_excpt_det_d <= (dec_dcc_ex1_expt_det & (~ex1_cp_flush_val))
    ex3_sfx_excpt_det_d <= (ex2_sfx_excpt_det_q & (~ex2_cp_flush_val))
    ex4_sfx_excpt_det_d <= (ex3_sfx_excpt_det_q & (~ex3_cp_flush_val))
    ex2_priv_prog_d <= dec_dcc_ex1_priv_prog
    ex3_priv_prog_d <= ex2_priv_prog_q
    ex4_priv_prog_d <= ((ex3_priv_prog_q & ex3_sfx_excpt_det_q) & (~ex3_cp_flush_val))
    ex2_hypv_prog_d <= dec_dcc_ex1_hypv_prog
    ex3_hypv_prog_d <= ex2_hypv_prog_q
    ex4_hypv_prog_d <= (((ex3_hypv_prog_q | ex3_ehpriv_excp_q) & ex3_sfx_excpt_det_q) & (~ex3_cp_flush_val))
    ex2_illeg_prog_d <= dec_dcc_ex1_illeg_prog
    ex3_illeg_prog_d <= ex2_illeg_prog_q
    ex4_illeg_prog_d <= (((ex3_illeg_prog_q & ex3_sfx_excpt_det_q) | ex3_illeg_lswx) & (~ex3_cp_flush_val))
    ex2_dlock_excp_d <= dec_dcc_ex1_dlock_excp
    ex3_dlock_excp_d <= ex2_dlock_excp_q
    ex4_dlock_excp_d <= ((ex3_dlock_excp_q & ex3_sfx_excpt_det_q) & (~ex3_cp_flush_val))
    ex2_ilock_excp_d <= dec_dcc_ex1_ilock_excp
    ex3_ilock_excp_d <= ex2_ilock_excp_q
    ex4_ilock_excp_d <= ((ex3_ilock_excp_q & ex3_sfx_excpt_det_q) & (~ex3_cp_flush_val))
    ex2_ehpriv_excp_d <= dec_dcc_ex1_ehpriv_excp
    ex3_ehpriv_excp_d <= ex2_ehpriv_excp_q
    ex4_ucode_val_d <= (ex3_ucode_val & (~ex3_cp_flush_val))
    ex4_ucode_cnt_d <= ex3_ucode_cnt
    ex4_is_dcbz_d <= ((ex3_dcbz_instr & ex3_cache_acc) & (~ex3_cp_flush_val))
    ex4_cache_acc_d <= (ex3_cache_acc & (~ex3_cp_flush_val))
    force_align_int_a <= (ex3_axu_op_val & (spr_xucr0_aflsta | ex3_ldst_fexcpt))
    force_align_int_x <= ((~ex3_axu_op_val) & spr_xucr0_flsta)
    force_align_int <= ((((force_align_int_x | force_align_int_a) | ex3_resv_instr) | ex3_ldawx_instr) | ex3_mword_instr)
    ex0_i0_tid_ucode_cnt <= ex0_i0_ucode_cnt
    ex0_i1_tid_ucode_cnt <= ex0_i1_ucode_cnt
    ex3_tid_ucode_cnt <= ex3_ucode_cnt
    ex4_tid_ucode_cnt <= ex4_ucode_cnt_q
    tid1_ex0_i0_enc_tid <= tidn
    tid1_ex0_i1_enc_tid <= tidn
    tid1_ex3_enc_tid <= tidn
    tid1_ex4_enc_tid <= tidn
    unused <= (((tid1_ex0_i0_enc_tid | tid1_ex0_i1_enc_tid) | tid1_ex3_enc_tid) | tid1_ex4_enc_tid)
    memAttrQ_memAttrQ_0_ucodeEntryDummy <= lit(0, width: 3)
    memAttrQ_memAttrQ_1_ucodeEntryDummy <= lit(1, width: 3)
    memAttrQ_memAttrQ_2_ucodeEntryDummy <= lit(2, width: 3)
    memAttrQ_memAttrQ_3_ucodeEntryDummy <= lit(3, width: 3)
    memAttrQ_memAttrQ_4_ucodeEntryDummy <= lit(4, width: 3)
    memAttrQ_memAttrQ_5_ucodeEntryDummy <= lit(5, width: 3)
    memAttrQ_memAttrQ_6_ucodeEntryDummy <= lit(6, width: 3)
    memAttrQ_memAttrQ_7_ucodeEntryDummy <= lit(7, width: 3)
    ex4_ucode_align_val <= reduce_or(ex4_ucode_align_int)
    ex4_ucode_restart <= reduce_or(ex4_ucode_cnt_restart)
    ex3_2ucode_set <= reduce_or(ex3_2ucode_cnt_set)
    ex4_axu_ap_unavail_d <= ((((ex3_cache_acc | ex3_ucode_val) & ex3_axu_op_val) & ex3_axu_instr_type[2]) & (~(spr_ccr2_ap | ex3_cp_flush_val)))
    ex4_axu_spv_unavail_d <= ((((ex3_cache_acc | ex3_ucode_val) & ex3_axu_op_val) & ex3_axu_instr_type[1]) & (~(spr_msr_spv | ex3_cp_flush_val)))
    ex4_axu_fp_unavail_d <= ((((ex3_cache_acc | ex3_ucode_val) & ex3_axu_op_val) & ex3_axu_instr_type[0]) & (~(spr_msr_fp | ex3_cp_flush_val)))
    ex4_wt_ci_trans <= (derat_dcc_ex4_wimge_w | derat_dcc_ex4_wimge_i)
    ex3_op16_unal <= (ex3_optype16 & (((ex3_eff_addr[3] | ex3_eff_addr[2]) | ex3_eff_addr[1]) | ex3_eff_addr[0]))
    ex3_op8_unal <= (ex3_optype8 & ((ex3_eff_addr[2] | ex3_eff_addr[1]) | ex3_eff_addr[0]))
    ex3_op4_unal <= (ex3_optype4 & (ex3_eff_addr[1] | ex3_eff_addr[0]))
    ex3_op2_unal <= (ex3_optype2 & ex3_eff_addr[0])
    ex3_unal_op <= (((ex3_op16_unal | ex3_op8_unal) | ex3_op4_unal) | ex3_op2_unal)
    ex3_icswx_unal <= (ex3_icswx_type & reduce_or(ex3_eff_addr))
    ex3_16Bop16_unal <= (ex3_optype16 & (((ex3_eff_addr[3] | ex3_eff_addr[2]) | ex3_eff_addr[1]) | ex3_eff_addr[0]))
    ex3_16Bop8_unal <= ((ex3_optype8 & ex3_eff_addr[3]) & ((ex3_eff_addr[2] | ex3_eff_addr[1]) | ex3_eff_addr[0]))
    ex3_16Bop4_unal <= (((ex3_optype4 & ex3_eff_addr[3]) & ex3_eff_addr[2]) & (ex3_eff_addr[1] | ex3_eff_addr[0]))
    ex3_16Bop2_unal <= ((((ex3_optype2 & ex3_eff_addr[3]) & ex3_eff_addr[2]) & ex3_eff_addr[1]) & ex3_eff_addr[0])
    ex3_16Bunal_op <= (((ex3_16Bop16_unal | ex3_16Bop8_unal) | ex3_16Bop4_unal) | ex3_16Bop2_unal)
    ex3_flush_2ucode_chk <= (ex3_cache_acc | (ex3_ucode_val & (~ex3_2ucode_set)))
    _ex3_flush_2ucode_1 = (((~(((ex3_resv_instr | ex3_ldawx_instr) | ex3_mword_instr) | ex3_icswx_type)) & ex3_16Bunal_op) & ex3_flush_2ucode_chk)
    ex3_flush_2ucode <= (_ex3_flush_2ucode_1 & (~ex3_cp_flush_val))
    ex4_flush_2ucode_d <= (ex3_flush_2ucode & (~spr_ccr2_ucode_dis))
    ex4_ucode_dis_prog_d <= ((ex3_flush_2ucode & spr_ccr2_ucode_dis) & (~ex3_cp_flush_val))
    ex5_flush_2ucode_d <= (ex4_flush_2ucode_q & (~(((ex4_cp_flush_val | ex4_cp_next_excp_rpt) | ex4_non_cp_next_excp) | ex4_restart_val)))
    _ex4_prealign_int_d_2 = ((ex3_icswx_unal | (force_align_int & (ex3_unal_op | ex3_16Bunal_op))) & (ex3_cache_acc | ex3_ucode_val))
    ex4_prealign_int_d <= (_ex4_prealign_int_d_2 & (~ex3_cp_flush_val))
    ex4_dcbz_err <= (ex4_is_dcbz_q & ex4_wt_ci_trans)
    ex4_align_int <= (ex4_prealign_int_q | ((ex4_dcbz_err | ex4_ucode_align_val) & (~derat_dcc_ex4_miss)))
    ex5_misalign_flush_d <= ((ex4_flush_2ucode_q & (~ex4_restart_val)) | ex4_prealign_int_q)
    ex3_valid_resv <= ((ex3_resv_instr & ex3_cache_acc) & (~ex3_cp_flush_val))
    ex4_valid_resv_d <= ex3_valid_resv
    ex4_dsi_int <= ((ex4_valid_resv_q & ex4_wt_ci_trans) & (~derat_dcc_ex4_miss))
    ex1_cp_flush_val <= reduce_or((ex1_thrd_id & iu_lq_cp_flush))
    ex2_cp_flush_val <= (reduce_or((ex2_thrd_id & iu_lq_cp_flush)) | byp_dcc_ex2_req_aborted)
    ex3_cp_flush_val <= reduce_or((ex3_thrd_id & iu_lq_cp_flush))
    ex4_cp_flush_val <= reduce_or((ex4_thrd_id & iu_lq_cp_flush))
    ex5_cp_flush_val <= reduce_or((ex5_thrd_id & iu_lq_cp_flush))
    fgen_ex1_stg_flush <= ex1_cp_flush_val
    fgen_ex2_stg_flush <= ex2_cp_flush_val
    fgen_ex3_stg_flush <= ex3_cp_flush_val
    ex4_tlb_flush_req <= ((ex4_tlb_perr_flush | ex4_tlb_lru_perr_flush) | ex4_tlb_multihit_flush)
    ex5_tlb_flush_req_d <= ex4_tlb_flush_req
    ex5_tlb_mchk_req_d <= reduce_or(cat(ex4_tlb_perr_mchk, ex4_tlb_lru_perr_mchk, ex4_tlb_multihit_mchk))
    ex4_n_flush_req <= (((ex4_flush_2ucode_q | ex4_dac_int_det) | ex4_tlb_flush_req) & (~ex4_restart_val))
    ex5_flush_req_mchk <= reduce_or(ex5_excp_pri)
    _ex5_flush_req_int_3 = ((((ex5_derat_perr_flush | ex5_dir_perr_flush) | ex5_dc_perr_flush) | ex5_derat_multihit_flush) | ex5_dir_multihit_flush)
    ex5_flush_req_int <= (_ex5_flush_req_int_3 | dir_dcc_ex5_stp_flush)
    ex4_local_flush <= (((ex4_n_flush_req & (~ex4_cp_next_excp_det)) | ex4_cp_next_excp_rpt) | ex4_non_cp_next_excp)
    ex4_excp_det <= ex4_local_flush
    ex5_local_flush_d <= ex4_local_flush
    ex5_local_flush <= (ex5_local_flush_q | ex5_flush_req_int)
    ex5_dac_int_det_d <= ex4_dac_int_det
    ex4_excp_pri <= cat(
      ex4_illeg_prog_q, ex4_priv_prog_q, ex4_axu_fp_unavail_q, ex4_axu_ap_unavail_q,
      ex4_axu_spv_unavail_q, ex4_ucode_dis_prog_q, ex4_hypv_prog_q, lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), ex4_tlb_perr_mchk,
      ex4_tlb_lru_perr_mchk, ex4_tlb_multihit_mchk, derat_dcc_ex4_tlb_err, derat_dcc_ex4_pt_fault,
      derat_dcc_ex4_tlb_inelig, ex4_dlock_excp_q, ex4_ilock_excp_q, ex4_derat_vf_int,
      derat_dcc_ex4_dsi, ex4_dsi_int, ex4_icswx_dsi, ex4_align_int, derat_dcc_ex4_lrat_miss
    )
    ex4_tlb_perr_mchk <= (derat_dcc_ex4_tlb_par_err & spr_xucr4_mmu_mchk)
    ex4_tlb_lru_perr_mchk <= (derat_dcc_ex4_lru_par_err & spr_xucr4_mmu_mchk)
    ex4_tlb_multihit_mchk <= (derat_dcc_ex4_tlb_multihit & spr_xucr4_mmu_mchk)
    ex5_derat_perr_mchk <= (ex5_derat_perr_flush_q & (spr_xucr4_mmu_mchk | spr_ccr2_notlb))
    ex5_dir_perr_mchk <= (dir_dcc_ex5_dir_perr_flush & spr_xucr0_mddp)
    ex5_dc_perr_mchk <= (dir_dcc_ex5_dc_perr_flush & spr_xucr0_mdcp)
    ex5_derat_multihit_mchk <= (ex5_derat_multihit_flush_q & (spr_xucr4_mmu_mchk | spr_ccr2_notlb))
    ex5_dir_multihit_mchk <= (dir_dcc_ex5_multihit_flush & spr_xucr4_mddmh)
    ex4_tlb_perr_flush <= derat_dcc_ex4_tlb_par_err
    ex4_tlb_lru_perr_flush <= derat_dcc_ex4_lru_par_err
    ex4_tlb_multihit_flush <= derat_dcc_ex4_tlb_multihit
    ex5_derat_perr_flush <= ex5_derat_perr_flush_q
    ex5_dir_perr_flush <= dir_dcc_ex5_dir_perr_flush
    ex5_dc_perr_flush <= dir_dcc_ex5_dc_perr_flush
    ex5_derat_multihit_flush <= ex5_derat_multihit_flush_q
    ex5_dir_multihit_flush <= dir_dcc_ex5_multihit_flush
    _ex4_exception_4 = mux((ex4_icswx_dsi == lit(1, width: 1)), lit(23, width: 6), mux((ex4_align_int == lit(1, width: 1)), lit(24, width: 6), lit(25, width: 6)))
    _ex4_exception_5 = mux((derat_dcc_ex4_dsi == lit(1, width: 1)), lit(21, width: 6), mux((ex4_dsi_int == lit(1, width: 1)), lit(22, width: 6), _ex4_exception_4))
    _ex4_exception_6 = mux((ex4_ilock_excp_q == lit(1, width: 1)), lit(19, width: 6), mux((ex4_derat_vf_int == lit(1, width: 1)), lit(20, width: 6), _ex4_exception_5))
    _ex4_exception_7 = mux((derat_dcc_ex4_tlb_inelig == lit(1, width: 1)), lit(17, width: 6), mux((ex4_dlock_excp_q == lit(1, width: 1)), lit(18, width: 6), _ex4_exception_6))
    _ex4_exception_8 = mux((derat_dcc_ex4_tlb_err == lit(1, width: 1)), lit(15, width: 6), mux((derat_dcc_ex4_pt_fault == lit(1, width: 1)), lit(16, width: 6), _ex4_exception_7))
    _ex4_exception_9 = mux((ex4_tlb_lru_perr_mchk == lit(1, width: 1)), lit(13, width: 6), mux((ex4_tlb_multihit_mchk == lit(1, width: 1)), lit(14, width: 6), _ex4_exception_8))
    _ex4_exception_10 = mux((lit(0, width: 1) == lit(1, width: 1)), lit(11, width: 6), mux((ex4_tlb_perr_mchk == lit(1, width: 1)), lit(12, width: 6), _ex4_exception_9))
    _ex4_exception_11 = mux((lit(0, width: 1) == lit(1, width: 1)), lit(9, width: 6), mux((lit(0, width: 1) == lit(1, width: 1)), lit(10, width: 6), _ex4_exception_10))
    _ex4_exception_12 = mux((lit(0, width: 1) == lit(1, width: 1)), lit(7, width: 6), mux((lit(0, width: 1) == lit(1, width: 1)), lit(8, width: 6), _ex4_exception_11))
    _ex4_exception_13 = mux((ex4_ucode_dis_prog_q == lit(1, width: 1)), lit(5, width: 6), mux((ex4_hypv_prog_q == lit(1, width: 1)), lit(6, width: 6), _ex4_exception_12))
    _ex4_exception_14 = mux((ex4_axu_ap_unavail_q == lit(1, width: 1)), lit(3, width: 6), mux((ex4_axu_spv_unavail_q == lit(1, width: 1)), lit(4, width: 6), _ex4_exception_13))
    _ex4_exception_15 = mux((ex4_priv_prog_q == lit(1, width: 1)), lit(1, width: 6), mux((ex4_axu_fp_unavail_q == lit(1, width: 1)), lit(2, width: 6), _ex4_exception_14))
    ex4_exception <= mux((ex4_illeg_prog_q == lit(1, width: 1)), lit(0, width: 6), _ex4_exception_15)
    ex5_excp_pri <= cat(
      ex5_derat_perr_mchk, ex5_dir_perr_mchk, ex5_dc_perr_mchk, ex5_derat_multihit_mchk,
      ex5_dir_multihit_mchk
    )
    _ex5_mid_pri_excp_16 = mux((ex5_excp_pri[2] == lit(1, width: 1)), lit(9, width: 6), mux((ex5_excp_pri[1] == lit(1, width: 1)), lit(10, width: 6), lit(11, width: 6)))
    ex5_mid_pri_excp <= mux((ex5_excp_pri[4] == lit(1, width: 1)), lit(7, width: 6), mux((ex5_excp_pri[3] == lit(1, width: 1)), lit(8, width: 6), _ex5_mid_pri_excp_16))
    ex5_sel_mid_pri_excp <= (ex5_flush_req_int & (~ex5_high_pri_excp_q))
    _ex4_non_cp_next_excp_17 = cat(
      ex4_illeg_prog_q, ex4_priv_prog_q, ex4_axu_fp_unavail_q, ex4_axu_ap_unavail_q,
      ex4_axu_spv_unavail_q, ex4_ucode_dis_prog_q, ex4_hypv_prog_q, lit(0, width: 1),
      lit(0, width: 1), lit(0, width: 1), lit(0, width: 1), lit(0, width: 1)
    )
    ex4_non_cp_next_excp <= reduce_or(_ex4_non_cp_next_excp_17)
    ex5_high_pri_excp_d <= (ex4_non_cp_next_excp & (~ex4_cp_flush_val))
    ex5_low_pri_excp_d <= (ex4_cp_next_excp & (~ex4_cp_flush_val))
    _ex4_cp_next_excp_18 = cat(
      ex4_tlb_perr_mchk, ex4_tlb_lru_perr_mchk, ex4_tlb_multihit_mchk, derat_dcc_ex4_tlb_err,
      derat_dcc_ex4_pt_fault, derat_dcc_ex4_tlb_inelig, ex4_dlock_excp_q, ex4_ilock_excp_q,
      ex4_derat_vf_int, derat_dcc_ex4_dsi, ex4_dsi_int, ex4_icswx_dsi, ex4_align_int,
      derat_dcc_ex4_lrat_miss
    )
    ex4_cp_next_excp <= ((reduce_or(_ex4_cp_next_excp_18) & ex4_wNComp_rcvd) & (~ex4_restart_val))
    ex4_cp_next_excp_det <= (reduce_or(_ex4_cp_next_excp_18) & (~ex4_restart_val))
    ex4_cp_next_excp_rpt <= ex4_cp_next_excp
    ex4_wNComp_excp <= (ex4_cp_next_excp_det & (~(ex4_cp_flush_val | ex4_non_cp_next_excp)))
    ex4_sfx_excpt_det <= ex4_sfx_excpt_det_q
    ex5_flush_req <= (ex5_flush_req_int | ex5_high_pri_excp_q)
    ex5_exception_d <= ex4_exception
    ex5_wNComp_rcvd_d <= ex4_wNComp_rcvd
    _ex5_wncomp_excp_19 = ((((ex5_wNComp_rcvd_q & ex5_local_flush) | dir_dcc_ex5_dir_perr_det) | dir_dcc_ex5_dc_perr_det) | dir_dcc_ex5_multihit_det)
    _ex5_wncomp_excp_20 = (((_ex5_wncomp_excp_19 | ex5_derat_multihit_det_q) | ex5_derat_perr_det_q) | dir_dcc_stq4_dir_perr_det)
    ex5_wNComp_excp <= (_ex5_wncomp_excp_20 | dir_dcc_stq4_multihit_det)
    ex6_wNComp_excp_d <= ex5_wNComp_excp
    ex4_wNComp_excp_restart <= (ex5_wNComp_excp | ex6_wNComp_excp_q)
    ex5_exception_int <= mux((~ex5_sel_mid_pri_excp), ex5_exception_q, ex5_mid_pri_excp)
    ex5_dear_val_d <= (ex4_thrd_id & ex4_cp_next_excp_rpt.replicate(1))
    ex5_flush2ucode <= (ex5_flush_2ucode_q & (~(ex5_flush_req_int | ex5_high_pri_excp_q)))
    ex5_n_flush <= (ex5_local_flush_q | ex5_flush_req_int)
    ex5_np1_flush <= lit(0, width: 1)
    ex5_exception_val <= (((ex5_high_pri_excp_q | ex5_flush_req_mchk) | (ex5_tlb_mchk_req_q & (~ex5_flush_req_int))) | (ex5_low_pri_excp_q & (~(ex5_flush_req_int | ex5_tlb_flush_req_q))))
    ex5_exception <= ex5_exception_int
    ex5_dear_val <= ex5_dear_val_q
    ex5_blk_tlb_req <= (ex5_high_pri_excp_q | ex5_flush_req_int)
    fgen_ex4_stg_flush <= (((ex4_cp_flush_val | ex4_n_flush_req) | ex4_non_cp_next_excp) | ex4_cp_next_excp_det)
    fgen_ex5_stg_flush <= (((ex5_cp_flush_val | ex5_local_flush) | ex5_restart_val) | ex5_dac_int_det_q)
    _ex5_flush_pfetch_21 = (((dir_dcc_ex5_dir_perr_det | dir_dcc_ex5_dc_perr_det) | dir_dcc_ex5_multihit_det) | ex5_derat_multihit_det_q)
    ex5_flush_pfetch <= (((_ex5_flush_pfetch_21 | ex5_derat_perr_det_q) | dir_dcc_stq4_dir_perr_det) | dir_dcc_stq4_multihit_det)
    fgen_ex4_cp_flush <= ex4_cp_flush_val
    fgen_ex5_cp_flush <= ex5_cp_flush_val
    perv_fir_rpt_d <= cat(
      derat_fir_par_err, dir_dcc_ex5_dir_perr_det, dir_dcc_ex5_dc_perr_det, derat_fir_multihit,
      dir_dcc_ex5_multihit_det, dir_dcc_stq4_dir_perr_det, dir_dcc_stq4_multihit_det
    )
    lq_pc_err_derat_parity <= perv_fir_rpt[6]
    lq_pc_err_dir_ldp_parity <= perv_fir_rpt[5]
    lq_pc_err_dcache_parity <= perv_fir_rpt[4]
    lq_pc_err_derat_multihit <= perv_fir_rpt[3]
    lq_pc_err_dir_ldp_multihit <= perv_fir_rpt[2]
    lq_pc_err_dir_stp_parity <= perv_fir_rpt[1]
    lq_pc_err_dir_stp_multihit <= perv_fir_rpt[0]
    ex5_misalign_flush <= ex5_misalign_flush_q
    _siv_22 = cat(
      ex4_prealign_int_reg_scout, ex4_flush_2ucode_reg_scout, ex5_flush_2ucode_reg_scout,
      ex4_ucode_dis_prog_reg_scout, ex4_is_dcbz_reg_scout, ex5_misalign_flush_reg_scout,
      ex4_axu_ap_unavail_reg_scout, ex4_axu_fp_unavail_reg_scout, ex4_axu_spv_unavail_reg_scout,
      ex5_local_flush_reg_scout, ex5_tlb_flush_req_reg_scout, ex5_tlb_mchk_req_reg_scout,
      ex5_low_pri_excp_reg_scout, ex5_high_pri_excp_reg_scout, ex5_exception_reg_scout,
      ex5_dear_val_reg_scout, ex5_derat_multihit_flush_reg_scout, ex5_derat_multihit_det_reg_scout,
      ex5_derat_perr_flush_reg_scout, ex5_derat_perr_det_reg_scout, ex2_sfx_excpt_det_reg_scout,
      ex3_sfx_excpt_det_reg_scout, ex4_sfx_excpt_det_reg_scout, ex2_priv_prog_reg_scout,
      ex3_priv_prog_reg_scout, ex4_priv_prog_reg_scout, ex2_hypv_prog_reg_scout,
      ex3_hypv_prog_reg_scout, ex4_hypv_prog_reg_scout, ex2_illeg_prog_reg_scout,
      ex3_illeg_prog_reg_scout, ex4_illeg_prog_reg_scout, ex2_dlock_excp_reg_scout,
      ex3_dlock_excp_reg_scout, ex4_dlock_excp_reg_scout, ex2_ilock_excp_reg_scout,
      ex3_ilock_excp_reg_scout, ex4_ilock_excp_reg_scout, ex2_ehpriv_excp_reg_scout,
      ex3_ehpriv_excp_reg_scout, ex4_cache_acc_reg_scout, ex4_ucode_val_reg_scout,
      ex4_ucode_cnt_reg_scout, ex5_wNComp_rcvd_reg_scout, ex6_wNComp_excp_reg_scout,
      ex5_dac_int_det_reg_scout, perv_fir_rpt_reg_scout, ucode_cnt_val_reg_scout,
      ucode_cnt_2ucode_reg_scout, ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_scout
    )
    siv <= cat(_siv_22, scan_in)
    scan_out <= ex4_valid_resv_reg_scout
    ex4_valid_resv_reg_scin <= ex4_prealign_int_reg_scout
    ex4_prealign_int_reg_scin <= ex4_flush_2ucode_reg_scout
    ex4_flush_2ucode_reg_scin <= ex5_flush_2ucode_reg_scout
    ex5_flush_2ucode_reg_scin <= ex4_ucode_dis_prog_reg_scout
    ex4_ucode_dis_prog_reg_scin <= ex4_is_dcbz_reg_scout
    ex4_is_dcbz_reg_scin <= ex5_misalign_flush_reg_scout
    ex5_misalign_flush_reg_scin <= ex4_axu_ap_unavail_reg_scout
    ex4_axu_ap_unavail_reg_scin <= ex4_axu_fp_unavail_reg_scout
    ex4_axu_fp_unavail_reg_scin <= ex4_axu_spv_unavail_reg_scout
    ex4_axu_spv_unavail_reg_scin <= ex5_local_flush_reg_scout
    ex5_local_flush_reg_scin <= ex5_tlb_flush_req_reg_scout
    ex5_tlb_flush_req_reg_scin <= ex5_tlb_mchk_req_reg_scout
    ex5_tlb_mchk_req_reg_scin <= ex5_low_pri_excp_reg_scout
    ex5_low_pri_excp_reg_scin <= ex5_high_pri_excp_reg_scout
    ex5_high_pri_excp_reg_scin <= ex5_exception_reg_scout[5]
    ex5_exception_reg_scin <= cat(ex5_exception_reg_scout[4..0], ex5_dear_val_reg_scout)
    ex5_dear_val_reg_scin <= ex5_derat_multihit_flush_reg_scout
    ex5_derat_multihit_flush_reg_scin <= ex5_derat_multihit_det_reg_scout
    ex5_derat_multihit_det_reg_scin <= ex5_derat_perr_flush_reg_scout
    ex5_derat_perr_flush_reg_scin <= ex5_derat_perr_det_reg_scout
    ex5_derat_perr_det_reg_scin <= ex2_sfx_excpt_det_reg_scout
    ex2_sfx_excpt_det_reg_scin <= ex3_sfx_excpt_det_reg_scout
    ex3_sfx_excpt_det_reg_scin <= ex4_sfx_excpt_det_reg_scout
    ex4_sfx_excpt_det_reg_scin <= ex2_priv_prog_reg_scout
    ex2_priv_prog_reg_scin <= ex3_priv_prog_reg_scout
    ex3_priv_prog_reg_scin <= ex4_priv_prog_reg_scout
    ex4_priv_prog_reg_scin <= ex2_hypv_prog_reg_scout
    ex2_hypv_prog_reg_scin <= ex3_hypv_prog_reg_scout
    ex3_hypv_prog_reg_scin <= ex4_hypv_prog_reg_scout
    ex4_hypv_prog_reg_scin <= ex2_illeg_prog_reg_scout
    ex2_illeg_prog_reg_scin <= ex3_illeg_prog_reg_scout
    ex3_illeg_prog_reg_scin <= ex4_illeg_prog_reg_scout
    ex4_illeg_prog_reg_scin <= ex2_dlock_excp_reg_scout
    ex2_dlock_excp_reg_scin <= ex3_dlock_excp_reg_scout
    ex3_dlock_excp_reg_scin <= ex4_dlock_excp_reg_scout
    ex4_dlock_excp_reg_scin <= ex2_ilock_excp_reg_scout
    ex2_ilock_excp_reg_scin <= ex3_ilock_excp_reg_scout
    ex3_ilock_excp_reg_scin <= ex4_ilock_excp_reg_scout
    ex4_ilock_excp_reg_scin <= ex2_ehpriv_excp_reg_scout
    ex2_ehpriv_excp_reg_scin <= ex3_ehpriv_excp_reg_scout
    ex3_ehpriv_excp_reg_scin <= ex4_cache_acc_reg_scout
    ex4_cache_acc_reg_scin <= ex4_ucode_val_reg_scout
    ex4_ucode_val_reg_scin <= ex4_ucode_cnt_reg_scout[2]
    ex4_ucode_cnt_reg_scin <= cat(ex4_ucode_cnt_reg_scout[1..0], ex5_wNComp_rcvd_reg_scout)
    ex5_wNComp_rcvd_reg_scin <= ex6_wNComp_excp_reg_scout
    ex6_wNComp_excp_reg_scin <= ex5_dac_int_det_reg_scout
    ex5_dac_int_det_reg_scin <= perv_fir_rpt_reg_scout[6]
    perv_fir_rpt_reg_scin <= cat(perv_fir_rpt_reg_scout[5..0], ucode_cnt_val_reg_scout[7])
    ucode_cnt_val_reg_scin <= cat(ucode_cnt_val_reg_scout[6..0], ucode_cnt_2ucode_reg_scout[7])
    ucode_cnt_2ucode_reg_scin <= cat(
      ucode_cnt_2ucode_reg_scout[6..0],
      ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_scout[8]
    )
    ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_act <= ex4_ucode_cnt_set_7_7
    ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_scin <= cat(
      ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_scout[7..0],
      ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_scout[8]
    )
    ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_din <= ex4_mem_attr
    ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_act <= ex4_ucode_cnt_set_6_6
    ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_scin <= cat(
      ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_scout[7..0],
      ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_scout[8]
    )
    ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_din <= ex4_mem_attr
    ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_act <= ex4_ucode_cnt_set_5_5
    ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_scin <= cat(
      ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_scout[7..0],
      ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_scout[8]
    )
    ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_din <= ex4_mem_attr
    ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_act <= ex4_ucode_cnt_set_4_4
    ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_scin <= cat(
      ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_scout[7..0],
      ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_scout[8]
    )
    ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_din <= ex4_mem_attr
    ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_act <= ex4_ucode_cnt_set_3_3
    ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_scin <= cat(
      ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_scout[7..0],
      ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_scout[8]
    )
    ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_din <= ex4_mem_attr
    ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_act <= ex4_ucode_cnt_set_2_2
    ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_scin <= cat(
      ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_scout[7..0],
      ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_scout[8]
    )
    ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_din <= ex4_mem_attr
    ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_act <= ex4_ucode_cnt_set_1_1
    ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_scin <= cat(
      ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_scout[7..0],
      ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_scout[8]
    )
    ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_din <= ex4_mem_attr
    ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_act <= ex4_ucode_cnt_set_0_0
    ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_scin <= cat(ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_scout[7..0], scan_in)
    ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_din <= ex4_mem_attr
    ex0_i0_ucode_cnt_entry_0_0 <= (memAttrQ_memAttrQ_7_ucodeEntryDummy == ex0_i0_tid_ucode_cnt)
    ex0_i0_ucode_cnt_entry_1_1 <= (memAttrQ_memAttrQ_6_ucodeEntryDummy == ex0_i0_tid_ucode_cnt)
    ex0_i0_ucode_cnt_entry_2_2 <= (memAttrQ_memAttrQ_5_ucodeEntryDummy == ex0_i0_tid_ucode_cnt)
    ex0_i0_ucode_cnt_entry_3_3 <= (memAttrQ_memAttrQ_4_ucodeEntryDummy == ex0_i0_tid_ucode_cnt)
    ex0_i0_ucode_cnt_entry_4_4 <= (memAttrQ_memAttrQ_3_ucodeEntryDummy == ex0_i0_tid_ucode_cnt)
    ex0_i0_ucode_cnt_entry_5_5 <= (memAttrQ_memAttrQ_2_ucodeEntryDummy == ex0_i0_tid_ucode_cnt)
    ex0_i0_ucode_cnt_entry_6_6 <= (memAttrQ_memAttrQ_1_ucodeEntryDummy == ex0_i0_tid_ucode_cnt)
    ex0_i0_ucode_cnt_entry_7_7 <= (memAttrQ_memAttrQ_0_ucodeEntryDummy == ex0_i0_tid_ucode_cnt)
    ex0_i0_ucode_cnt_entry <= cat(
      ex0_i0_ucode_cnt_entry_7_7, ex0_i0_ucode_cnt_entry_6_6, ex0_i0_ucode_cnt_entry_5_5,
      ex0_i0_ucode_cnt_entry_4_4, ex0_i0_ucode_cnt_entry_3_3, ex0_i0_ucode_cnt_entry_2_2,
      ex0_i0_ucode_cnt_entry_1_1, ex0_i0_ucode_cnt_entry_0_0
    )
    ex0_i0_ucode_cnt_start_0_0 <= ((ex0_i0_ucode_cnt_entry_0_0 & reduce_or(ex0_i0_vld)) & ex0_i0_ucode_preissue)
    ex0_i0_ucode_cnt_start_1_1 <= ((ex0_i0_ucode_cnt_entry_1_1 & reduce_or(ex0_i0_vld)) & ex0_i0_ucode_preissue)
    ex0_i0_ucode_cnt_start_2_2 <= ((ex0_i0_ucode_cnt_entry_2_2 & reduce_or(ex0_i0_vld)) & ex0_i0_ucode_preissue)
    ex0_i0_ucode_cnt_start_3_3 <= ((ex0_i0_ucode_cnt_entry_3_3 & reduce_or(ex0_i0_vld)) & ex0_i0_ucode_preissue)
    ex0_i0_ucode_cnt_start_4_4 <= ((ex0_i0_ucode_cnt_entry_4_4 & reduce_or(ex0_i0_vld)) & ex0_i0_ucode_preissue)
    ex0_i0_ucode_cnt_start_5_5 <= ((ex0_i0_ucode_cnt_entry_5_5 & reduce_or(ex0_i0_vld)) & ex0_i0_ucode_preissue)
    ex0_i0_ucode_cnt_start_6_6 <= ((ex0_i0_ucode_cnt_entry_6_6 & reduce_or(ex0_i0_vld)) & ex0_i0_ucode_preissue)
    ex0_i0_ucode_cnt_start_7_7 <= ((ex0_i0_ucode_cnt_entry_7_7 & reduce_or(ex0_i0_vld)) & ex0_i0_ucode_preissue)
    ex0_i0_ucode_cnt_start <= cat(
      ex0_i0_ucode_cnt_start_7_7, ex0_i0_ucode_cnt_start_6_6, ex0_i0_ucode_cnt_start_5_5,
      ex0_i0_ucode_cnt_start_4_4, ex0_i0_ucode_cnt_start_3_3, ex0_i0_ucode_cnt_start_2_2,
      ex0_i0_ucode_cnt_start_1_1, ex0_i0_ucode_cnt_start_0_0
    )
    ex0_i1_ucode_cnt_entry_0_0 <= (memAttrQ_memAttrQ_7_ucodeEntryDummy == ex0_i1_tid_ucode_cnt)
    ex0_i1_ucode_cnt_entry_1_1 <= (memAttrQ_memAttrQ_6_ucodeEntryDummy == ex0_i1_tid_ucode_cnt)
    ex0_i1_ucode_cnt_entry_2_2 <= (memAttrQ_memAttrQ_5_ucodeEntryDummy == ex0_i1_tid_ucode_cnt)
    ex0_i1_ucode_cnt_entry_3_3 <= (memAttrQ_memAttrQ_4_ucodeEntryDummy == ex0_i1_tid_ucode_cnt)
    ex0_i1_ucode_cnt_entry_4_4 <= (memAttrQ_memAttrQ_3_ucodeEntryDummy == ex0_i1_tid_ucode_cnt)
    ex0_i1_ucode_cnt_entry_5_5 <= (memAttrQ_memAttrQ_2_ucodeEntryDummy == ex0_i1_tid_ucode_cnt)
    ex0_i1_ucode_cnt_entry_6_6 <= (memAttrQ_memAttrQ_1_ucodeEntryDummy == ex0_i1_tid_ucode_cnt)
    ex0_i1_ucode_cnt_entry_7_7 <= (memAttrQ_memAttrQ_0_ucodeEntryDummy == ex0_i1_tid_ucode_cnt)
    ex0_i1_ucode_cnt_entry <= cat(
      ex0_i1_ucode_cnt_entry_7_7, ex0_i1_ucode_cnt_entry_6_6, ex0_i1_ucode_cnt_entry_5_5,
      ex0_i1_ucode_cnt_entry_4_4, ex0_i1_ucode_cnt_entry_3_3, ex0_i1_ucode_cnt_entry_2_2,
      ex0_i1_ucode_cnt_entry_1_1, ex0_i1_ucode_cnt_entry_0_0
    )
    ex0_i1_ucode_cnt_start_0_0 <= ((ex0_i1_ucode_cnt_entry_0_0 & reduce_or(ex0_i1_vld)) & ex0_i1_ucode_preissue)
    ex0_i1_ucode_cnt_start_1_1 <= ((ex0_i1_ucode_cnt_entry_1_1 & reduce_or(ex0_i1_vld)) & ex0_i1_ucode_preissue)
    ex0_i1_ucode_cnt_start_2_2 <= ((ex0_i1_ucode_cnt_entry_2_2 & reduce_or(ex0_i1_vld)) & ex0_i1_ucode_preissue)
    ex0_i1_ucode_cnt_start_3_3 <= ((ex0_i1_ucode_cnt_entry_3_3 & reduce_or(ex0_i1_vld)) & ex0_i1_ucode_preissue)
    ex0_i1_ucode_cnt_start_4_4 <= ((ex0_i1_ucode_cnt_entry_4_4 & reduce_or(ex0_i1_vld)) & ex0_i1_ucode_preissue)
    ex0_i1_ucode_cnt_start_5_5 <= ((ex0_i1_ucode_cnt_entry_5_5 & reduce_or(ex0_i1_vld)) & ex0_i1_ucode_preissue)
    ex0_i1_ucode_cnt_start_6_6 <= ((ex0_i1_ucode_cnt_entry_6_6 & reduce_or(ex0_i1_vld)) & ex0_i1_ucode_preissue)
    ex0_i1_ucode_cnt_start_7_7 <= ((ex0_i1_ucode_cnt_entry_7_7 & reduce_or(ex0_i1_vld)) & ex0_i1_ucode_preissue)
    ex0_i1_ucode_cnt_start <= cat(
      ex0_i1_ucode_cnt_start_7_7, ex0_i1_ucode_cnt_start_6_6, ex0_i1_ucode_cnt_start_5_5,
      ex0_i1_ucode_cnt_start_4_4, ex0_i1_ucode_cnt_start_3_3, ex0_i1_ucode_cnt_start_2_2,
      ex0_i1_ucode_cnt_start_1_1, ex0_i1_ucode_cnt_start_0_0
    )
    ex0_ucode_cnt_rst_0_0 <= (ex0_i0_ucode_cnt_start_0_0 | ex0_i1_ucode_cnt_start_0_0)
    ex0_ucode_cnt_rst_1_1 <= (ex0_i0_ucode_cnt_start_1_1 | ex0_i1_ucode_cnt_start_1_1)
    ex0_ucode_cnt_rst_2_2 <= (ex0_i0_ucode_cnt_start_2_2 | ex0_i1_ucode_cnt_start_2_2)
    ex0_ucode_cnt_rst_3_3 <= (ex0_i0_ucode_cnt_start_3_3 | ex0_i1_ucode_cnt_start_3_3)
    ex0_ucode_cnt_rst_4_4 <= (ex0_i0_ucode_cnt_start_4_4 | ex0_i1_ucode_cnt_start_4_4)
    ex0_ucode_cnt_rst_5_5 <= (ex0_i0_ucode_cnt_start_5_5 | ex0_i1_ucode_cnt_start_5_5)
    ex0_ucode_cnt_rst_6_6 <= (ex0_i0_ucode_cnt_start_6_6 | ex0_i1_ucode_cnt_start_6_6)
    ex0_ucode_cnt_rst_7_7 <= (ex0_i0_ucode_cnt_start_7_7 | ex0_i1_ucode_cnt_start_7_7)
    ex0_ucode_cnt_rst <= cat(
      ex0_ucode_cnt_rst_7_7, ex0_ucode_cnt_rst_6_6, ex0_ucode_cnt_rst_5_5, ex0_ucode_cnt_rst_4_4,
      ex0_ucode_cnt_rst_3_3, ex0_ucode_cnt_rst_2_2, ex0_ucode_cnt_rst_1_1, ex0_ucode_cnt_rst_0_0
    )
    ex3_ucode_cnt_entry_0_0 <= (memAttrQ_memAttrQ_7_ucodeEntryDummy == ex3_tid_ucode_cnt)
    ex3_ucode_cnt_entry_1_1 <= (memAttrQ_memAttrQ_6_ucodeEntryDummy == ex3_tid_ucode_cnt)
    ex3_ucode_cnt_entry_2_2 <= (memAttrQ_memAttrQ_5_ucodeEntryDummy == ex3_tid_ucode_cnt)
    ex3_ucode_cnt_entry_3_3 <= (memAttrQ_memAttrQ_4_ucodeEntryDummy == ex3_tid_ucode_cnt)
    ex3_ucode_cnt_entry_4_4 <= (memAttrQ_memAttrQ_3_ucodeEntryDummy == ex3_tid_ucode_cnt)
    ex3_ucode_cnt_entry_5_5 <= (memAttrQ_memAttrQ_2_ucodeEntryDummy == ex3_tid_ucode_cnt)
    ex3_ucode_cnt_entry_6_6 <= (memAttrQ_memAttrQ_1_ucodeEntryDummy == ex3_tid_ucode_cnt)
    ex3_ucode_cnt_entry_7_7 <= (memAttrQ_memAttrQ_0_ucodeEntryDummy == ex3_tid_ucode_cnt)
    ex3_ucode_cnt_entry <= cat(
      ex3_ucode_cnt_entry_7_7, ex3_ucode_cnt_entry_6_6, ex3_ucode_cnt_entry_5_5,
      ex3_ucode_cnt_entry_4_4, ex3_ucode_cnt_entry_3_3, ex3_ucode_cnt_entry_2_2,
      ex3_ucode_cnt_entry_1_1, ex3_ucode_cnt_entry_0_0
    )
    ex4_ucode_cnt_entry_0_0 <= (memAttrQ_memAttrQ_7_ucodeEntryDummy == ex4_tid_ucode_cnt)
    ex4_ucode_cnt_entry_1_1 <= (memAttrQ_memAttrQ_6_ucodeEntryDummy == ex4_tid_ucode_cnt)
    ex4_ucode_cnt_entry_2_2 <= (memAttrQ_memAttrQ_5_ucodeEntryDummy == ex4_tid_ucode_cnt)
    ex4_ucode_cnt_entry_3_3 <= (memAttrQ_memAttrQ_4_ucodeEntryDummy == ex4_tid_ucode_cnt)
    ex4_ucode_cnt_entry_4_4 <= (memAttrQ_memAttrQ_3_ucodeEntryDummy == ex4_tid_ucode_cnt)
    ex4_ucode_cnt_entry_5_5 <= (memAttrQ_memAttrQ_2_ucodeEntryDummy == ex4_tid_ucode_cnt)
    ex4_ucode_cnt_entry_6_6 <= (memAttrQ_memAttrQ_1_ucodeEntryDummy == ex4_tid_ucode_cnt)
    ex4_ucode_cnt_entry_7_7 <= (memAttrQ_memAttrQ_0_ucodeEntryDummy == ex4_tid_ucode_cnt)
    ex4_ucode_cnt_entry <= cat(
      ex4_ucode_cnt_entry_7_7, ex4_ucode_cnt_entry_6_6, ex4_ucode_cnt_entry_5_5,
      ex4_ucode_cnt_entry_4_4, ex4_ucode_cnt_entry_3_3, ex4_ucode_cnt_entry_2_2,
      ex4_ucode_cnt_entry_1_1, ex4_ucode_cnt_entry_0_0
    )
    ex4_ucode_cnt_set_0_0 <= ((ex4_ucode_cnt_entry_0_0 & ex4_ucode_val_q) & (~(((ucode_cnt_val_q[0] | derat_dcc_ex4_restart) | derat_dcc_ex4_miss) | ex4_strg_gate)))
    ex4_ucode_cnt_set_1_1 <= ((ex4_ucode_cnt_entry_1_1 & ex4_ucode_val_q) & (~(((ucode_cnt_val_q[1] | derat_dcc_ex4_restart) | derat_dcc_ex4_miss) | ex4_strg_gate)))
    ex4_ucode_cnt_set_2_2 <= ((ex4_ucode_cnt_entry_2_2 & ex4_ucode_val_q) & (~(((ucode_cnt_val_q[2] | derat_dcc_ex4_restart) | derat_dcc_ex4_miss) | ex4_strg_gate)))
    ex4_ucode_cnt_set_3_3 <= ((ex4_ucode_cnt_entry_3_3 & ex4_ucode_val_q) & (~(((ucode_cnt_val_q[3] | derat_dcc_ex4_restart) | derat_dcc_ex4_miss) | ex4_strg_gate)))
    ex4_ucode_cnt_set_4_4 <= ((ex4_ucode_cnt_entry_4_4 & ex4_ucode_val_q) & (~(((ucode_cnt_val_q[4] | derat_dcc_ex4_restart) | derat_dcc_ex4_miss) | ex4_strg_gate)))
    ex4_ucode_cnt_set_5_5 <= ((ex4_ucode_cnt_entry_5_5 & ex4_ucode_val_q) & (~(((ucode_cnt_val_q[5] | derat_dcc_ex4_restart) | derat_dcc_ex4_miss) | ex4_strg_gate)))
    ex4_ucode_cnt_set_6_6 <= ((ex4_ucode_cnt_entry_6_6 & ex4_ucode_val_q) & (~(((ucode_cnt_val_q[6] | derat_dcc_ex4_restart) | derat_dcc_ex4_miss) | ex4_strg_gate)))
    ex4_ucode_cnt_set_7_7 <= ((ex4_ucode_cnt_entry_7_7 & ex4_ucode_val_q) & (~(((ucode_cnt_val_q[7] | derat_dcc_ex4_restart) | derat_dcc_ex4_miss) | ex4_strg_gate)))
    ex4_ucode_cnt_set <= cat(
      ex4_ucode_cnt_set_7_7, ex4_ucode_cnt_set_6_6, ex4_ucode_cnt_set_5_5, ex4_ucode_cnt_set_4_4,
      ex4_ucode_cnt_set_3_3, ex4_ucode_cnt_set_2_2, ex4_ucode_cnt_set_1_1, ex4_ucode_cnt_set_0_0
    )
    ucode_cnt_ctrl_1_0 <= cat(ex0_ucode_cnt_rst_0_0, ex4_ucode_cnt_set_0_0)
    ucode_cnt_ctrl_3_2 <= cat(ex0_ucode_cnt_rst_1_1, ex4_ucode_cnt_set_1_1)
    ucode_cnt_ctrl_5_4 <= cat(ex0_ucode_cnt_rst_2_2, ex4_ucode_cnt_set_2_2)
    ucode_cnt_ctrl_7_6 <= cat(ex0_ucode_cnt_rst_3_3, ex4_ucode_cnt_set_3_3)
    ucode_cnt_ctrl_9_8 <= cat(ex0_ucode_cnt_rst_4_4, ex4_ucode_cnt_set_4_4)
    ucode_cnt_ctrl_11_10 <= cat(ex0_ucode_cnt_rst_5_5, ex4_ucode_cnt_set_5_5)
    ucode_cnt_ctrl_13_12 <= cat(ex0_ucode_cnt_rst_6_6, ex4_ucode_cnt_set_6_6)
    ucode_cnt_ctrl_15_14 <= cat(ex0_ucode_cnt_rst_7_7, ex4_ucode_cnt_set_7_7)
    ucode_cnt_ctrl <= cat(
      ucode_cnt_ctrl_15_14, ucode_cnt_ctrl_13_12, ucode_cnt_ctrl_11_10, ucode_cnt_ctrl_9_8,
      ucode_cnt_ctrl_7_6, ucode_cnt_ctrl_5_4, ucode_cnt_ctrl_3_2, ucode_cnt_ctrl_1_0
    )
    ucode_cnt_val_d_0_0 <= mux((ucode_cnt_ctrl_1_0 == lit(0, width: 2)), ucode_cnt_val_q[0], (ucode_cnt_ctrl_1_0 == lit(1, width: 2)))
    ucode_cnt_val_d_1_1 <= mux((ucode_cnt_ctrl_3_2 == lit(0, width: 2)), ucode_cnt_val_q[1], (ucode_cnt_ctrl_3_2 == lit(1, width: 2)))
    ucode_cnt_val_d_2_2 <= mux((ucode_cnt_ctrl_5_4 == lit(0, width: 2)), ucode_cnt_val_q[2], (ucode_cnt_ctrl_5_4 == lit(1, width: 2)))
    ucode_cnt_val_d_3_3 <= mux((ucode_cnt_ctrl_7_6 == lit(0, width: 2)), ucode_cnt_val_q[3], (ucode_cnt_ctrl_7_6 == lit(1, width: 2)))
    ucode_cnt_val_d_4_4 <= mux((ucode_cnt_ctrl_9_8 == lit(0, width: 2)), ucode_cnt_val_q[4], (ucode_cnt_ctrl_9_8 == lit(1, width: 2)))
    ucode_cnt_val_d_5_5 <= mux((ucode_cnt_ctrl_11_10 == lit(0, width: 2)), ucode_cnt_val_q[5], (ucode_cnt_ctrl_11_10 == lit(1, width: 2)))
    ucode_cnt_val_d_6_6 <= mux((ucode_cnt_ctrl_13_12 == lit(0, width: 2)), ucode_cnt_val_q[6], (ucode_cnt_ctrl_13_12 == lit(1, width: 2)))
    ucode_cnt_val_d_7_7 <= mux((ucode_cnt_ctrl_15_14 == lit(0, width: 2)), ucode_cnt_val_q[7], (ucode_cnt_ctrl_15_14 == lit(1, width: 2)))
    ucode_cnt_val_d <= cat(
      ucode_cnt_val_d_7_7, ucode_cnt_val_d_6_6, ucode_cnt_val_d_5_5, ucode_cnt_val_d_4_4,
      ucode_cnt_val_d_3_3, ucode_cnt_val_d_2_2, ucode_cnt_val_d_1_1, ucode_cnt_val_d_0_0
    )
    ucode_cnt_2ucode_ctrl_1_0 <= cat(ex0_i0_ucode_cnt_start_0_0, ex0_i1_ucode_cnt_start_0_0)
    ucode_cnt_2ucode_ctrl_3_2 <= cat(ex0_i0_ucode_cnt_start_1_1, ex0_i1_ucode_cnt_start_1_1)
    ucode_cnt_2ucode_ctrl_5_4 <= cat(ex0_i0_ucode_cnt_start_2_2, ex0_i1_ucode_cnt_start_2_2)
    ucode_cnt_2ucode_ctrl_7_6 <= cat(ex0_i0_ucode_cnt_start_3_3, ex0_i1_ucode_cnt_start_3_3)
    ucode_cnt_2ucode_ctrl_9_8 <= cat(ex0_i0_ucode_cnt_start_4_4, ex0_i1_ucode_cnt_start_4_4)
    ucode_cnt_2ucode_ctrl_11_10 <= cat(ex0_i0_ucode_cnt_start_5_5, ex0_i1_ucode_cnt_start_5_5)
    ucode_cnt_2ucode_ctrl_13_12 <= cat(ex0_i0_ucode_cnt_start_6_6, ex0_i1_ucode_cnt_start_6_6)
    ucode_cnt_2ucode_ctrl_15_14 <= cat(ex0_i0_ucode_cnt_start_7_7, ex0_i1_ucode_cnt_start_7_7)
    ucode_cnt_2ucode_ctrl <= cat(
      ucode_cnt_2ucode_ctrl_15_14, ucode_cnt_2ucode_ctrl_13_12, ucode_cnt_2ucode_ctrl_11_10,
      ucode_cnt_2ucode_ctrl_9_8, ucode_cnt_2ucode_ctrl_7_6, ucode_cnt_2ucode_ctrl_5_4,
      ucode_cnt_2ucode_ctrl_3_2, ucode_cnt_2ucode_ctrl_1_0
    )
    ucode_cnt_2ucode_d_0_0 <= case_expr(ucode_cnt_2ucode_ctrl_1_0, {
      2 => ex0_i0_2ucode,
      1 => ex0_i1_2ucode
    }, default: ucode_cnt_2ucode_q[0], width: 1)
    ucode_cnt_2ucode_d_1_1 <= case_expr(ucode_cnt_2ucode_ctrl_3_2, {
      2 => ex0_i0_2ucode,
      1 => ex0_i1_2ucode
    }, default: ucode_cnt_2ucode_q[1], width: 1)
    ucode_cnt_2ucode_d_2_2 <= case_expr(ucode_cnt_2ucode_ctrl_5_4, {
      2 => ex0_i0_2ucode,
      1 => ex0_i1_2ucode
    }, default: ucode_cnt_2ucode_q[2], width: 1)
    ucode_cnt_2ucode_d_3_3 <= case_expr(ucode_cnt_2ucode_ctrl_7_6, {
      2 => ex0_i0_2ucode,
      1 => ex0_i1_2ucode
    }, default: ucode_cnt_2ucode_q[3], width: 1)
    ucode_cnt_2ucode_d_4_4 <= case_expr(ucode_cnt_2ucode_ctrl_9_8, {
      2 => ex0_i0_2ucode,
      1 => ex0_i1_2ucode
    }, default: ucode_cnt_2ucode_q[4], width: 1)
    ucode_cnt_2ucode_d_5_5 <= case_expr(ucode_cnt_2ucode_ctrl_11_10, {
      2 => ex0_i0_2ucode,
      1 => ex0_i1_2ucode
    }, default: ucode_cnt_2ucode_q[5], width: 1)
    ucode_cnt_2ucode_d_6_6 <= case_expr(ucode_cnt_2ucode_ctrl_13_12, {
      2 => ex0_i0_2ucode,
      1 => ex0_i1_2ucode
    }, default: ucode_cnt_2ucode_q[6], width: 1)
    ucode_cnt_2ucode_d_7_7 <= case_expr(ucode_cnt_2ucode_ctrl_15_14, {
      2 => ex0_i0_2ucode,
      1 => ex0_i1_2ucode
    }, default: ucode_cnt_2ucode_q[7], width: 1)
    ucode_cnt_2ucode_d <= cat(
      ucode_cnt_2ucode_d_7_7, ucode_cnt_2ucode_d_6_6, ucode_cnt_2ucode_d_5_5, ucode_cnt_2ucode_d_4_4,
      ucode_cnt_2ucode_d_3_3, ucode_cnt_2ucode_d_2_2, ucode_cnt_2ucode_d_1_1, ucode_cnt_2ucode_d_0_0
    )
    ex3_2ucode_cnt_set_0_0 <= (ucode_cnt_2ucode_q[0] & ex3_ucode_cnt_entry_0_0)
    ex3_2ucode_cnt_set_1_1 <= (ucode_cnt_2ucode_q[1] & ex3_ucode_cnt_entry_1_1)
    ex3_2ucode_cnt_set_2_2 <= (ucode_cnt_2ucode_q[2] & ex3_ucode_cnt_entry_2_2)
    ex3_2ucode_cnt_set_3_3 <= (ucode_cnt_2ucode_q[3] & ex3_ucode_cnt_entry_3_3)
    ex3_2ucode_cnt_set_4_4 <= (ucode_cnt_2ucode_q[4] & ex3_ucode_cnt_entry_4_4)
    ex3_2ucode_cnt_set_5_5 <= (ucode_cnt_2ucode_q[5] & ex3_ucode_cnt_entry_5_5)
    ex3_2ucode_cnt_set_6_6 <= (ucode_cnt_2ucode_q[6] & ex3_ucode_cnt_entry_6_6)
    ex3_2ucode_cnt_set_7_7 <= (ucode_cnt_2ucode_q[7] & ex3_ucode_cnt_entry_7_7)
    ex3_2ucode_cnt_set <= cat(
      ex3_2ucode_cnt_set_7_7, ex3_2ucode_cnt_set_6_6, ex3_2ucode_cnt_set_5_5, ex3_2ucode_cnt_set_4_4,
      ex3_2ucode_cnt_set_3_3, ex3_2ucode_cnt_set_2_2, ex3_2ucode_cnt_set_1_1, ex3_2ucode_cnt_set_0_0
    )
    ucode_cnt_memAttr_d <= cat(
      ex4_mem_attr, ex4_mem_attr, ex4_mem_attr, ex4_mem_attr, ex4_mem_attr, ex4_mem_attr,
      ex4_mem_attr, ex4_mem_attr
    )
    _ex4_ucode_align_int_0_0_23 = ((ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_dout != ex4_mem_attr) & ucode_cnt_val_q[0])
    ex4_ucode_align_int_0_0 <= (((_ex4_ucode_align_int_0_0_23 & ex4_ucode_cnt_entry_0_0) & ex4_ucode_op) & ex4_cache_acc_q)
    _ex4_ucode_align_int_1_1_24 = ((ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_dout != ex4_mem_attr) & ucode_cnt_val_q[1])
    ex4_ucode_align_int_1_1 <= (((_ex4_ucode_align_int_1_1_24 & ex4_ucode_cnt_entry_1_1) & ex4_ucode_op) & ex4_cache_acc_q)
    _ex4_ucode_align_int_2_2_25 = ((ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_dout != ex4_mem_attr) & ucode_cnt_val_q[2])
    ex4_ucode_align_int_2_2 <= (((_ex4_ucode_align_int_2_2_25 & ex4_ucode_cnt_entry_2_2) & ex4_ucode_op) & ex4_cache_acc_q)
    _ex4_ucode_align_int_3_3_26 = ((ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_dout != ex4_mem_attr) & ucode_cnt_val_q[3])
    ex4_ucode_align_int_3_3 <= (((_ex4_ucode_align_int_3_3_26 & ex4_ucode_cnt_entry_3_3) & ex4_ucode_op) & ex4_cache_acc_q)
    _ex4_ucode_align_int_4_4_27 = ((ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_dout != ex4_mem_attr) & ucode_cnt_val_q[4])
    ex4_ucode_align_int_4_4 <= (((_ex4_ucode_align_int_4_4_27 & ex4_ucode_cnt_entry_4_4) & ex4_ucode_op) & ex4_cache_acc_q)
    _ex4_ucode_align_int_5_5_28 = ((ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_dout != ex4_mem_attr) & ucode_cnt_val_q[5])
    ex4_ucode_align_int_5_5 <= (((_ex4_ucode_align_int_5_5_28 & ex4_ucode_cnt_entry_5_5) & ex4_ucode_op) & ex4_cache_acc_q)
    _ex4_ucode_align_int_6_6_29 = ((ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_dout != ex4_mem_attr) & ucode_cnt_val_q[6])
    ex4_ucode_align_int_6_6 <= (((_ex4_ucode_align_int_6_6_29 & ex4_ucode_cnt_entry_6_6) & ex4_ucode_op) & ex4_cache_acc_q)
    _ex4_ucode_align_int_7_7_30 = ((ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_dout != ex4_mem_attr) & ucode_cnt_val_q[7])
    ex4_ucode_align_int_7_7 <= (((_ex4_ucode_align_int_7_7_30 & ex4_ucode_cnt_entry_7_7) & ex4_ucode_op) & ex4_cache_acc_q)
    ex4_ucode_align_int <= cat(
      ex4_ucode_align_int_7_7, ex4_ucode_align_int_6_6, ex4_ucode_align_int_5_5,
      ex4_ucode_align_int_4_4, ex4_ucode_align_int_3_3, ex4_ucode_align_int_2_2,
      ex4_ucode_align_int_1_1, ex4_ucode_align_int_0_0
    )
    ex4_ucode_cnt_restart_0_0 <= (((ex4_ucode_cnt_entry_0_0 & ex4_ucode_op) & ex4_cache_acc_q) & (~ucode_cnt_val_q[0]))
    ex4_ucode_cnt_restart_1_1 <= (((ex4_ucode_cnt_entry_1_1 & ex4_ucode_op) & ex4_cache_acc_q) & (~ucode_cnt_val_q[1]))
    ex4_ucode_cnt_restart_2_2 <= (((ex4_ucode_cnt_entry_2_2 & ex4_ucode_op) & ex4_cache_acc_q) & (~ucode_cnt_val_q[2]))
    ex4_ucode_cnt_restart_3_3 <= (((ex4_ucode_cnt_entry_3_3 & ex4_ucode_op) & ex4_cache_acc_q) & (~ucode_cnt_val_q[3]))
    ex4_ucode_cnt_restart_4_4 <= (((ex4_ucode_cnt_entry_4_4 & ex4_ucode_op) & ex4_cache_acc_q) & (~ucode_cnt_val_q[4]))
    ex4_ucode_cnt_restart_5_5 <= (((ex4_ucode_cnt_entry_5_5 & ex4_ucode_op) & ex4_cache_acc_q) & (~ucode_cnt_val_q[5]))
    ex4_ucode_cnt_restart_6_6 <= (((ex4_ucode_cnt_entry_6_6 & ex4_ucode_op) & ex4_cache_acc_q) & (~ucode_cnt_val_q[6]))
    ex4_ucode_cnt_restart_7_7 <= (((ex4_ucode_cnt_entry_7_7 & ex4_ucode_op) & ex4_cache_acc_q) & (~ucode_cnt_val_q[7]))
    ex4_ucode_cnt_restart <= cat(
      ex4_ucode_cnt_restart_7_7, ex4_ucode_cnt_restart_6_6, ex4_ucode_cnt_restart_5_5,
      ex4_ucode_cnt_restart_4_4, ex4_ucode_cnt_restart_3_3, ex4_ucode_cnt_restart_2_2,
      ex4_ucode_cnt_restart_1_1, ex4_ucode_cnt_restart_0_0
    )
    sov <= cat(
      ex4_valid_resv_reg_scout, ex4_prealign_int_reg_scout, ex4_flush_2ucode_reg_scout,
      ex5_flush_2ucode_reg_scout, ex4_ucode_dis_prog_reg_scout, ex4_is_dcbz_reg_scout,
      ex5_misalign_flush_reg_scout, ex4_axu_ap_unavail_reg_scout, ex4_axu_fp_unavail_reg_scout,
      ex4_axu_spv_unavail_reg_scout, ex5_local_flush_reg_scout, ex5_tlb_flush_req_reg_scout,
      ex5_tlb_mchk_req_reg_scout, ex5_low_pri_excp_reg_scout, ex5_high_pri_excp_reg_scout,
      ex5_exception_reg_scout, ex5_dear_val_reg_scout, ex5_derat_multihit_flush_reg_scout,
      ex5_derat_multihit_det_reg_scout, ex5_derat_perr_flush_reg_scout, ex5_derat_perr_det_reg_scout,
      ex2_sfx_excpt_det_reg_scout, ex3_sfx_excpt_det_reg_scout, ex4_sfx_excpt_det_reg_scout,
      ex2_priv_prog_reg_scout, ex3_priv_prog_reg_scout, ex4_priv_prog_reg_scout,
      ex2_hypv_prog_reg_scout, ex3_hypv_prog_reg_scout, ex4_hypv_prog_reg_scout,
      ex2_illeg_prog_reg_scout, ex3_illeg_prog_reg_scout, ex4_illeg_prog_reg_scout,
      ex2_dlock_excp_reg_scout, ex3_dlock_excp_reg_scout, ex4_dlock_excp_reg_scout,
      ex2_ilock_excp_reg_scout, ex3_ilock_excp_reg_scout, ex4_ilock_excp_reg_scout,
      ex2_ehpriv_excp_reg_scout, ex3_ehpriv_excp_reg_scout, ex4_cache_acc_reg_scout,
      ex4_ucode_val_reg_scout, ex4_ucode_cnt_reg_scout, ex5_wNComp_rcvd_reg_scout,
      ex6_wNComp_excp_reg_scout, ex5_dac_int_det_reg_scout, perv_fir_rpt_reg_scout,
      ucode_cnt_val_reg_scout, ucode_cnt_2ucode_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_scout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_scout
    )
    ucode_cnt_memAttr_q <= cat(
      ucode_cnt_memAttr_ucode_cnt_memAttr_0_ucode_cnt_memAttr_reg_dout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_1_ucode_cnt_memAttr_reg_dout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_2_ucode_cnt_memAttr_reg_dout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_3_ucode_cnt_memAttr_reg_dout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_4_ucode_cnt_memAttr_reg_dout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_5_ucode_cnt_memAttr_reg_dout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_6_ucode_cnt_memAttr_reg_dout,
      ucode_cnt_memAttr_ucode_cnt_memAttr_7_ucode_cnt_memAttr_reg_dout
    )
  end
end
