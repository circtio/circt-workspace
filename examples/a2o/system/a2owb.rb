# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2022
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
# /*
#   create a 'standard' Litex core module
#   simple non-concurrent I/D WB can be done in node but doesn't do anything useful; to use both,
#    need to allow at least 2 load credits and add second reload buffer
#   reset vector is now a `define, but still must hit the pre-configured erat entries; it would require
#     cp3_nia_q to be loaded from inputs, and would have to override the FFFFFFFC entry RA during erat init por sequence.
#
#   input               clk,
#   input               reset,
#   input      [31:0]   externalResetVector,
#   input               timerInterrupt,
#   input               externalInterrupt,
#   input               softwareInterrupt,
#   input               externalInterruptS,
#   output              dBusWB_CYC,
#   output              dBusWB_STB,
#   input               dBusWB_ACK,
#   output              dBusWB_WE,
#   output     [29:0]   dBusWB_ADR,
#   input      [31:0]   dBusWB_DAT_MISO,
#   output     [31:0]   dBusWB_DAT_MOSI,
#   output     [3:0]    dBusWB_SEL,
#   input               dBusWB_ERR,
#   output     [1:0]    dBusWB_BTE,
#   output     [2:0]    dBusWB_CTI,
# */

# dev/verilog/a2o_litex/a2owb.v:61 (fixed configuration)
class A2owb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "a2owb"
  end

  output :completion0, width: 28
  output :completion1, width: 28
  input :clk
  input :rst
  input :cfg_dat, width: 32
  input :cfg_wr
  output :status, width: 32
  input :timerInterrupt
  input :externalInterrupt
  input :softwareInterrupt
  input :externalInterruptS
  output :wb_stb
  output :wb_cyc
  output :wb_adr, width: 32
  output :wb_we
  output :wb_sel, width: 4
  output :wb_datw, width: 32
  input :wb_ack
  input :wb_datr, width: 32

  wire :an_ac_stcx_complete
  wire :an_ac_stcx_pass
  wire :an_ac_icbi_ack
  wire :an_ac_icbi_ack_thread, width: 2
  wire :an_ac_back_inv_lbit
  wire :an_ac_back_inv_gs
  wire :an_ac_back_inv_ind
  wire :ac_an_back_inv_reject
  wire :an_ac_reld_data_vld
  wire :an_ac_reld_ecc_err
  wire :an_ac_reld_ecc_err_ue
  wire :an_ac_reld_data_coming
  wire :an_ac_reld_ditc
  wire :an_ac_reld_crit_qw
  wire :an_ac_reld_l1_dump
  wire :an_ac_req_ld_pop
  wire :an_ac_req_st_pop
  wire :an_ac_req_st_gather
  wire :ac_an_req_pwr_token
  wire :ac_an_req
  wire :ac_an_req_wimg_w
  wire :ac_an_req_wimg_i
  wire :ac_an_req_wimg_m
  wire :ac_an_req_wimg_g
  wire :ac_an_req_endian
  wire :ac_an_st_data_pwr_token
  wire :ac_an_req_ra, width: 42
  wire :an_ac_back_inv
  wire :an_ac_back_inv_local
  wire :an_ac_back_inv_target, width: 5
  wire :an_ac_back_inv_lpar_id, width: 8
  wire :ac_an_lpar_id, width: 8
  wire :an_ac_reld_core_tag, width: 5
  wire :an_ac_reld_data, width: 128
  wire :an_ac_reld_qw, width: 2
  wire :an_ac_back_inv_addr, width: 42
  wire :ac_an_req_ttype, width: 6
  wire :ac_an_req_thread, width: 3
  wire :ac_an_req_user_defined, width: 4
  wire :ac_an_req_spare_ctrl_a0, width: 4
  wire :ac_an_req_ld_core_tag, width: 5
  wire :ac_an_req_ld_xfr_len, width: 3
  wire :ac_an_st_byte_enbl, width: 32
  wire :ac_an_st_data, width: 256
  wire :an_ac_req_spare_ctrl_a1, width: 4
  wire :an_ac_sync_ack
  wire :an_ac_reservation_vld
  wire :scan_in
  wire :an_ac_rtim_sl_thold_8
  wire :an_ac_func_sl_thold_8
  wire :an_ac_func_nsl_thold_8
  wire :an_ac_ary_nsl_thold_8
  wire :an_ac_sg_8
  wire :an_ac_fce_8
  wire :an_ac_abst_scan_in, width: 8
  wire :an_ac_scom_sat_id, width: 4
  wire :an_ac_scom_dch
  wire :an_ac_scom_cch
  wire :an_ac_gsd_test_enable_dc
  wire :an_ac_gsd_test_acmode_dc
  wire :an_ac_ccflush_dc
  wire :an_ac_ccenable_dc
  wire :an_ac_lbist_en_dc
  wire :an_ac_lbist_ip_dc
  wire :an_ac_lbist_ac_mode_dc
  wire :an_ac_scan_diag_dc
  wire :an_ac_scan_dis_dc_b
  wire :an_ac_scan_type_dc, width: 9
  wire :an_ac_lbist_ary_wrt_thru_dc
  wire :an_ac_chipid_dc, width: 4
  wire :an_ac_coreid, width: 8
  wire :an_ac_pm_thread_stop
  wire :an_ac_pm_fetch_halt
  wire :an_ac_tb_update_enable
  wire :an_ac_tb_update_pulse
  wire :mem_dat, width: 128
  wire :ac_an_machine_check
  wire :an_ac_debug_stop
  wire :ac_an_debug_trigger
  wire :an_ac_reset_1_complete
  wire :an_ac_reset_2_complete
  wire :an_ac_reset_3_complete
  wire :an_ac_reset_wd_complete
  wire :an_ac_uncond_dbg_event
  wire :ac_an_checkstop, width: 3
  wire :mem_wr_dat, width: 128
  wire :an_ac_flh2l2_gate
  wire :ac_an_scom_dch
  wire :ac_an_scom_cch
  wire :ac_an_special_attn
  wire :an_ac_checkstop
  wire :an_ac_external_mchk
  wire :ac_an_pm_thread_running
  wire :ac_an_power_managed
  wire :ac_an_rvwinkle_mode
  wire :an_ac_sleep_en
  wire :an_ac_ext_interrupt
  wire :an_ac_crit_interrupt
  wire :an_ac_perf_interrupt
  wire :an_ac_hang_pulse

  instance :c0, C
  port [:c0, :completion0] => :completion0
  port [:c0, :completion1] => :completion1
  port :clk => [:c0, :clk]
  port :rst => [:c0, :rst]
  port :scan_in => [:c0, :scan_in]
  port :an_ac_rtim_sl_thold_8 => [:c0, :an_ac_rtim_sl_thold_8]
  port :an_ac_func_sl_thold_8 => [:c0, :an_ac_func_sl_thold_8]
  port :an_ac_func_nsl_thold_8 => [:c0, :an_ac_func_nsl_thold_8]
  port :an_ac_ary_nsl_thold_8 => [:c0, :an_ac_ary_nsl_thold_8]
  port :an_ac_sg_8 => [:c0, :an_ac_sg_8]
  port :an_ac_fce_8 => [:c0, :an_ac_fce_8]
  port :an_ac_abst_scan_in => [:c0, :an_ac_abst_scan_in]
  port :an_ac_stcx_complete => [:c0, :an_ac_stcx_complete]
  port :an_ac_stcx_pass => [:c0, :an_ac_stcx_pass]
  port :an_ac_icbi_ack => [:c0, :an_ac_icbi_ack]
  port :an_ac_icbi_ack_thread => [:c0, :an_ac_icbi_ack_thread]
  port :an_ac_back_inv => [:c0, :an_ac_back_inv]
  port :an_ac_back_inv_addr => [:c0, :an_ac_back_inv_addr]
  port :an_ac_back_inv_target => [:c0, :an_ac_back_inv_target]
  port :an_ac_back_inv_local => [:c0, :an_ac_back_inv_local]
  port :an_ac_back_inv_lbit => [:c0, :an_ac_back_inv_lbit]
  port :an_ac_back_inv_gs => [:c0, :an_ac_back_inv_gs]
  port :an_ac_back_inv_ind => [:c0, :an_ac_back_inv_ind]
  port :an_ac_back_inv_lpar_id => [:c0, :an_ac_back_inv_lpar_id]
  port [:c0, :ac_an_back_inv_reject] => :ac_an_back_inv_reject
  port [:c0, :ac_an_lpar_id] => :ac_an_lpar_id
  port :an_ac_reld_data_vld => [:c0, :an_ac_reld_data_vld]
  port :an_ac_reld_core_tag => [:c0, :an_ac_reld_core_tag]
  port :an_ac_reld_data => [:c0, :an_ac_reld_data]
  port :an_ac_reld_qw => [:c0, :an_ac_reld_qw]
  port :an_ac_reld_ecc_err => [:c0, :an_ac_reld_ecc_err]
  port :an_ac_reld_ecc_err_ue => [:c0, :an_ac_reld_ecc_err_ue]
  port :an_ac_reld_data_coming => [:c0, :an_ac_reld_data_coming]
  port :an_ac_reld_ditc => [:c0, :an_ac_reld_ditc]
  port :an_ac_reld_crit_qw => [:c0, :an_ac_reld_crit_qw]
  port :an_ac_reld_l1_dump => [:c0, :an_ac_reld_l1_dump]
  port :an_ac_req_spare_ctrl_a1 => [:c0, :an_ac_req_spare_ctrl_a1]
  port :an_ac_flh2l2_gate => [:c0, :an_ac_flh2l2_gate]
  port :an_ac_req_ld_pop => [:c0, :an_ac_req_ld_pop]
  port :an_ac_req_st_pop => [:c0, :an_ac_req_st_pop]
  port :an_ac_req_st_gather => [:c0, :an_ac_req_st_gather]
  port :an_ac_sync_ack => [:c0, :an_ac_sync_ack]
  port :an_ac_scom_sat_id => [:c0, :an_ac_scom_sat_id]
  port :an_ac_scom_dch => [:c0, :an_ac_scom_dch]
  port :an_ac_scom_cch => [:c0, :an_ac_scom_cch]
  port [:c0, :ac_an_scom_dch] => :ac_an_scom_dch
  port [:c0, :ac_an_scom_cch] => :ac_an_scom_cch
  port [:c0, :ac_an_special_attn] => :ac_an_special_attn
  port [:c0, :ac_an_checkstop] => :ac_an_checkstop
  port :an_ac_checkstop => [:c0, :an_ac_checkstop]
  port :an_ac_external_mchk => [:c0, :an_ac_external_mchk]
  port :an_ac_reset_1_complete => [:c0, :an_ac_reset_1_complete]
  port :an_ac_reset_2_complete => [:c0, :an_ac_reset_2_complete]
  port :an_ac_reset_3_complete => [:c0, :an_ac_reset_3_complete]
  port :an_ac_reset_wd_complete => [:c0, :an_ac_reset_wd_complete]
  port [:c0, :ac_an_pm_thread_running] => :ac_an_pm_thread_running
  port :an_ac_pm_thread_stop => [:c0, :an_ac_pm_thread_stop]
  port :an_ac_pm_fetch_halt => [:c0, :an_ac_pm_fetch_halt]
  port [:c0, :ac_an_power_managed] => :ac_an_power_managed
  port [:c0, :ac_an_rvwinkle_mode] => :ac_an_rvwinkle_mode
  port :an_ac_gsd_test_enable_dc => [:c0, :an_ac_gsd_test_enable_dc]
  port :an_ac_gsd_test_acmode_dc => [:c0, :an_ac_gsd_test_acmode_dc]
  port :an_ac_ccflush_dc => [:c0, :an_ac_ccflush_dc]
  port :an_ac_ccenable_dc => [:c0, :an_ac_ccenable_dc]
  port :an_ac_lbist_en_dc => [:c0, :an_ac_lbist_en_dc]
  port :an_ac_lbist_ip_dc => [:c0, :an_ac_lbist_ip_dc]
  port :an_ac_lbist_ac_mode_dc => [:c0, :an_ac_lbist_ac_mode_dc]
  port :an_ac_scan_diag_dc => [:c0, :an_ac_scan_diag_dc]
  port :an_ac_scan_dis_dc_b => [:c0, :an_ac_scan_dis_dc_b]
  port :an_ac_scan_type_dc => [:c0, :an_ac_scan_type_dc]
  port :an_ac_lbist_ary_wrt_thru_dc => [:c0, :an_ac_lbist_ary_wrt_thru_dc]
  port :an_ac_reservation_vld => [:c0, :an_ac_reservation_vld]
  port :an_ac_sleep_en => [:c0, :an_ac_sleep_en]
  port :an_ac_ext_interrupt => [:c0, :an_ac_ext_interrupt]
  port :an_ac_crit_interrupt => [:c0, :an_ac_crit_interrupt]
  port :an_ac_perf_interrupt => [:c0, :an_ac_perf_interrupt]
  port :an_ac_hang_pulse => [:c0, :an_ac_hang_pulse]
  port :an_ac_tb_update_enable => [:c0, :an_ac_tb_update_enable]
  port :an_ac_tb_update_pulse => [:c0, :an_ac_tb_update_pulse]
  port :an_ac_chipid_dc => [:c0, :an_ac_chipid_dc]
  port :an_ac_coreid => [:c0, :an_ac_coreid]
  port [:c0, :ac_an_machine_check] => :ac_an_machine_check
  port :an_ac_debug_stop => [:c0, :an_ac_debug_stop]
  port [:c0, :ac_an_debug_trigger] => :ac_an_debug_trigger
  port :an_ac_uncond_dbg_event => [:c0, :an_ac_uncond_dbg_event]
  port [:c0, :ac_an_req_pwr_token] => :ac_an_req_pwr_token
  port [:c0, :ac_an_req] => :ac_an_req
  port [:c0, :ac_an_req_ra] => :ac_an_req_ra
  port [:c0, :ac_an_req_ttype] => :ac_an_req_ttype
  port [:c0, :ac_an_req_thread] => :ac_an_req_thread
  port [:c0, :ac_an_req_wimg_w] => :ac_an_req_wimg_w
  port [:c0, :ac_an_req_wimg_i] => :ac_an_req_wimg_i
  port [:c0, :ac_an_req_wimg_m] => :ac_an_req_wimg_m
  port [:c0, :ac_an_req_wimg_g] => :ac_an_req_wimg_g
  port [:c0, :ac_an_req_user_defined] => :ac_an_req_user_defined
  port [:c0, :ac_an_req_spare_ctrl_a0] => :ac_an_req_spare_ctrl_a0
  port [:c0, :ac_an_req_ld_core_tag] => :ac_an_req_ld_core_tag
  port [:c0, :ac_an_req_ld_xfr_len] => :ac_an_req_ld_xfr_len
  port [:c0, :ac_an_st_byte_enbl] => :ac_an_st_byte_enbl
  port [:c0, :ac_an_st_data] => :ac_an_st_data
  port [:c0, :ac_an_req_endian] => :ac_an_req_endian
  port [:c0, :ac_an_st_data_pwr_token] => :ac_an_st_data_pwr_token

  instance :n0, A2l2wb
  port :clk => [:n0, :clk]
  port :rst => [:n0, :rst]
  port :cfg_dat => [:n0, :cfg_dat]
  port :cfg_wr => [:n0, :cfg_wr]
  port [:n0, :status] => :status
  port :timerInterrupt => [:n0, :timerInterrupt]
  port :externalInterrupt => [:n0, :externalInterrupt]
  port :softwareInterrupt => [:n0, :softwareInterrupt]
  port :externalInterruptS => [:n0, :externalInterruptS]
  port :ac_an_pm_thread_running => [:n0, :ac_an_pm_thread_running]
  port :ac_an_req_pwr_token => [:n0, :ac_an_req_pwr_token]
  port :ac_an_req => [:n0, :ac_an_req]
  port :ac_an_req_ra => [:n0, :ac_an_req_ra]
  port :ac_an_req_ttype => [:n0, :ac_an_req_ttype]
  port :ac_an_req_thread => [:n0, :ac_an_req_thread]
  port :ac_an_req_ld_core_tag => [:n0, :ac_an_req_ld_core_tag]
  port :ac_an_req_ld_xfr_len => [:n0, :ac_an_req_ld_xfr_len]
  port :ac_an_req_wimg_w => [:n0, :ac_an_req_wimg_w]
  port :ac_an_req_wimg_i => [:n0, :ac_an_req_wimg_i]
  port :ac_an_req_wimg_m => [:n0, :ac_an_req_wimg_m]
  port :ac_an_req_wimg_g => [:n0, :ac_an_req_wimg_g]
  port :ac_an_req_endian => [:n0, :ac_an_req_endian]
  port :ac_an_req_user_defined => [:n0, :ac_an_req_user_defined]
  port :ac_an_req_spare_ctrl_a0 => [:n0, :ac_an_req_spare_ctrl_a0]
  port :ac_an_st_data_pwr_token => [:n0, :ac_an_st_data_pwr_token]
  port :ac_an_st_byte_enbl => [:n0, :ac_an_st_byte_enbl]
  port :ac_an_st_data => [:n0, :ac_an_st_data]
  port [:n0, :an_ac_reld_data_vld] => :an_ac_reld_data_vld
  port [:n0, :an_ac_reld_core_tag] => :an_ac_reld_core_tag
  port [:n0, :an_ac_reld_data] => :an_ac_reld_data
  port [:n0, :an_ac_reld_qw] => :an_ac_reld_qw
  port [:n0, :an_ac_reld_ecc_err] => :an_ac_reld_ecc_err
  port [:n0, :an_ac_reld_ecc_err_ue] => :an_ac_reld_ecc_err_ue
  port [:n0, :an_ac_reld_data_coming] => :an_ac_reld_data_coming
  port [:n0, :an_ac_reld_ditc] => :an_ac_reld_ditc
  port [:n0, :an_ac_reld_crit_qw] => :an_ac_reld_crit_qw
  port [:n0, :an_ac_reld_l1_dump] => :an_ac_reld_l1_dump
  port [:n0, :an_ac_req_spare_ctrl_a1] => :an_ac_req_spare_ctrl_a1
  port [:n0, :an_ac_req_ld_pop] => :an_ac_req_ld_pop
  port [:n0, :an_ac_req_st_pop] => :an_ac_req_st_pop
  port [:n0, :an_ac_req_st_gather] => :an_ac_req_st_gather
  port [:n0, :an_ac_sync_ack] => :an_ac_sync_ack
  port [:n0, :an_ac_stcx_complete] => :an_ac_stcx_complete
  port [:n0, :an_ac_stcx_pass] => :an_ac_stcx_pass
  port [:n0, :an_ac_reservation_vld] => :an_ac_reservation_vld
  port [:n0, :an_ac_icbi_ack] => :an_ac_icbi_ack
  port [:n0, :an_ac_icbi_ack_thread] => :an_ac_icbi_ack_thread
  port [:n0, :an_ac_back_inv] => :an_ac_back_inv
  port [:n0, :an_ac_back_inv_addr] => :an_ac_back_inv_addr
  port [:n0, :an_ac_back_inv_target] => :an_ac_back_inv_target
  port [:n0, :an_ac_back_inv_local] => :an_ac_back_inv_local
  port [:n0, :an_ac_back_inv_lbit] => :an_ac_back_inv_lbit
  port [:n0, :an_ac_back_inv_gs] => :an_ac_back_inv_gs
  port [:n0, :an_ac_back_inv_ind] => :an_ac_back_inv_ind
  port [:n0, :an_ac_back_inv_lpar_id] => :an_ac_back_inv_lpar_id
  port :ac_an_back_inv_reject => [:n0, :ac_an_back_inv_reject]
  port [:n0, :an_ac_tb_update_enable] => :an_ac_tb_update_enable
  port [:n0, :an_ac_tb_update_pulse] => :an_ac_tb_update_pulse
  port :ac_an_lpar_id => [:n0, :ac_an_lpar_id]
  port :ac_an_special_attn => [:n0, :ac_an_special_attn]
  port :ac_an_checkstop => [:n0, :ac_an_checkstop]
  port [:n0, :an_ac_checkstop] => :an_ac_checkstop
  port :ac_an_machine_check => [:n0, :ac_an_machine_check]
  port [:n0, :an_ac_external_mchk] => :an_ac_external_mchk
  port :ac_an_debug_trigger => [:n0, :ac_an_debug_trigger]
  port [:n0, :an_ac_debug_stop] => :an_ac_debug_stop
  port [:n0, :an_ac_flh2l2_gate] => :an_ac_flh2l2_gate
  port :ac_an_power_managed => [:n0, :ac_an_power_managed]
  port :ac_an_rvwinkle_mode => [:n0, :ac_an_rvwinkle_mode]
  port [:n0, :an_ac_sleep_en] => :an_ac_sleep_en
  port [:n0, :an_ac_hang_pulse] => :an_ac_hang_pulse
  port [:n0, :an_ac_ext_interrupt] => :an_ac_ext_interrupt
  port [:n0, :an_ac_crit_interrupt] => :an_ac_crit_interrupt
  port [:n0, :an_ac_perf_interrupt] => :an_ac_perf_interrupt
  port :mem_dat => [:n0, :mem_dat]
  port [:n0, :mem_wr_dat] => :mem_wr_dat
  port [:n0, :wb_stb] => :wb_stb
  port [:n0, :wb_cyc] => :wb_cyc
  port [:n0, :wb_adr] => :wb_adr
  port [:n0, :wb_we] => :wb_we
  port [:n0, :wb_sel] => :wb_sel
  port [:n0, :wb_datw] => :wb_datw
  port :wb_ack => [:n0, :wb_ack]
  port :wb_datr => [:n0, :wb_datr]

  behavior do
    mem_dat <= lit(0, width: 128)
    an_ac_chipid_dc <= lit(0, width: 4)
    an_ac_coreid <= lit(0, width: 8)
    an_ac_rtim_sl_thold_8 <= lit(0, width: 1)
    an_ac_func_sl_thold_8 <= lit(0, width: 1)
    an_ac_func_nsl_thold_8 <= lit(0, width: 1)
    an_ac_ary_nsl_thold_8 <= lit(0, width: 1)
    an_ac_sg_8 <= lit(0, width: 1)
    an_ac_fce_8 <= lit(0, width: 1)
    an_ac_abst_scan_in <= lit(0, width: 8)
    an_ac_scom_sat_id <= lit(0, width: 4)
    an_ac_scom_dch <= lit(0, width: 1)
    an_ac_scom_cch <= lit(0, width: 1)
    scan_in <= lit(0, width: 1)
    an_ac_gsd_test_enable_dc <= lit(0, width: 1)
    an_ac_gsd_test_acmode_dc <= lit(0, width: 1)
    an_ac_ccflush_dc <= lit(0, width: 1)
    an_ac_ccenable_dc <= lit(0, width: 1)
    an_ac_lbist_en_dc <= lit(0, width: 1)
    an_ac_lbist_ip_dc <= lit(0, width: 1)
    an_ac_lbist_ac_mode_dc <= lit(0, width: 1)
    an_ac_scan_diag_dc <= lit(0, width: 1)
    an_ac_scan_dis_dc_b <= lit(0, width: 1)
    an_ac_scan_type_dc <= lit(0, width: 9)
    an_ac_lbist_ary_wrt_thru_dc <= lit(0, width: 1)
    an_ac_reset_1_complete <= lit(0, width: 1)
    an_ac_reset_2_complete <= lit(0, width: 1)
    an_ac_reset_3_complete <= lit(0, width: 1)
    an_ac_reset_wd_complete <= lit(0, width: 1)
    an_ac_pm_thread_stop <= lit(0, width: 1)
    an_ac_pm_fetch_halt <= lit(0, width: 1)
    an_ac_uncond_dbg_event <= lit(0, width: 1)
  end
end
