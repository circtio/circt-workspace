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
# //  Description:  LQ SFX Decode
# //*****************************************************************************

# dev/verilog/work/lq_dec.v:36 (fixed configuration)
class LqDec < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_dec"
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
  input :func_slp_sl_force
  input :func_slp_sl_thold_0_b
  input :sg_0
  input :scan_in
  output :scan_out
  input :xu_lq_spr_msr_gs
  input :xu_lq_spr_msr_pr
  input :xu_lq_spr_msr_ucle
  input :xu_lq_spr_msrp_uclep
  input :xu_lq_spr_ccr2_en_pc
  input :xu_lq_spr_ccr2_en_ditc
  input :xu_lq_spr_ccr2_en_icswx
  input :iu_lq_cp_flush
  input :rv_lq_vld
  input :rv_lq_ex0_itag, width: 7
  input :rv_lq_ex0_instr, width: 32
  input :rv_lq_ex0_ucode, width: 2
  input :rv_lq_ex0_ucode_cnt, width: 3
  input :rv_lq_ex0_t1_v
  input :rv_lq_ex0_t1_p, width: 6
  input :rv_lq_ex0_t3_p, width: 6
  input :rv_lq_ex0_s1_v
  input :rv_lq_ex0_s2_v
  input :dcc_dec_hold_all
  input :xu_lq_hold_req
  input :mm_lq_hold_req
  input :mm_lq_hold_done
  output :lq_rv_itag0_vld
  output :lq_rv_itag0, width: 7
  output :lq_rv_itag0_abort
  output :lq_rv_hold_all
  output :lq_rv_gpr_ex6_we
  output :lq_xu_gpr_ex5_we
  output :lq_xu_ex5_act
  output :dec_byp_ex1_s1_vld
  output :dec_byp_ex1_s2_vld
  output :dec_byp_ex1_use_imm
  output :dec_byp_ex1_imm, width: 64
  output :dec_byp_ex1_rs1_zero
  output :dec_byp_ex0_stg_act
  output :dec_byp_ex1_stg_act
  output :dec_byp_ex5_stg_act
  output :dec_byp_ex6_stg_act
  output :dec_byp_ex7_stg_act
  input :byp_dec_ex2_req_aborted
  input :byp_dec_ex1_s1_abort
  input :byp_dec_ex1_s2_abort
  input :pf_dec_req_addr, width: 58
  input :pf_dec_req_thrd
  input :pf_dec_req_val
  output :dec_pf_ack
  input :lsq_ctl_sync_in_stq
  input :lsq_ctl_stq_release_itag_vld
  input :lsq_ctl_stq_release_itag, width: 7
  input :lsq_ctl_stq_release_tid
  input :lsq_ctl_rv0_back_inv
  input :lsq_ctl_rv1_back_inv_addr, width: 36
  input :dcc_dec_arr_rd_rv1_val
  input :dcc_dec_arr_rd_congr_cl, width: 6
  input :dir_dec_rel3_dir_wr_val
  input :dir_dec_rel3_dir_wr_addr, width: 6
  input :dcc_dec_stq3_mftgpr_val
  input :dcc_dec_stq5_mftgpr_val
  input :derat_rv1_snoop_val
  input :derat_dec_rv1_snoop_addr, width: 52
  input :derat_dec_hole_all
  output :dec_dcc_ex1_cmd_act
  output :ctl_dat_ex1_data_act
  output :dec_derat_ex1_derat_act
  output :dec_dir_ex2_dir_rd_act
  output :dec_derat_ex1_pfetch_val
  output :dec_spr_ex1_valid
  output :dec_dcc_ex1_expt_det
  output :dec_dcc_ex1_priv_prog
  output :dec_dcc_ex1_hypv_prog
  output :dec_dcc_ex1_illeg_prog
  output :dec_dcc_ex1_dlock_excp
  output :dec_dcc_ex1_ilock_excp
  output :dec_dcc_ex1_ehpriv_excp
  output :dec_dcc_ex1_ucode_val
  output :dec_dcc_ex1_ucode_cnt, width: 3
  output :dec_dcc_ex1_ucode_op
  output :dec_dcc_ex1_sfx_val
  output :dec_dcc_ex1_cache_acc
  output :dec_dcc_ex1_thrd_id
  output :dec_dcc_ex1_instr, width: 32
  output :dec_dcc_ex1_optype1
  output :dec_dcc_ex1_optype2
  output :dec_dcc_ex1_optype4
  output :dec_dcc_ex1_optype8
  output :dec_dcc_ex1_optype16
  output :dec_dcc_ex1_optype32
  output :dec_dcc_ex1_target_gpr, width: 9
  output :dec_dcc_ex1_load_instr
  output :dec_dcc_ex1_store_instr
  output :dec_dcc_ex1_dcbf_instr
  output :dec_dcc_ex1_sync_instr
  output :dec_dcc_ex1_mbar_instr
  output :dec_dcc_ex1_makeitso_instr
  output :dec_dcc_ex1_l_fld, width: 2
  output :dec_dcc_ex1_dcbi_instr
  output :dec_dcc_ex1_dcbz_instr
  output :dec_dcc_ex1_dcbt_instr
  output :dec_dcc_ex1_pfetch_val
  output :dec_dcc_ex1_dcbtst_instr
  output :dec_dcc_ex1_th_fld, width: 5
  output :dec_dcc_ex1_dcbtls_instr
  output :dec_dcc_ex1_dcbtstls_instr
  output :dec_dcc_ex1_dcblc_instr
  output :dec_dcc_ex1_dci_instr
  output :dec_dcc_ex1_dcbst_instr
  output :dec_dcc_ex1_icbi_instr
  output :dec_dcc_ex1_ici_instr
  output :dec_dcc_ex1_icblc_instr
  output :dec_dcc_ex1_icbt_instr
  output :dec_dcc_ex1_icbtls_instr
  output :dec_dcc_ex1_tlbsync_instr
  output :dec_dcc_ex1_resv_instr
  output :dec_dcc_ex1_cr_fld, width: 5
  output :dec_dcc_ex1_mutex_hint
  output :dec_dcc_ex1_axu_op_val
  output :dec_dcc_ex1_axu_falign
  output :dec_dcc_ex1_axu_fexcpt
  output :dec_dcc_ex1_axu_instr_type, width: 3
  output :dec_dcc_ex1_upd_form
  output :dec_dcc_ex1_algebraic
  output :dec_dcc_ex1_strg_index
  output :dec_dcc_ex1_src_gpr
  output :dec_dcc_ex1_src_axu
  output :dec_dcc_ex1_src_dp
  output :dec_dcc_ex1_targ_gpr
  output :dec_dcc_ex1_targ_axu
  output :dec_dcc_ex1_targ_dp
  output :dec_derat_ex1_is_load
  output :dec_derat_ex1_is_store
  output :dec_derat_ex0_val
  output :dec_derat_ex0_is_extload
  output :dec_derat_ex0_is_extstore
  output :dec_derat_ex1_ra_eq_ea
  output :dec_derat_ex1_byte_rev
  output :dec_derat_ex1_is_touch
  output :dec_dcc_ex1_is_msgsnd
  output :dec_dcc_ex1_mtspr_trace
  output :dec_dcc_ex1_mword_instr
  output :dec_dcc_ex1_icswx_instr
  output :dec_dcc_ex1_icswxdot_instr
  output :dec_dcc_ex1_icswx_epid
  output :dec_dcc_ex1_ldawx_instr
  output :dec_dcc_ex1_wclr_instr
  output :dec_dcc_ex1_wchk_instr
  output :dec_dcc_ex1_itag, width: 7
  output :dec_dcc_ex2_rotsel_ovrd, width: 5
  output :dec_dcc_ex3_mtdp_val
  output :dec_dcc_ex3_mfdp_val
  output :dec_dcc_ex3_ipc_ba, width: 5
  output :dec_dcc_ex3_ipc_sz, width: 2
  output :dec_ex2_is_any_load_dac
  output :dec_ex2_is_any_store_dac
  output :dec_dcc_ex5_req_abort_rpt
  output :dec_dcc_ex5_axu_abort_rpt
  output :ctl_lsq_ex_pipe_full
  input :dcc_dec_ex5_wren

  wire :TBL_LD_ST_DEC_PT, width: 79
  wire :TBL_VAL_STG_GATE_PT, width: 50
  wire :tiup
  wire :tidn
  wire :ex1_zero_imm
  wire :ex1_use_imm
  wire :ex1_imm_size
  wire :ex1_imm_signext
  wire :ex1_16b_imm, width: 16
  wire :ex1_64b_imm, width: 64
  wire :ex1_imm_sign_ext, width: 64
  wire :ex1_pfetch_rel_collision
  wire :ex1_use_pfetch
  wire :ex1_opcode_is_62
  wire :ex1_opcode_is_58
  wire :ex1_opcode_is_31
  wire :ex1_is_dcbf
  wire :ex1_is_dcbi
  wire :ex1_is_dcbst
  wire :ex1_is_dcblc
  wire :ex1_is_dcbt
  wire :ex1_is_dcbtls
  wire :ex1_is_dcbtst
  wire :ex1_is_dcbtstls
  wire :ex1_is_dcbz
  wire :ex1_is_dci
  wire :ex1_is_ici
  wire :ex1_is_icbi
  wire :ex1_is_icblc
  wire :ex1_is_icbt
  wire :ex1_is_icbtls
  wire :ex1_is_lbz
  wire :ex1_is_lbzu
  wire :ex1_is_lbzux
  wire :ex1_is_ld
  wire :ex1_is_ldbrx
  wire :ex1_is_ldu
  wire :ex1_is_ldux
  wire :ex1_is_lha
  wire :ex1_is_lhau
  wire :ex1_is_lhaux
  wire :ex1_is_lhbrx
  wire :ex1_is_lhzux
  wire :ex1_is_lhz
  wire :ex1_is_lhzu
  wire :ex1_is_lmw
  wire :ex1_is_lswi
  wire :ex1_is_lwa
  wire :ex1_is_lwaux
  wire :ex1_is_lwz
  wire :ex1_is_lwzu
  wire :ex1_is_lwzux
  wire :ex1_is_lwbrx
  wire :ex1_derat_is_load
  wire :ex1_derat_is_store
  wire :ex1_is_ditc
  wire :ex1_is_mfdp
  wire :ex1_is_mfdpx
  wire :ex1_is_mtdp
  wire :ex1_is_mtdpx
  wire :ex1_is_stb
  wire :ex1_is_stbu
  wire :ex1_is_stbux
  wire :ex1_is_std
  wire :ex1_is_stdbrx
  wire :ex1_is_stdu
  wire :ex1_is_stdux
  wire :ex1_is_sth
  wire :ex1_is_sthu
  wire :ex1_is_sthux
  wire :ex1_is_sthbrx
  wire :ex1_is_stmw
  wire :ex1_is_stswi
  wire :ex1_is_stw
  wire :ex1_is_stwbrx
  wire :ex1_is_stwu
  wire :ex1_is_stwux
  wire :ex1_is_tlbsync
  wire :ex1_is_lbepx
  wire :ex1_is_lhepx
  wire :ex1_is_lwepx
  wire :ex1_is_ldepx
  wire :ex1_is_stbepx
  wire :ex1_is_sthepx
  wire :ex1_is_stwepx
  wire :ex1_is_stdepx
  wire :ex1_is_dcbstep
  wire :ex1_is_dcbtep
  wire :ex1_is_dcbfep
  wire :ex1_is_dcbtstep
  wire :ex1_is_icbiep
  wire :ex1_is_dcbzep
  wire :ex1_is_msgsnd
  wire :ex1_is_icswx
  wire :ex1_is_icswepx
  wire :ex1_is_wclr
  wire :ex1_mtspr_trace
  wire :ex0_is_lbepx
  wire :ex0_is_lhepx
  wire :ex0_is_lwepx
  wire :ex0_is_ldepx
  wire :ex0_is_dcbfep
  wire :ex0_is_dcbtep
  wire :ex0_is_dcbtstep
  wire :ex0_is_dcbstep
  wire :ex0_is_icbiep
  wire :ex0_is_dcbzep
  wire :ex0_is_stbepx
  wire :ex0_is_sthepx
  wire :ex0_is_stwepx
  wire :ex0_is_stdepx
  wire :ex0_is_icswepx
  wire :ex0_is_larx
  wire :ex0_is_stcx
  wire :ex0_is_ldawx
  wire :ex0_is_icswxdot
  wire :ex0_cpNext_instr
  wire :ex1_fxu_ld_update
  wire :ex1_axu_ld_update
  wire :ex1_ld_w_update
  wire :ex1_fxu_st_update
  wire :ex1_axu_st_update
  wire :ex1_st_w_update
  wire :ex1_gpr0_zero
  wire :ex1_gpr0_zero_reg_op
  wire :ex1_gpr0_zero_axu_op
  wire :ex1_gpr0_zero_other
  wire :ex5_t1_we
  wire :ex1_t1_wa, width: 6
  wire :ex1_needs_release
  wire :ex1_stq3_needs_release
  wire :ex1_stq3_sched_release
  wire :ex0_release_vld
  wire :ex0_needs_release
  wire :stq2_needs_release
  wire :ex1_cache_acc
  wire :ex1_wclr_one_val
  wire :ex1_cmd_act
  wire :ex1_derat_act
  wire :ex1_dir_rd_act
  wire :ex1_dcm_instr
  wire :ex1_is_any_load_dac
  wire :ex1_is_any_store_dac
  wire :ex1_resv_instr
  wire :ex1_load_instr
  wire :ex0_derat_is_extload
  wire :ex0_derat_is_extstore
  wire :ex1_th_fld_b6
  wire :ex1_th_fld_c
  wire :ex1_th_fld_l2
  wire :ex0_iss_stq2_itag, width: 7
  wire :ex0_iss_stq2_tid
  wire :ex1_instr_priv
  wire :ex1_instr_hypv
  wire :ex1_dlk_dstor_cond0
  wire :ex1_dlk_dstor_cond1
  wire :ex1_dlk_dstor_cond2
  wire :ex1_dlock_dstor
  wire :ex1_ilock_dstor
  wire :ex1_instr_ehpriv
  wire :ex1_illeg_msgsnd
  wire :ex1_illeg_ditc
  wire :ex1_illeg_icswx
  wire :ex1_illeg_instr
  wire :ex1_illeg_lswi
  wire :ex1_illeg_lmw
  wire :ex1_priv_prog_excp
  wire :ex1_hypv_prog_excp
  wire :ex1_ra_eq_zero
  wire :ex1_ra_eq_rt
  wire :ex1_illeg_upd_form
  wire :ex1_num_bytes, width: 8
  wire :ex1_num_bytes_plus3, width: 8
  wire :ex1_num_regs, width: 6
  wire :ex1_lower_bnd, width: 6
  wire :ex1_upper_bnd, width: 6
  wire :ex1_upper_bnd_wrap, width: 6
  wire :ex1_range_wrap
  wire :ex1_ra_in_rng_lmw
  wire :ex1_ra_in_rng_nowrap
  wire :ex1_ra_in_rng_wrap
  wire :ex1_ra_in_rng
  wire :ex1_illeg_prog_excp
  wire :ex1_dlock_dstor_excp
  wire :ex1_ilock_dstor_excp
  wire :ex1_ehpriv_excp
  wire :ex1_axu_sel_target
  wire :au_lq_ex0_extload
  wire :au_lq_ex0_extstore
  wire :au_lq_ex0_mftgpr
  wire :au_lq_ex1_ldst_v
  wire :au_lq_ex1_st_v
  wire :au_lq_ex1_ldst_size, width: 6
  wire :au_lq_ex1_ldst_update
  wire :au_lq_ex1_mftgpr
  wire :au_lq_ex1_mffgpr
  wire :au_lq_ex1_movedp
  wire :au_lq_ex1_ldst_tag, width: 9
  wire :au_lq_ex1_ldst_dimm, width: 16
  wire :au_lq_ex1_ldst_indexed
  wire :au_lq_ex1_ldst_forcealign
  wire :au_lq_ex1_ldst_forceexcept
  wire :au_lq_ex1_ldst_priv
  wire :au_lq_ex1_instr_type, width: 3
  wire :rv1_vld
  wire :rv0_hold_taken
  wire :ex2_abort_sel_val
  wire :lq_rel_itag0_val
  wire :lq_rel_itag0_abort
  wire :lq_rel_itag0_itag, width: 7
  wire :lq_rel_itag0_tid
  wire :ex0_vld_q
  wire :ex0_vld_d
  wire :ex1_vld_q
  wire :ex1_vld_d
  wire :ex2_vld_q
  wire :ex2_vld_d
  wire :ex3_vld_q
  wire :ex3_vld_d
  wire :ex4_vld_q
  wire :ex4_vld_d
  wire :ex5_vld_q
  wire :ex5_vld_d
  wire :ex0_stg_act_d
  wire :ex0_stg_act_q
  wire :ex1_stg_act_d
  wire :ex1_stg_act_q
  wire :ex2_stg_act_d
  wire :ex2_stg_act_q
  wire :ex3_stg_act_d
  wire :ex3_stg_act_q
  wire :ex4_stg_act_d
  wire :ex4_stg_act_q
  wire :ex5_stg_act_d
  wire :ex5_stg_act_q
  wire :ex6_stg_act_d
  wire :ex6_stg_act_q
  wire :ex7_stg_act_d
  wire :ex7_stg_act_q
  wire :ex5_stg_act
  wire :ex0_stq2_stg_act
  wire :ex1_stq3_stg_act
  wire :ex1_instr_d, width: 32
  wire :ex1_instr_q, width: 32
  wire :ex2_is_any_load_dac_d
  wire :ex2_is_any_load_dac_q
  wire :ex2_is_any_store_dac_d
  wire :ex2_is_any_store_dac_q
  wire :ex2_dir_rd_act_d
  wire :ex2_dir_rd_act_q
  wire :ex0_tid_q
  wire :ex1_tid_q
  wire :ex1_tid
  wire :ex2_tid_q
  wire :ex3_tid_q
  wire :ex4_tid_q
  wire :ex1_s1_vld_q
  wire :ex1_s2_vld_q
  wire :ex1_t1_we_q
  wire :ex1_t1_we_d
  wire :ex2_t1_we_q
  wire :ex2_t1_we_d
  wire :ex3_t1_we_q
  wire :ex3_t1_we_d
  wire :ex4_t1_we_q
  wire :ex4_t1_we_d
  wire :ex5_t1_we_q
  wire :ex5_t1_we_d
  wire :ex6_t1_we_q
  wire :ex6_t1_we_d
  wire :lq_xu_ex5_act_q
  wire :lq_xu_ex5_act_d
  wire :ex1_t1_wa_q, width: 6
  wire :ex1_t3_wa_q, width: 6
  wire :ex1_itag_q, width: 7
  wire :ex1_itag, width: 7
  wire :ex2_itag_q, width: 7
  wire :release_itag_q, width: 7
  wire :release_itag_d, width: 7
  wire :release_itag_vld_q
  wire :release_itag_vld_d
  wire :release_tid_q
  wire :release_tid_d
  wire :ex0_needs_release_q
  wire :ex0_needs_release_d
  wire :ex1_needs_release_q
  wire :ex1_needs_release_d
  wire :ex2_needs_release_q
  wire :ex2_needs_release_d
  wire :ex2_needs_release
  wire :ex1_release_attmp
  wire :ex1_release_attmp_q
  wire :ex1_release_attmp_d
  wire :stq3_release_attmp_q
  wire :stq3_release_attmp_d
  wire :stq3_needs_release_q
  wire :stq3_needs_release_d
  wire :ex2_physical_upd_d
  wire :ex2_physical_upd_q
  wire :ex2_req_abort_rpt
  wire :ex3_req_abort_rpt_d
  wire :ex3_req_abort_rpt_q
  wire :ex4_req_abort_rpt_d
  wire :ex4_req_abort_rpt_q
  wire :ex5_req_abort_rpt_d
  wire :ex5_req_abort_rpt_q
  wire :ex2_axu_physical_upd_d
  wire :ex2_axu_physical_upd_q
  wire :ex2_axu_abort_rpt
  wire :ex3_axu_abort_rpt_d
  wire :ex3_axu_abort_rpt_q
  wire :ex4_axu_abort_rpt_d
  wire :ex4_axu_abort_rpt_q
  wire :ex5_axu_abort_rpt_d
  wire :ex5_axu_abort_rpt_q
  wire :ex1_ucode_d, width: 2
  wire :ex1_ucode_q, width: 2
  wire :ex1_ucode_cnt_d, width: 3
  wire :ex1_ucode_cnt_q, width: 3
  wire :stq1_release_vld
  wire :stq2_release_vld_d
  wire :stq2_release_vld_q
  wire :stq3_release_vld_d
  wire :stq3_release_vld_q
  wire :stq4_release_vld_d
  wire :stq4_release_vld_q
  wire :stq5_release_vld_d
  wire :stq5_release_vld_q
  wire :stq6_release_vld_d
  wire :stq6_release_vld_q
  wire :stq7_release_vld_d
  wire :stq7_release_vld_q
  wire :spr_msr_gs
  wire :spr_msr_gs_d
  wire :spr_msr_gs_q
  wire :spr_msr_pr
  wire :spr_msr_pr_d
  wire :spr_msr_pr_q
  wire :spr_msr_ucle
  wire :spr_msr_ucle_d
  wire :spr_msr_ucle_q
  wire :spr_msrp_uclep
  wire :spr_msrp_uclep_d
  wire :spr_msrp_uclep_q
  wire :spr_ccr2_en_pc_d
  wire :spr_ccr2_en_pc_q
  wire :mm_hold_req_d
  wire :mm_hold_req_q
  wire :mm_hold_done_d
  wire :mm_hold_done_q
  wire :spr_ccr2_en_ditc_d
  wire :spr_ccr2_en_ditc_q
  wire :spr_ccr2_en_icswx_d
  wire :spr_ccr2_en_icswx_q
  wire :xu_lq_hold_req_d
  wire :xu_lq_hold_req_q
  wire :rv1_hold_taken_d
  wire :rv1_hold_taken_q
  wire :ex0_hold_taken_d
  wire :ex0_hold_taken_q
  wire :ex1_hold_taken_d
  wire :ex1_hold_taken_q
  wire :rv1_back_inv_d
  wire :rv1_back_inv_q
  wire :ex0_back_inv_d
  wire :ex0_back_inv_q
  wire :ex0_back_inv_addr_d, width: 36
  wire :ex0_back_inv_addr_q, width: 36
  wire :ex0_arr_rd_val_d
  wire :ex0_arr_rd_val_q
  wire :ex0_arr_rd_congr_cl_d, width: 6
  wire :ex0_arr_rd_congr_cl_q, width: 6
  wire :ex0_derat_snoop_val_d
  wire :ex0_derat_snoop_val_q
  wire :ex0_derat_snoop_addr_d, width: 52
  wire :ex0_derat_snoop_addr_q, width: 52
  wire :ex0_non_back_inv_addr, width: 58
  wire :ex0_selimm_addr_val
  wire :ex1_selimm_addr_val_d
  wire :ex1_selimm_addr_val_q
  wire :ex1_selimm_addr_d, width: 58
  wire :ex1_selimm_addr_q, width: 58
  wire :iu_lq_cp_flush_d
  wire :iu_lq_cp_flush_q
  wire :stq6_mftgpr_val_d
  wire :stq6_mftgpr_val_q
  wire :stq7_mftgpr_val_d
  wire :stq7_mftgpr_val_q
  wire :stq2_release_itag_d, width: 7
  wire :stq2_release_itag_q, width: 7
  wire :stq2_release_tid_d
  wire :stq2_release_tid_q
  wire :rv1_stg_flush
  wire :ex0_stg_flush
  wire :ex1_stg_flush
  wire :ex2_stg_flush
  wire :ex3_stg_flush
  wire :ex4_stg_flush
  wire :siv, width: 304
  wire :sov, width: 304
  wire :unused
  wire :spr_msr_gs_latch_scin
  wire :spr_msr_gs_latch_scout
  wire :spr_msr_pr_latch_scin
  wire :spr_msr_pr_latch_scout
  wire :spr_msr_ucle_latch_scin
  wire :spr_msr_ucle_latch_scout
  wire :spr_msrp_uclep_latch_scin
  wire :spr_msrp_uclep_latch_scout
  wire :spr_ccr2_en_pc_latch_scin
  wire :spr_ccr2_en_pc_latch_scout
  wire :spr_ccr2_en_ditc_latch_scin
  wire :spr_ccr2_en_ditc_latch_scout
  wire :spr_ccr2_en_icswx_latch_scin
  wire :spr_ccr2_en_icswx_latch_scout
  wire :ex0_vld_latch_scin
  wire :ex0_vld_latch_scout
  wire :ex1_vld_latch_scin
  wire :ex1_vld_latch_scout
  wire :ex2_vld_latch_scin
  wire :ex2_vld_latch_scout
  wire :ex3_vld_latch_scin
  wire :ex3_vld_latch_scout
  wire :ex4_vld_latch_scin
  wire :ex4_vld_latch_scout
  wire :ex5_vld_latch_scin
  wire :ex5_vld_latch_scout
  wire :ex0_stg_act_latch_scin
  wire :ex0_stg_act_latch_scout
  wire :ex1_stg_act_latch_scin
  wire :ex1_stg_act_latch_scout
  wire :ex2_stg_act_latch_scin
  wire :ex2_stg_act_latch_scout
  wire :ex3_stg_act_latch_scin
  wire :ex3_stg_act_latch_scout
  wire :ex4_stg_act_latch_scin
  wire :ex4_stg_act_latch_scout
  wire :ex5_stg_act_latch_scin
  wire :ex5_stg_act_latch_scout
  wire :ex6_stg_act_latch_scin
  wire :ex6_stg_act_latch_scout
  wire :ex7_stg_act_latch_scin
  wire :ex7_stg_act_latch_scout
  wire :ex1_ucode_latch_scin, width: 2
  wire :ex1_ucode_latch_scout, width: 2
  wire :ex1_ucode_cnt_latch_scin, width: 3
  wire :ex1_ucode_cnt_latch_scout, width: 3
  wire :ex1_instr_latch_scin, width: 32
  wire :ex1_instr_latch_scout, width: 32
  wire :ex2_is_any_load_dac_latch_scin
  wire :ex2_is_any_load_dac_latch_scout
  wire :ex2_is_any_store_dac_latch_scin
  wire :ex2_is_any_store_dac_latch_scout
  wire :ex2_dir_rd_act_latch_scin
  wire :ex2_dir_rd_act_latch_scout
  wire :ex0_tid_latch_scin
  wire :ex0_tid_latch_scout
  wire :ex1_tid_latch_scin
  wire :ex1_tid_latch_scout
  wire :ex2_tid_latch_scin
  wire :ex2_tid_latch_scout
  wire :ex3_tid_latch_scin
  wire :ex3_tid_latch_scout
  wire :ex4_tid_latch_scin
  wire :ex4_tid_latch_scout
  wire :ex1_s1_vld_latch_scin
  wire :ex1_s1_vld_latch_scout
  wire :ex1_s2_vld_latch_scin
  wire :ex1_s2_vld_latch_scout
  wire :ex1_t1_we_latch_scin
  wire :ex1_t1_we_latch_scout
  wire :ex2_t1_we_latch_scin
  wire :ex2_t1_we_latch_scout
  wire :ex3_t1_we_latch_scin
  wire :ex3_t1_we_latch_scout
  wire :ex4_t1_we_latch_scin
  wire :ex4_t1_we_latch_scout
  wire :ex5_t1_we_latch_scin
  wire :ex5_t1_we_latch_scout
  wire :ex6_t1_we_latch_scin
  wire :ex6_t1_we_latch_scout
  wire :lq_xu_ex5_act_latch_scin
  wire :lq_xu_ex5_act_latch_scout
  wire :ex1_t1_wa_latch_scin, width: 6
  wire :ex1_t1_wa_latch_scout, width: 6
  wire :ex1_t3_wa_latch_scin, width: 6
  wire :ex1_t3_wa_latch_scout, width: 6
  wire :ex1_itag_latch_scin, width: 7
  wire :ex1_itag_latch_scout, width: 7
  wire :ex2_itag_latch_scin, width: 7
  wire :ex2_itag_latch_scout, width: 7
  wire :release_itag_latch_scin, width: 7
  wire :release_itag_latch_scout, width: 7
  wire :release_tid_latch_scin
  wire :release_tid_latch_scout
  wire :release_itag_vld_latch_scin
  wire :release_itag_vld_latch_scout
  wire :ex0_needs_release_latch_scin
  wire :ex0_needs_release_latch_scout
  wire :ex1_needs_release_latch_scin
  wire :ex1_needs_release_latch_scout
  wire :ex2_needs_release_latch_scin
  wire :ex2_needs_release_latch_scout
  wire :ex2_physical_upd_latch_scin
  wire :ex2_physical_upd_latch_scout
  wire :ex3_req_abort_rpt_latch_scin
  wire :ex3_req_abort_rpt_latch_scout
  wire :ex4_req_abort_rpt_latch_scin
  wire :ex4_req_abort_rpt_latch_scout
  wire :ex5_req_abort_rpt_latch_scin
  wire :ex5_req_abort_rpt_latch_scout
  wire :ex2_axu_physical_upd_latch_scin
  wire :ex2_axu_physical_upd_latch_scout
  wire :ex3_axu_abort_rpt_latch_scin
  wire :ex3_axu_abort_rpt_latch_scout
  wire :ex4_axu_abort_rpt_latch_scin
  wire :ex4_axu_abort_rpt_latch_scout
  wire :ex5_axu_abort_rpt_latch_scin
  wire :ex5_axu_abort_rpt_latch_scout
  wire :ex1_release_attmp_latch_scin
  wire :ex1_release_attmp_latch_scout
  wire :stq3_release_attmp_latch_scin
  wire :stq3_release_attmp_latch_scout
  wire :stq3_needs_release_latch_scin
  wire :stq3_needs_release_latch_scout
  wire :stq2_release_vld_latch_scin
  wire :stq2_release_vld_latch_scout
  wire :stq3_release_vld_latch_scin
  wire :stq3_release_vld_latch_scout
  wire :stq4_release_vld_latch_scin
  wire :stq4_release_vld_latch_scout
  wire :stq5_release_vld_latch_scin
  wire :stq5_release_vld_latch_scout
  wire :stq6_release_vld_latch_scin
  wire :stq6_release_vld_latch_scout
  wire :stq7_release_vld_latch_scin
  wire :stq7_release_vld_latch_scout
  wire :xu_lq_hold_req_latch_scin
  wire :xu_lq_hold_req_latch_scout
  wire :mm_hold_req_latch_scin
  wire :mm_hold_req_latch_scout
  wire :mm_hold_done_latch_scin
  wire :mm_hold_done_latch_scout
  wire :rv1_hold_taken_latch_scin
  wire :rv1_hold_taken_latch_scout
  wire :ex0_hold_taken_latch_scin
  wire :ex0_hold_taken_latch_scout
  wire :ex1_hold_taken_latch_scin
  wire :ex1_hold_taken_latch_scout
  wire :rv1_back_inv_latch_scin
  wire :rv1_back_inv_latch_scout
  wire :ex0_back_inv_latch_scin
  wire :ex0_back_inv_latch_scout
  wire :ex0_back_inv_addr_latch_scin, width: 36
  wire :ex0_back_inv_addr_latch_scout, width: 36
  wire :ex1_selimm_addr_val_latch_scin
  wire :ex1_selimm_addr_val_latch_scout
  wire :ex1_selimm_addr_latch_scin, width: 58
  wire :ex1_selimm_addr_latch_scout, width: 58
  wire :ex0_arr_rd_val_latch_scin
  wire :ex0_arr_rd_val_latch_scout
  wire :ex0_arr_rd_congr_cl_latch_scin, width: 6
  wire :ex0_arr_rd_congr_cl_latch_scout, width: 6
  wire :ex0_derat_snoop_val_latch_scin
  wire :ex0_derat_snoop_val_latch_scout
  wire :ex0_derat_snoop_addr_latch_scin, width: 52
  wire :ex0_derat_snoop_addr_latch_scout, width: 52
  wire :iu_lq_cp_flush_latch_scin
  wire :iu_lq_cp_flush_latch_scout
  wire :stq6_mftgpr_val_latch_scin
  wire :stq6_mftgpr_val_latch_scout
  wire :stq7_mftgpr_val_latch_scin
  wire :stq7_mftgpr_val_latch_scout
  wire :stq2_release_itag_latch_scin, width: 7
  wire :stq2_release_itag_latch_scout, width: 7
  wire :stq2_release_tid_latch_scin
  wire :stq2_release_tid_latch_scout
  wire :ex1_selimm_addr_d_35_0, width: 36
  wire :ex1_selimm_addr_d_57_36, width: 22
  wire :dec_dcc_ex1_target_gpr_5_0, width: 6
  wire :dec_dcc_ex1_target_gpr_8_6, width: 3
  wire :TBL_VAL_STG_GATE_PT_0_0
  wire :TBL_VAL_STG_GATE_PT_1_1
  wire :TBL_VAL_STG_GATE_PT_2_2
  wire :TBL_VAL_STG_GATE_PT_3_3
  wire :TBL_VAL_STG_GATE_PT_4_4
  wire :TBL_VAL_STG_GATE_PT_5_5
  wire :TBL_VAL_STG_GATE_PT_6_6
  wire :TBL_VAL_STG_GATE_PT_7_7
  wire :TBL_VAL_STG_GATE_PT_8_8
  wire :TBL_VAL_STG_GATE_PT_9_9
  wire :TBL_VAL_STG_GATE_PT_10_10
  wire :TBL_VAL_STG_GATE_PT_11_11
  wire :TBL_VAL_STG_GATE_PT_12_12
  wire :TBL_VAL_STG_GATE_PT_13_13
  wire :TBL_VAL_STG_GATE_PT_14_14
  wire :TBL_VAL_STG_GATE_PT_15_15
  wire :TBL_VAL_STG_GATE_PT_16_16
  wire :TBL_VAL_STG_GATE_PT_17_17
  wire :TBL_VAL_STG_GATE_PT_18_18
  wire :TBL_VAL_STG_GATE_PT_19_19
  wire :TBL_VAL_STG_GATE_PT_20_20
  wire :TBL_VAL_STG_GATE_PT_21_21
  wire :TBL_VAL_STG_GATE_PT_22_22
  wire :TBL_VAL_STG_GATE_PT_23_23
  wire :TBL_VAL_STG_GATE_PT_24_24
  wire :TBL_VAL_STG_GATE_PT_25_25
  wire :TBL_VAL_STG_GATE_PT_26_26
  wire :TBL_VAL_STG_GATE_PT_27_27
  wire :TBL_VAL_STG_GATE_PT_28_28
  wire :TBL_VAL_STG_GATE_PT_29_29
  wire :TBL_VAL_STG_GATE_PT_30_30
  wire :TBL_VAL_STG_GATE_PT_31_31
  wire :TBL_VAL_STG_GATE_PT_32_32
  wire :TBL_VAL_STG_GATE_PT_33_33
  wire :TBL_VAL_STG_GATE_PT_34_34
  wire :TBL_VAL_STG_GATE_PT_35_35
  wire :TBL_VAL_STG_GATE_PT_36_36
  wire :TBL_VAL_STG_GATE_PT_37_37
  wire :TBL_VAL_STG_GATE_PT_38_38
  wire :TBL_VAL_STG_GATE_PT_39_39
  wire :TBL_VAL_STG_GATE_PT_40_40
  wire :TBL_VAL_STG_GATE_PT_41_41
  wire :TBL_VAL_STG_GATE_PT_42_42
  wire :TBL_VAL_STG_GATE_PT_43_43
  wire :TBL_VAL_STG_GATE_PT_44_44
  wire :TBL_VAL_STG_GATE_PT_45_45
  wire :TBL_VAL_STG_GATE_PT_46_46
  wire :TBL_VAL_STG_GATE_PT_47_47
  wire :TBL_VAL_STG_GATE_PT_48_48
  wire :TBL_VAL_STG_GATE_PT_49_49
  wire :TBL_LD_ST_DEC_PT_0_0
  wire :TBL_LD_ST_DEC_PT_1_1
  wire :TBL_LD_ST_DEC_PT_2_2
  wire :TBL_LD_ST_DEC_PT_3_3
  wire :TBL_LD_ST_DEC_PT_4_4
  wire :TBL_LD_ST_DEC_PT_5_5
  wire :TBL_LD_ST_DEC_PT_6_6
  wire :TBL_LD_ST_DEC_PT_7_7
  wire :TBL_LD_ST_DEC_PT_8_8
  wire :TBL_LD_ST_DEC_PT_9_9
  wire :TBL_LD_ST_DEC_PT_10_10
  wire :TBL_LD_ST_DEC_PT_11_11
  wire :TBL_LD_ST_DEC_PT_12_12
  wire :TBL_LD_ST_DEC_PT_13_13
  wire :TBL_LD_ST_DEC_PT_14_14
  wire :TBL_LD_ST_DEC_PT_15_15
  wire :TBL_LD_ST_DEC_PT_16_16
  wire :TBL_LD_ST_DEC_PT_17_17
  wire :TBL_LD_ST_DEC_PT_18_18
  wire :TBL_LD_ST_DEC_PT_19_19
  wire :TBL_LD_ST_DEC_PT_20_20
  wire :TBL_LD_ST_DEC_PT_21_21
  wire :TBL_LD_ST_DEC_PT_22_22
  wire :TBL_LD_ST_DEC_PT_23_23
  wire :TBL_LD_ST_DEC_PT_24_24
  wire :TBL_LD_ST_DEC_PT_25_25
  wire :TBL_LD_ST_DEC_PT_26_26
  wire :TBL_LD_ST_DEC_PT_27_27
  wire :TBL_LD_ST_DEC_PT_28_28
  wire :TBL_LD_ST_DEC_PT_29_29
  wire :TBL_LD_ST_DEC_PT_30_30
  wire :TBL_LD_ST_DEC_PT_31_31
  wire :TBL_LD_ST_DEC_PT_32_32
  wire :TBL_LD_ST_DEC_PT_33_33
  wire :TBL_LD_ST_DEC_PT_34_34
  wire :TBL_LD_ST_DEC_PT_35_35
  wire :TBL_LD_ST_DEC_PT_36_36
  wire :TBL_LD_ST_DEC_PT_37_37
  wire :TBL_LD_ST_DEC_PT_38_38
  wire :TBL_LD_ST_DEC_PT_39_39
  wire :TBL_LD_ST_DEC_PT_40_40
  wire :TBL_LD_ST_DEC_PT_41_41
  wire :TBL_LD_ST_DEC_PT_42_42
  wire :TBL_LD_ST_DEC_PT_43_43
  wire :TBL_LD_ST_DEC_PT_44_44
  wire :TBL_LD_ST_DEC_PT_45_45
  wire :TBL_LD_ST_DEC_PT_46_46
  wire :TBL_LD_ST_DEC_PT_47_47
  wire :TBL_LD_ST_DEC_PT_48_48
  wire :TBL_LD_ST_DEC_PT_49_49
  wire :TBL_LD_ST_DEC_PT_50_50
  wire :TBL_LD_ST_DEC_PT_51_51
  wire :TBL_LD_ST_DEC_PT_52_52
  wire :TBL_LD_ST_DEC_PT_53_53
  wire :TBL_LD_ST_DEC_PT_54_54
  wire :TBL_LD_ST_DEC_PT_55_55
  wire :TBL_LD_ST_DEC_PT_56_56
  wire :TBL_LD_ST_DEC_PT_57_57
  wire :TBL_LD_ST_DEC_PT_58_58
  wire :TBL_LD_ST_DEC_PT_59_59
  wire :TBL_LD_ST_DEC_PT_60_60
  wire :TBL_LD_ST_DEC_PT_61_61
  wire :TBL_LD_ST_DEC_PT_62_62
  wire :TBL_LD_ST_DEC_PT_63_63
  wire :TBL_LD_ST_DEC_PT_64_64
  wire :TBL_LD_ST_DEC_PT_65_65
  wire :TBL_LD_ST_DEC_PT_66_66
  wire :TBL_LD_ST_DEC_PT_67_67
  wire :TBL_LD_ST_DEC_PT_68_68
  wire :TBL_LD_ST_DEC_PT_69_69
  wire :TBL_LD_ST_DEC_PT_70_70
  wire :TBL_LD_ST_DEC_PT_71_71
  wire :TBL_LD_ST_DEC_PT_72_72
  wire :TBL_LD_ST_DEC_PT_73_73
  wire :TBL_LD_ST_DEC_PT_74_74
  wire :TBL_LD_ST_DEC_PT_75_75
  wire :TBL_LD_ST_DEC_PT_76_76
  wire :TBL_LD_ST_DEC_PT_77_77
  wire :TBL_LD_ST_DEC_PT_78_78

  instance :axu, LqAxuDec
  port :rv_lq_ex0_instr => [:axu, :lq_au_ex0_instr]
  port :ex1_vld_q => [:axu, :lq_au_ex1_vld]
  port :ex1_tid_q => [:axu, :lq_au_ex1_tid]
  port :ex1_instr_q => [:axu, :lq_au_ex1_instr]
  port :ex1_t3_wa_q => [:axu, :lq_au_ex1_t3_p]
  port [:axu, :au_lq_ex0_extload] => :au_lq_ex0_extload
  port [:axu, :au_lq_ex0_extstore] => :au_lq_ex0_extstore
  port [:axu, :au_lq_ex0_mftgpr] => :au_lq_ex0_mftgpr
  port [:axu, :au_lq_ex1_ldst_v] => :au_lq_ex1_ldst_v
  port [:axu, :au_lq_ex1_st_v] => :au_lq_ex1_st_v
  port [:axu, :au_lq_ex1_ldst_size] => :au_lq_ex1_ldst_size
  port [:axu, :au_lq_ex1_ldst_update] => :au_lq_ex1_ldst_update
  port [:axu, :au_lq_ex1_mftgpr] => :au_lq_ex1_mftgpr
  port [:axu, :au_lq_ex1_mffgpr] => :au_lq_ex1_mffgpr
  port [:axu, :au_lq_ex1_movedp] => :au_lq_ex1_movedp
  port [:axu, :au_lq_ex1_ldst_tag] => :au_lq_ex1_ldst_tag
  port [:axu, :au_lq_ex1_ldst_dimm] => :au_lq_ex1_ldst_dimm
  port [:axu, :au_lq_ex1_ldst_indexed] => :au_lq_ex1_ldst_indexed
  port [:axu, :au_lq_ex1_ldst_forcealign] => :au_lq_ex1_ldst_forcealign
  port [:axu, :au_lq_ex1_ldst_forceexcept] => :au_lq_ex1_ldst_forceexcept
  port [:axu, :au_lq_ex1_ldst_priv] => :au_lq_ex1_ldst_priv
  port [:axu, :au_lq_ex1_instr_type] => :au_lq_ex1_instr_type

  instance :spr_msr_gs_latch, TriRlmregP29
  port :vdd => [:spr_msr_gs_latch, :vd]
  port :gnd => [:spr_msr_gs_latch, :gd]
  port :clk => [:spr_msr_gs_latch, :clk]
  port :rst => [:spr_msr_gs_latch, :rst]
  port :tiup => [:spr_msr_gs_latch, :act]
  port :func_sl_force => [:spr_msr_gs_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_gs_latch, :thold_b]
  port :d_mode_dc => [:spr_msr_gs_latch, :d_mode]
  port :sg_0 => [:spr_msr_gs_latch, :sg]
  port :delay_lclkr_dc => [:spr_msr_gs_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_gs_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_gs_latch, :mpw2_b]
  port :spr_msr_gs_latch_scin => [:spr_msr_gs_latch, :scin]
  port :spr_msr_gs_d => [:spr_msr_gs_latch, :din]
  port [:spr_msr_gs_latch, :scout] => :spr_msr_gs_latch_scout
  port [:spr_msr_gs_latch, :dout] => :spr_msr_gs_q

  instance :spr_msr_pr_latch, TriRlmregP29
  port :vdd => [:spr_msr_pr_latch, :vd]
  port :gnd => [:spr_msr_pr_latch, :gd]
  port :clk => [:spr_msr_pr_latch, :clk]
  port :rst => [:spr_msr_pr_latch, :rst]
  port :tiup => [:spr_msr_pr_latch, :act]
  port :func_sl_force => [:spr_msr_pr_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_pr_latch, :thold_b]
  port :d_mode_dc => [:spr_msr_pr_latch, :d_mode]
  port :sg_0 => [:spr_msr_pr_latch, :sg]
  port :delay_lclkr_dc => [:spr_msr_pr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_pr_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_pr_latch, :mpw2_b]
  port :spr_msr_pr_latch_scin => [:spr_msr_pr_latch, :scin]
  port :spr_msr_pr_d => [:spr_msr_pr_latch, :din]
  port [:spr_msr_pr_latch, :scout] => :spr_msr_pr_latch_scout
  port [:spr_msr_pr_latch, :dout] => :spr_msr_pr_q

  instance :spr_msr_ucle_latch, TriRlmregP29
  port :vdd => [:spr_msr_ucle_latch, :vd]
  port :gnd => [:spr_msr_ucle_latch, :gd]
  port :clk => [:spr_msr_ucle_latch, :clk]
  port :rst => [:spr_msr_ucle_latch, :rst]
  port :tiup => [:spr_msr_ucle_latch, :act]
  port :func_sl_force => [:spr_msr_ucle_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_msr_ucle_latch, :thold_b]
  port :d_mode_dc => [:spr_msr_ucle_latch, :d_mode]
  port :sg_0 => [:spr_msr_ucle_latch, :sg]
  port :delay_lclkr_dc => [:spr_msr_ucle_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msr_ucle_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_msr_ucle_latch, :mpw2_b]
  port :spr_msr_ucle_latch_scin => [:spr_msr_ucle_latch, :scin]
  port :spr_msr_ucle_d => [:spr_msr_ucle_latch, :din]
  port [:spr_msr_ucle_latch, :scout] => :spr_msr_ucle_latch_scout
  port [:spr_msr_ucle_latch, :dout] => :spr_msr_ucle_q

  instance :spr_msrp_uclep_latch, TriRlmregP29
  port :vdd => [:spr_msrp_uclep_latch, :vd]
  port :gnd => [:spr_msrp_uclep_latch, :gd]
  port :clk => [:spr_msrp_uclep_latch, :clk]
  port :rst => [:spr_msrp_uclep_latch, :rst]
  port :tiup => [:spr_msrp_uclep_latch, :act]
  port :func_sl_force => [:spr_msrp_uclep_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_msrp_uclep_latch, :thold_b]
  port :d_mode_dc => [:spr_msrp_uclep_latch, :d_mode]
  port :sg_0 => [:spr_msrp_uclep_latch, :sg]
  port :delay_lclkr_dc => [:spr_msrp_uclep_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_msrp_uclep_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_msrp_uclep_latch, :mpw2_b]
  port :spr_msrp_uclep_latch_scin => [:spr_msrp_uclep_latch, :scin]
  port :spr_msrp_uclep_d => [:spr_msrp_uclep_latch, :din]
  port [:spr_msrp_uclep_latch, :scout] => :spr_msrp_uclep_latch_scout
  port [:spr_msrp_uclep_latch, :dout] => :spr_msrp_uclep_q

  instance :spr_ccr2_en_pc_latch, TriRlmlatchP
  port :vdd => [:spr_ccr2_en_pc_latch, :vd]
  port :gnd => [:spr_ccr2_en_pc_latch, :gd]
  port :clk => [:spr_ccr2_en_pc_latch, :clk]
  port :rst => [:spr_ccr2_en_pc_latch, :rst]
  port :tiup => [:spr_ccr2_en_pc_latch, :act]
  port :func_sl_force => [:spr_ccr2_en_pc_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_en_pc_latch, :thold_b]
  port :d_mode_dc => [:spr_ccr2_en_pc_latch, :d_mode]
  port :sg_0 => [:spr_ccr2_en_pc_latch, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_en_pc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_en_pc_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_en_pc_latch, :mpw2_b]
  port :spr_ccr2_en_pc_latch_scin => [:spr_ccr2_en_pc_latch, :scin]
  port :spr_ccr2_en_pc_d => [:spr_ccr2_en_pc_latch, :din]
  port [:spr_ccr2_en_pc_latch, :scout] => :spr_ccr2_en_pc_latch_scout
  port [:spr_ccr2_en_pc_latch, :dout] => :spr_ccr2_en_pc_q

  instance :spr_ccr2_en_ditc_latch, TriRlmlatchP
  port :vdd => [:spr_ccr2_en_ditc_latch, :vd]
  port :gnd => [:spr_ccr2_en_ditc_latch, :gd]
  port :clk => [:spr_ccr2_en_ditc_latch, :clk]
  port :rst => [:spr_ccr2_en_ditc_latch, :rst]
  port :tiup => [:spr_ccr2_en_ditc_latch, :act]
  port :func_sl_force => [:spr_ccr2_en_ditc_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_en_ditc_latch, :thold_b]
  port :d_mode_dc => [:spr_ccr2_en_ditc_latch, :d_mode]
  port :sg_0 => [:spr_ccr2_en_ditc_latch, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_en_ditc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_en_ditc_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_en_ditc_latch, :mpw2_b]
  port :spr_ccr2_en_ditc_latch_scin => [:spr_ccr2_en_ditc_latch, :scin]
  port :spr_ccr2_en_ditc_d => [:spr_ccr2_en_ditc_latch, :din]
  port [:spr_ccr2_en_ditc_latch, :scout] => :spr_ccr2_en_ditc_latch_scout
  port [:spr_ccr2_en_ditc_latch, :dout] => :spr_ccr2_en_ditc_q

  instance :spr_ccr2_en_icswx_latch, TriRlmlatchP
  port :vdd => [:spr_ccr2_en_icswx_latch, :vd]
  port :gnd => [:spr_ccr2_en_icswx_latch, :gd]
  port :clk => [:spr_ccr2_en_icswx_latch, :clk]
  port :rst => [:spr_ccr2_en_icswx_latch, :rst]
  port :tiup => [:spr_ccr2_en_icswx_latch, :act]
  port :func_sl_force => [:spr_ccr2_en_icswx_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_ccr2_en_icswx_latch, :thold_b]
  port :d_mode_dc => [:spr_ccr2_en_icswx_latch, :d_mode]
  port :sg_0 => [:spr_ccr2_en_icswx_latch, :sg]
  port :delay_lclkr_dc => [:spr_ccr2_en_icswx_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_ccr2_en_icswx_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_ccr2_en_icswx_latch, :mpw2_b]
  port :spr_ccr2_en_icswx_latch_scin => [:spr_ccr2_en_icswx_latch, :scin]
  port :spr_ccr2_en_icswx_d => [:spr_ccr2_en_icswx_latch, :din]
  port [:spr_ccr2_en_icswx_latch, :scout] => :spr_ccr2_en_icswx_latch_scout
  port [:spr_ccr2_en_icswx_latch, :dout] => :spr_ccr2_en_icswx_q

  instance :ex0_vld_latch, TriRlmlatchP
  port :vdd => [:ex0_vld_latch, :vd]
  port :gnd => [:ex0_vld_latch, :gd]
  port :clk => [:ex0_vld_latch, :clk]
  port :rst => [:ex0_vld_latch, :rst]
  port :tiup => [:ex0_vld_latch, :act]
  port :func_sl_force => [:ex0_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex0_vld_latch, :thold_b]
  port :d_mode_dc => [:ex0_vld_latch, :d_mode]
  port :sg_0 => [:ex0_vld_latch, :sg]
  port :delay_lclkr_dc => [:ex0_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_vld_latch, :mpw2_b]
  port :ex0_vld_latch_scin => [:ex0_vld_latch, :scin]
  port :ex0_vld_d => [:ex0_vld_latch, :din]
  port [:ex0_vld_latch, :scout] => :ex0_vld_latch_scout
  port [:ex0_vld_latch, :dout] => :ex0_vld_q

  instance :ex1_vld_latch, TriRlmlatchP
  port :vdd => [:ex1_vld_latch, :vd]
  port :gnd => [:ex1_vld_latch, :gd]
  port :clk => [:ex1_vld_latch, :clk]
  port :rst => [:ex1_vld_latch, :rst]
  port :tiup => [:ex1_vld_latch, :act]
  port :func_sl_force => [:ex1_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_vld_latch, :thold_b]
  port :d_mode_dc => [:ex1_vld_latch, :d_mode]
  port :sg_0 => [:ex1_vld_latch, :sg]
  port :delay_lclkr_dc => [:ex1_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_vld_latch, :mpw2_b]
  port :ex1_vld_latch_scin => [:ex1_vld_latch, :scin]
  port :ex1_vld_d => [:ex1_vld_latch, :din]
  port [:ex1_vld_latch, :scout] => :ex1_vld_latch_scout
  port [:ex1_vld_latch, :dout] => :ex1_vld_q

  instance :ex2_vld_latch, TriRlmlatchP
  port :vdd => [:ex2_vld_latch, :vd]
  port :gnd => [:ex2_vld_latch, :gd]
  port :clk => [:ex2_vld_latch, :clk]
  port :rst => [:ex2_vld_latch, :rst]
  port :tiup => [:ex2_vld_latch, :act]
  port :func_sl_force => [:ex2_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_vld_latch, :thold_b]
  port :d_mode_dc => [:ex2_vld_latch, :d_mode]
  port :sg_0 => [:ex2_vld_latch, :sg]
  port :delay_lclkr_dc => [:ex2_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_vld_latch, :mpw2_b]
  port :ex2_vld_latch_scin => [:ex2_vld_latch, :scin]
  port :ex2_vld_d => [:ex2_vld_latch, :din]
  port [:ex2_vld_latch, :scout] => :ex2_vld_latch_scout
  port [:ex2_vld_latch, :dout] => :ex2_vld_q

  instance :ex3_vld_latch, TriRlmlatchP
  port :vdd => [:ex3_vld_latch, :vd]
  port :gnd => [:ex3_vld_latch, :gd]
  port :clk => [:ex3_vld_latch, :clk]
  port :rst => [:ex3_vld_latch, :rst]
  port :tiup => [:ex3_vld_latch, :act]
  port :func_sl_force => [:ex3_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_vld_latch, :thold_b]
  port :d_mode_dc => [:ex3_vld_latch, :d_mode]
  port :sg_0 => [:ex3_vld_latch, :sg]
  port :delay_lclkr_dc => [:ex3_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_vld_latch, :mpw2_b]
  port :ex3_vld_latch_scin => [:ex3_vld_latch, :scin]
  port :ex3_vld_d => [:ex3_vld_latch, :din]
  port [:ex3_vld_latch, :scout] => :ex3_vld_latch_scout
  port [:ex3_vld_latch, :dout] => :ex3_vld_q

  instance :ex4_vld_latch, TriRlmlatchP
  port :vdd => [:ex4_vld_latch, :vd]
  port :gnd => [:ex4_vld_latch, :gd]
  port :clk => [:ex4_vld_latch, :clk]
  port :rst => [:ex4_vld_latch, :rst]
  port :tiup => [:ex4_vld_latch, :act]
  port :func_sl_force => [:ex4_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_vld_latch, :thold_b]
  port :d_mode_dc => [:ex4_vld_latch, :d_mode]
  port :sg_0 => [:ex4_vld_latch, :sg]
  port :delay_lclkr_dc => [:ex4_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_vld_latch, :mpw2_b]
  port :ex4_vld_latch_scin => [:ex4_vld_latch, :scin]
  port :ex4_vld_d => [:ex4_vld_latch, :din]
  port [:ex4_vld_latch, :scout] => :ex4_vld_latch_scout
  port [:ex4_vld_latch, :dout] => :ex4_vld_q

  instance :ex5_vld_latch, TriRlmlatchP
  port :vdd => [:ex5_vld_latch, :vd]
  port :gnd => [:ex5_vld_latch, :gd]
  port :clk => [:ex5_vld_latch, :clk]
  port :rst => [:ex5_vld_latch, :rst]
  port :tiup => [:ex5_vld_latch, :act]
  port :func_sl_force => [:ex5_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_vld_latch, :thold_b]
  port :d_mode_dc => [:ex5_vld_latch, :d_mode]
  port :sg_0 => [:ex5_vld_latch, :sg]
  port :delay_lclkr_dc => [:ex5_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_vld_latch, :mpw2_b]
  port :ex5_vld_latch_scin => [:ex5_vld_latch, :scin]
  port :ex5_vld_d => [:ex5_vld_latch, :din]
  port [:ex5_vld_latch, :scout] => :ex5_vld_latch_scout
  port [:ex5_vld_latch, :dout] => :ex5_vld_q

  instance :ex0_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex0_stg_act_latch, :vd]
  port :gnd => [:ex0_stg_act_latch, :gd]
  port :clk => [:ex0_stg_act_latch, :clk]
  port :rst => [:ex0_stg_act_latch, :rst]
  port :tiup => [:ex0_stg_act_latch, :act]
  port :func_sl_force => [:ex0_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex0_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex0_stg_act_latch, :d_mode]
  port :sg_0 => [:ex0_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex0_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_stg_act_latch, :mpw2_b]
  port :ex0_stg_act_latch_scin => [:ex0_stg_act_latch, :scin]
  port :ex0_stg_act_d => [:ex0_stg_act_latch, :din]
  port [:ex0_stg_act_latch, :scout] => :ex0_stg_act_latch_scout
  port [:ex0_stg_act_latch, :dout] => :ex0_stg_act_q

  instance :ex1_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex1_stg_act_latch, :vd]
  port :gnd => [:ex1_stg_act_latch, :gd]
  port :clk => [:ex1_stg_act_latch, :clk]
  port :rst => [:ex1_stg_act_latch, :rst]
  port :tiup => [:ex1_stg_act_latch, :act]
  port :func_sl_force => [:ex1_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex1_stg_act_latch, :d_mode]
  port :sg_0 => [:ex1_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex1_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_stg_act_latch, :mpw2_b]
  port :ex1_stg_act_latch_scin => [:ex1_stg_act_latch, :scin]
  port :ex1_stg_act_d => [:ex1_stg_act_latch, :din]
  port [:ex1_stg_act_latch, :scout] => :ex1_stg_act_latch_scout
  port [:ex1_stg_act_latch, :dout] => :ex1_stg_act_q

  instance :ex2_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex2_stg_act_latch, :vd]
  port :gnd => [:ex2_stg_act_latch, :gd]
  port :clk => [:ex2_stg_act_latch, :clk]
  port :rst => [:ex2_stg_act_latch, :rst]
  port :tiup => [:ex2_stg_act_latch, :act]
  port :func_sl_force => [:ex2_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex2_stg_act_latch, :d_mode]
  port :sg_0 => [:ex2_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex2_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_stg_act_latch, :mpw2_b]
  port :ex2_stg_act_latch_scin => [:ex2_stg_act_latch, :scin]
  port :ex2_stg_act_d => [:ex2_stg_act_latch, :din]
  port [:ex2_stg_act_latch, :scout] => :ex2_stg_act_latch_scout
  port [:ex2_stg_act_latch, :dout] => :ex2_stg_act_q

  instance :ex3_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex3_stg_act_latch, :vd]
  port :gnd => [:ex3_stg_act_latch, :gd]
  port :clk => [:ex3_stg_act_latch, :clk]
  port :rst => [:ex3_stg_act_latch, :rst]
  port :tiup => [:ex3_stg_act_latch, :act]
  port :func_sl_force => [:ex3_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex3_stg_act_latch, :d_mode]
  port :sg_0 => [:ex3_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex3_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_stg_act_latch, :mpw2_b]
  port :ex3_stg_act_latch_scin => [:ex3_stg_act_latch, :scin]
  port :ex3_stg_act_d => [:ex3_stg_act_latch, :din]
  port [:ex3_stg_act_latch, :scout] => :ex3_stg_act_latch_scout
  port [:ex3_stg_act_latch, :dout] => :ex3_stg_act_q

  instance :ex4_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex4_stg_act_latch, :vd]
  port :gnd => [:ex4_stg_act_latch, :gd]
  port :clk => [:ex4_stg_act_latch, :clk]
  port :rst => [:ex4_stg_act_latch, :rst]
  port :tiup => [:ex4_stg_act_latch, :act]
  port :func_sl_force => [:ex4_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex4_stg_act_latch, :d_mode]
  port :sg_0 => [:ex4_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex4_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_stg_act_latch, :mpw2_b]
  port :ex4_stg_act_latch_scin => [:ex4_stg_act_latch, :scin]
  port :ex4_stg_act_d => [:ex4_stg_act_latch, :din]
  port [:ex4_stg_act_latch, :scout] => :ex4_stg_act_latch_scout
  port [:ex4_stg_act_latch, :dout] => :ex4_stg_act_q

  instance :ex5_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex5_stg_act_latch, :vd]
  port :gnd => [:ex5_stg_act_latch, :gd]
  port :clk => [:ex5_stg_act_latch, :clk]
  port :rst => [:ex5_stg_act_latch, :rst]
  port :tiup => [:ex5_stg_act_latch, :act]
  port :func_sl_force => [:ex5_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex5_stg_act_latch, :d_mode]
  port :sg_0 => [:ex5_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex5_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_stg_act_latch, :mpw2_b]
  port :ex5_stg_act_latch_scin => [:ex5_stg_act_latch, :scin]
  port :ex5_stg_act_d => [:ex5_stg_act_latch, :din]
  port [:ex5_stg_act_latch, :scout] => :ex5_stg_act_latch_scout
  port [:ex5_stg_act_latch, :dout] => :ex5_stg_act_q

  instance :ex6_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex6_stg_act_latch, :vd]
  port :gnd => [:ex6_stg_act_latch, :gd]
  port :clk => [:ex6_stg_act_latch, :clk]
  port :rst => [:ex6_stg_act_latch, :rst]
  port :tiup => [:ex6_stg_act_latch, :act]
  port :func_sl_force => [:ex6_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex6_stg_act_latch, :d_mode]
  port :sg_0 => [:ex6_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex6_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_stg_act_latch, :mpw2_b]
  port :ex6_stg_act_latch_scin => [:ex6_stg_act_latch, :scin]
  port :ex6_stg_act_d => [:ex6_stg_act_latch, :din]
  port [:ex6_stg_act_latch, :scout] => :ex6_stg_act_latch_scout
  port [:ex6_stg_act_latch, :dout] => :ex6_stg_act_q

  instance :ex7_stg_act_latch, TriRlmlatchP
  port :vdd => [:ex7_stg_act_latch, :vd]
  port :gnd => [:ex7_stg_act_latch, :gd]
  port :clk => [:ex7_stg_act_latch, :clk]
  port :rst => [:ex7_stg_act_latch, :rst]
  port :tiup => [:ex7_stg_act_latch, :act]
  port :func_sl_force => [:ex7_stg_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_stg_act_latch, :thold_b]
  port :d_mode_dc => [:ex7_stg_act_latch, :d_mode]
  port :sg_0 => [:ex7_stg_act_latch, :sg]
  port :delay_lclkr_dc => [:ex7_stg_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_stg_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_stg_act_latch, :mpw2_b]
  port :ex7_stg_act_latch_scin => [:ex7_stg_act_latch, :scin]
  port :ex7_stg_act_d => [:ex7_stg_act_latch, :din]
  port [:ex7_stg_act_latch, :scout] => :ex7_stg_act_latch_scout
  port [:ex7_stg_act_latch, :dout] => :ex7_stg_act_q

  instance :ex1_ucode_latch, TriRlmregP13
  port :vdd => [:ex1_ucode_latch, :vd]
  port :gnd => [:ex1_ucode_latch, :gd]
  port :clk => [:ex1_ucode_latch, :clk]
  port :rst => [:ex1_ucode_latch, :rst]
  port :ex0_stg_act_q => [:ex1_ucode_latch, :act]
  port :func_sl_force => [:ex1_ucode_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ucode_latch, :thold_b]
  port :d_mode_dc => [:ex1_ucode_latch, :d_mode]
  port :sg_0 => [:ex1_ucode_latch, :sg]
  port :delay_lclkr_dc => [:ex1_ucode_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_ucode_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_ucode_latch, :mpw2_b]
  port :ex1_ucode_latch_scin => [:ex1_ucode_latch, :scin]
  port :ex1_ucode_d => [:ex1_ucode_latch, :din]
  port [:ex1_ucode_latch, :scout] => :ex1_ucode_latch_scout
  port [:ex1_ucode_latch, :dout] => :ex1_ucode_q

  instance :ex1_ucode_cnt_latch, TriRlmregP22
  port :vdd => [:ex1_ucode_cnt_latch, :vd]
  port :gnd => [:ex1_ucode_cnt_latch, :gd]
  port :clk => [:ex1_ucode_cnt_latch, :clk]
  port :rst => [:ex1_ucode_cnt_latch, :rst]
  port :ex0_stg_act_q => [:ex1_ucode_cnt_latch, :act]
  port :func_sl_force => [:ex1_ucode_cnt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ucode_cnt_latch, :thold_b]
  port :d_mode_dc => [:ex1_ucode_cnt_latch, :d_mode]
  port :sg_0 => [:ex1_ucode_cnt_latch, :sg]
  port :delay_lclkr_dc => [:ex1_ucode_cnt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_ucode_cnt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_ucode_cnt_latch, :mpw2_b]
  port :ex1_ucode_cnt_latch_scin => [:ex1_ucode_cnt_latch, :scin]
  port :ex1_ucode_cnt_d => [:ex1_ucode_cnt_latch, :din]
  port [:ex1_ucode_cnt_latch, :scout] => :ex1_ucode_cnt_latch_scout
  port [:ex1_ucode_cnt_latch, :dout] => :ex1_ucode_cnt_q

  instance :ex1_instr_latch, TriRlmregP26
  port :vdd => [:ex1_instr_latch, :vd]
  port :gnd => [:ex1_instr_latch, :gd]
  port :clk => [:ex1_instr_latch, :clk]
  port :rst => [:ex1_instr_latch, :rst]
  port :tiup => [:ex1_instr_latch, :act]
  port :func_sl_force => [:ex1_instr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_instr_latch, :thold_b]
  port :d_mode_dc => [:ex1_instr_latch, :d_mode]
  port :sg_0 => [:ex1_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex1_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_instr_latch, :mpw2_b]
  port :ex1_instr_latch_scin => [:ex1_instr_latch, :scin]
  port :ex1_instr_d => [:ex1_instr_latch, :din]
  port [:ex1_instr_latch, :scout] => :ex1_instr_latch_scout
  port [:ex1_instr_latch, :dout] => :ex1_instr_q

  instance :ex2_is_any_load_dac_latch, TriRlmlatchP
  port :vdd => [:ex2_is_any_load_dac_latch, :vd]
  port :gnd => [:ex2_is_any_load_dac_latch, :gd]
  port :clk => [:ex2_is_any_load_dac_latch, :clk]
  port :rst => [:ex2_is_any_load_dac_latch, :rst]
  port :ex1_stg_act_q => [:ex2_is_any_load_dac_latch, :act]
  port :func_sl_force => [:ex2_is_any_load_dac_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_any_load_dac_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_any_load_dac_latch, :d_mode]
  port :sg_0 => [:ex2_is_any_load_dac_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_any_load_dac_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_any_load_dac_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_any_load_dac_latch, :mpw2_b]
  port :ex2_is_any_load_dac_latch_scin => [:ex2_is_any_load_dac_latch, :scin]
  port :ex2_is_any_load_dac_d => [:ex2_is_any_load_dac_latch, :din]
  port [:ex2_is_any_load_dac_latch, :scout] => :ex2_is_any_load_dac_latch_scout
  port [:ex2_is_any_load_dac_latch, :dout] => :ex2_is_any_load_dac_q

  instance :ex2_is_any_store_dac_latch, TriRlmlatchP
  port :vdd => [:ex2_is_any_store_dac_latch, :vd]
  port :gnd => [:ex2_is_any_store_dac_latch, :gd]
  port :clk => [:ex2_is_any_store_dac_latch, :clk]
  port :rst => [:ex2_is_any_store_dac_latch, :rst]
  port :ex1_stg_act_q => [:ex2_is_any_store_dac_latch, :act]
  port :func_sl_force => [:ex2_is_any_store_dac_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_is_any_store_dac_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_any_store_dac_latch, :d_mode]
  port :sg_0 => [:ex2_is_any_store_dac_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_any_store_dac_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_any_store_dac_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_any_store_dac_latch, :mpw2_b]
  port :ex2_is_any_store_dac_latch_scin => [:ex2_is_any_store_dac_latch, :scin]
  port :ex2_is_any_store_dac_d => [:ex2_is_any_store_dac_latch, :din]
  port [:ex2_is_any_store_dac_latch, :scout] => :ex2_is_any_store_dac_latch_scout
  port [:ex2_is_any_store_dac_latch, :dout] => :ex2_is_any_store_dac_q

  instance :ex2_dir_rd_act_latch, TriRlmlatchP
  port :vdd => [:ex2_dir_rd_act_latch, :vd]
  port :gnd => [:ex2_dir_rd_act_latch, :gd]
  port :clk => [:ex2_dir_rd_act_latch, :clk]
  port :rst => [:ex2_dir_rd_act_latch, :rst]
  port :tiup => [:ex2_dir_rd_act_latch, :act]
  port :func_slp_sl_force => [:ex2_dir_rd_act_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex2_dir_rd_act_latch, :thold_b]
  port :d_mode_dc => [:ex2_dir_rd_act_latch, :d_mode]
  port :sg_0 => [:ex2_dir_rd_act_latch, :sg]
  port :delay_lclkr_dc => [:ex2_dir_rd_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dir_rd_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dir_rd_act_latch, :mpw2_b]
  port :ex2_dir_rd_act_latch_scin => [:ex2_dir_rd_act_latch, :scin]
  port :ex2_dir_rd_act_d => [:ex2_dir_rd_act_latch, :din]
  port [:ex2_dir_rd_act_latch, :scout] => :ex2_dir_rd_act_latch_scout
  port [:ex2_dir_rd_act_latch, :dout] => :ex2_dir_rd_act_q

  instance :ex0_tid_latch, TriRlmregP29
  port :vdd => [:ex0_tid_latch, :vd]
  port :gnd => [:ex0_tid_latch, :gd]
  port :clk => [:ex0_tid_latch, :clk]
  port :rst => [:ex0_tid_latch, :rst]
  port :tiup => [:ex0_tid_latch, :act]
  port :func_sl_force => [:ex0_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex0_tid_latch, :thold_b]
  port :d_mode_dc => [:ex0_tid_latch, :d_mode]
  port :sg_0 => [:ex0_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex0_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_tid_latch, :mpw2_b]
  port :ex0_tid_latch_scin => [:ex0_tid_latch, :scin]
  port :rv_lq_vld => [:ex0_tid_latch, :din]
  port [:ex0_tid_latch, :scout] => :ex0_tid_latch_scout
  port [:ex0_tid_latch, :dout] => :ex0_tid_q

  instance :ex1_tid_latch, TriRlmregP29
  port :vdd => [:ex1_tid_latch, :vd]
  port :gnd => [:ex1_tid_latch, :gd]
  port :clk => [:ex1_tid_latch, :clk]
  port :rst => [:ex1_tid_latch, :rst]
  port :ex0_stq2_stg_act => [:ex1_tid_latch, :act]
  port :func_sl_force => [:ex1_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_tid_latch, :thold_b]
  port :d_mode_dc => [:ex1_tid_latch, :d_mode]
  port :sg_0 => [:ex1_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex1_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_tid_latch, :mpw2_b]
  port :ex1_tid_latch_scin => [:ex1_tid_latch, :scin]
  port :ex0_iss_stq2_tid => [:ex1_tid_latch, :din]
  port [:ex1_tid_latch, :scout] => :ex1_tid_latch_scout
  port [:ex1_tid_latch, :dout] => :ex1_tid_q

  instance :ex2_tid_latch, TriRlmregP29
  port :vdd => [:ex2_tid_latch, :vd]
  port :gnd => [:ex2_tid_latch, :gd]
  port :clk => [:ex2_tid_latch, :clk]
  port :rst => [:ex2_tid_latch, :rst]
  port :ex2_stg_act_d => [:ex2_tid_latch, :act]
  port :func_sl_force => [:ex2_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_tid_latch, :thold_b]
  port :d_mode_dc => [:ex2_tid_latch, :d_mode]
  port :sg_0 => [:ex2_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex2_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_tid_latch, :mpw2_b]
  port :ex2_tid_latch_scin => [:ex2_tid_latch, :scin]
  port :ex1_tid => [:ex2_tid_latch, :din]
  port [:ex2_tid_latch, :scout] => :ex2_tid_latch_scout
  port [:ex2_tid_latch, :dout] => :ex2_tid_q

  instance :ex3_tid_latch, TriRlmregP29
  port :vdd => [:ex3_tid_latch, :vd]
  port :gnd => [:ex3_tid_latch, :gd]
  port :clk => [:ex3_tid_latch, :clk]
  port :rst => [:ex3_tid_latch, :rst]
  port :ex2_stg_act_q => [:ex3_tid_latch, :act]
  port :func_sl_force => [:ex3_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_tid_latch, :thold_b]
  port :d_mode_dc => [:ex3_tid_latch, :d_mode]
  port :sg_0 => [:ex3_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex3_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_tid_latch, :mpw2_b]
  port :ex3_tid_latch_scin => [:ex3_tid_latch, :scin]
  port :ex2_tid_q => [:ex3_tid_latch, :din]
  port [:ex3_tid_latch, :scout] => :ex3_tid_latch_scout
  port [:ex3_tid_latch, :dout] => :ex3_tid_q

  instance :ex4_tid_latch, TriRlmregP29
  port :vdd => [:ex4_tid_latch, :vd]
  port :gnd => [:ex4_tid_latch, :gd]
  port :clk => [:ex4_tid_latch, :clk]
  port :rst => [:ex4_tid_latch, :rst]
  port :ex3_stg_act_q => [:ex4_tid_latch, :act]
  port :func_sl_force => [:ex4_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_tid_latch, :thold_b]
  port :d_mode_dc => [:ex4_tid_latch, :d_mode]
  port :sg_0 => [:ex4_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex4_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_tid_latch, :mpw2_b]
  port :ex4_tid_latch_scin => [:ex4_tid_latch, :scin]
  port :ex3_tid_q => [:ex4_tid_latch, :din]
  port [:ex4_tid_latch, :scout] => :ex4_tid_latch_scout
  port [:ex4_tid_latch, :dout] => :ex4_tid_q

  instance :ex1_s1_vld_latch, TriRlmlatchP
  port :vdd => [:ex1_s1_vld_latch, :vd]
  port :gnd => [:ex1_s1_vld_latch, :gd]
  port :clk => [:ex1_s1_vld_latch, :clk]
  port :rst => [:ex1_s1_vld_latch, :rst]
  port :ex0_stg_act_q => [:ex1_s1_vld_latch, :act]
  port :func_sl_force => [:ex1_s1_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s1_vld_latch, :thold_b]
  port :d_mode_dc => [:ex1_s1_vld_latch, :d_mode]
  port :sg_0 => [:ex1_s1_vld_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s1_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s1_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s1_vld_latch, :mpw2_b]
  port :ex1_s1_vld_latch_scin => [:ex1_s1_vld_latch, :scin]
  port :rv_lq_ex0_s1_v => [:ex1_s1_vld_latch, :din]
  port [:ex1_s1_vld_latch, :scout] => :ex1_s1_vld_latch_scout
  port [:ex1_s1_vld_latch, :dout] => :ex1_s1_vld_q

  instance :ex1_s2_vld_latch, TriRlmlatchP
  port :vdd => [:ex1_s2_vld_latch, :vd]
  port :gnd => [:ex1_s2_vld_latch, :gd]
  port :clk => [:ex1_s2_vld_latch, :clk]
  port :rst => [:ex1_s2_vld_latch, :rst]
  port :ex0_stg_act_q => [:ex1_s2_vld_latch, :act]
  port :func_sl_force => [:ex1_s2_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_s2_vld_latch, :thold_b]
  port :d_mode_dc => [:ex1_s2_vld_latch, :d_mode]
  port :sg_0 => [:ex1_s2_vld_latch, :sg]
  port :delay_lclkr_dc => [:ex1_s2_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_s2_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_s2_vld_latch, :mpw2_b]
  port :ex1_s2_vld_latch_scin => [:ex1_s2_vld_latch, :scin]
  port :rv_lq_ex0_s2_v => [:ex1_s2_vld_latch, :din]
  port [:ex1_s2_vld_latch, :scout] => :ex1_s2_vld_latch_scout
  port [:ex1_s2_vld_latch, :dout] => :ex1_s2_vld_q

  instance :ex1_t1_we_latch, TriRlmlatchP
  port :vdd => [:ex1_t1_we_latch, :vd]
  port :gnd => [:ex1_t1_we_latch, :gd]
  port :clk => [:ex1_t1_we_latch, :clk]
  port :rst => [:ex1_t1_we_latch, :rst]
  port :tiup => [:ex1_t1_we_latch, :act]
  port :func_sl_force => [:ex1_t1_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t1_we_latch, :thold_b]
  port :d_mode_dc => [:ex1_t1_we_latch, :d_mode]
  port :sg_0 => [:ex1_t1_we_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t1_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t1_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t1_we_latch, :mpw2_b]
  port :ex1_t1_we_latch_scin => [:ex1_t1_we_latch, :scin]
  port :ex1_t1_we_d => [:ex1_t1_we_latch, :din]
  port [:ex1_t1_we_latch, :scout] => :ex1_t1_we_latch_scout
  port [:ex1_t1_we_latch, :dout] => :ex1_t1_we_q

  instance :ex2_t1_we_latch, TriRlmlatchP
  port :vdd => [:ex2_t1_we_latch, :vd]
  port :gnd => [:ex2_t1_we_latch, :gd]
  port :clk => [:ex2_t1_we_latch, :clk]
  port :rst => [:ex2_t1_we_latch, :rst]
  port :tiup => [:ex2_t1_we_latch, :act]
  port :func_sl_force => [:ex2_t1_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_t1_we_latch, :thold_b]
  port :d_mode_dc => [:ex2_t1_we_latch, :d_mode]
  port :sg_0 => [:ex2_t1_we_latch, :sg]
  port :delay_lclkr_dc => [:ex2_t1_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_t1_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_t1_we_latch, :mpw2_b]
  port :ex2_t1_we_latch_scin => [:ex2_t1_we_latch, :scin]
  port :ex2_t1_we_d => [:ex2_t1_we_latch, :din]
  port [:ex2_t1_we_latch, :scout] => :ex2_t1_we_latch_scout
  port [:ex2_t1_we_latch, :dout] => :ex2_t1_we_q

  instance :ex3_t1_we_latch, TriRlmlatchP
  port :vdd => [:ex3_t1_we_latch, :vd]
  port :gnd => [:ex3_t1_we_latch, :gd]
  port :clk => [:ex3_t1_we_latch, :clk]
  port :rst => [:ex3_t1_we_latch, :rst]
  port :tiup => [:ex3_t1_we_latch, :act]
  port :func_sl_force => [:ex3_t1_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_t1_we_latch, :thold_b]
  port :d_mode_dc => [:ex3_t1_we_latch, :d_mode]
  port :sg_0 => [:ex3_t1_we_latch, :sg]
  port :delay_lclkr_dc => [:ex3_t1_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_t1_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_t1_we_latch, :mpw2_b]
  port :ex3_t1_we_latch_scin => [:ex3_t1_we_latch, :scin]
  port :ex3_t1_we_d => [:ex3_t1_we_latch, :din]
  port [:ex3_t1_we_latch, :scout] => :ex3_t1_we_latch_scout
  port [:ex3_t1_we_latch, :dout] => :ex3_t1_we_q

  instance :ex4_t1_we_latch, TriRlmlatchP
  port :vdd => [:ex4_t1_we_latch, :vd]
  port :gnd => [:ex4_t1_we_latch, :gd]
  port :clk => [:ex4_t1_we_latch, :clk]
  port :rst => [:ex4_t1_we_latch, :rst]
  port :tiup => [:ex4_t1_we_latch, :act]
  port :func_sl_force => [:ex4_t1_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_t1_we_latch, :thold_b]
  port :d_mode_dc => [:ex4_t1_we_latch, :d_mode]
  port :sg_0 => [:ex4_t1_we_latch, :sg]
  port :delay_lclkr_dc => [:ex4_t1_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_t1_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_t1_we_latch, :mpw2_b]
  port :ex4_t1_we_latch_scin => [:ex4_t1_we_latch, :scin]
  port :ex4_t1_we_d => [:ex4_t1_we_latch, :din]
  port [:ex4_t1_we_latch, :scout] => :ex4_t1_we_latch_scout
  port [:ex4_t1_we_latch, :dout] => :ex4_t1_we_q

  instance :ex5_t1_we_latch, TriRlmlatchP
  port :vdd => [:ex5_t1_we_latch, :vd]
  port :gnd => [:ex5_t1_we_latch, :gd]
  port :clk => [:ex5_t1_we_latch, :clk]
  port :rst => [:ex5_t1_we_latch, :rst]
  port :tiup => [:ex5_t1_we_latch, :act]
  port :func_sl_force => [:ex5_t1_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_t1_we_latch, :thold_b]
  port :d_mode_dc => [:ex5_t1_we_latch, :d_mode]
  port :sg_0 => [:ex5_t1_we_latch, :sg]
  port :delay_lclkr_dc => [:ex5_t1_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_t1_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_t1_we_latch, :mpw2_b]
  port :ex5_t1_we_latch_scin => [:ex5_t1_we_latch, :scin]
  port :ex5_t1_we_d => [:ex5_t1_we_latch, :din]
  port [:ex5_t1_we_latch, :scout] => :ex5_t1_we_latch_scout
  port [:ex5_t1_we_latch, :dout] => :ex5_t1_we_q

  instance :ex6_t1_we_latch, TriRlmlatchP
  port :vdd => [:ex6_t1_we_latch, :vd]
  port :gnd => [:ex6_t1_we_latch, :gd]
  port :clk => [:ex6_t1_we_latch, :clk]
  port :rst => [:ex6_t1_we_latch, :rst]
  port :tiup => [:ex6_t1_we_latch, :act]
  port :func_sl_force => [:ex6_t1_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_t1_we_latch, :thold_b]
  port :d_mode_dc => [:ex6_t1_we_latch, :d_mode]
  port :sg_0 => [:ex6_t1_we_latch, :sg]
  port :delay_lclkr_dc => [:ex6_t1_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_t1_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_t1_we_latch, :mpw2_b]
  port :ex6_t1_we_latch_scin => [:ex6_t1_we_latch, :scin]
  port :ex6_t1_we_d => [:ex6_t1_we_latch, :din]
  port [:ex6_t1_we_latch, :scout] => :ex6_t1_we_latch_scout
  port [:ex6_t1_we_latch, :dout] => :ex6_t1_we_q

  instance :lq_xu_ex5_act_latch, TriRlmlatchP
  port :vdd => [:lq_xu_ex5_act_latch, :vd]
  port :gnd => [:lq_xu_ex5_act_latch, :gd]
  port :clk => [:lq_xu_ex5_act_latch, :clk]
  port :rst => [:lq_xu_ex5_act_latch, :rst]
  port :tiup => [:lq_xu_ex5_act_latch, :act]
  port :func_sl_force => [:lq_xu_ex5_act_latch, :force_t]
  port :func_sl_thold_0_b => [:lq_xu_ex5_act_latch, :thold_b]
  port :d_mode_dc => [:lq_xu_ex5_act_latch, :d_mode]
  port :sg_0 => [:lq_xu_ex5_act_latch, :sg]
  port :delay_lclkr_dc => [:lq_xu_ex5_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_xu_ex5_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_xu_ex5_act_latch, :mpw2_b]
  port :lq_xu_ex5_act_latch_scin => [:lq_xu_ex5_act_latch, :scin]
  port :lq_xu_ex5_act_d => [:lq_xu_ex5_act_latch, :din]
  port [:lq_xu_ex5_act_latch, :scout] => :lq_xu_ex5_act_latch_scout
  port [:lq_xu_ex5_act_latch, :dout] => :lq_xu_ex5_act_q

  instance :ex1_t1_wa_latch, TriRlmregP3
  port :vdd => [:ex1_t1_wa_latch, :vd]
  port :gnd => [:ex1_t1_wa_latch, :gd]
  port :clk => [:ex1_t1_wa_latch, :clk]
  port :rst => [:ex1_t1_wa_latch, :rst]
  port :ex0_stg_act_q => [:ex1_t1_wa_latch, :act]
  port :func_sl_force => [:ex1_t1_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t1_wa_latch, :thold_b]
  port :d_mode_dc => [:ex1_t1_wa_latch, :d_mode]
  port :sg_0 => [:ex1_t1_wa_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t1_wa_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t1_wa_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t1_wa_latch, :mpw2_b]
  port :ex1_t1_wa_latch_scin => [:ex1_t1_wa_latch, :scin]
  port :rv_lq_ex0_t1_p => [:ex1_t1_wa_latch, :din]
  port [:ex1_t1_wa_latch, :scout] => :ex1_t1_wa_latch_scout
  port [:ex1_t1_wa_latch, :dout] => :ex1_t1_wa_q

  instance :ex1_t3_wa_latch, TriRlmregP3
  port :vdd => [:ex1_t3_wa_latch, :vd]
  port :gnd => [:ex1_t3_wa_latch, :gd]
  port :clk => [:ex1_t3_wa_latch, :clk]
  port :rst => [:ex1_t3_wa_latch, :rst]
  port :ex0_stg_act_q => [:ex1_t3_wa_latch, :act]
  port :func_sl_force => [:ex1_t3_wa_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_t3_wa_latch, :thold_b]
  port :d_mode_dc => [:ex1_t3_wa_latch, :d_mode]
  port :sg_0 => [:ex1_t3_wa_latch, :sg]
  port :delay_lclkr_dc => [:ex1_t3_wa_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_t3_wa_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_t3_wa_latch, :mpw2_b]
  port :ex1_t3_wa_latch_scin => [:ex1_t3_wa_latch, :scin]
  port :rv_lq_ex0_t3_p => [:ex1_t3_wa_latch, :din]
  port [:ex1_t3_wa_latch, :scout] => :ex1_t3_wa_latch_scout
  port [:ex1_t3_wa_latch, :dout] => :ex1_t3_wa_q

  instance :ex1_itag_latch, TriRlmregP31
  port :vdd => [:ex1_itag_latch, :vd]
  port :gnd => [:ex1_itag_latch, :gd]
  port :clk => [:ex1_itag_latch, :clk]
  port :rst => [:ex1_itag_latch, :rst]
  port :ex0_stq2_stg_act => [:ex1_itag_latch, :act]
  port :func_sl_force => [:ex1_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_itag_latch, :thold_b]
  port :d_mode_dc => [:ex1_itag_latch, :d_mode]
  port :sg_0 => [:ex1_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex1_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_itag_latch, :mpw2_b]
  port :ex1_itag_latch_scin => [:ex1_itag_latch, :scin]
  port :ex0_iss_stq2_itag => [:ex1_itag_latch, :din]
  port [:ex1_itag_latch, :scout] => :ex1_itag_latch_scout
  port [:ex1_itag_latch, :dout] => :ex1_itag_q

  instance :ex2_itag_latch, TriRlmregP31
  port :vdd => [:ex2_itag_latch, :vd]
  port :gnd => [:ex2_itag_latch, :gd]
  port :clk => [:ex2_itag_latch, :clk]
  port :rst => [:ex2_itag_latch, :rst]
  port :ex1_stq3_stg_act => [:ex2_itag_latch, :act]
  port :func_sl_force => [:ex2_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_itag_latch, :thold_b]
  port :d_mode_dc => [:ex2_itag_latch, :d_mode]
  port :sg_0 => [:ex2_itag_latch, :sg]
  port :delay_lclkr_dc => [:ex2_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_itag_latch, :mpw2_b]
  port :ex2_itag_latch_scin => [:ex2_itag_latch, :scin]
  port :ex1_itag => [:ex2_itag_latch, :din]
  port [:ex2_itag_latch, :scout] => :ex2_itag_latch_scout
  port [:ex2_itag_latch, :dout] => :ex2_itag_q

  instance :release_itag_latch, TriRlmregP31
  port :vdd => [:release_itag_latch, :vd]
  port :gnd => [:release_itag_latch, :gd]
  port :clk => [:release_itag_latch, :clk]
  port :rst => [:release_itag_latch, :rst]
  port :tiup => [:release_itag_latch, :act]
  port :func_sl_force => [:release_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:release_itag_latch, :thold_b]
  port :d_mode_dc => [:release_itag_latch, :d_mode]
  port :sg_0 => [:release_itag_latch, :sg]
  port :delay_lclkr_dc => [:release_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:release_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:release_itag_latch, :mpw2_b]
  port :release_itag_latch_scin => [:release_itag_latch, :scin]
  port :release_itag_d => [:release_itag_latch, :din]
  port [:release_itag_latch, :scout] => :release_itag_latch_scout
  port [:release_itag_latch, :dout] => :release_itag_q

  instance :release_tid_latch, TriRlmregP29
  port :vdd => [:release_tid_latch, :vd]
  port :gnd => [:release_tid_latch, :gd]
  port :clk => [:release_tid_latch, :clk]
  port :rst => [:release_tid_latch, :rst]
  port :tiup => [:release_tid_latch, :act]
  port :func_sl_force => [:release_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:release_tid_latch, :thold_b]
  port :d_mode_dc => [:release_tid_latch, :d_mode]
  port :sg_0 => [:release_tid_latch, :sg]
  port :delay_lclkr_dc => [:release_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:release_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:release_tid_latch, :mpw2_b]
  port :release_tid_latch_scin => [:release_tid_latch, :scin]
  port :release_tid_d => [:release_tid_latch, :din]
  port [:release_tid_latch, :scout] => :release_tid_latch_scout
  port [:release_tid_latch, :dout] => :release_tid_q

  instance :release_itag_vld_latch, TriRlmlatchP
  port :vdd => [:release_itag_vld_latch, :vd]
  port :gnd => [:release_itag_vld_latch, :gd]
  port :clk => [:release_itag_vld_latch, :clk]
  port :rst => [:release_itag_vld_latch, :rst]
  port :tiup => [:release_itag_vld_latch, :act]
  port :func_sl_force => [:release_itag_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:release_itag_vld_latch, :thold_b]
  port :d_mode_dc => [:release_itag_vld_latch, :d_mode]
  port :sg_0 => [:release_itag_vld_latch, :sg]
  port :delay_lclkr_dc => [:release_itag_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:release_itag_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:release_itag_vld_latch, :mpw2_b]
  port :release_itag_vld_latch_scin => [:release_itag_vld_latch, :scin]
  port :release_itag_vld_d => [:release_itag_vld_latch, :din]
  port [:release_itag_vld_latch, :scout] => :release_itag_vld_latch_scout
  port [:release_itag_vld_latch, :dout] => :release_itag_vld_q

  instance :ex0_needs_release_latch, TriRlmlatchP
  port :vdd => [:ex0_needs_release_latch, :vd]
  port :gnd => [:ex0_needs_release_latch, :gd]
  port :clk => [:ex0_needs_release_latch, :clk]
  port :rst => [:ex0_needs_release_latch, :rst]
  port :tiup => [:ex0_needs_release_latch, :act]
  port :func_sl_force => [:ex0_needs_release_latch, :force_t]
  port :func_sl_thold_0_b => [:ex0_needs_release_latch, :thold_b]
  port :d_mode_dc => [:ex0_needs_release_latch, :d_mode]
  port :sg_0 => [:ex0_needs_release_latch, :sg]
  port :delay_lclkr_dc => [:ex0_needs_release_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_needs_release_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_needs_release_latch, :mpw2_b]
  port :ex0_needs_release_latch_scin => [:ex0_needs_release_latch, :scin]
  port :ex0_needs_release_d => [:ex0_needs_release_latch, :din]
  port [:ex0_needs_release_latch, :scout] => :ex0_needs_release_latch_scout
  port [:ex0_needs_release_latch, :dout] => :ex0_needs_release_q

  instance :ex1_needs_release_latch, TriRlmlatchP
  port :vdd => [:ex1_needs_release_latch, :vd]
  port :gnd => [:ex1_needs_release_latch, :gd]
  port :clk => [:ex1_needs_release_latch, :clk]
  port :rst => [:ex1_needs_release_latch, :rst]
  port :tiup => [:ex1_needs_release_latch, :act]
  port :func_sl_force => [:ex1_needs_release_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_needs_release_latch, :thold_b]
  port :d_mode_dc => [:ex1_needs_release_latch, :d_mode]
  port :sg_0 => [:ex1_needs_release_latch, :sg]
  port :delay_lclkr_dc => [:ex1_needs_release_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_needs_release_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_needs_release_latch, :mpw2_b]
  port :ex1_needs_release_latch_scin => [:ex1_needs_release_latch, :scin]
  port :ex1_needs_release_d => [:ex1_needs_release_latch, :din]
  port [:ex1_needs_release_latch, :scout] => :ex1_needs_release_latch_scout
  port [:ex1_needs_release_latch, :dout] => :ex1_needs_release_q

  instance :ex2_needs_release_latch, TriRlmlatchP
  port :vdd => [:ex2_needs_release_latch, :vd]
  port :gnd => [:ex2_needs_release_latch, :gd]
  port :clk => [:ex2_needs_release_latch, :clk]
  port :rst => [:ex2_needs_release_latch, :rst]
  port :tiup => [:ex2_needs_release_latch, :act]
  port :func_sl_force => [:ex2_needs_release_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_needs_release_latch, :thold_b]
  port :d_mode_dc => [:ex2_needs_release_latch, :d_mode]
  port :sg_0 => [:ex2_needs_release_latch, :sg]
  port :delay_lclkr_dc => [:ex2_needs_release_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_needs_release_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_needs_release_latch, :mpw2_b]
  port :ex2_needs_release_latch_scin => [:ex2_needs_release_latch, :scin]
  port :ex2_needs_release_d => [:ex2_needs_release_latch, :din]
  port [:ex2_needs_release_latch, :scout] => :ex2_needs_release_latch_scout
  port [:ex2_needs_release_latch, :dout] => :ex2_needs_release_q

  instance :ex2_physical_upd_latch, TriRlmlatchP
  port :vdd => [:ex2_physical_upd_latch, :vd]
  port :gnd => [:ex2_physical_upd_latch, :gd]
  port :clk => [:ex2_physical_upd_latch, :clk]
  port :rst => [:ex2_physical_upd_latch, :rst]
  port :tiup => [:ex2_physical_upd_latch, :act]
  port :func_sl_force => [:ex2_physical_upd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_physical_upd_latch, :thold_b]
  port :d_mode_dc => [:ex2_physical_upd_latch, :d_mode]
  port :sg_0 => [:ex2_physical_upd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_physical_upd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_physical_upd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_physical_upd_latch, :mpw2_b]
  port :ex2_physical_upd_latch_scin => [:ex2_physical_upd_latch, :scin]
  port :ex2_physical_upd_d => [:ex2_physical_upd_latch, :din]
  port [:ex2_physical_upd_latch, :scout] => :ex2_physical_upd_latch_scout
  port [:ex2_physical_upd_latch, :dout] => :ex2_physical_upd_q

  instance :ex3_req_abort_rpt_latch, TriRlmlatchP
  port :vdd => [:ex3_req_abort_rpt_latch, :vd]
  port :gnd => [:ex3_req_abort_rpt_latch, :gd]
  port :clk => [:ex3_req_abort_rpt_latch, :clk]
  port :rst => [:ex3_req_abort_rpt_latch, :rst]
  port :tiup => [:ex3_req_abort_rpt_latch, :act]
  port :func_sl_force => [:ex3_req_abort_rpt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_req_abort_rpt_latch, :thold_b]
  port :d_mode_dc => [:ex3_req_abort_rpt_latch, :d_mode]
  port :sg_0 => [:ex3_req_abort_rpt_latch, :sg]
  port :delay_lclkr_dc => [:ex3_req_abort_rpt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_req_abort_rpt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_req_abort_rpt_latch, :mpw2_b]
  port :ex3_req_abort_rpt_latch_scin => [:ex3_req_abort_rpt_latch, :scin]
  port :ex3_req_abort_rpt_d => [:ex3_req_abort_rpt_latch, :din]
  port [:ex3_req_abort_rpt_latch, :scout] => :ex3_req_abort_rpt_latch_scout
  port [:ex3_req_abort_rpt_latch, :dout] => :ex3_req_abort_rpt_q

  instance :ex4_req_abort_rpt_latch, TriRlmlatchP
  port :vdd => [:ex4_req_abort_rpt_latch, :vd]
  port :gnd => [:ex4_req_abort_rpt_latch, :gd]
  port :clk => [:ex4_req_abort_rpt_latch, :clk]
  port :rst => [:ex4_req_abort_rpt_latch, :rst]
  port :tiup => [:ex4_req_abort_rpt_latch, :act]
  port :func_sl_force => [:ex4_req_abort_rpt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_req_abort_rpt_latch, :thold_b]
  port :d_mode_dc => [:ex4_req_abort_rpt_latch, :d_mode]
  port :sg_0 => [:ex4_req_abort_rpt_latch, :sg]
  port :delay_lclkr_dc => [:ex4_req_abort_rpt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_req_abort_rpt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_req_abort_rpt_latch, :mpw2_b]
  port :ex4_req_abort_rpt_latch_scin => [:ex4_req_abort_rpt_latch, :scin]
  port :ex4_req_abort_rpt_d => [:ex4_req_abort_rpt_latch, :din]
  port [:ex4_req_abort_rpt_latch, :scout] => :ex4_req_abort_rpt_latch_scout
  port [:ex4_req_abort_rpt_latch, :dout] => :ex4_req_abort_rpt_q

  instance :ex5_req_abort_rpt_latch, TriRlmlatchP
  port :vdd => [:ex5_req_abort_rpt_latch, :vd]
  port :gnd => [:ex5_req_abort_rpt_latch, :gd]
  port :clk => [:ex5_req_abort_rpt_latch, :clk]
  port :rst => [:ex5_req_abort_rpt_latch, :rst]
  port :tiup => [:ex5_req_abort_rpt_latch, :act]
  port :func_sl_force => [:ex5_req_abort_rpt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_req_abort_rpt_latch, :thold_b]
  port :d_mode_dc => [:ex5_req_abort_rpt_latch, :d_mode]
  port :sg_0 => [:ex5_req_abort_rpt_latch, :sg]
  port :delay_lclkr_dc => [:ex5_req_abort_rpt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_req_abort_rpt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_req_abort_rpt_latch, :mpw2_b]
  port :ex5_req_abort_rpt_latch_scin => [:ex5_req_abort_rpt_latch, :scin]
  port :ex5_req_abort_rpt_d => [:ex5_req_abort_rpt_latch, :din]
  port [:ex5_req_abort_rpt_latch, :scout] => :ex5_req_abort_rpt_latch_scout
  port [:ex5_req_abort_rpt_latch, :dout] => :ex5_req_abort_rpt_q

  instance :ex2_axu_physical_upd_latch, TriRlmlatchP
  port :vdd => [:ex2_axu_physical_upd_latch, :vd]
  port :gnd => [:ex2_axu_physical_upd_latch, :gd]
  port :clk => [:ex2_axu_physical_upd_latch, :clk]
  port :rst => [:ex2_axu_physical_upd_latch, :rst]
  port :tiup => [:ex2_axu_physical_upd_latch, :act]
  port :func_sl_force => [:ex2_axu_physical_upd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_axu_physical_upd_latch, :thold_b]
  port :d_mode_dc => [:ex2_axu_physical_upd_latch, :d_mode]
  port :sg_0 => [:ex2_axu_physical_upd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_axu_physical_upd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_axu_physical_upd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_axu_physical_upd_latch, :mpw2_b]
  port :ex2_axu_physical_upd_latch_scin => [:ex2_axu_physical_upd_latch, :scin]
  port :ex2_axu_physical_upd_d => [:ex2_axu_physical_upd_latch, :din]
  port [:ex2_axu_physical_upd_latch, :scout] => :ex2_axu_physical_upd_latch_scout
  port [:ex2_axu_physical_upd_latch, :dout] => :ex2_axu_physical_upd_q

  instance :ex3_axu_abort_rpt_latch, TriRlmlatchP
  port :vdd => [:ex3_axu_abort_rpt_latch, :vd]
  port :gnd => [:ex3_axu_abort_rpt_latch, :gd]
  port :clk => [:ex3_axu_abort_rpt_latch, :clk]
  port :rst => [:ex3_axu_abort_rpt_latch, :rst]
  port :tiup => [:ex3_axu_abort_rpt_latch, :act]
  port :func_sl_force => [:ex3_axu_abort_rpt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_axu_abort_rpt_latch, :thold_b]
  port :d_mode_dc => [:ex3_axu_abort_rpt_latch, :d_mode]
  port :sg_0 => [:ex3_axu_abort_rpt_latch, :sg]
  port :delay_lclkr_dc => [:ex3_axu_abort_rpt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_axu_abort_rpt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_axu_abort_rpt_latch, :mpw2_b]
  port :ex3_axu_abort_rpt_latch_scin => [:ex3_axu_abort_rpt_latch, :scin]
  port :ex3_axu_abort_rpt_d => [:ex3_axu_abort_rpt_latch, :din]
  port [:ex3_axu_abort_rpt_latch, :scout] => :ex3_axu_abort_rpt_latch_scout
  port [:ex3_axu_abort_rpt_latch, :dout] => :ex3_axu_abort_rpt_q

  instance :ex4_axu_abort_rpt_latch, TriRlmlatchP
  port :vdd => [:ex4_axu_abort_rpt_latch, :vd]
  port :gnd => [:ex4_axu_abort_rpt_latch, :gd]
  port :clk => [:ex4_axu_abort_rpt_latch, :clk]
  port :rst => [:ex4_axu_abort_rpt_latch, :rst]
  port :tiup => [:ex4_axu_abort_rpt_latch, :act]
  port :func_sl_force => [:ex4_axu_abort_rpt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_axu_abort_rpt_latch, :thold_b]
  port :d_mode_dc => [:ex4_axu_abort_rpt_latch, :d_mode]
  port :sg_0 => [:ex4_axu_abort_rpt_latch, :sg]
  port :delay_lclkr_dc => [:ex4_axu_abort_rpt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_axu_abort_rpt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_axu_abort_rpt_latch, :mpw2_b]
  port :ex4_axu_abort_rpt_latch_scin => [:ex4_axu_abort_rpt_latch, :scin]
  port :ex4_axu_abort_rpt_d => [:ex4_axu_abort_rpt_latch, :din]
  port [:ex4_axu_abort_rpt_latch, :scout] => :ex4_axu_abort_rpt_latch_scout
  port [:ex4_axu_abort_rpt_latch, :dout] => :ex4_axu_abort_rpt_q

  instance :ex5_axu_abort_rpt_latch, TriRlmlatchP
  port :vdd => [:ex5_axu_abort_rpt_latch, :vd]
  port :gnd => [:ex5_axu_abort_rpt_latch, :gd]
  port :clk => [:ex5_axu_abort_rpt_latch, :clk]
  port :rst => [:ex5_axu_abort_rpt_latch, :rst]
  port :tiup => [:ex5_axu_abort_rpt_latch, :act]
  port :func_sl_force => [:ex5_axu_abort_rpt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_axu_abort_rpt_latch, :thold_b]
  port :d_mode_dc => [:ex5_axu_abort_rpt_latch, :d_mode]
  port :sg_0 => [:ex5_axu_abort_rpt_latch, :sg]
  port :delay_lclkr_dc => [:ex5_axu_abort_rpt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_axu_abort_rpt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_axu_abort_rpt_latch, :mpw2_b]
  port :ex5_axu_abort_rpt_latch_scin => [:ex5_axu_abort_rpt_latch, :scin]
  port :ex5_axu_abort_rpt_d => [:ex5_axu_abort_rpt_latch, :din]
  port [:ex5_axu_abort_rpt_latch, :scout] => :ex5_axu_abort_rpt_latch_scout
  port [:ex5_axu_abort_rpt_latch, :dout] => :ex5_axu_abort_rpt_q

  instance :ex1_release_attmp_latch, TriRlmlatchP
  port :vdd => [:ex1_release_attmp_latch, :vd]
  port :gnd => [:ex1_release_attmp_latch, :gd]
  port :clk => [:ex1_release_attmp_latch, :clk]
  port :rst => [:ex1_release_attmp_latch, :rst]
  port :tiup => [:ex1_release_attmp_latch, :act]
  port :func_sl_force => [:ex1_release_attmp_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_release_attmp_latch, :thold_b]
  port :d_mode_dc => [:ex1_release_attmp_latch, :d_mode]
  port :sg_0 => [:ex1_release_attmp_latch, :sg]
  port :delay_lclkr_dc => [:ex1_release_attmp_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_release_attmp_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_release_attmp_latch, :mpw2_b]
  port :ex1_release_attmp_latch_scin => [:ex1_release_attmp_latch, :scin]
  port :ex1_release_attmp_d => [:ex1_release_attmp_latch, :din]
  port [:ex1_release_attmp_latch, :scout] => :ex1_release_attmp_latch_scout
  port [:ex1_release_attmp_latch, :dout] => :ex1_release_attmp_q

  instance :stq3_release_attmp_latch, TriRlmlatchP
  port :vdd => [:stq3_release_attmp_latch, :vd]
  port :gnd => [:stq3_release_attmp_latch, :gd]
  port :clk => [:stq3_release_attmp_latch, :clk]
  port :rst => [:stq3_release_attmp_latch, :rst]
  port :tiup => [:stq3_release_attmp_latch, :act]
  port :func_sl_force => [:stq3_release_attmp_latch, :force_t]
  port :func_sl_thold_0_b => [:stq3_release_attmp_latch, :thold_b]
  port :d_mode_dc => [:stq3_release_attmp_latch, :d_mode]
  port :sg_0 => [:stq3_release_attmp_latch, :sg]
  port :delay_lclkr_dc => [:stq3_release_attmp_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_release_attmp_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq3_release_attmp_latch, :mpw2_b]
  port :stq3_release_attmp_latch_scin => [:stq3_release_attmp_latch, :scin]
  port :stq3_release_attmp_d => [:stq3_release_attmp_latch, :din]
  port [:stq3_release_attmp_latch, :scout] => :stq3_release_attmp_latch_scout
  port [:stq3_release_attmp_latch, :dout] => :stq3_release_attmp_q

  instance :stq3_needs_release_latch, TriRlmlatchP
  port :vdd => [:stq3_needs_release_latch, :vd]
  port :gnd => [:stq3_needs_release_latch, :gd]
  port :clk => [:stq3_needs_release_latch, :clk]
  port :rst => [:stq3_needs_release_latch, :rst]
  port :tiup => [:stq3_needs_release_latch, :act]
  port :func_sl_force => [:stq3_needs_release_latch, :force_t]
  port :func_sl_thold_0_b => [:stq3_needs_release_latch, :thold_b]
  port :d_mode_dc => [:stq3_needs_release_latch, :d_mode]
  port :sg_0 => [:stq3_needs_release_latch, :sg]
  port :delay_lclkr_dc => [:stq3_needs_release_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_needs_release_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq3_needs_release_latch, :mpw2_b]
  port :stq3_needs_release_latch_scin => [:stq3_needs_release_latch, :scin]
  port :stq3_needs_release_d => [:stq3_needs_release_latch, :din]
  port [:stq3_needs_release_latch, :scout] => :stq3_needs_release_latch_scout
  port [:stq3_needs_release_latch, :dout] => :stq3_needs_release_q

  instance :stq2_release_vld_latch, TriRlmlatchP
  port :vdd => [:stq2_release_vld_latch, :vd]
  port :gnd => [:stq2_release_vld_latch, :gd]
  port :clk => [:stq2_release_vld_latch, :clk]
  port :rst => [:stq2_release_vld_latch, :rst]
  port :tiup => [:stq2_release_vld_latch, :act]
  port :func_sl_force => [:stq2_release_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:stq2_release_vld_latch, :thold_b]
  port :d_mode_dc => [:stq2_release_vld_latch, :d_mode]
  port :sg_0 => [:stq2_release_vld_latch, :sg]
  port :delay_lclkr_dc => [:stq2_release_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_release_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq2_release_vld_latch, :mpw2_b]
  port :stq2_release_vld_latch_scin => [:stq2_release_vld_latch, :scin]
  port :stq2_release_vld_d => [:stq2_release_vld_latch, :din]
  port [:stq2_release_vld_latch, :scout] => :stq2_release_vld_latch_scout
  port [:stq2_release_vld_latch, :dout] => :stq2_release_vld_q

  instance :stq3_release_vld_latch, TriRlmlatchP
  port :vdd => [:stq3_release_vld_latch, :vd]
  port :gnd => [:stq3_release_vld_latch, :gd]
  port :clk => [:stq3_release_vld_latch, :clk]
  port :rst => [:stq3_release_vld_latch, :rst]
  port :tiup => [:stq3_release_vld_latch, :act]
  port :func_sl_force => [:stq3_release_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:stq3_release_vld_latch, :thold_b]
  port :d_mode_dc => [:stq3_release_vld_latch, :d_mode]
  port :sg_0 => [:stq3_release_vld_latch, :sg]
  port :delay_lclkr_dc => [:stq3_release_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq3_release_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq3_release_vld_latch, :mpw2_b]
  port :stq3_release_vld_latch_scin => [:stq3_release_vld_latch, :scin]
  port :stq3_release_vld_d => [:stq3_release_vld_latch, :din]
  port [:stq3_release_vld_latch, :scout] => :stq3_release_vld_latch_scout
  port [:stq3_release_vld_latch, :dout] => :stq3_release_vld_q

  instance :stq4_release_vld_latch, TriRlmlatchP
  port :vdd => [:stq4_release_vld_latch, :vd]
  port :gnd => [:stq4_release_vld_latch, :gd]
  port :clk => [:stq4_release_vld_latch, :clk]
  port :rst => [:stq4_release_vld_latch, :rst]
  port :tiup => [:stq4_release_vld_latch, :act]
  port :func_sl_force => [:stq4_release_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:stq4_release_vld_latch, :thold_b]
  port :d_mode_dc => [:stq4_release_vld_latch, :d_mode]
  port :sg_0 => [:stq4_release_vld_latch, :sg]
  port :delay_lclkr_dc => [:stq4_release_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq4_release_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq4_release_vld_latch, :mpw2_b]
  port :stq4_release_vld_latch_scin => [:stq4_release_vld_latch, :scin]
  port :stq4_release_vld_d => [:stq4_release_vld_latch, :din]
  port [:stq4_release_vld_latch, :scout] => :stq4_release_vld_latch_scout
  port [:stq4_release_vld_latch, :dout] => :stq4_release_vld_q

  instance :stq5_release_vld_latch, TriRlmlatchP
  port :vdd => [:stq5_release_vld_latch, :vd]
  port :gnd => [:stq5_release_vld_latch, :gd]
  port :clk => [:stq5_release_vld_latch, :clk]
  port :rst => [:stq5_release_vld_latch, :rst]
  port :tiup => [:stq5_release_vld_latch, :act]
  port :func_sl_force => [:stq5_release_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:stq5_release_vld_latch, :thold_b]
  port :d_mode_dc => [:stq5_release_vld_latch, :d_mode]
  port :sg_0 => [:stq5_release_vld_latch, :sg]
  port :delay_lclkr_dc => [:stq5_release_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq5_release_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq5_release_vld_latch, :mpw2_b]
  port :stq5_release_vld_latch_scin => [:stq5_release_vld_latch, :scin]
  port :stq5_release_vld_d => [:stq5_release_vld_latch, :din]
  port [:stq5_release_vld_latch, :scout] => :stq5_release_vld_latch_scout
  port [:stq5_release_vld_latch, :dout] => :stq5_release_vld_q

  instance :stq6_release_vld_latch, TriRlmlatchP
  port :vdd => [:stq6_release_vld_latch, :vd]
  port :gnd => [:stq6_release_vld_latch, :gd]
  port :clk => [:stq6_release_vld_latch, :clk]
  port :rst => [:stq6_release_vld_latch, :rst]
  port :tiup => [:stq6_release_vld_latch, :act]
  port :func_sl_force => [:stq6_release_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:stq6_release_vld_latch, :thold_b]
  port :d_mode_dc => [:stq6_release_vld_latch, :d_mode]
  port :sg_0 => [:stq6_release_vld_latch, :sg]
  port :delay_lclkr_dc => [:stq6_release_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_release_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq6_release_vld_latch, :mpw2_b]
  port :stq6_release_vld_latch_scin => [:stq6_release_vld_latch, :scin]
  port :stq6_release_vld_d => [:stq6_release_vld_latch, :din]
  port [:stq6_release_vld_latch, :scout] => :stq6_release_vld_latch_scout
  port [:stq6_release_vld_latch, :dout] => :stq6_release_vld_q

  instance :stq7_release_vld_latch, TriRlmlatchP
  port :vdd => [:stq7_release_vld_latch, :vd]
  port :gnd => [:stq7_release_vld_latch, :gd]
  port :clk => [:stq7_release_vld_latch, :clk]
  port :rst => [:stq7_release_vld_latch, :rst]
  port :tiup => [:stq7_release_vld_latch, :act]
  port :func_sl_force => [:stq7_release_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:stq7_release_vld_latch, :thold_b]
  port :d_mode_dc => [:stq7_release_vld_latch, :d_mode]
  port :sg_0 => [:stq7_release_vld_latch, :sg]
  port :delay_lclkr_dc => [:stq7_release_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_release_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq7_release_vld_latch, :mpw2_b]
  port :stq7_release_vld_latch_scin => [:stq7_release_vld_latch, :scin]
  port :stq7_release_vld_d => [:stq7_release_vld_latch, :din]
  port [:stq7_release_vld_latch, :scout] => :stq7_release_vld_latch_scout
  port [:stq7_release_vld_latch, :dout] => :stq7_release_vld_q

  instance :xu_lq_hold_req_latch, TriRlmlatchP
  port :vdd => [:xu_lq_hold_req_latch, :vd]
  port :gnd => [:xu_lq_hold_req_latch, :gd]
  port :clk => [:xu_lq_hold_req_latch, :clk]
  port :rst => [:xu_lq_hold_req_latch, :rst]
  port :tiup => [:xu_lq_hold_req_latch, :act]
  port :func_sl_force => [:xu_lq_hold_req_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_lq_hold_req_latch, :thold_b]
  port :d_mode_dc => [:xu_lq_hold_req_latch, :d_mode]
  port :sg_0 => [:xu_lq_hold_req_latch, :sg]
  port :delay_lclkr_dc => [:xu_lq_hold_req_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_lq_hold_req_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_lq_hold_req_latch, :mpw2_b]
  port :xu_lq_hold_req_latch_scin => [:xu_lq_hold_req_latch, :scin]
  port :xu_lq_hold_req_d => [:xu_lq_hold_req_latch, :din]
  port [:xu_lq_hold_req_latch, :scout] => :xu_lq_hold_req_latch_scout
  port [:xu_lq_hold_req_latch, :dout] => :xu_lq_hold_req_q

  instance :mm_hold_req_latch, TriRlmlatchP
  port :vdd => [:mm_hold_req_latch, :vd]
  port :gnd => [:mm_hold_req_latch, :gd]
  port :clk => [:mm_hold_req_latch, :clk]
  port :rst => [:mm_hold_req_latch, :rst]
  port :tiup => [:mm_hold_req_latch, :act]
  port :func_sl_force => [:mm_hold_req_latch, :force_t]
  port :func_sl_thold_0_b => [:mm_hold_req_latch, :thold_b]
  port :d_mode_dc => [:mm_hold_req_latch, :d_mode]
  port :sg_0 => [:mm_hold_req_latch, :sg]
  port :delay_lclkr_dc => [:mm_hold_req_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mm_hold_req_latch, :mpw1_b]
  port :mpw2_dc_b => [:mm_hold_req_latch, :mpw2_b]
  port :mm_hold_req_latch_scin => [:mm_hold_req_latch, :scin]
  port :mm_hold_req_d => [:mm_hold_req_latch, :din]
  port [:mm_hold_req_latch, :scout] => :mm_hold_req_latch_scout
  port [:mm_hold_req_latch, :dout] => :mm_hold_req_q

  instance :mm_hold_done_latch, TriRlmlatchP
  port :vdd => [:mm_hold_done_latch, :vd]
  port :gnd => [:mm_hold_done_latch, :gd]
  port :clk => [:mm_hold_done_latch, :clk]
  port :rst => [:mm_hold_done_latch, :rst]
  port :tiup => [:mm_hold_done_latch, :act]
  port :func_sl_force => [:mm_hold_done_latch, :force_t]
  port :func_sl_thold_0_b => [:mm_hold_done_latch, :thold_b]
  port :d_mode_dc => [:mm_hold_done_latch, :d_mode]
  port :sg_0 => [:mm_hold_done_latch, :sg]
  port :delay_lclkr_dc => [:mm_hold_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mm_hold_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:mm_hold_done_latch, :mpw2_b]
  port :mm_hold_done_latch_scin => [:mm_hold_done_latch, :scin]
  port :mm_hold_done_d => [:mm_hold_done_latch, :din]
  port [:mm_hold_done_latch, :scout] => :mm_hold_done_latch_scout
  port [:mm_hold_done_latch, :dout] => :mm_hold_done_q

  instance :rv1_hold_taken_latch, TriRlmlatchP
  port :vdd => [:rv1_hold_taken_latch, :vd]
  port :gnd => [:rv1_hold_taken_latch, :gd]
  port :clk => [:rv1_hold_taken_latch, :clk]
  port :rst => [:rv1_hold_taken_latch, :rst]
  port :tiup => [:rv1_hold_taken_latch, :act]
  port :func_slp_sl_force => [:rv1_hold_taken_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:rv1_hold_taken_latch, :thold_b]
  port :d_mode_dc => [:rv1_hold_taken_latch, :d_mode]
  port :sg_0 => [:rv1_hold_taken_latch, :sg]
  port :delay_lclkr_dc => [:rv1_hold_taken_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv1_hold_taken_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv1_hold_taken_latch, :mpw2_b]
  port :rv1_hold_taken_latch_scin => [:rv1_hold_taken_latch, :scin]
  port :rv1_hold_taken_d => [:rv1_hold_taken_latch, :din]
  port [:rv1_hold_taken_latch, :scout] => :rv1_hold_taken_latch_scout
  port [:rv1_hold_taken_latch, :dout] => :rv1_hold_taken_q

  instance :ex0_hold_taken_latch, TriRlmlatchP
  port :vdd => [:ex0_hold_taken_latch, :vd]
  port :gnd => [:ex0_hold_taken_latch, :gd]
  port :clk => [:ex0_hold_taken_latch, :clk]
  port :rst => [:ex0_hold_taken_latch, :rst]
  port :tiup => [:ex0_hold_taken_latch, :act]
  port :func_slp_sl_force => [:ex0_hold_taken_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex0_hold_taken_latch, :thold_b]
  port :d_mode_dc => [:ex0_hold_taken_latch, :d_mode]
  port :sg_0 => [:ex0_hold_taken_latch, :sg]
  port :delay_lclkr_dc => [:ex0_hold_taken_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_hold_taken_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_hold_taken_latch, :mpw2_b]
  port :ex0_hold_taken_latch_scin => [:ex0_hold_taken_latch, :scin]
  port :ex0_hold_taken_d => [:ex0_hold_taken_latch, :din]
  port [:ex0_hold_taken_latch, :scout] => :ex0_hold_taken_latch_scout
  port [:ex0_hold_taken_latch, :dout] => :ex0_hold_taken_q

  instance :ex1_hold_taken_latch, TriRlmlatchP
  port :vdd => [:ex1_hold_taken_latch, :vd]
  port :gnd => [:ex1_hold_taken_latch, :gd]
  port :clk => [:ex1_hold_taken_latch, :clk]
  port :rst => [:ex1_hold_taken_latch, :rst]
  port :tiup => [:ex1_hold_taken_latch, :act]
  port :func_slp_sl_force => [:ex1_hold_taken_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex1_hold_taken_latch, :thold_b]
  port :d_mode_dc => [:ex1_hold_taken_latch, :d_mode]
  port :sg_0 => [:ex1_hold_taken_latch, :sg]
  port :delay_lclkr_dc => [:ex1_hold_taken_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_hold_taken_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_hold_taken_latch, :mpw2_b]
  port :ex1_hold_taken_latch_scin => [:ex1_hold_taken_latch, :scin]
  port :ex1_hold_taken_d => [:ex1_hold_taken_latch, :din]
  port [:ex1_hold_taken_latch, :scout] => :ex1_hold_taken_latch_scout
  port [:ex1_hold_taken_latch, :dout] => :ex1_hold_taken_q

  instance :rv1_back_inv_latch, TriRlmlatchP
  port :vdd => [:rv1_back_inv_latch, :vd]
  port :gnd => [:rv1_back_inv_latch, :gd]
  port :clk => [:rv1_back_inv_latch, :clk]
  port :rst => [:rv1_back_inv_latch, :rst]
  port :tiup => [:rv1_back_inv_latch, :act]
  port :func_slp_sl_force => [:rv1_back_inv_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:rv1_back_inv_latch, :thold_b]
  port :d_mode_dc => [:rv1_back_inv_latch, :d_mode]
  port :sg_0 => [:rv1_back_inv_latch, :sg]
  port :delay_lclkr_dc => [:rv1_back_inv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv1_back_inv_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv1_back_inv_latch, :mpw2_b]
  port :rv1_back_inv_latch_scin => [:rv1_back_inv_latch, :scin]
  port :rv1_back_inv_d => [:rv1_back_inv_latch, :din]
  port [:rv1_back_inv_latch, :scout] => :rv1_back_inv_latch_scout
  port [:rv1_back_inv_latch, :dout] => :rv1_back_inv_q

  instance :ex0_back_inv_latch, TriRlmlatchP
  port :vdd => [:ex0_back_inv_latch, :vd]
  port :gnd => [:ex0_back_inv_latch, :gd]
  port :clk => [:ex0_back_inv_latch, :clk]
  port :rst => [:ex0_back_inv_latch, :rst]
  port :tiup => [:ex0_back_inv_latch, :act]
  port :func_slp_sl_force => [:ex0_back_inv_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex0_back_inv_latch, :thold_b]
  port :d_mode_dc => [:ex0_back_inv_latch, :d_mode]
  port :sg_0 => [:ex0_back_inv_latch, :sg]
  port :delay_lclkr_dc => [:ex0_back_inv_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_back_inv_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_back_inv_latch, :mpw2_b]
  port :ex0_back_inv_latch_scin => [:ex0_back_inv_latch, :scin]
  port :ex0_back_inv_d => [:ex0_back_inv_latch, :din]
  port [:ex0_back_inv_latch, :scout] => :ex0_back_inv_latch_scout
  port [:ex0_back_inv_latch, :dout] => :ex0_back_inv_q

  instance :ex0_back_inv_addr_latch, TriRlmregP48
  port :vdd => [:ex0_back_inv_addr_latch, :vd]
  port :gnd => [:ex0_back_inv_addr_latch, :gd]
  port :clk => [:ex0_back_inv_addr_latch, :clk]
  port :rst => [:ex0_back_inv_addr_latch, :rst]
  port :rv1_back_inv_q => [:ex0_back_inv_addr_latch, :act]
  port :func_slp_sl_force => [:ex0_back_inv_addr_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex0_back_inv_addr_latch, :thold_b]
  port :d_mode_dc => [:ex0_back_inv_addr_latch, :d_mode]
  port :sg_0 => [:ex0_back_inv_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex0_back_inv_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_back_inv_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_back_inv_addr_latch, :mpw2_b]
  port :ex0_back_inv_addr_latch_scin => [:ex0_back_inv_addr_latch, :scin]
  port :ex0_back_inv_addr_d => [:ex0_back_inv_addr_latch, :din]
  port [:ex0_back_inv_addr_latch, :scout] => :ex0_back_inv_addr_latch_scout
  port [:ex0_back_inv_addr_latch, :dout] => :ex0_back_inv_addr_q

  instance :ex1_selimm_addr_val_latch, TriRlmlatchP
  port :vdd => [:ex1_selimm_addr_val_latch, :vd]
  port :gnd => [:ex1_selimm_addr_val_latch, :gd]
  port :clk => [:ex1_selimm_addr_val_latch, :clk]
  port :rst => [:ex1_selimm_addr_val_latch, :rst]
  port :tiup => [:ex1_selimm_addr_val_latch, :act]
  port :func_slp_sl_force => [:ex1_selimm_addr_val_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex1_selimm_addr_val_latch, :thold_b]
  port :d_mode_dc => [:ex1_selimm_addr_val_latch, :d_mode]
  port :sg_0 => [:ex1_selimm_addr_val_latch, :sg]
  port :delay_lclkr_dc => [:ex1_selimm_addr_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_selimm_addr_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_selimm_addr_val_latch, :mpw2_b]
  port :ex1_selimm_addr_val_latch_scin => [:ex1_selimm_addr_val_latch, :scin]
  port :ex1_selimm_addr_val_d => [:ex1_selimm_addr_val_latch, :din]
  port [:ex1_selimm_addr_val_latch, :scout] => :ex1_selimm_addr_val_latch_scout
  port [:ex1_selimm_addr_val_latch, :dout] => :ex1_selimm_addr_val_q

  instance :ex1_selimm_addr_latch, TriRlmregP215
  port :vdd => [:ex1_selimm_addr_latch, :vd]
  port :gnd => [:ex1_selimm_addr_latch, :gd]
  port :clk => [:ex1_selimm_addr_latch, :clk]
  port :rst => [:ex1_selimm_addr_latch, :rst]
  port :ex0_selimm_addr_val => [:ex1_selimm_addr_latch, :act]
  port :func_slp_sl_force => [:ex1_selimm_addr_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex1_selimm_addr_latch, :thold_b]
  port :d_mode_dc => [:ex1_selimm_addr_latch, :d_mode]
  port :sg_0 => [:ex1_selimm_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex1_selimm_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_selimm_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_selimm_addr_latch, :mpw2_b]
  port :ex1_selimm_addr_latch_scin => [:ex1_selimm_addr_latch, :scin]
  port :ex1_selimm_addr_d => [:ex1_selimm_addr_latch, :din]
  port [:ex1_selimm_addr_latch, :scout] => :ex1_selimm_addr_latch_scout
  port [:ex1_selimm_addr_latch, :dout] => :ex1_selimm_addr_q

  instance :ex0_arr_rd_val_latch, TriRlmlatchP
  port :vdd => [:ex0_arr_rd_val_latch, :vd]
  port :gnd => [:ex0_arr_rd_val_latch, :gd]
  port :clk => [:ex0_arr_rd_val_latch, :clk]
  port :rst => [:ex0_arr_rd_val_latch, :rst]
  port :tiup => [:ex0_arr_rd_val_latch, :act]
  port :func_sl_force => [:ex0_arr_rd_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex0_arr_rd_val_latch, :thold_b]
  port :d_mode_dc => [:ex0_arr_rd_val_latch, :d_mode]
  port :sg_0 => [:ex0_arr_rd_val_latch, :sg]
  port :delay_lclkr_dc => [:ex0_arr_rd_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_arr_rd_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_arr_rd_val_latch, :mpw2_b]
  port :ex0_arr_rd_val_latch_scin => [:ex0_arr_rd_val_latch, :scin]
  port :ex0_arr_rd_val_d => [:ex0_arr_rd_val_latch, :din]
  port [:ex0_arr_rd_val_latch, :scout] => :ex0_arr_rd_val_latch_scout
  port [:ex0_arr_rd_val_latch, :dout] => :ex0_arr_rd_val_q

  instance :ex0_arr_rd_congr_cl_latch, TriRlmregP3
  port :vdd => [:ex0_arr_rd_congr_cl_latch, :vd]
  port :gnd => [:ex0_arr_rd_congr_cl_latch, :gd]
  port :clk => [:ex0_arr_rd_congr_cl_latch, :clk]
  port :rst => [:ex0_arr_rd_congr_cl_latch, :rst]
  port :tiup => [:ex0_arr_rd_congr_cl_latch, :act]
  port :func_sl_force => [:ex0_arr_rd_congr_cl_latch, :force_t]
  port :func_sl_thold_0_b => [:ex0_arr_rd_congr_cl_latch, :thold_b]
  port :d_mode_dc => [:ex0_arr_rd_congr_cl_latch, :d_mode]
  port :sg_0 => [:ex0_arr_rd_congr_cl_latch, :sg]
  port :delay_lclkr_dc => [:ex0_arr_rd_congr_cl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_arr_rd_congr_cl_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_arr_rd_congr_cl_latch, :mpw2_b]
  port :ex0_arr_rd_congr_cl_latch_scin => [:ex0_arr_rd_congr_cl_latch, :scin]
  port :ex0_arr_rd_congr_cl_d => [:ex0_arr_rd_congr_cl_latch, :din]
  port [:ex0_arr_rd_congr_cl_latch, :scout] => :ex0_arr_rd_congr_cl_latch_scout
  port [:ex0_arr_rd_congr_cl_latch, :dout] => :ex0_arr_rd_congr_cl_q

  instance :ex0_derat_snoop_val_latch, TriRlmlatchP
  port :vdd => [:ex0_derat_snoop_val_latch, :vd]
  port :gnd => [:ex0_derat_snoop_val_latch, :gd]
  port :clk => [:ex0_derat_snoop_val_latch, :clk]
  port :rst => [:ex0_derat_snoop_val_latch, :rst]
  port :tiup => [:ex0_derat_snoop_val_latch, :act]
  port :func_slp_sl_force => [:ex0_derat_snoop_val_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex0_derat_snoop_val_latch, :thold_b]
  port :d_mode_dc => [:ex0_derat_snoop_val_latch, :d_mode]
  port :sg_0 => [:ex0_derat_snoop_val_latch, :sg]
  port :delay_lclkr_dc => [:ex0_derat_snoop_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_derat_snoop_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_derat_snoop_val_latch, :mpw2_b]
  port :ex0_derat_snoop_val_latch_scin => [:ex0_derat_snoop_val_latch, :scin]
  port :ex0_derat_snoop_val_d => [:ex0_derat_snoop_val_latch, :din]
  port [:ex0_derat_snoop_val_latch, :scout] => :ex0_derat_snoop_val_latch_scout
  port [:ex0_derat_snoop_val_latch, :dout] => :ex0_derat_snoop_val_q

  instance :ex0_derat_snoop_addr_latch, TriRlmregP56
  port :vdd => [:ex0_derat_snoop_addr_latch, :vd]
  port :gnd => [:ex0_derat_snoop_addr_latch, :gd]
  port :clk => [:ex0_derat_snoop_addr_latch, :clk]
  port :rst => [:ex0_derat_snoop_addr_latch, :rst]
  port :derat_rv1_snoop_val => [:ex0_derat_snoop_addr_latch, :act]
  port :func_slp_sl_force => [:ex0_derat_snoop_addr_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ex0_derat_snoop_addr_latch, :thold_b]
  port :d_mode_dc => [:ex0_derat_snoop_addr_latch, :d_mode]
  port :sg_0 => [:ex0_derat_snoop_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex0_derat_snoop_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex0_derat_snoop_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex0_derat_snoop_addr_latch, :mpw2_b]
  port :ex0_derat_snoop_addr_latch_scin => [:ex0_derat_snoop_addr_latch, :scin]
  port :ex0_derat_snoop_addr_d => [:ex0_derat_snoop_addr_latch, :din]
  port [:ex0_derat_snoop_addr_latch, :scout] => :ex0_derat_snoop_addr_latch_scout
  port [:ex0_derat_snoop_addr_latch, :dout] => :ex0_derat_snoop_addr_q

  instance :iu_lq_cp_flush_latch, TriRlmregP29
  port :vdd => [:iu_lq_cp_flush_latch, :vd]
  port :gnd => [:iu_lq_cp_flush_latch, :gd]
  port :clk => [:iu_lq_cp_flush_latch, :clk]
  port :rst => [:iu_lq_cp_flush_latch, :rst]
  port :tiup => [:iu_lq_cp_flush_latch, :act]
  port :func_sl_force => [:iu_lq_cp_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_lq_cp_flush_latch, :thold_b]
  port :d_mode_dc => [:iu_lq_cp_flush_latch, :d_mode]
  port :sg_0 => [:iu_lq_cp_flush_latch, :sg]
  port :delay_lclkr_dc => [:iu_lq_cp_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_lq_cp_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_lq_cp_flush_latch, :mpw2_b]
  port :iu_lq_cp_flush_latch_scin => [:iu_lq_cp_flush_latch, :scin]
  port :iu_lq_cp_flush_d => [:iu_lq_cp_flush_latch, :din]
  port [:iu_lq_cp_flush_latch, :scout] => :iu_lq_cp_flush_latch_scout
  port [:iu_lq_cp_flush_latch, :dout] => :iu_lq_cp_flush_q

  instance :stq6_mftgpr_val_latch, TriRlmlatchP
  port :vdd => [:stq6_mftgpr_val_latch, :vd]
  port :gnd => [:stq6_mftgpr_val_latch, :gd]
  port :clk => [:stq6_mftgpr_val_latch, :clk]
  port :rst => [:stq6_mftgpr_val_latch, :rst]
  port :tiup => [:stq6_mftgpr_val_latch, :act]
  port :func_slp_sl_force => [:stq6_mftgpr_val_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:stq6_mftgpr_val_latch, :thold_b]
  port :d_mode_dc => [:stq6_mftgpr_val_latch, :d_mode]
  port :sg_0 => [:stq6_mftgpr_val_latch, :sg]
  port :delay_lclkr_dc => [:stq6_mftgpr_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq6_mftgpr_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq6_mftgpr_val_latch, :mpw2_b]
  port :stq6_mftgpr_val_latch_scin => [:stq6_mftgpr_val_latch, :scin]
  port :stq6_mftgpr_val_d => [:stq6_mftgpr_val_latch, :din]
  port [:stq6_mftgpr_val_latch, :scout] => :stq6_mftgpr_val_latch_scout
  port [:stq6_mftgpr_val_latch, :dout] => :stq6_mftgpr_val_q

  instance :stq7_mftgpr_val_latch, TriRlmlatchP
  port :vdd => [:stq7_mftgpr_val_latch, :vd]
  port :gnd => [:stq7_mftgpr_val_latch, :gd]
  port :clk => [:stq7_mftgpr_val_latch, :clk]
  port :rst => [:stq7_mftgpr_val_latch, :rst]
  port :tiup => [:stq7_mftgpr_val_latch, :act]
  port :func_slp_sl_force => [:stq7_mftgpr_val_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:stq7_mftgpr_val_latch, :thold_b]
  port :d_mode_dc => [:stq7_mftgpr_val_latch, :d_mode]
  port :sg_0 => [:stq7_mftgpr_val_latch, :sg]
  port :delay_lclkr_dc => [:stq7_mftgpr_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq7_mftgpr_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq7_mftgpr_val_latch, :mpw2_b]
  port :stq7_mftgpr_val_latch_scin => [:stq7_mftgpr_val_latch, :scin]
  port :stq7_mftgpr_val_d => [:stq7_mftgpr_val_latch, :din]
  port [:stq7_mftgpr_val_latch, :scout] => :stq7_mftgpr_val_latch_scout
  port [:stq7_mftgpr_val_latch, :dout] => :stq7_mftgpr_val_q

  instance :stq2_release_itag_latch, TriRlmregP31
  port :vdd => [:stq2_release_itag_latch, :vd]
  port :gnd => [:stq2_release_itag_latch, :gd]
  port :clk => [:stq2_release_itag_latch, :clk]
  port :rst => [:stq2_release_itag_latch, :rst]
  port :tiup => [:stq2_release_itag_latch, :act]
  port :func_sl_force => [:stq2_release_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:stq2_release_itag_latch, :thold_b]
  port :d_mode_dc => [:stq2_release_itag_latch, :d_mode]
  port :sg_0 => [:stq2_release_itag_latch, :sg]
  port :delay_lclkr_dc => [:stq2_release_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_release_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq2_release_itag_latch, :mpw2_b]
  port :stq2_release_itag_latch_scin => [:stq2_release_itag_latch, :scin]
  port :stq2_release_itag_d => [:stq2_release_itag_latch, :din]
  port [:stq2_release_itag_latch, :scout] => :stq2_release_itag_latch_scout
  port [:stq2_release_itag_latch, :dout] => :stq2_release_itag_q

  instance :stq2_release_tid_latch, TriRlmregP29
  port :vdd => [:stq2_release_tid_latch, :vd]
  port :gnd => [:stq2_release_tid_latch, :gd]
  port :clk => [:stq2_release_tid_latch, :clk]
  port :rst => [:stq2_release_tid_latch, :rst]
  port :tiup => [:stq2_release_tid_latch, :act]
  port :func_sl_force => [:stq2_release_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:stq2_release_tid_latch, :thold_b]
  port :d_mode_dc => [:stq2_release_tid_latch, :d_mode]
  port :sg_0 => [:stq2_release_tid_latch, :sg]
  port :delay_lclkr_dc => [:stq2_release_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:stq2_release_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:stq2_release_tid_latch, :mpw2_b]
  port :stq2_release_tid_latch_scin => [:stq2_release_tid_latch, :scin]
  port :stq2_release_tid_d => [:stq2_release_tid_latch, :din]
  port [:stq2_release_tid_latch, :scout] => :stq2_release_tid_latch_scout
  port [:stq2_release_tid_latch, :dout] => :stq2_release_tid_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    spr_msr_gs_d <= xu_lq_spr_msr_gs
    spr_msr_gs <= reduce_or((spr_msr_gs_q & ex1_tid_q))
    spr_msr_pr_d <= xu_lq_spr_msr_pr
    spr_msr_pr <= reduce_or((spr_msr_pr_q & ex1_tid_q))
    spr_msr_ucle_d <= xu_lq_spr_msr_ucle
    spr_msr_ucle <= reduce_or((spr_msr_ucle_q & ex1_tid_q))
    spr_msrp_uclep_d <= xu_lq_spr_msrp_uclep
    spr_msrp_uclep <= reduce_or((spr_msrp_uclep_q & ex1_tid_q))
    spr_ccr2_en_pc_d <= xu_lq_spr_ccr2_en_pc
    spr_ccr2_en_ditc_d <= xu_lq_spr_ccr2_en_ditc
    spr_ccr2_en_icswx_d <= xu_lq_spr_ccr2_en_icswx
    stq6_mftgpr_val_d <= dcc_dec_stq5_mftgpr_val
    stq7_mftgpr_val_d <= stq6_mftgpr_val_q
    xu_lq_hold_req_d <= xu_lq_hold_req
    mm_hold_req_d <= (mm_lq_hold_req | (mm_hold_req_q & (~mm_hold_done_q)))
    mm_hold_done_d <= mm_lq_hold_done
    rv0_hold_taken <= ((dcc_dec_hold_all | derat_dec_hole_all) | xu_lq_hold_req_q)
    rv1_hold_taken_d <= rv0_hold_taken
    lq_rv_hold_all <= rv0_hold_taken
    ex0_hold_taken_d <= rv1_hold_taken_q
    ex1_hold_taken_d <= ex0_hold_taken_q
    rv1_back_inv_d <= lsq_ctl_rv0_back_inv
    ex0_back_inv_d <= rv1_back_inv_q
    ex0_back_inv_addr_d <= lsq_ctl_rv1_back_inv_addr
    ex0_arr_rd_val_d <= dcc_dec_arr_rd_rv1_val
    ex0_arr_rd_congr_cl_d <= dcc_dec_arr_rd_congr_cl
    ex0_derat_snoop_val_d <= derat_rv1_snoop_val
    ex0_derat_snoop_addr_d <= derat_dec_rv1_snoop_addr
    ex0_non_back_inv_addr <= cat(ex0_derat_snoop_addr_q, ex0_arr_rd_congr_cl_q)
    ex0_selimm_addr_val <= ((ex0_back_inv_q | ex0_arr_rd_val_q) | ex0_derat_snoop_val_q)
    ex1_selimm_addr_val_d <= ex0_selimm_addr_val
    iu_lq_cp_flush_d <= iu_lq_cp_flush
    rv1_stg_flush <= reduce_or((rv_lq_vld & iu_lq_cp_flush_q))
    ex0_stg_flush <= reduce_or((ex0_tid_q & iu_lq_cp_flush_q))
    ex1_stg_flush <= reduce_or((ex1_tid_q & iu_lq_cp_flush_q))
    ex2_stg_flush <= (reduce_or((ex2_tid_q & iu_lq_cp_flush_q)) | byp_dec_ex2_req_aborted)
    ex3_stg_flush <= reduce_or((ex3_tid_q & iu_lq_cp_flush_q))
    ex4_stg_flush <= reduce_or((ex4_tid_q & iu_lq_cp_flush_q))
    rv1_vld <= reduce_or(rv_lq_vld)
    ex0_vld_d <= (rv1_vld & (~rv1_stg_flush))
    ex1_vld_d <= (ex0_vld_q & (~ex0_stg_flush))
    ex2_vld_d <= (ex1_vld_q & (~ex1_stg_flush))
    ex3_vld_d <= (ex2_vld_q & (~ex2_stg_flush))
    ex4_vld_d <= (ex3_vld_q & (~ex3_stg_flush))
    ex5_vld_d <= (ex4_vld_q & (~ex4_stg_flush))
    ctl_lsq_ex_pipe_full <= ((((ex0_vld_q & ex1_vld_q) & ex2_vld_q) & ex3_vld_q) & ex4_vld_q)
    ex0_stg_act_d <= rv1_vld
    ex1_stg_act_d <= ex0_stg_act_q
    ex2_stg_act_d <= (ex1_stg_act_q | ex1_use_pfetch)
    ex3_stg_act_d <= ex2_stg_act_q
    ex4_stg_act_d <= ex3_stg_act_q
    ex5_stg_act_d <= ex4_stg_act_q
    ex5_stg_act <= (ex5_stg_act_q | stq7_mftgpr_val_q)
    ex6_stg_act_d <= ex5_stg_act
    ex7_stg_act_d <= ex6_stg_act_q
    dec_byp_ex0_stg_act <= ex0_stg_act_q
    dec_byp_ex1_stg_act <= ((ex1_stg_act_q | ex1_selimm_addr_val_q) | ex1_use_pfetch)
    dec_byp_ex5_stg_act <= ex5_stg_act
    dec_byp_ex6_stg_act <= ex6_stg_act_q
    dec_byp_ex7_stg_act <= ex7_stg_act_q
    ex0_stq2_stg_act <= (ex0_stg_act_q | stq2_release_vld_q)
    ex1_stq3_stg_act <= ((ex1_stg_act_q | stq3_release_vld_q) | ex1_use_pfetch)
    ex1_ucode_d <= rv_lq_ex0_ucode
    ex1_ucode_cnt_d <= rv_lq_ex0_ucode_cnt
    ex1_t1_we_d <= (rv_lq_ex0_t1_v & ex1_vld_d)
    ex2_t1_we_d <= ((ex1_t1_we_q & ex2_vld_d) & (au_lq_ex1_ldst_update | (~((ex1_load_instr | ex1_dcm_instr) | ex1_is_ditc))))
    ex3_t1_we_d <= (ex2_t1_we_q & ex3_vld_d)
    ex4_t1_we_d <= (ex3_t1_we_q & ex4_vld_d)
    ex5_t1_we_d <= (ex4_t1_we_q & ex5_vld_d)
    ex5_t1_we <= (((ex5_t1_we_q | dcc_dec_ex5_wren) & ex5_vld_q) | stq7_mftgpr_val_q)
    ex6_t1_we_d <= ex5_t1_we
    ex1_t1_wa <= ex1_t1_wa_q
    _unused_1 = ((reduce_or(ex1_num_bytes_plus3[1..0]) | reduce_or(au_lq_ex1_ldst_dimm)) | byp_dec_ex1_s1_abort)
    unused <= (_unused_1 | byp_dec_ex1_s2_abort)
    lq_xu_ex5_act_d <= (ex4_vld_q | stq6_mftgpr_val_q)
    lq_xu_ex5_act <= lq_xu_ex5_act_q
    lq_xu_gpr_ex5_we <= ex5_t1_we
    lq_rv_gpr_ex6_we <= ex6_t1_we_q
    stq1_release_vld <= lsq_ctl_stq_release_itag_vld
    stq2_release_vld_d <= stq1_release_vld
    stq3_release_vld_d <= stq2_release_vld_q
    stq4_release_vld_d <= stq3_release_vld_q
    stq5_release_vld_d <= stq4_release_vld_q
    stq6_release_vld_d <= stq5_release_vld_q
    stq7_release_vld_d <= stq6_release_vld_q
    stq2_release_itag_d <= lsq_ctl_stq_release_itag
    stq2_release_tid_d <= lsq_ctl_stq_release_tid
    ex0_iss_stq2_itag <= ((rv_lq_ex0_itag & (~stq2_release_vld_q).replicate(7)) | (stq2_release_itag_q & stq2_release_vld_q.replicate(7)))
    ex0_iss_stq2_tid <= ((ex0_tid_q & (~stq2_release_vld_q).replicate(1)) | (stq2_release_tid_q & stq2_release_vld_q.replicate(1)))
    ex1_stq3_sched_release <= ((ex1_needs_release | stq3_needs_release_q) | ex1_stq3_needs_release)
    ex0_cpNext_instr <= ((((ex0_is_ldawx | ex0_is_larx) | ex0_is_stcx) | ex0_is_icswxdot) | au_lq_ex0_mftgpr)
    ex0_needs_release_d <= (rv1_vld & (~rv1_stg_flush))
    ex0_release_vld <= (ex0_needs_release_q & (~(ex0_stg_flush | ex0_cpNext_instr)))
    ex0_needs_release <= ((ex0_needs_release_q & (~(ex0_stg_flush | ex0_cpNext_instr))) & ex1_stq3_sched_release)
    ex1_release_attmp_d <= (ex0_release_vld & (~ex1_stq3_sched_release))
    ex1_release_attmp <= (ex1_release_attmp_q & (~ex1_stg_flush))
    ex1_needs_release_d <= ex0_needs_release
    ex1_needs_release <= (ex1_needs_release_q & (~ex1_stg_flush))
    ex2_needs_release_d <= ex1_needs_release
    ex2_needs_release <= (ex2_abort_sel_val & (~reduce_or((ex2_tid_q & iu_lq_cp_flush_q))))
    stq2_needs_release <= (stq2_release_vld_q & ex1_stq3_sched_release)
    stq3_release_attmp_d <= (stq2_release_vld_q & (~ex1_stq3_sched_release))
    stq3_needs_release_d <= stq2_needs_release
    ex1_stq3_needs_release <= (((stq3_release_attmp_q | ex1_needs_release) | ex1_release_attmp) & ex2_needs_release)
    release_itag_d <= ((ex0_iss_stq2_itag & (~ex1_stq3_sched_release).replicate(7)) | (ex1_itag_q & ex1_stq3_sched_release.replicate(7)))
    release_itag_vld_d <= (((ex0_release_vld | stq2_release_vld_q) & (~ex1_stq3_sched_release)) | ex1_stq3_sched_release)
    release_tid_d <= ((ex0_iss_stq2_tid & (~ex1_stq3_sched_release).replicate(1)) | (ex1_tid_q & ex1_stq3_sched_release.replicate(1)))
    ex2_physical_upd_d <= (((ex1_load_instr & (~ex1_resv_instr)) | (au_lq_ex1_mffgpr & (~au_lq_ex1_movedp))) | ex1_st_w_update)
    ex2_req_abort_rpt <= ((byp_dec_ex2_req_aborted & ex2_vld_q) & ex2_physical_upd_q)
    ex3_req_abort_rpt_d <= (ex2_req_abort_rpt & (~reduce_or((ex2_tid_q & iu_lq_cp_flush_q))))
    ex4_req_abort_rpt_d <= (ex3_req_abort_rpt_q & (~ex3_stg_flush))
    ex5_req_abort_rpt_d <= (ex4_req_abort_rpt_q & (~ex4_stg_flush))
    ex2_axu_physical_upd_d <= (((au_lq_ex1_ldst_v & ex1_load_instr) | (au_lq_ex1_mffgpr & (~au_lq_ex1_movedp))) & (~ex1_ucode_q[0]))
    ex2_axu_abort_rpt <= (ex2_vld_q & ex2_axu_physical_upd_q)
    ex3_axu_abort_rpt_d <= (ex2_axu_abort_rpt & (~reduce_or((ex2_tid_q & iu_lq_cp_flush_q))))
    ex4_axu_abort_rpt_d <= (ex3_axu_abort_rpt_q & (~ex3_stg_flush))
    ex5_axu_abort_rpt_d <= (ex4_axu_abort_rpt_q & (~ex4_stg_flush))
    ex2_abort_sel_val <= ((byp_dec_ex2_req_aborted & ex2_vld_q) & (~ex2_needs_release_q))
    lq_rel_itag0_val <= (release_itag_vld_q | ex2_abort_sel_val)
    lq_rel_itag0_itag <= ((release_itag_q & (~ex2_abort_sel_val).replicate(7)) | (ex2_itag_q & ex2_abort_sel_val.replicate(7)))
    lq_rel_itag0_tid <= ((release_tid_q & (~ex2_abort_sel_val).replicate(1)) | (ex2_tid_q & ex2_abort_sel_val.replicate(1)))
    lq_rel_itag0_abort <= (byp_dec_ex2_req_aborted & ex2_vld_q)
    lq_rv_itag0_vld <= (lq_rel_itag0_tid & lq_rel_itag0_val.replicate(1))
    lq_rv_itag0 <= lq_rel_itag0_itag
    lq_rv_itag0_abort <= lq_rel_itag0_abort
    ex1_gpr0_zero_reg_op <= (~ex1_s1_vld_q)
    ex1_gpr0_zero_axu_op <= (au_lq_ex1_ldst_v & (~((ex1_s1_vld_q | au_lq_ex1_mftgpr) | au_lq_ex1_mffgpr)))
    ex1_gpr0_zero_other <= ex1_is_msgsnd
    ex1_gpr0_zero <= ((((ex1_gpr0_zero_reg_op | ex1_gpr0_zero_axu_op) | ex1_gpr0_zero_other) | ex1_selimm_addr_val_q) | ex1_use_pfetch)
    dec_byp_ex1_rs1_zero <= ex1_gpr0_zero
    _ex1_use_imm_2 = ((((((ex1_is_lbz | ex1_is_ld) | ex1_is_lha) | ex1_is_lhz) | ex1_is_lwa) | ex1_is_lwz) | ex1_is_lhzu)
    _ex1_use_imm_3 = ((((((_ex1_use_imm_2 | ex1_is_lhau) | ex1_is_lwzu) | ex1_is_lbzu) | ex1_is_lmw) | ex1_is_stb) | ex1_is_std)
    _ex1_use_imm_4 = ((((((_ex1_use_imm_3 | ex1_is_sth) | ex1_is_stw) | ex1_is_stbu) | ex1_is_sthu) | ex1_is_stwu) | ex1_is_stdu)
    _ex1_use_imm_5 = (((((_ex1_use_imm_4 | ex1_is_stmw) | ex1_is_ldu) | ex1_is_stswi) | ex1_is_lswi) | ex1_mtspr_trace)
    ex1_use_imm <= (_ex1_use_imm_5 | (au_lq_ex1_ldst_v & (~((au_lq_ex1_ldst_indexed | au_lq_ex1_mftgpr) | au_lq_ex1_mffgpr))))
    _ex1_imm_size_6 = ((((((ex1_is_lbz | ex1_is_lbzu) | ex1_is_lhz) | ex1_is_lhzu) | ex1_is_lha) | ex1_is_lhau) | ex1_is_lwz)
    _ex1_imm_size_7 = ((((((_ex1_imm_size_6 | ex1_is_lwzu) | ex1_is_lwa) | ex1_is_ld) | ex1_is_ldu) | ex1_is_lmw) | ex1_is_stb)
    _ex1_imm_size_8 = ((((((_ex1_imm_size_7 | ex1_is_sth) | ex1_is_stw) | ex1_is_stbu) | ex1_is_sthu) | ex1_is_stwu) | ex1_is_stdu)
    ex1_imm_size <= (((_ex1_imm_size_8 | ex1_is_std) | ex1_is_stmw) | (au_lq_ex1_ldst_v & (~au_lq_ex1_ldst_indexed)))
    ex1_imm_signext <= (((_ex1_imm_size_8 | ex1_is_std) | ex1_is_stmw) | (au_lq_ex1_ldst_v & (~au_lq_ex1_ldst_indexed)))
    ex1_zero_imm <= ((ex1_is_stswi | ex1_is_lswi) | ex1_mtspr_trace)
    ex1_16b_imm <= mux((~((((ex1_is_std | ex1_is_stdu) | ex1_is_lwa) | ex1_is_ld) | ex1_is_ldu)), ex1_instr_q[15..0], cat(ex1_instr_q[15..2], tidn.replicate(2)))
    ex1_64b_imm <= mux(ex1_selimm_addr_val_q, cat(ex1_selimm_addr_q, lit(0, width: 1).replicate(6)), cat(lit(0, width: 1).replicate(38), ex1_instr_q[25..0]))
    ex1_imm_sign_ext <= case_expr(cat((ex1_imm_size & (~ex1_selimm_addr_val_q)), ex1_imm_signext), {
      3 => cat(ex1_16b_imm[15].replicate(48), ex1_16b_imm),
      2 => cat(lit(0, width: 1).replicate(48), ex1_16b_imm)
    }, default: ex1_64b_imm, width: 64)
    ex1_pfetch_rel_collision <= (dir_dec_rel3_dir_wr_val & (dir_dec_rel3_dir_wr_addr == pf_dec_req_addr[5..0]))
    _ex1_use_pfetch_9 = ((((pf_dec_req_val & (~ex1_vld_q)) & (~ex1_selimm_addr_val_q)) & (~lsq_ctl_sync_in_stq)) & (~ex1_hold_taken_q))
    ex1_use_pfetch <= ((_ex1_use_pfetch_9 & (~ex1_pfetch_rel_collision)) & (~dcc_dec_stq3_mftgpr_val))
    dec_pf_ack <= ex1_use_pfetch
    dec_byp_ex1_imm <= mux((~ex1_use_pfetch), (ex1_imm_sign_ext & (~ex1_zero_imm).replicate(64)), cat(pf_dec_req_addr, lit(0, width: 1).replicate(6)))
    dec_byp_ex1_use_imm <= ((ex1_use_imm | ex1_selimm_addr_val_q) | ex1_use_pfetch)
    dec_byp_ex1_s1_vld <= (ex1_s1_vld_q & ex1_vld_q)
    dec_byp_ex1_s2_vld <= (ex1_s2_vld_q & ex1_vld_q)
    ex1_tid <= mux((~ex1_use_pfetch), ex1_tid_q, pf_dec_req_thrd)
    ex1_priv_prog_excp <= ((ex1_instr_priv & ex1_vld_q) & spr_msr_pr)
    ex1_hypv_prog_excp <= ((ex1_instr_hypv & ex1_vld_q) & (spr_msr_pr | spr_msr_gs))
    ex1_illeg_prog_excp <= (ex1_vld_q & ex1_illeg_instr)
    ex1_dlock_dstor_excp <= (ex1_vld_q & ex1_dlock_dstor)
    ex1_ilock_dstor_excp <= (ex1_vld_q & ex1_ilock_dstor)
    ex1_ehpriv_excp <= (ex1_vld_q & ex1_instr_ehpriv)
    dec_spr_ex1_valid <= (ex1_tid_q & ex1_vld_q.replicate(1))
    _dec_dcc_ex1_expt_det_10 = ((((ex1_priv_prog_excp | ex1_hypv_prog_excp) | ex1_illeg_prog_excp) | ex1_dlock_dstor_excp) | ex1_ilock_dstor_excp)
    dec_dcc_ex1_expt_det <= (_dec_dcc_ex1_expt_det_10 | ex1_ehpriv_excp)
    dec_dcc_ex1_priv_prog <= ex1_priv_prog_excp
    dec_dcc_ex1_hypv_prog <= ex1_hypv_prog_excp
    dec_dcc_ex1_illeg_prog <= ex1_illeg_prog_excp
    dec_dcc_ex1_dlock_excp <= ex1_dlock_dstor_excp
    dec_dcc_ex1_ilock_excp <= ex1_ilock_dstor_excp
    dec_dcc_ex1_ehpriv_excp <= ex1_ehpriv_excp
    dec_dcc_ex1_ucode_val <= (ex1_vld_q & ex1_ucode_q[0])
    dec_dcc_ex1_ucode_cnt <= ex1_ucode_cnt_q
    dec_dcc_ex1_ucode_op <= ex1_ucode_q[1]
    dec_dcc_ex1_sfx_val <= (ex1_vld_q & (~(ex1_cache_acc | ex1_ucode_q[0])))
    dec_dcc_ex1_cache_acc <= (ex1_cache_acc & (~(ex1_ucode_q[0] | ex1_illeg_icswx)))
    dec_dcc_ex1_thrd_id <= ex1_tid
    dec_dcc_ex1_instr <= ex1_instr_q
    ex1_axu_sel_target <= ((au_lq_ex1_ldst_v | au_lq_ex1_mffgpr) & (~(au_lq_ex1_mftgpr | ex1_axu_st_update)))
    dec_dcc_ex1_cmd_act <= (((ex1_cmd_act | (ex1_vld_q & ex1_ucode_q[0])) | ex1_use_pfetch) | ex1_selimm_addr_val_q)
    dec_dcc_ex1_upd_form <= ((au_lq_ex1_ldst_v & au_lq_ex1_ldst_update) | ((~au_lq_ex1_ldst_v) & ex1_fxu_st_update))
    dec_dcc_ex1_mtspr_trace <= ex1_mtspr_trace
    dec_dcc_ex1_is_msgsnd <= (ex1_is_msgsnd & spr_ccr2_en_pc_q)
    dec_dcc_ex1_load_instr <= ex1_load_instr
    dec_dcc_ex1_dcbf_instr <= (ex1_is_dcbf | ex1_is_dcbfep)
    dec_dcc_ex1_l_fld <= ex1_instr_q[22..21]
    dec_dcc_ex1_dcbi_instr <= ex1_is_dcbi
    dec_dcc_ex1_dcbz_instr <= (ex1_is_dcbz | ex1_is_dcbzep)
    dec_dcc_ex1_dcbt_instr <= (ex1_is_dcbt | ex1_is_dcbtep)
    dec_dcc_ex1_pfetch_val <= ex1_use_pfetch
    dec_dcc_ex1_dcbtst_instr <= (ex1_is_dcbtst | ex1_is_dcbtstep)
    dec_dcc_ex1_th_fld <= mux((~ex1_use_pfetch), cat(ex1_th_fld_b6, ex1_instr_q[24..21]), lit(0, width: 5))
    dec_dcc_ex1_dcbtls_instr <= ex1_is_dcbtls
    dec_dcc_ex1_dcbtstls_instr <= ex1_is_dcbtstls
    dec_dcc_ex1_dcblc_instr <= ex1_is_dcblc
    dec_dcc_ex1_dci_instr <= (ex1_is_dci & ex1_vld_q)
    dec_dcc_ex1_dcbst_instr <= (ex1_is_dcbst | ex1_is_dcbstep)
    dec_dcc_ex1_icbi_instr <= (ex1_is_icbi | ex1_is_icbiep)
    dec_dcc_ex1_ici_instr <= (ex1_is_ici & ex1_vld_q)
    dec_dcc_ex1_icblc_instr <= ex1_is_icblc
    dec_dcc_ex1_icbt_instr <= ex1_is_icbt
    dec_dcc_ex1_icbtls_instr <= ex1_is_icbtls
    dec_dcc_ex1_resv_instr <= ex1_resv_instr
    dec_dcc_ex1_cr_fld <= ex1_t3_wa_q[4..0]
    dec_dcc_ex1_mutex_hint <= ex1_instr_q[0]
    dec_dcc_ex1_axu_op_val <= au_lq_ex1_ldst_v
    dec_dcc_ex1_axu_falign <= au_lq_ex1_ldst_forcealign
    dec_dcc_ex1_axu_fexcpt <= au_lq_ex1_ldst_forceexcept
    dec_dcc_ex1_axu_instr_type <= au_lq_ex1_instr_type
    dec_derat_ex1_byte_rev <= (((((ex1_is_lhbrx | ex1_is_lwbrx) | ex1_is_ldbrx) | ex1_is_sthbrx) | ex1_is_stwbrx) | ex1_is_stdbrx)
    dec_derat_ex1_ra_eq_ea <= ((ex1_selimm_addr_val_q | ex1_is_msgsnd) | ex1_mtspr_trace)
    dec_derat_ex1_derat_act <= (((ex1_derat_act | (ex1_vld_q & ex1_ucode_q[0])) | ex1_wclr_one_val) | ex1_use_pfetch)
    dec_derat_ex1_pfetch_val <= (ex1_tid & ex1_use_pfetch.replicate(1))
    dec_dcc_ex5_req_abort_rpt <= ex5_req_abort_rpt_q
    dec_dcc_ex5_axu_abort_rpt <= ex5_axu_abort_rpt_q
    dec_dir_ex2_dir_rd_act <= ex2_dir_rd_act_q
    _ex0_derat_is_extload_11 = (((((ex0_is_lbepx | ex0_is_lhepx) | ex0_is_lwepx) | ex0_is_ldepx) | ex0_is_dcbfep) | ex0_is_dcbtep)
    ex0_derat_is_extload <= (((_ex0_derat_is_extload_11 | ex0_is_dcbstep) | ex0_is_icbiep) | au_lq_ex0_extload)
    dec_derat_ex0_is_extload <= ex0_derat_is_extload
    dec_derat_ex0_val <= (ex0_tid_q & ex0_vld_q.replicate(1))
    _ex0_derat_is_extstore_12 = (((((ex0_is_dcbzep | ex0_is_stbepx) | ex0_is_sthepx) | ex0_is_stwepx) | ex0_is_stdepx) | ex0_is_dcbtstep)
    ex0_derat_is_extstore <= ((_ex0_derat_is_extstore_12 | ex0_is_icswepx) | au_lq_ex0_extstore)
    dec_derat_ex0_is_extstore <= ex0_derat_is_extstore
    ex1_th_fld_b6 <= (ex1_instr_q[25] & (((ex1_is_dcbt | ex1_is_dcbtep) | ex1_is_dcbtst) | ex1_is_dcbtstep))
    ex1_th_fld_c <= ((~ex1_th_fld_b6) & (ex1_instr_q[24..21] == lit(0, width: 4)))
    ex1_th_fld_l2 <= ((~ex1_th_fld_b6) & (ex1_instr_q[24..21] == lit(2, width: 4)))
    _dec_derat_ex1_is_touch_13 = (((((ex1_is_dcbt | ex1_is_dcbtep) | ex1_is_dcbtst) | ex1_is_dcbtstep) | ex1_is_icbt) | (((ex1_is_dcbtls | ex1_is_dcbtstls) | ex1_is_dcblc) & (~(ex1_th_fld_c | ex1_th_fld_l2))))
    dec_derat_ex1_is_touch <= (_dec_derat_ex1_is_touch_13 | ((ex1_is_icbtls | ex1_is_icblc) & (~(ex1_th_fld_c | ex1_th_fld_l2))))
    dec_dcc_ex1_mword_instr <= (ex1_is_lmw | ex1_is_stmw)
    dec_dcc_ex1_icswx_instr <= (ex1_is_icswx | ex1_is_icswepx)
    dec_dcc_ex1_icswxdot_instr <= ((ex1_is_icswx | ex1_is_icswepx) & ex1_instr_q[0])
    dec_dcc_ex1_icswx_epid <= ex1_is_icswepx
    dec_dcc_ex1_itag <= ex1_itag
    dec_dcc_ex2_rotsel_ovrd <= au_lq_ex1_ldst_size[4..0]
    dec_dcc_ex3_mtdp_val <= tidn
    dec_dcc_ex3_mfdp_val <= tidn
    dec_dcc_ex3_ipc_ba <= lit(0, width: 5)
    dec_dcc_ex3_ipc_sz <= lit(0, width: 2)
    ex1_itag <= mux(ex1_use_pfetch, lit(63, width: 7), ex1_itag_q)
    ex2_is_any_load_dac_d <= ex1_is_any_load_dac
    ex2_is_any_store_dac_d <= ex1_is_any_store_dac
    dec_ex2_is_any_load_dac <= ex2_is_any_load_dac_q
    dec_ex2_is_any_store_dac <= ex2_is_any_store_dac_q
    ex2_dir_rd_act_d <= ((ex1_dir_rd_act | ex1_use_pfetch) | ex1_selimm_addr_val_q)
    ex1_instr_d <= mux(ex1_vld_d, rv_lq_ex0_instr, lit(0x7c00022c, width: 32))
    _ex1_instr_priv_14 = (((((ex1_is_dcbfep | ex1_is_dcbi) | ex1_is_dcbstep) | ex1_is_dcbtep) | ex1_is_dcbtstep) | ex1_is_dcbzep)
    _ex1_instr_priv_15 = (((((_ex1_instr_priv_14 | ex1_is_dci) | ex1_is_icbiep) | ex1_is_ici) | ex1_is_icswepx) | ex1_is_lbepx)
    _ex1_instr_priv_16 = (((((_ex1_instr_priv_15 | ex1_is_ldepx) | ex1_is_lhepx) | ex1_is_lwepx) | ex1_is_mfdp) | ex1_is_mfdpx)
    _ex1_instr_priv_17 = (((((_ex1_instr_priv_16 | ex1_is_msgsnd) | ex1_is_mtdp) | ex1_is_mtdpx) | ex1_is_stbepx) | ex1_is_stdepx)
    ex1_instr_priv <= ((((_ex1_instr_priv_17 | ex1_is_sthepx) | ex1_is_stwepx) | ex1_is_tlbsync) | au_lq_ex1_ldst_priv)
    ex1_instr_hypv <= (ex1_is_msgsnd | ex1_is_tlbsync)
    ex1_dlk_dstor_cond0 <= ((spr_msrp_uclep & spr_msr_gs) & spr_msr_pr)
    ex1_dlk_dstor_cond1 <= (((~spr_msr_ucle) & (~spr_msrp_uclep)) & spr_msr_pr)
    ex1_dlk_dstor_cond2 <= (((~spr_msr_ucle) & (~spr_msr_gs)) & spr_msr_pr)
    ex1_dlock_dstor <= (((ex1_is_dcbtls | ex1_is_dcbtstls) | ex1_is_dcblc) & ((ex1_dlk_dstor_cond0 | ex1_dlk_dstor_cond1) | ex1_dlk_dstor_cond2))
    ex1_ilock_dstor <= ((ex1_is_icbtls | ex1_is_icblc) & ((ex1_dlk_dstor_cond0 | ex1_dlk_dstor_cond1) | ex1_dlk_dstor_cond2))
    _ex1_instr_ehpriv_18 = (((((ex1_is_dcbtls | ex1_is_dcbtstls) | ex1_is_dcblc) | ex1_is_icbtls) | ex1_is_icblc) & spr_msrp_uclep)
    ex1_instr_ehpriv <= ((_ex1_instr_ehpriv_18 & spr_msr_gs) & (~spr_msr_pr))
    ex1_illeg_msgsnd <= (ex1_is_msgsnd & (~spr_ccr2_en_pc_q))
    ex1_illeg_ditc <= (ex1_is_ditc & (~spr_ccr2_en_ditc_q))
    ex1_illeg_icswx <= ((ex1_is_icswx | ex1_is_icswepx) & (~spr_ccr2_en_icswx_q))
    ex1_illeg_instr <= (((((ex1_illeg_msgsnd | ex1_illeg_ditc) | ex1_illeg_icswx) | ex1_illeg_lswi) | ex1_illeg_lmw) | ex1_illeg_upd_form)
    _ex1_fxu_ld_update_19 = ((((((ex1_is_lbzu | ex1_is_lbzux) | ex1_is_ldu) | ex1_is_ldux) | ex1_is_lhau) | ex1_is_lhaux) | ex1_is_lhzu)
    ex1_fxu_ld_update <= ((((_ex1_fxu_ld_update_19 | ex1_is_lhzux) | ex1_is_lwaux) | ex1_is_lwzu) | ex1_is_lwzux)
    ex1_axu_ld_update <= ((~au_lq_ex1_st_v) & au_lq_ex1_ldst_update)
    ex1_ld_w_update <= mux(au_lq_ex1_ldst_v, ex1_axu_ld_update, ex1_fxu_ld_update)
    _ex1_fxu_st_update_20 = ((((((ex1_is_stbu | ex1_is_stbux) | ex1_is_stdu) | ex1_is_stdux) | ex1_is_sthu) | ex1_is_sthux) | ex1_is_stwu)
    ex1_fxu_st_update <= (_ex1_fxu_st_update_20 | ex1_is_stwux)
    ex1_axu_st_update <= (au_lq_ex1_st_v & au_lq_ex1_ldst_update)
    ex1_st_w_update <= mux(au_lq_ex1_ldst_v, ex1_axu_st_update, ex1_fxu_st_update)
    ex1_ra_eq_zero <= (ex1_instr_q[20..16] == lit(0, width: 5))
    ex1_ra_eq_rt <= ((ex1_instr_q[20..16] == ex1_instr_q[25..21]) & (~au_lq_ex1_ldst_v))
    ex1_illeg_upd_form <= ((ex1_ld_w_update & (ex1_ra_eq_zero | ex1_ra_eq_rt)) | (ex1_st_w_update & ex1_ra_eq_zero))
    ex1_num_bytes <= cat(lit(0, width: 2), (~reduce_or(ex1_instr_q[15..11])), ex1_instr_q[15..11])
    ex1_num_bytes_plus3 <= (ex1_num_bytes + lit(3, width: 8)).resize(8)
    ex1_num_regs <= ex1_num_bytes_plus3[7..2]
    ex1_lower_bnd <= cat(lit(0, width: 1), ex1_instr_q[25..21])
    ex1_upper_bnd <= (ex1_lower_bnd + ex1_num_regs).resize(6)
    ex1_upper_bnd_wrap <= cat(lit(0, width: 1), ex1_upper_bnd[4..0])
    ex1_range_wrap <= ex1_upper_bnd[5]
    ex1_ra_in_rng_lmw <= cat(lit(0, width: 1), ex1_instr_q[20..16]).uge(ex1_lower_bnd)
    ex1_ra_in_rng_nowrap <= (cat(lit(0, width: 1), ex1_instr_q[20..16]).uge(ex1_lower_bnd) & (cat(lit(0, width: 1), ex1_instr_q[20..16]) < ex1_upper_bnd))
    ex1_ra_in_rng_wrap <= (cat(lit(0, width: 1), ex1_instr_q[20..16]) < ex1_upper_bnd_wrap)
    ex1_ra_in_rng <= (ex1_ra_in_rng_nowrap | (ex1_ra_in_rng_wrap & ex1_range_wrap))
    ex1_illeg_lswi <= (ex1_is_lswi & ex1_ra_in_rng)
    ex1_illeg_lmw <= (ex1_is_lmw & ex1_ra_in_rng_lmw)
    _ex1_cache_acc_21 = ((self.TBL_VAL_STG_GATE_PT_42_42 | self.TBL_VAL_STG_GATE_PT_34_34) | self.TBL_VAL_STG_GATE_PT_32_32)
    _ex1_cache_acc_22 = (((_ex1_cache_acc_21 | self.TBL_VAL_STG_GATE_PT_31_31) | self.TBL_VAL_STG_GATE_PT_29_29) | self.TBL_VAL_STG_GATE_PT_28_28)
    _ex1_cache_acc_23 = (((_ex1_cache_acc_22 | self.TBL_VAL_STG_GATE_PT_27_27) | self.TBL_VAL_STG_GATE_PT_26_26) | self.TBL_VAL_STG_GATE_PT_25_25)
    _ex1_cache_acc_24 = (((_ex1_cache_acc_23 | self.TBL_VAL_STG_GATE_PT_24_24) | self.TBL_VAL_STG_GATE_PT_23_23) | self.TBL_VAL_STG_GATE_PT_22_22)
    _ex1_cache_acc_25 = (((_ex1_cache_acc_24 | self.TBL_VAL_STG_GATE_PT_21_21) | self.TBL_VAL_STG_GATE_PT_20_20) | self.TBL_VAL_STG_GATE_PT_19_19)
    _ex1_cache_acc_26 = (((_ex1_cache_acc_25 | self.TBL_VAL_STG_GATE_PT_18_18) | self.TBL_VAL_STG_GATE_PT_17_17) | self.TBL_VAL_STG_GATE_PT_16_16)
    _ex1_cache_acc_27 = (((_ex1_cache_acc_26 | self.TBL_VAL_STG_GATE_PT_15_15) | self.TBL_VAL_STG_GATE_PT_14_14) | self.TBL_VAL_STG_GATE_PT_13_13)
    _ex1_cache_acc_28 = (((_ex1_cache_acc_27 | self.TBL_VAL_STG_GATE_PT_12_12) | self.TBL_VAL_STG_GATE_PT_11_11) | self.TBL_VAL_STG_GATE_PT_10_10)
    _ex1_cache_acc_29 = (((_ex1_cache_acc_28 | self.TBL_VAL_STG_GATE_PT_9_9) | self.TBL_VAL_STG_GATE_PT_8_8) | self.TBL_VAL_STG_GATE_PT_7_7)
    ex1_cache_acc <= (((_ex1_cache_acc_29 | self.TBL_VAL_STG_GATE_PT_6_6) | self.TBL_VAL_STG_GATE_PT_1_1) | self.TBL_VAL_STG_GATE_PT_0_0)
    ex1_is_msgsnd <= self.TBL_VAL_STG_GATE_PT_45_45
    dec_dcc_ex1_mbar_instr <= self.TBL_VAL_STG_GATE_PT_43_43
    dec_dcc_ex1_sync_instr <= self.TBL_VAL_STG_GATE_PT_40_40
    dec_dcc_ex1_makeitso_instr <= self.TBL_VAL_STG_GATE_PT_44_44
    dec_dcc_ex1_tlbsync_instr <= self.TBL_VAL_STG_GATE_PT_41_41
    dec_dcc_ex1_wclr_instr <= self.TBL_VAL_STG_GATE_PT_42_42
    dec_dcc_ex1_wchk_instr <= self.TBL_VAL_STG_GATE_PT_47_47
    dec_dcc_ex1_src_gpr <= (self.TBL_VAL_STG_GATE_PT_39_39 | self.TBL_VAL_STG_GATE_PT_2_2)
    dec_dcc_ex1_src_axu <= (self.TBL_VAL_STG_GATE_PT_4_4 | self.TBL_VAL_STG_GATE_PT_3_3)
    dec_dcc_ex1_src_dp <= (self.TBL_VAL_STG_GATE_PT_38_38 | self.TBL_VAL_STG_GATE_PT_5_5)
    dec_dcc_ex1_targ_gpr <= (self.TBL_VAL_STG_GATE_PT_48_48 | self.TBL_VAL_STG_GATE_PT_3_3)
    dec_dcc_ex1_targ_axu <= (self.TBL_VAL_STG_GATE_PT_5_5 | self.TBL_VAL_STG_GATE_PT_2_2)
    dec_dcc_ex1_targ_dp <= (self.TBL_VAL_STG_GATE_PT_39_39 | self.TBL_VAL_STG_GATE_PT_4_4)
    _ex1_cmd_act_30 = ((self.TBL_VAL_STG_GATE_PT_49_49 | self.TBL_VAL_STG_GATE_PT_45_45) | self.TBL_VAL_STG_GATE_PT_44_44)
    _ex1_cmd_act_31 = (((_ex1_cmd_act_30 | self.TBL_VAL_STG_GATE_PT_43_43) | self.TBL_VAL_STG_GATE_PT_42_42) | self.TBL_VAL_STG_GATE_PT_41_41)
    _ex1_cmd_act_32 = (((_ex1_cmd_act_31 | self.TBL_VAL_STG_GATE_PT_40_40) | self.TBL_VAL_STG_GATE_PT_39_39) | self.TBL_VAL_STG_GATE_PT_38_38)
    _ex1_cmd_act_33 = (((_ex1_cmd_act_32 | self.TBL_VAL_STG_GATE_PT_34_34) | self.TBL_VAL_STG_GATE_PT_32_32) | self.TBL_VAL_STG_GATE_PT_31_31)
    _ex1_cmd_act_34 = (((_ex1_cmd_act_33 | self.TBL_VAL_STG_GATE_PT_30_30) | self.TBL_VAL_STG_GATE_PT_28_28) | self.TBL_VAL_STG_GATE_PT_27_27)
    _ex1_cmd_act_35 = (((_ex1_cmd_act_34 | self.TBL_VAL_STG_GATE_PT_26_26) | self.TBL_VAL_STG_GATE_PT_25_25) | self.TBL_VAL_STG_GATE_PT_24_24)
    _ex1_cmd_act_36 = (((_ex1_cmd_act_35 | self.TBL_VAL_STG_GATE_PT_23_23) | self.TBL_VAL_STG_GATE_PT_22_22) | self.TBL_VAL_STG_GATE_PT_21_21)
    _ex1_cmd_act_37 = (((_ex1_cmd_act_36 | self.TBL_VAL_STG_GATE_PT_20_20) | self.TBL_VAL_STG_GATE_PT_19_19) | self.TBL_VAL_STG_GATE_PT_18_18)
    _ex1_cmd_act_38 = (((_ex1_cmd_act_37 | self.TBL_VAL_STG_GATE_PT_17_17) | self.TBL_VAL_STG_GATE_PT_16_16) | self.TBL_VAL_STG_GATE_PT_15_15)
    _ex1_cmd_act_39 = (((_ex1_cmd_act_38 | self.TBL_VAL_STG_GATE_PT_14_14) | self.TBL_VAL_STG_GATE_PT_13_13) | self.TBL_VAL_STG_GATE_PT_12_12)
    _ex1_cmd_act_40 = (((_ex1_cmd_act_39 | self.TBL_VAL_STG_GATE_PT_11_11) | self.TBL_VAL_STG_GATE_PT_10_10) | self.TBL_VAL_STG_GATE_PT_9_9)
    _ex1_cmd_act_41 = (((_ex1_cmd_act_40 | self.TBL_VAL_STG_GATE_PT_8_8) | self.TBL_VAL_STG_GATE_PT_7_7) | self.TBL_VAL_STG_GATE_PT_6_6)
    _ex1_cmd_act_42 = (((_ex1_cmd_act_41 | self.TBL_VAL_STG_GATE_PT_5_5) | self.TBL_VAL_STG_GATE_PT_4_4) | self.TBL_VAL_STG_GATE_PT_3_3)
    ex1_cmd_act <= (((_ex1_cmd_act_42 | self.TBL_VAL_STG_GATE_PT_2_2) | self.TBL_VAL_STG_GATE_PT_1_1) | self.TBL_VAL_STG_GATE_PT_0_0)
    _ctl_dat_ex1_data_act_43 = ((self.TBL_VAL_STG_GATE_PT_39_39 | self.TBL_VAL_STG_GATE_PT_38_38) | self.TBL_VAL_STG_GATE_PT_37_37)
    _ctl_dat_ex1_data_act_44 = (((_ctl_dat_ex1_data_act_43 | self.TBL_VAL_STG_GATE_PT_36_36) | self.TBL_VAL_STG_GATE_PT_35_35) | self.TBL_VAL_STG_GATE_PT_33_33)
    _ctl_dat_ex1_data_act_45 = (((_ctl_dat_ex1_data_act_44 | self.TBL_VAL_STG_GATE_PT_26_26) | self.TBL_VAL_STG_GATE_PT_25_25) | self.TBL_VAL_STG_GATE_PT_19_19)
    _ctl_dat_ex1_data_act_46 = (((_ctl_dat_ex1_data_act_45 | self.TBL_VAL_STG_GATE_PT_14_14) | self.TBL_VAL_STG_GATE_PT_9_9) | self.TBL_VAL_STG_GATE_PT_7_7)
    ctl_dat_ex1_data_act <= (_ctl_dat_ex1_data_act_46 | self.TBL_VAL_STG_GATE_PT_6_6)
    ex1_mtspr_trace <= self.TBL_VAL_STG_GATE_PT_49_49
    _ex1_derat_act_47 = ((self.TBL_VAL_STG_GATE_PT_34_34 | self.TBL_VAL_STG_GATE_PT_32_32) | self.TBL_VAL_STG_GATE_PT_31_31)
    _ex1_derat_act_48 = (((_ex1_derat_act_47 | self.TBL_VAL_STG_GATE_PT_29_29) | self.TBL_VAL_STG_GATE_PT_28_28) | self.TBL_VAL_STG_GATE_PT_27_27)
    _ex1_derat_act_49 = (((_ex1_derat_act_48 | self.TBL_VAL_STG_GATE_PT_26_26) | self.TBL_VAL_STG_GATE_PT_25_25) | self.TBL_VAL_STG_GATE_PT_24_24)
    _ex1_derat_act_50 = (((_ex1_derat_act_49 | self.TBL_VAL_STG_GATE_PT_23_23) | self.TBL_VAL_STG_GATE_PT_22_22) | self.TBL_VAL_STG_GATE_PT_21_21)
    _ex1_derat_act_51 = (((_ex1_derat_act_50 | self.TBL_VAL_STG_GATE_PT_20_20) | self.TBL_VAL_STG_GATE_PT_19_19) | self.TBL_VAL_STG_GATE_PT_18_18)
    _ex1_derat_act_52 = (((_ex1_derat_act_51 | self.TBL_VAL_STG_GATE_PT_17_17) | self.TBL_VAL_STG_GATE_PT_16_16) | self.TBL_VAL_STG_GATE_PT_15_15)
    _ex1_derat_act_53 = (((_ex1_derat_act_52 | self.TBL_VAL_STG_GATE_PT_14_14) | self.TBL_VAL_STG_GATE_PT_13_13) | self.TBL_VAL_STG_GATE_PT_12_12)
    _ex1_derat_act_54 = (((_ex1_derat_act_53 | self.TBL_VAL_STG_GATE_PT_11_11) | self.TBL_VAL_STG_GATE_PT_10_10) | self.TBL_VAL_STG_GATE_PT_9_9)
    _ex1_derat_act_55 = (((_ex1_derat_act_54 | self.TBL_VAL_STG_GATE_PT_8_8) | self.TBL_VAL_STG_GATE_PT_7_7) | self.TBL_VAL_STG_GATE_PT_6_6)
    ex1_derat_act <= ((_ex1_derat_act_55 | self.TBL_VAL_STG_GATE_PT_1_1) | self.TBL_VAL_STG_GATE_PT_0_0)
    _ex1_dir_rd_act_56 = ((self.TBL_VAL_STG_GATE_PT_46_46 | self.TBL_VAL_STG_GATE_PT_37_37) | self.TBL_VAL_STG_GATE_PT_35_35)
    _ex1_dir_rd_act_57 = (((_ex1_dir_rd_act_56 | self.TBL_VAL_STG_GATE_PT_33_33) | self.TBL_VAL_STG_GATE_PT_31_31) | self.TBL_VAL_STG_GATE_PT_28_28)
    _ex1_dir_rd_act_58 = (((_ex1_dir_rd_act_57 | self.TBL_VAL_STG_GATE_PT_27_27) | self.TBL_VAL_STG_GATE_PT_26_26) | self.TBL_VAL_STG_GATE_PT_25_25)
    _ex1_dir_rd_act_59 = (((_ex1_dir_rd_act_58 | self.TBL_VAL_STG_GATE_PT_22_22) | self.TBL_VAL_STG_GATE_PT_19_19) | self.TBL_VAL_STG_GATE_PT_14_14)
    ex1_dir_rd_act <= (((_ex1_dir_rd_act_59 | self.TBL_VAL_STG_GATE_PT_9_9) | self.TBL_VAL_STG_GATE_PT_7_7) | self.TBL_VAL_STG_GATE_PT_6_6)
    _ex1_derat_is_load_60 = (((self.TBL_LD_ST_DEC_PT_78_78 | self.TBL_LD_ST_DEC_PT_74_74) | self.TBL_LD_ST_DEC_PT_73_73) | self.TBL_LD_ST_DEC_PT_68_68)
    _ex1_derat_is_load_61 = (((_ex1_derat_is_load_60 | self.TBL_LD_ST_DEC_PT_67_67) | self.TBL_LD_ST_DEC_PT_65_65) | self.TBL_LD_ST_DEC_PT_64_64)
    _ex1_derat_is_load_62 = (((_ex1_derat_is_load_61 | self.TBL_LD_ST_DEC_PT_60_60) | self.TBL_LD_ST_DEC_PT_58_58) | self.TBL_LD_ST_DEC_PT_56_56)
    _ex1_derat_is_load_63 = (((_ex1_derat_is_load_62 | self.TBL_LD_ST_DEC_PT_55_55) | self.TBL_LD_ST_DEC_PT_52_52) | self.TBL_LD_ST_DEC_PT_51_51)
    _ex1_derat_is_load_64 = (((_ex1_derat_is_load_63 | self.TBL_LD_ST_DEC_PT_50_50) | self.TBL_LD_ST_DEC_PT_49_49) | self.TBL_LD_ST_DEC_PT_48_48)
    _ex1_derat_is_load_65 = (((_ex1_derat_is_load_64 | self.TBL_LD_ST_DEC_PT_46_46) | self.TBL_LD_ST_DEC_PT_45_45) | self.TBL_LD_ST_DEC_PT_44_44)
    _ex1_derat_is_load_66 = (((_ex1_derat_is_load_65 | self.TBL_LD_ST_DEC_PT_43_43) | self.TBL_LD_ST_DEC_PT_38_38) | self.TBL_LD_ST_DEC_PT_36_36)
    _ex1_derat_is_load_67 = (((_ex1_derat_is_load_66 | self.TBL_LD_ST_DEC_PT_35_35) | self.TBL_LD_ST_DEC_PT_33_33) | self.TBL_LD_ST_DEC_PT_28_28)
    _ex1_derat_is_load_68 = (((_ex1_derat_is_load_67 | self.TBL_LD_ST_DEC_PT_27_27) | self.TBL_LD_ST_DEC_PT_24_24) | self.TBL_LD_ST_DEC_PT_23_23)
    _ex1_derat_is_load_69 = (((_ex1_derat_is_load_68 | self.TBL_LD_ST_DEC_PT_21_21) | self.TBL_LD_ST_DEC_PT_18_18) | self.TBL_LD_ST_DEC_PT_16_16)
    _ex1_derat_is_load_70 = (((_ex1_derat_is_load_69 | self.TBL_LD_ST_DEC_PT_14_14) | self.TBL_LD_ST_DEC_PT_13_13) | self.TBL_LD_ST_DEC_PT_10_10)
    ex1_derat_is_load <= (_ex1_derat_is_load_70 | self.TBL_LD_ST_DEC_PT_4_4)
    _ex1_derat_is_store_71 = (((self.TBL_LD_ST_DEC_PT_76_76 | self.TBL_LD_ST_DEC_PT_75_75) | self.TBL_LD_ST_DEC_PT_71_71) | self.TBL_LD_ST_DEC_PT_70_70)
    _ex1_derat_is_store_72 = (((_ex1_derat_is_store_71 | self.TBL_LD_ST_DEC_PT_66_66) | self.TBL_LD_ST_DEC_PT_63_63) | self.TBL_LD_ST_DEC_PT_62_62)
    _ex1_derat_is_store_73 = (((_ex1_derat_is_store_72 | self.TBL_LD_ST_DEC_PT_61_61) | self.TBL_LD_ST_DEC_PT_59_59) | self.TBL_LD_ST_DEC_PT_57_57)
    _ex1_derat_is_store_74 = (((_ex1_derat_is_store_73 | self.TBL_LD_ST_DEC_PT_53_53) | self.TBL_LD_ST_DEC_PT_47_47) | self.TBL_LD_ST_DEC_PT_41_41)
    _ex1_derat_is_store_75 = (((_ex1_derat_is_store_74 | self.TBL_LD_ST_DEC_PT_39_39) | self.TBL_LD_ST_DEC_PT_37_37) | self.TBL_LD_ST_DEC_PT_34_34)
    _ex1_derat_is_store_76 = (((_ex1_derat_is_store_75 | self.TBL_LD_ST_DEC_PT_32_32) | self.TBL_LD_ST_DEC_PT_30_30) | self.TBL_LD_ST_DEC_PT_29_29)
    _ex1_derat_is_store_77 = (((_ex1_derat_is_store_76 | self.TBL_LD_ST_DEC_PT_26_26) | self.TBL_LD_ST_DEC_PT_25_25) | self.TBL_LD_ST_DEC_PT_22_22)
    _ex1_derat_is_store_78 = (((_ex1_derat_is_store_77 | self.TBL_LD_ST_DEC_PT_20_20) | self.TBL_LD_ST_DEC_PT_12_12) | self.TBL_LD_ST_DEC_PT_11_11)
    ex1_derat_is_store <= (((_ex1_derat_is_store_78 | self.TBL_LD_ST_DEC_PT_9_9) | self.TBL_LD_ST_DEC_PT_8_8) | self.TBL_LD_ST_DEC_PT_0_0)
    _ex1_load_instr_79 = (((self.TBL_LD_ST_DEC_PT_69_69 | self.TBL_LD_ST_DEC_PT_64_64) | self.TBL_LD_ST_DEC_PT_60_60) | self.TBL_LD_ST_DEC_PT_58_58)
    _ex1_load_instr_80 = (((_ex1_load_instr_79 | self.TBL_LD_ST_DEC_PT_51_51) | self.TBL_LD_ST_DEC_PT_49_49) | self.TBL_LD_ST_DEC_PT_44_44)
    _ex1_load_instr_81 = (((_ex1_load_instr_80 | self.TBL_LD_ST_DEC_PT_42_42) | self.TBL_LD_ST_DEC_PT_38_38) | self.TBL_LD_ST_DEC_PT_36_36)
    _ex1_load_instr_82 = (((_ex1_load_instr_81 | self.TBL_LD_ST_DEC_PT_33_33) | self.TBL_LD_ST_DEC_PT_27_27) | self.TBL_LD_ST_DEC_PT_18_18)
    ex1_load_instr <= ((_ex1_load_instr_82 | self.TBL_LD_ST_DEC_PT_17_17) | self.TBL_LD_ST_DEC_PT_15_15)
    _dec_dcc_ex1_store_instr_83 = (((self.TBL_LD_ST_DEC_PT_63_63 | self.TBL_LD_ST_DEC_PT_59_59) | self.TBL_LD_ST_DEC_PT_57_57) | self.TBL_LD_ST_DEC_PT_47_47)
    _dec_dcc_ex1_store_instr_84 = (((_dec_dcc_ex1_store_instr_83 | self.TBL_LD_ST_DEC_PT_41_41) | self.TBL_LD_ST_DEC_PT_37_37) | self.TBL_LD_ST_DEC_PT_34_34)
    _dec_dcc_ex1_store_instr_85 = (((_dec_dcc_ex1_store_instr_84 | self.TBL_LD_ST_DEC_PT_32_32) | self.TBL_LD_ST_DEC_PT_30_30) | self.TBL_LD_ST_DEC_PT_29_29)
    _dec_dcc_ex1_store_instr_86 = (((_dec_dcc_ex1_store_instr_85 | self.TBL_LD_ST_DEC_PT_26_26) | self.TBL_LD_ST_DEC_PT_25_25) | self.TBL_LD_ST_DEC_PT_22_22)
    _dec_dcc_ex1_store_instr_87 = (((_dec_dcc_ex1_store_instr_86 | self.TBL_LD_ST_DEC_PT_20_20) | self.TBL_LD_ST_DEC_PT_12_12) | self.TBL_LD_ST_DEC_PT_11_11)
    dec_dcc_ex1_store_instr <= ((_dec_dcc_ex1_store_instr_87 | self.TBL_LD_ST_DEC_PT_9_9) | self.TBL_LD_ST_DEC_PT_8_8)
    dec_dcc_ex1_algebraic <= ((self.TBL_LD_ST_DEC_PT_69_69 | self.TBL_LD_ST_DEC_PT_21_21) | self.TBL_LD_ST_DEC_PT_19_19)
    dec_dcc_ex1_ldawx_instr <= self.TBL_LD_ST_DEC_PT_49_49
    _dec_dcc_ex1_optype1_88 = (((self.TBL_LD_ST_DEC_PT_58_58 | self.TBL_LD_ST_DEC_PT_57_57) | self.TBL_LD_ST_DEC_PT_35_35) | self.TBL_LD_ST_DEC_PT_33_33)
    _dec_dcc_ex1_optype1_89 = (((_dec_dcc_ex1_optype1_88 | self.TBL_LD_ST_DEC_PT_32_32) | self.TBL_LD_ST_DEC_PT_29_29) | self.TBL_LD_ST_DEC_PT_13_13)
    dec_dcc_ex1_optype1 <= ((_dec_dcc_ex1_optype1_89 | self.TBL_LD_ST_DEC_PT_9_9) | self.TBL_LD_ST_DEC_PT_5_5)
    dec_dcc_ex1_optype16 <= self.TBL_LD_ST_DEC_PT_7_7
    _dec_dcc_ex1_optype2_90 = (((self.TBL_LD_ST_DEC_PT_64_64 | self.TBL_LD_ST_DEC_PT_60_60) | self.TBL_LD_ST_DEC_PT_59_59) | self.TBL_LD_ST_DEC_PT_47_47)
    _dec_dcc_ex1_optype2_91 = (((_dec_dcc_ex1_optype2_90 | self.TBL_LD_ST_DEC_PT_36_36) | self.TBL_LD_ST_DEC_PT_34_34) | self.TBL_LD_ST_DEC_PT_30_30)
    _dec_dcc_ex1_optype2_92 = (((_dec_dcc_ex1_optype2_91 | self.TBL_LD_ST_DEC_PT_23_23) | self.TBL_LD_ST_DEC_PT_8_8) | self.TBL_LD_ST_DEC_PT_4_4)
    dec_dcc_ex1_optype2 <= (_dec_dcc_ex1_optype2_92 | self.TBL_LD_ST_DEC_PT_3_3)
    dec_dcc_ex1_optype32 <= self.TBL_LD_ST_DEC_PT_6_6
    _dec_dcc_ex1_optype4_93 = (((self.TBL_LD_ST_DEC_PT_75_75 | self.TBL_LD_ST_DEC_PT_52_52) | self.TBL_LD_ST_DEC_PT_45_45) | self.TBL_LD_ST_DEC_PT_44_44)
    _dec_dcc_ex1_optype4_94 = (((_dec_dcc_ex1_optype4_93 | self.TBL_LD_ST_DEC_PT_39_39) | self.TBL_LD_ST_DEC_PT_31_31) | self.TBL_LD_ST_DEC_PT_27_27)
    _dec_dcc_ex1_optype4_95 = (((_dec_dcc_ex1_optype4_94 | self.TBL_LD_ST_DEC_PT_26_26) | self.TBL_LD_ST_DEC_PT_25_25) | self.TBL_LD_ST_DEC_PT_21_21)
    _dec_dcc_ex1_optype4_96 = (((_dec_dcc_ex1_optype4_95 | self.TBL_LD_ST_DEC_PT_16_16) | self.TBL_LD_ST_DEC_PT_12_12) | self.TBL_LD_ST_DEC_PT_10_10)
    dec_dcc_ex1_optype4 <= ((_dec_dcc_ex1_optype4_96 | self.TBL_LD_ST_DEC_PT_1_1) | self.TBL_LD_ST_DEC_PT_0_0)
    _dec_dcc_ex1_optype8_97 = (((self.TBL_LD_ST_DEC_PT_67_67 | self.TBL_LD_ST_DEC_PT_63_63) | self.TBL_LD_ST_DEC_PT_51_51) | self.TBL_LD_ST_DEC_PT_49_49)
    _dec_dcc_ex1_optype8_98 = (((_dec_dcc_ex1_optype8_97 | self.TBL_LD_ST_DEC_PT_41_41) | self.TBL_LD_ST_DEC_PT_40_40) | self.TBL_LD_ST_DEC_PT_38_38)
    _dec_dcc_ex1_optype8_99 = (((_dec_dcc_ex1_optype8_98 | self.TBL_LD_ST_DEC_PT_37_37) | self.TBL_LD_ST_DEC_PT_14_14) | self.TBL_LD_ST_DEC_PT_11_11)
    dec_dcc_ex1_optype8 <= (_dec_dcc_ex1_optype8_99 | self.TBL_LD_ST_DEC_PT_2_2)
    _ex1_dcm_instr_100 = (((self.TBL_LD_ST_DEC_PT_77_77 | self.TBL_LD_ST_DEC_PT_76_76) | self.TBL_LD_ST_DEC_PT_74_74) | self.TBL_LD_ST_DEC_PT_73_73)
    _ex1_dcm_instr_101 = (((_ex1_dcm_instr_100 | self.TBL_LD_ST_DEC_PT_71_71) | self.TBL_LD_ST_DEC_PT_70_70) | self.TBL_LD_ST_DEC_PT_68_68)
    _ex1_dcm_instr_102 = (((_ex1_dcm_instr_101 | self.TBL_LD_ST_DEC_PT_66_66) | self.TBL_LD_ST_DEC_PT_65_65) | self.TBL_LD_ST_DEC_PT_62_62)
    _ex1_dcm_instr_103 = (((_ex1_dcm_instr_102 | self.TBL_LD_ST_DEC_PT_61_61) | self.TBL_LD_ST_DEC_PT_56_56) | self.TBL_LD_ST_DEC_PT_55_55)
    _ex1_dcm_instr_104 = (((_ex1_dcm_instr_103 | self.TBL_LD_ST_DEC_PT_48_48) | self.TBL_LD_ST_DEC_PT_46_46) | self.TBL_LD_ST_DEC_PT_43_43)
    ex1_dcm_instr <= (_ex1_dcm_instr_104 | self.TBL_LD_ST_DEC_PT_28_28)
    dec_dcc_ex1_strg_index <= self.TBL_LD_ST_DEC_PT_72_72
    _ex1_is_any_load_dac_105 = (((_ex1_derat_is_load_62 | self.TBL_LD_ST_DEC_PT_52_52) | self.TBL_LD_ST_DEC_PT_51_51) | self.TBL_LD_ST_DEC_PT_50_50)
    _ex1_is_any_load_dac_106 = (((_ex1_is_any_load_dac_105 | self.TBL_LD_ST_DEC_PT_49_49) | self.TBL_LD_ST_DEC_PT_45_45) | self.TBL_LD_ST_DEC_PT_44_44)
    _ex1_is_any_load_dac_107 = (((_ex1_is_any_load_dac_106 | self.TBL_LD_ST_DEC_PT_43_43) | self.TBL_LD_ST_DEC_PT_38_38) | self.TBL_LD_ST_DEC_PT_36_36)
    _ex1_is_any_load_dac_108 = (((_ex1_is_any_load_dac_107 | self.TBL_LD_ST_DEC_PT_35_35) | self.TBL_LD_ST_DEC_PT_33_33) | self.TBL_LD_ST_DEC_PT_28_28)
    _ex1_is_any_load_dac_109 = (((_ex1_is_any_load_dac_108 | self.TBL_LD_ST_DEC_PT_27_27) | self.TBL_LD_ST_DEC_PT_24_24) | self.TBL_LD_ST_DEC_PT_23_23)
    _ex1_is_any_load_dac_110 = (((_ex1_is_any_load_dac_109 | self.TBL_LD_ST_DEC_PT_21_21) | self.TBL_LD_ST_DEC_PT_18_18) | self.TBL_LD_ST_DEC_PT_16_16)
    _ex1_is_any_load_dac_111 = (((_ex1_is_any_load_dac_110 | self.TBL_LD_ST_DEC_PT_14_14) | self.TBL_LD_ST_DEC_PT_13_13) | self.TBL_LD_ST_DEC_PT_10_10)
    ex1_is_any_load_dac <= (_ex1_is_any_load_dac_111 | self.TBL_LD_ST_DEC_PT_4_4)
    _ex1_is_any_store_dac_112 = (((self.TBL_LD_ST_DEC_PT_76_76 | self.TBL_LD_ST_DEC_PT_71_71) | self.TBL_LD_ST_DEC_PT_70_70) | self.TBL_LD_ST_DEC_PT_66_66)
    _ex1_is_any_store_dac_113 = (((_ex1_is_any_store_dac_112 | self.TBL_LD_ST_DEC_PT_63_63) | self.TBL_LD_ST_DEC_PT_62_62) | self.TBL_LD_ST_DEC_PT_61_61)
    _ex1_is_any_store_dac_114 = (((_ex1_is_any_store_dac_113 | self.TBL_LD_ST_DEC_PT_59_59) | self.TBL_LD_ST_DEC_PT_57_57) | self.TBL_LD_ST_DEC_PT_55_55)
    _ex1_is_any_store_dac_115 = (((_ex1_is_any_store_dac_114 | self.TBL_LD_ST_DEC_PT_53_53) | self.TBL_LD_ST_DEC_PT_48_48) | self.TBL_LD_ST_DEC_PT_47_47)
    _ex1_is_any_store_dac_116 = (((_ex1_is_any_store_dac_115 | self.TBL_LD_ST_DEC_PT_46_46) | self.TBL_LD_ST_DEC_PT_41_41) | self.TBL_LD_ST_DEC_PT_37_37)
    _ex1_is_any_store_dac_117 = (((_ex1_is_any_store_dac_116 | self.TBL_LD_ST_DEC_PT_34_34) | self.TBL_LD_ST_DEC_PT_32_32) | self.TBL_LD_ST_DEC_PT_30_30)
    _ex1_is_any_store_dac_118 = (((_ex1_is_any_store_dac_117 | self.TBL_LD_ST_DEC_PT_29_29) | self.TBL_LD_ST_DEC_PT_26_26) | self.TBL_LD_ST_DEC_PT_25_25)
    _ex1_is_any_store_dac_119 = (((_ex1_is_any_store_dac_118 | self.TBL_LD_ST_DEC_PT_22_22) | self.TBL_LD_ST_DEC_PT_20_20) | self.TBL_LD_ST_DEC_PT_12_12)
    _ex1_is_any_store_dac_120 = (((_ex1_is_any_store_dac_119 | self.TBL_LD_ST_DEC_PT_11_11) | self.TBL_LD_ST_DEC_PT_9_9) | self.TBL_LD_ST_DEC_PT_8_8)
    ex1_is_any_store_dac <= (_ex1_is_any_store_dac_120 | self.TBL_LD_ST_DEC_PT_0_0)
    _ex1_resv_instr_121 = (((self.TBL_LD_ST_DEC_PT_64_64 | self.TBL_LD_ST_DEC_PT_58_58) | self.TBL_LD_ST_DEC_PT_57_57) | self.TBL_LD_ST_DEC_PT_54_54)
    ex1_resv_instr <= (((_ex1_resv_instr_121 | self.TBL_LD_ST_DEC_PT_52_52) | self.TBL_LD_ST_DEC_PT_51_51) | self.TBL_LD_ST_DEC_PT_47_47)
    dec_derat_ex1_is_load <= ex1_derat_is_load
    dec_derat_ex1_is_store <= ex1_derat_is_store
    ex1_is_ditc <= (((ex1_is_mtdpx | ex1_is_mtdp) | ex1_is_mfdpx) | ex1_is_mfdp)
    ex1_opcode_is_62 <= (ex1_instr_q[31..26] == lit(62, width: 6))
    ex1_opcode_is_58 <= (ex1_instr_q[31..26] == lit(58, width: 6))
    ex1_opcode_is_31 <= (ex1_instr_q[31..26] == lit(31, width: 6))
    ex1_is_dcbf <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(86, width: 10)))
    ex1_is_dcbi <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x1d6, width: 10)))
    ex1_is_dcbst <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(54, width: 10)))
    ex1_is_dcblc <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x186, width: 10)))
    ex1_is_dcbt <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x116, width: 10)))
    ex1_is_dcbtls <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(166, width: 10)))
    ex1_is_dcbtst <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(246, width: 10)))
    ex1_is_dcbtstls <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(134, width: 10)))
    ex1_is_dcbz <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3f6, width: 10)))
    ex1_is_dci <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x1c6, width: 10)))
    ex1_is_ici <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3c6, width: 10)))
    ex1_is_icbi <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3d6, width: 10)))
    ex1_is_icblc <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(230, width: 10)))
    ex1_is_icbt <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(22, width: 10)))
    ex1_is_icbtls <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x1e6, width: 10)))
    ex1_is_lbz <= (ex1_instr_q[31..26] == lit(34, width: 6))
    ex1_is_lbzu <= (ex1_instr_q[31..26] == lit(35, width: 6))
    ex1_is_lbzux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(119, width: 10)))
    ex1_is_ld <= (ex1_opcode_is_58 & (ex1_instr_q[1..0] == lit(0, width: 2)))
    ex1_is_ldbrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x214, width: 10)))
    ex1_is_ldu <= (ex1_opcode_is_58 & (ex1_instr_q[1..0] == lit(1, width: 2)))
    ex1_is_ldux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(53, width: 10)))
    ex1_is_lha <= (ex1_instr_q[31..26] == lit(42, width: 6))
    ex1_is_lhau <= (ex1_instr_q[31..26] == lit(43, width: 6))
    ex1_is_lhaux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x177, width: 10)))
    ex1_is_lhbrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x316, width: 10)))
    ex1_is_lhzux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x137, width: 10)))
    ex1_is_lhz <= (ex1_instr_q[31..26] == lit(40, width: 6))
    ex1_is_lhzu <= (ex1_instr_q[31..26] == lit(41, width: 6))
    ex1_is_lmw <= (ex1_instr_q[31..26] == lit(46, width: 6))
    ex1_is_lswi <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x255, width: 10)))
    ex1_is_lwa <= (ex1_opcode_is_58 & (ex1_instr_q[1..0] == lit(2, width: 2)))
    ex1_is_lwaux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x175, width: 10)))
    ex1_is_lwz <= (ex1_instr_q[31..26] == lit(32, width: 6))
    ex1_is_lwzu <= (ex1_instr_q[31..26] == lit(33, width: 6))
    ex1_is_lwzux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(55, width: 10)))
    ex1_is_lwbrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x216, width: 10)))
    ex1_is_mfdp <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(35, width: 10)))
    ex1_is_mfdpx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(3, width: 10)))
    ex1_is_mtdp <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(99, width: 10)))
    ex1_is_mtdpx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(67, width: 10)))
    ex1_is_stb <= (ex1_instr_q[31..26] == lit(38, width: 6))
    ex1_is_stbu <= (ex1_instr_q[31..26] == lit(39, width: 6))
    ex1_is_stbux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(247, width: 10)))
    ex1_is_std <= (ex1_opcode_is_62 & (ex1_instr_q[1..0] == lit(0, width: 2)))
    ex1_is_stdbrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x294, width: 10)))
    ex1_is_stdu <= (ex1_opcode_is_62 & (ex1_instr_q[1..0] == lit(1, width: 2)))
    ex1_is_stdux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(181, width: 10)))
    ex1_is_sth <= (ex1_instr_q[31..26] == lit(44, width: 6))
    ex1_is_sthu <= (ex1_instr_q[31..26] == lit(45, width: 6))
    ex1_is_sthux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x1b7, width: 10)))
    ex1_is_sthbrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x396, width: 10)))
    ex1_is_stmw <= (ex1_instr_q[31..26] == lit(47, width: 6))
    ex1_is_stswi <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x2d5, width: 10)))
    ex1_is_stw <= (ex1_instr_q[31..26] == lit(36, width: 6))
    ex1_is_stwu <= (ex1_instr_q[31..26] == lit(37, width: 6))
    ex1_is_stwux <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(183, width: 10)))
    ex1_is_stwbrx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x296, width: 10)))
    ex1_is_tlbsync <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x236, width: 10)))
    ex1_is_dcbstep <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(63, width: 10)))
    ex1_is_dcbtep <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x13f, width: 10)))
    ex1_is_dcbfep <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(127, width: 10)))
    ex1_is_dcbtstep <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(255, width: 10)))
    ex1_is_icbiep <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3df, width: 10)))
    ex1_is_dcbzep <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3ff, width: 10)))
    ex1_is_icswx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x196, width: 10)))
    ex1_is_icswepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3b6, width: 10)))
    ex1_is_wclr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x3a6, width: 10)))
    ex1_wclr_one_val <= ((ex1_vld_q & ex1_is_wclr) & ex1_instr_q[22])
    ex1_is_lbepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(95, width: 10)))
    ex1_is_ldepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(29, width: 10)))
    ex1_is_lhepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x11f, width: 10)))
    ex1_is_lwepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(31, width: 10)))
    ex1_is_stbepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(223, width: 10)))
    ex1_is_stdepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(157, width: 10)))
    ex1_is_sthepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x19f, width: 10)))
    ex1_is_stwepx <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(159, width: 10)))
    ex0_is_lbepx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(95, width: 10)))
    ex0_is_lhepx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(0x11f, width: 10)))
    ex0_is_lwepx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(31, width: 10)))
    ex0_is_ldepx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(29, width: 10)))
    ex0_is_dcbfep <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(127, width: 10)))
    ex0_is_dcbtep <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(0x13f, width: 10)))
    ex0_is_dcbtstep <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(255, width: 10)))
    ex0_is_dcbstep <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(63, width: 10)))
    ex0_is_icbiep <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(0x3df, width: 10)))
    ex0_is_dcbzep <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(0x3ff, width: 10)))
    ex0_is_stbepx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(223, width: 10)))
    ex0_is_sthepx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(0x19f, width: 10)))
    ex0_is_stwepx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(159, width: 10)))
    ex0_is_stdepx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(157, width: 10)))
    ex0_is_icswepx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(0x3b6, width: 10)))
    ex0_is_larx <= (((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..8] == lit(0, width: 3))) & (rv_lq_ex0_instr[5..1] == lit(20, width: 5)))
    _ex0_is_stcx_122 = (((rv_lq_ex0_instr[10..6] == lit(21, width: 5)) | (rv_lq_ex0_instr[10..6] == lit(22, width: 5))) | (rv_lq_ex0_instr[10..6] == lit(4, width: 5)))
    ex0_is_stcx <= (((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[5..1] == lit(22, width: 5))) & (_ex0_is_stcx_122 | (rv_lq_ex0_instr[10..6] == lit(6, width: 5))))
    ex0_is_ldawx <= ((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[10..1] == lit(212, width: 10)))
    ex0_is_icswxdot <= (((rv_lq_ex0_instr[31..26] == lit(31, width: 6)) & (rv_lq_ex0_instr[9..7] == lit(6, width: 3))) & (rv_lq_ex0_instr[5..0] == lit(45, width: 6)))
    _siv_123 = cat(
      spr_msr_pr_latch_scout, spr_msr_ucle_latch_scout, spr_msrp_uclep_latch_scout,
      spr_ccr2_en_pc_latch_scout, spr_ccr2_en_ditc_latch_scout, spr_ccr2_en_icswx_latch_scout,
      ex0_vld_latch_scout, ex1_vld_latch_scout, ex2_vld_latch_scout, ex3_vld_latch_scout,
      ex4_vld_latch_scout, ex5_vld_latch_scout, ex0_stg_act_latch_scout, ex1_stg_act_latch_scout,
      ex2_stg_act_latch_scout, ex3_stg_act_latch_scout, ex4_stg_act_latch_scout,
      ex5_stg_act_latch_scout, ex6_stg_act_latch_scout, ex7_stg_act_latch_scout,
      ex1_ucode_latch_scout, ex1_ucode_cnt_latch_scout, ex1_instr_latch_scout,
      ex2_is_any_load_dac_latch_scout, ex2_is_any_store_dac_latch_scout, ex2_dir_rd_act_latch_scout,
      ex0_tid_latch_scout, ex1_tid_latch_scout, ex2_tid_latch_scout, ex3_tid_latch_scout,
      ex4_tid_latch_scout, ex1_s1_vld_latch_scout, ex1_s2_vld_latch_scout, ex1_t1_we_latch_scout,
      ex2_t1_we_latch_scout, ex3_t1_we_latch_scout, ex4_t1_we_latch_scout, ex5_t1_we_latch_scout,
      ex6_t1_we_latch_scout, lq_xu_ex5_act_latch_scout, ex1_t1_wa_latch_scout, ex1_t3_wa_latch_scout,
      ex1_itag_latch_scout, ex2_itag_latch_scout, release_itag_latch_scout, release_tid_latch_scout,
      release_itag_vld_latch_scout, ex0_needs_release_latch_scout, ex1_needs_release_latch_scout,
      ex2_needs_release_latch_scout, ex2_physical_upd_latch_scout, ex3_req_abort_rpt_latch_scout,
      ex4_req_abort_rpt_latch_scout, ex5_req_abort_rpt_latch_scout, ex2_axu_physical_upd_latch_scout,
      ex3_axu_abort_rpt_latch_scout, ex4_axu_abort_rpt_latch_scout, ex5_axu_abort_rpt_latch_scout,
      ex1_release_attmp_latch_scout, stq3_release_attmp_latch_scout, stq3_needs_release_latch_scout,
      stq2_release_vld_latch_scout, stq3_release_vld_latch_scout, stq4_release_vld_latch_scout,
      stq5_release_vld_latch_scout, stq6_release_vld_latch_scout, stq7_release_vld_latch_scout,
      xu_lq_hold_req_latch_scout, mm_hold_req_latch_scout, mm_hold_done_latch_scout,
      rv1_hold_taken_latch_scout, ex0_hold_taken_latch_scout, ex1_hold_taken_latch_scout,
      rv1_back_inv_latch_scout, ex0_back_inv_latch_scout, ex0_back_inv_addr_latch_scout,
      ex1_selimm_addr_val_latch_scout, ex1_selimm_addr_latch_scout, ex0_arr_rd_val_latch_scout,
      ex0_arr_rd_congr_cl_latch_scout, ex0_derat_snoop_val_latch_scout,
      ex0_derat_snoop_addr_latch_scout, iu_lq_cp_flush_latch_scout, stq6_mftgpr_val_latch_scout,
      stq7_mftgpr_val_latch_scout, stq2_release_itag_latch_scout, stq2_release_tid_latch_scout
    )
    siv <= cat(_siv_123, scan_in)
    scan_out <= spr_msr_gs_latch_scout
    spr_msr_gs_latch_scin <= spr_msr_pr_latch_scout
    spr_msr_pr_latch_scin <= spr_msr_ucle_latch_scout
    spr_msr_ucle_latch_scin <= spr_msrp_uclep_latch_scout
    spr_msrp_uclep_latch_scin <= spr_ccr2_en_pc_latch_scout
    spr_ccr2_en_pc_latch_scin <= spr_ccr2_en_ditc_latch_scout
    spr_ccr2_en_ditc_latch_scin <= spr_ccr2_en_icswx_latch_scout
    spr_ccr2_en_icswx_latch_scin <= ex0_vld_latch_scout
    ex0_vld_latch_scin <= ex1_vld_latch_scout
    ex1_vld_latch_scin <= ex2_vld_latch_scout
    ex2_vld_latch_scin <= ex3_vld_latch_scout
    ex3_vld_latch_scin <= ex4_vld_latch_scout
    ex4_vld_latch_scin <= ex5_vld_latch_scout
    ex5_vld_latch_scin <= ex0_stg_act_latch_scout
    ex0_stg_act_latch_scin <= ex1_stg_act_latch_scout
    ex1_stg_act_latch_scin <= ex2_stg_act_latch_scout
    ex2_stg_act_latch_scin <= ex3_stg_act_latch_scout
    ex3_stg_act_latch_scin <= ex4_stg_act_latch_scout
    ex4_stg_act_latch_scin <= ex5_stg_act_latch_scout
    ex5_stg_act_latch_scin <= ex6_stg_act_latch_scout
    ex6_stg_act_latch_scin <= ex7_stg_act_latch_scout
    ex7_stg_act_latch_scin <= ex1_ucode_latch_scout[1]
    ex1_ucode_latch_scin <= cat(ex1_ucode_latch_scout[0], ex1_ucode_cnt_latch_scout[2])
    ex1_ucode_cnt_latch_scin <= cat(ex1_ucode_cnt_latch_scout[1..0], ex1_instr_latch_scout[31])
    ex1_instr_latch_scin <= cat(ex1_instr_latch_scout[30..0], ex2_is_any_load_dac_latch_scout)
    ex2_is_any_load_dac_latch_scin <= ex2_is_any_store_dac_latch_scout
    ex2_is_any_store_dac_latch_scin <= ex2_dir_rd_act_latch_scout
    ex2_dir_rd_act_latch_scin <= ex0_tid_latch_scout
    ex0_tid_latch_scin <= ex1_tid_latch_scout
    ex1_tid_latch_scin <= ex2_tid_latch_scout
    ex2_tid_latch_scin <= ex3_tid_latch_scout
    ex3_tid_latch_scin <= ex4_tid_latch_scout
    ex4_tid_latch_scin <= ex1_s1_vld_latch_scout
    ex1_s1_vld_latch_scin <= ex1_s2_vld_latch_scout
    ex1_s2_vld_latch_scin <= ex1_t1_we_latch_scout
    ex1_t1_we_latch_scin <= ex2_t1_we_latch_scout
    ex2_t1_we_latch_scin <= ex3_t1_we_latch_scout
    ex3_t1_we_latch_scin <= ex4_t1_we_latch_scout
    ex4_t1_we_latch_scin <= ex5_t1_we_latch_scout
    ex5_t1_we_latch_scin <= ex6_t1_we_latch_scout
    ex6_t1_we_latch_scin <= lq_xu_ex5_act_latch_scout
    lq_xu_ex5_act_latch_scin <= ex1_t1_wa_latch_scout[5]
    ex1_t1_wa_latch_scin <= cat(ex1_t1_wa_latch_scout[4..0], ex1_t3_wa_latch_scout[5])
    ex1_t3_wa_latch_scin <= cat(ex1_t3_wa_latch_scout[4..0], ex1_itag_latch_scout[6])
    ex1_itag_latch_scin <= cat(ex1_itag_latch_scout[5..0], ex2_itag_latch_scout[6])
    ex2_itag_latch_scin <= cat(ex2_itag_latch_scout[5..0], release_itag_latch_scout[6])
    release_itag_latch_scin <= cat(release_itag_latch_scout[5..0], release_tid_latch_scout)
    release_tid_latch_scin <= release_itag_vld_latch_scout
    release_itag_vld_latch_scin <= ex0_needs_release_latch_scout
    ex0_needs_release_latch_scin <= ex1_needs_release_latch_scout
    ex1_needs_release_latch_scin <= ex2_needs_release_latch_scout
    ex2_needs_release_latch_scin <= ex2_physical_upd_latch_scout
    ex2_physical_upd_latch_scin <= ex3_req_abort_rpt_latch_scout
    ex3_req_abort_rpt_latch_scin <= ex4_req_abort_rpt_latch_scout
    ex4_req_abort_rpt_latch_scin <= ex5_req_abort_rpt_latch_scout
    ex5_req_abort_rpt_latch_scin <= ex2_axu_physical_upd_latch_scout
    ex2_axu_physical_upd_latch_scin <= ex3_axu_abort_rpt_latch_scout
    ex3_axu_abort_rpt_latch_scin <= ex4_axu_abort_rpt_latch_scout
    ex4_axu_abort_rpt_latch_scin <= ex5_axu_abort_rpt_latch_scout
    ex5_axu_abort_rpt_latch_scin <= ex1_release_attmp_latch_scout
    ex1_release_attmp_latch_scin <= stq3_release_attmp_latch_scout
    stq3_release_attmp_latch_scin <= stq3_needs_release_latch_scout
    stq3_needs_release_latch_scin <= stq2_release_vld_latch_scout
    stq2_release_vld_latch_scin <= stq3_release_vld_latch_scout
    stq3_release_vld_latch_scin <= stq4_release_vld_latch_scout
    stq4_release_vld_latch_scin <= stq5_release_vld_latch_scout
    stq5_release_vld_latch_scin <= stq6_release_vld_latch_scout
    stq6_release_vld_latch_scin <= stq7_release_vld_latch_scout
    stq7_release_vld_latch_scin <= xu_lq_hold_req_latch_scout
    xu_lq_hold_req_latch_scin <= mm_hold_req_latch_scout
    mm_hold_req_latch_scin <= mm_hold_done_latch_scout
    mm_hold_done_latch_scin <= rv1_hold_taken_latch_scout
    rv1_hold_taken_latch_scin <= ex0_hold_taken_latch_scout
    ex0_hold_taken_latch_scin <= ex1_hold_taken_latch_scout
    ex1_hold_taken_latch_scin <= rv1_back_inv_latch_scout
    rv1_back_inv_latch_scin <= ex0_back_inv_latch_scout
    ex0_back_inv_latch_scin <= ex0_back_inv_addr_latch_scout[35]
    ex0_back_inv_addr_latch_scin <= cat(ex0_back_inv_addr_latch_scout[34..0], ex1_selimm_addr_val_latch_scout)
    ex1_selimm_addr_val_latch_scin <= ex1_selimm_addr_latch_scout[57]
    ex1_selimm_addr_latch_scin <= cat(ex1_selimm_addr_latch_scout[56..0], ex0_arr_rd_val_latch_scout)
    ex0_arr_rd_val_latch_scin <= ex0_arr_rd_congr_cl_latch_scout[5]
    ex0_arr_rd_congr_cl_latch_scin <= cat(ex0_arr_rd_congr_cl_latch_scout[4..0], ex0_derat_snoop_val_latch_scout)
    ex0_derat_snoop_val_latch_scin <= ex0_derat_snoop_addr_latch_scout[51]
    ex0_derat_snoop_addr_latch_scin <= cat(ex0_derat_snoop_addr_latch_scout[50..0], iu_lq_cp_flush_latch_scout)
    iu_lq_cp_flush_latch_scin <= stq6_mftgpr_val_latch_scout
    stq6_mftgpr_val_latch_scin <= stq7_mftgpr_val_latch_scout
    stq7_mftgpr_val_latch_scin <= stq2_release_itag_latch_scout[6]
    stq2_release_itag_latch_scin <= cat(stq2_release_itag_latch_scout[5..0], stq2_release_tid_latch_scout)
    stq2_release_tid_latch_scin <= scan_in
    ex1_selimm_addr_d_35_0 <= mux(ex0_back_inv_q, ex0_back_inv_addr_q, cat(ex0_derat_snoop_addr_q[29..0], ex0_arr_rd_congr_cl_q))
    ex1_selimm_addr_d_57_36 <= ex0_derat_snoop_addr_q[51..30]
    ex1_selimm_addr_d <= cat(ex1_selimm_addr_d_57_36, ex1_selimm_addr_d_35_0)
    dec_dcc_ex1_target_gpr_5_0 <= mux(ex1_axu_sel_target, au_lq_ex1_ldst_tag[5..0], ex1_t1_wa)
    dec_dcc_ex1_target_gpr_8_6 <= au_lq_ex1_ldst_tag[8..6]
    dec_dcc_ex1_target_gpr <= cat(dec_dcc_ex1_target_gpr_8_6, dec_dcc_ex1_target_gpr_5_0)
    self.TBL_VAL_STG_GATE_PT_0_0 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_vld_q) == lit(19, width: 5))
    self.TBL_VAL_STG_GATE_PT_1_1 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[28], ex1_instr_q[27], ex1_vld_q) == lit(21, width: 5))
    self.TBL_VAL_STG_GATE_PT_2_2 <= (cat(au_lq_ex1_mffgpr, au_lq_ex1_movedp, ex1_vld_q) == lit(5, width: 3))
    self.TBL_VAL_STG_GATE_PT_3_3 <= (cat(au_lq_ex1_mftgpr, au_lq_ex1_movedp, ex1_vld_q) == lit(5, width: 3))
    self.TBL_VAL_STG_GATE_PT_4_4 <= (cat(au_lq_ex1_mftgpr, au_lq_ex1_movedp, ex1_vld_q) == lit(7, width: 3))
    self.TBL_VAL_STG_GATE_PT_5_5 <= (cat(au_lq_ex1_mffgpr, au_lq_ex1_movedp, ex1_vld_q) == lit(7, width: 3))
    self.TBL_VAL_STG_GATE_PT_6_6 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[28], ex1_instr_q[26], ex1_vld_q) == lit(17, width: 5))
    self.TBL_VAL_STG_GATE_PT_7_7 <= (cat(au_lq_ex1_ldst_v, au_lq_ex1_mftgpr, au_lq_ex1_mffgpr, au_lq_ex1_movedp, ex1_vld_q) == lit(17, width: 5))
    _tbl_val_stg_gate_pt_8_8_124 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_8_8 <= (_tbl_val_stg_gate_pt_8_8_124 == lit(249, width: 8))
    _tbl_val_stg_gate_pt_9_9_125 = cat(
      ex1_instr_q[31], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27], ex1_instr_q[26],
      ex1_instr_q[0], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_9_9 <= (_tbl_val_stg_gate_pt_9_9_125 == lit(105, width: 7))
    _tbl_val_stg_gate_pt_10_10_126 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[6], ex1_instr_q[5],
      ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_10_10 <= (_tbl_val_stg_gate_pt_10_10_126 == lit(0x1f17, width: 14))
    _tbl_val_stg_gate_pt_11_11_127 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[8], ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3],
      ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_11_11 <= (_tbl_val_stg_gate_pt_11_11_127 == lit(0x1fad, width: 14))
    _tbl_val_stg_gate_pt_12_12_128 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[7], ex1_instr_q[6], ex1_instr_q[5],
      ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_12_12 <= (_tbl_val_stg_gate_pt_12_12_128 == lit(0x1f1f, width: 14))
    _tbl_val_stg_gate_pt_13_13_129 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[7], ex1_instr_q[6],
      ex1_instr_q[5], ex1_instr_q[3], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_13_13 <= (_tbl_val_stg_gate_pt_13_13_129 == lit(0x1f0f, width: 14))
    _tbl_val_stg_gate_pt_14_14_130 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[5],
      ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_14_14 <= (_tbl_val_stg_gate_pt_14_14_130 == lit(0x3e29, width: 15))
    _tbl_val_stg_gate_pt_15_15_131 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[8], ex1_instr_q[7], ex1_instr_q[5],
      ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_15_15 <= (_tbl_val_stg_gate_pt_15_15_131 == lit(0x3eaf, width: 15))
    _tbl_val_stg_gate_pt_16_16_132 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_16_16 <= (_tbl_val_stg_gate_pt_16_16_132 == lit(0x3e15, width: 15))
    self.TBL_VAL_STG_GATE_PT_17_17 <= (_tbl_val_stg_gate_pt_16_16_132 == lit(0x3e57, width: 15))
    self.TBL_VAL_STG_GATE_PT_18_18 <= (_tbl_val_stg_gate_pt_15_15_131 == lit(0x3fad, width: 15))
    _tbl_val_stg_gate_pt_19_19_133 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[8], ex1_instr_q[7], ex1_instr_q[6],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_19_19 <= (_tbl_val_stg_gate_pt_19_19_133 == lit(0x7e2d, width: 16))
    _tbl_val_stg_gate_pt_20_20_134 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[5], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_20_20 <= (_tbl_val_stg_gate_pt_20_20_134 == lit(0x3e7f, width: 15))
    _tbl_val_stg_gate_pt_21_21_135 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[7], ex1_instr_q[6],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_21_21 <= (_tbl_val_stg_gate_pt_21_21_135 == lit(0x3f15, width: 15))
    _tbl_val_stg_gate_pt_22_22_136 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_22_22 <= (_tbl_val_stg_gate_pt_22_22_136 == lit(0x7d17, width: 16))
    self.TBL_VAL_STG_GATE_PT_23_23 <= (_tbl_val_stg_gate_pt_14_14_130 == lit(0x3e3f, width: 15))
    self.TBL_VAL_STG_GATE_PT_24_24 <= (_tbl_val_stg_gate_pt_14_14_130 == lit(0x3fed, width: 15))
    _tbl_val_stg_gate_pt_25_25_137 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_25_25 <= (_tbl_val_stg_gate_pt_25_25_137 == lit(0x7d57, width: 16))
    _tbl_val_stg_gate_pt_26_26_138 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[7], ex1_instr_q[6],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_26_26 <= (_tbl_val_stg_gate_pt_26_26_138 == lit(0x7ca9, width: 16))
    _tbl_val_stg_gate_pt_27_27_139 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_27_27 <= (_tbl_val_stg_gate_pt_27_27_139 == lit(0x7c8d, width: 16))
    self.TBL_VAL_STG_GATE_PT_28_28 <= (_tbl_val_stg_gate_pt_27_27_139 == lit(0x7d3f, width: 16))
    _tbl_val_stg_gate_pt_29_29_140 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[8], ex1_instr_q[7], ex1_instr_q[6],
      ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_29_29 <= (_tbl_val_stg_gate_pt_29_29_140 == lit(0x3e8d, width: 15))
    _tbl_val_stg_gate_pt_30_30_141 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[6], ex1_instr_q[4], ex1_instr_q[3],
      ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_30_30 <= (_tbl_val_stg_gate_pt_30_30_141 == lit(0x1fcd, width: 14))
    _tbl_val_stg_gate_pt_31_31_142 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1],
      ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_31_31 <= (_tbl_val_stg_gate_pt_31_31_142 == lit(0xf9ed, width: 17))
    self.TBL_VAL_STG_GATE_PT_32_32 <= (_tbl_val_stg_gate_pt_19_19_133 == lit(0x7dcd, width: 16))
    _tbl_val_stg_gate_pt_33_33_143 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[6],
      ex1_instr_q[5], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_33_33 <= (_tbl_val_stg_gate_pt_33_33_143 == lit(0x3e1f, width: 15))
    self.TBL_VAL_STG_GATE_PT_34_34 <= (_tbl_val_stg_gate_pt_27_27_139 == lit(0x7fff, width: 16))
    _tbl_val_stg_gate_pt_35_35_144 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[3], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_35_35 <= (_tbl_val_stg_gate_pt_35_35_144 == lit(0x3e0f, width: 15))
    _tbl_val_stg_gate_pt_36_36_145 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[8], ex1_instr_q[7], ex1_instr_q[6],
      ex1_instr_q[5], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1], ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_36_36 <= (_tbl_val_stg_gate_pt_36_36_145 == lit(0x3e1f, width: 15))
    self.TBL_VAL_STG_GATE_PT_37_37 <= (_tbl_val_stg_gate_pt_25_25_137 == lit(0x7e15, width: 16))
    self.TBL_VAL_STG_GATE_PT_38_38 <= (_tbl_val_stg_gate_pt_27_27_139 == lit(0x7c07, width: 16))
    self.TBL_VAL_STG_GATE_PT_39_39 <= (_tbl_val_stg_gate_pt_27_27_139 == lit(0x7c47, width: 16))
    self.TBL_VAL_STG_GATE_PT_40_40 <= (_tbl_val_stg_gate_pt_31_31_142 == lit(0xfcad, width: 17))
    self.TBL_VAL_STG_GATE_PT_41_41 <= (_tbl_val_stg_gate_pt_31_31_142 == lit(0xfc6d, width: 17))
    self.TBL_VAL_STG_GATE_PT_42_42 <= (_tbl_val_stg_gate_pt_31_31_142 == lit(0xff4d, width: 17))
    self.TBL_VAL_STG_GATE_PT_43_43 <= (_tbl_val_stg_gate_pt_31_31_142 == lit(0xfead, width: 17))
    self.TBL_VAL_STG_GATE_PT_44_44 <= (_tbl_val_stg_gate_pt_31_31_142 == lit(0xf865, width: 17))
    self.TBL_VAL_STG_GATE_PT_45_45 <= (_tbl_val_stg_gate_pt_31_31_142 == lit(0xf99d, width: 17))
    self.TBL_VAL_STG_GATE_PT_46_46 <= (_tbl_val_stg_gate_pt_31_31_142 == lit(0xf9ff, width: 17))
    self.TBL_VAL_STG_GATE_PT_47_47 <= (_tbl_val_stg_gate_pt_31_31_142 == lit(0xff0d, width: 17))
    _tbl_val_stg_gate_pt_48_48_146 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1],
      au_lq_ex1_movedp, ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_48_48 <= (_tbl_val_stg_gate_pt_48_48_146 == lit(0xf80d, width: 17))
    _tbl_val_stg_gate_pt_49_49_147 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[20], ex1_instr_q[19], ex1_instr_q[18], ex1_instr_q[17],
      ex1_instr_q[16], ex1_instr_q[15], ex1_instr_q[14], ex1_instr_q[13], ex1_instr_q[12],
      ex1_instr_q[11], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1],
      ex1_vld_q
    )
    self.TBL_VAL_STG_GATE_PT_49_49 <= (_tbl_val_stg_gate_pt_49_49_147 == lit(0x3eefba7, width: 27))
    self.TBL_VAL_STG_GATE_PT <= cat(
      self.TBL_VAL_STG_GATE_PT_49_49, self.TBL_VAL_STG_GATE_PT_48_48, self.TBL_VAL_STG_GATE_PT_47_47,
      self.TBL_VAL_STG_GATE_PT_46_46, self.TBL_VAL_STG_GATE_PT_45_45, self.TBL_VAL_STG_GATE_PT_44_44,
      self.TBL_VAL_STG_GATE_PT_43_43, self.TBL_VAL_STG_GATE_PT_42_42, self.TBL_VAL_STG_GATE_PT_41_41,
      self.TBL_VAL_STG_GATE_PT_40_40, self.TBL_VAL_STG_GATE_PT_39_39, self.TBL_VAL_STG_GATE_PT_38_38,
      self.TBL_VAL_STG_GATE_PT_37_37, self.TBL_VAL_STG_GATE_PT_36_36, self.TBL_VAL_STG_GATE_PT_35_35,
      self.TBL_VAL_STG_GATE_PT_34_34, self.TBL_VAL_STG_GATE_PT_33_33, self.TBL_VAL_STG_GATE_PT_32_32,
      self.TBL_VAL_STG_GATE_PT_31_31, self.TBL_VAL_STG_GATE_PT_30_30, self.TBL_VAL_STG_GATE_PT_29_29,
      self.TBL_VAL_STG_GATE_PT_28_28, self.TBL_VAL_STG_GATE_PT_27_27, self.TBL_VAL_STG_GATE_PT_26_26,
      self.TBL_VAL_STG_GATE_PT_25_25, self.TBL_VAL_STG_GATE_PT_24_24, self.TBL_VAL_STG_GATE_PT_23_23,
      self.TBL_VAL_STG_GATE_PT_22_22, self.TBL_VAL_STG_GATE_PT_21_21, self.TBL_VAL_STG_GATE_PT_20_20,
      self.TBL_VAL_STG_GATE_PT_19_19, self.TBL_VAL_STG_GATE_PT_18_18, self.TBL_VAL_STG_GATE_PT_17_17,
      self.TBL_VAL_STG_GATE_PT_16_16, self.TBL_VAL_STG_GATE_PT_15_15, self.TBL_VAL_STG_GATE_PT_14_14,
      self.TBL_VAL_STG_GATE_PT_13_13, self.TBL_VAL_STG_GATE_PT_12_12, self.TBL_VAL_STG_GATE_PT_11_11,
      self.TBL_VAL_STG_GATE_PT_10_10, self.TBL_VAL_STG_GATE_PT_9_9, self.TBL_VAL_STG_GATE_PT_8_8,
      self.TBL_VAL_STG_GATE_PT_7_7, self.TBL_VAL_STG_GATE_PT_6_6, self.TBL_VAL_STG_GATE_PT_5_5,
      self.TBL_VAL_STG_GATE_PT_4_4, self.TBL_VAL_STG_GATE_PT_3_3, self.TBL_VAL_STG_GATE_PT_2_2,
      self.TBL_VAL_STG_GATE_PT_1_1, self.TBL_VAL_STG_GATE_PT_0_0
    )
    _tbl_ld_st_dec_pt_0_0_148 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26]
    )
    self.TBL_LD_ST_DEC_PT_0_0 <= (_tbl_ld_st_dec_pt_0_0_148 == lit(47, width: 6))
    self.TBL_LD_ST_DEC_PT_1_1 <= (cat(au_lq_ex1_ldst_v, au_lq_ex1_ldst_size[2]) == lit(3, width: 2))
    self.TBL_LD_ST_DEC_PT_2_2 <= (cat(au_lq_ex1_ldst_v, au_lq_ex1_ldst_size[3]) == lit(3, width: 2))
    self.TBL_LD_ST_DEC_PT_3_3 <= (cat(au_lq_ex1_ldst_v, au_lq_ex1_ldst_size[1]) == lit(3, width: 2))
    self.TBL_LD_ST_DEC_PT_4_4 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28]) == lit(10, width: 4))
    self.TBL_LD_ST_DEC_PT_5_5 <= (cat(au_lq_ex1_ldst_v, au_lq_ex1_ldst_size[0]) == lit(3, width: 2))
    self.TBL_LD_ST_DEC_PT_6_6 <= (cat(au_lq_ex1_ldst_v, au_lq_ex1_ldst_size[5]) == lit(3, width: 2))
    self.TBL_LD_ST_DEC_PT_7_7 <= (cat(au_lq_ex1_ldst_v, au_lq_ex1_ldst_size[4]) == lit(3, width: 2))
    self.TBL_LD_ST_DEC_PT_8_8 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27]) == lit(22, width: 5))
    self.TBL_LD_ST_DEC_PT_9_9 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27]) == lit(19, width: 5))
    self.TBL_LD_ST_DEC_PT_10_10 <= (_tbl_ld_st_dec_pt_0_0_148 == lit(46, width: 6))
    _tbl_ld_st_dec_pt_11_11_149 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_11_11 <= (_tbl_ld_st_dec_pt_11_11_149 == lit(124, width: 7))
    self.TBL_LD_ST_DEC_PT_12_12 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27]) == lit(18, width: 5))
    self.TBL_LD_ST_DEC_PT_13_13 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27]) == lit(17, width: 5))
    self.TBL_LD_ST_DEC_PT_14_14 <= (_tbl_ld_st_dec_pt_11_11_149 == lit(116, width: 7))
    self.TBL_LD_ST_DEC_PT_15_15 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[28], ex1_instr_q[26]) == lit(8, width: 4))
    self.TBL_LD_ST_DEC_PT_16_16 <= (cat(ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27]) == lit(16, width: 5))
    _tbl_ld_st_dec_pt_17_17_150 = cat(
      ex1_instr_q[31], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27], ex1_instr_q[26],
      ex1_instr_q[0]
    )
    self.TBL_LD_ST_DEC_PT_17_17 <= (_tbl_ld_st_dec_pt_17_17_150 == lit(52, width: 6))
    self.TBL_LD_ST_DEC_PT_18_18 <= (cat(au_lq_ex1_ldst_v, au_lq_ex1_mftgpr, au_lq_ex1_mffgpr, au_lq_ex1_movedp, au_lq_ex1_st_v) == lit(16, width: 5))
    self.TBL_LD_ST_DEC_PT_19_19 <= (_tbl_ld_st_dec_pt_0_0_148 == lit(42, width: 6))
    self.TBL_LD_ST_DEC_PT_20_20 <= (cat(au_lq_ex1_ldst_v, au_lq_ex1_mftgpr, au_lq_ex1_mffgpr, au_lq_ex1_movedp, au_lq_ex1_st_v) == lit(17, width: 5))
    _tbl_ld_st_dec_pt_21_21_151 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[1], ex1_instr_q[0]
    )
    self.TBL_LD_ST_DEC_PT_21_21 <= (_tbl_ld_st_dec_pt_21_21_151 == lit(234, width: 8))
    _tbl_ld_st_dec_pt_22_22_152 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_22_22 <= (_tbl_ld_st_dec_pt_22_22_152 == lit(0x1f2b, width: 14))
    _tbl_ld_st_dec_pt_23_23_153 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[5],
      ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_23_23 <= (_tbl_ld_st_dec_pt_23_23_153 == lit(0x1f57, width: 14))
    self.TBL_LD_ST_DEC_PT_24_24 <= (_tbl_ld_st_dec_pt_22_22_152 == lit(0x1f0b, width: 14))
    _tbl_ld_st_dec_pt_25_25_154 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7], ex1_instr_q[6], ex1_instr_q[5],
      ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_25_25 <= (_tbl_ld_st_dec_pt_25_25_154 == lit(0x3e96, width: 15))
    _tbl_ld_st_dec_pt_26_26_155 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_26_26 <= (_tbl_ld_st_dec_pt_26_26_155 == lit(0x3e4f, width: 15))
    self.TBL_LD_ST_DEC_PT_27_27 <= (_tbl_ld_st_dec_pt_26_26_155 == lit(0x3e0f, width: 15))
    _tbl_ld_st_dec_pt_28_28_156 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[8], ex1_instr_q[7], ex1_instr_q[6],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_28_28 <= (_tbl_ld_st_dec_pt_28_28_156 == lit(0x3e16, width: 15))
    _tbl_ld_st_dec_pt_29_29_157 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_29_29 <= (_tbl_ld_st_dec_pt_29_29_157 == lit(0x3e77, width: 15))
    self.TBL_LD_ST_DEC_PT_30_30 <= (_tbl_ld_st_dec_pt_29_29_157 == lit(0x3ed7, width: 15))
    _tbl_ld_st_dec_pt_31_31_158 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[7], ex1_instr_q[5],
      ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_31_31 <= (_tbl_ld_st_dec_pt_31_31_158 == lit(0x1f17, width: 14))
    self.TBL_LD_ST_DEC_PT_32_32 <= (_tbl_ld_st_dec_pt_26_26_155 == lit(0x3e6f, width: 15))
    self.TBL_LD_ST_DEC_PT_33_33 <= (_tbl_ld_st_dec_pt_26_26_155 == lit(0x3e2f, width: 15))
    self.TBL_LD_ST_DEC_PT_34_34 <= (_tbl_ld_st_dec_pt_26_26_155 == lit(0x3ecf, width: 15))
    self.TBL_LD_ST_DEC_PT_35_35 <= (_tbl_ld_st_dec_pt_29_29_157 == lit(0x3e37, width: 15))
    self.TBL_LD_ST_DEC_PT_36_36 <= (_tbl_ld_st_dec_pt_26_26_155 == lit(0x3e8f, width: 15))
    self.TBL_LD_ST_DEC_PT_37_37 <= (_tbl_ld_st_dec_pt_26_26_155 == lit(0x3e4d, width: 15))
    self.TBL_LD_ST_DEC_PT_38_38 <= (_tbl_ld_st_dec_pt_26_26_155 == lit(0x3e0d, width: 15))
    self.TBL_LD_ST_DEC_PT_39_39 <= (_tbl_ld_st_dec_pt_28_28_156 == lit(0x3e96, width: 15))
    self.TBL_LD_ST_DEC_PT_40_40 <= (_tbl_ld_st_dec_pt_31_31_158 == lit(0x1f15, width: 14))
    _tbl_ld_st_dec_pt_41_41_159 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_41_41 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7cd6, width: 16))
    _tbl_ld_st_dec_pt_42_42_160 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7], ex1_instr_q[6], ex1_instr_q[5],
      ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2]
    )
    self.TBL_LD_ST_DEC_PT_42_42 <= (_tbl_ld_st_dec_pt_42_42_160 == lit(0x1f0a, width: 14))
    _tbl_ld_st_dec_pt_43_43_161 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[6],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_43_43 <= (_tbl_ld_st_dec_pt_43_43_161 == lit(0x3e66, width: 15))
    self.TBL_LD_ST_DEC_PT_44_44 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7e16, width: 16))
    self.TBL_LD_ST_DEC_PT_45_45 <= (_tbl_ld_st_dec_pt_29_29_157 == lit(0x3eb5, width: 15))
    self.TBL_LD_ST_DEC_PT_46_46 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7c56, width: 16))
    self.TBL_LD_ST_DEC_PT_47_47 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7ed6, width: 16))
    self.TBL_LD_ST_DEC_PT_48_48 <= (_tbl_ld_st_dec_pt_43_43_161 == lit(0x3e3f, width: 15))
    self.TBL_LD_ST_DEC_PT_49_49 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7cd4, width: 16))
    self.TBL_LD_ST_DEC_PT_50_50 <= (_tbl_ld_st_dec_pt_43_43_161 == lit(0x3f15, width: 15))
    self.TBL_LD_ST_DEC_PT_51_51 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7c54, width: 16))
    self.TBL_LD_ST_DEC_PT_52_52 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7c14, width: 16))
    self.TBL_LD_ST_DEC_PT_53_53 <= (_tbl_ld_st_dec_pt_43_43_161 == lit(0x3f55, width: 15))
    self.TBL_LD_ST_DEC_PT_54_54 <= (_tbl_ld_st_dec_pt_43_43_161 == lit(0x3e56, width: 15))
    self.TBL_LD_ST_DEC_PT_55_55 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7c36, width: 16))
    self.TBL_LD_ST_DEC_PT_56_56 <= (_tbl_ld_st_dec_pt_28_28_156 == lit(0x3ee6, width: 15))
    self.TBL_LD_ST_DEC_PT_57_57 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7eb6, width: 16))
    self.TBL_LD_ST_DEC_PT_58_58 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7c34, width: 16))
    self.TBL_LD_ST_DEC_PT_59_59 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7f96, width: 16))
    self.TBL_LD_ST_DEC_PT_60_60 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7f16, width: 16))
    self.TBL_LD_ST_DEC_PT_61_61 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7cf6, width: 16))
    self.TBL_LD_ST_DEC_PT_62_62 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7dd6, width: 16))
    self.TBL_LD_ST_DEC_PT_63_63 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7e94, width: 16))
    self.TBL_LD_ST_DEC_PT_64_64 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7c74, width: 16))
    self.TBL_LD_ST_DEC_PT_65_65 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7fd6, width: 16))
    self.TBL_LD_ST_DEC_PT_66_66 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7c86, width: 16))
    self.TBL_LD_ST_DEC_PT_67_67 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7e14, width: 16))
    self.TBL_LD_ST_DEC_PT_68_68 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7d86, width: 16))
    _tbl_ld_st_dec_pt_69_69_162 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8], ex1_instr_q[7],
      ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_69_69 <= (_tbl_ld_st_dec_pt_69_69_162 == lit(0x3eab, width: 15))
    self.TBL_LD_ST_DEC_PT_70_70 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7ff6, width: 16))
    self.TBL_LD_ST_DEC_PT_71_71 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7cff, width: 16))
    _tbl_ld_st_dec_pt_72_72_163 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[7], ex1_instr_q[6],
      ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2], ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_72_72 <= (_tbl_ld_st_dec_pt_72_72_163 == lit(0x3f15, width: 15))
    self.TBL_LD_ST_DEC_PT_73_73 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7d3f, width: 16))
    self.TBL_LD_ST_DEC_PT_74_74 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7fdf, width: 16))
    self.TBL_LD_ST_DEC_PT_75_75 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7fb6, width: 16))
    self.TBL_LD_ST_DEC_PT_76_76 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7fff, width: 16))
    self.TBL_LD_ST_DEC_PT_77_77 <= (_tbl_ld_st_dec_pt_41_41_159 == lit(0x7fa6, width: 16))
    _tbl_ld_st_dec_pt_78_78_164 = cat(
      ex1_instr_q[31], ex1_instr_q[30], ex1_instr_q[29], ex1_instr_q[28], ex1_instr_q[27],
      ex1_instr_q[26], ex1_instr_q[22], ex1_instr_q[10], ex1_instr_q[9], ex1_instr_q[8],
      ex1_instr_q[7], ex1_instr_q[6], ex1_instr_q[5], ex1_instr_q[4], ex1_instr_q[3], ex1_instr_q[2],
      ex1_instr_q[1]
    )
    self.TBL_LD_ST_DEC_PT_78_78 <= (_tbl_ld_st_dec_pt_78_78_164 == lit(0xffa6, width: 17))
    self.TBL_LD_ST_DEC_PT <= cat(
      self.TBL_LD_ST_DEC_PT_78_78, self.TBL_LD_ST_DEC_PT_77_77, self.TBL_LD_ST_DEC_PT_76_76,
      self.TBL_LD_ST_DEC_PT_75_75, self.TBL_LD_ST_DEC_PT_74_74, self.TBL_LD_ST_DEC_PT_73_73,
      self.TBL_LD_ST_DEC_PT_72_72, self.TBL_LD_ST_DEC_PT_71_71, self.TBL_LD_ST_DEC_PT_70_70,
      self.TBL_LD_ST_DEC_PT_69_69, self.TBL_LD_ST_DEC_PT_68_68, self.TBL_LD_ST_DEC_PT_67_67,
      self.TBL_LD_ST_DEC_PT_66_66, self.TBL_LD_ST_DEC_PT_65_65, self.TBL_LD_ST_DEC_PT_64_64,
      self.TBL_LD_ST_DEC_PT_63_63, self.TBL_LD_ST_DEC_PT_62_62, self.TBL_LD_ST_DEC_PT_61_61,
      self.TBL_LD_ST_DEC_PT_60_60, self.TBL_LD_ST_DEC_PT_59_59, self.TBL_LD_ST_DEC_PT_58_58,
      self.TBL_LD_ST_DEC_PT_57_57, self.TBL_LD_ST_DEC_PT_56_56, self.TBL_LD_ST_DEC_PT_55_55,
      self.TBL_LD_ST_DEC_PT_54_54, self.TBL_LD_ST_DEC_PT_53_53, self.TBL_LD_ST_DEC_PT_52_52,
      self.TBL_LD_ST_DEC_PT_51_51, self.TBL_LD_ST_DEC_PT_50_50, self.TBL_LD_ST_DEC_PT_49_49,
      self.TBL_LD_ST_DEC_PT_48_48, self.TBL_LD_ST_DEC_PT_47_47, self.TBL_LD_ST_DEC_PT_46_46,
      self.TBL_LD_ST_DEC_PT_45_45, self.TBL_LD_ST_DEC_PT_44_44, self.TBL_LD_ST_DEC_PT_43_43,
      self.TBL_LD_ST_DEC_PT_42_42, self.TBL_LD_ST_DEC_PT_41_41, self.TBL_LD_ST_DEC_PT_40_40,
      self.TBL_LD_ST_DEC_PT_39_39, self.TBL_LD_ST_DEC_PT_38_38, self.TBL_LD_ST_DEC_PT_37_37,
      self.TBL_LD_ST_DEC_PT_36_36, self.TBL_LD_ST_DEC_PT_35_35, self.TBL_LD_ST_DEC_PT_34_34,
      self.TBL_LD_ST_DEC_PT_33_33, self.TBL_LD_ST_DEC_PT_32_32, self.TBL_LD_ST_DEC_PT_31_31,
      self.TBL_LD_ST_DEC_PT_30_30, self.TBL_LD_ST_DEC_PT_29_29, self.TBL_LD_ST_DEC_PT_28_28,
      self.TBL_LD_ST_DEC_PT_27_27, self.TBL_LD_ST_DEC_PT_26_26, self.TBL_LD_ST_DEC_PT_25_25,
      self.TBL_LD_ST_DEC_PT_24_24, self.TBL_LD_ST_DEC_PT_23_23, self.TBL_LD_ST_DEC_PT_22_22,
      self.TBL_LD_ST_DEC_PT_21_21, self.TBL_LD_ST_DEC_PT_20_20, self.TBL_LD_ST_DEC_PT_19_19,
      self.TBL_LD_ST_DEC_PT_18_18, self.TBL_LD_ST_DEC_PT_17_17, self.TBL_LD_ST_DEC_PT_16_16,
      self.TBL_LD_ST_DEC_PT_15_15, self.TBL_LD_ST_DEC_PT_14_14, self.TBL_LD_ST_DEC_PT_13_13,
      self.TBL_LD_ST_DEC_PT_12_12, self.TBL_LD_ST_DEC_PT_11_11, self.TBL_LD_ST_DEC_PT_10_10,
      self.TBL_LD_ST_DEC_PT_9_9, self.TBL_LD_ST_DEC_PT_8_8, self.TBL_LD_ST_DEC_PT_7_7,
      self.TBL_LD_ST_DEC_PT_6_6, self.TBL_LD_ST_DEC_PT_5_5, self.TBL_LD_ST_DEC_PT_4_4,
      self.TBL_LD_ST_DEC_PT_3_3, self.TBL_LD_ST_DEC_PT_2_2, self.TBL_LD_ST_DEC_PT_1_1,
      self.TBL_LD_ST_DEC_PT_0_0
    )
    sov <= cat(
      spr_msr_gs_latch_scout, spr_msr_pr_latch_scout, spr_msr_ucle_latch_scout,
      spr_msrp_uclep_latch_scout, spr_ccr2_en_pc_latch_scout, spr_ccr2_en_ditc_latch_scout,
      spr_ccr2_en_icswx_latch_scout, ex0_vld_latch_scout, ex1_vld_latch_scout, ex2_vld_latch_scout,
      ex3_vld_latch_scout, ex4_vld_latch_scout, ex5_vld_latch_scout, ex0_stg_act_latch_scout,
      ex1_stg_act_latch_scout, ex2_stg_act_latch_scout, ex3_stg_act_latch_scout,
      ex4_stg_act_latch_scout, ex5_stg_act_latch_scout, ex6_stg_act_latch_scout,
      ex7_stg_act_latch_scout, ex1_ucode_latch_scout, ex1_ucode_cnt_latch_scout,
      ex1_instr_latch_scout, ex2_is_any_load_dac_latch_scout, ex2_is_any_store_dac_latch_scout,
      ex2_dir_rd_act_latch_scout, ex0_tid_latch_scout, ex1_tid_latch_scout, ex2_tid_latch_scout,
      ex3_tid_latch_scout, ex4_tid_latch_scout, ex1_s1_vld_latch_scout, ex1_s2_vld_latch_scout,
      ex1_t1_we_latch_scout, ex2_t1_we_latch_scout, ex3_t1_we_latch_scout, ex4_t1_we_latch_scout,
      ex5_t1_we_latch_scout, ex6_t1_we_latch_scout, lq_xu_ex5_act_latch_scout, ex1_t1_wa_latch_scout,
      ex1_t3_wa_latch_scout, ex1_itag_latch_scout, ex2_itag_latch_scout, release_itag_latch_scout,
      release_tid_latch_scout, release_itag_vld_latch_scout, ex0_needs_release_latch_scout,
      ex1_needs_release_latch_scout, ex2_needs_release_latch_scout, ex2_physical_upd_latch_scout,
      ex3_req_abort_rpt_latch_scout, ex4_req_abort_rpt_latch_scout, ex5_req_abort_rpt_latch_scout,
      ex2_axu_physical_upd_latch_scout, ex3_axu_abort_rpt_latch_scout, ex4_axu_abort_rpt_latch_scout,
      ex5_axu_abort_rpt_latch_scout, ex1_release_attmp_latch_scout, stq3_release_attmp_latch_scout,
      stq3_needs_release_latch_scout, stq2_release_vld_latch_scout, stq3_release_vld_latch_scout,
      stq4_release_vld_latch_scout, stq5_release_vld_latch_scout, stq6_release_vld_latch_scout,
      stq7_release_vld_latch_scout, xu_lq_hold_req_latch_scout, mm_hold_req_latch_scout,
      mm_hold_done_latch_scout, rv1_hold_taken_latch_scout, ex0_hold_taken_latch_scout,
      ex1_hold_taken_latch_scout, rv1_back_inv_latch_scout, ex0_back_inv_latch_scout,
      ex0_back_inv_addr_latch_scout, ex1_selimm_addr_val_latch_scout, ex1_selimm_addr_latch_scout,
      ex0_arr_rd_val_latch_scout, ex0_arr_rd_congr_cl_latch_scout, ex0_derat_snoop_val_latch_scout,
      ex0_derat_snoop_addr_latch_scout, iu_lq_cp_flush_latch_scout, stq6_mftgpr_val_latch_scout,
      stq7_mftgpr_val_latch_scout, stq2_release_itag_latch_scout, stq2_release_tid_latch_scout
    )
  end
end
