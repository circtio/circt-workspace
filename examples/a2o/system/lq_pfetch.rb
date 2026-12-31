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
# //  Description:  XU LSU Data Prefetcher
# //
# //*****************************************************************************

# dev/verilog/work/lq_pfetch.v:38 (fixed configuration)
class LqPfetch < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lq_pfetch"
  end

  input :rv_lq_rv1_i0_vld
  input :rv_lq_rv1_i0_rte_lq
  input :rv_lq_rv1_i0_isLoad
  input :rv_lq_rv1_i0_ifar, width: 12
  input :rv_lq_rv1_i0_itag, width: 7
  input :rv_lq_rv1_i1_vld
  input :rv_lq_rv1_i1_rte_lq
  input :rv_lq_rv1_i1_isLoad
  input :rv_lq_rv1_i1_ifar, width: 12
  input :rv_lq_rv1_i1_itag, width: 7
  input :iu_lq_cp_flush
  input :ctl_pf_clear_queue
  input :odq_pf_report_tid
  input :odq_pf_report_itag, width: 7
  input :odq_pf_resolved
  input :dcc_pf_ex5_eff_addr, width: 60
  input :dcc_pf_ex5_req_val_4pf
  input :dcc_pf_ex5_act
  input :dcc_pf_ex5_loadmiss
  input :dcc_pf_ex5_thrd_id
  input :dcc_pf_ex5_itag, width: 7
  input :spr_pf_spr_dscr_lsd
  input :spr_pf_spr_dscr_snse
  input :spr_pf_spr_dscr_sse
  input :spr_pf_spr_dscr_dpfd, width: 3
  input :spr_pf_spr_pesr, width: 32
  output :pf_dec_req_addr, width: 58
  output :pf_dec_req_thrd
  output :pf_dec_req_val
  input :dec_pf_ack
  output :pf_empty
  input :pc_lq_inj_prefetcher_parity
  output :lq_pc_err_prefetcher_parity
  input :vdd
  input :gnd
  input :vcs
  input :clk
  input :rst
  input :sg_0
  input :func_sl_thold_0_b
  input :func_sl_force
  input :d_mode_dc
  input :delay_lclkr_dc
  input :clkoff_dc_b
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :scan_in
  output :scan_out
  input :abst_sl_thold_0
  input :ary_nsl_thold_0
  input :time_sl_thold_0
  input :repr_sl_thold_0
  input :g8t_clkoff_dc_b
  input :pc_lq_ccflush_dc
  input :an_ac_scan_dis_dc_b
  input :an_ac_scan_diag_dc
  input :g8t_d_mode_dc
  input :g8t_mpw1_dc_b, width: 5
  input :g8t_mpw2_dc_b
  input :g8t_delay_lclkr_dc, width: 5
  input :pc_xu_abist_g8t_wenb_q
  input :pc_xu_abist_g8t1p_renb_0_q
  input :pc_xu_abist_di_0_q, width: 4
  input :pc_xu_abist_g8t_bw_1_q
  input :pc_xu_abist_g8t_bw_0_q
  input :pc_xu_abist_waddr_0_q, width: 5
  input :pc_xu_abist_raddr_0_q, width: 5
  input :an_ac_lbist_ary_wrt_thru_dc
  input :pc_xu_abist_ena_dc
  input :pc_xu_abist_wl64_comp_ena_q
  input :pc_xu_abist_raw_dc_b
  input :pc_xu_abist_g8t_dcomp_q, width: 4
  input :abst_scan_in, width: 2
  input :time_scan_in
  input :repr_scan_in
  output :abst_scan_out, width: 2
  output :time_scan_out
  output :repr_scan_out
  input :bolt_sl_thold_0
  input :pc_bo_enable_2
  input :pc_xu_bo_reset
  input :pc_xu_bo_unload
  input :pc_xu_bo_repair
  input :pc_xu_bo_shdata
  input :pc_xu_bo_select, width: 2
  output :xu_pc_bo_fail, width: 2
  output :xu_pc_bo_diagout, width: 2

  wire :pfetch_dis_thrd
  wire :pf1_disable
  wire :ex6_pf_disable
  wire :pf_dscr_reg, width: 6
  wire :pf1_dscr, width: 6
  wire :rv_i0_vld_d
  wire :rv_i0_vld_q
  wire :rv_i0_rte_lq_q
  wire :rv_i0_isLoad_q
  wire :rv_i0_ifar_q, width: 12
  wire :rv_i0_itag_q, width: 7
  wire :rv_i1_vld_d
  wire :rv_i1_vld_q
  wire :rv_i1_rte_lq_q
  wire :rv_i1_isLoad_q
  wire :rv_i1_ifar_q, width: 12
  wire :rv_i1_itag_q, width: 7
  wire :cp_flush_q
  wire :cp_flush2_q
  wire :cp_flush3_q
  wire :cp_flush4_q
  wire :new_itag_i0_val
  wire :new_itag_i1_val
  wire :pf_iar_i0_wen, width: 16
  wire :pf_iar_val_for_i1, width: 16
  wire :pf_iar_i1_wen, width: 16
  wire :pf_iar_tbl_d, width: 192
  wire :pf_iar_tbl_q, width: 192
  wire :pf_itag_tbl_d, width: 112
  wire :pf_itag_tbl_q, width: 112
  wire :pf_tid_tbl_d, width: 16
  wire :pf_tid_tbl_q, width: 16
  wire :pf_iar_tbl_val_d, width: 16
  wire :pf_iar_tbl_val_q, width: 16
  wire :ex5_itag_match, width: 16
  wire :ex5_iar, width: 12
  wire :ex6_iar_q, width: 12
  wire :ex7_iar_q, width: 12
  wire :ex8_iar_q, width: 12
  wire :pf_iar_tbl_reset, width: 16
  wire :odq_resolved_q
  wire :odq_report_itag_q, width: 7
  wire :odq_report_tid_q
  wire :pfq_stride_d, width: 176
  wire :pfq_stride_q, width: 176
  wire :pfq_data_ea_d, width: 480
  wire :pfq_data_ea_q, width: 480
  wire :pfq_dup_flag_d, width: 8
  wire :pfq_dup_flag_q, width: 8
  wire :pfq_thrd_d, width: 8
  wire :pfq_thrd_q, width: 8
  wire :pfq_dscr_d, width: 24
  wire :pfq_dscr_q, width: 24
  wire :pfq_wen, width: 8
  wire :pfq_wrt_ptr_plus1, width: 3
  wire :pfq_wrt_ptr_d, width: 3
  wire :pfq_wrt_ptr_q, width: 3
  wire :pfq_rd_ptr_d, width: 3
  wire :pfq_rd_ptr_q, width: 3
  wire :pfq_full_d
  wire :pfq_full_q
  wire :pfq_wrt_val
  wire :pf3_stride_d, width: 22
  wire :pf3_stride_q, width: 22
  wire :pfq_rd_data_ea, width: 60
  wire :pfq_rd_dup_flag
  wire :pfq_rd_thrd
  wire :pfq_thrd_v
  wire :pfq_rd_dscr, width: 3
  wire :pf_rd_val
  wire :pf_idle
  wire :pf_gen
  wire :pf_send
  wire :pf_next
  wire :pf_done
  wire :pf_nxt_idle
  wire :pf_nxt_gen
  wire :pf_nxt_send
  wire :pf_nxt_next
  wire :pf_nxt_done
  wire :pf_nxt_state, width: 5
  wire :pf_state_q, width: 5
  wire :pf_count_d, width: 3
  wire :pf_count_q, width: 3
  wire :pf1_new_stride_d, width: 22
  wire :pf1_new_stride_q, width: 22
  wire :pf1_rpt_stride_q, width: 22
  wire :stride_match
  wire :generate_pfetch
  wire :nxt_state_cntrl, width: 3
  wire :burst_cnt_inc, width: 2
  wire :pf2_next_stride_d, width: 22
  wire :pf2_stride_q, width: 22
  wire :pf1_iar_d, width: 12
  wire :pf1_iar_q, width: 12
  wire :pf2_iar_q, width: 12
  wire :pf1_data_ea_d, width: 60
  wire :pf1_data_ea_q, width: 60
  wire :pf1_new_data_ea, width: 60
  wire :pf2_data_ea_d, width: 60
  wire :pf2_data_ea_q, width: 60
  wire :pf1_pf_state_d, width: 2
  wire :pf1_pf_state_q, width: 2
  wire :pf2_next_state_d, width: 2
  wire :pf1_update_state, width: 2
  wire :pf2_pf_state_q, width: 2
  wire :pf1_burst_cnt_d, width: 2
  wire :pf1_burst_cnt_q, width: 2
  wire :pf2_burst_cnt_d, width: 2
  wire :pf2_burst_cnt_q, width: 2
  wire :pf1_dup_flag_d
  wire :pf1_dup_flag_q
  wire :ex8_pf_hits_d, width: 3
  wire :ex8_pf_hits_q, width: 3
  wire :ex8_rpt_pe_d, width: 2
  wire :ex8_rpt_pe_q, width: 2
  wire :ex8_last_dat_addr_q, width: 22
  wire :ex8_stride_q, width: 22
  wire :ex8_pf_state_q, width: 2
  wire :ex8_burst_cnt_q, width: 2
  wire :ex8_dup_flag_q
  wire :pf1_hits_d, width: 3
  wire :pf1_hits_q, width: 3
  wire :pf1_rpt_pe_q, width: 2
  wire :pf2_hits_q, width: 3
  wire :pf2_rpt_pe_q, width: 2
  wire :pf1_thrd_d
  wire :pf1_thrd_q
  wire :pf2_thrd_q
  wire :pf3_thrd_d
  wire :pf3_thrd_q
  wire :pf2_gen_pfetch_q
  wire :pf2_valid
  wire :old_rpt_lru
  wire :new_rpt_lru
  wire :rpt_lru_d, width: 32
  wire :rpt_lru_q, width: 32
  wire :rpt_wen, width: 2
  wire :rpt_rd_act, width: 2
  wire :rpt_byp_val, width: 2
  wire :rpt_wrt_addr, width: 5
  wire :rpt_data_in, width: 70
  wire :rpt_rd_addr, width: 5
  wire :rpt_data_out, width: 140
  wire :rpt_byp_dat_d, width: 70
  wire :rpt_byp_dat_q, width: 70
  wire :rpt_byp_dat1_d, width: 70
  wire :rpt_byp_dat1_q, width: 70
  wire :byp_rpt_ary_d, width: 2
  wire :byp_rpt_ary_q, width: 2
  wire :byp1_rpt_ary_d, width: 2
  wire :byp1_rpt_ary_q, width: 2
  wire :ex7_rpt_entry0, width: 70
  wire :ex7_rpt_entry1, width: 70
  wire :entry0_hit
  wire :entry1_hit
  wire :ex7_rpt_entry_mux, width: 57
  wire :new_rpt_entry, width: 57
  wire :new_stride_prelim, width: 22
  wire :same_cline
  wire :pf1_stride_too_small_q
  wire :pf1_same_cline_q
  wire :stride_too_small
  wire :stride_lessthan_cline_pos
  wire :stride_lessthan_cline_neg
  wire :ex6_thrd_q
  wire :ex7_thrd_q
  wire :ex8_thrd_q
  wire :ex6_eff_addr_q, width: 60
  wire :ex7_eff_addr_q, width: 60
  wire :ex8_eff_addr_q, width: 60
  wire :ex6_req_val_4pf_q
  wire :ex7_req_val_4pf_d
  wire :ex7_req_val_4pf_q
  wire :ex8_req_val_4pf_q
  wire :pf1_req_val_4pf_q
  wire :pf2_req_val_4pf_d
  wire :pf2_req_val_4pf_q
  wire :ex5_valid_loadmiss
  wire :ex6_loadmiss_q
  wire :ex7_loadmiss_q
  wire :pf3_req_val_d
  wire :pf3_req_val_q
  wire :pf3_req_addr_d, width: 60
  wire :pf3_req_addr_q, width: 60
  wire :block_dup_pfetch
  wire :inj_pfetch_parity_q
  wire :ex7_rpt_entry0_pe
  wire :ex7_rpt_entry1_pe
  wire :ex8_pfetch_pe_d
  wire :ex8_pfetch_pe_q
  wire :ex7_rpt_entry0_par, width: 8
  wire :ex7_rpt_entry1_par, width: 8
  wire :pf_itag_tbl_act, width: 16
  wire :ex6_pf_act
  wire :ex7_pf_act
  wire :ex8_pf_act
  wire :pf1_act
  wire :pf2_act
  wire :pf3_act
  wire :byp_act
  wire :byp1_act
  wire :rpt_func_scan_in
  wire :rpt_func_scan_out
  wire :tiup
  wire :tidn
  wire :siv, width: 1880
  wire :sov, width: 1880
  wire :value1, width: 32
  wire :value2, width: 32
  wire :xhdl6_rpt_lru_gen_0_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_1_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_2_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_3_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_4_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_5_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_6_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_7_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_8_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_9_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_10_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_11_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_12_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_13_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_14_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_15_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_16_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_17_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_18_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_19_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_20_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_21_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_22_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_23_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_24_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_25_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_26_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_27_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_28_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_29_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_30_iDummy, width: 5
  wire :xhdl6_rpt_lru_gen_31_iDummy, width: 5
  wire :xhdl7_pfq_gen_0_iDummy, width: 3
  wire :xhdl7_pfq_gen_1_iDummy, width: 3
  wire :xhdl7_pfq_gen_2_iDummy, width: 3
  wire :xhdl7_pfq_gen_3_iDummy, width: 3
  wire :xhdl7_pfq_gen_4_iDummy, width: 3
  wire :xhdl7_pfq_gen_5_iDummy, width: 3
  wire :xhdl7_pfq_gen_6_iDummy, width: 3
  wire :xhdl7_pfq_gen_7_iDummy, width: 3
  wire :rv_i0_vld_latch_scin
  wire :rv_i0_vld_latch_scout
  wire :rv_i0_isLoad_latch_scin
  wire :rv_i0_isLoad_latch_scout
  wire :rv_i0_rte_lq_latch_scin
  wire :rv_i0_rte_lq_latch_scout
  wire :rv_i0_ifar_latch_scin, width: 12
  wire :rv_i0_ifar_latch_scout, width: 12
  wire :rv_i0_itag_latch_scin, width: 7
  wire :rv_i0_itag_latch_scout, width: 7
  wire :rv_i1_vld_latch_scin
  wire :rv_i1_vld_latch_scout
  wire :rv_i1_isLoad_latch_scin
  wire :rv_i1_isLoad_latch_scout
  wire :rv_i1_rte_lq_latch_scin
  wire :rv_i1_rte_lq_latch_scout
  wire :rv_i1_ifar_latch_scin, width: 12
  wire :rv_i1_ifar_latch_scout, width: 12
  wire :rv_i1_itag_latch_scin, width: 7
  wire :rv_i1_itag_latch_scout, width: 7
  wire :cp_flush_latch_scin
  wire :cp_flush_latch_scout
  wire :cp_flush2_latch_scin
  wire :cp_flush2_latch_scout
  wire :cp_flush3_latch_scin
  wire :cp_flush3_latch_scout
  wire :cp_flush4_latch_scin
  wire :cp_flush4_latch_scout
  wire :inj_pfetch_parity_latch_scin
  wire :inj_pfetch_parity_latch_scout
  wire :odq_resolved_latch_scin
  wire :odq_resolved_latch_scout
  wire :odq_report_itag_latch_scin, width: 7
  wire :odq_report_itag_latch_scout, width: 7
  wire :odq_report_tid_latch_scin
  wire :odq_report_tid_latch_scout
  wire :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_dout
  wire :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_act
  wire :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_scin, width: 12
  wire :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_din, width: 12
  wire :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_scout, width: 12
  wire :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_dout, width: 12
  wire :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_act
  wire :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_scin, width: 7
  wire :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_din, width: 7
  wire :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_scout, width: 7
  wire :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_dout, width: 7
  wire :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_act
  wire :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_scin
  wire :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_din
  wire :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_scout
  wire :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_dout
  wire :latch_pf_iar_tbl_val_scin, width: 16
  wire :latch_pf_iar_tbl_val_scout, width: 16
  wire :ex6_iar_latch_scin, width: 12
  wire :ex6_iar_latch_scout, width: 12
  wire :ex7_iar_latch_scin, width: 12
  wire :ex7_iar_latch_scout, width: 12
  wire :ex8_iar_latch_scin, width: 12
  wire :ex8_iar_latch_scout, width: 12
  wire :ex6_thrd_latch_scin
  wire :ex6_thrd_latch_scout
  wire :ex7_thrd_latch_scin
  wire :ex7_thrd_latch_scout
  wire :ex8_thrd_latch_scin
  wire :ex8_thrd_latch_scout
  wire :ex6_eff_addr_latch_scin, width: 60
  wire :ex6_eff_addr_latch_scout, width: 60
  wire :ex7_eff_addr_latch_scin, width: 60
  wire :ex7_eff_addr_latch_scout, width: 60
  wire :ex8_eff_addr_latch_scin, width: 60
  wire :ex8_eff_addr_latch_scout, width: 60
  wire :ex6_req_val_4pf_latch_scin
  wire :ex6_req_val_4pf_latch_scout
  wire :ex7_req_val_4pf_latch_scin
  wire :ex7_req_val_4pf_latch_scout
  wire :ex8_req_val_4pf_latch_scin
  wire :ex8_req_val_4pf_latch_scout
  wire :pf1_req_val_4pf_latch_scin
  wire :pf1_req_val_4pf_latch_scout
  wire :pf2_req_val_4pf_latch_scin
  wire :pf2_req_val_4pf_latch_scout
  wire :ex6_loadmiss_latch_scin
  wire :ex6_loadmiss_latch_scout
  wire :ex7_loadmiss_latch_scin
  wire :ex7_loadmiss_latch_scout
  wire :rpt_abst_scan_out, width: 2
  wire :rpt_bo_pc_failout, width: 2
  wire :rpt_bo_pc_diagloop, width: 2
  wire :rpt_data_out_2, width: 140
  wire :byp_rpt_ary_latch_scin, width: 2
  wire :byp_rpt_ary_latch_scout, width: 2
  wire :byp1_rpt_ary_latch_scin, width: 2
  wire :byp1_rpt_ary_latch_scout, width: 2
  wire :rpt_byp_dat_latch_scin, width: 70
  wire :rpt_byp_dat_latch_scout, width: 70
  wire :rpt_byp_dat1_latch_scin, width: 70
  wire :rpt_byp_dat1_latch_scout, width: 70
  wire :ex8_last_dat_addr_latch_scin, width: 22
  wire :ex8_last_dat_addr_latch_din, width: 22
  wire :ex8_last_dat_addr_latch_scout, width: 22
  wire :ex8_stride_latch_scin, width: 22
  wire :ex8_stride_latch_din, width: 22
  wire :ex8_stride_latch_scout, width: 22
  wire :ex8_pf_state_latch_scin, width: 2
  wire :ex8_pf_state_latch_din, width: 2
  wire :ex8_pf_state_latch_scout, width: 2
  wire :ex8_burst_cnt_latch_scin, width: 2
  wire :ex8_burst_cnt_latch_din, width: 2
  wire :ex8_burst_cnt_latch_scout, width: 2
  wire :ex8_dup_flag_latch_scin
  wire :ex8_dup_flag_latch_din
  wire :ex8_dup_flag_latch_scout
  wire :ex8_pf_hits_latch_scin, width: 3
  wire :ex8_pf_hits_latch_scout, width: 3
  wire :ex8_rpt_pe_latch_scin, width: 2
  wire :ex8_rpt_pe_latch_scout, width: 2
  wire :ex8_pfetch_pe_latch_scin
  wire :ex8_pfetch_pe_latch_scout
  wire :latch_pf1_new_stride_scin, width: 22
  wire :latch_pf1_new_stride_scout, width: 22
  wire :latch_pf1_rpt_stride_scin, width: 22
  wire :latch_pf1_rpt_stride_scout, width: 22
  wire :latch_pf1_data_ea_scin, width: 60
  wire :latch_pf1_data_ea_scout, width: 60
  wire :latch_pf1_iar_scin, width: 12
  wire :latch_pf1_iar_scout, width: 12
  wire :latch_pf1_pf_state_scin, width: 2
  wire :latch_pf1_pf_state_scout, width: 2
  wire :latch_pf1_burst_cnt_scin, width: 2
  wire :latch_pf1_burst_cnt_scout, width: 2
  wire :latch_pf1_dup_flag_scin
  wire :latch_pf1_dup_flag_scout
  wire :latch_pf1_hits_scin, width: 3
  wire :latch_pf1_hits_scout, width: 3
  wire :pf1_rpt_pe_latch_scin, width: 2
  wire :pf1_rpt_pe_latch_scout, width: 2
  wire :latch_pf1_thrd_scin
  wire :latch_pf1_thrd_scout
  wire :latch_pf1_same_cline_scin
  wire :latch_pf1_same_cline_scout
  wire :latch_pf1_stride_too_small_scin
  wire :latch_pf1_stride_too_small_scout
  wire :latch_pf2_gen_pfetch_scin
  wire :latch_pf2_gen_pfetch_scout
  wire :latch_pf2_rpt_stride_scin, width: 22
  wire :latch_pf2_rpt_stride_scout, width: 22
  wire :latch_pf2_data_ea_scin, width: 60
  wire :latch_pf2_data_ea_scout, width: 60
  wire :latch_pf2_iar_scin, width: 12
  wire :latch_pf2_iar_scout, width: 12
  wire :latch_pf2_pf_state_scin, width: 2
  wire :latch_pf2_pf_state_scout, width: 2
  wire :latch_pf2_burst_cnt_scin, width: 2
  wire :latch_pf2_burst_cnt_scout, width: 2
  wire :latch_pf2_hits_scin, width: 3
  wire :latch_pf2_hits_scout, width: 3
  wire :pf2_rpt_pe_latch_scin, width: 2
  wire :pf2_rpt_pe_latch_scout, width: 2
  wire :latch_pf2_thrd_scin
  wire :latch_pf2_thrd_scout
  wire :latch_rpt_lru_scin, width: 32
  wire :latch_rpt_lru_scout, width: 32
  wire :xhdl7_pfq_gen_0_pfq_stride_latch_scin, width: 22
  wire :xhdl7_pfq_gen_0_pfq_stride_latch_din, width: 22
  wire :xhdl7_pfq_gen_0_pfq_stride_latch_scout, width: 22
  wire :xhdl7_pfq_gen_0_pfq_stride_latch_dout, width: 22
  wire :xhdl7_pfq_gen_0_pfq_data_ea_latch_scin, width: 60
  wire :xhdl7_pfq_gen_0_pfq_data_ea_latch_din, width: 60
  wire :xhdl7_pfq_gen_0_pfq_data_ea_latch_scout, width: 60
  wire :xhdl7_pfq_gen_0_pfq_data_ea_latch_dout, width: 60
  wire :xhdl7_pfq_gen_0_pfq_thrd_latch_scin
  wire :xhdl7_pfq_gen_0_pfq_thrd_latch_din
  wire :xhdl7_pfq_gen_0_pfq_thrd_latch_scout
  wire :xhdl7_pfq_gen_0_pfq_thrd_latch_dout
  wire :xhdl7_pfq_gen_0_pfq_dscr_latch_scin, width: 3
  wire :xhdl7_pfq_gen_0_pfq_dscr_latch_din, width: 3
  wire :xhdl7_pfq_gen_0_pfq_dscr_latch_scout, width: 3
  wire :xhdl7_pfq_gen_0_pfq_dscr_latch_dout, width: 3
  wire :xhdl7_pfq_gen_1_pfq_stride_latch_scin, width: 22
  wire :xhdl7_pfq_gen_1_pfq_stride_latch_din, width: 22
  wire :xhdl7_pfq_gen_1_pfq_stride_latch_scout, width: 22
  wire :xhdl7_pfq_gen_1_pfq_stride_latch_dout, width: 22
  wire :xhdl7_pfq_gen_1_pfq_data_ea_latch_scin, width: 60
  wire :xhdl7_pfq_gen_1_pfq_data_ea_latch_din, width: 60
  wire :xhdl7_pfq_gen_1_pfq_data_ea_latch_scout, width: 60
  wire :xhdl7_pfq_gen_1_pfq_data_ea_latch_dout, width: 60
  wire :xhdl7_pfq_gen_1_pfq_thrd_latch_scin
  wire :xhdl7_pfq_gen_1_pfq_thrd_latch_din
  wire :xhdl7_pfq_gen_1_pfq_thrd_latch_scout
  wire :xhdl7_pfq_gen_1_pfq_thrd_latch_dout
  wire :xhdl7_pfq_gen_1_pfq_dscr_latch_scin, width: 3
  wire :xhdl7_pfq_gen_1_pfq_dscr_latch_din, width: 3
  wire :xhdl7_pfq_gen_1_pfq_dscr_latch_scout, width: 3
  wire :xhdl7_pfq_gen_1_pfq_dscr_latch_dout, width: 3
  wire :xhdl7_pfq_gen_2_pfq_stride_latch_scin, width: 22
  wire :xhdl7_pfq_gen_2_pfq_stride_latch_din, width: 22
  wire :xhdl7_pfq_gen_2_pfq_stride_latch_scout, width: 22
  wire :xhdl7_pfq_gen_2_pfq_stride_latch_dout, width: 22
  wire :xhdl7_pfq_gen_2_pfq_data_ea_latch_scin, width: 60
  wire :xhdl7_pfq_gen_2_pfq_data_ea_latch_din, width: 60
  wire :xhdl7_pfq_gen_2_pfq_data_ea_latch_scout, width: 60
  wire :xhdl7_pfq_gen_2_pfq_data_ea_latch_dout, width: 60
  wire :xhdl7_pfq_gen_2_pfq_thrd_latch_scin
  wire :xhdl7_pfq_gen_2_pfq_thrd_latch_din
  wire :xhdl7_pfq_gen_2_pfq_thrd_latch_scout
  wire :xhdl7_pfq_gen_2_pfq_thrd_latch_dout
  wire :xhdl7_pfq_gen_2_pfq_dscr_latch_scin, width: 3
  wire :xhdl7_pfq_gen_2_pfq_dscr_latch_din, width: 3
  wire :xhdl7_pfq_gen_2_pfq_dscr_latch_scout, width: 3
  wire :xhdl7_pfq_gen_2_pfq_dscr_latch_dout, width: 3
  wire :xhdl7_pfq_gen_3_pfq_stride_latch_scin, width: 22
  wire :xhdl7_pfq_gen_3_pfq_stride_latch_din, width: 22
  wire :xhdl7_pfq_gen_3_pfq_stride_latch_scout, width: 22
  wire :xhdl7_pfq_gen_3_pfq_stride_latch_dout, width: 22
  wire :xhdl7_pfq_gen_3_pfq_data_ea_latch_scin, width: 60
  wire :xhdl7_pfq_gen_3_pfq_data_ea_latch_din, width: 60
  wire :xhdl7_pfq_gen_3_pfq_data_ea_latch_scout, width: 60
  wire :xhdl7_pfq_gen_3_pfq_data_ea_latch_dout, width: 60
  wire :xhdl7_pfq_gen_3_pfq_thrd_latch_scin
  wire :xhdl7_pfq_gen_3_pfq_thrd_latch_din
  wire :xhdl7_pfq_gen_3_pfq_thrd_latch_scout
  wire :xhdl7_pfq_gen_3_pfq_thrd_latch_dout
  wire :xhdl7_pfq_gen_3_pfq_dscr_latch_scin, width: 3
  wire :xhdl7_pfq_gen_3_pfq_dscr_latch_din, width: 3
  wire :xhdl7_pfq_gen_3_pfq_dscr_latch_scout, width: 3
  wire :xhdl7_pfq_gen_3_pfq_dscr_latch_dout, width: 3
  wire :xhdl7_pfq_gen_4_pfq_stride_latch_scin, width: 22
  wire :xhdl7_pfq_gen_4_pfq_stride_latch_din, width: 22
  wire :xhdl7_pfq_gen_4_pfq_stride_latch_scout, width: 22
  wire :xhdl7_pfq_gen_4_pfq_stride_latch_dout, width: 22
  wire :xhdl7_pfq_gen_4_pfq_data_ea_latch_scin, width: 60
  wire :xhdl7_pfq_gen_4_pfq_data_ea_latch_din, width: 60
  wire :xhdl7_pfq_gen_4_pfq_data_ea_latch_scout, width: 60
  wire :xhdl7_pfq_gen_4_pfq_data_ea_latch_dout, width: 60
  wire :xhdl7_pfq_gen_4_pfq_thrd_latch_scin
  wire :xhdl7_pfq_gen_4_pfq_thrd_latch_din
  wire :xhdl7_pfq_gen_4_pfq_thrd_latch_scout
  wire :xhdl7_pfq_gen_4_pfq_thrd_latch_dout
  wire :xhdl7_pfq_gen_4_pfq_dscr_latch_scin, width: 3
  wire :xhdl7_pfq_gen_4_pfq_dscr_latch_din, width: 3
  wire :xhdl7_pfq_gen_4_pfq_dscr_latch_scout, width: 3
  wire :xhdl7_pfq_gen_4_pfq_dscr_latch_dout, width: 3
  wire :xhdl7_pfq_gen_5_pfq_stride_latch_scin, width: 22
  wire :xhdl7_pfq_gen_5_pfq_stride_latch_din, width: 22
  wire :xhdl7_pfq_gen_5_pfq_stride_latch_scout, width: 22
  wire :xhdl7_pfq_gen_5_pfq_stride_latch_dout, width: 22
  wire :xhdl7_pfq_gen_5_pfq_data_ea_latch_scin, width: 60
  wire :xhdl7_pfq_gen_5_pfq_data_ea_latch_din, width: 60
  wire :xhdl7_pfq_gen_5_pfq_data_ea_latch_scout, width: 60
  wire :xhdl7_pfq_gen_5_pfq_data_ea_latch_dout, width: 60
  wire :xhdl7_pfq_gen_5_pfq_thrd_latch_scin
  wire :xhdl7_pfq_gen_5_pfq_thrd_latch_din
  wire :xhdl7_pfq_gen_5_pfq_thrd_latch_scout
  wire :xhdl7_pfq_gen_5_pfq_thrd_latch_dout
  wire :xhdl7_pfq_gen_5_pfq_dscr_latch_scin, width: 3
  wire :xhdl7_pfq_gen_5_pfq_dscr_latch_din, width: 3
  wire :xhdl7_pfq_gen_5_pfq_dscr_latch_scout, width: 3
  wire :xhdl7_pfq_gen_5_pfq_dscr_latch_dout, width: 3
  wire :xhdl7_pfq_gen_6_pfq_stride_latch_scin, width: 22
  wire :xhdl7_pfq_gen_6_pfq_stride_latch_din, width: 22
  wire :xhdl7_pfq_gen_6_pfq_stride_latch_scout, width: 22
  wire :xhdl7_pfq_gen_6_pfq_stride_latch_dout, width: 22
  wire :xhdl7_pfq_gen_6_pfq_data_ea_latch_scin, width: 60
  wire :xhdl7_pfq_gen_6_pfq_data_ea_latch_din, width: 60
  wire :xhdl7_pfq_gen_6_pfq_data_ea_latch_scout, width: 60
  wire :xhdl7_pfq_gen_6_pfq_data_ea_latch_dout, width: 60
  wire :xhdl7_pfq_gen_6_pfq_thrd_latch_scin
  wire :xhdl7_pfq_gen_6_pfq_thrd_latch_din
  wire :xhdl7_pfq_gen_6_pfq_thrd_latch_scout
  wire :xhdl7_pfq_gen_6_pfq_thrd_latch_dout
  wire :xhdl7_pfq_gen_6_pfq_dscr_latch_scin, width: 3
  wire :xhdl7_pfq_gen_6_pfq_dscr_latch_din, width: 3
  wire :xhdl7_pfq_gen_6_pfq_dscr_latch_scout, width: 3
  wire :xhdl7_pfq_gen_6_pfq_dscr_latch_dout, width: 3
  wire :xhdl7_pfq_gen_7_pfq_stride_latch_scin, width: 22
  wire :xhdl7_pfq_gen_7_pfq_stride_latch_din, width: 22
  wire :xhdl7_pfq_gen_7_pfq_stride_latch_scout, width: 22
  wire :xhdl7_pfq_gen_7_pfq_stride_latch_dout, width: 22
  wire :xhdl7_pfq_gen_7_pfq_data_ea_latch_scin, width: 60
  wire :xhdl7_pfq_gen_7_pfq_data_ea_latch_din, width: 60
  wire :xhdl7_pfq_gen_7_pfq_data_ea_latch_scout, width: 60
  wire :xhdl7_pfq_gen_7_pfq_data_ea_latch_dout, width: 60
  wire :xhdl7_pfq_gen_7_pfq_thrd_latch_scin
  wire :xhdl7_pfq_gen_7_pfq_thrd_latch_din
  wire :xhdl7_pfq_gen_7_pfq_thrd_latch_scout
  wire :xhdl7_pfq_gen_7_pfq_thrd_latch_dout
  wire :xhdl7_pfq_gen_7_pfq_dscr_latch_scin, width: 3
  wire :xhdl7_pfq_gen_7_pfq_dscr_latch_din, width: 3
  wire :xhdl7_pfq_gen_7_pfq_dscr_latch_scout, width: 3
  wire :xhdl7_pfq_gen_7_pfq_dscr_latch_dout, width: 3
  wire :latch_pfq_dup_flag_scin, width: 8
  wire :latch_pfq_dup_flag_scout, width: 8
  wire :pfq_full_latch_scin
  wire :pfq_full_latch_scout
  wire :pfq_wrt_ptr_latch_scin, width: 3
  wire :pfq_wrt_ptr_latch_scout, width: 3
  wire :latch_pf_state_scin, width: 5
  wire :latch_pf_state_scout, width: 5
  wire :latch_pf_count_scin, width: 3
  wire :latch_pf_count_scout, width: 3
  wire :pfq_rd_ptr_latch_scin, width: 3
  wire :pfq_rd_ptr_latch_scout, width: 3
  wire :pf3_stride_latch_scin, width: 22
  wire :pf3_stride_latch_scout, width: 22
  wire :latch_pf3_req_addr_scin, width: 60
  wire :latch_pf3_req_addr_scout, width: 60
  wire :latch_pf3_req_val_scin
  wire :latch_pf3_req_val_scout
  wire :latch_pf3_thrd_scin
  wire :latch_pf3_thrd_scout
  wire :pf_iar_i0_wen_0_0
  wire :pf_iar_i0_wen_1_1
  wire :pf_iar_i0_wen_2_2
  wire :pf_iar_i0_wen_3_3
  wire :pf_iar_i0_wen_4_4
  wire :pf_iar_i0_wen_5_5
  wire :pf_iar_i0_wen_6_6
  wire :pf_iar_i0_wen_7_7
  wire :pf_iar_i0_wen_8_8
  wire :pf_iar_i0_wen_9_9
  wire :pf_iar_i0_wen_10_10
  wire :pf_iar_i0_wen_11_11
  wire :pf_iar_i0_wen_12_12
  wire :pf_iar_i0_wen_13_13
  wire :pf_iar_i0_wen_14_14
  wire :pf_iar_i0_wen_15_15
  wire :pf_iar_i1_wen_0_0
  wire :pf_iar_i1_wen_1_1
  wire :pf_iar_i1_wen_2_2
  wire :pf_iar_i1_wen_3_3
  wire :pf_iar_i1_wen_4_4
  wire :pf_iar_i1_wen_5_5
  wire :pf_iar_i1_wen_6_6
  wire :pf_iar_i1_wen_7_7
  wire :pf_iar_i1_wen_8_8
  wire :pf_iar_i1_wen_9_9
  wire :pf_iar_i1_wen_10_10
  wire :pf_iar_i1_wen_11_11
  wire :pf_iar_i1_wen_12_12
  wire :pf_iar_i1_wen_13_13
  wire :pf_iar_i1_wen_14_14
  wire :pf_iar_i1_wen_15_15
  wire :pf_iar_tbl_reset_0_0
  wire :pf_iar_tbl_reset_1_1
  wire :pf_iar_tbl_reset_2_2
  wire :pf_iar_tbl_reset_3_3
  wire :pf_iar_tbl_reset_4_4
  wire :pf_iar_tbl_reset_5_5
  wire :pf_iar_tbl_reset_6_6
  wire :pf_iar_tbl_reset_7_7
  wire :pf_iar_tbl_reset_8_8
  wire :pf_iar_tbl_reset_9_9
  wire :pf_iar_tbl_reset_10_10
  wire :pf_iar_tbl_reset_11_11
  wire :pf_iar_tbl_reset_12_12
  wire :pf_iar_tbl_reset_13_13
  wire :pf_iar_tbl_reset_14_14
  wire :pf_iar_tbl_reset_15_15
  wire :pf_itag_tbl_act_0_0
  wire :pf_itag_tbl_act_1_1
  wire :pf_itag_tbl_act_2_2
  wire :pf_itag_tbl_act_3_3
  wire :pf_itag_tbl_act_4_4
  wire :pf_itag_tbl_act_5_5
  wire :pf_itag_tbl_act_6_6
  wire :pf_itag_tbl_act_7_7
  wire :pf_itag_tbl_act_8_8
  wire :pf_itag_tbl_act_9_9
  wire :pf_itag_tbl_act_10_10
  wire :pf_itag_tbl_act_11_11
  wire :pf_itag_tbl_act_12_12
  wire :pf_itag_tbl_act_13_13
  wire :pf_itag_tbl_act_14_14
  wire :pf_itag_tbl_act_15_15
  wire :pf_iar_tbl_d_11_0, width: 12
  wire :pf_iar_tbl_d_23_12, width: 12
  wire :pf_iar_tbl_d_35_24, width: 12
  wire :pf_iar_tbl_d_47_36, width: 12
  wire :pf_iar_tbl_d_59_48, width: 12
  wire :pf_iar_tbl_d_71_60, width: 12
  wire :pf_iar_tbl_d_83_72, width: 12
  wire :pf_iar_tbl_d_95_84, width: 12
  wire :pf_iar_tbl_d_107_96, width: 12
  wire :pf_iar_tbl_d_119_108, width: 12
  wire :pf_iar_tbl_d_131_120, width: 12
  wire :pf_iar_tbl_d_143_132, width: 12
  wire :pf_iar_tbl_d_155_144, width: 12
  wire :pf_iar_tbl_d_167_156, width: 12
  wire :pf_iar_tbl_d_179_168, width: 12
  wire :pf_iar_tbl_d_191_180, width: 12
  wire :pf_itag_tbl_d_6_0, width: 7
  wire :pf_itag_tbl_d_13_7, width: 7
  wire :pf_itag_tbl_d_20_14, width: 7
  wire :pf_itag_tbl_d_27_21, width: 7
  wire :pf_itag_tbl_d_34_28, width: 7
  wire :pf_itag_tbl_d_41_35, width: 7
  wire :pf_itag_tbl_d_48_42, width: 7
  wire :pf_itag_tbl_d_55_49, width: 7
  wire :pf_itag_tbl_d_62_56, width: 7
  wire :pf_itag_tbl_d_69_63, width: 7
  wire :pf_itag_tbl_d_76_70, width: 7
  wire :pf_itag_tbl_d_83_77, width: 7
  wire :pf_itag_tbl_d_90_84, width: 7
  wire :pf_itag_tbl_d_97_91, width: 7
  wire :pf_itag_tbl_d_104_98, width: 7
  wire :pf_itag_tbl_d_111_105, width: 7
  wire :pf_tid_tbl_d_0_0
  wire :pf_tid_tbl_d_1_1
  wire :pf_tid_tbl_d_2_2
  wire :pf_tid_tbl_d_3_3
  wire :pf_tid_tbl_d_4_4
  wire :pf_tid_tbl_d_5_5
  wire :pf_tid_tbl_d_6_6
  wire :pf_tid_tbl_d_7_7
  wire :pf_tid_tbl_d_8_8
  wire :pf_tid_tbl_d_9_9
  wire :pf_tid_tbl_d_10_10
  wire :pf_tid_tbl_d_11_11
  wire :pf_tid_tbl_d_12_12
  wire :pf_tid_tbl_d_13_13
  wire :pf_tid_tbl_d_14_14
  wire :pf_tid_tbl_d_15_15
  wire :pf_iar_tbl_val_d_0_0
  wire :pf_iar_tbl_val_d_1_1
  wire :pf_iar_tbl_val_d_2_2
  wire :pf_iar_tbl_val_d_3_3
  wire :pf_iar_tbl_val_d_4_4
  wire :pf_iar_tbl_val_d_5_5
  wire :pf_iar_tbl_val_d_6_6
  wire :pf_iar_tbl_val_d_7_7
  wire :pf_iar_tbl_val_d_8_8
  wire :pf_iar_tbl_val_d_9_9
  wire :pf_iar_tbl_val_d_10_10
  wire :pf_iar_tbl_val_d_11_11
  wire :pf_iar_tbl_val_d_12_12
  wire :pf_iar_tbl_val_d_13_13
  wire :pf_iar_tbl_val_d_14_14
  wire :pf_iar_tbl_val_d_15_15
  wire :ex5_itag_match_0_0
  wire :ex5_itag_match_1_1
  wire :ex5_itag_match_2_2
  wire :ex5_itag_match_3_3
  wire :ex5_itag_match_4_4
  wire :ex5_itag_match_5_5
  wire :ex5_itag_match_6_6
  wire :ex5_itag_match_7_7
  wire :ex5_itag_match_8_8
  wire :ex5_itag_match_9_9
  wire :ex5_itag_match_10_10
  wire :ex5_itag_match_11_11
  wire :ex5_itag_match_12_12
  wire :ex5_itag_match_13_13
  wire :ex5_itag_match_14_14
  wire :ex5_itag_match_15_15
  wire :rpt_byp_val_0_0
  wire :rpt_byp_val_1_1
  wire :rpt_rd_act_0_0
  wire :rpt_rd_act_1_1
  wire :ex7_rpt_entry0_par_0_0
  wire :ex7_rpt_entry0_par_1_1
  wire :ex7_rpt_entry0_par_2_2
  wire :ex7_rpt_entry0_par_3_3
  wire :ex7_rpt_entry0_par_4_4
  wire :ex7_rpt_entry0_par_5_5
  wire :ex7_rpt_entry0_par_6_6
  wire :ex7_rpt_entry0_par_7_7
  wire :ex7_rpt_entry1_par_0_0
  wire :ex7_rpt_entry1_par_1_1
  wire :ex7_rpt_entry1_par_2_2
  wire :ex7_rpt_entry1_par_3_3
  wire :ex7_rpt_entry1_par_4_4
  wire :ex7_rpt_entry1_par_5_5
  wire :ex7_rpt_entry1_par_6_6
  wire :ex7_rpt_entry1_par_7_7
  wire :new_rpt_entry_11_5, width: 7
  wire :new_rpt_entry_55_34, width: 22
  wire :rpt_data_in_4_4
  wire :rpt_data_in_5_5
  wire :rpt_data_in_6_6
  wire :rpt_data_in_7_7
  wire :rpt_data_in_8_8
  wire :rpt_data_in_9_9
  wire :rpt_data_in_10_10
  wire :rpt_data_in_11_11
  wire :rpt_data_in_24_18, width: 7
  wire :rpt_data_in_68_47, width: 22
  wire :rpt_data_in_69_69
  wire :rpt_lru_d_0_0
  wire :rpt_lru_d_1_1
  wire :rpt_lru_d_2_2
  wire :rpt_lru_d_3_3
  wire :rpt_lru_d_4_4
  wire :rpt_lru_d_5_5
  wire :rpt_lru_d_6_6
  wire :rpt_lru_d_7_7
  wire :rpt_lru_d_8_8
  wire :rpt_lru_d_9_9
  wire :rpt_lru_d_10_10
  wire :rpt_lru_d_11_11
  wire :rpt_lru_d_12_12
  wire :rpt_lru_d_13_13
  wire :rpt_lru_d_14_14
  wire :rpt_lru_d_15_15
  wire :rpt_lru_d_16_16
  wire :rpt_lru_d_17_17
  wire :rpt_lru_d_18_18
  wire :rpt_lru_d_19_19
  wire :rpt_lru_d_20_20
  wire :rpt_lru_d_21_21
  wire :rpt_lru_d_22_22
  wire :rpt_lru_d_23_23
  wire :rpt_lru_d_24_24
  wire :rpt_lru_d_25_25
  wire :rpt_lru_d_26_26
  wire :rpt_lru_d_27_27
  wire :rpt_lru_d_28_28
  wire :rpt_lru_d_29_29
  wire :rpt_lru_d_30_30
  wire :rpt_lru_d_31_31
  wire :pfq_wen_0_0
  wire :pfq_wen_1_1
  wire :pfq_wen_2_2
  wire :pfq_wen_3_3
  wire :pfq_wen_4_4
  wire :pfq_wen_5_5
  wire :pfq_wen_6_6
  wire :pfq_wen_7_7
  wire :pfq_stride_d_21_0, width: 22
  wire :pfq_stride_d_43_22, width: 22
  wire :pfq_stride_d_65_44, width: 22
  wire :pfq_stride_d_87_66, width: 22
  wire :pfq_stride_d_109_88, width: 22
  wire :pfq_stride_d_131_110, width: 22
  wire :pfq_stride_d_153_132, width: 22
  wire :pfq_stride_d_175_154, width: 22
  wire :pfq_data_ea_d_59_0, width: 60
  wire :pfq_data_ea_d_119_60, width: 60
  wire :pfq_data_ea_d_179_120, width: 60
  wire :pfq_data_ea_d_239_180, width: 60
  wire :pfq_data_ea_d_299_240, width: 60
  wire :pfq_data_ea_d_359_300, width: 60
  wire :pfq_data_ea_d_419_360, width: 60
  wire :pfq_data_ea_d_479_420, width: 60
  wire :pfq_dup_flag_d_0_0
  wire :pfq_dup_flag_d_1_1
  wire :pfq_dup_flag_d_2_2
  wire :pfq_dup_flag_d_3_3
  wire :pfq_dup_flag_d_4_4
  wire :pfq_dup_flag_d_5_5
  wire :pfq_dup_flag_d_6_6
  wire :pfq_dup_flag_d_7_7
  wire :pfq_thrd_d_0_0
  wire :pfq_thrd_d_1_1
  wire :pfq_thrd_d_2_2
  wire :pfq_thrd_d_3_3
  wire :pfq_thrd_d_4_4
  wire :pfq_thrd_d_5_5
  wire :pfq_thrd_d_6_6
  wire :pfq_thrd_d_7_7
  wire :pfq_dscr_d_2_0, width: 3
  wire :pfq_dscr_d_5_3, width: 3
  wire :pfq_dscr_d_8_6, width: 3
  wire :pfq_dscr_d_11_9, width: 3
  wire :pfq_dscr_d_14_12, width: 3
  wire :pfq_dscr_d_17_15, width: 3
  wire :pfq_dscr_d_20_18, width: 3
  wire :pfq_dscr_d_23_21, width: 3
  wire :pf_nxt_state_0_0
  wire :pf_nxt_state_1_1
  wire :pf_nxt_state_2_2
  wire :pf_nxt_state_3_3
  wire :pf_nxt_state_4_4

  instance :rv_i0_vld_latch, TriRlmregP29
  port :vdd => [:rv_i0_vld_latch, :vd]
  port :gnd => [:rv_i0_vld_latch, :gd]
  port :clk => [:rv_i0_vld_latch, :clk]
  port :rst => [:rv_i0_vld_latch, :rst]
  port :tiup => [:rv_i0_vld_latch, :act]
  port :func_sl_force => [:rv_i0_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i0_vld_latch, :thold_b]
  port :d_mode_dc => [:rv_i0_vld_latch, :d_mode]
  port :sg_0 => [:rv_i0_vld_latch, :sg]
  port :delay_lclkr_dc => [:rv_i0_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i0_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i0_vld_latch, :mpw2_b]
  port :rv_i0_vld_latch_scin => [:rv_i0_vld_latch, :scin]
  port :rv_i0_vld_d => [:rv_i0_vld_latch, :din]
  port [:rv_i0_vld_latch, :scout] => :rv_i0_vld_latch_scout
  port [:rv_i0_vld_latch, :dout] => :rv_i0_vld_q

  instance :rv_i0_isLoad_latch, TriRlmregP29
  port :vdd => [:rv_i0_isLoad_latch, :vd]
  port :gnd => [:rv_i0_isLoad_latch, :gd]
  port :clk => [:rv_i0_isLoad_latch, :clk]
  port :rst => [:rv_i0_isLoad_latch, :rst]
  port :tiup => [:rv_i0_isLoad_latch, :act]
  port :func_sl_force => [:rv_i0_isLoad_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i0_isLoad_latch, :thold_b]
  port :d_mode_dc => [:rv_i0_isLoad_latch, :d_mode]
  port :sg_0 => [:rv_i0_isLoad_latch, :sg]
  port :delay_lclkr_dc => [:rv_i0_isLoad_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i0_isLoad_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i0_isLoad_latch, :mpw2_b]
  port :rv_i0_isLoad_latch_scin => [:rv_i0_isLoad_latch, :scin]
  port :rv_lq_rv1_i0_isLoad => [:rv_i0_isLoad_latch, :din]
  port [:rv_i0_isLoad_latch, :scout] => :rv_i0_isLoad_latch_scout
  port [:rv_i0_isLoad_latch, :dout] => :rv_i0_isLoad_q

  instance :rv_i0_rte_lq_latch, TriRlmregP29
  port :vdd => [:rv_i0_rte_lq_latch, :vd]
  port :gnd => [:rv_i0_rte_lq_latch, :gd]
  port :clk => [:rv_i0_rte_lq_latch, :clk]
  port :rst => [:rv_i0_rte_lq_latch, :rst]
  port :tiup => [:rv_i0_rte_lq_latch, :act]
  port :func_sl_force => [:rv_i0_rte_lq_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i0_rte_lq_latch, :thold_b]
  port :d_mode_dc => [:rv_i0_rte_lq_latch, :d_mode]
  port :sg_0 => [:rv_i0_rte_lq_latch, :sg]
  port :delay_lclkr_dc => [:rv_i0_rte_lq_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i0_rte_lq_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i0_rte_lq_latch, :mpw2_b]
  port :rv_i0_rte_lq_latch_scin => [:rv_i0_rte_lq_latch, :scin]
  port :rv_lq_rv1_i0_rte_lq => [:rv_i0_rte_lq_latch, :din]
  port [:rv_i0_rte_lq_latch, :scout] => :rv_i0_rte_lq_latch_scout
  port [:rv_i0_rte_lq_latch, :dout] => :rv_i0_rte_lq_q

  instance :rv_i0_ifar_latch, TriRlmregP32
  port :vdd => [:rv_i0_ifar_latch, :vd]
  port :gnd => [:rv_i0_ifar_latch, :gd]
  port :clk => [:rv_i0_ifar_latch, :clk]
  port :rst => [:rv_i0_ifar_latch, :rst]
  port :tiup => [:rv_i0_ifar_latch, :act]
  port :func_sl_force => [:rv_i0_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i0_ifar_latch, :thold_b]
  port :d_mode_dc => [:rv_i0_ifar_latch, :d_mode]
  port :sg_0 => [:rv_i0_ifar_latch, :sg]
  port :delay_lclkr_dc => [:rv_i0_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i0_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i0_ifar_latch, :mpw2_b]
  port :rv_i0_ifar_latch_scin => [:rv_i0_ifar_latch, :scin]
  port :rv_lq_rv1_i0_ifar => [:rv_i0_ifar_latch, :din]
  port [:rv_i0_ifar_latch, :scout] => :rv_i0_ifar_latch_scout
  port [:rv_i0_ifar_latch, :dout] => :rv_i0_ifar_q

  instance :rv_i0_itag_latch, TriRlmregP31
  port :vdd => [:rv_i0_itag_latch, :vd]
  port :gnd => [:rv_i0_itag_latch, :gd]
  port :clk => [:rv_i0_itag_latch, :clk]
  port :rst => [:rv_i0_itag_latch, :rst]
  port :tiup => [:rv_i0_itag_latch, :act]
  port :func_sl_force => [:rv_i0_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i0_itag_latch, :thold_b]
  port :d_mode_dc => [:rv_i0_itag_latch, :d_mode]
  port :sg_0 => [:rv_i0_itag_latch, :sg]
  port :delay_lclkr_dc => [:rv_i0_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i0_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i0_itag_latch, :mpw2_b]
  port :rv_i0_itag_latch_scin => [:rv_i0_itag_latch, :scin]
  port :rv_lq_rv1_i0_itag => [:rv_i0_itag_latch, :din]
  port [:rv_i0_itag_latch, :scout] => :rv_i0_itag_latch_scout
  port [:rv_i0_itag_latch, :dout] => :rv_i0_itag_q

  instance :rv_i1_vld_latch, TriRlmregP29
  port :vdd => [:rv_i1_vld_latch, :vd]
  port :gnd => [:rv_i1_vld_latch, :gd]
  port :clk => [:rv_i1_vld_latch, :clk]
  port :rst => [:rv_i1_vld_latch, :rst]
  port :tiup => [:rv_i1_vld_latch, :act]
  port :func_sl_force => [:rv_i1_vld_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i1_vld_latch, :thold_b]
  port :d_mode_dc => [:rv_i1_vld_latch, :d_mode]
  port :sg_0 => [:rv_i1_vld_latch, :sg]
  port :delay_lclkr_dc => [:rv_i1_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i1_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i1_vld_latch, :mpw2_b]
  port :rv_i1_vld_latch_scin => [:rv_i1_vld_latch, :scin]
  port :rv_i1_vld_d => [:rv_i1_vld_latch, :din]
  port [:rv_i1_vld_latch, :scout] => :rv_i1_vld_latch_scout
  port [:rv_i1_vld_latch, :dout] => :rv_i1_vld_q

  instance :rv_i1_isLoad_latch, TriRlmregP29
  port :vdd => [:rv_i1_isLoad_latch, :vd]
  port :gnd => [:rv_i1_isLoad_latch, :gd]
  port :clk => [:rv_i1_isLoad_latch, :clk]
  port :rst => [:rv_i1_isLoad_latch, :rst]
  port :tiup => [:rv_i1_isLoad_latch, :act]
  port :func_sl_force => [:rv_i1_isLoad_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i1_isLoad_latch, :thold_b]
  port :d_mode_dc => [:rv_i1_isLoad_latch, :d_mode]
  port :sg_0 => [:rv_i1_isLoad_latch, :sg]
  port :delay_lclkr_dc => [:rv_i1_isLoad_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i1_isLoad_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i1_isLoad_latch, :mpw2_b]
  port :rv_i1_isLoad_latch_scin => [:rv_i1_isLoad_latch, :scin]
  port :rv_lq_rv1_i1_isLoad => [:rv_i1_isLoad_latch, :din]
  port [:rv_i1_isLoad_latch, :scout] => :rv_i1_isLoad_latch_scout
  port [:rv_i1_isLoad_latch, :dout] => :rv_i1_isLoad_q

  instance :rv_i1_rte_lq_latch, TriRlmregP29
  port :vdd => [:rv_i1_rte_lq_latch, :vd]
  port :gnd => [:rv_i1_rte_lq_latch, :gd]
  port :clk => [:rv_i1_rte_lq_latch, :clk]
  port :rst => [:rv_i1_rte_lq_latch, :rst]
  port :tiup => [:rv_i1_rte_lq_latch, :act]
  port :func_sl_force => [:rv_i1_rte_lq_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i1_rte_lq_latch, :thold_b]
  port :d_mode_dc => [:rv_i1_rte_lq_latch, :d_mode]
  port :sg_0 => [:rv_i1_rte_lq_latch, :sg]
  port :delay_lclkr_dc => [:rv_i1_rte_lq_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i1_rte_lq_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i1_rte_lq_latch, :mpw2_b]
  port :rv_i1_rte_lq_latch_scin => [:rv_i1_rte_lq_latch, :scin]
  port :rv_lq_rv1_i1_rte_lq => [:rv_i1_rte_lq_latch, :din]
  port [:rv_i1_rte_lq_latch, :scout] => :rv_i1_rte_lq_latch_scout
  port [:rv_i1_rte_lq_latch, :dout] => :rv_i1_rte_lq_q

  instance :rv_i1_ifar_latch, TriRlmregP32
  port :vdd => [:rv_i1_ifar_latch, :vd]
  port :gnd => [:rv_i1_ifar_latch, :gd]
  port :clk => [:rv_i1_ifar_latch, :clk]
  port :rst => [:rv_i1_ifar_latch, :rst]
  port :tiup => [:rv_i1_ifar_latch, :act]
  port :func_sl_force => [:rv_i1_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i1_ifar_latch, :thold_b]
  port :d_mode_dc => [:rv_i1_ifar_latch, :d_mode]
  port :sg_0 => [:rv_i1_ifar_latch, :sg]
  port :delay_lclkr_dc => [:rv_i1_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i1_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i1_ifar_latch, :mpw2_b]
  port :rv_i1_ifar_latch_scin => [:rv_i1_ifar_latch, :scin]
  port :rv_lq_rv1_i1_ifar => [:rv_i1_ifar_latch, :din]
  port [:rv_i1_ifar_latch, :scout] => :rv_i1_ifar_latch_scout
  port [:rv_i1_ifar_latch, :dout] => :rv_i1_ifar_q

  instance :rv_i1_itag_latch, TriRlmregP31
  port :vdd => [:rv_i1_itag_latch, :vd]
  port :gnd => [:rv_i1_itag_latch, :gd]
  port :clk => [:rv_i1_itag_latch, :clk]
  port :rst => [:rv_i1_itag_latch, :rst]
  port :tiup => [:rv_i1_itag_latch, :act]
  port :func_sl_force => [:rv_i1_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:rv_i1_itag_latch, :thold_b]
  port :d_mode_dc => [:rv_i1_itag_latch, :d_mode]
  port :sg_0 => [:rv_i1_itag_latch, :sg]
  port :delay_lclkr_dc => [:rv_i1_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rv_i1_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:rv_i1_itag_latch, :mpw2_b]
  port :rv_i1_itag_latch_scin => [:rv_i1_itag_latch, :scin]
  port :rv_lq_rv1_i1_itag => [:rv_i1_itag_latch, :din]
  port [:rv_i1_itag_latch, :scout] => :rv_i1_itag_latch_scout
  port [:rv_i1_itag_latch, :dout] => :rv_i1_itag_q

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
  port :iu_lq_cp_flush => [:cp_flush_latch, :din]
  port [:cp_flush_latch, :scout] => :cp_flush_latch_scout
  port [:cp_flush_latch, :dout] => :cp_flush_q

  instance :cp_flush2_latch, TriRlmregP29
  port :vdd => [:cp_flush2_latch, :vd]
  port :gnd => [:cp_flush2_latch, :gd]
  port :clk => [:cp_flush2_latch, :clk]
  port :rst => [:cp_flush2_latch, :rst]
  port :tiup => [:cp_flush2_latch, :act]
  port :func_sl_force => [:cp_flush2_latch, :force_t]
  port :func_sl_thold_0_b => [:cp_flush2_latch, :thold_b]
  port :d_mode_dc => [:cp_flush2_latch, :d_mode]
  port :sg_0 => [:cp_flush2_latch, :sg]
  port :delay_lclkr_dc => [:cp_flush2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cp_flush2_latch, :mpw1_b]
  port :mpw2_dc_b => [:cp_flush2_latch, :mpw2_b]
  port :cp_flush2_latch_scin => [:cp_flush2_latch, :scin]
  port :cp_flush_q => [:cp_flush2_latch, :din]
  port [:cp_flush2_latch, :scout] => :cp_flush2_latch_scout
  port [:cp_flush2_latch, :dout] => :cp_flush2_q

  instance :cp_flush3_latch, TriRlmregP29
  port :vdd => [:cp_flush3_latch, :vd]
  port :gnd => [:cp_flush3_latch, :gd]
  port :clk => [:cp_flush3_latch, :clk]
  port :rst => [:cp_flush3_latch, :rst]
  port :tiup => [:cp_flush3_latch, :act]
  port :func_sl_force => [:cp_flush3_latch, :force_t]
  port :func_sl_thold_0_b => [:cp_flush3_latch, :thold_b]
  port :d_mode_dc => [:cp_flush3_latch, :d_mode]
  port :sg_0 => [:cp_flush3_latch, :sg]
  port :delay_lclkr_dc => [:cp_flush3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cp_flush3_latch, :mpw1_b]
  port :mpw2_dc_b => [:cp_flush3_latch, :mpw2_b]
  port :cp_flush3_latch_scin => [:cp_flush3_latch, :scin]
  port :cp_flush2_q => [:cp_flush3_latch, :din]
  port [:cp_flush3_latch, :scout] => :cp_flush3_latch_scout
  port [:cp_flush3_latch, :dout] => :cp_flush3_q

  instance :cp_flush4_latch, TriRlmregP29
  port :vdd => [:cp_flush4_latch, :vd]
  port :gnd => [:cp_flush4_latch, :gd]
  port :clk => [:cp_flush4_latch, :clk]
  port :rst => [:cp_flush4_latch, :rst]
  port :tiup => [:cp_flush4_latch, :act]
  port :func_sl_force => [:cp_flush4_latch, :force_t]
  port :func_sl_thold_0_b => [:cp_flush4_latch, :thold_b]
  port :d_mode_dc => [:cp_flush4_latch, :d_mode]
  port :sg_0 => [:cp_flush4_latch, :sg]
  port :delay_lclkr_dc => [:cp_flush4_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cp_flush4_latch, :mpw1_b]
  port :mpw2_dc_b => [:cp_flush4_latch, :mpw2_b]
  port :cp_flush4_latch_scin => [:cp_flush4_latch, :scin]
  port :cp_flush3_q => [:cp_flush4_latch, :din]
  port [:cp_flush4_latch, :scout] => :cp_flush4_latch_scout
  port [:cp_flush4_latch, :dout] => :cp_flush4_q

  instance :inj_pfetch_parity_latch, TriRlmregP29
  port :vdd => [:inj_pfetch_parity_latch, :vd]
  port :gnd => [:inj_pfetch_parity_latch, :gd]
  port :clk => [:inj_pfetch_parity_latch, :clk]
  port :rst => [:inj_pfetch_parity_latch, :rst]
  port :tiup => [:inj_pfetch_parity_latch, :act]
  port :func_sl_force => [:inj_pfetch_parity_latch, :force_t]
  port :func_sl_thold_0_b => [:inj_pfetch_parity_latch, :thold_b]
  port :d_mode_dc => [:inj_pfetch_parity_latch, :d_mode]
  port :sg_0 => [:inj_pfetch_parity_latch, :sg]
  port :delay_lclkr_dc => [:inj_pfetch_parity_latch, :delay_lclkr]
  port :mpw1_dc_b => [:inj_pfetch_parity_latch, :mpw1_b]
  port :mpw2_dc_b => [:inj_pfetch_parity_latch, :mpw2_b]
  port :inj_pfetch_parity_latch_scin => [:inj_pfetch_parity_latch, :scin]
  port :pc_lq_inj_prefetcher_parity => [:inj_pfetch_parity_latch, :din]
  port [:inj_pfetch_parity_latch, :scout] => :inj_pfetch_parity_latch_scout
  port [:inj_pfetch_parity_latch, :dout] => :inj_pfetch_parity_q

  instance :odq_resolved_latch, TriRlmregP29
  port :vdd => [:odq_resolved_latch, :vd]
  port :gnd => [:odq_resolved_latch, :gd]
  port :clk => [:odq_resolved_latch, :clk]
  port :rst => [:odq_resolved_latch, :rst]
  port :tiup => [:odq_resolved_latch, :act]
  port :func_sl_force => [:odq_resolved_latch, :force_t]
  port :func_sl_thold_0_b => [:odq_resolved_latch, :thold_b]
  port :d_mode_dc => [:odq_resolved_latch, :d_mode]
  port :sg_0 => [:odq_resolved_latch, :sg]
  port :delay_lclkr_dc => [:odq_resolved_latch, :delay_lclkr]
  port :mpw1_dc_b => [:odq_resolved_latch, :mpw1_b]
  port :mpw2_dc_b => [:odq_resolved_latch, :mpw2_b]
  port :odq_resolved_latch_scin => [:odq_resolved_latch, :scin]
  port :odq_pf_resolved => [:odq_resolved_latch, :din]
  port [:odq_resolved_latch, :scout] => :odq_resolved_latch_scout
  port [:odq_resolved_latch, :dout] => :odq_resolved_q

  instance :odq_report_itag_latch, TriRlmregP31
  port :vdd => [:odq_report_itag_latch, :vd]
  port :gnd => [:odq_report_itag_latch, :gd]
  port :clk => [:odq_report_itag_latch, :clk]
  port :rst => [:odq_report_itag_latch, :rst]
  port :tiup => [:odq_report_itag_latch, :act]
  port :func_sl_force => [:odq_report_itag_latch, :force_t]
  port :func_sl_thold_0_b => [:odq_report_itag_latch, :thold_b]
  port :d_mode_dc => [:odq_report_itag_latch, :d_mode]
  port :sg_0 => [:odq_report_itag_latch, :sg]
  port :delay_lclkr_dc => [:odq_report_itag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:odq_report_itag_latch, :mpw1_b]
  port :mpw2_dc_b => [:odq_report_itag_latch, :mpw2_b]
  port :odq_report_itag_latch_scin => [:odq_report_itag_latch, :scin]
  port :odq_pf_report_itag => [:odq_report_itag_latch, :din]
  port [:odq_report_itag_latch, :scout] => :odq_report_itag_latch_scout
  port [:odq_report_itag_latch, :dout] => :odq_report_itag_q

  instance :odq_report_tid_latch, TriRlmregP29
  port :vdd => [:odq_report_tid_latch, :vd]
  port :gnd => [:odq_report_tid_latch, :gd]
  port :clk => [:odq_report_tid_latch, :clk]
  port :rst => [:odq_report_tid_latch, :rst]
  port :tiup => [:odq_report_tid_latch, :act]
  port :func_sl_force => [:odq_report_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:odq_report_tid_latch, :thold_b]
  port :d_mode_dc => [:odq_report_tid_latch, :d_mode]
  port :sg_0 => [:odq_report_tid_latch, :sg]
  port :delay_lclkr_dc => [:odq_report_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:odq_report_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:odq_report_tid_latch, :mpw2_b]
  port :odq_report_tid_latch_scin => [:odq_report_tid_latch, :scin]
  port :odq_pf_report_tid => [:odq_report_tid_latch, :din]
  port [:odq_report_tid_latch, :scout] => :odq_report_tid_latch_scout
  port [:odq_report_tid_latch, :dout] => :odq_report_tid_q

  instance :xhdl4_pf_iar_table_0_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_0_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_0_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_0_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_0_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_0_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_0_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_0_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_0_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_1_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_1_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_1_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_1_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_1_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_1_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_1_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_1_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_1_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_2_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_2_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_2_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_2_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_2_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_2_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_2_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_2_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_2_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_3_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_3_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_3_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_3_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_3_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_3_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_3_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_3_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_3_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_4_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_4_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_4_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_4_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_4_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_4_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_4_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_4_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_4_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_5_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_5_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_5_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_5_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_5_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_5_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_5_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_5_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_5_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_6_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_6_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_6_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_6_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_6_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_6_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_6_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_6_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_6_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_7_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_7_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_7_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_7_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_7_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_7_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_7_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_7_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_7_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_8_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_8_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_8_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_8_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_8_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_8_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_8_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_8_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_8_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_9_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_9_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_9_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_9_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_9_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_9_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_9_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_9_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_9_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_10_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_10_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_10_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_10_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_10_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_10_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_10_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_10_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_10_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_11_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_11_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_11_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_11_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_11_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_11_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_11_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_11_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_11_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_12_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_12_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_12_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_12_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_12_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_12_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_12_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_12_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_12_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_13_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_13_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_13_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_13_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_13_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_13_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_13_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_13_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_13_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_14_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_14_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_14_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_14_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_14_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_14_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_14_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_14_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_14_pf_tid_tbl_latch_dout

  instance :xhdl4_pf_iar_table_15_pf_iar_tbl_latch, TriRlmregP32
  port :vdd => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_act => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_scin => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_din => [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :scout] => :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_scout
  port [:xhdl4_pf_iar_table_15_pf_iar_tbl_latch, :dout] => :xhdl4_pf_iar_table_15_pf_iar_tbl_latch_dout

  instance :xhdl4_pf_iar_table_15_pf_itag_tbl_latch, TriRlmregP31
  port :vdd => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_act => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_scin => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_din => [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :scout] => :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_scout
  port [:xhdl4_pf_iar_table_15_pf_itag_tbl_latch, :dout] => :xhdl4_pf_iar_table_15_pf_itag_tbl_latch_dout

  instance :xhdl4_pf_iar_table_15_pf_tid_tbl_latch, TriRlmregP29
  port :vdd => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :vd]
  port :gnd => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :gd]
  port :clk => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :clk]
  port :rst => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :rst]
  port :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_act => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :act]
  port :func_sl_force => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :thold_b]
  port :d_mode_dc => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :d_mode]
  port :sg_0 => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :sg]
  port :delay_lclkr_dc => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :mpw2_b]
  port :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_scin => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :scin]
  port :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_din => [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :din]
  port [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :scout] => :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_scout
  port [:xhdl4_pf_iar_table_15_pf_tid_tbl_latch, :dout] => :xhdl4_pf_iar_table_15_pf_tid_tbl_latch_dout

  instance :latch_pf_iar_tbl_val, TriRlmregP47
  port :vdd => [:latch_pf_iar_tbl_val, :vd]
  port :gnd => [:latch_pf_iar_tbl_val, :gd]
  port :clk => [:latch_pf_iar_tbl_val, :clk]
  port :rst => [:latch_pf_iar_tbl_val, :rst]
  port :tiup => [:latch_pf_iar_tbl_val, :act]
  port :func_sl_force => [:latch_pf_iar_tbl_val, :force_t]
  port :func_sl_thold_0_b => [:latch_pf_iar_tbl_val, :thold_b]
  port :d_mode_dc => [:latch_pf_iar_tbl_val, :d_mode]
  port :sg_0 => [:latch_pf_iar_tbl_val, :sg]
  port :delay_lclkr_dc => [:latch_pf_iar_tbl_val, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf_iar_tbl_val, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf_iar_tbl_val, :mpw2_b]
  port :latch_pf_iar_tbl_val_scin => [:latch_pf_iar_tbl_val, :scin]
  port :pf_iar_tbl_val_d => [:latch_pf_iar_tbl_val, :din]
  port [:latch_pf_iar_tbl_val, :scout] => :latch_pf_iar_tbl_val_scout
  port [:latch_pf_iar_tbl_val, :dout] => :pf_iar_tbl_val_q

  instance :ex6_iar_latch, TriRlmregP32
  port :vdd => [:ex6_iar_latch, :vd]
  port :gnd => [:ex6_iar_latch, :gd]
  port :clk => [:ex6_iar_latch, :clk]
  port :rst => [:ex6_iar_latch, :rst]
  port :ex6_pf_act => [:ex6_iar_latch, :act]
  port :func_sl_force => [:ex6_iar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_iar_latch, :thold_b]
  port :d_mode_dc => [:ex6_iar_latch, :d_mode]
  port :sg_0 => [:ex6_iar_latch, :sg]
  port :delay_lclkr_dc => [:ex6_iar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_iar_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_iar_latch, :mpw2_b]
  port :ex6_iar_latch_scin => [:ex6_iar_latch, :scin]
  port :ex5_iar => [:ex6_iar_latch, :din]
  port [:ex6_iar_latch, :scout] => :ex6_iar_latch_scout
  port [:ex6_iar_latch, :dout] => :ex6_iar_q

  instance :ex7_iar_latch, TriRlmregP32
  port :vdd => [:ex7_iar_latch, :vd]
  port :gnd => [:ex7_iar_latch, :gd]
  port :clk => [:ex7_iar_latch, :clk]
  port :rst => [:ex7_iar_latch, :rst]
  port :ex7_pf_act => [:ex7_iar_latch, :act]
  port :func_sl_force => [:ex7_iar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_iar_latch, :thold_b]
  port :d_mode_dc => [:ex7_iar_latch, :d_mode]
  port :sg_0 => [:ex7_iar_latch, :sg]
  port :delay_lclkr_dc => [:ex7_iar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_iar_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_iar_latch, :mpw2_b]
  port :ex7_iar_latch_scin => [:ex7_iar_latch, :scin]
  port :ex6_iar_q => [:ex7_iar_latch, :din]
  port [:ex7_iar_latch, :scout] => :ex7_iar_latch_scout
  port [:ex7_iar_latch, :dout] => :ex7_iar_q

  instance :ex8_iar_latch, TriRlmregP32
  port :vdd => [:ex8_iar_latch, :vd]
  port :gnd => [:ex8_iar_latch, :gd]
  port :clk => [:ex8_iar_latch, :clk]
  port :rst => [:ex8_iar_latch, :rst]
  port :ex8_pf_act => [:ex8_iar_latch, :act]
  port :func_sl_force => [:ex8_iar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_iar_latch, :thold_b]
  port :d_mode_dc => [:ex8_iar_latch, :d_mode]
  port :sg_0 => [:ex8_iar_latch, :sg]
  port :delay_lclkr_dc => [:ex8_iar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_iar_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_iar_latch, :mpw2_b]
  port :ex8_iar_latch_scin => [:ex8_iar_latch, :scin]
  port :ex7_iar_q => [:ex8_iar_latch, :din]
  port [:ex8_iar_latch, :scout] => :ex8_iar_latch_scout
  port [:ex8_iar_latch, :dout] => :ex8_iar_q

  instance :ex6_thrd_latch, TriRlmregP29
  port :vdd => [:ex6_thrd_latch, :vd]
  port :gnd => [:ex6_thrd_latch, :gd]
  port :clk => [:ex6_thrd_latch, :clk]
  port :rst => [:ex6_thrd_latch, :rst]
  port :ex6_pf_act => [:ex6_thrd_latch, :act]
  port :func_sl_force => [:ex6_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_thrd_latch, :thold_b]
  port :d_mode_dc => [:ex6_thrd_latch, :d_mode]
  port :sg_0 => [:ex6_thrd_latch, :sg]
  port :delay_lclkr_dc => [:ex6_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_thrd_latch, :mpw2_b]
  port :ex6_thrd_latch_scin => [:ex6_thrd_latch, :scin]
  port :dcc_pf_ex5_thrd_id => [:ex6_thrd_latch, :din]
  port [:ex6_thrd_latch, :scout] => :ex6_thrd_latch_scout
  port [:ex6_thrd_latch, :dout] => :ex6_thrd_q

  instance :ex7_thrd_latch, TriRlmregP29
  port :vdd => [:ex7_thrd_latch, :vd]
  port :gnd => [:ex7_thrd_latch, :gd]
  port :clk => [:ex7_thrd_latch, :clk]
  port :rst => [:ex7_thrd_latch, :rst]
  port :ex7_pf_act => [:ex7_thrd_latch, :act]
  port :func_sl_force => [:ex7_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_thrd_latch, :thold_b]
  port :d_mode_dc => [:ex7_thrd_latch, :d_mode]
  port :sg_0 => [:ex7_thrd_latch, :sg]
  port :delay_lclkr_dc => [:ex7_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_thrd_latch, :mpw2_b]
  port :ex7_thrd_latch_scin => [:ex7_thrd_latch, :scin]
  port :ex6_thrd_q => [:ex7_thrd_latch, :din]
  port [:ex7_thrd_latch, :scout] => :ex7_thrd_latch_scout
  port [:ex7_thrd_latch, :dout] => :ex7_thrd_q

  instance :ex8_thrd_latch, TriRlmregP29
  port :vdd => [:ex8_thrd_latch, :vd]
  port :gnd => [:ex8_thrd_latch, :gd]
  port :clk => [:ex8_thrd_latch, :clk]
  port :rst => [:ex8_thrd_latch, :rst]
  port :ex8_pf_act => [:ex8_thrd_latch, :act]
  port :func_sl_force => [:ex8_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_thrd_latch, :thold_b]
  port :d_mode_dc => [:ex8_thrd_latch, :d_mode]
  port :sg_0 => [:ex8_thrd_latch, :sg]
  port :delay_lclkr_dc => [:ex8_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_thrd_latch, :mpw2_b]
  port :ex8_thrd_latch_scin => [:ex8_thrd_latch, :scin]
  port :ex7_thrd_q => [:ex8_thrd_latch, :din]
  port [:ex8_thrd_latch, :scout] => :ex8_thrd_latch_scout
  port [:ex8_thrd_latch, :dout] => :ex8_thrd_q

  instance :ex6_eff_addr_latch, TriRlmregP232
  port :vdd => [:ex6_eff_addr_latch, :vd]
  port :gnd => [:ex6_eff_addr_latch, :gd]
  port :clk => [:ex6_eff_addr_latch, :clk]
  port :rst => [:ex6_eff_addr_latch, :rst]
  port :ex6_pf_act => [:ex6_eff_addr_latch, :act]
  port :func_sl_force => [:ex6_eff_addr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_eff_addr_latch, :thold_b]
  port :d_mode_dc => [:ex6_eff_addr_latch, :d_mode]
  port :sg_0 => [:ex6_eff_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex6_eff_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_eff_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_eff_addr_latch, :mpw2_b]
  port :ex6_eff_addr_latch_scin => [:ex6_eff_addr_latch, :scin]
  port :dcc_pf_ex5_eff_addr => [:ex6_eff_addr_latch, :din]
  port [:ex6_eff_addr_latch, :scout] => :ex6_eff_addr_latch_scout
  port [:ex6_eff_addr_latch, :dout] => :ex6_eff_addr_q

  instance :ex7_eff_addr_latch, TriRlmregP232
  port :vdd => [:ex7_eff_addr_latch, :vd]
  port :gnd => [:ex7_eff_addr_latch, :gd]
  port :clk => [:ex7_eff_addr_latch, :clk]
  port :rst => [:ex7_eff_addr_latch, :rst]
  port :ex7_pf_act => [:ex7_eff_addr_latch, :act]
  port :func_sl_force => [:ex7_eff_addr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_eff_addr_latch, :thold_b]
  port :d_mode_dc => [:ex7_eff_addr_latch, :d_mode]
  port :sg_0 => [:ex7_eff_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex7_eff_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_eff_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_eff_addr_latch, :mpw2_b]
  port :ex7_eff_addr_latch_scin => [:ex7_eff_addr_latch, :scin]
  port :ex6_eff_addr_q => [:ex7_eff_addr_latch, :din]
  port [:ex7_eff_addr_latch, :scout] => :ex7_eff_addr_latch_scout
  port [:ex7_eff_addr_latch, :dout] => :ex7_eff_addr_q

  instance :ex8_eff_addr_latch, TriRlmregP232
  port :vdd => [:ex8_eff_addr_latch, :vd]
  port :gnd => [:ex8_eff_addr_latch, :gd]
  port :clk => [:ex8_eff_addr_latch, :clk]
  port :rst => [:ex8_eff_addr_latch, :rst]
  port :ex8_pf_act => [:ex8_eff_addr_latch, :act]
  port :func_sl_force => [:ex8_eff_addr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_eff_addr_latch, :thold_b]
  port :d_mode_dc => [:ex8_eff_addr_latch, :d_mode]
  port :sg_0 => [:ex8_eff_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex8_eff_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_eff_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_eff_addr_latch, :mpw2_b]
  port :ex8_eff_addr_latch_scin => [:ex8_eff_addr_latch, :scin]
  port :ex7_eff_addr_q => [:ex8_eff_addr_latch, :din]
  port [:ex8_eff_addr_latch, :scout] => :ex8_eff_addr_latch_scout
  port [:ex8_eff_addr_latch, :dout] => :ex8_eff_addr_q

  instance :ex6_req_val_4pf_latch, TriRlmregP29
  port :vdd => [:ex6_req_val_4pf_latch, :vd]
  port :gnd => [:ex6_req_val_4pf_latch, :gd]
  port :clk => [:ex6_req_val_4pf_latch, :clk]
  port :rst => [:ex6_req_val_4pf_latch, :rst]
  port :ex6_pf_act => [:ex6_req_val_4pf_latch, :act]
  port :func_sl_force => [:ex6_req_val_4pf_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_req_val_4pf_latch, :thold_b]
  port :d_mode_dc => [:ex6_req_val_4pf_latch, :d_mode]
  port :sg_0 => [:ex6_req_val_4pf_latch, :sg]
  port :delay_lclkr_dc => [:ex6_req_val_4pf_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_req_val_4pf_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_req_val_4pf_latch, :mpw2_b]
  port :ex6_req_val_4pf_latch_scin => [:ex6_req_val_4pf_latch, :scin]
  port :dcc_pf_ex5_req_val_4pf => [:ex6_req_val_4pf_latch, :din]
  port [:ex6_req_val_4pf_latch, :scout] => :ex6_req_val_4pf_latch_scout
  port [:ex6_req_val_4pf_latch, :dout] => :ex6_req_val_4pf_q

  instance :ex7_req_val_4pf_latch, TriRlmregP29
  port :vdd => [:ex7_req_val_4pf_latch, :vd]
  port :gnd => [:ex7_req_val_4pf_latch, :gd]
  port :clk => [:ex7_req_val_4pf_latch, :clk]
  port :rst => [:ex7_req_val_4pf_latch, :rst]
  port :ex7_pf_act => [:ex7_req_val_4pf_latch, :act]
  port :func_sl_force => [:ex7_req_val_4pf_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_req_val_4pf_latch, :thold_b]
  port :d_mode_dc => [:ex7_req_val_4pf_latch, :d_mode]
  port :sg_0 => [:ex7_req_val_4pf_latch, :sg]
  port :delay_lclkr_dc => [:ex7_req_val_4pf_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_req_val_4pf_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_req_val_4pf_latch, :mpw2_b]
  port :ex7_req_val_4pf_latch_scin => [:ex7_req_val_4pf_latch, :scin]
  port :ex7_req_val_4pf_d => [:ex7_req_val_4pf_latch, :din]
  port [:ex7_req_val_4pf_latch, :scout] => :ex7_req_val_4pf_latch_scout
  port [:ex7_req_val_4pf_latch, :dout] => :ex7_req_val_4pf_q

  instance :ex8_req_val_4pf_latch, TriRlmregP29
  port :vdd => [:ex8_req_val_4pf_latch, :vd]
  port :gnd => [:ex8_req_val_4pf_latch, :gd]
  port :clk => [:ex8_req_val_4pf_latch, :clk]
  port :rst => [:ex8_req_val_4pf_latch, :rst]
  port :ex8_pf_act => [:ex8_req_val_4pf_latch, :act]
  port :func_sl_force => [:ex8_req_val_4pf_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_req_val_4pf_latch, :thold_b]
  port :d_mode_dc => [:ex8_req_val_4pf_latch, :d_mode]
  port :sg_0 => [:ex8_req_val_4pf_latch, :sg]
  port :delay_lclkr_dc => [:ex8_req_val_4pf_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_req_val_4pf_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_req_val_4pf_latch, :mpw2_b]
  port :ex8_req_val_4pf_latch_scin => [:ex8_req_val_4pf_latch, :scin]
  port :ex7_req_val_4pf_q => [:ex8_req_val_4pf_latch, :din]
  port [:ex8_req_val_4pf_latch, :scout] => :ex8_req_val_4pf_latch_scout
  port [:ex8_req_val_4pf_latch, :dout] => :ex8_req_val_4pf_q

  instance :pf1_req_val_4pf_latch, TriRlmregP29
  port :vdd => [:pf1_req_val_4pf_latch, :vd]
  port :gnd => [:pf1_req_val_4pf_latch, :gd]
  port :clk => [:pf1_req_val_4pf_latch, :clk]
  port :rst => [:pf1_req_val_4pf_latch, :rst]
  port :pf1_act => [:pf1_req_val_4pf_latch, :act]
  port :func_sl_force => [:pf1_req_val_4pf_latch, :force_t]
  port :func_sl_thold_0_b => [:pf1_req_val_4pf_latch, :thold_b]
  port :d_mode_dc => [:pf1_req_val_4pf_latch, :d_mode]
  port :sg_0 => [:pf1_req_val_4pf_latch, :sg]
  port :delay_lclkr_dc => [:pf1_req_val_4pf_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pf1_req_val_4pf_latch, :mpw1_b]
  port :mpw2_dc_b => [:pf1_req_val_4pf_latch, :mpw2_b]
  port :pf1_req_val_4pf_latch_scin => [:pf1_req_val_4pf_latch, :scin]
  port :ex8_req_val_4pf_q => [:pf1_req_val_4pf_latch, :din]
  port [:pf1_req_val_4pf_latch, :scout] => :pf1_req_val_4pf_latch_scout
  port [:pf1_req_val_4pf_latch, :dout] => :pf1_req_val_4pf_q

  instance :pf2_req_val_4pf_latch, TriRlmregP29
  port :vdd => [:pf2_req_val_4pf_latch, :vd]
  port :gnd => [:pf2_req_val_4pf_latch, :gd]
  port :clk => [:pf2_req_val_4pf_latch, :clk]
  port :rst => [:pf2_req_val_4pf_latch, :rst]
  port :pf2_act => [:pf2_req_val_4pf_latch, :act]
  port :func_sl_force => [:pf2_req_val_4pf_latch, :force_t]
  port :func_sl_thold_0_b => [:pf2_req_val_4pf_latch, :thold_b]
  port :d_mode_dc => [:pf2_req_val_4pf_latch, :d_mode]
  port :sg_0 => [:pf2_req_val_4pf_latch, :sg]
  port :delay_lclkr_dc => [:pf2_req_val_4pf_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pf2_req_val_4pf_latch, :mpw1_b]
  port :mpw2_dc_b => [:pf2_req_val_4pf_latch, :mpw2_b]
  port :pf2_req_val_4pf_latch_scin => [:pf2_req_val_4pf_latch, :scin]
  port :pf2_req_val_4pf_d => [:pf2_req_val_4pf_latch, :din]
  port [:pf2_req_val_4pf_latch, :scout] => :pf2_req_val_4pf_latch_scout
  port [:pf2_req_val_4pf_latch, :dout] => :pf2_req_val_4pf_q

  instance :ex6_loadmiss_latch, TriRlmregP29
  port :vdd => [:ex6_loadmiss_latch, :vd]
  port :gnd => [:ex6_loadmiss_latch, :gd]
  port :clk => [:ex6_loadmiss_latch, :clk]
  port :rst => [:ex6_loadmiss_latch, :rst]
  port :ex6_pf_act => [:ex6_loadmiss_latch, :act]
  port :func_sl_force => [:ex6_loadmiss_latch, :force_t]
  port :func_sl_thold_0_b => [:ex6_loadmiss_latch, :thold_b]
  port :d_mode_dc => [:ex6_loadmiss_latch, :d_mode]
  port :sg_0 => [:ex6_loadmiss_latch, :sg]
  port :delay_lclkr_dc => [:ex6_loadmiss_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex6_loadmiss_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex6_loadmiss_latch, :mpw2_b]
  port :ex6_loadmiss_latch_scin => [:ex6_loadmiss_latch, :scin]
  port :ex5_valid_loadmiss => [:ex6_loadmiss_latch, :din]
  port [:ex6_loadmiss_latch, :scout] => :ex6_loadmiss_latch_scout
  port [:ex6_loadmiss_latch, :dout] => :ex6_loadmiss_q

  instance :ex7_loadmiss_latch, TriRlmregP29
  port :vdd => [:ex7_loadmiss_latch, :vd]
  port :gnd => [:ex7_loadmiss_latch, :gd]
  port :clk => [:ex7_loadmiss_latch, :clk]
  port :rst => [:ex7_loadmiss_latch, :rst]
  port :ex7_pf_act => [:ex7_loadmiss_latch, :act]
  port :func_sl_force => [:ex7_loadmiss_latch, :force_t]
  port :func_sl_thold_0_b => [:ex7_loadmiss_latch, :thold_b]
  port :d_mode_dc => [:ex7_loadmiss_latch, :d_mode]
  port :sg_0 => [:ex7_loadmiss_latch, :sg]
  port :delay_lclkr_dc => [:ex7_loadmiss_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex7_loadmiss_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex7_loadmiss_latch, :mpw2_b]
  port :ex7_loadmiss_latch_scin => [:ex7_loadmiss_latch, :scin]
  port :ex6_loadmiss_q => [:ex7_loadmiss_latch, :din]
  port [:ex7_loadmiss_latch, :scout] => :ex7_loadmiss_latch_scout
  port [:ex7_loadmiss_latch, :dout] => :ex7_loadmiss_q

  instance :rpt, Tri32x702w1r1w
  port :gnd => [:rpt, :gnd]
  port :vdd => [:rpt, :vdd]
  port :vcs => [:rpt, :vcs]
  port :clk => [:rpt, :clk]
  port :rst => [:rpt, :rst]
  port :rpt_rd_act => [:rpt, :rd_act]
  port :rpt_wen => [:rpt, :wr_act]
  port :sg_0 => [:rpt, :sg_0]
  port :abst_sl_thold_0 => [:rpt, :abst_sl_thold_0]
  port :ary_nsl_thold_0 => [:rpt, :ary_nsl_thold_0]
  port :time_sl_thold_0 => [:rpt, :time_sl_thold_0]
  port :repr_sl_thold_0 => [:rpt, :repr_sl_thold_0]
  port :func_sl_force => [:rpt, :func_sl_force]
  port :func_sl_thold_0_b => [:rpt, :func_sl_thold_0_b]
  port :g8t_clkoff_dc_b => [:rpt, :g8t_clkoff_dc_b]
  port :pc_lq_ccflush_dc => [:rpt, :ccflush_dc]
  port :an_ac_scan_dis_dc_b => [:rpt, :scan_dis_dc_b]
  port :an_ac_scan_diag_dc => [:rpt, :scan_diag_dc]
  port :g8t_d_mode_dc => [:rpt, :g8t_d_mode_dc]
  port :g8t_mpw1_dc_b => [:rpt, :g8t_mpw1_dc_b]
  port :g8t_mpw2_dc_b => [:rpt, :g8t_mpw2_dc_b]
  port :g8t_delay_lclkr_dc => [:rpt, :g8t_delay_lclkr_dc]
  port :d_mode_dc => [:rpt, :d_mode_dc]
  port :mpw1_dc_b => [:rpt, :mpw1_dc_b]
  port :mpw2_dc_b => [:rpt, :mpw2_dc_b]
  port :delay_lclkr_dc => [:rpt, :delay_lclkr_dc]
  port :pc_xu_abist_g8t_wenb_q => [:rpt, :wr_abst_act]
  port :pc_xu_abist_g8t1p_renb_0_q => [:rpt, :rd0_abst_act]
  port :pc_xu_abist_di_0_q => [:rpt, :abist_di]
  port :pc_xu_abist_g8t_bw_1_q => [:rpt, :abist_bw_odd]
  port :pc_xu_abist_g8t_bw_0_q => [:rpt, :abist_bw_even]
  port :pc_xu_abist_waddr_0_q => [:rpt, :abist_wr_adr]
  port :pc_xu_abist_raddr_0_q => [:rpt, :abist_rd0_adr]
  port :an_ac_lbist_ary_wrt_thru_dc => [:rpt, :tc_lbist_ary_wrt_thru_dc]
  port :pc_xu_abist_ena_dc => [:rpt, :abist_ena_1]
  port :pc_xu_abist_wl64_comp_ena_q => [:rpt, :abist_g8t_rd0_comp_ena]
  port :pc_xu_abist_raw_dc_b => [:rpt, :abist_raw_dc_b]
  port :pc_xu_abist_g8t_dcomp_q => [:rpt, :obs0_abist_cmp]
  port :abst_scan_in => [:rpt, :abst_scan_in]
  port :time_scan_in => [:rpt, :time_scan_in]
  port :repr_scan_in => [:rpt, :repr_scan_in]
  port :rpt_func_scan_in => [:rpt, :func_scan_in]
  port [:rpt, :abst_scan_out] => :rpt_abst_scan_out
  port [:rpt, :time_scan_out] => :time_scan_out
  port [:rpt, :repr_scan_out] => :repr_scan_out
  port [:rpt, :func_scan_out] => :rpt_func_scan_out
  port :bolt_sl_thold_0 => [:rpt, :lcb_bolt_sl_thold_0]
  port :pc_bo_enable_2 => [:rpt, :pc_bo_enable_2]
  port :pc_xu_bo_reset => [:rpt, :pc_bo_reset]
  port :pc_xu_bo_unload => [:rpt, :pc_bo_unload]
  port :pc_xu_bo_repair => [:rpt, :pc_bo_repair]
  port :pc_xu_bo_shdata => [:rpt, :pc_bo_shdata]
  port :pc_xu_bo_select => [:rpt, :pc_bo_select]
  port [:rpt, :bo_pc_failout] => :rpt_bo_pc_failout
  port [:rpt, :bo_pc_diagloop] => :rpt_bo_pc_diagloop
  port :mpw1_dc_b => [:rpt, :tri_lcb_mpw1_dc_b]
  port :mpw2_dc_b => [:rpt, :tri_lcb_mpw2_dc_b]
  port :delay_lclkr_dc => [:rpt, :tri_lcb_delay_lclkr_dc]
  port :clkoff_dc_b => [:rpt, :tri_lcb_clkoff_dc_b]
  port :tidn => [:rpt, :tri_lcb_act_dis_dc]
  port :rpt_wen => [:rpt, :wr_way]
  port :rpt_wrt_addr => [:rpt, :wr_addr]
  port :rpt_data_in => [:rpt, :data_in]
  port :rpt_rd_addr => [:rpt, :rd_addr]
  port [:rpt, :data_out] => :rpt_data_out_2

  instance :byp_rpt_ary_latch, TriRlmregP13
  port :vdd => [:byp_rpt_ary_latch, :vd]
  port :gnd => [:byp_rpt_ary_latch, :gd]
  port :clk => [:byp_rpt_ary_latch, :clk]
  port :rst => [:byp_rpt_ary_latch, :rst]
  port :tiup => [:byp_rpt_ary_latch, :act]
  port :func_sl_force => [:byp_rpt_ary_latch, :force_t]
  port :func_sl_thold_0_b => [:byp_rpt_ary_latch, :thold_b]
  port :d_mode_dc => [:byp_rpt_ary_latch, :d_mode]
  port :sg_0 => [:byp_rpt_ary_latch, :sg]
  port :delay_lclkr_dc => [:byp_rpt_ary_latch, :delay_lclkr]
  port :mpw1_dc_b => [:byp_rpt_ary_latch, :mpw1_b]
  port :mpw2_dc_b => [:byp_rpt_ary_latch, :mpw2_b]
  port :byp_rpt_ary_latch_scin => [:byp_rpt_ary_latch, :scin]
  port :byp_rpt_ary_d => [:byp_rpt_ary_latch, :din]
  port [:byp_rpt_ary_latch, :scout] => :byp_rpt_ary_latch_scout
  port [:byp_rpt_ary_latch, :dout] => :byp_rpt_ary_q

  instance :byp1_rpt_ary_latch, TriRlmregP13
  port :vdd => [:byp1_rpt_ary_latch, :vd]
  port :gnd => [:byp1_rpt_ary_latch, :gd]
  port :clk => [:byp1_rpt_ary_latch, :clk]
  port :rst => [:byp1_rpt_ary_latch, :rst]
  port :tiup => [:byp1_rpt_ary_latch, :act]
  port :func_sl_force => [:byp1_rpt_ary_latch, :force_t]
  port :func_sl_thold_0_b => [:byp1_rpt_ary_latch, :thold_b]
  port :d_mode_dc => [:byp1_rpt_ary_latch, :d_mode]
  port :sg_0 => [:byp1_rpt_ary_latch, :sg]
  port :delay_lclkr_dc => [:byp1_rpt_ary_latch, :delay_lclkr]
  port :mpw1_dc_b => [:byp1_rpt_ary_latch, :mpw1_b]
  port :mpw2_dc_b => [:byp1_rpt_ary_latch, :mpw2_b]
  port :byp1_rpt_ary_latch_scin => [:byp1_rpt_ary_latch, :scin]
  port :byp1_rpt_ary_d => [:byp1_rpt_ary_latch, :din]
  port [:byp1_rpt_ary_latch, :scout] => :byp1_rpt_ary_latch_scout
  port [:byp1_rpt_ary_latch, :dout] => :byp1_rpt_ary_q

  instance :rpt_byp_dat_latch, TriRlmregP233
  port :vdd => [:rpt_byp_dat_latch, :vd]
  port :gnd => [:rpt_byp_dat_latch, :gd]
  port :clk => [:rpt_byp_dat_latch, :clk]
  port :rst => [:rpt_byp_dat_latch, :rst]
  port :byp_act => [:rpt_byp_dat_latch, :act]
  port :func_sl_force => [:rpt_byp_dat_latch, :force_t]
  port :func_sl_thold_0_b => [:rpt_byp_dat_latch, :thold_b]
  port :d_mode_dc => [:rpt_byp_dat_latch, :d_mode]
  port :sg_0 => [:rpt_byp_dat_latch, :sg]
  port :delay_lclkr_dc => [:rpt_byp_dat_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rpt_byp_dat_latch, :mpw1_b]
  port :mpw2_dc_b => [:rpt_byp_dat_latch, :mpw2_b]
  port :rpt_byp_dat_latch_scin => [:rpt_byp_dat_latch, :scin]
  port :rpt_byp_dat_d => [:rpt_byp_dat_latch, :din]
  port [:rpt_byp_dat_latch, :scout] => :rpt_byp_dat_latch_scout
  port [:rpt_byp_dat_latch, :dout] => :rpt_byp_dat_q

  instance :rpt_byp_dat1_latch, TriRlmregP233
  port :vdd => [:rpt_byp_dat1_latch, :vd]
  port :gnd => [:rpt_byp_dat1_latch, :gd]
  port :clk => [:rpt_byp_dat1_latch, :clk]
  port :rst => [:rpt_byp_dat1_latch, :rst]
  port :byp1_act => [:rpt_byp_dat1_latch, :act]
  port :func_sl_force => [:rpt_byp_dat1_latch, :force_t]
  port :func_sl_thold_0_b => [:rpt_byp_dat1_latch, :thold_b]
  port :d_mode_dc => [:rpt_byp_dat1_latch, :d_mode]
  port :sg_0 => [:rpt_byp_dat1_latch, :sg]
  port :delay_lclkr_dc => [:rpt_byp_dat1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:rpt_byp_dat1_latch, :mpw1_b]
  port :mpw2_dc_b => [:rpt_byp_dat1_latch, :mpw2_b]
  port :rpt_byp_dat1_latch_scin => [:rpt_byp_dat1_latch, :scin]
  port :rpt_byp_dat1_d => [:rpt_byp_dat1_latch, :din]
  port [:rpt_byp_dat1_latch, :scout] => :rpt_byp_dat1_latch_scout
  port [:rpt_byp_dat1_latch, :dout] => :rpt_byp_dat1_q

  instance :ex8_last_dat_addr_latch, TriRlmregP94
  port :vdd => [:ex8_last_dat_addr_latch, :vd]
  port :gnd => [:ex8_last_dat_addr_latch, :gd]
  port :clk => [:ex8_last_dat_addr_latch, :clk]
  port :rst => [:ex8_last_dat_addr_latch, :rst]
  port :ex8_pf_act => [:ex8_last_dat_addr_latch, :act]
  port :func_sl_force => [:ex8_last_dat_addr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_last_dat_addr_latch, :thold_b]
  port :d_mode_dc => [:ex8_last_dat_addr_latch, :d_mode]
  port :sg_0 => [:ex8_last_dat_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex8_last_dat_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_last_dat_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_last_dat_addr_latch, :mpw2_b]
  port :ex8_last_dat_addr_latch_scin => [:ex8_last_dat_addr_latch, :scin]
  port :ex8_last_dat_addr_latch_din => [:ex8_last_dat_addr_latch, :din]
  port [:ex8_last_dat_addr_latch, :scout] => :ex8_last_dat_addr_latch_scout
  port [:ex8_last_dat_addr_latch, :dout] => :ex8_last_dat_addr_q

  instance :ex8_stride_latch, TriRlmregP94
  port :vdd => [:ex8_stride_latch, :vd]
  port :gnd => [:ex8_stride_latch, :gd]
  port :clk => [:ex8_stride_latch, :clk]
  port :rst => [:ex8_stride_latch, :rst]
  port :ex8_pf_act => [:ex8_stride_latch, :act]
  port :func_sl_force => [:ex8_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_stride_latch, :thold_b]
  port :d_mode_dc => [:ex8_stride_latch, :d_mode]
  port :sg_0 => [:ex8_stride_latch, :sg]
  port :delay_lclkr_dc => [:ex8_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_stride_latch, :mpw2_b]
  port :ex8_stride_latch_scin => [:ex8_stride_latch, :scin]
  port :ex8_stride_latch_din => [:ex8_stride_latch, :din]
  port [:ex8_stride_latch, :scout] => :ex8_stride_latch_scout
  port [:ex8_stride_latch, :dout] => :ex8_stride_q

  instance :ex8_pf_state_latch, TriRlmregP13
  port :vdd => [:ex8_pf_state_latch, :vd]
  port :gnd => [:ex8_pf_state_latch, :gd]
  port :clk => [:ex8_pf_state_latch, :clk]
  port :rst => [:ex8_pf_state_latch, :rst]
  port :ex8_pf_act => [:ex8_pf_state_latch, :act]
  port :func_sl_force => [:ex8_pf_state_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_pf_state_latch, :thold_b]
  port :d_mode_dc => [:ex8_pf_state_latch, :d_mode]
  port :sg_0 => [:ex8_pf_state_latch, :sg]
  port :delay_lclkr_dc => [:ex8_pf_state_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_pf_state_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_pf_state_latch, :mpw2_b]
  port :ex8_pf_state_latch_scin => [:ex8_pf_state_latch, :scin]
  port :ex8_pf_state_latch_din => [:ex8_pf_state_latch, :din]
  port [:ex8_pf_state_latch, :scout] => :ex8_pf_state_latch_scout
  port [:ex8_pf_state_latch, :dout] => :ex8_pf_state_q

  instance :ex8_burst_cnt_latch, TriRlmregP13
  port :vdd => [:ex8_burst_cnt_latch, :vd]
  port :gnd => [:ex8_burst_cnt_latch, :gd]
  port :clk => [:ex8_burst_cnt_latch, :clk]
  port :rst => [:ex8_burst_cnt_latch, :rst]
  port :ex8_pf_act => [:ex8_burst_cnt_latch, :act]
  port :func_sl_force => [:ex8_burst_cnt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_burst_cnt_latch, :thold_b]
  port :d_mode_dc => [:ex8_burst_cnt_latch, :d_mode]
  port :sg_0 => [:ex8_burst_cnt_latch, :sg]
  port :delay_lclkr_dc => [:ex8_burst_cnt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_burst_cnt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_burst_cnt_latch, :mpw2_b]
  port :ex8_burst_cnt_latch_scin => [:ex8_burst_cnt_latch, :scin]
  port :ex8_burst_cnt_latch_din => [:ex8_burst_cnt_latch, :din]
  port [:ex8_burst_cnt_latch, :scout] => :ex8_burst_cnt_latch_scout
  port [:ex8_burst_cnt_latch, :dout] => :ex8_burst_cnt_q

  instance :ex8_dup_flag_latch, TriRlmregP29
  port :vdd => [:ex8_dup_flag_latch, :vd]
  port :gnd => [:ex8_dup_flag_latch, :gd]
  port :clk => [:ex8_dup_flag_latch, :clk]
  port :rst => [:ex8_dup_flag_latch, :rst]
  port :ex8_pf_act => [:ex8_dup_flag_latch, :act]
  port :func_sl_force => [:ex8_dup_flag_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_dup_flag_latch, :thold_b]
  port :d_mode_dc => [:ex8_dup_flag_latch, :d_mode]
  port :sg_0 => [:ex8_dup_flag_latch, :sg]
  port :delay_lclkr_dc => [:ex8_dup_flag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_dup_flag_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_dup_flag_latch, :mpw2_b]
  port :ex8_dup_flag_latch_scin => [:ex8_dup_flag_latch, :scin]
  port :ex8_dup_flag_latch_din => [:ex8_dup_flag_latch, :din]
  port [:ex8_dup_flag_latch, :scout] => :ex8_dup_flag_latch_scout
  port [:ex8_dup_flag_latch, :dout] => :ex8_dup_flag_q

  instance :ex8_pf_hits_latch, TriRlmregP22
  port :vdd => [:ex8_pf_hits_latch, :vd]
  port :gnd => [:ex8_pf_hits_latch, :gd]
  port :clk => [:ex8_pf_hits_latch, :clk]
  port :rst => [:ex8_pf_hits_latch, :rst]
  port :ex8_pf_act => [:ex8_pf_hits_latch, :act]
  port :func_sl_force => [:ex8_pf_hits_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_pf_hits_latch, :thold_b]
  port :d_mode_dc => [:ex8_pf_hits_latch, :d_mode]
  port :sg_0 => [:ex8_pf_hits_latch, :sg]
  port :delay_lclkr_dc => [:ex8_pf_hits_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_pf_hits_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_pf_hits_latch, :mpw2_b]
  port :ex8_pf_hits_latch_scin => [:ex8_pf_hits_latch, :scin]
  port :ex8_pf_hits_d => [:ex8_pf_hits_latch, :din]
  port [:ex8_pf_hits_latch, :scout] => :ex8_pf_hits_latch_scout
  port [:ex8_pf_hits_latch, :dout] => :ex8_pf_hits_q

  instance :ex8_rpt_pe_latch, TriRlmregP13
  port :vdd => [:ex8_rpt_pe_latch, :vd]
  port :gnd => [:ex8_rpt_pe_latch, :gd]
  port :clk => [:ex8_rpt_pe_latch, :clk]
  port :rst => [:ex8_rpt_pe_latch, :rst]
  port :ex8_pf_act => [:ex8_rpt_pe_latch, :act]
  port :func_sl_force => [:ex8_rpt_pe_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_rpt_pe_latch, :thold_b]
  port :d_mode_dc => [:ex8_rpt_pe_latch, :d_mode]
  port :sg_0 => [:ex8_rpt_pe_latch, :sg]
  port :delay_lclkr_dc => [:ex8_rpt_pe_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_rpt_pe_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_rpt_pe_latch, :mpw2_b]
  port :ex8_rpt_pe_latch_scin => [:ex8_rpt_pe_latch, :scin]
  port :ex8_rpt_pe_d => [:ex8_rpt_pe_latch, :din]
  port [:ex8_rpt_pe_latch, :scout] => :ex8_rpt_pe_latch_scout
  port [:ex8_rpt_pe_latch, :dout] => :ex8_rpt_pe_q

  instance :ex8_pfetch_pe_latch, TriRlmregP29
  port :vdd => [:ex8_pfetch_pe_latch, :vd]
  port :gnd => [:ex8_pfetch_pe_latch, :gd]
  port :clk => [:ex8_pfetch_pe_latch, :clk]
  port :rst => [:ex8_pfetch_pe_latch, :rst]
  port :ex8_pf_act => [:ex8_pfetch_pe_latch, :act]
  port :func_sl_force => [:ex8_pfetch_pe_latch, :force_t]
  port :func_sl_thold_0_b => [:ex8_pfetch_pe_latch, :thold_b]
  port :d_mode_dc => [:ex8_pfetch_pe_latch, :d_mode]
  port :sg_0 => [:ex8_pfetch_pe_latch, :sg]
  port :delay_lclkr_dc => [:ex8_pfetch_pe_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex8_pfetch_pe_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex8_pfetch_pe_latch, :mpw2_b]
  port :ex8_pfetch_pe_latch_scin => [:ex8_pfetch_pe_latch, :scin]
  port :ex8_pfetch_pe_d => [:ex8_pfetch_pe_latch, :din]
  port [:ex8_pfetch_pe_latch, :scout] => :ex8_pfetch_pe_latch_scout
  port [:ex8_pfetch_pe_latch, :dout] => :ex8_pfetch_pe_q

  instance :pfetch_err_rpt, TriDirectErrRpt
  port :vdd => [:pfetch_err_rpt, :vd]
  port :gnd => [:pfetch_err_rpt, :gd]
  port :ex8_pfetch_pe_q => [:pfetch_err_rpt, :err_in]
  port [:pfetch_err_rpt, :err_out] => :lq_pc_err_prefetcher_parity

  instance :latch_pf1_new_stride, TriRlmregP94
  port :vdd => [:latch_pf1_new_stride, :vd]
  port :gnd => [:latch_pf1_new_stride, :gd]
  port :clk => [:latch_pf1_new_stride, :clk]
  port :rst => [:latch_pf1_new_stride, :rst]
  port :pf1_act => [:latch_pf1_new_stride, :act]
  port :func_sl_force => [:latch_pf1_new_stride, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_new_stride, :thold_b]
  port :d_mode_dc => [:latch_pf1_new_stride, :d_mode]
  port :sg_0 => [:latch_pf1_new_stride, :sg]
  port :delay_lclkr_dc => [:latch_pf1_new_stride, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_new_stride, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_new_stride, :mpw2_b]
  port :latch_pf1_new_stride_scin => [:latch_pf1_new_stride, :scin]
  port :pf1_new_stride_d => [:latch_pf1_new_stride, :din]
  port [:latch_pf1_new_stride, :scout] => :latch_pf1_new_stride_scout
  port [:latch_pf1_new_stride, :dout] => :pf1_new_stride_q

  instance :latch_pf1_rpt_stride, TriRlmregP94
  port :vdd => [:latch_pf1_rpt_stride, :vd]
  port :gnd => [:latch_pf1_rpt_stride, :gd]
  port :clk => [:latch_pf1_rpt_stride, :clk]
  port :rst => [:latch_pf1_rpt_stride, :rst]
  port :pf1_act => [:latch_pf1_rpt_stride, :act]
  port :func_sl_force => [:latch_pf1_rpt_stride, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_rpt_stride, :thold_b]
  port :d_mode_dc => [:latch_pf1_rpt_stride, :d_mode]
  port :sg_0 => [:latch_pf1_rpt_stride, :sg]
  port :delay_lclkr_dc => [:latch_pf1_rpt_stride, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_rpt_stride, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_rpt_stride, :mpw2_b]
  port :latch_pf1_rpt_stride_scin => [:latch_pf1_rpt_stride, :scin]
  port :ex8_stride_q => [:latch_pf1_rpt_stride, :din]
  port [:latch_pf1_rpt_stride, :scout] => :latch_pf1_rpt_stride_scout
  port [:latch_pf1_rpt_stride, :dout] => :pf1_rpt_stride_q

  instance :latch_pf1_data_ea, TriRlmregP232
  port :vdd => [:latch_pf1_data_ea, :vd]
  port :gnd => [:latch_pf1_data_ea, :gd]
  port :clk => [:latch_pf1_data_ea, :clk]
  port :rst => [:latch_pf1_data_ea, :rst]
  port :pf1_act => [:latch_pf1_data_ea, :act]
  port :func_sl_force => [:latch_pf1_data_ea, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_data_ea, :thold_b]
  port :d_mode_dc => [:latch_pf1_data_ea, :d_mode]
  port :sg_0 => [:latch_pf1_data_ea, :sg]
  port :delay_lclkr_dc => [:latch_pf1_data_ea, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_data_ea, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_data_ea, :mpw2_b]
  port :latch_pf1_data_ea_scin => [:latch_pf1_data_ea, :scin]
  port :pf1_data_ea_d => [:latch_pf1_data_ea, :din]
  port [:latch_pf1_data_ea, :scout] => :latch_pf1_data_ea_scout
  port [:latch_pf1_data_ea, :dout] => :pf1_data_ea_q

  instance :latch_pf1_iar, TriRlmregP32
  port :vdd => [:latch_pf1_iar, :vd]
  port :gnd => [:latch_pf1_iar, :gd]
  port :clk => [:latch_pf1_iar, :clk]
  port :rst => [:latch_pf1_iar, :rst]
  port :pf1_act => [:latch_pf1_iar, :act]
  port :func_sl_force => [:latch_pf1_iar, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_iar, :thold_b]
  port :d_mode_dc => [:latch_pf1_iar, :d_mode]
  port :sg_0 => [:latch_pf1_iar, :sg]
  port :delay_lclkr_dc => [:latch_pf1_iar, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_iar, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_iar, :mpw2_b]
  port :latch_pf1_iar_scin => [:latch_pf1_iar, :scin]
  port :pf1_iar_d => [:latch_pf1_iar, :din]
  port [:latch_pf1_iar, :scout] => :latch_pf1_iar_scout
  port [:latch_pf1_iar, :dout] => :pf1_iar_q

  instance :latch_pf1_pf_state, TriRlmregP13
  port :vdd => [:latch_pf1_pf_state, :vd]
  port :gnd => [:latch_pf1_pf_state, :gd]
  port :clk => [:latch_pf1_pf_state, :clk]
  port :rst => [:latch_pf1_pf_state, :rst]
  port :pf1_act => [:latch_pf1_pf_state, :act]
  port :func_sl_force => [:latch_pf1_pf_state, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_pf_state, :thold_b]
  port :d_mode_dc => [:latch_pf1_pf_state, :d_mode]
  port :sg_0 => [:latch_pf1_pf_state, :sg]
  port :delay_lclkr_dc => [:latch_pf1_pf_state, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_pf_state, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_pf_state, :mpw2_b]
  port :latch_pf1_pf_state_scin => [:latch_pf1_pf_state, :scin]
  port :pf1_pf_state_d => [:latch_pf1_pf_state, :din]
  port [:latch_pf1_pf_state, :scout] => :latch_pf1_pf_state_scout
  port [:latch_pf1_pf_state, :dout] => :pf1_pf_state_q

  instance :latch_pf1_burst_cnt, TriRlmregP13
  port :vdd => [:latch_pf1_burst_cnt, :vd]
  port :gnd => [:latch_pf1_burst_cnt, :gd]
  port :clk => [:latch_pf1_burst_cnt, :clk]
  port :rst => [:latch_pf1_burst_cnt, :rst]
  port :pf1_act => [:latch_pf1_burst_cnt, :act]
  port :func_sl_force => [:latch_pf1_burst_cnt, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_burst_cnt, :thold_b]
  port :d_mode_dc => [:latch_pf1_burst_cnt, :d_mode]
  port :sg_0 => [:latch_pf1_burst_cnt, :sg]
  port :delay_lclkr_dc => [:latch_pf1_burst_cnt, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_burst_cnt, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_burst_cnt, :mpw2_b]
  port :latch_pf1_burst_cnt_scin => [:latch_pf1_burst_cnt, :scin]
  port :pf1_burst_cnt_d => [:latch_pf1_burst_cnt, :din]
  port [:latch_pf1_burst_cnt, :scout] => :latch_pf1_burst_cnt_scout
  port [:latch_pf1_burst_cnt, :dout] => :pf1_burst_cnt_q

  instance :latch_pf1_dup_flag, TriRlmregP29
  port :vdd => [:latch_pf1_dup_flag, :vd]
  port :gnd => [:latch_pf1_dup_flag, :gd]
  port :clk => [:latch_pf1_dup_flag, :clk]
  port :rst => [:latch_pf1_dup_flag, :rst]
  port :pf1_act => [:latch_pf1_dup_flag, :act]
  port :func_sl_force => [:latch_pf1_dup_flag, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_dup_flag, :thold_b]
  port :d_mode_dc => [:latch_pf1_dup_flag, :d_mode]
  port :sg_0 => [:latch_pf1_dup_flag, :sg]
  port :delay_lclkr_dc => [:latch_pf1_dup_flag, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_dup_flag, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_dup_flag, :mpw2_b]
  port :latch_pf1_dup_flag_scin => [:latch_pf1_dup_flag, :scin]
  port :pf1_dup_flag_d => [:latch_pf1_dup_flag, :din]
  port [:latch_pf1_dup_flag, :scout] => :latch_pf1_dup_flag_scout
  port [:latch_pf1_dup_flag, :dout] => :pf1_dup_flag_q

  instance :latch_pf1_hits, TriRlmregP22
  port :vdd => [:latch_pf1_hits, :vd]
  port :gnd => [:latch_pf1_hits, :gd]
  port :clk => [:latch_pf1_hits, :clk]
  port :rst => [:latch_pf1_hits, :rst]
  port :pf1_act => [:latch_pf1_hits, :act]
  port :func_sl_force => [:latch_pf1_hits, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_hits, :thold_b]
  port :d_mode_dc => [:latch_pf1_hits, :d_mode]
  port :sg_0 => [:latch_pf1_hits, :sg]
  port :delay_lclkr_dc => [:latch_pf1_hits, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_hits, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_hits, :mpw2_b]
  port :latch_pf1_hits_scin => [:latch_pf1_hits, :scin]
  port :pf1_hits_d => [:latch_pf1_hits, :din]
  port [:latch_pf1_hits, :scout] => :latch_pf1_hits_scout
  port [:latch_pf1_hits, :dout] => :pf1_hits_q

  instance :pf1_rpt_pe_latch, TriRlmregP13
  port :vdd => [:pf1_rpt_pe_latch, :vd]
  port :gnd => [:pf1_rpt_pe_latch, :gd]
  port :clk => [:pf1_rpt_pe_latch, :clk]
  port :rst => [:pf1_rpt_pe_latch, :rst]
  port :pf1_act => [:pf1_rpt_pe_latch, :act]
  port :func_sl_force => [:pf1_rpt_pe_latch, :force_t]
  port :func_sl_thold_0_b => [:pf1_rpt_pe_latch, :thold_b]
  port :d_mode_dc => [:pf1_rpt_pe_latch, :d_mode]
  port :sg_0 => [:pf1_rpt_pe_latch, :sg]
  port :delay_lclkr_dc => [:pf1_rpt_pe_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pf1_rpt_pe_latch, :mpw1_b]
  port :mpw2_dc_b => [:pf1_rpt_pe_latch, :mpw2_b]
  port :pf1_rpt_pe_latch_scin => [:pf1_rpt_pe_latch, :scin]
  port :ex8_rpt_pe_q => [:pf1_rpt_pe_latch, :din]
  port [:pf1_rpt_pe_latch, :scout] => :pf1_rpt_pe_latch_scout
  port [:pf1_rpt_pe_latch, :dout] => :pf1_rpt_pe_q

  instance :latch_pf1_thrd, TriRlmregP29
  port :vdd => [:latch_pf1_thrd, :vd]
  port :gnd => [:latch_pf1_thrd, :gd]
  port :clk => [:latch_pf1_thrd, :clk]
  port :rst => [:latch_pf1_thrd, :rst]
  port :pf1_act => [:latch_pf1_thrd, :act]
  port :func_sl_force => [:latch_pf1_thrd, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_thrd, :thold_b]
  port :d_mode_dc => [:latch_pf1_thrd, :d_mode]
  port :sg_0 => [:latch_pf1_thrd, :sg]
  port :delay_lclkr_dc => [:latch_pf1_thrd, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_thrd, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_thrd, :mpw2_b]
  port :latch_pf1_thrd_scin => [:latch_pf1_thrd, :scin]
  port :pf1_thrd_d => [:latch_pf1_thrd, :din]
  port [:latch_pf1_thrd, :scout] => :latch_pf1_thrd_scout
  port [:latch_pf1_thrd, :dout] => :pf1_thrd_q

  instance :latch_pf1_same_cline, TriRlmregP29
  port :vdd => [:latch_pf1_same_cline, :vd]
  port :gnd => [:latch_pf1_same_cline, :gd]
  port :clk => [:latch_pf1_same_cline, :clk]
  port :rst => [:latch_pf1_same_cline, :rst]
  port :pf1_act => [:latch_pf1_same_cline, :act]
  port :func_sl_force => [:latch_pf1_same_cline, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_same_cline, :thold_b]
  port :d_mode_dc => [:latch_pf1_same_cline, :d_mode]
  port :sg_0 => [:latch_pf1_same_cline, :sg]
  port :delay_lclkr_dc => [:latch_pf1_same_cline, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_same_cline, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_same_cline, :mpw2_b]
  port :latch_pf1_same_cline_scin => [:latch_pf1_same_cline, :scin]
  port :same_cline => [:latch_pf1_same_cline, :din]
  port [:latch_pf1_same_cline, :scout] => :latch_pf1_same_cline_scout
  port [:latch_pf1_same_cline, :dout] => :pf1_same_cline_q

  instance :latch_pf1_stride_too_small, TriRlmregP29
  port :vdd => [:latch_pf1_stride_too_small, :vd]
  port :gnd => [:latch_pf1_stride_too_small, :gd]
  port :clk => [:latch_pf1_stride_too_small, :clk]
  port :rst => [:latch_pf1_stride_too_small, :rst]
  port :pf1_act => [:latch_pf1_stride_too_small, :act]
  port :func_sl_force => [:latch_pf1_stride_too_small, :force_t]
  port :func_sl_thold_0_b => [:latch_pf1_stride_too_small, :thold_b]
  port :d_mode_dc => [:latch_pf1_stride_too_small, :d_mode]
  port :sg_0 => [:latch_pf1_stride_too_small, :sg]
  port :delay_lclkr_dc => [:latch_pf1_stride_too_small, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf1_stride_too_small, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf1_stride_too_small, :mpw2_b]
  port :latch_pf1_stride_too_small_scin => [:latch_pf1_stride_too_small, :scin]
  port :stride_too_small => [:latch_pf1_stride_too_small, :din]
  port [:latch_pf1_stride_too_small, :scout] => :latch_pf1_stride_too_small_scout
  port [:latch_pf1_stride_too_small, :dout] => :pf1_stride_too_small_q

  instance :latch_pf2_gen_pfetch, TriRlmregP29
  port :vdd => [:latch_pf2_gen_pfetch, :vd]
  port :gnd => [:latch_pf2_gen_pfetch, :gd]
  port :clk => [:latch_pf2_gen_pfetch, :clk]
  port :rst => [:latch_pf2_gen_pfetch, :rst]
  port :pf2_act => [:latch_pf2_gen_pfetch, :act]
  port :func_sl_force => [:latch_pf2_gen_pfetch, :force_t]
  port :func_sl_thold_0_b => [:latch_pf2_gen_pfetch, :thold_b]
  port :d_mode_dc => [:latch_pf2_gen_pfetch, :d_mode]
  port :sg_0 => [:latch_pf2_gen_pfetch, :sg]
  port :delay_lclkr_dc => [:latch_pf2_gen_pfetch, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf2_gen_pfetch, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf2_gen_pfetch, :mpw2_b]
  port :latch_pf2_gen_pfetch_scin => [:latch_pf2_gen_pfetch, :scin]
  port :generate_pfetch => [:latch_pf2_gen_pfetch, :din]
  port [:latch_pf2_gen_pfetch, :scout] => :latch_pf2_gen_pfetch_scout
  port [:latch_pf2_gen_pfetch, :dout] => :pf2_gen_pfetch_q

  instance :latch_pf2_rpt_stride, TriRlmregP94
  port :vdd => [:latch_pf2_rpt_stride, :vd]
  port :gnd => [:latch_pf2_rpt_stride, :gd]
  port :clk => [:latch_pf2_rpt_stride, :clk]
  port :rst => [:latch_pf2_rpt_stride, :rst]
  port :pf2_act => [:latch_pf2_rpt_stride, :act]
  port :func_sl_force => [:latch_pf2_rpt_stride, :force_t]
  port :func_sl_thold_0_b => [:latch_pf2_rpt_stride, :thold_b]
  port :d_mode_dc => [:latch_pf2_rpt_stride, :d_mode]
  port :sg_0 => [:latch_pf2_rpt_stride, :sg]
  port :delay_lclkr_dc => [:latch_pf2_rpt_stride, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf2_rpt_stride, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf2_rpt_stride, :mpw2_b]
  port :latch_pf2_rpt_stride_scin => [:latch_pf2_rpt_stride, :scin]
  port :pf2_next_stride_d => [:latch_pf2_rpt_stride, :din]
  port [:latch_pf2_rpt_stride, :scout] => :latch_pf2_rpt_stride_scout
  port [:latch_pf2_rpt_stride, :dout] => :pf2_stride_q

  instance :latch_pf2_data_ea, TriRlmregP232
  port :vdd => [:latch_pf2_data_ea, :vd]
  port :gnd => [:latch_pf2_data_ea, :gd]
  port :clk => [:latch_pf2_data_ea, :clk]
  port :rst => [:latch_pf2_data_ea, :rst]
  port :pf2_act => [:latch_pf2_data_ea, :act]
  port :func_sl_force => [:latch_pf2_data_ea, :force_t]
  port :func_sl_thold_0_b => [:latch_pf2_data_ea, :thold_b]
  port :d_mode_dc => [:latch_pf2_data_ea, :d_mode]
  port :sg_0 => [:latch_pf2_data_ea, :sg]
  port :delay_lclkr_dc => [:latch_pf2_data_ea, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf2_data_ea, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf2_data_ea, :mpw2_b]
  port :latch_pf2_data_ea_scin => [:latch_pf2_data_ea, :scin]
  port :pf2_data_ea_d => [:latch_pf2_data_ea, :din]
  port [:latch_pf2_data_ea, :scout] => :latch_pf2_data_ea_scout
  port [:latch_pf2_data_ea, :dout] => :pf2_data_ea_q

  instance :latch_pf2_iar, TriRlmregP32
  port :vdd => [:latch_pf2_iar, :vd]
  port :gnd => [:latch_pf2_iar, :gd]
  port :clk => [:latch_pf2_iar, :clk]
  port :rst => [:latch_pf2_iar, :rst]
  port :pf2_act => [:latch_pf2_iar, :act]
  port :func_sl_force => [:latch_pf2_iar, :force_t]
  port :func_sl_thold_0_b => [:latch_pf2_iar, :thold_b]
  port :d_mode_dc => [:latch_pf2_iar, :d_mode]
  port :sg_0 => [:latch_pf2_iar, :sg]
  port :delay_lclkr_dc => [:latch_pf2_iar, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf2_iar, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf2_iar, :mpw2_b]
  port :latch_pf2_iar_scin => [:latch_pf2_iar, :scin]
  port :pf1_iar_q => [:latch_pf2_iar, :din]
  port [:latch_pf2_iar, :scout] => :latch_pf2_iar_scout
  port [:latch_pf2_iar, :dout] => :pf2_iar_q

  instance :latch_pf2_pf_state, TriRlmregP13
  port :vdd => [:latch_pf2_pf_state, :vd]
  port :gnd => [:latch_pf2_pf_state, :gd]
  port :clk => [:latch_pf2_pf_state, :clk]
  port :rst => [:latch_pf2_pf_state, :rst]
  port :pf2_act => [:latch_pf2_pf_state, :act]
  port :func_sl_force => [:latch_pf2_pf_state, :force_t]
  port :func_sl_thold_0_b => [:latch_pf2_pf_state, :thold_b]
  port :d_mode_dc => [:latch_pf2_pf_state, :d_mode]
  port :sg_0 => [:latch_pf2_pf_state, :sg]
  port :delay_lclkr_dc => [:latch_pf2_pf_state, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf2_pf_state, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf2_pf_state, :mpw2_b]
  port :latch_pf2_pf_state_scin => [:latch_pf2_pf_state, :scin]
  port :pf2_next_state_d => [:latch_pf2_pf_state, :din]
  port [:latch_pf2_pf_state, :scout] => :latch_pf2_pf_state_scout
  port [:latch_pf2_pf_state, :dout] => :pf2_pf_state_q

  instance :latch_pf2_burst_cnt, TriRlmregP13
  port :vdd => [:latch_pf2_burst_cnt, :vd]
  port :gnd => [:latch_pf2_burst_cnt, :gd]
  port :clk => [:latch_pf2_burst_cnt, :clk]
  port :rst => [:latch_pf2_burst_cnt, :rst]
  port :pf2_act => [:latch_pf2_burst_cnt, :act]
  port :func_sl_force => [:latch_pf2_burst_cnt, :force_t]
  port :func_sl_thold_0_b => [:latch_pf2_burst_cnt, :thold_b]
  port :d_mode_dc => [:latch_pf2_burst_cnt, :d_mode]
  port :sg_0 => [:latch_pf2_burst_cnt, :sg]
  port :delay_lclkr_dc => [:latch_pf2_burst_cnt, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf2_burst_cnt, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf2_burst_cnt, :mpw2_b]
  port :latch_pf2_burst_cnt_scin => [:latch_pf2_burst_cnt, :scin]
  port :pf2_burst_cnt_d => [:latch_pf2_burst_cnt, :din]
  port [:latch_pf2_burst_cnt, :scout] => :latch_pf2_burst_cnt_scout
  port [:latch_pf2_burst_cnt, :dout] => :pf2_burst_cnt_q

  instance :latch_pf2_hits, TriRlmregP22
  port :vdd => [:latch_pf2_hits, :vd]
  port :gnd => [:latch_pf2_hits, :gd]
  port :clk => [:latch_pf2_hits, :clk]
  port :rst => [:latch_pf2_hits, :rst]
  port :pf2_act => [:latch_pf2_hits, :act]
  port :func_sl_force => [:latch_pf2_hits, :force_t]
  port :func_sl_thold_0_b => [:latch_pf2_hits, :thold_b]
  port :d_mode_dc => [:latch_pf2_hits, :d_mode]
  port :sg_0 => [:latch_pf2_hits, :sg]
  port :delay_lclkr_dc => [:latch_pf2_hits, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf2_hits, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf2_hits, :mpw2_b]
  port :latch_pf2_hits_scin => [:latch_pf2_hits, :scin]
  port :pf1_hits_q => [:latch_pf2_hits, :din]
  port [:latch_pf2_hits, :scout] => :latch_pf2_hits_scout
  port [:latch_pf2_hits, :dout] => :pf2_hits_q

  instance :pf2_rpt_pe_latch, TriRlmregP13
  port :vdd => [:pf2_rpt_pe_latch, :vd]
  port :gnd => [:pf2_rpt_pe_latch, :gd]
  port :clk => [:pf2_rpt_pe_latch, :clk]
  port :rst => [:pf2_rpt_pe_latch, :rst]
  port :pf2_act => [:pf2_rpt_pe_latch, :act]
  port :func_sl_force => [:pf2_rpt_pe_latch, :force_t]
  port :func_sl_thold_0_b => [:pf2_rpt_pe_latch, :thold_b]
  port :d_mode_dc => [:pf2_rpt_pe_latch, :d_mode]
  port :sg_0 => [:pf2_rpt_pe_latch, :sg]
  port :delay_lclkr_dc => [:pf2_rpt_pe_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pf2_rpt_pe_latch, :mpw1_b]
  port :mpw2_dc_b => [:pf2_rpt_pe_latch, :mpw2_b]
  port :pf2_rpt_pe_latch_scin => [:pf2_rpt_pe_latch, :scin]
  port :pf1_rpt_pe_q => [:pf2_rpt_pe_latch, :din]
  port [:pf2_rpt_pe_latch, :scout] => :pf2_rpt_pe_latch_scout
  port [:pf2_rpt_pe_latch, :dout] => :pf2_rpt_pe_q

  instance :latch_pf2_thrd, TriRlmregP29
  port :vdd => [:latch_pf2_thrd, :vd]
  port :gnd => [:latch_pf2_thrd, :gd]
  port :clk => [:latch_pf2_thrd, :clk]
  port :rst => [:latch_pf2_thrd, :rst]
  port :pf2_act => [:latch_pf2_thrd, :act]
  port :func_sl_force => [:latch_pf2_thrd, :force_t]
  port :func_sl_thold_0_b => [:latch_pf2_thrd, :thold_b]
  port :d_mode_dc => [:latch_pf2_thrd, :d_mode]
  port :sg_0 => [:latch_pf2_thrd, :sg]
  port :delay_lclkr_dc => [:latch_pf2_thrd, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf2_thrd, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf2_thrd, :mpw2_b]
  port :latch_pf2_thrd_scin => [:latch_pf2_thrd, :scin]
  port :pf1_thrd_q => [:latch_pf2_thrd, :din]
  port [:latch_pf2_thrd, :scout] => :latch_pf2_thrd_scout
  port [:latch_pf2_thrd, :dout] => :pf2_thrd_q

  instance :latch_rpt_lru, TriRlmregP26
  port :vdd => [:latch_rpt_lru, :vd]
  port :gnd => [:latch_rpt_lru, :gd]
  port :clk => [:latch_rpt_lru, :clk]
  port :rst => [:latch_rpt_lru, :rst]
  port :pf2_valid => [:latch_rpt_lru, :act]
  port :func_sl_force => [:latch_rpt_lru, :force_t]
  port :func_sl_thold_0_b => [:latch_rpt_lru, :thold_b]
  port :d_mode_dc => [:latch_rpt_lru, :d_mode]
  port :sg_0 => [:latch_rpt_lru, :sg]
  port :delay_lclkr_dc => [:latch_rpt_lru, :delay_lclkr]
  port :mpw1_dc_b => [:latch_rpt_lru, :mpw1_b]
  port :mpw2_dc_b => [:latch_rpt_lru, :mpw2_b]
  port :latch_rpt_lru_scin => [:latch_rpt_lru, :scin]
  port :rpt_lru_d => [:latch_rpt_lru, :din]
  port [:latch_rpt_lru, :scout] => :latch_rpt_lru_scout
  port [:latch_rpt_lru, :dout] => :rpt_lru_q

  instance :xhdl7_pfq_gen_0_pfq_stride_latch, TriRlmregP94
  port :vdd => [:xhdl7_pfq_gen_0_pfq_stride_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_0_pfq_stride_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_0_pfq_stride_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_0_pfq_stride_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_0_pfq_stride_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_0_pfq_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_0_pfq_stride_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_0_pfq_stride_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_0_pfq_stride_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_0_pfq_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_0_pfq_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_0_pfq_stride_latch, :mpw2_b]
  port :xhdl7_pfq_gen_0_pfq_stride_latch_scin => [:xhdl7_pfq_gen_0_pfq_stride_latch, :scin]
  port :xhdl7_pfq_gen_0_pfq_stride_latch_din => [:xhdl7_pfq_gen_0_pfq_stride_latch, :din]
  port [:xhdl7_pfq_gen_0_pfq_stride_latch, :scout] => :xhdl7_pfq_gen_0_pfq_stride_latch_scout
  port [:xhdl7_pfq_gen_0_pfq_stride_latch, :dout] => :xhdl7_pfq_gen_0_pfq_stride_latch_dout

  instance :xhdl7_pfq_gen_0_pfq_data_ea_latch, TriRlmregP232
  port :vdd => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :mpw2_b]
  port :xhdl7_pfq_gen_0_pfq_data_ea_latch_scin => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :scin]
  port :xhdl7_pfq_gen_0_pfq_data_ea_latch_din => [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :din]
  port [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :scout] => :xhdl7_pfq_gen_0_pfq_data_ea_latch_scout
  port [:xhdl7_pfq_gen_0_pfq_data_ea_latch, :dout] => :xhdl7_pfq_gen_0_pfq_data_ea_latch_dout

  instance :xhdl7_pfq_gen_0_pfq_thrd_latch, TriRlmregP29
  port :vdd => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :rst]
  port :tiup => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :mpw2_b]
  port :xhdl7_pfq_gen_0_pfq_thrd_latch_scin => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :scin]
  port :xhdl7_pfq_gen_0_pfq_thrd_latch_din => [:xhdl7_pfq_gen_0_pfq_thrd_latch, :din]
  port [:xhdl7_pfq_gen_0_pfq_thrd_latch, :scout] => :xhdl7_pfq_gen_0_pfq_thrd_latch_scout
  port [:xhdl7_pfq_gen_0_pfq_thrd_latch, :dout] => :xhdl7_pfq_gen_0_pfq_thrd_latch_dout

  instance :xhdl7_pfq_gen_0_pfq_dscr_latch, TriRlmregP22
  port :vdd => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :mpw2_b]
  port :xhdl7_pfq_gen_0_pfq_dscr_latch_scin => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :scin]
  port :xhdl7_pfq_gen_0_pfq_dscr_latch_din => [:xhdl7_pfq_gen_0_pfq_dscr_latch, :din]
  port [:xhdl7_pfq_gen_0_pfq_dscr_latch, :scout] => :xhdl7_pfq_gen_0_pfq_dscr_latch_scout
  port [:xhdl7_pfq_gen_0_pfq_dscr_latch, :dout] => :xhdl7_pfq_gen_0_pfq_dscr_latch_dout

  instance :xhdl7_pfq_gen_1_pfq_stride_latch, TriRlmregP94
  port :vdd => [:xhdl7_pfq_gen_1_pfq_stride_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_1_pfq_stride_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_1_pfq_stride_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_1_pfq_stride_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_1_pfq_stride_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_1_pfq_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_1_pfq_stride_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_1_pfq_stride_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_1_pfq_stride_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_1_pfq_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_1_pfq_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_1_pfq_stride_latch, :mpw2_b]
  port :xhdl7_pfq_gen_1_pfq_stride_latch_scin => [:xhdl7_pfq_gen_1_pfq_stride_latch, :scin]
  port :xhdl7_pfq_gen_1_pfq_stride_latch_din => [:xhdl7_pfq_gen_1_pfq_stride_latch, :din]
  port [:xhdl7_pfq_gen_1_pfq_stride_latch, :scout] => :xhdl7_pfq_gen_1_pfq_stride_latch_scout
  port [:xhdl7_pfq_gen_1_pfq_stride_latch, :dout] => :xhdl7_pfq_gen_1_pfq_stride_latch_dout

  instance :xhdl7_pfq_gen_1_pfq_data_ea_latch, TriRlmregP232
  port :vdd => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :mpw2_b]
  port :xhdl7_pfq_gen_1_pfq_data_ea_latch_scin => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :scin]
  port :xhdl7_pfq_gen_1_pfq_data_ea_latch_din => [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :din]
  port [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :scout] => :xhdl7_pfq_gen_1_pfq_data_ea_latch_scout
  port [:xhdl7_pfq_gen_1_pfq_data_ea_latch, :dout] => :xhdl7_pfq_gen_1_pfq_data_ea_latch_dout

  instance :xhdl7_pfq_gen_1_pfq_thrd_latch, TriRlmregP29
  port :vdd => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :rst]
  port :tiup => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :mpw2_b]
  port :xhdl7_pfq_gen_1_pfq_thrd_latch_scin => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :scin]
  port :xhdl7_pfq_gen_1_pfq_thrd_latch_din => [:xhdl7_pfq_gen_1_pfq_thrd_latch, :din]
  port [:xhdl7_pfq_gen_1_pfq_thrd_latch, :scout] => :xhdl7_pfq_gen_1_pfq_thrd_latch_scout
  port [:xhdl7_pfq_gen_1_pfq_thrd_latch, :dout] => :xhdl7_pfq_gen_1_pfq_thrd_latch_dout

  instance :xhdl7_pfq_gen_1_pfq_dscr_latch, TriRlmregP22
  port :vdd => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :mpw2_b]
  port :xhdl7_pfq_gen_1_pfq_dscr_latch_scin => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :scin]
  port :xhdl7_pfq_gen_1_pfq_dscr_latch_din => [:xhdl7_pfq_gen_1_pfq_dscr_latch, :din]
  port [:xhdl7_pfq_gen_1_pfq_dscr_latch, :scout] => :xhdl7_pfq_gen_1_pfq_dscr_latch_scout
  port [:xhdl7_pfq_gen_1_pfq_dscr_latch, :dout] => :xhdl7_pfq_gen_1_pfq_dscr_latch_dout

  instance :xhdl7_pfq_gen_2_pfq_stride_latch, TriRlmregP94
  port :vdd => [:xhdl7_pfq_gen_2_pfq_stride_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_2_pfq_stride_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_2_pfq_stride_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_2_pfq_stride_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_2_pfq_stride_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_2_pfq_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_2_pfq_stride_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_2_pfq_stride_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_2_pfq_stride_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_2_pfq_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_2_pfq_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_2_pfq_stride_latch, :mpw2_b]
  port :xhdl7_pfq_gen_2_pfq_stride_latch_scin => [:xhdl7_pfq_gen_2_pfq_stride_latch, :scin]
  port :xhdl7_pfq_gen_2_pfq_stride_latch_din => [:xhdl7_pfq_gen_2_pfq_stride_latch, :din]
  port [:xhdl7_pfq_gen_2_pfq_stride_latch, :scout] => :xhdl7_pfq_gen_2_pfq_stride_latch_scout
  port [:xhdl7_pfq_gen_2_pfq_stride_latch, :dout] => :xhdl7_pfq_gen_2_pfq_stride_latch_dout

  instance :xhdl7_pfq_gen_2_pfq_data_ea_latch, TriRlmregP232
  port :vdd => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :mpw2_b]
  port :xhdl7_pfq_gen_2_pfq_data_ea_latch_scin => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :scin]
  port :xhdl7_pfq_gen_2_pfq_data_ea_latch_din => [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :din]
  port [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :scout] => :xhdl7_pfq_gen_2_pfq_data_ea_latch_scout
  port [:xhdl7_pfq_gen_2_pfq_data_ea_latch, :dout] => :xhdl7_pfq_gen_2_pfq_data_ea_latch_dout

  instance :xhdl7_pfq_gen_2_pfq_thrd_latch, TriRlmregP29
  port :vdd => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :rst]
  port :tiup => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :mpw2_b]
  port :xhdl7_pfq_gen_2_pfq_thrd_latch_scin => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :scin]
  port :xhdl7_pfq_gen_2_pfq_thrd_latch_din => [:xhdl7_pfq_gen_2_pfq_thrd_latch, :din]
  port [:xhdl7_pfq_gen_2_pfq_thrd_latch, :scout] => :xhdl7_pfq_gen_2_pfq_thrd_latch_scout
  port [:xhdl7_pfq_gen_2_pfq_thrd_latch, :dout] => :xhdl7_pfq_gen_2_pfq_thrd_latch_dout

  instance :xhdl7_pfq_gen_2_pfq_dscr_latch, TriRlmregP22
  port :vdd => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :mpw2_b]
  port :xhdl7_pfq_gen_2_pfq_dscr_latch_scin => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :scin]
  port :xhdl7_pfq_gen_2_pfq_dscr_latch_din => [:xhdl7_pfq_gen_2_pfq_dscr_latch, :din]
  port [:xhdl7_pfq_gen_2_pfq_dscr_latch, :scout] => :xhdl7_pfq_gen_2_pfq_dscr_latch_scout
  port [:xhdl7_pfq_gen_2_pfq_dscr_latch, :dout] => :xhdl7_pfq_gen_2_pfq_dscr_latch_dout

  instance :xhdl7_pfq_gen_3_pfq_stride_latch, TriRlmregP94
  port :vdd => [:xhdl7_pfq_gen_3_pfq_stride_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_3_pfq_stride_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_3_pfq_stride_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_3_pfq_stride_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_3_pfq_stride_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_3_pfq_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_3_pfq_stride_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_3_pfq_stride_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_3_pfq_stride_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_3_pfq_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_3_pfq_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_3_pfq_stride_latch, :mpw2_b]
  port :xhdl7_pfq_gen_3_pfq_stride_latch_scin => [:xhdl7_pfq_gen_3_pfq_stride_latch, :scin]
  port :xhdl7_pfq_gen_3_pfq_stride_latch_din => [:xhdl7_pfq_gen_3_pfq_stride_latch, :din]
  port [:xhdl7_pfq_gen_3_pfq_stride_latch, :scout] => :xhdl7_pfq_gen_3_pfq_stride_latch_scout
  port [:xhdl7_pfq_gen_3_pfq_stride_latch, :dout] => :xhdl7_pfq_gen_3_pfq_stride_latch_dout

  instance :xhdl7_pfq_gen_3_pfq_data_ea_latch, TriRlmregP232
  port :vdd => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :mpw2_b]
  port :xhdl7_pfq_gen_3_pfq_data_ea_latch_scin => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :scin]
  port :xhdl7_pfq_gen_3_pfq_data_ea_latch_din => [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :din]
  port [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :scout] => :xhdl7_pfq_gen_3_pfq_data_ea_latch_scout
  port [:xhdl7_pfq_gen_3_pfq_data_ea_latch, :dout] => :xhdl7_pfq_gen_3_pfq_data_ea_latch_dout

  instance :xhdl7_pfq_gen_3_pfq_thrd_latch, TriRlmregP29
  port :vdd => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :rst]
  port :tiup => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :mpw2_b]
  port :xhdl7_pfq_gen_3_pfq_thrd_latch_scin => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :scin]
  port :xhdl7_pfq_gen_3_pfq_thrd_latch_din => [:xhdl7_pfq_gen_3_pfq_thrd_latch, :din]
  port [:xhdl7_pfq_gen_3_pfq_thrd_latch, :scout] => :xhdl7_pfq_gen_3_pfq_thrd_latch_scout
  port [:xhdl7_pfq_gen_3_pfq_thrd_latch, :dout] => :xhdl7_pfq_gen_3_pfq_thrd_latch_dout

  instance :xhdl7_pfq_gen_3_pfq_dscr_latch, TriRlmregP22
  port :vdd => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :mpw2_b]
  port :xhdl7_pfq_gen_3_pfq_dscr_latch_scin => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :scin]
  port :xhdl7_pfq_gen_3_pfq_dscr_latch_din => [:xhdl7_pfq_gen_3_pfq_dscr_latch, :din]
  port [:xhdl7_pfq_gen_3_pfq_dscr_latch, :scout] => :xhdl7_pfq_gen_3_pfq_dscr_latch_scout
  port [:xhdl7_pfq_gen_3_pfq_dscr_latch, :dout] => :xhdl7_pfq_gen_3_pfq_dscr_latch_dout

  instance :xhdl7_pfq_gen_4_pfq_stride_latch, TriRlmregP94
  port :vdd => [:xhdl7_pfq_gen_4_pfq_stride_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_4_pfq_stride_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_4_pfq_stride_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_4_pfq_stride_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_4_pfq_stride_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_4_pfq_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_4_pfq_stride_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_4_pfq_stride_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_4_pfq_stride_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_4_pfq_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_4_pfq_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_4_pfq_stride_latch, :mpw2_b]
  port :xhdl7_pfq_gen_4_pfq_stride_latch_scin => [:xhdl7_pfq_gen_4_pfq_stride_latch, :scin]
  port :xhdl7_pfq_gen_4_pfq_stride_latch_din => [:xhdl7_pfq_gen_4_pfq_stride_latch, :din]
  port [:xhdl7_pfq_gen_4_pfq_stride_latch, :scout] => :xhdl7_pfq_gen_4_pfq_stride_latch_scout
  port [:xhdl7_pfq_gen_4_pfq_stride_latch, :dout] => :xhdl7_pfq_gen_4_pfq_stride_latch_dout

  instance :xhdl7_pfq_gen_4_pfq_data_ea_latch, TriRlmregP232
  port :vdd => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :mpw2_b]
  port :xhdl7_pfq_gen_4_pfq_data_ea_latch_scin => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :scin]
  port :xhdl7_pfq_gen_4_pfq_data_ea_latch_din => [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :din]
  port [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :scout] => :xhdl7_pfq_gen_4_pfq_data_ea_latch_scout
  port [:xhdl7_pfq_gen_4_pfq_data_ea_latch, :dout] => :xhdl7_pfq_gen_4_pfq_data_ea_latch_dout

  instance :xhdl7_pfq_gen_4_pfq_thrd_latch, TriRlmregP29
  port :vdd => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :rst]
  port :tiup => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :mpw2_b]
  port :xhdl7_pfq_gen_4_pfq_thrd_latch_scin => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :scin]
  port :xhdl7_pfq_gen_4_pfq_thrd_latch_din => [:xhdl7_pfq_gen_4_pfq_thrd_latch, :din]
  port [:xhdl7_pfq_gen_4_pfq_thrd_latch, :scout] => :xhdl7_pfq_gen_4_pfq_thrd_latch_scout
  port [:xhdl7_pfq_gen_4_pfq_thrd_latch, :dout] => :xhdl7_pfq_gen_4_pfq_thrd_latch_dout

  instance :xhdl7_pfq_gen_4_pfq_dscr_latch, TriRlmregP22
  port :vdd => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :mpw2_b]
  port :xhdl7_pfq_gen_4_pfq_dscr_latch_scin => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :scin]
  port :xhdl7_pfq_gen_4_pfq_dscr_latch_din => [:xhdl7_pfq_gen_4_pfq_dscr_latch, :din]
  port [:xhdl7_pfq_gen_4_pfq_dscr_latch, :scout] => :xhdl7_pfq_gen_4_pfq_dscr_latch_scout
  port [:xhdl7_pfq_gen_4_pfq_dscr_latch, :dout] => :xhdl7_pfq_gen_4_pfq_dscr_latch_dout

  instance :xhdl7_pfq_gen_5_pfq_stride_latch, TriRlmregP94
  port :vdd => [:xhdl7_pfq_gen_5_pfq_stride_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_5_pfq_stride_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_5_pfq_stride_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_5_pfq_stride_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_5_pfq_stride_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_5_pfq_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_5_pfq_stride_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_5_pfq_stride_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_5_pfq_stride_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_5_pfq_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_5_pfq_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_5_pfq_stride_latch, :mpw2_b]
  port :xhdl7_pfq_gen_5_pfq_stride_latch_scin => [:xhdl7_pfq_gen_5_pfq_stride_latch, :scin]
  port :xhdl7_pfq_gen_5_pfq_stride_latch_din => [:xhdl7_pfq_gen_5_pfq_stride_latch, :din]
  port [:xhdl7_pfq_gen_5_pfq_stride_latch, :scout] => :xhdl7_pfq_gen_5_pfq_stride_latch_scout
  port [:xhdl7_pfq_gen_5_pfq_stride_latch, :dout] => :xhdl7_pfq_gen_5_pfq_stride_latch_dout

  instance :xhdl7_pfq_gen_5_pfq_data_ea_latch, TriRlmregP232
  port :vdd => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :mpw2_b]
  port :xhdl7_pfq_gen_5_pfq_data_ea_latch_scin => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :scin]
  port :xhdl7_pfq_gen_5_pfq_data_ea_latch_din => [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :din]
  port [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :scout] => :xhdl7_pfq_gen_5_pfq_data_ea_latch_scout
  port [:xhdl7_pfq_gen_5_pfq_data_ea_latch, :dout] => :xhdl7_pfq_gen_5_pfq_data_ea_latch_dout

  instance :xhdl7_pfq_gen_5_pfq_thrd_latch, TriRlmregP29
  port :vdd => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :rst]
  port :tiup => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :mpw2_b]
  port :xhdl7_pfq_gen_5_pfq_thrd_latch_scin => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :scin]
  port :xhdl7_pfq_gen_5_pfq_thrd_latch_din => [:xhdl7_pfq_gen_5_pfq_thrd_latch, :din]
  port [:xhdl7_pfq_gen_5_pfq_thrd_latch, :scout] => :xhdl7_pfq_gen_5_pfq_thrd_latch_scout
  port [:xhdl7_pfq_gen_5_pfq_thrd_latch, :dout] => :xhdl7_pfq_gen_5_pfq_thrd_latch_dout

  instance :xhdl7_pfq_gen_5_pfq_dscr_latch, TriRlmregP22
  port :vdd => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :mpw2_b]
  port :xhdl7_pfq_gen_5_pfq_dscr_latch_scin => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :scin]
  port :xhdl7_pfq_gen_5_pfq_dscr_latch_din => [:xhdl7_pfq_gen_5_pfq_dscr_latch, :din]
  port [:xhdl7_pfq_gen_5_pfq_dscr_latch, :scout] => :xhdl7_pfq_gen_5_pfq_dscr_latch_scout
  port [:xhdl7_pfq_gen_5_pfq_dscr_latch, :dout] => :xhdl7_pfq_gen_5_pfq_dscr_latch_dout

  instance :xhdl7_pfq_gen_6_pfq_stride_latch, TriRlmregP94
  port :vdd => [:xhdl7_pfq_gen_6_pfq_stride_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_6_pfq_stride_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_6_pfq_stride_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_6_pfq_stride_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_6_pfq_stride_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_6_pfq_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_6_pfq_stride_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_6_pfq_stride_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_6_pfq_stride_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_6_pfq_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_6_pfq_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_6_pfq_stride_latch, :mpw2_b]
  port :xhdl7_pfq_gen_6_pfq_stride_latch_scin => [:xhdl7_pfq_gen_6_pfq_stride_latch, :scin]
  port :xhdl7_pfq_gen_6_pfq_stride_latch_din => [:xhdl7_pfq_gen_6_pfq_stride_latch, :din]
  port [:xhdl7_pfq_gen_6_pfq_stride_latch, :scout] => :xhdl7_pfq_gen_6_pfq_stride_latch_scout
  port [:xhdl7_pfq_gen_6_pfq_stride_latch, :dout] => :xhdl7_pfq_gen_6_pfq_stride_latch_dout

  instance :xhdl7_pfq_gen_6_pfq_data_ea_latch, TriRlmregP232
  port :vdd => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :mpw2_b]
  port :xhdl7_pfq_gen_6_pfq_data_ea_latch_scin => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :scin]
  port :xhdl7_pfq_gen_6_pfq_data_ea_latch_din => [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :din]
  port [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :scout] => :xhdl7_pfq_gen_6_pfq_data_ea_latch_scout
  port [:xhdl7_pfq_gen_6_pfq_data_ea_latch, :dout] => :xhdl7_pfq_gen_6_pfq_data_ea_latch_dout

  instance :xhdl7_pfq_gen_6_pfq_thrd_latch, TriRlmregP29
  port :vdd => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :rst]
  port :tiup => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :mpw2_b]
  port :xhdl7_pfq_gen_6_pfq_thrd_latch_scin => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :scin]
  port :xhdl7_pfq_gen_6_pfq_thrd_latch_din => [:xhdl7_pfq_gen_6_pfq_thrd_latch, :din]
  port [:xhdl7_pfq_gen_6_pfq_thrd_latch, :scout] => :xhdl7_pfq_gen_6_pfq_thrd_latch_scout
  port [:xhdl7_pfq_gen_6_pfq_thrd_latch, :dout] => :xhdl7_pfq_gen_6_pfq_thrd_latch_dout

  instance :xhdl7_pfq_gen_6_pfq_dscr_latch, TriRlmregP22
  port :vdd => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :mpw2_b]
  port :xhdl7_pfq_gen_6_pfq_dscr_latch_scin => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :scin]
  port :xhdl7_pfq_gen_6_pfq_dscr_latch_din => [:xhdl7_pfq_gen_6_pfq_dscr_latch, :din]
  port [:xhdl7_pfq_gen_6_pfq_dscr_latch, :scout] => :xhdl7_pfq_gen_6_pfq_dscr_latch_scout
  port [:xhdl7_pfq_gen_6_pfq_dscr_latch, :dout] => :xhdl7_pfq_gen_6_pfq_dscr_latch_dout

  instance :xhdl7_pfq_gen_7_pfq_stride_latch, TriRlmregP94
  port :vdd => [:xhdl7_pfq_gen_7_pfq_stride_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_7_pfq_stride_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_7_pfq_stride_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_7_pfq_stride_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_7_pfq_stride_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_7_pfq_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_7_pfq_stride_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_7_pfq_stride_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_7_pfq_stride_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_7_pfq_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_7_pfq_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_7_pfq_stride_latch, :mpw2_b]
  port :xhdl7_pfq_gen_7_pfq_stride_latch_scin => [:xhdl7_pfq_gen_7_pfq_stride_latch, :scin]
  port :xhdl7_pfq_gen_7_pfq_stride_latch_din => [:xhdl7_pfq_gen_7_pfq_stride_latch, :din]
  port [:xhdl7_pfq_gen_7_pfq_stride_latch, :scout] => :xhdl7_pfq_gen_7_pfq_stride_latch_scout
  port [:xhdl7_pfq_gen_7_pfq_stride_latch, :dout] => :xhdl7_pfq_gen_7_pfq_stride_latch_dout

  instance :xhdl7_pfq_gen_7_pfq_data_ea_latch, TriRlmregP232
  port :vdd => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :mpw2_b]
  port :xhdl7_pfq_gen_7_pfq_data_ea_latch_scin => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :scin]
  port :xhdl7_pfq_gen_7_pfq_data_ea_latch_din => [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :din]
  port [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :scout] => :xhdl7_pfq_gen_7_pfq_data_ea_latch_scout
  port [:xhdl7_pfq_gen_7_pfq_data_ea_latch, :dout] => :xhdl7_pfq_gen_7_pfq_data_ea_latch_dout

  instance :xhdl7_pfq_gen_7_pfq_thrd_latch, TriRlmregP29
  port :vdd => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :rst]
  port :tiup => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :mpw2_b]
  port :xhdl7_pfq_gen_7_pfq_thrd_latch_scin => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :scin]
  port :xhdl7_pfq_gen_7_pfq_thrd_latch_din => [:xhdl7_pfq_gen_7_pfq_thrd_latch, :din]
  port [:xhdl7_pfq_gen_7_pfq_thrd_latch, :scout] => :xhdl7_pfq_gen_7_pfq_thrd_latch_scout
  port [:xhdl7_pfq_gen_7_pfq_thrd_latch, :dout] => :xhdl7_pfq_gen_7_pfq_thrd_latch_dout

  instance :xhdl7_pfq_gen_7_pfq_dscr_latch, TriRlmregP22
  port :vdd => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :vd]
  port :gnd => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :gd]
  port :clk => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :clk]
  port :rst => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :rst]
  port :pf2_act => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :act]
  port :func_sl_force => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :force_t]
  port :func_sl_thold_0_b => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :thold_b]
  port :d_mode_dc => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :d_mode]
  port :sg_0 => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :sg]
  port :delay_lclkr_dc => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :mpw1_b]
  port :mpw2_dc_b => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :mpw2_b]
  port :xhdl7_pfq_gen_7_pfq_dscr_latch_scin => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :scin]
  port :xhdl7_pfq_gen_7_pfq_dscr_latch_din => [:xhdl7_pfq_gen_7_pfq_dscr_latch, :din]
  port [:xhdl7_pfq_gen_7_pfq_dscr_latch, :scout] => :xhdl7_pfq_gen_7_pfq_dscr_latch_scout
  port [:xhdl7_pfq_gen_7_pfq_dscr_latch, :dout] => :xhdl7_pfq_gen_7_pfq_dscr_latch_dout

  instance :latch_pfq_dup_flag, TriRlmregP234
  port :vdd => [:latch_pfq_dup_flag, :vd]
  port :gnd => [:latch_pfq_dup_flag, :gd]
  port :clk => [:latch_pfq_dup_flag, :clk]
  port :rst => [:latch_pfq_dup_flag, :rst]
  port :pf2_act => [:latch_pfq_dup_flag, :act]
  port :func_sl_force => [:latch_pfq_dup_flag, :force_t]
  port :func_sl_thold_0_b => [:latch_pfq_dup_flag, :thold_b]
  port :d_mode_dc => [:latch_pfq_dup_flag, :d_mode]
  port :sg_0 => [:latch_pfq_dup_flag, :sg]
  port :delay_lclkr_dc => [:latch_pfq_dup_flag, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pfq_dup_flag, :mpw1_b]
  port :mpw2_dc_b => [:latch_pfq_dup_flag, :mpw2_b]
  port :latch_pfq_dup_flag_scin => [:latch_pfq_dup_flag, :scin]
  port :pfq_dup_flag_d => [:latch_pfq_dup_flag, :din]
  port [:latch_pfq_dup_flag, :scout] => :latch_pfq_dup_flag_scout
  port [:latch_pfq_dup_flag, :dout] => :pfq_dup_flag_q

  instance :pfq_full_latch, TriRlmlatchP
  port :vdd => [:pfq_full_latch, :vd]
  port :gnd => [:pfq_full_latch, :gd]
  port :clk => [:pfq_full_latch, :clk]
  port :rst => [:pfq_full_latch, :rst]
  port :tiup => [:pfq_full_latch, :act]
  port :func_sl_force => [:pfq_full_latch, :force_t]
  port :func_sl_thold_0_b => [:pfq_full_latch, :thold_b]
  port :d_mode_dc => [:pfq_full_latch, :d_mode]
  port :sg_0 => [:pfq_full_latch, :sg]
  port :delay_lclkr_dc => [:pfq_full_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pfq_full_latch, :mpw1_b]
  port :mpw2_dc_b => [:pfq_full_latch, :mpw2_b]
  port :pfq_full_latch_scin => [:pfq_full_latch, :scin]
  port :pfq_full_d => [:pfq_full_latch, :din]
  port [:pfq_full_latch, :scout] => :pfq_full_latch_scout
  port [:pfq_full_latch, :dout] => :pfq_full_q

  instance :pfq_wrt_ptr_latch, TriRlmregP22
  port :vdd => [:pfq_wrt_ptr_latch, :vd]
  port :gnd => [:pfq_wrt_ptr_latch, :gd]
  port :clk => [:pfq_wrt_ptr_latch, :clk]
  port :rst => [:pfq_wrt_ptr_latch, :rst]
  port :tiup => [:pfq_wrt_ptr_latch, :act]
  port :func_sl_force => [:pfq_wrt_ptr_latch, :force_t]
  port :func_sl_thold_0_b => [:pfq_wrt_ptr_latch, :thold_b]
  port :d_mode_dc => [:pfq_wrt_ptr_latch, :d_mode]
  port :sg_0 => [:pfq_wrt_ptr_latch, :sg]
  port :delay_lclkr_dc => [:pfq_wrt_ptr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pfq_wrt_ptr_latch, :mpw1_b]
  port :mpw2_dc_b => [:pfq_wrt_ptr_latch, :mpw2_b]
  port :pfq_wrt_ptr_latch_scin => [:pfq_wrt_ptr_latch, :scin]
  port :pfq_wrt_ptr_d => [:pfq_wrt_ptr_latch, :din]
  port [:pfq_wrt_ptr_latch, :scout] => :pfq_wrt_ptr_latch_scout
  port [:pfq_wrt_ptr_latch, :dout] => :pfq_wrt_ptr_q

  instance :latch_pf_state, TriRlmregP235
  port :vdd => [:latch_pf_state, :vd]
  port :gnd => [:latch_pf_state, :gd]
  port :clk => [:latch_pf_state, :clk]
  port :rst => [:latch_pf_state, :rst]
  port :tiup => [:latch_pf_state, :act]
  port :func_sl_force => [:latch_pf_state, :force_t]
  port :func_sl_thold_0_b => [:latch_pf_state, :thold_b]
  port :d_mode_dc => [:latch_pf_state, :d_mode]
  port :sg_0 => [:latch_pf_state, :sg]
  port :delay_lclkr_dc => [:latch_pf_state, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf_state, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf_state, :mpw2_b]
  port :latch_pf_state_scin => [:latch_pf_state, :scin]
  port :pf_nxt_state => [:latch_pf_state, :din]
  port [:latch_pf_state, :scout] => :latch_pf_state_scout
  port [:latch_pf_state, :dout] => :pf_state_q

  instance :latch_pf_count, TriRlmregP22
  port :vdd => [:latch_pf_count, :vd]
  port :gnd => [:latch_pf_count, :gd]
  port :clk => [:latch_pf_count, :clk]
  port :rst => [:latch_pf_count, :rst]
  port :tiup => [:latch_pf_count, :act]
  port :func_sl_force => [:latch_pf_count, :force_t]
  port :func_sl_thold_0_b => [:latch_pf_count, :thold_b]
  port :d_mode_dc => [:latch_pf_count, :d_mode]
  port :sg_0 => [:latch_pf_count, :sg]
  port :delay_lclkr_dc => [:latch_pf_count, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf_count, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf_count, :mpw2_b]
  port :latch_pf_count_scin => [:latch_pf_count, :scin]
  port :pf_count_d => [:latch_pf_count, :din]
  port [:latch_pf_count, :scout] => :latch_pf_count_scout
  port [:latch_pf_count, :dout] => :pf_count_q

  instance :pfq_rd_ptr_latch, TriRlmregP22
  port :vdd => [:pfq_rd_ptr_latch, :vd]
  port :gnd => [:pfq_rd_ptr_latch, :gd]
  port :clk => [:pfq_rd_ptr_latch, :clk]
  port :rst => [:pfq_rd_ptr_latch, :rst]
  port :tiup => [:pfq_rd_ptr_latch, :act]
  port :func_sl_force => [:pfq_rd_ptr_latch, :force_t]
  port :func_sl_thold_0_b => [:pfq_rd_ptr_latch, :thold_b]
  port :d_mode_dc => [:pfq_rd_ptr_latch, :d_mode]
  port :sg_0 => [:pfq_rd_ptr_latch, :sg]
  port :delay_lclkr_dc => [:pfq_rd_ptr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pfq_rd_ptr_latch, :mpw1_b]
  port :mpw2_dc_b => [:pfq_rd_ptr_latch, :mpw2_b]
  port :pfq_rd_ptr_latch_scin => [:pfq_rd_ptr_latch, :scin]
  port :pfq_rd_ptr_d => [:pfq_rd_ptr_latch, :din]
  port [:pfq_rd_ptr_latch, :scout] => :pfq_rd_ptr_latch_scout
  port [:pfq_rd_ptr_latch, :dout] => :pfq_rd_ptr_q

  instance :pf3_stride_latch, TriRlmregP94
  port :vdd => [:pf3_stride_latch, :vd]
  port :gnd => [:pf3_stride_latch, :gd]
  port :clk => [:pf3_stride_latch, :clk]
  port :rst => [:pf3_stride_latch, :rst]
  port :pf3_act => [:pf3_stride_latch, :act]
  port :func_sl_force => [:pf3_stride_latch, :force_t]
  port :func_sl_thold_0_b => [:pf3_stride_latch, :thold_b]
  port :d_mode_dc => [:pf3_stride_latch, :d_mode]
  port :sg_0 => [:pf3_stride_latch, :sg]
  port :delay_lclkr_dc => [:pf3_stride_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pf3_stride_latch, :mpw1_b]
  port :mpw2_dc_b => [:pf3_stride_latch, :mpw2_b]
  port :pf3_stride_latch_scin => [:pf3_stride_latch, :scin]
  port :pf3_stride_d => [:pf3_stride_latch, :din]
  port [:pf3_stride_latch, :scout] => :pf3_stride_latch_scout
  port [:pf3_stride_latch, :dout] => :pf3_stride_q

  instance :latch_pf3_req_addr, TriRlmregP232
  port :vdd => [:latch_pf3_req_addr, :vd]
  port :gnd => [:latch_pf3_req_addr, :gd]
  port :clk => [:latch_pf3_req_addr, :clk]
  port :rst => [:latch_pf3_req_addr, :rst]
  port :pf3_act => [:latch_pf3_req_addr, :act]
  port :func_sl_force => [:latch_pf3_req_addr, :force_t]
  port :func_sl_thold_0_b => [:latch_pf3_req_addr, :thold_b]
  port :d_mode_dc => [:latch_pf3_req_addr, :d_mode]
  port :sg_0 => [:latch_pf3_req_addr, :sg]
  port :delay_lclkr_dc => [:latch_pf3_req_addr, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf3_req_addr, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf3_req_addr, :mpw2_b]
  port :latch_pf3_req_addr_scin => [:latch_pf3_req_addr, :scin]
  port :pf3_req_addr_d => [:latch_pf3_req_addr, :din]
  port [:latch_pf3_req_addr, :scout] => :latch_pf3_req_addr_scout
  port [:latch_pf3_req_addr, :dout] => :pf3_req_addr_q

  instance :latch_pf3_req_val, TriRlmregP29
  port :vdd => [:latch_pf3_req_val, :vd]
  port :gnd => [:latch_pf3_req_val, :gd]
  port :clk => [:latch_pf3_req_val, :clk]
  port :rst => [:latch_pf3_req_val, :rst]
  port :pf3_act => [:latch_pf3_req_val, :act]
  port :func_sl_force => [:latch_pf3_req_val, :force_t]
  port :func_sl_thold_0_b => [:latch_pf3_req_val, :thold_b]
  port :d_mode_dc => [:latch_pf3_req_val, :d_mode]
  port :sg_0 => [:latch_pf3_req_val, :sg]
  port :delay_lclkr_dc => [:latch_pf3_req_val, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf3_req_val, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf3_req_val, :mpw2_b]
  port :latch_pf3_req_val_scin => [:latch_pf3_req_val, :scin]
  port :pf3_req_val_d => [:latch_pf3_req_val, :din]
  port [:latch_pf3_req_val, :scout] => :latch_pf3_req_val_scout
  port [:latch_pf3_req_val, :dout] => :pf3_req_val_q

  instance :latch_pf3_thrd, TriRlmregP29
  port :vdd => [:latch_pf3_thrd, :vd]
  port :gnd => [:latch_pf3_thrd, :gd]
  port :clk => [:latch_pf3_thrd, :clk]
  port :rst => [:latch_pf3_thrd, :rst]
  port :pf3_act => [:latch_pf3_thrd, :act]
  port :func_sl_force => [:latch_pf3_thrd, :force_t]
  port :func_sl_thold_0_b => [:latch_pf3_thrd, :thold_b]
  port :d_mode_dc => [:latch_pf3_thrd, :d_mode]
  port :sg_0 => [:latch_pf3_thrd, :sg]
  port :delay_lclkr_dc => [:latch_pf3_thrd, :delay_lclkr]
  port :mpw1_dc_b => [:latch_pf3_thrd, :mpw1_b]
  port :mpw2_dc_b => [:latch_pf3_thrd, :mpw2_b]
  port :latch_pf3_thrd_scin => [:latch_pf3_thrd, :scin]
  port :pf3_thrd_d => [:latch_pf3_thrd, :din]
  port [:latch_pf3_thrd, :scout] => :latch_pf3_thrd_scout
  port [:latch_pf3_thrd, :dout] => :pf3_thrd_q

  behavior do
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    value1 <= lit(1, width: 32)
    value2 <= lit(2, width: 32)
    pf_dscr_reg <= cat(spr_pf_spr_dscr_lsd, spr_pf_spr_dscr_snse, spr_pf_spr_dscr_sse, spr_pf_spr_dscr_dpfd)
    pfetch_dis_thrd <= (pf_dscr_reg[5] | (pf_dscr_reg[2..1] == lit(0, width: 2)))
    ex6_pf_disable <= (pfetch_dis_thrd & ex6_thrd_q)
    pf1_disable <= (pfetch_dis_thrd & pf1_thrd_q)
    pf1_dscr <= ((pf_dscr_reg & pf1_thrd_q.replicate(6)) | lit(0, width: 6))
    rv_i0_vld_d <= rv_lq_rv1_i0_vld
    rv_i1_vld_d <= rv_lq_rv1_i1_vld
    _new_itag_i0_val_1 = (reduce_or((rv_i0_vld_q & (~(((cp_flush_q | cp_flush2_q) | cp_flush3_q) | cp_flush4_q)))) & rv_i0_rte_lq_q)
    new_itag_i0_val <= (_new_itag_i0_val_1 & rv_i0_isLoad_q)
    _new_itag_i1_val_2 = (reduce_or((rv_i1_vld_q & (~(((cp_flush_q | cp_flush2_q) | cp_flush3_q) | cp_flush4_q)))) & rv_i1_rte_lq_q)
    new_itag_i1_val <= (_new_itag_i1_val_2 & rv_i1_isLoad_q)
    pf_iar_val_for_i1 <= (pf_iar_tbl_val_q | pf_iar_i0_wen)
    _ex5_iar_3 = ((ex5_itag_match_15_15.replicate(12) & xhdl4_pf_iar_table_0_pf_iar_tbl_latch_dout) | lit(0, width: 12))
    _ex5_iar_4 = ((ex5_itag_match_14_14.replicate(12) & xhdl4_pf_iar_table_1_pf_iar_tbl_latch_dout) | _ex5_iar_3)
    _ex5_iar_5 = ((ex5_itag_match_13_13.replicate(12) & xhdl4_pf_iar_table_2_pf_iar_tbl_latch_dout) | _ex5_iar_4)
    _ex5_iar_6 = ((ex5_itag_match_12_12.replicate(12) & xhdl4_pf_iar_table_3_pf_iar_tbl_latch_dout) | _ex5_iar_5)
    _ex5_iar_7 = ((ex5_itag_match_11_11.replicate(12) & xhdl4_pf_iar_table_4_pf_iar_tbl_latch_dout) | _ex5_iar_6)
    _ex5_iar_8 = ((ex5_itag_match_10_10.replicate(12) & xhdl4_pf_iar_table_5_pf_iar_tbl_latch_dout) | _ex5_iar_7)
    _ex5_iar_9 = ((ex5_itag_match_8_8.replicate(12) & xhdl4_pf_iar_table_7_pf_iar_tbl_latch_dout) | ((ex5_itag_match_9_9.replicate(12) & xhdl4_pf_iar_table_6_pf_iar_tbl_latch_dout) | _ex5_iar_8))
    _ex5_iar_10 = ((ex5_itag_match_6_6.replicate(12) & xhdl4_pf_iar_table_9_pf_iar_tbl_latch_dout) | ((ex5_itag_match_7_7.replicate(12) & xhdl4_pf_iar_table_8_pf_iar_tbl_latch_dout) | _ex5_iar_9))
    _ex5_iar_11 = ((ex5_itag_match_5_5.replicate(12) & xhdl4_pf_iar_table_10_pf_iar_tbl_latch_dout) | _ex5_iar_10)
    _ex5_iar_12 = ((ex5_itag_match_4_4.replicate(12) & xhdl4_pf_iar_table_11_pf_iar_tbl_latch_dout) | _ex5_iar_11)
    _ex5_iar_13 = ((ex5_itag_match_3_3.replicate(12) & xhdl4_pf_iar_table_12_pf_iar_tbl_latch_dout) | _ex5_iar_12)
    _ex5_iar_14 = ((ex5_itag_match_2_2.replicate(12) & xhdl4_pf_iar_table_13_pf_iar_tbl_latch_dout) | _ex5_iar_13)
    _ex5_iar_15 = ((ex5_itag_match_1_1.replicate(12) & xhdl4_pf_iar_table_14_pf_iar_tbl_latch_dout) | _ex5_iar_14)
    ex5_iar <= ((ex5_itag_match_0_0.replicate(12) & xhdl4_pf_iar_table_15_pf_iar_tbl_latch_dout) | _ex5_iar_15)
    ex6_pf_act <= (dcc_pf_ex5_act | ex6_req_val_4pf_q)
    ex7_pf_act <= ((ex6_req_val_4pf_q & (~ex6_pf_disable)) | ex7_req_val_4pf_q)
    ex8_pf_act <= (ex7_req_val_4pf_q | ex8_req_val_4pf_q)
    pf1_act <= (ex8_req_val_4pf_q | pf1_req_val_4pf_q)
    pf2_act <= (pf1_req_val_4pf_q | pf2_req_val_4pf_q)
    ex7_req_val_4pf_d <= (ex6_req_val_4pf_q & (~ex6_pf_disable))
    pf2_req_val_4pf_d <= (pf1_req_val_4pf_q & (~pf1_stride_too_small_q))
    ex5_valid_loadmiss <= (dcc_pf_ex5_loadmiss & dcc_pf_ex5_req_val_4pf)
    rpt_rd_addr <= ex5_iar[4..0]
    byp_act <= (rpt_wen[1] | rpt_wen[0])
    byp1_act <= reduce_or(byp_rpt_ary_q)
    byp_rpt_ary_d <= (~rpt_rd_act)
    byp1_rpt_ary_d <= byp_rpt_ary_q
    rpt_byp_dat_d <= rpt_data_in
    rpt_byp_dat1_d <= rpt_byp_dat_q
    ex7_rpt_entry0 <= mux((byp1_rpt_ary_q[1] == lit(1, width: 1)), rpt_byp_dat1_q, rpt_data_out[139..70])
    ex7_rpt_entry1 <= mux((byp1_rpt_ary_q[0] == lit(1, width: 1)), rpt_byp_dat1_q, rpt_data_out[69..0])
    ex7_rpt_entry0_pe <= reduce_or((ex7_rpt_entry0_par ^ ex7_rpt_entry0[11..4]))
    ex7_rpt_entry1_pe <= reduce_or((ex7_rpt_entry1_par ^ ex7_rpt_entry1[11..4]))
    _entry0_hit_16 = (((ex7_rpt_entry0[69] & ex7_req_val_4pf_q) & (~ex7_rpt_entry0_pe)) & (ex7_iar_q[11..5] == ex7_rpt_entry0[24..18]))
    entry0_hit <= (_entry0_hit_16 & (ex7_thrd_q == ex7_rpt_entry0[12]))
    _entry1_hit_17 = (((ex7_rpt_entry1[69] & ex7_req_val_4pf_q) & (~ex7_rpt_entry1_pe)) & (ex7_iar_q[11..5] == ex7_rpt_entry1[24..18]))
    entry1_hit <= (_entry1_hit_17 & (ex7_thrd_q == ex7_rpt_entry1[12]))
    ex7_rpt_entry_mux <= mux((entry0_hit == lit(1, width: 1)), ex7_rpt_entry0[69..13], mux((entry1_hit == lit(1, width: 1)), ex7_rpt_entry1[69..13], new_rpt_entry))
    ex8_pf_hits_d <= cat(entry0_hit, entry1_hit, ex7_loadmiss_q)
    ex8_rpt_pe_d <= cat(ex7_rpt_entry0_pe, ex7_rpt_entry1_pe)
    ex8_pfetch_pe_d <= (ex7_req_val_4pf_q & (ex7_rpt_entry0_pe | ex7_rpt_entry1_pe))
    new_stride_prelim <= (ex8_eff_addr_q[21..0] - ex8_last_dat_addr_q)
    same_cline <= (ex8_eff_addr_q[21..2] == ex8_last_dat_addr_q[21..2])
    _stride_too_small_18 = (((new_stride_prelim == lit(0, width: 22)) | (new_stride_prelim == lit(1, width: 22))) | (new_stride_prelim == lit(0x3fffff, width: 22)))
    stride_too_small <= (_stride_too_small_18 & (ex8_pf_hits_q[2] | ex8_pf_hits_q[1]))
    stride_lessthan_cline_pos <= ((new_stride_prelim == lit(2, width: 22)) | (new_stride_prelim == lit(3, width: 22)))
    stride_lessthan_cline_neg <= ((new_stride_prelim == lit(0x3ffffe, width: 22)) | (new_stride_prelim == lit(0x3ffffd, width: 22)))
    _pf1_new_stride_d_19 = mux((stride_lessthan_cline_neg == lit(1, width: 1)), lit(0x3ffffc, width: 22), new_stride_prelim)
    pf1_new_stride_d <= mux((stride_lessthan_cline_pos == lit(1, width: 1)), lit(4, width: 22), _pf1_new_stride_d_19)
    pf1_iar_d <= ex8_iar_q
    pf1_data_ea_d <= ex8_eff_addr_q
    pf1_pf_state_d <= ex8_pf_state_q
    pf1_burst_cnt_d <= ex8_burst_cnt_q
    pf1_dup_flag_d <= ex8_dup_flag_q
    pf1_hits_d <= ex8_pf_hits_q
    pf1_thrd_d <= ex8_thrd_q
    stride_match <= (pf1_new_stride_q == pf1_rpt_stride_q)
    _generate_pfetch_20 = ((~(pf1_pf_state_q == lit(3, width: 2))) & (stride_match | ((pf1_burst_cnt_q == lit(3, width: 2)) & (pf1_pf_state_q == lit(0, width: 2)))))
    generate_pfetch <= ((_generate_pfetch_20 & (~(pf1_hits_q[2..1] == lit(0, width: 2)))) & (~pf1_stride_too_small_q))
    nxt_state_cntrl <= cat(stride_match, pf1_pf_state_q)
    pf1_update_state <= case_expr(nxt_state_cntrl, {
      4 => lit(0, width: 2),
      5 => lit(0, width: 2),
      6 => lit(0, width: 2),
      7 => lit(2, width: 2),
      0 => lit(1, width: 2),
      1 => lit(2, width: 2)
    }, default: lit(3, width: 2), width: 2)
    pf2_next_state_d <= mux((pf1_hits_q[2..1] == lit(0, width: 2)), lit(1, width: 2), pf1_update_state)
    pf2_next_stride_d <= mux((((~stride_match) & (~(pf1_pf_state_q == lit(0, width: 2)))) == lit(1, width: 1)), pf1_new_stride_q, pf1_rpt_stride_q)
    burst_cnt_inc <= case_expr(pf1_burst_cnt_q, {
      0 => lit(1, width: 2),
      1 => lit(2, width: 2)
    }, default: lit(3, width: 2), width: 2)
    _pf2_burst_cnt_d_21 = mux((((pf1_pf_state_q == lit(1, width: 2)) & (~stride_match)) == lit(1, width: 1)), lit(0, width: 2), pf1_burst_cnt_q)
    pf2_burst_cnt_d <= mux((((pf1_pf_state_q == lit(1, width: 2)) & stride_match) == lit(1, width: 1)), burst_cnt_inc, _pf2_burst_cnt_d_21)
    pf2_data_ea_d <= pf1_data_ea_q
    pf2_valid <= pf2_req_val_4pf_q
    rpt_wrt_addr <= pf2_iar_q[4..0]
    _old_rpt_lru_22 = ((rpt_lru_q[30] & (pf2_iar_q[4..0] == lit(1, width: 5))) | (rpt_lru_q[31] & (pf2_iar_q[4..0] == lit(0, width: 5))))
    _old_rpt_lru_23 = ((rpt_lru_q[28] & (pf2_iar_q[4..0] == lit(3, width: 5))) | ((rpt_lru_q[29] & (pf2_iar_q[4..0] == lit(2, width: 5))) | _old_rpt_lru_22))
    _old_rpt_lru_24 = ((rpt_lru_q[26] & (pf2_iar_q[4..0] == lit(5, width: 5))) | ((rpt_lru_q[27] & (pf2_iar_q[4..0] == lit(4, width: 5))) | _old_rpt_lru_23))
    _old_rpt_lru_25 = ((rpt_lru_q[24] & (pf2_iar_q[4..0] == lit(7, width: 5))) | ((rpt_lru_q[25] & (pf2_iar_q[4..0] == lit(6, width: 5))) | _old_rpt_lru_24))
    _old_rpt_lru_26 = ((rpt_lru_q[22] & (pf2_iar_q[4..0] == lit(9, width: 5))) | ((rpt_lru_q[23] & (pf2_iar_q[4..0] == lit(8, width: 5))) | _old_rpt_lru_25))
    _old_rpt_lru_27 = ((rpt_lru_q[20] & (pf2_iar_q[4..0] == lit(11, width: 5))) | ((rpt_lru_q[21] & (pf2_iar_q[4..0] == lit(10, width: 5))) | _old_rpt_lru_26))
    _old_rpt_lru_28 = ((rpt_lru_q[18] & (pf2_iar_q[4..0] == lit(13, width: 5))) | ((rpt_lru_q[19] & (pf2_iar_q[4..0] == lit(12, width: 5))) | _old_rpt_lru_27))
    _old_rpt_lru_29 = ((rpt_lru_q[16] & (pf2_iar_q[4..0] == lit(15, width: 5))) | ((rpt_lru_q[17] & (pf2_iar_q[4..0] == lit(14, width: 5))) | _old_rpt_lru_28))
    _old_rpt_lru_30 = ((rpt_lru_q[14] & (pf2_iar_q[4..0] == lit(17, width: 5))) | ((rpt_lru_q[15] & (pf2_iar_q[4..0] == lit(16, width: 5))) | _old_rpt_lru_29))
    _old_rpt_lru_31 = ((rpt_lru_q[12] & (pf2_iar_q[4..0] == lit(19, width: 5))) | ((rpt_lru_q[13] & (pf2_iar_q[4..0] == lit(18, width: 5))) | _old_rpt_lru_30))
    _old_rpt_lru_32 = ((rpt_lru_q[10] & (pf2_iar_q[4..0] == lit(21, width: 5))) | ((rpt_lru_q[11] & (pf2_iar_q[4..0] == lit(20, width: 5))) | _old_rpt_lru_31))
    _old_rpt_lru_33 = ((rpt_lru_q[8] & (pf2_iar_q[4..0] == lit(23, width: 5))) | ((rpt_lru_q[9] & (pf2_iar_q[4..0] == lit(22, width: 5))) | _old_rpt_lru_32))
    _old_rpt_lru_34 = ((rpt_lru_q[6] & (pf2_iar_q[4..0] == lit(25, width: 5))) | ((rpt_lru_q[7] & (pf2_iar_q[4..0] == lit(24, width: 5))) | _old_rpt_lru_33))
    _old_rpt_lru_35 = ((rpt_lru_q[4] & (pf2_iar_q[4..0] == lit(27, width: 5))) | ((rpt_lru_q[5] & (pf2_iar_q[4..0] == lit(26, width: 5))) | _old_rpt_lru_34))
    _old_rpt_lru_36 = ((rpt_lru_q[2] & (pf2_iar_q[4..0] == lit(29, width: 5))) | ((rpt_lru_q[3] & (pf2_iar_q[4..0] == lit(28, width: 5))) | _old_rpt_lru_35))
    old_rpt_lru <= ((rpt_lru_q[0] & (pf2_iar_q[4..0] == lit(31, width: 5))) | ((rpt_lru_q[1] & (pf2_iar_q[4..0] == lit(30, width: 5))) | _old_rpt_lru_36))
    new_rpt_lru <= case_expr(pf2_hits_q[2..1], {
      1 => lit(0, width: 1),
      2 => lit(1, width: 1)
    }, default: (~old_rpt_lru), width: 1)
    xhdl6_rpt_lru_gen_0_iDummy <= lit(0, width: 5)
    xhdl6_rpt_lru_gen_1_iDummy <= lit(1, width: 5)
    xhdl6_rpt_lru_gen_2_iDummy <= lit(2, width: 5)
    xhdl6_rpt_lru_gen_3_iDummy <= lit(3, width: 5)
    xhdl6_rpt_lru_gen_4_iDummy <= lit(4, width: 5)
    xhdl6_rpt_lru_gen_5_iDummy <= lit(5, width: 5)
    xhdl6_rpt_lru_gen_6_iDummy <= lit(6, width: 5)
    xhdl6_rpt_lru_gen_7_iDummy <= lit(7, width: 5)
    xhdl6_rpt_lru_gen_8_iDummy <= lit(8, width: 5)
    xhdl6_rpt_lru_gen_9_iDummy <= lit(9, width: 5)
    xhdl6_rpt_lru_gen_10_iDummy <= lit(10, width: 5)
    xhdl6_rpt_lru_gen_11_iDummy <= lit(11, width: 5)
    xhdl6_rpt_lru_gen_12_iDummy <= lit(12, width: 5)
    xhdl6_rpt_lru_gen_13_iDummy <= lit(13, width: 5)
    xhdl6_rpt_lru_gen_14_iDummy <= lit(14, width: 5)
    xhdl6_rpt_lru_gen_15_iDummy <= lit(15, width: 5)
    xhdl6_rpt_lru_gen_16_iDummy <= lit(16, width: 5)
    xhdl6_rpt_lru_gen_17_iDummy <= lit(17, width: 5)
    xhdl6_rpt_lru_gen_18_iDummy <= lit(18, width: 5)
    xhdl6_rpt_lru_gen_19_iDummy <= lit(19, width: 5)
    xhdl6_rpt_lru_gen_20_iDummy <= lit(20, width: 5)
    xhdl6_rpt_lru_gen_21_iDummy <= lit(21, width: 5)
    xhdl6_rpt_lru_gen_22_iDummy <= lit(22, width: 5)
    xhdl6_rpt_lru_gen_23_iDummy <= lit(23, width: 5)
    xhdl6_rpt_lru_gen_24_iDummy <= lit(24, width: 5)
    xhdl6_rpt_lru_gen_25_iDummy <= lit(25, width: 5)
    xhdl6_rpt_lru_gen_26_iDummy <= lit(26, width: 5)
    xhdl6_rpt_lru_gen_27_iDummy <= lit(27, width: 5)
    xhdl6_rpt_lru_gen_28_iDummy <= lit(28, width: 5)
    xhdl6_rpt_lru_gen_29_iDummy <= lit(29, width: 5)
    xhdl6_rpt_lru_gen_30_iDummy <= lit(30, width: 5)
    xhdl6_rpt_lru_gen_31_iDummy <= lit(31, width: 5)
    _rpt_wen_37 = mux(((pf2_valid & (~new_rpt_lru)) == lit(1, width: 1)), lit(1, width: 2), mux(((pf2_valid & new_rpt_lru) == lit(1, width: 1)), lit(2, width: 2), lit(0, width: 2)))
    rpt_wen <= mux(reduce_or(pf2_rpt_pe_q), pf2_rpt_pe_q, _rpt_wen_37)
    pfq_wrt_ptr_plus1 <= (pfq_wrt_ptr_q + value1[2..0]).resize(3)
    _pfq_full_d_38 = (((pfq_wrt_ptr_plus1 == pfq_rd_ptr_q) & pfq_wrt_val) | (pfq_full_q & (~(pfq_wrt_ptr_plus1 == pfq_rd_ptr_q))))
    pfq_full_d <= (_pfq_full_d_38 & (~ctl_pf_clear_queue))
    pfq_wrt_val <= (((generate_pfetch & (~(pf1_dup_flag_q & pf1_same_cline_q))) & (~pfq_full_q)) & (~pf1_disable))
    pfq_wrt_ptr_d <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 3), mux((pfq_wrt_val == lit(1, width: 1)), pfq_wrt_ptr_plus1, pfq_wrt_ptr_q))
    pf1_new_data_ea <= (pf1_data_ea_q + cat(pf1_rpt_stride_q[21].replicate(38), pf1_rpt_stride_q)).resize(60)
    xhdl7_pfq_gen_0_iDummy <= lit(0, width: 3)
    xhdl7_pfq_gen_1_iDummy <= lit(1, width: 3)
    xhdl7_pfq_gen_2_iDummy <= lit(2, width: 3)
    xhdl7_pfq_gen_3_iDummy <= lit(3, width: 3)
    xhdl7_pfq_gen_4_iDummy <= lit(4, width: 3)
    xhdl7_pfq_gen_5_iDummy <= lit(5, width: 3)
    xhdl7_pfq_gen_6_iDummy <= lit(6, width: 3)
    xhdl7_pfq_gen_7_iDummy <= lit(7, width: 3)
    pf_rd_val <= (((~(pfq_wrt_ptr_q == pfq_rd_ptr_q)) | pfq_full_q) & (~ctl_pf_clear_queue))
    _pf_empty_39 = (((~pfq_thrd_v) & (~(ex6_req_val_4pf_q.replicate(1) & ex6_thrd_q))) & (~(ex7_req_val_4pf_q.replicate(1) & ex7_thrd_q)))
    _pf_empty_40 = ((_pf_empty_39 & (~(ex8_req_val_4pf_q.replicate(1) & ex8_thrd_q))) & (~(pf1_req_val_4pf_q.replicate(1) & pf1_thrd_q)))
    pf_empty <= (_pf_empty_40 & (~(pf2_req_val_4pf_q.replicate(1) & pf2_thrd_q)))
    pf_idle <= pf_state_q[0]
    pf_gen <= pf_state_q[4]
    pf_send <= pf_state_q[3]
    pf_next <= pf_state_q[2]
    pf_done <= pf_state_q[1]
    pf_nxt_idle <= mux((pf_done == lit(1, width: 1)), lit(1, width: 1), mux((pf_idle == lit(1, width: 1)), (~(pf_rd_val == lit(1, width: 1))), lit(0, width: 1)))
    pf_nxt_gen <= mux((pf_idle == lit(1, width: 1)), (pf_rd_val == lit(1, width: 1)), lit(0, width: 1))
    _pf_nxt_send_41 = mux((dec_pf_ack == lit(1, width: 1)), mux((pf_gen == lit(1, width: 1)), (block_dup_pfetch == lit(0, width: 1)), lit(0, width: 1)), lit(1, width: 1))
    _pf_nxt_send_42 = mux((pf_send == lit(1, width: 1)), _pf_nxt_send_41, mux((pf_gen == lit(1, width: 1)), (block_dup_pfetch == lit(0, width: 1)), lit(0, width: 1)))
    _pf_nxt_send_43 = mux((pf_count_q == lit(0, width: 3)), _pf_nxt_send_42, mux((block_dup_pfetch == lit(0, width: 1)), lit(1, width: 1), _pf_nxt_send_42))
    pf_nxt_send <= mux((pf_next == lit(1, width: 1)), _pf_nxt_send_43, _pf_nxt_send_42)
    _pf_nxt_next_44 = mux((dec_pf_ack == lit(1, width: 1)), lit(1, width: 1), mux((pf_gen == lit(1, width: 1)), (~(block_dup_pfetch == lit(0, width: 1))), lit(0, width: 1)))
    _pf_nxt_next_45 = mux((pf_send == lit(1, width: 1)), _pf_nxt_next_44, mux((pf_gen == lit(1, width: 1)), (~(block_dup_pfetch == lit(0, width: 1))), lit(0, width: 1)))
    _pf_nxt_next_46 = mux((pf_count_q == lit(0, width: 3)), _pf_nxt_next_45, mux((block_dup_pfetch == lit(0, width: 1)), _pf_nxt_next_45, lit(1, width: 1)))
    pf_nxt_next <= mux((pf_next == lit(1, width: 1)), _pf_nxt_next_46, _pf_nxt_next_45)
    pf_nxt_done <= mux((pf_next == lit(1, width: 1)), (pf_count_q == lit(0, width: 3)), lit(0, width: 1))
    pf_count_d <= mux((pf_gen == lit(1, width: 1)), (pfq_rd_dscr - value2[2..0]), mux((pf_next == lit(1, width: 1)), (pf_count_q - value1[2..0]), pf_count_q))
    pfq_rd_ptr_d <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 3), mux((pf_done == lit(1, width: 1)), (pfq_rd_ptr_q + value1[2..0]).resize(3), pfq_rd_ptr_q))
    _pf3_stride_d_47 = (((pfq_rd_ptr_q == lit(0, width: 3)).replicate(22) & xhdl7_pfq_gen_0_pfq_stride_latch_dout) | lit(0, width: 22))
    _pf3_stride_d_48 = (((pfq_rd_ptr_q == lit(1, width: 3)).replicate(22) & xhdl7_pfq_gen_1_pfq_stride_latch_dout) | _pf3_stride_d_47)
    _pf3_stride_d_49 = (((pfq_rd_ptr_q == lit(2, width: 3)).replicate(22) & xhdl7_pfq_gen_2_pfq_stride_latch_dout) | _pf3_stride_d_48)
    _pf3_stride_d_50 = (((pfq_rd_ptr_q == lit(3, width: 3)).replicate(22) & xhdl7_pfq_gen_3_pfq_stride_latch_dout) | _pf3_stride_d_49)
    _pf3_stride_d_51 = (((pfq_rd_ptr_q == lit(4, width: 3)).replicate(22) & xhdl7_pfq_gen_4_pfq_stride_latch_dout) | _pf3_stride_d_50)
    _pf3_stride_d_52 = (((pfq_rd_ptr_q == lit(5, width: 3)).replicate(22) & xhdl7_pfq_gen_5_pfq_stride_latch_dout) | _pf3_stride_d_51)
    _pf3_stride_d_53 = (((pfq_rd_ptr_q == lit(6, width: 3)).replicate(22) & xhdl7_pfq_gen_6_pfq_stride_latch_dout) | _pf3_stride_d_52)
    pf3_stride_d <= (((pfq_rd_ptr_q == lit(7, width: 3)).replicate(22) & xhdl7_pfq_gen_7_pfq_stride_latch_dout) | _pf3_stride_d_53)
    _pfq_rd_data_ea_54 = (((pfq_rd_ptr_q == lit(0, width: 3)).replicate(60) & xhdl7_pfq_gen_0_pfq_data_ea_latch_dout) | lit(0, width: 60))
    _pfq_rd_data_ea_55 = (((pfq_rd_ptr_q == lit(1, width: 3)).replicate(60) & xhdl7_pfq_gen_1_pfq_data_ea_latch_dout) | _pfq_rd_data_ea_54)
    _pfq_rd_data_ea_56 = (((pfq_rd_ptr_q == lit(2, width: 3)).replicate(60) & xhdl7_pfq_gen_2_pfq_data_ea_latch_dout) | _pfq_rd_data_ea_55)
    _pfq_rd_data_ea_57 = (((pfq_rd_ptr_q == lit(3, width: 3)).replicate(60) & xhdl7_pfq_gen_3_pfq_data_ea_latch_dout) | _pfq_rd_data_ea_56)
    _pfq_rd_data_ea_58 = (((pfq_rd_ptr_q == lit(4, width: 3)).replicate(60) & xhdl7_pfq_gen_4_pfq_data_ea_latch_dout) | _pfq_rd_data_ea_57)
    _pfq_rd_data_ea_59 = (((pfq_rd_ptr_q == lit(5, width: 3)).replicate(60) & xhdl7_pfq_gen_5_pfq_data_ea_latch_dout) | _pfq_rd_data_ea_58)
    _pfq_rd_data_ea_60 = (((pfq_rd_ptr_q == lit(6, width: 3)).replicate(60) & xhdl7_pfq_gen_6_pfq_data_ea_latch_dout) | _pfq_rd_data_ea_59)
    pfq_rd_data_ea <= (((pfq_rd_ptr_q == lit(7, width: 3)).replicate(60) & xhdl7_pfq_gen_7_pfq_data_ea_latch_dout) | _pfq_rd_data_ea_60)
    _pfq_rd_dup_flag_61 = (((pfq_rd_ptr_q == lit(1, width: 3)) & pfq_dup_flag_q[6]) | ((pfq_rd_ptr_q == lit(0, width: 3)) & pfq_dup_flag_q[7]))
    _pfq_rd_dup_flag_62 = (((pfq_rd_ptr_q == lit(3, width: 3)) & pfq_dup_flag_q[4]) | (((pfq_rd_ptr_q == lit(2, width: 3)) & pfq_dup_flag_q[5]) | _pfq_rd_dup_flag_61))
    _pfq_rd_dup_flag_63 = (((pfq_rd_ptr_q == lit(5, width: 3)) & pfq_dup_flag_q[2]) | (((pfq_rd_ptr_q == lit(4, width: 3)) & pfq_dup_flag_q[3]) | _pfq_rd_dup_flag_62))
    pfq_rd_dup_flag <= (((pfq_rd_ptr_q == lit(7, width: 3)) & pfq_dup_flag_q[0]) | (((pfq_rd_ptr_q == lit(6, width: 3)) & pfq_dup_flag_q[1]) | _pfq_rd_dup_flag_63))
    _pfq_rd_thrd_64 = (((pfq_rd_ptr_q == lit(1, width: 3)).replicate(1) & xhdl7_pfq_gen_1_pfq_thrd_latch_dout) | ((pfq_rd_ptr_q == lit(0, width: 3)).replicate(1) & xhdl7_pfq_gen_0_pfq_thrd_latch_dout))
    _pfq_rd_thrd_65 = (((pfq_rd_ptr_q == lit(2, width: 3)).replicate(1) & xhdl7_pfq_gen_2_pfq_thrd_latch_dout) | _pfq_rd_thrd_64)
    _pfq_rd_thrd_66 = (((pfq_rd_ptr_q == lit(3, width: 3)).replicate(1) & xhdl7_pfq_gen_3_pfq_thrd_latch_dout) | _pfq_rd_thrd_65)
    _pfq_rd_thrd_67 = (((pfq_rd_ptr_q == lit(4, width: 3)).replicate(1) & xhdl7_pfq_gen_4_pfq_thrd_latch_dout) | _pfq_rd_thrd_66)
    _pfq_rd_thrd_68 = (((pfq_rd_ptr_q == lit(5, width: 3)).replicate(1) & xhdl7_pfq_gen_5_pfq_thrd_latch_dout) | _pfq_rd_thrd_67)
    _pfq_rd_thrd_69 = (((pfq_rd_ptr_q == lit(6, width: 3)).replicate(1) & xhdl7_pfq_gen_6_pfq_thrd_latch_dout) | _pfq_rd_thrd_68)
    pfq_rd_thrd <= (((pfq_rd_ptr_q == lit(7, width: 3)).replicate(1) & xhdl7_pfq_gen_7_pfq_thrd_latch_dout) | _pfq_rd_thrd_69)
    _pfq_rd_dscr_70 = (((pfq_rd_ptr_q == lit(0, width: 3)).replicate(3) & xhdl7_pfq_gen_0_pfq_dscr_latch_dout) | lit(0, width: 3))
    _pfq_rd_dscr_71 = (((pfq_rd_ptr_q == lit(1, width: 3)).replicate(3) & xhdl7_pfq_gen_1_pfq_dscr_latch_dout) | _pfq_rd_dscr_70)
    _pfq_rd_dscr_72 = (((pfq_rd_ptr_q == lit(2, width: 3)).replicate(3) & xhdl7_pfq_gen_2_pfq_dscr_latch_dout) | _pfq_rd_dscr_71)
    _pfq_rd_dscr_73 = (((pfq_rd_ptr_q == lit(3, width: 3)).replicate(3) & xhdl7_pfq_gen_3_pfq_dscr_latch_dout) | _pfq_rd_dscr_72)
    _pfq_rd_dscr_74 = (((pfq_rd_ptr_q == lit(4, width: 3)).replicate(3) & xhdl7_pfq_gen_4_pfq_dscr_latch_dout) | _pfq_rd_dscr_73)
    _pfq_rd_dscr_75 = (((pfq_rd_ptr_q == lit(5, width: 3)).replicate(3) & xhdl7_pfq_gen_5_pfq_dscr_latch_dout) | _pfq_rd_dscr_74)
    _pfq_rd_dscr_76 = (((pfq_rd_ptr_q == lit(6, width: 3)).replicate(3) & xhdl7_pfq_gen_6_pfq_dscr_latch_dout) | _pfq_rd_dscr_75)
    pfq_rd_dscr <= (((pfq_rd_ptr_q == lit(7, width: 3)).replicate(3) & xhdl7_pfq_gen_7_pfq_dscr_latch_dout) | _pfq_rd_dscr_76)
    _pfq_thrd_v_77 = (xhdl7_pfq_gen_2_pfq_thrd_latch_dout | (xhdl7_pfq_gen_1_pfq_thrd_latch_dout | xhdl7_pfq_gen_0_pfq_thrd_latch_dout))
    _pfq_thrd_v_78 = (xhdl7_pfq_gen_5_pfq_thrd_latch_dout | (xhdl7_pfq_gen_4_pfq_thrd_latch_dout | (xhdl7_pfq_gen_3_pfq_thrd_latch_dout | _pfq_thrd_v_77)))
    pfq_thrd_v <= (xhdl7_pfq_gen_7_pfq_thrd_latch_dout | (xhdl7_pfq_gen_6_pfq_thrd_latch_dout | _pfq_thrd_v_78))
    pf3_act <= (~pf_idle)
    block_dup_pfetch <= (pfq_rd_dup_flag & (~(pf_count_d == lit(0, width: 3))))
    _pf3_req_val_d_79 = mux(((pf_send & (~dec_pf_ack)) == lit(1, width: 1)), (pf3_req_val_q & (~ctl_pf_clear_queue)), lit(0, width: 1))
    pf3_req_val_d <= mux(((pf_gen | (pf_next & (~(pf_count_q == lit(0, width: 3))))) == lit(1, width: 1)), (pf_rd_val & (~block_dup_pfetch)), _pf3_req_val_d_79)
    pf3_thrd_d <= mux((pf_gen == lit(1, width: 1)), pfq_rd_thrd, pf3_thrd_q)
    _pf3_req_addr_d_80 = mux((pf_next == lit(1, width: 1)), (pf3_req_addr_q + cat(pf3_stride_q[21].replicate(38), pf3_stride_q)).resize(60), pf3_req_addr_q)
    pf3_req_addr_d <= mux((pf_gen == lit(1, width: 1)), pfq_rd_data_ea, _pf3_req_addr_d_80)
    pf_dec_req_addr <= pf3_req_addr_q[59..2]
    pf_dec_req_val <= (pf3_req_val_q & (~ctl_pf_clear_queue))
    pf_dec_req_thrd <= pf3_thrd_q
    rpt_func_scan_in <= scan_in
    _siv_81 = cat(
      rv_i0_isLoad_latch_scout, rv_i0_rte_lq_latch_scout, rv_i0_ifar_latch_scout,
      rv_i0_itag_latch_scout, rv_i1_vld_latch_scout, rv_i1_isLoad_latch_scout,
      rv_i1_rte_lq_latch_scout, rv_i1_ifar_latch_scout, rv_i1_itag_latch_scout, cp_flush_latch_scout,
      cp_flush2_latch_scout, cp_flush3_latch_scout, cp_flush4_latch_scout,
      inj_pfetch_parity_latch_scout, odq_resolved_latch_scout, odq_report_itag_latch_scout,
      odq_report_tid_latch_scout, xhdl4_pf_iar_table_0_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_1_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_2_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_3_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_4_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_5_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_6_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_7_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_8_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_9_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_10_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_11_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_12_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_13_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_14_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_15_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_0_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_1_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_2_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_3_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_4_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_5_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_6_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_7_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_8_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_9_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_10_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_11_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_12_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_13_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_14_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_15_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_0_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_1_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_2_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_3_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_4_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_5_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_6_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_7_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_8_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_9_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_10_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_11_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_12_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_13_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_14_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_15_pf_tid_tbl_latch_scout, latch_pf_iar_tbl_val_scout, ex6_iar_latch_scout,
      ex7_iar_latch_scout, ex8_iar_latch_scout, ex6_thrd_latch_scout, ex7_thrd_latch_scout,
      ex8_thrd_latch_scout, ex6_eff_addr_latch_scout, ex7_eff_addr_latch_scout,
      ex8_eff_addr_latch_scout, ex6_req_val_4pf_latch_scout, ex7_req_val_4pf_latch_scout,
      ex8_req_val_4pf_latch_scout, pf1_req_val_4pf_latch_scout, pf2_req_val_4pf_latch_scout,
      ex6_loadmiss_latch_scout, ex7_loadmiss_latch_scout, byp_rpt_ary_latch_scout,
      byp1_rpt_ary_latch_scout, rpt_byp_dat_latch_scout, rpt_byp_dat1_latch_scout,
      ex8_last_dat_addr_latch_scout, ex8_stride_latch_scout, ex8_pf_state_latch_scout,
      ex8_burst_cnt_latch_scout, ex8_dup_flag_latch_scout, ex8_pf_hits_latch_scout,
      ex8_rpt_pe_latch_scout, ex8_pfetch_pe_latch_scout, xhdl7_pfq_gen_0_pfq_stride_latch_scout,
      xhdl7_pfq_gen_1_pfq_stride_latch_scout, xhdl7_pfq_gen_2_pfq_stride_latch_scout,
      xhdl7_pfq_gen_3_pfq_stride_latch_scout, xhdl7_pfq_gen_4_pfq_stride_latch_scout,
      xhdl7_pfq_gen_5_pfq_stride_latch_scout, xhdl7_pfq_gen_6_pfq_stride_latch_scout,
      xhdl7_pfq_gen_7_pfq_stride_latch_scout, xhdl7_pfq_gen_0_pfq_data_ea_latch_scout,
      xhdl7_pfq_gen_1_pfq_data_ea_latch_scout, xhdl7_pfq_gen_2_pfq_data_ea_latch_scout,
      xhdl7_pfq_gen_3_pfq_data_ea_latch_scout, xhdl7_pfq_gen_4_pfq_data_ea_latch_scout,
      xhdl7_pfq_gen_5_pfq_data_ea_latch_scout, xhdl7_pfq_gen_6_pfq_data_ea_latch_scout,
      xhdl7_pfq_gen_7_pfq_data_ea_latch_scout, xhdl7_pfq_gen_0_pfq_thrd_latch_scout,
      xhdl7_pfq_gen_1_pfq_thrd_latch_scout, xhdl7_pfq_gen_2_pfq_thrd_latch_scout,
      xhdl7_pfq_gen_3_pfq_thrd_latch_scout, xhdl7_pfq_gen_4_pfq_thrd_latch_scout,
      xhdl7_pfq_gen_5_pfq_thrd_latch_scout, xhdl7_pfq_gen_6_pfq_thrd_latch_scout,
      xhdl7_pfq_gen_7_pfq_thrd_latch_scout, xhdl7_pfq_gen_0_pfq_dscr_latch_scout,
      xhdl7_pfq_gen_1_pfq_dscr_latch_scout, xhdl7_pfq_gen_2_pfq_dscr_latch_scout,
      xhdl7_pfq_gen_3_pfq_dscr_latch_scout, xhdl7_pfq_gen_4_pfq_dscr_latch_scout,
      xhdl7_pfq_gen_5_pfq_dscr_latch_scout, xhdl7_pfq_gen_6_pfq_dscr_latch_scout,
      xhdl7_pfq_gen_7_pfq_dscr_latch_scout, latch_pfq_dup_flag_scout, pfq_full_latch_scout,
      pfq_wrt_ptr_latch_scout, latch_pf_state_scout, latch_pf_count_scout, latch_pf1_new_stride_scout,
      latch_pf1_rpt_stride_scout, latch_pf1_data_ea_scout, latch_pf1_iar_scout,
      latch_pf1_pf_state_scout, latch_pf1_burst_cnt_scout, latch_pf1_dup_flag_scout,
      latch_pf1_hits_scout, pf1_rpt_pe_latch_scout, latch_pf1_thrd_scout, latch_pf1_same_cline_scout,
      latch_pf1_stride_too_small_scout, latch_pf2_gen_pfetch_scout, latch_pf2_rpt_stride_scout,
      latch_pf2_data_ea_scout, latch_pf2_iar_scout, latch_pf2_pf_state_scout,
      latch_pf2_burst_cnt_scout, latch_pf2_hits_scout, pf2_rpt_pe_latch_scout, latch_pf2_thrd_scout,
      latch_rpt_lru_scout, pfq_rd_ptr_latch_scout, pf3_stride_latch_scout, latch_pf3_req_addr_scout,
      latch_pf3_req_val_scout, latch_pf3_thrd_scout
    )
    siv <= cat(_siv_81, rpt_func_scan_out)
    scan_out <= rv_i0_vld_latch_scout
    rv_i0_vld_latch_scin <= rv_i0_isLoad_latch_scout
    rv_i0_isLoad_latch_scin <= rv_i0_rte_lq_latch_scout
    rv_i0_rte_lq_latch_scin <= rv_i0_ifar_latch_scout[11]
    rv_i0_ifar_latch_scin <= cat(rv_i0_ifar_latch_scout[10..0], rv_i0_itag_latch_scout[6])
    rv_i0_itag_latch_scin <= cat(rv_i0_itag_latch_scout[5..0], rv_i1_vld_latch_scout)
    rv_i1_vld_latch_scin <= rv_i1_isLoad_latch_scout
    rv_i1_isLoad_latch_scin <= rv_i1_rte_lq_latch_scout
    rv_i1_rte_lq_latch_scin <= rv_i1_ifar_latch_scout[11]
    rv_i1_ifar_latch_scin <= cat(rv_i1_ifar_latch_scout[10..0], rv_i1_itag_latch_scout[6])
    rv_i1_itag_latch_scin <= cat(rv_i1_itag_latch_scout[5..0], cp_flush_latch_scout)
    cp_flush_latch_scin <= cp_flush2_latch_scout
    cp_flush2_latch_scin <= cp_flush3_latch_scout
    cp_flush3_latch_scin <= cp_flush4_latch_scout
    cp_flush4_latch_scin <= inj_pfetch_parity_latch_scout
    inj_pfetch_parity_latch_scin <= odq_resolved_latch_scout
    odq_resolved_latch_scin <= odq_report_itag_latch_scout[6]
    odq_report_itag_latch_scin <= cat(odq_report_itag_latch_scout[5..0], odq_report_tid_latch_scout)
    odq_report_tid_latch_scin <= xhdl4_pf_iar_table_0_pf_iar_tbl_latch_scout[11]
    xhdl4_pf_iar_table_0_pf_iar_tbl_latch_act <= pf_itag_tbl_act_15_15
    xhdl4_pf_iar_table_0_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_0_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_1_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_0_pf_iar_tbl_latch_din <= pf_iar_tbl_d_191_180
    xhdl4_pf_iar_table_0_pf_itag_tbl_latch_act <= pf_itag_tbl_act_15_15
    xhdl4_pf_iar_table_0_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_0_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_1_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_0_pf_itag_tbl_latch_din <= pf_itag_tbl_d_111_105
    xhdl4_pf_iar_table_0_pf_tid_tbl_latch_act <= pf_itag_tbl_act_15_15
    xhdl4_pf_iar_table_0_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_1_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_0_pf_tid_tbl_latch_din <= pf_tid_tbl_d_15_15
    xhdl4_pf_iar_table_1_pf_iar_tbl_latch_act <= pf_itag_tbl_act_14_14
    xhdl4_pf_iar_table_1_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_1_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_2_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_1_pf_iar_tbl_latch_din <= pf_iar_tbl_d_179_168
    xhdl4_pf_iar_table_1_pf_itag_tbl_latch_act <= pf_itag_tbl_act_14_14
    xhdl4_pf_iar_table_1_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_1_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_2_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_1_pf_itag_tbl_latch_din <= pf_itag_tbl_d_104_98
    xhdl4_pf_iar_table_1_pf_tid_tbl_latch_act <= pf_itag_tbl_act_14_14
    xhdl4_pf_iar_table_1_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_2_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_1_pf_tid_tbl_latch_din <= pf_tid_tbl_d_14_14
    xhdl4_pf_iar_table_2_pf_iar_tbl_latch_act <= pf_itag_tbl_act_13_13
    xhdl4_pf_iar_table_2_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_2_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_3_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_2_pf_iar_tbl_latch_din <= pf_iar_tbl_d_167_156
    xhdl4_pf_iar_table_2_pf_itag_tbl_latch_act <= pf_itag_tbl_act_13_13
    xhdl4_pf_iar_table_2_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_2_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_3_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_2_pf_itag_tbl_latch_din <= pf_itag_tbl_d_97_91
    xhdl4_pf_iar_table_2_pf_tid_tbl_latch_act <= pf_itag_tbl_act_13_13
    xhdl4_pf_iar_table_2_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_3_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_2_pf_tid_tbl_latch_din <= pf_tid_tbl_d_13_13
    xhdl4_pf_iar_table_3_pf_iar_tbl_latch_act <= pf_itag_tbl_act_12_12
    xhdl4_pf_iar_table_3_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_3_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_4_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_3_pf_iar_tbl_latch_din <= pf_iar_tbl_d_155_144
    xhdl4_pf_iar_table_3_pf_itag_tbl_latch_act <= pf_itag_tbl_act_12_12
    xhdl4_pf_iar_table_3_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_3_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_4_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_3_pf_itag_tbl_latch_din <= pf_itag_tbl_d_90_84
    xhdl4_pf_iar_table_3_pf_tid_tbl_latch_act <= pf_itag_tbl_act_12_12
    xhdl4_pf_iar_table_3_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_4_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_3_pf_tid_tbl_latch_din <= pf_tid_tbl_d_12_12
    xhdl4_pf_iar_table_4_pf_iar_tbl_latch_act <= pf_itag_tbl_act_11_11
    xhdl4_pf_iar_table_4_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_4_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_5_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_4_pf_iar_tbl_latch_din <= pf_iar_tbl_d_143_132
    xhdl4_pf_iar_table_4_pf_itag_tbl_latch_act <= pf_itag_tbl_act_11_11
    xhdl4_pf_iar_table_4_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_4_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_5_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_4_pf_itag_tbl_latch_din <= pf_itag_tbl_d_83_77
    xhdl4_pf_iar_table_4_pf_tid_tbl_latch_act <= pf_itag_tbl_act_11_11
    xhdl4_pf_iar_table_4_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_5_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_4_pf_tid_tbl_latch_din <= pf_tid_tbl_d_11_11
    xhdl4_pf_iar_table_5_pf_iar_tbl_latch_act <= pf_itag_tbl_act_10_10
    xhdl4_pf_iar_table_5_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_5_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_6_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_5_pf_iar_tbl_latch_din <= pf_iar_tbl_d_131_120
    xhdl4_pf_iar_table_5_pf_itag_tbl_latch_act <= pf_itag_tbl_act_10_10
    xhdl4_pf_iar_table_5_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_5_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_6_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_5_pf_itag_tbl_latch_din <= pf_itag_tbl_d_76_70
    xhdl4_pf_iar_table_5_pf_tid_tbl_latch_act <= pf_itag_tbl_act_10_10
    xhdl4_pf_iar_table_5_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_6_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_5_pf_tid_tbl_latch_din <= pf_tid_tbl_d_10_10
    xhdl4_pf_iar_table_6_pf_iar_tbl_latch_act <= pf_itag_tbl_act_9_9
    xhdl4_pf_iar_table_6_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_6_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_7_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_6_pf_iar_tbl_latch_din <= pf_iar_tbl_d_119_108
    xhdl4_pf_iar_table_6_pf_itag_tbl_latch_act <= pf_itag_tbl_act_9_9
    xhdl4_pf_iar_table_6_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_6_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_7_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_6_pf_itag_tbl_latch_din <= pf_itag_tbl_d_69_63
    xhdl4_pf_iar_table_6_pf_tid_tbl_latch_act <= pf_itag_tbl_act_9_9
    xhdl4_pf_iar_table_6_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_7_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_6_pf_tid_tbl_latch_din <= pf_tid_tbl_d_9_9
    xhdl4_pf_iar_table_7_pf_iar_tbl_latch_act <= pf_itag_tbl_act_8_8
    xhdl4_pf_iar_table_7_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_7_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_8_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_7_pf_iar_tbl_latch_din <= pf_iar_tbl_d_107_96
    xhdl4_pf_iar_table_7_pf_itag_tbl_latch_act <= pf_itag_tbl_act_8_8
    xhdl4_pf_iar_table_7_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_7_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_8_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_7_pf_itag_tbl_latch_din <= pf_itag_tbl_d_62_56
    xhdl4_pf_iar_table_7_pf_tid_tbl_latch_act <= pf_itag_tbl_act_8_8
    xhdl4_pf_iar_table_7_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_8_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_7_pf_tid_tbl_latch_din <= pf_tid_tbl_d_8_8
    xhdl4_pf_iar_table_8_pf_iar_tbl_latch_act <= pf_itag_tbl_act_7_7
    xhdl4_pf_iar_table_8_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_8_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_9_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_8_pf_iar_tbl_latch_din <= pf_iar_tbl_d_95_84
    xhdl4_pf_iar_table_8_pf_itag_tbl_latch_act <= pf_itag_tbl_act_7_7
    xhdl4_pf_iar_table_8_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_8_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_9_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_8_pf_itag_tbl_latch_din <= pf_itag_tbl_d_55_49
    xhdl4_pf_iar_table_8_pf_tid_tbl_latch_act <= pf_itag_tbl_act_7_7
    xhdl4_pf_iar_table_8_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_9_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_8_pf_tid_tbl_latch_din <= pf_tid_tbl_d_7_7
    xhdl4_pf_iar_table_9_pf_iar_tbl_latch_act <= pf_itag_tbl_act_6_6
    xhdl4_pf_iar_table_9_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_9_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_10_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_9_pf_iar_tbl_latch_din <= pf_iar_tbl_d_83_72
    xhdl4_pf_iar_table_9_pf_itag_tbl_latch_act <= pf_itag_tbl_act_6_6
    xhdl4_pf_iar_table_9_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_9_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_10_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_9_pf_itag_tbl_latch_din <= pf_itag_tbl_d_48_42
    xhdl4_pf_iar_table_9_pf_tid_tbl_latch_act <= pf_itag_tbl_act_6_6
    xhdl4_pf_iar_table_9_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_10_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_9_pf_tid_tbl_latch_din <= pf_tid_tbl_d_6_6
    xhdl4_pf_iar_table_10_pf_iar_tbl_latch_act <= pf_itag_tbl_act_5_5
    xhdl4_pf_iar_table_10_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_10_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_11_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_10_pf_iar_tbl_latch_din <= pf_iar_tbl_d_71_60
    xhdl4_pf_iar_table_10_pf_itag_tbl_latch_act <= pf_itag_tbl_act_5_5
    xhdl4_pf_iar_table_10_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_10_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_11_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_10_pf_itag_tbl_latch_din <= pf_itag_tbl_d_41_35
    xhdl4_pf_iar_table_10_pf_tid_tbl_latch_act <= pf_itag_tbl_act_5_5
    xhdl4_pf_iar_table_10_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_11_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_10_pf_tid_tbl_latch_din <= pf_tid_tbl_d_5_5
    xhdl4_pf_iar_table_11_pf_iar_tbl_latch_act <= pf_itag_tbl_act_4_4
    xhdl4_pf_iar_table_11_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_11_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_12_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_11_pf_iar_tbl_latch_din <= pf_iar_tbl_d_59_48
    xhdl4_pf_iar_table_11_pf_itag_tbl_latch_act <= pf_itag_tbl_act_4_4
    xhdl4_pf_iar_table_11_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_11_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_12_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_11_pf_itag_tbl_latch_din <= pf_itag_tbl_d_34_28
    xhdl4_pf_iar_table_11_pf_tid_tbl_latch_act <= pf_itag_tbl_act_4_4
    xhdl4_pf_iar_table_11_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_12_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_11_pf_tid_tbl_latch_din <= pf_tid_tbl_d_4_4
    xhdl4_pf_iar_table_12_pf_iar_tbl_latch_act <= pf_itag_tbl_act_3_3
    xhdl4_pf_iar_table_12_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_12_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_13_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_12_pf_iar_tbl_latch_din <= pf_iar_tbl_d_47_36
    xhdl4_pf_iar_table_12_pf_itag_tbl_latch_act <= pf_itag_tbl_act_3_3
    xhdl4_pf_iar_table_12_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_12_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_13_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_12_pf_itag_tbl_latch_din <= pf_itag_tbl_d_27_21
    xhdl4_pf_iar_table_12_pf_tid_tbl_latch_act <= pf_itag_tbl_act_3_3
    xhdl4_pf_iar_table_12_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_13_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_12_pf_tid_tbl_latch_din <= pf_tid_tbl_d_3_3
    xhdl4_pf_iar_table_13_pf_iar_tbl_latch_act <= pf_itag_tbl_act_2_2
    xhdl4_pf_iar_table_13_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_13_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_14_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_13_pf_iar_tbl_latch_din <= pf_iar_tbl_d_35_24
    xhdl4_pf_iar_table_13_pf_itag_tbl_latch_act <= pf_itag_tbl_act_2_2
    xhdl4_pf_iar_table_13_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_13_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_14_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_13_pf_itag_tbl_latch_din <= pf_itag_tbl_d_20_14
    xhdl4_pf_iar_table_13_pf_tid_tbl_latch_act <= pf_itag_tbl_act_2_2
    xhdl4_pf_iar_table_13_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_14_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_13_pf_tid_tbl_latch_din <= pf_tid_tbl_d_2_2
    xhdl4_pf_iar_table_14_pf_iar_tbl_latch_act <= pf_itag_tbl_act_1_1
    xhdl4_pf_iar_table_14_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_14_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_15_pf_iar_tbl_latch_scout[11]
    )
    xhdl4_pf_iar_table_14_pf_iar_tbl_latch_din <= pf_iar_tbl_d_23_12
    xhdl4_pf_iar_table_14_pf_itag_tbl_latch_act <= pf_itag_tbl_act_1_1
    xhdl4_pf_iar_table_14_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_14_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_15_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_14_pf_itag_tbl_latch_din <= pf_itag_tbl_d_13_7
    xhdl4_pf_iar_table_14_pf_tid_tbl_latch_act <= pf_itag_tbl_act_1_1
    xhdl4_pf_iar_table_14_pf_tid_tbl_latch_scin <= xhdl4_pf_iar_table_15_pf_tid_tbl_latch_scout
    xhdl4_pf_iar_table_14_pf_tid_tbl_latch_din <= pf_tid_tbl_d_1_1
    xhdl4_pf_iar_table_15_pf_iar_tbl_latch_act <= pf_itag_tbl_act_0_0
    xhdl4_pf_iar_table_15_pf_iar_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_15_pf_iar_tbl_latch_scout[10..0],
      xhdl4_pf_iar_table_0_pf_itag_tbl_latch_scout[6]
    )
    xhdl4_pf_iar_table_15_pf_iar_tbl_latch_din <= pf_iar_tbl_d_11_0
    xhdl4_pf_iar_table_15_pf_itag_tbl_latch_act <= pf_itag_tbl_act_0_0
    xhdl4_pf_iar_table_15_pf_itag_tbl_latch_scin <= cat(
      xhdl4_pf_iar_table_15_pf_itag_tbl_latch_scout[5..0],
      xhdl4_pf_iar_table_0_pf_tid_tbl_latch_scout
    )
    xhdl4_pf_iar_table_15_pf_itag_tbl_latch_din <= pf_itag_tbl_d_6_0
    xhdl4_pf_iar_table_15_pf_tid_tbl_latch_act <= pf_itag_tbl_act_0_0
    xhdl4_pf_iar_table_15_pf_tid_tbl_latch_scin <= latch_pf_iar_tbl_val_scout[15]
    xhdl4_pf_iar_table_15_pf_tid_tbl_latch_din <= pf_tid_tbl_d_0_0
    latch_pf_iar_tbl_val_scin <= cat(latch_pf_iar_tbl_val_scout[14..0], ex6_iar_latch_scout[11])
    ex6_iar_latch_scin <= cat(ex6_iar_latch_scout[10..0], ex7_iar_latch_scout[11])
    ex7_iar_latch_scin <= cat(ex7_iar_latch_scout[10..0], ex8_iar_latch_scout[11])
    ex8_iar_latch_scin <= cat(ex8_iar_latch_scout[10..0], ex6_thrd_latch_scout)
    ex6_thrd_latch_scin <= ex7_thrd_latch_scout
    ex7_thrd_latch_scin <= ex8_thrd_latch_scout
    ex8_thrd_latch_scin <= ex6_eff_addr_latch_scout[59]
    ex6_eff_addr_latch_scin <= cat(ex6_eff_addr_latch_scout[58..0], ex7_eff_addr_latch_scout[59])
    ex7_eff_addr_latch_scin <= cat(ex7_eff_addr_latch_scout[58..0], ex8_eff_addr_latch_scout[59])
    ex8_eff_addr_latch_scin <= cat(ex8_eff_addr_latch_scout[58..0], ex6_req_val_4pf_latch_scout)
    ex6_req_val_4pf_latch_scin <= ex7_req_val_4pf_latch_scout
    ex7_req_val_4pf_latch_scin <= ex8_req_val_4pf_latch_scout
    ex8_req_val_4pf_latch_scin <= pf1_req_val_4pf_latch_scout
    pf1_req_val_4pf_latch_scin <= pf2_req_val_4pf_latch_scout
    pf2_req_val_4pf_latch_scin <= ex6_loadmiss_latch_scout
    ex6_loadmiss_latch_scin <= ex7_loadmiss_latch_scout
    ex7_loadmiss_latch_scin <= byp_rpt_ary_latch_scout[1]
    abst_scan_out <= rpt_abst_scan_out
    xu_pc_bo_fail <= rpt_bo_pc_failout
    xu_pc_bo_diagout <= rpt_bo_pc_diagloop
    rpt_data_out <= rpt_data_out_2
    byp_rpt_ary_latch_scin <= cat(byp_rpt_ary_latch_scout[0], byp1_rpt_ary_latch_scout[1])
    byp1_rpt_ary_latch_scin <= cat(byp1_rpt_ary_latch_scout[0], rpt_byp_dat_latch_scout[69])
    rpt_byp_dat_latch_scin <= cat(rpt_byp_dat_latch_scout[68..0], rpt_byp_dat1_latch_scout[69])
    rpt_byp_dat1_latch_scin <= cat(rpt_byp_dat1_latch_scout[68..0], ex8_last_dat_addr_latch_scout[21])
    ex8_last_dat_addr_latch_scin <= cat(ex8_last_dat_addr_latch_scout[20..0], ex8_stride_latch_scout[21])
    ex8_last_dat_addr_latch_din <= ex7_rpt_entry_mux[55..34]
    ex8_stride_latch_scin <= cat(ex8_stride_latch_scout[20..0], ex8_pf_state_latch_scout[1])
    ex8_stride_latch_din <= ex7_rpt_entry_mux[33..12]
    ex8_pf_state_latch_scin <= cat(ex8_pf_state_latch_scout[0], ex8_burst_cnt_latch_scout[1])
    ex8_pf_state_latch_din <= ex7_rpt_entry_mux[4..3]
    ex8_burst_cnt_latch_scin <= cat(ex8_burst_cnt_latch_scout[0], ex8_dup_flag_latch_scout)
    ex8_burst_cnt_latch_din <= ex7_rpt_entry_mux[2..1]
    ex8_dup_flag_latch_scin <= ex8_pf_hits_latch_scout[2]
    ex8_dup_flag_latch_din <= ex7_rpt_entry_mux[0]
    ex8_pf_hits_latch_scin <= cat(ex8_pf_hits_latch_scout[1..0], ex8_rpt_pe_latch_scout[1])
    ex8_rpt_pe_latch_scin <= cat(ex8_rpt_pe_latch_scout[0], ex8_pfetch_pe_latch_scout)
    ex8_pfetch_pe_latch_scin <= xhdl7_pfq_gen_0_pfq_stride_latch_scout[21]
    latch_pf1_new_stride_scin <= cat(latch_pf1_new_stride_scout[20..0], latch_pf1_rpt_stride_scout[21])
    latch_pf1_rpt_stride_scin <= cat(latch_pf1_rpt_stride_scout[20..0], latch_pf1_data_ea_scout[59])
    latch_pf1_data_ea_scin <= cat(latch_pf1_data_ea_scout[58..0], latch_pf1_iar_scout[11])
    latch_pf1_iar_scin <= cat(latch_pf1_iar_scout[10..0], latch_pf1_pf_state_scout[1])
    latch_pf1_pf_state_scin <= cat(latch_pf1_pf_state_scout[0], latch_pf1_burst_cnt_scout[1])
    latch_pf1_burst_cnt_scin <= cat(latch_pf1_burst_cnt_scout[0], latch_pf1_dup_flag_scout)
    latch_pf1_dup_flag_scin <= latch_pf1_hits_scout[2]
    latch_pf1_hits_scin <= cat(latch_pf1_hits_scout[1..0], pf1_rpt_pe_latch_scout[1])
    pf1_rpt_pe_latch_scin <= cat(pf1_rpt_pe_latch_scout[0], latch_pf1_thrd_scout)
    latch_pf1_thrd_scin <= latch_pf1_same_cline_scout
    latch_pf1_same_cline_scin <= latch_pf1_stride_too_small_scout
    latch_pf1_stride_too_small_scin <= latch_pf2_gen_pfetch_scout
    latch_pf2_gen_pfetch_scin <= latch_pf2_rpt_stride_scout[21]
    latch_pf2_rpt_stride_scin <= cat(latch_pf2_rpt_stride_scout[20..0], latch_pf2_data_ea_scout[59])
    latch_pf2_data_ea_scin <= cat(latch_pf2_data_ea_scout[58..0], latch_pf2_iar_scout[11])
    latch_pf2_iar_scin <= cat(latch_pf2_iar_scout[10..0], latch_pf2_pf_state_scout[1])
    latch_pf2_pf_state_scin <= cat(latch_pf2_pf_state_scout[0], latch_pf2_burst_cnt_scout[1])
    latch_pf2_burst_cnt_scin <= cat(latch_pf2_burst_cnt_scout[0], latch_pf2_hits_scout[2])
    latch_pf2_hits_scin <= cat(latch_pf2_hits_scout[1..0], pf2_rpt_pe_latch_scout[1])
    pf2_rpt_pe_latch_scin <= cat(pf2_rpt_pe_latch_scout[0], latch_pf2_thrd_scout)
    latch_pf2_thrd_scin <= latch_rpt_lru_scout[31]
    latch_rpt_lru_scin <= cat(latch_rpt_lru_scout[30..0], pfq_rd_ptr_latch_scout[2])
    xhdl7_pfq_gen_0_pfq_stride_latch_scin <= cat(xhdl7_pfq_gen_0_pfq_stride_latch_scout[20..0], xhdl7_pfq_gen_1_pfq_stride_latch_scout[21])
    xhdl7_pfq_gen_0_pfq_stride_latch_din <= pfq_stride_d_175_154
    xhdl7_pfq_gen_0_pfq_data_ea_latch_scin <= cat(
      xhdl7_pfq_gen_0_pfq_data_ea_latch_scout[58..0], xhdl7_pfq_gen_1_pfq_data_ea_latch_scout[59]
    )
    xhdl7_pfq_gen_0_pfq_data_ea_latch_din <= pfq_data_ea_d_479_420
    xhdl7_pfq_gen_0_pfq_thrd_latch_scin <= xhdl7_pfq_gen_1_pfq_thrd_latch_scout
    xhdl7_pfq_gen_0_pfq_thrd_latch_din <= pfq_thrd_d_7_7
    xhdl7_pfq_gen_0_pfq_dscr_latch_scin <= cat(xhdl7_pfq_gen_0_pfq_dscr_latch_scout[1..0], xhdl7_pfq_gen_1_pfq_dscr_latch_scout[2])
    xhdl7_pfq_gen_0_pfq_dscr_latch_din <= pfq_dscr_d_23_21
    xhdl7_pfq_gen_1_pfq_stride_latch_scin <= cat(xhdl7_pfq_gen_1_pfq_stride_latch_scout[20..0], xhdl7_pfq_gen_2_pfq_stride_latch_scout[21])
    xhdl7_pfq_gen_1_pfq_stride_latch_din <= pfq_stride_d_153_132
    xhdl7_pfq_gen_1_pfq_data_ea_latch_scin <= cat(
      xhdl7_pfq_gen_1_pfq_data_ea_latch_scout[58..0], xhdl7_pfq_gen_2_pfq_data_ea_latch_scout[59]
    )
    xhdl7_pfq_gen_1_pfq_data_ea_latch_din <= pfq_data_ea_d_419_360
    xhdl7_pfq_gen_1_pfq_thrd_latch_scin <= xhdl7_pfq_gen_2_pfq_thrd_latch_scout
    xhdl7_pfq_gen_1_pfq_thrd_latch_din <= pfq_thrd_d_6_6
    xhdl7_pfq_gen_1_pfq_dscr_latch_scin <= cat(xhdl7_pfq_gen_1_pfq_dscr_latch_scout[1..0], xhdl7_pfq_gen_2_pfq_dscr_latch_scout[2])
    xhdl7_pfq_gen_1_pfq_dscr_latch_din <= pfq_dscr_d_20_18
    xhdl7_pfq_gen_2_pfq_stride_latch_scin <= cat(xhdl7_pfq_gen_2_pfq_stride_latch_scout[20..0], xhdl7_pfq_gen_3_pfq_stride_latch_scout[21])
    xhdl7_pfq_gen_2_pfq_stride_latch_din <= pfq_stride_d_131_110
    xhdl7_pfq_gen_2_pfq_data_ea_latch_scin <= cat(
      xhdl7_pfq_gen_2_pfq_data_ea_latch_scout[58..0], xhdl7_pfq_gen_3_pfq_data_ea_latch_scout[59]
    )
    xhdl7_pfq_gen_2_pfq_data_ea_latch_din <= pfq_data_ea_d_359_300
    xhdl7_pfq_gen_2_pfq_thrd_latch_scin <= xhdl7_pfq_gen_3_pfq_thrd_latch_scout
    xhdl7_pfq_gen_2_pfq_thrd_latch_din <= pfq_thrd_d_5_5
    xhdl7_pfq_gen_2_pfq_dscr_latch_scin <= cat(xhdl7_pfq_gen_2_pfq_dscr_latch_scout[1..0], xhdl7_pfq_gen_3_pfq_dscr_latch_scout[2])
    xhdl7_pfq_gen_2_pfq_dscr_latch_din <= pfq_dscr_d_17_15
    xhdl7_pfq_gen_3_pfq_stride_latch_scin <= cat(xhdl7_pfq_gen_3_pfq_stride_latch_scout[20..0], xhdl7_pfq_gen_4_pfq_stride_latch_scout[21])
    xhdl7_pfq_gen_3_pfq_stride_latch_din <= pfq_stride_d_109_88
    xhdl7_pfq_gen_3_pfq_data_ea_latch_scin <= cat(
      xhdl7_pfq_gen_3_pfq_data_ea_latch_scout[58..0], xhdl7_pfq_gen_4_pfq_data_ea_latch_scout[59]
    )
    xhdl7_pfq_gen_3_pfq_data_ea_latch_din <= pfq_data_ea_d_299_240
    xhdl7_pfq_gen_3_pfq_thrd_latch_scin <= xhdl7_pfq_gen_4_pfq_thrd_latch_scout
    xhdl7_pfq_gen_3_pfq_thrd_latch_din <= pfq_thrd_d_4_4
    xhdl7_pfq_gen_3_pfq_dscr_latch_scin <= cat(xhdl7_pfq_gen_3_pfq_dscr_latch_scout[1..0], xhdl7_pfq_gen_4_pfq_dscr_latch_scout[2])
    xhdl7_pfq_gen_3_pfq_dscr_latch_din <= pfq_dscr_d_14_12
    xhdl7_pfq_gen_4_pfq_stride_latch_scin <= cat(xhdl7_pfq_gen_4_pfq_stride_latch_scout[20..0], xhdl7_pfq_gen_5_pfq_stride_latch_scout[21])
    xhdl7_pfq_gen_4_pfq_stride_latch_din <= pfq_stride_d_87_66
    xhdl7_pfq_gen_4_pfq_data_ea_latch_scin <= cat(
      xhdl7_pfq_gen_4_pfq_data_ea_latch_scout[58..0], xhdl7_pfq_gen_5_pfq_data_ea_latch_scout[59]
    )
    xhdl7_pfq_gen_4_pfq_data_ea_latch_din <= pfq_data_ea_d_239_180
    xhdl7_pfq_gen_4_pfq_thrd_latch_scin <= xhdl7_pfq_gen_5_pfq_thrd_latch_scout
    xhdl7_pfq_gen_4_pfq_thrd_latch_din <= pfq_thrd_d_3_3
    xhdl7_pfq_gen_4_pfq_dscr_latch_scin <= cat(xhdl7_pfq_gen_4_pfq_dscr_latch_scout[1..0], xhdl7_pfq_gen_5_pfq_dscr_latch_scout[2])
    xhdl7_pfq_gen_4_pfq_dscr_latch_din <= pfq_dscr_d_11_9
    xhdl7_pfq_gen_5_pfq_stride_latch_scin <= cat(xhdl7_pfq_gen_5_pfq_stride_latch_scout[20..0], xhdl7_pfq_gen_6_pfq_stride_latch_scout[21])
    xhdl7_pfq_gen_5_pfq_stride_latch_din <= pfq_stride_d_65_44
    xhdl7_pfq_gen_5_pfq_data_ea_latch_scin <= cat(
      xhdl7_pfq_gen_5_pfq_data_ea_latch_scout[58..0], xhdl7_pfq_gen_6_pfq_data_ea_latch_scout[59]
    )
    xhdl7_pfq_gen_5_pfq_data_ea_latch_din <= pfq_data_ea_d_179_120
    xhdl7_pfq_gen_5_pfq_thrd_latch_scin <= xhdl7_pfq_gen_6_pfq_thrd_latch_scout
    xhdl7_pfq_gen_5_pfq_thrd_latch_din <= pfq_thrd_d_2_2
    xhdl7_pfq_gen_5_pfq_dscr_latch_scin <= cat(xhdl7_pfq_gen_5_pfq_dscr_latch_scout[1..0], xhdl7_pfq_gen_6_pfq_dscr_latch_scout[2])
    xhdl7_pfq_gen_5_pfq_dscr_latch_din <= pfq_dscr_d_8_6
    xhdl7_pfq_gen_6_pfq_stride_latch_scin <= cat(xhdl7_pfq_gen_6_pfq_stride_latch_scout[20..0], xhdl7_pfq_gen_7_pfq_stride_latch_scout[21])
    xhdl7_pfq_gen_6_pfq_stride_latch_din <= pfq_stride_d_43_22
    xhdl7_pfq_gen_6_pfq_data_ea_latch_scin <= cat(
      xhdl7_pfq_gen_6_pfq_data_ea_latch_scout[58..0], xhdl7_pfq_gen_7_pfq_data_ea_latch_scout[59]
    )
    xhdl7_pfq_gen_6_pfq_data_ea_latch_din <= pfq_data_ea_d_119_60
    xhdl7_pfq_gen_6_pfq_thrd_latch_scin <= xhdl7_pfq_gen_7_pfq_thrd_latch_scout
    xhdl7_pfq_gen_6_pfq_thrd_latch_din <= pfq_thrd_d_1_1
    xhdl7_pfq_gen_6_pfq_dscr_latch_scin <= cat(xhdl7_pfq_gen_6_pfq_dscr_latch_scout[1..0], xhdl7_pfq_gen_7_pfq_dscr_latch_scout[2])
    xhdl7_pfq_gen_6_pfq_dscr_latch_din <= pfq_dscr_d_5_3
    xhdl7_pfq_gen_7_pfq_stride_latch_scin <= cat(xhdl7_pfq_gen_7_pfq_stride_latch_scout[20..0], xhdl7_pfq_gen_0_pfq_data_ea_latch_scout[59])
    xhdl7_pfq_gen_7_pfq_stride_latch_din <= pfq_stride_d_21_0
    xhdl7_pfq_gen_7_pfq_data_ea_latch_scin <= cat(xhdl7_pfq_gen_7_pfq_data_ea_latch_scout[58..0], xhdl7_pfq_gen_0_pfq_thrd_latch_scout)
    xhdl7_pfq_gen_7_pfq_data_ea_latch_din <= pfq_data_ea_d_59_0
    xhdl7_pfq_gen_7_pfq_thrd_latch_scin <= xhdl7_pfq_gen_0_pfq_dscr_latch_scout[2]
    xhdl7_pfq_gen_7_pfq_thrd_latch_din <= pfq_thrd_d_0_0
    xhdl7_pfq_gen_7_pfq_dscr_latch_scin <= cat(xhdl7_pfq_gen_7_pfq_dscr_latch_scout[1..0], latch_pfq_dup_flag_scout[7])
    xhdl7_pfq_gen_7_pfq_dscr_latch_din <= pfq_dscr_d_2_0
    latch_pfq_dup_flag_scin <= cat(latch_pfq_dup_flag_scout[6..0], pfq_full_latch_scout)
    pfq_full_latch_scin <= pfq_wrt_ptr_latch_scout[2]
    pfq_wrt_ptr_latch_scin <= cat(pfq_wrt_ptr_latch_scout[1..0], latch_pf_state_scout[4])
    latch_pf_state_scin <= cat(latch_pf_state_scout[3..0], latch_pf_count_scout[2])
    latch_pf_count_scin <= cat(latch_pf_count_scout[1..0], latch_pf1_new_stride_scout[21])
    pfq_rd_ptr_latch_scin <= cat(pfq_rd_ptr_latch_scout[1..0], pf3_stride_latch_scout[21])
    pf3_stride_latch_scin <= cat(pf3_stride_latch_scout[20..0], latch_pf3_req_addr_scout[59])
    latch_pf3_req_addr_scin <= cat(latch_pf3_req_addr_scout[58..0], latch_pf3_req_val_scout)
    latch_pf3_req_val_scin <= latch_pf3_thrd_scout
    latch_pf3_thrd_scin <= rpt_func_scan_out
    pf_iar_i0_wen_0_0 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..1])) & (pf_iar_tbl_val_q[0] == lit(0, width: 1)))
    pf_iar_i0_wen_1_1 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..2])) & (pf_iar_tbl_val_q[1] == lit(0, width: 1)))
    pf_iar_i0_wen_2_2 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..3])) & (pf_iar_tbl_val_q[2] == lit(0, width: 1)))
    pf_iar_i0_wen_3_3 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..4])) & (pf_iar_tbl_val_q[3] == lit(0, width: 1)))
    pf_iar_i0_wen_4_4 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..5])) & (pf_iar_tbl_val_q[4] == lit(0, width: 1)))
    pf_iar_i0_wen_5_5 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..6])) & (pf_iar_tbl_val_q[5] == lit(0, width: 1)))
    pf_iar_i0_wen_6_6 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..7])) & (pf_iar_tbl_val_q[6] == lit(0, width: 1)))
    pf_iar_i0_wen_7_7 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..8])) & (pf_iar_tbl_val_q[7] == lit(0, width: 1)))
    pf_iar_i0_wen_8_8 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..9])) & (pf_iar_tbl_val_q[8] == lit(0, width: 1)))
    pf_iar_i0_wen_9_9 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..10])) & (pf_iar_tbl_val_q[9] == lit(0, width: 1)))
    pf_iar_i0_wen_10_10 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..11])) & (pf_iar_tbl_val_q[10] == lit(0, width: 1)))
    pf_iar_i0_wen_11_11 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..12])) & (pf_iar_tbl_val_q[11] == lit(0, width: 1)))
    pf_iar_i0_wen_12_12 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..13])) & (pf_iar_tbl_val_q[12] == lit(0, width: 1)))
    pf_iar_i0_wen_13_13 <= ((new_itag_i0_val & reduce_and(pf_iar_tbl_val_q[15..14])) & (pf_iar_tbl_val_q[13] == lit(0, width: 1)))
    pf_iar_i0_wen_14_14 <= (new_itag_i0_val & (pf_iar_tbl_val_q[15..14] == lit(2, width: 2)))
    pf_iar_i0_wen_15_15 <= (new_itag_i0_val & (pf_iar_tbl_val_q[15] == lit(0, width: 1)))
    pf_iar_i0_wen <= cat(
      pf_iar_i0_wen_15_15, pf_iar_i0_wen_14_14, pf_iar_i0_wen_13_13, pf_iar_i0_wen_12_12,
      pf_iar_i0_wen_11_11, pf_iar_i0_wen_10_10, pf_iar_i0_wen_9_9, pf_iar_i0_wen_8_8,
      pf_iar_i0_wen_7_7, pf_iar_i0_wen_6_6, pf_iar_i0_wen_5_5, pf_iar_i0_wen_4_4, pf_iar_i0_wen_3_3,
      pf_iar_i0_wen_2_2, pf_iar_i0_wen_1_1, pf_iar_i0_wen_0_0
    )
    pf_iar_i1_wen_0_0 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..1])) & (pf_iar_val_for_i1[0] == lit(0, width: 1)))
    pf_iar_i1_wen_1_1 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..2])) & (pf_iar_val_for_i1[1] == lit(0, width: 1)))
    pf_iar_i1_wen_2_2 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..3])) & (pf_iar_val_for_i1[2] == lit(0, width: 1)))
    pf_iar_i1_wen_3_3 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..4])) & (pf_iar_val_for_i1[3] == lit(0, width: 1)))
    pf_iar_i1_wen_4_4 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..5])) & (pf_iar_val_for_i1[4] == lit(0, width: 1)))
    pf_iar_i1_wen_5_5 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..6])) & (pf_iar_val_for_i1[5] == lit(0, width: 1)))
    pf_iar_i1_wen_6_6 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..7])) & (pf_iar_val_for_i1[6] == lit(0, width: 1)))
    pf_iar_i1_wen_7_7 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..8])) & (pf_iar_val_for_i1[7] == lit(0, width: 1)))
    pf_iar_i1_wen_8_8 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..9])) & (pf_iar_val_for_i1[8] == lit(0, width: 1)))
    pf_iar_i1_wen_9_9 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..10])) & (pf_iar_val_for_i1[9] == lit(0, width: 1)))
    pf_iar_i1_wen_10_10 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..11])) & (pf_iar_val_for_i1[10] == lit(0, width: 1)))
    pf_iar_i1_wen_11_11 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..12])) & (pf_iar_val_for_i1[11] == lit(0, width: 1)))
    pf_iar_i1_wen_12_12 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..13])) & (pf_iar_val_for_i1[12] == lit(0, width: 1)))
    pf_iar_i1_wen_13_13 <= ((new_itag_i1_val & reduce_and(pf_iar_val_for_i1[15..14])) & (pf_iar_val_for_i1[13] == lit(0, width: 1)))
    pf_iar_i1_wen_14_14 <= (new_itag_i1_val & (pf_iar_val_for_i1[15..14] == lit(2, width: 2)))
    pf_iar_i1_wen_15_15 <= (new_itag_i1_val & (pf_iar_val_for_i1[15] == lit(0, width: 1)))
    pf_iar_i1_wen <= cat(
      pf_iar_i1_wen_15_15, pf_iar_i1_wen_14_14, pf_iar_i1_wen_13_13, pf_iar_i1_wen_12_12,
      pf_iar_i1_wen_11_11, pf_iar_i1_wen_10_10, pf_iar_i1_wen_9_9, pf_iar_i1_wen_8_8,
      pf_iar_i1_wen_7_7, pf_iar_i1_wen_6_6, pf_iar_i1_wen_5_5, pf_iar_i1_wen_4_4, pf_iar_i1_wen_3_3,
      pf_iar_i1_wen_2_2, pf_iar_i1_wen_1_1, pf_iar_i1_wen_0_0
    )
    _pf_iar_tbl_reset_0_0_82 = ((odq_report_itag_q == xhdl4_pf_iar_table_15_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_15_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_0_0 <= ((_pf_iar_tbl_reset_0_0_82 & odq_resolved_q) & pf_iar_tbl_val_q[0])
    _pf_iar_tbl_reset_1_1_83 = ((odq_report_itag_q == xhdl4_pf_iar_table_14_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_14_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_1_1 <= ((_pf_iar_tbl_reset_1_1_83 & odq_resolved_q) & pf_iar_tbl_val_q[1])
    _pf_iar_tbl_reset_2_2_84 = ((odq_report_itag_q == xhdl4_pf_iar_table_13_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_13_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_2_2 <= ((_pf_iar_tbl_reset_2_2_84 & odq_resolved_q) & pf_iar_tbl_val_q[2])
    _pf_iar_tbl_reset_3_3_85 = ((odq_report_itag_q == xhdl4_pf_iar_table_12_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_12_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_3_3 <= ((_pf_iar_tbl_reset_3_3_85 & odq_resolved_q) & pf_iar_tbl_val_q[3])
    _pf_iar_tbl_reset_4_4_86 = ((odq_report_itag_q == xhdl4_pf_iar_table_11_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_11_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_4_4 <= ((_pf_iar_tbl_reset_4_4_86 & odq_resolved_q) & pf_iar_tbl_val_q[4])
    _pf_iar_tbl_reset_5_5_87 = ((odq_report_itag_q == xhdl4_pf_iar_table_10_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_10_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_5_5 <= ((_pf_iar_tbl_reset_5_5_87 & odq_resolved_q) & pf_iar_tbl_val_q[5])
    _pf_iar_tbl_reset_6_6_88 = ((odq_report_itag_q == xhdl4_pf_iar_table_9_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_9_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_6_6 <= ((_pf_iar_tbl_reset_6_6_88 & odq_resolved_q) & pf_iar_tbl_val_q[6])
    _pf_iar_tbl_reset_7_7_89 = ((odq_report_itag_q == xhdl4_pf_iar_table_8_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_8_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_7_7 <= ((_pf_iar_tbl_reset_7_7_89 & odq_resolved_q) & pf_iar_tbl_val_q[7])
    _pf_iar_tbl_reset_8_8_90 = ((odq_report_itag_q == xhdl4_pf_iar_table_7_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_7_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_8_8 <= ((_pf_iar_tbl_reset_8_8_90 & odq_resolved_q) & pf_iar_tbl_val_q[8])
    _pf_iar_tbl_reset_9_9_91 = ((odq_report_itag_q == xhdl4_pf_iar_table_6_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_6_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_9_9 <= ((_pf_iar_tbl_reset_9_9_91 & odq_resolved_q) & pf_iar_tbl_val_q[9])
    _pf_iar_tbl_reset_10_10_92 = ((odq_report_itag_q == xhdl4_pf_iar_table_5_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_5_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_10_10 <= ((_pf_iar_tbl_reset_10_10_92 & odq_resolved_q) & pf_iar_tbl_val_q[10])
    _pf_iar_tbl_reset_11_11_93 = ((odq_report_itag_q == xhdl4_pf_iar_table_4_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_4_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_11_11 <= ((_pf_iar_tbl_reset_11_11_93 & odq_resolved_q) & pf_iar_tbl_val_q[11])
    _pf_iar_tbl_reset_12_12_94 = ((odq_report_itag_q == xhdl4_pf_iar_table_3_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_3_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_12_12 <= ((_pf_iar_tbl_reset_12_12_94 & odq_resolved_q) & pf_iar_tbl_val_q[12])
    _pf_iar_tbl_reset_13_13_95 = ((odq_report_itag_q == xhdl4_pf_iar_table_2_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_2_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_13_13 <= ((_pf_iar_tbl_reset_13_13_95 & odq_resolved_q) & pf_iar_tbl_val_q[13])
    _pf_iar_tbl_reset_14_14_96 = ((odq_report_itag_q == xhdl4_pf_iar_table_1_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_1_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_14_14 <= ((_pf_iar_tbl_reset_14_14_96 & odq_resolved_q) & pf_iar_tbl_val_q[14])
    _pf_iar_tbl_reset_15_15_97 = ((odq_report_itag_q == xhdl4_pf_iar_table_0_pf_itag_tbl_latch_dout) & reduce_or((odq_report_tid_q & xhdl4_pf_iar_table_0_pf_tid_tbl_latch_dout)))
    pf_iar_tbl_reset_15_15 <= ((_pf_iar_tbl_reset_15_15_97 & odq_resolved_q) & pf_iar_tbl_val_q[15])
    pf_iar_tbl_reset <= cat(
      pf_iar_tbl_reset_15_15, pf_iar_tbl_reset_14_14, pf_iar_tbl_reset_13_13, pf_iar_tbl_reset_12_12,
      pf_iar_tbl_reset_11_11, pf_iar_tbl_reset_10_10, pf_iar_tbl_reset_9_9, pf_iar_tbl_reset_8_8,
      pf_iar_tbl_reset_7_7, pf_iar_tbl_reset_6_6, pf_iar_tbl_reset_5_5, pf_iar_tbl_reset_4_4,
      pf_iar_tbl_reset_3_3, pf_iar_tbl_reset_2_2, pf_iar_tbl_reset_1_1, pf_iar_tbl_reset_0_0
    )
    pf_itag_tbl_act_0_0 <= (((pf_iar_i0_wen_0_0 | pf_iar_i1_wen_0_0) | pf_iar_tbl_reset_0_0) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_1_1 <= (((pf_iar_i0_wen_1_1 | pf_iar_i1_wen_1_1) | pf_iar_tbl_reset_1_1) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_2_2 <= (((pf_iar_i0_wen_2_2 | pf_iar_i1_wen_2_2) | pf_iar_tbl_reset_2_2) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_3_3 <= (((pf_iar_i0_wen_3_3 | pf_iar_i1_wen_3_3) | pf_iar_tbl_reset_3_3) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_4_4 <= (((pf_iar_i0_wen_4_4 | pf_iar_i1_wen_4_4) | pf_iar_tbl_reset_4_4) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_5_5 <= (((pf_iar_i0_wen_5_5 | pf_iar_i1_wen_5_5) | pf_iar_tbl_reset_5_5) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_6_6 <= (((pf_iar_i0_wen_6_6 | pf_iar_i1_wen_6_6) | pf_iar_tbl_reset_6_6) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_7_7 <= (((pf_iar_i0_wen_7_7 | pf_iar_i1_wen_7_7) | pf_iar_tbl_reset_7_7) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_8_8 <= (((pf_iar_i0_wen_8_8 | pf_iar_i1_wen_8_8) | pf_iar_tbl_reset_8_8) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_9_9 <= (((pf_iar_i0_wen_9_9 | pf_iar_i1_wen_9_9) | pf_iar_tbl_reset_9_9) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_10_10 <= (((pf_iar_i0_wen_10_10 | pf_iar_i1_wen_10_10) | pf_iar_tbl_reset_10_10) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_11_11 <= (((pf_iar_i0_wen_11_11 | pf_iar_i1_wen_11_11) | pf_iar_tbl_reset_11_11) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_12_12 <= (((pf_iar_i0_wen_12_12 | pf_iar_i1_wen_12_12) | pf_iar_tbl_reset_12_12) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_13_13 <= (((pf_iar_i0_wen_13_13 | pf_iar_i1_wen_13_13) | pf_iar_tbl_reset_13_13) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_14_14 <= (((pf_iar_i0_wen_14_14 | pf_iar_i1_wen_14_14) | pf_iar_tbl_reset_14_14) | reduce_or(cp_flush_q))
    pf_itag_tbl_act_15_15 <= (((pf_iar_i0_wen_15_15 | pf_iar_i1_wen_15_15) | pf_iar_tbl_reset_15_15) | reduce_or(cp_flush_q))
    pf_itag_tbl_act <= cat(
      pf_itag_tbl_act_15_15, pf_itag_tbl_act_14_14, pf_itag_tbl_act_13_13, pf_itag_tbl_act_12_12,
      pf_itag_tbl_act_11_11, pf_itag_tbl_act_10_10, pf_itag_tbl_act_9_9, pf_itag_tbl_act_8_8,
      pf_itag_tbl_act_7_7, pf_itag_tbl_act_6_6, pf_itag_tbl_act_5_5, pf_itag_tbl_act_4_4,
      pf_itag_tbl_act_3_3, pf_itag_tbl_act_2_2, pf_itag_tbl_act_1_1, pf_itag_tbl_act_0_0
    )
    _pf_iar_tbl_d_11_0_98 = mux((pf_iar_i1_wen_0_0 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_15_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_11_0 <= mux((pf_iar_i0_wen_0_0 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_11_0_98)
    _pf_iar_tbl_d_23_12_99 = mux((pf_iar_i1_wen_1_1 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_14_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_23_12 <= mux((pf_iar_i0_wen_1_1 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_23_12_99)
    _pf_iar_tbl_d_35_24_100 = mux((pf_iar_i1_wen_2_2 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_13_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_35_24 <= mux((pf_iar_i0_wen_2_2 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_35_24_100)
    _pf_iar_tbl_d_47_36_101 = mux((pf_iar_i1_wen_3_3 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_12_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_47_36 <= mux((pf_iar_i0_wen_3_3 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_47_36_101)
    _pf_iar_tbl_d_59_48_102 = mux((pf_iar_i1_wen_4_4 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_11_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_59_48 <= mux((pf_iar_i0_wen_4_4 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_59_48_102)
    _pf_iar_tbl_d_71_60_103 = mux((pf_iar_i1_wen_5_5 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_10_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_71_60 <= mux((pf_iar_i0_wen_5_5 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_71_60_103)
    _pf_iar_tbl_d_83_72_104 = mux((pf_iar_i1_wen_6_6 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_9_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_83_72 <= mux((pf_iar_i0_wen_6_6 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_83_72_104)
    _pf_iar_tbl_d_95_84_105 = mux((pf_iar_i1_wen_7_7 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_8_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_95_84 <= mux((pf_iar_i0_wen_7_7 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_95_84_105)
    _pf_iar_tbl_d_107_96_106 = mux((pf_iar_i1_wen_8_8 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_7_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_107_96 <= mux((pf_iar_i0_wen_8_8 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_107_96_106)
    _pf_iar_tbl_d_119_108_107 = mux((pf_iar_i1_wen_9_9 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_6_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_119_108 <= mux((pf_iar_i0_wen_9_9 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_119_108_107)
    _pf_iar_tbl_d_131_120_108 = mux((pf_iar_i1_wen_10_10 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_5_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_131_120 <= mux((pf_iar_i0_wen_10_10 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_131_120_108)
    _pf_iar_tbl_d_143_132_109 = mux((pf_iar_i1_wen_11_11 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_4_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_143_132 <= mux((pf_iar_i0_wen_11_11 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_143_132_109)
    _pf_iar_tbl_d_155_144_110 = mux((pf_iar_i1_wen_12_12 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_3_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_155_144 <= mux((pf_iar_i0_wen_12_12 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_155_144_110)
    _pf_iar_tbl_d_167_156_111 = mux((pf_iar_i1_wen_13_13 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_2_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_167_156 <= mux((pf_iar_i0_wen_13_13 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_167_156_111)
    _pf_iar_tbl_d_179_168_112 = mux((pf_iar_i1_wen_14_14 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_1_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_179_168 <= mux((pf_iar_i0_wen_14_14 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_179_168_112)
    _pf_iar_tbl_d_191_180_113 = mux((pf_iar_i1_wen_15_15 == lit(1, width: 1)), rv_i1_ifar_q, xhdl4_pf_iar_table_0_pf_iar_tbl_latch_dout)
    pf_iar_tbl_d_191_180 <= mux((pf_iar_i0_wen_15_15 == lit(1, width: 1)), rv_i0_ifar_q, _pf_iar_tbl_d_191_180_113)
    pf_iar_tbl_d <= cat(
      pf_iar_tbl_d_191_180, pf_iar_tbl_d_179_168, pf_iar_tbl_d_167_156, pf_iar_tbl_d_155_144,
      pf_iar_tbl_d_143_132, pf_iar_tbl_d_131_120, pf_iar_tbl_d_119_108, pf_iar_tbl_d_107_96,
      pf_iar_tbl_d_95_84, pf_iar_tbl_d_83_72, pf_iar_tbl_d_71_60, pf_iar_tbl_d_59_48,
      pf_iar_tbl_d_47_36, pf_iar_tbl_d_35_24, pf_iar_tbl_d_23_12, pf_iar_tbl_d_11_0
    )
    _pf_itag_tbl_d_6_0_114 = mux((pf_iar_i1_wen_0_0 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_15_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_6_0 <= mux((pf_iar_i0_wen_0_0 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_6_0_114)
    _pf_itag_tbl_d_13_7_115 = mux((pf_iar_i1_wen_1_1 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_14_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_13_7 <= mux((pf_iar_i0_wen_1_1 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_13_7_115)
    _pf_itag_tbl_d_20_14_116 = mux((pf_iar_i1_wen_2_2 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_13_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_20_14 <= mux((pf_iar_i0_wen_2_2 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_20_14_116)
    _pf_itag_tbl_d_27_21_117 = mux((pf_iar_i1_wen_3_3 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_12_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_27_21 <= mux((pf_iar_i0_wen_3_3 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_27_21_117)
    _pf_itag_tbl_d_34_28_118 = mux((pf_iar_i1_wen_4_4 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_11_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_34_28 <= mux((pf_iar_i0_wen_4_4 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_34_28_118)
    _pf_itag_tbl_d_41_35_119 = mux((pf_iar_i1_wen_5_5 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_10_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_41_35 <= mux((pf_iar_i0_wen_5_5 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_41_35_119)
    _pf_itag_tbl_d_48_42_120 = mux((pf_iar_i1_wen_6_6 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_9_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_48_42 <= mux((pf_iar_i0_wen_6_6 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_48_42_120)
    _pf_itag_tbl_d_55_49_121 = mux((pf_iar_i1_wen_7_7 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_8_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_55_49 <= mux((pf_iar_i0_wen_7_7 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_55_49_121)
    _pf_itag_tbl_d_62_56_122 = mux((pf_iar_i1_wen_8_8 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_7_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_62_56 <= mux((pf_iar_i0_wen_8_8 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_62_56_122)
    _pf_itag_tbl_d_69_63_123 = mux((pf_iar_i1_wen_9_9 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_6_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_69_63 <= mux((pf_iar_i0_wen_9_9 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_69_63_123)
    _pf_itag_tbl_d_76_70_124 = mux((pf_iar_i1_wen_10_10 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_5_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_76_70 <= mux((pf_iar_i0_wen_10_10 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_76_70_124)
    _pf_itag_tbl_d_83_77_125 = mux((pf_iar_i1_wen_11_11 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_4_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_83_77 <= mux((pf_iar_i0_wen_11_11 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_83_77_125)
    _pf_itag_tbl_d_90_84_126 = mux((pf_iar_i1_wen_12_12 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_3_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_90_84 <= mux((pf_iar_i0_wen_12_12 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_90_84_126)
    _pf_itag_tbl_d_97_91_127 = mux((pf_iar_i1_wen_13_13 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_2_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_97_91 <= mux((pf_iar_i0_wen_13_13 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_97_91_127)
    _pf_itag_tbl_d_104_98_128 = mux((pf_iar_i1_wen_14_14 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_1_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_104_98 <= mux((pf_iar_i0_wen_14_14 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_104_98_128)
    _pf_itag_tbl_d_111_105_129 = mux((pf_iar_i1_wen_15_15 == lit(1, width: 1)), rv_i1_itag_q, xhdl4_pf_iar_table_0_pf_itag_tbl_latch_dout)
    pf_itag_tbl_d_111_105 <= mux((pf_iar_i0_wen_15_15 == lit(1, width: 1)), rv_i0_itag_q, _pf_itag_tbl_d_111_105_129)
    pf_itag_tbl_d <= cat(
      pf_itag_tbl_d_111_105, pf_itag_tbl_d_104_98, pf_itag_tbl_d_97_91, pf_itag_tbl_d_90_84,
      pf_itag_tbl_d_83_77, pf_itag_tbl_d_76_70, pf_itag_tbl_d_69_63, pf_itag_tbl_d_62_56,
      pf_itag_tbl_d_55_49, pf_itag_tbl_d_48_42, pf_itag_tbl_d_41_35, pf_itag_tbl_d_34_28,
      pf_itag_tbl_d_27_21, pf_itag_tbl_d_20_14, pf_itag_tbl_d_13_7, pf_itag_tbl_d_6_0
    )
    _pf_tid_tbl_d_0_0_130 = mux((pf_iar_i1_wen_0_0 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_15_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_0_0 <= mux((pf_iar_i0_wen_0_0 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_0_0_130)
    _pf_tid_tbl_d_1_1_131 = mux((pf_iar_i1_wen_1_1 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_14_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_1_1 <= mux((pf_iar_i0_wen_1_1 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_1_1_131)
    _pf_tid_tbl_d_2_2_132 = mux((pf_iar_i1_wen_2_2 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_13_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_2_2 <= mux((pf_iar_i0_wen_2_2 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_2_2_132)
    _pf_tid_tbl_d_3_3_133 = mux((pf_iar_i1_wen_3_3 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_12_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_3_3 <= mux((pf_iar_i0_wen_3_3 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_3_3_133)
    _pf_tid_tbl_d_4_4_134 = mux((pf_iar_i1_wen_4_4 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_11_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_4_4 <= mux((pf_iar_i0_wen_4_4 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_4_4_134)
    _pf_tid_tbl_d_5_5_135 = mux((pf_iar_i1_wen_5_5 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_10_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_5_5 <= mux((pf_iar_i0_wen_5_5 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_5_5_135)
    _pf_tid_tbl_d_6_6_136 = mux((pf_iar_i1_wen_6_6 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_9_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_6_6 <= mux((pf_iar_i0_wen_6_6 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_6_6_136)
    _pf_tid_tbl_d_7_7_137 = mux((pf_iar_i1_wen_7_7 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_8_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_7_7 <= mux((pf_iar_i0_wen_7_7 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_7_7_137)
    _pf_tid_tbl_d_8_8_138 = mux((pf_iar_i1_wen_8_8 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_7_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_8_8 <= mux((pf_iar_i0_wen_8_8 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_8_8_138)
    _pf_tid_tbl_d_9_9_139 = mux((pf_iar_i1_wen_9_9 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_6_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_9_9 <= mux((pf_iar_i0_wen_9_9 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_9_9_139)
    _pf_tid_tbl_d_10_10_140 = mux((pf_iar_i1_wen_10_10 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_5_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_10_10 <= mux((pf_iar_i0_wen_10_10 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_10_10_140)
    _pf_tid_tbl_d_11_11_141 = mux((pf_iar_i1_wen_11_11 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_4_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_11_11 <= mux((pf_iar_i0_wen_11_11 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_11_11_141)
    _pf_tid_tbl_d_12_12_142 = mux((pf_iar_i1_wen_12_12 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_3_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_12_12 <= mux((pf_iar_i0_wen_12_12 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_12_12_142)
    _pf_tid_tbl_d_13_13_143 = mux((pf_iar_i1_wen_13_13 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_2_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_13_13 <= mux((pf_iar_i0_wen_13_13 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_13_13_143)
    _pf_tid_tbl_d_14_14_144 = mux((pf_iar_i1_wen_14_14 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_1_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_14_14 <= mux((pf_iar_i0_wen_14_14 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_14_14_144)
    _pf_tid_tbl_d_15_15_145 = mux((pf_iar_i1_wen_15_15 == lit(1, width: 1)), rv_i1_vld_q, xhdl4_pf_iar_table_0_pf_tid_tbl_latch_dout)
    pf_tid_tbl_d_15_15 <= mux((pf_iar_i0_wen_15_15 == lit(1, width: 1)), rv_i0_vld_q, _pf_tid_tbl_d_15_15_145)
    pf_tid_tbl_d <= cat(
      pf_tid_tbl_d_15_15, pf_tid_tbl_d_14_14, pf_tid_tbl_d_13_13, pf_tid_tbl_d_12_12,
      pf_tid_tbl_d_11_11, pf_tid_tbl_d_10_10, pf_tid_tbl_d_9_9, pf_tid_tbl_d_8_8, pf_tid_tbl_d_7_7,
      pf_tid_tbl_d_6_6, pf_tid_tbl_d_5_5, pf_tid_tbl_d_4_4, pf_tid_tbl_d_3_3, pf_tid_tbl_d_2_2,
      pf_tid_tbl_d_1_1, pf_tid_tbl_d_0_0
    )
    _pf_iar_tbl_val_d_0_0_146 = (~(reduce_or((xhdl4_pf_iar_table_15_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_0_0))
    pf_iar_tbl_val_d_0_0 <= ((pf_iar_i0_wen_0_0 | pf_iar_i1_wen_0_0) | (pf_iar_tbl_val_q[0] & _pf_iar_tbl_val_d_0_0_146))
    _pf_iar_tbl_val_d_1_1_147 = (~(reduce_or((xhdl4_pf_iar_table_14_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_1_1))
    pf_iar_tbl_val_d_1_1 <= ((pf_iar_i0_wen_1_1 | pf_iar_i1_wen_1_1) | (pf_iar_tbl_val_q[1] & _pf_iar_tbl_val_d_1_1_147))
    _pf_iar_tbl_val_d_2_2_148 = (~(reduce_or((xhdl4_pf_iar_table_13_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_2_2))
    pf_iar_tbl_val_d_2_2 <= ((pf_iar_i0_wen_2_2 | pf_iar_i1_wen_2_2) | (pf_iar_tbl_val_q[2] & _pf_iar_tbl_val_d_2_2_148))
    _pf_iar_tbl_val_d_3_3_149 = (~(reduce_or((xhdl4_pf_iar_table_12_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_3_3))
    pf_iar_tbl_val_d_3_3 <= ((pf_iar_i0_wen_3_3 | pf_iar_i1_wen_3_3) | (pf_iar_tbl_val_q[3] & _pf_iar_tbl_val_d_3_3_149))
    _pf_iar_tbl_val_d_4_4_150 = (~(reduce_or((xhdl4_pf_iar_table_11_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_4_4))
    pf_iar_tbl_val_d_4_4 <= ((pf_iar_i0_wen_4_4 | pf_iar_i1_wen_4_4) | (pf_iar_tbl_val_q[4] & _pf_iar_tbl_val_d_4_4_150))
    _pf_iar_tbl_val_d_5_5_151 = (~(reduce_or((xhdl4_pf_iar_table_10_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_5_5))
    pf_iar_tbl_val_d_5_5 <= ((pf_iar_i0_wen_5_5 | pf_iar_i1_wen_5_5) | (pf_iar_tbl_val_q[5] & _pf_iar_tbl_val_d_5_5_151))
    _pf_iar_tbl_val_d_6_6_152 = (~(reduce_or((xhdl4_pf_iar_table_9_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_6_6))
    pf_iar_tbl_val_d_6_6 <= ((pf_iar_i0_wen_6_6 | pf_iar_i1_wen_6_6) | (pf_iar_tbl_val_q[6] & _pf_iar_tbl_val_d_6_6_152))
    _pf_iar_tbl_val_d_7_7_153 = (~(reduce_or((xhdl4_pf_iar_table_8_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_7_7))
    pf_iar_tbl_val_d_7_7 <= ((pf_iar_i0_wen_7_7 | pf_iar_i1_wen_7_7) | (pf_iar_tbl_val_q[7] & _pf_iar_tbl_val_d_7_7_153))
    _pf_iar_tbl_val_d_8_8_154 = (~(reduce_or((xhdl4_pf_iar_table_7_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_8_8))
    pf_iar_tbl_val_d_8_8 <= ((pf_iar_i0_wen_8_8 | pf_iar_i1_wen_8_8) | (pf_iar_tbl_val_q[8] & _pf_iar_tbl_val_d_8_8_154))
    _pf_iar_tbl_val_d_9_9_155 = (~(reduce_or((xhdl4_pf_iar_table_6_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_9_9))
    pf_iar_tbl_val_d_9_9 <= ((pf_iar_i0_wen_9_9 | pf_iar_i1_wen_9_9) | (pf_iar_tbl_val_q[9] & _pf_iar_tbl_val_d_9_9_155))
    _pf_iar_tbl_val_d_10_10_156 = (~(reduce_or((xhdl4_pf_iar_table_5_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_10_10))
    pf_iar_tbl_val_d_10_10 <= ((pf_iar_i0_wen_10_10 | pf_iar_i1_wen_10_10) | (pf_iar_tbl_val_q[10] & _pf_iar_tbl_val_d_10_10_156))
    _pf_iar_tbl_val_d_11_11_157 = (~(reduce_or((xhdl4_pf_iar_table_4_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_11_11))
    pf_iar_tbl_val_d_11_11 <= ((pf_iar_i0_wen_11_11 | pf_iar_i1_wen_11_11) | (pf_iar_tbl_val_q[11] & _pf_iar_tbl_val_d_11_11_157))
    _pf_iar_tbl_val_d_12_12_158 = (~(reduce_or((xhdl4_pf_iar_table_3_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_12_12))
    pf_iar_tbl_val_d_12_12 <= ((pf_iar_i0_wen_12_12 | pf_iar_i1_wen_12_12) | (pf_iar_tbl_val_q[12] & _pf_iar_tbl_val_d_12_12_158))
    _pf_iar_tbl_val_d_13_13_159 = (~(reduce_or((xhdl4_pf_iar_table_2_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_13_13))
    pf_iar_tbl_val_d_13_13 <= ((pf_iar_i0_wen_13_13 | pf_iar_i1_wen_13_13) | (pf_iar_tbl_val_q[13] & _pf_iar_tbl_val_d_13_13_159))
    _pf_iar_tbl_val_d_14_14_160 = (~(reduce_or((xhdl4_pf_iar_table_1_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_14_14))
    pf_iar_tbl_val_d_14_14 <= ((pf_iar_i0_wen_14_14 | pf_iar_i1_wen_14_14) | (pf_iar_tbl_val_q[14] & _pf_iar_tbl_val_d_14_14_160))
    _pf_iar_tbl_val_d_15_15_161 = (~(reduce_or((xhdl4_pf_iar_table_0_pf_tid_tbl_latch_dout & cp_flush_q)) | pf_iar_tbl_reset_15_15))
    pf_iar_tbl_val_d_15_15 <= ((pf_iar_i0_wen_15_15 | pf_iar_i1_wen_15_15) | (pf_iar_tbl_val_q[15] & _pf_iar_tbl_val_d_15_15_161))
    pf_iar_tbl_val_d <= cat(
      pf_iar_tbl_val_d_15_15, pf_iar_tbl_val_d_14_14, pf_iar_tbl_val_d_13_13, pf_iar_tbl_val_d_12_12,
      pf_iar_tbl_val_d_11_11, pf_iar_tbl_val_d_10_10, pf_iar_tbl_val_d_9_9, pf_iar_tbl_val_d_8_8,
      pf_iar_tbl_val_d_7_7, pf_iar_tbl_val_d_6_6, pf_iar_tbl_val_d_5_5, pf_iar_tbl_val_d_4_4,
      pf_iar_tbl_val_d_3_3, pf_iar_tbl_val_d_2_2, pf_iar_tbl_val_d_1_1, pf_iar_tbl_val_d_0_0
    )
    _ex5_itag_match_0_0_162 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_15_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_15_pf_tid_tbl_latch_dout)))
    ex5_itag_match_0_0 <= (_ex5_itag_match_0_0_162 & pf_iar_tbl_val_q[0])
    _ex5_itag_match_1_1_163 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_14_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_14_pf_tid_tbl_latch_dout)))
    ex5_itag_match_1_1 <= (_ex5_itag_match_1_1_163 & pf_iar_tbl_val_q[1])
    _ex5_itag_match_2_2_164 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_13_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_13_pf_tid_tbl_latch_dout)))
    ex5_itag_match_2_2 <= (_ex5_itag_match_2_2_164 & pf_iar_tbl_val_q[2])
    _ex5_itag_match_3_3_165 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_12_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_12_pf_tid_tbl_latch_dout)))
    ex5_itag_match_3_3 <= (_ex5_itag_match_3_3_165 & pf_iar_tbl_val_q[3])
    _ex5_itag_match_4_4_166 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_11_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_11_pf_tid_tbl_latch_dout)))
    ex5_itag_match_4_4 <= (_ex5_itag_match_4_4_166 & pf_iar_tbl_val_q[4])
    _ex5_itag_match_5_5_167 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_10_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_10_pf_tid_tbl_latch_dout)))
    ex5_itag_match_5_5 <= (_ex5_itag_match_5_5_167 & pf_iar_tbl_val_q[5])
    _ex5_itag_match_6_6_168 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_9_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_9_pf_tid_tbl_latch_dout)))
    ex5_itag_match_6_6 <= (_ex5_itag_match_6_6_168 & pf_iar_tbl_val_q[6])
    _ex5_itag_match_7_7_169 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_8_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_8_pf_tid_tbl_latch_dout)))
    ex5_itag_match_7_7 <= (_ex5_itag_match_7_7_169 & pf_iar_tbl_val_q[7])
    _ex5_itag_match_8_8_170 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_7_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_7_pf_tid_tbl_latch_dout)))
    ex5_itag_match_8_8 <= (_ex5_itag_match_8_8_170 & pf_iar_tbl_val_q[8])
    _ex5_itag_match_9_9_171 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_6_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_6_pf_tid_tbl_latch_dout)))
    ex5_itag_match_9_9 <= (_ex5_itag_match_9_9_171 & pf_iar_tbl_val_q[9])
    _ex5_itag_match_10_10_172 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_5_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_5_pf_tid_tbl_latch_dout)))
    ex5_itag_match_10_10 <= (_ex5_itag_match_10_10_172 & pf_iar_tbl_val_q[10])
    _ex5_itag_match_11_11_173 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_4_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_4_pf_tid_tbl_latch_dout)))
    ex5_itag_match_11_11 <= (_ex5_itag_match_11_11_173 & pf_iar_tbl_val_q[11])
    _ex5_itag_match_12_12_174 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_3_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_3_pf_tid_tbl_latch_dout)))
    ex5_itag_match_12_12 <= (_ex5_itag_match_12_12_174 & pf_iar_tbl_val_q[12])
    _ex5_itag_match_13_13_175 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_2_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_2_pf_tid_tbl_latch_dout)))
    ex5_itag_match_13_13 <= (_ex5_itag_match_13_13_175 & pf_iar_tbl_val_q[13])
    _ex5_itag_match_14_14_176 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_1_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_1_pf_tid_tbl_latch_dout)))
    ex5_itag_match_14_14 <= (_ex5_itag_match_14_14_176 & pf_iar_tbl_val_q[14])
    _ex5_itag_match_15_15_177 = ((dcc_pf_ex5_itag == xhdl4_pf_iar_table_0_pf_itag_tbl_latch_dout) & reduce_or((dcc_pf_ex5_thrd_id & xhdl4_pf_iar_table_0_pf_tid_tbl_latch_dout)))
    ex5_itag_match_15_15 <= (_ex5_itag_match_15_15_177 & pf_iar_tbl_val_q[15])
    ex5_itag_match <= cat(
      ex5_itag_match_15_15, ex5_itag_match_14_14, ex5_itag_match_13_13, ex5_itag_match_12_12,
      ex5_itag_match_11_11, ex5_itag_match_10_10, ex5_itag_match_9_9, ex5_itag_match_8_8,
      ex5_itag_match_7_7, ex5_itag_match_6_6, ex5_itag_match_5_5, ex5_itag_match_4_4,
      ex5_itag_match_3_3, ex5_itag_match_2_2, ex5_itag_match_1_1, ex5_itag_match_0_0
    )
    rpt_byp_val_0_0 <= ((rpt_rd_addr == rpt_wrt_addr) & rpt_wen[0])
    rpt_byp_val_1_1 <= ((rpt_rd_addr == rpt_wrt_addr) & rpt_wen[1])
    rpt_byp_val <= cat(rpt_byp_val_1_1, rpt_byp_val_0_0)
    rpt_rd_act_0_0 <= ((dcc_pf_ex5_act & (~rpt_byp_val_0_0)) & (~reduce_and(pfetch_dis_thrd)))
    rpt_rd_act_1_1 <= ((dcc_pf_ex5_act & (~rpt_byp_val_1_1)) & (~reduce_and(pfetch_dis_thrd)))
    rpt_rd_act <= cat(rpt_rd_act_1_1, rpt_rd_act_0_0)
    ex7_rpt_entry0_par_0_0 <= reduce_xor(ex7_rpt_entry0[13..12])
    ex7_rpt_entry0_par_1_1 <= reduce_xor(ex7_rpt_entry0[21..14])
    ex7_rpt_entry0_par_2_2 <= reduce_xor(ex7_rpt_entry0[29..22])
    ex7_rpt_entry0_par_3_3 <= reduce_xor(ex7_rpt_entry0[37..30])
    ex7_rpt_entry0_par_4_4 <= reduce_xor(ex7_rpt_entry0[45..38])
    ex7_rpt_entry0_par_5_5 <= reduce_xor(ex7_rpt_entry0[53..46])
    ex7_rpt_entry0_par_6_6 <= reduce_xor(ex7_rpt_entry0[61..54])
    ex7_rpt_entry0_par_7_7 <= reduce_xor(ex7_rpt_entry0[69..62])
    ex7_rpt_entry0_par <= cat(
      ex7_rpt_entry0_par_7_7, ex7_rpt_entry0_par_6_6, ex7_rpt_entry0_par_5_5, ex7_rpt_entry0_par_4_4,
      ex7_rpt_entry0_par_3_3, ex7_rpt_entry0_par_2_2, ex7_rpt_entry0_par_1_1, ex7_rpt_entry0_par_0_0
    )
    ex7_rpt_entry1_par_0_0 <= reduce_xor(ex7_rpt_entry1[13..12])
    ex7_rpt_entry1_par_1_1 <= reduce_xor(ex7_rpt_entry1[21..14])
    ex7_rpt_entry1_par_2_2 <= reduce_xor(ex7_rpt_entry1[29..22])
    ex7_rpt_entry1_par_3_3 <= reduce_xor(ex7_rpt_entry1[37..30])
    ex7_rpt_entry1_par_4_4 <= reduce_xor(ex7_rpt_entry1[45..38])
    ex7_rpt_entry1_par_5_5 <= reduce_xor(ex7_rpt_entry1[53..46])
    ex7_rpt_entry1_par_6_6 <= reduce_xor(ex7_rpt_entry1[61..54])
    ex7_rpt_entry1_par_7_7 <= reduce_xor(ex7_rpt_entry1[69..62])
    ex7_rpt_entry1_par <= cat(
      ex7_rpt_entry1_par_7_7, ex7_rpt_entry1_par_6_6, ex7_rpt_entry1_par_5_5, ex7_rpt_entry1_par_4_4,
      ex7_rpt_entry1_par_3_3, ex7_rpt_entry1_par_2_2, ex7_rpt_entry1_par_1_1, ex7_rpt_entry1_par_0_0
    )
    new_rpt_entry_11_5 <= ex7_iar_q[11..5]
    new_rpt_entry_55_34 <= ex7_eff_addr_q[21..0]
    new_rpt_entry <= cat(
      lit(1, width: 1), new_rpt_entry_55_34, lit(0, width: 22), new_rpt_entry_11_5, lit(1, width: 2),
      lit(0, width: 2), lit(0, width: 1)
    )
    rpt_data_in_4_4 <= reduce_xor(cat(pf2_gen_pfetch_q, pf2_thrd_q))
    rpt_data_in_5_5 <= reduce_xor(cat(pf2_iar_q[8..5], pf2_pf_state_q, pf2_burst_cnt_q))
    rpt_data_in_6_6 <= reduce_xor(cat(pf2_stride_q[4..0], pf2_iar_q[11..9]))
    rpt_data_in_7_7 <= reduce_xor(pf2_stride_q[12..5])
    rpt_data_in_8_8 <= reduce_xor(pf2_stride_q[20..13])
    rpt_data_in_9_9 <= reduce_xor(cat(pf2_data_ea_q[6..0], pf2_stride_q[21]))
    rpt_data_in_10_10 <= reduce_xor(pf2_data_ea_q[14..7])
    rpt_data_in_11_11 <= reduce_xor(cat(cat(rpt_data_in_69_69, pf2_data_ea_q[21..15]), inj_pfetch_parity_q))
    rpt_data_in_24_18 <= pf2_iar_q[11..5]
    rpt_data_in_68_47 <= pf2_data_ea_q[21..0]
    rpt_data_in_69_69 <= (~reduce_or(pf2_rpt_pe_q))
    rpt_data_in <= cat(
      rpt_data_in_69_69, rpt_data_in_68_47, pf2_stride_q, rpt_data_in_24_18, pf2_pf_state_q,
      pf2_burst_cnt_q, pf2_gen_pfetch_q, pf2_thrd_q, rpt_data_in_11_11, rpt_data_in_10_10,
      rpt_data_in_9_9, rpt_data_in_8_8, rpt_data_in_7_7, rpt_data_in_6_6, rpt_data_in_5_5,
      rpt_data_in_4_4, lit(0, width: 4)
    )
    rpt_lru_d_0_0 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_31_iDummy), new_rpt_lru, rpt_lru_q[0])
    rpt_lru_d_1_1 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_30_iDummy), new_rpt_lru, rpt_lru_q[1])
    rpt_lru_d_2_2 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_29_iDummy), new_rpt_lru, rpt_lru_q[2])
    rpt_lru_d_3_3 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_28_iDummy), new_rpt_lru, rpt_lru_q[3])
    rpt_lru_d_4_4 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_27_iDummy), new_rpt_lru, rpt_lru_q[4])
    rpt_lru_d_5_5 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_26_iDummy), new_rpt_lru, rpt_lru_q[5])
    rpt_lru_d_6_6 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_25_iDummy), new_rpt_lru, rpt_lru_q[6])
    rpt_lru_d_7_7 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_24_iDummy), new_rpt_lru, rpt_lru_q[7])
    rpt_lru_d_8_8 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_23_iDummy), new_rpt_lru, rpt_lru_q[8])
    rpt_lru_d_9_9 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_22_iDummy), new_rpt_lru, rpt_lru_q[9])
    rpt_lru_d_10_10 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_21_iDummy), new_rpt_lru, rpt_lru_q[10])
    rpt_lru_d_11_11 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_20_iDummy), new_rpt_lru, rpt_lru_q[11])
    rpt_lru_d_12_12 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_19_iDummy), new_rpt_lru, rpt_lru_q[12])
    rpt_lru_d_13_13 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_18_iDummy), new_rpt_lru, rpt_lru_q[13])
    rpt_lru_d_14_14 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_17_iDummy), new_rpt_lru, rpt_lru_q[14])
    rpt_lru_d_15_15 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_16_iDummy), new_rpt_lru, rpt_lru_q[15])
    rpt_lru_d_16_16 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_15_iDummy), new_rpt_lru, rpt_lru_q[16])
    rpt_lru_d_17_17 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_14_iDummy), new_rpt_lru, rpt_lru_q[17])
    rpt_lru_d_18_18 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_13_iDummy), new_rpt_lru, rpt_lru_q[18])
    rpt_lru_d_19_19 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_12_iDummy), new_rpt_lru, rpt_lru_q[19])
    rpt_lru_d_20_20 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_11_iDummy), new_rpt_lru, rpt_lru_q[20])
    rpt_lru_d_21_21 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_10_iDummy), new_rpt_lru, rpt_lru_q[21])
    rpt_lru_d_22_22 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_9_iDummy), new_rpt_lru, rpt_lru_q[22])
    rpt_lru_d_23_23 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_8_iDummy), new_rpt_lru, rpt_lru_q[23])
    rpt_lru_d_24_24 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_7_iDummy), new_rpt_lru, rpt_lru_q[24])
    rpt_lru_d_25_25 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_6_iDummy), new_rpt_lru, rpt_lru_q[25])
    rpt_lru_d_26_26 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_5_iDummy), new_rpt_lru, rpt_lru_q[26])
    rpt_lru_d_27_27 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_4_iDummy), new_rpt_lru, rpt_lru_q[27])
    rpt_lru_d_28_28 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_3_iDummy), new_rpt_lru, rpt_lru_q[28])
    rpt_lru_d_29_29 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_2_iDummy), new_rpt_lru, rpt_lru_q[29])
    rpt_lru_d_30_30 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_1_iDummy), new_rpt_lru, rpt_lru_q[30])
    rpt_lru_d_31_31 <= mux((pf2_iar_q[4..0] == xhdl6_rpt_lru_gen_0_iDummy), new_rpt_lru, rpt_lru_q[31])
    rpt_lru_d <= cat(
      rpt_lru_d_31_31, rpt_lru_d_30_30, rpt_lru_d_29_29, rpt_lru_d_28_28, rpt_lru_d_27_27,
      rpt_lru_d_26_26, rpt_lru_d_25_25, rpt_lru_d_24_24, rpt_lru_d_23_23, rpt_lru_d_22_22,
      rpt_lru_d_21_21, rpt_lru_d_20_20, rpt_lru_d_19_19, rpt_lru_d_18_18, rpt_lru_d_17_17,
      rpt_lru_d_16_16, rpt_lru_d_15_15, rpt_lru_d_14_14, rpt_lru_d_13_13, rpt_lru_d_12_12,
      rpt_lru_d_11_11, rpt_lru_d_10_10, rpt_lru_d_9_9, rpt_lru_d_8_8, rpt_lru_d_7_7, rpt_lru_d_6_6,
      rpt_lru_d_5_5, rpt_lru_d_4_4, rpt_lru_d_3_3, rpt_lru_d_2_2, rpt_lru_d_1_1, rpt_lru_d_0_0
    )
    pfq_wen_0_0 <= (pfq_wrt_val & (pfq_wrt_ptr_q == xhdl7_pfq_gen_7_iDummy))
    pfq_wen_1_1 <= (pfq_wrt_val & (pfq_wrt_ptr_q == xhdl7_pfq_gen_6_iDummy))
    pfq_wen_2_2 <= (pfq_wrt_val & (pfq_wrt_ptr_q == xhdl7_pfq_gen_5_iDummy))
    pfq_wen_3_3 <= (pfq_wrt_val & (pfq_wrt_ptr_q == xhdl7_pfq_gen_4_iDummy))
    pfq_wen_4_4 <= (pfq_wrt_val & (pfq_wrt_ptr_q == xhdl7_pfq_gen_3_iDummy))
    pfq_wen_5_5 <= (pfq_wrt_val & (pfq_wrt_ptr_q == xhdl7_pfq_gen_2_iDummy))
    pfq_wen_6_6 <= (pfq_wrt_val & (pfq_wrt_ptr_q == xhdl7_pfq_gen_1_iDummy))
    pfq_wen_7_7 <= (pfq_wrt_val & (pfq_wrt_ptr_q == xhdl7_pfq_gen_0_iDummy))
    pfq_wen <= cat(
      pfq_wen_7_7, pfq_wen_6_6, pfq_wen_5_5, pfq_wen_4_4, pfq_wen_3_3, pfq_wen_2_2, pfq_wen_1_1,
      pfq_wen_0_0
    )
    pfq_stride_d_21_0 <= mux((pfq_wen_0_0 == lit(1, width: 1)), pf1_rpt_stride_q, xhdl7_pfq_gen_7_pfq_stride_latch_dout)
    pfq_stride_d_43_22 <= mux((pfq_wen_1_1 == lit(1, width: 1)), pf1_rpt_stride_q, xhdl7_pfq_gen_6_pfq_stride_latch_dout)
    pfq_stride_d_65_44 <= mux((pfq_wen_2_2 == lit(1, width: 1)), pf1_rpt_stride_q, xhdl7_pfq_gen_5_pfq_stride_latch_dout)
    pfq_stride_d_87_66 <= mux((pfq_wen_3_3 == lit(1, width: 1)), pf1_rpt_stride_q, xhdl7_pfq_gen_4_pfq_stride_latch_dout)
    pfq_stride_d_109_88 <= mux((pfq_wen_4_4 == lit(1, width: 1)), pf1_rpt_stride_q, xhdl7_pfq_gen_3_pfq_stride_latch_dout)
    pfq_stride_d_131_110 <= mux((pfq_wen_5_5 == lit(1, width: 1)), pf1_rpt_stride_q, xhdl7_pfq_gen_2_pfq_stride_latch_dout)
    pfq_stride_d_153_132 <= mux((pfq_wen_6_6 == lit(1, width: 1)), pf1_rpt_stride_q, xhdl7_pfq_gen_1_pfq_stride_latch_dout)
    pfq_stride_d_175_154 <= mux((pfq_wen_7_7 == lit(1, width: 1)), pf1_rpt_stride_q, xhdl7_pfq_gen_0_pfq_stride_latch_dout)
    pfq_stride_d <= cat(
      pfq_stride_d_175_154, pfq_stride_d_153_132, pfq_stride_d_131_110, pfq_stride_d_109_88,
      pfq_stride_d_87_66, pfq_stride_d_65_44, pfq_stride_d_43_22, pfq_stride_d_21_0
    )
    pfq_data_ea_d_59_0 <= mux((pfq_wen_0_0 == lit(1, width: 1)), pf1_new_data_ea, xhdl7_pfq_gen_7_pfq_data_ea_latch_dout)
    pfq_data_ea_d_119_60 <= mux((pfq_wen_1_1 == lit(1, width: 1)), pf1_new_data_ea, xhdl7_pfq_gen_6_pfq_data_ea_latch_dout)
    pfq_data_ea_d_179_120 <= mux((pfq_wen_2_2 == lit(1, width: 1)), pf1_new_data_ea, xhdl7_pfq_gen_5_pfq_data_ea_latch_dout)
    pfq_data_ea_d_239_180 <= mux((pfq_wen_3_3 == lit(1, width: 1)), pf1_new_data_ea, xhdl7_pfq_gen_4_pfq_data_ea_latch_dout)
    pfq_data_ea_d_299_240 <= mux((pfq_wen_4_4 == lit(1, width: 1)), pf1_new_data_ea, xhdl7_pfq_gen_3_pfq_data_ea_latch_dout)
    pfq_data_ea_d_359_300 <= mux((pfq_wen_5_5 == lit(1, width: 1)), pf1_new_data_ea, xhdl7_pfq_gen_2_pfq_data_ea_latch_dout)
    pfq_data_ea_d_419_360 <= mux((pfq_wen_6_6 == lit(1, width: 1)), pf1_new_data_ea, xhdl7_pfq_gen_1_pfq_data_ea_latch_dout)
    pfq_data_ea_d_479_420 <= mux((pfq_wen_7_7 == lit(1, width: 1)), pf1_new_data_ea, xhdl7_pfq_gen_0_pfq_data_ea_latch_dout)
    pfq_data_ea_d <= cat(
      pfq_data_ea_d_479_420, pfq_data_ea_d_419_360, pfq_data_ea_d_359_300, pfq_data_ea_d_299_240,
      pfq_data_ea_d_239_180, pfq_data_ea_d_179_120, pfq_data_ea_d_119_60, pfq_data_ea_d_59_0
    )
    pfq_dup_flag_d_0_0 <= mux((pfq_wen_0_0 == lit(1, width: 1)), pf1_dup_flag_q, pfq_dup_flag_q[0])
    pfq_dup_flag_d_1_1 <= mux((pfq_wen_1_1 == lit(1, width: 1)), pf1_dup_flag_q, pfq_dup_flag_q[1])
    pfq_dup_flag_d_2_2 <= mux((pfq_wen_2_2 == lit(1, width: 1)), pf1_dup_flag_q, pfq_dup_flag_q[2])
    pfq_dup_flag_d_3_3 <= mux((pfq_wen_3_3 == lit(1, width: 1)), pf1_dup_flag_q, pfq_dup_flag_q[3])
    pfq_dup_flag_d_4_4 <= mux((pfq_wen_4_4 == lit(1, width: 1)), pf1_dup_flag_q, pfq_dup_flag_q[4])
    pfq_dup_flag_d_5_5 <= mux((pfq_wen_5_5 == lit(1, width: 1)), pf1_dup_flag_q, pfq_dup_flag_q[5])
    pfq_dup_flag_d_6_6 <= mux((pfq_wen_6_6 == lit(1, width: 1)), pf1_dup_flag_q, pfq_dup_flag_q[6])
    pfq_dup_flag_d_7_7 <= mux((pfq_wen_7_7 == lit(1, width: 1)), pf1_dup_flag_q, pfq_dup_flag_q[7])
    pfq_dup_flag_d <= cat(
      pfq_dup_flag_d_7_7, pfq_dup_flag_d_6_6, pfq_dup_flag_d_5_5, pfq_dup_flag_d_4_4,
      pfq_dup_flag_d_3_3, pfq_dup_flag_d_2_2, pfq_dup_flag_d_1_1, pfq_dup_flag_d_0_0
    )
    _pfq_thrd_d_0_0_178 = mux((pf_done & (pfq_rd_ptr_q == xhdl7_pfq_gen_7_iDummy)), lit(0, width: 1), xhdl7_pfq_gen_7_pfq_thrd_latch_dout)
    pfq_thrd_d_0_0 <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 1), mux((pfq_wen_0_0 == lit(1, width: 1)), pf1_thrd_q, _pfq_thrd_d_0_0_178))
    _pfq_thrd_d_1_1_179 = mux((pf_done & (pfq_rd_ptr_q == xhdl7_pfq_gen_6_iDummy)), lit(0, width: 1), xhdl7_pfq_gen_6_pfq_thrd_latch_dout)
    pfq_thrd_d_1_1 <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 1), mux((pfq_wen_1_1 == lit(1, width: 1)), pf1_thrd_q, _pfq_thrd_d_1_1_179))
    _pfq_thrd_d_2_2_180 = mux((pf_done & (pfq_rd_ptr_q == xhdl7_pfq_gen_5_iDummy)), lit(0, width: 1), xhdl7_pfq_gen_5_pfq_thrd_latch_dout)
    pfq_thrd_d_2_2 <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 1), mux((pfq_wen_2_2 == lit(1, width: 1)), pf1_thrd_q, _pfq_thrd_d_2_2_180))
    _pfq_thrd_d_3_3_181 = mux((pf_done & (pfq_rd_ptr_q == xhdl7_pfq_gen_4_iDummy)), lit(0, width: 1), xhdl7_pfq_gen_4_pfq_thrd_latch_dout)
    pfq_thrd_d_3_3 <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 1), mux((pfq_wen_3_3 == lit(1, width: 1)), pf1_thrd_q, _pfq_thrd_d_3_3_181))
    _pfq_thrd_d_4_4_182 = mux((pf_done & (pfq_rd_ptr_q == xhdl7_pfq_gen_3_iDummy)), lit(0, width: 1), xhdl7_pfq_gen_3_pfq_thrd_latch_dout)
    pfq_thrd_d_4_4 <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 1), mux((pfq_wen_4_4 == lit(1, width: 1)), pf1_thrd_q, _pfq_thrd_d_4_4_182))
    _pfq_thrd_d_5_5_183 = mux((pf_done & (pfq_rd_ptr_q == xhdl7_pfq_gen_2_iDummy)), lit(0, width: 1), xhdl7_pfq_gen_2_pfq_thrd_latch_dout)
    pfq_thrd_d_5_5 <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 1), mux((pfq_wen_5_5 == lit(1, width: 1)), pf1_thrd_q, _pfq_thrd_d_5_5_183))
    _pfq_thrd_d_6_6_184 = mux((pf_done & (pfq_rd_ptr_q == xhdl7_pfq_gen_1_iDummy)), lit(0, width: 1), xhdl7_pfq_gen_1_pfq_thrd_latch_dout)
    pfq_thrd_d_6_6 <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 1), mux((pfq_wen_6_6 == lit(1, width: 1)), pf1_thrd_q, _pfq_thrd_d_6_6_184))
    _pfq_thrd_d_7_7_185 = mux((pf_done & (pfq_rd_ptr_q == xhdl7_pfq_gen_0_iDummy)), lit(0, width: 1), xhdl7_pfq_gen_0_pfq_thrd_latch_dout)
    pfq_thrd_d_7_7 <= mux((ctl_pf_clear_queue == lit(1, width: 1)), lit(0, width: 1), mux((pfq_wen_7_7 == lit(1, width: 1)), pf1_thrd_q, _pfq_thrd_d_7_7_185))
    pfq_thrd_d <= cat(
      pfq_thrd_d_7_7, pfq_thrd_d_6_6, pfq_thrd_d_5_5, pfq_thrd_d_4_4, pfq_thrd_d_3_3, pfq_thrd_d_2_2,
      pfq_thrd_d_1_1, pfq_thrd_d_0_0
    )
    pfq_dscr_d_2_0 <= mux((pfq_wen_0_0 == lit(1, width: 1)), pf1_dscr[2..0], xhdl7_pfq_gen_7_pfq_dscr_latch_dout)
    pfq_dscr_d_5_3 <= mux((pfq_wen_1_1 == lit(1, width: 1)), pf1_dscr[2..0], xhdl7_pfq_gen_6_pfq_dscr_latch_dout)
    pfq_dscr_d_8_6 <= mux((pfq_wen_2_2 == lit(1, width: 1)), pf1_dscr[2..0], xhdl7_pfq_gen_5_pfq_dscr_latch_dout)
    pfq_dscr_d_11_9 <= mux((pfq_wen_3_3 == lit(1, width: 1)), pf1_dscr[2..0], xhdl7_pfq_gen_4_pfq_dscr_latch_dout)
    pfq_dscr_d_14_12 <= mux((pfq_wen_4_4 == lit(1, width: 1)), pf1_dscr[2..0], xhdl7_pfq_gen_3_pfq_dscr_latch_dout)
    pfq_dscr_d_17_15 <= mux((pfq_wen_5_5 == lit(1, width: 1)), pf1_dscr[2..0], xhdl7_pfq_gen_2_pfq_dscr_latch_dout)
    pfq_dscr_d_20_18 <= mux((pfq_wen_6_6 == lit(1, width: 1)), pf1_dscr[2..0], xhdl7_pfq_gen_1_pfq_dscr_latch_dout)
    pfq_dscr_d_23_21 <= mux((pfq_wen_7_7 == lit(1, width: 1)), pf1_dscr[2..0], xhdl7_pfq_gen_0_pfq_dscr_latch_dout)
    pfq_dscr_d <= cat(
      pfq_dscr_d_23_21, pfq_dscr_d_20_18, pfq_dscr_d_17_15, pfq_dscr_d_14_12, pfq_dscr_d_11_9,
      pfq_dscr_d_8_6, pfq_dscr_d_5_3, pfq_dscr_d_2_0
    )
    pf_nxt_state_0_0 <= (pf_nxt_idle | ctl_pf_clear_queue)
    pf_nxt_state_1_1 <= (pf_nxt_done & (~ctl_pf_clear_queue))
    pf_nxt_state_2_2 <= (pf_nxt_next & (~ctl_pf_clear_queue))
    pf_nxt_state_3_3 <= (pf_nxt_send & (~ctl_pf_clear_queue))
    pf_nxt_state_4_4 <= (pf_nxt_gen & (~ctl_pf_clear_queue))
    pf_nxt_state <= cat(pf_nxt_state_4_4, pf_nxt_state_3_3, pf_nxt_state_2_2, pf_nxt_state_1_1, pf_nxt_state_0_0)
    sov <= cat(
      rv_i0_vld_latch_scout, rv_i0_isLoad_latch_scout, rv_i0_rte_lq_latch_scout,
      rv_i0_ifar_latch_scout, rv_i0_itag_latch_scout, rv_i1_vld_latch_scout, rv_i1_isLoad_latch_scout,
      rv_i1_rte_lq_latch_scout, rv_i1_ifar_latch_scout, rv_i1_itag_latch_scout, cp_flush_latch_scout,
      cp_flush2_latch_scout, cp_flush3_latch_scout, cp_flush4_latch_scout,
      inj_pfetch_parity_latch_scout, odq_resolved_latch_scout, odq_report_itag_latch_scout,
      odq_report_tid_latch_scout, xhdl4_pf_iar_table_0_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_1_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_2_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_3_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_4_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_5_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_6_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_7_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_8_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_9_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_10_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_11_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_12_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_13_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_14_pf_iar_tbl_latch_scout,
      xhdl4_pf_iar_table_15_pf_iar_tbl_latch_scout, xhdl4_pf_iar_table_0_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_1_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_2_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_3_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_4_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_5_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_6_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_7_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_8_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_9_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_10_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_11_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_12_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_13_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_14_pf_itag_tbl_latch_scout,
      xhdl4_pf_iar_table_15_pf_itag_tbl_latch_scout, xhdl4_pf_iar_table_0_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_1_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_2_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_3_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_4_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_5_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_6_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_7_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_8_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_9_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_10_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_11_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_12_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_13_pf_tid_tbl_latch_scout, xhdl4_pf_iar_table_14_pf_tid_tbl_latch_scout,
      xhdl4_pf_iar_table_15_pf_tid_tbl_latch_scout, latch_pf_iar_tbl_val_scout, ex6_iar_latch_scout,
      ex7_iar_latch_scout, ex8_iar_latch_scout, ex6_thrd_latch_scout, ex7_thrd_latch_scout,
      ex8_thrd_latch_scout, ex6_eff_addr_latch_scout, ex7_eff_addr_latch_scout,
      ex8_eff_addr_latch_scout, ex6_req_val_4pf_latch_scout, ex7_req_val_4pf_latch_scout,
      ex8_req_val_4pf_latch_scout, pf1_req_val_4pf_latch_scout, pf2_req_val_4pf_latch_scout,
      ex6_loadmiss_latch_scout, ex7_loadmiss_latch_scout, byp_rpt_ary_latch_scout,
      byp1_rpt_ary_latch_scout, rpt_byp_dat_latch_scout, rpt_byp_dat1_latch_scout,
      ex8_last_dat_addr_latch_scout, ex8_stride_latch_scout, ex8_pf_state_latch_scout,
      ex8_burst_cnt_latch_scout, ex8_dup_flag_latch_scout, ex8_pf_hits_latch_scout,
      ex8_rpt_pe_latch_scout, ex8_pfetch_pe_latch_scout, xhdl7_pfq_gen_0_pfq_stride_latch_scout,
      xhdl7_pfq_gen_1_pfq_stride_latch_scout, xhdl7_pfq_gen_2_pfq_stride_latch_scout,
      xhdl7_pfq_gen_3_pfq_stride_latch_scout, xhdl7_pfq_gen_4_pfq_stride_latch_scout,
      xhdl7_pfq_gen_5_pfq_stride_latch_scout, xhdl7_pfq_gen_6_pfq_stride_latch_scout,
      xhdl7_pfq_gen_7_pfq_stride_latch_scout, xhdl7_pfq_gen_0_pfq_data_ea_latch_scout,
      xhdl7_pfq_gen_1_pfq_data_ea_latch_scout, xhdl7_pfq_gen_2_pfq_data_ea_latch_scout,
      xhdl7_pfq_gen_3_pfq_data_ea_latch_scout, xhdl7_pfq_gen_4_pfq_data_ea_latch_scout,
      xhdl7_pfq_gen_5_pfq_data_ea_latch_scout, xhdl7_pfq_gen_6_pfq_data_ea_latch_scout,
      xhdl7_pfq_gen_7_pfq_data_ea_latch_scout, xhdl7_pfq_gen_0_pfq_thrd_latch_scout,
      xhdl7_pfq_gen_1_pfq_thrd_latch_scout, xhdl7_pfq_gen_2_pfq_thrd_latch_scout,
      xhdl7_pfq_gen_3_pfq_thrd_latch_scout, xhdl7_pfq_gen_4_pfq_thrd_latch_scout,
      xhdl7_pfq_gen_5_pfq_thrd_latch_scout, xhdl7_pfq_gen_6_pfq_thrd_latch_scout,
      xhdl7_pfq_gen_7_pfq_thrd_latch_scout, xhdl7_pfq_gen_0_pfq_dscr_latch_scout,
      xhdl7_pfq_gen_1_pfq_dscr_latch_scout, xhdl7_pfq_gen_2_pfq_dscr_latch_scout,
      xhdl7_pfq_gen_3_pfq_dscr_latch_scout, xhdl7_pfq_gen_4_pfq_dscr_latch_scout,
      xhdl7_pfq_gen_5_pfq_dscr_latch_scout, xhdl7_pfq_gen_6_pfq_dscr_latch_scout,
      xhdl7_pfq_gen_7_pfq_dscr_latch_scout, latch_pfq_dup_flag_scout, pfq_full_latch_scout,
      pfq_wrt_ptr_latch_scout, latch_pf_state_scout, latch_pf_count_scout, latch_pf1_new_stride_scout,
      latch_pf1_rpt_stride_scout, latch_pf1_data_ea_scout, latch_pf1_iar_scout,
      latch_pf1_pf_state_scout, latch_pf1_burst_cnt_scout, latch_pf1_dup_flag_scout,
      latch_pf1_hits_scout, pf1_rpt_pe_latch_scout, latch_pf1_thrd_scout, latch_pf1_same_cline_scout,
      latch_pf1_stride_too_small_scout, latch_pf2_gen_pfetch_scout, latch_pf2_rpt_stride_scout,
      latch_pf2_data_ea_scout, latch_pf2_iar_scout, latch_pf2_pf_state_scout,
      latch_pf2_burst_cnt_scout, latch_pf2_hits_scout, pf2_rpt_pe_latch_scout, latch_pf2_thrd_scout,
      latch_rpt_lru_scout, pfq_rd_ptr_latch_scout, pf3_stride_latch_scout, latch_pf3_req_addr_scout,
      latch_pf3_req_val_scout, latch_pf3_thrd_scout
    )
    pf_iar_tbl_q <= cat(
      xhdl4_pf_iar_table_0_pf_iar_tbl_latch_dout, xhdl4_pf_iar_table_1_pf_iar_tbl_latch_dout,
      xhdl4_pf_iar_table_2_pf_iar_tbl_latch_dout, xhdl4_pf_iar_table_3_pf_iar_tbl_latch_dout,
      xhdl4_pf_iar_table_4_pf_iar_tbl_latch_dout, xhdl4_pf_iar_table_5_pf_iar_tbl_latch_dout,
      xhdl4_pf_iar_table_6_pf_iar_tbl_latch_dout, xhdl4_pf_iar_table_7_pf_iar_tbl_latch_dout,
      xhdl4_pf_iar_table_8_pf_iar_tbl_latch_dout, xhdl4_pf_iar_table_9_pf_iar_tbl_latch_dout,
      xhdl4_pf_iar_table_10_pf_iar_tbl_latch_dout, xhdl4_pf_iar_table_11_pf_iar_tbl_latch_dout,
      xhdl4_pf_iar_table_12_pf_iar_tbl_latch_dout, xhdl4_pf_iar_table_13_pf_iar_tbl_latch_dout,
      xhdl4_pf_iar_table_14_pf_iar_tbl_latch_dout, xhdl4_pf_iar_table_15_pf_iar_tbl_latch_dout
    )
    pf_itag_tbl_q <= cat(
      xhdl4_pf_iar_table_0_pf_itag_tbl_latch_dout, xhdl4_pf_iar_table_1_pf_itag_tbl_latch_dout,
      xhdl4_pf_iar_table_2_pf_itag_tbl_latch_dout, xhdl4_pf_iar_table_3_pf_itag_tbl_latch_dout,
      xhdl4_pf_iar_table_4_pf_itag_tbl_latch_dout, xhdl4_pf_iar_table_5_pf_itag_tbl_latch_dout,
      xhdl4_pf_iar_table_6_pf_itag_tbl_latch_dout, xhdl4_pf_iar_table_7_pf_itag_tbl_latch_dout,
      xhdl4_pf_iar_table_8_pf_itag_tbl_latch_dout, xhdl4_pf_iar_table_9_pf_itag_tbl_latch_dout,
      xhdl4_pf_iar_table_10_pf_itag_tbl_latch_dout, xhdl4_pf_iar_table_11_pf_itag_tbl_latch_dout,
      xhdl4_pf_iar_table_12_pf_itag_tbl_latch_dout, xhdl4_pf_iar_table_13_pf_itag_tbl_latch_dout,
      xhdl4_pf_iar_table_14_pf_itag_tbl_latch_dout, xhdl4_pf_iar_table_15_pf_itag_tbl_latch_dout
    )
    pf_tid_tbl_q <= cat(
      xhdl4_pf_iar_table_0_pf_tid_tbl_latch_dout, xhdl4_pf_iar_table_1_pf_tid_tbl_latch_dout,
      xhdl4_pf_iar_table_2_pf_tid_tbl_latch_dout, xhdl4_pf_iar_table_3_pf_tid_tbl_latch_dout,
      xhdl4_pf_iar_table_4_pf_tid_tbl_latch_dout, xhdl4_pf_iar_table_5_pf_tid_tbl_latch_dout,
      xhdl4_pf_iar_table_6_pf_tid_tbl_latch_dout, xhdl4_pf_iar_table_7_pf_tid_tbl_latch_dout,
      xhdl4_pf_iar_table_8_pf_tid_tbl_latch_dout, xhdl4_pf_iar_table_9_pf_tid_tbl_latch_dout,
      xhdl4_pf_iar_table_10_pf_tid_tbl_latch_dout, xhdl4_pf_iar_table_11_pf_tid_tbl_latch_dout,
      xhdl4_pf_iar_table_12_pf_tid_tbl_latch_dout, xhdl4_pf_iar_table_13_pf_tid_tbl_latch_dout,
      xhdl4_pf_iar_table_14_pf_tid_tbl_latch_dout, xhdl4_pf_iar_table_15_pf_tid_tbl_latch_dout
    )
    pfq_stride_q <= cat(
      xhdl7_pfq_gen_0_pfq_stride_latch_dout, xhdl7_pfq_gen_1_pfq_stride_latch_dout,
      xhdl7_pfq_gen_2_pfq_stride_latch_dout, xhdl7_pfq_gen_3_pfq_stride_latch_dout,
      xhdl7_pfq_gen_4_pfq_stride_latch_dout, xhdl7_pfq_gen_5_pfq_stride_latch_dout,
      xhdl7_pfq_gen_6_pfq_stride_latch_dout, xhdl7_pfq_gen_7_pfq_stride_latch_dout
    )
    pfq_data_ea_q <= cat(
      xhdl7_pfq_gen_0_pfq_data_ea_latch_dout, xhdl7_pfq_gen_1_pfq_data_ea_latch_dout,
      xhdl7_pfq_gen_2_pfq_data_ea_latch_dout, xhdl7_pfq_gen_3_pfq_data_ea_latch_dout,
      xhdl7_pfq_gen_4_pfq_data_ea_latch_dout, xhdl7_pfq_gen_5_pfq_data_ea_latch_dout,
      xhdl7_pfq_gen_6_pfq_data_ea_latch_dout, xhdl7_pfq_gen_7_pfq_data_ea_latch_dout
    )
    pfq_thrd_q <= cat(
      xhdl7_pfq_gen_0_pfq_thrd_latch_dout, xhdl7_pfq_gen_1_pfq_thrd_latch_dout,
      xhdl7_pfq_gen_2_pfq_thrd_latch_dout, xhdl7_pfq_gen_3_pfq_thrd_latch_dout,
      xhdl7_pfq_gen_4_pfq_thrd_latch_dout, xhdl7_pfq_gen_5_pfq_thrd_latch_dout,
      xhdl7_pfq_gen_6_pfq_thrd_latch_dout, xhdl7_pfq_gen_7_pfq_thrd_latch_dout
    )
    pfq_dscr_q <= cat(
      xhdl7_pfq_gen_0_pfq_dscr_latch_dout, xhdl7_pfq_gen_1_pfq_dscr_latch_dout,
      xhdl7_pfq_gen_2_pfq_dscr_latch_dout, xhdl7_pfq_gen_3_pfq_dscr_latch_dout,
      xhdl7_pfq_gen_4_pfq_dscr_latch_dout, xhdl7_pfq_gen_5_pfq_dscr_latch_dout,
      xhdl7_pfq_gen_6_pfq_dscr_latch_dout, xhdl7_pfq_gen_7_pfq_dscr_latch_dout
    )
  end
end
