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
# //********************************************************************
# //*
# //* TITLE: Performance event mux
# //*
# //* NAME: mmq_perf.v
# //*
# //*********************************************************************

# dev/verilog/work/mmq_perf.v:43 (fixed configuration)
class MmqPerf < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_perf"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :pc_func_sl_thold_2
  input :pc_func_slp_nsl_thold_2
  input :pc_sg_2
  input :pc_fce_2
  input :tc_ac_ccflush_dc
  input :lcb_clkoff_dc_b
  input :lcb_act_dis_dc
  input :lcb_d_mode_dc
  input :lcb_delay_lclkr_dc
  input :lcb_mpw1_dc_b
  input :lcb_mpw2_dc_b
  input :scan_in
  output :scan_out
  input :cp_flush_p1, width: 2
  input :xu_mm_msr_gs, width: 4
  input :xu_mm_msr_pr, width: 4
  input :xu_mm_ccr2_notlb_b
  input :lq_mm_perf_dtlb, width: 4
  input :iu_mm_perf_itlb, width: 4
  input :lq_mm_derat_req_nonspec
  input :iu_mm_ierat_req_nonspec
  input :tlb_cmp_perf_event_t0, width: 10
  input :tlb_cmp_perf_event_t1, width: 10
  input :tlb_cmp_perf_state, width: 2
  input :tlb_cmp_perf_miss_direct
  input :tlb_cmp_perf_hit_direct
  input :tlb_cmp_perf_hit_indirect
  input :tlb_cmp_perf_hit_first_page
  input :tlb_cmp_perf_ptereload
  input :tlb_cmp_perf_ptereload_noexcep
  input :tlb_cmp_perf_lrat_request
  input :tlb_cmp_perf_lrat_miss
  input :tlb_cmp_perf_pt_fault
  input :tlb_cmp_perf_pt_inelig
  input :tlb_ctl_perf_tlbwec_resv
  input :tlb_ctl_perf_tlbwec_noresv
  input :derat_req0_thdid, width: 4
  input :derat_req0_valid
  input :derat_req0_nonspec
  input :derat_req1_thdid, width: 4
  input :derat_req1_valid
  input :derat_req1_nonspec
  input :derat_req2_thdid, width: 4
  input :derat_req2_valid
  input :derat_req2_nonspec
  input :derat_req3_thdid, width: 4
  input :derat_req3_valid
  input :derat_req3_nonspec
  input :ierat_req0_thdid, width: 4
  input :ierat_req0_valid
  input :ierat_req0_nonspec
  input :ierat_req1_thdid, width: 4
  input :ierat_req1_valid
  input :ierat_req1_nonspec
  input :ierat_req2_thdid, width: 4
  input :ierat_req2_valid
  input :ierat_req2_nonspec
  input :ierat_req3_thdid, width: 4
  input :ierat_req3_valid
  input :ierat_req3_nonspec
  input :ierat_req_taken
  input :derat_req_taken
  input :tlb_tag0_thdid, width: 4
  input :tlb_tag0_type, width: 2
  input :tlb_tag0_nonspec
  input :tlb_tag4_nonspec
  input :tlb_seq_idle
  input :inval_perf_tlbilx
  input :inval_perf_tlbivax
  input :inval_perf_tlbivax_snoop
  input :inval_perf_tlb_flush
  input :htw_req0_valid
  input :htw_req0_thdid, width: 4
  input :htw_req0_type, width: 2
  input :htw_req1_valid
  input :htw_req1_thdid, width: 4
  input :htw_req1_type, width: 2
  input :htw_req2_valid
  input :htw_req2_thdid, width: 4
  input :htw_req2_type, width: 2
  input :htw_req3_valid
  input :htw_req3_thdid, width: 4
  input :htw_req3_type, width: 2
  input :cp_mm_perf_except_taken_q, width: 7
  input :mmq_spr_event_mux_ctrls, width: 24
  input :pc_mm_event_count_mode, width: 3
  input :rp_mm_event_bus_enable_q
  input :mm_event_bus_in, width: 4
  output :mm_event_bus_out, width: 4

  wire :event_bus_out_d, width: 4
  wire :event_bus_out_q, width: 4
  wire :rp_mm_event_bus_enable_int_q
  wire :mmq_spr_event_mux_ctrls_q, width: 24
  wire :pc_mm_event_count_mode_q, width: 3
  wire :mm_perf_event_t0_d, width: 24
  wire :mm_perf_event_t0_q, width: 24
  wire :mm_perf_event_t1_d, width: 24
  wire :mm_perf_event_t1_q, width: 24
  wire :mm_perf_event_core_level_d, width: 32
  wire :mm_perf_event_core_level_q, width: 32
  wire :xu_mm_msr_gs_q, width: 4
  wire :xu_mm_msr_pr_q, width: 4
  wire :event_en, width: 5
  wire :unit_t0_events_in, width: 64
  wire :siv, width: 40
  wire :sov, width: 40
  wire :tidn
  wire :tiup
  wire :pc_func_sl_thold_1
  wire :pc_func_sl_thold_0
  wire :pc_func_sl_thold_0_b
  wire :pc_func_slp_nsl_thold_1
  wire :pc_func_slp_nsl_thold_0
  wire :pc_func_slp_nsl_thold_0_b
  wire :pc_func_slp_nsl_force
  wire :pc_sg_1
  wire :pc_sg_0
  wire :pc_fce_1
  wire :pc_fce_0
  wire :force_t
  wire :tri_regk_unused_scan, width: 80
  wire :event_mux0_unit_events_in, width: 63
  wire :event_mux0_event_bus_out, width: 4
  wire :rp_mm_event_bus_enable_latch_scin
  wire :rp_mm_event_bus_enable_latch_scout
  wire :mmq_spr_event_mux_ctrls_latch_scin, width: 24
  wire :mmq_spr_event_mux_ctrls_latch_scout, width: 24
  wire :pc_mm_event_count_mode_latch_scin, width: 3
  wire :pc_mm_event_count_mode_latch_scout, width: 3
  wire :xu_mm_msr_gs_latch_scin, width: 4
  wire :xu_mm_msr_gs_latch_scout, width: 4
  wire :xu_mm_msr_pr_latch_scin, width: 4
  wire :xu_mm_msr_pr_latch_scout, width: 4
  wire :event_bus_out_latch_scin, width: 4
  wire :event_bus_out_latch_scout, width: 4
  wire :mm_perf_event_t0_latch_scin, width: 24
  wire :mm_perf_event_t0_latch_scout, width: 24
  wire :mm_perf_event_t1_latch_scin, width: 24
  wire :mm_perf_event_t1_latch_scout, width: 24
  wire :mm_perf_event_core_level_latch_scin, width: 32
  wire :mm_perf_event_core_level_latch_scout, width: 32
  wire :perv_2to1_reg_din, width: 4
  wire :perv_2to1_reg_q, width: 4
  wire :perv_1to0_reg_din, width: 4
  wire :perv_1to0_reg_q, width: 4
  wire :event_en_0_0
  wire :event_en_4_1, width: 4
  wire :mm_perf_event_t0_d_0_0
  wire :mm_perf_event_t0_d_1_1
  wire :mm_perf_event_t0_d_2_2
  wire :mm_perf_event_t0_d_3_3
  wire :mm_perf_event_t0_d_4_4
  wire :mm_perf_event_t0_d_5_5
  wire :mm_perf_event_t0_d_6_6
  wire :mm_perf_event_t0_d_7_7
  wire :mm_perf_event_t0_d_8_8
  wire :mm_perf_event_t0_d_9_9
  wire :mm_perf_event_t0_d_10_10
  wire :mm_perf_event_t0_d_11_11
  wire :mm_perf_event_t0_d_12_12
  wire :mm_perf_event_t0_d_13_13
  wire :mm_perf_event_t0_d_23_14, width: 10
  wire :mm_perf_event_t1_d_0_0
  wire :mm_perf_event_t1_d_1_1
  wire :mm_perf_event_t1_d_2_2
  wire :mm_perf_event_t1_d_3_3
  wire :mm_perf_event_t1_d_4_4
  wire :mm_perf_event_t1_d_5_5
  wire :mm_perf_event_t1_d_6_6
  wire :mm_perf_event_t1_d_7_7
  wire :mm_perf_event_t1_d_8_8
  wire :mm_perf_event_t1_d_9_9
  wire :mm_perf_event_t1_d_10_10
  wire :mm_perf_event_t1_d_11_11
  wire :mm_perf_event_t1_d_12_12
  wire :mm_perf_event_t1_d_13_13
  wire :mm_perf_event_t1_d_23_14, width: 10
  wire :mm_perf_event_core_level_d_0_0
  wire :mm_perf_event_core_level_d_1_1
  wire :mm_perf_event_core_level_d_2_2
  wire :mm_perf_event_core_level_d_3_3
  wire :mm_perf_event_core_level_d_4_4
  wire :mm_perf_event_core_level_d_5_5
  wire :mm_perf_event_core_level_d_6_6
  wire :mm_perf_event_core_level_d_7_7
  wire :mm_perf_event_core_level_d_8_8
  wire :mm_perf_event_core_level_d_9_9
  wire :mm_perf_event_core_level_d_10_10
  wire :mm_perf_event_core_level_d_11_11
  wire :mm_perf_event_core_level_d_12_12
  wire :mm_perf_event_core_level_d_13_13
  wire :mm_perf_event_core_level_d_14_14
  wire :mm_perf_event_core_level_d_15_15
  wire :mm_perf_event_core_level_d_20_20
  wire :mm_perf_event_core_level_d_21_21
  wire :mm_perf_event_core_level_d_22_22
  wire :mm_perf_event_core_level_d_23_23
  wire :mm_perf_event_core_level_d_24_24
  wire :mm_perf_event_core_level_d_25_25
  wire :mm_perf_event_core_level_d_26_26
  wire :mm_perf_event_core_level_d_27_27
  wire :mm_perf_event_core_level_d_28_28
  wire :mm_perf_event_core_level_d_29_29
  wire :mm_perf_event_core_level_d_30_30
  wire :mm_perf_event_core_level_d_31_31

  instance :event_mux0, TriEventMux1t52
  port :vdd => [:event_mux0, :vd]
  port :gnd => [:event_mux0, :gd]
  port :mmq_spr_event_mux_ctrls_q => [:event_mux0, :select_bits]
  port :event_mux0_unit_events_in => [:event_mux0, :unit_events_in]
  port :mm_event_bus_in => [:event_mux0, :event_bus_in]
  port [:event_mux0, :event_bus_out] => :event_mux0_event_bus_out

  instance :rp_mm_event_bus_enable_latch, TriRlmlatchP
  port :vdd => [:rp_mm_event_bus_enable_latch, :vd]
  port :gnd => [:rp_mm_event_bus_enable_latch, :gd]
  port :clk => [:rp_mm_event_bus_enable_latch, :clk]
  port :rst => [:rp_mm_event_bus_enable_latch, :rst]
  port :tiup => [:rp_mm_event_bus_enable_latch, :act]
  port :force_t => [:rp_mm_event_bus_enable_latch, :force_t]
  port :pc_func_sl_thold_0_b => [:rp_mm_event_bus_enable_latch, :thold_b]
  port :lcb_d_mode_dc => [:rp_mm_event_bus_enable_latch, :d_mode]
  port :pc_sg_0 => [:rp_mm_event_bus_enable_latch, :sg]
  port :lcb_delay_lclkr_dc => [:rp_mm_event_bus_enable_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:rp_mm_event_bus_enable_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:rp_mm_event_bus_enable_latch, :mpw2_b]
  port :rp_mm_event_bus_enable_latch_scin => [:rp_mm_event_bus_enable_latch, :scin]
  port :rp_mm_event_bus_enable_q => [:rp_mm_event_bus_enable_latch, :din]
  port [:rp_mm_event_bus_enable_latch, :scout] => :rp_mm_event_bus_enable_latch_scout
  port [:rp_mm_event_bus_enable_latch, :dout] => :rp_mm_event_bus_enable_int_q

  instance :mmq_spr_event_mux_ctrls_latch, TriRlmregP66
  port :vdd => [:mmq_spr_event_mux_ctrls_latch, :vd]
  port :gnd => [:mmq_spr_event_mux_ctrls_latch, :gd]
  port :clk => [:mmq_spr_event_mux_ctrls_latch, :clk]
  port :rst => [:mmq_spr_event_mux_ctrls_latch, :rst]
  port :tiup => [:mmq_spr_event_mux_ctrls_latch, :act]
  port :force_t => [:mmq_spr_event_mux_ctrls_latch, :force_t]
  port :pc_func_sl_thold_0_b => [:mmq_spr_event_mux_ctrls_latch, :thold_b]
  port :lcb_d_mode_dc => [:mmq_spr_event_mux_ctrls_latch, :d_mode]
  port :pc_sg_0 => [:mmq_spr_event_mux_ctrls_latch, :sg]
  port :lcb_delay_lclkr_dc => [:mmq_spr_event_mux_ctrls_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:mmq_spr_event_mux_ctrls_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mmq_spr_event_mux_ctrls_latch, :mpw2_b]
  port :mmq_spr_event_mux_ctrls_latch_scin => [:mmq_spr_event_mux_ctrls_latch, :scin]
  port :mmq_spr_event_mux_ctrls => [:mmq_spr_event_mux_ctrls_latch, :din]
  port [:mmq_spr_event_mux_ctrls_latch, :scout] => :mmq_spr_event_mux_ctrls_latch_scout
  port [:mmq_spr_event_mux_ctrls_latch, :dout] => :mmq_spr_event_mux_ctrls_q

  instance :pc_mm_event_count_mode_latch, TriRlmregP22
  port :vdd => [:pc_mm_event_count_mode_latch, :vd]
  port :gnd => [:pc_mm_event_count_mode_latch, :gd]
  port :clk => [:pc_mm_event_count_mode_latch, :clk]
  port :rst => [:pc_mm_event_count_mode_latch, :rst]
  port :tiup => [:pc_mm_event_count_mode_latch, :act]
  port :force_t => [:pc_mm_event_count_mode_latch, :force_t]
  port :pc_func_sl_thold_0_b => [:pc_mm_event_count_mode_latch, :thold_b]
  port :lcb_d_mode_dc => [:pc_mm_event_count_mode_latch, :d_mode]
  port :pc_sg_0 => [:pc_mm_event_count_mode_latch, :sg]
  port :lcb_delay_lclkr_dc => [:pc_mm_event_count_mode_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:pc_mm_event_count_mode_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:pc_mm_event_count_mode_latch, :mpw2_b]
  port :pc_mm_event_count_mode_latch_scin => [:pc_mm_event_count_mode_latch, :scin]
  port :pc_mm_event_count_mode => [:pc_mm_event_count_mode_latch, :din]
  port [:pc_mm_event_count_mode_latch, :scout] => :pc_mm_event_count_mode_latch_scout
  port [:pc_mm_event_count_mode_latch, :dout] => :pc_mm_event_count_mode_q

  instance :xu_mm_msr_gs_latch, TriRlmregP14
  port :vdd => [:xu_mm_msr_gs_latch, :vd]
  port :gnd => [:xu_mm_msr_gs_latch, :gd]
  port :clk => [:xu_mm_msr_gs_latch, :clk]
  port :rst => [:xu_mm_msr_gs_latch, :rst]
  port :rp_mm_event_bus_enable_int_q => [:xu_mm_msr_gs_latch, :act]
  port :force_t => [:xu_mm_msr_gs_latch, :force_t]
  port :pc_func_sl_thold_0_b => [:xu_mm_msr_gs_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_mm_msr_gs_latch, :d_mode]
  port :pc_sg_0 => [:xu_mm_msr_gs_latch, :sg]
  port :lcb_delay_lclkr_dc => [:xu_mm_msr_gs_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:xu_mm_msr_gs_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_mm_msr_gs_latch, :mpw2_b]
  port :xu_mm_msr_gs_latch_scin => [:xu_mm_msr_gs_latch, :scin]
  port :xu_mm_msr_gs => [:xu_mm_msr_gs_latch, :din]
  port [:xu_mm_msr_gs_latch, :scout] => :xu_mm_msr_gs_latch_scout
  port [:xu_mm_msr_gs_latch, :dout] => :xu_mm_msr_gs_q

  instance :xu_mm_msr_pr_latch, TriRlmregP14
  port :vdd => [:xu_mm_msr_pr_latch, :vd]
  port :gnd => [:xu_mm_msr_pr_latch, :gd]
  port :clk => [:xu_mm_msr_pr_latch, :clk]
  port :rst => [:xu_mm_msr_pr_latch, :rst]
  port :rp_mm_event_bus_enable_int_q => [:xu_mm_msr_pr_latch, :act]
  port :force_t => [:xu_mm_msr_pr_latch, :force_t]
  port :pc_func_sl_thold_0_b => [:xu_mm_msr_pr_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_mm_msr_pr_latch, :d_mode]
  port :pc_sg_0 => [:xu_mm_msr_pr_latch, :sg]
  port :lcb_delay_lclkr_dc => [:xu_mm_msr_pr_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:xu_mm_msr_pr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_mm_msr_pr_latch, :mpw2_b]
  port :xu_mm_msr_pr_latch_scin => [:xu_mm_msr_pr_latch, :scin]
  port :xu_mm_msr_pr => [:xu_mm_msr_pr_latch, :din]
  port [:xu_mm_msr_pr_latch, :scout] => :xu_mm_msr_pr_latch_scout
  port [:xu_mm_msr_pr_latch, :dout] => :xu_mm_msr_pr_q

  instance :event_bus_out_latch, TriRlmregP14
  port :vdd => [:event_bus_out_latch, :vd]
  port :gnd => [:event_bus_out_latch, :gd]
  port :clk => [:event_bus_out_latch, :clk]
  port :rst => [:event_bus_out_latch, :rst]
  port :rp_mm_event_bus_enable_int_q => [:event_bus_out_latch, :act]
  port :force_t => [:event_bus_out_latch, :force_t]
  port :pc_func_sl_thold_0_b => [:event_bus_out_latch, :thold_b]
  port :lcb_d_mode_dc => [:event_bus_out_latch, :d_mode]
  port :pc_sg_0 => [:event_bus_out_latch, :sg]
  port :lcb_delay_lclkr_dc => [:event_bus_out_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:event_bus_out_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:event_bus_out_latch, :mpw2_b]
  port :event_bus_out_latch_scin => [:event_bus_out_latch, :scin]
  port :event_bus_out_d => [:event_bus_out_latch, :din]
  port [:event_bus_out_latch, :scout] => :event_bus_out_latch_scout
  port [:event_bus_out_latch, :dout] => :event_bus_out_q

  instance :mm_perf_event_t0_latch, TriRegk82
  port :vdd => [:mm_perf_event_t0_latch, :vd]
  port :gnd => [:mm_perf_event_t0_latch, :gd]
  port :clk => [:mm_perf_event_t0_latch, :clk]
  port :rst => [:mm_perf_event_t0_latch, :rst]
  port :rp_mm_event_bus_enable_int_q => [:mm_perf_event_t0_latch, :act]
  port :pc_func_slp_nsl_force => [:mm_perf_event_t0_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:mm_perf_event_t0_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_perf_event_t0_latch, :d_mode]
  port :pc_sg_0 => [:mm_perf_event_t0_latch, :sg]
  port :lcb_delay_lclkr_dc => [:mm_perf_event_t0_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:mm_perf_event_t0_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_perf_event_t0_latch, :mpw2_b]
  port :mm_perf_event_t0_latch_scin => [:mm_perf_event_t0_latch, :scin]
  port :mm_perf_event_t0_d => [:mm_perf_event_t0_latch, :din]
  port [:mm_perf_event_t0_latch, :scout] => :mm_perf_event_t0_latch_scout
  port [:mm_perf_event_t0_latch, :dout] => :mm_perf_event_t0_q

  instance :mm_perf_event_t1_latch, TriRegk82
  port :vdd => [:mm_perf_event_t1_latch, :vd]
  port :gnd => [:mm_perf_event_t1_latch, :gd]
  port :clk => [:mm_perf_event_t1_latch, :clk]
  port :rst => [:mm_perf_event_t1_latch, :rst]
  port :rp_mm_event_bus_enable_int_q => [:mm_perf_event_t1_latch, :act]
  port :pc_func_slp_nsl_force => [:mm_perf_event_t1_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:mm_perf_event_t1_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_perf_event_t1_latch, :d_mode]
  port :pc_sg_0 => [:mm_perf_event_t1_latch, :sg]
  port :lcb_delay_lclkr_dc => [:mm_perf_event_t1_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:mm_perf_event_t1_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_perf_event_t1_latch, :mpw2_b]
  port :mm_perf_event_t1_latch_scin => [:mm_perf_event_t1_latch, :scin]
  port :mm_perf_event_t1_d => [:mm_perf_event_t1_latch, :din]
  port [:mm_perf_event_t1_latch, :scout] => :mm_perf_event_t1_latch_scout
  port [:mm_perf_event_t1_latch, :dout] => :mm_perf_event_t1_q

  instance :mm_perf_event_core_level_latch, TriRegk80
  port :vdd => [:mm_perf_event_core_level_latch, :vd]
  port :gnd => [:mm_perf_event_core_level_latch, :gd]
  port :clk => [:mm_perf_event_core_level_latch, :clk]
  port :rst => [:mm_perf_event_core_level_latch, :rst]
  port :rp_mm_event_bus_enable_int_q => [:mm_perf_event_core_level_latch, :act]
  port :pc_func_slp_nsl_force => [:mm_perf_event_core_level_latch, :force_t]
  port :pc_func_slp_nsl_thold_0_b => [:mm_perf_event_core_level_latch, :thold_b]
  port :lcb_d_mode_dc => [:mm_perf_event_core_level_latch, :d_mode]
  port :pc_sg_0 => [:mm_perf_event_core_level_latch, :sg]
  port :lcb_delay_lclkr_dc => [:mm_perf_event_core_level_latch, :delay_lclkr]
  port :lcb_mpw1_dc_b => [:mm_perf_event_core_level_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:mm_perf_event_core_level_latch, :mpw2_b]
  port :mm_perf_event_core_level_latch_scin => [:mm_perf_event_core_level_latch, :scin]
  port :mm_perf_event_core_level_d => [:mm_perf_event_core_level_latch, :din]
  port [:mm_perf_event_core_level_latch, :scout] => :mm_perf_event_core_level_latch_scout
  port [:mm_perf_event_core_level_latch, :dout] => :mm_perf_event_core_level_q

  instance :perv_2to1_reg, TriPlat39
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat39
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ac_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_lcbor, :clkoff_b]
  port :pc_func_sl_thold_0 => [:perv_lcbor, :thold]
  port :pc_sg_0 => [:perv_lcbor, :sg]
  port :lcb_act_dis_dc => [:perv_lcbor, :act_dis]
  port [:perv_lcbor, :force_t] => :force_t
  port [:perv_lcbor, :thold_b] => :pc_func_sl_thold_0_b

  instance :perv_nsl_lcbor, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_nsl_lcbor, :clkoff_b]
  port :pc_func_slp_nsl_thold_0 => [:perv_nsl_lcbor, :thold]
  port :pc_fce_0 => [:perv_nsl_lcbor, :sg]
  port :tidn => [:perv_nsl_lcbor, :act_dis]
  port [:perv_nsl_lcbor, :force_t] => :pc_func_slp_nsl_force
  port [:perv_nsl_lcbor, :thold_b] => :pc_func_slp_nsl_thold_0_b

  behavior do
    tidn <= lit(0, width: 1)
    tiup <= lit(1, width: 1)
    unit_t0_events_in <= cat(lit(0, width: 1), mm_perf_event_t0_q, lit(0, width: 7), mm_perf_event_core_level_q)
    mm_event_bus_out <= event_bus_out_q
    _siv_1 = cat(
      mmq_spr_event_mux_ctrls_latch_scout, pc_mm_event_count_mode_latch_scout,
      xu_mm_msr_gs_latch_scout, xu_mm_msr_pr_latch_scout, event_bus_out_latch_scout
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= rp_mm_event_bus_enable_latch_scout
    event_mux0_unit_events_in <= cat(mm_perf_event_t0_q, lit(0, width: 7), mm_perf_event_core_level_q)
    event_bus_out_d <= event_mux0_event_bus_out
    rp_mm_event_bus_enable_latch_scin <= mmq_spr_event_mux_ctrls_latch_scout[23]
    mmq_spr_event_mux_ctrls_latch_scin <= cat(mmq_spr_event_mux_ctrls_latch_scout[22..0], pc_mm_event_count_mode_latch_scout[2])
    pc_mm_event_count_mode_latch_scin <= cat(pc_mm_event_count_mode_latch_scout[1..0], xu_mm_msr_gs_latch_scout[3])
    xu_mm_msr_gs_latch_scin <= cat(xu_mm_msr_gs_latch_scout[2..0], xu_mm_msr_pr_latch_scout[3])
    xu_mm_msr_pr_latch_scin <= cat(xu_mm_msr_pr_latch_scout[2..0], event_bus_out_latch_scout[3])
    event_bus_out_latch_scin <= cat(event_bus_out_latch_scout[2..0], scan_in)
    mm_perf_event_t0_latch_scin <= mm_perf_event_t0_latch_scout
    mm_perf_event_t1_latch_scin <= mm_perf_event_t1_latch_scout
    mm_perf_event_core_level_latch_scin <= mm_perf_event_core_level_latch_scout
    perv_2to1_reg_din <= cat(pc_func_sl_thold_2, pc_func_slp_nsl_thold_2, pc_sg_2, pc_fce_2)
    pc_fce_1 <= perv_2to1_reg_q[0]
    pc_sg_1 <= perv_2to1_reg_q[1]
    pc_func_slp_nsl_thold_1 <= perv_2to1_reg_q[2]
    pc_func_sl_thold_1 <= perv_2to1_reg_q[3]
    perv_1to0_reg_din <= cat(pc_func_sl_thold_1, pc_func_slp_nsl_thold_1, pc_sg_1, pc_fce_1)
    pc_fce_0 <= perv_1to0_reg_q[0]
    pc_sg_0 <= perv_1to0_reg_q[1]
    pc_func_slp_nsl_thold_0 <= perv_1to0_reg_q[2]
    pc_func_sl_thold_0 <= perv_1to0_reg_q[3]
    _event_en_0_0_2 = ((tlb_cmp_perf_state[0] & pc_mm_event_count_mode_q[2]) | ((tlb_cmp_perf_state[1] & (~tlb_cmp_perf_state[0])) & pc_mm_event_count_mode_q[1]))
    event_en_0_0 <= (_event_en_0_0_2 | (((~tlb_cmp_perf_state[1]) & (~tlb_cmp_perf_state[0])) & pc_mm_event_count_mode_q[0]))
    _event_en_4_1_3 = ((xu_mm_msr_pr_q & pc_mm_event_count_mode_q[2].replicate(4)) | (((~xu_mm_msr_pr_q) & xu_mm_msr_gs_q) & pc_mm_event_count_mode_q[1].replicate(4)))
    event_en_4_1 <= (_event_en_4_1_3 | (((~xu_mm_msr_pr_q) & (~xu_mm_msr_gs_q)) & pc_mm_event_count_mode_q[0].replicate(4)))
    event_en <= cat(event_en_4_1, event_en_0_0)
    _mm_perf_event_t0_d_0_0_4 = (((derat_req0_valid & (~derat_req0_nonspec)) & derat_req0_thdid[3]) | ((derat_req1_valid & (~derat_req1_nonspec)) & derat_req1_thdid[3]))
    _mm_perf_event_t0_d_0_0_5 = (_mm_perf_event_t0_d_0_0_4 | ((derat_req2_valid & (~derat_req2_nonspec)) & derat_req2_thdid[3]))
    _mm_perf_event_t0_d_0_0_6 = (_mm_perf_event_t0_d_0_0_5 | ((derat_req3_valid & (~derat_req3_nonspec)) & derat_req3_thdid[3]))
    _mm_perf_event_t0_d_0_0_7 = (_mm_perf_event_t0_d_0_0_6 | ((((~tlb_seq_idle) & tlb_tag0_type[1]) & tlb_tag0_thdid[3]) & (~tlb_tag0_nonspec)))
    mm_perf_event_t0_d_0_0 <= ((_mm_perf_event_t0_d_0_0_7 & xu_mm_ccr2_notlb_b) | ((lq_mm_perf_dtlb[3] & (~lq_mm_derat_req_nonspec)) & (~xu_mm_ccr2_notlb_b)))
    _mm_perf_event_t0_d_1_1_8 = (((ierat_req0_valid & (~ierat_req0_nonspec)) & ierat_req0_thdid[3]) | ((ierat_req1_valid & (~ierat_req1_nonspec)) & ierat_req1_thdid[3]))
    _mm_perf_event_t0_d_1_1_9 = (_mm_perf_event_t0_d_1_1_8 | ((ierat_req2_valid & (~ierat_req2_nonspec)) & ierat_req2_thdid[3]))
    _mm_perf_event_t0_d_1_1_10 = (_mm_perf_event_t0_d_1_1_9 | ((ierat_req3_valid & (~ierat_req3_nonspec)) & ierat_req3_thdid[3]))
    _mm_perf_event_t0_d_1_1_11 = (_mm_perf_event_t0_d_1_1_10 | ((((~tlb_seq_idle) & tlb_tag0_type[0]) & tlb_tag0_thdid[3]) & (~tlb_tag0_nonspec)))
    mm_perf_event_t0_d_1_1 <= ((_mm_perf_event_t0_d_1_1_11 & xu_mm_ccr2_notlb_b) | ((iu_mm_perf_itlb[3] & (~iu_mm_ierat_req_nonspec)) & (~xu_mm_ccr2_notlb_b)))
    _mm_perf_event_t0_d_2_2_12 = ((xu_mm_msr_pr_q[3] & pc_mm_event_count_mode_q[2]) | (((~xu_mm_msr_pr_q[3]) & xu_mm_msr_gs_q[3]) & pc_mm_event_count_mode_q[1]))
    _mm_perf_event_t0_d_2_2_13 = (_mm_perf_event_t0_d_2_2_12 | (((~xu_mm_msr_pr_q[3]) & (~xu_mm_msr_gs_q[3])) & pc_mm_event_count_mode_q[0]))
    mm_perf_event_t0_d_2_2 <= ((tlb_cmp_perf_event_t0[3] & _mm_perf_event_t0_d_2_2_13) & (~tlb_tag4_nonspec))
    mm_perf_event_t0_d_3_3 <= ((tlb_cmp_perf_event_t0[4] & _mm_perf_event_t0_d_2_2_13) & (~tlb_tag4_nonspec))
    mm_perf_event_t0_d_4_4 <= ((tlb_cmp_perf_event_t0[8] & _mm_perf_event_t0_d_2_2_13) & (~tlb_tag4_nonspec))
    mm_perf_event_t0_d_5_5 <= ((tlb_cmp_perf_event_t0[9] & _mm_perf_event_t0_d_2_2_13) & (~tlb_tag4_nonspec))
    _mm_perf_event_t0_d_6_6_14 = (((derat_req0_valid & derat_req0_nonspec) & derat_req0_thdid[3]) | ((derat_req1_valid & derat_req1_nonspec) & derat_req1_thdid[3]))
    _mm_perf_event_t0_d_6_6_15 = ((_mm_perf_event_t0_d_6_6_14 | ((derat_req2_valid & derat_req2_nonspec) & derat_req2_thdid[3])) | ((derat_req3_valid & derat_req3_nonspec) & derat_req3_thdid[3]))
    _mm_perf_event_t0_d_6_6_16 = (_mm_perf_event_t0_d_6_6_15 | ((((~tlb_seq_idle) & tlb_tag0_type[1]) & tlb_tag0_thdid[3]) & tlb_tag0_nonspec))
    _mm_perf_event_t0_d_6_6_17 = ((_mm_perf_event_t0_d_6_6_16 | ((htw_req0_valid & htw_req0_type[1]) & htw_req0_thdid[3])) | ((htw_req1_valid & htw_req1_type[1]) & htw_req1_thdid[3]))
    _mm_perf_event_t0_d_6_6_18 = ((_mm_perf_event_t0_d_6_6_17 | ((htw_req2_valid & htw_req2_type[1]) & htw_req2_thdid[3])) | ((htw_req3_valid & htw_req3_type[1]) & htw_req3_thdid[3]))
    mm_perf_event_t0_d_6_6 <= ((_mm_perf_event_t0_d_6_6_18 & xu_mm_ccr2_notlb_b) | ((lq_mm_perf_dtlb[3] & lq_mm_derat_req_nonspec) & (~xu_mm_ccr2_notlb_b)))
    _mm_perf_event_t0_d_7_7_19 = (((ierat_req0_valid & ierat_req0_nonspec) & ierat_req0_thdid[3]) | ((ierat_req1_valid & ierat_req1_nonspec) & ierat_req1_thdid[3]))
    _mm_perf_event_t0_d_7_7_20 = ((_mm_perf_event_t0_d_7_7_19 | ((ierat_req2_valid & ierat_req2_nonspec) & ierat_req2_thdid[3])) | ((ierat_req3_valid & ierat_req3_nonspec) & ierat_req3_thdid[3]))
    _mm_perf_event_t0_d_7_7_21 = (_mm_perf_event_t0_d_7_7_20 | ((((~tlb_seq_idle) & tlb_tag0_type[0]) & tlb_tag0_thdid[3]) & tlb_tag0_nonspec))
    _mm_perf_event_t0_d_7_7_22 = ((_mm_perf_event_t0_d_7_7_21 | ((htw_req0_valid & htw_req0_type[0]) & htw_req0_thdid[3])) | ((htw_req1_valid & htw_req1_type[0]) & htw_req1_thdid[3]))
    _mm_perf_event_t0_d_7_7_23 = ((_mm_perf_event_t0_d_7_7_22 | ((htw_req2_valid & htw_req2_type[0]) & htw_req2_thdid[3])) | ((htw_req3_valid & htw_req3_type[0]) & htw_req3_thdid[3]))
    mm_perf_event_t0_d_7_7 <= ((_mm_perf_event_t0_d_7_7_23 & xu_mm_ccr2_notlb_b) | ((iu_mm_perf_itlb[3] & iu_mm_ierat_req_nonspec) & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_t0_d_8_8 <= ((tlb_cmp_perf_event_t0[3] & _mm_perf_event_t0_d_2_2_13) & tlb_tag4_nonspec)
    mm_perf_event_t0_d_9_9 <= ((tlb_cmp_perf_event_t0[4] & _mm_perf_event_t0_d_2_2_13) & tlb_tag4_nonspec)
    mm_perf_event_t0_d_10_10 <= ((tlb_cmp_perf_event_t0[8] & _mm_perf_event_t0_d_2_2_13) & tlb_tag4_nonspec)
    mm_perf_event_t0_d_11_11 <= ((tlb_cmp_perf_event_t0[9] & _mm_perf_event_t0_d_2_2_13) & tlb_tag4_nonspec)
    _mm_perf_event_t0_d_12_12_24 = (((derat_req0_valid & derat_req0_thdid[3]) | (derat_req1_valid & derat_req1_thdid[3])) | (derat_req2_valid & derat_req2_thdid[3]))
    _mm_perf_event_t0_d_12_12_25 = ((_mm_perf_event_t0_d_12_12_24 | (derat_req3_valid & derat_req3_thdid[3])) | (((~tlb_seq_idle) & tlb_tag0_type[1]) & tlb_tag0_thdid[3]))
    _mm_perf_event_t0_d_12_12_26 = ((_mm_perf_event_t0_d_12_12_25 | ((htw_req0_valid & htw_req0_type[1]) & htw_req0_thdid[3])) | ((htw_req1_valid & htw_req1_type[1]) & htw_req1_thdid[3]))
    _mm_perf_event_t0_d_12_12_27 = ((_mm_perf_event_t0_d_12_12_26 | ((htw_req2_valid & htw_req2_type[1]) & htw_req2_thdid[3])) | ((htw_req3_valid & htw_req3_type[1]) & htw_req3_thdid[3]))
    mm_perf_event_t0_d_12_12 <= ((_mm_perf_event_t0_d_12_12_27 & xu_mm_ccr2_notlb_b) | (lq_mm_perf_dtlb[3] & (~xu_mm_ccr2_notlb_b)))
    _mm_perf_event_t0_d_13_13_28 = (((ierat_req0_valid & ierat_req0_thdid[3]) | (ierat_req1_valid & ierat_req1_thdid[3])) | (ierat_req2_valid & ierat_req2_thdid[3]))
    _mm_perf_event_t0_d_13_13_29 = ((_mm_perf_event_t0_d_13_13_28 | (ierat_req3_valid & ierat_req3_thdid[3])) | (((~tlb_seq_idle) & tlb_tag0_type[0]) & tlb_tag0_thdid[3]))
    _mm_perf_event_t0_d_13_13_30 = ((_mm_perf_event_t0_d_13_13_29 | ((htw_req0_valid & htw_req0_type[0]) & htw_req0_thdid[3])) | ((htw_req1_valid & htw_req1_type[0]) & htw_req1_thdid[3]))
    _mm_perf_event_t0_d_13_13_31 = ((_mm_perf_event_t0_d_13_13_30 | ((htw_req2_valid & htw_req2_type[0]) & htw_req2_thdid[3])) | ((htw_req3_valid & htw_req3_type[0]) & htw_req3_thdid[3]))
    mm_perf_event_t0_d_13_13 <= ((_mm_perf_event_t0_d_13_13_31 & xu_mm_ccr2_notlb_b) | (iu_mm_perf_itlb[3] & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_t0_d_23_14 <= (tlb_cmp_perf_event_t0 & _mm_perf_event_t0_d_2_2_13.replicate(10))
    mm_perf_event_t0_d <= cat(
      mm_perf_event_t0_d_23_14, mm_perf_event_t0_d_13_13, mm_perf_event_t0_d_12_12,
      mm_perf_event_t0_d_11_11, mm_perf_event_t0_d_10_10, mm_perf_event_t0_d_9_9,
      mm_perf_event_t0_d_8_8, mm_perf_event_t0_d_7_7, mm_perf_event_t0_d_6_6, mm_perf_event_t0_d_5_5,
      mm_perf_event_t0_d_4_4, mm_perf_event_t0_d_3_3, mm_perf_event_t0_d_2_2, mm_perf_event_t0_d_1_1,
      mm_perf_event_t0_d_0_0
    )
    _mm_perf_event_t1_d_0_0_32 = (((derat_req0_valid & (~derat_req0_nonspec)) & derat_req0_thdid[2]) | ((derat_req1_valid & (~derat_req1_nonspec)) & derat_req1_thdid[2]))
    _mm_perf_event_t1_d_0_0_33 = (_mm_perf_event_t1_d_0_0_32 | ((derat_req2_valid & (~derat_req2_nonspec)) & derat_req2_thdid[2]))
    _mm_perf_event_t1_d_0_0_34 = (_mm_perf_event_t1_d_0_0_33 | ((derat_req3_valid & (~derat_req3_nonspec)) & derat_req3_thdid[2]))
    _mm_perf_event_t1_d_0_0_35 = (_mm_perf_event_t1_d_0_0_34 | ((((~tlb_seq_idle) & tlb_tag0_type[1]) & tlb_tag0_thdid[2]) & (~tlb_tag0_nonspec)))
    mm_perf_event_t1_d_0_0 <= ((_mm_perf_event_t1_d_0_0_35 & xu_mm_ccr2_notlb_b) | ((lq_mm_perf_dtlb[2] & (~lq_mm_derat_req_nonspec)) & (~xu_mm_ccr2_notlb_b)))
    _mm_perf_event_t1_d_1_1_36 = (((ierat_req0_valid & (~ierat_req0_nonspec)) & ierat_req0_thdid[2]) | ((ierat_req1_valid & (~ierat_req1_nonspec)) & ierat_req1_thdid[2]))
    _mm_perf_event_t1_d_1_1_37 = (_mm_perf_event_t1_d_1_1_36 | ((ierat_req2_valid & (~ierat_req2_nonspec)) & ierat_req2_thdid[2]))
    _mm_perf_event_t1_d_1_1_38 = (_mm_perf_event_t1_d_1_1_37 | ((ierat_req3_valid & (~ierat_req3_nonspec)) & ierat_req3_thdid[2]))
    _mm_perf_event_t1_d_1_1_39 = (_mm_perf_event_t1_d_1_1_38 | ((((~tlb_seq_idle) & tlb_tag0_type[0]) & tlb_tag0_thdid[2]) & (~tlb_tag0_nonspec)))
    mm_perf_event_t1_d_1_1 <= ((_mm_perf_event_t1_d_1_1_39 & xu_mm_ccr2_notlb_b) | ((iu_mm_perf_itlb[2] & (~iu_mm_ierat_req_nonspec)) & (~xu_mm_ccr2_notlb_b)))
    _mm_perf_event_t1_d_2_2_40 = ((xu_mm_msr_pr_q[2] & pc_mm_event_count_mode_q[2]) | (((~xu_mm_msr_pr_q[2]) & xu_mm_msr_gs_q[2]) & pc_mm_event_count_mode_q[1]))
    _mm_perf_event_t1_d_2_2_41 = (_mm_perf_event_t1_d_2_2_40 | (((~xu_mm_msr_pr_q[2]) & (~xu_mm_msr_gs_q[2])) & pc_mm_event_count_mode_q[0]))
    mm_perf_event_t1_d_2_2 <= ((tlb_cmp_perf_event_t1[3] & _mm_perf_event_t1_d_2_2_41) & (~tlb_tag4_nonspec))
    mm_perf_event_t1_d_3_3 <= ((tlb_cmp_perf_event_t1[4] & _mm_perf_event_t1_d_2_2_41) & (~tlb_tag4_nonspec))
    mm_perf_event_t1_d_4_4 <= ((tlb_cmp_perf_event_t1[8] & _mm_perf_event_t1_d_2_2_41) & (~tlb_tag4_nonspec))
    mm_perf_event_t1_d_5_5 <= ((tlb_cmp_perf_event_t1[9] & _mm_perf_event_t1_d_2_2_41) & (~tlb_tag4_nonspec))
    _mm_perf_event_t1_d_6_6_42 = (((derat_req0_valid & derat_req0_nonspec) & derat_req0_thdid[2]) | ((derat_req1_valid & derat_req1_nonspec) & derat_req1_thdid[2]))
    _mm_perf_event_t1_d_6_6_43 = ((_mm_perf_event_t1_d_6_6_42 | ((derat_req2_valid & derat_req2_nonspec) & derat_req2_thdid[2])) | ((derat_req3_valid & derat_req3_nonspec) & derat_req3_thdid[2]))
    _mm_perf_event_t1_d_6_6_44 = (_mm_perf_event_t1_d_6_6_43 | ((((~tlb_seq_idle) & tlb_tag0_type[1]) & tlb_tag0_thdid[2]) & tlb_tag0_nonspec))
    _mm_perf_event_t1_d_6_6_45 = ((_mm_perf_event_t1_d_6_6_44 | ((htw_req0_valid & htw_req0_type[1]) & htw_req0_thdid[2])) | ((htw_req1_valid & htw_req1_type[1]) & htw_req1_thdid[2]))
    _mm_perf_event_t1_d_6_6_46 = ((_mm_perf_event_t1_d_6_6_45 | ((htw_req2_valid & htw_req2_type[1]) & htw_req2_thdid[2])) | ((htw_req3_valid & htw_req3_type[1]) & htw_req3_thdid[2]))
    mm_perf_event_t1_d_6_6 <= ((_mm_perf_event_t1_d_6_6_46 & xu_mm_ccr2_notlb_b) | ((lq_mm_perf_dtlb[2] & lq_mm_derat_req_nonspec) & (~xu_mm_ccr2_notlb_b)))
    _mm_perf_event_t1_d_7_7_47 = (((ierat_req0_valid & ierat_req0_nonspec) & ierat_req0_thdid[2]) | ((ierat_req1_valid & ierat_req1_nonspec) & ierat_req1_thdid[2]))
    _mm_perf_event_t1_d_7_7_48 = ((_mm_perf_event_t1_d_7_7_47 | ((ierat_req2_valid & ierat_req2_nonspec) & ierat_req2_thdid[2])) | ((ierat_req3_valid & ierat_req3_nonspec) & ierat_req3_thdid[2]))
    _mm_perf_event_t1_d_7_7_49 = (_mm_perf_event_t1_d_7_7_48 | ((((~tlb_seq_idle) & tlb_tag0_type[0]) & tlb_tag0_thdid[2]) & tlb_tag0_nonspec))
    _mm_perf_event_t1_d_7_7_50 = ((_mm_perf_event_t1_d_7_7_49 | ((htw_req0_valid & htw_req0_type[0]) & htw_req0_thdid[2])) | ((htw_req1_valid & htw_req1_type[0]) & htw_req1_thdid[2]))
    _mm_perf_event_t1_d_7_7_51 = ((_mm_perf_event_t1_d_7_7_50 | ((htw_req2_valid & htw_req2_type[0]) & htw_req2_thdid[2])) | ((htw_req3_valid & htw_req3_type[0]) & htw_req3_thdid[2]))
    mm_perf_event_t1_d_7_7 <= ((_mm_perf_event_t1_d_7_7_51 & xu_mm_ccr2_notlb_b) | ((iu_mm_perf_itlb[2] & iu_mm_ierat_req_nonspec) & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_t1_d_8_8 <= ((tlb_cmp_perf_event_t1[3] & _mm_perf_event_t1_d_2_2_41) & tlb_tag4_nonspec)
    mm_perf_event_t1_d_9_9 <= ((tlb_cmp_perf_event_t1[4] & _mm_perf_event_t1_d_2_2_41) & tlb_tag4_nonspec)
    mm_perf_event_t1_d_10_10 <= ((tlb_cmp_perf_event_t1[8] & _mm_perf_event_t1_d_2_2_41) & tlb_tag4_nonspec)
    mm_perf_event_t1_d_11_11 <= ((tlb_cmp_perf_event_t1[9] & _mm_perf_event_t1_d_2_2_41) & tlb_tag4_nonspec)
    _mm_perf_event_t1_d_12_12_52 = (((derat_req0_valid & derat_req0_thdid[2]) | (derat_req1_valid & derat_req1_thdid[2])) | (derat_req2_valid & derat_req2_thdid[2]))
    _mm_perf_event_t1_d_12_12_53 = ((_mm_perf_event_t1_d_12_12_52 | (derat_req3_valid & derat_req3_thdid[2])) | (((~tlb_seq_idle) & tlb_tag0_type[1]) & tlb_tag0_thdid[2]))
    _mm_perf_event_t1_d_12_12_54 = ((_mm_perf_event_t1_d_12_12_53 | ((htw_req0_valid & htw_req0_type[1]) & htw_req0_thdid[2])) | ((htw_req1_valid & htw_req1_type[1]) & htw_req1_thdid[2]))
    _mm_perf_event_t1_d_12_12_55 = ((_mm_perf_event_t1_d_12_12_54 | ((htw_req2_valid & htw_req2_type[1]) & htw_req2_thdid[2])) | ((htw_req3_valid & htw_req3_type[1]) & htw_req3_thdid[2]))
    mm_perf_event_t1_d_12_12 <= ((_mm_perf_event_t1_d_12_12_55 & xu_mm_ccr2_notlb_b) | (lq_mm_perf_dtlb[2] & (~xu_mm_ccr2_notlb_b)))
    _mm_perf_event_t1_d_13_13_56 = (((ierat_req0_valid & ierat_req0_thdid[2]) | (ierat_req1_valid & ierat_req1_thdid[2])) | (ierat_req2_valid & ierat_req2_thdid[2]))
    _mm_perf_event_t1_d_13_13_57 = ((_mm_perf_event_t1_d_13_13_56 | (ierat_req3_valid & ierat_req3_thdid[2])) | (((~tlb_seq_idle) & tlb_tag0_type[0]) & tlb_tag0_thdid[2]))
    _mm_perf_event_t1_d_13_13_58 = ((_mm_perf_event_t1_d_13_13_57 | ((htw_req0_valid & htw_req0_type[0]) & htw_req0_thdid[2])) | ((htw_req1_valid & htw_req1_type[0]) & htw_req1_thdid[2]))
    _mm_perf_event_t1_d_13_13_59 = ((_mm_perf_event_t1_d_13_13_58 | ((htw_req2_valid & htw_req2_type[0]) & htw_req2_thdid[2])) | ((htw_req3_valid & htw_req3_type[0]) & htw_req3_thdid[2]))
    mm_perf_event_t1_d_13_13 <= ((_mm_perf_event_t1_d_13_13_59 & xu_mm_ccr2_notlb_b) | (iu_mm_perf_itlb[2] & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_t1_d_23_14 <= (tlb_cmp_perf_event_t1 & _mm_perf_event_t1_d_2_2_41.replicate(10))
    mm_perf_event_t1_d <= cat(
      mm_perf_event_t1_d_23_14, mm_perf_event_t1_d_13_13, mm_perf_event_t1_d_12_12,
      mm_perf_event_t1_d_11_11, mm_perf_event_t1_d_10_10, mm_perf_event_t1_d_9_9,
      mm_perf_event_t1_d_8_8, mm_perf_event_t1_d_7_7, mm_perf_event_t1_d_6_6, mm_perf_event_t1_d_5_5,
      mm_perf_event_t1_d_4_4, mm_perf_event_t1_d_3_3, mm_perf_event_t1_d_2_2, mm_perf_event_t1_d_1_1,
      mm_perf_event_t1_d_0_0
    )
    mm_perf_event_core_level_d_0_0 <= (reduce_or(iu_mm_perf_itlb) | reduce_or(lq_mm_perf_dtlb))
    mm_perf_event_core_level_d_1_1 <= (tlb_cmp_perf_ptereload & event_en_0_0)
    mm_perf_event_core_level_d_2_2 <= ((tlb_cmp_perf_hit_direct & event_en_0_0) & (~tlb_tag4_nonspec))
    mm_perf_event_core_level_d_3_3 <= ((tlb_cmp_perf_hit_direct & event_en_0_0) & tlb_tag4_nonspec)
    mm_perf_event_core_level_d_4_4 <= (tlb_cmp_perf_hit_direct & event_en_0_0)
    _mm_perf_event_core_level_d_5_5_60 = (((mm_perf_event_core_level_q[31] | mm_perf_event_core_level_q[30]) & (~tlb_tag0_nonspec)) & xu_mm_ccr2_notlb_b)
    mm_perf_event_core_level_d_5_5 <= (_mm_perf_event_core_level_d_5_5_60 | ((mm_perf_event_core_level_q[11] | mm_perf_event_core_level_q[10]) & (~xu_mm_ccr2_notlb_b)))
    _mm_perf_event_core_level_d_6_6_61 = (((mm_perf_event_core_level_q[31] | mm_perf_event_core_level_q[30]) & tlb_tag0_nonspec) & xu_mm_ccr2_notlb_b)
    mm_perf_event_core_level_d_6_6 <= (_mm_perf_event_core_level_d_6_6_61 | ((mm_perf_event_core_level_q[15] | mm_perf_event_core_level_q[14]) & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_core_level_d_7_7 <= (mm_perf_event_core_level_q[31] | mm_perf_event_core_level_q[30])
    mm_perf_event_core_level_d_8_8 <= ((tlb_cmp_perf_hit_first_page & event_en_0_0) & (~tlb_tag4_nonspec))
    mm_perf_event_core_level_d_9_9 <= ((tlb_cmp_perf_miss_direct & event_en_0_0) & (~tlb_tag4_nonspec))
    mm_perf_event_core_level_d_10_10 <= (((mm_perf_event_core_level_q[30] & (~tlb_tag0_nonspec)) & xu_mm_ccr2_notlb_b) | ((reduce_or(lq_mm_perf_dtlb) & (~lq_mm_derat_req_nonspec)) & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_core_level_d_11_11 <= (((mm_perf_event_core_level_q[31] & (~tlb_tag0_nonspec)) & xu_mm_ccr2_notlb_b) | ((reduce_or(iu_mm_perf_itlb) & (~iu_mm_ierat_req_nonspec)) & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_core_level_d_12_12 <= ((tlb_cmp_perf_hit_first_page & event_en_0_0) & tlb_tag4_nonspec)
    mm_perf_event_core_level_d_13_13 <= ((tlb_cmp_perf_miss_direct & event_en_0_0) & tlb_tag4_nonspec)
    mm_perf_event_core_level_d_14_14 <= (((mm_perf_event_core_level_q[30] & tlb_tag0_nonspec) & xu_mm_ccr2_notlb_b) | ((reduce_or(lq_mm_perf_dtlb) & lq_mm_derat_req_nonspec) & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_core_level_d_15_15 <= (((mm_perf_event_core_level_q[31] & tlb_tag0_nonspec) & xu_mm_ccr2_notlb_b) | ((reduce_or(iu_mm_perf_itlb) & iu_mm_ierat_req_nonspec) & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_core_level_d_20_20 <= (tlb_ctl_perf_tlbwec_resv & event_en_0_0)
    mm_perf_event_core_level_d_21_21 <= (tlb_ctl_perf_tlbwec_noresv & event_en_0_0)
    mm_perf_event_core_level_d_22_22 <= (tlb_cmp_perf_pt_inelig & event_en_0_0)
    mm_perf_event_core_level_d_23_23 <= (tlb_cmp_perf_pt_fault & event_en_0_0)
    mm_perf_event_core_level_d_24_24 <= (tlb_cmp_perf_lrat_miss & event_en_0_0)
    mm_perf_event_core_level_d_25_25 <= (tlb_cmp_perf_lrat_request & event_en_0_0)
    mm_perf_event_core_level_d_26_26 <= (tlb_cmp_perf_ptereload_noexcep & event_en_0_0)
    mm_perf_event_core_level_d_27_27 <= (tlb_cmp_perf_hit_indirect & event_en_0_0)
    mm_perf_event_core_level_d_28_28 <= (tlb_cmp_perf_hit_first_page & event_en_0_0)
    mm_perf_event_core_level_d_29_29 <= (tlb_cmp_perf_miss_direct & event_en_0_0)
    mm_perf_event_core_level_d_30_30 <= ((derat_req_taken & xu_mm_ccr2_notlb_b) | (reduce_or(lq_mm_perf_dtlb) & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_core_level_d_31_31 <= ((ierat_req_taken & xu_mm_ccr2_notlb_b) | (reduce_or(iu_mm_perf_itlb) & (~xu_mm_ccr2_notlb_b)))
    mm_perf_event_core_level_d <= cat(
      mm_perf_event_core_level_d_31_31, mm_perf_event_core_level_d_30_30,
      mm_perf_event_core_level_d_29_29, mm_perf_event_core_level_d_28_28,
      mm_perf_event_core_level_d_27_27, mm_perf_event_core_level_d_26_26,
      mm_perf_event_core_level_d_25_25, mm_perf_event_core_level_d_24_24,
      mm_perf_event_core_level_d_23_23, mm_perf_event_core_level_d_22_22,
      mm_perf_event_core_level_d_21_21, mm_perf_event_core_level_d_20_20, inval_perf_tlbilx,
      inval_perf_tlbivax, inval_perf_tlbivax_snoop, inval_perf_tlb_flush,
      mm_perf_event_core_level_d_15_15, mm_perf_event_core_level_d_14_14,
      mm_perf_event_core_level_d_13_13, mm_perf_event_core_level_d_12_12,
      mm_perf_event_core_level_d_11_11, mm_perf_event_core_level_d_10_10,
      mm_perf_event_core_level_d_9_9, mm_perf_event_core_level_d_8_8, mm_perf_event_core_level_d_7_7,
      mm_perf_event_core_level_d_6_6, mm_perf_event_core_level_d_5_5, mm_perf_event_core_level_d_4_4,
      mm_perf_event_core_level_d_3_3, mm_perf_event_core_level_d_2_2, mm_perf_event_core_level_d_1_1,
      mm_perf_event_core_level_d_0_0
    )
    sov <= cat(
      rp_mm_event_bus_enable_latch_scout, mmq_spr_event_mux_ctrls_latch_scout,
      pc_mm_event_count_mode_latch_scout, xu_mm_msr_gs_latch_scout, xu_mm_msr_pr_latch_scout,
      event_bus_out_latch_scout
    )
    tri_regk_unused_scan <= cat(
      mm_perf_event_t0_latch_scout, mm_perf_event_t1_latch_scout,
      mm_perf_event_core_level_latch_scout
    )
  end
end
