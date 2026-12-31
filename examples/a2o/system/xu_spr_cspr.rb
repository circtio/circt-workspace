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
# //  Description:  XU SPR - per core registers & array
# //
# //*****************************************************************************

# dev/verilog/work/xu_spr_cspr.v:35 (fixed configuration)
class XuSprCspr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "xu_spr_cspr"
  end

  DWR = 0
  DX = 0
  DEX0 = 0
  DEX1 = 0
  DEX2 = 0
  DEX3 = 0
  DEX4 = 0
  DEX5 = 0

  input :clk
  input :rst
  input :an_ac_reservation_vld
  input :an_ac_tb_update_enable
  input :an_ac_tb_update_pulse
  input :an_ac_sleep_en
  input :an_ac_coreid, width: 8
  input :an_ac_chipid_dc, width: 4
  input :spr_pvr_version_dc, width: 8
  input :spr_pvr_revision_dc, width: 4
  input :spr_pvr_revision_minor_dc, width: 4
  input :pc_xu_instr_trace_mode
  input :pc_xu_instr_trace_tid, width: 2
  output :instr_trace_mode
  input :d_mode_dc
  input :delay_lclkr_dc
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :bcfg_sl_force
  input :bcfg_sl_thold_0_b
  input :bcfg_slp_sl_force
  input :bcfg_slp_sl_thold_0_b
  input :ccfg_sl_force
  input :ccfg_sl_thold_0_b
  input :ccfg_slp_sl_force
  input :ccfg_slp_sl_thold_0_b
  input :dcfg_sl_force
  input :dcfg_sl_thold_0_b
  input :func_sl_force
  input :func_sl_thold_0_b
  input :func_slp_sl_force
  input :func_slp_sl_thold_0_b
  input :func_nsl_force
  input :func_nsl_thold_0_b
  input :sg_0
  input :scan_in, width: 2
  output :scan_out, width: 2
  input :bcfg_scan_in
  output :bcfg_scan_out
  input :ccfg_scan_in
  output :ccfg_scan_out
  input :dcfg_scan_in
  output :dcfg_scan_out
  output :cspr_tspr_rf1_act
  input :rv_xu_vld
  input :rv_xu_ex0_ord
  input :rv_xu_ex0_instr, width: 32
  input :rv_xu_ex0_ifar, width: 20
  output :ex2_ifar, width: 20
  output :spr_xu_ord_read_done
  output :spr_xu_ord_write_done
  input :xu_spr_ord_ready
  input :flush
  input :tspr_cspr_ex3_tspr_rt, width: 64
  output :spr_xu_ex4_rd_data, width: 64
  input :xu_spr_ex2_rs1, width: 64
  output :cspr_tspr_ex3_spr_we
  output :ex3_spr_wd_out, width: 72
  output :cspr_tspr_ex2_tid
  output :cspr_tspr_ex1_instr, width: 32
  output :cspr_tspr_dec_dbg_dis
  input :tspr_cspr_illeg_mtspr_b
  input :tspr_cspr_illeg_mfspr_b
  input :tspr_cspr_hypv_mtspr
  input :tspr_cspr_hypv_mfspr
  output :cspr_aspr_ex3_we
  output :cspr_aspr_ex3_waddr, width: 6
  output :cspr_aspr_ex1_re
  output :cspr_aspr_ex1_raddr, width: 6
  input :aspr_cspr_ex2_rdata, width: 72
  output :xu_slowspr_val_out
  output :xu_slowspr_rw_out
  output :xu_slowspr_etid_out, width: 2
  output :xu_slowspr_addr_out, width: 10
  output :xu_slowspr_data_out, width: 64
  output :ac_an_dcr_act
  output :ac_an_dcr_val
  output :ac_an_dcr_read
  output :ac_an_dcr_user
  output :ac_an_dcr_etid, width: 2
  output :ac_an_dcr_addr, width: 10
  output :ac_an_dcr_data, width: 64
  output :spr_dec_ex4_spr_hypv
  output :spr_dec_ex4_spr_illeg
  output :spr_dec_ex4_spr_priv
  output :spr_dec_ex4_np1_flush
  output :cspr_tspr_timebase_taps, width: 10
  output :timer_update
  input :pc_xu_pm_hold_thread
  input :iu_xu_stop
  output :xu_iu_run_thread
  output :xu_pc_spr_ccr0_we
  output :xu_pc_spr_ccr0_pme, width: 2
  input :iu_xu_quiesce
  input :iu_xu_icache_quiesce
  input :lq_xu_quiesce
  input :mm_xu_quiesce
  input :bx_xu_quiesce
  output :xu_pc_running
  input :pc_xu_extirpts_dis_on_stop
  input :pc_xu_timebase_dis_on_stop
  input :pc_xu_decrem_dis_on_stop
  input :pc_xu_event_count_mode, width: 3
  input :pc_xu_event_bus_enable
  input :xu_event_bus_in, width: 4
  output :xu_event_bus_out, width: 4
  input :div_spr_running
  input :mul_spr_running
  input :pc_xu_ram_active
  input :pc_xu_msrovride_enab
  output :cspr_tspr_msrovride_en
  output :cspr_tspr_ram_active
  output :cspr_tspr_llen
  output :cspr_tspr_llpri
  input :tspr_cspr_lldet
  input :tspr_cspr_llpulse
  input :pc_xu_reset_wd_complete
  input :pc_xu_reset_3_complete
  input :pc_xu_reset_2_complete
  input :pc_xu_reset_1_complete
  output :reset_wd_complete
  output :reset_3_complete
  output :reset_2_complete
  output :reset_1_complete
  output :cspr_tspr_crit_mask
  output :cspr_tspr_ext_mask
  output :cspr_tspr_dec_mask
  output :cspr_tspr_fit_mask
  output :cspr_tspr_wdog_mask
  output :cspr_tspr_udec_mask
  output :cspr_tspr_perf_mask
  output :cspr_tspr_sleep_mask
  input :tspr_cspr_pm_wake_up
  output :xu_iu_dbell_interrupt
  output :xu_iu_cdbell_interrupt
  output :xu_iu_gdbell_interrupt
  output :xu_iu_gcdbell_interrupt
  output :xu_iu_gmcdbell_interrupt
  input :iu_xu_dbell_taken
  input :iu_xu_cdbell_taken
  input :iu_xu_gdbell_taken
  input :iu_xu_gcdbell_taken
  input :iu_xu_gmcdbell_taken
  input :lq_xu_dbell_val
  input :lq_xu_dbell_type, width: 5
  input :lq_xu_dbell_brdcast
  input :lq_xu_dbell_lpid_match
  input :lq_xu_dbell_pirtag, width: 14
  output :cspr_tspr_dbell_pirtag, width: 14
  input :tspr_cspr_gpir_match
  output :xu_pc_err_sprg_ecc
  output :xu_pc_err_sprg_ue
  input :pc_xu_inj_sprg_ecc
  input :tspr_cspr_freeze_timers
  input :tspr_cspr_async_int, width: 3
  input :tspr_cspr_ex2_np1_flush
  output :xu_iu_msrovride_enab
  input :lq_xu_spr_xucr0_cslc_xuop
  input :lq_xu_spr_xucr0_cslc_binv
  input :lq_xu_spr_xucr0_clo
  input :lq_xu_spr_xucr0_cul
  output :cspr_ccr2_en_pc
  output :cspr_ccr4_en_dnh
  input :tspr_msr_ee
  input :tspr_msr_ce
  input :tspr_msr_me
  input :tspr_msr_gs
  input :tspr_msr_pr
  output :cspr_xucr0_clkg_ctl, width: 5
  output :xu_lsu_spr_xucr0_clfc
  output :spr_xesr1, width: 32
  output :spr_xesr2, width: 32
  output :perf_event_en
  output :spr_ccr2_en_dcr
  output :spr_ccr2_en_trace
  output :spr_ccr2_ifratsc, width: 9
  output :spr_ccr2_ifrat
  output :spr_ccr2_dfratsc, width: 9
  output :spr_ccr2_dfrat
  output :spr_ccr2_ucode_dis
  output :spr_ccr2_ap, width: 4
  output :spr_ccr2_en_attn
  output :spr_ccr2_en_ditc
  output :spr_ccr2_en_icswx
  output :spr_ccr2_notlb
  output :spr_xucr0_trace_um, width: 4
  output :xu_lsu_spr_xucr0_mbar_ack
  output :xu_lsu_spr_xucr0_tlbsync
  output :spr_xucr0_cls
  output :xu_lsu_spr_xucr0_aflsta
  output :spr_xucr0_mddp
  output :xu_lsu_spr_xucr0_cred
  output :xu_lsu_spr_xucr0_rel
  output :spr_xucr0_mdcp
  output :xu_lsu_spr_xucr0_flsta
  output :xu_lsu_spr_xucr0_l2siw
  output :xu_lsu_spr_xucr0_flh2l2
  output :xu_lsu_spr_xucr0_dcdis
  output :xu_lsu_spr_xucr0_wlk
  output :spr_xucr4_mmu_mchk
  output :spr_xucr4_mddmh
  output :cspr_debug0, width: 40
  output :cspr_debug1, width: 64
  input :vdd
  input :gnd

  wire :ccr0_d, width: 2
  wire :ccr0_q, width: 2
  wire :ccr1_d, width: 24
  wire :ccr1_q, width: 24
  wire :ccr2_d, width: 32
  wire :ccr2_q, width: 32
  wire :ccr4_d
  wire :ccr4_q
  wire :tbl_d, width: 32
  wire :tbl_q, width: 32
  wire :tbu_d, width: 32
  wire :tbu_q, width: 32
  wire :tens_d
  wire :tens_q
  wire :xesr1_d, width: 32
  wire :xesr1_q, width: 32
  wire :xesr2_d, width: 32
  wire :xesr2_q, width: 32
  wire :xucr0_d, width: 26
  wire :xucr0_q, width: 26
  wire :xucr4_d, width: 4
  wire :xucr4_q, width: 4
  wire :exx_act_q, width: 4
  wire :exx_act_d, width: 4
  wire :ex0_val_q
  wire :rv2_val
  wire :ex1_val_q
  wire :ex0_val
  wire :ex1_aspr_act_q
  wire :ex1_aspr_act_d
  wire :ex1_aspr_tid_q, width: 2
  wire :ex1_aspr_tid_d, width: 2
  wire :ex1_tid_q, width: 2
  wire :ex0_tid, width: 2
  wire :ex1_instr_q, width: 32
  wire :ex1_msr_gs_q
  wire :ex1_msr_gs_d
  wire :ex2_val_q
  wire :ex1_val
  wire :ex2_val_rd_q
  wire :ex2_val_rd_d
  wire :ex2_val_wr_q
  wire :ex2_val_wr_d
  wire :ex2_tid_q, width: 2
  wire :ex2_aspr_addr_q, width: 4
  wire :ex1_aspr_addr, width: 4
  wire :ex2_is_mfspr_q
  wire :ex1_is_mfspr
  wire :ex2_is_mftb_q
  wire :ex1_is_mftb
  wire :ex2_is_mtmsr_q
  wire :ex2_is_mtmsr_d
  wire :ex2_is_mtspr_q
  wire :ex1_is_mtspr
  wire :ex2_is_wait_q
  wire :ex1_is_wait
  wire :ex2_priv_instr_q
  wire :ex1_priv_instr
  wire :ex2_hypv_instr_q
  wire :ex1_hypv_instr
  wire :ex2_wait_wc_q, width: 2
  wire :ex2_is_msgclr_q
  wire :ex1_is_msgclr
  wire :ex2_instr_q, width: 10
  wire :ex2_instr_d, width: 10
  wire :ex2_msr_gs_q
  wire :ex2_tenc_we_q
  wire :ex1_tenc_we
  wire :ex2_ccr0_we_q
  wire :ex1_ccr0_we
  wire :ex2_aspr_re_q, width: 2
  wire :ex1_aspr_re, width: 2
  wire :ex2_dnh_q
  wire :ex1_dnh
  wire :ex3_val_q
  wire :ex2_val
  wire :ex3_val_rd_q
  wire :ex3_val_rd_d
  wire :ex3_sspr_wr_val_q
  wire :ex2_sspr_wr_val
  wire :ex3_sspr_rd_val_q
  wire :ex2_sspr_rd_val
  wire :ex3_spr_we_q
  wire :ex3_spr_we_d
  wire :ex3_aspr_we_q
  wire :ex3_aspr_we_d
  wire :ex3_aspr_addr_q, width: 4
  wire :ex3_aspr_addr_d, width: 4
  wire :ex3_tid_q, width: 2
  wire :ex3_aspr_rdata_q, width: 72
  wire :ex3_aspr_rdata_d, width: 72
  wire :ex3_is_mtspr_q
  wire :ex3_wait_wc_q, width: 2
  wire :ex3_is_msgclr_q
  wire :ex3_instr_q, width: 10
  wire :ex3_instr_d, width: 10
  wire :ex3_cspr_rt_q, width: 64
  wire :ex2_cspr_rt, width: 64
  wire :ex3_hypv_spr_q
  wire :ex3_hypv_spr_d
  wire :ex3_illeg_spr_q
  wire :ex3_illeg_spr_d
  wire :ex3_priv_spr_q
  wire :ex3_priv_spr_d
  wire :ex3_rt_q, width: 72
  wire :ex3_rt_d, width: 72
  wire :ex3_wait_q
  wire :ex3_aspr_ce_addr_q, width: 4
  wire :ex3_aspr_re_q, width: 2
  wire :ex4_val_q
  wire :ex4_aspr_re_q, width: 2
  wire :ex4_spr_rt_q, width: 64
  wire :ex3_spr_rt, width: 64
  wire :ex4_corr_rdata_q, width: 64
  wire :ex3_corr_rdata, width: 64
  wire :ex4_sprg_ce_q, width: 9
  wire :ex4_sprg_ce_d, width: 9
  wire :ex4_aspr_ce_addr_q, width: 4
  wire :ex4_hypv_spr_q
  wire :ex4_illeg_spr_q
  wire :ex4_priv_spr_q
  wire :ex4_np1_flush_q
  wire :ex4_np1_flush_d
  wire :ex5_sprg_ce_q
  wire :ex4_sprg_ce
  wire :ex4_sprg_ue_q
  wire :ex4_sprg_ue_d
  wire :ex5_sprg_ue_q
  wire :ex4_sprg_ue
  wire :cpl_dbell_taken_q
  wire :cpl_cdbell_taken_q
  wire :cpl_gdbell_taken_q
  wire :cpl_gcdbell_taken_q
  wire :cpl_gmcdbell_taken_q
  wire :set_xucr0_cslc_q
  wire :set_xucr0_cslc_d
  wire :set_xucr0_cul_q
  wire :set_xucr0_cul_d
  wire :set_xucr0_clo_q
  wire :set_xucr0_clo_d
  wire :ex3_np1_flush_q
  wire :ex3_np1_flush_d
  wire :running_q
  wire :running_d
  wire :llpri_q
  wire :llpri_d
  wire :dec_dbg_dis_q
  wire :dec_dbg_dis_d
  wire :tb_dbg_dis_q
  wire :tb_dbg_dis_d
  wire :tb_act_q
  wire :tb_act_d
  wire :ext_dbg_dis_q
  wire :ext_dbg_dis_d
  wire :msrovride_enab_q
  wire :waitimpl_val_q
  wire :waitimpl_val_d
  wire :waitrsv_val_q
  wire :waitrsv_val_d
  wire :an_ac_reservation_vld_q
  wire :an_ac_sleep_en_q
  wire :an_ac_coreid_q, width: 8
  wire :tb_update_enable_q
  wire :tb_update_pulse_q
  wire :tb_update_pulse_1_q
  wire :pc_xu_reset_wd_complete_q
  wire :pc_xu_reset_3_complete_q
  wire :pc_xu_reset_2_complete_q
  wire :pc_xu_reset_1_complete_q
  wire :lq_xu_dbell_val_q
  wire :lq_xu_dbell_type_q, width: 5
  wire :lq_xu_dbell_brdcast_q
  wire :lq_xu_dbell_lpid_match_q
  wire :lq_xu_dbell_pirtag_q, width: 14
  wire :dbell_present_q
  wire :dbell_present_d
  wire :cdbell_present_q
  wire :cdbell_present_d
  wire :gdbell_present_q
  wire :gdbell_present_d
  wire :gcdbell_present_q
  wire :gcdbell_present_d
  wire :gmcdbell_present_q
  wire :gmcdbell_present_d
  wire :xucr0_clfc_q
  wire :xucr0_clfc_d
  wire :iu_run_thread_q
  wire :iu_run_thread_d
  wire :inj_sprg_ecc_q
  wire :dbell_interrupt_q
  wire :dbell_interrupt
  wire :cdbell_interrupt_q
  wire :cdbell_interrupt
  wire :gdbell_interrupt_q
  wire :gdbell_interrupt
  wire :gcdbell_interrupt_q
  wire :gcdbell_interrupt
  wire :gmcdbell_interrupt_q
  wire :gmcdbell_interrupt
  wire :iu_quiesce_q
  wire :iu_icache_quiesce_q
  wire :lsu_quiesce_q
  wire :mm_quiesce_q
  wire :bx_quiesce_q
  wire :quiesce_q
  wire :quiesce_d
  wire :quiesced_q
  wire :quiesced_d
  wire :instr_trace_mode_q
  wire :instr_trace_tid_q, width: 2
  wire :timer_update_q
  wire :spr_xu_ord_read_done_q
  wire :spr_xu_ord_read_done_d
  wire :spr_xu_ord_write_done_q
  wire :spr_xu_ord_write_done_d
  wire :xu_spr_ord_ready_q
  wire :ex4_sspr_val_q
  wire :flush_q
  wire :ex1_ifar_q, width: 20
  wire :ex2_ifar_q, width: 20
  wire :ram_active_q
  wire :timer_div_q, width: 5
  wire :timer_div_d, width: 5
  wire :msrovride_enab_2_q
  wire :msrovride_enab
  wire :msrovride_enab_3_q
  wire :ex3_wait_flush_q
  wire :ex3_wait_flush_d
  wire :ex4_wait_flush_q
  wire :ex4_wait_flush_d
  wire :pc_xu_pm_hold_thread_q
  wire :power_savings_on_q
  wire :power_savings_on_d
  wire :perf_event_bus_q, width: 4
  wire :perf_event_bus_d, width: 4
  wire :perf_event_en_q
  wire :perf_event_en_d
  wire :spare_0_q, width: 16
  wire :spare_0_d, width: 16
  wire :siv, width: 786
  wire :sov, width: 786
  wire :ccr0_we_q
  wire :ccr0_we_d
  wire :siv_bcfg, width: 4
  wire :sov_bcfg, width: 4
  wire :siv_ccfg, width: 59
  wire :sov_ccfg, width: 59
  wire :siv_dcfg, width: 4
  wire :sov_dcfg, width: 4
  wire :tidn, width: 64
  wire :spare_0_lclk
  wire :spare_0_d1clk
  wire :spare_0_d2clk
  wire :tb, width: 64
  wire :ex1_opcode_is_31
  wire :ex1_opcode_is_19
  wire :ex1_is_mfcr
  wire :ex1_is_mtcrf
  wire :ex1_is_dnh
  wire :ex1_is_mfmsr
  wire :ex1_is_mtmsr
  wire :ex3_sspr_val
  wire :ex2_tid
  wire :ex2_illeg_mfspr
  wire :ex2_illeg_mtspr
  wire :ex2_illeg_mftb
  wire :ex2_hypv_mfspr
  wire :ex2_hypv_mtspr
  wire :ex1_instr, width: 10
  wire :ex2_instr, width: 10
  wire :ex3_instr, width: 10
  wire :ex2_slowspr_range_priv
  wire :ex2_slowspr_range_hypv
  wire :ex2_slowspr_range
  wire :ex2_wait_flush
  wire :ex2_ccr0_flush
  wire :ex2_tenc_flush
  wire :ex2_xucr0_flush
  wire :ex3_tspr_rt, width: 64
  wire :ex3_cspr_rt, width: 64
  wire :ex3_tid
  wire :ex2_rt, width: 64
  wire :ex2_rt_inj, width: 64
  wire :llunmasked
  wire :llmasked
  wire :llpulse
  wire :llpres
  wire :llpri_inc
  wire :llmask
  wire :pm_wake_up
  wire :ccr0_we, width: 4
  wire :ccr0_wen
  wire :ccr0_we_di
  wire :dbell_pir_match
  wire :dbell_pir_thread
  wire :spr_ccr0_we_rev
  wire :spr_tens_ten_rev
  wire :set_dbell
  wire :clr_dbell
  wire :set_cdbell
  wire :clr_cdbell
  wire :set_gdbell
  wire :clr_gdbell
  wire :set_gcdbell
  wire :clr_gcdbell
  wire :set_gmcdbell
  wire :clr_gmcdbell
  wire :tb_update_pulse
  wire :spr_tensr
  wire :ex3_is_mtspr
  wire :tb_q, width: 64
  wire :crit_mask
  wire :base_mask
  wire :dec_mask
  wire :fit_mask
  wire :ex3_wait
  wire :xucr0_di, width: 26
  wire :ex2_eccgen_data, width: 72
  wire :ex2_eccgen_syn, width: 8
  wire :ex3_eccchk_syn, width: 8
  wire :ex3_eccchk_syn_b, width: 8
  wire :ex2_is_mfsspr_b
  wire :encorr
  wire :ex3_sprg_ce
  wire :ex3_sprg_ue
  wire :ex2_aspr_we
  wire :ex4_aspr_rt, width: 64
  wire :quiesce_ctr_zero_b
  wire :quiesce_b_q
  wire :running
  wire :timer_update_int
  wire :exx_act, width: 5
  wire :exx_act_data, width: 3
  wire :ex0_act
  wire :ex2_inj_ecc
  wire :version, width: 16
  wire :revision, width: 16
  wire :instr_trace_tid
  wire :ex3_val
  wire :ex2_aspr_addr, width: 4
  wire :ex1_spr_rd
  wire :ex1_spr_wr
  wire :flush_int
  wire :ex2_flush
  wire :ex3_flush
  wire :ex1_valid
  wire :ex1_is_wrtee
  wire :ex1_is_wrteei
  wire :ord_ready
  wire :ex2_msr_pr
  wire :ex2_msr_gs
  wire :timer_div_act
  wire :timer_div, width: 5
  wire :ex3_spr_we
  wire :ex2_aspr_addr_act
  wire :ex3_rt_act
  wire :ex2_np1_flush
  wire :power_savings_en
  wire :power_savings_on
  wire :unused_do_bits
  wire :spr_ccr0_pme, width: 2
  wire :spr_ccr0_we, width: 4
  wire :spr_ccr2_en_dcr_int
  wire :spr_ccr2_en_pc
  wire :spr_ccr4_en_dnh
  wire :spr_tens_ten
  wire :spr_xucr0_clkg_ctl, width: 5
  wire :spr_xucr0_tcs
  wire :spr_xucr4_tcd, width: 2
  wire :ex3_ccr0_di, width: 2
  wire :ex3_ccr1_di, width: 24
  wire :ex3_ccr2_di, width: 32
  wire :ex3_ccr4_di
  wire :ex3_tbl_di, width: 32
  wire :ex3_tbu_di, width: 32
  wire :ex3_tens_di
  wire :ex3_xesr1_di, width: 32
  wire :ex3_xesr2_di, width: 32
  wire :ex3_xucr0_di, width: 26
  wire :ex3_xucr4_di, width: 4
  wire :ex1_gsprg0_re
  wire :ex1_gsprg1_re
  wire :ex1_gsprg2_re
  wire :ex1_gsprg3_re
  wire :ex1_sprg0_re
  wire :ex1_sprg1_re
  wire :ex1_sprg2_re
  wire :ex1_sprg3_re
  wire :ex1_sprg4_re
  wire :ex1_sprg5_re
  wire :ex1_sprg6_re
  wire :ex1_sprg7_re
  wire :ex1_sprg8_re
  wire :ex1_vrsave_re
  wire :ex1_gsprg0_rdec
  wire :ex1_gsprg1_rdec
  wire :ex1_gsprg2_rdec
  wire :ex1_gsprg3_rdec
  wire :ex1_sprg0_rdec
  wire :ex1_sprg1_rdec
  wire :ex1_sprg2_rdec
  wire :ex1_sprg3_rdec
  wire :ex1_sprg4_rdec
  wire :ex1_sprg5_rdec
  wire :ex1_sprg6_rdec
  wire :ex1_sprg7_rdec
  wire :ex1_sprg8_rdec
  wire :ex1_vrsave_rdec
  wire :ex2_sprg8_re
  wire :ex2_ccr0_re
  wire :ex2_ccr1_re
  wire :ex2_ccr2_re
  wire :ex2_ccr4_re
  wire :ex2_cir_re
  wire :ex2_pir_re
  wire :ex2_pvr_re
  wire :ex2_tb_re
  wire :ex2_tbu_re
  wire :ex2_tenc_re
  wire :ex2_tens_re
  wire :ex2_tensr_re
  wire :ex2_tir_re
  wire :ex2_xesr1_re
  wire :ex2_xesr2_re
  wire :ex2_xucr0_re
  wire :ex2_xucr4_re
  wire :ex2_acop_re
  wire :ex2_axucr0_re
  wire :ex2_cpcr0_re
  wire :ex2_cpcr1_re
  wire :ex2_cpcr2_re
  wire :ex2_cpcr3_re
  wire :ex2_cpcr4_re
  wire :ex2_cpcr5_re
  wire :ex2_dac1_re
  wire :ex2_dac2_re
  wire :ex2_dac3_re
  wire :ex2_dac4_re
  wire :ex2_dbcr2_re
  wire :ex2_dbcr3_re
  wire :ex2_dscr_re
  wire :ex2_dvc1_re
  wire :ex2_dvc2_re
  wire :ex2_eheir_re
  wire :ex2_eplc_re
  wire :ex2_epsc_re
  wire :ex2_eptcfg_re
  wire :ex2_givpr_re
  wire :ex2_hacop_re
  wire :ex2_iac1_re
  wire :ex2_iac2_re
  wire :ex2_iac3_re
  wire :ex2_iac4_re
  wire :ex2_immr_re
  wire :ex2_imr_re
  wire :ex2_iucr0_re
  wire :ex2_iucr1_re
  wire :ex2_iucr2_re
  wire :ex2_iudbg0_re
  wire :ex2_iudbg1_re
  wire :ex2_iudbg2_re
  wire :ex2_iulfsr_re
  wire :ex2_iullcr_re
  wire :ex2_ivpr_re
  wire :ex2_lesr1_re
  wire :ex2_lesr2_re
  wire :ex2_lper_re
  wire :ex2_lperu_re
  wire :ex2_lpidr_re
  wire :ex2_lratcfg_re
  wire :ex2_lratps_re
  wire :ex2_lsucr0_re
  wire :ex2_mas0_re
  wire :ex2_mas0_mas1_re
  wire :ex2_mas1_re
  wire :ex2_mas2_re
  wire :ex2_mas2u_re
  wire :ex2_mas3_re
  wire :ex2_mas4_re
  wire :ex2_mas5_re
  wire :ex2_mas5_mas6_re
  wire :ex2_mas6_re
  wire :ex2_mas7_re
  wire :ex2_mas7_mas3_re
  wire :ex2_mas8_re
  wire :ex2_mas8_mas1_re
  wire :ex2_mmucfg_re
  wire :ex2_mmucr0_re
  wire :ex2_mmucr1_re
  wire :ex2_mmucr2_re
  wire :ex2_mmucr3_re
  wire :ex2_mmucsr0_re
  wire :ex2_pesr_re
  wire :ex2_pid_re
  wire :ex2_ppr32_re
  wire :ex2_sramd_re
  wire :ex2_tlb0cfg_re
  wire :ex2_tlb0ps_re
  wire :ex2_xucr2_re
  wire :ex2_xudbg0_re
  wire :ex2_xudbg1_re
  wire :ex2_xudbg2_re
  wire :ex2_ccr0_we
  wire :ex2_ccr1_we
  wire :ex2_ccr2_we
  wire :ex2_ccr4_we
  wire :ex2_tbl_we
  wire :ex2_tbu_we
  wire :ex2_tenc_we
  wire :ex2_tens_we
  wire :ex2_trace_we
  wire :ex2_xesr1_we
  wire :ex2_xesr2_we
  wire :ex2_xucr0_we
  wire :ex2_xucr4_we
  wire :ex2_acop_we
  wire :ex2_axucr0_we
  wire :ex2_cpcr0_we
  wire :ex2_cpcr1_we
  wire :ex2_cpcr2_we
  wire :ex2_cpcr3_we
  wire :ex2_cpcr4_we
  wire :ex2_cpcr5_we
  wire :ex2_dac1_we
  wire :ex2_dac2_we
  wire :ex2_dac3_we
  wire :ex2_dac4_we
  wire :ex2_dbcr2_we
  wire :ex2_dbcr3_we
  wire :ex2_dscr_we
  wire :ex2_dvc1_we
  wire :ex2_dvc2_we
  wire :ex2_eheir_we
  wire :ex2_eplc_we
  wire :ex2_epsc_we
  wire :ex2_givpr_we
  wire :ex2_hacop_we
  wire :ex2_iac1_we
  wire :ex2_iac2_we
  wire :ex2_iac3_we
  wire :ex2_iac4_we
  wire :ex2_immr_we
  wire :ex2_imr_we
  wire :ex2_iucr0_we
  wire :ex2_iucr1_we
  wire :ex2_iucr2_we
  wire :ex2_iudbg0_we
  wire :ex2_iulfsr_we
  wire :ex2_iullcr_we
  wire :ex2_ivpr_we
  wire :ex2_lesr1_we
  wire :ex2_lesr2_we
  wire :ex2_lper_we
  wire :ex2_lperu_we
  wire :ex2_lpidr_we
  wire :ex2_lsucr0_we
  wire :ex2_mas0_we
  wire :ex2_mas0_mas1_we
  wire :ex2_mas1_we
  wire :ex2_mas2_we
  wire :ex2_mas2u_we
  wire :ex2_mas3_we
  wire :ex2_mas4_we
  wire :ex2_mas5_we
  wire :ex2_mas5_mas6_we
  wire :ex2_mas6_we
  wire :ex2_mas7_we
  wire :ex2_mas7_mas3_we
  wire :ex2_mas8_we
  wire :ex2_mas8_mas1_we
  wire :ex2_mmucr0_we
  wire :ex2_mmucr1_we
  wire :ex2_mmucr2_we
  wire :ex2_mmucr3_we
  wire :ex2_mmucsr0_we
  wire :ex2_pesr_we
  wire :ex2_pid_we
  wire :ex2_ppr32_we
  wire :ex2_xucr2_we
  wire :ex2_xudbg0_we
  wire :ex2_gsprg0_we
  wire :ex2_gsprg1_we
  wire :ex2_gsprg2_we
  wire :ex2_gsprg3_we
  wire :ex2_sprg0_we
  wire :ex2_sprg1_we
  wire :ex2_sprg2_we
  wire :ex2_sprg3_we
  wire :ex2_sprg4_we
  wire :ex2_sprg5_we
  wire :ex2_sprg6_we
  wire :ex2_sprg7_we
  wire :ex2_sprg8_we
  wire :ex2_vrsave_we
  wire :ex2_ccr0_rdec
  wire :ex2_ccr1_rdec
  wire :ex2_ccr2_rdec
  wire :ex2_ccr4_rdec
  wire :ex2_cir_rdec
  wire :ex2_pir_rdec
  wire :ex2_pvr_rdec
  wire :ex2_tb_rdec
  wire :ex2_tbu_rdec
  wire :ex2_tenc_rdec
  wire :ex2_tens_rdec
  wire :ex2_tensr_rdec
  wire :ex2_tir_rdec
  wire :ex2_xesr1_rdec
  wire :ex2_xesr2_rdec
  wire :ex2_xucr0_rdec
  wire :ex2_xucr4_rdec
  wire :ex2_acop_rdec
  wire :ex2_axucr0_rdec
  wire :ex2_cpcr0_rdec
  wire :ex2_cpcr1_rdec
  wire :ex2_cpcr2_rdec
  wire :ex2_cpcr3_rdec
  wire :ex2_cpcr4_rdec
  wire :ex2_cpcr5_rdec
  wire :ex2_dac1_rdec
  wire :ex2_dac2_rdec
  wire :ex2_dac3_rdec
  wire :ex2_dac4_rdec
  wire :ex2_dbcr2_rdec
  wire :ex2_dbcr3_rdec
  wire :ex2_dscr_rdec
  wire :ex2_dvc1_rdec
  wire :ex2_dvc2_rdec
  wire :ex2_eheir_rdec
  wire :ex2_eplc_rdec
  wire :ex2_epsc_rdec
  wire :ex2_eptcfg_rdec
  wire :ex2_givpr_rdec
  wire :ex2_hacop_rdec
  wire :ex2_iac1_rdec
  wire :ex2_iac2_rdec
  wire :ex2_iac3_rdec
  wire :ex2_iac4_rdec
  wire :ex2_immr_rdec
  wire :ex2_imr_rdec
  wire :ex2_iucr0_rdec
  wire :ex2_iucr1_rdec
  wire :ex2_iucr2_rdec
  wire :ex2_iudbg0_rdec
  wire :ex2_iudbg1_rdec
  wire :ex2_iudbg2_rdec
  wire :ex2_iulfsr_rdec
  wire :ex2_iullcr_rdec
  wire :ex2_ivpr_rdec
  wire :ex2_lesr1_rdec
  wire :ex2_lesr2_rdec
  wire :ex2_lper_rdec
  wire :ex2_lperu_rdec
  wire :ex2_lpidr_rdec
  wire :ex2_lratcfg_rdec
  wire :ex2_lratps_rdec
  wire :ex2_lsucr0_rdec
  wire :ex2_mas0_rdec
  wire :ex2_mas0_mas1_rdec
  wire :ex2_mas1_rdec
  wire :ex2_mas2_rdec
  wire :ex2_mas2u_rdec
  wire :ex2_mas3_rdec
  wire :ex2_mas4_rdec
  wire :ex2_mas5_rdec
  wire :ex2_mas5_mas6_rdec
  wire :ex2_mas6_rdec
  wire :ex2_mas7_rdec
  wire :ex2_mas7_mas3_rdec
  wire :ex2_mas8_rdec
  wire :ex2_mas8_mas1_rdec
  wire :ex2_mmucfg_rdec
  wire :ex2_mmucr0_rdec
  wire :ex2_mmucr1_rdec
  wire :ex2_mmucr2_rdec
  wire :ex2_mmucr3_rdec
  wire :ex2_mmucsr0_rdec
  wire :ex2_pesr_rdec
  wire :ex2_pid_rdec
  wire :ex2_ppr32_rdec
  wire :ex2_sramd_rdec
  wire :ex2_tlb0cfg_rdec
  wire :ex2_tlb0ps_rdec
  wire :ex2_xucr2_rdec
  wire :ex2_xudbg0_rdec
  wire :ex2_xudbg1_rdec
  wire :ex2_xudbg2_rdec
  wire :ex2_gsprg0_rdec
  wire :ex2_gsprg1_rdec
  wire :ex2_gsprg2_rdec
  wire :ex2_gsprg3_rdec
  wire :ex2_sprg0_rdec
  wire :ex2_sprg1_rdec
  wire :ex2_sprg2_rdec
  wire :ex2_sprg3_rdec
  wire :ex2_sprg4_rdec
  wire :ex2_sprg5_rdec
  wire :ex2_sprg6_rdec
  wire :ex2_sprg7_rdec
  wire :ex2_sprg8_rdec
  wire :ex2_vrsave_rdec
  wire :ex2_ccr0_wdec
  wire :ex2_ccr1_wdec
  wire :ex2_ccr2_wdec
  wire :ex2_ccr4_wdec
  wire :ex2_tbl_wdec
  wire :ex2_tbu_wdec
  wire :ex2_tenc_wdec
  wire :ex2_tens_wdec
  wire :ex2_trace_wdec
  wire :ex2_xesr1_wdec
  wire :ex2_xesr2_wdec
  wire :ex2_xucr0_wdec
  wire :ex2_xucr4_wdec
  wire :ex2_gsprg0_wdec
  wire :ex2_gsprg1_wdec
  wire :ex2_gsprg2_wdec
  wire :ex2_gsprg3_wdec
  wire :ex2_sprg0_wdec
  wire :ex2_sprg1_wdec
  wire :ex2_sprg2_wdec
  wire :ex2_sprg3_wdec
  wire :ex2_sprg4_wdec
  wire :ex2_sprg5_wdec
  wire :ex2_sprg6_wdec
  wire :ex2_sprg7_wdec
  wire :ex2_sprg8_wdec
  wire :ex2_vrsave_wdec
  wire :ex2_acop_wdec
  wire :ex2_axucr0_wdec
  wire :ex2_cpcr0_wdec
  wire :ex2_cpcr1_wdec
  wire :ex2_cpcr2_wdec
  wire :ex2_cpcr3_wdec
  wire :ex2_cpcr4_wdec
  wire :ex2_cpcr5_wdec
  wire :ex2_dac1_wdec
  wire :ex2_dac2_wdec
  wire :ex2_dac3_wdec
  wire :ex2_dac4_wdec
  wire :ex2_dbcr2_wdec
  wire :ex2_dbcr3_wdec
  wire :ex2_dscr_wdec
  wire :ex2_dvc1_wdec
  wire :ex2_dvc2_wdec
  wire :ex2_eheir_wdec
  wire :ex2_eplc_wdec
  wire :ex2_epsc_wdec
  wire :ex2_givpr_wdec
  wire :ex2_hacop_wdec
  wire :ex2_iac1_wdec
  wire :ex2_iac2_wdec
  wire :ex2_iac3_wdec
  wire :ex2_iac4_wdec
  wire :ex2_immr_wdec
  wire :ex2_imr_wdec
  wire :ex2_iucr0_wdec
  wire :ex2_iucr1_wdec
  wire :ex2_iucr2_wdec
  wire :ex2_iudbg0_wdec
  wire :ex2_iulfsr_wdec
  wire :ex2_iullcr_wdec
  wire :ex2_ivpr_wdec
  wire :ex2_lesr1_wdec
  wire :ex2_lesr2_wdec
  wire :ex2_lper_wdec
  wire :ex2_lperu_wdec
  wire :ex2_lpidr_wdec
  wire :ex2_lsucr0_wdec
  wire :ex2_mas0_wdec
  wire :ex2_mas0_mas1_wdec
  wire :ex2_mas1_wdec
  wire :ex2_mas2_wdec
  wire :ex2_mas2u_wdec
  wire :ex2_mas3_wdec
  wire :ex2_mas4_wdec
  wire :ex2_mas5_wdec
  wire :ex2_mas5_mas6_wdec
  wire :ex2_mas6_wdec
  wire :ex2_mas7_wdec
  wire :ex2_mas7_mas3_wdec
  wire :ex2_mas8_wdec
  wire :ex2_mas8_mas1_wdec
  wire :ex2_mmucr0_wdec
  wire :ex2_mmucr1_wdec
  wire :ex2_mmucr2_wdec
  wire :ex2_mmucr3_wdec
  wire :ex2_mmucsr0_wdec
  wire :ex2_pesr_wdec
  wire :ex2_pid_wdec
  wire :ex2_ppr32_wdec
  wire :ex2_xucr2_wdec
  wire :ex2_xudbg0_wdec
  wire :ex3_ccr0_we
  wire :ex3_ccr1_we
  wire :ex3_ccr2_we
  wire :ex3_ccr4_we
  wire :ex3_tbl_we
  wire :ex3_tbu_we
  wire :ex3_tenc_we
  wire :ex3_tens_we
  wire :ex3_xesr1_we
  wire :ex3_xesr2_we
  wire :ex3_xucr0_we
  wire :ex3_xucr4_we
  wire :ex3_ccr0_wdec
  wire :ex3_ccr1_wdec
  wire :ex3_ccr2_wdec
  wire :ex3_ccr4_wdec
  wire :ex3_tbl_wdec
  wire :ex3_tbu_wdec
  wire :ex3_tenc_wdec
  wire :ex3_tens_wdec
  wire :ex3_xesr1_wdec
  wire :ex3_xesr2_wdec
  wire :ex3_xucr0_wdec
  wire :ex3_xucr4_wdec
  wire :ccr0_act
  wire :ccr1_act
  wire :ccr2_act
  wire :ccr4_act
  wire :cir_act
  wire :pir_act
  wire :pvr_act
  wire :tb_act
  wire :tbl_act
  wire :tbu_act
  wire :tenc_act
  wire :tens_act
  wire :tensr_act
  wire :tir_act
  wire :xesr1_act
  wire :xesr2_act
  wire :xucr0_act
  wire :xucr4_act
  wire :ccr0_do, width: 65
  wire :ccr1_do, width: 65
  wire :ccr2_do, width: 65
  wire :ccr4_do, width: 65
  wire :cir_do, width: 65
  wire :pir_do, width: 65
  wire :pvr_do, width: 65
  wire :tb_do, width: 65
  wire :tbl_do, width: 65
  wire :tbu_do, width: 65
  wire :tenc_do, width: 65
  wire :tens_do, width: 65
  wire :tensr_do, width: 65
  wire :tir_do, width: 65
  wire :xesr1_do, width: 65
  wire :xesr2_do, width: 65
  wire :xucr0_do, width: 65
  wire :xucr4_do, width: 65
  wire :ex3_spr_wd, width: 72
  wire :xu_iu_ex3_sprg_ce
  wire :xu_iu_ex3_sprg_ue
  wire :ord_quiesce
  wire :perf_events, width: 16
  wire :core_event
  wire :dbell_thread_0_tid, width: 2
  wire :perf_count_thread_0_perf_mux_select_bits, width: 16
  wire :perf_count_thread_0_perf_mux_unit_events_in, width: 15
  wire :perf_count_thread_0_perf_mux_event_bus_out, width: 4
  wire :xu_spr_eccchk_din, width: 64
  wire :ccr0_latch_scin, width: 2
  wire :ccr0_latch_scout, width: 2
  wire :ccr1_latch_scin, width: 24
  wire :ccr1_latch_scout, width: 24
  wire :ccr2_latch_scin, width: 32
  wire :ccr2_latch_scout, width: 32
  wire :ccr4_latch_scin
  wire :ccr4_latch_scout
  wire :tbl_latch_scin, width: 32
  wire :tbl_latch_scout, width: 32
  wire :tbu_latch_scin, width: 32
  wire :tbu_latch_scout, width: 32
  wire :tens_latch_scin
  wire :tens_latch_scout
  wire :xesr1_latch_scin, width: 32
  wire :xesr1_latch_scout, width: 32
  wire :xesr2_latch_scin, width: 32
  wire :xesr2_latch_scout, width: 32
  wire :xucr0_latch_scin, width: 26
  wire :xucr0_latch_scout, width: 26
  wire :xucr4_latch_scout, width: 4
  wire :exx_act_latch_act
  wire :exx_act_latch_scin, width: 4
  wire :exx_act_latch_scout, width: 4
  wire :ex0_val_latch_act
  wire :ex0_val_latch_scin
  wire :ex0_val_latch_scout
  wire :ex1_val_latch_act
  wire :ex1_val_latch_scin
  wire :ex1_val_latch_scout
  wire :ex1_aspr_act_latch_act
  wire :ex1_aspr_act_latch_scin
  wire :ex1_aspr_act_latch_scout
  wire :ex1_aspr_tid_latch_act
  wire :ex1_aspr_tid_latch_scin, width: 2
  wire :ex1_aspr_tid_latch_scout, width: 2
  wire :ex1_tid_latch_act
  wire :ex1_tid_latch_scin, width: 2
  wire :ex1_tid_latch_scout, width: 2
  wire :ex1_instr_latch_act
  wire :ex1_instr_latch_scin, width: 32
  wire :ex1_instr_latch_scout, width: 32
  wire :ex1_msr_gs_latch_act
  wire :ex1_msr_gs_latch_scin
  wire :ex1_msr_gs_latch_scout
  wire :ex2_val_latch_act
  wire :ex2_val_latch_scin
  wire :ex2_val_latch_scout
  wire :ex2_val_rd_latch_act
  wire :ex2_val_rd_latch_scin
  wire :ex2_val_rd_latch_scout
  wire :ex2_val_wr_latch_act
  wire :ex2_val_wr_latch_scin
  wire :ex2_val_wr_latch_scout
  wire :ex2_tid_latch_act
  wire :ex2_tid_latch_scin, width: 2
  wire :ex2_tid_latch_scout, width: 2
  wire :ex2_aspr_addr_latch_act
  wire :ex2_aspr_addr_latch_scin, width: 4
  wire :ex2_aspr_addr_latch_scout, width: 4
  wire :ex2_is_mfspr_latch_act
  wire :ex2_is_mfspr_latch_scin
  wire :ex2_is_mfspr_latch_scout
  wire :ex2_is_mftb_latch_act
  wire :ex2_is_mftb_latch_scin
  wire :ex2_is_mftb_latch_scout
  wire :ex2_is_mtmsr_latch_act
  wire :ex2_is_mtmsr_latch_scin
  wire :ex2_is_mtmsr_latch_scout
  wire :ex2_is_mtspr_latch_act
  wire :ex2_is_mtspr_latch_scin
  wire :ex2_is_mtspr_latch_scout
  wire :ex2_is_wait_latch_act
  wire :ex2_is_wait_latch_scin
  wire :ex2_is_wait_latch_scout
  wire :ex2_priv_instr_latch_act
  wire :ex2_priv_instr_latch_scin
  wire :ex2_priv_instr_latch_scout
  wire :ex2_hypv_instr_latch_act
  wire :ex2_hypv_instr_latch_scin
  wire :ex2_hypv_instr_latch_scout
  wire :ex2_wait_wc_latch_act
  wire :ex2_wait_wc_latch_scin, width: 2
  wire :ex2_wait_wc_latch_din, width: 2
  wire :ex2_wait_wc_latch_scout, width: 2
  wire :ex2_is_msgclr_latch_act
  wire :ex2_is_msgclr_latch_scin
  wire :ex2_is_msgclr_latch_scout
  wire :ex2_instr_latch_act
  wire :ex2_instr_latch_scin, width: 10
  wire :ex2_instr_latch_scout, width: 10
  wire :ex2_msr_gs_latch_act
  wire :ex2_msr_gs_latch_scin
  wire :ex2_msr_gs_latch_scout
  wire :ex2_tenc_we_latch_act
  wire :ex2_tenc_we_latch_scin
  wire :ex2_tenc_we_latch_scout
  wire :ex2_ccr0_we_latch_act
  wire :ex2_ccr0_we_latch_scin
  wire :ex2_ccr0_we_latch_scout
  wire :ex2_aspr_re_latch_act
  wire :ex2_aspr_re_latch_scin, width: 2
  wire :ex2_aspr_re_latch_scout, width: 2
  wire :ex2_dnh_latch_act
  wire :ex2_dnh_latch_scin
  wire :ex2_dnh_latch_scout
  wire :ex3_val_latch_act
  wire :ex3_val_latch_scin
  wire :ex3_val_latch_scout
  wire :ex3_val_rd_latch_act
  wire :ex3_val_rd_latch_scin
  wire :ex3_val_rd_latch_scout
  wire :ex3_sspr_wr_val_latch_act
  wire :ex3_sspr_wr_val_latch_scin
  wire :ex3_sspr_wr_val_latch_scout
  wire :ex3_sspr_rd_val_latch_act
  wire :ex3_sspr_rd_val_latch_scin
  wire :ex3_sspr_rd_val_latch_scout
  wire :ex3_spr_we_latch_act
  wire :ex3_spr_we_latch_scin
  wire :ex3_spr_we_latch_scout
  wire :ex3_aspr_we_latch_act
  wire :ex3_aspr_we_latch_scin
  wire :ex3_aspr_we_latch_scout
  wire :ex3_aspr_addr_latch_scin, width: 4
  wire :ex3_aspr_addr_latch_scout, width: 4
  wire :ex3_tid_latch_act
  wire :ex3_tid_latch_scin, width: 2
  wire :ex3_tid_latch_scout, width: 2
  wire :ex3_aspr_rdata_latch_act
  wire :ex3_aspr_rdata_latch_scin, width: 72
  wire :ex3_aspr_rdata_latch_scout, width: 72
  wire :ex3_is_mtspr_latch_act
  wire :ex3_is_mtspr_latch_scin
  wire :ex3_is_mtspr_latch_scout
  wire :ex3_wait_wc_latch_act
  wire :ex3_wait_wc_latch_scin, width: 2
  wire :ex3_wait_wc_latch_scout, width: 2
  wire :ex3_is_msgclr_latch_act
  wire :ex3_is_msgclr_latch_scin
  wire :ex3_is_msgclr_latch_scout
  wire :ex3_instr_latch_act
  wire :ex3_instr_latch_scin, width: 10
  wire :ex3_instr_latch_scout, width: 10
  wire :ex3_cspr_rt_latch_act
  wire :ex3_cspr_rt_latch_scin, width: 64
  wire :ex3_cspr_rt_latch_scout, width: 64
  wire :ex3_hypv_spr_latch_act
  wire :ex3_hypv_spr_latch_scin
  wire :ex3_hypv_spr_latch_scout
  wire :ex3_illeg_spr_latch_act
  wire :ex3_illeg_spr_latch_scin
  wire :ex3_illeg_spr_latch_scout
  wire :ex3_priv_spr_latch_act
  wire :ex3_priv_spr_latch_scin
  wire :ex3_priv_spr_latch_scout
  wire :ex3_rt_latch_scin, width: 72
  wire :ex3_rt_latch_scout, width: 72
  wire :ex3_wait_latch_act
  wire :ex3_wait_latch_scin
  wire :ex3_wait_latch_scout
  wire :ex3_aspr_ce_addr_latch_act
  wire :ex3_aspr_ce_addr_latch_scin, width: 4
  wire :ex3_aspr_ce_addr_latch_scout, width: 4
  wire :ex3_aspr_re_latch_act
  wire :ex3_aspr_re_latch_scin, width: 2
  wire :ex3_aspr_re_latch_scout, width: 2
  wire :ex4_val_latch_act
  wire :ex4_val_latch_scin
  wire :ex4_val_latch_scout
  wire :ex4_aspr_re_latch_act
  wire :ex4_aspr_re_latch_scin, width: 2
  wire :ex4_aspr_re_latch_scout, width: 2
  wire :ex4_spr_rt_latch_act
  wire :ex4_spr_rt_latch_scin, width: 64
  wire :ex4_spr_rt_latch_scout, width: 64
  wire :ex4_corr_rdata_latch_act
  wire :ex4_corr_rdata_latch_scin, width: 64
  wire :ex4_corr_rdata_latch_scout, width: 64
  wire :ex4_sprg_ce_latch_act
  wire :ex4_sprg_ce_latch_scin, width: 9
  wire :ex4_sprg_ce_latch_scout, width: 9
  wire :ex4_aspr_ce_addr_latch_scin, width: 4
  wire :ex4_aspr_ce_addr_latch_scout, width: 4
  wire :ex4_hypv_spr_latch_act
  wire :ex4_hypv_spr_latch_scin
  wire :ex4_hypv_spr_latch_scout
  wire :ex4_illeg_spr_latch_act
  wire :ex4_illeg_spr_latch_scin
  wire :ex4_illeg_spr_latch_scout
  wire :ex4_priv_spr_latch_act
  wire :ex4_priv_spr_latch_scin
  wire :ex4_priv_spr_latch_scout
  wire :ex4_np1_flush_latch_act
  wire :ex4_np1_flush_latch_scin
  wire :ex4_np1_flush_latch_scout
  wire :ex5_sprg_ce_latch_act
  wire :ex5_sprg_ce_latch_scin
  wire :ex5_sprg_ce_latch_scout
  wire :ex4_sprg_ue_latch_act
  wire :ex4_sprg_ue_latch_scin
  wire :ex4_sprg_ue_latch_scout
  wire :ex5_sprg_ue_latch_act
  wire :ex5_sprg_ue_latch_scin
  wire :ex5_sprg_ue_latch_scout
  wire :cpl_dbell_taken_latch_act
  wire :cpl_dbell_taken_latch_scin
  wire :cpl_dbell_taken_latch_scout
  wire :cpl_cdbell_taken_latch_act
  wire :cpl_cdbell_taken_latch_scin
  wire :cpl_cdbell_taken_latch_scout
  wire :cpl_gdbell_taken_latch_act
  wire :cpl_gdbell_taken_latch_scin
  wire :cpl_gdbell_taken_latch_scout
  wire :cpl_gcdbell_taken_latch_act
  wire :cpl_gcdbell_taken_latch_scin
  wire :cpl_gcdbell_taken_latch_scout
  wire :cpl_gmcdbell_taken_latch_act
  wire :cpl_gmcdbell_taken_latch_scin
  wire :cpl_gmcdbell_taken_latch_scout
  wire :set_xucr0_cslc_latch_act
  wire :set_xucr0_cslc_latch_scin
  wire :set_xucr0_cslc_latch_scout
  wire :set_xucr0_cul_latch_act
  wire :set_xucr0_cul_latch_scin
  wire :set_xucr0_cul_latch_scout
  wire :set_xucr0_clo_latch_act
  wire :set_xucr0_clo_latch_scin
  wire :set_xucr0_clo_latch_scout
  wire :ex3_np1_flush_latch_act
  wire :ex3_np1_flush_latch_scin
  wire :ex3_np1_flush_latch_scout
  wire :running_latch_act
  wire :running_latch_scin
  wire :running_latch_scout
  wire :llpri_latch_scin
  wire :llpri_latch_scout
  wire :dec_dbg_dis_latch_act
  wire :dec_dbg_dis_latch_scin
  wire :dec_dbg_dis_latch_scout
  wire :tb_dbg_dis_latch_act
  wire :tb_dbg_dis_latch_scin
  wire :tb_dbg_dis_latch_scout
  wire :tb_act_latch_act
  wire :tb_act_latch_scin
  wire :tb_act_latch_scout
  wire :ext_dbg_dis_latch_act
  wire :ext_dbg_dis_latch_scin
  wire :ext_dbg_dis_latch_scout
  wire :msrovride_enab_latch_act
  wire :msrovride_enab_latch_scin
  wire :msrovride_enab_latch_scout
  wire :waitimpl_val_latch_act
  wire :waitimpl_val_latch_scin
  wire :waitimpl_val_latch_scout
  wire :waitrsv_val_latch_act
  wire :waitrsv_val_latch_scin
  wire :waitrsv_val_latch_scout
  wire :an_ac_reservation_vld_latch_act
  wire :an_ac_reservation_vld_latch_scin
  wire :an_ac_reservation_vld_latch_scout
  wire :an_ac_sleep_en_latch_act
  wire :an_ac_sleep_en_latch_scin
  wire :an_ac_sleep_en_latch_scout
  wire :an_ac_coreid_latch_act
  wire :an_ac_coreid_latch_scin, width: 8
  wire :an_ac_coreid_latch_scout, width: 8
  wire :tb_update_enable_latch_act
  wire :tb_update_enable_latch_scin
  wire :tb_update_enable_latch_scout
  wire :tb_update_pulse_latch_act
  wire :tb_update_pulse_latch_scin
  wire :tb_update_pulse_latch_scout
  wire :tb_update_pulse_1_latch_act
  wire :tb_update_pulse_1_latch_scin
  wire :tb_update_pulse_1_latch_scout
  wire :pc_xu_reset_wd_complete_latch_act
  wire :pc_xu_reset_wd_complete_latch_scin
  wire :pc_xu_reset_wd_complete_latch_scout
  wire :pc_xu_reset_3_complete_latch_act
  wire :pc_xu_reset_3_complete_latch_scin
  wire :pc_xu_reset_3_complete_latch_scout
  wire :pc_xu_reset_2_complete_latch_act
  wire :pc_xu_reset_2_complete_latch_scin
  wire :pc_xu_reset_2_complete_latch_scout
  wire :pc_xu_reset_1_complete_latch_act
  wire :pc_xu_reset_1_complete_latch_scin
  wire :pc_xu_reset_1_complete_latch_scout
  wire :lq_xu_dbell_val_latch_act
  wire :lq_xu_dbell_val_latch_scin
  wire :lq_xu_dbell_val_latch_scout
  wire :lq_xu_dbell_type_latch_act
  wire :lq_xu_dbell_type_latch_scin, width: 5
  wire :lq_xu_dbell_type_latch_scout, width: 5
  wire :lq_xu_dbell_brdcast_latch_act
  wire :lq_xu_dbell_brdcast_latch_scin
  wire :lq_xu_dbell_brdcast_latch_scout
  wire :lq_xu_dbell_lpid_match_latch_act
  wire :lq_xu_dbell_lpid_match_latch_scin
  wire :lq_xu_dbell_lpid_match_latch_scout
  wire :lq_xu_dbell_pirtag_latch_act
  wire :lq_xu_dbell_pirtag_latch_scin, width: 14
  wire :lq_xu_dbell_pirtag_latch_scout, width: 14
  wire :dbell_present_latch_act
  wire :dbell_present_latch_scin
  wire :dbell_present_latch_scout
  wire :cdbell_present_latch_act
  wire :cdbell_present_latch_scin
  wire :cdbell_present_latch_scout
  wire :gdbell_present_latch_act
  wire :gdbell_present_latch_scin
  wire :gdbell_present_latch_scout
  wire :gcdbell_present_latch_act
  wire :gcdbell_present_latch_scin
  wire :gcdbell_present_latch_scout
  wire :gmcdbell_present_latch_act
  wire :gmcdbell_present_latch_scin
  wire :gmcdbell_present_latch_scout
  wire :xucr0_clfc_latch_act
  wire :xucr0_clfc_latch_scin
  wire :xucr0_clfc_latch_scout
  wire :iu_run_thread_latch_act
  wire :iu_run_thread_latch_scin
  wire :iu_run_thread_latch_scout
  wire :inj_sprg_ecc_latch_act
  wire :inj_sprg_ecc_latch_scin
  wire :inj_sprg_ecc_latch_scout
  wire :dbell_interrupt_latch_act
  wire :dbell_interrupt_latch_scin
  wire :dbell_interrupt_latch_scout
  wire :cdbell_interrupt_latch_act
  wire :cdbell_interrupt_latch_scin
  wire :cdbell_interrupt_latch_scout
  wire :gdbell_interrupt_latch_act
  wire :gdbell_interrupt_latch_scin
  wire :gdbell_interrupt_latch_scout
  wire :gcdbell_interrupt_latch_act
  wire :gcdbell_interrupt_latch_scin
  wire :gcdbell_interrupt_latch_scout
  wire :gmcdbell_interrupt_latch_act
  wire :gmcdbell_interrupt_latch_scin
  wire :gmcdbell_interrupt_latch_scout
  wire :iu_quiesce_latch_act
  wire :iu_quiesce_latch_scin
  wire :iu_quiesce_latch_scout
  wire :iu_icache_quiesce_latch_act
  wire :iu_icache_quiesce_latch_scin
  wire :iu_icache_quiesce_latch_scout
  wire :lsu_quiesce_latch_act
  wire :lsu_quiesce_latch_scin
  wire :lsu_quiesce_latch_scout
  wire :mm_quiesce_latch_act
  wire :mm_quiesce_latch_scin
  wire :mm_quiesce_latch_scout
  wire :bx_quiesce_latch_act
  wire :bx_quiesce_latch_scin
  wire :bx_quiesce_latch_scout
  wire :quiesce_latch_act
  wire :quiesce_latch_scin
  wire :quiesce_latch_scout
  wire :quiesced_latch_act
  wire :quiesced_latch_scin
  wire :quiesced_latch_scout
  wire :instr_trace_mode_latch_act
  wire :instr_trace_mode_latch_scin
  wire :instr_trace_mode_latch_scout
  wire :instr_trace_tid_latch_act
  wire :instr_trace_tid_latch_scin, width: 2
  wire :instr_trace_tid_latch_scout, width: 2
  wire :timer_update_latch_act
  wire :timer_update_latch_scin
  wire :timer_update_latch_scout
  wire :spr_xu_ord_read_done_latch_act
  wire :spr_xu_ord_read_done_latch_scin
  wire :spr_xu_ord_read_done_latch_scout
  wire :spr_xu_ord_write_done_latch_act
  wire :spr_xu_ord_write_done_latch_scin
  wire :spr_xu_ord_write_done_latch_scout
  wire :xu_spr_ord_ready_latch_act
  wire :xu_spr_ord_ready_latch_scin
  wire :xu_spr_ord_ready_latch_scout
  wire :ex4_sspr_val_latch_act
  wire :ex4_sspr_val_latch_scin
  wire :ex4_sspr_val_latch_scout
  wire :flush_latch_act
  wire :flush_latch_scin
  wire :flush_latch_scout
  wire :ex1_ifar_latch_act
  wire :ex1_ifar_latch_scin, width: 20
  wire :ex1_ifar_latch_scout, width: 20
  wire :ex2_ifar_latch_act
  wire :ex2_ifar_latch_scin, width: 20
  wire :ex2_ifar_latch_scout, width: 20
  wire :ram_active_latch_act
  wire :ram_active_latch_scin
  wire :ram_active_latch_scout
  wire :timer_div_latch_scin, width: 5
  wire :timer_div_latch_scout, width: 5
  wire :msrovride_enab_2_latch_act
  wire :msrovride_enab_2_latch_scin
  wire :msrovride_enab_2_latch_scout
  wire :msrovride_enab_3_latch_act
  wire :msrovride_enab_3_latch_scin
  wire :msrovride_enab_3_latch_scout
  wire :ex3_wait_flush_latch_act
  wire :ex3_wait_flush_latch_scin
  wire :ex3_wait_flush_latch_scout
  wire :ex4_wait_flush_latch_act
  wire :ex4_wait_flush_latch_scin
  wire :ex4_wait_flush_latch_scout
  wire :pc_xu_pm_hold_thread_latch_act
  wire :pc_xu_pm_hold_thread_latch_scin
  wire :pc_xu_pm_hold_thread_latch_scout
  wire :power_savings_on_latch_act
  wire :power_savings_on_latch_scin
  wire :power_savings_on_latch_scout
  wire :perf_event_bus_latch_scin, width: 4
  wire :perf_event_bus_latch_scout, width: 4
  wire :perf_event_en_latch_scin
  wire :perf_event_en_latch_scout
  wire :spare_0_lcb_act
  wire :spare_0_latch_scanin, width: 16
  wire :spare_0_latch_scanout, width: 16
  wire :quiesced_fctr_scin
  wire :quiesced_fctr_scout
  wire :quiesced_fctr_delay, width: 4
  wire :ccr0_we_latch_act
  wire :ccr0_we_latch_scin
  wire :ccr0_we_latch_scout
  wire :exx_act_0_0
  wire :exx_act_1_1
  wire :exx_act_2_2
  wire :exx_act_3_3
  wire :exx_act_data_0_0
  wire :exx_act_data_1_1
  wire :exx_act_data_2_2
  wire :perf_events_6_6
  wire :perf_events_7_7
  wire :perf_events_8_8
  wire :perf_events_9_9
  wire :perf_events_10_10
  wire :perf_events_11_11
  wire :perf_events_12_12
  wire :perf_events_13_13
  wire :perf_events_14_14
  wire :cspr_tspr_timebase_taps_0_0
  wire :cspr_tspr_timebase_taps_1_1
  wire :cspr_tspr_timebase_taps_2_2
  wire :cspr_tspr_timebase_taps_3_3
  wire :cspr_tspr_timebase_taps_4_4
  wire :cspr_tspr_timebase_taps_5_5
  wire :cspr_tspr_timebase_taps_6_6
  wire :cspr_tspr_timebase_taps_7_7
  wire :cspr_tspr_timebase_taps_8_8
  wire :cspr_tspr_timebase_taps_9_9
  wire :ex3_aspr_rdata_d_70_0, width: 71
  wire :ex3_aspr_rdata_d_71_71
  wire :ex4_aspr_rt_31_0, width: 32
  wire :ex4_aspr_rt_63_32, width: 32
  wire :ex1_aspr_re_0_0
  wire :ex1_aspr_re_1_1
  wire :ex2_rt_0_0
  wire :ex2_rt_1_1
  wire :ex2_rt_2_2
  wire :ex2_rt_3_3
  wire :ex2_rt_4_4
  wire :ex2_rt_5_5
  wire :ex2_rt_6_6
  wire :ex2_rt_7_7
  wire :ex2_rt_8_8
  wire :ex2_rt_9_9
  wire :ex2_rt_10_10
  wire :ex2_rt_11_11
  wire :ex2_rt_12_12
  wire :ex2_rt_13_13
  wire :ex2_rt_14_14
  wire :ex2_rt_15_15
  wire :ex2_rt_16_16
  wire :ex2_rt_17_17
  wire :ex2_rt_18_18
  wire :ex2_rt_19_19
  wire :ex2_rt_20_20
  wire :ex2_rt_21_21
  wire :ex2_rt_22_22
  wire :ex2_rt_23_23
  wire :ex2_rt_24_24
  wire :ex2_rt_25_25
  wire :ex2_rt_26_26
  wire :ex2_rt_27_27
  wire :ex2_rt_28_28
  wire :ex2_rt_29_29
  wire :ex2_rt_30_30
  wire :ex2_rt_31_31
  wire :ex2_rt_32_32
  wire :ex2_rt_33_33
  wire :ex2_rt_34_34
  wire :ex2_rt_35_35
  wire :ex2_rt_36_36
  wire :ex2_rt_37_37
  wire :ex2_rt_38_38
  wire :ex2_rt_39_39
  wire :ex2_rt_40_40
  wire :ex2_rt_41_41
  wire :ex2_rt_42_42
  wire :ex2_rt_43_43
  wire :ex2_rt_44_44
  wire :ex2_rt_45_45
  wire :ex2_rt_46_46
  wire :ex2_rt_47_47
  wire :ex2_rt_48_48
  wire :ex2_rt_49_49
  wire :ex2_rt_50_50
  wire :ex2_rt_51_51
  wire :ex2_rt_52_52
  wire :ex2_rt_53_53
  wire :ex2_rt_54_54
  wire :ex2_rt_55_55
  wire :ex2_rt_56_56
  wire :ex2_rt_57_57
  wire :ex2_rt_58_58
  wire :ex2_rt_59_59
  wire :ex2_rt_60_60
  wire :ex2_rt_61_61
  wire :ex2_rt_62_62
  wire :ex2_rt_63_63
  wire :ex2_rt_inj_0_0
  wire :ex2_rt_inj_63_1, width: 63
  wire :siv_385_0, width: 386
  wire :siv_785_386, width: 400
  wire :scan_out_0_0
  wire :scan_out_1_1

  instance :perf_count_thread_0_perf_mux, TriEventMux1t160
  port :vdd => [:perf_count_thread_0_perf_mux, :vd]
  port :gnd => [:perf_count_thread_0_perf_mux, :gd]
  port :perf_count_thread_0_perf_mux_select_bits => [:perf_count_thread_0_perf_mux, :select_bits]
  port :perf_count_thread_0_perf_mux_unit_events_in => [:perf_count_thread_0_perf_mux, :unit_events_in]
  port :xu_event_bus_in => [:perf_count_thread_0_perf_mux, :event_bus_in]
  port [:perf_count_thread_0_perf_mux, :event_bus_out] => :perf_count_thread_0_perf_mux_event_bus_out

  instance :xu_spr_rd_eccgen, TriEccgen
  port :ex3_aspr_rdata_q => [:xu_spr_rd_eccgen, :din]
  port [:xu_spr_rd_eccgen, :syn] => :ex3_eccchk_syn

  instance :xu_spr_eccchk, TriEccchk
  port :xu_spr_eccchk_din => [:xu_spr_eccchk, :din]
  port :encorr => [:xu_spr_eccchk, :encorr]
  port :ex3_eccchk_syn_b => [:xu_spr_eccchk, :nsyn]
  port [:xu_spr_eccchk, :corrd] => :ex3_corr_rdata
  port [:xu_spr_eccchk, :sbe] => :ex3_sprg_ce
  port [:xu_spr_eccchk, :ue] => :ex3_sprg_ue

  instance :xu_spr_cspr_ce_err_rpt, TriDirectErrRpt
  port :vdd => [:xu_spr_cspr_ce_err_rpt, :vd]
  port :gnd => [:xu_spr_cspr_ce_err_rpt, :gd]
  port :ex5_sprg_ce_q => [:xu_spr_cspr_ce_err_rpt, :err_in]
  port [:xu_spr_cspr_ce_err_rpt, :err_out] => :xu_pc_err_sprg_ecc

  instance :xu_spr_cspr_ue_err_rpt, TriDirectErrRpt
  port :vdd => [:xu_spr_cspr_ue_err_rpt, :vd]
  port :gnd => [:xu_spr_cspr_ue_err_rpt, :gd]
  port :ex5_sprg_ue_q => [:xu_spr_cspr_ue_err_rpt, :err_in]
  port [:xu_spr_cspr_ue_err_rpt, :err_out] => :xu_pc_err_sprg_ue

  instance :xu_spr_wr_eccgen, TriEccgen
  port :ex2_eccgen_data => [:xu_spr_wr_eccgen, :din]
  port [:xu_spr_wr_eccgen, :syn] => :ex2_eccgen_syn

  instance :ccr0_latch, TriSerRlmregP161
  port :vdd => [:ccr0_latch, :vd]
  port :gnd => [:ccr0_latch, :gd]
  port :clk => [:ccr0_latch, :clk]
  port :rst => [:ccr0_latch, :rst]
  port :ccr0_act => [:ccr0_latch, :act]
  port :bcfg_slp_sl_force => [:ccr0_latch, :force_t]
  port :bcfg_slp_sl_thold_0_b => [:ccr0_latch, :thold_b]
  port :d_mode_dc => [:ccr0_latch, :d_mode]
  port :sg_0 => [:ccr0_latch, :sg]
  port :delay_lclkr_dc => [:ccr0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ccr0_latch, :mpw1_b]
  port :mpw2_dc_b => [:ccr0_latch, :mpw2_b]
  port :ccr0_latch_scin => [:ccr0_latch, :scin]
  port :ccr0_d => [:ccr0_latch, :din]
  port [:ccr0_latch, :scout] => :ccr0_latch_scout
  port [:ccr0_latch, :dout] => :ccr0_q

  instance :ccr1_latch, TriSerRlmregP162
  port :vdd => [:ccr1_latch, :vd]
  port :gnd => [:ccr1_latch, :gd]
  port :clk => [:ccr1_latch, :clk]
  port :rst => [:ccr1_latch, :rst]
  port :ccr1_act => [:ccr1_latch, :act]
  port :func_sl_force => [:ccr1_latch, :force_t]
  port :func_sl_thold_0_b => [:ccr1_latch, :thold_b]
  port :d_mode_dc => [:ccr1_latch, :d_mode]
  port :sg_0 => [:ccr1_latch, :sg]
  port :delay_lclkr_dc => [:ccr1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ccr1_latch, :mpw1_b]
  port :mpw2_dc_b => [:ccr1_latch, :mpw2_b]
  port :ccr1_latch_scin => [:ccr1_latch, :scin]
  port :ccr1_d => [:ccr1_latch, :din]
  port [:ccr1_latch, :scout] => :ccr1_latch_scout
  port [:ccr1_latch, :dout] => :ccr1_q

  instance :ccr2_latch, TriSerRlmregP163
  port :vdd => [:ccr2_latch, :vd]
  port :gnd => [:ccr2_latch, :gd]
  port :clk => [:ccr2_latch, :clk]
  port :rst => [:ccr2_latch, :rst]
  port :ccr2_act => [:ccr2_latch, :act]
  port :ccfg_sl_force => [:ccr2_latch, :force_t]
  port :ccfg_sl_thold_0_b => [:ccr2_latch, :thold_b]
  port :d_mode_dc => [:ccr2_latch, :d_mode]
  port :sg_0 => [:ccr2_latch, :sg]
  port :delay_lclkr_dc => [:ccr2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ccr2_latch, :mpw1_b]
  port :mpw2_dc_b => [:ccr2_latch, :mpw2_b]
  port :ccr2_latch_scin => [:ccr2_latch, :scin]
  port :ccr2_d => [:ccr2_latch, :din]
  port [:ccr2_latch, :scout] => :ccr2_latch_scout
  port [:ccr2_latch, :dout] => :ccr2_q

  instance :ccr4_latch, TriSerRlmregP113
  port :vdd => [:ccr4_latch, :vd]
  port :gnd => [:ccr4_latch, :gd]
  port :clk => [:ccr4_latch, :clk]
  port :rst => [:ccr4_latch, :rst]
  port :ccr4_act => [:ccr4_latch, :act]
  port :ccfg_sl_force => [:ccr4_latch, :force_t]
  port :ccfg_sl_thold_0_b => [:ccr4_latch, :thold_b]
  port :d_mode_dc => [:ccr4_latch, :d_mode]
  port :sg_0 => [:ccr4_latch, :sg]
  port :delay_lclkr_dc => [:ccr4_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ccr4_latch, :mpw1_b]
  port :mpw2_dc_b => [:ccr4_latch, :mpw2_b]
  port :ccr4_latch_scin => [:ccr4_latch, :scin]
  port :ccr4_d => [:ccr4_latch, :din]
  port [:ccr4_latch, :scout] => :ccr4_latch_scout
  port [:ccr4_latch, :dout] => :ccr4_q

  instance :tbl_latch, TriSerRlmregP115
  port :vdd => [:tbl_latch, :vd]
  port :gnd => [:tbl_latch, :gd]
  port :clk => [:tbl_latch, :clk]
  port :rst => [:tbl_latch, :rst]
  port :tbl_act => [:tbl_latch, :act]
  port :func_slp_sl_force => [:tbl_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:tbl_latch, :thold_b]
  port :d_mode_dc => [:tbl_latch, :d_mode]
  port :sg_0 => [:tbl_latch, :sg]
  port :delay_lclkr_dc => [:tbl_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tbl_latch, :mpw1_b]
  port :mpw2_dc_b => [:tbl_latch, :mpw2_b]
  port :tbl_latch_scin => [:tbl_latch, :scin]
  port :tbl_d => [:tbl_latch, :din]
  port [:tbl_latch, :scout] => :tbl_latch_scout
  port [:tbl_latch, :dout] => :tbl_q

  instance :tbu_latch, TriSerRlmregP115
  port :vdd => [:tbu_latch, :vd]
  port :gnd => [:tbu_latch, :gd]
  port :clk => [:tbu_latch, :clk]
  port :rst => [:tbu_latch, :rst]
  port :tbu_act => [:tbu_latch, :act]
  port :func_slp_sl_force => [:tbu_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:tbu_latch, :thold_b]
  port :d_mode_dc => [:tbu_latch, :d_mode]
  port :sg_0 => [:tbu_latch, :sg]
  port :delay_lclkr_dc => [:tbu_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tbu_latch, :mpw1_b]
  port :mpw2_dc_b => [:tbu_latch, :mpw2_b]
  port :tbu_latch_scin => [:tbu_latch, :scin]
  port :tbu_d => [:tbu_latch, :din]
  port [:tbu_latch, :scout] => :tbu_latch_scout
  port [:tbu_latch, :dout] => :tbu_q

  instance :tens_latch, TriSerRlmregP164
  port :vdd => [:tens_latch, :vd]
  port :gnd => [:tens_latch, :gd]
  port :clk => [:tens_latch, :clk]
  port :rst => [:tens_latch, :rst]
  port :tens_act => [:tens_latch, :act]
  port :bcfg_sl_force => [:tens_latch, :force_t]
  port :bcfg_sl_thold_0_b => [:tens_latch, :thold_b]
  port :d_mode_dc => [:tens_latch, :d_mode]
  port :sg_0 => [:tens_latch, :sg]
  port :delay_lclkr_dc => [:tens_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tens_latch, :mpw1_b]
  port :mpw2_dc_b => [:tens_latch, :mpw2_b]
  port :tens_latch_scin => [:tens_latch, :scin]
  port :tens_d => [:tens_latch, :din]
  port [:tens_latch, :scout] => :tens_latch_scout
  port [:tens_latch, :dout] => :tens_q

  instance :xesr1_latch, TriSerRlmregP115
  port :vdd => [:xesr1_latch, :vd]
  port :gnd => [:xesr1_latch, :gd]
  port :clk => [:xesr1_latch, :clk]
  port :rst => [:xesr1_latch, :rst]
  port :xesr1_act => [:xesr1_latch, :act]
  port :func_sl_force => [:xesr1_latch, :force_t]
  port :func_sl_thold_0_b => [:xesr1_latch, :thold_b]
  port :d_mode_dc => [:xesr1_latch, :d_mode]
  port :sg_0 => [:xesr1_latch, :sg]
  port :delay_lclkr_dc => [:xesr1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xesr1_latch, :mpw1_b]
  port :mpw2_dc_b => [:xesr1_latch, :mpw2_b]
  port :xesr1_latch_scin => [:xesr1_latch, :scin]
  port :xesr1_d => [:xesr1_latch, :din]
  port [:xesr1_latch, :scout] => :xesr1_latch_scout
  port [:xesr1_latch, :dout] => :xesr1_q

  instance :xesr2_latch, TriSerRlmregP115
  port :vdd => [:xesr2_latch, :vd]
  port :gnd => [:xesr2_latch, :gd]
  port :clk => [:xesr2_latch, :clk]
  port :rst => [:xesr2_latch, :rst]
  port :xesr2_act => [:xesr2_latch, :act]
  port :func_sl_force => [:xesr2_latch, :force_t]
  port :func_sl_thold_0_b => [:xesr2_latch, :thold_b]
  port :d_mode_dc => [:xesr2_latch, :d_mode]
  port :sg_0 => [:xesr2_latch, :sg]
  port :delay_lclkr_dc => [:xesr2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xesr2_latch, :mpw1_b]
  port :mpw2_dc_b => [:xesr2_latch, :mpw2_b]
  port :xesr2_latch_scin => [:xesr2_latch, :scin]
  port :xesr2_d => [:xesr2_latch, :din]
  port [:xesr2_latch, :scout] => :xesr2_latch_scout
  port [:xesr2_latch, :dout] => :xesr2_q

  instance :xucr0_latch, TriSerRlmregP165
  port :vdd => [:xucr0_latch, :vd]
  port :gnd => [:xucr0_latch, :gd]
  port :clk => [:xucr0_latch, :clk]
  port :rst => [:xucr0_latch, :rst]
  port :xucr0_act => [:xucr0_latch, :act]
  port :ccfg_slp_sl_force => [:xucr0_latch, :force_t]
  port :ccfg_slp_sl_thold_0_b => [:xucr0_latch, :thold_b]
  port :d_mode_dc => [:xucr0_latch, :d_mode]
  port :sg_0 => [:xucr0_latch, :sg]
  port :delay_lclkr_dc => [:xucr0_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xucr0_latch, :mpw1_b]
  port :mpw2_dc_b => [:xucr0_latch, :mpw2_b]
  port :xucr0_latch_scin => [:xucr0_latch, :scin]
  port :xucr0_d => [:xucr0_latch, :din]
  port [:xucr0_latch, :scout] => :xucr0_latch_scout
  port [:xucr0_latch, :dout] => :xucr0_q

  instance :xucr4_latch, TriSerRlmregP166
  port :vdd => [:xucr4_latch, :vd]
  port :gnd => [:xucr4_latch, :gd]
  port :clk => [:xucr4_latch, :clk]
  port :rst => [:xucr4_latch, :rst]
  port :xucr4_act => [:xucr4_latch, :act]
  port :dcfg_sl_force => [:xucr4_latch, :force_t]
  port :dcfg_sl_thold_0_b => [:xucr4_latch, :thold_b]
  port :d_mode_dc => [:xucr4_latch, :d_mode]
  port :sg_0 => [:xucr4_latch, :sg]
  port :delay_lclkr_dc => [:xucr4_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xucr4_latch, :mpw1_b]
  port :mpw2_dc_b => [:xucr4_latch, :mpw2_b]
  port :siv_dcfg => [:xucr4_latch, :scin]
  port :xucr4_d => [:xucr4_latch, :din]
  port [:xucr4_latch, :scout] => :xucr4_latch_scout
  port [:xucr4_latch, :dout] => :xucr4_q

  instance :exx_act_latch, TriRlmregP167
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

  instance :ex1_aspr_act_latch, TriRlmlatchP
  port :vdd => [:ex1_aspr_act_latch, :vd]
  port :gnd => [:ex1_aspr_act_latch, :gd]
  port :clk => [:ex1_aspr_act_latch, :clk]
  port :rst => [:ex1_aspr_act_latch, :rst]
  port :ex1_aspr_act_latch_act => [:ex1_aspr_act_latch, :act]
  port :func_sl_force => [:ex1_aspr_act_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_aspr_act_latch, :thold_b]
  port :d_mode_dc => [:ex1_aspr_act_latch, :d_mode]
  port :sg_0 => [:ex1_aspr_act_latch, :sg]
  port :delay_lclkr_dc => [:ex1_aspr_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_aspr_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_aspr_act_latch, :mpw2_b]
  port :ex1_aspr_act_latch_scin => [:ex1_aspr_act_latch, :scin]
  port :ex1_aspr_act_d => [:ex1_aspr_act_latch, :din]
  port [:ex1_aspr_act_latch, :scout] => :ex1_aspr_act_latch_scout
  port [:ex1_aspr_act_latch, :dout] => :ex1_aspr_act_q

  instance :ex1_aspr_tid_latch, TriRlmregP13
  port :vdd => [:ex1_aspr_tid_latch, :vd]
  port :gnd => [:ex1_aspr_tid_latch, :gd]
  port :clk => [:ex1_aspr_tid_latch, :clk]
  port :rst => [:ex1_aspr_tid_latch, :rst]
  port :ex1_aspr_tid_latch_act => [:ex1_aspr_tid_latch, :act]
  port :func_sl_force => [:ex1_aspr_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_aspr_tid_latch, :thold_b]
  port :d_mode_dc => [:ex1_aspr_tid_latch, :d_mode]
  port :sg_0 => [:ex1_aspr_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex1_aspr_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_aspr_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_aspr_tid_latch, :mpw2_b]
  port :ex1_aspr_tid_latch_scin => [:ex1_aspr_tid_latch, :scin]
  port :ex1_aspr_tid_d => [:ex1_aspr_tid_latch, :din]
  port [:ex1_aspr_tid_latch, :scout] => :ex1_aspr_tid_latch_scout
  port [:ex1_aspr_tid_latch, :dout] => :ex1_aspr_tid_q

  instance :ex1_tid_latch, TriRlmregP13
  port :vdd => [:ex1_tid_latch, :vd]
  port :gnd => [:ex1_tid_latch, :gd]
  port :clk => [:ex1_tid_latch, :clk]
  port :rst => [:ex1_tid_latch, :rst]
  port :ex1_tid_latch_act => [:ex1_tid_latch, :act]
  port :func_sl_force => [:ex1_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_tid_latch, :thold_b]
  port :d_mode_dc => [:ex1_tid_latch, :d_mode]
  port :sg_0 => [:ex1_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex1_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_tid_latch, :mpw2_b]
  port :ex1_tid_latch_scin => [:ex1_tid_latch, :scin]
  port :ex0_tid => [:ex1_tid_latch, :din]
  port [:ex1_tid_latch, :scout] => :ex1_tid_latch_scout
  port [:ex1_tid_latch, :dout] => :ex1_tid_q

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
  port :rv_xu_ex0_instr => [:ex1_instr_latch, :din]
  port [:ex1_instr_latch, :scout] => :ex1_instr_latch_scout
  port [:ex1_instr_latch, :dout] => :ex1_instr_q

  instance :ex1_msr_gs_latch, TriRlmlatchP
  port :vdd => [:ex1_msr_gs_latch, :vd]
  port :gnd => [:ex1_msr_gs_latch, :gd]
  port :clk => [:ex1_msr_gs_latch, :clk]
  port :rst => [:ex1_msr_gs_latch, :rst]
  port :ex1_msr_gs_latch_act => [:ex1_msr_gs_latch, :act]
  port :func_sl_force => [:ex1_msr_gs_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_msr_gs_latch, :thold_b]
  port :d_mode_dc => [:ex1_msr_gs_latch, :d_mode]
  port :sg_0 => [:ex1_msr_gs_latch, :sg]
  port :delay_lclkr_dc => [:ex1_msr_gs_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_msr_gs_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_msr_gs_latch, :mpw2_b]
  port :ex1_msr_gs_latch_scin => [:ex1_msr_gs_latch, :scin]
  port :ex1_msr_gs_d => [:ex1_msr_gs_latch, :din]
  port [:ex1_msr_gs_latch, :scout] => :ex1_msr_gs_latch_scout
  port [:ex1_msr_gs_latch, :dout] => :ex1_msr_gs_q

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

  instance :ex2_val_rd_latch, TriRlmlatchP
  port :vdd => [:ex2_val_rd_latch, :vd]
  port :gnd => [:ex2_val_rd_latch, :gd]
  port :clk => [:ex2_val_rd_latch, :clk]
  port :rst => [:ex2_val_rd_latch, :rst]
  port :ex2_val_rd_latch_act => [:ex2_val_rd_latch, :act]
  port :func_sl_force => [:ex2_val_rd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_val_rd_latch, :thold_b]
  port :d_mode_dc => [:ex2_val_rd_latch, :d_mode]
  port :sg_0 => [:ex2_val_rd_latch, :sg]
  port :delay_lclkr_dc => [:ex2_val_rd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_val_rd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_val_rd_latch, :mpw2_b]
  port :ex2_val_rd_latch_scin => [:ex2_val_rd_latch, :scin]
  port :ex2_val_rd_d => [:ex2_val_rd_latch, :din]
  port [:ex2_val_rd_latch, :scout] => :ex2_val_rd_latch_scout
  port [:ex2_val_rd_latch, :dout] => :ex2_val_rd_q

  instance :ex2_val_wr_latch, TriRlmlatchP
  port :vdd => [:ex2_val_wr_latch, :vd]
  port :gnd => [:ex2_val_wr_latch, :gd]
  port :clk => [:ex2_val_wr_latch, :clk]
  port :rst => [:ex2_val_wr_latch, :rst]
  port :ex2_val_wr_latch_act => [:ex2_val_wr_latch, :act]
  port :func_sl_force => [:ex2_val_wr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_val_wr_latch, :thold_b]
  port :d_mode_dc => [:ex2_val_wr_latch, :d_mode]
  port :sg_0 => [:ex2_val_wr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_val_wr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_val_wr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_val_wr_latch, :mpw2_b]
  port :ex2_val_wr_latch_scin => [:ex2_val_wr_latch, :scin]
  port :ex2_val_wr_d => [:ex2_val_wr_latch, :din]
  port [:ex2_val_wr_latch, :scout] => :ex2_val_wr_latch_scout
  port [:ex2_val_wr_latch, :dout] => :ex2_val_wr_q

  instance :ex2_tid_latch, TriRlmregP13
  port :vdd => [:ex2_tid_latch, :vd]
  port :gnd => [:ex2_tid_latch, :gd]
  port :clk => [:ex2_tid_latch, :clk]
  port :rst => [:ex2_tid_latch, :rst]
  port :ex2_tid_latch_act => [:ex2_tid_latch, :act]
  port :func_sl_force => [:ex2_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_tid_latch, :thold_b]
  port :d_mode_dc => [:ex2_tid_latch, :d_mode]
  port :sg_0 => [:ex2_tid_latch, :sg]
  port :delay_lclkr_dc => [:ex2_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_tid_latch, :mpw2_b]
  port :ex2_tid_latch_scin => [:ex2_tid_latch, :scin]
  port :ex1_tid_q => [:ex2_tid_latch, :din]
  port [:ex2_tid_latch, :scout] => :ex2_tid_latch_scout
  port [:ex2_tid_latch, :dout] => :ex2_tid_q

  instance :ex2_aspr_addr_latch, TriRlmregP14
  port :vdd => [:ex2_aspr_addr_latch, :vd]
  port :gnd => [:ex2_aspr_addr_latch, :gd]
  port :clk => [:ex2_aspr_addr_latch, :clk]
  port :rst => [:ex2_aspr_addr_latch, :rst]
  port :ex2_aspr_addr_latch_act => [:ex2_aspr_addr_latch, :act]
  port :func_sl_force => [:ex2_aspr_addr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_aspr_addr_latch, :thold_b]
  port :d_mode_dc => [:ex2_aspr_addr_latch, :d_mode]
  port :sg_0 => [:ex2_aspr_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_aspr_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_aspr_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_aspr_addr_latch, :mpw2_b]
  port :ex2_aspr_addr_latch_scin => [:ex2_aspr_addr_latch, :scin]
  port :ex1_aspr_addr => [:ex2_aspr_addr_latch, :din]
  port [:ex2_aspr_addr_latch, :scout] => :ex2_aspr_addr_latch_scout
  port [:ex2_aspr_addr_latch, :dout] => :ex2_aspr_addr_q

  instance :ex2_is_mfspr_latch, TriRegk23
  port :vdd => [:ex2_is_mfspr_latch, :vd]
  port :gnd => [:ex2_is_mfspr_latch, :gd]
  port :clk => [:ex2_is_mfspr_latch, :clk]
  port :rst => [:ex2_is_mfspr_latch, :rst]
  port :ex2_is_mfspr_latch_act => [:ex2_is_mfspr_latch, :act]
  port :func_nsl_force => [:ex2_is_mfspr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_is_mfspr_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_mfspr_latch, :d_mode]
  port :sg_0 => [:ex2_is_mfspr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_mfspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_mfspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_mfspr_latch, :mpw2_b]
  port :ex2_is_mfspr_latch_scin => [:ex2_is_mfspr_latch, :scin]
  port :ex1_is_mfspr => [:ex2_is_mfspr_latch, :din]
  port [:ex2_is_mfspr_latch, :scout] => :ex2_is_mfspr_latch_scout
  port [:ex2_is_mfspr_latch, :dout] => :ex2_is_mfspr_q

  instance :ex2_is_mftb_latch, TriRegk23
  port :vdd => [:ex2_is_mftb_latch, :vd]
  port :gnd => [:ex2_is_mftb_latch, :gd]
  port :clk => [:ex2_is_mftb_latch, :clk]
  port :rst => [:ex2_is_mftb_latch, :rst]
  port :ex2_is_mftb_latch_act => [:ex2_is_mftb_latch, :act]
  port :func_nsl_force => [:ex2_is_mftb_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_is_mftb_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_mftb_latch, :d_mode]
  port :sg_0 => [:ex2_is_mftb_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_mftb_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_mftb_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_mftb_latch, :mpw2_b]
  port :ex2_is_mftb_latch_scin => [:ex2_is_mftb_latch, :scin]
  port :ex1_is_mftb => [:ex2_is_mftb_latch, :din]
  port [:ex2_is_mftb_latch, :scout] => :ex2_is_mftb_latch_scout
  port [:ex2_is_mftb_latch, :dout] => :ex2_is_mftb_q

  instance :ex2_is_mtmsr_latch, TriRegk23
  port :vdd => [:ex2_is_mtmsr_latch, :vd]
  port :gnd => [:ex2_is_mtmsr_latch, :gd]
  port :clk => [:ex2_is_mtmsr_latch, :clk]
  port :rst => [:ex2_is_mtmsr_latch, :rst]
  port :ex2_is_mtmsr_latch_act => [:ex2_is_mtmsr_latch, :act]
  port :func_nsl_force => [:ex2_is_mtmsr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_is_mtmsr_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_mtmsr_latch, :d_mode]
  port :sg_0 => [:ex2_is_mtmsr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_mtmsr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_mtmsr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_mtmsr_latch, :mpw2_b]
  port :ex2_is_mtmsr_latch_scin => [:ex2_is_mtmsr_latch, :scin]
  port :ex2_is_mtmsr_d => [:ex2_is_mtmsr_latch, :din]
  port [:ex2_is_mtmsr_latch, :scout] => :ex2_is_mtmsr_latch_scout
  port [:ex2_is_mtmsr_latch, :dout] => :ex2_is_mtmsr_q

  instance :ex2_is_mtspr_latch, TriRegk23
  port :vdd => [:ex2_is_mtspr_latch, :vd]
  port :gnd => [:ex2_is_mtspr_latch, :gd]
  port :clk => [:ex2_is_mtspr_latch, :clk]
  port :rst => [:ex2_is_mtspr_latch, :rst]
  port :ex2_is_mtspr_latch_act => [:ex2_is_mtspr_latch, :act]
  port :func_nsl_force => [:ex2_is_mtspr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_is_mtspr_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_mtspr_latch, :d_mode]
  port :sg_0 => [:ex2_is_mtspr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_mtspr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_mtspr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_mtspr_latch, :mpw2_b]
  port :ex2_is_mtspr_latch_scin => [:ex2_is_mtspr_latch, :scin]
  port :ex1_is_mtspr => [:ex2_is_mtspr_latch, :din]
  port [:ex2_is_mtspr_latch, :scout] => :ex2_is_mtspr_latch_scout
  port [:ex2_is_mtspr_latch, :dout] => :ex2_is_mtspr_q

  instance :ex2_is_wait_latch, TriRegk23
  port :vdd => [:ex2_is_wait_latch, :vd]
  port :gnd => [:ex2_is_wait_latch, :gd]
  port :clk => [:ex2_is_wait_latch, :clk]
  port :rst => [:ex2_is_wait_latch, :rst]
  port :ex2_is_wait_latch_act => [:ex2_is_wait_latch, :act]
  port :func_nsl_force => [:ex2_is_wait_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_is_wait_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_wait_latch, :d_mode]
  port :sg_0 => [:ex2_is_wait_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_wait_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_wait_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_wait_latch, :mpw2_b]
  port :ex2_is_wait_latch_scin => [:ex2_is_wait_latch, :scin]
  port :ex1_is_wait => [:ex2_is_wait_latch, :din]
  port [:ex2_is_wait_latch, :scout] => :ex2_is_wait_latch_scout
  port [:ex2_is_wait_latch, :dout] => :ex2_is_wait_q

  instance :ex2_priv_instr_latch, TriRegk23
  port :vdd => [:ex2_priv_instr_latch, :vd]
  port :gnd => [:ex2_priv_instr_latch, :gd]
  port :clk => [:ex2_priv_instr_latch, :clk]
  port :rst => [:ex2_priv_instr_latch, :rst]
  port :ex2_priv_instr_latch_act => [:ex2_priv_instr_latch, :act]
  port :func_nsl_force => [:ex2_priv_instr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_priv_instr_latch, :thold_b]
  port :d_mode_dc => [:ex2_priv_instr_latch, :d_mode]
  port :sg_0 => [:ex2_priv_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_priv_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_priv_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_priv_instr_latch, :mpw2_b]
  port :ex2_priv_instr_latch_scin => [:ex2_priv_instr_latch, :scin]
  port :ex1_priv_instr => [:ex2_priv_instr_latch, :din]
  port [:ex2_priv_instr_latch, :scout] => :ex2_priv_instr_latch_scout
  port [:ex2_priv_instr_latch, :dout] => :ex2_priv_instr_q

  instance :ex2_hypv_instr_latch, TriRegk23
  port :vdd => [:ex2_hypv_instr_latch, :vd]
  port :gnd => [:ex2_hypv_instr_latch, :gd]
  port :clk => [:ex2_hypv_instr_latch, :clk]
  port :rst => [:ex2_hypv_instr_latch, :rst]
  port :ex2_hypv_instr_latch_act => [:ex2_hypv_instr_latch, :act]
  port :func_nsl_force => [:ex2_hypv_instr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_hypv_instr_latch, :thold_b]
  port :d_mode_dc => [:ex2_hypv_instr_latch, :d_mode]
  port :sg_0 => [:ex2_hypv_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_hypv_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_hypv_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_hypv_instr_latch, :mpw2_b]
  port :ex2_hypv_instr_latch_scin => [:ex2_hypv_instr_latch, :scin]
  port :ex1_hypv_instr => [:ex2_hypv_instr_latch, :din]
  port [:ex2_hypv_instr_latch, :scout] => :ex2_hypv_instr_latch_scout
  port [:ex2_hypv_instr_latch, :dout] => :ex2_hypv_instr_q

  instance :ex2_wait_wc_latch, TriRegk168
  port :vdd => [:ex2_wait_wc_latch, :vd]
  port :gnd => [:ex2_wait_wc_latch, :gd]
  port :clk => [:ex2_wait_wc_latch, :clk]
  port :rst => [:ex2_wait_wc_latch, :rst]
  port :ex2_wait_wc_latch_act => [:ex2_wait_wc_latch, :act]
  port :func_nsl_force => [:ex2_wait_wc_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_wait_wc_latch, :thold_b]
  port :d_mode_dc => [:ex2_wait_wc_latch, :d_mode]
  port :sg_0 => [:ex2_wait_wc_latch, :sg]
  port :delay_lclkr_dc => [:ex2_wait_wc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_wait_wc_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_wait_wc_latch, :mpw2_b]
  port :ex2_wait_wc_latch_scin => [:ex2_wait_wc_latch, :scin]
  port :ex2_wait_wc_latch_din => [:ex2_wait_wc_latch, :din]
  port [:ex2_wait_wc_latch, :scout] => :ex2_wait_wc_latch_scout
  port [:ex2_wait_wc_latch, :dout] => :ex2_wait_wc_q

  instance :ex2_is_msgclr_latch, TriRegk23
  port :vdd => [:ex2_is_msgclr_latch, :vd]
  port :gnd => [:ex2_is_msgclr_latch, :gd]
  port :clk => [:ex2_is_msgclr_latch, :clk]
  port :rst => [:ex2_is_msgclr_latch, :rst]
  port :ex2_is_msgclr_latch_act => [:ex2_is_msgclr_latch, :act]
  port :func_nsl_force => [:ex2_is_msgclr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_is_msgclr_latch, :thold_b]
  port :d_mode_dc => [:ex2_is_msgclr_latch, :d_mode]
  port :sg_0 => [:ex2_is_msgclr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_is_msgclr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_is_msgclr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_is_msgclr_latch, :mpw2_b]
  port :ex2_is_msgclr_latch_scin => [:ex2_is_msgclr_latch, :scin]
  port :ex1_is_msgclr => [:ex2_is_msgclr_latch, :din]
  port [:ex2_is_msgclr_latch, :scout] => :ex2_is_msgclr_latch_scout
  port [:ex2_is_msgclr_latch, :dout] => :ex2_is_msgclr_q

  instance :ex2_instr_latch, TriRegk169
  port :vdd => [:ex2_instr_latch, :vd]
  port :gnd => [:ex2_instr_latch, :gd]
  port :clk => [:ex2_instr_latch, :clk]
  port :rst => [:ex2_instr_latch, :rst]
  port :ex2_instr_latch_act => [:ex2_instr_latch, :act]
  port :func_nsl_force => [:ex2_instr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_instr_latch, :thold_b]
  port :d_mode_dc => [:ex2_instr_latch, :d_mode]
  port :sg_0 => [:ex2_instr_latch, :sg]
  port :delay_lclkr_dc => [:ex2_instr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_instr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_instr_latch, :mpw2_b]
  port :ex2_instr_latch_scin => [:ex2_instr_latch, :scin]
  port :ex2_instr_d => [:ex2_instr_latch, :din]
  port [:ex2_instr_latch, :scout] => :ex2_instr_latch_scout
  port [:ex2_instr_latch, :dout] => :ex2_instr_q

  instance :ex2_msr_gs_latch, TriRegk23
  port :vdd => [:ex2_msr_gs_latch, :vd]
  port :gnd => [:ex2_msr_gs_latch, :gd]
  port :clk => [:ex2_msr_gs_latch, :clk]
  port :rst => [:ex2_msr_gs_latch, :rst]
  port :ex2_msr_gs_latch_act => [:ex2_msr_gs_latch, :act]
  port :func_nsl_force => [:ex2_msr_gs_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_msr_gs_latch, :thold_b]
  port :d_mode_dc => [:ex2_msr_gs_latch, :d_mode]
  port :sg_0 => [:ex2_msr_gs_latch, :sg]
  port :delay_lclkr_dc => [:ex2_msr_gs_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_msr_gs_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_msr_gs_latch, :mpw2_b]
  port :ex2_msr_gs_latch_scin => [:ex2_msr_gs_latch, :scin]
  port :ex1_msr_gs_q => [:ex2_msr_gs_latch, :din]
  port [:ex2_msr_gs_latch, :scout] => :ex2_msr_gs_latch_scout
  port [:ex2_msr_gs_latch, :dout] => :ex2_msr_gs_q

  instance :ex2_tenc_we_latch, TriRegk23
  port :vdd => [:ex2_tenc_we_latch, :vd]
  port :gnd => [:ex2_tenc_we_latch, :gd]
  port :clk => [:ex2_tenc_we_latch, :clk]
  port :rst => [:ex2_tenc_we_latch, :rst]
  port :ex2_tenc_we_latch_act => [:ex2_tenc_we_latch, :act]
  port :func_nsl_force => [:ex2_tenc_we_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_tenc_we_latch, :thold_b]
  port :d_mode_dc => [:ex2_tenc_we_latch, :d_mode]
  port :sg_0 => [:ex2_tenc_we_latch, :sg]
  port :delay_lclkr_dc => [:ex2_tenc_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_tenc_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_tenc_we_latch, :mpw2_b]
  port :ex2_tenc_we_latch_scin => [:ex2_tenc_we_latch, :scin]
  port :ex1_tenc_we => [:ex2_tenc_we_latch, :din]
  port [:ex2_tenc_we_latch, :scout] => :ex2_tenc_we_latch_scout
  port [:ex2_tenc_we_latch, :dout] => :ex2_tenc_we_q

  instance :ex2_ccr0_we_latch, TriRegk23
  port :vdd => [:ex2_ccr0_we_latch, :vd]
  port :gnd => [:ex2_ccr0_we_latch, :gd]
  port :clk => [:ex2_ccr0_we_latch, :clk]
  port :rst => [:ex2_ccr0_we_latch, :rst]
  port :ex2_ccr0_we_latch_act => [:ex2_ccr0_we_latch, :act]
  port :func_nsl_force => [:ex2_ccr0_we_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_ccr0_we_latch, :thold_b]
  port :d_mode_dc => [:ex2_ccr0_we_latch, :d_mode]
  port :sg_0 => [:ex2_ccr0_we_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ccr0_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ccr0_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ccr0_we_latch, :mpw2_b]
  port :ex2_ccr0_we_latch_scin => [:ex2_ccr0_we_latch, :scin]
  port :ex1_ccr0_we => [:ex2_ccr0_we_latch, :din]
  port [:ex2_ccr0_we_latch, :scout] => :ex2_ccr0_we_latch_scout
  port [:ex2_ccr0_we_latch, :dout] => :ex2_ccr0_we_q

  instance :ex2_aspr_re_latch, TriRegk170
  port :vdd => [:ex2_aspr_re_latch, :vd]
  port :gnd => [:ex2_aspr_re_latch, :gd]
  port :clk => [:ex2_aspr_re_latch, :clk]
  port :rst => [:ex2_aspr_re_latch, :rst]
  port :ex2_aspr_re_latch_act => [:ex2_aspr_re_latch, :act]
  port :func_nsl_force => [:ex2_aspr_re_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex2_aspr_re_latch, :thold_b]
  port :d_mode_dc => [:ex2_aspr_re_latch, :d_mode]
  port :sg_0 => [:ex2_aspr_re_latch, :sg]
  port :delay_lclkr_dc => [:ex2_aspr_re_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_aspr_re_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_aspr_re_latch, :mpw2_b]
  port :ex2_aspr_re_latch_scin => [:ex2_aspr_re_latch, :scin]
  port :ex1_aspr_re => [:ex2_aspr_re_latch, :din]
  port [:ex2_aspr_re_latch, :scout] => :ex2_aspr_re_latch_scout
  port [:ex2_aspr_re_latch, :dout] => :ex2_aspr_re_q

  instance :ex2_dnh_latch, TriRlmlatchP
  port :vdd => [:ex2_dnh_latch, :vd]
  port :gnd => [:ex2_dnh_latch, :gd]
  port :clk => [:ex2_dnh_latch, :clk]
  port :rst => [:ex2_dnh_latch, :rst]
  port :ex2_dnh_latch_act => [:ex2_dnh_latch, :act]
  port :func_sl_force => [:ex2_dnh_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_dnh_latch, :thold_b]
  port :d_mode_dc => [:ex2_dnh_latch, :d_mode]
  port :sg_0 => [:ex2_dnh_latch, :sg]
  port :delay_lclkr_dc => [:ex2_dnh_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_dnh_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_dnh_latch, :mpw2_b]
  port :ex2_dnh_latch_scin => [:ex2_dnh_latch, :scin]
  port :ex1_dnh => [:ex2_dnh_latch, :din]
  port [:ex2_dnh_latch, :scout] => :ex2_dnh_latch_scout
  port [:ex2_dnh_latch, :dout] => :ex2_dnh_q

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

  instance :ex3_val_rd_latch, TriRlmlatchP
  port :vdd => [:ex3_val_rd_latch, :vd]
  port :gnd => [:ex3_val_rd_latch, :gd]
  port :clk => [:ex3_val_rd_latch, :clk]
  port :rst => [:ex3_val_rd_latch, :rst]
  port :ex3_val_rd_latch_act => [:ex3_val_rd_latch, :act]
  port :func_sl_force => [:ex3_val_rd_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_val_rd_latch, :thold_b]
  port :d_mode_dc => [:ex3_val_rd_latch, :d_mode]
  port :sg_0 => [:ex3_val_rd_latch, :sg]
  port :delay_lclkr_dc => [:ex3_val_rd_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_val_rd_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_val_rd_latch, :mpw2_b]
  port :ex3_val_rd_latch_scin => [:ex3_val_rd_latch, :scin]
  port :ex3_val_rd_d => [:ex3_val_rd_latch, :din]
  port [:ex3_val_rd_latch, :scout] => :ex3_val_rd_latch_scout
  port [:ex3_val_rd_latch, :dout] => :ex3_val_rd_q

  instance :ex3_sspr_wr_val_latch, TriRlmlatchP
  port :vdd => [:ex3_sspr_wr_val_latch, :vd]
  port :gnd => [:ex3_sspr_wr_val_latch, :gd]
  port :clk => [:ex3_sspr_wr_val_latch, :clk]
  port :rst => [:ex3_sspr_wr_val_latch, :rst]
  port :ex3_sspr_wr_val_latch_act => [:ex3_sspr_wr_val_latch, :act]
  port :func_sl_force => [:ex3_sspr_wr_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_sspr_wr_val_latch, :thold_b]
  port :d_mode_dc => [:ex3_sspr_wr_val_latch, :d_mode]
  port :sg_0 => [:ex3_sspr_wr_val_latch, :sg]
  port :delay_lclkr_dc => [:ex3_sspr_wr_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sspr_wr_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sspr_wr_val_latch, :mpw2_b]
  port :ex3_sspr_wr_val_latch_scin => [:ex3_sspr_wr_val_latch, :scin]
  port :ex2_sspr_wr_val => [:ex3_sspr_wr_val_latch, :din]
  port [:ex3_sspr_wr_val_latch, :scout] => :ex3_sspr_wr_val_latch_scout
  port [:ex3_sspr_wr_val_latch, :dout] => :ex3_sspr_wr_val_q

  instance :ex3_sspr_rd_val_latch, TriRlmlatchP
  port :vdd => [:ex3_sspr_rd_val_latch, :vd]
  port :gnd => [:ex3_sspr_rd_val_latch, :gd]
  port :clk => [:ex3_sspr_rd_val_latch, :clk]
  port :rst => [:ex3_sspr_rd_val_latch, :rst]
  port :ex3_sspr_rd_val_latch_act => [:ex3_sspr_rd_val_latch, :act]
  port :func_sl_force => [:ex3_sspr_rd_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_sspr_rd_val_latch, :thold_b]
  port :d_mode_dc => [:ex3_sspr_rd_val_latch, :d_mode]
  port :sg_0 => [:ex3_sspr_rd_val_latch, :sg]
  port :delay_lclkr_dc => [:ex3_sspr_rd_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_sspr_rd_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_sspr_rd_val_latch, :mpw2_b]
  port :ex3_sspr_rd_val_latch_scin => [:ex3_sspr_rd_val_latch, :scin]
  port :ex2_sspr_rd_val => [:ex3_sspr_rd_val_latch, :din]
  port [:ex3_sspr_rd_val_latch, :scout] => :ex3_sspr_rd_val_latch_scout
  port [:ex3_sspr_rd_val_latch, :dout] => :ex3_sspr_rd_val_q

  instance :ex3_spr_we_latch, TriRlmlatchP
  port :vdd => [:ex3_spr_we_latch, :vd]
  port :gnd => [:ex3_spr_we_latch, :gd]
  port :clk => [:ex3_spr_we_latch, :clk]
  port :rst => [:ex3_spr_we_latch, :rst]
  port :ex3_spr_we_latch_act => [:ex3_spr_we_latch, :act]
  port :func_sl_force => [:ex3_spr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_spr_we_latch, :thold_b]
  port :d_mode_dc => [:ex3_spr_we_latch, :d_mode]
  port :sg_0 => [:ex3_spr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex3_spr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_spr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_spr_we_latch, :mpw2_b]
  port :ex3_spr_we_latch_scin => [:ex3_spr_we_latch, :scin]
  port :ex3_spr_we_d => [:ex3_spr_we_latch, :din]
  port [:ex3_spr_we_latch, :scout] => :ex3_spr_we_latch_scout
  port [:ex3_spr_we_latch, :dout] => :ex3_spr_we_q

  instance :ex3_aspr_we_latch, TriRlmlatchP
  port :vdd => [:ex3_aspr_we_latch, :vd]
  port :gnd => [:ex3_aspr_we_latch, :gd]
  port :clk => [:ex3_aspr_we_latch, :clk]
  port :rst => [:ex3_aspr_we_latch, :rst]
  port :ex3_aspr_we_latch_act => [:ex3_aspr_we_latch, :act]
  port :func_sl_force => [:ex3_aspr_we_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_aspr_we_latch, :thold_b]
  port :d_mode_dc => [:ex3_aspr_we_latch, :d_mode]
  port :sg_0 => [:ex3_aspr_we_latch, :sg]
  port :delay_lclkr_dc => [:ex3_aspr_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_aspr_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_aspr_we_latch, :mpw2_b]
  port :ex3_aspr_we_latch_scin => [:ex3_aspr_we_latch, :scin]
  port :ex3_aspr_we_d => [:ex3_aspr_we_latch, :din]
  port [:ex3_aspr_we_latch, :scout] => :ex3_aspr_we_latch_scout
  port [:ex3_aspr_we_latch, :dout] => :ex3_aspr_we_q

  instance :ex3_aspr_addr_latch, TriRlmregP14
  port :vdd => [:ex3_aspr_addr_latch, :vd]
  port :gnd => [:ex3_aspr_addr_latch, :gd]
  port :clk => [:ex3_aspr_addr_latch, :clk]
  port :rst => [:ex3_aspr_addr_latch, :rst]
  port :ex2_aspr_addr_act => [:ex3_aspr_addr_latch, :act]
  port :func_sl_force => [:ex3_aspr_addr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_aspr_addr_latch, :thold_b]
  port :d_mode_dc => [:ex3_aspr_addr_latch, :d_mode]
  port :sg_0 => [:ex3_aspr_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_aspr_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_aspr_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_aspr_addr_latch, :mpw2_b]
  port :ex3_aspr_addr_latch_scin => [:ex3_aspr_addr_latch, :scin]
  port :ex3_aspr_addr_d => [:ex3_aspr_addr_latch, :din]
  port [:ex3_aspr_addr_latch, :scout] => :ex3_aspr_addr_latch_scout
  port [:ex3_aspr_addr_latch, :dout] => :ex3_aspr_addr_q

  instance :ex3_tid_latch, TriRlmregP13
  port :vdd => [:ex3_tid_latch, :vd]
  port :gnd => [:ex3_tid_latch, :gd]
  port :clk => [:ex3_tid_latch, :clk]
  port :rst => [:ex3_tid_latch, :rst]
  port :ex3_tid_latch_act => [:ex3_tid_latch, :act]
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

  instance :ex3_aspr_rdata_latch, TriRlmregP171
  port :vdd => [:ex3_aspr_rdata_latch, :vd]
  port :gnd => [:ex3_aspr_rdata_latch, :gd]
  port :clk => [:ex3_aspr_rdata_latch, :clk]
  port :rst => [:ex3_aspr_rdata_latch, :rst]
  port :ex3_aspr_rdata_latch_act => [:ex3_aspr_rdata_latch, :act]
  port :func_sl_force => [:ex3_aspr_rdata_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_aspr_rdata_latch, :thold_b]
  port :d_mode_dc => [:ex3_aspr_rdata_latch, :d_mode]
  port :sg_0 => [:ex3_aspr_rdata_latch, :sg]
  port :delay_lclkr_dc => [:ex3_aspr_rdata_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_aspr_rdata_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_aspr_rdata_latch, :mpw2_b]
  port :ex3_aspr_rdata_latch_scin => [:ex3_aspr_rdata_latch, :scin]
  port :ex3_aspr_rdata_d => [:ex3_aspr_rdata_latch, :din]
  port [:ex3_aspr_rdata_latch, :scout] => :ex3_aspr_rdata_latch_scout
  port [:ex3_aspr_rdata_latch, :dout] => :ex3_aspr_rdata_q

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

  instance :ex3_wait_wc_latch, TriRlmregP172
  port :vdd => [:ex3_wait_wc_latch, :vd]
  port :gnd => [:ex3_wait_wc_latch, :gd]
  port :clk => [:ex3_wait_wc_latch, :clk]
  port :rst => [:ex3_wait_wc_latch, :rst]
  port :ex3_wait_wc_latch_act => [:ex3_wait_wc_latch, :act]
  port :func_sl_force => [:ex3_wait_wc_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_wait_wc_latch, :thold_b]
  port :d_mode_dc => [:ex3_wait_wc_latch, :d_mode]
  port :sg_0 => [:ex3_wait_wc_latch, :sg]
  port :delay_lclkr_dc => [:ex3_wait_wc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_wait_wc_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_wait_wc_latch, :mpw2_b]
  port :ex3_wait_wc_latch_scin => [:ex3_wait_wc_latch, :scin]
  port :ex2_wait_wc_q => [:ex3_wait_wc_latch, :din]
  port [:ex3_wait_wc_latch, :scout] => :ex3_wait_wc_latch_scout
  port [:ex3_wait_wc_latch, :dout] => :ex3_wait_wc_q

  instance :ex3_is_msgclr_latch, TriRlmlatchP
  port :vdd => [:ex3_is_msgclr_latch, :vd]
  port :gnd => [:ex3_is_msgclr_latch, :gd]
  port :clk => [:ex3_is_msgclr_latch, :clk]
  port :rst => [:ex3_is_msgclr_latch, :rst]
  port :ex3_is_msgclr_latch_act => [:ex3_is_msgclr_latch, :act]
  port :func_sl_force => [:ex3_is_msgclr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_is_msgclr_latch, :thold_b]
  port :d_mode_dc => [:ex3_is_msgclr_latch, :d_mode]
  port :sg_0 => [:ex3_is_msgclr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_is_msgclr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_is_msgclr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_is_msgclr_latch, :mpw2_b]
  port :ex3_is_msgclr_latch_scin => [:ex3_is_msgclr_latch, :scin]
  port :ex2_is_msgclr_q => [:ex3_is_msgclr_latch, :din]
  port [:ex3_is_msgclr_latch, :scout] => :ex3_is_msgclr_latch_scout
  port [:ex3_is_msgclr_latch, :dout] => :ex3_is_msgclr_q

  instance :ex3_instr_latch, TriRlmregP173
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
  port :ex3_instr_d => [:ex3_instr_latch, :din]
  port [:ex3_instr_latch, :scout] => :ex3_instr_latch_scout
  port [:ex3_instr_latch, :dout] => :ex3_instr_q

  instance :ex3_cspr_rt_latch, TriRlmregP
  port :vdd => [:ex3_cspr_rt_latch, :vd]
  port :gnd => [:ex3_cspr_rt_latch, :gd]
  port :clk => [:ex3_cspr_rt_latch, :clk]
  port :rst => [:ex3_cspr_rt_latch, :rst]
  port :ex3_cspr_rt_latch_act => [:ex3_cspr_rt_latch, :act]
  port :func_sl_force => [:ex3_cspr_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_cspr_rt_latch, :thold_b]
  port :d_mode_dc => [:ex3_cspr_rt_latch, :d_mode]
  port :sg_0 => [:ex3_cspr_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex3_cspr_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_cspr_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_cspr_rt_latch, :mpw2_b]
  port :ex3_cspr_rt_latch_scin => [:ex3_cspr_rt_latch, :scin]
  port :ex2_cspr_rt => [:ex3_cspr_rt_latch, :din]
  port [:ex3_cspr_rt_latch, :scout] => :ex3_cspr_rt_latch_scout
  port [:ex3_cspr_rt_latch, :dout] => :ex3_cspr_rt_q

  instance :ex3_hypv_spr_latch, TriRlmlatchP
  port :vdd => [:ex3_hypv_spr_latch, :vd]
  port :gnd => [:ex3_hypv_spr_latch, :gd]
  port :clk => [:ex3_hypv_spr_latch, :clk]
  port :rst => [:ex3_hypv_spr_latch, :rst]
  port :ex3_hypv_spr_latch_act => [:ex3_hypv_spr_latch, :act]
  port :func_sl_force => [:ex3_hypv_spr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_hypv_spr_latch, :thold_b]
  port :d_mode_dc => [:ex3_hypv_spr_latch, :d_mode]
  port :sg_0 => [:ex3_hypv_spr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_hypv_spr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_hypv_spr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_hypv_spr_latch, :mpw2_b]
  port :ex3_hypv_spr_latch_scin => [:ex3_hypv_spr_latch, :scin]
  port :ex3_hypv_spr_d => [:ex3_hypv_spr_latch, :din]
  port [:ex3_hypv_spr_latch, :scout] => :ex3_hypv_spr_latch_scout
  port [:ex3_hypv_spr_latch, :dout] => :ex3_hypv_spr_q

  instance :ex3_illeg_spr_latch, TriRlmlatchP
  port :vdd => [:ex3_illeg_spr_latch, :vd]
  port :gnd => [:ex3_illeg_spr_latch, :gd]
  port :clk => [:ex3_illeg_spr_latch, :clk]
  port :rst => [:ex3_illeg_spr_latch, :rst]
  port :ex3_illeg_spr_latch_act => [:ex3_illeg_spr_latch, :act]
  port :func_sl_force => [:ex3_illeg_spr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_illeg_spr_latch, :thold_b]
  port :d_mode_dc => [:ex3_illeg_spr_latch, :d_mode]
  port :sg_0 => [:ex3_illeg_spr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_illeg_spr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_illeg_spr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_illeg_spr_latch, :mpw2_b]
  port :ex3_illeg_spr_latch_scin => [:ex3_illeg_spr_latch, :scin]
  port :ex3_illeg_spr_d => [:ex3_illeg_spr_latch, :din]
  port [:ex3_illeg_spr_latch, :scout] => :ex3_illeg_spr_latch_scout
  port [:ex3_illeg_spr_latch, :dout] => :ex3_illeg_spr_q

  instance :ex3_priv_spr_latch, TriRlmlatchP
  port :vdd => [:ex3_priv_spr_latch, :vd]
  port :gnd => [:ex3_priv_spr_latch, :gd]
  port :clk => [:ex3_priv_spr_latch, :clk]
  port :rst => [:ex3_priv_spr_latch, :rst]
  port :ex3_priv_spr_latch_act => [:ex3_priv_spr_latch, :act]
  port :func_sl_force => [:ex3_priv_spr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_priv_spr_latch, :thold_b]
  port :d_mode_dc => [:ex3_priv_spr_latch, :d_mode]
  port :sg_0 => [:ex3_priv_spr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_priv_spr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_priv_spr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_priv_spr_latch, :mpw2_b]
  port :ex3_priv_spr_latch_scin => [:ex3_priv_spr_latch, :scin]
  port :ex3_priv_spr_d => [:ex3_priv_spr_latch, :din]
  port [:ex3_priv_spr_latch, :scout] => :ex3_priv_spr_latch_scout
  port [:ex3_priv_spr_latch, :dout] => :ex3_priv_spr_q

  instance :ex3_rt_latch, TriRlmregP171
  port :vdd => [:ex3_rt_latch, :vd]
  port :gnd => [:ex3_rt_latch, :gd]
  port :clk => [:ex3_rt_latch, :clk]
  port :rst => [:ex3_rt_latch, :rst]
  port :ex3_rt_act => [:ex3_rt_latch, :act]
  port :func_sl_force => [:ex3_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_rt_latch, :thold_b]
  port :d_mode_dc => [:ex3_rt_latch, :d_mode]
  port :sg_0 => [:ex3_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex3_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_rt_latch, :mpw2_b]
  port :ex3_rt_latch_scin => [:ex3_rt_latch, :scin]
  port :ex3_rt_d => [:ex3_rt_latch, :din]
  port [:ex3_rt_latch, :scout] => :ex3_rt_latch_scout
  port [:ex3_rt_latch, :dout] => :ex3_rt_q

  instance :ex3_wait_latch, TriRlmlatchP
  port :vdd => [:ex3_wait_latch, :vd]
  port :gnd => [:ex3_wait_latch, :gd]
  port :clk => [:ex3_wait_latch, :clk]
  port :rst => [:ex3_wait_latch, :rst]
  port :ex3_wait_latch_act => [:ex3_wait_latch, :act]
  port :func_sl_force => [:ex3_wait_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_wait_latch, :thold_b]
  port :d_mode_dc => [:ex3_wait_latch, :d_mode]
  port :sg_0 => [:ex3_wait_latch, :sg]
  port :delay_lclkr_dc => [:ex3_wait_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_wait_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_wait_latch, :mpw2_b]
  port :ex3_wait_latch_scin => [:ex3_wait_latch, :scin]
  port :ex2_is_wait_q => [:ex3_wait_latch, :din]
  port [:ex3_wait_latch, :scout] => :ex3_wait_latch_scout
  port [:ex3_wait_latch, :dout] => :ex3_wait_q

  instance :ex3_aspr_ce_addr_latch, TriRlmregP14
  port :vdd => [:ex3_aspr_ce_addr_latch, :vd]
  port :gnd => [:ex3_aspr_ce_addr_latch, :gd]
  port :clk => [:ex3_aspr_ce_addr_latch, :clk]
  port :rst => [:ex3_aspr_ce_addr_latch, :rst]
  port :ex3_aspr_ce_addr_latch_act => [:ex3_aspr_ce_addr_latch, :act]
  port :func_sl_force => [:ex3_aspr_ce_addr_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_aspr_ce_addr_latch, :thold_b]
  port :d_mode_dc => [:ex3_aspr_ce_addr_latch, :d_mode]
  port :sg_0 => [:ex3_aspr_ce_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex3_aspr_ce_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_aspr_ce_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_aspr_ce_addr_latch, :mpw2_b]
  port :ex3_aspr_ce_addr_latch_scin => [:ex3_aspr_ce_addr_latch, :scin]
  port :ex2_aspr_addr_q => [:ex3_aspr_ce_addr_latch, :din]
  port [:ex3_aspr_ce_addr_latch, :scout] => :ex3_aspr_ce_addr_latch_scout
  port [:ex3_aspr_ce_addr_latch, :dout] => :ex3_aspr_ce_addr_q

  instance :ex3_aspr_re_latch, TriRlmregP13
  port :vdd => [:ex3_aspr_re_latch, :vd]
  port :gnd => [:ex3_aspr_re_latch, :gd]
  port :clk => [:ex3_aspr_re_latch, :clk]
  port :rst => [:ex3_aspr_re_latch, :rst]
  port :ex3_aspr_re_latch_act => [:ex3_aspr_re_latch, :act]
  port :func_sl_force => [:ex3_aspr_re_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_aspr_re_latch, :thold_b]
  port :d_mode_dc => [:ex3_aspr_re_latch, :d_mode]
  port :sg_0 => [:ex3_aspr_re_latch, :sg]
  port :delay_lclkr_dc => [:ex3_aspr_re_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_aspr_re_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_aspr_re_latch, :mpw2_b]
  port :ex3_aspr_re_latch_scin => [:ex3_aspr_re_latch, :scin]
  port :ex2_aspr_re_q => [:ex3_aspr_re_latch, :din]
  port [:ex3_aspr_re_latch, :scout] => :ex3_aspr_re_latch_scout
  port [:ex3_aspr_re_latch, :dout] => :ex3_aspr_re_q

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

  instance :ex4_aspr_re_latch, TriRlmregP13
  port :vdd => [:ex4_aspr_re_latch, :vd]
  port :gnd => [:ex4_aspr_re_latch, :gd]
  port :clk => [:ex4_aspr_re_latch, :clk]
  port :rst => [:ex4_aspr_re_latch, :rst]
  port :ex4_aspr_re_latch_act => [:ex4_aspr_re_latch, :act]
  port :func_sl_force => [:ex4_aspr_re_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_aspr_re_latch, :thold_b]
  port :d_mode_dc => [:ex4_aspr_re_latch, :d_mode]
  port :sg_0 => [:ex4_aspr_re_latch, :sg]
  port :delay_lclkr_dc => [:ex4_aspr_re_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_aspr_re_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_aspr_re_latch, :mpw2_b]
  port :ex4_aspr_re_latch_scin => [:ex4_aspr_re_latch, :scin]
  port :ex3_aspr_re_q => [:ex4_aspr_re_latch, :din]
  port [:ex4_aspr_re_latch, :scout] => :ex4_aspr_re_latch_scout
  port [:ex4_aspr_re_latch, :dout] => :ex4_aspr_re_q

  instance :ex4_spr_rt_latch, TriRlmregP
  port :vdd => [:ex4_spr_rt_latch, :vd]
  port :gnd => [:ex4_spr_rt_latch, :gd]
  port :clk => [:ex4_spr_rt_latch, :clk]
  port :rst => [:ex4_spr_rt_latch, :rst]
  port :ex4_spr_rt_latch_act => [:ex4_spr_rt_latch, :act]
  port :func_sl_force => [:ex4_spr_rt_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_spr_rt_latch, :thold_b]
  port :d_mode_dc => [:ex4_spr_rt_latch, :d_mode]
  port :sg_0 => [:ex4_spr_rt_latch, :sg]
  port :delay_lclkr_dc => [:ex4_spr_rt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_spr_rt_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_spr_rt_latch, :mpw2_b]
  port :ex4_spr_rt_latch_scin => [:ex4_spr_rt_latch, :scin]
  port :ex3_spr_rt => [:ex4_spr_rt_latch, :din]
  port [:ex4_spr_rt_latch, :scout] => :ex4_spr_rt_latch_scout
  port [:ex4_spr_rt_latch, :dout] => :ex4_spr_rt_q

  instance :ex4_corr_rdata_latch, TriRlmregP
  port :vdd => [:ex4_corr_rdata_latch, :vd]
  port :gnd => [:ex4_corr_rdata_latch, :gd]
  port :clk => [:ex4_corr_rdata_latch, :clk]
  port :rst => [:ex4_corr_rdata_latch, :rst]
  port :ex4_corr_rdata_latch_act => [:ex4_corr_rdata_latch, :act]
  port :func_sl_force => [:ex4_corr_rdata_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_corr_rdata_latch, :thold_b]
  port :d_mode_dc => [:ex4_corr_rdata_latch, :d_mode]
  port :sg_0 => [:ex4_corr_rdata_latch, :sg]
  port :delay_lclkr_dc => [:ex4_corr_rdata_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_corr_rdata_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_corr_rdata_latch, :mpw2_b]
  port :ex4_corr_rdata_latch_scin => [:ex4_corr_rdata_latch, :scin]
  port :ex3_corr_rdata => [:ex4_corr_rdata_latch, :din]
  port [:ex4_corr_rdata_latch, :scout] => :ex4_corr_rdata_latch_scout
  port [:ex4_corr_rdata_latch, :dout] => :ex4_corr_rdata_q

  instance :ex4_sprg_ce_latch, TriRegk174
  port :vdd => [:ex4_sprg_ce_latch, :vd]
  port :gnd => [:ex4_sprg_ce_latch, :gd]
  port :clk => [:ex4_sprg_ce_latch, :clk]
  port :rst => [:ex4_sprg_ce_latch, :rst]
  port :ex4_sprg_ce_latch_act => [:ex4_sprg_ce_latch, :act]
  port :func_nsl_force => [:ex4_sprg_ce_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex4_sprg_ce_latch, :thold_b]
  port :d_mode_dc => [:ex4_sprg_ce_latch, :d_mode]
  port :sg_0 => [:ex4_sprg_ce_latch, :sg]
  port :delay_lclkr_dc => [:ex4_sprg_ce_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_sprg_ce_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_sprg_ce_latch, :mpw2_b]
  port :ex4_sprg_ce_latch_scin => [:ex4_sprg_ce_latch, :scin]
  port :ex4_sprg_ce_d => [:ex4_sprg_ce_latch, :din]
  port [:ex4_sprg_ce_latch, :scout] => :ex4_sprg_ce_latch_scout
  port [:ex4_sprg_ce_latch, :dout] => :ex4_sprg_ce_q

  instance :ex4_aspr_ce_addr_latch, TriRegk
  port :vdd => [:ex4_aspr_ce_addr_latch, :vd]
  port :gnd => [:ex4_aspr_ce_addr_latch, :gd]
  port :clk => [:ex4_aspr_ce_addr_latch, :clk]
  port :rst => [:ex4_aspr_ce_addr_latch, :rst]
  port :ex3_sprg_ce => [:ex4_aspr_ce_addr_latch, :act]
  port :func_nsl_force => [:ex4_aspr_ce_addr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex4_aspr_ce_addr_latch, :thold_b]
  port :d_mode_dc => [:ex4_aspr_ce_addr_latch, :d_mode]
  port :sg_0 => [:ex4_aspr_ce_addr_latch, :sg]
  port :delay_lclkr_dc => [:ex4_aspr_ce_addr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_aspr_ce_addr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_aspr_ce_addr_latch, :mpw2_b]
  port :ex4_aspr_ce_addr_latch_scin => [:ex4_aspr_ce_addr_latch, :scin]
  port :ex3_aspr_ce_addr_q => [:ex4_aspr_ce_addr_latch, :din]
  port [:ex4_aspr_ce_addr_latch, :scout] => :ex4_aspr_ce_addr_latch_scout
  port [:ex4_aspr_ce_addr_latch, :dout] => :ex4_aspr_ce_addr_q

  instance :ex4_hypv_spr_latch, TriRegk23
  port :vdd => [:ex4_hypv_spr_latch, :vd]
  port :gnd => [:ex4_hypv_spr_latch, :gd]
  port :clk => [:ex4_hypv_spr_latch, :clk]
  port :rst => [:ex4_hypv_spr_latch, :rst]
  port :ex4_hypv_spr_latch_act => [:ex4_hypv_spr_latch, :act]
  port :func_nsl_force => [:ex4_hypv_spr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex4_hypv_spr_latch, :thold_b]
  port :d_mode_dc => [:ex4_hypv_spr_latch, :d_mode]
  port :sg_0 => [:ex4_hypv_spr_latch, :sg]
  port :delay_lclkr_dc => [:ex4_hypv_spr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_hypv_spr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_hypv_spr_latch, :mpw2_b]
  port :ex4_hypv_spr_latch_scin => [:ex4_hypv_spr_latch, :scin]
  port :ex3_hypv_spr_q => [:ex4_hypv_spr_latch, :din]
  port [:ex4_hypv_spr_latch, :scout] => :ex4_hypv_spr_latch_scout
  port [:ex4_hypv_spr_latch, :dout] => :ex4_hypv_spr_q

  instance :ex4_illeg_spr_latch, TriRegk23
  port :vdd => [:ex4_illeg_spr_latch, :vd]
  port :gnd => [:ex4_illeg_spr_latch, :gd]
  port :clk => [:ex4_illeg_spr_latch, :clk]
  port :rst => [:ex4_illeg_spr_latch, :rst]
  port :ex4_illeg_spr_latch_act => [:ex4_illeg_spr_latch, :act]
  port :func_nsl_force => [:ex4_illeg_spr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex4_illeg_spr_latch, :thold_b]
  port :d_mode_dc => [:ex4_illeg_spr_latch, :d_mode]
  port :sg_0 => [:ex4_illeg_spr_latch, :sg]
  port :delay_lclkr_dc => [:ex4_illeg_spr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_illeg_spr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_illeg_spr_latch, :mpw2_b]
  port :ex4_illeg_spr_latch_scin => [:ex4_illeg_spr_latch, :scin]
  port :ex3_illeg_spr_q => [:ex4_illeg_spr_latch, :din]
  port [:ex4_illeg_spr_latch, :scout] => :ex4_illeg_spr_latch_scout
  port [:ex4_illeg_spr_latch, :dout] => :ex4_illeg_spr_q

  instance :ex4_priv_spr_latch, TriRegk23
  port :vdd => [:ex4_priv_spr_latch, :vd]
  port :gnd => [:ex4_priv_spr_latch, :gd]
  port :clk => [:ex4_priv_spr_latch, :clk]
  port :rst => [:ex4_priv_spr_latch, :rst]
  port :ex4_priv_spr_latch_act => [:ex4_priv_spr_latch, :act]
  port :func_nsl_force => [:ex4_priv_spr_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex4_priv_spr_latch, :thold_b]
  port :d_mode_dc => [:ex4_priv_spr_latch, :d_mode]
  port :sg_0 => [:ex4_priv_spr_latch, :sg]
  port :delay_lclkr_dc => [:ex4_priv_spr_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_priv_spr_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_priv_spr_latch, :mpw2_b]
  port :ex4_priv_spr_latch_scin => [:ex4_priv_spr_latch, :scin]
  port :ex3_priv_spr_q => [:ex4_priv_spr_latch, :din]
  port [:ex4_priv_spr_latch, :scout] => :ex4_priv_spr_latch_scout
  port [:ex4_priv_spr_latch, :dout] => :ex4_priv_spr_q

  instance :ex4_np1_flush_latch, TriRegk23
  port :vdd => [:ex4_np1_flush_latch, :vd]
  port :gnd => [:ex4_np1_flush_latch, :gd]
  port :clk => [:ex4_np1_flush_latch, :clk]
  port :rst => [:ex4_np1_flush_latch, :rst]
  port :ex4_np1_flush_latch_act => [:ex4_np1_flush_latch, :act]
  port :func_nsl_force => [:ex4_np1_flush_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex4_np1_flush_latch, :thold_b]
  port :d_mode_dc => [:ex4_np1_flush_latch, :d_mode]
  port :sg_0 => [:ex4_np1_flush_latch, :sg]
  port :delay_lclkr_dc => [:ex4_np1_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_np1_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_np1_flush_latch, :mpw2_b]
  port :ex4_np1_flush_latch_scin => [:ex4_np1_flush_latch, :scin]
  port :ex4_np1_flush_d => [:ex4_np1_flush_latch, :din]
  port [:ex4_np1_flush_latch, :scout] => :ex4_np1_flush_latch_scout
  port [:ex4_np1_flush_latch, :dout] => :ex4_np1_flush_q

  instance :ex5_sprg_ce_latch, TriRlmregP29
  port :vdd => [:ex5_sprg_ce_latch, :vd]
  port :gnd => [:ex5_sprg_ce_latch, :gd]
  port :clk => [:ex5_sprg_ce_latch, :clk]
  port :rst => [:ex5_sprg_ce_latch, :rst]
  port :ex5_sprg_ce_latch_act => [:ex5_sprg_ce_latch, :act]
  port :func_sl_force => [:ex5_sprg_ce_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_sprg_ce_latch, :thold_b]
  port :d_mode_dc => [:ex5_sprg_ce_latch, :d_mode]
  port :sg_0 => [:ex5_sprg_ce_latch, :sg]
  port :delay_lclkr_dc => [:ex5_sprg_ce_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_sprg_ce_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_sprg_ce_latch, :mpw2_b]
  port :ex5_sprg_ce_latch_scin => [:ex5_sprg_ce_latch, :scin]
  port :ex4_sprg_ce => [:ex5_sprg_ce_latch, :din]
  port [:ex5_sprg_ce_latch, :scout] => :ex5_sprg_ce_latch_scout
  port [:ex5_sprg_ce_latch, :dout] => :ex5_sprg_ce_q

  instance :ex4_sprg_ue_latch, TriRegk23
  port :vdd => [:ex4_sprg_ue_latch, :vd]
  port :gnd => [:ex4_sprg_ue_latch, :gd]
  port :clk => [:ex4_sprg_ue_latch, :clk]
  port :rst => [:ex4_sprg_ue_latch, :rst]
  port :ex4_sprg_ue_latch_act => [:ex4_sprg_ue_latch, :act]
  port :func_nsl_force => [:ex4_sprg_ue_latch, :force_t]
  port :func_nsl_thold_0_b => [:ex4_sprg_ue_latch, :thold_b]
  port :d_mode_dc => [:ex4_sprg_ue_latch, :d_mode]
  port :sg_0 => [:ex4_sprg_ue_latch, :sg]
  port :delay_lclkr_dc => [:ex4_sprg_ue_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_sprg_ue_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_sprg_ue_latch, :mpw2_b]
  port :ex4_sprg_ue_latch_scin => [:ex4_sprg_ue_latch, :scin]
  port :ex4_sprg_ue_d => [:ex4_sprg_ue_latch, :din]
  port [:ex4_sprg_ue_latch, :scout] => :ex4_sprg_ue_latch_scout
  port [:ex4_sprg_ue_latch, :dout] => :ex4_sprg_ue_q

  instance :ex5_sprg_ue_latch, TriRlmregP29
  port :vdd => [:ex5_sprg_ue_latch, :vd]
  port :gnd => [:ex5_sprg_ue_latch, :gd]
  port :clk => [:ex5_sprg_ue_latch, :clk]
  port :rst => [:ex5_sprg_ue_latch, :rst]
  port :ex5_sprg_ue_latch_act => [:ex5_sprg_ue_latch, :act]
  port :func_sl_force => [:ex5_sprg_ue_latch, :force_t]
  port :func_sl_thold_0_b => [:ex5_sprg_ue_latch, :thold_b]
  port :d_mode_dc => [:ex5_sprg_ue_latch, :d_mode]
  port :sg_0 => [:ex5_sprg_ue_latch, :sg]
  port :delay_lclkr_dc => [:ex5_sprg_ue_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex5_sprg_ue_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex5_sprg_ue_latch, :mpw2_b]
  port :ex5_sprg_ue_latch_scin => [:ex5_sprg_ue_latch, :scin]
  port :ex4_sprg_ue => [:ex5_sprg_ue_latch, :din]
  port [:ex5_sprg_ue_latch, :scout] => :ex5_sprg_ue_latch_scout
  port [:ex5_sprg_ue_latch, :dout] => :ex5_sprg_ue_q

  instance :cpl_dbell_taken_latch, TriRlmregP29
  port :vdd => [:cpl_dbell_taken_latch, :vd]
  port :gnd => [:cpl_dbell_taken_latch, :gd]
  port :clk => [:cpl_dbell_taken_latch, :clk]
  port :rst => [:cpl_dbell_taken_latch, :rst]
  port :cpl_dbell_taken_latch_act => [:cpl_dbell_taken_latch, :act]
  port :func_sl_force => [:cpl_dbell_taken_latch, :force_t]
  port :func_sl_thold_0_b => [:cpl_dbell_taken_latch, :thold_b]
  port :d_mode_dc => [:cpl_dbell_taken_latch, :d_mode]
  port :sg_0 => [:cpl_dbell_taken_latch, :sg]
  port :delay_lclkr_dc => [:cpl_dbell_taken_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cpl_dbell_taken_latch, :mpw1_b]
  port :mpw2_dc_b => [:cpl_dbell_taken_latch, :mpw2_b]
  port :cpl_dbell_taken_latch_scin => [:cpl_dbell_taken_latch, :scin]
  port :iu_xu_dbell_taken => [:cpl_dbell_taken_latch, :din]
  port [:cpl_dbell_taken_latch, :scout] => :cpl_dbell_taken_latch_scout
  port [:cpl_dbell_taken_latch, :dout] => :cpl_dbell_taken_q

  instance :cpl_cdbell_taken_latch, TriRlmregP29
  port :vdd => [:cpl_cdbell_taken_latch, :vd]
  port :gnd => [:cpl_cdbell_taken_latch, :gd]
  port :clk => [:cpl_cdbell_taken_latch, :clk]
  port :rst => [:cpl_cdbell_taken_latch, :rst]
  port :cpl_cdbell_taken_latch_act => [:cpl_cdbell_taken_latch, :act]
  port :func_sl_force => [:cpl_cdbell_taken_latch, :force_t]
  port :func_sl_thold_0_b => [:cpl_cdbell_taken_latch, :thold_b]
  port :d_mode_dc => [:cpl_cdbell_taken_latch, :d_mode]
  port :sg_0 => [:cpl_cdbell_taken_latch, :sg]
  port :delay_lclkr_dc => [:cpl_cdbell_taken_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cpl_cdbell_taken_latch, :mpw1_b]
  port :mpw2_dc_b => [:cpl_cdbell_taken_latch, :mpw2_b]
  port :cpl_cdbell_taken_latch_scin => [:cpl_cdbell_taken_latch, :scin]
  port :iu_xu_cdbell_taken => [:cpl_cdbell_taken_latch, :din]
  port [:cpl_cdbell_taken_latch, :scout] => :cpl_cdbell_taken_latch_scout
  port [:cpl_cdbell_taken_latch, :dout] => :cpl_cdbell_taken_q

  instance :cpl_gdbell_taken_latch, TriRlmregP29
  port :vdd => [:cpl_gdbell_taken_latch, :vd]
  port :gnd => [:cpl_gdbell_taken_latch, :gd]
  port :clk => [:cpl_gdbell_taken_latch, :clk]
  port :rst => [:cpl_gdbell_taken_latch, :rst]
  port :cpl_gdbell_taken_latch_act => [:cpl_gdbell_taken_latch, :act]
  port :func_sl_force => [:cpl_gdbell_taken_latch, :force_t]
  port :func_sl_thold_0_b => [:cpl_gdbell_taken_latch, :thold_b]
  port :d_mode_dc => [:cpl_gdbell_taken_latch, :d_mode]
  port :sg_0 => [:cpl_gdbell_taken_latch, :sg]
  port :delay_lclkr_dc => [:cpl_gdbell_taken_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cpl_gdbell_taken_latch, :mpw1_b]
  port :mpw2_dc_b => [:cpl_gdbell_taken_latch, :mpw2_b]
  port :cpl_gdbell_taken_latch_scin => [:cpl_gdbell_taken_latch, :scin]
  port :iu_xu_gdbell_taken => [:cpl_gdbell_taken_latch, :din]
  port [:cpl_gdbell_taken_latch, :scout] => :cpl_gdbell_taken_latch_scout
  port [:cpl_gdbell_taken_latch, :dout] => :cpl_gdbell_taken_q

  instance :cpl_gcdbell_taken_latch, TriRlmregP29
  port :vdd => [:cpl_gcdbell_taken_latch, :vd]
  port :gnd => [:cpl_gcdbell_taken_latch, :gd]
  port :clk => [:cpl_gcdbell_taken_latch, :clk]
  port :rst => [:cpl_gcdbell_taken_latch, :rst]
  port :cpl_gcdbell_taken_latch_act => [:cpl_gcdbell_taken_latch, :act]
  port :func_sl_force => [:cpl_gcdbell_taken_latch, :force_t]
  port :func_sl_thold_0_b => [:cpl_gcdbell_taken_latch, :thold_b]
  port :d_mode_dc => [:cpl_gcdbell_taken_latch, :d_mode]
  port :sg_0 => [:cpl_gcdbell_taken_latch, :sg]
  port :delay_lclkr_dc => [:cpl_gcdbell_taken_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cpl_gcdbell_taken_latch, :mpw1_b]
  port :mpw2_dc_b => [:cpl_gcdbell_taken_latch, :mpw2_b]
  port :cpl_gcdbell_taken_latch_scin => [:cpl_gcdbell_taken_latch, :scin]
  port :iu_xu_gcdbell_taken => [:cpl_gcdbell_taken_latch, :din]
  port [:cpl_gcdbell_taken_latch, :scout] => :cpl_gcdbell_taken_latch_scout
  port [:cpl_gcdbell_taken_latch, :dout] => :cpl_gcdbell_taken_q

  instance :cpl_gmcdbell_taken_latch, TriRlmregP29
  port :vdd => [:cpl_gmcdbell_taken_latch, :vd]
  port :gnd => [:cpl_gmcdbell_taken_latch, :gd]
  port :clk => [:cpl_gmcdbell_taken_latch, :clk]
  port :rst => [:cpl_gmcdbell_taken_latch, :rst]
  port :cpl_gmcdbell_taken_latch_act => [:cpl_gmcdbell_taken_latch, :act]
  port :func_sl_force => [:cpl_gmcdbell_taken_latch, :force_t]
  port :func_sl_thold_0_b => [:cpl_gmcdbell_taken_latch, :thold_b]
  port :d_mode_dc => [:cpl_gmcdbell_taken_latch, :d_mode]
  port :sg_0 => [:cpl_gmcdbell_taken_latch, :sg]
  port :delay_lclkr_dc => [:cpl_gmcdbell_taken_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cpl_gmcdbell_taken_latch, :mpw1_b]
  port :mpw2_dc_b => [:cpl_gmcdbell_taken_latch, :mpw2_b]
  port :cpl_gmcdbell_taken_latch_scin => [:cpl_gmcdbell_taken_latch, :scin]
  port :iu_xu_gmcdbell_taken => [:cpl_gmcdbell_taken_latch, :din]
  port [:cpl_gmcdbell_taken_latch, :scout] => :cpl_gmcdbell_taken_latch_scout
  port [:cpl_gmcdbell_taken_latch, :dout] => :cpl_gmcdbell_taken_q

  instance :set_xucr0_cslc_latch, TriRlmlatchP
  port :vdd => [:set_xucr0_cslc_latch, :vd]
  port :gnd => [:set_xucr0_cslc_latch, :gd]
  port :clk => [:set_xucr0_cslc_latch, :clk]
  port :rst => [:set_xucr0_cslc_latch, :rst]
  port :set_xucr0_cslc_latch_act => [:set_xucr0_cslc_latch, :act]
  port :func_slp_sl_force => [:set_xucr0_cslc_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:set_xucr0_cslc_latch, :thold_b]
  port :d_mode_dc => [:set_xucr0_cslc_latch, :d_mode]
  port :sg_0 => [:set_xucr0_cslc_latch, :sg]
  port :delay_lclkr_dc => [:set_xucr0_cslc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:set_xucr0_cslc_latch, :mpw1_b]
  port :mpw2_dc_b => [:set_xucr0_cslc_latch, :mpw2_b]
  port :set_xucr0_cslc_latch_scin => [:set_xucr0_cslc_latch, :scin]
  port :set_xucr0_cslc_d => [:set_xucr0_cslc_latch, :din]
  port [:set_xucr0_cslc_latch, :scout] => :set_xucr0_cslc_latch_scout
  port [:set_xucr0_cslc_latch, :dout] => :set_xucr0_cslc_q

  instance :set_xucr0_cul_latch, TriRlmlatchP
  port :vdd => [:set_xucr0_cul_latch, :vd]
  port :gnd => [:set_xucr0_cul_latch, :gd]
  port :clk => [:set_xucr0_cul_latch, :clk]
  port :rst => [:set_xucr0_cul_latch, :rst]
  port :set_xucr0_cul_latch_act => [:set_xucr0_cul_latch, :act]
  port :func_slp_sl_force => [:set_xucr0_cul_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:set_xucr0_cul_latch, :thold_b]
  port :d_mode_dc => [:set_xucr0_cul_latch, :d_mode]
  port :sg_0 => [:set_xucr0_cul_latch, :sg]
  port :delay_lclkr_dc => [:set_xucr0_cul_latch, :delay_lclkr]
  port :mpw1_dc_b => [:set_xucr0_cul_latch, :mpw1_b]
  port :mpw2_dc_b => [:set_xucr0_cul_latch, :mpw2_b]
  port :set_xucr0_cul_latch_scin => [:set_xucr0_cul_latch, :scin]
  port :set_xucr0_cul_d => [:set_xucr0_cul_latch, :din]
  port [:set_xucr0_cul_latch, :scout] => :set_xucr0_cul_latch_scout
  port [:set_xucr0_cul_latch, :dout] => :set_xucr0_cul_q

  instance :set_xucr0_clo_latch, TriRlmlatchP
  port :vdd => [:set_xucr0_clo_latch, :vd]
  port :gnd => [:set_xucr0_clo_latch, :gd]
  port :clk => [:set_xucr0_clo_latch, :clk]
  port :rst => [:set_xucr0_clo_latch, :rst]
  port :set_xucr0_clo_latch_act => [:set_xucr0_clo_latch, :act]
  port :func_slp_sl_force => [:set_xucr0_clo_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:set_xucr0_clo_latch, :thold_b]
  port :d_mode_dc => [:set_xucr0_clo_latch, :d_mode]
  port :sg_0 => [:set_xucr0_clo_latch, :sg]
  port :delay_lclkr_dc => [:set_xucr0_clo_latch, :delay_lclkr]
  port :mpw1_dc_b => [:set_xucr0_clo_latch, :mpw1_b]
  port :mpw2_dc_b => [:set_xucr0_clo_latch, :mpw2_b]
  port :set_xucr0_clo_latch_scin => [:set_xucr0_clo_latch, :scin]
  port :set_xucr0_clo_d => [:set_xucr0_clo_latch, :din]
  port [:set_xucr0_clo_latch, :scout] => :set_xucr0_clo_latch_scout
  port [:set_xucr0_clo_latch, :dout] => :set_xucr0_clo_q

  instance :ex3_np1_flush_latch, TriRlmlatchP
  port :vdd => [:ex3_np1_flush_latch, :vd]
  port :gnd => [:ex3_np1_flush_latch, :gd]
  port :clk => [:ex3_np1_flush_latch, :clk]
  port :rst => [:ex3_np1_flush_latch, :rst]
  port :ex3_np1_flush_latch_act => [:ex3_np1_flush_latch, :act]
  port :func_sl_force => [:ex3_np1_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_np1_flush_latch, :thold_b]
  port :d_mode_dc => [:ex3_np1_flush_latch, :d_mode]
  port :sg_0 => [:ex3_np1_flush_latch, :sg]
  port :delay_lclkr_dc => [:ex3_np1_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_np1_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_np1_flush_latch, :mpw2_b]
  port :ex3_np1_flush_latch_scin => [:ex3_np1_flush_latch, :scin]
  port :ex3_np1_flush_d => [:ex3_np1_flush_latch, :din]
  port [:ex3_np1_flush_latch, :scout] => :ex3_np1_flush_latch_scout
  port [:ex3_np1_flush_latch, :dout] => :ex3_np1_flush_q

  instance :running_latch, TriRlmregP29
  port :vdd => [:running_latch, :vd]
  port :gnd => [:running_latch, :gd]
  port :clk => [:running_latch, :clk]
  port :rst => [:running_latch, :rst]
  port :running_latch_act => [:running_latch, :act]
  port :func_slp_sl_force => [:running_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:running_latch, :thold_b]
  port :d_mode_dc => [:running_latch, :d_mode]
  port :sg_0 => [:running_latch, :sg]
  port :delay_lclkr_dc => [:running_latch, :delay_lclkr]
  port :mpw1_dc_b => [:running_latch, :mpw1_b]
  port :mpw2_dc_b => [:running_latch, :mpw2_b]
  port :running_latch_scin => [:running_latch, :scin]
  port :running_d => [:running_latch, :din]
  port [:running_latch, :scout] => :running_latch_scout
  port [:running_latch, :dout] => :running_q

  instance :llpri_latch, TriRlmregP133
  port :vdd => [:llpri_latch, :vd]
  port :gnd => [:llpri_latch, :gd]
  port :clk => [:llpri_latch, :clk]
  port :rst => [:llpri_latch, :rst]
  port :llpri_inc => [:llpri_latch, :act]
  port :func_slp_sl_force => [:llpri_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:llpri_latch, :thold_b]
  port :d_mode_dc => [:llpri_latch, :d_mode]
  port :sg_0 => [:llpri_latch, :sg]
  port :delay_lclkr_dc => [:llpri_latch, :delay_lclkr]
  port :mpw1_dc_b => [:llpri_latch, :mpw1_b]
  port :mpw2_dc_b => [:llpri_latch, :mpw2_b]
  port :llpri_latch_scin => [:llpri_latch, :scin]
  port :llpri_d => [:llpri_latch, :din]
  port [:llpri_latch, :scout] => :llpri_latch_scout
  port [:llpri_latch, :dout] => :llpri_q

  instance :dec_dbg_dis_latch, TriRlmregP29
  port :vdd => [:dec_dbg_dis_latch, :vd]
  port :gnd => [:dec_dbg_dis_latch, :gd]
  port :clk => [:dec_dbg_dis_latch, :clk]
  port :rst => [:dec_dbg_dis_latch, :rst]
  port :dec_dbg_dis_latch_act => [:dec_dbg_dis_latch, :act]
  port :func_slp_sl_force => [:dec_dbg_dis_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:dec_dbg_dis_latch, :thold_b]
  port :d_mode_dc => [:dec_dbg_dis_latch, :d_mode]
  port :sg_0 => [:dec_dbg_dis_latch, :sg]
  port :delay_lclkr_dc => [:dec_dbg_dis_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dec_dbg_dis_latch, :mpw1_b]
  port :mpw2_dc_b => [:dec_dbg_dis_latch, :mpw2_b]
  port :dec_dbg_dis_latch_scin => [:dec_dbg_dis_latch, :scin]
  port :dec_dbg_dis_d => [:dec_dbg_dis_latch, :din]
  port [:dec_dbg_dis_latch, :scout] => :dec_dbg_dis_latch_scout
  port [:dec_dbg_dis_latch, :dout] => :dec_dbg_dis_q

  instance :tb_dbg_dis_latch, TriRlmlatchP
  port :vdd => [:tb_dbg_dis_latch, :vd]
  port :gnd => [:tb_dbg_dis_latch, :gd]
  port :clk => [:tb_dbg_dis_latch, :clk]
  port :rst => [:tb_dbg_dis_latch, :rst]
  port :tb_dbg_dis_latch_act => [:tb_dbg_dis_latch, :act]
  port :func_slp_sl_force => [:tb_dbg_dis_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:tb_dbg_dis_latch, :thold_b]
  port :d_mode_dc => [:tb_dbg_dis_latch, :d_mode]
  port :sg_0 => [:tb_dbg_dis_latch, :sg]
  port :delay_lclkr_dc => [:tb_dbg_dis_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tb_dbg_dis_latch, :mpw1_b]
  port :mpw2_dc_b => [:tb_dbg_dis_latch, :mpw2_b]
  port :tb_dbg_dis_latch_scin => [:tb_dbg_dis_latch, :scin]
  port :tb_dbg_dis_d => [:tb_dbg_dis_latch, :din]
  port [:tb_dbg_dis_latch, :scout] => :tb_dbg_dis_latch_scout
  port [:tb_dbg_dis_latch, :dout] => :tb_dbg_dis_q

  instance :tb_act_latch, TriRlmlatchP
  port :vdd => [:tb_act_latch, :vd]
  port :gnd => [:tb_act_latch, :gd]
  port :clk => [:tb_act_latch, :clk]
  port :rst => [:tb_act_latch, :rst]
  port :tb_act_latch_act => [:tb_act_latch, :act]
  port :func_slp_sl_force => [:tb_act_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:tb_act_latch, :thold_b]
  port :d_mode_dc => [:tb_act_latch, :d_mode]
  port :sg_0 => [:tb_act_latch, :sg]
  port :delay_lclkr_dc => [:tb_act_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tb_act_latch, :mpw1_b]
  port :mpw2_dc_b => [:tb_act_latch, :mpw2_b]
  port :tb_act_latch_scin => [:tb_act_latch, :scin]
  port :tb_act_d => [:tb_act_latch, :din]
  port [:tb_act_latch, :scout] => :tb_act_latch_scout
  port [:tb_act_latch, :dout] => :tb_act_q

  instance :ext_dbg_dis_latch, TriRlmregP29
  port :vdd => [:ext_dbg_dis_latch, :vd]
  port :gnd => [:ext_dbg_dis_latch, :gd]
  port :clk => [:ext_dbg_dis_latch, :clk]
  port :rst => [:ext_dbg_dis_latch, :rst]
  port :ext_dbg_dis_latch_act => [:ext_dbg_dis_latch, :act]
  port :func_slp_sl_force => [:ext_dbg_dis_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:ext_dbg_dis_latch, :thold_b]
  port :d_mode_dc => [:ext_dbg_dis_latch, :d_mode]
  port :sg_0 => [:ext_dbg_dis_latch, :sg]
  port :delay_lclkr_dc => [:ext_dbg_dis_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ext_dbg_dis_latch, :mpw1_b]
  port :mpw2_dc_b => [:ext_dbg_dis_latch, :mpw2_b]
  port :ext_dbg_dis_latch_scin => [:ext_dbg_dis_latch, :scin]
  port :ext_dbg_dis_d => [:ext_dbg_dis_latch, :din]
  port [:ext_dbg_dis_latch, :scout] => :ext_dbg_dis_latch_scout
  port [:ext_dbg_dis_latch, :dout] => :ext_dbg_dis_q

  instance :msrovride_enab_latch, TriRlmlatchP
  port :vdd => [:msrovride_enab_latch, :vd]
  port :gnd => [:msrovride_enab_latch, :gd]
  port :clk => [:msrovride_enab_latch, :clk]
  port :rst => [:msrovride_enab_latch, :rst]
  port :msrovride_enab_latch_act => [:msrovride_enab_latch, :act]
  port :func_slp_sl_force => [:msrovride_enab_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:msrovride_enab_latch, :thold_b]
  port :d_mode_dc => [:msrovride_enab_latch, :d_mode]
  port :sg_0 => [:msrovride_enab_latch, :sg]
  port :delay_lclkr_dc => [:msrovride_enab_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msrovride_enab_latch, :mpw1_b]
  port :mpw2_dc_b => [:msrovride_enab_latch, :mpw2_b]
  port :msrovride_enab_latch_scin => [:msrovride_enab_latch, :scin]
  port :pc_xu_msrovride_enab => [:msrovride_enab_latch, :din]
  port [:msrovride_enab_latch, :scout] => :msrovride_enab_latch_scout
  port [:msrovride_enab_latch, :dout] => :msrovride_enab_q

  instance :waitimpl_val_latch, TriRlmregP29
  port :vdd => [:waitimpl_val_latch, :vd]
  port :gnd => [:waitimpl_val_latch, :gd]
  port :clk => [:waitimpl_val_latch, :clk]
  port :rst => [:waitimpl_val_latch, :rst]
  port :waitimpl_val_latch_act => [:waitimpl_val_latch, :act]
  port :func_slp_sl_force => [:waitimpl_val_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:waitimpl_val_latch, :thold_b]
  port :d_mode_dc => [:waitimpl_val_latch, :d_mode]
  port :sg_0 => [:waitimpl_val_latch, :sg]
  port :delay_lclkr_dc => [:waitimpl_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:waitimpl_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:waitimpl_val_latch, :mpw2_b]
  port :waitimpl_val_latch_scin => [:waitimpl_val_latch, :scin]
  port :waitimpl_val_d => [:waitimpl_val_latch, :din]
  port [:waitimpl_val_latch, :scout] => :waitimpl_val_latch_scout
  port [:waitimpl_val_latch, :dout] => :waitimpl_val_q

  instance :waitrsv_val_latch, TriRlmregP29
  port :vdd => [:waitrsv_val_latch, :vd]
  port :gnd => [:waitrsv_val_latch, :gd]
  port :clk => [:waitrsv_val_latch, :clk]
  port :rst => [:waitrsv_val_latch, :rst]
  port :waitrsv_val_latch_act => [:waitrsv_val_latch, :act]
  port :func_slp_sl_force => [:waitrsv_val_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:waitrsv_val_latch, :thold_b]
  port :d_mode_dc => [:waitrsv_val_latch, :d_mode]
  port :sg_0 => [:waitrsv_val_latch, :sg]
  port :delay_lclkr_dc => [:waitrsv_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:waitrsv_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:waitrsv_val_latch, :mpw2_b]
  port :waitrsv_val_latch_scin => [:waitrsv_val_latch, :scin]
  port :waitrsv_val_d => [:waitrsv_val_latch, :din]
  port [:waitrsv_val_latch, :scout] => :waitrsv_val_latch_scout
  port [:waitrsv_val_latch, :dout] => :waitrsv_val_q

  instance :an_ac_reservation_vld_latch, TriRlmregP29
  port :vdd => [:an_ac_reservation_vld_latch, :vd]
  port :gnd => [:an_ac_reservation_vld_latch, :gd]
  port :clk => [:an_ac_reservation_vld_latch, :clk]
  port :rst => [:an_ac_reservation_vld_latch, :rst]
  port :an_ac_reservation_vld_latch_act => [:an_ac_reservation_vld_latch, :act]
  port :func_slp_sl_force => [:an_ac_reservation_vld_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_reservation_vld_latch, :thold_b]
  port :d_mode_dc => [:an_ac_reservation_vld_latch, :d_mode]
  port :sg_0 => [:an_ac_reservation_vld_latch, :sg]
  port :delay_lclkr_dc => [:an_ac_reservation_vld_latch, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_reservation_vld_latch, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_reservation_vld_latch, :mpw2_b]
  port :an_ac_reservation_vld_latch_scin => [:an_ac_reservation_vld_latch, :scin]
  port :an_ac_reservation_vld => [:an_ac_reservation_vld_latch, :din]
  port [:an_ac_reservation_vld_latch, :scout] => :an_ac_reservation_vld_latch_scout
  port [:an_ac_reservation_vld_latch, :dout] => :an_ac_reservation_vld_q

  instance :an_ac_sleep_en_latch, TriRlmregP29
  port :vdd => [:an_ac_sleep_en_latch, :vd]
  port :gnd => [:an_ac_sleep_en_latch, :gd]
  port :clk => [:an_ac_sleep_en_latch, :clk]
  port :rst => [:an_ac_sleep_en_latch, :rst]
  port :an_ac_sleep_en_latch_act => [:an_ac_sleep_en_latch, :act]
  port :func_slp_sl_force => [:an_ac_sleep_en_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_sleep_en_latch, :thold_b]
  port :d_mode_dc => [:an_ac_sleep_en_latch, :d_mode]
  port :sg_0 => [:an_ac_sleep_en_latch, :sg]
  port :delay_lclkr_dc => [:an_ac_sleep_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_sleep_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_sleep_en_latch, :mpw2_b]
  port :an_ac_sleep_en_latch_scin => [:an_ac_sleep_en_latch, :scin]
  port :an_ac_sleep_en => [:an_ac_sleep_en_latch, :din]
  port [:an_ac_sleep_en_latch, :scout] => :an_ac_sleep_en_latch_scout
  port [:an_ac_sleep_en_latch, :dout] => :an_ac_sleep_en_q

  instance :an_ac_coreid_latch, TriRlmregP175
  port :vdd => [:an_ac_coreid_latch, :vd]
  port :gnd => [:an_ac_coreid_latch, :gd]
  port :clk => [:an_ac_coreid_latch, :clk]
  port :rst => [:an_ac_coreid_latch, :rst]
  port :an_ac_coreid_latch_act => [:an_ac_coreid_latch, :act]
  port :func_slp_sl_force => [:an_ac_coreid_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:an_ac_coreid_latch, :thold_b]
  port :d_mode_dc => [:an_ac_coreid_latch, :d_mode]
  port :sg_0 => [:an_ac_coreid_latch, :sg]
  port :delay_lclkr_dc => [:an_ac_coreid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:an_ac_coreid_latch, :mpw1_b]
  port :mpw2_dc_b => [:an_ac_coreid_latch, :mpw2_b]
  port :an_ac_coreid_latch_scin => [:an_ac_coreid_latch, :scin]
  port :an_ac_coreid => [:an_ac_coreid_latch, :din]
  port [:an_ac_coreid_latch, :scout] => :an_ac_coreid_latch_scout
  port [:an_ac_coreid_latch, :dout] => :an_ac_coreid_q

  instance :tb_update_enable_latch, TriRlmlatchP
  port :vdd => [:tb_update_enable_latch, :vd]
  port :gnd => [:tb_update_enable_latch, :gd]
  port :clk => [:tb_update_enable_latch, :clk]
  port :rst => [:tb_update_enable_latch, :rst]
  port :tb_update_enable_latch_act => [:tb_update_enable_latch, :act]
  port :func_slp_sl_force => [:tb_update_enable_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:tb_update_enable_latch, :thold_b]
  port :d_mode_dc => [:tb_update_enable_latch, :d_mode]
  port :sg_0 => [:tb_update_enable_latch, :sg]
  port :delay_lclkr_dc => [:tb_update_enable_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tb_update_enable_latch, :mpw1_b]
  port :mpw2_dc_b => [:tb_update_enable_latch, :mpw2_b]
  port :tb_update_enable_latch_scin => [:tb_update_enable_latch, :scin]
  port :an_ac_tb_update_enable => [:tb_update_enable_latch, :din]
  port [:tb_update_enable_latch, :scout] => :tb_update_enable_latch_scout
  port [:tb_update_enable_latch, :dout] => :tb_update_enable_q

  instance :tb_update_pulse_latch, TriRlmlatchP
  port :vdd => [:tb_update_pulse_latch, :vd]
  port :gnd => [:tb_update_pulse_latch, :gd]
  port :clk => [:tb_update_pulse_latch, :clk]
  port :rst => [:tb_update_pulse_latch, :rst]
  port :tb_update_pulse_latch_act => [:tb_update_pulse_latch, :act]
  port :func_slp_sl_force => [:tb_update_pulse_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:tb_update_pulse_latch, :thold_b]
  port :d_mode_dc => [:tb_update_pulse_latch, :d_mode]
  port :sg_0 => [:tb_update_pulse_latch, :sg]
  port :delay_lclkr_dc => [:tb_update_pulse_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tb_update_pulse_latch, :mpw1_b]
  port :mpw2_dc_b => [:tb_update_pulse_latch, :mpw2_b]
  port :tb_update_pulse_latch_scin => [:tb_update_pulse_latch, :scin]
  port :an_ac_tb_update_pulse => [:tb_update_pulse_latch, :din]
  port [:tb_update_pulse_latch, :scout] => :tb_update_pulse_latch_scout
  port [:tb_update_pulse_latch, :dout] => :tb_update_pulse_q

  instance :tb_update_pulse_1_latch, TriRlmlatchP
  port :vdd => [:tb_update_pulse_1_latch, :vd]
  port :gnd => [:tb_update_pulse_1_latch, :gd]
  port :clk => [:tb_update_pulse_1_latch, :clk]
  port :rst => [:tb_update_pulse_1_latch, :rst]
  port :tb_update_pulse_1_latch_act => [:tb_update_pulse_1_latch, :act]
  port :func_slp_sl_force => [:tb_update_pulse_1_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:tb_update_pulse_1_latch, :thold_b]
  port :d_mode_dc => [:tb_update_pulse_1_latch, :d_mode]
  port :sg_0 => [:tb_update_pulse_1_latch, :sg]
  port :delay_lclkr_dc => [:tb_update_pulse_1_latch, :delay_lclkr]
  port :mpw1_dc_b => [:tb_update_pulse_1_latch, :mpw1_b]
  port :mpw2_dc_b => [:tb_update_pulse_1_latch, :mpw2_b]
  port :tb_update_pulse_1_latch_scin => [:tb_update_pulse_1_latch, :scin]
  port :tb_update_pulse_q => [:tb_update_pulse_1_latch, :din]
  port [:tb_update_pulse_1_latch, :scout] => :tb_update_pulse_1_latch_scout
  port [:tb_update_pulse_1_latch, :dout] => :tb_update_pulse_1_q

  instance :pc_xu_reset_wd_complete_latch, TriRlmlatchP
  port :vdd => [:pc_xu_reset_wd_complete_latch, :vd]
  port :gnd => [:pc_xu_reset_wd_complete_latch, :gd]
  port :clk => [:pc_xu_reset_wd_complete_latch, :clk]
  port :rst => [:pc_xu_reset_wd_complete_latch, :rst]
  port :pc_xu_reset_wd_complete_latch_act => [:pc_xu_reset_wd_complete_latch, :act]
  port :func_slp_sl_force => [:pc_xu_reset_wd_complete_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_xu_reset_wd_complete_latch, :thold_b]
  port :d_mode_dc => [:pc_xu_reset_wd_complete_latch, :d_mode]
  port :sg_0 => [:pc_xu_reset_wd_complete_latch, :sg]
  port :delay_lclkr_dc => [:pc_xu_reset_wd_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pc_xu_reset_wd_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:pc_xu_reset_wd_complete_latch, :mpw2_b]
  port :pc_xu_reset_wd_complete_latch_scin => [:pc_xu_reset_wd_complete_latch, :scin]
  port :pc_xu_reset_wd_complete => [:pc_xu_reset_wd_complete_latch, :din]
  port [:pc_xu_reset_wd_complete_latch, :scout] => :pc_xu_reset_wd_complete_latch_scout
  port [:pc_xu_reset_wd_complete_latch, :dout] => :pc_xu_reset_wd_complete_q

  instance :pc_xu_reset_3_complete_latch, TriRlmlatchP
  port :vdd => [:pc_xu_reset_3_complete_latch, :vd]
  port :gnd => [:pc_xu_reset_3_complete_latch, :gd]
  port :clk => [:pc_xu_reset_3_complete_latch, :clk]
  port :rst => [:pc_xu_reset_3_complete_latch, :rst]
  port :pc_xu_reset_3_complete_latch_act => [:pc_xu_reset_3_complete_latch, :act]
  port :func_slp_sl_force => [:pc_xu_reset_3_complete_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_xu_reset_3_complete_latch, :thold_b]
  port :d_mode_dc => [:pc_xu_reset_3_complete_latch, :d_mode]
  port :sg_0 => [:pc_xu_reset_3_complete_latch, :sg]
  port :delay_lclkr_dc => [:pc_xu_reset_3_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pc_xu_reset_3_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:pc_xu_reset_3_complete_latch, :mpw2_b]
  port :pc_xu_reset_3_complete_latch_scin => [:pc_xu_reset_3_complete_latch, :scin]
  port :pc_xu_reset_3_complete => [:pc_xu_reset_3_complete_latch, :din]
  port [:pc_xu_reset_3_complete_latch, :scout] => :pc_xu_reset_3_complete_latch_scout
  port [:pc_xu_reset_3_complete_latch, :dout] => :pc_xu_reset_3_complete_q

  instance :pc_xu_reset_2_complete_latch, TriRlmlatchP
  port :vdd => [:pc_xu_reset_2_complete_latch, :vd]
  port :gnd => [:pc_xu_reset_2_complete_latch, :gd]
  port :clk => [:pc_xu_reset_2_complete_latch, :clk]
  port :rst => [:pc_xu_reset_2_complete_latch, :rst]
  port :pc_xu_reset_2_complete_latch_act => [:pc_xu_reset_2_complete_latch, :act]
  port :func_slp_sl_force => [:pc_xu_reset_2_complete_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_xu_reset_2_complete_latch, :thold_b]
  port :d_mode_dc => [:pc_xu_reset_2_complete_latch, :d_mode]
  port :sg_0 => [:pc_xu_reset_2_complete_latch, :sg]
  port :delay_lclkr_dc => [:pc_xu_reset_2_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pc_xu_reset_2_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:pc_xu_reset_2_complete_latch, :mpw2_b]
  port :pc_xu_reset_2_complete_latch_scin => [:pc_xu_reset_2_complete_latch, :scin]
  port :pc_xu_reset_2_complete => [:pc_xu_reset_2_complete_latch, :din]
  port [:pc_xu_reset_2_complete_latch, :scout] => :pc_xu_reset_2_complete_latch_scout
  port [:pc_xu_reset_2_complete_latch, :dout] => :pc_xu_reset_2_complete_q

  instance :pc_xu_reset_1_complete_latch, TriRlmlatchP
  port :vdd => [:pc_xu_reset_1_complete_latch, :vd]
  port :gnd => [:pc_xu_reset_1_complete_latch, :gd]
  port :clk => [:pc_xu_reset_1_complete_latch, :clk]
  port :rst => [:pc_xu_reset_1_complete_latch, :rst]
  port :pc_xu_reset_1_complete_latch_act => [:pc_xu_reset_1_complete_latch, :act]
  port :func_slp_sl_force => [:pc_xu_reset_1_complete_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_xu_reset_1_complete_latch, :thold_b]
  port :d_mode_dc => [:pc_xu_reset_1_complete_latch, :d_mode]
  port :sg_0 => [:pc_xu_reset_1_complete_latch, :sg]
  port :delay_lclkr_dc => [:pc_xu_reset_1_complete_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pc_xu_reset_1_complete_latch, :mpw1_b]
  port :mpw2_dc_b => [:pc_xu_reset_1_complete_latch, :mpw2_b]
  port :pc_xu_reset_1_complete_latch_scin => [:pc_xu_reset_1_complete_latch, :scin]
  port :pc_xu_reset_1_complete => [:pc_xu_reset_1_complete_latch, :din]
  port [:pc_xu_reset_1_complete_latch, :scout] => :pc_xu_reset_1_complete_latch_scout
  port [:pc_xu_reset_1_complete_latch, :dout] => :pc_xu_reset_1_complete_q

  instance :lq_xu_dbell_val_latch, TriRlmlatchP
  port :vdd => [:lq_xu_dbell_val_latch, :vd]
  port :gnd => [:lq_xu_dbell_val_latch, :gd]
  port :clk => [:lq_xu_dbell_val_latch, :clk]
  port :rst => [:lq_xu_dbell_val_latch, :rst]
  port :lq_xu_dbell_val_latch_act => [:lq_xu_dbell_val_latch, :act]
  port :func_slp_sl_force => [:lq_xu_dbell_val_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:lq_xu_dbell_val_latch, :thold_b]
  port :d_mode_dc => [:lq_xu_dbell_val_latch, :d_mode]
  port :sg_0 => [:lq_xu_dbell_val_latch, :sg]
  port :delay_lclkr_dc => [:lq_xu_dbell_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_xu_dbell_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_xu_dbell_val_latch, :mpw2_b]
  port :lq_xu_dbell_val_latch_scin => [:lq_xu_dbell_val_latch, :scin]
  port :lq_xu_dbell_val => [:lq_xu_dbell_val_latch, :din]
  port [:lq_xu_dbell_val_latch, :scout] => :lq_xu_dbell_val_latch_scout
  port [:lq_xu_dbell_val_latch, :dout] => :lq_xu_dbell_val_q

  instance :lq_xu_dbell_type_latch, TriRlmregP19
  port :vdd => [:lq_xu_dbell_type_latch, :vd]
  port :gnd => [:lq_xu_dbell_type_latch, :gd]
  port :clk => [:lq_xu_dbell_type_latch, :clk]
  port :rst => [:lq_xu_dbell_type_latch, :rst]
  port :lq_xu_dbell_type_latch_act => [:lq_xu_dbell_type_latch, :act]
  port :func_slp_sl_force => [:lq_xu_dbell_type_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:lq_xu_dbell_type_latch, :thold_b]
  port :d_mode_dc => [:lq_xu_dbell_type_latch, :d_mode]
  port :sg_0 => [:lq_xu_dbell_type_latch, :sg]
  port :delay_lclkr_dc => [:lq_xu_dbell_type_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_xu_dbell_type_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_xu_dbell_type_latch, :mpw2_b]
  port :lq_xu_dbell_type_latch_scin => [:lq_xu_dbell_type_latch, :scin]
  port :lq_xu_dbell_type => [:lq_xu_dbell_type_latch, :din]
  port [:lq_xu_dbell_type_latch, :scout] => :lq_xu_dbell_type_latch_scout
  port [:lq_xu_dbell_type_latch, :dout] => :lq_xu_dbell_type_q

  instance :lq_xu_dbell_brdcast_latch, TriRlmlatchP
  port :vdd => [:lq_xu_dbell_brdcast_latch, :vd]
  port :gnd => [:lq_xu_dbell_brdcast_latch, :gd]
  port :clk => [:lq_xu_dbell_brdcast_latch, :clk]
  port :rst => [:lq_xu_dbell_brdcast_latch, :rst]
  port :lq_xu_dbell_brdcast_latch_act => [:lq_xu_dbell_brdcast_latch, :act]
  port :func_slp_sl_force => [:lq_xu_dbell_brdcast_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:lq_xu_dbell_brdcast_latch, :thold_b]
  port :d_mode_dc => [:lq_xu_dbell_brdcast_latch, :d_mode]
  port :sg_0 => [:lq_xu_dbell_brdcast_latch, :sg]
  port :delay_lclkr_dc => [:lq_xu_dbell_brdcast_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_xu_dbell_brdcast_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_xu_dbell_brdcast_latch, :mpw2_b]
  port :lq_xu_dbell_brdcast_latch_scin => [:lq_xu_dbell_brdcast_latch, :scin]
  port :lq_xu_dbell_brdcast => [:lq_xu_dbell_brdcast_latch, :din]
  port [:lq_xu_dbell_brdcast_latch, :scout] => :lq_xu_dbell_brdcast_latch_scout
  port [:lq_xu_dbell_brdcast_latch, :dout] => :lq_xu_dbell_brdcast_q

  instance :lq_xu_dbell_lpid_match_latch, TriRlmlatchP
  port :vdd => [:lq_xu_dbell_lpid_match_latch, :vd]
  port :gnd => [:lq_xu_dbell_lpid_match_latch, :gd]
  port :clk => [:lq_xu_dbell_lpid_match_latch, :clk]
  port :rst => [:lq_xu_dbell_lpid_match_latch, :rst]
  port :lq_xu_dbell_lpid_match_latch_act => [:lq_xu_dbell_lpid_match_latch, :act]
  port :func_slp_sl_force => [:lq_xu_dbell_lpid_match_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:lq_xu_dbell_lpid_match_latch, :thold_b]
  port :d_mode_dc => [:lq_xu_dbell_lpid_match_latch, :d_mode]
  port :sg_0 => [:lq_xu_dbell_lpid_match_latch, :sg]
  port :delay_lclkr_dc => [:lq_xu_dbell_lpid_match_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_xu_dbell_lpid_match_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_xu_dbell_lpid_match_latch, :mpw2_b]
  port :lq_xu_dbell_lpid_match_latch_scin => [:lq_xu_dbell_lpid_match_latch, :scin]
  port :lq_xu_dbell_lpid_match => [:lq_xu_dbell_lpid_match_latch, :din]
  port [:lq_xu_dbell_lpid_match_latch, :scout] => :lq_xu_dbell_lpid_match_latch_scout
  port [:lq_xu_dbell_lpid_match_latch, :dout] => :lq_xu_dbell_lpid_match_q

  instance :lq_xu_dbell_pirtag_latch, TriRlmregP176
  port :vdd => [:lq_xu_dbell_pirtag_latch, :vd]
  port :gnd => [:lq_xu_dbell_pirtag_latch, :gd]
  port :clk => [:lq_xu_dbell_pirtag_latch, :clk]
  port :rst => [:lq_xu_dbell_pirtag_latch, :rst]
  port :lq_xu_dbell_pirtag_latch_act => [:lq_xu_dbell_pirtag_latch, :act]
  port :func_slp_sl_force => [:lq_xu_dbell_pirtag_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:lq_xu_dbell_pirtag_latch, :thold_b]
  port :d_mode_dc => [:lq_xu_dbell_pirtag_latch, :d_mode]
  port :sg_0 => [:lq_xu_dbell_pirtag_latch, :sg]
  port :delay_lclkr_dc => [:lq_xu_dbell_pirtag_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lq_xu_dbell_pirtag_latch, :mpw1_b]
  port :mpw2_dc_b => [:lq_xu_dbell_pirtag_latch, :mpw2_b]
  port :lq_xu_dbell_pirtag_latch_scin => [:lq_xu_dbell_pirtag_latch, :scin]
  port :lq_xu_dbell_pirtag => [:lq_xu_dbell_pirtag_latch, :din]
  port [:lq_xu_dbell_pirtag_latch, :scout] => :lq_xu_dbell_pirtag_latch_scout
  port [:lq_xu_dbell_pirtag_latch, :dout] => :lq_xu_dbell_pirtag_q

  instance :dbell_present_latch, TriRlmregP29
  port :vdd => [:dbell_present_latch, :vd]
  port :gnd => [:dbell_present_latch, :gd]
  port :clk => [:dbell_present_latch, :clk]
  port :rst => [:dbell_present_latch, :rst]
  port :dbell_present_latch_act => [:dbell_present_latch, :act]
  port :func_slp_sl_force => [:dbell_present_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:dbell_present_latch, :thold_b]
  port :d_mode_dc => [:dbell_present_latch, :d_mode]
  port :sg_0 => [:dbell_present_latch, :sg]
  port :delay_lclkr_dc => [:dbell_present_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbell_present_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbell_present_latch, :mpw2_b]
  port :dbell_present_latch_scin => [:dbell_present_latch, :scin]
  port :dbell_present_d => [:dbell_present_latch, :din]
  port [:dbell_present_latch, :scout] => :dbell_present_latch_scout
  port [:dbell_present_latch, :dout] => :dbell_present_q

  instance :cdbell_present_latch, TriRlmregP29
  port :vdd => [:cdbell_present_latch, :vd]
  port :gnd => [:cdbell_present_latch, :gd]
  port :clk => [:cdbell_present_latch, :clk]
  port :rst => [:cdbell_present_latch, :rst]
  port :cdbell_present_latch_act => [:cdbell_present_latch, :act]
  port :func_slp_sl_force => [:cdbell_present_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:cdbell_present_latch, :thold_b]
  port :d_mode_dc => [:cdbell_present_latch, :d_mode]
  port :sg_0 => [:cdbell_present_latch, :sg]
  port :delay_lclkr_dc => [:cdbell_present_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cdbell_present_latch, :mpw1_b]
  port :mpw2_dc_b => [:cdbell_present_latch, :mpw2_b]
  port :cdbell_present_latch_scin => [:cdbell_present_latch, :scin]
  port :cdbell_present_d => [:cdbell_present_latch, :din]
  port [:cdbell_present_latch, :scout] => :cdbell_present_latch_scout
  port [:cdbell_present_latch, :dout] => :cdbell_present_q

  instance :gdbell_present_latch, TriRlmregP29
  port :vdd => [:gdbell_present_latch, :vd]
  port :gnd => [:gdbell_present_latch, :gd]
  port :clk => [:gdbell_present_latch, :clk]
  port :rst => [:gdbell_present_latch, :rst]
  port :gdbell_present_latch_act => [:gdbell_present_latch, :act]
  port :func_slp_sl_force => [:gdbell_present_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gdbell_present_latch, :thold_b]
  port :d_mode_dc => [:gdbell_present_latch, :d_mode]
  port :sg_0 => [:gdbell_present_latch, :sg]
  port :delay_lclkr_dc => [:gdbell_present_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gdbell_present_latch, :mpw1_b]
  port :mpw2_dc_b => [:gdbell_present_latch, :mpw2_b]
  port :gdbell_present_latch_scin => [:gdbell_present_latch, :scin]
  port :gdbell_present_d => [:gdbell_present_latch, :din]
  port [:gdbell_present_latch, :scout] => :gdbell_present_latch_scout
  port [:gdbell_present_latch, :dout] => :gdbell_present_q

  instance :gcdbell_present_latch, TriRlmregP29
  port :vdd => [:gcdbell_present_latch, :vd]
  port :gnd => [:gcdbell_present_latch, :gd]
  port :clk => [:gcdbell_present_latch, :clk]
  port :rst => [:gcdbell_present_latch, :rst]
  port :gcdbell_present_latch_act => [:gcdbell_present_latch, :act]
  port :func_slp_sl_force => [:gcdbell_present_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gcdbell_present_latch, :thold_b]
  port :d_mode_dc => [:gcdbell_present_latch, :d_mode]
  port :sg_0 => [:gcdbell_present_latch, :sg]
  port :delay_lclkr_dc => [:gcdbell_present_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gcdbell_present_latch, :mpw1_b]
  port :mpw2_dc_b => [:gcdbell_present_latch, :mpw2_b]
  port :gcdbell_present_latch_scin => [:gcdbell_present_latch, :scin]
  port :gcdbell_present_d => [:gcdbell_present_latch, :din]
  port [:gcdbell_present_latch, :scout] => :gcdbell_present_latch_scout
  port [:gcdbell_present_latch, :dout] => :gcdbell_present_q

  instance :gmcdbell_present_latch, TriRlmregP29
  port :vdd => [:gmcdbell_present_latch, :vd]
  port :gnd => [:gmcdbell_present_latch, :gd]
  port :clk => [:gmcdbell_present_latch, :clk]
  port :rst => [:gmcdbell_present_latch, :rst]
  port :gmcdbell_present_latch_act => [:gmcdbell_present_latch, :act]
  port :func_slp_sl_force => [:gmcdbell_present_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gmcdbell_present_latch, :thold_b]
  port :d_mode_dc => [:gmcdbell_present_latch, :d_mode]
  port :sg_0 => [:gmcdbell_present_latch, :sg]
  port :delay_lclkr_dc => [:gmcdbell_present_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gmcdbell_present_latch, :mpw1_b]
  port :mpw2_dc_b => [:gmcdbell_present_latch, :mpw2_b]
  port :gmcdbell_present_latch_scin => [:gmcdbell_present_latch, :scin]
  port :gmcdbell_present_d => [:gmcdbell_present_latch, :din]
  port [:gmcdbell_present_latch, :scout] => :gmcdbell_present_latch_scout
  port [:gmcdbell_present_latch, :dout] => :gmcdbell_present_q

  instance :xucr0_clfc_latch, TriRlmlatchP
  port :vdd => [:xucr0_clfc_latch, :vd]
  port :gnd => [:xucr0_clfc_latch, :gd]
  port :clk => [:xucr0_clfc_latch, :clk]
  port :rst => [:xucr0_clfc_latch, :rst]
  port :xucr0_clfc_latch_act => [:xucr0_clfc_latch, :act]
  port :func_slp_sl_force => [:xucr0_clfc_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:xucr0_clfc_latch, :thold_b]
  port :d_mode_dc => [:xucr0_clfc_latch, :d_mode]
  port :sg_0 => [:xucr0_clfc_latch, :sg]
  port :delay_lclkr_dc => [:xucr0_clfc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xucr0_clfc_latch, :mpw1_b]
  port :mpw2_dc_b => [:xucr0_clfc_latch, :mpw2_b]
  port :xucr0_clfc_latch_scin => [:xucr0_clfc_latch, :scin]
  port :xucr0_clfc_d => [:xucr0_clfc_latch, :din]
  port [:xucr0_clfc_latch, :scout] => :xucr0_clfc_latch_scout
  port [:xucr0_clfc_latch, :dout] => :xucr0_clfc_q

  instance :iu_run_thread_latch, TriRlmregP29
  port :vdd => [:iu_run_thread_latch, :vd]
  port :gnd => [:iu_run_thread_latch, :gd]
  port :clk => [:iu_run_thread_latch, :clk]
  port :rst => [:iu_run_thread_latch, :rst]
  port :iu_run_thread_latch_act => [:iu_run_thread_latch, :act]
  port :func_sl_force => [:iu_run_thread_latch, :force_t]
  port :func_sl_thold_0_b => [:iu_run_thread_latch, :thold_b]
  port :d_mode_dc => [:iu_run_thread_latch, :d_mode]
  port :sg_0 => [:iu_run_thread_latch, :sg]
  port :delay_lclkr_dc => [:iu_run_thread_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_run_thread_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_run_thread_latch, :mpw2_b]
  port :iu_run_thread_latch_scin => [:iu_run_thread_latch, :scin]
  port :iu_run_thread_d => [:iu_run_thread_latch, :din]
  port [:iu_run_thread_latch, :scout] => :iu_run_thread_latch_scout
  port [:iu_run_thread_latch, :dout] => :iu_run_thread_q

  instance :inj_sprg_ecc_latch, TriRlmregP29
  port :vdd => [:inj_sprg_ecc_latch, :vd]
  port :gnd => [:inj_sprg_ecc_latch, :gd]
  port :clk => [:inj_sprg_ecc_latch, :clk]
  port :rst => [:inj_sprg_ecc_latch, :rst]
  port :inj_sprg_ecc_latch_act => [:inj_sprg_ecc_latch, :act]
  port :func_sl_force => [:inj_sprg_ecc_latch, :force_t]
  port :func_sl_thold_0_b => [:inj_sprg_ecc_latch, :thold_b]
  port :d_mode_dc => [:inj_sprg_ecc_latch, :d_mode]
  port :sg_0 => [:inj_sprg_ecc_latch, :sg]
  port :delay_lclkr_dc => [:inj_sprg_ecc_latch, :delay_lclkr]
  port :mpw1_dc_b => [:inj_sprg_ecc_latch, :mpw1_b]
  port :mpw2_dc_b => [:inj_sprg_ecc_latch, :mpw2_b]
  port :inj_sprg_ecc_latch_scin => [:inj_sprg_ecc_latch, :scin]
  port :pc_xu_inj_sprg_ecc => [:inj_sprg_ecc_latch, :din]
  port [:inj_sprg_ecc_latch, :scout] => :inj_sprg_ecc_latch_scout
  port [:inj_sprg_ecc_latch, :dout] => :inj_sprg_ecc_q

  instance :dbell_interrupt_latch, TriRlmregP29
  port :vdd => [:dbell_interrupt_latch, :vd]
  port :gnd => [:dbell_interrupt_latch, :gd]
  port :clk => [:dbell_interrupt_latch, :clk]
  port :rst => [:dbell_interrupt_latch, :rst]
  port :dbell_interrupt_latch_act => [:dbell_interrupt_latch, :act]
  port :func_slp_sl_force => [:dbell_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:dbell_interrupt_latch, :thold_b]
  port :d_mode_dc => [:dbell_interrupt_latch, :d_mode]
  port :sg_0 => [:dbell_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:dbell_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:dbell_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:dbell_interrupt_latch, :mpw2_b]
  port :dbell_interrupt_latch_scin => [:dbell_interrupt_latch, :scin]
  port :dbell_interrupt => [:dbell_interrupt_latch, :din]
  port [:dbell_interrupt_latch, :scout] => :dbell_interrupt_latch_scout
  port [:dbell_interrupt_latch, :dout] => :dbell_interrupt_q

  instance :cdbell_interrupt_latch, TriRlmregP29
  port :vdd => [:cdbell_interrupt_latch, :vd]
  port :gnd => [:cdbell_interrupt_latch, :gd]
  port :clk => [:cdbell_interrupt_latch, :clk]
  port :rst => [:cdbell_interrupt_latch, :rst]
  port :cdbell_interrupt_latch_act => [:cdbell_interrupt_latch, :act]
  port :func_slp_sl_force => [:cdbell_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:cdbell_interrupt_latch, :thold_b]
  port :d_mode_dc => [:cdbell_interrupt_latch, :d_mode]
  port :sg_0 => [:cdbell_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:cdbell_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:cdbell_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:cdbell_interrupt_latch, :mpw2_b]
  port :cdbell_interrupt_latch_scin => [:cdbell_interrupt_latch, :scin]
  port :cdbell_interrupt => [:cdbell_interrupt_latch, :din]
  port [:cdbell_interrupt_latch, :scout] => :cdbell_interrupt_latch_scout
  port [:cdbell_interrupt_latch, :dout] => :cdbell_interrupt_q

  instance :gdbell_interrupt_latch, TriRlmregP29
  port :vdd => [:gdbell_interrupt_latch, :vd]
  port :gnd => [:gdbell_interrupt_latch, :gd]
  port :clk => [:gdbell_interrupt_latch, :clk]
  port :rst => [:gdbell_interrupt_latch, :rst]
  port :gdbell_interrupt_latch_act => [:gdbell_interrupt_latch, :act]
  port :func_slp_sl_force => [:gdbell_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gdbell_interrupt_latch, :thold_b]
  port :d_mode_dc => [:gdbell_interrupt_latch, :d_mode]
  port :sg_0 => [:gdbell_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:gdbell_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gdbell_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:gdbell_interrupt_latch, :mpw2_b]
  port :gdbell_interrupt_latch_scin => [:gdbell_interrupt_latch, :scin]
  port :gdbell_interrupt => [:gdbell_interrupt_latch, :din]
  port [:gdbell_interrupt_latch, :scout] => :gdbell_interrupt_latch_scout
  port [:gdbell_interrupt_latch, :dout] => :gdbell_interrupt_q

  instance :gcdbell_interrupt_latch, TriRlmregP29
  port :vdd => [:gcdbell_interrupt_latch, :vd]
  port :gnd => [:gcdbell_interrupt_latch, :gd]
  port :clk => [:gcdbell_interrupt_latch, :clk]
  port :rst => [:gcdbell_interrupt_latch, :rst]
  port :gcdbell_interrupt_latch_act => [:gcdbell_interrupt_latch, :act]
  port :func_slp_sl_force => [:gcdbell_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gcdbell_interrupt_latch, :thold_b]
  port :d_mode_dc => [:gcdbell_interrupt_latch, :d_mode]
  port :sg_0 => [:gcdbell_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:gcdbell_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gcdbell_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:gcdbell_interrupt_latch, :mpw2_b]
  port :gcdbell_interrupt_latch_scin => [:gcdbell_interrupt_latch, :scin]
  port :gcdbell_interrupt => [:gcdbell_interrupt_latch, :din]
  port [:gcdbell_interrupt_latch, :scout] => :gcdbell_interrupt_latch_scout
  port [:gcdbell_interrupt_latch, :dout] => :gcdbell_interrupt_q

  instance :gmcdbell_interrupt_latch, TriRlmregP29
  port :vdd => [:gmcdbell_interrupt_latch, :vd]
  port :gnd => [:gmcdbell_interrupt_latch, :gd]
  port :clk => [:gmcdbell_interrupt_latch, :clk]
  port :rst => [:gmcdbell_interrupt_latch, :rst]
  port :gmcdbell_interrupt_latch_act => [:gmcdbell_interrupt_latch, :act]
  port :func_slp_sl_force => [:gmcdbell_interrupt_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:gmcdbell_interrupt_latch, :thold_b]
  port :d_mode_dc => [:gmcdbell_interrupt_latch, :d_mode]
  port :sg_0 => [:gmcdbell_interrupt_latch, :sg]
  port :delay_lclkr_dc => [:gmcdbell_interrupt_latch, :delay_lclkr]
  port :mpw1_dc_b => [:gmcdbell_interrupt_latch, :mpw1_b]
  port :mpw2_dc_b => [:gmcdbell_interrupt_latch, :mpw2_b]
  port :gmcdbell_interrupt_latch_scin => [:gmcdbell_interrupt_latch, :scin]
  port :gmcdbell_interrupt => [:gmcdbell_interrupt_latch, :din]
  port [:gmcdbell_interrupt_latch, :scout] => :gmcdbell_interrupt_latch_scout
  port [:gmcdbell_interrupt_latch, :dout] => :gmcdbell_interrupt_q

  instance :iu_quiesce_latch, TriRlmregP29
  port :vdd => [:iu_quiesce_latch, :vd]
  port :gnd => [:iu_quiesce_latch, :gd]
  port :clk => [:iu_quiesce_latch, :clk]
  port :rst => [:iu_quiesce_latch, :rst]
  port :iu_quiesce_latch_act => [:iu_quiesce_latch, :act]
  port :func_slp_sl_force => [:iu_quiesce_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:iu_quiesce_latch, :thold_b]
  port :d_mode_dc => [:iu_quiesce_latch, :d_mode]
  port :sg_0 => [:iu_quiesce_latch, :sg]
  port :delay_lclkr_dc => [:iu_quiesce_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_quiesce_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_quiesce_latch, :mpw2_b]
  port :iu_quiesce_latch_scin => [:iu_quiesce_latch, :scin]
  port :iu_xu_quiesce => [:iu_quiesce_latch, :din]
  port [:iu_quiesce_latch, :scout] => :iu_quiesce_latch_scout
  port [:iu_quiesce_latch, :dout] => :iu_quiesce_q

  instance :iu_icache_quiesce_latch, TriRlmregP29
  port :vdd => [:iu_icache_quiesce_latch, :vd]
  port :gnd => [:iu_icache_quiesce_latch, :gd]
  port :clk => [:iu_icache_quiesce_latch, :clk]
  port :rst => [:iu_icache_quiesce_latch, :rst]
  port :iu_icache_quiesce_latch_act => [:iu_icache_quiesce_latch, :act]
  port :func_slp_sl_force => [:iu_icache_quiesce_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:iu_icache_quiesce_latch, :thold_b]
  port :d_mode_dc => [:iu_icache_quiesce_latch, :d_mode]
  port :sg_0 => [:iu_icache_quiesce_latch, :sg]
  port :delay_lclkr_dc => [:iu_icache_quiesce_latch, :delay_lclkr]
  port :mpw1_dc_b => [:iu_icache_quiesce_latch, :mpw1_b]
  port :mpw2_dc_b => [:iu_icache_quiesce_latch, :mpw2_b]
  port :iu_icache_quiesce_latch_scin => [:iu_icache_quiesce_latch, :scin]
  port :iu_xu_icache_quiesce => [:iu_icache_quiesce_latch, :din]
  port [:iu_icache_quiesce_latch, :scout] => :iu_icache_quiesce_latch_scout
  port [:iu_icache_quiesce_latch, :dout] => :iu_icache_quiesce_q

  instance :lsu_quiesce_latch, TriRlmregP29
  port :vdd => [:lsu_quiesce_latch, :vd]
  port :gnd => [:lsu_quiesce_latch, :gd]
  port :clk => [:lsu_quiesce_latch, :clk]
  port :rst => [:lsu_quiesce_latch, :rst]
  port :lsu_quiesce_latch_act => [:lsu_quiesce_latch, :act]
  port :func_slp_sl_force => [:lsu_quiesce_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:lsu_quiesce_latch, :thold_b]
  port :d_mode_dc => [:lsu_quiesce_latch, :d_mode]
  port :sg_0 => [:lsu_quiesce_latch, :sg]
  port :delay_lclkr_dc => [:lsu_quiesce_latch, :delay_lclkr]
  port :mpw1_dc_b => [:lsu_quiesce_latch, :mpw1_b]
  port :mpw2_dc_b => [:lsu_quiesce_latch, :mpw2_b]
  port :lsu_quiesce_latch_scin => [:lsu_quiesce_latch, :scin]
  port :lq_xu_quiesce => [:lsu_quiesce_latch, :din]
  port [:lsu_quiesce_latch, :scout] => :lsu_quiesce_latch_scout
  port [:lsu_quiesce_latch, :dout] => :lsu_quiesce_q

  instance :mm_quiesce_latch, TriRlmregP29
  port :vdd => [:mm_quiesce_latch, :vd]
  port :gnd => [:mm_quiesce_latch, :gd]
  port :clk => [:mm_quiesce_latch, :clk]
  port :rst => [:mm_quiesce_latch, :rst]
  port :mm_quiesce_latch_act => [:mm_quiesce_latch, :act]
  port :func_slp_sl_force => [:mm_quiesce_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:mm_quiesce_latch, :thold_b]
  port :d_mode_dc => [:mm_quiesce_latch, :d_mode]
  port :sg_0 => [:mm_quiesce_latch, :sg]
  port :delay_lclkr_dc => [:mm_quiesce_latch, :delay_lclkr]
  port :mpw1_dc_b => [:mm_quiesce_latch, :mpw1_b]
  port :mpw2_dc_b => [:mm_quiesce_latch, :mpw2_b]
  port :mm_quiesce_latch_scin => [:mm_quiesce_latch, :scin]
  port :mm_xu_quiesce => [:mm_quiesce_latch, :din]
  port [:mm_quiesce_latch, :scout] => :mm_quiesce_latch_scout
  port [:mm_quiesce_latch, :dout] => :mm_quiesce_q

  instance :bx_quiesce_latch, TriRlmregP29
  port :vdd => [:bx_quiesce_latch, :vd]
  port :gnd => [:bx_quiesce_latch, :gd]
  port :clk => [:bx_quiesce_latch, :clk]
  port :rst => [:bx_quiesce_latch, :rst]
  port :bx_quiesce_latch_act => [:bx_quiesce_latch, :act]
  port :func_slp_sl_force => [:bx_quiesce_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:bx_quiesce_latch, :thold_b]
  port :d_mode_dc => [:bx_quiesce_latch, :d_mode]
  port :sg_0 => [:bx_quiesce_latch, :sg]
  port :delay_lclkr_dc => [:bx_quiesce_latch, :delay_lclkr]
  port :mpw1_dc_b => [:bx_quiesce_latch, :mpw1_b]
  port :mpw2_dc_b => [:bx_quiesce_latch, :mpw2_b]
  port :bx_quiesce_latch_scin => [:bx_quiesce_latch, :scin]
  port :bx_xu_quiesce => [:bx_quiesce_latch, :din]
  port [:bx_quiesce_latch, :scout] => :bx_quiesce_latch_scout
  port [:bx_quiesce_latch, :dout] => :bx_quiesce_q

  instance :quiesce_latch, TriRlmregP29
  port :vdd => [:quiesce_latch, :vd]
  port :gnd => [:quiesce_latch, :gd]
  port :clk => [:quiesce_latch, :clk]
  port :rst => [:quiesce_latch, :rst]
  port :quiesce_latch_act => [:quiesce_latch, :act]
  port :func_slp_sl_force => [:quiesce_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:quiesce_latch, :thold_b]
  port :d_mode_dc => [:quiesce_latch, :d_mode]
  port :sg_0 => [:quiesce_latch, :sg]
  port :delay_lclkr_dc => [:quiesce_latch, :delay_lclkr]
  port :mpw1_dc_b => [:quiesce_latch, :mpw1_b]
  port :mpw2_dc_b => [:quiesce_latch, :mpw2_b]
  port :quiesce_latch_scin => [:quiesce_latch, :scin]
  port :quiesce_d => [:quiesce_latch, :din]
  port [:quiesce_latch, :scout] => :quiesce_latch_scout
  port [:quiesce_latch, :dout] => :quiesce_q

  instance :quiesced_latch, TriRlmregP29
  port :vdd => [:quiesced_latch, :vd]
  port :gnd => [:quiesced_latch, :gd]
  port :clk => [:quiesced_latch, :clk]
  port :rst => [:quiesced_latch, :rst]
  port :quiesced_latch_act => [:quiesced_latch, :act]
  port :func_slp_sl_force => [:quiesced_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:quiesced_latch, :thold_b]
  port :d_mode_dc => [:quiesced_latch, :d_mode]
  port :sg_0 => [:quiesced_latch, :sg]
  port :delay_lclkr_dc => [:quiesced_latch, :delay_lclkr]
  port :mpw1_dc_b => [:quiesced_latch, :mpw1_b]
  port :mpw2_dc_b => [:quiesced_latch, :mpw2_b]
  port :quiesced_latch_scin => [:quiesced_latch, :scin]
  port :quiesced_d => [:quiesced_latch, :din]
  port [:quiesced_latch, :scout] => :quiesced_latch_scout
  port [:quiesced_latch, :dout] => :quiesced_q

  instance :instr_trace_mode_latch, TriRlmlatchP
  port :vdd => [:instr_trace_mode_latch, :vd]
  port :gnd => [:instr_trace_mode_latch, :gd]
  port :clk => [:instr_trace_mode_latch, :clk]
  port :rst => [:instr_trace_mode_latch, :rst]
  port :instr_trace_mode_latch_act => [:instr_trace_mode_latch, :act]
  port :func_sl_force => [:instr_trace_mode_latch, :force_t]
  port :func_sl_thold_0_b => [:instr_trace_mode_latch, :thold_b]
  port :d_mode_dc => [:instr_trace_mode_latch, :d_mode]
  port :sg_0 => [:instr_trace_mode_latch, :sg]
  port :delay_lclkr_dc => [:instr_trace_mode_latch, :delay_lclkr]
  port :mpw1_dc_b => [:instr_trace_mode_latch, :mpw1_b]
  port :mpw2_dc_b => [:instr_trace_mode_latch, :mpw2_b]
  port :instr_trace_mode_latch_scin => [:instr_trace_mode_latch, :scin]
  port :pc_xu_instr_trace_mode => [:instr_trace_mode_latch, :din]
  port [:instr_trace_mode_latch, :scout] => :instr_trace_mode_latch_scout
  port [:instr_trace_mode_latch, :dout] => :instr_trace_mode_q

  instance :instr_trace_tid_latch, TriRlmregP13
  port :vdd => [:instr_trace_tid_latch, :vd]
  port :gnd => [:instr_trace_tid_latch, :gd]
  port :clk => [:instr_trace_tid_latch, :clk]
  port :rst => [:instr_trace_tid_latch, :rst]
  port :instr_trace_tid_latch_act => [:instr_trace_tid_latch, :act]
  port :func_sl_force => [:instr_trace_tid_latch, :force_t]
  port :func_sl_thold_0_b => [:instr_trace_tid_latch, :thold_b]
  port :d_mode_dc => [:instr_trace_tid_latch, :d_mode]
  port :sg_0 => [:instr_trace_tid_latch, :sg]
  port :delay_lclkr_dc => [:instr_trace_tid_latch, :delay_lclkr]
  port :mpw1_dc_b => [:instr_trace_tid_latch, :mpw1_b]
  port :mpw2_dc_b => [:instr_trace_tid_latch, :mpw2_b]
  port :instr_trace_tid_latch_scin => [:instr_trace_tid_latch, :scin]
  port :pc_xu_instr_trace_tid => [:instr_trace_tid_latch, :din]
  port [:instr_trace_tid_latch, :scout] => :instr_trace_tid_latch_scout
  port [:instr_trace_tid_latch, :dout] => :instr_trace_tid_q

  instance :timer_update_latch, TriRlmlatchP
  port :vdd => [:timer_update_latch, :vd]
  port :gnd => [:timer_update_latch, :gd]
  port :clk => [:timer_update_latch, :clk]
  port :rst => [:timer_update_latch, :rst]
  port :timer_update_latch_act => [:timer_update_latch, :act]
  port :func_slp_sl_force => [:timer_update_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:timer_update_latch, :thold_b]
  port :d_mode_dc => [:timer_update_latch, :d_mode]
  port :sg_0 => [:timer_update_latch, :sg]
  port :delay_lclkr_dc => [:timer_update_latch, :delay_lclkr]
  port :mpw1_dc_b => [:timer_update_latch, :mpw1_b]
  port :mpw2_dc_b => [:timer_update_latch, :mpw2_b]
  port :timer_update_latch_scin => [:timer_update_latch, :scin]
  port :timer_update_int => [:timer_update_latch, :din]
  port [:timer_update_latch, :scout] => :timer_update_latch_scout
  port [:timer_update_latch, :dout] => :timer_update_q

  instance :spr_xu_ord_read_done_latch, TriRlmlatchP
  port :vdd => [:spr_xu_ord_read_done_latch, :vd]
  port :gnd => [:spr_xu_ord_read_done_latch, :gd]
  port :clk => [:spr_xu_ord_read_done_latch, :clk]
  port :rst => [:spr_xu_ord_read_done_latch, :rst]
  port :spr_xu_ord_read_done_latch_act => [:spr_xu_ord_read_done_latch, :act]
  port :func_sl_force => [:spr_xu_ord_read_done_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_xu_ord_read_done_latch, :thold_b]
  port :d_mode_dc => [:spr_xu_ord_read_done_latch, :d_mode]
  port :sg_0 => [:spr_xu_ord_read_done_latch, :sg]
  port :delay_lclkr_dc => [:spr_xu_ord_read_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xu_ord_read_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_xu_ord_read_done_latch, :mpw2_b]
  port :spr_xu_ord_read_done_latch_scin => [:spr_xu_ord_read_done_latch, :scin]
  port :spr_xu_ord_read_done_d => [:spr_xu_ord_read_done_latch, :din]
  port [:spr_xu_ord_read_done_latch, :scout] => :spr_xu_ord_read_done_latch_scout
  port [:spr_xu_ord_read_done_latch, :dout] => :spr_xu_ord_read_done_q

  instance :spr_xu_ord_write_done_latch, TriRlmlatchP
  port :vdd => [:spr_xu_ord_write_done_latch, :vd]
  port :gnd => [:spr_xu_ord_write_done_latch, :gd]
  port :clk => [:spr_xu_ord_write_done_latch, :clk]
  port :rst => [:spr_xu_ord_write_done_latch, :rst]
  port :spr_xu_ord_write_done_latch_act => [:spr_xu_ord_write_done_latch, :act]
  port :func_sl_force => [:spr_xu_ord_write_done_latch, :force_t]
  port :func_sl_thold_0_b => [:spr_xu_ord_write_done_latch, :thold_b]
  port :d_mode_dc => [:spr_xu_ord_write_done_latch, :d_mode]
  port :sg_0 => [:spr_xu_ord_write_done_latch, :sg]
  port :delay_lclkr_dc => [:spr_xu_ord_write_done_latch, :delay_lclkr]
  port :mpw1_dc_b => [:spr_xu_ord_write_done_latch, :mpw1_b]
  port :mpw2_dc_b => [:spr_xu_ord_write_done_latch, :mpw2_b]
  port :spr_xu_ord_write_done_latch_scin => [:spr_xu_ord_write_done_latch, :scin]
  port :spr_xu_ord_write_done_d => [:spr_xu_ord_write_done_latch, :din]
  port [:spr_xu_ord_write_done_latch, :scout] => :spr_xu_ord_write_done_latch_scout
  port [:spr_xu_ord_write_done_latch, :dout] => :spr_xu_ord_write_done_q

  instance :xu_spr_ord_ready_latch, TriRlmlatchP
  port :vdd => [:xu_spr_ord_ready_latch, :vd]
  port :gnd => [:xu_spr_ord_ready_latch, :gd]
  port :clk => [:xu_spr_ord_ready_latch, :clk]
  port :rst => [:xu_spr_ord_ready_latch, :rst]
  port :xu_spr_ord_ready_latch_act => [:xu_spr_ord_ready_latch, :act]
  port :func_sl_force => [:xu_spr_ord_ready_latch, :force_t]
  port :func_sl_thold_0_b => [:xu_spr_ord_ready_latch, :thold_b]
  port :d_mode_dc => [:xu_spr_ord_ready_latch, :d_mode]
  port :sg_0 => [:xu_spr_ord_ready_latch, :sg]
  port :delay_lclkr_dc => [:xu_spr_ord_ready_latch, :delay_lclkr]
  port :mpw1_dc_b => [:xu_spr_ord_ready_latch, :mpw1_b]
  port :mpw2_dc_b => [:xu_spr_ord_ready_latch, :mpw2_b]
  port :xu_spr_ord_ready_latch_scin => [:xu_spr_ord_ready_latch, :scin]
  port :xu_spr_ord_ready => [:xu_spr_ord_ready_latch, :din]
  port [:xu_spr_ord_ready_latch, :scout] => :xu_spr_ord_ready_latch_scout
  port [:xu_spr_ord_ready_latch, :dout] => :xu_spr_ord_ready_q

  instance :ex4_sspr_val_latch, TriRlmlatchP
  port :vdd => [:ex4_sspr_val_latch, :vd]
  port :gnd => [:ex4_sspr_val_latch, :gd]
  port :clk => [:ex4_sspr_val_latch, :clk]
  port :rst => [:ex4_sspr_val_latch, :rst]
  port :ex4_sspr_val_latch_act => [:ex4_sspr_val_latch, :act]
  port :func_sl_force => [:ex4_sspr_val_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_sspr_val_latch, :thold_b]
  port :d_mode_dc => [:ex4_sspr_val_latch, :d_mode]
  port :sg_0 => [:ex4_sspr_val_latch, :sg]
  port :delay_lclkr_dc => [:ex4_sspr_val_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_sspr_val_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_sspr_val_latch, :mpw2_b]
  port :ex4_sspr_val_latch_scin => [:ex4_sspr_val_latch, :scin]
  port :ex3_sspr_val => [:ex4_sspr_val_latch, :din]
  port [:ex4_sspr_val_latch, :scout] => :ex4_sspr_val_latch_scout
  port [:ex4_sspr_val_latch, :dout] => :ex4_sspr_val_q

  instance :flush_latch, TriRlmregP29
  port :vdd => [:flush_latch, :vd]
  port :gnd => [:flush_latch, :gd]
  port :clk => [:flush_latch, :clk]
  port :rst => [:flush_latch, :rst]
  port :flush_latch_act => [:flush_latch, :act]
  port :func_sl_force => [:flush_latch, :force_t]
  port :func_sl_thold_0_b => [:flush_latch, :thold_b]
  port :d_mode_dc => [:flush_latch, :d_mode]
  port :sg_0 => [:flush_latch, :sg]
  port :delay_lclkr_dc => [:flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:flush_latch, :mpw2_b]
  port :flush_latch_scin => [:flush_latch, :scin]
  port :flush => [:flush_latch, :din]
  port [:flush_latch, :scout] => :flush_latch_scout
  port [:flush_latch, :dout] => :flush_q

  instance :ex1_ifar_latch, TriRlmregP177
  port :vdd => [:ex1_ifar_latch, :vd]
  port :gnd => [:ex1_ifar_latch, :gd]
  port :clk => [:ex1_ifar_latch, :clk]
  port :rst => [:ex1_ifar_latch, :rst]
  port :ex1_ifar_latch_act => [:ex1_ifar_latch, :act]
  port :func_sl_force => [:ex1_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex1_ifar_latch, :thold_b]
  port :d_mode_dc => [:ex1_ifar_latch, :d_mode]
  port :sg_0 => [:ex1_ifar_latch, :sg]
  port :delay_lclkr_dc => [:ex1_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex1_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex1_ifar_latch, :mpw2_b]
  port :ex1_ifar_latch_scin => [:ex1_ifar_latch, :scin]
  port :rv_xu_ex0_ifar => [:ex1_ifar_latch, :din]
  port [:ex1_ifar_latch, :scout] => :ex1_ifar_latch_scout
  port [:ex1_ifar_latch, :dout] => :ex1_ifar_q

  instance :ex2_ifar_latch, TriRlmregP177
  port :vdd => [:ex2_ifar_latch, :vd]
  port :gnd => [:ex2_ifar_latch, :gd]
  port :clk => [:ex2_ifar_latch, :clk]
  port :rst => [:ex2_ifar_latch, :rst]
  port :ex2_ifar_latch_act => [:ex2_ifar_latch, :act]
  port :func_sl_force => [:ex2_ifar_latch, :force_t]
  port :func_sl_thold_0_b => [:ex2_ifar_latch, :thold_b]
  port :d_mode_dc => [:ex2_ifar_latch, :d_mode]
  port :sg_0 => [:ex2_ifar_latch, :sg]
  port :delay_lclkr_dc => [:ex2_ifar_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex2_ifar_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex2_ifar_latch, :mpw2_b]
  port :ex2_ifar_latch_scin => [:ex2_ifar_latch, :scin]
  port :ex1_ifar_q => [:ex2_ifar_latch, :din]
  port [:ex2_ifar_latch, :scout] => :ex2_ifar_latch_scout
  port [:ex2_ifar_latch, :dout] => :ex2_ifar_q

  instance :ram_active_latch, TriRlmregP29
  port :vdd => [:ram_active_latch, :vd]
  port :gnd => [:ram_active_latch, :gd]
  port :clk => [:ram_active_latch, :clk]
  port :rst => [:ram_active_latch, :rst]
  port :ram_active_latch_act => [:ram_active_latch, :act]
  port :func_sl_force => [:ram_active_latch, :force_t]
  port :func_sl_thold_0_b => [:ram_active_latch, :thold_b]
  port :d_mode_dc => [:ram_active_latch, :d_mode]
  port :sg_0 => [:ram_active_latch, :sg]
  port :delay_lclkr_dc => [:ram_active_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ram_active_latch, :mpw1_b]
  port :mpw2_dc_b => [:ram_active_latch, :mpw2_b]
  port :ram_active_latch_scin => [:ram_active_latch, :scin]
  port :pc_xu_ram_active => [:ram_active_latch, :din]
  port [:ram_active_latch, :scout] => :ram_active_latch_scout
  port [:ram_active_latch, :dout] => :ram_active_q

  instance :timer_div_latch, TriRlmregP19
  port :vdd => [:timer_div_latch, :vd]
  port :gnd => [:timer_div_latch, :gd]
  port :clk => [:timer_div_latch, :clk]
  port :rst => [:timer_div_latch, :rst]
  port :timer_div_act => [:timer_div_latch, :act]
  port :func_slp_sl_force => [:timer_div_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:timer_div_latch, :thold_b]
  port :d_mode_dc => [:timer_div_latch, :d_mode]
  port :sg_0 => [:timer_div_latch, :sg]
  port :delay_lclkr_dc => [:timer_div_latch, :delay_lclkr]
  port :mpw1_dc_b => [:timer_div_latch, :mpw1_b]
  port :mpw2_dc_b => [:timer_div_latch, :mpw2_b]
  port :timer_div_latch_scin => [:timer_div_latch, :scin]
  port :timer_div_d => [:timer_div_latch, :din]
  port [:timer_div_latch, :scout] => :timer_div_latch_scout
  port [:timer_div_latch, :dout] => :timer_div_q

  instance :msrovride_enab_2_latch, TriRlmregP29
  port :vdd => [:msrovride_enab_2_latch, :vd]
  port :gnd => [:msrovride_enab_2_latch, :gd]
  port :clk => [:msrovride_enab_2_latch, :clk]
  port :rst => [:msrovride_enab_2_latch, :rst]
  port :msrovride_enab_2_latch_act => [:msrovride_enab_2_latch, :act]
  port :func_sl_force => [:msrovride_enab_2_latch, :force_t]
  port :func_sl_thold_0_b => [:msrovride_enab_2_latch, :thold_b]
  port :d_mode_dc => [:msrovride_enab_2_latch, :d_mode]
  port :sg_0 => [:msrovride_enab_2_latch, :sg]
  port :delay_lclkr_dc => [:msrovride_enab_2_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msrovride_enab_2_latch, :mpw1_b]
  port :mpw2_dc_b => [:msrovride_enab_2_latch, :mpw2_b]
  port :msrovride_enab_2_latch_scin => [:msrovride_enab_2_latch, :scin]
  port :msrovride_enab => [:msrovride_enab_2_latch, :din]
  port [:msrovride_enab_2_latch, :scout] => :msrovride_enab_2_latch_scout
  port [:msrovride_enab_2_latch, :dout] => :msrovride_enab_2_q

  instance :msrovride_enab_3_latch, TriRlmregP29
  port :vdd => [:msrovride_enab_3_latch, :vd]
  port :gnd => [:msrovride_enab_3_latch, :gd]
  port :clk => [:msrovride_enab_3_latch, :clk]
  port :rst => [:msrovride_enab_3_latch, :rst]
  port :msrovride_enab_3_latch_act => [:msrovride_enab_3_latch, :act]
  port :func_sl_force => [:msrovride_enab_3_latch, :force_t]
  port :func_sl_thold_0_b => [:msrovride_enab_3_latch, :thold_b]
  port :d_mode_dc => [:msrovride_enab_3_latch, :d_mode]
  port :sg_0 => [:msrovride_enab_3_latch, :sg]
  port :delay_lclkr_dc => [:msrovride_enab_3_latch, :delay_lclkr]
  port :mpw1_dc_b => [:msrovride_enab_3_latch, :mpw1_b]
  port :mpw2_dc_b => [:msrovride_enab_3_latch, :mpw2_b]
  port :msrovride_enab_3_latch_scin => [:msrovride_enab_3_latch, :scin]
  port :msrovride_enab_2_q => [:msrovride_enab_3_latch, :din]
  port [:msrovride_enab_3_latch, :scout] => :msrovride_enab_3_latch_scout
  port [:msrovride_enab_3_latch, :dout] => :msrovride_enab_3_q

  instance :ex3_wait_flush_latch, TriRlmlatchP
  port :vdd => [:ex3_wait_flush_latch, :vd]
  port :gnd => [:ex3_wait_flush_latch, :gd]
  port :clk => [:ex3_wait_flush_latch, :clk]
  port :rst => [:ex3_wait_flush_latch, :rst]
  port :ex3_wait_flush_latch_act => [:ex3_wait_flush_latch, :act]
  port :func_sl_force => [:ex3_wait_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ex3_wait_flush_latch, :thold_b]
  port :d_mode_dc => [:ex3_wait_flush_latch, :d_mode]
  port :sg_0 => [:ex3_wait_flush_latch, :sg]
  port :delay_lclkr_dc => [:ex3_wait_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex3_wait_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex3_wait_flush_latch, :mpw2_b]
  port :ex3_wait_flush_latch_scin => [:ex3_wait_flush_latch, :scin]
  port :ex3_wait_flush_d => [:ex3_wait_flush_latch, :din]
  port [:ex3_wait_flush_latch, :scout] => :ex3_wait_flush_latch_scout
  port [:ex3_wait_flush_latch, :dout] => :ex3_wait_flush_q

  instance :ex4_wait_flush_latch, TriRlmlatchP
  port :vdd => [:ex4_wait_flush_latch, :vd]
  port :gnd => [:ex4_wait_flush_latch, :gd]
  port :clk => [:ex4_wait_flush_latch, :clk]
  port :rst => [:ex4_wait_flush_latch, :rst]
  port :ex4_wait_flush_latch_act => [:ex4_wait_flush_latch, :act]
  port :func_sl_force => [:ex4_wait_flush_latch, :force_t]
  port :func_sl_thold_0_b => [:ex4_wait_flush_latch, :thold_b]
  port :d_mode_dc => [:ex4_wait_flush_latch, :d_mode]
  port :sg_0 => [:ex4_wait_flush_latch, :sg]
  port :delay_lclkr_dc => [:ex4_wait_flush_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ex4_wait_flush_latch, :mpw1_b]
  port :mpw2_dc_b => [:ex4_wait_flush_latch, :mpw2_b]
  port :ex4_wait_flush_latch_scin => [:ex4_wait_flush_latch, :scin]
  port :ex4_wait_flush_d => [:ex4_wait_flush_latch, :din]
  port [:ex4_wait_flush_latch, :scout] => :ex4_wait_flush_latch_scout
  port [:ex4_wait_flush_latch, :dout] => :ex4_wait_flush_q

  instance :pc_xu_pm_hold_thread_latch, TriRlmlatchP
  port :vdd => [:pc_xu_pm_hold_thread_latch, :vd]
  port :gnd => [:pc_xu_pm_hold_thread_latch, :gd]
  port :clk => [:pc_xu_pm_hold_thread_latch, :clk]
  port :rst => [:pc_xu_pm_hold_thread_latch, :rst]
  port :pc_xu_pm_hold_thread_latch_act => [:pc_xu_pm_hold_thread_latch, :act]
  port :func_slp_sl_force => [:pc_xu_pm_hold_thread_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:pc_xu_pm_hold_thread_latch, :thold_b]
  port :d_mode_dc => [:pc_xu_pm_hold_thread_latch, :d_mode]
  port :sg_0 => [:pc_xu_pm_hold_thread_latch, :sg]
  port :delay_lclkr_dc => [:pc_xu_pm_hold_thread_latch, :delay_lclkr]
  port :mpw1_dc_b => [:pc_xu_pm_hold_thread_latch, :mpw1_b]
  port :mpw2_dc_b => [:pc_xu_pm_hold_thread_latch, :mpw2_b]
  port :pc_xu_pm_hold_thread_latch_scin => [:pc_xu_pm_hold_thread_latch, :scin]
  port :pc_xu_pm_hold_thread => [:pc_xu_pm_hold_thread_latch, :din]
  port [:pc_xu_pm_hold_thread_latch, :scout] => :pc_xu_pm_hold_thread_latch_scout
  port [:pc_xu_pm_hold_thread_latch, :dout] => :pc_xu_pm_hold_thread_q

  instance :power_savings_on_latch, TriRlmlatchP
  port :vdd => [:power_savings_on_latch, :vd]
  port :gnd => [:power_savings_on_latch, :gd]
  port :clk => [:power_savings_on_latch, :clk]
  port :rst => [:power_savings_on_latch, :rst]
  port :power_savings_on_latch_act => [:power_savings_on_latch, :act]
  port :func_slp_sl_force => [:power_savings_on_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:power_savings_on_latch, :thold_b]
  port :d_mode_dc => [:power_savings_on_latch, :d_mode]
  port :sg_0 => [:power_savings_on_latch, :sg]
  port :delay_lclkr_dc => [:power_savings_on_latch, :delay_lclkr]
  port :mpw1_dc_b => [:power_savings_on_latch, :mpw1_b]
  port :mpw2_dc_b => [:power_savings_on_latch, :mpw2_b]
  port :power_savings_on_latch_scin => [:power_savings_on_latch, :scin]
  port :power_savings_on_d => [:power_savings_on_latch, :din]
  port [:power_savings_on_latch, :scout] => :power_savings_on_latch_scout
  port [:power_savings_on_latch, :dout] => :power_savings_on_q

  instance :perf_event_bus_latch, TriRlmregP14
  port :vdd => [:perf_event_bus_latch, :vd]
  port :gnd => [:perf_event_bus_latch, :gd]
  port :clk => [:perf_event_bus_latch, :clk]
  port :rst => [:perf_event_bus_latch, :rst]
  port :pc_xu_event_bus_enable => [:perf_event_bus_latch, :act]
  port :func_slp_sl_force => [:perf_event_bus_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:perf_event_bus_latch, :thold_b]
  port :d_mode_dc => [:perf_event_bus_latch, :d_mode]
  port :sg_0 => [:perf_event_bus_latch, :sg]
  port :delay_lclkr_dc => [:perf_event_bus_latch, :delay_lclkr]
  port :mpw1_dc_b => [:perf_event_bus_latch, :mpw1_b]
  port :mpw2_dc_b => [:perf_event_bus_latch, :mpw2_b]
  port :perf_event_bus_latch_scin => [:perf_event_bus_latch, :scin]
  port :perf_event_bus_d => [:perf_event_bus_latch, :din]
  port [:perf_event_bus_latch, :scout] => :perf_event_bus_latch_scout
  port [:perf_event_bus_latch, :dout] => :perf_event_bus_q

  instance :perf_event_en_latch, TriRlmregP29
  port :vdd => [:perf_event_en_latch, :vd]
  port :gnd => [:perf_event_en_latch, :gd]
  port :clk => [:perf_event_en_latch, :clk]
  port :rst => [:perf_event_en_latch, :rst]
  port :pc_xu_event_bus_enable => [:perf_event_en_latch, :act]
  port :func_slp_sl_force => [:perf_event_en_latch, :force_t]
  port :func_slp_sl_thold_0_b => [:perf_event_en_latch, :thold_b]
  port :d_mode_dc => [:perf_event_en_latch, :d_mode]
  port :sg_0 => [:perf_event_en_latch, :sg]
  port :delay_lclkr_dc => [:perf_event_en_latch, :delay_lclkr]
  port :mpw1_dc_b => [:perf_event_en_latch, :mpw1_b]
  port :mpw2_dc_b => [:perf_event_en_latch, :mpw2_b]
  port :perf_event_en_latch_scin => [:perf_event_en_latch, :scin]
  port :perf_event_en_d => [:perf_event_en_latch, :din]
  port [:perf_event_en_latch, :scout] => :perf_event_en_latch_scout
  port [:perf_event_en_latch, :dout] => :perf_event_en_q

  instance :spare_0_lcb, TriLcbnd
  port :vdd => [:spare_0_lcb, :vd]
  port :gnd => [:spare_0_lcb, :gd]
  port :spare_0_lcb_act => [:spare_0_lcb, :act]
  port :delay_lclkr_dc => [:spare_0_lcb, :delay_lclkr]
  port :mpw1_dc_b => [:spare_0_lcb, :mpw1_b]
  port :mpw2_dc_b => [:spare_0_lcb, :mpw2_b]
  port :clk => [:spare_0_lcb, :clk]
  port :rst => [:spare_0_lcb, :rst]
  port :func_sl_force => [:spare_0_lcb, :force_t]
  port :sg_0 => [:spare_0_lcb, :sg]
  port :func_sl_thold_0_b => [:spare_0_lcb, :thold_b]
  port [:spare_0_lcb, :d1clk] => :spare_0_d1clk
  port [:spare_0_lcb, :d2clk] => :spare_0_d2clk
  port [:spare_0_lcb, :lclk] => :spare_0_lclk

  instance :spare_0_latch, TriInvNlats
  port :vdd => [:spare_0_latch, :vd]
  port :gnd => [:spare_0_latch, :gd]
  port :clk => [:spare_0_latch, :clk]
  port :rst => [:spare_0_latch, :rst]
  port :spare_0_d1clk => [:spare_0_latch, :d1clk]
  port :spare_0_d2clk => [:spare_0_latch, :d2clk]
  port :spare_0_latch_scanin => [:spare_0_latch, :scanin]
  port [:spare_0_latch, :scanout] => :spare_0_latch_scanout
  port :spare_0_d => [:spare_0_latch, :d]
  port [:spare_0_latch, :qb] => :spare_0_q

  instance :quiesced_fctr, XuFctr
  port :clk => [:quiesced_fctr, :clk]
  port :rst => [:quiesced_fctr, :rst]
  port :func_sl_force => [:quiesced_fctr, :force_t]
  port :func_sl_thold_0_b => [:quiesced_fctr, :thold_b]
  port :sg_0 => [:quiesced_fctr, :sg]
  port :d_mode_dc => [:quiesced_fctr, :d_mode]
  port :delay_lclkr_dc => [:quiesced_fctr, :delay_lclkr]
  port :mpw1_dc_b => [:quiesced_fctr, :mpw1_b]
  port :mpw2_dc_b => [:quiesced_fctr, :mpw2_b]
  port :quiesced_fctr_scin => [:quiesced_fctr, :scin]
  port [:quiesced_fctr, :scout] => :quiesced_fctr_scout
  port :quiesce_b_q => [:quiesced_fctr, :din]
  port [:quiesced_fctr, :dout] => :quiesce_ctr_zero_b
  port :quiesced_fctr_delay => [:quiesced_fctr, :delay]
  port :vdd => [:quiesced_fctr, :vdd]
  port :gnd => [:quiesced_fctr, :gnd]

  instance :ccr0_we_latch, TriSerRlmregP113
  port :vdd => [:ccr0_we_latch, :vd]
  port :gnd => [:ccr0_we_latch, :gd]
  port :clk => [:ccr0_we_latch, :clk]
  port :rst => [:ccr0_we_latch, :rst]
  port :ccr0_we_latch_act => [:ccr0_we_latch, :act]
  port :bcfg_slp_sl_force => [:ccr0_we_latch, :force_t]
  port :bcfg_slp_sl_thold_0_b => [:ccr0_we_latch, :thold_b]
  port :d_mode_dc => [:ccr0_we_latch, :d_mode]
  port :sg_0 => [:ccr0_we_latch, :sg]
  port :delay_lclkr_dc => [:ccr0_we_latch, :delay_lclkr]
  port :mpw1_dc_b => [:ccr0_we_latch, :mpw1_b]
  port :mpw2_dc_b => [:ccr0_we_latch, :mpw2_b]
  port :ccr0_we_latch_scin => [:ccr0_we_latch, :scin]
  port :ccr0_we_d => [:ccr0_we_latch, :din]
  port [:ccr0_we_latch, :scout] => :ccr0_we_latch_scout
  port [:ccr0_we_latch, :dout] => :ccr0_we_q

  behavior do
    xu_iu_ex3_sprg_ce <= lit(0, width: 1)
    xu_iu_ex3_sprg_ue <= lit(0, width: 1)
    tidn <= lit(0, width: 64)
    cspr_xucr0_clkg_ctl <= spr_xucr0_clkg_ctl
    ex1_aspr_act_d <= ex0_act
    ex0_act <= (reduce_or(ex0_val_q) & rv_xu_ex0_ord)
    exx_act_d <= cat(ex0_act, exx_act_3_3, exx_act_2_2, exx_act_1_1)
    cspr_tspr_rf1_act <= ex0_act
    ex1_opcode_is_19 <= (ex1_instr_q[31..26] == lit(19, width: 6))
    ex1_opcode_is_31 <= (ex1_instr_q[31..26] == lit(31, width: 6))
    ex1_is_mfspr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x153, width: 10)))
    ex1_is_mtspr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x1d3, width: 10)))
    ex1_is_mfmsr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(83, width: 10)))
    ex1_is_mtmsr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(146, width: 10)))
    ex1_is_mftb <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(0x173, width: 10)))
    ex1_is_wait <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(62, width: 10)))
    ex1_is_msgclr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(238, width: 10)))
    ex1_is_wrtee <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(131, width: 10)))
    ex1_is_wrteei <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(163, width: 10)))
    ex1_is_mfcr <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(19, width: 10)))
    ex1_is_mtcrf <= (ex1_opcode_is_31 & (ex1_instr_q[10..1] == lit(144, width: 10)))
    ex1_is_dnh <= (ex1_opcode_is_19 & (ex1_instr_q[10..1] == lit(198, width: 10)))
    ex1_priv_instr <= ((((ex1_is_mtmsr | ex1_is_mfmsr) | ex1_is_wrtee) | ex1_is_wrteei) | ex1_is_msgclr)
    ex1_hypv_instr <= ex1_is_msgclr
    ex1_spr_rd <= ((ex1_is_mfspr | ex1_is_mfmsr) | ex1_is_mftb)
    _ex1_spr_wr_1 = (((((ex1_is_mtspr | ex1_is_mtmsr) | ex1_is_wrtee) | ex1_is_wrteei) | ex1_is_msgclr) | ex1_is_wait)
    ex1_spr_wr <= (_ex1_spr_wr_1 | ex1_is_dnh)
    ex2_is_mtmsr_d <= ((ex1_is_mtmsr | ex1_is_wrtee) | ex1_is_wrteei)
    rv2_val <= (rv_xu_vld & (~flush_q))
    ex0_val <= ((ex0_val_q & (~flush_q)) & rv_xu_ex0_ord.replicate(1))
    ex1_val <= (ex1_val_q & (~flush_q))
    ex2_val <= (ex2_val_q & (~flush_q))
    ex3_val <= (ex3_val_q & (~flush_q))
    ex1_valid <= reduce_or(ex1_val)
    ex2_flush <= (reduce_or((ex2_tid & flush_q)) & (ex2_val_rd_q | ex2_val_wr_q))
    ex3_flush <= (reduce_or((ex3_tid & flush_q)) & (ex3_val_rd_q | ex2_val_wr_q))
    _ord_quiesce_2 = (((((ex2_cpcr0_wdec | ex2_cpcr1_wdec) | ex2_cpcr2_wdec) | ex2_cpcr3_wdec) | ex2_cpcr4_wdec) | ex2_cpcr5_wdec)
    ord_quiesce <= ((reduce_and(lsu_quiesce_q) | (~(ex2_is_mtspr_q & _ord_quiesce_2))) | ex2_is_wait_q)
    ord_ready <= (xu_spr_ord_ready_q | flush_int)
    flush_int <= ((ex3_hypv_spr_q | ex3_illeg_spr_q) | ex3_priv_spr_q)
    ex2_val_rd_d <= ((((ex1_valid & ex1_spr_rd) | ex2_val_rd_q) & (~ex2_flush)) & (~ex2_val_rd_q))
    ex2_val_wr_d <= ((ex1_valid & ex1_spr_wr) | ((ex2_val_wr_q & (~ex2_flush)) & (~(ord_ready & ord_quiesce))))
    ex3_val_rd_d <= (ex2_val_rd_q & (~ex2_flush))
    ex3_spr_we_d <= (((ex2_val_wr_q & (~ex2_flush)) & ord_ready) & ord_quiesce)
    ex3_spr_we <= (ex3_spr_we_q & (~flush_int))
    cspr_tspr_ex3_spr_we <= (ex3_tid & ex3_spr_we.replicate(1))
    ex3_sspr_val <= (((ex3_spr_we & ex3_sspr_wr_val_q) | (ex3_val_rd_q & ex3_sspr_rd_val_q)) & (~(ex3_flush | flush_int)))
    spr_xu_ord_read_done_d <= ((ex3_spr_we_q & ((~ex3_sspr_wr_val_q) | flush_int)) & (~ex3_flush))
    spr_xu_ord_write_done_d <= ((ex3_val_rd_q & ((~ex3_sspr_rd_val_q) | flush_int)) & (~ex3_flush))
    spr_xu_ord_write_done <= (spr_xu_ord_write_done_q & (~ex3_flush))
    spr_xu_ord_read_done <= (spr_xu_ord_read_done_q & (~ex3_flush))
    ex1_instr <= ex1_instr_q[20..11]
    ex2_instr_d <= (ex1_instr_q[20..11] & (((ex1_is_mfspr | ex1_is_mtspr) | ex1_is_wrteei) | ex1_is_mftb).replicate(10))
    ex2_instr <= ex2_instr_q
    ex3_instr_d <= ex2_instr_q
    ex3_instr <= ex3_instr_q
    ex3_spr_wd <= ex3_rt_q
    ex3_spr_wd_out <= ex3_rt_q
    ex3_is_mtspr <= ex3_is_mtspr_q
    ex2_ifar <= ex2_ifar_q
    ex3_wait <= (ex3_tid & ((ex3_spr_we & ex3_wait_q) & ex3_wait_flush_q).replicate(1))
    spr_tens_ten_rev <= spr_tens_ten
    spr_tensr <= (spr_tens_ten | running)
    spr_ccr0_we_rev <= spr_ccr0_we[0]
    quiesce_b_q <= (~(quiesce_q & (~running_q)))
    quiesce_d <= ((((iu_quiesce_q & iu_icache_quiesce_q) & lsu_quiesce_q) & mm_quiesce_q) & bx_quiesce_q)
    quiesced_d <= (quiesce_q & (~quiesce_ctr_zero_b))
    xu_pc_running <= running
    running <= (running_q | (~quiesced_q))
    running_d <= ((~(iu_xu_stop | spr_ccr0_we_rev)) & spr_tens_ten_rev)
    iu_run_thread_d <= ((running_q & llmask) & (~power_savings_on.replicate(1)))
    xu_iu_run_thread <= iu_run_thread_q
    ex1_tenc_we <= (ex1_instr_q[20..11] == lit(0x2ed, width: 10))
    ex1_ccr0_we <= (ex1_instr_q[20..11] == lit(0x21f, width: 10))
    xu_pc_spr_ccr0_we <= (spr_ccr0_we_rev & quiesced_q)
    xu_pc_spr_ccr0_pme <= spr_ccr0_pme
    power_savings_on <= (power_savings_en | power_savings_on_q)
    power_savings_on_d <= (power_savings_on & (~((~pc_xu_pm_hold_thread) & pc_xu_pm_hold_thread_q)))
    power_savings_en <= ((reduce_xor(spr_ccr0_pme) & reduce_and(spr_ccr0_we_rev)) & reduce_and(quiesced_q))
    waitimpl_val_d <= mux((ex3_wait == lit(1, width: 1)), ex3_wait_wc_q[1], mux((pm_wake_up == lit(1, width: 1)), lit(0, width: 1), waitimpl_val_q))
    waitrsv_val_d <= mux((ex3_wait == lit(1, width: 1)), ex3_wait_wc_q[0], mux((pm_wake_up == lit(1, width: 1)), lit(0, width: 1), waitrsv_val_q))
    crit_mask <= (~((ext_dbg_dis_q | (~spr_tens_ten_rev)) | (spr_ccr0_we_rev & (~ccr1_q[3]))))
    base_mask <= (~((ext_dbg_dis_q | (~spr_tens_ten_rev)) | (spr_ccr0_we_rev & (~ccr1_q[2]))))
    dec_mask <= (~((ext_dbg_dis_q | (~spr_tens_ten_rev)) | (spr_ccr0_we_rev & (~ccr1_q[1]))))
    fit_mask <= (~((ext_dbg_dis_q | (~spr_tens_ten_rev)) | (spr_ccr0_we_rev & (~ccr1_q[0]))))
    cspr_tspr_crit_mask <= crit_mask
    cspr_tspr_ext_mask <= base_mask
    cspr_tspr_dec_mask <= dec_mask
    cspr_tspr_fit_mask <= fit_mask
    cspr_tspr_wdog_mask <= crit_mask
    cspr_tspr_udec_mask <= dec_mask
    cspr_tspr_perf_mask <= base_mask
    _ex2_wait_flush_3 = ((ex2_wait_wc_q == lit(0, width: 2)) | (((ex2_wait_wc_q == lit(1, width: 2)) & an_ac_reservation_vld_q) & (~ccr1_q[5])))
    ex2_wait_flush <= ((ex2_tid & ex2_is_wait_q) & (_ex2_wait_flush_3 | (((ex2_wait_wc_q == lit(2, width: 2)) & an_ac_sleep_en_q) & (~ccr1_q[4]))))
    ex2_ccr0_flush <= (((ex2_is_mtspr_q & ex2_ccr0_we_q) & xu_spr_ex2_rs1[8]) & xu_spr_ex2_rs1[0])
    ex2_tenc_flush <= ((ex2_is_mtspr_q & ex2_tenc_we_q) & xu_spr_ex2_rs1[0])
    ex2_xucr0_flush <= (ex2_is_mtspr_q & ex2_xucr0_wdec)
    cspr_tspr_sleep_mask <= (~power_savings_on_q)
    _pm_wake_up_4 = ((((~an_ac_reservation_vld_q) & waitrsv_val_q) | ((~an_ac_sleep_en_q) & waitimpl_val_q)) | tspr_cspr_pm_wake_up)
    _pm_wake_up_5 = ((((_pm_wake_up_4 | dbell_interrupt_q) | cdbell_interrupt_q) | gdbell_interrupt_q) | gcdbell_interrupt_q)
    pm_wake_up <= (_pm_wake_up_5 | gmcdbell_interrupt_q)
    tb_dbg_dis_d <= (reduce_and(iu_xu_stop) & pc_xu_timebase_dis_on_stop)
    dec_dbg_dis_d <= (iu_xu_stop & pc_xu_decrem_dis_on_stop.replicate(1))
    ext_dbg_dis_d <= (iu_xu_stop & pc_xu_extirpts_dis_on_stop.replicate(1))
    cspr_tspr_llen <= running_q
    cspr_tspr_llpri <= llpri_q
    llpres <= reduce_or(tspr_cspr_lldet)
    llunmasked <= reduce_or((llpri_q & tspr_cspr_lldet))
    llmasked <= reduce_or(((~llpri_q) & tspr_cspr_lldet))
    llpulse <= reduce_or((llpri_q & tspr_cspr_llpulse))
    llpri_inc <= ((llpres & (~llunmasked)) | ((llpulse & llmasked) & llunmasked))
    llpri_d <= lit(1, width: 1)
    ex0_tid <= lit(0, width: 2)
    ex2_tid <= lit(1, width: 1)
    ex3_tid <= lit(1, width: 1)
    instr_trace_tid <= lit(1, width: 1)
    llmask <= ((llpri_q & tspr_cspr_lldet) | (~llpres.replicate(1)))
    instr_trace_mode <= (instr_trace_tid & instr_trace_mode_q.replicate(1))
    ex1_msr_gs_d <= reduce_or((tspr_msr_gs & ex0_val_q)).replicate(1)
    cspr_tspr_ram_active <= ram_active_q
    cspr_tspr_msrovride_en <= msrovride_enab
    msrovride_enab <= (ram_active_q & msrovride_enab_q.replicate(1))
    xu_iu_msrovride_enab <= (msrovride_enab_2_q | msrovride_enab_3_q)
    _perf_event_en_d_6 = ((tspr_msr_pr & pc_xu_event_count_mode[2].replicate(1)) | (((~tspr_msr_pr) & tspr_msr_gs) & pc_xu_event_count_mode[1].replicate(1)))
    perf_event_en_d <= (_perf_event_en_d_6 | (((~tspr_msr_pr) & (~tspr_msr_gs)) & pc_xu_event_count_mode[0].replicate(1)))
    core_event <= (perf_event_en_q & running)
    xu_event_bus_out <= perf_event_bus_q
    spr_xesr1 <= xesr1_q
    spr_xesr2 <= xesr2_q
    perf_event_en <= perf_event_en_q
    cir_act <= lit(0, width: 1)
    ccr0_act <= ex3_ccr0_we
    ccr0_d <= ex3_ccr0_di
    ccr0_wen <= (ex3_spr_wd[16] & ex3_ccr0_we.replicate(1))
    ccr0_we_di <= ((ex3_spr_wd[8] & ccr0_wen) | (ccr0_we_q & (~ccr0_wen)))
    ccr0_we_d <= ((ccr0_we_di | ex3_wait) & (~pm_wake_up))
    ccr0_we <= cat(lit(0, width: 3), ccr0_we_q)
    ccr1_act <= ex3_ccr1_we
    ccr1_d <= ex3_ccr1_di
    ccr2_act <= ex3_ccr2_we
    ccr2_d <= ex3_ccr2_di
    ccr4_act <= ex3_ccr4_we
    ccr4_d <= ex3_ccr4_di
    pir_act <= lit(1, width: 1)
    pvr_act <= lit(1, width: 1)
    version <= cat(lit(0, width: 8), spr_pvr_version_dc)
    revision <= cat(lit(0, width: 4), spr_pvr_revision_dc, lit(0, width: 4), spr_pvr_revision_minor_dc)
    tb_update_pulse <= (tb_update_pulse_q ^ tb_update_pulse_1_q)
    timer_div_act <= (tb_update_enable_q & (tb_update_pulse | (~spr_xucr0_tcs)))
    timer_div_d <= (timer_div_q + lit(1, width: 5)).resize(5)
    timer_div <= ((timer_div_q ^ timer_div_d) & timer_div_act.replicate(5))
    timer_update_int <= case_expr(spr_xucr4_tcd, {
      0 => timer_div[0],
      1 => timer_div[2],
      2 => timer_div[3]
    }, default: timer_div[4], width: 1)
    timer_update <= timer_update_q
    tb_act_d <= (((~tb_dbg_dis_q) & (~reduce_or(tspr_cspr_freeze_timers))) & timer_update_int)
    tb_act <= tb_act_q
    tb_q <= cat(tbu_q, tbl_q)
    tb <= (tb_q + lit(1, width: 64)).resize(64)
    tbl_act <= (tb_act | ex3_tbl_we)
    tbl_d <= mux((ex3_tbl_we == lit(1, width: 1)), ex3_tbl_di, tb[31..0])
    tbu_act <= (tb_act | ex3_tbu_we)
    tbu_d <= mux((ex3_tbu_we == lit(1, width: 1)), ex3_tbu_di, tb[63..32])
    tenc_act <= lit(1, width: 1)
    tens_act <= (ex3_tenc_we | ex3_tens_we)
    tens_d <= mux((ex3_tenc_we == lit(1, width: 1)), (tens_q & (~ex3_tens_di)), (tens_q | ex3_tens_di))
    tensr_act <= lit(1, width: 1)
    tir_act <= lit(1, width: 1)
    xesr1_act <= ex3_xesr1_we
    xesr1_d <= ex3_xesr1_di
    xesr2_act <= ex3_xesr2_we
    xesr2_d <= ex3_xesr2_di
    set_xucr0_cslc_d <= (lq_xu_spr_xucr0_cslc_xuop | lq_xu_spr_xucr0_cslc_binv)
    set_xucr0_cul_d <= lq_xu_spr_xucr0_cul
    set_xucr0_clo_d <= lq_xu_spr_xucr0_clo
    xucr0_act <= (((ex3_xucr0_we | set_xucr0_cslc_q) | set_xucr0_cul_q) | set_xucr0_clo_q)
    xucr0_d <= cat(
      xucr0_di[25..3], (xucr0_di[2] | set_xucr0_cslc_q), (xucr0_di[1] | set_xucr0_cul_q),
      (xucr0_di[0] | set_xucr0_clo_q)
    )
    xucr0_di <= mux((ex3_xucr0_we == lit(1, width: 1)), ex3_xucr0_di, xucr0_q)
    xucr4_act <= ex3_xucr4_we
    xucr4_d <= ex3_xucr4_di
    cspr_tspr_ex2_tid <= ex2_tid
    cspr_tspr_ex1_instr <= ex1_instr_q
    cspr_tspr_dec_dbg_dis <= dec_dbg_dis_q
    reset_wd_complete <= pc_xu_reset_wd_complete_q
    reset_3_complete <= pc_xu_reset_3_complete_q
    reset_2_complete <= pc_xu_reset_2_complete_q
    reset_1_complete <= pc_xu_reset_1_complete_q
    ex1_aspr_tid_d <= ex0_tid
    cspr_aspr_ex3_we <= ((ex3_spr_we & ex3_aspr_we_q) | reduce_or(ex5_sprg_ce_q))
    cspr_aspr_ex3_waddr <= cat(ex3_aspr_addr_q, ex3_tid_q)
    cspr_aspr_ex1_re <= (ex1_aspr_re_0_0 & ex1_aspr_act_q)
    cspr_aspr_ex1_raddr <= cat(ex1_aspr_addr, ex1_aspr_tid_q)
    xu_slowspr_val_out <= ex4_sspr_val_q
    xu_slowspr_rw_out <= (~ex3_is_mtspr_q)
    xu_slowspr_etid_out <= ex3_tid_q
    xu_slowspr_addr_out <= cat(ex3_instr_q[4..0], ex3_instr_q[9..5])
    xu_slowspr_data_out <= ex3_spr_wd[71..8]
    ac_an_dcr_act <= lit(0, width: 1)
    ac_an_dcr_val <= lit(0, width: 1)
    ac_an_dcr_read <= lit(0, width: 1)
    ac_an_dcr_user <= lit(0, width: 1)
    ac_an_dcr_etid <= lit(0, width: 2)
    ac_an_dcr_addr <= lit(0, width: 10)
    ac_an_dcr_data <= lit(0, width: 64)
    spr_dec_ex4_spr_hypv <= ex4_hypv_spr_q
    spr_dec_ex4_spr_illeg <= ex4_illeg_spr_q
    spr_dec_ex4_spr_priv <= ex4_priv_spr_q
    spr_dec_ex4_np1_flush <= ((ex4_np1_flush_q | ex4_wait_flush_q) | reduce_or(ex4_sprg_ue))
    dbell_pir_match <= (lq_xu_dbell_pirtag_q[13..2] == cat(tidn[13..10], an_ac_coreid_q))
    cspr_tspr_dbell_pirtag <= lq_xu_dbell_pirtag_q
    dbell_thread_0_tid <= lit(0, width: 2)
    dbell_pir_thread <= (lq_xu_dbell_pirtag_q[1..0] == dbell_thread_0_tid)
    set_dbell <= (((lq_xu_dbell_val_q & (lq_xu_dbell_type_q == lit(0, width: 5))) & lq_xu_dbell_lpid_match_q) & (lq_xu_dbell_brdcast_q | (dbell_pir_match & dbell_pir_thread)))
    set_cdbell <= (((lq_xu_dbell_val_q & (lq_xu_dbell_type_q == lit(1, width: 5))) & lq_xu_dbell_lpid_match_q) & (lq_xu_dbell_brdcast_q | (dbell_pir_match & dbell_pir_thread)))
    set_gdbell <= (((lq_xu_dbell_val_q & (lq_xu_dbell_type_q == lit(2, width: 5))) & lq_xu_dbell_lpid_match_q) & (lq_xu_dbell_brdcast_q | tspr_cspr_gpir_match))
    set_gcdbell <= (((lq_xu_dbell_val_q & (lq_xu_dbell_type_q == lit(3, width: 5))) & lq_xu_dbell_lpid_match_q) & (lq_xu_dbell_brdcast_q | tspr_cspr_gpir_match))
    set_gmcdbell <= (((lq_xu_dbell_val_q & (lq_xu_dbell_type_q == lit(4, width: 5))) & lq_xu_dbell_lpid_match_q) & (lq_xu_dbell_brdcast_q | tspr_cspr_gpir_match))
    clr_dbell <= (((ex3_spr_we & ex3_tid) & ex3_is_msgclr_q) & (ex3_spr_wd[39..35] == lit(0, width: 5)))
    clr_cdbell <= (((ex3_spr_we & ex3_tid) & ex3_is_msgclr_q) & (ex3_spr_wd[39..35] == lit(1, width: 5)))
    clr_gdbell <= (((ex3_spr_we & ex3_tid) & ex3_is_msgclr_q) & (ex3_spr_wd[39..35] == lit(2, width: 5)))
    clr_gcdbell <= (((ex3_spr_we & ex3_tid) & ex3_is_msgclr_q) & (ex3_spr_wd[39..35] == lit(3, width: 5)))
    clr_gmcdbell <= (((ex3_spr_we & ex3_tid) & ex3_is_msgclr_q) & (ex3_spr_wd[39..35] == lit(4, width: 5)))
    dbell_present_d <= (set_dbell | (dbell_present_q & (~(clr_dbell | cpl_dbell_taken_q))))
    cdbell_present_d <= (set_cdbell | (cdbell_present_q & (~(clr_cdbell | cpl_cdbell_taken_q))))
    gdbell_present_d <= (set_gdbell | (gdbell_present_q & (~(clr_gdbell | cpl_gdbell_taken_q))))
    gcdbell_present_d <= (set_gcdbell | (gcdbell_present_q & (~(clr_gcdbell | cpl_gcdbell_taken_q))))
    gmcdbell_present_d <= (set_gmcdbell | (gmcdbell_present_q & (~(clr_gmcdbell | cpl_gmcdbell_taken_q))))
    dbell_interrupt <= ((dbell_present_q & base_mask) & (tspr_msr_ee | tspr_msr_gs))
    cdbell_interrupt <= ((cdbell_present_q & crit_mask) & (tspr_msr_ce | tspr_msr_gs))
    gdbell_interrupt <= (((gdbell_present_q & base_mask) & tspr_msr_ee) & tspr_msr_gs)
    gcdbell_interrupt <= (((gcdbell_present_q & crit_mask) & tspr_msr_ce) & tspr_msr_gs)
    gmcdbell_interrupt <= (((gmcdbell_present_q & crit_mask) & tspr_msr_me) & tspr_msr_gs)
    xu_iu_dbell_interrupt <= ((~power_savings_on_q.replicate(1)) & dbell_interrupt_q)
    xu_iu_cdbell_interrupt <= ((~power_savings_on_q.replicate(1)) & cdbell_interrupt_q)
    xu_iu_gdbell_interrupt <= ((~power_savings_on_q.replicate(1)) & gdbell_interrupt_q)
    xu_iu_gcdbell_interrupt <= ((~power_savings_on_q.replicate(1)) & gcdbell_interrupt_q)
    xu_iu_gmcdbell_interrupt <= ((~power_savings_on_q.replicate(1)) & gmcdbell_interrupt_q)
    cspr_debug0 <= lit(0, width: 40)
    cspr_debug1 <= lit(0, width: 64)
    ex3_eccchk_syn_b <= (~ex3_eccchk_syn)
    encorr <= lit(1, width: 1)
    ex4_sprg_ue_d <= ((reduce_or(ex3_val_rd_q) & reduce_or(ex3_aspr_re_q)) & ex3_sprg_ue)
    ex4_sprg_ce_d <= ((reduce_or(ex3_val_rd_q) & reduce_or(ex3_aspr_re_q)) & ex3_sprg_ce).replicate(9)
    ex3_tspr_rt <= tspr_cspr_ex3_tspr_rt
    ex3_cspr_rt <= (ex3_cspr_rt_q & (~(ex3_sspr_wr_val_q | ex3_sspr_rd_val_q)).replicate(64))
    ex3_spr_rt <= (ex3_tspr_rt | ex3_cspr_rt)
    spr_xu_ex4_rd_data <= (ex4_spr_rt_q | ex4_aspr_rt)
    _ex2_cspr_rt_7 = (cat(tidn[63..32], ccr0_q, tidn[29..12], lit(0, width: 4), tidn[7..4], ccr0_we) & ex2_ccr0_re.replicate(64))
    _ex2_cspr_rt_8 = cat(
      tidn[63..32], tidn[31..30], ccr1_q[23..18], tidn[23..22], ccr1_q[17..12], tidn[15..14],
      ccr1_q[11..6], tidn[7..6], ccr1_q[5..0]
    )
    _ex2_cspr_rt_9 = cat(
      tidn[63..32], ccr2_q[31], ccr2_q[30], ccr2_q[29], ccr2_q[28..20], ccr2_q[19], ccr2_q[18..10],
      ccr2_q[9], ccr2_q[8], ccr2_q[7..4], ccr2_q[3], ccr2_q[2], ccr2_q[1], ccr2_q[0]
    )
    _ex2_cspr_rt_10 = ((_ex2_cspr_rt_7 | (_ex2_cspr_rt_8 & ex2_ccr1_re.replicate(64))) | (_ex2_cspr_rt_9 & ex2_ccr2_re.replicate(64)))
    _ex2_cspr_rt_11 = ((_ex2_cspr_rt_10 | (cat(tidn[63..32], tidn[31..1], ccr4_q) & ex2_ccr4_re.replicate(64))) | (cir_do[63..0] & ex2_cir_re.replicate(64)))
    _ex2_cspr_rt_12 = (_ex2_cspr_rt_11 | (cat(tidn[63..32], tidn[31..10], an_ac_coreid_q, ex2_tid_q) & ex2_pir_re.replicate(64)))
    _ex2_cspr_rt_13 = ((_ex2_cspr_rt_12 | (pvr_do[63..0] & ex2_pvr_re.replicate(64))) | (cat(tbu_q, tbl_q) & ex2_tb_re.replicate(64)))
    _ex2_cspr_rt_14 = ((_ex2_cspr_rt_13 | (cat(tidn[63..32], tbu_q) & ex2_tbu_re.replicate(64))) | (cat(tidn[62..0], tens_q) & ex2_tenc_re.replicate(64)))
    _ex2_cspr_rt_15 = ((_ex2_cspr_rt_14 | (cat(tidn[62..0], tens_q) & ex2_tens_re.replicate(64))) | (cat(tidn[62..0], spr_tensr) & ex2_tensr_re.replicate(64)))
    _ex2_cspr_rt_16 = cat(
      tidn[63..32], xesr1_q[31..28], xesr1_q[27..24], xesr1_q[23..20], xesr1_q[19..16],
      xesr1_q[15..12], xesr1_q[11..8], xesr1_q[7..4], xesr1_q[3..0]
    )
    _ex2_cspr_rt_17 = ((_ex2_cspr_rt_15 | (cat(tidn[63..32], tidn[31..2], ex2_tid_q) & ex2_tir_re.replicate(64))) | (_ex2_cspr_rt_16 & ex2_xesr1_re.replicate(64)))
    _ex2_cspr_rt_18 = cat(
      tidn[63..32], xesr2_q[31..28], xesr2_q[27..24], xesr2_q[23..20], xesr2_q[19..16],
      xesr2_q[15..12], xesr2_q[11..8], xesr2_q[7..4], xesr2_q[3..0]
    )
    _ex2_cspr_rt_19 = cat(
      tidn[63..32], xucr0_q[25..21], xucr0_q[20..17], xucr0_q[16], xucr0_q[15], tidn[20..16],
      xucr0_q[14], xucr0_q[13], xucr0_q[12], xucr0_q[11], xucr0_q[10], xucr0_q[9], xucr0_q[8],
      xucr0_q[7], xucr0_q[6], xucr0_q[5], xucr0_q[4], xucr0_q[3], xucr0_q[2], xucr0_q[1], xucr0_q[0],
      lit(0, width: 1)
    )
    _ex2_cspr_rt_20 = ((_ex2_cspr_rt_17 | (_ex2_cspr_rt_18 & ex2_xesr2_re.replicate(64))) | (_ex2_cspr_rt_19 & ex2_xucr0_re.replicate(64)))
    _ex2_cspr_rt_21 = (cat(tidn[63..32], tidn[31..18], xucr4_q[3], xucr4_q[2], tidn[15..8], xucr4_q[1..0], tidn[5..0]) & ex2_xucr4_re.replicate(64))
    ex2_cspr_rt <= (_ex2_cspr_rt_20 | _ex2_cspr_rt_21)
    ex3_ccr0_wdec <= (ex3_instr == lit(0x21f, width: 10))
    ex3_ccr1_wdec <= (ex3_instr == lit(0x23f, width: 10))
    ex3_ccr2_wdec <= (ex3_instr == lit(0x25f, width: 10))
    ex3_ccr4_wdec <= (ex3_instr == lit(0x2da, width: 10))
    ex3_tbl_wdec <= (ex3_instr == lit(0x388, width: 10))
    ex3_tbu_wdec <= (ex3_instr == lit(0x3a8, width: 10))
    ex3_tenc_wdec <= (ex3_instr == lit(0x2ed, width: 10))
    ex3_tens_wdec <= (ex3_instr == lit(0x2cd, width: 10))
    ex3_xesr1_wdec <= (ex3_instr == lit(0x2dc, width: 10))
    ex3_xesr2_wdec <= (ex3_instr == lit(0x2fc, width: 10))
    ex3_xucr0_wdec <= (ex3_instr == lit(0x2df, width: 10))
    ex3_xucr4_wdec <= (ex3_instr == lit(0x2ba, width: 10))
    ex3_ccr0_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_ccr0_wdec)
    ex3_ccr1_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_ccr1_wdec)
    ex3_ccr2_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_ccr2_wdec)
    ex3_ccr4_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_ccr4_wdec)
    ex3_tbl_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_tbl_wdec)
    ex3_tbu_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_tbu_wdec)
    ex3_tenc_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_tenc_wdec)
    ex3_tens_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_tens_wdec)
    ex3_xesr1_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_xesr1_wdec)
    ex3_xesr2_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_xesr2_wdec)
    ex3_xucr0_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_xucr0_wdec)
    ex3_xucr4_we <= ((ex3_spr_we & ex3_is_mtspr) & ex3_xucr4_wdec)
    ex1_gsprg0_rdec <= (ex1_instr == lit(0x20b, width: 10))
    ex1_gsprg1_rdec <= (ex1_instr == lit(0x22b, width: 10))
    ex1_gsprg2_rdec <= (ex1_instr == lit(0x24b, width: 10))
    ex1_gsprg3_rdec <= (ex1_instr == lit(0x26b, width: 10))
    ex1_sprg0_rdec <= (ex1_instr == lit(0x208, width: 10))
    ex1_sprg1_rdec <= (ex1_instr == lit(0x228, width: 10))
    ex1_sprg2_rdec <= (ex1_instr == lit(0x248, width: 10))
    ex1_sprg3_rdec <= ((ex1_instr == lit(0x268, width: 10)) | (ex1_instr == lit(104, width: 10)))
    ex1_sprg4_rdec <= ((ex1_instr == lit(0x288, width: 10)) | (ex1_instr == lit(136, width: 10)))
    ex1_sprg5_rdec <= ((ex1_instr == lit(0x2a8, width: 10)) | (ex1_instr == lit(168, width: 10)))
    ex1_sprg6_rdec <= ((ex1_instr == lit(0x2c8, width: 10)) | (ex1_instr == lit(200, width: 10)))
    ex1_sprg7_rdec <= ((ex1_instr == lit(0x2e8, width: 10)) | (ex1_instr == lit(232, width: 10)))
    ex1_sprg8_rdec <= (ex1_instr == lit(0x392, width: 10))
    ex1_vrsave_rdec <= (ex1_instr == lit(8, width: 10))
    ex1_gsprg0_re <= (ex1_gsprg0_rdec | (ex1_sprg0_rdec & ex1_msr_gs_q))
    ex1_gsprg1_re <= (ex1_gsprg1_rdec | (ex1_sprg1_rdec & ex1_msr_gs_q))
    ex1_gsprg2_re <= (ex1_gsprg2_rdec | (ex1_sprg2_rdec & ex1_msr_gs_q))
    ex1_gsprg3_re <= (ex1_gsprg3_rdec | (ex1_sprg3_rdec & ex1_msr_gs_q))
    ex1_sprg0_re <= (ex1_sprg0_rdec & (~ex1_msr_gs_q))
    ex1_sprg1_re <= (ex1_sprg1_rdec & (~ex1_msr_gs_q))
    ex1_sprg2_re <= (ex1_sprg2_rdec & (~ex1_msr_gs_q))
    ex1_sprg3_re <= (ex1_sprg3_rdec & (~ex1_msr_gs_q))
    ex1_sprg4_re <= ex1_sprg4_rdec
    ex1_sprg5_re <= ex1_sprg5_rdec
    ex1_sprg6_re <= ex1_sprg6_rdec
    ex1_sprg7_re <= ex1_sprg7_rdec
    ex1_sprg8_re <= ex1_sprg8_rdec
    ex1_vrsave_re <= ex1_vrsave_rdec
    _ex1_aspr_addr_22 = ((lit(0, width: 4) & ex1_gsprg0_re.replicate(4)) | (lit(1, width: 4) & ex1_gsprg1_re.replicate(4)))
    _ex1_aspr_addr_23 = ((_ex1_aspr_addr_22 | (lit(2, width: 4) & ex1_gsprg2_re.replicate(4))) | (lit(3, width: 4) & ex1_gsprg3_re.replicate(4)))
    _ex1_aspr_addr_24 = ((_ex1_aspr_addr_23 | (lit(4, width: 4) & ex1_sprg0_re.replicate(4))) | (lit(5, width: 4) & ex1_sprg1_re.replicate(4)))
    _ex1_aspr_addr_25 = ((_ex1_aspr_addr_24 | (lit(6, width: 4) & ex1_sprg2_re.replicate(4))) | (lit(7, width: 4) & ex1_sprg3_re.replicate(4)))
    _ex1_aspr_addr_26 = ((_ex1_aspr_addr_25 | (lit(8, width: 4) & ex1_sprg4_re.replicate(4))) | (lit(9, width: 4) & ex1_sprg5_re.replicate(4)))
    _ex1_aspr_addr_27 = ((_ex1_aspr_addr_26 | (lit(10, width: 4) & ex1_sprg6_re.replicate(4))) | (lit(11, width: 4) & ex1_sprg7_re.replicate(4)))
    ex1_aspr_addr <= ((_ex1_aspr_addr_27 | (lit(12, width: 4) & ex1_sprg8_re.replicate(4))) | (lit(13, width: 4) & ex1_vrsave_re.replicate(4)))
    ex2_inj_ecc <= (reduce_or((inj_sprg_ecc_q & ex2_tid)) & (~ex4_sprg_ce_q[8]))
    ex3_aspr_addr_d <= mux((ex4_sprg_ce_q[0] == lit(1, width: 1)), ex4_aspr_ce_addr_q, ex2_aspr_addr)
    ex2_eccgen_data <= cat(ex2_rt, tidn[63..56])
    ex2_is_mfsspr_b <= (~ex2_sspr_rd_val)
    ex2_aspr_addr_act <= (exx_act_data_1_1 | ex4_sprg_ce_q[8])
    ex3_rt_act <= (exx_act_data_1_1 | ex4_sprg_ce_q[8])
    ex3_rt_d <= cat((ex2_rt_inj & ex2_is_mfsspr_b.replicate(64)), ex2_eccgen_syn)
    ex4_sprg_ue <= (ex4_val_q & ex4_sprg_ue_q.replicate(1))
    ex4_sprg_ce <= (ex4_val_q & ex4_sprg_ce_q[8].replicate(1))
    ex3_aspr_we_d <= (reduce_or(ex2_val) & ex2_aspr_we)
    _ex2_aspr_we_28 = (((((ex2_gsprg0_we | ex2_gsprg1_we) | ex2_gsprg2_we) | ex2_gsprg3_we) | ex2_sprg0_we) | ex2_sprg1_we)
    _ex2_aspr_we_29 = (((((_ex2_aspr_we_28 | ex2_sprg2_we) | ex2_sprg3_we) | ex2_sprg4_we) | ex2_sprg5_we) | ex2_sprg6_we)
    ex2_aspr_we <= (ex2_is_mtspr_q & (((_ex2_aspr_we_29 | ex2_sprg7_we) | ex2_sprg8_we) | ex2_vrsave_we))
    ex2_gsprg0_wdec <= (ex2_instr == lit(0x20b, width: 10))
    ex2_gsprg1_wdec <= (ex2_instr == lit(0x22b, width: 10))
    ex2_gsprg2_wdec <= (ex2_instr == lit(0x24b, width: 10))
    ex2_gsprg3_wdec <= (ex2_instr == lit(0x26b, width: 10))
    ex2_sprg0_wdec <= (ex2_instr == lit(0x208, width: 10))
    ex2_sprg1_wdec <= (ex2_instr == lit(0x228, width: 10))
    ex2_sprg2_wdec <= (ex2_instr == lit(0x248, width: 10))
    ex2_sprg3_wdec <= (ex2_instr == lit(0x268, width: 10))
    ex2_sprg4_wdec <= (ex2_instr == lit(0x288, width: 10))
    ex2_sprg5_wdec <= (ex2_instr == lit(0x2a8, width: 10))
    ex2_sprg6_wdec <= (ex2_instr == lit(0x2c8, width: 10))
    ex2_sprg7_wdec <= (ex2_instr == lit(0x2e8, width: 10))
    ex2_sprg8_wdec <= (ex2_instr == lit(0x392, width: 10))
    ex2_vrsave_wdec <= (ex2_instr == lit(8, width: 10))
    ex2_gsprg0_we <= (ex2_gsprg0_wdec | (ex2_sprg0_wdec & ex2_msr_gs_q))
    ex2_gsprg1_we <= (ex2_gsprg1_wdec | (ex2_sprg1_wdec & ex2_msr_gs_q))
    ex2_gsprg2_we <= (ex2_gsprg2_wdec | (ex2_sprg2_wdec & ex2_msr_gs_q))
    ex2_gsprg3_we <= (ex2_gsprg3_wdec | (ex2_sprg3_wdec & ex2_msr_gs_q))
    ex2_sprg0_we <= (ex2_sprg0_wdec & (~ex2_msr_gs_q))
    ex2_sprg1_we <= (ex2_sprg1_wdec & (~ex2_msr_gs_q))
    ex2_sprg2_we <= (ex2_sprg2_wdec & (~ex2_msr_gs_q))
    ex2_sprg3_we <= (ex2_sprg3_wdec & (~ex2_msr_gs_q))
    ex2_sprg4_we <= ex2_sprg4_wdec
    ex2_sprg5_we <= ex2_sprg5_wdec
    ex2_sprg6_we <= ex2_sprg6_wdec
    ex2_sprg7_we <= ex2_sprg7_wdec
    ex2_sprg8_we <= ex2_sprg8_wdec
    ex2_vrsave_we <= ex2_vrsave_wdec
    _ex2_aspr_addr_30 = ((lit(0, width: 4) & ex2_gsprg0_we.replicate(4)) | (lit(1, width: 4) & ex2_gsprg1_we.replicate(4)))
    _ex2_aspr_addr_31 = ((_ex2_aspr_addr_30 | (lit(2, width: 4) & ex2_gsprg2_we.replicate(4))) | (lit(3, width: 4) & ex2_gsprg3_we.replicate(4)))
    _ex2_aspr_addr_32 = ((_ex2_aspr_addr_31 | (lit(4, width: 4) & ex2_sprg0_we.replicate(4))) | (lit(5, width: 4) & ex2_sprg1_we.replicate(4)))
    _ex2_aspr_addr_33 = ((_ex2_aspr_addr_32 | (lit(6, width: 4) & ex2_sprg2_we.replicate(4))) | (lit(7, width: 4) & ex2_sprg3_we.replicate(4)))
    _ex2_aspr_addr_34 = ((_ex2_aspr_addr_33 | (lit(8, width: 4) & ex2_sprg4_we.replicate(4))) | (lit(9, width: 4) & ex2_sprg5_we.replicate(4)))
    _ex2_aspr_addr_35 = ((_ex2_aspr_addr_34 | (lit(10, width: 4) & ex2_sprg6_we.replicate(4))) | (lit(11, width: 4) & ex2_sprg7_we.replicate(4)))
    ex2_aspr_addr <= ((_ex2_aspr_addr_35 | (lit(12, width: 4) & ex2_sprg8_we.replicate(4))) | (lit(13, width: 4) & ex2_vrsave_we.replicate(4)))
    ex2_acop_rdec <= (ex2_instr == lit(0x3e0, width: 10))
    ex2_axucr0_rdec <= (ex2_instr == lit(0x21e, width: 10))
    ex2_cpcr0_rdec <= (ex2_instr == lit(0x219, width: 10))
    ex2_cpcr1_rdec <= (ex2_instr == lit(0x239, width: 10))
    ex2_cpcr2_rdec <= (ex2_instr == lit(0x259, width: 10))
    ex2_cpcr3_rdec <= (ex2_instr == lit(0x299, width: 10))
    ex2_cpcr4_rdec <= (ex2_instr == lit(0x2b9, width: 10))
    ex2_cpcr5_rdec <= (ex2_instr == lit(0x2d9, width: 10))
    ex2_dac1_rdec <= (ex2_instr == lit(0x389, width: 10))
    ex2_dac2_rdec <= (ex2_instr == lit(0x3a9, width: 10))
    ex2_dac3_rdec <= (ex2_instr == lit(0x23a, width: 10))
    ex2_dac4_rdec <= (ex2_instr == lit(0x25a, width: 10))
    ex2_dbcr2_rdec <= (ex2_instr == lit(0x2c9, width: 10))
    ex2_dbcr3_rdec <= (ex2_instr == lit(0x21a, width: 10))
    ex2_dscr_rdec <= (ex2_instr == lit(0x220, width: 10))
    ex2_dvc1_rdec <= (ex2_instr == lit(0x3c9, width: 10))
    ex2_dvc2_rdec <= (ex2_instr == lit(0x3e9, width: 10))
    ex2_eheir_rdec <= (ex2_instr == lit(0x281, width: 10))
    ex2_eplc_rdec <= (ex2_instr == lit(0x27d, width: 10))
    ex2_epsc_rdec <= (ex2_instr == lit(0x29d, width: 10))
    ex2_eptcfg_rdec <= (ex2_instr == lit(0x3ca, width: 10))
    ex2_givpr_rdec <= (ex2_instr == lit(0x3ed, width: 10))
    ex2_hacop_rdec <= (ex2_instr == lit(0x3ea, width: 10))
    ex2_iac1_rdec <= (ex2_instr == lit(0x309, width: 10))
    ex2_iac2_rdec <= (ex2_instr == lit(0x329, width: 10))
    ex2_iac3_rdec <= (ex2_instr == lit(0x349, width: 10))
    ex2_iac4_rdec <= (ex2_instr == lit(0x369, width: 10))
    ex2_immr_rdec <= (ex2_instr == lit(0x23b, width: 10))
    ex2_imr_rdec <= (ex2_instr == lit(0x21b, width: 10))
    ex2_iucr0_rdec <= (ex2_instr == lit(0x27f, width: 10))
    ex2_iucr1_rdec <= (ex2_instr == lit(0x27b, width: 10))
    ex2_iucr2_rdec <= (ex2_instr == lit(0x29b, width: 10))
    ex2_iudbg0_rdec <= (ex2_instr == lit(0x31b, width: 10))
    ex2_iudbg1_rdec <= (ex2_instr == lit(0x33b, width: 10))
    ex2_iudbg2_rdec <= (ex2_instr == lit(0x35b, width: 10))
    ex2_iulfsr_rdec <= (ex2_instr == lit(0x37b, width: 10))
    ex2_iullcr_rdec <= (ex2_instr == lit(0x39b, width: 10))
    ex2_ivpr_rdec <= (ex2_instr == lit(0x3e1, width: 10))
    ex2_lesr1_rdec <= (ex2_instr == lit(0x31c, width: 10))
    ex2_lesr2_rdec <= (ex2_instr == lit(0x33c, width: 10))
    ex2_lper_rdec <= (ex2_instr == lit(0x301, width: 10))
    ex2_lperu_rdec <= (ex2_instr == lit(0x321, width: 10))
    ex2_lpidr_rdec <= (ex2_instr == lit(0x24a, width: 10))
    ex2_lratcfg_rdec <= (ex2_instr == lit(0x2ca, width: 10))
    ex2_lratps_rdec <= (ex2_instr == lit(0x2ea, width: 10))
    ex2_lsucr0_rdec <= (ex2_instr == lit(0x279, width: 10))
    ex2_mas0_rdec <= (ex2_instr == lit(0x213, width: 10))
    ex2_mas0_mas1_rdec <= (ex2_instr == lit(0x2ab, width: 10))
    ex2_mas1_rdec <= (ex2_instr == lit(0x233, width: 10))
    ex2_mas2_rdec <= (ex2_instr == lit(0x253, width: 10))
    ex2_mas2u_rdec <= (ex2_instr == lit(0x2f3, width: 10))
    ex2_mas3_rdec <= (ex2_instr == lit(0x273, width: 10))
    ex2_mas4_rdec <= (ex2_instr == lit(0x293, width: 10))
    ex2_mas5_rdec <= (ex2_instr == lit(0x26a, width: 10))
    ex2_mas5_mas6_rdec <= (ex2_instr == lit(0x38a, width: 10))
    ex2_mas6_rdec <= (ex2_instr == lit(0x2d3, width: 10))
    ex2_mas7_rdec <= (ex2_instr == lit(0x21d, width: 10))
    ex2_mas7_mas3_rdec <= (ex2_instr == lit(0x28b, width: 10))
    ex2_mas8_rdec <= (ex2_instr == lit(0x2aa, width: 10))
    ex2_mas8_mas1_rdec <= (ex2_instr == lit(0x3aa, width: 10))
    ex2_mmucfg_rdec <= (ex2_instr == lit(0x2ff, width: 10))
    ex2_mmucr0_rdec <= (ex2_instr == lit(0x39f, width: 10))
    ex2_mmucr1_rdec <= (ex2_instr == lit(0x3bf, width: 10))
    ex2_mmucr2_rdec <= (ex2_instr == lit(0x3df, width: 10))
    ex2_mmucr3_rdec <= (ex2_instr == lit(0x3ff, width: 10))
    ex2_mmucsr0_rdec <= (ex2_instr == lit(0x29f, width: 10))
    ex2_pesr_rdec <= (ex2_instr == lit(0x3bb, width: 10))
    ex2_pid_rdec <= (ex2_instr == lit(0x201, width: 10))
    ex2_ppr32_rdec <= (ex2_instr == lit(92, width: 10))
    ex2_sramd_rdec <= (ex2_instr == lit(0x3db, width: 10))
    ex2_tlb0cfg_rdec <= (ex2_instr == lit(0x215, width: 10))
    ex2_tlb0ps_rdec <= (ex2_instr == lit(0x30a, width: 10))
    ex2_xucr2_rdec <= (ex2_instr == lit(0x31f, width: 10))
    ex2_xudbg0_rdec <= (ex2_instr == lit(0x2bb, width: 10))
    ex2_xudbg1_rdec <= (ex2_instr == lit(0x2db, width: 10))
    ex2_xudbg2_rdec <= (ex2_instr == lit(0x2fb, width: 10))
    ex2_acop_re <= ex2_acop_rdec
    ex2_axucr0_re <= ex2_axucr0_rdec
    ex2_cpcr0_re <= ex2_cpcr0_rdec
    ex2_cpcr1_re <= ex2_cpcr1_rdec
    ex2_cpcr2_re <= ex2_cpcr2_rdec
    ex2_cpcr3_re <= ex2_cpcr3_rdec
    ex2_cpcr4_re <= ex2_cpcr4_rdec
    ex2_cpcr5_re <= ex2_cpcr5_rdec
    ex2_dac1_re <= ex2_dac1_rdec
    ex2_dac2_re <= ex2_dac2_rdec
    ex2_dac3_re <= ex2_dac3_rdec
    ex2_dac4_re <= ex2_dac4_rdec
    ex2_dbcr2_re <= ex2_dbcr2_rdec
    ex2_dbcr3_re <= ex2_dbcr3_rdec
    ex2_dscr_re <= ex2_dscr_rdec
    ex2_dvc1_re <= ex2_dvc1_rdec
    ex2_dvc2_re <= ex2_dvc2_rdec
    ex2_eheir_re <= ex2_eheir_rdec
    ex2_eplc_re <= ex2_eplc_rdec
    ex2_epsc_re <= ex2_epsc_rdec
    ex2_eptcfg_re <= ex2_eptcfg_rdec
    ex2_givpr_re <= ex2_givpr_rdec
    ex2_hacop_re <= ex2_hacop_rdec
    ex2_iac1_re <= ex2_iac1_rdec
    ex2_iac2_re <= ex2_iac2_rdec
    ex2_iac3_re <= ex2_iac3_rdec
    ex2_iac4_re <= ex2_iac4_rdec
    ex2_immr_re <= ex2_immr_rdec
    ex2_imr_re <= ex2_imr_rdec
    ex2_iucr0_re <= ex2_iucr0_rdec
    ex2_iucr1_re <= ex2_iucr1_rdec
    ex2_iucr2_re <= ex2_iucr2_rdec
    ex2_iudbg0_re <= ex2_iudbg0_rdec
    ex2_iudbg1_re <= ex2_iudbg1_rdec
    ex2_iudbg2_re <= ex2_iudbg2_rdec
    ex2_iulfsr_re <= ex2_iulfsr_rdec
    ex2_iullcr_re <= ex2_iullcr_rdec
    ex2_ivpr_re <= ex2_ivpr_rdec
    ex2_lesr1_re <= ex2_lesr1_rdec
    ex2_lesr2_re <= ex2_lesr2_rdec
    ex2_lper_re <= ex2_lper_rdec
    ex2_lperu_re <= ex2_lperu_rdec
    ex2_lpidr_re <= ex2_lpidr_rdec
    ex2_lratcfg_re <= ex2_lratcfg_rdec
    ex2_lratps_re <= ex2_lratps_rdec
    ex2_lsucr0_re <= ex2_lsucr0_rdec
    ex2_mas0_re <= ex2_mas0_rdec
    ex2_mas0_mas1_re <= ex2_mas0_mas1_rdec
    ex2_mas1_re <= ex2_mas1_rdec
    ex2_mas2_re <= ex2_mas2_rdec
    ex2_mas2u_re <= ex2_mas2u_rdec
    ex2_mas3_re <= ex2_mas3_rdec
    ex2_mas4_re <= ex2_mas4_rdec
    ex2_mas5_re <= ex2_mas5_rdec
    ex2_mas5_mas6_re <= ex2_mas5_mas6_rdec
    ex2_mas6_re <= ex2_mas6_rdec
    ex2_mas7_re <= ex2_mas7_rdec
    ex2_mas7_mas3_re <= ex2_mas7_mas3_rdec
    ex2_mas8_re <= ex2_mas8_rdec
    ex2_mas8_mas1_re <= ex2_mas8_mas1_rdec
    ex2_mmucfg_re <= ex2_mmucfg_rdec
    ex2_mmucr0_re <= ex2_mmucr0_rdec
    ex2_mmucr1_re <= ex2_mmucr1_rdec
    ex2_mmucr2_re <= ex2_mmucr2_rdec
    ex2_mmucr3_re <= ex2_mmucr3_rdec
    ex2_mmucsr0_re <= ex2_mmucsr0_rdec
    ex2_pesr_re <= ex2_pesr_rdec
    ex2_pid_re <= ex2_pid_rdec
    ex2_ppr32_re <= ex2_ppr32_rdec
    ex2_sramd_re <= ex2_sramd_rdec
    ex2_tlb0cfg_re <= ex2_tlb0cfg_rdec
    ex2_tlb0ps_re <= ex2_tlb0ps_rdec
    ex2_xucr2_re <= ex2_xucr2_rdec
    ex2_xudbg0_re <= ex2_xudbg0_rdec
    ex2_xudbg1_re <= ex2_xudbg1_rdec
    ex2_xudbg2_re <= ex2_xudbg2_rdec
    ex2_acop_wdec <= ex2_acop_rdec
    ex2_axucr0_wdec <= ex2_axucr0_rdec
    ex2_cpcr0_wdec <= ex2_cpcr0_rdec
    ex2_cpcr1_wdec <= ex2_cpcr1_rdec
    ex2_cpcr2_wdec <= ex2_cpcr2_rdec
    ex2_cpcr3_wdec <= ex2_cpcr3_rdec
    ex2_cpcr4_wdec <= ex2_cpcr4_rdec
    ex2_cpcr5_wdec <= ex2_cpcr5_rdec
    ex2_dac1_wdec <= ex2_dac1_rdec
    ex2_dac2_wdec <= ex2_dac2_rdec
    ex2_dac3_wdec <= ex2_dac3_rdec
    ex2_dac4_wdec <= ex2_dac4_rdec
    ex2_dbcr2_wdec <= ex2_dbcr2_rdec
    ex2_dbcr3_wdec <= ex2_dbcr3_rdec
    ex2_dscr_wdec <= ex2_dscr_rdec
    ex2_dvc1_wdec <= ex2_dvc1_rdec
    ex2_dvc2_wdec <= ex2_dvc2_rdec
    ex2_eheir_wdec <= ex2_eheir_rdec
    ex2_eplc_wdec <= ex2_eplc_rdec
    ex2_epsc_wdec <= ex2_epsc_rdec
    ex2_givpr_wdec <= (ex2_instr == lit(0x3ed, width: 10))
    ex2_hacop_wdec <= (ex2_instr == lit(0x3ea, width: 10))
    ex2_iac1_wdec <= ex2_iac1_rdec
    ex2_iac2_wdec <= ex2_iac2_rdec
    ex2_iac3_wdec <= ex2_iac3_rdec
    ex2_iac4_wdec <= ex2_iac4_rdec
    ex2_immr_wdec <= ex2_immr_rdec
    ex2_imr_wdec <= ex2_imr_rdec
    ex2_iucr0_wdec <= ex2_iucr0_rdec
    ex2_iucr1_wdec <= ex2_iucr1_rdec
    ex2_iucr2_wdec <= ex2_iucr2_rdec
    ex2_iudbg0_wdec <= ex2_iudbg0_rdec
    ex2_iulfsr_wdec <= ex2_iulfsr_rdec
    ex2_iullcr_wdec <= ex2_iullcr_rdec
    ex2_ivpr_wdec <= ex2_ivpr_rdec
    ex2_lesr1_wdec <= ex2_lesr1_rdec
    ex2_lesr2_wdec <= ex2_lesr2_rdec
    ex2_lper_wdec <= ex2_lper_rdec
    ex2_lperu_wdec <= ex2_lperu_rdec
    ex2_lpidr_wdec <= ex2_lpidr_rdec
    ex2_lsucr0_wdec <= ex2_lsucr0_rdec
    ex2_mas0_wdec <= ex2_mas0_rdec
    ex2_mas0_mas1_wdec <= ex2_mas0_mas1_rdec
    ex2_mas1_wdec <= ex2_mas1_rdec
    ex2_mas2_wdec <= ex2_mas2_rdec
    ex2_mas2u_wdec <= ex2_mas2u_rdec
    ex2_mas3_wdec <= ex2_mas3_rdec
    ex2_mas4_wdec <= ex2_mas4_rdec
    ex2_mas5_wdec <= ex2_mas5_rdec
    ex2_mas5_mas6_wdec <= ex2_mas5_mas6_rdec
    ex2_mas6_wdec <= ex2_mas6_rdec
    ex2_mas7_wdec <= ex2_mas7_rdec
    ex2_mas7_mas3_wdec <= ex2_mas7_mas3_rdec
    ex2_mas8_wdec <= ex2_mas8_rdec
    ex2_mas8_mas1_wdec <= ex2_mas8_mas1_rdec
    ex2_mmucr0_wdec <= ex2_mmucr0_rdec
    ex2_mmucr1_wdec <= ex2_mmucr1_rdec
    ex2_mmucr2_wdec <= ex2_mmucr2_rdec
    ex2_mmucr3_wdec <= ex2_mmucr3_rdec
    ex2_mmucsr0_wdec <= ex2_mmucsr0_rdec
    ex2_pesr_wdec <= ex2_pesr_rdec
    ex2_pid_wdec <= ex2_pid_rdec
    ex2_ppr32_wdec <= ex2_ppr32_rdec
    ex2_xucr2_wdec <= ex2_xucr2_rdec
    ex2_xudbg0_wdec <= ex2_xudbg0_rdec
    ex2_acop_we <= ex2_acop_wdec
    ex2_axucr0_we <= ex2_axucr0_wdec
    ex2_cpcr0_we <= ex2_cpcr0_wdec
    ex2_cpcr1_we <= ex2_cpcr1_wdec
    ex2_cpcr2_we <= ex2_cpcr2_wdec
    ex2_cpcr3_we <= ex2_cpcr3_wdec
    ex2_cpcr4_we <= ex2_cpcr4_wdec
    ex2_cpcr5_we <= ex2_cpcr5_wdec
    ex2_dac1_we <= ex2_dac1_wdec
    ex2_dac2_we <= ex2_dac2_wdec
    ex2_dac3_we <= ex2_dac3_wdec
    ex2_dac4_we <= ex2_dac4_wdec
    ex2_dbcr2_we <= ex2_dbcr2_wdec
    ex2_dbcr3_we <= ex2_dbcr3_wdec
    ex2_dscr_we <= ex2_dscr_wdec
    ex2_dvc1_we <= ex2_dvc1_wdec
    ex2_dvc2_we <= ex2_dvc2_wdec
    ex2_eheir_we <= ex2_eheir_wdec
    ex2_eplc_we <= ex2_eplc_wdec
    ex2_epsc_we <= ex2_epsc_wdec
    ex2_givpr_we <= ex2_givpr_wdec
    ex2_hacop_we <= ex2_hacop_wdec
    ex2_iac1_we <= ex2_iac1_wdec
    ex2_iac2_we <= ex2_iac2_wdec
    ex2_iac3_we <= ex2_iac3_wdec
    ex2_iac4_we <= ex2_iac4_wdec
    ex2_immr_we <= ex2_immr_wdec
    ex2_imr_we <= ex2_imr_wdec
    ex2_iucr0_we <= ex2_iucr0_wdec
    ex2_iucr1_we <= ex2_iucr1_wdec
    ex2_iucr2_we <= ex2_iucr2_wdec
    ex2_iudbg0_we <= ex2_iudbg0_wdec
    ex2_iulfsr_we <= ex2_iulfsr_wdec
    ex2_iullcr_we <= ex2_iullcr_wdec
    ex2_ivpr_we <= ex2_ivpr_wdec
    ex2_lesr1_we <= ex2_lesr1_wdec
    ex2_lesr2_we <= ex2_lesr2_wdec
    ex2_lper_we <= ex2_lper_wdec
    ex2_lperu_we <= ex2_lperu_wdec
    ex2_lpidr_we <= ex2_lpidr_wdec
    ex2_lsucr0_we <= ex2_lsucr0_wdec
    ex2_mas0_we <= ex2_mas0_wdec
    ex2_mas0_mas1_we <= ex2_mas0_mas1_wdec
    ex2_mas1_we <= ex2_mas1_wdec
    ex2_mas2_we <= ex2_mas2_wdec
    ex2_mas2u_we <= ex2_mas2u_wdec
    ex2_mas3_we <= ex2_mas3_wdec
    ex2_mas4_we <= ex2_mas4_wdec
    ex2_mas5_we <= ex2_mas5_wdec
    ex2_mas5_mas6_we <= ex2_mas5_mas6_wdec
    ex2_mas6_we <= ex2_mas6_wdec
    ex2_mas7_we <= ex2_mas7_wdec
    ex2_mas7_mas3_we <= ex2_mas7_mas3_wdec
    ex2_mas8_we <= ex2_mas8_wdec
    ex2_mas8_mas1_we <= ex2_mas8_mas1_wdec
    ex2_mmucr0_we <= ex2_mmucr0_wdec
    ex2_mmucr1_we <= ex2_mmucr1_wdec
    ex2_mmucr2_we <= ex2_mmucr2_wdec
    ex2_mmucr3_we <= ex2_mmucr3_wdec
    ex2_mmucsr0_we <= ex2_mmucsr0_wdec
    ex2_pesr_we <= ex2_pesr_wdec
    ex2_pid_we <= ex2_pid_wdec
    ex2_ppr32_we <= ex2_ppr32_wdec
    ex2_xucr2_we <= ex2_xucr2_wdec
    ex2_xudbg0_we <= ex2_xudbg0_wdec
    ex2_slowspr_range_hypv <= (ex2_instr[9] & (ex2_instr[4..0] == lit(30, width: 5)))
    ex2_slowspr_range_priv <= ((ex2_instr[9] & (ex2_instr[4..0] == lit(28, width: 5))) & (~(ex2_xesr1_rdec | ex2_xesr2_rdec)))
    ex2_slowspr_range <= (ex2_slowspr_range_priv | ex2_slowspr_range_hypv)
    ex2_illeg_mftb <= (ex2_is_mftb_q & (~((ex2_instr[9..6] == lit(6, width: 4)) & (ex2_instr[4..0] == lit(8, width: 5)))))
    _ex2_sspr_wr_val_36 = (((((ex2_slowspr_range | ex2_acop_we) | ex2_axucr0_we) | ex2_cpcr0_we) | ex2_cpcr1_we) | ex2_cpcr2_we)
    _ex2_sspr_wr_val_37 = (((((_ex2_sspr_wr_val_36 | ex2_cpcr3_we) | ex2_cpcr4_we) | ex2_cpcr5_we) | ex2_dac1_we) | ex2_dac2_we)
    _ex2_sspr_wr_val_38 = (((((_ex2_sspr_wr_val_37 | ex2_dac3_we) | ex2_dac4_we) | ex2_dbcr2_we) | ex2_dbcr3_we) | ex2_dscr_we)
    _ex2_sspr_wr_val_39 = (((((_ex2_sspr_wr_val_38 | ex2_dvc1_we) | ex2_dvc2_we) | ex2_eheir_we) | ex2_eplc_we) | ex2_epsc_we)
    _ex2_sspr_wr_val_40 = (((((_ex2_sspr_wr_val_39 | ex2_givpr_we) | ex2_hacop_we) | ex2_iac1_we) | ex2_iac2_we) | ex2_iac3_we)
    _ex2_sspr_wr_val_41 = (((((_ex2_sspr_wr_val_40 | ex2_iac4_we) | ex2_immr_we) | ex2_imr_we) | ex2_iucr0_we) | ex2_iucr1_we)
    _ex2_sspr_wr_val_42 = (((((_ex2_sspr_wr_val_41 | ex2_iucr2_we) | ex2_iudbg0_we) | ex2_iulfsr_we) | ex2_iullcr_we) | ex2_ivpr_we)
    _ex2_sspr_wr_val_43 = (((((_ex2_sspr_wr_val_42 | ex2_lesr1_we) | ex2_lesr2_we) | ex2_lper_we) | ex2_lperu_we) | ex2_lpidr_we)
    _ex2_sspr_wr_val_44 = (((((_ex2_sspr_wr_val_43 | ex2_lsucr0_we) | ex2_mas0_we) | ex2_mas0_mas1_we) | ex2_mas1_we) | ex2_mas2_we)
    _ex2_sspr_wr_val_45 = (((((_ex2_sspr_wr_val_44 | ex2_mas2u_we) | ex2_mas3_we) | ex2_mas4_we) | ex2_mas5_we) | ex2_mas5_mas6_we)
    _ex2_sspr_wr_val_46 = (((((_ex2_sspr_wr_val_45 | ex2_mas6_we) | ex2_mas7_we) | ex2_mas7_mas3_we) | ex2_mas8_we) | ex2_mas8_mas1_we)
    _ex2_sspr_wr_val_47 = (((((_ex2_sspr_wr_val_46 | ex2_mmucr0_we) | ex2_mmucr1_we) | ex2_mmucr2_we) | ex2_mmucr3_we) | ex2_mmucsr0_we)
    _ex2_sspr_wr_val_48 = (((((_ex2_sspr_wr_val_47 | ex2_pesr_we) | ex2_pid_we) | ex2_ppr32_we) | ex2_xucr2_we) | ex2_xudbg0_we)
    ex2_sspr_wr_val <= (ex2_is_mtspr_q & _ex2_sspr_wr_val_48)
    _ex2_sspr_rd_val_49 = (((((ex2_slowspr_range | ex2_acop_re) | ex2_axucr0_re) | ex2_cpcr0_re) | ex2_cpcr1_re) | ex2_cpcr2_re)
    _ex2_sspr_rd_val_50 = (((((_ex2_sspr_rd_val_49 | ex2_cpcr3_re) | ex2_cpcr4_re) | ex2_cpcr5_re) | ex2_dac1_re) | ex2_dac2_re)
    _ex2_sspr_rd_val_51 = (((((_ex2_sspr_rd_val_50 | ex2_dac3_re) | ex2_dac4_re) | ex2_dbcr2_re) | ex2_dbcr3_re) | ex2_dscr_re)
    _ex2_sspr_rd_val_52 = (((((_ex2_sspr_rd_val_51 | ex2_dvc1_re) | ex2_dvc2_re) | ex2_eheir_re) | ex2_eplc_re) | ex2_epsc_re)
    _ex2_sspr_rd_val_53 = (((((_ex2_sspr_rd_val_52 | ex2_eptcfg_re) | ex2_givpr_re) | ex2_hacop_re) | ex2_iac1_re) | ex2_iac2_re)
    _ex2_sspr_rd_val_54 = (((((_ex2_sspr_rd_val_53 | ex2_iac3_re) | ex2_iac4_re) | ex2_immr_re) | ex2_imr_re) | ex2_iucr0_re)
    _ex2_sspr_rd_val_55 = (((((_ex2_sspr_rd_val_54 | ex2_iucr1_re) | ex2_iucr2_re) | ex2_iudbg0_re) | ex2_iudbg1_re) | ex2_iudbg2_re)
    _ex2_sspr_rd_val_56 = (((((_ex2_sspr_rd_val_55 | ex2_iulfsr_re) | ex2_iullcr_re) | ex2_ivpr_re) | ex2_lesr1_re) | ex2_lesr2_re)
    _ex2_sspr_rd_val_57 = (((((_ex2_sspr_rd_val_56 | ex2_lper_re) | ex2_lperu_re) | ex2_lpidr_re) | ex2_lratcfg_re) | ex2_lratps_re)
    _ex2_sspr_rd_val_58 = (((((_ex2_sspr_rd_val_57 | ex2_lsucr0_re) | ex2_mas0_re) | ex2_mas0_mas1_re) | ex2_mas1_re) | ex2_mas2_re)
    _ex2_sspr_rd_val_59 = (((((_ex2_sspr_rd_val_58 | ex2_mas2u_re) | ex2_mas3_re) | ex2_mas4_re) | ex2_mas5_re) | ex2_mas5_mas6_re)
    _ex2_sspr_rd_val_60 = (((((_ex2_sspr_rd_val_59 | ex2_mas6_re) | ex2_mas7_re) | ex2_mas7_mas3_re) | ex2_mas8_re) | ex2_mas8_mas1_re)
    _ex2_sspr_rd_val_61 = (((((_ex2_sspr_rd_val_60 | ex2_mmucfg_re) | ex2_mmucr0_re) | ex2_mmucr1_re) | ex2_mmucr2_re) | ex2_mmucr3_re)
    _ex2_sspr_rd_val_62 = (((((_ex2_sspr_rd_val_61 | ex2_mmucsr0_re) | ex2_pesr_re) | ex2_pid_re) | ex2_ppr32_re) | ex2_sramd_re)
    _ex2_sspr_rd_val_63 = (((((_ex2_sspr_rd_val_62 | ex2_tlb0cfg_re) | ex2_tlb0ps_re) | ex2_xucr2_re) | ex2_xudbg0_re) | ex2_xudbg1_re)
    ex2_sspr_rd_val <= (ex2_is_mfspr_q & (_ex2_sspr_rd_val_63 | ex2_xudbg2_re))
    ex2_sprg8_re <= ex2_sprg8_rdec
    ex2_gsprg0_rdec <= (ex2_instr == lit(0x20b, width: 10))
    ex2_gsprg1_rdec <= (ex2_instr == lit(0x22b, width: 10))
    ex2_gsprg2_rdec <= (ex2_instr == lit(0x24b, width: 10))
    ex2_gsprg3_rdec <= (ex2_instr == lit(0x26b, width: 10))
    ex2_sprg0_rdec <= (ex2_instr == lit(0x208, width: 10))
    ex2_sprg1_rdec <= (ex2_instr == lit(0x228, width: 10))
    ex2_sprg2_rdec <= (ex2_instr == lit(0x248, width: 10))
    ex2_sprg3_rdec <= ((ex2_instr == lit(0x268, width: 10)) | (ex2_instr == lit(104, width: 10)))
    ex2_sprg4_rdec <= ((ex2_instr == lit(0x288, width: 10)) | (ex2_instr == lit(136, width: 10)))
    ex2_sprg5_rdec <= ((ex2_instr == lit(0x2a8, width: 10)) | (ex2_instr == lit(168, width: 10)))
    ex2_sprg6_rdec <= ((ex2_instr == lit(0x2c8, width: 10)) | (ex2_instr == lit(200, width: 10)))
    ex2_sprg7_rdec <= ((ex2_instr == lit(0x2e8, width: 10)) | (ex2_instr == lit(232, width: 10)))
    ex2_sprg8_rdec <= (ex2_instr == lit(0x392, width: 10))
    ex2_vrsave_rdec <= (ex2_instr == lit(8, width: 10))
    ex2_ccr0_rdec <= (ex2_instr == lit(0x21f, width: 10))
    ex2_ccr1_rdec <= (ex2_instr == lit(0x23f, width: 10))
    ex2_ccr2_rdec <= (ex2_instr == lit(0x25f, width: 10))
    ex2_ccr4_rdec <= (ex2_instr == lit(0x2da, width: 10))
    ex2_cir_rdec <= (ex2_instr == lit(0x368, width: 10))
    ex2_pir_rdec <= (ex2_instr == lit(0x3c8, width: 10))
    ex2_pvr_rdec <= (ex2_instr == lit(0x3e8, width: 10))
    ex2_tb_rdec <= (ex2_instr == lit(0x188, width: 10))
    ex2_tbu_rdec <= (ex2_instr == lit(0x1a8, width: 10))
    ex2_tenc_rdec <= (ex2_instr == lit(0x2ed, width: 10))
    ex2_tens_rdec <= (ex2_instr == lit(0x2cd, width: 10))
    ex2_tensr_rdec <= (ex2_instr == lit(0x2ad, width: 10))
    ex2_tir_rdec <= (ex2_instr == lit(0x3cd, width: 10))
    ex2_xesr1_rdec <= (ex2_instr == lit(0x2dc, width: 10))
    ex2_xesr2_rdec <= (ex2_instr == lit(0x2fc, width: 10))
    ex2_xucr0_rdec <= (ex2_instr == lit(0x2df, width: 10))
    ex2_xucr4_rdec <= (ex2_instr == lit(0x2ba, width: 10))
    ex2_ccr0_re <= ex2_ccr0_rdec
    ex2_ccr1_re <= ex2_ccr1_rdec
    ex2_ccr2_re <= ex2_ccr2_rdec
    ex2_ccr4_re <= ex2_ccr4_rdec
    ex2_cir_re <= ex2_cir_rdec
    ex2_pir_re <= (ex2_pir_rdec & (~ex2_msr_gs_q))
    ex2_pvr_re <= ex2_pvr_rdec
    ex2_tb_re <= ex2_tb_rdec
    ex2_tbu_re <= ex2_tbu_rdec
    ex2_tenc_re <= ex2_tenc_rdec
    ex2_tens_re <= ex2_tens_rdec
    ex2_tensr_re <= ex2_tensr_rdec
    ex2_tir_re <= ex2_tir_rdec
    ex2_xesr1_re <= ex2_xesr1_rdec
    ex2_xesr2_re <= ex2_xesr2_rdec
    ex2_xucr0_re <= ex2_xucr0_rdec
    ex2_xucr4_re <= ex2_xucr4_rdec
    ex2_ccr0_wdec <= ex2_ccr0_rdec
    ex2_ccr1_wdec <= ex2_ccr1_rdec
    ex2_ccr2_wdec <= ex2_ccr2_rdec
    ex2_ccr4_wdec <= ex2_ccr4_rdec
    ex2_tbl_wdec <= (ex2_instr == lit(0x388, width: 10))
    ex2_tbu_wdec <= (ex2_instr == lit(0x3a8, width: 10))
    ex2_tenc_wdec <= ex2_tenc_rdec
    ex2_tens_wdec <= ex2_tens_rdec
    ex2_trace_wdec <= (ex2_instr == lit(0x1df, width: 10))
    ex2_xesr1_wdec <= ex2_xesr1_rdec
    ex2_xesr2_wdec <= ex2_xesr2_rdec
    ex2_xucr0_wdec <= ex2_xucr0_rdec
    ex2_xucr4_wdec <= ex2_xucr4_rdec
    ex2_ccr0_we <= ex2_ccr0_wdec
    ex2_ccr1_we <= ex2_ccr1_wdec
    ex2_ccr2_we <= ex2_ccr2_wdec
    ex2_ccr4_we <= ex2_ccr4_wdec
    ex2_tbl_we <= ex2_tbl_wdec
    ex2_tbu_we <= ex2_tbu_wdec
    ex2_tenc_we <= ex2_tenc_wdec
    ex2_tens_we <= ex2_tens_wdec
    ex2_trace_we <= ex2_trace_wdec
    ex2_xesr1_we <= ex2_xesr1_wdec
    ex2_xesr2_we <= ex2_xesr2_wdec
    ex2_xucr0_we <= ex2_xucr0_wdec
    ex2_xucr4_we <= ex2_xucr4_wdec
    _ex2_illeg_mfspr_64 = (((((ex2_ccr0_rdec | ex2_ccr1_rdec) | ex2_ccr2_rdec) | ex2_ccr4_rdec) | ex2_cir_rdec) | ex2_pir_rdec)
    _ex2_illeg_mfspr_65 = (((((_ex2_illeg_mfspr_64 | ex2_pvr_rdec) | ex2_tb_rdec) | ex2_tbu_rdec) | ex2_tenc_rdec) | ex2_tens_rdec)
    _ex2_illeg_mfspr_66 = (((((_ex2_illeg_mfspr_65 | ex2_tensr_rdec) | ex2_tir_rdec) | ex2_xesr1_rdec) | ex2_xesr2_rdec) | ex2_xucr0_rdec)
    _ex2_illeg_mfspr_67 = ((((_ex2_illeg_mfspr_66 | ex2_xucr4_rdec) | ex2_gsprg0_rdec) | ex2_gsprg1_rdec) | ex2_gsprg2_rdec)
    _ex2_illeg_mfspr_68 = ((((_ex2_illeg_mfspr_67 | ex2_gsprg3_rdec) | ex2_sprg0_rdec) | ex2_sprg1_rdec) | ex2_sprg2_rdec)
    _ex2_illeg_mfspr_69 = (((((_ex2_illeg_mfspr_68 | ex2_sprg3_rdec) | ex2_sprg4_rdec) | ex2_sprg5_rdec) | ex2_sprg6_rdec) | ex2_sprg7_rdec)
    _ex2_illeg_mfspr_70 = ((((_ex2_illeg_mfspr_69 | ex2_sprg8_rdec) | ex2_vrsave_rdec) | ex2_acop_rdec) | ex2_axucr0_rdec)
    _ex2_illeg_mfspr_71 = (((((_ex2_illeg_mfspr_70 | ex2_cpcr0_rdec) | ex2_cpcr1_rdec) | ex2_cpcr2_rdec) | ex2_cpcr3_rdec) | ex2_cpcr4_rdec)
    _ex2_illeg_mfspr_72 = (((((_ex2_illeg_mfspr_71 | ex2_cpcr5_rdec) | ex2_dac1_rdec) | ex2_dac2_rdec) | ex2_dac3_rdec) | ex2_dac4_rdec)
    _ex2_illeg_mfspr_73 = (((((_ex2_illeg_mfspr_72 | ex2_dbcr2_rdec) | ex2_dbcr3_rdec) | ex2_dscr_rdec) | ex2_dvc1_rdec) | ex2_dvc2_rdec)
    _ex2_illeg_mfspr_74 = (((((_ex2_illeg_mfspr_73 | ex2_eheir_rdec) | ex2_eplc_rdec) | ex2_epsc_rdec) | ex2_eptcfg_rdec) | ex2_givpr_rdec)
    _ex2_illeg_mfspr_75 = (((((_ex2_illeg_mfspr_74 | ex2_hacop_rdec) | ex2_iac1_rdec) | ex2_iac2_rdec) | ex2_iac3_rdec) | ex2_iac4_rdec)
    _ex2_illeg_mfspr_76 = (((((_ex2_illeg_mfspr_75 | ex2_immr_rdec) | ex2_imr_rdec) | ex2_iucr0_rdec) | ex2_iucr1_rdec) | ex2_iucr2_rdec)
    _ex2_illeg_mfspr_77 = ((((_ex2_illeg_mfspr_76 | ex2_iudbg0_rdec) | ex2_iudbg1_rdec) | ex2_iudbg2_rdec) | ex2_iulfsr_rdec)
    _ex2_illeg_mfspr_78 = (((((_ex2_illeg_mfspr_77 | ex2_iullcr_rdec) | ex2_ivpr_rdec) | ex2_lesr1_rdec) | ex2_lesr2_rdec) | ex2_lper_rdec)
    _ex2_illeg_mfspr_79 = ((((_ex2_illeg_mfspr_78 | ex2_lperu_rdec) | ex2_lpidr_rdec) | ex2_lratcfg_rdec) | ex2_lratps_rdec)
    _ex2_illeg_mfspr_80 = ((((_ex2_illeg_mfspr_79 | ex2_lsucr0_rdec) | ex2_mas0_rdec) | ex2_mas0_mas1_rdec) | ex2_mas1_rdec)
    _ex2_illeg_mfspr_81 = (((((_ex2_illeg_mfspr_80 | ex2_mas2_rdec) | ex2_mas2u_rdec) | ex2_mas3_rdec) | ex2_mas4_rdec) | ex2_mas5_rdec)
    _ex2_illeg_mfspr_82 = ((((_ex2_illeg_mfspr_81 | ex2_mas5_mas6_rdec) | ex2_mas6_rdec) | ex2_mas7_rdec) | ex2_mas7_mas3_rdec)
    _ex2_illeg_mfspr_83 = ((((_ex2_illeg_mfspr_82 | ex2_mas8_rdec) | ex2_mas8_mas1_rdec) | ex2_mmucfg_rdec) | ex2_mmucr0_rdec)
    _ex2_illeg_mfspr_84 = ((((_ex2_illeg_mfspr_83 | ex2_mmucr1_rdec) | ex2_mmucr2_rdec) | ex2_mmucr3_rdec) | ex2_mmucsr0_rdec)
    _ex2_illeg_mfspr_85 = (((((_ex2_illeg_mfspr_84 | ex2_pesr_rdec) | ex2_pid_rdec) | ex2_ppr32_rdec) | ex2_sramd_rdec) | ex2_tlb0cfg_rdec)
    _ex2_illeg_mfspr_86 = ((((_ex2_illeg_mfspr_85 | ex2_tlb0ps_rdec) | ex2_xucr2_rdec) | ex2_xudbg0_rdec) | ex2_xudbg1_rdec)
    _ex2_illeg_mfspr_87 = (((_ex2_illeg_mfspr_86 | ex2_xudbg2_rdec) | ex2_slowspr_range) | reduce_or((tspr_cspr_illeg_mfspr_b & ex2_tid)))
    ex2_illeg_mfspr <= (ex2_is_mfspr_q & (~_ex2_illeg_mfspr_87))
    _ex2_illeg_mtspr_88 = (((((ex2_ccr0_wdec | ex2_ccr1_wdec) | ex2_ccr2_wdec) | ex2_ccr4_wdec) | ex2_tbl_wdec) | ex2_tbu_wdec)
    _ex2_illeg_mtspr_89 = (((((_ex2_illeg_mtspr_88 | ex2_tenc_wdec) | ex2_tens_wdec) | ex2_trace_wdec) | ex2_xesr1_wdec) | ex2_xesr2_wdec)
    _ex2_illeg_mtspr_90 = ((((_ex2_illeg_mtspr_89 | ex2_xucr0_wdec) | ex2_xucr4_wdec) | ex2_gsprg0_wdec) | ex2_gsprg1_wdec)
    _ex2_illeg_mtspr_91 = ((((_ex2_illeg_mtspr_90 | ex2_gsprg2_wdec) | ex2_gsprg3_wdec) | ex2_sprg0_wdec) | ex2_sprg1_wdec)
    _ex2_illeg_mtspr_92 = (((((_ex2_illeg_mtspr_91 | ex2_sprg2_wdec) | ex2_sprg3_wdec) | ex2_sprg4_wdec) | ex2_sprg5_wdec) | ex2_sprg6_wdec)
    _ex2_illeg_mtspr_93 = (((((_ex2_illeg_mtspr_92 | ex2_sprg7_wdec) | ex2_sprg8_wdec) | ex2_vrsave_wdec) | ex2_acop_wdec) | ex2_axucr0_wdec)
    _ex2_illeg_mtspr_94 = (((((_ex2_illeg_mtspr_93 | ex2_cpcr0_wdec) | ex2_cpcr1_wdec) | ex2_cpcr2_wdec) | ex2_cpcr3_wdec) | ex2_cpcr4_wdec)
    _ex2_illeg_mtspr_95 = (((((_ex2_illeg_mtspr_94 | ex2_cpcr5_wdec) | ex2_dac1_wdec) | ex2_dac2_wdec) | ex2_dac3_wdec) | ex2_dac4_wdec)
    _ex2_illeg_mtspr_96 = (((((_ex2_illeg_mtspr_95 | ex2_dbcr2_wdec) | ex2_dbcr3_wdec) | ex2_dscr_wdec) | ex2_dvc1_wdec) | ex2_dvc2_wdec)
    _ex2_illeg_mtspr_97 = (((((_ex2_illeg_mtspr_96 | ex2_eheir_wdec) | ex2_eplc_wdec) | ex2_epsc_wdec) | ex2_givpr_wdec) | ex2_hacop_wdec)
    _ex2_illeg_mtspr_98 = (((((_ex2_illeg_mtspr_97 | ex2_iac1_wdec) | ex2_iac2_wdec) | ex2_iac3_wdec) | ex2_iac4_wdec) | ex2_immr_wdec)
    _ex2_illeg_mtspr_99 = (((((_ex2_illeg_mtspr_98 | ex2_imr_wdec) | ex2_iucr0_wdec) | ex2_iucr1_wdec) | ex2_iucr2_wdec) | ex2_iudbg0_wdec)
    _ex2_illeg_mtspr_100 = ((((_ex2_illeg_mtspr_99 | ex2_iulfsr_wdec) | ex2_iullcr_wdec) | ex2_ivpr_wdec) | ex2_lesr1_wdec)
    _ex2_illeg_mtspr_101 = (((((_ex2_illeg_mtspr_100 | ex2_lesr2_wdec) | ex2_lper_wdec) | ex2_lperu_wdec) | ex2_lpidr_wdec) | ex2_lsucr0_wdec)
    _ex2_illeg_mtspr_102 = ((((_ex2_illeg_mtspr_101 | ex2_mas0_wdec) | ex2_mas0_mas1_wdec) | ex2_mas1_wdec) | ex2_mas2_wdec)
    _ex2_illeg_mtspr_103 = (((((_ex2_illeg_mtspr_102 | ex2_mas2u_wdec) | ex2_mas3_wdec) | ex2_mas4_wdec) | ex2_mas5_wdec) | ex2_mas5_mas6_wdec)
    _ex2_illeg_mtspr_104 = ((((_ex2_illeg_mtspr_103 | ex2_mas6_wdec) | ex2_mas7_wdec) | ex2_mas7_mas3_wdec) | ex2_mas8_wdec)
    _ex2_illeg_mtspr_105 = ((((_ex2_illeg_mtspr_104 | ex2_mas8_mas1_wdec) | ex2_mmucr0_wdec) | ex2_mmucr1_wdec) | ex2_mmucr2_wdec)
    _ex2_illeg_mtspr_106 = ((((_ex2_illeg_mtspr_105 | ex2_mmucr3_wdec) | ex2_mmucsr0_wdec) | ex2_pesr_wdec) | ex2_pid_wdec)
    _ex2_illeg_mtspr_107 = ((((_ex2_illeg_mtspr_106 | ex2_ppr32_wdec) | ex2_xucr2_wdec) | ex2_xudbg0_wdec) | ex2_slowspr_range)
    ex2_illeg_mtspr <= (ex2_is_mtspr_q & (~(_ex2_illeg_mtspr_107 | reduce_or((tspr_cspr_illeg_mtspr_b & ex2_tid)))))
    _ex2_hypv_mfspr_108 = ((((((ex2_ccr0_re | ex2_ccr1_re) | ex2_ccr2_re) | ex2_ccr4_re) | ex2_tenc_re) | ex2_tens_re) | ex2_tensr_re)
    _ex2_hypv_mfspr_109 = (((((_ex2_hypv_mfspr_108 | ex2_tir_re) | ex2_xucr0_re) | ex2_xucr4_re) | ex2_sprg8_re) | ex2_axucr0_re)
    _ex2_hypv_mfspr_110 = (((((_ex2_hypv_mfspr_109 | ex2_cpcr0_re) | ex2_cpcr1_re) | ex2_cpcr2_re) | ex2_cpcr3_re) | ex2_cpcr4_re)
    _ex2_hypv_mfspr_111 = (((((_ex2_hypv_mfspr_110 | ex2_cpcr5_re) | ex2_dac1_re) | ex2_dac2_re) | ex2_dac3_re) | ex2_dac4_re)
    _ex2_hypv_mfspr_112 = (((((_ex2_hypv_mfspr_111 | ex2_dbcr2_re) | ex2_dbcr3_re) | ex2_dvc1_re) | ex2_dvc2_re) | ex2_eheir_re)
    _ex2_hypv_mfspr_113 = (((((_ex2_hypv_mfspr_112 | ex2_eptcfg_re) | ex2_iac1_re) | ex2_iac2_re) | ex2_iac3_re) | ex2_iac4_re)
    _ex2_hypv_mfspr_114 = (((((_ex2_hypv_mfspr_113 | ex2_immr_re) | ex2_imr_re) | ex2_iucr0_re) | ex2_iucr1_re) | ex2_iucr2_re)
    _ex2_hypv_mfspr_115 = (((((_ex2_hypv_mfspr_114 | ex2_iudbg0_re) | ex2_iudbg1_re) | ex2_iudbg2_re) | ex2_iulfsr_re) | ex2_iullcr_re)
    _ex2_hypv_mfspr_116 = (((((_ex2_hypv_mfspr_115 | ex2_ivpr_re) | ex2_lper_re) | ex2_lperu_re) | ex2_lpidr_re) | ex2_lratcfg_re)
    _ex2_hypv_mfspr_117 = (((((_ex2_hypv_mfspr_116 | ex2_lratps_re) | ex2_lsucr0_re) | ex2_mas5_re) | ex2_mas5_mas6_re) | ex2_mas8_re)
    _ex2_hypv_mfspr_118 = (((((_ex2_hypv_mfspr_117 | ex2_mas8_mas1_re) | ex2_mmucfg_re) | ex2_mmucr0_re) | ex2_mmucr1_re) | ex2_mmucr2_re)
    _ex2_hypv_mfspr_119 = (((((_ex2_hypv_mfspr_118 | ex2_mmucsr0_re) | ex2_tlb0cfg_re) | ex2_tlb0ps_re) | ex2_xucr2_re) | ex2_xudbg0_re)
    _ex2_hypv_mfspr_120 = ((((_ex2_hypv_mfspr_119 | ex2_xudbg1_re) | ex2_xudbg2_re) | ex2_slowspr_range_hypv) | reduce_or((tspr_cspr_hypv_mfspr & ex2_tid)))
    ex2_hypv_mfspr <= (ex2_is_mfspr_q & _ex2_hypv_mfspr_120)
    _ex2_hypv_mtspr_121 = ((((((ex2_ccr0_we | ex2_ccr1_we) | ex2_ccr2_we) | ex2_ccr4_we) | ex2_tbl_we) | ex2_tbu_we) | ex2_tenc_we)
    _ex2_hypv_mtspr_122 = (((((_ex2_hypv_mtspr_121 | ex2_tens_we) | ex2_xucr0_we) | ex2_xucr4_we) | ex2_sprg8_we) | ex2_axucr0_we)
    _ex2_hypv_mtspr_123 = (((((_ex2_hypv_mtspr_122 | ex2_cpcr0_we) | ex2_cpcr1_we) | ex2_cpcr2_we) | ex2_cpcr3_we) | ex2_cpcr4_we)
    _ex2_hypv_mtspr_124 = (((((_ex2_hypv_mtspr_123 | ex2_cpcr5_we) | ex2_dac1_we) | ex2_dac2_we) | ex2_dac3_we) | ex2_dac4_we)
    _ex2_hypv_mtspr_125 = (((((_ex2_hypv_mtspr_124 | ex2_dbcr2_we) | ex2_dbcr3_we) | ex2_dvc1_we) | ex2_dvc2_we) | ex2_eheir_we)
    _ex2_hypv_mtspr_126 = (((((_ex2_hypv_mtspr_125 | ex2_givpr_we) | ex2_hacop_we) | ex2_iac1_we) | ex2_iac2_we) | ex2_iac3_we)
    _ex2_hypv_mtspr_127 = (((((_ex2_hypv_mtspr_126 | ex2_iac4_we) | ex2_immr_we) | ex2_imr_we) | ex2_iucr0_we) | ex2_iucr1_we)
    _ex2_hypv_mtspr_128 = (((((_ex2_hypv_mtspr_127 | ex2_iucr2_we) | ex2_iudbg0_we) | ex2_iulfsr_we) | ex2_iullcr_we) | ex2_ivpr_we)
    _ex2_hypv_mtspr_129 = (((((_ex2_hypv_mtspr_128 | ex2_lper_we) | ex2_lperu_we) | ex2_lpidr_we) | ex2_lsucr0_we) | ex2_mas5_we)
    _ex2_hypv_mtspr_130 = (((((_ex2_hypv_mtspr_129 | ex2_mas5_mas6_we) | ex2_mas8_we) | ex2_mas8_mas1_we) | ex2_mmucr0_we) | ex2_mmucr1_we)
    _ex2_hypv_mtspr_131 = (((((_ex2_hypv_mtspr_130 | ex2_mmucr2_we) | ex2_mmucsr0_we) | ex2_xucr2_we) | ex2_xudbg0_we) | ex2_slowspr_range_hypv)
    ex2_hypv_mtspr <= (ex2_is_mtspr_q & (_ex2_hypv_mtspr_131 | reduce_or((tspr_cspr_hypv_mtspr & ex2_tid))))
    ex1_dnh <= ((ex1_valid & ex1_is_dnh) & spr_ccr4_en_dnh)
    ex3_wait_flush_d <= reduce_or(ex2_wait_flush)
    ex2_np1_flush <= (((ex2_ccr0_flush | ex2_tenc_flush) | ex2_xucr0_flush) & ex2_tid)
    _ex3_np1_flush_d_132 = (((((ex2_ccr2_wdec | ex2_cpcr0_wdec) | ex2_cpcr1_wdec) | ex2_cpcr2_wdec) | ex2_cpcr3_wdec) | ex2_cpcr4_wdec)
    _ex3_np1_flush_d_133 = (((((_ex3_np1_flush_d_132 | ex2_cpcr5_wdec) | ex2_pid_wdec) | ex2_lpidr_wdec) | ex2_mmucr1_wdec) | ex2_xucr0_wdec)
    _ex3_np1_flush_d_134 = (((reduce_or(tspr_cspr_ex2_np1_flush) | reduce_or(ex2_np1_flush)) | ex2_dnh_q) | (ex2_is_mtspr_q & ((_ex3_np1_flush_d_133 | ex2_iucr2_wdec) | ex2_mmucsr0_wdec)))
    ex3_np1_flush_d <= (_ex3_np1_flush_d_134 | ex2_is_mtmsr_q)
    ex4_np1_flush_d <= (ex3_spr_we & ex3_np1_flush_q)
    ex4_wait_flush_d <= (ex3_spr_we & ex3_wait_flush_q)
    ex2_msr_pr <= reduce_or((ex2_tid & tspr_msr_pr))
    ex2_msr_gs <= reduce_or((ex2_tid & tspr_msr_gs))
    ex3_hypv_spr_d <= ((((ex2_val_rd_q | ex2_val_wr_q) & (~ex2_msr_pr)) & ex2_msr_gs) & ((ex2_hypv_mfspr | ex2_hypv_mtspr) | ex2_hypv_instr_q))
    _ex3_illeg_spr_d_135 = ((((ex2_illeg_mfspr | ex2_illeg_mtspr) | ex2_illeg_mftb) & (~(ex2_instr_q[9] & ex2_msr_pr))) | (ex2_hypv_instr_q & (~spr_ccr2_en_pc)))
    ex3_illeg_spr_d <= ((ex2_val_rd_q | ex2_val_wr_q) & _ex3_illeg_spr_d_135)
    ex3_priv_spr_d <= (((ex2_val_rd_q | ex2_val_wr_q) & ex2_msr_pr) & ((ex2_instr_q[9] & (ex2_is_mtspr_q | ex2_is_mfspr_q)) | ex2_priv_instr_q))
    spr_ccr0_pme <= ccr0_q
    spr_ccr0_we <= ccr0_we
    spr_ccr2_en_dcr <= spr_ccr2_en_dcr_int
    spr_ccr2_en_dcr_int <= ccr2_q[31]
    spr_ccr2_en_trace <= ccr2_q[30]
    spr_ccr2_en_pc <= ccr2_q[29]
    spr_ccr2_ifratsc <= ccr2_q[28..20]
    spr_ccr2_ifrat <= ccr2_q[19]
    spr_ccr2_dfratsc <= ccr2_q[18..10]
    spr_ccr2_dfrat <= ccr2_q[9]
    spr_ccr2_ucode_dis <= ccr2_q[8]
    spr_ccr2_ap <= ccr2_q[7..4]
    spr_ccr2_en_attn <= ccr2_q[3]
    spr_ccr2_en_ditc <= ccr2_q[2]
    spr_ccr2_en_icswx <= ccr2_q[1]
    spr_ccr2_notlb <= ccr2_q[0]
    spr_ccr4_en_dnh <= ccr4_q
    spr_tens_ten <= tens_q
    spr_xucr0_clkg_ctl <= xucr0_q[25..21]
    spr_xucr0_trace_um <= xucr0_q[20..17]
    xu_lsu_spr_xucr0_mbar_ack <= xucr0_q[16]
    xu_lsu_spr_xucr0_tlbsync <= xucr0_q[15]
    spr_xucr0_cls <= xucr0_q[14]
    xu_lsu_spr_xucr0_aflsta <= xucr0_q[13]
    spr_xucr0_mddp <= xucr0_q[12]
    xu_lsu_spr_xucr0_cred <= xucr0_q[11]
    xu_lsu_spr_xucr0_rel <= xucr0_q[10]
    spr_xucr0_mdcp <= xucr0_q[9]
    spr_xucr0_tcs <= xucr0_q[8]
    xu_lsu_spr_xucr0_flsta <= xucr0_q[7]
    xu_lsu_spr_xucr0_l2siw <= xucr0_q[6]
    xu_lsu_spr_xucr0_flh2l2 <= xucr0_q[5]
    xu_lsu_spr_xucr0_dcdis <= xucr0_q[4]
    xu_lsu_spr_xucr0_wlk <= xucr0_q[3]
    spr_xucr4_mmu_mchk <= xucr4_q[3]
    spr_xucr4_mddmh <= xucr4_q[2]
    spr_xucr4_tcd <= xucr4_q[1..0]
    xucr0_clfc_d <= (ex3_xucr0_we & ex3_spr_wd[8])
    xu_lsu_spr_xucr0_clfc <= xucr0_clfc_q
    cspr_ccr2_en_pc <= spr_ccr2_en_pc
    cspr_ccr4_en_dnh <= spr_ccr4_en_dnh
    ex3_ccr0_di <= ex3_spr_wd[39..38]
    ccr0_do <= cat(tidn[63], tidn[63..32], ccr0_q, tidn[29..12], lit(0, width: 4), tidn[7..4], ccr0_we)
    ex3_ccr1_di <= cat(ex3_spr_wd[37..32], ex3_spr_wd[29..24], ex3_spr_wd[21..16], ex3_spr_wd[13..8])
    ccr1_do <= cat(
      tidn[63], tidn[63..32], tidn[31..30], ccr1_q[23..18], tidn[23..22], ccr1_q[17..12],
      tidn[15..14], ccr1_q[11..6], tidn[7..6], ccr1_q[5..0]
    )
    ex3_ccr2_di <= cat(
      ex3_spr_wd[39], ex3_spr_wd[38], ex3_spr_wd[37], ex3_spr_wd[36..28], ex3_spr_wd[27],
      ex3_spr_wd[26..18], ex3_spr_wd[17], ex3_spr_wd[16], ex3_spr_wd[15..12], ex3_spr_wd[11],
      ex3_spr_wd[10], ex3_spr_wd[9], ex3_spr_wd[8]
    )
    ccr2_do <= cat(
      tidn[63], tidn[63..32], ccr2_q[31], ccr2_q[30], ccr2_q[29], ccr2_q[28..20], ccr2_q[19],
      ccr2_q[18..10], ccr2_q[9], ccr2_q[8], ccr2_q[7..4], ccr2_q[3], ccr2_q[2], ccr2_q[1], ccr2_q[0]
    )
    ex3_ccr4_di <= ex3_spr_wd[8]
    ccr4_do <= cat(tidn[63], tidn[63..32], tidn[31..1], ccr4_q)
    cir_do <= cat(tidn[63], tidn[63..32], an_ac_chipid_dc, tidn[27..0])
    pir_do <= cat(tidn[63], tidn[63..32], tidn[31..10], an_ac_coreid_q, ex2_tid_q)
    pvr_do <= cat(tidn[63], tidn[63..32], version, revision)
    tb_do <= cat(tidn[63], tbu_q, tbl_q)
    ex3_tbl_di <= ex3_spr_wd[39..8]
    tbl_do <= cat(tidn[63], tidn[63..32], tbl_q)
    ex3_tbu_di <= ex3_spr_wd[39..8]
    tbu_do <= cat(tidn[63], tidn[63..32], tbu_q)
    tenc_do <= cat(tidn, tens_q)
    ex3_tens_di <= ex3_spr_wd[8]
    tens_do <= cat(tidn, tens_q)
    tensr_do <= cat(tidn, spr_tensr)
    tir_do <= cat(tidn[63], tidn[63..32], tidn[31..2], ex2_tid_q)
    ex3_xesr1_di <= cat(
      ex3_spr_wd[39..36], ex3_spr_wd[35..32], ex3_spr_wd[31..28], ex3_spr_wd[27..24],
      ex3_spr_wd[23..20], ex3_spr_wd[19..16], ex3_spr_wd[15..12], ex3_spr_wd[11..8]
    )
    xesr1_do <= cat(
      tidn[63], tidn[63..32], xesr1_q[31..28], xesr1_q[27..24], xesr1_q[23..20], xesr1_q[19..16],
      xesr1_q[15..12], xesr1_q[11..8], xesr1_q[7..4], xesr1_q[3..0]
    )
    ex3_xesr2_di <= cat(
      ex3_spr_wd[39..36], ex3_spr_wd[35..32], ex3_spr_wd[31..28], ex3_spr_wd[27..24],
      ex3_spr_wd[23..20], ex3_spr_wd[19..16], ex3_spr_wd[15..12], ex3_spr_wd[11..8]
    )
    xesr2_do <= cat(
      tidn[63], tidn[63..32], xesr2_q[31..28], xesr2_q[27..24], xesr2_q[23..20], xesr2_q[19..16],
      xesr2_q[15..12], xesr2_q[11..8], xesr2_q[7..4], xesr2_q[3..0]
    )
    ex3_xucr0_di <= cat(
      ex3_spr_wd[39..35], ex3_spr_wd[34..31], ex3_spr_wd[30], ex3_spr_wd[29], xucr0_q[14],
      ex3_spr_wd[22], ex3_spr_wd[21], ex3_spr_wd[20], xucr0_q[10], ex3_spr_wd[18], ex3_spr_wd[17],
      ex3_spr_wd[16], xucr0_q[6], xucr0_q[5], ex3_spr_wd[13], ex3_spr_wd[12], ex3_spr_wd[11],
      ex3_spr_wd[10], ex3_spr_wd[9]
    )
    xucr0_do <= cat(
      tidn[63], tidn[63..32], xucr0_q[25..21], xucr0_q[20..17], xucr0_q[16], xucr0_q[15],
      tidn[20..16], xucr0_q[14], xucr0_q[13], xucr0_q[12], xucr0_q[11], xucr0_q[10], xucr0_q[9],
      xucr0_q[8], xucr0_q[7], xucr0_q[6], xucr0_q[5], xucr0_q[4], xucr0_q[3], xucr0_q[2], xucr0_q[1],
      xucr0_q[0], lit(0, width: 1)
    )
    ex3_xucr4_di <= cat(ex3_spr_wd[25], ex3_spr_wd[24], ex3_spr_wd[15..14])
    xucr4_do <= cat(
      tidn[63], tidn[63..32], tidn[31..18], xucr4_q[3], xucr4_q[2], tidn[15..8], xucr4_q[1..0],
      tidn[5..0]
    )
    _unused_do_bits_136 = cat(
      tidn[63], tidn[63], tidn[63], tidn[63], cir_do[64], tidn[63], pvr_do[64], tidn[63], tbl_do[64],
      tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63], tidn[63]
    )
    unused_do_bits <= reduce_or(_unused_do_bits_136)
    spare_0_d <= (~spare_0_q)
    siv_bcfg <= cat(cat(ccr0_latch_scout[0], tens_latch_scout, ccr0_we_latch_scout), bcfg_scan_in)
    bcfg_scan_out <= ccr0_latch_scout[1]
    siv_ccfg <= cat(cat(ccr2_latch_scout[30..0], ccr4_latch_scout, xucr0_latch_scout), ccfg_scan_in)
    ccfg_scan_out <= ccr2_latch_scout[31]
    siv_dcfg <= cat(sov_dcfg[2..0], dcfg_scan_in)
    dcfg_scan_out <= sov_dcfg[3]
    perf_count_thread_0_perf_mux_select_bits <= xesr1_q[31..16]
    perf_count_thread_0_perf_mux_unit_events_in <= cat(
      perf_events_14_14, perf_events_13_13, perf_events_12_12, perf_events_11_11, perf_events_10_10,
      perf_events_9_9, perf_events_8_8, perf_events_7_7, perf_events_6_6, lit(0, width: 6)
    )
    perf_event_bus_d <= perf_count_thread_0_perf_mux_event_bus_out
    xu_spr_eccchk_din <= ex3_aspr_rdata_q[71..8]
    ccr0_latch_scin <= cat(ccr0_latch_scout[0], tens_latch_scout)
    ccr1_latch_scin <= cat(ccr1_latch_scout[22..0], tbl_latch_scout[31])
    ccr2_latch_scin <= cat(ccr2_latch_scout[30..0], ccr4_latch_scout)
    ccr4_latch_scin <= xucr0_latch_scout[25]
    tbl_latch_scin <= cat(tbl_latch_scout[30..0], tbu_latch_scout[31])
    tbu_latch_scin <= cat(tbu_latch_scout[30..0], xesr1_latch_scout[31])
    tens_latch_scin <= ccr0_we_latch_scout
    xesr1_latch_scin <= cat(xesr1_latch_scout[30..0], xesr2_latch_scout[31])
    xesr2_latch_scin <= cat(xesr2_latch_scout[30..0], exx_act_latch_scout[3])
    xucr0_latch_scin <= cat(xucr0_latch_scout[24..0], ccfg_scan_in)
    sov_dcfg <= xucr4_latch_scout
    exx_act_latch_act <= lit(1, width: 1)
    exx_act_latch_scin <= cat(exx_act_latch_scout[2..0], ex0_val_latch_scout)
    ex0_val_latch_act <= lit(1, width: 1)
    ex0_val_latch_scin <= ex1_val_latch_scout
    ex1_val_latch_act <= lit(1, width: 1)
    ex1_val_latch_scin <= ex1_aspr_act_latch_scout
    ex1_aspr_act_latch_act <= lit(1, width: 1)
    ex1_aspr_act_latch_scin <= ex1_aspr_tid_latch_scout[1]
    ex1_aspr_tid_latch_act <= ex0_act
    ex1_aspr_tid_latch_scin <= cat(ex1_aspr_tid_latch_scout[0], ex1_tid_latch_scout[1])
    ex1_tid_latch_act <= ex0_act
    ex1_tid_latch_scin <= cat(ex1_tid_latch_scout[0], ex1_instr_latch_scout[31])
    ex1_instr_latch_act <= ex0_act
    ex1_instr_latch_scin <= cat(ex1_instr_latch_scout[30..0], ex1_msr_gs_latch_scout)
    ex1_msr_gs_latch_act <= lit(1, width: 1)
    ex1_msr_gs_latch_scin <= ex2_val_latch_scout
    ex2_val_latch_act <= lit(1, width: 1)
    ex2_val_latch_scin <= ex2_val_rd_latch_scout
    ex2_val_rd_latch_act <= lit(1, width: 1)
    ex2_val_rd_latch_scin <= ex2_val_wr_latch_scout
    ex2_val_wr_latch_act <= lit(1, width: 1)
    ex2_val_wr_latch_scin <= ex2_tid_latch_scout[1]
    ex2_tid_latch_act <= exx_act_3_3
    ex2_tid_latch_scin <= cat(ex2_tid_latch_scout[0], ex2_aspr_addr_latch_scout[3])
    ex2_aspr_addr_latch_act <= exx_act_3_3
    ex2_aspr_addr_latch_scin <= cat(ex2_aspr_addr_latch_scout[2..0], ex2_is_mfspr_latch_scout)
    ex2_is_mfspr_latch_act <= exx_act_3_3
    ex2_is_mfspr_latch_scin <= ex2_is_mftb_latch_scout
    ex2_is_mftb_latch_act <= exx_act_3_3
    ex2_is_mftb_latch_scin <= ex2_is_mtmsr_latch_scout
    ex2_is_mtmsr_latch_act <= exx_act_3_3
    ex2_is_mtmsr_latch_scin <= ex2_is_mtspr_latch_scout
    ex2_is_mtspr_latch_act <= exx_act_3_3
    ex2_is_mtspr_latch_scin <= ex2_is_wait_latch_scout
    ex2_is_wait_latch_act <= exx_act_3_3
    ex2_is_wait_latch_scin <= ex2_priv_instr_latch_scout
    ex2_priv_instr_latch_act <= exx_act_3_3
    ex2_priv_instr_latch_scin <= ex2_hypv_instr_latch_scout
    ex2_hypv_instr_latch_act <= exx_act_3_3
    ex2_hypv_instr_latch_scin <= ex2_wait_wc_latch_scout[1]
    ex2_wait_wc_latch_act <= exx_act_3_3
    ex2_wait_wc_latch_scin <= cat(ex2_wait_wc_latch_scout[0], ex2_is_msgclr_latch_scout)
    ex2_wait_wc_latch_din <= ex1_instr_q[22..21]
    ex2_is_msgclr_latch_act <= exx_act_3_3
    ex2_is_msgclr_latch_scin <= ex2_instr_latch_scout[9]
    ex2_instr_latch_act <= exx_act_3_3
    ex2_instr_latch_scin <= cat(ex2_instr_latch_scout[8..0], ex2_msr_gs_latch_scout)
    ex2_msr_gs_latch_act <= lit(1, width: 1)
    ex2_msr_gs_latch_scin <= ex2_tenc_we_latch_scout
    ex2_tenc_we_latch_act <= exx_act_3_3
    ex2_tenc_we_latch_scin <= ex2_ccr0_we_latch_scout
    ex2_ccr0_we_latch_act <= exx_act_3_3
    ex2_ccr0_we_latch_scin <= ex2_aspr_re_latch_scout[1]
    ex2_aspr_re_latch_act <= exx_act_3_3
    ex2_aspr_re_latch_scin <= cat(ex2_aspr_re_latch_scout[0], ex2_dnh_latch_scout)
    ex2_dnh_latch_act <= exx_act_3_3
    ex2_dnh_latch_scin <= ex3_val_latch_scout
    ex3_val_latch_act <= lit(1, width: 1)
    ex3_val_latch_scin <= ex3_val_rd_latch_scout
    ex3_val_rd_latch_act <= lit(1, width: 1)
    ex3_val_rd_latch_scin <= ex3_sspr_wr_val_latch_scout
    ex3_sspr_wr_val_latch_act <= lit(1, width: 1)
    ex3_sspr_wr_val_latch_scin <= ex3_sspr_rd_val_latch_scout
    ex3_sspr_rd_val_latch_act <= lit(1, width: 1)
    ex3_sspr_rd_val_latch_scin <= ex3_spr_we_latch_scout
    ex3_spr_we_latch_act <= lit(1, width: 1)
    ex3_spr_we_latch_scin <= ex3_aspr_we_latch_scout
    ex3_aspr_we_latch_act <= exx_act_2_2
    ex3_aspr_we_latch_scin <= ex3_aspr_addr_latch_scout[3]
    ex3_aspr_addr_latch_scin <= cat(ex3_aspr_addr_latch_scout[2..0], ex3_tid_latch_scout[1])
    ex3_tid_latch_act <= exx_act_2_2
    ex3_tid_latch_scin <= cat(ex3_tid_latch_scout[0], ex3_aspr_rdata_latch_scout[71])
    ex3_aspr_rdata_latch_act <= exx_act_data_1_1
    ex3_aspr_rdata_latch_scin <= cat(ex3_aspr_rdata_latch_scout[70..0], ex3_is_mtspr_latch_scout)
    ex3_is_mtspr_latch_act <= exx_act_2_2
    ex3_is_mtspr_latch_scin <= ex3_wait_wc_latch_scout[1]
    ex3_wait_wc_latch_act <= exx_act_2_2
    ex3_wait_wc_latch_scin <= cat(ex3_wait_wc_latch_scout[0], ex3_is_msgclr_latch_scout)
    ex3_is_msgclr_latch_act <= exx_act_2_2
    ex3_is_msgclr_latch_scin <= ex3_instr_latch_scout[9]
    ex3_instr_latch_act <= exx_act_2_2
    ex3_instr_latch_scin <= cat(ex3_instr_latch_scout[8..0], ex3_cspr_rt_latch_scout[63])
    ex3_cspr_rt_latch_act <= exx_act_data_1_1
    ex3_cspr_rt_latch_scin <= cat(ex3_cspr_rt_latch_scout[62..0], ex3_hypv_spr_latch_scout)
    ex3_hypv_spr_latch_act <= lit(1, width: 1)
    ex3_hypv_spr_latch_scin <= ex3_illeg_spr_latch_scout
    ex3_illeg_spr_latch_act <= lit(1, width: 1)
    ex3_illeg_spr_latch_scin <= ex3_priv_spr_latch_scout
    ex3_priv_spr_latch_act <= lit(1, width: 1)
    ex3_priv_spr_latch_scin <= ex3_rt_latch_scout[71]
    ex3_rt_latch_scin <= cat(
      cat(ex3_rt_latch_scout[70..68], scan_in[1]),
      cat(ex3_rt_latch_scout[66..0], ex3_wait_latch_scout)
    )
    ex3_wait_latch_act <= exx_act_2_2
    ex3_wait_latch_scin <= ex3_aspr_ce_addr_latch_scout[3]
    ex3_aspr_ce_addr_latch_act <= exx_act_2_2
    ex3_aspr_ce_addr_latch_scin <= cat(ex3_aspr_ce_addr_latch_scout[2..0], ex3_aspr_re_latch_scout[1])
    ex3_aspr_re_latch_act <= exx_act_2_2
    ex3_aspr_re_latch_scin <= cat(ex3_aspr_re_latch_scout[0], ex4_val_latch_scout)
    ex4_val_latch_act <= lit(1, width: 1)
    ex4_val_latch_scin <= ex4_aspr_re_latch_scout[1]
    ex4_aspr_re_latch_act <= exx_act_1_1
    ex4_aspr_re_latch_scin <= cat(ex4_aspr_re_latch_scout[0], ex4_spr_rt_latch_scout[63])
    ex4_spr_rt_latch_act <= exx_act_data_0_0
    ex4_spr_rt_latch_scin <= cat(ex4_spr_rt_latch_scout[62..0], ex4_corr_rdata_latch_scout[63])
    ex4_corr_rdata_latch_act <= exx_act_data_0_0
    ex4_corr_rdata_latch_scin <= cat(ex4_corr_rdata_latch_scout[62..0], ex4_sprg_ce_latch_scout[8])
    ex4_sprg_ce_latch_act <= lit(1, width: 1)
    ex4_sprg_ce_latch_scin <= cat(ex4_sprg_ce_latch_scout[7..0], ex4_aspr_ce_addr_latch_scout[3])
    ex4_aspr_ce_addr_latch_scin <= cat(ex4_aspr_ce_addr_latch_scout[2..0], ex4_hypv_spr_latch_scout)
    ex4_hypv_spr_latch_act <= exx_act_1_1
    ex4_hypv_spr_latch_scin <= ex4_illeg_spr_latch_scout
    ex4_illeg_spr_latch_act <= exx_act_1_1
    ex4_illeg_spr_latch_scin <= ex4_priv_spr_latch_scout
    ex4_priv_spr_latch_act <= exx_act_1_1
    ex4_priv_spr_latch_scin <= ex4_np1_flush_latch_scout
    ex4_np1_flush_latch_act <= exx_act_1_1
    ex4_np1_flush_latch_scin <= ex5_sprg_ce_latch_scout
    ex5_sprg_ce_latch_act <= lit(1, width: 1)
    ex5_sprg_ce_latch_scin <= ex4_sprg_ue_latch_scout
    ex4_sprg_ue_latch_act <= lit(1, width: 1)
    ex4_sprg_ue_latch_scin <= ex5_sprg_ue_latch_scout
    ex5_sprg_ue_latch_act <= lit(1, width: 1)
    ex5_sprg_ue_latch_scin <= cpl_dbell_taken_latch_scout
    cpl_dbell_taken_latch_act <= lit(1, width: 1)
    cpl_dbell_taken_latch_scin <= cpl_cdbell_taken_latch_scout
    cpl_cdbell_taken_latch_act <= lit(1, width: 1)
    cpl_cdbell_taken_latch_scin <= cpl_gdbell_taken_latch_scout
    cpl_gdbell_taken_latch_act <= lit(1, width: 1)
    cpl_gdbell_taken_latch_scin <= cpl_gcdbell_taken_latch_scout
    cpl_gcdbell_taken_latch_act <= lit(1, width: 1)
    cpl_gcdbell_taken_latch_scin <= cpl_gmcdbell_taken_latch_scout
    cpl_gmcdbell_taken_latch_act <= lit(1, width: 1)
    cpl_gmcdbell_taken_latch_scin <= set_xucr0_cslc_latch_scout
    set_xucr0_cslc_latch_act <= lit(1, width: 1)
    set_xucr0_cslc_latch_scin <= set_xucr0_cul_latch_scout
    set_xucr0_cul_latch_act <= lit(1, width: 1)
    set_xucr0_cul_latch_scin <= set_xucr0_clo_latch_scout
    set_xucr0_clo_latch_act <= lit(1, width: 1)
    set_xucr0_clo_latch_scin <= ex3_np1_flush_latch_scout
    ex3_np1_flush_latch_act <= exx_act_2_2
    ex3_np1_flush_latch_scin <= running_latch_scout
    running_latch_act <= lit(1, width: 1)
    running_latch_scin <= llpri_latch_scout
    llpri_latch_scin <= dec_dbg_dis_latch_scout
    dec_dbg_dis_latch_act <= lit(1, width: 1)
    dec_dbg_dis_latch_scin <= tb_dbg_dis_latch_scout
    tb_dbg_dis_latch_act <= lit(1, width: 1)
    tb_dbg_dis_latch_scin <= tb_act_latch_scout
    tb_act_latch_act <= lit(1, width: 1)
    tb_act_latch_scin <= ext_dbg_dis_latch_scout
    ext_dbg_dis_latch_act <= lit(1, width: 1)
    ext_dbg_dis_latch_scin <= msrovride_enab_latch_scout
    msrovride_enab_latch_act <= lit(1, width: 1)
    msrovride_enab_latch_scin <= waitimpl_val_latch_scout
    waitimpl_val_latch_act <= lit(1, width: 1)
    waitimpl_val_latch_scin <= waitrsv_val_latch_scout
    waitrsv_val_latch_act <= lit(1, width: 1)
    waitrsv_val_latch_scin <= an_ac_reservation_vld_latch_scout
    an_ac_reservation_vld_latch_act <= lit(1, width: 1)
    an_ac_reservation_vld_latch_scin <= an_ac_sleep_en_latch_scout
    an_ac_sleep_en_latch_act <= lit(1, width: 1)
    an_ac_sleep_en_latch_scin <= an_ac_coreid_latch_scout[7]
    an_ac_coreid_latch_act <= lit(1, width: 1)
    an_ac_coreid_latch_scin <= cat(an_ac_coreid_latch_scout[6..0], tb_update_enable_latch_scout)
    tb_update_enable_latch_act <= lit(1, width: 1)
    tb_update_enable_latch_scin <= tb_update_pulse_latch_scout
    tb_update_pulse_latch_act <= lit(1, width: 1)
    tb_update_pulse_latch_scin <= tb_update_pulse_1_latch_scout
    tb_update_pulse_1_latch_act <= lit(1, width: 1)
    tb_update_pulse_1_latch_scin <= pc_xu_reset_wd_complete_latch_scout
    pc_xu_reset_wd_complete_latch_act <= lit(1, width: 1)
    pc_xu_reset_wd_complete_latch_scin <= pc_xu_reset_3_complete_latch_scout
    pc_xu_reset_3_complete_latch_act <= lit(1, width: 1)
    pc_xu_reset_3_complete_latch_scin <= pc_xu_reset_2_complete_latch_scout
    pc_xu_reset_2_complete_latch_act <= lit(1, width: 1)
    pc_xu_reset_2_complete_latch_scin <= pc_xu_reset_1_complete_latch_scout
    pc_xu_reset_1_complete_latch_act <= lit(1, width: 1)
    pc_xu_reset_1_complete_latch_scin <= lq_xu_dbell_val_latch_scout
    lq_xu_dbell_val_latch_act <= lit(1, width: 1)
    lq_xu_dbell_val_latch_scin <= lq_xu_dbell_type_latch_scout[4]
    lq_xu_dbell_type_latch_act <= lit(1, width: 1)
    lq_xu_dbell_type_latch_scin <= cat(lq_xu_dbell_type_latch_scout[3..0], lq_xu_dbell_brdcast_latch_scout)
    lq_xu_dbell_brdcast_latch_act <= lit(1, width: 1)
    lq_xu_dbell_brdcast_latch_scin <= lq_xu_dbell_lpid_match_latch_scout
    lq_xu_dbell_lpid_match_latch_act <= lit(1, width: 1)
    lq_xu_dbell_lpid_match_latch_scin <= lq_xu_dbell_pirtag_latch_scout[13]
    lq_xu_dbell_pirtag_latch_act <= lit(1, width: 1)
    lq_xu_dbell_pirtag_latch_scin <= cat(lq_xu_dbell_pirtag_latch_scout[12..0], dbell_present_latch_scout)
    dbell_present_latch_act <= lit(1, width: 1)
    dbell_present_latch_scin <= cdbell_present_latch_scout
    cdbell_present_latch_act <= lit(1, width: 1)
    cdbell_present_latch_scin <= gdbell_present_latch_scout
    gdbell_present_latch_act <= lit(1, width: 1)
    gdbell_present_latch_scin <= gcdbell_present_latch_scout
    gcdbell_present_latch_act <= lit(1, width: 1)
    gcdbell_present_latch_scin <= gmcdbell_present_latch_scout
    gmcdbell_present_latch_act <= lit(1, width: 1)
    gmcdbell_present_latch_scin <= xucr0_clfc_latch_scout
    xucr0_clfc_latch_act <= lit(1, width: 1)
    xucr0_clfc_latch_scin <= iu_run_thread_latch_scout
    iu_run_thread_latch_act <= lit(1, width: 1)
    iu_run_thread_latch_scin <= inj_sprg_ecc_latch_scout
    inj_sprg_ecc_latch_act <= lit(1, width: 1)
    inj_sprg_ecc_latch_scin <= dbell_interrupt_latch_scout
    dbell_interrupt_latch_act <= lit(1, width: 1)
    dbell_interrupt_latch_scin <= cdbell_interrupt_latch_scout
    cdbell_interrupt_latch_act <= lit(1, width: 1)
    cdbell_interrupt_latch_scin <= gdbell_interrupt_latch_scout
    gdbell_interrupt_latch_act <= lit(1, width: 1)
    gdbell_interrupt_latch_scin <= gcdbell_interrupt_latch_scout
    gcdbell_interrupt_latch_act <= lit(1, width: 1)
    gcdbell_interrupt_latch_scin <= gmcdbell_interrupt_latch_scout
    gmcdbell_interrupt_latch_act <= lit(1, width: 1)
    gmcdbell_interrupt_latch_scin <= iu_quiesce_latch_scout
    iu_quiesce_latch_act <= lit(1, width: 1)
    iu_quiesce_latch_scin <= iu_icache_quiesce_latch_scout
    iu_icache_quiesce_latch_act <= lit(1, width: 1)
    iu_icache_quiesce_latch_scin <= lsu_quiesce_latch_scout
    lsu_quiesce_latch_act <= lit(1, width: 1)
    lsu_quiesce_latch_scin <= mm_quiesce_latch_scout
    mm_quiesce_latch_act <= lit(1, width: 1)
    mm_quiesce_latch_scin <= bx_quiesce_latch_scout
    bx_quiesce_latch_act <= lit(1, width: 1)
    bx_quiesce_latch_scin <= quiesce_latch_scout
    quiesce_latch_act <= lit(1, width: 1)
    quiesce_latch_scin <= quiesced_latch_scout
    quiesced_latch_act <= lit(1, width: 1)
    quiesced_latch_scin <= instr_trace_mode_latch_scout
    instr_trace_mode_latch_act <= lit(1, width: 1)
    instr_trace_mode_latch_scin <= instr_trace_tid_latch_scout[1]
    instr_trace_tid_latch_act <= lit(1, width: 1)
    instr_trace_tid_latch_scin <= cat(instr_trace_tid_latch_scout[0], timer_update_latch_scout)
    timer_update_latch_act <= lit(1, width: 1)
    timer_update_latch_scin <= spr_xu_ord_read_done_latch_scout
    spr_xu_ord_read_done_latch_act <= lit(1, width: 1)
    spr_xu_ord_read_done_latch_scin <= spr_xu_ord_write_done_latch_scout
    spr_xu_ord_write_done_latch_act <= lit(1, width: 1)
    spr_xu_ord_write_done_latch_scin <= xu_spr_ord_ready_latch_scout
    xu_spr_ord_ready_latch_act <= lit(1, width: 1)
    xu_spr_ord_ready_latch_scin <= ex4_sspr_val_latch_scout
    ex4_sspr_val_latch_act <= lit(1, width: 1)
    ex4_sspr_val_latch_scin <= flush_latch_scout
    flush_latch_act <= lit(1, width: 1)
    flush_latch_scin <= ex1_ifar_latch_scout[19]
    ex1_ifar_latch_act <= ex0_act
    ex1_ifar_latch_scin <= cat(ex1_ifar_latch_scout[18..0], ex2_ifar_latch_scout[19])
    ex2_ifar_latch_act <= exx_act_3_3
    ex2_ifar_latch_scin <= cat(ex2_ifar_latch_scout[18..0], ram_active_latch_scout)
    ram_active_latch_act <= lit(1, width: 1)
    ram_active_latch_scin <= timer_div_latch_scout[4]
    timer_div_latch_scin <= cat(timer_div_latch_scout[3..0], msrovride_enab_2_latch_scout)
    msrovride_enab_2_latch_act <= lit(1, width: 1)
    msrovride_enab_2_latch_scin <= msrovride_enab_3_latch_scout
    msrovride_enab_3_latch_act <= lit(1, width: 1)
    msrovride_enab_3_latch_scin <= ex3_wait_flush_latch_scout
    ex3_wait_flush_latch_act <= lit(1, width: 1)
    ex3_wait_flush_latch_scin <= ex4_wait_flush_latch_scout
    ex4_wait_flush_latch_act <= lit(1, width: 1)
    ex4_wait_flush_latch_scin <= pc_xu_pm_hold_thread_latch_scout
    pc_xu_pm_hold_thread_latch_act <= lit(1, width: 1)
    pc_xu_pm_hold_thread_latch_scin <= power_savings_on_latch_scout
    power_savings_on_latch_act <= lit(1, width: 1)
    power_savings_on_latch_scin <= perf_event_bus_latch_scout[3]
    perf_event_bus_latch_scin <= cat(perf_event_bus_latch_scout[2..0], perf_event_en_latch_scout)
    perf_event_en_latch_scin <= spare_0_latch_scanout[15]
    spare_0_lcb_act <= lit(1, width: 1)
    spare_0_latch_scanin <= cat(spare_0_latch_scanout[14..0], quiesced_fctr_scout)
    quiesced_fctr_scin <= scan_in[0]
    quiesced_fctr_delay <= lit(15, width: 4)
    ccr0_we_latch_act <= lit(1, width: 1)
    ccr0_we_latch_scin <= bcfg_scan_in
    exx_act_0_0 <= exx_act_q[0]
    exx_act_1_1 <= (exx_act_q[1] | ex3_spr_we_q)
    exx_act_2_2 <= exx_act_q[2]
    exx_act_3_3 <= exx_act_q[3]
    exx_act <= cat(ex0_act, exx_act_3_3, exx_act_2_2, exx_act_1_1, exx_act_0_0)
    exx_act_data_0_0 <= exx_act_1_1
    exx_act_data_1_1 <= exx_act_2_2
    exx_act_data_2_2 <= exx_act_3_3
    exx_act_data <= cat(exx_act_data_2_2, exx_act_data_1_1, exx_act_data_0_0)
    perf_events_6_6 <= (perf_event_en_q & mul_spr_running)
    perf_events_7_7 <= (perf_event_en_q & div_spr_running)
    _perf_events_8_8_137 = ((((cpl_dbell_taken_q | cpl_cdbell_taken_q) | cpl_gdbell_taken_q) | cpl_gcdbell_taken_q) | cpl_gmcdbell_taken_q)
    perf_events_8_8 <= (perf_event_en_q & _perf_events_8_8_137)
    perf_events_9_9 <= (perf_event_en_q & tspr_cspr_async_int[0])
    perf_events_10_10 <= (perf_event_en_q & tspr_cspr_async_int[1])
    perf_events_11_11 <= (perf_event_en_q & tspr_cspr_async_int[2])
    perf_events_12_12 <= (perf_event_en_q & waitrsv_val_q)
    perf_events_13_13 <= (perf_event_en_q & tb_act_q)
    perf_events_14_14 <= (perf_event_en_q & running)
    perf_events <= cat(
      core_event, perf_events_14_14, perf_events_13_13, perf_events_12_12, perf_events_11_11,
      perf_events_10_10, perf_events_9_9, perf_events_8_8, perf_events_7_7, perf_events_6_6,
      lit(0, width: 6)
    )
    cspr_tspr_timebase_taps_0_0 <= tbl_q[24]
    cspr_tspr_timebase_taps_1_1 <= tbl_q[8]
    cspr_tspr_timebase_taps_2_2 <= tbl_q[20]
    cspr_tspr_timebase_taps_3_3 <= tbl_q[24]
    cspr_tspr_timebase_taps_4_4 <= tbl_q[10]
    cspr_tspr_timebase_taps_5_5 <= tbl_q[14]
    cspr_tspr_timebase_taps_6_6 <= tbl_q[18]
    cspr_tspr_timebase_taps_7_7 <= tbl_q[22]
    cspr_tspr_timebase_taps_8_8 <= tbl_q[26]
    cspr_tspr_timebase_taps_9_9 <= tbl_q[30]
    cspr_tspr_timebase_taps <= cat(
      cspr_tspr_timebase_taps_9_9, cspr_tspr_timebase_taps_8_8, cspr_tspr_timebase_taps_7_7,
      cspr_tspr_timebase_taps_6_6, cspr_tspr_timebase_taps_5_5, cspr_tspr_timebase_taps_4_4,
      cspr_tspr_timebase_taps_3_3, cspr_tspr_timebase_taps_2_2, cspr_tspr_timebase_taps_1_1,
      cspr_tspr_timebase_taps_0_0
    )
    ex3_aspr_rdata_d_70_0 <= aspr_cspr_ex2_rdata[70..0]
    ex3_aspr_rdata_d_71_71 <= aspr_cspr_ex2_rdata[71]
    ex3_aspr_rdata_d <= cat(ex3_aspr_rdata_d_71_71, ex3_aspr_rdata_d_70_0)
    ex4_aspr_rt_31_0 <= (ex4_corr_rdata_q[31..0] & ex4_aspr_re_q[0].replicate(32))
    ex4_aspr_rt_63_32 <= (ex4_corr_rdata_q[63..32] & ex4_aspr_re_q[1].replicate(32))
    ex4_aspr_rt <= cat(ex4_aspr_rt_63_32, ex4_aspr_rt_31_0)
    _ex1_aspr_re_0_0_138 = (((((ex1_gsprg0_re | ex1_gsprg1_re) | ex1_gsprg2_re) | ex1_gsprg3_re) | ex1_sprg0_re) | ex1_sprg1_re)
    _ex1_aspr_re_0_0_139 = (((((_ex1_aspr_re_0_0_138 | ex1_sprg2_re) | ex1_sprg3_re) | ex1_sprg4_re) | ex1_sprg5_re) | ex1_sprg6_re)
    ex1_aspr_re_0_0 <= (ex1_is_mfspr & (((_ex1_aspr_re_0_0_139 | ex1_sprg7_re) | ex1_sprg8_re) | ex1_vrsave_re))
    ex1_aspr_re_1_1 <= (ex1_aspr_re_0_0 & (~ex1_vrsave_re))
    ex1_aspr_re <= cat(ex1_aspr_re_1_1, ex1_aspr_re_0_0)
    ex2_rt_0_0 <= ((ex4_corr_rdata_q[0] & ex4_sprg_ce_q[1]) | (xu_spr_ex2_rs1[0] & (~ex4_sprg_ce_q[1])))
    ex2_rt_1_1 <= ((ex4_corr_rdata_q[1] & ex4_sprg_ce_q[2]) | (xu_spr_ex2_rs1[1] & (~ex4_sprg_ce_q[2])))
    ex2_rt_2_2 <= ((ex4_corr_rdata_q[2] & ex4_sprg_ce_q[3]) | (xu_spr_ex2_rs1[2] & (~ex4_sprg_ce_q[3])))
    ex2_rt_3_3 <= ((ex4_corr_rdata_q[3] & ex4_sprg_ce_q[4]) | (xu_spr_ex2_rs1[3] & (~ex4_sprg_ce_q[4])))
    ex2_rt_4_4 <= ((ex4_corr_rdata_q[4] & ex4_sprg_ce_q[5]) | (xu_spr_ex2_rs1[4] & (~ex4_sprg_ce_q[5])))
    ex2_rt_5_5 <= ((ex4_corr_rdata_q[5] & ex4_sprg_ce_q[6]) | (xu_spr_ex2_rs1[5] & (~ex4_sprg_ce_q[6])))
    ex2_rt_6_6 <= ((ex4_corr_rdata_q[6] & ex4_sprg_ce_q[7]) | (xu_spr_ex2_rs1[6] & (~ex4_sprg_ce_q[7])))
    ex2_rt_7_7 <= ((ex4_corr_rdata_q[7] & ex4_sprg_ce_q[8]) | (xu_spr_ex2_rs1[7] & (~ex4_sprg_ce_q[8])))
    ex2_rt_8_8 <= ((ex4_corr_rdata_q[8] & ex4_sprg_ce_q[1]) | (xu_spr_ex2_rs1[8] & (~ex4_sprg_ce_q[1])))
    ex2_rt_9_9 <= ((ex4_corr_rdata_q[9] & ex4_sprg_ce_q[2]) | (xu_spr_ex2_rs1[9] & (~ex4_sprg_ce_q[2])))
    ex2_rt_10_10 <= ((ex4_corr_rdata_q[10] & ex4_sprg_ce_q[3]) | (xu_spr_ex2_rs1[10] & (~ex4_sprg_ce_q[3])))
    ex2_rt_11_11 <= ((ex4_corr_rdata_q[11] & ex4_sprg_ce_q[4]) | (xu_spr_ex2_rs1[11] & (~ex4_sprg_ce_q[4])))
    ex2_rt_12_12 <= ((ex4_corr_rdata_q[12] & ex4_sprg_ce_q[5]) | (xu_spr_ex2_rs1[12] & (~ex4_sprg_ce_q[5])))
    ex2_rt_13_13 <= ((ex4_corr_rdata_q[13] & ex4_sprg_ce_q[6]) | (xu_spr_ex2_rs1[13] & (~ex4_sprg_ce_q[6])))
    ex2_rt_14_14 <= ((ex4_corr_rdata_q[14] & ex4_sprg_ce_q[7]) | (xu_spr_ex2_rs1[14] & (~ex4_sprg_ce_q[7])))
    ex2_rt_15_15 <= ((ex4_corr_rdata_q[15] & ex4_sprg_ce_q[8]) | (xu_spr_ex2_rs1[15] & (~ex4_sprg_ce_q[8])))
    ex2_rt_16_16 <= ((ex4_corr_rdata_q[16] & ex4_sprg_ce_q[1]) | (xu_spr_ex2_rs1[16] & (~ex4_sprg_ce_q[1])))
    ex2_rt_17_17 <= ((ex4_corr_rdata_q[17] & ex4_sprg_ce_q[2]) | (xu_spr_ex2_rs1[17] & (~ex4_sprg_ce_q[2])))
    ex2_rt_18_18 <= ((ex4_corr_rdata_q[18] & ex4_sprg_ce_q[3]) | (xu_spr_ex2_rs1[18] & (~ex4_sprg_ce_q[3])))
    ex2_rt_19_19 <= ((ex4_corr_rdata_q[19] & ex4_sprg_ce_q[4]) | (xu_spr_ex2_rs1[19] & (~ex4_sprg_ce_q[4])))
    ex2_rt_20_20 <= ((ex4_corr_rdata_q[20] & ex4_sprg_ce_q[5]) | (xu_spr_ex2_rs1[20] & (~ex4_sprg_ce_q[5])))
    ex2_rt_21_21 <= ((ex4_corr_rdata_q[21] & ex4_sprg_ce_q[6]) | (xu_spr_ex2_rs1[21] & (~ex4_sprg_ce_q[6])))
    ex2_rt_22_22 <= ((ex4_corr_rdata_q[22] & ex4_sprg_ce_q[7]) | (xu_spr_ex2_rs1[22] & (~ex4_sprg_ce_q[7])))
    ex2_rt_23_23 <= ((ex4_corr_rdata_q[23] & ex4_sprg_ce_q[8]) | (xu_spr_ex2_rs1[23] & (~ex4_sprg_ce_q[8])))
    ex2_rt_24_24 <= ((ex4_corr_rdata_q[24] & ex4_sprg_ce_q[1]) | (xu_spr_ex2_rs1[24] & (~ex4_sprg_ce_q[1])))
    ex2_rt_25_25 <= ((ex4_corr_rdata_q[25] & ex4_sprg_ce_q[2]) | (xu_spr_ex2_rs1[25] & (~ex4_sprg_ce_q[2])))
    ex2_rt_26_26 <= ((ex4_corr_rdata_q[26] & ex4_sprg_ce_q[3]) | (xu_spr_ex2_rs1[26] & (~ex4_sprg_ce_q[3])))
    ex2_rt_27_27 <= ((ex4_corr_rdata_q[27] & ex4_sprg_ce_q[4]) | (xu_spr_ex2_rs1[27] & (~ex4_sprg_ce_q[4])))
    ex2_rt_28_28 <= ((ex4_corr_rdata_q[28] & ex4_sprg_ce_q[5]) | (xu_spr_ex2_rs1[28] & (~ex4_sprg_ce_q[5])))
    ex2_rt_29_29 <= ((ex4_corr_rdata_q[29] & ex4_sprg_ce_q[6]) | (xu_spr_ex2_rs1[29] & (~ex4_sprg_ce_q[6])))
    ex2_rt_30_30 <= ((ex4_corr_rdata_q[30] & ex4_sprg_ce_q[7]) | (xu_spr_ex2_rs1[30] & (~ex4_sprg_ce_q[7])))
    ex2_rt_31_31 <= ((ex4_corr_rdata_q[31] & ex4_sprg_ce_q[8]) | (xu_spr_ex2_rs1[31] & (~ex4_sprg_ce_q[8])))
    ex2_rt_32_32 <= ((ex4_corr_rdata_q[32] & ex4_sprg_ce_q[1]) | (xu_spr_ex2_rs1[32] & (~ex4_sprg_ce_q[1])))
    ex2_rt_33_33 <= ((ex4_corr_rdata_q[33] & ex4_sprg_ce_q[2]) | (xu_spr_ex2_rs1[33] & (~ex4_sprg_ce_q[2])))
    ex2_rt_34_34 <= ((ex4_corr_rdata_q[34] & ex4_sprg_ce_q[3]) | (xu_spr_ex2_rs1[34] & (~ex4_sprg_ce_q[3])))
    ex2_rt_35_35 <= ((ex4_corr_rdata_q[35] & ex4_sprg_ce_q[4]) | (xu_spr_ex2_rs1[35] & (~ex4_sprg_ce_q[4])))
    ex2_rt_36_36 <= ((ex4_corr_rdata_q[36] & ex4_sprg_ce_q[5]) | (xu_spr_ex2_rs1[36] & (~ex4_sprg_ce_q[5])))
    ex2_rt_37_37 <= ((ex4_corr_rdata_q[37] & ex4_sprg_ce_q[6]) | (xu_spr_ex2_rs1[37] & (~ex4_sprg_ce_q[6])))
    ex2_rt_38_38 <= ((ex4_corr_rdata_q[38] & ex4_sprg_ce_q[7]) | (xu_spr_ex2_rs1[38] & (~ex4_sprg_ce_q[7])))
    ex2_rt_39_39 <= ((ex4_corr_rdata_q[39] & ex4_sprg_ce_q[8]) | (xu_spr_ex2_rs1[39] & (~ex4_sprg_ce_q[8])))
    ex2_rt_40_40 <= ((ex4_corr_rdata_q[40] & ex4_sprg_ce_q[1]) | (xu_spr_ex2_rs1[40] & (~ex4_sprg_ce_q[1])))
    ex2_rt_41_41 <= ((ex4_corr_rdata_q[41] & ex4_sprg_ce_q[2]) | (xu_spr_ex2_rs1[41] & (~ex4_sprg_ce_q[2])))
    ex2_rt_42_42 <= ((ex4_corr_rdata_q[42] & ex4_sprg_ce_q[3]) | (xu_spr_ex2_rs1[42] & (~ex4_sprg_ce_q[3])))
    ex2_rt_43_43 <= ((ex4_corr_rdata_q[43] & ex4_sprg_ce_q[4]) | (xu_spr_ex2_rs1[43] & (~ex4_sprg_ce_q[4])))
    ex2_rt_44_44 <= ((ex4_corr_rdata_q[44] & ex4_sprg_ce_q[5]) | (xu_spr_ex2_rs1[44] & (~ex4_sprg_ce_q[5])))
    ex2_rt_45_45 <= ((ex4_corr_rdata_q[45] & ex4_sprg_ce_q[6]) | (xu_spr_ex2_rs1[45] & (~ex4_sprg_ce_q[6])))
    ex2_rt_46_46 <= ((ex4_corr_rdata_q[46] & ex4_sprg_ce_q[7]) | (xu_spr_ex2_rs1[46] & (~ex4_sprg_ce_q[7])))
    ex2_rt_47_47 <= ((ex4_corr_rdata_q[47] & ex4_sprg_ce_q[8]) | (xu_spr_ex2_rs1[47] & (~ex4_sprg_ce_q[8])))
    ex2_rt_48_48 <= ((ex4_corr_rdata_q[48] & ex4_sprg_ce_q[1]) | (xu_spr_ex2_rs1[48] & (~ex4_sprg_ce_q[1])))
    ex2_rt_49_49 <= ((ex4_corr_rdata_q[49] & ex4_sprg_ce_q[2]) | (xu_spr_ex2_rs1[49] & (~ex4_sprg_ce_q[2])))
    ex2_rt_50_50 <= ((ex4_corr_rdata_q[50] & ex4_sprg_ce_q[3]) | (xu_spr_ex2_rs1[50] & (~ex4_sprg_ce_q[3])))
    ex2_rt_51_51 <= ((ex4_corr_rdata_q[51] & ex4_sprg_ce_q[4]) | (xu_spr_ex2_rs1[51] & (~ex4_sprg_ce_q[4])))
    ex2_rt_52_52 <= ((ex4_corr_rdata_q[52] & ex4_sprg_ce_q[5]) | (xu_spr_ex2_rs1[52] & (~ex4_sprg_ce_q[5])))
    ex2_rt_53_53 <= ((ex4_corr_rdata_q[53] & ex4_sprg_ce_q[6]) | (xu_spr_ex2_rs1[53] & (~ex4_sprg_ce_q[6])))
    ex2_rt_54_54 <= ((ex4_corr_rdata_q[54] & ex4_sprg_ce_q[7]) | (xu_spr_ex2_rs1[54] & (~ex4_sprg_ce_q[7])))
    ex2_rt_55_55 <= ((ex4_corr_rdata_q[55] & ex4_sprg_ce_q[8]) | (xu_spr_ex2_rs1[55] & (~ex4_sprg_ce_q[8])))
    ex2_rt_56_56 <= ((ex4_corr_rdata_q[56] & ex4_sprg_ce_q[1]) | (xu_spr_ex2_rs1[56] & (~ex4_sprg_ce_q[1])))
    ex2_rt_57_57 <= ((ex4_corr_rdata_q[57] & ex4_sprg_ce_q[2]) | (xu_spr_ex2_rs1[57] & (~ex4_sprg_ce_q[2])))
    ex2_rt_58_58 <= ((ex4_corr_rdata_q[58] & ex4_sprg_ce_q[3]) | (xu_spr_ex2_rs1[58] & (~ex4_sprg_ce_q[3])))
    ex2_rt_59_59 <= ((ex4_corr_rdata_q[59] & ex4_sprg_ce_q[4]) | (xu_spr_ex2_rs1[59] & (~ex4_sprg_ce_q[4])))
    ex2_rt_60_60 <= ((ex4_corr_rdata_q[60] & ex4_sprg_ce_q[5]) | (xu_spr_ex2_rs1[60] & (~ex4_sprg_ce_q[5])))
    ex2_rt_61_61 <= ((ex4_corr_rdata_q[61] & ex4_sprg_ce_q[6]) | (xu_spr_ex2_rs1[61] & (~ex4_sprg_ce_q[6])))
    ex2_rt_62_62 <= ((ex4_corr_rdata_q[62] & ex4_sprg_ce_q[7]) | (xu_spr_ex2_rs1[62] & (~ex4_sprg_ce_q[7])))
    ex2_rt_63_63 <= ((ex4_corr_rdata_q[63] & ex4_sprg_ce_q[8]) | (xu_spr_ex2_rs1[63] & (~ex4_sprg_ce_q[8])))
    ex2_rt <= cat(
      ex2_rt_63_63, ex2_rt_62_62, ex2_rt_61_61, ex2_rt_60_60, ex2_rt_59_59, ex2_rt_58_58,
      ex2_rt_57_57, ex2_rt_56_56, ex2_rt_55_55, ex2_rt_54_54, ex2_rt_53_53, ex2_rt_52_52,
      ex2_rt_51_51, ex2_rt_50_50, ex2_rt_49_49, ex2_rt_48_48, ex2_rt_47_47, ex2_rt_46_46,
      ex2_rt_45_45, ex2_rt_44_44, ex2_rt_43_43, ex2_rt_42_42, ex2_rt_41_41, ex2_rt_40_40,
      ex2_rt_39_39, ex2_rt_38_38, ex2_rt_37_37, ex2_rt_36_36, ex2_rt_35_35, ex2_rt_34_34,
      ex2_rt_33_33, ex2_rt_32_32, ex2_rt_31_31, ex2_rt_30_30, ex2_rt_29_29, ex2_rt_28_28,
      ex2_rt_27_27, ex2_rt_26_26, ex2_rt_25_25, ex2_rt_24_24, ex2_rt_23_23, ex2_rt_22_22,
      ex2_rt_21_21, ex2_rt_20_20, ex2_rt_19_19, ex2_rt_18_18, ex2_rt_17_17, ex2_rt_16_16,
      ex2_rt_15_15, ex2_rt_14_14, ex2_rt_13_13, ex2_rt_12_12, ex2_rt_11_11, ex2_rt_10_10, ex2_rt_9_9,
      ex2_rt_8_8, ex2_rt_7_7, ex2_rt_6_6, ex2_rt_5_5, ex2_rt_4_4, ex2_rt_3_3, ex2_rt_2_2, ex2_rt_1_1,
      ex2_rt_0_0
    )
    ex2_rt_inj_0_0 <= (ex2_rt_0_0 ^ ex2_inj_ecc)
    ex2_rt_inj_63_1 <= cat(
      ex2_rt_63_63, ex2_rt_62_62, ex2_rt_61_61, ex2_rt_60_60, ex2_rt_59_59, ex2_rt_58_58,
      ex2_rt_57_57, ex2_rt_56_56, ex2_rt_55_55, ex2_rt_54_54, ex2_rt_53_53, ex2_rt_52_52,
      ex2_rt_51_51, ex2_rt_50_50, ex2_rt_49_49, ex2_rt_48_48, ex2_rt_47_47, ex2_rt_46_46,
      ex2_rt_45_45, ex2_rt_44_44, ex2_rt_43_43, ex2_rt_42_42, ex2_rt_41_41, ex2_rt_40_40,
      ex2_rt_39_39, ex2_rt_38_38, ex2_rt_37_37, ex2_rt_36_36, ex2_rt_35_35, ex2_rt_34_34,
      ex2_rt_33_33, ex2_rt_32_32, ex2_rt_31_31, ex2_rt_30_30, ex2_rt_29_29, ex2_rt_28_28,
      ex2_rt_27_27, ex2_rt_26_26, ex2_rt_25_25, ex2_rt_24_24, ex2_rt_23_23, ex2_rt_22_22,
      ex2_rt_21_21, ex2_rt_20_20, ex2_rt_19_19, ex2_rt_18_18, ex2_rt_17_17, ex2_rt_16_16,
      ex2_rt_15_15, ex2_rt_14_14, ex2_rt_13_13, ex2_rt_12_12, ex2_rt_11_11, ex2_rt_10_10, ex2_rt_9_9,
      ex2_rt_8_8, ex2_rt_7_7, ex2_rt_6_6, ex2_rt_5_5, ex2_rt_4_4, ex2_rt_3_3, ex2_rt_2_2, ex2_rt_1_1
    )
    ex2_rt_inj <= cat(ex2_rt_inj_63_1, ex2_rt_inj_0_0)
    _siv_385_0_140 = cat(
      ex3_rt_latch_scout[66..0], ex3_wait_latch_scout, ex3_aspr_ce_addr_latch_scout,
      ex3_aspr_re_latch_scout, ex4_val_latch_scout, ex4_aspr_re_latch_scout, ex4_spr_rt_latch_scout,
      ex4_corr_rdata_latch_scout, ex4_sprg_ce_latch_scout, ex4_aspr_ce_addr_latch_scout,
      ex4_hypv_spr_latch_scout, ex4_illeg_spr_latch_scout, ex4_priv_spr_latch_scout,
      ex4_np1_flush_latch_scout, ex5_sprg_ce_latch_scout, ex4_sprg_ue_latch_scout,
      ex5_sprg_ue_latch_scout, cpl_dbell_taken_latch_scout, cpl_cdbell_taken_latch_scout,
      cpl_gdbell_taken_latch_scout, cpl_gcdbell_taken_latch_scout, cpl_gmcdbell_taken_latch_scout,
      set_xucr0_cslc_latch_scout, set_xucr0_cul_latch_scout, set_xucr0_clo_latch_scout,
      ex3_np1_flush_latch_scout, running_latch_scout, llpri_latch_scout, dec_dbg_dis_latch_scout,
      tb_dbg_dis_latch_scout, tb_act_latch_scout, ext_dbg_dis_latch_scout, msrovride_enab_latch_scout,
      waitimpl_val_latch_scout, waitrsv_val_latch_scout, an_ac_reservation_vld_latch_scout,
      an_ac_sleep_en_latch_scout, an_ac_coreid_latch_scout, tb_update_enable_latch_scout,
      tb_update_pulse_latch_scout, tb_update_pulse_1_latch_scout, pc_xu_reset_wd_complete_latch_scout,
      pc_xu_reset_3_complete_latch_scout, pc_xu_reset_2_complete_latch_scout,
      pc_xu_reset_1_complete_latch_scout, lq_xu_dbell_val_latch_scout, lq_xu_dbell_type_latch_scout,
      lq_xu_dbell_brdcast_latch_scout, lq_xu_dbell_lpid_match_latch_scout,
      lq_xu_dbell_pirtag_latch_scout, dbell_present_latch_scout, cdbell_present_latch_scout,
      gdbell_present_latch_scout, gcdbell_present_latch_scout, gmcdbell_present_latch_scout,
      xucr0_clfc_latch_scout, iu_run_thread_latch_scout, inj_sprg_ecc_latch_scout,
      dbell_interrupt_latch_scout, cdbell_interrupt_latch_scout, gdbell_interrupt_latch_scout,
      gcdbell_interrupt_latch_scout, gmcdbell_interrupt_latch_scout, iu_quiesce_latch_scout,
      iu_icache_quiesce_latch_scout, lsu_quiesce_latch_scout, mm_quiesce_latch_scout,
      bx_quiesce_latch_scout, quiesce_latch_scout, quiesced_latch_scout, instr_trace_mode_latch_scout,
      instr_trace_tid_latch_scout, timer_update_latch_scout, spr_xu_ord_read_done_latch_scout,
      spr_xu_ord_write_done_latch_scout, xu_spr_ord_ready_latch_scout, ex4_sspr_val_latch_scout,
      flush_latch_scout, ex1_ifar_latch_scout, ex2_ifar_latch_scout, ram_active_latch_scout,
      timer_div_latch_scout, msrovride_enab_2_latch_scout, msrovride_enab_3_latch_scout,
      ex3_wait_flush_latch_scout, ex4_wait_flush_latch_scout, pc_xu_pm_hold_thread_latch_scout,
      power_savings_on_latch_scout, perf_event_bus_latch_scout, perf_event_en_latch_scout,
      spare_0_latch_scanout, quiesced_fctr_scout
    )
    siv_385_0 <= cat(_siv_385_0_140, scan_in[0])
    _siv_785_386_141 = cat(
      ccr1_latch_scout[22..0], tbl_latch_scout, tbu_latch_scout, xesr1_latch_scout, xesr2_latch_scout,
      exx_act_latch_scout, ex0_val_latch_scout, ex1_val_latch_scout, ex1_aspr_act_latch_scout,
      ex1_aspr_tid_latch_scout, ex1_tid_latch_scout, ex1_instr_latch_scout, ex1_msr_gs_latch_scout,
      ex2_val_latch_scout, ex2_val_rd_latch_scout, ex2_val_wr_latch_scout, ex2_tid_latch_scout,
      ex2_aspr_addr_latch_scout, ex2_is_mfspr_latch_scout, ex2_is_mftb_latch_scout,
      ex2_is_mtmsr_latch_scout, ex2_is_mtspr_latch_scout, ex2_is_wait_latch_scout,
      ex2_priv_instr_latch_scout, ex2_hypv_instr_latch_scout, ex2_wait_wc_latch_scout,
      ex2_is_msgclr_latch_scout, ex2_instr_latch_scout, ex2_msr_gs_latch_scout,
      ex2_tenc_we_latch_scout, ex2_ccr0_we_latch_scout, ex2_aspr_re_latch_scout, ex2_dnh_latch_scout,
      ex3_val_latch_scout, ex3_val_rd_latch_scout, ex3_sspr_wr_val_latch_scout,
      ex3_sspr_rd_val_latch_scout, ex3_spr_we_latch_scout, ex3_aspr_we_latch_scout,
      ex3_aspr_addr_latch_scout, ex3_tid_latch_scout, ex3_aspr_rdata_latch_scout,
      ex3_is_mtspr_latch_scout, ex3_wait_wc_latch_scout, ex3_is_msgclr_latch_scout,
      ex3_instr_latch_scout, ex3_cspr_rt_latch_scout, ex3_hypv_spr_latch_scout,
      ex3_illeg_spr_latch_scout, ex3_priv_spr_latch_scout, ex3_rt_latch_scout[71..68]
    )
    siv_785_386 <= cat(_siv_785_386_141, scan_in[1])
    siv <= cat(siv_785_386, siv_385_0)
    scan_out_0_0 <= ex3_rt_latch_scout[67]
    scan_out_1_1 <= ccr1_latch_scout[23]
    scan_out <= cat(scan_out_1_1, scan_out_0_0)
    sov_bcfg <= cat(ccr0_latch_scout, tens_latch_scout, ccr0_we_latch_scout)
    sov <= cat(
      ccr1_latch_scout, tbl_latch_scout, tbu_latch_scout, xesr1_latch_scout, xesr2_latch_scout,
      exx_act_latch_scout, ex0_val_latch_scout, ex1_val_latch_scout, ex1_aspr_act_latch_scout,
      ex1_aspr_tid_latch_scout, ex1_tid_latch_scout, ex1_instr_latch_scout, ex1_msr_gs_latch_scout,
      ex2_val_latch_scout, ex2_val_rd_latch_scout, ex2_val_wr_latch_scout, ex2_tid_latch_scout,
      ex2_aspr_addr_latch_scout, ex2_is_mfspr_latch_scout, ex2_is_mftb_latch_scout,
      ex2_is_mtmsr_latch_scout, ex2_is_mtspr_latch_scout, ex2_is_wait_latch_scout,
      ex2_priv_instr_latch_scout, ex2_hypv_instr_latch_scout, ex2_wait_wc_latch_scout,
      ex2_is_msgclr_latch_scout, ex2_instr_latch_scout, ex2_msr_gs_latch_scout,
      ex2_tenc_we_latch_scout, ex2_ccr0_we_latch_scout, ex2_aspr_re_latch_scout, ex2_dnh_latch_scout,
      ex3_val_latch_scout, ex3_val_rd_latch_scout, ex3_sspr_wr_val_latch_scout,
      ex3_sspr_rd_val_latch_scout, ex3_spr_we_latch_scout, ex3_aspr_we_latch_scout,
      ex3_aspr_addr_latch_scout, ex3_tid_latch_scout, ex3_aspr_rdata_latch_scout,
      ex3_is_mtspr_latch_scout, ex3_wait_wc_latch_scout, ex3_is_msgclr_latch_scout,
      ex3_instr_latch_scout, ex3_cspr_rt_latch_scout, ex3_hypv_spr_latch_scout,
      ex3_illeg_spr_latch_scout, ex3_priv_spr_latch_scout, ex3_rt_latch_scout, ex3_wait_latch_scout,
      ex3_aspr_ce_addr_latch_scout, ex3_aspr_re_latch_scout, ex4_val_latch_scout,
      ex4_aspr_re_latch_scout, ex4_spr_rt_latch_scout, ex4_corr_rdata_latch_scout,
      ex4_sprg_ce_latch_scout, ex4_aspr_ce_addr_latch_scout, ex4_hypv_spr_latch_scout,
      ex4_illeg_spr_latch_scout, ex4_priv_spr_latch_scout, ex4_np1_flush_latch_scout,
      ex5_sprg_ce_latch_scout, ex4_sprg_ue_latch_scout, ex5_sprg_ue_latch_scout,
      cpl_dbell_taken_latch_scout, cpl_cdbell_taken_latch_scout, cpl_gdbell_taken_latch_scout,
      cpl_gcdbell_taken_latch_scout, cpl_gmcdbell_taken_latch_scout, set_xucr0_cslc_latch_scout,
      set_xucr0_cul_latch_scout, set_xucr0_clo_latch_scout, ex3_np1_flush_latch_scout,
      running_latch_scout, llpri_latch_scout, dec_dbg_dis_latch_scout, tb_dbg_dis_latch_scout,
      tb_act_latch_scout, ext_dbg_dis_latch_scout, msrovride_enab_latch_scout,
      waitimpl_val_latch_scout, waitrsv_val_latch_scout, an_ac_reservation_vld_latch_scout,
      an_ac_sleep_en_latch_scout, an_ac_coreid_latch_scout, tb_update_enable_latch_scout,
      tb_update_pulse_latch_scout, tb_update_pulse_1_latch_scout, pc_xu_reset_wd_complete_latch_scout,
      pc_xu_reset_3_complete_latch_scout, pc_xu_reset_2_complete_latch_scout,
      pc_xu_reset_1_complete_latch_scout, lq_xu_dbell_val_latch_scout, lq_xu_dbell_type_latch_scout,
      lq_xu_dbell_brdcast_latch_scout, lq_xu_dbell_lpid_match_latch_scout,
      lq_xu_dbell_pirtag_latch_scout, dbell_present_latch_scout, cdbell_present_latch_scout,
      gdbell_present_latch_scout, gcdbell_present_latch_scout, gmcdbell_present_latch_scout,
      xucr0_clfc_latch_scout, iu_run_thread_latch_scout, inj_sprg_ecc_latch_scout,
      dbell_interrupt_latch_scout, cdbell_interrupt_latch_scout, gdbell_interrupt_latch_scout,
      gcdbell_interrupt_latch_scout, gmcdbell_interrupt_latch_scout, iu_quiesce_latch_scout,
      iu_icache_quiesce_latch_scout, lsu_quiesce_latch_scout, mm_quiesce_latch_scout,
      bx_quiesce_latch_scout, quiesce_latch_scout, quiesced_latch_scout, instr_trace_mode_latch_scout,
      instr_trace_tid_latch_scout, timer_update_latch_scout, spr_xu_ord_read_done_latch_scout,
      spr_xu_ord_write_done_latch_scout, xu_spr_ord_ready_latch_scout, ex4_sspr_val_latch_scout,
      flush_latch_scout, ex1_ifar_latch_scout, ex2_ifar_latch_scout, ram_active_latch_scout,
      timer_div_latch_scout, msrovride_enab_2_latch_scout, msrovride_enab_3_latch_scout,
      ex3_wait_flush_latch_scout, ex4_wait_flush_latch_scout, pc_xu_pm_hold_thread_latch_scout,
      power_savings_on_latch_scout, perf_event_bus_latch_scout, perf_event_en_latch_scout,
      spare_0_latch_scanout, quiesced_fctr_scout
    )
    sov_ccfg <= cat(ccr2_latch_scout, ccr4_latch_scout, xucr0_latch_scout)
  end
end
