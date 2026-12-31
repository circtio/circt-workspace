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
# //
# //  Description: Pervasive Core FIR + Error Reporting Function
# //
# //*****************************************************************************

# dev/verilog/work/pcq_regs_fir.v:38 (fixed configuration)
class PcqRegsFir < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "pcq_regs_fir"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :lcb_clkoff_dc_b
  input :lcb_mpw1_dc_b
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc
  input :lcb_act_dis_dc
  input :lcb_sg_0
  input :lcb_func_slp_sl_thold_0
  input :lcb_cfg_slp_sl_thold_0
  input :cfgslp_d1clk
  input :cfgslp_d2clk
  input :cfgslp_lclk
  input :cfg_slat_d2clk
  input :cfg_slat_lclk
  input :bcfg_scan_in
  output :bcfg_scan_out
  input :func_scan_in
  output :func_scan_out
  input :sc_active
  input :sc_wr_q
  input :sc_addr_v, width: 64
  input :sc_wdata, width: 64
  output :sc_rdata, width: 64
  output :ac_an_checkstop, width: 3
  output :ac_an_local_checkstop, width: 3
  output :ac_an_recov_err, width: 3
  output :ac_an_trace_error
  output :rg_rg_any_fir_xstop
  output :ac_an_livelock_active
  input :an_ac_checkstop
  input :iu_pc_err_icache_parity
  input :iu_pc_err_icachedir_parity
  input :iu_pc_err_icachedir_multihit
  input :lq_pc_err_dcache_parity
  input :lq_pc_err_dcachedir_ldp_parity
  input :lq_pc_err_dcachedir_stp_parity
  input :lq_pc_err_dcachedir_ldp_multihit
  input :lq_pc_err_dcachedir_stp_multihit
  input :iu_pc_err_ierat_parity
  input :iu_pc_err_ierat_multihit
  input :iu_pc_err_btb_parity
  input :lq_pc_err_derat_parity
  input :lq_pc_err_derat_multihit
  input :mm_pc_err_tlb_parity
  input :mm_pc_err_tlb_multihit
  input :mm_pc_err_tlb_lru_parity
  input :mm_pc_err_local_snoop_reject
  input :lq_pc_err_l2intrf_ecc
  input :lq_pc_err_l2intrf_ue
  input :lq_pc_err_invld_reld
  input :lq_pc_err_l2credit_overrun
  input :scom_reg_par_checks, width: 2
  input :scom_sat_fsm_error
  input :scom_ack_error
  input :lq_pc_err_prefetcher_parity
  input :lq_pc_err_relq_parity
  input :xu_pc_err_sprg_ecc
  input :xu_pc_err_sprg_ue
  input :xu_pc_err_regfile_parity
  input :xu_pc_err_regfile_ue
  input :lq_pc_err_regfile_parity
  input :lq_pc_err_regfile_ue
  input :fu_pc_err_regfile_parity
  input :fu_pc_err_regfile_ue
  input :iu_pc_err_cpArray_parity
  input :iu_pc_err_ucode_illegal
  input :iu_pc_err_mchk_disabled
  input :xu_pc_err_llbust_attempt
  input :xu_pc_err_llbust_failed
  input :xu_pc_err_wdt_reset
  input :iu_pc_err_debug_event
  input :rg_rg_ram_mode
  output :rg_rg_ram_mode_xstop
  input :rg_rg_xstop_report_ovride
  output :rg_rg_xstop_err
  input :sc_parity_error_inject
  output :rg_rg_errinj_shutoff, width: 23
  input :rg_rg_maxRecErrCntrValue
  output :rg_rg_gateRecErrCntr
  input :errDbg_out, width: 32
  output :dbg_fir0_err, width: 28
  output :dbg_fir1_err, width: 20
  output :dbg_fir2_err, width: 20
  output :dbg_fir_misc, width: 15

  wire :tidn
  wire :tiup
  wire :tidn_32, width: 32
  wire :func_d1clk
  wire :func_d2clk
  wire :func_lclk
  wire :func_thold_b
  wire :func_force
  wire :scomErr_errDbg_status, width: 64
  wire :sc_reg_par_err_in, width: 11
  wire :sc_reg_par_err_out, width: 11
  wire :sc_reg_par_err_out_q, width: 11
  wire :sc_reg_par_err_hold, width: 11
  wire :scom_reg_parity_err
  wire :fir_regs_parity_err
  wire :sc_reg_ack_err_in, width: 2
  wire :sc_reg_ack_err_out, width: 2
  wire :sc_reg_ack_err_out_q, width: 2
  wire :sc_reg_ack_err_hold, width: 2
  wire :scom_reg_ack_err
  wire :fir0_errors, width: 28
  wire :fir0_errors_q, width: 28
  wire :fir0_fir_out, width: 28
  wire :fir0_act0_out, width: 28
  wire :fir0_act1_out, width: 28
  wire :fir0_mask_out, width: 28
  wire :fir0_scrdata, width: 28
  wire :fir0_fir_scom_out, width: 32
  wire :fir0_act0_scom_out, width: 32
  wire :fir0_act1_scom_out, width: 32
  wire :fir0_mask_scom_out, width: 32
  wire :fir0_xstop_err
  wire :fir0_recov_err
  wire :fir0_lxstop_mchk
  wire :fir0_trace_error
  wire :fir0_block_on_checkstop
  wire :fir0_fir_parity_check, width: 3
  wire :fir0_recoverable_errors, width: 28
  wire :fir0_recov_err_in, width: 2
  wire :fir0_recov_err_q, width: 2
  wire :fir0_recov_err_pulse
  wire :fir0_enabled_checkstops, width: 28
  wire :fir1_errors, width: 20
  wire :fir1_errors_q, width: 20
  wire :fir1_fir_out, width: 20
  wire :fir1_act0_out, width: 20
  wire :fir1_act1_out, width: 20
  wire :fir1_mask_out, width: 20
  wire :fir1_scrdata, width: 20
  wire :fir1_fir_scom_out, width: 32
  wire :fir1_act0_scom_out, width: 32
  wire :fir1_act1_scom_out, width: 32
  wire :fir1_mask_scom_out, width: 32
  wire :fir1_xstop_err
  wire :fir1_recov_err
  wire :fir1_lxstop_mchk
  wire :fir1_trace_error
  wire :fir1_block_on_checkstop
  wire :fir1_fir_parity_check, width: 3
  wire :fir1_recoverable_errors, width: 20
  wire :fir1_recov_err_in, width: 2
  wire :fir1_recov_err_q, width: 2
  wire :fir1_recov_err_pulse
  wire :fir1_enabled_checkstops, width: 20
  wire :fir2_errors
  wire :fir2_errors_q
  wire :fir2_fir_out
  wire :fir2_act0_out
  wire :fir2_act1_out
  wire :fir2_mask_out
  wire :fir2_scrdata
  wire :fir2_fir_scom_out, width: 32
  wire :fir2_act0_scom_out, width: 32
  wire :fir2_act1_scom_out, width: 32
  wire :fir2_mask_scom_out, width: 32
  wire :fir2_xstop_err
  wire :fir2_recov_err
  wire :fir2_lxstop_mchk
  wire :fir2_trace_error
  wire :fir2_block_on_checkstop
  wire :fir2_fir_parity_check, width: 3
  wire :fir2_recoverable_errors
  wire :fir2_recov_err_in, width: 2
  wire :fir2_recov_err_q, width: 2
  wire :fir2_recov_err_pulse
  wire :fir2_enabled_checkstops
  wire :injoff_icache_parity
  wire :injoff_icachedir_parity
  wire :injoff_icachedir_multihit
  wire :injoff_dcache_parity
  wire :injoff_dcachedir_ldp_parity
  wire :injoff_dcachedir_stp_parity
  wire :injoff_dcachedir_ldp_multihit
  wire :injoff_dcachedir_stp_multihit
  wire :injoff_scomreg_parity
  wire :injoff_prefetcher_parity
  wire :injoff_relq_parity
  wire :injoff_sprg_ecc_t0
  wire :injoff_fx0regfile_par_t0
  wire :injoff_fx1regfile_par_t0
  wire :injoff_lqregfile_par_t0
  wire :injoff_furegfile_par_t0
  wire :injoff_cpArray_par_t0
  wire :injoff_llbust_attempt_t0
  wire :injoff_llbust_failed_t0
  wire :injoff_sprg_ecc_t1
  wire :injoff_fx0regfile_par_t1
  wire :injoff_fx1regfile_par_t1
  wire :injoff_lqregfile_par_t1
  wire :injoff_furegfile_par_t1
  wire :injoff_cpArray_par_t1
  wire :injoff_llbust_attempt_t1
  wire :injoff_llbust_failed_t1
  wire :error_inject_shutoff, width: 23
  wire :recov_err_int, width: 3
  wire :xstop_err_int, width: 3
  wire :xstop_err_q, width: 3
  wire :xstop_out_d, width: 3
  wire :xstop_out_q, width: 3
  wire :lxstop_err_int, width: 3
  wire :lxstop_out_d, width: 3
  wire :lxstop_out_q, width: 3
  wire :xstop_err_common
  wire :xstop_err_per_thread
  wire :dbg_thread_xstop_err, width: 2
  wire :any_fir_xstop_int
  wire :an_ac_checkstop_q
  wire :maxRecErrCntrValue_errrpt
  wire :block_xstop_in_ram_mode
  wire :livelock_active_d
  wire :livelock_active_q
  wire :bcfg_siv, width: 231
  wire :bcfg_sov, width: 231
  wire :func_siv, width: 94
  wire :func_sov, width: 94
  wire :unused_signals
  wire :FIR0_mode_scan_siv, width: 115
  wire :FIR0_mode_scan_sov, width: 115
  wire :FIR0_func_scan_siv, width: 5
  wire :FIR0_func_scan_sov, width: 5
  wire :FIR0_sc_addr_v, width: 9
  wire :FIR0_sc_wdata, width: 28
  wire :FIR1_mode_scan_siv, width: 83
  wire :FIR1_mode_scan_sov, width: 83
  wire :FIR1_func_scan_siv, width: 5
  wire :FIR1_func_scan_sov, width: 5
  wire :FIR1_sc_addr_v, width: 9
  wire :FIR1_sc_wdata, width: 20
  wire :FIR2_mode_scan_siv, width: 7
  wire :FIR2_mode_scan_sov, width: 7
  wire :FIR2_func_scan_siv, width: 5
  wire :FIR2_func_scan_sov, width: 5
  wire :FIR2_sc_addr_v, width: 9
  wire :FIR2_sc_wdata
  wire :scom_err_err_scan_in, width: 11
  wire :scom_err_err_scan_out, width: 11
  wire :scom_err_mode_scan_in, width: 11
  wire :scom_err_mode_scan_out, width: 11
  wire :sc_ack_err_err_scan_in, width: 2
  wire :sc_ack_err_err_scan_out, width: 2
  wire :sc_ack_err_mode_scan_in, width: 2
  wire :sc_ack_err_mode_scan_out, width: 2
  wire :error_out_din, width: 30
  wire :error_out_scan_in, width: 30
  wire :error_out_q, width: 30
  wire :error_out_scan_out, width: 30
  wire :f0err_out_scan_in, width: 28
  wire :f0err_out_scan_out, width: 28
  wire :f1err_out_scan_in, width: 20
  wire :f1err_out_scan_out, width: 20
  wire :f2err_out_scan_in
  wire :f2err_out_scan_out
  wire :fir0_recov_err_in_0_0
  wire :fir0_recov_err_in_1_1
  wire :fir1_recov_err_in_0_0
  wire :fir1_recov_err_in_1_1
  wire :fir2_recov_err_in_0_0
  wire :fir2_recov_err_in_1_1

  instance :FIR0, PcqLocalFir2
  port :clk => [:FIR0, :clk]
  port :rst => [:FIR0, :rst]
  port :vdd => [:FIR0, :vdd]
  port :gnd => [:FIR0, :gnd]
  port :lcb_clkoff_dc_b => [:FIR0, :lcb_clkoff_dc_b]
  port :lcb_mpw1_dc_b => [:FIR0, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:FIR0, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:FIR0, :lcb_delay_lclkr_dc]
  port :lcb_act_dis_dc => [:FIR0, :lcb_act_dis_dc]
  port :lcb_sg_0 => [:FIR0, :lcb_sg_0]
  port :lcb_func_slp_sl_thold_0 => [:FIR0, :lcb_func_slp_sl_thold_0]
  port :lcb_cfg_slp_sl_thold_0 => [:FIR0, :lcb_cfg_slp_sl_thold_0]
  port :FIR0_mode_scan_siv => [:FIR0, :mode_scan_siv]
  port [:FIR0, :mode_scan_sov] => :FIR0_mode_scan_sov
  port :FIR0_func_scan_siv => [:FIR0, :func_scan_siv]
  port [:FIR0, :func_scan_sov] => :FIR0_func_scan_sov
  port :fir0_block_on_checkstop => [:FIR0, :sys_xstop_in]
  port :fir0_errors_q => [:FIR0, :error_in]
  port [:FIR0, :xstop_err] => :fir0_xstop_err
  port [:FIR0, :recov_err] => :fir0_recov_err
  port [:FIR0, :lxstop_mchk] => :fir0_lxstop_mchk
  port [:FIR0, :trace_error] => :fir0_trace_error
  port :tidn => [:FIR0, :recov_reset]
  port [:FIR0, :fir_out] => :fir0_fir_out
  port [:FIR0, :act0_out] => :fir0_act0_out
  port [:FIR0, :act1_out] => :fir0_act1_out
  port [:FIR0, :mask_out] => :fir0_mask_out
  port :sc_parity_error_inject => [:FIR0, :sc_parity_error_inject]
  port :sc_active => [:FIR0, :sc_active]
  port :sc_wr_q => [:FIR0, :sc_wr_q]
  port :FIR0_sc_addr_v => [:FIR0, :sc_addr_v]
  port :FIR0_sc_wdata => [:FIR0, :sc_wdata]
  port [:FIR0, :sc_rdata] => :fir0_scrdata
  port [:FIR0, :fir_parity_check] => :fir0_fir_parity_check

  instance :FIR1, PcqLocalFir2382
  port :clk => [:FIR1, :clk]
  port :rst => [:FIR1, :rst]
  port :vdd => [:FIR1, :vdd]
  port :gnd => [:FIR1, :gnd]
  port :lcb_clkoff_dc_b => [:FIR1, :lcb_clkoff_dc_b]
  port :lcb_mpw1_dc_b => [:FIR1, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:FIR1, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:FIR1, :lcb_delay_lclkr_dc]
  port :lcb_act_dis_dc => [:FIR1, :lcb_act_dis_dc]
  port :lcb_sg_0 => [:FIR1, :lcb_sg_0]
  port :lcb_func_slp_sl_thold_0 => [:FIR1, :lcb_func_slp_sl_thold_0]
  port :lcb_cfg_slp_sl_thold_0 => [:FIR1, :lcb_cfg_slp_sl_thold_0]
  port :FIR1_mode_scan_siv => [:FIR1, :mode_scan_siv]
  port [:FIR1, :mode_scan_sov] => :FIR1_mode_scan_sov
  port :FIR1_func_scan_siv => [:FIR1, :func_scan_siv]
  port [:FIR1, :func_scan_sov] => :FIR1_func_scan_sov
  port :fir1_block_on_checkstop => [:FIR1, :sys_xstop_in]
  port :fir1_errors_q => [:FIR1, :error_in]
  port [:FIR1, :xstop_err] => :fir1_xstop_err
  port [:FIR1, :recov_err] => :fir1_recov_err
  port [:FIR1, :lxstop_mchk] => :fir1_lxstop_mchk
  port [:FIR1, :trace_error] => :fir1_trace_error
  port :tidn => [:FIR1, :recov_reset]
  port [:FIR1, :fir_out] => :fir1_fir_out
  port [:FIR1, :act0_out] => :fir1_act0_out
  port [:FIR1, :act1_out] => :fir1_act1_out
  port [:FIR1, :mask_out] => :fir1_mask_out
  port :sc_parity_error_inject => [:FIR1, :sc_parity_error_inject]
  port :sc_active => [:FIR1, :sc_active]
  port :sc_wr_q => [:FIR1, :sc_wr_q]
  port :FIR1_sc_addr_v => [:FIR1, :sc_addr_v]
  port :FIR1_sc_wdata => [:FIR1, :sc_wdata]
  port [:FIR1, :sc_rdata] => :fir1_scrdata
  port [:FIR1, :fir_parity_check] => :fir1_fir_parity_check

  instance :FIR2, PcqLocalFir2383
  port :clk => [:FIR2, :clk]
  port :rst => [:FIR2, :rst]
  port :vdd => [:FIR2, :vdd]
  port :gnd => [:FIR2, :gnd]
  port :lcb_clkoff_dc_b => [:FIR2, :lcb_clkoff_dc_b]
  port :lcb_mpw1_dc_b => [:FIR2, :lcb_mpw1_dc_b]
  port :lcb_mpw2_dc_b => [:FIR2, :lcb_mpw2_dc_b]
  port :lcb_delay_lclkr_dc => [:FIR2, :lcb_delay_lclkr_dc]
  port :lcb_act_dis_dc => [:FIR2, :lcb_act_dis_dc]
  port :lcb_sg_0 => [:FIR2, :lcb_sg_0]
  port :lcb_func_slp_sl_thold_0 => [:FIR2, :lcb_func_slp_sl_thold_0]
  port :lcb_cfg_slp_sl_thold_0 => [:FIR2, :lcb_cfg_slp_sl_thold_0]
  port :FIR2_mode_scan_siv => [:FIR2, :mode_scan_siv]
  port [:FIR2, :mode_scan_sov] => :FIR2_mode_scan_sov
  port :FIR2_func_scan_siv => [:FIR2, :func_scan_siv]
  port [:FIR2, :func_scan_sov] => :FIR2_func_scan_sov
  port :fir2_block_on_checkstop => [:FIR2, :sys_xstop_in]
  port :fir2_errors_q => [:FIR2, :error_in]
  port [:FIR2, :xstop_err] => :fir2_xstop_err
  port [:FIR2, :recov_err] => :fir2_recov_err
  port [:FIR2, :lxstop_mchk] => :fir2_lxstop_mchk
  port [:FIR2, :trace_error] => :fir2_trace_error
  port :tidn => [:FIR2, :recov_reset]
  port [:FIR2, :fir_out] => :fir2_fir_out
  port [:FIR2, :act0_out] => :fir2_act0_out
  port [:FIR2, :act1_out] => :fir2_act1_out
  port [:FIR2, :mask_out] => :fir2_mask_out
  port :sc_parity_error_inject => [:FIR2, :sc_parity_error_inject]
  port :sc_active => [:FIR2, :sc_active]
  port :sc_wr_q => [:FIR2, :sc_wr_q]
  port :FIR2_sc_addr_v => [:FIR2, :sc_addr_v]
  port :FIR2_sc_wdata => [:FIR2, :sc_wdata]
  port [:FIR2, :sc_rdata] => :fir2_scrdata
  port [:FIR2, :fir_parity_check] => :fir2_fir_parity_check

  instance :scom_err, TriErrRpt384
  port :vdd => [:scom_err, :vd]
  port :gnd => [:scom_err, :gd]
  port :cfgslp_d1clk => [:scom_err, :err_d1clk]
  port :cfgslp_d2clk => [:scom_err, :err_d2clk]
  port :clk => [:scom_err, :clk]
  port :rst => [:scom_err, :rst]
  port :scom_err_err_scan_in => [:scom_err, :err_scan_in]
  port [:scom_err, :err_scan_out] => :scom_err_err_scan_out
  port :cfg_slat_d2clk => [:scom_err, :mode_dclk]
  port :cfg_slat_lclk => [:scom_err, :mode_lclk]
  port :scom_err_mode_scan_in => [:scom_err, :mode_scan_in]
  port [:scom_err, :mode_scan_out] => :scom_err_mode_scan_out
  port :sc_reg_par_err_in => [:scom_err, :err_in]
  port [:scom_err, :err_out] => :sc_reg_par_err_out
  port [:scom_err, :hold_out] => :sc_reg_par_err_hold

  instance :sc_ack_err, TriErrRpt385
  port :vdd => [:sc_ack_err, :vd]
  port :gnd => [:sc_ack_err, :gd]
  port :cfgslp_d1clk => [:sc_ack_err, :err_d1clk]
  port :cfgslp_d2clk => [:sc_ack_err, :err_d2clk]
  port :clk => [:sc_ack_err, :clk]
  port :rst => [:sc_ack_err, :rst]
  port :sc_ack_err_err_scan_in => [:sc_ack_err, :err_scan_in]
  port [:sc_ack_err, :err_scan_out] => :sc_ack_err_err_scan_out
  port :cfg_slat_d2clk => [:sc_ack_err, :mode_dclk]
  port :cfg_slat_lclk => [:sc_ack_err, :mode_lclk]
  port :sc_ack_err_mode_scan_in => [:sc_ack_err, :mode_scan_in]
  port [:sc_ack_err, :mode_scan_out] => :sc_ack_err_mode_scan_out
  port :sc_reg_ack_err_in => [:sc_ack_err, :err_in]
  port [:sc_ack_err, :err_out] => :sc_reg_ack_err_out
  port [:sc_ack_err, :hold_out] => :sc_reg_ack_err_hold

  instance :misc_dir_err, TriDirectErrRpt
  port :vdd => [:misc_dir_err, :vd]
  port :gnd => [:misc_dir_err, :gd]
  port :rg_rg_maxRecErrCntrValue => [:misc_dir_err, :err_in]
  port [:misc_dir_err, :err_out] => :maxRecErrCntrValue_errrpt

  instance :error_out, TriNlatScan386
  port :vdd => [:error_out, :vd]
  port :gnd => [:error_out, :gd]
  port :func_d1clk => [:error_out, :d1clk]
  port :func_d2clk => [:error_out, :d2clk]
  port :clk => [:error_out, :clk]
  port :rst => [:error_out, :rst]
  port :error_out_din => [:error_out, :din]
  port :error_out_scan_in => [:error_out, :scan_in]
  port [:error_out, :q] => :error_out_q
  port [:error_out, :scan_out] => :error_out_scan_out

  instance :f0err_out, TriNlatScan387
  port :vdd => [:f0err_out, :vd]
  port :gnd => [:f0err_out, :gd]
  port :func_d1clk => [:f0err_out, :d1clk]
  port :func_d2clk => [:f0err_out, :d2clk]
  port :clk => [:f0err_out, :clk]
  port :rst => [:f0err_out, :rst]
  port :fir0_errors => [:f0err_out, :din]
  port :f0err_out_scan_in => [:f0err_out, :scan_in]
  port [:f0err_out, :q] => :fir0_errors_q
  port [:f0err_out, :scan_out] => :f0err_out_scan_out

  instance :f1err_out, TriNlatScan388
  port :vdd => [:f1err_out, :vd]
  port :gnd => [:f1err_out, :gd]
  port :func_d1clk => [:f1err_out, :d1clk]
  port :func_d2clk => [:f1err_out, :d2clk]
  port :clk => [:f1err_out, :clk]
  port :rst => [:f1err_out, :rst]
  port :fir1_errors => [:f1err_out, :din]
  port :f1err_out_scan_in => [:f1err_out, :scan_in]
  port [:f1err_out, :q] => :fir1_errors_q
  port [:f1err_out, :scan_out] => :f1err_out_scan_out

  instance :f2err_out, TriNlatScan389
  port :vdd => [:f2err_out, :vd]
  port :gnd => [:f2err_out, :gd]
  port :func_d1clk => [:f2err_out, :d1clk]
  port :func_d2clk => [:f2err_out, :d2clk]
  port :clk => [:f2err_out, :clk]
  port :rst => [:f2err_out, :rst]
  port :fir2_errors => [:f2err_out, :din]
  port :f2err_out_scan_in => [:f2err_out, :scan_in]
  port [:f2err_out, :q] => :fir2_errors_q
  port [:f2err_out, :scan_out] => :f2err_out_scan_out

  instance :func_lcbor, TriLcbor
  port :lcb_clkoff_dc_b => [:func_lcbor, :clkoff_b]
  port :lcb_func_slp_sl_thold_0 => [:func_lcbor, :thold]
  port :lcb_sg_0 => [:func_lcbor, :sg]
  port :lcb_act_dis_dc => [:func_lcbor, :act_dis]
  port [:func_lcbor, :force_t] => :func_force
  port [:func_lcbor, :thold_b] => :func_thold_b

  instance :func_lcb, TriLcbnd
  port :vdd => [:func_lcb, :vd]
  port :gnd => [:func_lcb, :gd]
  port :tiup => [:func_lcb, :act]
  port :lcb_delay_lclkr_dc => [:func_lcb, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:func_lcb, :mpw1_b]
  port :lcb_mpw2_dc_b => [:func_lcb, :mpw2_b]
  port :clk => [:func_lcb, :clk]
  port :rst => [:func_lcb, :rst]
  port :func_force => [:func_lcb, :force_t]
  port :lcb_sg_0 => [:func_lcb, :sg]
  port :func_thold_b => [:func_lcb, :thold_b]
  port [:func_lcb, :d1clk] => :func_d1clk
  port [:func_lcb, :d2clk] => :func_d2clk
  port [:func_lcb, :lclk] => :func_lclk

  behavior do
    _unused_signals_1 = (((reduce_or(fir0_scrdata) | reduce_or(fir1_scrdata)) | reduce_or(fir2_scrdata)) | fir0_recoverable_errors[27])
    unused_signals <= ((((_unused_signals_1 | sc_addr_v[54]) | sc_addr_v[44]) | reduce_or(sc_addr_v[34..0])) | reduce_or(sc_wdata[63..32]))
    tiup <= lit(1, width: 1)
    tidn <= lit(0, width: 1)
    tidn_32 <= lit(0, width: 32)
    fir0_errors <= cat(
      maxRecErrCntrValue_errrpt, iu_pc_err_icache_parity, iu_pc_err_icachedir_parity,
      iu_pc_err_icachedir_multihit, lq_pc_err_dcache_parity, lq_pc_err_dcachedir_ldp_parity,
      lq_pc_err_dcachedir_stp_parity, lq_pc_err_dcachedir_ldp_multihit,
      lq_pc_err_dcachedir_stp_multihit, iu_pc_err_ierat_parity, iu_pc_err_ierat_multihit,
      lq_pc_err_derat_parity, lq_pc_err_derat_multihit, mm_pc_err_tlb_parity, mm_pc_err_tlb_multihit,
      mm_pc_err_tlb_lru_parity, mm_pc_err_local_snoop_reject, lq_pc_err_l2intrf_ecc,
      lq_pc_err_l2intrf_ue, lq_pc_err_invld_reld, lq_pc_err_l2credit_overrun, scom_reg_parity_err,
      scom_reg_ack_err, fir_regs_parity_err, lq_pc_err_prefetcher_parity, lq_pc_err_relq_parity,
      iu_pc_err_btb_parity, fir0_errors_q[0]
    )
    fir0_block_on_checkstop <= ((an_ac_checkstop_q | xstop_err_q[1]) | xstop_err_q[0])
    fir1_errors <= cat(
      xu_pc_err_sprg_ecc, xu_pc_err_sprg_ue, xu_pc_err_regfile_parity, xu_pc_err_regfile_ue,
      lq_pc_err_regfile_parity, lq_pc_err_regfile_ue, fu_pc_err_regfile_parity, fu_pc_err_regfile_ue,
      iu_pc_err_cpArray_parity, iu_pc_err_ucode_illegal, iu_pc_err_mchk_disabled,
      xu_pc_err_llbust_attempt, xu_pc_err_llbust_failed, xu_pc_err_wdt_reset, iu_pc_err_debug_event,
      fir1_errors_q[4..0]
    )
    fir1_block_on_checkstop <= ((an_ac_checkstop_q | xstop_err_q[2]) | xstop_err_q[0])
    fir2_errors <= lit(0, width: 1)
    fir2_block_on_checkstop <= ((an_ac_checkstop_q | xstop_err_q[2]) | xstop_err_q[1])
    scomErr_errDbg_status <= cat(sc_reg_par_err_hold, sc_reg_ack_err_hold, lit(0, width: 1).replicate(19), errDbg_out)
    fir0_fir_scom_out <= cat(fir0_fir_out, lit(0, width: 1).replicate(4))
    fir0_act0_scom_out <= cat(fir0_act0_out, lit(0, width: 1).replicate(4))
    fir0_act1_scom_out <= cat(fir0_act1_out, lit(0, width: 1).replicate(4))
    fir0_mask_scom_out <= cat(fir0_mask_out, lit(0, width: 1).replicate(4))
    fir1_fir_scom_out <= cat(fir1_fir_out, lit(0, width: 1).replicate(12))
    fir1_act0_scom_out <= cat(fir1_act0_out, lit(0, width: 1).replicate(12))
    fir1_act1_scom_out <= cat(fir1_act1_out, lit(0, width: 1).replicate(12))
    fir1_mask_scom_out <= cat(fir1_mask_out, lit(0, width: 1).replicate(12))
    fir2_fir_scom_out <= cat(fir2_fir_out, lit(0, width: 1).replicate(31))
    fir2_act0_scom_out <= cat(fir2_act0_out, lit(0, width: 1).replicate(31))
    fir2_act1_scom_out <= cat(fir2_act1_out, lit(0, width: 1).replicate(31))
    fir2_mask_scom_out <= cat(fir2_mask_out, lit(0, width: 1).replicate(31))
    _sc_rdata_2 = ((sc_addr_v[63].replicate(64) & cat(tidn_32, fir0_fir_scom_out)) | (sc_addr_v[60].replicate(64) & cat(tidn_32, fir0_act0_scom_out)))
    _sc_rdata_3 = ((_sc_rdata_2 | (sc_addr_v[59].replicate(64) & cat(tidn_32, fir0_act1_scom_out))) | (sc_addr_v[57].replicate(64) & cat(tidn_32, fir0_mask_scom_out)))
    _sc_rdata_4 = ((_sc_rdata_3 | (sc_addr_v[53].replicate(64) & cat(tidn_32, fir1_fir_scom_out))) | (sc_addr_v[50].replicate(64) & cat(tidn_32, fir1_act0_scom_out)))
    _sc_rdata_5 = ((_sc_rdata_4 | (sc_addr_v[49].replicate(64) & cat(tidn_32, fir1_act1_scom_out))) | (sc_addr_v[47].replicate(64) & cat(tidn_32, fir1_mask_scom_out)))
    _sc_rdata_6 = ((_sc_rdata_5 | (sc_addr_v[43].replicate(64) & cat(tidn_32, fir2_fir_scom_out))) | (sc_addr_v[40].replicate(64) & cat(tidn_32, fir2_act0_scom_out)))
    _sc_rdata_7 = ((_sc_rdata_6 | (sc_addr_v[39].replicate(64) & cat(tidn_32, fir2_act1_scom_out))) | (sc_addr_v[37].replicate(64) & cat(tidn_32, fir2_mask_scom_out)))
    sc_rdata <= ((_sc_rdata_7 | (sc_addr_v[58].replicate(64) & scomErr_errDbg_status)) | (sc_addr_v[44].replicate(64) & cat(fir0_fir_scom_out, fir1_fir_scom_out)))
    sc_reg_par_err_in <= cat(scom_reg_par_checks, fir0_fir_parity_check, fir1_fir_parity_check, fir2_fir_parity_check)
    scom_reg_parity_err <= reduce_or(sc_reg_par_err_out[10..9])
    fir_regs_parity_err <= reduce_or(sc_reg_par_err_out[8..0])
    sc_reg_ack_err_in <= cat(scom_ack_error, scom_sat_fsm_error)
    scom_reg_ack_err <= reduce_or(sc_reg_ack_err_out)
    fir0_recoverable_errors <= (((fir0_errors_q & (~fir0_act0_out)) & fir0_act1_out) & (~fir0_mask_out))
    fir0_recov_err_pulse <= (fir0_recov_err_q[1] & (~fir0_recov_err_q[0]))
    fir1_recoverable_errors <= (((fir1_errors_q & (~fir1_act0_out)) & fir1_act1_out) & (~fir1_mask_out))
    fir1_recov_err_pulse <= (fir1_recov_err_q[1] & (~fir1_recov_err_q[0]))
    fir2_recoverable_errors <= (((fir2_errors_q & (~fir2_act0_out)) & fir2_act1_out) & (~fir2_mask_out))
    fir2_recov_err_pulse <= (fir2_recov_err_q[1] & (~fir2_recov_err_q[0]))
    recov_err_int <= cat(fir0_recov_err, fir1_recov_err, fir2_recov_err)
    fir0_enabled_checkstops <= ((fir0_fir_out & fir0_act0_out) & (~fir0_mask_out))
    fir1_enabled_checkstops <= ((fir1_fir_out & fir1_act0_out) & (~fir1_mask_out))
    fir2_enabled_checkstops <= ((fir2_fir_out & fir2_act0_out) & (~fir2_mask_out))
    xstop_err_common <= reduce_or(fir0_enabled_checkstops)
    xstop_err_per_thread <= (xstop_err_common | reduce_or(fir1_enabled_checkstops))
    xstop_err_int <= cat(fir0_xstop_err, fir1_xstop_err, fir2_xstop_err)
    lxstop_err_int <= cat(fir0_lxstop_mchk, fir1_lxstop_mchk, fir2_lxstop_mchk)
    any_fir_xstop_int <= (reduce_or(xstop_err_int) | reduce_or(lxstop_err_int))
    block_xstop_in_ram_mode <= (rg_rg_xstop_report_ovride & rg_rg_ram_mode)
    xstop_out_d <= mux((block_xstop_in_ram_mode == lit(0, width: 1)), xstop_err_int, lit(0, width: 3))
    lxstop_out_d <= mux((block_xstop_in_ram_mode == lit(0, width: 1)), lxstop_err_int, lit(0, width: 3))
    injoff_icache_parity <= fir0_errors_q[26]
    injoff_icachedir_parity <= fir0_errors_q[25]
    injoff_icachedir_multihit <= fir0_errors_q[24]
    injoff_dcache_parity <= fir0_errors_q[23]
    injoff_dcachedir_ldp_parity <= fir0_errors_q[22]
    injoff_dcachedir_stp_parity <= fir0_errors_q[21]
    injoff_dcachedir_ldp_multihit <= fir0_errors_q[20]
    injoff_dcachedir_stp_multihit <= fir0_errors_q[19]
    injoff_scomreg_parity <= fir0_errors_q[6]
    injoff_prefetcher_parity <= fir0_errors_q[3]
    injoff_relq_parity <= fir0_errors_q[2]
    injoff_sprg_ecc_t0 <= fir1_errors_q[19]
    injoff_fx0regfile_par_t0 <= fir1_errors_q[17]
    injoff_fx1regfile_par_t0 <= fir1_errors_q[17]
    injoff_lqregfile_par_t0 <= fir1_errors_q[15]
    injoff_furegfile_par_t0 <= fir1_errors_q[13]
    injoff_cpArray_par_t0 <= fir1_errors_q[11]
    injoff_llbust_attempt_t0 <= fir1_errors_q[8]
    injoff_llbust_failed_t0 <= fir1_errors_q[7]
    error_inject_shutoff <= cat(
      injoff_icache_parity, injoff_icachedir_parity, injoff_icachedir_multihit, injoff_dcache_parity,
      injoff_dcachedir_ldp_parity, injoff_dcachedir_stp_parity, injoff_dcachedir_ldp_multihit,
      injoff_dcachedir_stp_multihit, injoff_scomreg_parity, injoff_prefetcher_parity,
      injoff_relq_parity, lit(0, width: 2), injoff_sprg_ecc_t0, injoff_fx0regfile_par_t0,
      injoff_fx1regfile_par_t0, injoff_lqregfile_par_t0, injoff_furegfile_par_t0,
      injoff_llbust_attempt_t0, injoff_llbust_failed_t0, injoff_cpArray_par_t0, lit(0, width: 2)
    )
    injoff_sprg_ecc_t1 <= lit(0, width: 1)
    injoff_fx0regfile_par_t1 <= lit(0, width: 1)
    injoff_fx1regfile_par_t1 <= lit(0, width: 1)
    injoff_lqregfile_par_t1 <= lit(0, width: 1)
    injoff_furegfile_par_t1 <= lit(0, width: 1)
    injoff_llbust_attempt_t1 <= lit(0, width: 1)
    injoff_llbust_failed_t1 <= lit(0, width: 1)
    livelock_active_d <= (reduce_or(xu_pc_err_llbust_attempt) | reduce_or(xu_pc_err_llbust_failed))
    ac_an_checkstop <= xstop_out_q
    ac_an_local_checkstop <= lxstop_out_q
    ac_an_recov_err <= recov_err_int
    ac_an_trace_error <= ((fir0_trace_error | fir1_trace_error) | fir2_trace_error)
    rg_rg_xstop_err <= xstop_err_per_thread
    rg_rg_any_fir_xstop <= any_fir_xstop_int
    rg_rg_ram_mode_xstop <= (rg_rg_ram_mode & any_fir_xstop_int)
    rg_rg_errinj_shutoff <= error_inject_shutoff
    rg_rg_gateRecErrCntr <= ((fir0_recov_err_pulse | fir1_recov_err_pulse) | fir2_recov_err_pulse)
    ac_an_livelock_active <= livelock_active_q
    dbg_fir0_err <= fir0_errors_q
    dbg_fir1_err <= fir1_errors_q
    dbg_fir_misc <= cat(
      xstop_err_int, lxstop_err_int, recov_err_int, fir0_recov_err_pulse, fir1_recov_err_pulse,
      fir2_recov_err_pulse, block_xstop_in_ram_mode, dbg_thread_xstop_err
    )
    dbg_fir2_err <= lit(0, width: 20)
    dbg_thread_xstop_err <= cat(xstop_err_per_thread, lit(0, width: 1))
    _bcfg_siv_8 = cat(
      self.FIR0_mode_scan_sov, self.FIR1_mode_scan_sov, self.FIR2_mode_scan_sov,
      scom_err_err_scan_out, scom_err_mode_scan_out, sc_ack_err_err_scan_out,
      sc_ack_err_mode_scan_out[1]
    )
    bcfg_siv <= cat(bcfg_scan_in, _bcfg_siv_8)
    bcfg_scan_out <= sc_ack_err_mode_scan_out[0]
    _func_siv_9 = cat(
      self.FIR0_func_scan_sov, self.FIR1_func_scan_sov, self.FIR2_func_scan_sov, error_out_scan_out,
      f0err_out_scan_out, f1err_out_scan_out
    )
    func_siv <= cat(func_scan_in, _func_siv_9)
    func_scan_out <= f2err_out_scan_out
    self.FIR0_mode_scan_siv <= cat(bcfg_scan_in, self.FIR0_mode_scan_sov[114..1])
    self.FIR0_func_scan_siv <= cat(func_scan_in, self.FIR0_func_scan_sov[4..1])
    self.FIR0_sc_addr_v <= sc_addr_v[63..55]
    self.FIR0_sc_wdata <= sc_wdata[31..4]
    self.FIR1_mode_scan_siv <= cat(self.FIR0_mode_scan_sov[0], self.FIR1_mode_scan_sov[82..1])
    self.FIR1_func_scan_siv <= cat(self.FIR0_func_scan_sov[0], self.FIR1_func_scan_sov[4..1])
    self.FIR1_sc_addr_v <= sc_addr_v[53..45]
    self.FIR1_sc_wdata <= sc_wdata[31..12]
    self.FIR2_mode_scan_siv <= cat(self.FIR1_mode_scan_sov[0], self.FIR2_mode_scan_sov[6..1])
    self.FIR2_func_scan_siv <= cat(self.FIR1_func_scan_sov[0], self.FIR2_func_scan_sov[4..1])
    self.FIR2_sc_addr_v <= sc_addr_v[43..35]
    self.FIR2_sc_wdata <= sc_wdata[31]
    scom_err_err_scan_in <= cat(self.FIR2_mode_scan_sov[0], scom_err_err_scan_out[10..1])
    scom_err_mode_scan_in <= cat(scom_err_err_scan_out[0], scom_err_mode_scan_out[10..1])
    sc_ack_err_err_scan_in <= cat(scom_err_mode_scan_out[0], sc_ack_err_err_scan_out[1])
    sc_ack_err_mode_scan_in <= cat(sc_ack_err_err_scan_out[0], sc_ack_err_mode_scan_out[1])
    error_out_din <= cat(
      xstop_err_int, xstop_out_d, lxstop_out_d, fir0_recov_err_in, fir1_recov_err_in,
      fir2_recov_err_in, an_ac_checkstop, sc_reg_par_err_out, sc_reg_ack_err_out, livelock_active_d
    )
    error_out_scan_in <= cat(self.FIR2_func_scan_sov[0], error_out_scan_out[29..1])
    livelock_active_q <= error_out_q[0]
    sc_reg_ack_err_out_q <= error_out_q[2..1]
    sc_reg_par_err_out_q <= error_out_q[13..3]
    an_ac_checkstop_q <= error_out_q[14]
    fir2_recov_err_q <= error_out_q[16..15]
    fir1_recov_err_q <= error_out_q[18..17]
    fir0_recov_err_q <= error_out_q[20..19]
    lxstop_out_q <= error_out_q[23..21]
    xstop_out_q <= error_out_q[26..24]
    xstop_err_q <= error_out_q[29..27]
    f0err_out_scan_in <= cat(error_out_scan_out[0], f0err_out_scan_out[27..1])
    f1err_out_scan_in <= cat(f0err_out_scan_out[0], f1err_out_scan_out[19..1])
    f2err_out_scan_in <= f1err_out_scan_out[0]
    fir0_recov_err_in_0_0 <= fir0_recov_err_q[1]
    fir0_recov_err_in_1_1 <= reduce_or(fir0_recoverable_errors[26..0])
    fir0_recov_err_in <= cat(fir0_recov_err_in_1_1, fir0_recov_err_in_0_0)
    fir1_recov_err_in_0_0 <= fir1_recov_err_q[1]
    fir1_recov_err_in_1_1 <= reduce_or(fir1_recoverable_errors)
    fir1_recov_err_in <= cat(fir1_recov_err_in_1_1, fir1_recov_err_in_0_0)
    fir2_recov_err_in_0_0 <= fir2_recov_err_q[1]
    fir2_recov_err_in_1_1 <= reduce_or(fir2_recoverable_errors)
    fir2_recov_err_in <= cat(fir2_recov_err_in_1_1, fir2_recov_err_in_0_0)
    bcfg_sov <= cat(
      self.FIR0_mode_scan_sov, self.FIR1_mode_scan_sov, self.FIR2_mode_scan_sov,
      scom_err_err_scan_out, scom_err_mode_scan_out, sc_ack_err_err_scan_out,
      sc_ack_err_mode_scan_out
    )
    func_sov <= cat(
      self.FIR0_func_scan_sov, self.FIR1_func_scan_sov, self.FIR2_func_scan_sov, error_out_scan_out,
      f0err_out_scan_out, f1err_out_scan_out, f2err_out_scan_out
    )
  end
end
