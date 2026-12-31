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
# //* TITLE: Instruction Fetch RLM wrapper
# //*
# //* NAME: iuq_ifetch.v
# //*
# //*********************************************************************

# dev/verilog/work/iuq_ifetch.v:41 (fixed configuration)
class IuqIfetch < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "iuq_ifetch"
  end

  input :clk
  input :rst
  input :tc_ac_ccflush_dc
  input :tc_ac_scan_dis_dc_b
  input :tc_ac_scan_diag_dc
  input :pc_iu_func_sl_thold_2
  input :pc_iu_func_slp_sl_thold_2
  input :pc_iu_func_nsl_thold_2
  input :pc_iu_cfg_slp_sl_thold_2
  input :pc_iu_regf_slp_sl_thold_2
  input :pc_iu_time_sl_thold_2
  input :pc_iu_abst_sl_thold_2
  input :pc_iu_abst_slp_sl_thold_2
  input :pc_iu_repr_sl_thold_2
  input :pc_iu_ary_nsl_thold_2
  input :pc_iu_ary_slp_nsl_thold_2
  input :pc_iu_func_slp_nsl_thold_2
  input :pc_iu_bolt_sl_thold_2
  input :pc_iu_sg_2
  input :pc_iu_fce_2
  input :clkoff_b
  input :act_dis
  input :delay_lclkr
  input :mpw1_b
  input :g8t_clkoff_b
  input :g8t_d_mode
  input :g8t_delay_lclkr, width: 5
  input :g8t_mpw1_b, width: 5
  input :g8t_mpw2_b
  input :g6t_clkoff_b
  input :g6t_act_dis
  input :g6t_d_mode
  input :g6t_delay_lclkr, width: 4
  input :g6t_mpw1_b, width: 5
  input :g6t_mpw2_b
  input :cam_clkoff_b
  input :cam_act_dis
  input :cam_d_mode
  input :cam_delay_lclkr, width: 5
  input :cam_mpw1_b, width: 5
  input :cam_mpw2_b
  input :func_scan_in
  output :func_scan_out
  input :ac_ccfg_scan_in
  output :ac_ccfg_scan_out
  input :time_scan_in
  output :time_scan_out
  input :repr_scan_in
  output :repr_scan_out
  input :abst_scan_in, width: 3
  output :abst_scan_out, width: 3
  input :regf_scan_in, width: 5
  output :regf_scan_out, width: 5
  output :iu_pc_err_icache_parity
  output :iu_pc_err_icachedir_parity
  output :iu_pc_err_icachedir_multihit
  output :iu_pc_err_ierat_multihit
  output :iu_pc_err_ierat_parity
  input :pc_iu_inj_icache_parity
  input :pc_iu_inj_icachedir_parity
  input :pc_iu_inj_icachedir_multihit
  input :pc_iu_abist_g8t_wenb
  input :pc_iu_abist_g8t1p_renb_0
  input :pc_iu_abist_di_0, width: 4
  input :pc_iu_abist_g8t_bw_1
  input :pc_iu_abist_g8t_bw_0
  input :pc_iu_abist_waddr_0, width: 7
  input :pc_iu_abist_raddr_0, width: 9
  input :pc_iu_abist_ena_dc
  input :pc_iu_abist_wl128_comp_ena
  input :pc_iu_abist_raw_dc_b
  input :pc_iu_abist_g8t_dcomp, width: 4
  input :pc_iu_abist_g6t_bw, width: 2
  input :pc_iu_abist_di_g6t_2r, width: 4
  input :pc_iu_abist_wl512_comp_ena
  input :pc_iu_abist_dcomp_g6t_2r, width: 4
  input :pc_iu_abist_g6t_r_wb
  input :an_ac_lbist_ary_wrt_thru_dc
  input :an_ac_lbist_en_dc
  input :an_ac_atpg_en_dc
  input :an_ac_grffence_en_dc
  input :pc_iu_bo_enable_3
  input :pc_iu_bo_reset
  input :pc_iu_bo_unload
  input :pc_iu_bo_repair
  input :pc_iu_bo_shdata
  input :pc_iu_bo_select, width: 4
  output :iu_pc_bo_fail, width: 4
  output :iu_pc_bo_diagout, width: 4
  input :lq_iu_icbi_val
  input :lq_iu_icbi_addr, width: 36
  output :iu_lq_icbi_complete
  input :lq_iu_ici_val
  output :iu_lq_spr_iucr0_icbi_ack
  input :pc_iu_init_reset
  input :xu_iu_val
  input :xu_iu_is_eratre
  input :xu_iu_is_eratwe
  input :xu_iu_is_eratsx
  input :xu_iu_is_eratilx
  input :cp_is_isync
  input :cp_is_csync
  input :xu_iu_ws, width: 2
  input :xu_iu_ra_entry, width: 4
  input :xu_iu_rb, width: 52
  input :xu_iu_rs_data, width: 64
  output :iu_xu_ord_read_done
  output :iu_xu_ord_write_done
  output :iu_xu_ord_par_err
  output :iu_xu_ord_n_flush_req
  input :xu_iu_msr_gs
  input :xu_iu_msr_pr
  input :xu_iu_msr_is
  input :xu_iu_hid_mmu_mode
  input :xu_iu_spr_ccr2_ifrat
  input :xu_iu_spr_ccr2_ifratsc, width: 9
  input :xu_iu_xucr4_mmu_mchk
  output :iu_xu_ex5_data, width: 64
  output :iu_mm_ierat_req
  output :iu_mm_ierat_req_nonspec
  output :iu_mm_ierat_epn, width: 52
  output :iu_mm_ierat_thdid
  output :iu_mm_ierat_state, width: 4
  output :iu_mm_ierat_tid, width: 14
  output :iu_mm_ierat_flush
  output :iu_mm_perf_itlb
  input :mm_iu_ierat_rel_val, width: 5
  input :mm_iu_ierat_rel_data, width: 132
  input :mm_iu_t0_ierat_pid, width: 14
  input :mm_iu_t0_ierat_mmucr0, width: 20
  output :iu_mm_ierat_mmucr0, width: 18
  output :iu_mm_ierat_mmucr0_we
  input :mm_iu_ierat_mmucr1, width: 9
  output :iu_mm_ierat_mmucr1, width: 4
  output :iu_mm_ierat_mmucr1_we
  input :mm_iu_ierat_snoop_coming
  input :mm_iu_ierat_snoop_val
  input :mm_iu_ierat_snoop_attr, width: 26
  input :mm_iu_ierat_snoop_vpn, width: 52
  output :iu_mm_ierat_snoop_ack
  input :mm_iu_hold_req
  input :mm_iu_hold_done
  input :mm_iu_bus_snoop_hold_req
  input :mm_iu_bus_snoop_hold_done
  input :pc_iu_pm_fetch_halt
  input :xu_iu_run_thread
  input :cp_ic_stop
  input :xu_iu_msr_cm
  input :iu_flush
  input :br_iu_redirect
  input :br_iu_bta, width: 62
  input :cp_flush
  input :cp_iu0_t0_flush_ifar, width: 62
  input :cp_iu0_flush_2ucode
  input :cp_iu0_flush_2ucode_type
  input :cp_iu0_flush_nonspec
  input :cp_flush_into_uc
  input :cp_uc_np1_flush
  input :cp_uc_t0_flush_ifar, width: 19
  input :cp_uc_credit_free
  output :ic_cp_nonspec_hit
  input :an_ac_back_inv
  input :an_ac_back_inv_addr, width: 36
  input :an_ac_back_inv_target
  output :iu_lq_request
  output :iu_lq_ctag, width: 2
  output :iu_lq_ra, width: 38
  output :iu_lq_wimge, width: 5
  output :iu_lq_userdef, width: 4
  input :an_ac_reld_data_vld
  input :an_ac_reld_core_tag, width: 5
  input :an_ac_reld_qw, width: 2
  input :an_ac_reld_data, width: 128
  input :an_ac_reld_ecc_err
  input :an_ac_reld_ecc_err_ue
  input :ib_ic_t0_need_fetch, width: 4
  input :cp_async_block
  output :iu_mm_lmq_empty
  output :iu_xu_icache_quiesce
  output :iu_pc_icache_quiesce
  input :iu2_0_bh0_rd_data, width: 2
  input :iu2_1_bh0_rd_data, width: 2
  input :iu2_2_bh0_rd_data, width: 2
  input :iu2_3_bh0_rd_data, width: 2
  input :iu2_0_bh1_rd_data, width: 2
  input :iu2_1_bh1_rd_data, width: 2
  input :iu2_2_bh1_rd_data, width: 2
  input :iu2_3_bh1_rd_data, width: 2
  input :iu2_0_bh2_rd_data
  input :iu2_1_bh2_rd_data
  input :iu2_2_bh2_rd_data
  input :iu2_3_bh2_rd_data
  output :iu0_bh0_rd_addr, width: 10
  output :iu0_bh1_rd_addr, width: 10
  output :iu0_bh2_rd_addr, width: 9
  output :iu0_bh0_rd_act
  output :iu0_bh1_rd_act
  output :iu0_bh2_rd_act
  output :ex5_bh0_wr_data, width: 2
  output :ex5_bh1_wr_data, width: 2
  output :ex5_bh2_wr_data
  output :ex5_bh0_wr_addr, width: 10
  output :ex5_bh1_wr_addr, width: 10
  output :ex5_bh2_wr_addr, width: 9
  output :ex5_bh0_wr_act, width: 4
  output :ex5_bh1_wr_act, width: 4
  output :ex5_bh2_wr_act, width: 4
  output :iu0_btb_rd_addr, width: 6
  output :iu0_btb_rd_act
  input :iu2_btb_rd_data, width: 64
  output :ex5_btb_wr_addr, width: 6
  output :ex5_btb_wr_act
  output :ex5_btb_wr_data, width: 64
  output :bp_ib_iu3_t0_val, width: 4
  output :bp_ib_iu3_t0_ifar, width: 20
  output :bp_ib_iu3_t0_bta, width: 20
  output :bp_ib_iu3_t0_0_instr, width: 70
  output :bp_ib_iu3_t0_1_instr, width: 70
  output :bp_ib_iu3_t0_2_instr, width: 70
  output :bp_ib_iu3_t0_3_instr, width: 70
  input :cp_bp_val
  input :cp_bp_t0_ifar, width: 20
  input :cp_bp_t0_bh0_hist, width: 2
  input :cp_bp_t0_bh1_hist, width: 2
  input :cp_bp_t0_bh2_hist, width: 2
  input :cp_bp_br_pred
  input :cp_bp_br_taken
  input :cp_bp_bh_update
  input :cp_bp_bcctr
  input :cp_bp_bclr
  input :cp_bp_getNIA
  input :cp_bp_group
  input :cp_bp_lk
  input :cp_bp_t0_bh, width: 2
  input :cp_bp_t0_bta, width: 20
  input :cp_bp_t0_gshare, width: 10
  input :cp_bp_t0_ls_ptr, width: 3
  input :cp_bp_t0_btb_hist, width: 2
  input :cp_bp_btb_entry
  input :br_iu_gshare, width: 18
  input :br_iu_ls_ptr, width: 3
  input :br_iu_ls_data, width: 20
  input :br_iu_ls_update
  input :xu_iu_msr_de
  input :xu_iu_dbcr0_icmp
  input :xu_iu_dbcr0_brt
  input :xu_iu_iac1_en
  input :xu_iu_iac2_en
  input :xu_iu_iac3_en
  input :xu_iu_iac4_en
  input :lq_iu_spr_dbcr3_ivc
  input :xu_iu_single_instr_mode
  input :xu_iu_raise_iss_pri
  input :bp_scan_in, width: 2
  output :bp_scan_out, width: 2
  input :pc_iu_ram_instr, width: 32
  input :pc_iu_ram_instr_ext, width: 4
  input :pc_iu_ram_issue
  input :pc_iu_ram_active
  input :iu_pc_ram_done
  input :ib_rm_rdy
  output :rm_ib_iu3_val
  output :rm_ib_iu3_instr, width: 36
  input :ram_scan_in
  output :ram_scan_out
  input :uc_scan_in
  output :uc_scan_out
  output :iu_pc_err_ucode_illegal
  input :xu_iu_ucode_xer_val
  input :xu_iu_ucode_xer, width: 7
  input :ib_uc_rdy
  output :uc_ib_iu3_t0_invalid, width: 4
  output :uc_ib_t0_val, width: 2
  output :uc_ib_done
  output :uc_ib_iu3_flush_all
  output :uc_ib_t0_instr0, width: 32
  output :uc_ib_t0_instr1, width: 32
  output :uc_ib_t0_ifar0, width: 20
  output :uc_ib_t0_ifar1, width: 20
  output :uc_ib_t0_ext0, width: 4
  output :uc_ib_t0_ext1, width: 4
  input :iu_slowspr_val_in
  input :iu_slowspr_rw_in
  input :iu_slowspr_etid_in, width: 2
  input :iu_slowspr_addr_in, width: 10
  input :iu_slowspr_data_in, width: 64
  input :iu_slowspr_done_in
  output :iu_slowspr_val_out
  output :iu_slowspr_rw_out
  output :iu_slowspr_etid_out, width: 2
  output :iu_slowspr_addr_out, width: 10
  output :iu_slowspr_data_out, width: 64
  output :iu_slowspr_done_out
  output :spr_dec_mask, width: 32
  output :spr_dec_match, width: 32
  output :spr_single_issue
  output :iu_au_t0_config_iucr, width: 8
  input :xu_iu_pri_val
  input :xu_iu_pri, width: 3
  input :slice_ic_t0_perf_events, width: 21
  output :spr_cp_perf_event_mux_ctrls, width: 32
  output :spr_ivpr, width: 52
  output :spr_givpr, width: 52
  output :spr_iac1, width: 62
  output :spr_iac2, width: 62
  output :spr_iac3, width: 62
  output :spr_iac4, width: 62
  output :spr_cpcr_we
  output :spr_t0_cpcr2_fx0_cnt, width: 5
  output :spr_t0_cpcr2_fx1_cnt, width: 5
  output :spr_t0_cpcr2_lq_cnt, width: 5
  output :spr_t0_cpcr2_sq_cnt, width: 5
  output :spr_t0_cpcr3_fu0_cnt, width: 5
  output :spr_t0_cpcr3_fu1_cnt, width: 5
  output :spr_t0_cpcr3_cp_cnt, width: 7
  output :spr_t0_cpcr4_fx0_cnt, width: 5
  output :spr_t0_cpcr4_fx1_cnt, width: 5
  output :spr_t0_cpcr4_lq_cnt, width: 5
  output :spr_t0_cpcr4_sq_cnt, width: 5
  output :spr_t0_cpcr5_fu0_cnt, width: 5
  output :spr_t0_cpcr5_fu1_cnt, width: 5
  output :spr_t0_cpcr5_cp_cnt, width: 7
  output :spr_cpcr0_fx0_cnt, width: 5
  output :spr_cpcr0_fx1_cnt, width: 5
  output :spr_cpcr0_lq_cnt, width: 5
  output :spr_cpcr0_sq_cnt, width: 5
  output :spr_cpcr1_fu0_cnt, width: 5
  output :spr_cpcr1_fu1_cnt, width: 5
  output :spr_high_pri_mask
  output :spr_med_pri_mask
  output :spr_t0_low_pri_count, width: 6
  input :iu_spr_eheir_update
  input :iu_spr_t0_eheir, width: 32
  input :spr_scan_in
  output :spr_scan_out
  input :pc_iu_event_bus_enable
  input :pc_iu_event_count_mode, width: 3
  input :event_bus_in, width: 4
  output :event_bus_out, width: 4
  input :dbg1_scan_in
  output :dbg1_scan_out
  input :pc_iu_trace_bus_enable
  input :pc_iu_debug_mux1_ctrls, width: 11
  input :debug_bus_in, width: 32
  output :debug_bus_out, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4

  wire :bp_ic_iu2_redirect
  wire :bp_ic_iu3_redirect
  wire :bp_ic_iu4_redirect
  wire :bp_ic_redirect_ifar, width: 20
  wire :ic_bp_iu0_val
  wire :ic_bp_iu0_ifar, width: 10
  wire :ic_bp_iu2_error, width: 3
  wire :ic_bp_iu2_val, width: 4
  wire :ic_bp_iu2_ifar, width: 20
  wire :ic_bp_iu2_2ucode
  wire :ic_bp_iu2_2ucode_type
  wire :ic_bp_iu2_flush
  wire :ic_bp_iu3_flush
  wire :ic_bp_iu2_0_instr, width: 36
  wire :ic_bp_iu2_1_instr, width: 36
  wire :ic_bp_iu2_2_instr, width: 36
  wire :ic_bp_iu2_3_instr, width: 36
  wire :ic_bp_iu3_ecc_err
  wire :uc_ic_hold
  wire :uc_iu4_flush
  wire :uc_iu4_flush_ifar, width: 20
  wire :spr_ic_bp_config, width: 4
  wire :spr_bp_config, width: 6
  wire :spr_bp_size, width: 2
  wire :spr_ic_idir_read
  wire :spr_ic_idir_way, width: 2
  wire :spr_ic_idir_row, width: 7
  wire :ic_spr_idir_done
  wire :ic_spr_idir_lru, width: 3
  wire :ic_spr_idir_parity, width: 4
  wire :ic_spr_idir_endian
  wire :ic_spr_idir_valid
  wire :ic_spr_idir_tag, width: 29
  wire :spr_ic_icbi_ack_en
  wire :spr_ic_cls
  wire :spr_ic_clockgate_dis
  wire :spr_ic_prefetch_dis
  wire :spr_ic_ierat_byp_dis
  wire :spr_perf_event_mux_ctrls, width: 48
  wire :d_mode
  wire :mpw2_b
  wire :iu0_bh0_rd_addr_int, width: 10
  wire :iu0_bh1_rd_addr_int, width: 10
  wire :iu0_bh2_rd_addr_int, width: 9
  wire :iu0_bh0_rd_act_int
  wire :iu0_bh1_rd_act_int
  wire :iu0_bh2_rd_act_int
  wire :ex5_bh0_wr_data_int, width: 2
  wire :ex5_bh1_wr_data_int, width: 2
  wire :ex5_bh2_wr_data_int
  wire :ex5_bh0_wr_addr_int, width: 10
  wire :ex5_bh1_wr_addr_int, width: 10
  wire :ex5_bh2_wr_addr_int, width: 9
  wire :ex5_bh0_wr_act_int, width: 4
  wire :ex5_bh1_wr_act_int, width: 4
  wire :ex5_bh2_wr_act_int, width: 4
  wire :iu0_btb_rd_addr_int, width: 6
  wire :iu0_btb_rd_act_int
  wire :ex5_btb_wr_addr_int, width: 6
  wire :ex5_btb_wr_act_int
  wire :ex5_btb_wr_data_int, width: 64
  wire :bp_ib_iu3_val_int, width: 4
  wire :bp_ib_iu3_ifar, width: 20
  wire :bp_ib_iu3_bta, width: 20
  wire :bp_ib_iu3_0_instr, width: 70
  wire :bp_ib_iu3_1_instr, width: 70
  wire :bp_ib_iu3_2_instr, width: 70
  wire :bp_ib_iu3_3_instr, width: 70
  wire :spr_single_issue_int
  wire :cp_bp_ifar, width: 20
  wire :cp_bp_bh0_hist, width: 2
  wire :cp_bp_bh1_hist, width: 2
  wire :cp_bp_bh2_hist, width: 2
  wire :cp_bp_bh, width: 2
  wire :cp_bp_bta, width: 20
  wire :cp_bp_gshare, width: 10
  wire :cp_bp_ls_ptr, width: 3
  wire :cp_bp_btb_hist, width: 2
  wire :cp_uc_flush_ifar, width: 19
  wire :uc_ib_iu3_invalid, width: 4
  wire :uc_ib_val, width: 2
  wire :uc_ib_instr0, width: 32
  wire :uc_ib_instr1, width: 32
  wire :uc_ib_ifar0, width: 20
  wire :uc_ib_ifar1, width: 20
  wire :uc_ib_ext0, width: 4
  wire :uc_ib_ext1, width: 4
  wire :unit_dbg_data0, width: 32
  wire :unit_dbg_data1, width: 32
  wire :unit_dbg_data2, width: 32
  wire :unit_dbg_data3, width: 32
  wire :unit_dbg_data4, width: 32
  wire :unit_dbg_data5, width: 32
  wire :unit_dbg_data6, width: 32
  wire :unit_dbg_data7, width: 32
  wire :unit_dbg_data8, width: 32
  wire :unit_dbg_data9, width: 32
  wire :unit_dbg_data10, width: 32
  wire :unit_dbg_data11, width: 32
  wire :unit_dbg_data12, width: 32
  wire :unit_dbg_data13, width: 32
  wire :unit_dbg_data14, width: 32
  wire :unit_dbg_data15, width: 32
  wire :vdd
  wire :gnd
  wire :iuq_ic0_ic_bp_iu2_t0_val, width: 4
  wire :iuq_ic0_spr_perf_event_mux_ctrls, width: 24
  wire :xhdl0_bp_gen_0_iuq_bp0_iu0_bh0_rd_addr, width: 10
  wire :xhdl0_bp_gen_0_iuq_bp0_iu0_bh1_rd_addr, width: 10
  wire :xhdl0_bp_gen_0_iuq_bp0_iu0_bh2_rd_addr, width: 9
  wire :xhdl0_bp_gen_0_iuq_bp0_iu0_bh0_rd_act
  wire :xhdl0_bp_gen_0_iuq_bp0_iu0_bh1_rd_act
  wire :xhdl0_bp_gen_0_iuq_bp0_iu0_bh2_rd_act
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_bh0_wr_data, width: 2
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_bh1_wr_data, width: 2
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_bh2_wr_data
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_bh0_wr_addr, width: 10
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_bh1_wr_addr, width: 10
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_bh2_wr_addr, width: 9
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_bh0_wr_act, width: 4
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_bh1_wr_act, width: 4
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_bh2_wr_act, width: 4
  wire :xhdl0_bp_gen_0_iuq_bp0_iu0_btb_rd_addr, width: 6
  wire :xhdl0_bp_gen_0_iuq_bp0_iu0_btb_rd_act
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_btb_wr_addr, width: 6
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_btb_wr_act
  wire :xhdl0_bp_gen_0_iuq_bp0_ex5_btb_wr_data, width: 64
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_val, width: 4
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_ifar, width: 20
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_bta, width: 20
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_0_instr, width: 70
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_1_instr, width: 70
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_2_instr, width: 70
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_3_instr, width: 70
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ic_iu2_redirect
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ic_iu3_redirect
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ic_iu4_redirect
  wire :xhdl0_bp_gen_0_iuq_bp0_bp_ic_redirect_ifar, width: 20
  wire :xhdl0_bp_gen_0_iuq_bp0_ib_ic_iu4_redirect
  wire :xhdl0_bp_gen_0_iuq_bp0_scan_out, width: 2
  wire :xhdl1_uc_gen_0_iuq_uc0_scan_out
  wire :xhdl1_uc_gen_0_iuq_uc0_iu_pc_err_ucode_illegal
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ic_hold
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_iu4_flush
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_iu4_flush_ifar, width: 20
  wire :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_error
  wire :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_0_instr, width: 34
  wire :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_1_instr, width: 34
  wire :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_2_instr, width: 34
  wire :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_3_instr, width: 34
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_iu3_invalid, width: 4
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_iu3_flush_all
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_val, width: 2
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_done
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_instr0, width: 32
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_instr1, width: 32
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_ifar0, width: 20
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_ifar1, width: 20
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_ext0, width: 4
  wire :xhdl1_uc_gen_0_iuq_uc0_uc_ib_ext1, width: 4

  instance :iuq_spr0, IuqSpr
  port :vdd => [:iuq_spr0, :vdd]
  port :gnd => [:iuq_spr0, :gnd]
  port :iu_slowspr_val_in => [:iuq_spr0, :iu_slowspr_val_in]
  port :iu_slowspr_rw_in => [:iuq_spr0, :iu_slowspr_rw_in]
  port :iu_slowspr_etid_in => [:iuq_spr0, :iu_slowspr_etid_in]
  port :iu_slowspr_addr_in => [:iuq_spr0, :iu_slowspr_addr_in]
  port :iu_slowspr_data_in => [:iuq_spr0, :iu_slowspr_data_in]
  port :iu_slowspr_done_in => [:iuq_spr0, :iu_slowspr_done_in]
  port [:iuq_spr0, :iu_slowspr_val_out] => :iu_slowspr_val_out
  port [:iuq_spr0, :iu_slowspr_rw_out] => :iu_slowspr_rw_out
  port [:iuq_spr0, :iu_slowspr_etid_out] => :iu_slowspr_etid_out
  port [:iuq_spr0, :iu_slowspr_addr_out] => :iu_slowspr_addr_out
  port [:iuq_spr0, :iu_slowspr_data_out] => :iu_slowspr_data_out
  port [:iuq_spr0, :iu_slowspr_done_out] => :iu_slowspr_done_out
  port :cp_flush => [:iuq_spr0, :cp_flush]
  port [:iuq_spr0, :spr_ic_bp_config] => :spr_ic_bp_config
  port [:iuq_spr0, :spr_bp_config] => :spr_bp_config
  port [:iuq_spr0, :spr_bp_size] => :spr_bp_size
  port [:iuq_spr0, :spr_dec_mask] => :spr_dec_mask
  port [:iuq_spr0, :spr_dec_match] => :spr_dec_match
  port [:iuq_spr0, :spr_single_issue] => :spr_single_issue_int
  port [:iuq_spr0, :iu_au_t0_config_iucr] => :iu_au_t0_config_iucr
  port [:iuq_spr0, :spr_high_pri_mask] => :spr_high_pri_mask
  port [:iuq_spr0, :spr_med_pri_mask] => :spr_med_pri_mask
  port [:iuq_spr0, :spr_t0_low_pri_count] => :spr_t0_low_pri_count
  port :xu_iu_raise_iss_pri => [:iuq_spr0, :xu_iu_raise_iss_pri]
  port :xu_iu_pri_val => [:iuq_spr0, :xu_iu_pri_val]
  port :xu_iu_pri => [:iuq_spr0, :xu_iu_pri]
  port :xu_iu_msr_gs => [:iuq_spr0, :spr_msr_gs]
  port :xu_iu_msr_pr => [:iuq_spr0, :spr_msr_pr]
  port [:iuq_spr0, :spr_ivpr] => :spr_ivpr
  port [:iuq_spr0, :spr_givpr] => :spr_givpr
  port [:iuq_spr0, :spr_iac1] => :spr_iac1
  port [:iuq_spr0, :spr_iac2] => :spr_iac2
  port [:iuq_spr0, :spr_iac3] => :spr_iac3
  port [:iuq_spr0, :spr_iac4] => :spr_iac4
  port [:iuq_spr0, :spr_cpcr_we] => :spr_cpcr_we
  port [:iuq_spr0, :spr_t0_cpcr2_fx0_cnt] => :spr_t0_cpcr2_fx0_cnt
  port [:iuq_spr0, :spr_t0_cpcr2_fx1_cnt] => :spr_t0_cpcr2_fx1_cnt
  port [:iuq_spr0, :spr_t0_cpcr2_lq_cnt] => :spr_t0_cpcr2_lq_cnt
  port [:iuq_spr0, :spr_t0_cpcr2_sq_cnt] => :spr_t0_cpcr2_sq_cnt
  port [:iuq_spr0, :spr_t0_cpcr3_fu0_cnt] => :spr_t0_cpcr3_fu0_cnt
  port [:iuq_spr0, :spr_t0_cpcr3_fu1_cnt] => :spr_t0_cpcr3_fu1_cnt
  port [:iuq_spr0, :spr_t0_cpcr3_cp_cnt] => :spr_t0_cpcr3_cp_cnt
  port [:iuq_spr0, :spr_t0_cpcr4_fx0_cnt] => :spr_t0_cpcr4_fx0_cnt
  port [:iuq_spr0, :spr_t0_cpcr4_fx1_cnt] => :spr_t0_cpcr4_fx1_cnt
  port [:iuq_spr0, :spr_t0_cpcr4_lq_cnt] => :spr_t0_cpcr4_lq_cnt
  port [:iuq_spr0, :spr_t0_cpcr4_sq_cnt] => :spr_t0_cpcr4_sq_cnt
  port [:iuq_spr0, :spr_t0_cpcr5_fu0_cnt] => :spr_t0_cpcr5_fu0_cnt
  port [:iuq_spr0, :spr_t0_cpcr5_fu1_cnt] => :spr_t0_cpcr5_fu1_cnt
  port [:iuq_spr0, :spr_t0_cpcr5_cp_cnt] => :spr_t0_cpcr5_cp_cnt
  port [:iuq_spr0, :spr_cpcr0_fx0_cnt] => :spr_cpcr0_fx0_cnt
  port [:iuq_spr0, :spr_cpcr0_fx1_cnt] => :spr_cpcr0_fx1_cnt
  port [:iuq_spr0, :spr_cpcr0_lq_cnt] => :spr_cpcr0_lq_cnt
  port [:iuq_spr0, :spr_cpcr0_sq_cnt] => :spr_cpcr0_sq_cnt
  port [:iuq_spr0, :spr_cpcr1_fu0_cnt] => :spr_cpcr1_fu0_cnt
  port [:iuq_spr0, :spr_cpcr1_fu1_cnt] => :spr_cpcr1_fu1_cnt
  port :iu_spr_eheir_update => [:iuq_spr0, :iu_spr_eheir_update]
  port :iu_spr_t0_eheir => [:iuq_spr0, :iu_spr_t0_eheir]
  port [:iuq_spr0, :spr_ic_idir_read] => :spr_ic_idir_read
  port [:iuq_spr0, :spr_ic_idir_way] => :spr_ic_idir_way
  port [:iuq_spr0, :spr_ic_idir_row] => :spr_ic_idir_row
  port :ic_spr_idir_done => [:iuq_spr0, :ic_spr_idir_done]
  port :ic_spr_idir_lru => [:iuq_spr0, :ic_spr_idir_lru]
  port :ic_spr_idir_parity => [:iuq_spr0, :ic_spr_idir_parity]
  port :ic_spr_idir_endian => [:iuq_spr0, :ic_spr_idir_endian]
  port :ic_spr_idir_valid => [:iuq_spr0, :ic_spr_idir_valid]
  port :ic_spr_idir_tag => [:iuq_spr0, :ic_spr_idir_tag]
  port [:iuq_spr0, :spr_ic_icbi_ack_en] => :spr_ic_icbi_ack_en
  port [:iuq_spr0, :spr_ic_cls] => :spr_ic_cls
  port [:iuq_spr0, :spr_ic_clockgate_dis] => :spr_ic_clockgate_dis
  port [:iuq_spr0, :spr_ic_prefetch_dis] => :spr_ic_prefetch_dis
  port [:iuq_spr0, :spr_perf_event_mux_ctrls] => :spr_perf_event_mux_ctrls
  port [:iuq_spr0, :spr_cp_perf_event_mux_ctrls] => :spr_cp_perf_event_mux_ctrls
  port :clk => [:iuq_spr0, :clk]
  port :rst => [:iuq_spr0, :rst]
  port :pc_iu_sg_2 => [:iuq_spr0, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:iuq_spr0, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:iuq_spr0, :clkoff_b]
  port :act_dis => [:iuq_spr0, :act_dis]
  port :tc_ac_ccflush_dc => [:iuq_spr0, :tc_ac_ccflush_dc]
  port :d_mode => [:iuq_spr0, :d_mode]
  port :delay_lclkr => [:iuq_spr0, :delay_lclkr]
  port :mpw1_b => [:iuq_spr0, :mpw1_b]
  port :mpw2_b => [:iuq_spr0, :mpw2_b]
  port :spr_scan_in => [:iuq_spr0, :scan_in]
  port [:iuq_spr0, :scan_out] => :spr_scan_out

  instance :iuq_ic0, IuqIc
  port :vdd => [:iuq_ic0, :vcs]
  port :vdd => [:iuq_ic0, :vdd]
  port :gnd => [:iuq_ic0, :gnd]
  port :clk => [:iuq_ic0, :clk]
  port :rst => [:iuq_ic0, :rst]
  port :tc_ac_ccflush_dc => [:iuq_ic0, :tc_ac_ccflush_dc]
  port :tc_ac_scan_dis_dc_b => [:iuq_ic0, :tc_ac_scan_dis_dc_b]
  port :tc_ac_scan_diag_dc => [:iuq_ic0, :tc_ac_scan_diag_dc]
  port :pc_iu_func_sl_thold_2 => [:iuq_ic0, :pc_iu_func_sl_thold_2]
  port :pc_iu_func_slp_sl_thold_2 => [:iuq_ic0, :pc_iu_func_slp_sl_thold_2]
  port :pc_iu_func_nsl_thold_2 => [:iuq_ic0, :pc_iu_func_nsl_thold_2]
  port :pc_iu_cfg_slp_sl_thold_2 => [:iuq_ic0, :pc_iu_cfg_slp_sl_thold_2]
  port :pc_iu_regf_slp_sl_thold_2 => [:iuq_ic0, :pc_iu_regf_slp_sl_thold_2]
  port :pc_iu_time_sl_thold_2 => [:iuq_ic0, :pc_iu_time_sl_thold_2]
  port :pc_iu_abst_sl_thold_2 => [:iuq_ic0, :pc_iu_abst_sl_thold_2]
  port :pc_iu_abst_slp_sl_thold_2 => [:iuq_ic0, :pc_iu_abst_slp_sl_thold_2]
  port :pc_iu_repr_sl_thold_2 => [:iuq_ic0, :pc_iu_repr_sl_thold_2]
  port :pc_iu_ary_nsl_thold_2 => [:iuq_ic0, :pc_iu_ary_nsl_thold_2]
  port :pc_iu_ary_slp_nsl_thold_2 => [:iuq_ic0, :pc_iu_ary_slp_nsl_thold_2]
  port :pc_iu_func_slp_nsl_thold_2 => [:iuq_ic0, :pc_iu_func_slp_nsl_thold_2]
  port :pc_iu_bolt_sl_thold_2 => [:iuq_ic0, :pc_iu_bolt_sl_thold_2]
  port :pc_iu_sg_2 => [:iuq_ic0, :pc_iu_sg_2]
  port :pc_iu_fce_2 => [:iuq_ic0, :pc_iu_fce_2]
  port :clkoff_b => [:iuq_ic0, :clkoff_b]
  port :act_dis => [:iuq_ic0, :act_dis]
  port :d_mode => [:iuq_ic0, :d_mode]
  port :delay_lclkr => [:iuq_ic0, :delay_lclkr]
  port :mpw1_b => [:iuq_ic0, :mpw1_b]
  port :mpw2_b => [:iuq_ic0, :mpw2_b]
  port :g8t_clkoff_b => [:iuq_ic0, :g8t_clkoff_b]
  port :g8t_d_mode => [:iuq_ic0, :g8t_d_mode]
  port :g8t_delay_lclkr => [:iuq_ic0, :g8t_delay_lclkr]
  port :g8t_mpw1_b => [:iuq_ic0, :g8t_mpw1_b]
  port :g8t_mpw2_b => [:iuq_ic0, :g8t_mpw2_b]
  port :g6t_clkoff_b => [:iuq_ic0, :g6t_clkoff_b]
  port :g6t_act_dis => [:iuq_ic0, :g6t_act_dis]
  port :g6t_d_mode => [:iuq_ic0, :g6t_d_mode]
  port :g6t_delay_lclkr => [:iuq_ic0, :g6t_delay_lclkr]
  port :g6t_mpw1_b => [:iuq_ic0, :g6t_mpw1_b]
  port :g6t_mpw2_b => [:iuq_ic0, :g6t_mpw2_b]
  port :cam_clkoff_b => [:iuq_ic0, :cam_clkoff_b]
  port :cam_act_dis => [:iuq_ic0, :cam_act_dis]
  port :cam_d_mode => [:iuq_ic0, :cam_d_mode]
  port :cam_delay_lclkr => [:iuq_ic0, :cam_delay_lclkr]
  port :cam_mpw1_b => [:iuq_ic0, :cam_mpw1_b]
  port :cam_mpw2_b => [:iuq_ic0, :cam_mpw2_b]
  port :func_scan_in => [:iuq_ic0, :func_scan_in]
  port [:iuq_ic0, :func_scan_out] => :func_scan_out
  port :ac_ccfg_scan_in => [:iuq_ic0, :ac_ccfg_scan_in]
  port [:iuq_ic0, :ac_ccfg_scan_out] => :ac_ccfg_scan_out
  port :time_scan_in => [:iuq_ic0, :time_scan_in]
  port [:iuq_ic0, :time_scan_out] => :time_scan_out
  port :repr_scan_in => [:iuq_ic0, :repr_scan_in]
  port [:iuq_ic0, :repr_scan_out] => :repr_scan_out
  port :abst_scan_in => [:iuq_ic0, :abst_scan_in]
  port [:iuq_ic0, :abst_scan_out] => :abst_scan_out
  port :regf_scan_in => [:iuq_ic0, :regf_scan_in]
  port [:iuq_ic0, :regf_scan_out] => :regf_scan_out
  port [:iuq_ic0, :iu_pc_err_icache_parity] => :iu_pc_err_icache_parity
  port [:iuq_ic0, :iu_pc_err_icachedir_parity] => :iu_pc_err_icachedir_parity
  port [:iuq_ic0, :iu_pc_err_icachedir_multihit] => :iu_pc_err_icachedir_multihit
  port [:iuq_ic0, :iu_pc_err_ierat_multihit] => :iu_pc_err_ierat_multihit
  port [:iuq_ic0, :iu_pc_err_ierat_parity] => :iu_pc_err_ierat_parity
  port :pc_iu_inj_icache_parity => [:iuq_ic0, :pc_iu_inj_icache_parity]
  port :pc_iu_inj_icachedir_parity => [:iuq_ic0, :pc_iu_inj_icachedir_parity]
  port :pc_iu_inj_icachedir_multihit => [:iuq_ic0, :pc_iu_inj_icachedir_multihit]
  port :pc_iu_abist_g8t_wenb => [:iuq_ic0, :pc_iu_abist_g8t_wenb]
  port :pc_iu_abist_g8t1p_renb_0 => [:iuq_ic0, :pc_iu_abist_g8t1p_renb_0]
  port :pc_iu_abist_di_0 => [:iuq_ic0, :pc_iu_abist_di_0]
  port :pc_iu_abist_g8t_bw_1 => [:iuq_ic0, :pc_iu_abist_g8t_bw_1]
  port :pc_iu_abist_g8t_bw_0 => [:iuq_ic0, :pc_iu_abist_g8t_bw_0]
  port :pc_iu_abist_waddr_0 => [:iuq_ic0, :pc_iu_abist_waddr_0]
  port :pc_iu_abist_raddr_0 => [:iuq_ic0, :pc_iu_abist_raddr_0]
  port :pc_iu_abist_ena_dc => [:iuq_ic0, :pc_iu_abist_ena_dc]
  port :pc_iu_abist_wl128_comp_ena => [:iuq_ic0, :pc_iu_abist_wl128_comp_ena]
  port :pc_iu_abist_raw_dc_b => [:iuq_ic0, :pc_iu_abist_raw_dc_b]
  port :pc_iu_abist_g8t_dcomp => [:iuq_ic0, :pc_iu_abist_g8t_dcomp]
  port :pc_iu_abist_g6t_bw => [:iuq_ic0, :pc_iu_abist_g6t_bw]
  port :pc_iu_abist_di_g6t_2r => [:iuq_ic0, :pc_iu_abist_di_g6t_2r]
  port :pc_iu_abist_wl512_comp_ena => [:iuq_ic0, :pc_iu_abist_wl512_comp_ena]
  port :pc_iu_abist_dcomp_g6t_2r => [:iuq_ic0, :pc_iu_abist_dcomp_g6t_2r]
  port :pc_iu_abist_g6t_r_wb => [:iuq_ic0, :pc_iu_abist_g6t_r_wb]
  port :an_ac_lbist_ary_wrt_thru_dc => [:iuq_ic0, :an_ac_lbist_ary_wrt_thru_dc]
  port :an_ac_lbist_en_dc => [:iuq_ic0, :an_ac_lbist_en_dc]
  port :an_ac_atpg_en_dc => [:iuq_ic0, :an_ac_atpg_en_dc]
  port :an_ac_grffence_en_dc => [:iuq_ic0, :an_ac_grffence_en_dc]
  port :pc_iu_bo_enable_3 => [:iuq_ic0, :pc_iu_bo_enable_3]
  port :pc_iu_bo_reset => [:iuq_ic0, :pc_iu_bo_reset]
  port :pc_iu_bo_unload => [:iuq_ic0, :pc_iu_bo_unload]
  port :pc_iu_bo_repair => [:iuq_ic0, :pc_iu_bo_repair]
  port :pc_iu_bo_shdata => [:iuq_ic0, :pc_iu_bo_shdata]
  port :pc_iu_bo_select => [:iuq_ic0, :pc_iu_bo_select]
  port [:iuq_ic0, :iu_pc_bo_fail] => :iu_pc_bo_fail
  port [:iuq_ic0, :iu_pc_bo_diagout] => :iu_pc_bo_diagout
  port :lq_iu_icbi_val => [:iuq_ic0, :lq_iu_icbi_val]
  port :lq_iu_icbi_addr => [:iuq_ic0, :lq_iu_icbi_addr]
  port [:iuq_ic0, :iu_lq_icbi_complete] => :iu_lq_icbi_complete
  port :lq_iu_ici_val => [:iuq_ic0, :lq_iu_ici_val]
  port :pc_iu_init_reset => [:iuq_ic0, :pc_iu_init_reset]
  port :xu_iu_val => [:iuq_ic0, :xu_iu_val]
  port :xu_iu_is_eratre => [:iuq_ic0, :xu_iu_is_eratre]
  port :xu_iu_is_eratwe => [:iuq_ic0, :xu_iu_is_eratwe]
  port :xu_iu_is_eratsx => [:iuq_ic0, :xu_iu_is_eratsx]
  port :xu_iu_is_eratilx => [:iuq_ic0, :xu_iu_is_eratilx]
  port :cp_is_isync => [:iuq_ic0, :cp_is_isync]
  port :cp_is_csync => [:iuq_ic0, :cp_is_csync]
  port :xu_iu_ws => [:iuq_ic0, :xu_iu_ws]
  port :xu_iu_ra_entry => [:iuq_ic0, :xu_iu_ra_entry]
  port :xu_iu_rb => [:iuq_ic0, :xu_iu_rb]
  port :xu_iu_rs_data => [:iuq_ic0, :xu_iu_rs_data]
  port [:iuq_ic0, :iu_xu_ord_read_done] => :iu_xu_ord_read_done
  port [:iuq_ic0, :iu_xu_ord_write_done] => :iu_xu_ord_write_done
  port [:iuq_ic0, :iu_xu_ord_par_err] => :iu_xu_ord_par_err
  port [:iuq_ic0, :iu_xu_ord_n_flush_req] => :iu_xu_ord_n_flush_req
  port :xu_iu_msr_gs => [:iuq_ic0, :xu_iu_msr_hv]
  port :xu_iu_msr_pr => [:iuq_ic0, :xu_iu_msr_pr]
  port :xu_iu_msr_is => [:iuq_ic0, :xu_iu_msr_is]
  port :xu_iu_hid_mmu_mode => [:iuq_ic0, :xu_iu_hid_mmu_mode]
  port :xu_iu_spr_ccr2_ifrat => [:iuq_ic0, :xu_iu_spr_ccr2_ifrat]
  port :xu_iu_spr_ccr2_ifratsc => [:iuq_ic0, :xu_iu_spr_ccr2_ifratsc]
  port :xu_iu_xucr4_mmu_mchk => [:iuq_ic0, :xu_iu_xucr4_mmu_mchk]
  port [:iuq_ic0, :iu_xu_ex5_data] => :iu_xu_ex5_data
  port [:iuq_ic0, :iu_mm_ierat_req] => :iu_mm_ierat_req
  port [:iuq_ic0, :iu_mm_ierat_req_nonspec] => :iu_mm_ierat_req_nonspec
  port [:iuq_ic0, :iu_mm_ierat_epn] => :iu_mm_ierat_epn
  port [:iuq_ic0, :iu_mm_ierat_thdid] => :iu_mm_ierat_thdid
  port [:iuq_ic0, :iu_mm_ierat_state] => :iu_mm_ierat_state
  port [:iuq_ic0, :iu_mm_ierat_tid] => :iu_mm_ierat_tid
  port [:iuq_ic0, :iu_mm_ierat_flush] => :iu_mm_ierat_flush
  port [:iuq_ic0, :iu_mm_perf_itlb] => :iu_mm_perf_itlb
  port :mm_iu_ierat_rel_val => [:iuq_ic0, :mm_iu_ierat_rel_val]
  port :mm_iu_ierat_rel_data => [:iuq_ic0, :mm_iu_ierat_rel_data]
  port :mm_iu_t0_ierat_pid => [:iuq_ic0, :mm_iu_t0_ierat_pid]
  port :mm_iu_t0_ierat_mmucr0 => [:iuq_ic0, :mm_iu_t0_ierat_mmucr0]
  port [:iuq_ic0, :iu_mm_ierat_mmucr0] => :iu_mm_ierat_mmucr0
  port [:iuq_ic0, :iu_mm_ierat_mmucr0_we] => :iu_mm_ierat_mmucr0_we
  port :mm_iu_ierat_mmucr1 => [:iuq_ic0, :mm_iu_ierat_mmucr1]
  port [:iuq_ic0, :iu_mm_ierat_mmucr1] => :iu_mm_ierat_mmucr1
  port [:iuq_ic0, :iu_mm_ierat_mmucr1_we] => :iu_mm_ierat_mmucr1_we
  port :mm_iu_ierat_snoop_coming => [:iuq_ic0, :mm_iu_ierat_snoop_coming]
  port :mm_iu_ierat_snoop_val => [:iuq_ic0, :mm_iu_ierat_snoop_val]
  port :mm_iu_ierat_snoop_attr => [:iuq_ic0, :mm_iu_ierat_snoop_attr]
  port :mm_iu_ierat_snoop_vpn => [:iuq_ic0, :mm_iu_ierat_snoop_vpn]
  port [:iuq_ic0, :iu_mm_ierat_snoop_ack] => :iu_mm_ierat_snoop_ack
  port :mm_iu_hold_req => [:iuq_ic0, :mm_iu_hold_req]
  port :mm_iu_hold_done => [:iuq_ic0, :mm_iu_hold_done]
  port :mm_iu_bus_snoop_hold_req => [:iuq_ic0, :mm_iu_bus_snoop_hold_req]
  port :mm_iu_bus_snoop_hold_done => [:iuq_ic0, :mm_iu_bus_snoop_hold_done]
  port :pc_iu_ram_active => [:iuq_ic0, :pc_iu_ram_active]
  port :pc_iu_pm_fetch_halt => [:iuq_ic0, :pc_iu_pm_fetch_halt]
  port :xu_iu_run_thread => [:iuq_ic0, :xu_iu_run_thread]
  port :cp_ic_stop => [:iuq_ic0, :cp_ic_stop]
  port :xu_iu_msr_cm => [:iuq_ic0, :xu_iu_msr_cm]
  port :iu_flush => [:iuq_ic0, :iu_flush]
  port :br_iu_redirect => [:iuq_ic0, :br_iu_redirect]
  port :br_iu_bta => [:iuq_ic0, :br_iu_bta]
  port :cp_flush => [:iuq_ic0, :cp_flush]
  port :cp_flush_into_uc => [:iuq_ic0, :cp_flush_into_uc]
  port :cp_iu0_t0_flush_ifar => [:iuq_ic0, :cp_iu0_t0_flush_ifar]
  port :cp_iu0_flush_2ucode => [:iuq_ic0, :cp_iu0_flush_2ucode]
  port :cp_iu0_flush_2ucode_type => [:iuq_ic0, :cp_iu0_flush_2ucode_type]
  port :cp_iu0_flush_nonspec => [:iuq_ic0, :cp_iu0_flush_nonspec]
  port [:iuq_ic0, :ic_cp_nonspec_hit] => :ic_cp_nonspec_hit
  port :an_ac_back_inv => [:iuq_ic0, :an_ac_back_inv]
  port :an_ac_back_inv_addr => [:iuq_ic0, :an_ac_back_inv_addr]
  port :an_ac_back_inv_target => [:iuq_ic0, :an_ac_back_inv_target]
  port :spr_ic_bp_config => [:iuq_ic0, :spr_ic_bp_config]
  port :spr_ic_cls => [:iuq_ic0, :spr_ic_cls]
  port :spr_ic_prefetch_dis => [:iuq_ic0, :spr_ic_prefetch_dis]
  port :spr_ic_ierat_byp_dis => [:iuq_ic0, :spr_ic_ierat_byp_dis]
  port :spr_ic_idir_read => [:iuq_ic0, :spr_ic_idir_read]
  port :spr_ic_idir_way => [:iuq_ic0, :spr_ic_idir_way]
  port :spr_ic_idir_row => [:iuq_ic0, :spr_ic_idir_row]
  port [:iuq_ic0, :ic_spr_idir_done] => :ic_spr_idir_done
  port [:iuq_ic0, :ic_spr_idir_lru] => :ic_spr_idir_lru
  port [:iuq_ic0, :ic_spr_idir_parity] => :ic_spr_idir_parity
  port [:iuq_ic0, :ic_spr_idir_endian] => :ic_spr_idir_endian
  port [:iuq_ic0, :ic_spr_idir_valid] => :ic_spr_idir_valid
  port [:iuq_ic0, :ic_spr_idir_tag] => :ic_spr_idir_tag
  port [:iuq_ic0, :iu_lq_request] => :iu_lq_request
  port [:iuq_ic0, :iu_lq_ctag] => :iu_lq_ctag
  port [:iuq_ic0, :iu_lq_ra] => :iu_lq_ra
  port [:iuq_ic0, :iu_lq_wimge] => :iu_lq_wimge
  port [:iuq_ic0, :iu_lq_userdef] => :iu_lq_userdef
  port :cp_async_block => [:iuq_ic0, :cp_async_block]
  port [:iuq_ic0, :iu_mm_lmq_empty] => :iu_mm_lmq_empty
  port [:iuq_ic0, :iu_xu_icache_quiesce] => :iu_xu_icache_quiesce
  port [:iuq_ic0, :iu_pc_icache_quiesce] => :iu_pc_icache_quiesce
  port :an_ac_reld_data_vld => [:iuq_ic0, :an_ac_reld_data_vld]
  port :an_ac_reld_core_tag => [:iuq_ic0, :an_ac_reld_core_tag]
  port :an_ac_reld_qw => [:iuq_ic0, :an_ac_reld_qw]
  port :an_ac_reld_data => [:iuq_ic0, :an_ac_reld_data]
  port :an_ac_reld_ecc_err => [:iuq_ic0, :an_ac_reld_ecc_err]
  port :an_ac_reld_ecc_err_ue => [:iuq_ic0, :an_ac_reld_ecc_err_ue]
  port :bp_ic_iu2_redirect => [:iuq_ic0, :bp_ic_iu2_redirect]
  port :bp_ic_iu3_redirect => [:iuq_ic0, :bp_ic_iu3_redirect]
  port :bp_ic_iu4_redirect => [:iuq_ic0, :bp_ic_iu4_redirect]
  port :bp_ic_redirect_ifar => [:iuq_ic0, :bp_ic_t0_redirect_ifar]
  port [:iuq_ic0, :ic_bp_iu0_val] => :ic_bp_iu0_val
  port [:iuq_ic0, :ic_bp_iu0_ifar] => :ic_bp_iu0_ifar
  port [:iuq_ic0, :ic_bp_iu2_t0_val] => :iuq_ic0_ic_bp_iu2_t0_val
  port [:iuq_ic0, :ic_bp_iu2_ifar] => :ic_bp_iu2_ifar
  port [:iuq_ic0, :ic_bp_iu2_2ucode] => :ic_bp_iu2_2ucode
  port [:iuq_ic0, :ic_bp_iu2_2ucode_type] => :ic_bp_iu2_2ucode_type
  port [:iuq_ic0, :ic_bp_iu2_error] => :ic_bp_iu2_error
  port [:iuq_ic0, :ic_bp_iu2_flush] => :ic_bp_iu2_flush
  port [:iuq_ic0, :ic_bp_iu3_flush] => :ic_bp_iu3_flush
  port [:iuq_ic0, :ic_bp_iu2_0_instr] => :ic_bp_iu2_0_instr
  port [:iuq_ic0, :ic_bp_iu2_1_instr] => :ic_bp_iu2_1_instr
  port [:iuq_ic0, :ic_bp_iu2_2_instr] => :ic_bp_iu2_2_instr
  port [:iuq_ic0, :ic_bp_iu2_3_instr] => :ic_bp_iu2_3_instr
  port [:iuq_ic0, :ic_bp_iu3_ecc_err] => :ic_bp_iu3_ecc_err
  port :ib_ic_t0_need_fetch => [:iuq_ic0, :ib_ic_t0_need_fetch]
  port :uc_iu4_flush => [:iuq_ic0, :uc_iu4_flush]
  port :uc_iu4_flush_ifar => [:iuq_ic0, :uc_iu4_t0_flush_ifar]
  port :uc_ic_hold => [:iuq_ic0, :uc_ic_hold]
  port :pc_iu_event_bus_enable => [:iuq_ic0, :pc_iu_event_bus_enable]
  port :pc_iu_event_count_mode => [:iuq_ic0, :pc_iu_event_count_mode]
  port :iuq_ic0_spr_perf_event_mux_ctrls => [:iuq_ic0, :spr_perf_event_mux_ctrls]
  port :slice_ic_t0_perf_events => [:iuq_ic0, :slice_ic_t0_perf_events]
  port :event_bus_in => [:iuq_ic0, :event_bus_in]
  port [:iuq_ic0, :event_bus_out] => :event_bus_out

  instance :xhdl0_bp_gen_0_iuq_bp0, IuqBp
  port :iu2_0_bh0_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_0_bh0_rd_data]
  port :iu2_1_bh0_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_1_bh0_rd_data]
  port :iu2_2_bh0_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_2_bh0_rd_data]
  port :iu2_3_bh0_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_3_bh0_rd_data]
  port :iu2_0_bh1_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_0_bh1_rd_data]
  port :iu2_1_bh1_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_1_bh1_rd_data]
  port :iu2_2_bh1_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_2_bh1_rd_data]
  port :iu2_3_bh1_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_3_bh1_rd_data]
  port :iu2_0_bh2_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_0_bh2_rd_data]
  port :iu2_1_bh2_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_1_bh2_rd_data]
  port :iu2_2_bh2_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_2_bh2_rd_data]
  port :iu2_3_bh2_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_3_bh2_rd_data]
  port [:xhdl0_bp_gen_0_iuq_bp0, :iu0_bh0_rd_addr] => :xhdl0_bp_gen_0_iuq_bp0_iu0_bh0_rd_addr
  port [:xhdl0_bp_gen_0_iuq_bp0, :iu0_bh1_rd_addr] => :xhdl0_bp_gen_0_iuq_bp0_iu0_bh1_rd_addr
  port [:xhdl0_bp_gen_0_iuq_bp0, :iu0_bh2_rd_addr] => :xhdl0_bp_gen_0_iuq_bp0_iu0_bh2_rd_addr
  port [:xhdl0_bp_gen_0_iuq_bp0, :iu0_bh0_rd_act] => :xhdl0_bp_gen_0_iuq_bp0_iu0_bh0_rd_act
  port [:xhdl0_bp_gen_0_iuq_bp0, :iu0_bh1_rd_act] => :xhdl0_bp_gen_0_iuq_bp0_iu0_bh1_rd_act
  port [:xhdl0_bp_gen_0_iuq_bp0, :iu0_bh2_rd_act] => :xhdl0_bp_gen_0_iuq_bp0_iu0_bh2_rd_act
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_bh0_wr_data] => :xhdl0_bp_gen_0_iuq_bp0_ex5_bh0_wr_data
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_bh1_wr_data] => :xhdl0_bp_gen_0_iuq_bp0_ex5_bh1_wr_data
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_bh2_wr_data] => :xhdl0_bp_gen_0_iuq_bp0_ex5_bh2_wr_data
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_bh0_wr_addr] => :xhdl0_bp_gen_0_iuq_bp0_ex5_bh0_wr_addr
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_bh1_wr_addr] => :xhdl0_bp_gen_0_iuq_bp0_ex5_bh1_wr_addr
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_bh2_wr_addr] => :xhdl0_bp_gen_0_iuq_bp0_ex5_bh2_wr_addr
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_bh0_wr_act] => :xhdl0_bp_gen_0_iuq_bp0_ex5_bh0_wr_act
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_bh1_wr_act] => :xhdl0_bp_gen_0_iuq_bp0_ex5_bh1_wr_act
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_bh2_wr_act] => :xhdl0_bp_gen_0_iuq_bp0_ex5_bh2_wr_act
  port [:xhdl0_bp_gen_0_iuq_bp0, :iu0_btb_rd_addr] => :xhdl0_bp_gen_0_iuq_bp0_iu0_btb_rd_addr
  port [:xhdl0_bp_gen_0_iuq_bp0, :iu0_btb_rd_act] => :xhdl0_bp_gen_0_iuq_bp0_iu0_btb_rd_act
  port :iu2_btb_rd_data => [:xhdl0_bp_gen_0_iuq_bp0, :iu2_btb_rd_data]
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_btb_wr_addr] => :xhdl0_bp_gen_0_iuq_bp0_ex5_btb_wr_addr
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_btb_wr_act] => :xhdl0_bp_gen_0_iuq_bp0_ex5_btb_wr_act
  port [:xhdl0_bp_gen_0_iuq_bp0, :ex5_btb_wr_data] => :xhdl0_bp_gen_0_iuq_bp0_ex5_btb_wr_data
  port :ic_bp_iu0_val => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu0_val]
  port :ic_bp_iu0_ifar => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu0_ifar]
  port :ic_bp_iu2_val => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu2_val]
  port :ic_bp_iu2_ifar => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu2_ifar]
  port :ic_bp_iu2_error => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu2_error]
  port :ic_bp_iu2_2ucode => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu2_2ucode]
  port :ic_bp_iu2_flush => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu2_flush]
  port :ic_bp_iu3_flush => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu3_flush]
  port :ic_bp_iu3_ecc_err => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu3_ecc_err]
  port :ic_bp_iu2_0_instr => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu2_0_instr]
  port :ic_bp_iu2_1_instr => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu2_1_instr]
  port :ic_bp_iu2_2_instr => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu2_2_instr]
  port :ic_bp_iu2_3_instr => [:xhdl0_bp_gen_0_iuq_bp0, :ic_bp_iu2_3_instr]
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ib_iu3_val] => :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_val
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ib_iu3_ifar] => :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_ifar
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ib_iu3_bta] => :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_bta
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ib_iu3_0_instr] => :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_0_instr
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ib_iu3_1_instr] => :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_1_instr
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ib_iu3_2_instr] => :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_2_instr
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ib_iu3_3_instr] => :xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_3_instr
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ic_iu2_redirect] => :xhdl0_bp_gen_0_iuq_bp0_bp_ic_iu2_redirect
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ic_iu3_redirect] => :xhdl0_bp_gen_0_iuq_bp0_bp_ic_iu3_redirect
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ic_iu4_redirect] => :xhdl0_bp_gen_0_iuq_bp0_bp_ic_iu4_redirect
  port [:xhdl0_bp_gen_0_iuq_bp0, :bp_ic_redirect_ifar] => :xhdl0_bp_gen_0_iuq_bp0_bp_ic_redirect_ifar
  port :cp_bp_ifar => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_ifar]
  port :cp_bp_val => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_val]
  port :cp_bp_bh0_hist => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_bh0_hist]
  port :cp_bp_bh1_hist => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_bh1_hist]
  port :cp_bp_bh2_hist => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_bh2_hist]
  port :cp_bp_br_pred => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_br_pred]
  port :cp_bp_br_taken => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_br_taken]
  port :cp_bp_bh_update => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_bh_update]
  port :cp_bp_bcctr => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_bcctr]
  port :cp_bp_bclr => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_bclr]
  port :cp_bp_getNIA => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_getNIA]
  port :cp_bp_group => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_group]
  port :cp_bp_lk => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_lk]
  port :cp_bp_bh => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_bh]
  port :cp_bp_bta => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_bta]
  port :cp_bp_gshare => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_gshare]
  port :cp_bp_ls_ptr => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_ls_ptr]
  port :cp_bp_btb_hist => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_btb_hist]
  port :cp_bp_btb_entry => [:xhdl0_bp_gen_0_iuq_bp0, :cp_bp_btb_entry]
  port :br_iu_gshare => [:xhdl0_bp_gen_0_iuq_bp0, :br_iu_gshare]
  port :br_iu_ls_ptr => [:xhdl0_bp_gen_0_iuq_bp0, :br_iu_ls_ptr]
  port :br_iu_ls_data => [:xhdl0_bp_gen_0_iuq_bp0, :br_iu_ls_data]
  port :br_iu_ls_update => [:xhdl0_bp_gen_0_iuq_bp0, :br_iu_ls_update]
  port :iu_flush => [:xhdl0_bp_gen_0_iuq_bp0, :iu_flush]
  port :br_iu_redirect => [:xhdl0_bp_gen_0_iuq_bp0, :br_iu_redirect]
  port :cp_flush => [:xhdl0_bp_gen_0_iuq_bp0, :cp_flush]
  port :xhdl0_bp_gen_0_iuq_bp0_ib_ic_iu4_redirect => [:xhdl0_bp_gen_0_iuq_bp0, :ib_ic_iu4_redirect]
  port :uc_iu4_flush => [:xhdl0_bp_gen_0_iuq_bp0, :uc_iu4_flush]
  port :spr_bp_config => [:xhdl0_bp_gen_0_iuq_bp0, :spr_bp_config]
  port :spr_bp_size => [:xhdl0_bp_gen_0_iuq_bp0, :spr_bp_size]
  port :xu_iu_msr_de => [:xhdl0_bp_gen_0_iuq_bp0, :xu_iu_msr_de]
  port :xu_iu_dbcr0_icmp => [:xhdl0_bp_gen_0_iuq_bp0, :xu_iu_dbcr0_icmp]
  port :xu_iu_dbcr0_brt => [:xhdl0_bp_gen_0_iuq_bp0, :xu_iu_dbcr0_brt]
  port :xu_iu_iac1_en => [:xhdl0_bp_gen_0_iuq_bp0, :xu_iu_iac1_en]
  port :xu_iu_iac2_en => [:xhdl0_bp_gen_0_iuq_bp0, :xu_iu_iac2_en]
  port :xu_iu_iac3_en => [:xhdl0_bp_gen_0_iuq_bp0, :xu_iu_iac3_en]
  port :xu_iu_iac4_en => [:xhdl0_bp_gen_0_iuq_bp0, :xu_iu_iac4_en]
  port :lq_iu_spr_dbcr3_ivc => [:xhdl0_bp_gen_0_iuq_bp0, :lq_iu_spr_dbcr3_ivc]
  port :xu_iu_single_instr_mode => [:xhdl0_bp_gen_0_iuq_bp0, :xu_iu_single_instr_mode]
  port :spr_single_issue_int => [:xhdl0_bp_gen_0_iuq_bp0, :spr_single_issue]
  port :vdd => [:xhdl0_bp_gen_0_iuq_bp0, :vdd]
  port :gnd => [:xhdl0_bp_gen_0_iuq_bp0, :gnd]
  port :clk => [:xhdl0_bp_gen_0_iuq_bp0, :clk]
  port :rst => [:xhdl0_bp_gen_0_iuq_bp0, :rst]
  port :pc_iu_sg_2 => [:xhdl0_bp_gen_0_iuq_bp0, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:xhdl0_bp_gen_0_iuq_bp0, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:xhdl0_bp_gen_0_iuq_bp0, :clkoff_b]
  port :act_dis => [:xhdl0_bp_gen_0_iuq_bp0, :act_dis]
  port :tc_ac_ccflush_dc => [:xhdl0_bp_gen_0_iuq_bp0, :tc_ac_ccflush_dc]
  port :d_mode => [:xhdl0_bp_gen_0_iuq_bp0, :d_mode]
  port :delay_lclkr => [:xhdl0_bp_gen_0_iuq_bp0, :delay_lclkr]
  port :mpw1_b => [:xhdl0_bp_gen_0_iuq_bp0, :mpw1_b]
  port :mpw2_b => [:xhdl0_bp_gen_0_iuq_bp0, :mpw2_b]
  port :bp_scan_in => [:xhdl0_bp_gen_0_iuq_bp0, :scan_in]
  port [:xhdl0_bp_gen_0_iuq_bp0, :scan_out] => :xhdl0_bp_gen_0_iuq_bp0_scan_out

  instance :iuq_ram0, IuqRam
  port :pc_iu_ram_instr => [:iuq_ram0, :pc_iu_ram_instr]
  port :pc_iu_ram_instr_ext => [:iuq_ram0, :pc_iu_ram_instr_ext]
  port :pc_iu_ram_issue => [:iuq_ram0, :pc_iu_ram_issue]
  port :pc_iu_ram_active => [:iuq_ram0, :pc_iu_ram_active]
  port :iu_pc_ram_done => [:iuq_ram0, :iu_pc_ram_done]
  port :cp_flush => [:iuq_ram0, :cp_flush]
  port :ib_rm_rdy => [:iuq_ram0, :ib_rm_rdy]
  port [:iuq_ram0, :rm_ib_iu3_val] => :rm_ib_iu3_val
  port [:iuq_ram0, :rm_ib_iu3_instr] => :rm_ib_iu3_instr
  port :vdd => [:iuq_ram0, :vdd]
  port :gnd => [:iuq_ram0, :gnd]
  port :clk => [:iuq_ram0, :clk]
  port :rst => [:iuq_ram0, :rst]
  port :pc_iu_sg_2 => [:iuq_ram0, :pc_iu_sg_2]
  port :pc_iu_func_sl_thold_2 => [:iuq_ram0, :pc_iu_func_sl_thold_2]
  port :clkoff_b => [:iuq_ram0, :clkoff_b]
  port :act_dis => [:iuq_ram0, :act_dis]
  port :tc_ac_ccflush_dc => [:iuq_ram0, :tc_ac_ccflush_dc]
  port :d_mode => [:iuq_ram0, :d_mode]
  port :delay_lclkr => [:iuq_ram0, :delay_lclkr]
  port :mpw1_b => [:iuq_ram0, :mpw1_b]
  port :mpw2_b => [:iuq_ram0, :mpw2_b]
  port :ram_scan_in => [:iuq_ram0, :scan_in]
  port [:iuq_ram0, :scan_out] => :ram_scan_out

  instance :xhdl1_uc_gen_0_iuq_uc0, IuqUc
  port :vdd => [:xhdl1_uc_gen_0_iuq_uc0, :vdd]
  port :gnd => [:xhdl1_uc_gen_0_iuq_uc0, :gnd]
  port :clk => [:xhdl1_uc_gen_0_iuq_uc0, :clk]
  port :rst => [:xhdl1_uc_gen_0_iuq_uc0, :rst]
  port :pc_iu_func_sl_thold_2 => [:xhdl1_uc_gen_0_iuq_uc0, :pc_iu_func_sl_thold_2]
  port :pc_iu_sg_2 => [:xhdl1_uc_gen_0_iuq_uc0, :pc_iu_sg_2]
  port :tc_ac_ccflush_dc => [:xhdl1_uc_gen_0_iuq_uc0, :tc_ac_ccflush_dc]
  port :clkoff_b => [:xhdl1_uc_gen_0_iuq_uc0, :clkoff_b]
  port :act_dis => [:xhdl1_uc_gen_0_iuq_uc0, :act_dis]
  port :d_mode => [:xhdl1_uc_gen_0_iuq_uc0, :d_mode]
  port :delay_lclkr => [:xhdl1_uc_gen_0_iuq_uc0, :delay_lclkr]
  port :mpw1_b => [:xhdl1_uc_gen_0_iuq_uc0, :mpw1_b]
  port :mpw2_b => [:xhdl1_uc_gen_0_iuq_uc0, :mpw2_b]
  port :uc_scan_in => [:xhdl1_uc_gen_0_iuq_uc0, :scan_in]
  port [:xhdl1_uc_gen_0_iuq_uc0, :scan_out] => :xhdl1_uc_gen_0_iuq_uc0_scan_out
  port [:xhdl1_uc_gen_0_iuq_uc0, :iu_pc_err_ucode_illegal] => :xhdl1_uc_gen_0_iuq_uc0_iu_pc_err_ucode_illegal
  port :xu_iu_ucode_xer_val => [:xhdl1_uc_gen_0_iuq_uc0, :xu_iu_ucode_xer_val]
  port :xu_iu_ucode_xer => [:xhdl1_uc_gen_0_iuq_uc0, :xu_iu_ucode_xer]
  port :iu_flush => [:xhdl1_uc_gen_0_iuq_uc0, :iu_flush]
  port :br_iu_redirect => [:xhdl1_uc_gen_0_iuq_uc0, :br_iu_redirect]
  port :cp_flush_into_uc => [:xhdl1_uc_gen_0_iuq_uc0, :cp_flush_into_uc]
  port :cp_uc_np1_flush => [:xhdl1_uc_gen_0_iuq_uc0, :cp_uc_np1_flush]
  port :cp_uc_flush_ifar => [:xhdl1_uc_gen_0_iuq_uc0, :cp_uc_flush_ifar]
  port :cp_uc_credit_free => [:xhdl1_uc_gen_0_iuq_uc0, :cp_uc_credit_free]
  port :cp_flush => [:xhdl1_uc_gen_0_iuq_uc0, :cp_flush]
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ic_hold] => :xhdl1_uc_gen_0_iuq_uc0_uc_ic_hold
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_iu4_flush] => :xhdl1_uc_gen_0_iuq_uc0_uc_iu4_flush
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_iu4_flush_ifar] => :xhdl1_uc_gen_0_iuq_uc0_uc_iu4_flush_ifar
  port :ic_bp_iu2_val => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_val]
  port :ic_bp_iu2_ifar => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_ifar]
  port :ic_bp_iu2_2ucode => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_2ucode]
  port :ic_bp_iu2_2ucode_type => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_2ucode_type]
  port :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_error => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_error]
  port :ic_bp_iu2_flush => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_flush]
  port :ic_bp_iu3_flush => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu3_flush]
  port :ic_bp_iu3_ecc_err => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu3_ecc_err]
  port :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_0_instr => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_0_instr]
  port :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_1_instr => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_1_instr]
  port :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_2_instr => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_2_instr]
  port :xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_3_instr => [:xhdl1_uc_gen_0_iuq_uc0, :ic_bp_iu2_3_instr]
  port :bp_ib_iu3_val_int => [:xhdl1_uc_gen_0_iuq_uc0, :bp_ib_iu3_val]
  port :ib_uc_rdy => [:xhdl1_uc_gen_0_iuq_uc0, :ib_uc_rdy]
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_iu3_invalid] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_iu3_invalid
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_iu3_flush_all] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_iu3_flush_all
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_val] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_val
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_done] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_done
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_instr0] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_instr0
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_instr1] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_instr1
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_ifar0] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_ifar0
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_ifar1] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_ifar1
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_ext0] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_ext0
  port [:xhdl1_uc_gen_0_iuq_uc0, :uc_ib_ext1] => :xhdl1_uc_gen_0_iuq_uc0_uc_ib_ext1

  instance :iuq_dbg0, IuqDbg
  port :vdd => [:iuq_dbg0, :vdd]
  port :gnd => [:iuq_dbg0, :gnd]
  port :clk => [:iuq_dbg0, :clk]
  port :rst => [:iuq_dbg0, :rst]
  port :pc_iu_func_slp_sl_thold_2 => [:iuq_dbg0, :thold_2]
  port :pc_iu_sg_2 => [:iuq_dbg0, :pc_iu_sg_2]
  port :clkoff_b => [:iuq_dbg0, :clkoff_b]
  port :act_dis => [:iuq_dbg0, :act_dis]
  port :tc_ac_ccflush_dc => [:iuq_dbg0, :tc_ac_ccflush_dc]
  port :d_mode => [:iuq_dbg0, :d_mode]
  port :delay_lclkr => [:iuq_dbg0, :delay_lclkr]
  port :mpw1_b => [:iuq_dbg0, :mpw1_b]
  port :mpw2_b => [:iuq_dbg0, :mpw2_b]
  port :dbg1_scan_in => [:iuq_dbg0, :func_scan_in]
  port [:iuq_dbg0, :func_scan_out] => :dbg1_scan_out
  port :unit_dbg_data0 => [:iuq_dbg0, :unit_dbg_data0]
  port :unit_dbg_data1 => [:iuq_dbg0, :unit_dbg_data1]
  port :unit_dbg_data2 => [:iuq_dbg0, :unit_dbg_data2]
  port :unit_dbg_data3 => [:iuq_dbg0, :unit_dbg_data3]
  port :unit_dbg_data4 => [:iuq_dbg0, :unit_dbg_data4]
  port :unit_dbg_data5 => [:iuq_dbg0, :unit_dbg_data5]
  port :unit_dbg_data6 => [:iuq_dbg0, :unit_dbg_data6]
  port :unit_dbg_data7 => [:iuq_dbg0, :unit_dbg_data7]
  port :unit_dbg_data8 => [:iuq_dbg0, :unit_dbg_data8]
  port :unit_dbg_data9 => [:iuq_dbg0, :unit_dbg_data9]
  port :unit_dbg_data10 => [:iuq_dbg0, :unit_dbg_data10]
  port :unit_dbg_data11 => [:iuq_dbg0, :unit_dbg_data11]
  port :unit_dbg_data12 => [:iuq_dbg0, :unit_dbg_data12]
  port :unit_dbg_data13 => [:iuq_dbg0, :unit_dbg_data13]
  port :unit_dbg_data14 => [:iuq_dbg0, :unit_dbg_data14]
  port :unit_dbg_data15 => [:iuq_dbg0, :unit_dbg_data15]
  port :pc_iu_trace_bus_enable => [:iuq_dbg0, :pc_iu_trace_bus_enable]
  port :pc_iu_debug_mux1_ctrls => [:iuq_dbg0, :pc_iu_debug_mux_ctrls]
  port :debug_bus_in => [:iuq_dbg0, :debug_bus_in]
  port [:iuq_dbg0, :debug_bus_out] => :debug_bus_out
  port :coretrace_ctrls_in => [:iuq_dbg0, :coretrace_ctrls_in]
  port [:iuq_dbg0, :coretrace_ctrls_out] => :coretrace_ctrls_out

  behavior do
    iu_lq_spr_iucr0_icbi_ack <= spr_ic_icbi_ack_en
    d_mode <= lit(0, width: 1)
    mpw2_b <= lit(1, width: 1)
    spr_single_issue <= spr_single_issue_int
    spr_ic_ierat_byp_dis <= lit(0, width: 1)
    iu0_bh0_rd_addr <= (lit(0, width: 10) | (iu0_bh0_rd_addr_int & ic_bp_iu0_val.replicate(10)))
    iu0_bh1_rd_addr <= (lit(0, width: 10) | (iu0_bh1_rd_addr_int & ic_bp_iu0_val.replicate(10)))
    iu0_bh2_rd_addr <= (lit(0, width: 9) | (iu0_bh2_rd_addr_int & ic_bp_iu0_val.replicate(9)))
    ex5_bh0_wr_data <= (lit(0, width: 2) | (ex5_bh0_wr_data_int & reduce_or(ex5_bh0_wr_act_int).replicate(2)))
    ex5_bh1_wr_data <= (lit(0, width: 2) | (ex5_bh1_wr_data_int & reduce_or(ex5_bh1_wr_act_int).replicate(2)))
    ex5_bh2_wr_data <= (ex5_bh2_wr_data_int & reduce_or(ex5_bh2_wr_act_int).replicate(1))
    ex5_bh0_wr_addr <= (lit(0, width: 10) | (ex5_bh0_wr_addr_int & reduce_or(ex5_bh0_wr_act_int).replicate(10)))
    ex5_bh1_wr_addr <= (lit(0, width: 10) | (ex5_bh1_wr_addr_int & reduce_or(ex5_bh1_wr_act_int).replicate(10)))
    ex5_bh2_wr_addr <= (lit(0, width: 9) | (ex5_bh2_wr_addr_int & reduce_or(ex5_bh2_wr_act_int).replicate(9)))
    iu0_btb_rd_addr <= (lit(0, width: 6) | (iu0_btb_rd_addr_int & ic_bp_iu0_val.replicate(6)))
    ex5_btb_wr_addr <= (lit(0, width: 6) | (ex5_btb_wr_addr_int & ex5_btb_wr_act_int.replicate(6)))
    ex5_btb_wr_data <= (lit(0, width: 64) | (ex5_btb_wr_data_int & ex5_btb_wr_act_int.replicate(64)))
    ex5_bh0_wr_act <= ((lit(0, width: 4) & (~reduce_or(ex5_bh0_wr_act_int)).replicate(4)) | (ex5_bh0_wr_act_int & (~reduce_or(lit(0, width: 4))).replicate(4)))
    ex5_bh1_wr_act <= ((lit(0, width: 4) & (~reduce_or(ex5_bh1_wr_act_int)).replicate(4)) | (ex5_bh1_wr_act_int & (~reduce_or(lit(0, width: 4))).replicate(4)))
    ex5_bh2_wr_act <= ((lit(0, width: 4) & (~reduce_or(ex5_bh2_wr_act_int)).replicate(4)) | (ex5_bh2_wr_act_int & (~reduce_or(lit(0, width: 4))).replicate(4)))
    ex5_btb_wr_act <= (lit(0, width: 1) ^ ex5_btb_wr_act_int)
    iu0_bh0_rd_act <= (lit(0, width: 1) ^ iu0_bh0_rd_act_int)
    iu0_bh1_rd_act <= (lit(0, width: 1) ^ iu0_bh1_rd_act_int)
    iu0_bh2_rd_act <= (lit(0, width: 1) ^ iu0_bh2_rd_act_int)
    iu0_btb_rd_act <= (lit(0, width: 1) ^ iu0_btb_rd_act_int)
    bp_ib_iu3_t0_val <= bp_ib_iu3_val_int
    bp_ib_iu3_t0_ifar <= bp_ib_iu3_ifar
    bp_ib_iu3_t0_bta <= bp_ib_iu3_bta
    bp_ib_iu3_t0_0_instr <= bp_ib_iu3_0_instr
    bp_ib_iu3_t0_1_instr <= bp_ib_iu3_1_instr
    bp_ib_iu3_t0_2_instr <= bp_ib_iu3_2_instr
    bp_ib_iu3_t0_3_instr <= bp_ib_iu3_3_instr
    cp_bp_ifar <= cp_bp_t0_ifar
    cp_bp_bh0_hist <= cp_bp_t0_bh0_hist
    cp_bp_bh1_hist <= cp_bp_t0_bh1_hist
    cp_bp_bh2_hist <= cp_bp_t0_bh2_hist
    cp_bp_bh <= cp_bp_t0_bh
    cp_bp_bta <= cp_bp_t0_bta
    cp_bp_gshare <= cp_bp_t0_gshare
    cp_bp_ls_ptr <= cp_bp_t0_ls_ptr
    cp_bp_btb_hist <= cp_bp_t0_btb_hist
    cp_uc_flush_ifar <= cp_uc_t0_flush_ifar
    uc_ib_iu3_t0_invalid <= uc_ib_iu3_invalid
    uc_ib_t0_val <= uc_ib_val
    uc_ib_t0_instr0 <= uc_ib_instr0
    uc_ib_t0_instr1 <= uc_ib_instr1
    uc_ib_t0_ifar0 <= uc_ib_ifar0
    uc_ib_t0_ifar1 <= uc_ib_ifar1
    uc_ib_t0_ext0 <= uc_ib_ext0
    uc_ib_t0_ext1 <= uc_ib_ext1
    unit_dbg_data0 <= bp_ib_iu3_0_instr[69..38]
    unit_dbg_data1 <= bp_ib_iu3_1_instr[69..38]
    unit_dbg_data2 <= bp_ib_iu3_2_instr[69..38]
    unit_dbg_data3 <= bp_ib_iu3_3_instr[69..38]
    unit_dbg_data4 <= cat(lit(0, width: 10), bp_ib_iu3_ifar, lit(0, width: 2))
    unit_dbg_data5 <= cat(lit(0, width: 10), bp_ib_iu3_ifar, lit(0, width: 2))
    unit_dbg_data6 <= lit(0, width: 32)
    unit_dbg_data7 <= lit(0, width: 32)
    unit_dbg_data8 <= bp_ib_iu3_0_instr[69..38]
    unit_dbg_data9 <= bp_ib_iu3_1_instr[69..38]
    unit_dbg_data10 <= bp_ib_iu3_2_instr[69..38]
    unit_dbg_data11 <= bp_ib_iu3_3_instr[69..38]
    unit_dbg_data12 <= lit(0, width: 32)
    unit_dbg_data13 <= lit(0, width: 32)
    unit_dbg_data14 <= lit(0, width: 32)
    unit_dbg_data15 <= lit(0, width: 32)
    ic_bp_iu2_val <= iuq_ic0_ic_bp_iu2_t0_val
    iuq_ic0_spr_perf_event_mux_ctrls <= spr_perf_event_mux_ctrls[47..24]
    iu0_bh0_rd_addr_int <= xhdl0_bp_gen_0_iuq_bp0_iu0_bh0_rd_addr
    iu0_bh1_rd_addr_int <= xhdl0_bp_gen_0_iuq_bp0_iu0_bh1_rd_addr
    iu0_bh2_rd_addr_int <= xhdl0_bp_gen_0_iuq_bp0_iu0_bh2_rd_addr
    iu0_bh0_rd_act_int <= xhdl0_bp_gen_0_iuq_bp0_iu0_bh0_rd_act
    iu0_bh1_rd_act_int <= xhdl0_bp_gen_0_iuq_bp0_iu0_bh1_rd_act
    iu0_bh2_rd_act_int <= xhdl0_bp_gen_0_iuq_bp0_iu0_bh2_rd_act
    ex5_bh0_wr_data_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_bh0_wr_data
    ex5_bh1_wr_data_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_bh1_wr_data
    ex5_bh2_wr_data_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_bh2_wr_data
    ex5_bh0_wr_addr_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_bh0_wr_addr
    ex5_bh1_wr_addr_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_bh1_wr_addr
    ex5_bh2_wr_addr_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_bh2_wr_addr
    ex5_bh0_wr_act_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_bh0_wr_act
    ex5_bh1_wr_act_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_bh1_wr_act
    ex5_bh2_wr_act_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_bh2_wr_act
    iu0_btb_rd_addr_int <= xhdl0_bp_gen_0_iuq_bp0_iu0_btb_rd_addr
    iu0_btb_rd_act_int <= xhdl0_bp_gen_0_iuq_bp0_iu0_btb_rd_act
    ex5_btb_wr_addr_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_btb_wr_addr
    ex5_btb_wr_act_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_btb_wr_act
    ex5_btb_wr_data_int <= xhdl0_bp_gen_0_iuq_bp0_ex5_btb_wr_data
    bp_ib_iu3_val_int <= xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_val
    bp_ib_iu3_ifar <= xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_ifar
    bp_ib_iu3_bta <= xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_bta
    bp_ib_iu3_0_instr <= xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_0_instr
    bp_ib_iu3_1_instr <= xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_1_instr
    bp_ib_iu3_2_instr <= xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_2_instr
    bp_ib_iu3_3_instr <= xhdl0_bp_gen_0_iuq_bp0_bp_ib_iu3_3_instr
    bp_ic_iu2_redirect <= xhdl0_bp_gen_0_iuq_bp0_bp_ic_iu2_redirect
    bp_ic_iu3_redirect <= xhdl0_bp_gen_0_iuq_bp0_bp_ic_iu3_redirect
    bp_ic_iu4_redirect <= xhdl0_bp_gen_0_iuq_bp0_bp_ic_iu4_redirect
    bp_ic_redirect_ifar <= xhdl0_bp_gen_0_iuq_bp0_bp_ic_redirect_ifar
    xhdl0_bp_gen_0_iuq_bp0_ib_ic_iu4_redirect <= lit(0, width: 1)
    bp_scan_out <= xhdl0_bp_gen_0_iuq_bp0_scan_out
    uc_scan_out <= xhdl1_uc_gen_0_iuq_uc0_scan_out
    iu_pc_err_ucode_illegal <= xhdl1_uc_gen_0_iuq_uc0_iu_pc_err_ucode_illegal
    uc_ic_hold <= xhdl1_uc_gen_0_iuq_uc0_uc_ic_hold
    uc_iu4_flush <= xhdl1_uc_gen_0_iuq_uc0_uc_iu4_flush
    uc_iu4_flush_ifar <= xhdl1_uc_gen_0_iuq_uc0_uc_iu4_flush_ifar
    xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_error <= ic_bp_iu2_error[2]
    xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_0_instr <= ic_bp_iu2_0_instr[35..2]
    xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_1_instr <= ic_bp_iu2_1_instr[35..2]
    xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_2_instr <= ic_bp_iu2_2_instr[35..2]
    xhdl1_uc_gen_0_iuq_uc0_ic_bp_iu2_3_instr <= ic_bp_iu2_3_instr[35..2]
    uc_ib_iu3_invalid <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_iu3_invalid
    uc_ib_iu3_flush_all <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_iu3_flush_all
    uc_ib_val <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_val
    uc_ib_done <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_done
    uc_ib_instr0 <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_instr0
    uc_ib_instr1 <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_instr1
    uc_ib_ifar0 <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_ifar0
    uc_ib_ifar1 <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_ifar1
    uc_ib_ext0 <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_ext0
    uc_ib_ext1 <= xhdl1_uc_gen_0_iuq_uc0_uc_ib_ext1
    gnd <= lit(0, width: 1)
    vdd <= lit(0, width: 1)
  end
end
