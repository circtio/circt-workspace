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
# //* TITLE: MMU Logical to Real Translate Logic
# //* NAME: mmq_tlb_lrat.vhdl
# //*********************************************************************

# dev/verilog/work/mmq_tlb_lrat.v:45 (fixed configuration)
class MmqTlbLrat < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_tlb_lrat"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :tc_ccflush_dc
  input :tc_scan_dis_dc_b
  input :tc_scan_diag_dc
  input :tc_lbist_en_dc
  input :lcb_d_mode_dc
  input :lcb_clkoff_dc_b
  input :lcb_act_dis_dc
  input :lcb_mpw1_dc_b, width: 5
  input :lcb_mpw2_dc_b
  input :lcb_delay_lclkr_dc, width: 5
  input :ac_func_scan_in
  output :ac_func_scan_out
  input :pc_sg_2
  input :pc_func_sl_thold_2
  input :pc_func_slp_sl_thold_2
  input :xu_mm_ccr2_notlb_b
  input :tlb_delayed_act, width: 4
  input :mmucr2_act_override
  input :tlb_ctl_ex3_valid, width: 2
  input :tlb_ctl_ex3_ttype, width: 5
  input :tlb_ctl_ex3_hv_state
  input :xu_ex3_flush, width: 2
  input :xu_ex4_flush, width: 2
  input :xu_ex5_flush, width: 2
  input :tlb_tag0_epn, width: 30
  input :tlb_tag0_thdid, width: 4
  input :tlb_tag0_type, width: 8
  input :tlb_tag0_lpid, width: 8
  input :tlb_tag0_size, width: 4
  input :tlb_tag0_atsel
  input :tlb_tag0_addr_cap
  input :ex6_illeg_instr, width: 2
  input :pte_tag0_lpn, width: 30
  input :pte_tag0_lpid, width: 8
  input :mas0_0_atsel
  input :mas0_0_esel, width: 3
  input :mas0_0_hes
  input :mas0_0_wq, width: 2
  input :mas1_0_v
  input :mas1_0_tsize, width: 4
  input :mas2_0_epn, width: 30
  input :mas7_0_rpnu, width: 10
  input :mas3_0_rpnl, width: 20
  input :mas8_0_tlpid, width: 8
  input :mmucr3_0_x
  input :mas0_1_atsel
  input :mas0_1_esel, width: 3
  input :mas0_1_hes
  input :mas0_1_wq, width: 2
  input :mas1_1_v
  input :mas1_1_tsize, width: 4
  input :mas2_1_epn, width: 30
  input :mas7_1_rpnu, width: 10
  input :mas3_1_rpnl, width: 20
  input :mas8_1_tlpid, width: 8
  input :mmucr3_1_x
  output :lrat_mmucr3_x
  output :lrat_mas0_esel, width: 3
  output :lrat_mas1_v
  output :lrat_mas1_tsize, width: 4
  output :lrat_mas2_epn, width: 52
  output :lrat_mas3_rpnl, width: 20
  output :lrat_mas7_rpnu, width: 10
  output :lrat_mas8_tlpid, width: 8
  output :lrat_mas_tlbre
  output :lrat_mas_tlbsx_hit
  output :lrat_mas_tlbsx_miss
  output :lrat_mas_thdid, width: 2
  output :lrat_tag3_lpn, width: 30
  output :lrat_tag3_rpn, width: 30
  output :lrat_tag3_hit_status, width: 4
  output :lrat_tag3_hit_entry, width: 3
  output :lrat_tag4_lpn, width: 30
  output :lrat_tag4_rpn, width: 30
  output :lrat_tag4_hit_status, width: 4
  output :lrat_tag4_hit_entry, width: 3
  output :lrat_dbg_tag1_addr_enable
  output :lrat_dbg_tag2_matchline_q, width: 8
  output :lrat_dbg_entry0_addr_match
  output :lrat_dbg_entry0_lpid_match
  output :lrat_dbg_entry0_entry_v
  output :lrat_dbg_entry0_entry_x
  output :lrat_dbg_entry0_size, width: 4
  output :lrat_dbg_entry1_addr_match
  output :lrat_dbg_entry1_lpid_match
  output :lrat_dbg_entry1_entry_v
  output :lrat_dbg_entry1_entry_x
  output :lrat_dbg_entry1_size, width: 4
  output :lrat_dbg_entry2_addr_match
  output :lrat_dbg_entry2_lpid_match
  output :lrat_dbg_entry2_entry_v
  output :lrat_dbg_entry2_entry_x
  output :lrat_dbg_entry2_size, width: 4
  output :lrat_dbg_entry3_addr_match
  output :lrat_dbg_entry3_lpid_match
  output :lrat_dbg_entry3_entry_v
  output :lrat_dbg_entry3_entry_x
  output :lrat_dbg_entry3_size, width: 4
  output :lrat_dbg_entry4_addr_match
  output :lrat_dbg_entry4_lpid_match
  output :lrat_dbg_entry4_entry_v
  output :lrat_dbg_entry4_entry_x
  output :lrat_dbg_entry4_size, width: 4
  output :lrat_dbg_entry5_addr_match
  output :lrat_dbg_entry5_lpid_match
  output :lrat_dbg_entry5_entry_v
  output :lrat_dbg_entry5_entry_x
  output :lrat_dbg_entry5_size, width: 4
  output :lrat_dbg_entry6_addr_match
  output :lrat_dbg_entry6_lpid_match
  output :lrat_dbg_entry6_entry_v
  output :lrat_dbg_entry6_entry_x
  output :lrat_dbg_entry6_size, width: 4
  output :lrat_dbg_entry7_addr_match
  output :lrat_dbg_entry7_lpid_match
  output :lrat_dbg_entry7_entry_v
  output :lrat_dbg_entry7_entry_x
  output :lrat_dbg_entry7_size, width: 4

  wire :ex4_valid_d, width: 2
  wire :ex4_valid_q, width: 2
  wire :ex4_ttype_d, width: 5
  wire :ex4_ttype_q, width: 5
  wire :ex4_hv_state_d
  wire :ex4_hv_state_q
  wire :ex5_valid_d, width: 2
  wire :ex5_valid_q, width: 2
  wire :ex5_ttype_d, width: 5
  wire :ex5_ttype_q, width: 5
  wire :ex5_esel_d, width: 3
  wire :ex5_esel_q, width: 3
  wire :ex5_atsel_d
  wire :ex5_atsel_q
  wire :ex5_hes_d
  wire :ex5_hes_q
  wire :ex5_wq_d, width: 2
  wire :ex5_wq_q, width: 2
  wire :ex5_hv_state_d
  wire :ex5_hv_state_q
  wire :ex6_valid_d, width: 2
  wire :ex6_valid_q, width: 2
  wire :ex6_ttype_d, width: 5
  wire :ex6_ttype_q, width: 5
  wire :ex6_esel_d, width: 3
  wire :ex6_esel_q, width: 3
  wire :ex6_atsel_d
  wire :ex6_atsel_q
  wire :ex6_hes_d
  wire :ex6_hes_q
  wire :ex6_wq_d, width: 2
  wire :ex6_wq_q, width: 2
  wire :ex6_hv_state_d
  wire :ex6_hv_state_q
  wire :lrat_tag1_lpn_d, width: 30
  wire :lrat_tag1_lpn_q, width: 30
  wire :lrat_tag2_lpn_d, width: 30
  wire :lrat_tag2_lpn_q, width: 30
  wire :lrat_tag3_lpn_d, width: 30
  wire :lrat_tag3_lpn_q, width: 30
  wire :lrat_tag3_rpn_d, width: 30
  wire :lrat_tag3_rpn_q, width: 30
  wire :lrat_tag4_lpn_d, width: 30
  wire :lrat_tag4_lpn_q, width: 30
  wire :lrat_tag4_rpn_d, width: 30
  wire :lrat_tag4_rpn_q, width: 30
  wire :lrat_tag1_lpid_d, width: 8
  wire :lrat_tag1_lpid_q, width: 8
  wire :lrat_tag2_matchline_d, width: 8
  wire :lrat_tag2_matchline_q, width: 8
  wire :lrat_tag1_size_d, width: 4
  wire :lrat_tag1_size_q, width: 4
  wire :lrat_tag2_size_d, width: 4
  wire :lrat_tag2_size_q, width: 4
  wire :lrat_tag2_entry_size_d, width: 4
  wire :lrat_tag2_entry_size_q, width: 4
  wire :lrat_tag3_hit_status_d, width: 4
  wire :lrat_tag3_hit_status_q, width: 4
  wire :lrat_tag3_hit_entry_d, width: 3
  wire :lrat_tag3_hit_entry_q, width: 3
  wire :lrat_tag4_hit_status_d, width: 4
  wire :lrat_tag4_hit_status_q, width: 4
  wire :lrat_tag4_hit_entry_d, width: 3
  wire :lrat_tag4_hit_entry_q, width: 3
  wire :tlb_addr_cap_d, width: 2
  wire :tlb_addr_cap_q, width: 2
  wire :lrat_entry0_wren
  wire :lrat_entry0_lpn_d, width: 22
  wire :lrat_entry0_lpn_q, width: 22
  wire :lrat_entry0_rpn_d, width: 22
  wire :lrat_entry0_rpn_q, width: 22
  wire :lrat_entry0_lpid_d, width: 8
  wire :lrat_entry0_lpid_q, width: 8
  wire :lrat_entry0_size_d, width: 4
  wire :lrat_entry0_size_q, width: 4
  wire :lrat_entry0_cmpmask_d, width: 7
  wire :lrat_entry0_cmpmask_q, width: 7
  wire :lrat_entry0_xbitmask_d, width: 7
  wire :lrat_entry0_xbitmask_q, width: 7
  wire :lrat_entry0_xbit_d
  wire :lrat_entry0_xbit_q
  wire :lrat_entry0_valid_d
  wire :lrat_entry0_valid_q
  wire :lrat_entry1_wren
  wire :lrat_entry1_lpn_d, width: 22
  wire :lrat_entry1_lpn_q, width: 22
  wire :lrat_entry1_rpn_d, width: 22
  wire :lrat_entry1_rpn_q, width: 22
  wire :lrat_entry1_lpid_d, width: 8
  wire :lrat_entry1_lpid_q, width: 8
  wire :lrat_entry1_size_d, width: 4
  wire :lrat_entry1_size_q, width: 4
  wire :lrat_entry1_cmpmask_d, width: 7
  wire :lrat_entry1_cmpmask_q, width: 7
  wire :lrat_entry1_xbitmask_d, width: 7
  wire :lrat_entry1_xbitmask_q, width: 7
  wire :lrat_entry1_xbit_d
  wire :lrat_entry1_xbit_q
  wire :lrat_entry1_valid_d
  wire :lrat_entry1_valid_q
  wire :lrat_entry2_wren
  wire :lrat_entry2_lpn_d, width: 22
  wire :lrat_entry2_lpn_q, width: 22
  wire :lrat_entry2_rpn_d, width: 22
  wire :lrat_entry2_rpn_q, width: 22
  wire :lrat_entry2_lpid_d, width: 8
  wire :lrat_entry2_lpid_q, width: 8
  wire :lrat_entry2_size_d, width: 4
  wire :lrat_entry2_size_q, width: 4
  wire :lrat_entry2_cmpmask_d, width: 7
  wire :lrat_entry2_cmpmask_q, width: 7
  wire :lrat_entry2_xbitmask_d, width: 7
  wire :lrat_entry2_xbitmask_q, width: 7
  wire :lrat_entry2_xbit_d
  wire :lrat_entry2_xbit_q
  wire :lrat_entry2_valid_d
  wire :lrat_entry2_valid_q
  wire :lrat_entry3_wren
  wire :lrat_entry3_lpn_d, width: 22
  wire :lrat_entry3_lpn_q, width: 22
  wire :lrat_entry3_rpn_d, width: 22
  wire :lrat_entry3_rpn_q, width: 22
  wire :lrat_entry3_lpid_d, width: 8
  wire :lrat_entry3_lpid_q, width: 8
  wire :lrat_entry3_size_d, width: 4
  wire :lrat_entry3_size_q, width: 4
  wire :lrat_entry3_cmpmask_d, width: 7
  wire :lrat_entry3_cmpmask_q, width: 7
  wire :lrat_entry3_xbitmask_d, width: 7
  wire :lrat_entry3_xbitmask_q, width: 7
  wire :lrat_entry3_xbit_d
  wire :lrat_entry3_xbit_q
  wire :lrat_entry3_valid_d
  wire :lrat_entry3_valid_q
  wire :lrat_entry4_wren
  wire :lrat_entry4_lpn_d, width: 22
  wire :lrat_entry4_lpn_q, width: 22
  wire :lrat_entry4_rpn_d, width: 22
  wire :lrat_entry4_rpn_q, width: 22
  wire :lrat_entry4_lpid_d, width: 8
  wire :lrat_entry4_lpid_q, width: 8
  wire :lrat_entry4_size_d, width: 4
  wire :lrat_entry4_size_q, width: 4
  wire :lrat_entry4_cmpmask_d, width: 7
  wire :lrat_entry4_cmpmask_q, width: 7
  wire :lrat_entry4_xbitmask_d, width: 7
  wire :lrat_entry4_xbitmask_q, width: 7
  wire :lrat_entry4_xbit_d
  wire :lrat_entry4_xbit_q
  wire :lrat_entry4_valid_d
  wire :lrat_entry4_valid_q
  wire :lrat_entry5_wren
  wire :lrat_entry5_lpn_d, width: 22
  wire :lrat_entry5_lpn_q, width: 22
  wire :lrat_entry5_rpn_d, width: 22
  wire :lrat_entry5_rpn_q, width: 22
  wire :lrat_entry5_lpid_d, width: 8
  wire :lrat_entry5_lpid_q, width: 8
  wire :lrat_entry5_size_d, width: 4
  wire :lrat_entry5_size_q, width: 4
  wire :lrat_entry5_cmpmask_d, width: 7
  wire :lrat_entry5_cmpmask_q, width: 7
  wire :lrat_entry5_xbitmask_d, width: 7
  wire :lrat_entry5_xbitmask_q, width: 7
  wire :lrat_entry5_xbit_d
  wire :lrat_entry5_xbit_q
  wire :lrat_entry5_valid_d
  wire :lrat_entry5_valid_q
  wire :lrat_entry6_wren
  wire :lrat_entry6_lpn_d, width: 22
  wire :lrat_entry6_lpn_q, width: 22
  wire :lrat_entry6_rpn_d, width: 22
  wire :lrat_entry6_rpn_q, width: 22
  wire :lrat_entry6_lpid_d, width: 8
  wire :lrat_entry6_lpid_q, width: 8
  wire :lrat_entry6_size_d, width: 4
  wire :lrat_entry6_size_q, width: 4
  wire :lrat_entry6_cmpmask_d, width: 7
  wire :lrat_entry6_cmpmask_q, width: 7
  wire :lrat_entry6_xbitmask_d, width: 7
  wire :lrat_entry6_xbitmask_q, width: 7
  wire :lrat_entry6_xbit_d
  wire :lrat_entry6_xbit_q
  wire :lrat_entry6_valid_d
  wire :lrat_entry6_valid_q
  wire :lrat_entry7_wren
  wire :lrat_entry7_lpn_d, width: 22
  wire :lrat_entry7_lpn_q, width: 22
  wire :lrat_entry7_rpn_d, width: 22
  wire :lrat_entry7_rpn_q, width: 22
  wire :lrat_entry7_lpid_d, width: 8
  wire :lrat_entry7_lpid_q, width: 8
  wire :lrat_entry7_size_d, width: 4
  wire :lrat_entry7_size_q, width: 4
  wire :lrat_entry7_cmpmask_d, width: 7
  wire :lrat_entry7_cmpmask_q, width: 7
  wire :lrat_entry7_xbitmask_d, width: 7
  wire :lrat_entry7_xbitmask_q, width: 7
  wire :lrat_entry7_xbit_d
  wire :lrat_entry7_xbit_q
  wire :lrat_entry7_valid_d
  wire :lrat_entry7_valid_q
  wire :lrat_datain_lpn_d, width: 22
  wire :lrat_datain_lpn_q, width: 22
  wire :lrat_datain_rpn_d, width: 22
  wire :lrat_datain_rpn_q, width: 22
  wire :lrat_datain_lpid_d, width: 8
  wire :lrat_datain_lpid_q, width: 8
  wire :lrat_datain_size_d, width: 4
  wire :lrat_datain_size_q, width: 4
  wire :lrat_datain_xbit_d
  wire :lrat_datain_xbit_q
  wire :lrat_datain_valid_d
  wire :lrat_datain_valid_q
  wire :lrat_mas1_v_d
  wire :lrat_mas1_v_q
  wire :lrat_mas1_tsize_d, width: 4
  wire :lrat_mas1_tsize_q, width: 4
  wire :lrat_mas2_epn_d, width: 30
  wire :lrat_mas2_epn_q, width: 30
  wire :lrat_mas3_rpnl_d, width: 20
  wire :lrat_mas3_rpnl_q, width: 20
  wire :lrat_mas7_rpnu_d, width: 10
  wire :lrat_mas7_rpnu_q, width: 10
  wire :lrat_mas8_tlpid_d, width: 8
  wire :lrat_mas8_tlpid_q, width: 8
  wire :lrat_mas_tlbre_d
  wire :lrat_mas_tlbre_q
  wire :lrat_mas_tlbsx_hit_d
  wire :lrat_mas_tlbsx_hit_q
  wire :lrat_mas_tlbsx_miss_d
  wire :lrat_mas_tlbsx_miss_q
  wire :lrat_mas_thdid_d, width: 2
  wire :lrat_mas_thdid_q, width: 2
  wire :lrat_mmucr3_x_d
  wire :lrat_mmucr3_x_q
  wire :lrat_entry_act_d, width: 8
  wire :lrat_entry_act_q, width: 8
  wire :lrat_mas_act_d, width: 3
  wire :lrat_mas_act_q, width: 3
  wire :lrat_datain_act_d, width: 2
  wire :lrat_datain_act_q, width: 2
  wire :spare_q, width: 64
  wire :multihit
  wire :addr_enable
  wire :lpid_enable
  wire :lrat_supp_pgsize
  wire :lrat_tag2_size_gt_entry_size
  wire :lrat_tag1_matchline, width: 8
  wire :lrat_entry0_addr_match
  wire :lrat_entry0_lpid_match
  wire :lrat_entry1_addr_match
  wire :lrat_entry1_lpid_match
  wire :lrat_entry2_addr_match
  wire :lrat_entry2_lpid_match
  wire :lrat_entry3_addr_match
  wire :lrat_entry3_lpid_match
  wire :lrat_entry4_addr_match
  wire :lrat_entry4_lpid_match
  wire :lrat_entry5_addr_match
  wire :lrat_entry5_lpid_match
  wire :lrat_entry6_addr_match
  wire :lrat_entry6_lpid_match
  wire :lrat_entry7_addr_match
  wire :lrat_entry7_lpid_match
  wire :lrat_datain_size_gte_1TB
  wire :lrat_datain_size_gte_256GB
  wire :lrat_datain_size_gte_16GB
  wire :lrat_datain_size_gte_4GB
  wire :lrat_datain_size_gte_1GB
  wire :lrat_datain_size_gte_256MB
  wire :lrat_datain_size_gte_16MB
  wire :unused_dc, width: 14
  wire :unused_dc_threads, width: 2
  wire :pc_sg_1
  wire :pc_sg_0
  wire :pc_func_sl_thold_1
  wire :pc_func_sl_thold_0
  wire :pc_func_sl_thold_0_b
  wire :pc_func_slp_sl_thold_1
  wire :pc_func_slp_sl_thold_0
  wire :pc_func_slp_sl_thold_0_b
  wire :pc_func_sl_force
  wire :pc_func_slp_sl_force
  wire :siv, width: 1052
  wire :sov, width: 1052
  wire :tiup
  wire :matchline_comb0_addr_in, width: 22
  wire :matchline_comb0_match
  wire :matchline_comb1_addr_in, width: 22
  wire :matchline_comb1_match
  wire :matchline_comb2_addr_in, width: 22
  wire :matchline_comb2_match
  wire :matchline_comb3_addr_in, width: 22
  wire :matchline_comb3_match
  wire :matchline_comb4_addr_in, width: 22
  wire :matchline_comb4_match
  wire :matchline_comb5_addr_in, width: 22
  wire :matchline_comb5_match
  wire :matchline_comb6_addr_in, width: 22
  wire :matchline_comb6_match
  wire :matchline_comb7_addr_in, width: 22
  wire :matchline_comb7_match
  wire :ex4_valid_latch_delay_lclkr
  wire :ex4_valid_latch_mpw1_b
  wire :ex4_valid_latch_scin, width: 2
  wire :ex4_valid_latch_scout, width: 2
  wire :ex4_ttype_latch_delay_lclkr
  wire :ex4_ttype_latch_mpw1_b
  wire :ex4_ttype_latch_scin, width: 5
  wire :ex4_ttype_latch_scout, width: 5
  wire :ex4_hv_state_latch_delay_lclkr
  wire :ex4_hv_state_latch_mpw1_b
  wire :ex4_hv_state_latch_scin
  wire :ex4_hv_state_latch_scout
  wire :ex5_valid_latch_delay_lclkr
  wire :ex5_valid_latch_mpw1_b
  wire :ex5_valid_latch_scin, width: 2
  wire :ex5_valid_latch_scout, width: 2
  wire :ex5_ttype_latch_delay_lclkr
  wire :ex5_ttype_latch_mpw1_b
  wire :ex5_ttype_latch_scin, width: 5
  wire :ex5_ttype_latch_scout, width: 5
  wire :ex5_hv_state_latch_delay_lclkr
  wire :ex5_hv_state_latch_mpw1_b
  wire :ex5_hv_state_latch_scin
  wire :ex5_hv_state_latch_scout
  wire :ex6_valid_latch_delay_lclkr
  wire :ex6_valid_latch_mpw1_b
  wire :ex6_valid_latch_scin, width: 2
  wire :ex6_valid_latch_scout, width: 2
  wire :ex6_ttype_latch_delay_lclkr
  wire :ex6_ttype_latch_mpw1_b
  wire :ex6_ttype_latch_scin, width: 5
  wire :ex6_ttype_latch_scout, width: 5
  wire :ex6_hv_state_latch_delay_lclkr
  wire :ex6_hv_state_latch_mpw1_b
  wire :ex6_hv_state_latch_scin
  wire :ex6_hv_state_latch_scout
  wire :ex5_esel_latch_delay_lclkr
  wire :ex5_esel_latch_mpw1_b
  wire :ex5_esel_latch_scin, width: 3
  wire :ex5_esel_latch_scout, width: 3
  wire :ex5_atsel_latch_delay_lclkr
  wire :ex5_atsel_latch_mpw1_b
  wire :ex5_atsel_latch_scin
  wire :ex5_atsel_latch_scout
  wire :ex5_hes_latch_delay_lclkr
  wire :ex5_hes_latch_mpw1_b
  wire :ex5_hes_latch_scin
  wire :ex5_hes_latch_scout
  wire :ex5_wq_latch_delay_lclkr
  wire :ex5_wq_latch_mpw1_b
  wire :ex5_wq_latch_scin, width: 2
  wire :ex5_wq_latch_scout, width: 2
  wire :ex6_esel_latch_delay_lclkr
  wire :ex6_esel_latch_mpw1_b
  wire :ex6_esel_latch_scin, width: 3
  wire :ex6_esel_latch_scout, width: 3
  wire :ex6_atsel_latch_delay_lclkr
  wire :ex6_atsel_latch_mpw1_b
  wire :ex6_atsel_latch_scin
  wire :ex6_atsel_latch_scout
  wire :ex6_hes_latch_delay_lclkr
  wire :ex6_hes_latch_mpw1_b
  wire :ex6_hes_latch_scin
  wire :ex6_hes_latch_scout
  wire :ex6_wq_latch_delay_lclkr
  wire :ex6_wq_latch_mpw1_b
  wire :ex6_wq_latch_scin, width: 2
  wire :ex6_wq_latch_scout, width: 2
  wire :lrat_tag1_lpn_latch_act
  wire :lrat_tag1_lpn_latch_delay_lclkr
  wire :lrat_tag1_lpn_latch_mpw1_b
  wire :lrat_tag1_lpn_latch_scin, width: 30
  wire :lrat_tag1_lpn_latch_scout, width: 30
  wire :lrat_tag1_lpn_latch_dout, width: 30
  wire :lrat_tag2_lpn_latch_act
  wire :lrat_tag2_lpn_latch_delay_lclkr
  wire :lrat_tag2_lpn_latch_mpw1_b
  wire :lrat_tag2_lpn_latch_scin, width: 30
  wire :lrat_tag2_lpn_latch_scout, width: 30
  wire :lrat_tag2_lpn_latch_dout, width: 30
  wire :lrat_tag3_lpn_latch_act
  wire :lrat_tag3_lpn_latch_delay_lclkr
  wire :lrat_tag3_lpn_latch_mpw1_b
  wire :lrat_tag3_lpn_latch_scin, width: 30
  wire :lrat_tag3_lpn_latch_scout, width: 30
  wire :lrat_tag3_lpn_latch_dout, width: 30
  wire :lrat_tag4_lpn_latch_act
  wire :lrat_tag4_lpn_latch_delay_lclkr
  wire :lrat_tag4_lpn_latch_mpw1_b
  wire :lrat_tag4_lpn_latch_scin, width: 30
  wire :lrat_tag4_lpn_latch_scout, width: 30
  wire :lrat_tag4_lpn_latch_dout, width: 30
  wire :lrat_tag3_rpn_latch_act
  wire :lrat_tag3_rpn_latch_delay_lclkr
  wire :lrat_tag3_rpn_latch_mpw1_b
  wire :lrat_tag3_rpn_latch_scin, width: 30
  wire :lrat_tag3_rpn_latch_scout, width: 30
  wire :lrat_tag3_rpn_latch_dout, width: 30
  wire :lrat_tag4_rpn_latch_act
  wire :lrat_tag4_rpn_latch_delay_lclkr
  wire :lrat_tag4_rpn_latch_mpw1_b
  wire :lrat_tag4_rpn_latch_scin, width: 30
  wire :lrat_tag4_rpn_latch_scout, width: 30
  wire :lrat_tag4_rpn_latch_dout, width: 30
  wire :lrat_tag3_hit_status_latch_act
  wire :lrat_tag3_hit_status_latch_delay_lclkr
  wire :lrat_tag3_hit_status_latch_mpw1_b
  wire :lrat_tag3_hit_status_latch_scin, width: 4
  wire :lrat_tag3_hit_status_latch_scout, width: 4
  wire :lrat_tag3_hit_entry_latch_act
  wire :lrat_tag3_hit_entry_latch_delay_lclkr
  wire :lrat_tag3_hit_entry_latch_mpw1_b
  wire :lrat_tag3_hit_entry_latch_scin, width: 3
  wire :lrat_tag3_hit_entry_latch_scout, width: 3
  wire :lrat_tag4_hit_status_latch_act
  wire :lrat_tag4_hit_status_latch_delay_lclkr
  wire :lrat_tag4_hit_status_latch_mpw1_b
  wire :lrat_tag4_hit_status_latch_scin, width: 4
  wire :lrat_tag4_hit_status_latch_scout, width: 4
  wire :lrat_tag4_hit_entry_latch_act
  wire :lrat_tag4_hit_entry_latch_delay_lclkr
  wire :lrat_tag4_hit_entry_latch_mpw1_b
  wire :lrat_tag4_hit_entry_latch_scin, width: 3
  wire :lrat_tag4_hit_entry_latch_scout, width: 3
  wire :lrat_tag1_lpid_latch_act
  wire :lrat_tag1_lpid_latch_delay_lclkr
  wire :lrat_tag1_lpid_latch_mpw1_b
  wire :lrat_tag1_lpid_latch_scin, width: 8
  wire :lrat_tag1_lpid_latch_scout, width: 8
  wire :lrat_tag1_size_latch_act
  wire :lrat_tag1_size_latch_delay_lclkr
  wire :lrat_tag1_size_latch_mpw1_b
  wire :lrat_tag1_size_latch_scin, width: 4
  wire :lrat_tag1_size_latch_scout, width: 4
  wire :lrat_tag2_size_latch_act
  wire :lrat_tag2_size_latch_delay_lclkr
  wire :lrat_tag2_size_latch_mpw1_b
  wire :lrat_tag2_size_latch_scin, width: 4
  wire :lrat_tag2_size_latch_scout, width: 4
  wire :lrat_tag2_entry_size_latch_act
  wire :lrat_tag2_entry_size_latch_delay_lclkr
  wire :lrat_tag2_entry_size_latch_mpw1_b
  wire :lrat_tag2_entry_size_latch_scin, width: 4
  wire :lrat_tag2_entry_size_latch_scout, width: 4
  wire :lrat_tag2_matchline_latch_act
  wire :lrat_tag2_matchline_latch_delay_lclkr
  wire :lrat_tag2_matchline_latch_mpw1_b
  wire :lrat_tag2_matchline_latch_scin, width: 8
  wire :lrat_tag2_matchline_latch_scout, width: 8
  wire :tlb_addr_cap_latch_act
  wire :tlb_addr_cap_latch_delay_lclkr
  wire :tlb_addr_cap_latch_mpw1_b
  wire :tlb_addr_cap_latch_scin, width: 2
  wire :tlb_addr_cap_latch_scout, width: 2
  wire :spare_latch_delay_lclkr
  wire :spare_latch_mpw1_b
  wire :spare_latch_scin, width: 64
  wire :spare_latch_scout, width: 64
  wire :lrat_entry_act_latch_delay_lclkr
  wire :lrat_entry_act_latch_mpw1_b
  wire :lrat_entry_act_latch_scin, width: 8
  wire :lrat_entry_act_latch_scout, width: 8
  wire :lrat_mas_act_latch_delay_lclkr
  wire :lrat_mas_act_latch_mpw1_b
  wire :lrat_mas_act_latch_scin, width: 3
  wire :lrat_mas_act_latch_scout, width: 3
  wire :lrat_datain_act_latch_delay_lclkr
  wire :lrat_datain_act_latch_mpw1_b
  wire :lrat_datain_act_latch_scin, width: 2
  wire :lrat_datain_act_latch_scout, width: 2
  wire :lrat_entry0_valid_latch_act
  wire :lrat_entry0_valid_latch_delay_lclkr
  wire :lrat_entry0_valid_latch_mpw1_b
  wire :lrat_entry0_valid_latch_scin
  wire :lrat_entry0_valid_latch_scout
  wire :lrat_entry0_xbit_latch_act
  wire :lrat_entry0_xbit_latch_delay_lclkr
  wire :lrat_entry0_xbit_latch_mpw1_b
  wire :lrat_entry0_xbit_latch_scin
  wire :lrat_entry0_xbit_latch_scout
  wire :lrat_entry0_lpn_latch_act
  wire :lrat_entry0_lpn_latch_delay_lclkr
  wire :lrat_entry0_lpn_latch_mpw1_b
  wire :lrat_entry0_lpn_latch_scin, width: 22
  wire :lrat_entry0_lpn_latch_scout, width: 22
  wire :lrat_entry0_rpn_latch_act
  wire :lrat_entry0_rpn_latch_delay_lclkr
  wire :lrat_entry0_rpn_latch_mpw1_b
  wire :lrat_entry0_rpn_latch_scin, width: 22
  wire :lrat_entry0_rpn_latch_scout, width: 22
  wire :lrat_entry0_lpid_latch_act
  wire :lrat_entry0_lpid_latch_delay_lclkr
  wire :lrat_entry0_lpid_latch_mpw1_b
  wire :lrat_entry0_lpid_latch_scin, width: 8
  wire :lrat_entry0_lpid_latch_scout, width: 8
  wire :lrat_entry0_size_latch_act
  wire :lrat_entry0_size_latch_delay_lclkr
  wire :lrat_entry0_size_latch_mpw1_b
  wire :lrat_entry0_size_latch_scin, width: 4
  wire :lrat_entry0_size_latch_scout, width: 4
  wire :lrat_entry0_cmpmask_latch_act
  wire :lrat_entry0_cmpmask_latch_delay_lclkr
  wire :lrat_entry0_cmpmask_latch_mpw1_b
  wire :lrat_entry0_cmpmask_latch_scin, width: 7
  wire :lrat_entry0_cmpmask_latch_scout, width: 7
  wire :lrat_entry0_xbitmask_latch_act
  wire :lrat_entry0_xbitmask_latch_delay_lclkr
  wire :lrat_entry0_xbitmask_latch_mpw1_b
  wire :lrat_entry0_xbitmask_latch_scin, width: 7
  wire :lrat_entry0_xbitmask_latch_scout, width: 7
  wire :lrat_entry1_valid_latch_act
  wire :lrat_entry1_valid_latch_delay_lclkr
  wire :lrat_entry1_valid_latch_mpw1_b
  wire :lrat_entry1_valid_latch_scin
  wire :lrat_entry1_valid_latch_scout
  wire :lrat_entry1_xbit_latch_act
  wire :lrat_entry1_xbit_latch_delay_lclkr
  wire :lrat_entry1_xbit_latch_mpw1_b
  wire :lrat_entry1_xbit_latch_scin
  wire :lrat_entry1_xbit_latch_scout
  wire :lrat_entry1_lpn_latch_act
  wire :lrat_entry1_lpn_latch_delay_lclkr
  wire :lrat_entry1_lpn_latch_mpw1_b
  wire :lrat_entry1_lpn_latch_scin, width: 22
  wire :lrat_entry1_lpn_latch_scout, width: 22
  wire :lrat_entry1_rpn_latch_act
  wire :lrat_entry1_rpn_latch_delay_lclkr
  wire :lrat_entry1_rpn_latch_mpw1_b
  wire :lrat_entry1_rpn_latch_scin, width: 22
  wire :lrat_entry1_rpn_latch_scout, width: 22
  wire :lrat_entry1_lpid_latch_act
  wire :lrat_entry1_lpid_latch_delay_lclkr
  wire :lrat_entry1_lpid_latch_mpw1_b
  wire :lrat_entry1_lpid_latch_scin, width: 8
  wire :lrat_entry1_lpid_latch_scout, width: 8
  wire :lrat_entry1_size_latch_act
  wire :lrat_entry1_size_latch_delay_lclkr
  wire :lrat_entry1_size_latch_mpw1_b
  wire :lrat_entry1_size_latch_scin, width: 4
  wire :lrat_entry1_size_latch_scout, width: 4
  wire :lrat_entry1_cmpmask_latch_act
  wire :lrat_entry1_cmpmask_latch_delay_lclkr
  wire :lrat_entry1_cmpmask_latch_mpw1_b
  wire :lrat_entry1_cmpmask_latch_scin, width: 7
  wire :lrat_entry1_cmpmask_latch_scout, width: 7
  wire :lrat_entry1_xbitmask_latch_act
  wire :lrat_entry1_xbitmask_latch_delay_lclkr
  wire :lrat_entry1_xbitmask_latch_mpw1_b
  wire :lrat_entry1_xbitmask_latch_scin, width: 7
  wire :lrat_entry1_xbitmask_latch_scout, width: 7
  wire :lrat_entry2_valid_latch_act
  wire :lrat_entry2_valid_latch_delay_lclkr
  wire :lrat_entry2_valid_latch_mpw1_b
  wire :lrat_entry2_valid_latch_scin
  wire :lrat_entry2_valid_latch_scout
  wire :lrat_entry2_xbit_latch_act
  wire :lrat_entry2_xbit_latch_delay_lclkr
  wire :lrat_entry2_xbit_latch_mpw1_b
  wire :lrat_entry2_xbit_latch_scin
  wire :lrat_entry2_xbit_latch_scout
  wire :lrat_entry2_lpn_latch_act
  wire :lrat_entry2_lpn_latch_delay_lclkr
  wire :lrat_entry2_lpn_latch_mpw1_b
  wire :lrat_entry2_lpn_latch_scin, width: 22
  wire :lrat_entry2_lpn_latch_scout, width: 22
  wire :lrat_entry2_rpn_latch_act
  wire :lrat_entry2_rpn_latch_delay_lclkr
  wire :lrat_entry2_rpn_latch_mpw1_b
  wire :lrat_entry2_rpn_latch_scin, width: 22
  wire :lrat_entry2_rpn_latch_scout, width: 22
  wire :lrat_entry2_lpid_latch_act
  wire :lrat_entry2_lpid_latch_delay_lclkr
  wire :lrat_entry2_lpid_latch_mpw1_b
  wire :lrat_entry2_lpid_latch_scin, width: 8
  wire :lrat_entry2_lpid_latch_scout, width: 8
  wire :lrat_entry2_size_latch_act
  wire :lrat_entry2_size_latch_delay_lclkr
  wire :lrat_entry2_size_latch_mpw1_b
  wire :lrat_entry2_size_latch_scin, width: 4
  wire :lrat_entry2_size_latch_scout, width: 4
  wire :lrat_entry2_cmpmask_latch_act
  wire :lrat_entry2_cmpmask_latch_delay_lclkr
  wire :lrat_entry2_cmpmask_latch_mpw1_b
  wire :lrat_entry2_cmpmask_latch_scin, width: 7
  wire :lrat_entry2_cmpmask_latch_scout, width: 7
  wire :lrat_entry2_xbitmask_latch_act
  wire :lrat_entry2_xbitmask_latch_delay_lclkr
  wire :lrat_entry2_xbitmask_latch_mpw1_b
  wire :lrat_entry2_xbitmask_latch_scin, width: 7
  wire :lrat_entry2_xbitmask_latch_scout, width: 7
  wire :lrat_entry3_valid_latch_act
  wire :lrat_entry3_valid_latch_delay_lclkr
  wire :lrat_entry3_valid_latch_mpw1_b
  wire :lrat_entry3_valid_latch_scin
  wire :lrat_entry3_valid_latch_scout
  wire :lrat_entry3_xbit_latch_act
  wire :lrat_entry3_xbit_latch_delay_lclkr
  wire :lrat_entry3_xbit_latch_mpw1_b
  wire :lrat_entry3_xbit_latch_scin
  wire :lrat_entry3_xbit_latch_scout
  wire :lrat_entry3_lpn_latch_act
  wire :lrat_entry3_lpn_latch_delay_lclkr
  wire :lrat_entry3_lpn_latch_mpw1_b
  wire :lrat_entry3_lpn_latch_scin, width: 22
  wire :lrat_entry3_lpn_latch_scout, width: 22
  wire :lrat_entry3_rpn_latch_act
  wire :lrat_entry3_rpn_latch_delay_lclkr
  wire :lrat_entry3_rpn_latch_mpw1_b
  wire :lrat_entry3_rpn_latch_scin, width: 22
  wire :lrat_entry3_rpn_latch_scout, width: 22
  wire :lrat_entry3_lpid_latch_act
  wire :lrat_entry3_lpid_latch_delay_lclkr
  wire :lrat_entry3_lpid_latch_mpw1_b
  wire :lrat_entry3_lpid_latch_scin, width: 8
  wire :lrat_entry3_lpid_latch_scout, width: 8
  wire :lrat_entry3_size_latch_act
  wire :lrat_entry3_size_latch_delay_lclkr
  wire :lrat_entry3_size_latch_mpw1_b
  wire :lrat_entry3_size_latch_scin, width: 4
  wire :lrat_entry3_size_latch_scout, width: 4
  wire :lrat_entry3_cmpmask_latch_act
  wire :lrat_entry3_cmpmask_latch_delay_lclkr
  wire :lrat_entry3_cmpmask_latch_mpw1_b
  wire :lrat_entry3_cmpmask_latch_scin, width: 7
  wire :lrat_entry3_cmpmask_latch_scout, width: 7
  wire :lrat_entry3_xbitmask_latch_act
  wire :lrat_entry3_xbitmask_latch_delay_lclkr
  wire :lrat_entry3_xbitmask_latch_mpw1_b
  wire :lrat_entry3_xbitmask_latch_scin, width: 7
  wire :lrat_entry3_xbitmask_latch_scout, width: 7
  wire :lrat_entry4_valid_latch_act
  wire :lrat_entry4_valid_latch_delay_lclkr
  wire :lrat_entry4_valid_latch_mpw1_b
  wire :lrat_entry4_valid_latch_scin
  wire :lrat_entry4_valid_latch_scout
  wire :lrat_entry4_xbit_latch_act
  wire :lrat_entry4_xbit_latch_delay_lclkr
  wire :lrat_entry4_xbit_latch_mpw1_b
  wire :lrat_entry4_xbit_latch_scin
  wire :lrat_entry4_xbit_latch_scout
  wire :lrat_entry4_lpn_latch_act
  wire :lrat_entry4_lpn_latch_delay_lclkr
  wire :lrat_entry4_lpn_latch_mpw1_b
  wire :lrat_entry4_lpn_latch_scin, width: 22
  wire :lrat_entry4_lpn_latch_scout, width: 22
  wire :lrat_entry4_rpn_latch_act
  wire :lrat_entry4_rpn_latch_delay_lclkr
  wire :lrat_entry4_rpn_latch_mpw1_b
  wire :lrat_entry4_rpn_latch_scin, width: 22
  wire :lrat_entry4_rpn_latch_scout, width: 22
  wire :lrat_entry4_lpid_latch_act
  wire :lrat_entry4_lpid_latch_delay_lclkr
  wire :lrat_entry4_lpid_latch_mpw1_b
  wire :lrat_entry4_lpid_latch_scin, width: 8
  wire :lrat_entry4_lpid_latch_scout, width: 8
  wire :lrat_entry4_size_latch_act
  wire :lrat_entry4_size_latch_delay_lclkr
  wire :lrat_entry4_size_latch_mpw1_b
  wire :lrat_entry4_size_latch_scin, width: 4
  wire :lrat_entry4_size_latch_scout, width: 4
  wire :lrat_entry4_cmpmask_latch_act
  wire :lrat_entry4_cmpmask_latch_delay_lclkr
  wire :lrat_entry4_cmpmask_latch_mpw1_b
  wire :lrat_entry4_cmpmask_latch_scin, width: 7
  wire :lrat_entry4_cmpmask_latch_scout, width: 7
  wire :lrat_entry4_xbitmask_latch_act
  wire :lrat_entry4_xbitmask_latch_delay_lclkr
  wire :lrat_entry4_xbitmask_latch_mpw1_b
  wire :lrat_entry4_xbitmask_latch_scin, width: 7
  wire :lrat_entry4_xbitmask_latch_scout, width: 7
  wire :lrat_entry5_valid_latch_act
  wire :lrat_entry5_valid_latch_delay_lclkr
  wire :lrat_entry5_valid_latch_mpw1_b
  wire :lrat_entry5_valid_latch_scin
  wire :lrat_entry5_valid_latch_scout
  wire :lrat_entry5_xbit_latch_act
  wire :lrat_entry5_xbit_latch_delay_lclkr
  wire :lrat_entry5_xbit_latch_mpw1_b
  wire :lrat_entry5_xbit_latch_scin
  wire :lrat_entry5_xbit_latch_scout
  wire :lrat_entry5_lpn_latch_act
  wire :lrat_entry5_lpn_latch_delay_lclkr
  wire :lrat_entry5_lpn_latch_mpw1_b
  wire :lrat_entry5_lpn_latch_scin, width: 22
  wire :lrat_entry5_lpn_latch_scout, width: 22
  wire :lrat_entry5_rpn_latch_act
  wire :lrat_entry5_rpn_latch_delay_lclkr
  wire :lrat_entry5_rpn_latch_mpw1_b
  wire :lrat_entry5_rpn_latch_scin, width: 22
  wire :lrat_entry5_rpn_latch_scout, width: 22
  wire :lrat_entry5_lpid_latch_act
  wire :lrat_entry5_lpid_latch_delay_lclkr
  wire :lrat_entry5_lpid_latch_mpw1_b
  wire :lrat_entry5_lpid_latch_scin, width: 8
  wire :lrat_entry5_lpid_latch_scout, width: 8
  wire :lrat_entry5_size_latch_act
  wire :lrat_entry5_size_latch_delay_lclkr
  wire :lrat_entry5_size_latch_mpw1_b
  wire :lrat_entry5_size_latch_scin, width: 4
  wire :lrat_entry5_size_latch_scout, width: 4
  wire :lrat_entry5_cmpmask_latch_act
  wire :lrat_entry5_cmpmask_latch_delay_lclkr
  wire :lrat_entry5_cmpmask_latch_mpw1_b
  wire :lrat_entry5_cmpmask_latch_scin, width: 7
  wire :lrat_entry5_cmpmask_latch_scout, width: 7
  wire :lrat_entry5_xbitmask_latch_act
  wire :lrat_entry5_xbitmask_latch_delay_lclkr
  wire :lrat_entry5_xbitmask_latch_mpw1_b
  wire :lrat_entry5_xbitmask_latch_scin, width: 7
  wire :lrat_entry5_xbitmask_latch_scout, width: 7
  wire :lrat_entry6_valid_latch_act
  wire :lrat_entry6_valid_latch_delay_lclkr
  wire :lrat_entry6_valid_latch_mpw1_b
  wire :lrat_entry6_valid_latch_scin
  wire :lrat_entry6_valid_latch_scout
  wire :lrat_entry6_xbit_latch_act
  wire :lrat_entry6_xbit_latch_delay_lclkr
  wire :lrat_entry6_xbit_latch_mpw1_b
  wire :lrat_entry6_xbit_latch_scin
  wire :lrat_entry6_xbit_latch_scout
  wire :lrat_entry6_lpn_latch_act
  wire :lrat_entry6_lpn_latch_delay_lclkr
  wire :lrat_entry6_lpn_latch_mpw1_b
  wire :lrat_entry6_lpn_latch_scin, width: 22
  wire :lrat_entry6_lpn_latch_scout, width: 22
  wire :lrat_entry6_rpn_latch_act
  wire :lrat_entry6_rpn_latch_delay_lclkr
  wire :lrat_entry6_rpn_latch_mpw1_b
  wire :lrat_entry6_rpn_latch_scin, width: 22
  wire :lrat_entry6_rpn_latch_scout, width: 22
  wire :lrat_entry6_lpid_latch_act
  wire :lrat_entry6_lpid_latch_delay_lclkr
  wire :lrat_entry6_lpid_latch_mpw1_b
  wire :lrat_entry6_lpid_latch_scin, width: 8
  wire :lrat_entry6_lpid_latch_scout, width: 8
  wire :lrat_entry6_size_latch_act
  wire :lrat_entry6_size_latch_delay_lclkr
  wire :lrat_entry6_size_latch_mpw1_b
  wire :lrat_entry6_size_latch_scin, width: 4
  wire :lrat_entry6_size_latch_scout, width: 4
  wire :lrat_entry6_cmpmask_latch_act
  wire :lrat_entry6_cmpmask_latch_delay_lclkr
  wire :lrat_entry6_cmpmask_latch_mpw1_b
  wire :lrat_entry6_cmpmask_latch_scin, width: 7
  wire :lrat_entry6_cmpmask_latch_scout, width: 7
  wire :lrat_entry6_xbitmask_latch_act
  wire :lrat_entry6_xbitmask_latch_delay_lclkr
  wire :lrat_entry6_xbitmask_latch_mpw1_b
  wire :lrat_entry6_xbitmask_latch_scin, width: 7
  wire :lrat_entry6_xbitmask_latch_scout, width: 7
  wire :lrat_entry7_valid_latch_act
  wire :lrat_entry7_valid_latch_delay_lclkr
  wire :lrat_entry7_valid_latch_mpw1_b
  wire :lrat_entry7_valid_latch_scin
  wire :lrat_entry7_valid_latch_scout
  wire :lrat_entry7_xbit_latch_act
  wire :lrat_entry7_xbit_latch_delay_lclkr
  wire :lrat_entry7_xbit_latch_mpw1_b
  wire :lrat_entry7_xbit_latch_scin
  wire :lrat_entry7_xbit_latch_scout
  wire :lrat_entry7_lpn_latch_act
  wire :lrat_entry7_lpn_latch_delay_lclkr
  wire :lrat_entry7_lpn_latch_mpw1_b
  wire :lrat_entry7_lpn_latch_scin, width: 22
  wire :lrat_entry7_lpn_latch_scout, width: 22
  wire :lrat_entry7_rpn_latch_act
  wire :lrat_entry7_rpn_latch_delay_lclkr
  wire :lrat_entry7_rpn_latch_mpw1_b
  wire :lrat_entry7_rpn_latch_scin, width: 22
  wire :lrat_entry7_rpn_latch_scout, width: 22
  wire :lrat_entry7_lpid_latch_act
  wire :lrat_entry7_lpid_latch_delay_lclkr
  wire :lrat_entry7_lpid_latch_mpw1_b
  wire :lrat_entry7_lpid_latch_scin, width: 8
  wire :lrat_entry7_lpid_latch_scout, width: 8
  wire :lrat_entry7_size_latch_act
  wire :lrat_entry7_size_latch_delay_lclkr
  wire :lrat_entry7_size_latch_mpw1_b
  wire :lrat_entry7_size_latch_scin, width: 4
  wire :lrat_entry7_size_latch_scout, width: 4
  wire :lrat_entry7_cmpmask_latch_act
  wire :lrat_entry7_cmpmask_latch_delay_lclkr
  wire :lrat_entry7_cmpmask_latch_mpw1_b
  wire :lrat_entry7_cmpmask_latch_scin, width: 7
  wire :lrat_entry7_cmpmask_latch_scout, width: 7
  wire :lrat_entry7_xbitmask_latch_act
  wire :lrat_entry7_xbitmask_latch_delay_lclkr
  wire :lrat_entry7_xbitmask_latch_mpw1_b
  wire :lrat_entry7_xbitmask_latch_scin, width: 7
  wire :lrat_entry7_xbitmask_latch_scout, width: 7
  wire :lrat_datain_lpn_latch_act
  wire :lrat_datain_lpn_latch_delay_lclkr
  wire :lrat_datain_lpn_latch_mpw1_b
  wire :lrat_datain_lpn_latch_scin, width: 22
  wire :lrat_datain_lpn_latch_scout, width: 22
  wire :lrat_datain_rpn_latch_act
  wire :lrat_datain_rpn_latch_delay_lclkr
  wire :lrat_datain_rpn_latch_mpw1_b
  wire :lrat_datain_rpn_latch_scin, width: 22
  wire :lrat_datain_rpn_latch_scout, width: 22
  wire :lrat_datain_lpid_latch_act
  wire :lrat_datain_lpid_latch_delay_lclkr
  wire :lrat_datain_lpid_latch_mpw1_b
  wire :lrat_datain_lpid_latch_scin, width: 8
  wire :lrat_datain_lpid_latch_scout, width: 8
  wire :lrat_datain_size_latch_act
  wire :lrat_datain_size_latch_delay_lclkr
  wire :lrat_datain_size_latch_mpw1_b
  wire :lrat_datain_size_latch_scin, width: 4
  wire :lrat_datain_size_latch_scout, width: 4
  wire :lrat_datain_valid_latch_act
  wire :lrat_datain_valid_latch_delay_lclkr
  wire :lrat_datain_valid_latch_mpw1_b
  wire :lrat_datain_valid_latch_scin
  wire :lrat_datain_valid_latch_scout
  wire :lrat_datain_xbit_latch_act
  wire :lrat_datain_xbit_latch_delay_lclkr
  wire :lrat_datain_xbit_latch_mpw1_b
  wire :lrat_datain_xbit_latch_scin
  wire :lrat_datain_xbit_latch_scout
  wire :lrat_mas1_v_latch_act
  wire :lrat_mas1_v_latch_delay_lclkr
  wire :lrat_mas1_v_latch_mpw1_b
  wire :lrat_mas1_v_latch_scin
  wire :lrat_mas1_v_latch_scout
  wire :lrat_mmucr3_x_latch_act
  wire :lrat_mmucr3_x_latch_delay_lclkr
  wire :lrat_mmucr3_x_latch_mpw1_b
  wire :lrat_mmucr3_x_latch_scin
  wire :lrat_mmucr3_x_latch_scout
  wire :lrat_mas1_tsize_latch_act
  wire :lrat_mas1_tsize_latch_delay_lclkr
  wire :lrat_mas1_tsize_latch_mpw1_b
  wire :lrat_mas1_tsize_latch_scin, width: 4
  wire :lrat_mas1_tsize_latch_scout, width: 4
  wire :lrat_mas2_epn_latch_act
  wire :lrat_mas2_epn_latch_delay_lclkr
  wire :lrat_mas2_epn_latch_mpw1_b
  wire :lrat_mas2_epn_latch_scin, width: 30
  wire :lrat_mas2_epn_latch_scout, width: 30
  wire :lrat_mas3_rpnl_latch_act
  wire :lrat_mas3_rpnl_latch_delay_lclkr
  wire :lrat_mas3_rpnl_latch_mpw1_b
  wire :lrat_mas3_rpnl_latch_scin, width: 20
  wire :lrat_mas3_rpnl_latch_scout, width: 20
  wire :lrat_mas7_rpnu_latch_act
  wire :lrat_mas7_rpnu_latch_delay_lclkr
  wire :lrat_mas7_rpnu_latch_mpw1_b
  wire :lrat_mas7_rpnu_latch_scin, width: 10
  wire :lrat_mas7_rpnu_latch_scout, width: 10
  wire :lrat_mas8_tlpid_latch_act
  wire :lrat_mas8_tlpid_latch_delay_lclkr
  wire :lrat_mas8_tlpid_latch_mpw1_b
  wire :lrat_mas8_tlpid_latch_scin, width: 8
  wire :lrat_mas8_tlpid_latch_scout, width: 8
  wire :lrat_mas_thdid_latch_act
  wire :lrat_mas_thdid_latch_delay_lclkr
  wire :lrat_mas_thdid_latch_mpw1_b
  wire :lrat_mas_thdid_latch_scin, width: 2
  wire :lrat_mas_thdid_latch_scout, width: 2
  wire :lrat_mas_tlbre_latch_act
  wire :lrat_mas_tlbre_latch_delay_lclkr
  wire :lrat_mas_tlbre_latch_mpw1_b
  wire :lrat_mas_tlbre_latch_scin
  wire :lrat_mas_tlbre_latch_scout
  wire :lrat_mas_tlbsx_hit_latch_act
  wire :lrat_mas_tlbsx_hit_latch_delay_lclkr
  wire :lrat_mas_tlbsx_hit_latch_mpw1_b
  wire :lrat_mas_tlbsx_hit_latch_scin
  wire :lrat_mas_tlbsx_hit_latch_scout
  wire :lrat_mas_tlbsx_miss_latch_act
  wire :lrat_mas_tlbsx_miss_latch_delay_lclkr
  wire :lrat_mas_tlbsx_miss_latch_mpw1_b
  wire :lrat_mas_tlbsx_miss_latch_scin
  wire :lrat_mas_tlbsx_miss_latch_scout
  wire :perv_2to1_reg_din, width: 3
  wire :perv_2to1_reg_q, width: 3
  wire :perv_1to0_reg_din, width: 3
  wire :perv_1to0_reg_q, width: 3
  wire :tlb_addr_cap_d_0_0
  wire :tlb_addr_cap_d_1_1
  wire :lrat_tag3_hit_status_d_0_0
  wire :lrat_tag3_hit_status_d_1_1
  wire :lrat_tag3_hit_status_d_2_2
  wire :lrat_tag3_hit_status_d_3_3
  wire :lrat_tag3_rpn_d_7_0, width: 8
  wire :lrat_tag3_rpn_d_11_8, width: 4
  wire :lrat_tag3_rpn_d_15_12, width: 4
  wire :lrat_tag3_rpn_d_17_16, width: 2
  wire :lrat_tag3_rpn_d_19_18, width: 2
  wire :lrat_tag3_rpn_d_21_20, width: 2
  wire :lrat_tag3_rpn_d_25_22, width: 4
  wire :lrat_tag3_rpn_d_27_26, width: 2
  wire :lrat_tag3_rpn_d_29_28, width: 2
  wire :lrat_datain_rpn_d_11_0, width: 12
  wire :lrat_datain_rpn_d_21_12, width: 10
  wire :lrat_mas2_epn_d_7_0, width: 8
  wire :lrat_mas2_epn_d_29_8, width: 22
  wire :lrat_mas3_rpnl_d_7_0, width: 8
  wire :lrat_mas3_rpnl_d_19_8, width: 12
  wire :lrat_mas_act_d_0_0
  wire :lrat_mas_act_d_1_1
  wire :lrat_mas_act_d_2_2
  wire :lrat_datain_act_d_0_0
  wire :lrat_datain_act_d_1_1
  wire :lrat_entry0_cmpmask_d_0_0
  wire :lrat_entry0_cmpmask_d_1_1
  wire :lrat_entry0_cmpmask_d_2_2
  wire :lrat_entry0_cmpmask_d_3_3
  wire :lrat_entry0_cmpmask_d_4_4
  wire :lrat_entry0_cmpmask_d_5_5
  wire :lrat_entry0_cmpmask_d_6_6
  wire :lrat_entry0_xbitmask_d_0_0
  wire :lrat_entry0_xbitmask_d_1_1
  wire :lrat_entry0_xbitmask_d_2_2
  wire :lrat_entry0_xbitmask_d_3_3
  wire :lrat_entry0_xbitmask_d_4_4
  wire :lrat_entry0_xbitmask_d_5_5
  wire :lrat_entry0_xbitmask_d_6_6
  wire :lrat_entry1_cmpmask_d_0_0
  wire :lrat_entry1_cmpmask_d_1_1
  wire :lrat_entry1_cmpmask_d_2_2
  wire :lrat_entry1_cmpmask_d_3_3
  wire :lrat_entry1_cmpmask_d_4_4
  wire :lrat_entry1_cmpmask_d_5_5
  wire :lrat_entry1_cmpmask_d_6_6
  wire :lrat_entry1_xbitmask_d_0_0
  wire :lrat_entry1_xbitmask_d_1_1
  wire :lrat_entry1_xbitmask_d_2_2
  wire :lrat_entry1_xbitmask_d_3_3
  wire :lrat_entry1_xbitmask_d_4_4
  wire :lrat_entry1_xbitmask_d_5_5
  wire :lrat_entry1_xbitmask_d_6_6
  wire :lrat_entry2_cmpmask_d_0_0
  wire :lrat_entry2_cmpmask_d_1_1
  wire :lrat_entry2_cmpmask_d_2_2
  wire :lrat_entry2_cmpmask_d_3_3
  wire :lrat_entry2_cmpmask_d_4_4
  wire :lrat_entry2_cmpmask_d_5_5
  wire :lrat_entry2_cmpmask_d_6_6
  wire :lrat_entry2_xbitmask_d_0_0
  wire :lrat_entry2_xbitmask_d_1_1
  wire :lrat_entry2_xbitmask_d_2_2
  wire :lrat_entry2_xbitmask_d_3_3
  wire :lrat_entry2_xbitmask_d_4_4
  wire :lrat_entry2_xbitmask_d_5_5
  wire :lrat_entry2_xbitmask_d_6_6
  wire :lrat_entry3_cmpmask_d_0_0
  wire :lrat_entry3_cmpmask_d_1_1
  wire :lrat_entry3_cmpmask_d_2_2
  wire :lrat_entry3_cmpmask_d_3_3
  wire :lrat_entry3_cmpmask_d_4_4
  wire :lrat_entry3_cmpmask_d_5_5
  wire :lrat_entry3_cmpmask_d_6_6
  wire :lrat_entry3_xbitmask_d_0_0
  wire :lrat_entry3_xbitmask_d_1_1
  wire :lrat_entry3_xbitmask_d_2_2
  wire :lrat_entry3_xbitmask_d_3_3
  wire :lrat_entry3_xbitmask_d_4_4
  wire :lrat_entry3_xbitmask_d_5_5
  wire :lrat_entry3_xbitmask_d_6_6
  wire :lrat_entry4_cmpmask_d_0_0
  wire :lrat_entry4_cmpmask_d_1_1
  wire :lrat_entry4_cmpmask_d_2_2
  wire :lrat_entry4_cmpmask_d_3_3
  wire :lrat_entry4_cmpmask_d_4_4
  wire :lrat_entry4_cmpmask_d_5_5
  wire :lrat_entry4_cmpmask_d_6_6
  wire :lrat_entry4_xbitmask_d_0_0
  wire :lrat_entry4_xbitmask_d_1_1
  wire :lrat_entry4_xbitmask_d_2_2
  wire :lrat_entry4_xbitmask_d_3_3
  wire :lrat_entry4_xbitmask_d_4_4
  wire :lrat_entry4_xbitmask_d_5_5
  wire :lrat_entry4_xbitmask_d_6_6
  wire :lrat_entry5_cmpmask_d_0_0
  wire :lrat_entry5_cmpmask_d_1_1
  wire :lrat_entry5_cmpmask_d_2_2
  wire :lrat_entry5_cmpmask_d_3_3
  wire :lrat_entry5_cmpmask_d_4_4
  wire :lrat_entry5_cmpmask_d_5_5
  wire :lrat_entry5_cmpmask_d_6_6
  wire :lrat_entry5_xbitmask_d_0_0
  wire :lrat_entry5_xbitmask_d_1_1
  wire :lrat_entry5_xbitmask_d_2_2
  wire :lrat_entry5_xbitmask_d_3_3
  wire :lrat_entry5_xbitmask_d_4_4
  wire :lrat_entry5_xbitmask_d_5_5
  wire :lrat_entry5_xbitmask_d_6_6
  wire :lrat_entry6_cmpmask_d_0_0
  wire :lrat_entry6_cmpmask_d_1_1
  wire :lrat_entry6_cmpmask_d_2_2
  wire :lrat_entry6_cmpmask_d_3_3
  wire :lrat_entry6_cmpmask_d_4_4
  wire :lrat_entry6_cmpmask_d_5_5
  wire :lrat_entry6_cmpmask_d_6_6
  wire :lrat_entry6_xbitmask_d_0_0
  wire :lrat_entry6_xbitmask_d_1_1
  wire :lrat_entry6_xbitmask_d_2_2
  wire :lrat_entry6_xbitmask_d_3_3
  wire :lrat_entry6_xbitmask_d_4_4
  wire :lrat_entry6_xbitmask_d_5_5
  wire :lrat_entry6_xbitmask_d_6_6
  wire :lrat_entry7_cmpmask_d_0_0
  wire :lrat_entry7_cmpmask_d_1_1
  wire :lrat_entry7_cmpmask_d_2_2
  wire :lrat_entry7_cmpmask_d_3_3
  wire :lrat_entry7_cmpmask_d_4_4
  wire :lrat_entry7_cmpmask_d_5_5
  wire :lrat_entry7_cmpmask_d_6_6
  wire :lrat_entry7_xbitmask_d_0_0
  wire :lrat_entry7_xbitmask_d_1_1
  wire :lrat_entry7_xbitmask_d_2_2
  wire :lrat_entry7_xbitmask_d_3_3
  wire :lrat_entry7_xbitmask_d_4_4
  wire :lrat_entry7_xbitmask_d_5_5
  wire :lrat_entry7_xbitmask_d_6_6
  wire :lrat_mas2_epn_19_0, width: 20
  wire :lrat_mas2_epn_29_20, width: 10
  wire :unused_dc_0_0
  wire :unused_dc_1_1
  wire :unused_dc_2_2
  wire :unused_dc_3_3
  wire :unused_dc_4_4
  wire :unused_dc_5_5
  wire :unused_dc_6_6
  wire :unused_dc_12_12
  wire :unused_dc_13_13
  wire :unused_dc_threads_0_0
  wire :unused_dc_threads_1_1

  instance :matchline_comb0, MmqTlbLratMatchline
  port :vdd => [:matchline_comb0, :vdd]
  port :gnd => [:matchline_comb0, :gnd]
  port :matchline_comb0_addr_in => [:matchline_comb0, :addr_in]
  port :addr_enable => [:matchline_comb0, :addr_enable]
  port :lrat_entry0_size_q => [:matchline_comb0, :entry_size]
  port :lrat_entry0_cmpmask_q => [:matchline_comb0, :entry_cmpmask]
  port :lrat_entry0_xbit_q => [:matchline_comb0, :entry_xbit]
  port :lrat_entry0_xbitmask_q => [:matchline_comb0, :entry_xbitmask]
  port :lrat_entry0_lpn_q => [:matchline_comb0, :entry_lpn]
  port :lrat_entry0_lpid_q => [:matchline_comb0, :entry_lpid]
  port :lrat_tag1_lpid_q => [:matchline_comb0, :comp_lpid]
  port :lpid_enable => [:matchline_comb0, :lpid_enable]
  port :lrat_entry0_valid_q => [:matchline_comb0, :entry_v]
  port [:matchline_comb0, :match] => :matchline_comb0_match
  port [:matchline_comb0, :dbg_addr_match] => :lrat_entry0_addr_match
  port [:matchline_comb0, :dbg_lpid_match] => :lrat_entry0_lpid_match

  instance :matchline_comb1, MmqTlbLratMatchline
  port :vdd => [:matchline_comb1, :vdd]
  port :gnd => [:matchline_comb1, :gnd]
  port :matchline_comb1_addr_in => [:matchline_comb1, :addr_in]
  port :addr_enable => [:matchline_comb1, :addr_enable]
  port :lrat_entry1_size_q => [:matchline_comb1, :entry_size]
  port :lrat_entry1_cmpmask_q => [:matchline_comb1, :entry_cmpmask]
  port :lrat_entry1_xbit_q => [:matchline_comb1, :entry_xbit]
  port :lrat_entry1_xbitmask_q => [:matchline_comb1, :entry_xbitmask]
  port :lrat_entry1_lpn_q => [:matchline_comb1, :entry_lpn]
  port :lrat_entry1_lpid_q => [:matchline_comb1, :entry_lpid]
  port :lrat_tag1_lpid_q => [:matchline_comb1, :comp_lpid]
  port :lpid_enable => [:matchline_comb1, :lpid_enable]
  port :lrat_entry1_valid_q => [:matchline_comb1, :entry_v]
  port [:matchline_comb1, :match] => :matchline_comb1_match
  port [:matchline_comb1, :dbg_addr_match] => :lrat_entry1_addr_match
  port [:matchline_comb1, :dbg_lpid_match] => :lrat_entry1_lpid_match

  instance :matchline_comb2, MmqTlbLratMatchline
  port :vdd => [:matchline_comb2, :vdd]
  port :gnd => [:matchline_comb2, :gnd]
  port :matchline_comb2_addr_in => [:matchline_comb2, :addr_in]
  port :addr_enable => [:matchline_comb2, :addr_enable]
  port :lrat_entry2_size_q => [:matchline_comb2, :entry_size]
  port :lrat_entry2_cmpmask_q => [:matchline_comb2, :entry_cmpmask]
  port :lrat_entry2_xbit_q => [:matchline_comb2, :entry_xbit]
  port :lrat_entry2_xbitmask_q => [:matchline_comb2, :entry_xbitmask]
  port :lrat_entry2_lpn_q => [:matchline_comb2, :entry_lpn]
  port :lrat_entry2_lpid_q => [:matchline_comb2, :entry_lpid]
  port :lrat_tag1_lpid_q => [:matchline_comb2, :comp_lpid]
  port :lpid_enable => [:matchline_comb2, :lpid_enable]
  port :lrat_entry2_valid_q => [:matchline_comb2, :entry_v]
  port [:matchline_comb2, :match] => :matchline_comb2_match
  port [:matchline_comb2, :dbg_addr_match] => :lrat_entry2_addr_match
  port [:matchline_comb2, :dbg_lpid_match] => :lrat_entry2_lpid_match

  instance :matchline_comb3, MmqTlbLratMatchline
  port :vdd => [:matchline_comb3, :vdd]
  port :gnd => [:matchline_comb3, :gnd]
  port :matchline_comb3_addr_in => [:matchline_comb3, :addr_in]
  port :addr_enable => [:matchline_comb3, :addr_enable]
  port :lrat_entry3_size_q => [:matchline_comb3, :entry_size]
  port :lrat_entry3_cmpmask_q => [:matchline_comb3, :entry_cmpmask]
  port :lrat_entry3_xbit_q => [:matchline_comb3, :entry_xbit]
  port :lrat_entry3_xbitmask_q => [:matchline_comb3, :entry_xbitmask]
  port :lrat_entry3_lpn_q => [:matchline_comb3, :entry_lpn]
  port :lrat_entry3_lpid_q => [:matchline_comb3, :entry_lpid]
  port :lrat_tag1_lpid_q => [:matchline_comb3, :comp_lpid]
  port :lpid_enable => [:matchline_comb3, :lpid_enable]
  port :lrat_entry3_valid_q => [:matchline_comb3, :entry_v]
  port [:matchline_comb3, :match] => :matchline_comb3_match
  port [:matchline_comb3, :dbg_addr_match] => :lrat_entry3_addr_match
  port [:matchline_comb3, :dbg_lpid_match] => :lrat_entry3_lpid_match

  instance :matchline_comb4, MmqTlbLratMatchline
  port :vdd => [:matchline_comb4, :vdd]
  port :gnd => [:matchline_comb4, :gnd]
  port :matchline_comb4_addr_in => [:matchline_comb4, :addr_in]
  port :addr_enable => [:matchline_comb4, :addr_enable]
  port :lrat_entry4_size_q => [:matchline_comb4, :entry_size]
  port :lrat_entry4_cmpmask_q => [:matchline_comb4, :entry_cmpmask]
  port :lrat_entry4_xbit_q => [:matchline_comb4, :entry_xbit]
  port :lrat_entry4_xbitmask_q => [:matchline_comb4, :entry_xbitmask]
  port :lrat_entry4_lpn_q => [:matchline_comb4, :entry_lpn]
  port :lrat_entry4_lpid_q => [:matchline_comb4, :entry_lpid]
  port :lrat_tag1_lpid_q => [:matchline_comb4, :comp_lpid]
  port :lpid_enable => [:matchline_comb4, :lpid_enable]
  port :lrat_entry4_valid_q => [:matchline_comb4, :entry_v]
  port [:matchline_comb4, :match] => :matchline_comb4_match
  port [:matchline_comb4, :dbg_addr_match] => :lrat_entry4_addr_match
  port [:matchline_comb4, :dbg_lpid_match] => :lrat_entry4_lpid_match

  instance :matchline_comb5, MmqTlbLratMatchline
  port :vdd => [:matchline_comb5, :vdd]
  port :gnd => [:matchline_comb5, :gnd]
  port :matchline_comb5_addr_in => [:matchline_comb5, :addr_in]
  port :addr_enable => [:matchline_comb5, :addr_enable]
  port :lrat_entry5_size_q => [:matchline_comb5, :entry_size]
  port :lrat_entry5_cmpmask_q => [:matchline_comb5, :entry_cmpmask]
  port :lrat_entry5_xbit_q => [:matchline_comb5, :entry_xbit]
  port :lrat_entry5_xbitmask_q => [:matchline_comb5, :entry_xbitmask]
  port :lrat_entry5_lpn_q => [:matchline_comb5, :entry_lpn]
  port :lrat_entry5_lpid_q => [:matchline_comb5, :entry_lpid]
  port :lrat_tag1_lpid_q => [:matchline_comb5, :comp_lpid]
  port :lpid_enable => [:matchline_comb5, :lpid_enable]
  port :lrat_entry5_valid_q => [:matchline_comb5, :entry_v]
  port [:matchline_comb5, :match] => :matchline_comb5_match
  port [:matchline_comb5, :dbg_addr_match] => :lrat_entry5_addr_match
  port [:matchline_comb5, :dbg_lpid_match] => :lrat_entry5_lpid_match

  instance :matchline_comb6, MmqTlbLratMatchline
  port :vdd => [:matchline_comb6, :vdd]
  port :gnd => [:matchline_comb6, :gnd]
  port :matchline_comb6_addr_in => [:matchline_comb6, :addr_in]
  port :addr_enable => [:matchline_comb6, :addr_enable]
  port :lrat_entry6_size_q => [:matchline_comb6, :entry_size]
  port :lrat_entry6_cmpmask_q => [:matchline_comb6, :entry_cmpmask]
  port :lrat_entry6_xbit_q => [:matchline_comb6, :entry_xbit]
  port :lrat_entry6_xbitmask_q => [:matchline_comb6, :entry_xbitmask]
  port :lrat_entry6_lpn_q => [:matchline_comb6, :entry_lpn]
  port :lrat_entry6_lpid_q => [:matchline_comb6, :entry_lpid]
  port :lrat_tag1_lpid_q => [:matchline_comb6, :comp_lpid]
  port :lpid_enable => [:matchline_comb6, :lpid_enable]
  port :lrat_entry6_valid_q => [:matchline_comb6, :entry_v]
  port [:matchline_comb6, :match] => :matchline_comb6_match
  port [:matchline_comb6, :dbg_addr_match] => :lrat_entry6_addr_match
  port [:matchline_comb6, :dbg_lpid_match] => :lrat_entry6_lpid_match

  instance :matchline_comb7, MmqTlbLratMatchline
  port :vdd => [:matchline_comb7, :vdd]
  port :gnd => [:matchline_comb7, :gnd]
  port :matchline_comb7_addr_in => [:matchline_comb7, :addr_in]
  port :addr_enable => [:matchline_comb7, :addr_enable]
  port :lrat_entry7_size_q => [:matchline_comb7, :entry_size]
  port :lrat_entry7_cmpmask_q => [:matchline_comb7, :entry_cmpmask]
  port :lrat_entry7_xbit_q => [:matchline_comb7, :entry_xbit]
  port :lrat_entry7_xbitmask_q => [:matchline_comb7, :entry_xbitmask]
  port :lrat_entry7_lpn_q => [:matchline_comb7, :entry_lpn]
  port :lrat_entry7_lpid_q => [:matchline_comb7, :entry_lpid]
  port :lrat_tag1_lpid_q => [:matchline_comb7, :comp_lpid]
  port :lpid_enable => [:matchline_comb7, :lpid_enable]
  port :lrat_entry7_valid_q => [:matchline_comb7, :entry_v]
  port [:matchline_comb7, :match] => :matchline_comb7_match
  port [:matchline_comb7, :dbg_addr_match] => :lrat_entry7_addr_match
  port [:matchline_comb7, :dbg_lpid_match] => :lrat_entry7_lpid_match

  instance :ex4_valid_latch, TriRlmregP13
  port :vdd => [:ex4_valid_latch, :vd]
  port :gnd => [:ex4_valid_latch, :gd]
  port :clk => [:ex4_valid_latch, :clk]
  port :rst => [:ex4_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex4_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex4_valid_latch, :sg]
  port :ex4_valid_latch_delay_lclkr => [:ex4_valid_latch, :delay_lclkr]
  port :ex4_valid_latch_mpw1_b => [:ex4_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_valid_latch, :mpw2_b]
  port :ex4_valid_latch_scin => [:ex4_valid_latch, :scin]
  port :ex4_valid_d => [:ex4_valid_latch, :din]
  port [:ex4_valid_latch, :scout] => :ex4_valid_latch_scout
  port [:ex4_valid_latch, :dout] => :ex4_valid_q

  instance :ex4_ttype_latch, TriRlmregP19
  port :vdd => [:ex4_ttype_latch, :vd]
  port :gnd => [:ex4_ttype_latch, :gd]
  port :clk => [:ex4_ttype_latch, :clk]
  port :rst => [:ex4_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex4_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex4_ttype_latch, :sg]
  port :ex4_ttype_latch_delay_lclkr => [:ex4_ttype_latch, :delay_lclkr]
  port :ex4_ttype_latch_mpw1_b => [:ex4_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_ttype_latch, :mpw2_b]
  port :ex4_ttype_latch_scin => [:ex4_ttype_latch, :scin]
  port :ex4_ttype_d => [:ex4_ttype_latch, :din]
  port [:ex4_ttype_latch, :scout] => :ex4_ttype_latch_scout
  port [:ex4_ttype_latch, :dout] => :ex4_ttype_q

  instance :ex4_hv_state_latch, TriRlmlatchP
  port :vdd => [:ex4_hv_state_latch, :vd]
  port :gnd => [:ex4_hv_state_latch, :gd]
  port :clk => [:ex4_hv_state_latch, :clk]
  port :rst => [:ex4_hv_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex4_hv_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex4_hv_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex4_hv_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex4_hv_state_latch, :d_mode]
  port :pc_sg_0 => [:ex4_hv_state_latch, :sg]
  port :ex4_hv_state_latch_delay_lclkr => [:ex4_hv_state_latch, :delay_lclkr]
  port :ex4_hv_state_latch_mpw1_b => [:ex4_hv_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex4_hv_state_latch, :mpw2_b]
  port :ex4_hv_state_latch_scin => [:ex4_hv_state_latch, :scin]
  port :ex4_hv_state_d => [:ex4_hv_state_latch, :din]
  port [:ex4_hv_state_latch, :scout] => :ex4_hv_state_latch_scout
  port [:ex4_hv_state_latch, :dout] => :ex4_hv_state_q

  instance :ex5_valid_latch, TriRlmregP13
  port :vdd => [:ex5_valid_latch, :vd]
  port :gnd => [:ex5_valid_latch, :gd]
  port :clk => [:ex5_valid_latch, :clk]
  port :rst => [:ex5_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex5_valid_latch, :sg]
  port :ex5_valid_latch_delay_lclkr => [:ex5_valid_latch, :delay_lclkr]
  port :ex5_valid_latch_mpw1_b => [:ex5_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_valid_latch, :mpw2_b]
  port :ex5_valid_latch_scin => [:ex5_valid_latch, :scin]
  port :ex5_valid_d => [:ex5_valid_latch, :din]
  port [:ex5_valid_latch, :scout] => :ex5_valid_latch_scout
  port [:ex5_valid_latch, :dout] => :ex5_valid_q

  instance :ex5_ttype_latch, TriRlmregP19
  port :vdd => [:ex5_ttype_latch, :vd]
  port :gnd => [:ex5_ttype_latch, :gd]
  port :clk => [:ex5_ttype_latch, :clk]
  port :rst => [:ex5_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex5_ttype_latch, :sg]
  port :ex5_ttype_latch_delay_lclkr => [:ex5_ttype_latch, :delay_lclkr]
  port :ex5_ttype_latch_mpw1_b => [:ex5_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_ttype_latch, :mpw2_b]
  port :ex5_ttype_latch_scin => [:ex5_ttype_latch, :scin]
  port :ex5_ttype_d => [:ex5_ttype_latch, :din]
  port [:ex5_ttype_latch, :scout] => :ex5_ttype_latch_scout
  port [:ex5_ttype_latch, :dout] => :ex5_ttype_q

  instance :ex5_hv_state_latch, TriRlmlatchP
  port :vdd => [:ex5_hv_state_latch, :vd]
  port :gnd => [:ex5_hv_state_latch, :gd]
  port :clk => [:ex5_hv_state_latch, :clk]
  port :rst => [:ex5_hv_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_hv_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_hv_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_hv_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_hv_state_latch, :d_mode]
  port :pc_sg_0 => [:ex5_hv_state_latch, :sg]
  port :ex5_hv_state_latch_delay_lclkr => [:ex5_hv_state_latch, :delay_lclkr]
  port :ex5_hv_state_latch_mpw1_b => [:ex5_hv_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_hv_state_latch, :mpw2_b]
  port :ex5_hv_state_latch_scin => [:ex5_hv_state_latch, :scin]
  port :ex5_hv_state_d => [:ex5_hv_state_latch, :din]
  port [:ex5_hv_state_latch, :scout] => :ex5_hv_state_latch_scout
  port [:ex5_hv_state_latch, :dout] => :ex5_hv_state_q

  instance :ex6_valid_latch, TriRlmregP13
  port :vdd => [:ex6_valid_latch, :vd]
  port :gnd => [:ex6_valid_latch, :gd]
  port :clk => [:ex6_valid_latch, :clk]
  port :rst => [:ex6_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_valid_latch, :d_mode]
  port :pc_sg_0 => [:ex6_valid_latch, :sg]
  port :ex6_valid_latch_delay_lclkr => [:ex6_valid_latch, :delay_lclkr]
  port :ex6_valid_latch_mpw1_b => [:ex6_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_valid_latch, :mpw2_b]
  port :ex6_valid_latch_scin => [:ex6_valid_latch, :scin]
  port :ex6_valid_d => [:ex6_valid_latch, :din]
  port [:ex6_valid_latch, :scout] => :ex6_valid_latch_scout
  port [:ex6_valid_latch, :dout] => :ex6_valid_q

  instance :ex6_ttype_latch, TriRlmregP19
  port :vdd => [:ex6_ttype_latch, :vd]
  port :gnd => [:ex6_ttype_latch, :gd]
  port :clk => [:ex6_ttype_latch, :clk]
  port :rst => [:ex6_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_ttype_latch, :d_mode]
  port :pc_sg_0 => [:ex6_ttype_latch, :sg]
  port :ex6_ttype_latch_delay_lclkr => [:ex6_ttype_latch, :delay_lclkr]
  port :ex6_ttype_latch_mpw1_b => [:ex6_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_ttype_latch, :mpw2_b]
  port :ex6_ttype_latch_scin => [:ex6_ttype_latch, :scin]
  port :ex6_ttype_d => [:ex6_ttype_latch, :din]
  port [:ex6_ttype_latch, :scout] => :ex6_ttype_latch_scout
  port [:ex6_ttype_latch, :dout] => :ex6_ttype_q

  instance :ex6_hv_state_latch, TriRlmlatchP
  port :vdd => [:ex6_hv_state_latch, :vd]
  port :gnd => [:ex6_hv_state_latch, :gd]
  port :clk => [:ex6_hv_state_latch, :clk]
  port :rst => [:ex6_hv_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_hv_state_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_hv_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_hv_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_hv_state_latch, :d_mode]
  port :pc_sg_0 => [:ex6_hv_state_latch, :sg]
  port :ex6_hv_state_latch_delay_lclkr => [:ex6_hv_state_latch, :delay_lclkr]
  port :ex6_hv_state_latch_mpw1_b => [:ex6_hv_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_hv_state_latch, :mpw2_b]
  port :ex6_hv_state_latch_scin => [:ex6_hv_state_latch, :scin]
  port :ex6_hv_state_d => [:ex6_hv_state_latch, :din]
  port [:ex6_hv_state_latch, :scout] => :ex6_hv_state_latch_scout
  port [:ex6_hv_state_latch, :dout] => :ex6_hv_state_q

  instance :ex5_esel_latch, TriRlmregP22
  port :vdd => [:ex5_esel_latch, :vd]
  port :gnd => [:ex5_esel_latch, :gd]
  port :clk => [:ex5_esel_latch, :clk]
  port :rst => [:ex5_esel_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_esel_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_esel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_esel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_esel_latch, :d_mode]
  port :pc_sg_0 => [:ex5_esel_latch, :sg]
  port :ex5_esel_latch_delay_lclkr => [:ex5_esel_latch, :delay_lclkr]
  port :ex5_esel_latch_mpw1_b => [:ex5_esel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_esel_latch, :mpw2_b]
  port :ex5_esel_latch_scin => [:ex5_esel_latch, :scin]
  port :ex5_esel_d => [:ex5_esel_latch, :din]
  port [:ex5_esel_latch, :scout] => :ex5_esel_latch_scout
  port [:ex5_esel_latch, :dout] => :ex5_esel_q

  instance :ex5_atsel_latch, TriRlmlatchP
  port :vdd => [:ex5_atsel_latch, :vd]
  port :gnd => [:ex5_atsel_latch, :gd]
  port :clk => [:ex5_atsel_latch, :clk]
  port :rst => [:ex5_atsel_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_atsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_atsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_atsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_atsel_latch, :d_mode]
  port :pc_sg_0 => [:ex5_atsel_latch, :sg]
  port :ex5_atsel_latch_delay_lclkr => [:ex5_atsel_latch, :delay_lclkr]
  port :ex5_atsel_latch_mpw1_b => [:ex5_atsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_atsel_latch, :mpw2_b]
  port :ex5_atsel_latch_scin => [:ex5_atsel_latch, :scin]
  port :ex5_atsel_d => [:ex5_atsel_latch, :din]
  port [:ex5_atsel_latch, :scout] => :ex5_atsel_latch_scout
  port [:ex5_atsel_latch, :dout] => :ex5_atsel_q

  instance :ex5_hes_latch, TriRlmlatchP
  port :vdd => [:ex5_hes_latch, :vd]
  port :gnd => [:ex5_hes_latch, :gd]
  port :clk => [:ex5_hes_latch, :clk]
  port :rst => [:ex5_hes_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_hes_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_hes_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_hes_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_hes_latch, :d_mode]
  port :pc_sg_0 => [:ex5_hes_latch, :sg]
  port :ex5_hes_latch_delay_lclkr => [:ex5_hes_latch, :delay_lclkr]
  port :ex5_hes_latch_mpw1_b => [:ex5_hes_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_hes_latch, :mpw2_b]
  port :ex5_hes_latch_scin => [:ex5_hes_latch, :scin]
  port :ex5_hes_d => [:ex5_hes_latch, :din]
  port [:ex5_hes_latch, :scout] => :ex5_hes_latch_scout
  port [:ex5_hes_latch, :dout] => :ex5_hes_q

  instance :ex5_wq_latch, TriRlmregP13
  port :vdd => [:ex5_wq_latch, :vd]
  port :gnd => [:ex5_wq_latch, :gd]
  port :clk => [:ex5_wq_latch, :clk]
  port :rst => [:ex5_wq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex5_wq_latch, :act]
  port :pc_func_slp_sl_force => [:ex5_wq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex5_wq_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex5_wq_latch, :d_mode]
  port :pc_sg_0 => [:ex5_wq_latch, :sg]
  port :ex5_wq_latch_delay_lclkr => [:ex5_wq_latch, :delay_lclkr]
  port :ex5_wq_latch_mpw1_b => [:ex5_wq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex5_wq_latch, :mpw2_b]
  port :ex5_wq_latch_scin => [:ex5_wq_latch, :scin]
  port :ex5_wq_d => [:ex5_wq_latch, :din]
  port [:ex5_wq_latch, :scout] => :ex5_wq_latch_scout
  port [:ex5_wq_latch, :dout] => :ex5_wq_q

  instance :ex6_esel_latch, TriRlmregP22
  port :vdd => [:ex6_esel_latch, :vd]
  port :gnd => [:ex6_esel_latch, :gd]
  port :clk => [:ex6_esel_latch, :clk]
  port :rst => [:ex6_esel_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_esel_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_esel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_esel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_esel_latch, :d_mode]
  port :pc_sg_0 => [:ex6_esel_latch, :sg]
  port :ex6_esel_latch_delay_lclkr => [:ex6_esel_latch, :delay_lclkr]
  port :ex6_esel_latch_mpw1_b => [:ex6_esel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_esel_latch, :mpw2_b]
  port :ex6_esel_latch_scin => [:ex6_esel_latch, :scin]
  port :ex6_esel_d => [:ex6_esel_latch, :din]
  port [:ex6_esel_latch, :scout] => :ex6_esel_latch_scout
  port [:ex6_esel_latch, :dout] => :ex6_esel_q

  instance :ex6_atsel_latch, TriRlmlatchP
  port :vdd => [:ex6_atsel_latch, :vd]
  port :gnd => [:ex6_atsel_latch, :gd]
  port :clk => [:ex6_atsel_latch, :clk]
  port :rst => [:ex6_atsel_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_atsel_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_atsel_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_atsel_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_atsel_latch, :d_mode]
  port :pc_sg_0 => [:ex6_atsel_latch, :sg]
  port :ex6_atsel_latch_delay_lclkr => [:ex6_atsel_latch, :delay_lclkr]
  port :ex6_atsel_latch_mpw1_b => [:ex6_atsel_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_atsel_latch, :mpw2_b]
  port :ex6_atsel_latch_scin => [:ex6_atsel_latch, :scin]
  port :ex6_atsel_d => [:ex6_atsel_latch, :din]
  port [:ex6_atsel_latch, :scout] => :ex6_atsel_latch_scout
  port [:ex6_atsel_latch, :dout] => :ex6_atsel_q

  instance :ex6_hes_latch, TriRlmlatchP
  port :vdd => [:ex6_hes_latch, :vd]
  port :gnd => [:ex6_hes_latch, :gd]
  port :clk => [:ex6_hes_latch, :clk]
  port :rst => [:ex6_hes_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_hes_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_hes_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_hes_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_hes_latch, :d_mode]
  port :pc_sg_0 => [:ex6_hes_latch, :sg]
  port :ex6_hes_latch_delay_lclkr => [:ex6_hes_latch, :delay_lclkr]
  port :ex6_hes_latch_mpw1_b => [:ex6_hes_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_hes_latch, :mpw2_b]
  port :ex6_hes_latch_scin => [:ex6_hes_latch, :scin]
  port :ex6_hes_d => [:ex6_hes_latch, :din]
  port [:ex6_hes_latch, :scout] => :ex6_hes_latch_scout
  port [:ex6_hes_latch, :dout] => :ex6_hes_q

  instance :ex6_wq_latch, TriRlmregP13
  port :vdd => [:ex6_wq_latch, :vd]
  port :gnd => [:ex6_wq_latch, :gd]
  port :clk => [:ex6_wq_latch, :clk]
  port :rst => [:ex6_wq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ex6_wq_latch, :act]
  port :pc_func_slp_sl_force => [:ex6_wq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ex6_wq_latch, :thold_b]
  port :lcb_d_mode_dc => [:ex6_wq_latch, :d_mode]
  port :pc_sg_0 => [:ex6_wq_latch, :sg]
  port :ex6_wq_latch_delay_lclkr => [:ex6_wq_latch, :delay_lclkr]
  port :ex6_wq_latch_mpw1_b => [:ex6_wq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ex6_wq_latch, :mpw2_b]
  port :ex6_wq_latch_scin => [:ex6_wq_latch, :scin]
  port :ex6_wq_d => [:ex6_wq_latch, :din]
  port [:ex6_wq_latch, :scout] => :ex6_wq_latch_scout
  port [:ex6_wq_latch, :dout] => :ex6_wq_q

  instance :lrat_tag1_lpn_latch, TriRlmregP69
  port :vdd => [:lrat_tag1_lpn_latch, :vd]
  port :gnd => [:lrat_tag1_lpn_latch, :gd]
  port :clk => [:lrat_tag1_lpn_latch, :clk]
  port :rst => [:lrat_tag1_lpn_latch, :rst]
  port :lrat_tag1_lpn_latch_act => [:lrat_tag1_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag1_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag1_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag1_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag1_lpn_latch, :sg]
  port :lrat_tag1_lpn_latch_delay_lclkr => [:lrat_tag1_lpn_latch, :delay_lclkr]
  port :lrat_tag1_lpn_latch_mpw1_b => [:lrat_tag1_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag1_lpn_latch, :mpw2_b]
  port :lrat_tag1_lpn_latch_scin => [:lrat_tag1_lpn_latch, :scin]
  port :lrat_tag1_lpn_d => [:lrat_tag1_lpn_latch, :din]
  port [:lrat_tag1_lpn_latch, :scout] => :lrat_tag1_lpn_latch_scout
  port [:lrat_tag1_lpn_latch, :dout] => :lrat_tag1_lpn_latch_dout

  instance :lrat_tag2_lpn_latch, TriRlmregP69
  port :vdd => [:lrat_tag2_lpn_latch, :vd]
  port :gnd => [:lrat_tag2_lpn_latch, :gd]
  port :clk => [:lrat_tag2_lpn_latch, :clk]
  port :rst => [:lrat_tag2_lpn_latch, :rst]
  port :lrat_tag2_lpn_latch_act => [:lrat_tag2_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag2_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag2_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag2_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag2_lpn_latch, :sg]
  port :lrat_tag2_lpn_latch_delay_lclkr => [:lrat_tag2_lpn_latch, :delay_lclkr]
  port :lrat_tag2_lpn_latch_mpw1_b => [:lrat_tag2_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag2_lpn_latch, :mpw2_b]
  port :lrat_tag2_lpn_latch_scin => [:lrat_tag2_lpn_latch, :scin]
  port :lrat_tag2_lpn_d => [:lrat_tag2_lpn_latch, :din]
  port [:lrat_tag2_lpn_latch, :scout] => :lrat_tag2_lpn_latch_scout
  port [:lrat_tag2_lpn_latch, :dout] => :lrat_tag2_lpn_latch_dout

  instance :lrat_tag3_lpn_latch, TriRlmregP69
  port :vdd => [:lrat_tag3_lpn_latch, :vd]
  port :gnd => [:lrat_tag3_lpn_latch, :gd]
  port :clk => [:lrat_tag3_lpn_latch, :clk]
  port :rst => [:lrat_tag3_lpn_latch, :rst]
  port :lrat_tag3_lpn_latch_act => [:lrat_tag3_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag3_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag3_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag3_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag3_lpn_latch, :sg]
  port :lrat_tag3_lpn_latch_delay_lclkr => [:lrat_tag3_lpn_latch, :delay_lclkr]
  port :lrat_tag3_lpn_latch_mpw1_b => [:lrat_tag3_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag3_lpn_latch, :mpw2_b]
  port :lrat_tag3_lpn_latch_scin => [:lrat_tag3_lpn_latch, :scin]
  port :lrat_tag3_lpn_d => [:lrat_tag3_lpn_latch, :din]
  port [:lrat_tag3_lpn_latch, :scout] => :lrat_tag3_lpn_latch_scout
  port [:lrat_tag3_lpn_latch, :dout] => :lrat_tag3_lpn_latch_dout

  instance :lrat_tag4_lpn_latch, TriRlmregP69
  port :vdd => [:lrat_tag4_lpn_latch, :vd]
  port :gnd => [:lrat_tag4_lpn_latch, :gd]
  port :clk => [:lrat_tag4_lpn_latch, :clk]
  port :rst => [:lrat_tag4_lpn_latch, :rst]
  port :lrat_tag4_lpn_latch_act => [:lrat_tag4_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag4_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag4_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag4_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag4_lpn_latch, :sg]
  port :lrat_tag4_lpn_latch_delay_lclkr => [:lrat_tag4_lpn_latch, :delay_lclkr]
  port :lrat_tag4_lpn_latch_mpw1_b => [:lrat_tag4_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag4_lpn_latch, :mpw2_b]
  port :lrat_tag4_lpn_latch_scin => [:lrat_tag4_lpn_latch, :scin]
  port :lrat_tag4_lpn_d => [:lrat_tag4_lpn_latch, :din]
  port [:lrat_tag4_lpn_latch, :scout] => :lrat_tag4_lpn_latch_scout
  port [:lrat_tag4_lpn_latch, :dout] => :lrat_tag4_lpn_latch_dout

  instance :lrat_tag3_rpn_latch, TriRlmregP69
  port :vdd => [:lrat_tag3_rpn_latch, :vd]
  port :gnd => [:lrat_tag3_rpn_latch, :gd]
  port :clk => [:lrat_tag3_rpn_latch, :clk]
  port :rst => [:lrat_tag3_rpn_latch, :rst]
  port :lrat_tag3_rpn_latch_act => [:lrat_tag3_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag3_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag3_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag3_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag3_rpn_latch, :sg]
  port :lrat_tag3_rpn_latch_delay_lclkr => [:lrat_tag3_rpn_latch, :delay_lclkr]
  port :lrat_tag3_rpn_latch_mpw1_b => [:lrat_tag3_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag3_rpn_latch, :mpw2_b]
  port :lrat_tag3_rpn_latch_scin => [:lrat_tag3_rpn_latch, :scin]
  port :lrat_tag3_rpn_d => [:lrat_tag3_rpn_latch, :din]
  port [:lrat_tag3_rpn_latch, :scout] => :lrat_tag3_rpn_latch_scout
  port [:lrat_tag3_rpn_latch, :dout] => :lrat_tag3_rpn_latch_dout

  instance :lrat_tag4_rpn_latch, TriRlmregP69
  port :vdd => [:lrat_tag4_rpn_latch, :vd]
  port :gnd => [:lrat_tag4_rpn_latch, :gd]
  port :clk => [:lrat_tag4_rpn_latch, :clk]
  port :rst => [:lrat_tag4_rpn_latch, :rst]
  port :lrat_tag4_rpn_latch_act => [:lrat_tag4_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag4_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag4_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag4_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag4_rpn_latch, :sg]
  port :lrat_tag4_rpn_latch_delay_lclkr => [:lrat_tag4_rpn_latch, :delay_lclkr]
  port :lrat_tag4_rpn_latch_mpw1_b => [:lrat_tag4_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag4_rpn_latch, :mpw2_b]
  port :lrat_tag4_rpn_latch_scin => [:lrat_tag4_rpn_latch, :scin]
  port :lrat_tag4_rpn_d => [:lrat_tag4_rpn_latch, :din]
  port [:lrat_tag4_rpn_latch, :scout] => :lrat_tag4_rpn_latch_scout
  port [:lrat_tag4_rpn_latch, :dout] => :lrat_tag4_rpn_latch_dout

  instance :lrat_tag3_hit_status_latch, TriRlmregP14
  port :vdd => [:lrat_tag3_hit_status_latch, :vd]
  port :gnd => [:lrat_tag3_hit_status_latch, :gd]
  port :clk => [:lrat_tag3_hit_status_latch, :clk]
  port :rst => [:lrat_tag3_hit_status_latch, :rst]
  port :lrat_tag3_hit_status_latch_act => [:lrat_tag3_hit_status_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag3_hit_status_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag3_hit_status_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag3_hit_status_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag3_hit_status_latch, :sg]
  port :lrat_tag3_hit_status_latch_delay_lclkr => [:lrat_tag3_hit_status_latch, :delay_lclkr]
  port :lrat_tag3_hit_status_latch_mpw1_b => [:lrat_tag3_hit_status_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag3_hit_status_latch, :mpw2_b]
  port :lrat_tag3_hit_status_latch_scin => [:lrat_tag3_hit_status_latch, :scin]
  port :lrat_tag3_hit_status_d => [:lrat_tag3_hit_status_latch, :din]
  port [:lrat_tag3_hit_status_latch, :scout] => :lrat_tag3_hit_status_latch_scout
  port [:lrat_tag3_hit_status_latch, :dout] => :lrat_tag3_hit_status_q

  instance :lrat_tag3_hit_entry_latch, TriRlmregP22
  port :vdd => [:lrat_tag3_hit_entry_latch, :vd]
  port :gnd => [:lrat_tag3_hit_entry_latch, :gd]
  port :clk => [:lrat_tag3_hit_entry_latch, :clk]
  port :rst => [:lrat_tag3_hit_entry_latch, :rst]
  port :lrat_tag3_hit_entry_latch_act => [:lrat_tag3_hit_entry_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag3_hit_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag3_hit_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag3_hit_entry_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag3_hit_entry_latch, :sg]
  port :lrat_tag3_hit_entry_latch_delay_lclkr => [:lrat_tag3_hit_entry_latch, :delay_lclkr]
  port :lrat_tag3_hit_entry_latch_mpw1_b => [:lrat_tag3_hit_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag3_hit_entry_latch, :mpw2_b]
  port :lrat_tag3_hit_entry_latch_scin => [:lrat_tag3_hit_entry_latch, :scin]
  port :lrat_tag3_hit_entry_d => [:lrat_tag3_hit_entry_latch, :din]
  port [:lrat_tag3_hit_entry_latch, :scout] => :lrat_tag3_hit_entry_latch_scout
  port [:lrat_tag3_hit_entry_latch, :dout] => :lrat_tag3_hit_entry_q

  instance :lrat_tag4_hit_status_latch, TriRlmregP14
  port :vdd => [:lrat_tag4_hit_status_latch, :vd]
  port :gnd => [:lrat_tag4_hit_status_latch, :gd]
  port :clk => [:lrat_tag4_hit_status_latch, :clk]
  port :rst => [:lrat_tag4_hit_status_latch, :rst]
  port :lrat_tag4_hit_status_latch_act => [:lrat_tag4_hit_status_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag4_hit_status_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag4_hit_status_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag4_hit_status_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag4_hit_status_latch, :sg]
  port :lrat_tag4_hit_status_latch_delay_lclkr => [:lrat_tag4_hit_status_latch, :delay_lclkr]
  port :lrat_tag4_hit_status_latch_mpw1_b => [:lrat_tag4_hit_status_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag4_hit_status_latch, :mpw2_b]
  port :lrat_tag4_hit_status_latch_scin => [:lrat_tag4_hit_status_latch, :scin]
  port :lrat_tag4_hit_status_d => [:lrat_tag4_hit_status_latch, :din]
  port [:lrat_tag4_hit_status_latch, :scout] => :lrat_tag4_hit_status_latch_scout
  port [:lrat_tag4_hit_status_latch, :dout] => :lrat_tag4_hit_status_q

  instance :lrat_tag4_hit_entry_latch, TriRlmregP22
  port :vdd => [:lrat_tag4_hit_entry_latch, :vd]
  port :gnd => [:lrat_tag4_hit_entry_latch, :gd]
  port :clk => [:lrat_tag4_hit_entry_latch, :clk]
  port :rst => [:lrat_tag4_hit_entry_latch, :rst]
  port :lrat_tag4_hit_entry_latch_act => [:lrat_tag4_hit_entry_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag4_hit_entry_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag4_hit_entry_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag4_hit_entry_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag4_hit_entry_latch, :sg]
  port :lrat_tag4_hit_entry_latch_delay_lclkr => [:lrat_tag4_hit_entry_latch, :delay_lclkr]
  port :lrat_tag4_hit_entry_latch_mpw1_b => [:lrat_tag4_hit_entry_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag4_hit_entry_latch, :mpw2_b]
  port :lrat_tag4_hit_entry_latch_scin => [:lrat_tag4_hit_entry_latch, :scin]
  port :lrat_tag4_hit_entry_d => [:lrat_tag4_hit_entry_latch, :din]
  port [:lrat_tag4_hit_entry_latch, :scout] => :lrat_tag4_hit_entry_latch_scout
  port [:lrat_tag4_hit_entry_latch, :dout] => :lrat_tag4_hit_entry_q

  instance :lrat_tag1_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_tag1_lpid_latch, :vd]
  port :gnd => [:lrat_tag1_lpid_latch, :gd]
  port :clk => [:lrat_tag1_lpid_latch, :clk]
  port :rst => [:lrat_tag1_lpid_latch, :rst]
  port :lrat_tag1_lpid_latch_act => [:lrat_tag1_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag1_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag1_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag1_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag1_lpid_latch, :sg]
  port :lrat_tag1_lpid_latch_delay_lclkr => [:lrat_tag1_lpid_latch, :delay_lclkr]
  port :lrat_tag1_lpid_latch_mpw1_b => [:lrat_tag1_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag1_lpid_latch, :mpw2_b]
  port :lrat_tag1_lpid_latch_scin => [:lrat_tag1_lpid_latch, :scin]
  port :lrat_tag1_lpid_d => [:lrat_tag1_lpid_latch, :din]
  port [:lrat_tag1_lpid_latch, :scout] => :lrat_tag1_lpid_latch_scout
  port [:lrat_tag1_lpid_latch, :dout] => :lrat_tag1_lpid_q

  instance :lrat_tag1_size_latch, TriRlmregP14
  port :vdd => [:lrat_tag1_size_latch, :vd]
  port :gnd => [:lrat_tag1_size_latch, :gd]
  port :clk => [:lrat_tag1_size_latch, :clk]
  port :rst => [:lrat_tag1_size_latch, :rst]
  port :lrat_tag1_size_latch_act => [:lrat_tag1_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag1_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag1_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag1_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag1_size_latch, :sg]
  port :lrat_tag1_size_latch_delay_lclkr => [:lrat_tag1_size_latch, :delay_lclkr]
  port :lrat_tag1_size_latch_mpw1_b => [:lrat_tag1_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag1_size_latch, :mpw2_b]
  port :lrat_tag1_size_latch_scin => [:lrat_tag1_size_latch, :scin]
  port :lrat_tag1_size_d => [:lrat_tag1_size_latch, :din]
  port [:lrat_tag1_size_latch, :scout] => :lrat_tag1_size_latch_scout
  port [:lrat_tag1_size_latch, :dout] => :lrat_tag1_size_q

  instance :lrat_tag2_size_latch, TriRlmregP14
  port :vdd => [:lrat_tag2_size_latch, :vd]
  port :gnd => [:lrat_tag2_size_latch, :gd]
  port :clk => [:lrat_tag2_size_latch, :clk]
  port :rst => [:lrat_tag2_size_latch, :rst]
  port :lrat_tag2_size_latch_act => [:lrat_tag2_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag2_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag2_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag2_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag2_size_latch, :sg]
  port :lrat_tag2_size_latch_delay_lclkr => [:lrat_tag2_size_latch, :delay_lclkr]
  port :lrat_tag2_size_latch_mpw1_b => [:lrat_tag2_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag2_size_latch, :mpw2_b]
  port :lrat_tag2_size_latch_scin => [:lrat_tag2_size_latch, :scin]
  port :lrat_tag2_size_d => [:lrat_tag2_size_latch, :din]
  port [:lrat_tag2_size_latch, :scout] => :lrat_tag2_size_latch_scout
  port [:lrat_tag2_size_latch, :dout] => :lrat_tag2_size_q

  instance :lrat_tag2_entry_size_latch, TriRlmregP14
  port :vdd => [:lrat_tag2_entry_size_latch, :vd]
  port :gnd => [:lrat_tag2_entry_size_latch, :gd]
  port :clk => [:lrat_tag2_entry_size_latch, :clk]
  port :rst => [:lrat_tag2_entry_size_latch, :rst]
  port :lrat_tag2_entry_size_latch_act => [:lrat_tag2_entry_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag2_entry_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag2_entry_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag2_entry_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag2_entry_size_latch, :sg]
  port :lrat_tag2_entry_size_latch_delay_lclkr => [:lrat_tag2_entry_size_latch, :delay_lclkr]
  port :lrat_tag2_entry_size_latch_mpw1_b => [:lrat_tag2_entry_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag2_entry_size_latch, :mpw2_b]
  port :lrat_tag2_entry_size_latch_scin => [:lrat_tag2_entry_size_latch, :scin]
  port :lrat_tag2_entry_size_d => [:lrat_tag2_entry_size_latch, :din]
  port [:lrat_tag2_entry_size_latch, :scout] => :lrat_tag2_entry_size_latch_scout
  port [:lrat_tag2_entry_size_latch, :dout] => :lrat_tag2_entry_size_q

  instance :lrat_tag2_matchline_latch, TriRlmregP16
  port :vdd => [:lrat_tag2_matchline_latch, :vd]
  port :gnd => [:lrat_tag2_matchline_latch, :gd]
  port :clk => [:lrat_tag2_matchline_latch, :clk]
  port :rst => [:lrat_tag2_matchline_latch, :rst]
  port :lrat_tag2_matchline_latch_act => [:lrat_tag2_matchline_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_tag2_matchline_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_tag2_matchline_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_tag2_matchline_latch, :d_mode]
  port :pc_sg_0 => [:lrat_tag2_matchline_latch, :sg]
  port :lrat_tag2_matchline_latch_delay_lclkr => [:lrat_tag2_matchline_latch, :delay_lclkr]
  port :lrat_tag2_matchline_latch_mpw1_b => [:lrat_tag2_matchline_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_tag2_matchline_latch, :mpw2_b]
  port :lrat_tag2_matchline_latch_scin => [:lrat_tag2_matchline_latch, :scin]
  port :lrat_tag2_matchline_d => [:lrat_tag2_matchline_latch, :din]
  port [:lrat_tag2_matchline_latch, :scout] => :lrat_tag2_matchline_latch_scout
  port [:lrat_tag2_matchline_latch, :dout] => :lrat_tag2_matchline_q

  instance :tlb_addr_cap_latch, TriRlmregP13
  port :vdd => [:tlb_addr_cap_latch, :vd]
  port :gnd => [:tlb_addr_cap_latch, :gd]
  port :clk => [:tlb_addr_cap_latch, :clk]
  port :rst => [:tlb_addr_cap_latch, :rst]
  port :tlb_addr_cap_latch_act => [:tlb_addr_cap_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_addr_cap_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_addr_cap_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_addr_cap_latch, :d_mode]
  port :pc_sg_0 => [:tlb_addr_cap_latch, :sg]
  port :tlb_addr_cap_latch_delay_lclkr => [:tlb_addr_cap_latch, :delay_lclkr]
  port :tlb_addr_cap_latch_mpw1_b => [:tlb_addr_cap_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_addr_cap_latch, :mpw2_b]
  port :tlb_addr_cap_latch_scin => [:tlb_addr_cap_latch, :scin]
  port :tlb_addr_cap_d => [:tlb_addr_cap_latch, :din]
  port [:tlb_addr_cap_latch, :scout] => :tlb_addr_cap_latch_scout
  port [:tlb_addr_cap_latch, :dout] => :tlb_addr_cap_q

  instance :spare_latch, TriRlmregP
  port :vdd => [:spare_latch, :vd]
  port :gnd => [:spare_latch, :gd]
  port :clk => [:spare_latch, :clk]
  port :rst => [:spare_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:spare_latch, :act]
  port :pc_func_slp_sl_force => [:spare_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:spare_latch, :thold_b]
  port :lcb_d_mode_dc => [:spare_latch, :d_mode]
  port :pc_sg_0 => [:spare_latch, :sg]
  port :spare_latch_delay_lclkr => [:spare_latch, :delay_lclkr]
  port :spare_latch_mpw1_b => [:spare_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:spare_latch, :mpw2_b]
  port :spare_latch_scin => [:spare_latch, :scin]
  port :spare_q => [:spare_latch, :din]
  port [:spare_latch, :scout] => :spare_latch_scout
  port [:spare_latch, :dout] => :spare_q

  instance :lrat_entry_act_latch, TriRlmregP16
  port :vdd => [:lrat_entry_act_latch, :vd]
  port :gnd => [:lrat_entry_act_latch, :gd]
  port :clk => [:lrat_entry_act_latch, :clk]
  port :rst => [:lrat_entry_act_latch, :rst]
  port :tiup => [:lrat_entry_act_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry_act_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry_act_latch, :sg]
  port :lrat_entry_act_latch_delay_lclkr => [:lrat_entry_act_latch, :delay_lclkr]
  port :lrat_entry_act_latch_mpw1_b => [:lrat_entry_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry_act_latch, :mpw2_b]
  port :lrat_entry_act_latch_scin => [:lrat_entry_act_latch, :scin]
  port :lrat_entry_act_d => [:lrat_entry_act_latch, :din]
  port [:lrat_entry_act_latch, :scout] => :lrat_entry_act_latch_scout
  port [:lrat_entry_act_latch, :dout] => :lrat_entry_act_q

  instance :lrat_mas_act_latch, TriRlmregP22
  port :vdd => [:lrat_mas_act_latch, :vd]
  port :gnd => [:lrat_mas_act_latch, :gd]
  port :clk => [:lrat_mas_act_latch, :clk]
  port :rst => [:lrat_mas_act_latch, :rst]
  port :tiup => [:lrat_mas_act_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas_act_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas_act_latch, :sg]
  port :lrat_mas_act_latch_delay_lclkr => [:lrat_mas_act_latch, :delay_lclkr]
  port :lrat_mas_act_latch_mpw1_b => [:lrat_mas_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas_act_latch, :mpw2_b]
  port :lrat_mas_act_latch_scin => [:lrat_mas_act_latch, :scin]
  port :lrat_mas_act_d => [:lrat_mas_act_latch, :din]
  port [:lrat_mas_act_latch, :scout] => :lrat_mas_act_latch_scout
  port [:lrat_mas_act_latch, :dout] => :lrat_mas_act_q

  instance :lrat_datain_act_latch, TriRlmregP13
  port :vdd => [:lrat_datain_act_latch, :vd]
  port :gnd => [:lrat_datain_act_latch, :gd]
  port :clk => [:lrat_datain_act_latch, :clk]
  port :rst => [:lrat_datain_act_latch, :rst]
  port :tiup => [:lrat_datain_act_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_datain_act_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_datain_act_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_datain_act_latch, :d_mode]
  port :pc_sg_0 => [:lrat_datain_act_latch, :sg]
  port :lrat_datain_act_latch_delay_lclkr => [:lrat_datain_act_latch, :delay_lclkr]
  port :lrat_datain_act_latch_mpw1_b => [:lrat_datain_act_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_datain_act_latch, :mpw2_b]
  port :lrat_datain_act_latch_scin => [:lrat_datain_act_latch, :scin]
  port :lrat_datain_act_d => [:lrat_datain_act_latch, :din]
  port [:lrat_datain_act_latch, :scout] => :lrat_datain_act_latch_scout
  port [:lrat_datain_act_latch, :dout] => :lrat_datain_act_q

  instance :lrat_entry0_valid_latch, TriRlmlatchP
  port :vdd => [:lrat_entry0_valid_latch, :vd]
  port :gnd => [:lrat_entry0_valid_latch, :gd]
  port :clk => [:lrat_entry0_valid_latch, :clk]
  port :rst => [:lrat_entry0_valid_latch, :rst]
  port :lrat_entry0_valid_latch_act => [:lrat_entry0_valid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry0_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry0_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry0_valid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry0_valid_latch, :sg]
  port :lrat_entry0_valid_latch_delay_lclkr => [:lrat_entry0_valid_latch, :delay_lclkr]
  port :lrat_entry0_valid_latch_mpw1_b => [:lrat_entry0_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry0_valid_latch, :mpw2_b]
  port :lrat_entry0_valid_latch_scin => [:lrat_entry0_valid_latch, :scin]
  port :lrat_entry0_valid_d => [:lrat_entry0_valid_latch, :din]
  port [:lrat_entry0_valid_latch, :scout] => :lrat_entry0_valid_latch_scout
  port [:lrat_entry0_valid_latch, :dout] => :lrat_entry0_valid_q

  instance :lrat_entry0_xbit_latch, TriRlmlatchP
  port :vdd => [:lrat_entry0_xbit_latch, :vd]
  port :gnd => [:lrat_entry0_xbit_latch, :gd]
  port :clk => [:lrat_entry0_xbit_latch, :clk]
  port :rst => [:lrat_entry0_xbit_latch, :rst]
  port :lrat_entry0_xbit_latch_act => [:lrat_entry0_xbit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry0_xbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry0_xbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry0_xbit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry0_xbit_latch, :sg]
  port :lrat_entry0_xbit_latch_delay_lclkr => [:lrat_entry0_xbit_latch, :delay_lclkr]
  port :lrat_entry0_xbit_latch_mpw1_b => [:lrat_entry0_xbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry0_xbit_latch, :mpw2_b]
  port :lrat_entry0_xbit_latch_scin => [:lrat_entry0_xbit_latch, :scin]
  port :lrat_entry0_xbit_d => [:lrat_entry0_xbit_latch, :din]
  port [:lrat_entry0_xbit_latch, :scout] => :lrat_entry0_xbit_latch_scout
  port [:lrat_entry0_xbit_latch, :dout] => :lrat_entry0_xbit_q

  instance :lrat_entry0_lpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry0_lpn_latch, :vd]
  port :gnd => [:lrat_entry0_lpn_latch, :gd]
  port :clk => [:lrat_entry0_lpn_latch, :clk]
  port :rst => [:lrat_entry0_lpn_latch, :rst]
  port :lrat_entry0_lpn_latch_act => [:lrat_entry0_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry0_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry0_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry0_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry0_lpn_latch, :sg]
  port :lrat_entry0_lpn_latch_delay_lclkr => [:lrat_entry0_lpn_latch, :delay_lclkr]
  port :lrat_entry0_lpn_latch_mpw1_b => [:lrat_entry0_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry0_lpn_latch, :mpw2_b]
  port :lrat_entry0_lpn_latch_scin => [:lrat_entry0_lpn_latch, :scin]
  port :lrat_entry0_lpn_d => [:lrat_entry0_lpn_latch, :din]
  port [:lrat_entry0_lpn_latch, :scout] => :lrat_entry0_lpn_latch_scout
  port [:lrat_entry0_lpn_latch, :dout] => :lrat_entry0_lpn_q

  instance :lrat_entry0_rpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry0_rpn_latch, :vd]
  port :gnd => [:lrat_entry0_rpn_latch, :gd]
  port :clk => [:lrat_entry0_rpn_latch, :clk]
  port :rst => [:lrat_entry0_rpn_latch, :rst]
  port :lrat_entry0_rpn_latch_act => [:lrat_entry0_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry0_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry0_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry0_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry0_rpn_latch, :sg]
  port :lrat_entry0_rpn_latch_delay_lclkr => [:lrat_entry0_rpn_latch, :delay_lclkr]
  port :lrat_entry0_rpn_latch_mpw1_b => [:lrat_entry0_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry0_rpn_latch, :mpw2_b]
  port :lrat_entry0_rpn_latch_scin => [:lrat_entry0_rpn_latch, :scin]
  port :lrat_entry0_rpn_d => [:lrat_entry0_rpn_latch, :din]
  port [:lrat_entry0_rpn_latch, :scout] => :lrat_entry0_rpn_latch_scout
  port [:lrat_entry0_rpn_latch, :dout] => :lrat_entry0_rpn_q

  instance :lrat_entry0_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_entry0_lpid_latch, :vd]
  port :gnd => [:lrat_entry0_lpid_latch, :gd]
  port :clk => [:lrat_entry0_lpid_latch, :clk]
  port :rst => [:lrat_entry0_lpid_latch, :rst]
  port :lrat_entry0_lpid_latch_act => [:lrat_entry0_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry0_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry0_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry0_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry0_lpid_latch, :sg]
  port :lrat_entry0_lpid_latch_delay_lclkr => [:lrat_entry0_lpid_latch, :delay_lclkr]
  port :lrat_entry0_lpid_latch_mpw1_b => [:lrat_entry0_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry0_lpid_latch, :mpw2_b]
  port :lrat_entry0_lpid_latch_scin => [:lrat_entry0_lpid_latch, :scin]
  port :lrat_entry0_lpid_d => [:lrat_entry0_lpid_latch, :din]
  port [:lrat_entry0_lpid_latch, :scout] => :lrat_entry0_lpid_latch_scout
  port [:lrat_entry0_lpid_latch, :dout] => :lrat_entry0_lpid_q

  instance :lrat_entry0_size_latch, TriRlmregP14
  port :vdd => [:lrat_entry0_size_latch, :vd]
  port :gnd => [:lrat_entry0_size_latch, :gd]
  port :clk => [:lrat_entry0_size_latch, :clk]
  port :rst => [:lrat_entry0_size_latch, :rst]
  port :lrat_entry0_size_latch_act => [:lrat_entry0_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry0_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry0_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry0_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry0_size_latch, :sg]
  port :lrat_entry0_size_latch_delay_lclkr => [:lrat_entry0_size_latch, :delay_lclkr]
  port :lrat_entry0_size_latch_mpw1_b => [:lrat_entry0_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry0_size_latch, :mpw2_b]
  port :lrat_entry0_size_latch_scin => [:lrat_entry0_size_latch, :scin]
  port :lrat_entry0_size_d => [:lrat_entry0_size_latch, :din]
  port [:lrat_entry0_size_latch, :scout] => :lrat_entry0_size_latch_scout
  port [:lrat_entry0_size_latch, :dout] => :lrat_entry0_size_q

  instance :lrat_entry0_cmpmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry0_cmpmask_latch, :vd]
  port :gnd => [:lrat_entry0_cmpmask_latch, :gd]
  port :clk => [:lrat_entry0_cmpmask_latch, :clk]
  port :rst => [:lrat_entry0_cmpmask_latch, :rst]
  port :lrat_entry0_cmpmask_latch_act => [:lrat_entry0_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry0_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry0_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry0_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry0_cmpmask_latch, :sg]
  port :lrat_entry0_cmpmask_latch_delay_lclkr => [:lrat_entry0_cmpmask_latch, :delay_lclkr]
  port :lrat_entry0_cmpmask_latch_mpw1_b => [:lrat_entry0_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry0_cmpmask_latch, :mpw2_b]
  port :lrat_entry0_cmpmask_latch_scin => [:lrat_entry0_cmpmask_latch, :scin]
  port :lrat_entry0_cmpmask_d => [:lrat_entry0_cmpmask_latch, :din]
  port [:lrat_entry0_cmpmask_latch, :scout] => :lrat_entry0_cmpmask_latch_scout
  port [:lrat_entry0_cmpmask_latch, :dout] => :lrat_entry0_cmpmask_q

  instance :lrat_entry0_xbitmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry0_xbitmask_latch, :vd]
  port :gnd => [:lrat_entry0_xbitmask_latch, :gd]
  port :clk => [:lrat_entry0_xbitmask_latch, :clk]
  port :rst => [:lrat_entry0_xbitmask_latch, :rst]
  port :lrat_entry0_xbitmask_latch_act => [:lrat_entry0_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry0_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry0_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry0_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry0_xbitmask_latch, :sg]
  port :lrat_entry0_xbitmask_latch_delay_lclkr => [:lrat_entry0_xbitmask_latch, :delay_lclkr]
  port :lrat_entry0_xbitmask_latch_mpw1_b => [:lrat_entry0_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry0_xbitmask_latch, :mpw2_b]
  port :lrat_entry0_xbitmask_latch_scin => [:lrat_entry0_xbitmask_latch, :scin]
  port :lrat_entry0_xbitmask_d => [:lrat_entry0_xbitmask_latch, :din]
  port [:lrat_entry0_xbitmask_latch, :scout] => :lrat_entry0_xbitmask_latch_scout
  port [:lrat_entry0_xbitmask_latch, :dout] => :lrat_entry0_xbitmask_q

  instance :lrat_entry1_valid_latch, TriRlmlatchP
  port :vdd => [:lrat_entry1_valid_latch, :vd]
  port :gnd => [:lrat_entry1_valid_latch, :gd]
  port :clk => [:lrat_entry1_valid_latch, :clk]
  port :rst => [:lrat_entry1_valid_latch, :rst]
  port :lrat_entry1_valid_latch_act => [:lrat_entry1_valid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry1_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry1_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry1_valid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry1_valid_latch, :sg]
  port :lrat_entry1_valid_latch_delay_lclkr => [:lrat_entry1_valid_latch, :delay_lclkr]
  port :lrat_entry1_valid_latch_mpw1_b => [:lrat_entry1_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry1_valid_latch, :mpw2_b]
  port :lrat_entry1_valid_latch_scin => [:lrat_entry1_valid_latch, :scin]
  port :lrat_entry1_valid_d => [:lrat_entry1_valid_latch, :din]
  port [:lrat_entry1_valid_latch, :scout] => :lrat_entry1_valid_latch_scout
  port [:lrat_entry1_valid_latch, :dout] => :lrat_entry1_valid_q

  instance :lrat_entry1_xbit_latch, TriRlmlatchP
  port :vdd => [:lrat_entry1_xbit_latch, :vd]
  port :gnd => [:lrat_entry1_xbit_latch, :gd]
  port :clk => [:lrat_entry1_xbit_latch, :clk]
  port :rst => [:lrat_entry1_xbit_latch, :rst]
  port :lrat_entry1_xbit_latch_act => [:lrat_entry1_xbit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry1_xbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry1_xbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry1_xbit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry1_xbit_latch, :sg]
  port :lrat_entry1_xbit_latch_delay_lclkr => [:lrat_entry1_xbit_latch, :delay_lclkr]
  port :lrat_entry1_xbit_latch_mpw1_b => [:lrat_entry1_xbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry1_xbit_latch, :mpw2_b]
  port :lrat_entry1_xbit_latch_scin => [:lrat_entry1_xbit_latch, :scin]
  port :lrat_entry1_xbit_d => [:lrat_entry1_xbit_latch, :din]
  port [:lrat_entry1_xbit_latch, :scout] => :lrat_entry1_xbit_latch_scout
  port [:lrat_entry1_xbit_latch, :dout] => :lrat_entry1_xbit_q

  instance :lrat_entry1_lpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry1_lpn_latch, :vd]
  port :gnd => [:lrat_entry1_lpn_latch, :gd]
  port :clk => [:lrat_entry1_lpn_latch, :clk]
  port :rst => [:lrat_entry1_lpn_latch, :rst]
  port :lrat_entry1_lpn_latch_act => [:lrat_entry1_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry1_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry1_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry1_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry1_lpn_latch, :sg]
  port :lrat_entry1_lpn_latch_delay_lclkr => [:lrat_entry1_lpn_latch, :delay_lclkr]
  port :lrat_entry1_lpn_latch_mpw1_b => [:lrat_entry1_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry1_lpn_latch, :mpw2_b]
  port :lrat_entry1_lpn_latch_scin => [:lrat_entry1_lpn_latch, :scin]
  port :lrat_entry1_lpn_d => [:lrat_entry1_lpn_latch, :din]
  port [:lrat_entry1_lpn_latch, :scout] => :lrat_entry1_lpn_latch_scout
  port [:lrat_entry1_lpn_latch, :dout] => :lrat_entry1_lpn_q

  instance :lrat_entry1_rpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry1_rpn_latch, :vd]
  port :gnd => [:lrat_entry1_rpn_latch, :gd]
  port :clk => [:lrat_entry1_rpn_latch, :clk]
  port :rst => [:lrat_entry1_rpn_latch, :rst]
  port :lrat_entry1_rpn_latch_act => [:lrat_entry1_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry1_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry1_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry1_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry1_rpn_latch, :sg]
  port :lrat_entry1_rpn_latch_delay_lclkr => [:lrat_entry1_rpn_latch, :delay_lclkr]
  port :lrat_entry1_rpn_latch_mpw1_b => [:lrat_entry1_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry1_rpn_latch, :mpw2_b]
  port :lrat_entry1_rpn_latch_scin => [:lrat_entry1_rpn_latch, :scin]
  port :lrat_entry1_rpn_d => [:lrat_entry1_rpn_latch, :din]
  port [:lrat_entry1_rpn_latch, :scout] => :lrat_entry1_rpn_latch_scout
  port [:lrat_entry1_rpn_latch, :dout] => :lrat_entry1_rpn_q

  instance :lrat_entry1_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_entry1_lpid_latch, :vd]
  port :gnd => [:lrat_entry1_lpid_latch, :gd]
  port :clk => [:lrat_entry1_lpid_latch, :clk]
  port :rst => [:lrat_entry1_lpid_latch, :rst]
  port :lrat_entry1_lpid_latch_act => [:lrat_entry1_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry1_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry1_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry1_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry1_lpid_latch, :sg]
  port :lrat_entry1_lpid_latch_delay_lclkr => [:lrat_entry1_lpid_latch, :delay_lclkr]
  port :lrat_entry1_lpid_latch_mpw1_b => [:lrat_entry1_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry1_lpid_latch, :mpw2_b]
  port :lrat_entry1_lpid_latch_scin => [:lrat_entry1_lpid_latch, :scin]
  port :lrat_entry1_lpid_d => [:lrat_entry1_lpid_latch, :din]
  port [:lrat_entry1_lpid_latch, :scout] => :lrat_entry1_lpid_latch_scout
  port [:lrat_entry1_lpid_latch, :dout] => :lrat_entry1_lpid_q

  instance :lrat_entry1_size_latch, TriRlmregP14
  port :vdd => [:lrat_entry1_size_latch, :vd]
  port :gnd => [:lrat_entry1_size_latch, :gd]
  port :clk => [:lrat_entry1_size_latch, :clk]
  port :rst => [:lrat_entry1_size_latch, :rst]
  port :lrat_entry1_size_latch_act => [:lrat_entry1_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry1_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry1_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry1_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry1_size_latch, :sg]
  port :lrat_entry1_size_latch_delay_lclkr => [:lrat_entry1_size_latch, :delay_lclkr]
  port :lrat_entry1_size_latch_mpw1_b => [:lrat_entry1_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry1_size_latch, :mpw2_b]
  port :lrat_entry1_size_latch_scin => [:lrat_entry1_size_latch, :scin]
  port :lrat_entry1_size_d => [:lrat_entry1_size_latch, :din]
  port [:lrat_entry1_size_latch, :scout] => :lrat_entry1_size_latch_scout
  port [:lrat_entry1_size_latch, :dout] => :lrat_entry1_size_q

  instance :lrat_entry1_cmpmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry1_cmpmask_latch, :vd]
  port :gnd => [:lrat_entry1_cmpmask_latch, :gd]
  port :clk => [:lrat_entry1_cmpmask_latch, :clk]
  port :rst => [:lrat_entry1_cmpmask_latch, :rst]
  port :lrat_entry1_cmpmask_latch_act => [:lrat_entry1_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry1_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry1_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry1_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry1_cmpmask_latch, :sg]
  port :lrat_entry1_cmpmask_latch_delay_lclkr => [:lrat_entry1_cmpmask_latch, :delay_lclkr]
  port :lrat_entry1_cmpmask_latch_mpw1_b => [:lrat_entry1_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry1_cmpmask_latch, :mpw2_b]
  port :lrat_entry1_cmpmask_latch_scin => [:lrat_entry1_cmpmask_latch, :scin]
  port :lrat_entry1_cmpmask_d => [:lrat_entry1_cmpmask_latch, :din]
  port [:lrat_entry1_cmpmask_latch, :scout] => :lrat_entry1_cmpmask_latch_scout
  port [:lrat_entry1_cmpmask_latch, :dout] => :lrat_entry1_cmpmask_q

  instance :lrat_entry1_xbitmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry1_xbitmask_latch, :vd]
  port :gnd => [:lrat_entry1_xbitmask_latch, :gd]
  port :clk => [:lrat_entry1_xbitmask_latch, :clk]
  port :rst => [:lrat_entry1_xbitmask_latch, :rst]
  port :lrat_entry1_xbitmask_latch_act => [:lrat_entry1_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry1_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry1_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry1_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry1_xbitmask_latch, :sg]
  port :lrat_entry1_xbitmask_latch_delay_lclkr => [:lrat_entry1_xbitmask_latch, :delay_lclkr]
  port :lrat_entry1_xbitmask_latch_mpw1_b => [:lrat_entry1_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry1_xbitmask_latch, :mpw2_b]
  port :lrat_entry1_xbitmask_latch_scin => [:lrat_entry1_xbitmask_latch, :scin]
  port :lrat_entry1_xbitmask_d => [:lrat_entry1_xbitmask_latch, :din]
  port [:lrat_entry1_xbitmask_latch, :scout] => :lrat_entry1_xbitmask_latch_scout
  port [:lrat_entry1_xbitmask_latch, :dout] => :lrat_entry1_xbitmask_q

  instance :lrat_entry2_valid_latch, TriRlmlatchP
  port :vdd => [:lrat_entry2_valid_latch, :vd]
  port :gnd => [:lrat_entry2_valid_latch, :gd]
  port :clk => [:lrat_entry2_valid_latch, :clk]
  port :rst => [:lrat_entry2_valid_latch, :rst]
  port :lrat_entry2_valid_latch_act => [:lrat_entry2_valid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry2_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry2_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry2_valid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry2_valid_latch, :sg]
  port :lrat_entry2_valid_latch_delay_lclkr => [:lrat_entry2_valid_latch, :delay_lclkr]
  port :lrat_entry2_valid_latch_mpw1_b => [:lrat_entry2_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry2_valid_latch, :mpw2_b]
  port :lrat_entry2_valid_latch_scin => [:lrat_entry2_valid_latch, :scin]
  port :lrat_entry2_valid_d => [:lrat_entry2_valid_latch, :din]
  port [:lrat_entry2_valid_latch, :scout] => :lrat_entry2_valid_latch_scout
  port [:lrat_entry2_valid_latch, :dout] => :lrat_entry2_valid_q

  instance :lrat_entry2_xbit_latch, TriRlmlatchP
  port :vdd => [:lrat_entry2_xbit_latch, :vd]
  port :gnd => [:lrat_entry2_xbit_latch, :gd]
  port :clk => [:lrat_entry2_xbit_latch, :clk]
  port :rst => [:lrat_entry2_xbit_latch, :rst]
  port :lrat_entry2_xbit_latch_act => [:lrat_entry2_xbit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry2_xbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry2_xbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry2_xbit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry2_xbit_latch, :sg]
  port :lrat_entry2_xbit_latch_delay_lclkr => [:lrat_entry2_xbit_latch, :delay_lclkr]
  port :lrat_entry2_xbit_latch_mpw1_b => [:lrat_entry2_xbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry2_xbit_latch, :mpw2_b]
  port :lrat_entry2_xbit_latch_scin => [:lrat_entry2_xbit_latch, :scin]
  port :lrat_entry2_xbit_d => [:lrat_entry2_xbit_latch, :din]
  port [:lrat_entry2_xbit_latch, :scout] => :lrat_entry2_xbit_latch_scout
  port [:lrat_entry2_xbit_latch, :dout] => :lrat_entry2_xbit_q

  instance :lrat_entry2_lpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry2_lpn_latch, :vd]
  port :gnd => [:lrat_entry2_lpn_latch, :gd]
  port :clk => [:lrat_entry2_lpn_latch, :clk]
  port :rst => [:lrat_entry2_lpn_latch, :rst]
  port :lrat_entry2_lpn_latch_act => [:lrat_entry2_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry2_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry2_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry2_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry2_lpn_latch, :sg]
  port :lrat_entry2_lpn_latch_delay_lclkr => [:lrat_entry2_lpn_latch, :delay_lclkr]
  port :lrat_entry2_lpn_latch_mpw1_b => [:lrat_entry2_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry2_lpn_latch, :mpw2_b]
  port :lrat_entry2_lpn_latch_scin => [:lrat_entry2_lpn_latch, :scin]
  port :lrat_entry2_lpn_d => [:lrat_entry2_lpn_latch, :din]
  port [:lrat_entry2_lpn_latch, :scout] => :lrat_entry2_lpn_latch_scout
  port [:lrat_entry2_lpn_latch, :dout] => :lrat_entry2_lpn_q

  instance :lrat_entry2_rpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry2_rpn_latch, :vd]
  port :gnd => [:lrat_entry2_rpn_latch, :gd]
  port :clk => [:lrat_entry2_rpn_latch, :clk]
  port :rst => [:lrat_entry2_rpn_latch, :rst]
  port :lrat_entry2_rpn_latch_act => [:lrat_entry2_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry2_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry2_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry2_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry2_rpn_latch, :sg]
  port :lrat_entry2_rpn_latch_delay_lclkr => [:lrat_entry2_rpn_latch, :delay_lclkr]
  port :lrat_entry2_rpn_latch_mpw1_b => [:lrat_entry2_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry2_rpn_latch, :mpw2_b]
  port :lrat_entry2_rpn_latch_scin => [:lrat_entry2_rpn_latch, :scin]
  port :lrat_entry2_rpn_d => [:lrat_entry2_rpn_latch, :din]
  port [:lrat_entry2_rpn_latch, :scout] => :lrat_entry2_rpn_latch_scout
  port [:lrat_entry2_rpn_latch, :dout] => :lrat_entry2_rpn_q

  instance :lrat_entry2_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_entry2_lpid_latch, :vd]
  port :gnd => [:lrat_entry2_lpid_latch, :gd]
  port :clk => [:lrat_entry2_lpid_latch, :clk]
  port :rst => [:lrat_entry2_lpid_latch, :rst]
  port :lrat_entry2_lpid_latch_act => [:lrat_entry2_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry2_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry2_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry2_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry2_lpid_latch, :sg]
  port :lrat_entry2_lpid_latch_delay_lclkr => [:lrat_entry2_lpid_latch, :delay_lclkr]
  port :lrat_entry2_lpid_latch_mpw1_b => [:lrat_entry2_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry2_lpid_latch, :mpw2_b]
  port :lrat_entry2_lpid_latch_scin => [:lrat_entry2_lpid_latch, :scin]
  port :lrat_entry2_lpid_d => [:lrat_entry2_lpid_latch, :din]
  port [:lrat_entry2_lpid_latch, :scout] => :lrat_entry2_lpid_latch_scout
  port [:lrat_entry2_lpid_latch, :dout] => :lrat_entry2_lpid_q

  instance :lrat_entry2_size_latch, TriRlmregP14
  port :vdd => [:lrat_entry2_size_latch, :vd]
  port :gnd => [:lrat_entry2_size_latch, :gd]
  port :clk => [:lrat_entry2_size_latch, :clk]
  port :rst => [:lrat_entry2_size_latch, :rst]
  port :lrat_entry2_size_latch_act => [:lrat_entry2_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry2_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry2_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry2_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry2_size_latch, :sg]
  port :lrat_entry2_size_latch_delay_lclkr => [:lrat_entry2_size_latch, :delay_lclkr]
  port :lrat_entry2_size_latch_mpw1_b => [:lrat_entry2_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry2_size_latch, :mpw2_b]
  port :lrat_entry2_size_latch_scin => [:lrat_entry2_size_latch, :scin]
  port :lrat_entry2_size_d => [:lrat_entry2_size_latch, :din]
  port [:lrat_entry2_size_latch, :scout] => :lrat_entry2_size_latch_scout
  port [:lrat_entry2_size_latch, :dout] => :lrat_entry2_size_q

  instance :lrat_entry2_cmpmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry2_cmpmask_latch, :vd]
  port :gnd => [:lrat_entry2_cmpmask_latch, :gd]
  port :clk => [:lrat_entry2_cmpmask_latch, :clk]
  port :rst => [:lrat_entry2_cmpmask_latch, :rst]
  port :lrat_entry2_cmpmask_latch_act => [:lrat_entry2_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry2_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry2_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry2_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry2_cmpmask_latch, :sg]
  port :lrat_entry2_cmpmask_latch_delay_lclkr => [:lrat_entry2_cmpmask_latch, :delay_lclkr]
  port :lrat_entry2_cmpmask_latch_mpw1_b => [:lrat_entry2_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry2_cmpmask_latch, :mpw2_b]
  port :lrat_entry2_cmpmask_latch_scin => [:lrat_entry2_cmpmask_latch, :scin]
  port :lrat_entry2_cmpmask_d => [:lrat_entry2_cmpmask_latch, :din]
  port [:lrat_entry2_cmpmask_latch, :scout] => :lrat_entry2_cmpmask_latch_scout
  port [:lrat_entry2_cmpmask_latch, :dout] => :lrat_entry2_cmpmask_q

  instance :lrat_entry2_xbitmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry2_xbitmask_latch, :vd]
  port :gnd => [:lrat_entry2_xbitmask_latch, :gd]
  port :clk => [:lrat_entry2_xbitmask_latch, :clk]
  port :rst => [:lrat_entry2_xbitmask_latch, :rst]
  port :lrat_entry2_xbitmask_latch_act => [:lrat_entry2_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry2_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry2_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry2_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry2_xbitmask_latch, :sg]
  port :lrat_entry2_xbitmask_latch_delay_lclkr => [:lrat_entry2_xbitmask_latch, :delay_lclkr]
  port :lrat_entry2_xbitmask_latch_mpw1_b => [:lrat_entry2_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry2_xbitmask_latch, :mpw2_b]
  port :lrat_entry2_xbitmask_latch_scin => [:lrat_entry2_xbitmask_latch, :scin]
  port :lrat_entry2_xbitmask_d => [:lrat_entry2_xbitmask_latch, :din]
  port [:lrat_entry2_xbitmask_latch, :scout] => :lrat_entry2_xbitmask_latch_scout
  port [:lrat_entry2_xbitmask_latch, :dout] => :lrat_entry2_xbitmask_q

  instance :lrat_entry3_valid_latch, TriRlmlatchP
  port :vdd => [:lrat_entry3_valid_latch, :vd]
  port :gnd => [:lrat_entry3_valid_latch, :gd]
  port :clk => [:lrat_entry3_valid_latch, :clk]
  port :rst => [:lrat_entry3_valid_latch, :rst]
  port :lrat_entry3_valid_latch_act => [:lrat_entry3_valid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry3_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry3_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry3_valid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry3_valid_latch, :sg]
  port :lrat_entry3_valid_latch_delay_lclkr => [:lrat_entry3_valid_latch, :delay_lclkr]
  port :lrat_entry3_valid_latch_mpw1_b => [:lrat_entry3_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry3_valid_latch, :mpw2_b]
  port :lrat_entry3_valid_latch_scin => [:lrat_entry3_valid_latch, :scin]
  port :lrat_entry3_valid_d => [:lrat_entry3_valid_latch, :din]
  port [:lrat_entry3_valid_latch, :scout] => :lrat_entry3_valid_latch_scout
  port [:lrat_entry3_valid_latch, :dout] => :lrat_entry3_valid_q

  instance :lrat_entry3_xbit_latch, TriRlmlatchP
  port :vdd => [:lrat_entry3_xbit_latch, :vd]
  port :gnd => [:lrat_entry3_xbit_latch, :gd]
  port :clk => [:lrat_entry3_xbit_latch, :clk]
  port :rst => [:lrat_entry3_xbit_latch, :rst]
  port :lrat_entry3_xbit_latch_act => [:lrat_entry3_xbit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry3_xbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry3_xbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry3_xbit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry3_xbit_latch, :sg]
  port :lrat_entry3_xbit_latch_delay_lclkr => [:lrat_entry3_xbit_latch, :delay_lclkr]
  port :lrat_entry3_xbit_latch_mpw1_b => [:lrat_entry3_xbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry3_xbit_latch, :mpw2_b]
  port :lrat_entry3_xbit_latch_scin => [:lrat_entry3_xbit_latch, :scin]
  port :lrat_entry3_xbit_d => [:lrat_entry3_xbit_latch, :din]
  port [:lrat_entry3_xbit_latch, :scout] => :lrat_entry3_xbit_latch_scout
  port [:lrat_entry3_xbit_latch, :dout] => :lrat_entry3_xbit_q

  instance :lrat_entry3_lpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry3_lpn_latch, :vd]
  port :gnd => [:lrat_entry3_lpn_latch, :gd]
  port :clk => [:lrat_entry3_lpn_latch, :clk]
  port :rst => [:lrat_entry3_lpn_latch, :rst]
  port :lrat_entry3_lpn_latch_act => [:lrat_entry3_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry3_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry3_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry3_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry3_lpn_latch, :sg]
  port :lrat_entry3_lpn_latch_delay_lclkr => [:lrat_entry3_lpn_latch, :delay_lclkr]
  port :lrat_entry3_lpn_latch_mpw1_b => [:lrat_entry3_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry3_lpn_latch, :mpw2_b]
  port :lrat_entry3_lpn_latch_scin => [:lrat_entry3_lpn_latch, :scin]
  port :lrat_entry3_lpn_d => [:lrat_entry3_lpn_latch, :din]
  port [:lrat_entry3_lpn_latch, :scout] => :lrat_entry3_lpn_latch_scout
  port [:lrat_entry3_lpn_latch, :dout] => :lrat_entry3_lpn_q

  instance :lrat_entry3_rpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry3_rpn_latch, :vd]
  port :gnd => [:lrat_entry3_rpn_latch, :gd]
  port :clk => [:lrat_entry3_rpn_latch, :clk]
  port :rst => [:lrat_entry3_rpn_latch, :rst]
  port :lrat_entry3_rpn_latch_act => [:lrat_entry3_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry3_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry3_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry3_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry3_rpn_latch, :sg]
  port :lrat_entry3_rpn_latch_delay_lclkr => [:lrat_entry3_rpn_latch, :delay_lclkr]
  port :lrat_entry3_rpn_latch_mpw1_b => [:lrat_entry3_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry3_rpn_latch, :mpw2_b]
  port :lrat_entry3_rpn_latch_scin => [:lrat_entry3_rpn_latch, :scin]
  port :lrat_entry3_rpn_d => [:lrat_entry3_rpn_latch, :din]
  port [:lrat_entry3_rpn_latch, :scout] => :lrat_entry3_rpn_latch_scout
  port [:lrat_entry3_rpn_latch, :dout] => :lrat_entry3_rpn_q

  instance :lrat_entry3_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_entry3_lpid_latch, :vd]
  port :gnd => [:lrat_entry3_lpid_latch, :gd]
  port :clk => [:lrat_entry3_lpid_latch, :clk]
  port :rst => [:lrat_entry3_lpid_latch, :rst]
  port :lrat_entry3_lpid_latch_act => [:lrat_entry3_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry3_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry3_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry3_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry3_lpid_latch, :sg]
  port :lrat_entry3_lpid_latch_delay_lclkr => [:lrat_entry3_lpid_latch, :delay_lclkr]
  port :lrat_entry3_lpid_latch_mpw1_b => [:lrat_entry3_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry3_lpid_latch, :mpw2_b]
  port :lrat_entry3_lpid_latch_scin => [:lrat_entry3_lpid_latch, :scin]
  port :lrat_entry3_lpid_d => [:lrat_entry3_lpid_latch, :din]
  port [:lrat_entry3_lpid_latch, :scout] => :lrat_entry3_lpid_latch_scout
  port [:lrat_entry3_lpid_latch, :dout] => :lrat_entry3_lpid_q

  instance :lrat_entry3_size_latch, TriRlmregP14
  port :vdd => [:lrat_entry3_size_latch, :vd]
  port :gnd => [:lrat_entry3_size_latch, :gd]
  port :clk => [:lrat_entry3_size_latch, :clk]
  port :rst => [:lrat_entry3_size_latch, :rst]
  port :lrat_entry3_size_latch_act => [:lrat_entry3_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry3_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry3_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry3_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry3_size_latch, :sg]
  port :lrat_entry3_size_latch_delay_lclkr => [:lrat_entry3_size_latch, :delay_lclkr]
  port :lrat_entry3_size_latch_mpw1_b => [:lrat_entry3_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry3_size_latch, :mpw2_b]
  port :lrat_entry3_size_latch_scin => [:lrat_entry3_size_latch, :scin]
  port :lrat_entry3_size_d => [:lrat_entry3_size_latch, :din]
  port [:lrat_entry3_size_latch, :scout] => :lrat_entry3_size_latch_scout
  port [:lrat_entry3_size_latch, :dout] => :lrat_entry3_size_q

  instance :lrat_entry3_cmpmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry3_cmpmask_latch, :vd]
  port :gnd => [:lrat_entry3_cmpmask_latch, :gd]
  port :clk => [:lrat_entry3_cmpmask_latch, :clk]
  port :rst => [:lrat_entry3_cmpmask_latch, :rst]
  port :lrat_entry3_cmpmask_latch_act => [:lrat_entry3_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry3_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry3_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry3_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry3_cmpmask_latch, :sg]
  port :lrat_entry3_cmpmask_latch_delay_lclkr => [:lrat_entry3_cmpmask_latch, :delay_lclkr]
  port :lrat_entry3_cmpmask_latch_mpw1_b => [:lrat_entry3_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry3_cmpmask_latch, :mpw2_b]
  port :lrat_entry3_cmpmask_latch_scin => [:lrat_entry3_cmpmask_latch, :scin]
  port :lrat_entry3_cmpmask_d => [:lrat_entry3_cmpmask_latch, :din]
  port [:lrat_entry3_cmpmask_latch, :scout] => :lrat_entry3_cmpmask_latch_scout
  port [:lrat_entry3_cmpmask_latch, :dout] => :lrat_entry3_cmpmask_q

  instance :lrat_entry3_xbitmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry3_xbitmask_latch, :vd]
  port :gnd => [:lrat_entry3_xbitmask_latch, :gd]
  port :clk => [:lrat_entry3_xbitmask_latch, :clk]
  port :rst => [:lrat_entry3_xbitmask_latch, :rst]
  port :lrat_entry3_xbitmask_latch_act => [:lrat_entry3_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry3_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry3_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry3_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry3_xbitmask_latch, :sg]
  port :lrat_entry3_xbitmask_latch_delay_lclkr => [:lrat_entry3_xbitmask_latch, :delay_lclkr]
  port :lrat_entry3_xbitmask_latch_mpw1_b => [:lrat_entry3_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry3_xbitmask_latch, :mpw2_b]
  port :lrat_entry3_xbitmask_latch_scin => [:lrat_entry3_xbitmask_latch, :scin]
  port :lrat_entry3_xbitmask_d => [:lrat_entry3_xbitmask_latch, :din]
  port [:lrat_entry3_xbitmask_latch, :scout] => :lrat_entry3_xbitmask_latch_scout
  port [:lrat_entry3_xbitmask_latch, :dout] => :lrat_entry3_xbitmask_q

  instance :lrat_entry4_valid_latch, TriRlmlatchP
  port :vdd => [:lrat_entry4_valid_latch, :vd]
  port :gnd => [:lrat_entry4_valid_latch, :gd]
  port :clk => [:lrat_entry4_valid_latch, :clk]
  port :rst => [:lrat_entry4_valid_latch, :rst]
  port :lrat_entry4_valid_latch_act => [:lrat_entry4_valid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry4_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry4_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry4_valid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry4_valid_latch, :sg]
  port :lrat_entry4_valid_latch_delay_lclkr => [:lrat_entry4_valid_latch, :delay_lclkr]
  port :lrat_entry4_valid_latch_mpw1_b => [:lrat_entry4_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry4_valid_latch, :mpw2_b]
  port :lrat_entry4_valid_latch_scin => [:lrat_entry4_valid_latch, :scin]
  port :lrat_entry4_valid_d => [:lrat_entry4_valid_latch, :din]
  port [:lrat_entry4_valid_latch, :scout] => :lrat_entry4_valid_latch_scout
  port [:lrat_entry4_valid_latch, :dout] => :lrat_entry4_valid_q

  instance :lrat_entry4_xbit_latch, TriRlmlatchP
  port :vdd => [:lrat_entry4_xbit_latch, :vd]
  port :gnd => [:lrat_entry4_xbit_latch, :gd]
  port :clk => [:lrat_entry4_xbit_latch, :clk]
  port :rst => [:lrat_entry4_xbit_latch, :rst]
  port :lrat_entry4_xbit_latch_act => [:lrat_entry4_xbit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry4_xbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry4_xbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry4_xbit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry4_xbit_latch, :sg]
  port :lrat_entry4_xbit_latch_delay_lclkr => [:lrat_entry4_xbit_latch, :delay_lclkr]
  port :lrat_entry4_xbit_latch_mpw1_b => [:lrat_entry4_xbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry4_xbit_latch, :mpw2_b]
  port :lrat_entry4_xbit_latch_scin => [:lrat_entry4_xbit_latch, :scin]
  port :lrat_entry4_xbit_d => [:lrat_entry4_xbit_latch, :din]
  port [:lrat_entry4_xbit_latch, :scout] => :lrat_entry4_xbit_latch_scout
  port [:lrat_entry4_xbit_latch, :dout] => :lrat_entry4_xbit_q

  instance :lrat_entry4_lpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry4_lpn_latch, :vd]
  port :gnd => [:lrat_entry4_lpn_latch, :gd]
  port :clk => [:lrat_entry4_lpn_latch, :clk]
  port :rst => [:lrat_entry4_lpn_latch, :rst]
  port :lrat_entry4_lpn_latch_act => [:lrat_entry4_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry4_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry4_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry4_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry4_lpn_latch, :sg]
  port :lrat_entry4_lpn_latch_delay_lclkr => [:lrat_entry4_lpn_latch, :delay_lclkr]
  port :lrat_entry4_lpn_latch_mpw1_b => [:lrat_entry4_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry4_lpn_latch, :mpw2_b]
  port :lrat_entry4_lpn_latch_scin => [:lrat_entry4_lpn_latch, :scin]
  port :lrat_entry4_lpn_d => [:lrat_entry4_lpn_latch, :din]
  port [:lrat_entry4_lpn_latch, :scout] => :lrat_entry4_lpn_latch_scout
  port [:lrat_entry4_lpn_latch, :dout] => :lrat_entry4_lpn_q

  instance :lrat_entry4_rpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry4_rpn_latch, :vd]
  port :gnd => [:lrat_entry4_rpn_latch, :gd]
  port :clk => [:lrat_entry4_rpn_latch, :clk]
  port :rst => [:lrat_entry4_rpn_latch, :rst]
  port :lrat_entry4_rpn_latch_act => [:lrat_entry4_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry4_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry4_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry4_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry4_rpn_latch, :sg]
  port :lrat_entry4_rpn_latch_delay_lclkr => [:lrat_entry4_rpn_latch, :delay_lclkr]
  port :lrat_entry4_rpn_latch_mpw1_b => [:lrat_entry4_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry4_rpn_latch, :mpw2_b]
  port :lrat_entry4_rpn_latch_scin => [:lrat_entry4_rpn_latch, :scin]
  port :lrat_entry4_rpn_d => [:lrat_entry4_rpn_latch, :din]
  port [:lrat_entry4_rpn_latch, :scout] => :lrat_entry4_rpn_latch_scout
  port [:lrat_entry4_rpn_latch, :dout] => :lrat_entry4_rpn_q

  instance :lrat_entry4_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_entry4_lpid_latch, :vd]
  port :gnd => [:lrat_entry4_lpid_latch, :gd]
  port :clk => [:lrat_entry4_lpid_latch, :clk]
  port :rst => [:lrat_entry4_lpid_latch, :rst]
  port :lrat_entry4_lpid_latch_act => [:lrat_entry4_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry4_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry4_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry4_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry4_lpid_latch, :sg]
  port :lrat_entry4_lpid_latch_delay_lclkr => [:lrat_entry4_lpid_latch, :delay_lclkr]
  port :lrat_entry4_lpid_latch_mpw1_b => [:lrat_entry4_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry4_lpid_latch, :mpw2_b]
  port :lrat_entry4_lpid_latch_scin => [:lrat_entry4_lpid_latch, :scin]
  port :lrat_entry4_lpid_d => [:lrat_entry4_lpid_latch, :din]
  port [:lrat_entry4_lpid_latch, :scout] => :lrat_entry4_lpid_latch_scout
  port [:lrat_entry4_lpid_latch, :dout] => :lrat_entry4_lpid_q

  instance :lrat_entry4_size_latch, TriRlmregP14
  port :vdd => [:lrat_entry4_size_latch, :vd]
  port :gnd => [:lrat_entry4_size_latch, :gd]
  port :clk => [:lrat_entry4_size_latch, :clk]
  port :rst => [:lrat_entry4_size_latch, :rst]
  port :lrat_entry4_size_latch_act => [:lrat_entry4_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry4_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry4_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry4_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry4_size_latch, :sg]
  port :lrat_entry4_size_latch_delay_lclkr => [:lrat_entry4_size_latch, :delay_lclkr]
  port :lrat_entry4_size_latch_mpw1_b => [:lrat_entry4_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry4_size_latch, :mpw2_b]
  port :lrat_entry4_size_latch_scin => [:lrat_entry4_size_latch, :scin]
  port :lrat_entry4_size_d => [:lrat_entry4_size_latch, :din]
  port [:lrat_entry4_size_latch, :scout] => :lrat_entry4_size_latch_scout
  port [:lrat_entry4_size_latch, :dout] => :lrat_entry4_size_q

  instance :lrat_entry4_cmpmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry4_cmpmask_latch, :vd]
  port :gnd => [:lrat_entry4_cmpmask_latch, :gd]
  port :clk => [:lrat_entry4_cmpmask_latch, :clk]
  port :rst => [:lrat_entry4_cmpmask_latch, :rst]
  port :lrat_entry4_cmpmask_latch_act => [:lrat_entry4_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry4_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry4_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry4_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry4_cmpmask_latch, :sg]
  port :lrat_entry4_cmpmask_latch_delay_lclkr => [:lrat_entry4_cmpmask_latch, :delay_lclkr]
  port :lrat_entry4_cmpmask_latch_mpw1_b => [:lrat_entry4_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry4_cmpmask_latch, :mpw2_b]
  port :lrat_entry4_cmpmask_latch_scin => [:lrat_entry4_cmpmask_latch, :scin]
  port :lrat_entry4_cmpmask_d => [:lrat_entry4_cmpmask_latch, :din]
  port [:lrat_entry4_cmpmask_latch, :scout] => :lrat_entry4_cmpmask_latch_scout
  port [:lrat_entry4_cmpmask_latch, :dout] => :lrat_entry4_cmpmask_q

  instance :lrat_entry4_xbitmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry4_xbitmask_latch, :vd]
  port :gnd => [:lrat_entry4_xbitmask_latch, :gd]
  port :clk => [:lrat_entry4_xbitmask_latch, :clk]
  port :rst => [:lrat_entry4_xbitmask_latch, :rst]
  port :lrat_entry4_xbitmask_latch_act => [:lrat_entry4_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry4_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry4_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry4_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry4_xbitmask_latch, :sg]
  port :lrat_entry4_xbitmask_latch_delay_lclkr => [:lrat_entry4_xbitmask_latch, :delay_lclkr]
  port :lrat_entry4_xbitmask_latch_mpw1_b => [:lrat_entry4_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry4_xbitmask_latch, :mpw2_b]
  port :lrat_entry4_xbitmask_latch_scin => [:lrat_entry4_xbitmask_latch, :scin]
  port :lrat_entry4_xbitmask_d => [:lrat_entry4_xbitmask_latch, :din]
  port [:lrat_entry4_xbitmask_latch, :scout] => :lrat_entry4_xbitmask_latch_scout
  port [:lrat_entry4_xbitmask_latch, :dout] => :lrat_entry4_xbitmask_q

  instance :lrat_entry5_valid_latch, TriRlmlatchP
  port :vdd => [:lrat_entry5_valid_latch, :vd]
  port :gnd => [:lrat_entry5_valid_latch, :gd]
  port :clk => [:lrat_entry5_valid_latch, :clk]
  port :rst => [:lrat_entry5_valid_latch, :rst]
  port :lrat_entry5_valid_latch_act => [:lrat_entry5_valid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry5_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry5_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry5_valid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry5_valid_latch, :sg]
  port :lrat_entry5_valid_latch_delay_lclkr => [:lrat_entry5_valid_latch, :delay_lclkr]
  port :lrat_entry5_valid_latch_mpw1_b => [:lrat_entry5_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry5_valid_latch, :mpw2_b]
  port :lrat_entry5_valid_latch_scin => [:lrat_entry5_valid_latch, :scin]
  port :lrat_entry5_valid_d => [:lrat_entry5_valid_latch, :din]
  port [:lrat_entry5_valid_latch, :scout] => :lrat_entry5_valid_latch_scout
  port [:lrat_entry5_valid_latch, :dout] => :lrat_entry5_valid_q

  instance :lrat_entry5_xbit_latch, TriRlmlatchP
  port :vdd => [:lrat_entry5_xbit_latch, :vd]
  port :gnd => [:lrat_entry5_xbit_latch, :gd]
  port :clk => [:lrat_entry5_xbit_latch, :clk]
  port :rst => [:lrat_entry5_xbit_latch, :rst]
  port :lrat_entry5_xbit_latch_act => [:lrat_entry5_xbit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry5_xbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry5_xbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry5_xbit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry5_xbit_latch, :sg]
  port :lrat_entry5_xbit_latch_delay_lclkr => [:lrat_entry5_xbit_latch, :delay_lclkr]
  port :lrat_entry5_xbit_latch_mpw1_b => [:lrat_entry5_xbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry5_xbit_latch, :mpw2_b]
  port :lrat_entry5_xbit_latch_scin => [:lrat_entry5_xbit_latch, :scin]
  port :lrat_entry5_xbit_d => [:lrat_entry5_xbit_latch, :din]
  port [:lrat_entry5_xbit_latch, :scout] => :lrat_entry5_xbit_latch_scout
  port [:lrat_entry5_xbit_latch, :dout] => :lrat_entry5_xbit_q

  instance :lrat_entry5_lpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry5_lpn_latch, :vd]
  port :gnd => [:lrat_entry5_lpn_latch, :gd]
  port :clk => [:lrat_entry5_lpn_latch, :clk]
  port :rst => [:lrat_entry5_lpn_latch, :rst]
  port :lrat_entry5_lpn_latch_act => [:lrat_entry5_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry5_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry5_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry5_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry5_lpn_latch, :sg]
  port :lrat_entry5_lpn_latch_delay_lclkr => [:lrat_entry5_lpn_latch, :delay_lclkr]
  port :lrat_entry5_lpn_latch_mpw1_b => [:lrat_entry5_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry5_lpn_latch, :mpw2_b]
  port :lrat_entry5_lpn_latch_scin => [:lrat_entry5_lpn_latch, :scin]
  port :lrat_entry5_lpn_d => [:lrat_entry5_lpn_latch, :din]
  port [:lrat_entry5_lpn_latch, :scout] => :lrat_entry5_lpn_latch_scout
  port [:lrat_entry5_lpn_latch, :dout] => :lrat_entry5_lpn_q

  instance :lrat_entry5_rpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry5_rpn_latch, :vd]
  port :gnd => [:lrat_entry5_rpn_latch, :gd]
  port :clk => [:lrat_entry5_rpn_latch, :clk]
  port :rst => [:lrat_entry5_rpn_latch, :rst]
  port :lrat_entry5_rpn_latch_act => [:lrat_entry5_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry5_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry5_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry5_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry5_rpn_latch, :sg]
  port :lrat_entry5_rpn_latch_delay_lclkr => [:lrat_entry5_rpn_latch, :delay_lclkr]
  port :lrat_entry5_rpn_latch_mpw1_b => [:lrat_entry5_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry5_rpn_latch, :mpw2_b]
  port :lrat_entry5_rpn_latch_scin => [:lrat_entry5_rpn_latch, :scin]
  port :lrat_entry5_rpn_d => [:lrat_entry5_rpn_latch, :din]
  port [:lrat_entry5_rpn_latch, :scout] => :lrat_entry5_rpn_latch_scout
  port [:lrat_entry5_rpn_latch, :dout] => :lrat_entry5_rpn_q

  instance :lrat_entry5_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_entry5_lpid_latch, :vd]
  port :gnd => [:lrat_entry5_lpid_latch, :gd]
  port :clk => [:lrat_entry5_lpid_latch, :clk]
  port :rst => [:lrat_entry5_lpid_latch, :rst]
  port :lrat_entry5_lpid_latch_act => [:lrat_entry5_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry5_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry5_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry5_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry5_lpid_latch, :sg]
  port :lrat_entry5_lpid_latch_delay_lclkr => [:lrat_entry5_lpid_latch, :delay_lclkr]
  port :lrat_entry5_lpid_latch_mpw1_b => [:lrat_entry5_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry5_lpid_latch, :mpw2_b]
  port :lrat_entry5_lpid_latch_scin => [:lrat_entry5_lpid_latch, :scin]
  port :lrat_entry5_lpid_d => [:lrat_entry5_lpid_latch, :din]
  port [:lrat_entry5_lpid_latch, :scout] => :lrat_entry5_lpid_latch_scout
  port [:lrat_entry5_lpid_latch, :dout] => :lrat_entry5_lpid_q

  instance :lrat_entry5_size_latch, TriRlmregP14
  port :vdd => [:lrat_entry5_size_latch, :vd]
  port :gnd => [:lrat_entry5_size_latch, :gd]
  port :clk => [:lrat_entry5_size_latch, :clk]
  port :rst => [:lrat_entry5_size_latch, :rst]
  port :lrat_entry5_size_latch_act => [:lrat_entry5_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry5_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry5_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry5_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry5_size_latch, :sg]
  port :lrat_entry5_size_latch_delay_lclkr => [:lrat_entry5_size_latch, :delay_lclkr]
  port :lrat_entry5_size_latch_mpw1_b => [:lrat_entry5_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry5_size_latch, :mpw2_b]
  port :lrat_entry5_size_latch_scin => [:lrat_entry5_size_latch, :scin]
  port :lrat_entry5_size_d => [:lrat_entry5_size_latch, :din]
  port [:lrat_entry5_size_latch, :scout] => :lrat_entry5_size_latch_scout
  port [:lrat_entry5_size_latch, :dout] => :lrat_entry5_size_q

  instance :lrat_entry5_cmpmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry5_cmpmask_latch, :vd]
  port :gnd => [:lrat_entry5_cmpmask_latch, :gd]
  port :clk => [:lrat_entry5_cmpmask_latch, :clk]
  port :rst => [:lrat_entry5_cmpmask_latch, :rst]
  port :lrat_entry5_cmpmask_latch_act => [:lrat_entry5_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry5_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry5_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry5_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry5_cmpmask_latch, :sg]
  port :lrat_entry5_cmpmask_latch_delay_lclkr => [:lrat_entry5_cmpmask_latch, :delay_lclkr]
  port :lrat_entry5_cmpmask_latch_mpw1_b => [:lrat_entry5_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry5_cmpmask_latch, :mpw2_b]
  port :lrat_entry5_cmpmask_latch_scin => [:lrat_entry5_cmpmask_latch, :scin]
  port :lrat_entry5_cmpmask_d => [:lrat_entry5_cmpmask_latch, :din]
  port [:lrat_entry5_cmpmask_latch, :scout] => :lrat_entry5_cmpmask_latch_scout
  port [:lrat_entry5_cmpmask_latch, :dout] => :lrat_entry5_cmpmask_q

  instance :lrat_entry5_xbitmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry5_xbitmask_latch, :vd]
  port :gnd => [:lrat_entry5_xbitmask_latch, :gd]
  port :clk => [:lrat_entry5_xbitmask_latch, :clk]
  port :rst => [:lrat_entry5_xbitmask_latch, :rst]
  port :lrat_entry5_xbitmask_latch_act => [:lrat_entry5_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry5_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry5_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry5_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry5_xbitmask_latch, :sg]
  port :lrat_entry5_xbitmask_latch_delay_lclkr => [:lrat_entry5_xbitmask_latch, :delay_lclkr]
  port :lrat_entry5_xbitmask_latch_mpw1_b => [:lrat_entry5_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry5_xbitmask_latch, :mpw2_b]
  port :lrat_entry5_xbitmask_latch_scin => [:lrat_entry5_xbitmask_latch, :scin]
  port :lrat_entry5_xbitmask_d => [:lrat_entry5_xbitmask_latch, :din]
  port [:lrat_entry5_xbitmask_latch, :scout] => :lrat_entry5_xbitmask_latch_scout
  port [:lrat_entry5_xbitmask_latch, :dout] => :lrat_entry5_xbitmask_q

  instance :lrat_entry6_valid_latch, TriRlmlatchP
  port :vdd => [:lrat_entry6_valid_latch, :vd]
  port :gnd => [:lrat_entry6_valid_latch, :gd]
  port :clk => [:lrat_entry6_valid_latch, :clk]
  port :rst => [:lrat_entry6_valid_latch, :rst]
  port :lrat_entry6_valid_latch_act => [:lrat_entry6_valid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry6_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry6_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry6_valid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry6_valid_latch, :sg]
  port :lrat_entry6_valid_latch_delay_lclkr => [:lrat_entry6_valid_latch, :delay_lclkr]
  port :lrat_entry6_valid_latch_mpw1_b => [:lrat_entry6_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry6_valid_latch, :mpw2_b]
  port :lrat_entry6_valid_latch_scin => [:lrat_entry6_valid_latch, :scin]
  port :lrat_entry6_valid_d => [:lrat_entry6_valid_latch, :din]
  port [:lrat_entry6_valid_latch, :scout] => :lrat_entry6_valid_latch_scout
  port [:lrat_entry6_valid_latch, :dout] => :lrat_entry6_valid_q

  instance :lrat_entry6_xbit_latch, TriRlmlatchP
  port :vdd => [:lrat_entry6_xbit_latch, :vd]
  port :gnd => [:lrat_entry6_xbit_latch, :gd]
  port :clk => [:lrat_entry6_xbit_latch, :clk]
  port :rst => [:lrat_entry6_xbit_latch, :rst]
  port :lrat_entry6_xbit_latch_act => [:lrat_entry6_xbit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry6_xbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry6_xbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry6_xbit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry6_xbit_latch, :sg]
  port :lrat_entry6_xbit_latch_delay_lclkr => [:lrat_entry6_xbit_latch, :delay_lclkr]
  port :lrat_entry6_xbit_latch_mpw1_b => [:lrat_entry6_xbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry6_xbit_latch, :mpw2_b]
  port :lrat_entry6_xbit_latch_scin => [:lrat_entry6_xbit_latch, :scin]
  port :lrat_entry6_xbit_d => [:lrat_entry6_xbit_latch, :din]
  port [:lrat_entry6_xbit_latch, :scout] => :lrat_entry6_xbit_latch_scout
  port [:lrat_entry6_xbit_latch, :dout] => :lrat_entry6_xbit_q

  instance :lrat_entry6_lpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry6_lpn_latch, :vd]
  port :gnd => [:lrat_entry6_lpn_latch, :gd]
  port :clk => [:lrat_entry6_lpn_latch, :clk]
  port :rst => [:lrat_entry6_lpn_latch, :rst]
  port :lrat_entry6_lpn_latch_act => [:lrat_entry6_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry6_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry6_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry6_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry6_lpn_latch, :sg]
  port :lrat_entry6_lpn_latch_delay_lclkr => [:lrat_entry6_lpn_latch, :delay_lclkr]
  port :lrat_entry6_lpn_latch_mpw1_b => [:lrat_entry6_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry6_lpn_latch, :mpw2_b]
  port :lrat_entry6_lpn_latch_scin => [:lrat_entry6_lpn_latch, :scin]
  port :lrat_entry6_lpn_d => [:lrat_entry6_lpn_latch, :din]
  port [:lrat_entry6_lpn_latch, :scout] => :lrat_entry6_lpn_latch_scout
  port [:lrat_entry6_lpn_latch, :dout] => :lrat_entry6_lpn_q

  instance :lrat_entry6_rpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry6_rpn_latch, :vd]
  port :gnd => [:lrat_entry6_rpn_latch, :gd]
  port :clk => [:lrat_entry6_rpn_latch, :clk]
  port :rst => [:lrat_entry6_rpn_latch, :rst]
  port :lrat_entry6_rpn_latch_act => [:lrat_entry6_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry6_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry6_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry6_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry6_rpn_latch, :sg]
  port :lrat_entry6_rpn_latch_delay_lclkr => [:lrat_entry6_rpn_latch, :delay_lclkr]
  port :lrat_entry6_rpn_latch_mpw1_b => [:lrat_entry6_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry6_rpn_latch, :mpw2_b]
  port :lrat_entry6_rpn_latch_scin => [:lrat_entry6_rpn_latch, :scin]
  port :lrat_entry6_rpn_d => [:lrat_entry6_rpn_latch, :din]
  port [:lrat_entry6_rpn_latch, :scout] => :lrat_entry6_rpn_latch_scout
  port [:lrat_entry6_rpn_latch, :dout] => :lrat_entry6_rpn_q

  instance :lrat_entry6_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_entry6_lpid_latch, :vd]
  port :gnd => [:lrat_entry6_lpid_latch, :gd]
  port :clk => [:lrat_entry6_lpid_latch, :clk]
  port :rst => [:lrat_entry6_lpid_latch, :rst]
  port :lrat_entry6_lpid_latch_act => [:lrat_entry6_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry6_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry6_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry6_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry6_lpid_latch, :sg]
  port :lrat_entry6_lpid_latch_delay_lclkr => [:lrat_entry6_lpid_latch, :delay_lclkr]
  port :lrat_entry6_lpid_latch_mpw1_b => [:lrat_entry6_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry6_lpid_latch, :mpw2_b]
  port :lrat_entry6_lpid_latch_scin => [:lrat_entry6_lpid_latch, :scin]
  port :lrat_entry6_lpid_d => [:lrat_entry6_lpid_latch, :din]
  port [:lrat_entry6_lpid_latch, :scout] => :lrat_entry6_lpid_latch_scout
  port [:lrat_entry6_lpid_latch, :dout] => :lrat_entry6_lpid_q

  instance :lrat_entry6_size_latch, TriRlmregP14
  port :vdd => [:lrat_entry6_size_latch, :vd]
  port :gnd => [:lrat_entry6_size_latch, :gd]
  port :clk => [:lrat_entry6_size_latch, :clk]
  port :rst => [:lrat_entry6_size_latch, :rst]
  port :lrat_entry6_size_latch_act => [:lrat_entry6_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry6_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry6_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry6_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry6_size_latch, :sg]
  port :lrat_entry6_size_latch_delay_lclkr => [:lrat_entry6_size_latch, :delay_lclkr]
  port :lrat_entry6_size_latch_mpw1_b => [:lrat_entry6_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry6_size_latch, :mpw2_b]
  port :lrat_entry6_size_latch_scin => [:lrat_entry6_size_latch, :scin]
  port :lrat_entry6_size_d => [:lrat_entry6_size_latch, :din]
  port [:lrat_entry6_size_latch, :scout] => :lrat_entry6_size_latch_scout
  port [:lrat_entry6_size_latch, :dout] => :lrat_entry6_size_q

  instance :lrat_entry6_cmpmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry6_cmpmask_latch, :vd]
  port :gnd => [:lrat_entry6_cmpmask_latch, :gd]
  port :clk => [:lrat_entry6_cmpmask_latch, :clk]
  port :rst => [:lrat_entry6_cmpmask_latch, :rst]
  port :lrat_entry6_cmpmask_latch_act => [:lrat_entry6_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry6_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry6_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry6_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry6_cmpmask_latch, :sg]
  port :lrat_entry6_cmpmask_latch_delay_lclkr => [:lrat_entry6_cmpmask_latch, :delay_lclkr]
  port :lrat_entry6_cmpmask_latch_mpw1_b => [:lrat_entry6_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry6_cmpmask_latch, :mpw2_b]
  port :lrat_entry6_cmpmask_latch_scin => [:lrat_entry6_cmpmask_latch, :scin]
  port :lrat_entry6_cmpmask_d => [:lrat_entry6_cmpmask_latch, :din]
  port [:lrat_entry6_cmpmask_latch, :scout] => :lrat_entry6_cmpmask_latch_scout
  port [:lrat_entry6_cmpmask_latch, :dout] => :lrat_entry6_cmpmask_q

  instance :lrat_entry6_xbitmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry6_xbitmask_latch, :vd]
  port :gnd => [:lrat_entry6_xbitmask_latch, :gd]
  port :clk => [:lrat_entry6_xbitmask_latch, :clk]
  port :rst => [:lrat_entry6_xbitmask_latch, :rst]
  port :lrat_entry6_xbitmask_latch_act => [:lrat_entry6_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry6_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry6_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry6_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry6_xbitmask_latch, :sg]
  port :lrat_entry6_xbitmask_latch_delay_lclkr => [:lrat_entry6_xbitmask_latch, :delay_lclkr]
  port :lrat_entry6_xbitmask_latch_mpw1_b => [:lrat_entry6_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry6_xbitmask_latch, :mpw2_b]
  port :lrat_entry6_xbitmask_latch_scin => [:lrat_entry6_xbitmask_latch, :scin]
  port :lrat_entry6_xbitmask_d => [:lrat_entry6_xbitmask_latch, :din]
  port [:lrat_entry6_xbitmask_latch, :scout] => :lrat_entry6_xbitmask_latch_scout
  port [:lrat_entry6_xbitmask_latch, :dout] => :lrat_entry6_xbitmask_q

  instance :lrat_entry7_valid_latch, TriRlmlatchP
  port :vdd => [:lrat_entry7_valid_latch, :vd]
  port :gnd => [:lrat_entry7_valid_latch, :gd]
  port :clk => [:lrat_entry7_valid_latch, :clk]
  port :rst => [:lrat_entry7_valid_latch, :rst]
  port :lrat_entry7_valid_latch_act => [:lrat_entry7_valid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry7_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry7_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry7_valid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry7_valid_latch, :sg]
  port :lrat_entry7_valid_latch_delay_lclkr => [:lrat_entry7_valid_latch, :delay_lclkr]
  port :lrat_entry7_valid_latch_mpw1_b => [:lrat_entry7_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry7_valid_latch, :mpw2_b]
  port :lrat_entry7_valid_latch_scin => [:lrat_entry7_valid_latch, :scin]
  port :lrat_entry7_valid_d => [:lrat_entry7_valid_latch, :din]
  port [:lrat_entry7_valid_latch, :scout] => :lrat_entry7_valid_latch_scout
  port [:lrat_entry7_valid_latch, :dout] => :lrat_entry7_valid_q

  instance :lrat_entry7_xbit_latch, TriRlmlatchP
  port :vdd => [:lrat_entry7_xbit_latch, :vd]
  port :gnd => [:lrat_entry7_xbit_latch, :gd]
  port :clk => [:lrat_entry7_xbit_latch, :clk]
  port :rst => [:lrat_entry7_xbit_latch, :rst]
  port :lrat_entry7_xbit_latch_act => [:lrat_entry7_xbit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry7_xbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry7_xbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry7_xbit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry7_xbit_latch, :sg]
  port :lrat_entry7_xbit_latch_delay_lclkr => [:lrat_entry7_xbit_latch, :delay_lclkr]
  port :lrat_entry7_xbit_latch_mpw1_b => [:lrat_entry7_xbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry7_xbit_latch, :mpw2_b]
  port :lrat_entry7_xbit_latch_scin => [:lrat_entry7_xbit_latch, :scin]
  port :lrat_entry7_xbit_d => [:lrat_entry7_xbit_latch, :din]
  port [:lrat_entry7_xbit_latch, :scout] => :lrat_entry7_xbit_latch_scout
  port [:lrat_entry7_xbit_latch, :dout] => :lrat_entry7_xbit_q

  instance :lrat_entry7_lpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry7_lpn_latch, :vd]
  port :gnd => [:lrat_entry7_lpn_latch, :gd]
  port :clk => [:lrat_entry7_lpn_latch, :clk]
  port :rst => [:lrat_entry7_lpn_latch, :rst]
  port :lrat_entry7_lpn_latch_act => [:lrat_entry7_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry7_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry7_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry7_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry7_lpn_latch, :sg]
  port :lrat_entry7_lpn_latch_delay_lclkr => [:lrat_entry7_lpn_latch, :delay_lclkr]
  port :lrat_entry7_lpn_latch_mpw1_b => [:lrat_entry7_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry7_lpn_latch, :mpw2_b]
  port :lrat_entry7_lpn_latch_scin => [:lrat_entry7_lpn_latch, :scin]
  port :lrat_entry7_lpn_d => [:lrat_entry7_lpn_latch, :din]
  port [:lrat_entry7_lpn_latch, :scout] => :lrat_entry7_lpn_latch_scout
  port [:lrat_entry7_lpn_latch, :dout] => :lrat_entry7_lpn_q

  instance :lrat_entry7_rpn_latch, TriRlmregP94
  port :vdd => [:lrat_entry7_rpn_latch, :vd]
  port :gnd => [:lrat_entry7_rpn_latch, :gd]
  port :clk => [:lrat_entry7_rpn_latch, :clk]
  port :rst => [:lrat_entry7_rpn_latch, :rst]
  port :lrat_entry7_rpn_latch_act => [:lrat_entry7_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry7_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry7_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry7_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry7_rpn_latch, :sg]
  port :lrat_entry7_rpn_latch_delay_lclkr => [:lrat_entry7_rpn_latch, :delay_lclkr]
  port :lrat_entry7_rpn_latch_mpw1_b => [:lrat_entry7_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry7_rpn_latch, :mpw2_b]
  port :lrat_entry7_rpn_latch_scin => [:lrat_entry7_rpn_latch, :scin]
  port :lrat_entry7_rpn_d => [:lrat_entry7_rpn_latch, :din]
  port [:lrat_entry7_rpn_latch, :scout] => :lrat_entry7_rpn_latch_scout
  port [:lrat_entry7_rpn_latch, :dout] => :lrat_entry7_rpn_q

  instance :lrat_entry7_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_entry7_lpid_latch, :vd]
  port :gnd => [:lrat_entry7_lpid_latch, :gd]
  port :clk => [:lrat_entry7_lpid_latch, :clk]
  port :rst => [:lrat_entry7_lpid_latch, :rst]
  port :lrat_entry7_lpid_latch_act => [:lrat_entry7_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry7_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry7_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry7_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry7_lpid_latch, :sg]
  port :lrat_entry7_lpid_latch_delay_lclkr => [:lrat_entry7_lpid_latch, :delay_lclkr]
  port :lrat_entry7_lpid_latch_mpw1_b => [:lrat_entry7_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry7_lpid_latch, :mpw2_b]
  port :lrat_entry7_lpid_latch_scin => [:lrat_entry7_lpid_latch, :scin]
  port :lrat_entry7_lpid_d => [:lrat_entry7_lpid_latch, :din]
  port [:lrat_entry7_lpid_latch, :scout] => :lrat_entry7_lpid_latch_scout
  port [:lrat_entry7_lpid_latch, :dout] => :lrat_entry7_lpid_q

  instance :lrat_entry7_size_latch, TriRlmregP14
  port :vdd => [:lrat_entry7_size_latch, :vd]
  port :gnd => [:lrat_entry7_size_latch, :gd]
  port :clk => [:lrat_entry7_size_latch, :clk]
  port :rst => [:lrat_entry7_size_latch, :rst]
  port :lrat_entry7_size_latch_act => [:lrat_entry7_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry7_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry7_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry7_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry7_size_latch, :sg]
  port :lrat_entry7_size_latch_delay_lclkr => [:lrat_entry7_size_latch, :delay_lclkr]
  port :lrat_entry7_size_latch_mpw1_b => [:lrat_entry7_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry7_size_latch, :mpw2_b]
  port :lrat_entry7_size_latch_scin => [:lrat_entry7_size_latch, :scin]
  port :lrat_entry7_size_d => [:lrat_entry7_size_latch, :din]
  port [:lrat_entry7_size_latch, :scout] => :lrat_entry7_size_latch_scout
  port [:lrat_entry7_size_latch, :dout] => :lrat_entry7_size_q

  instance :lrat_entry7_cmpmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry7_cmpmask_latch, :vd]
  port :gnd => [:lrat_entry7_cmpmask_latch, :gd]
  port :clk => [:lrat_entry7_cmpmask_latch, :clk]
  port :rst => [:lrat_entry7_cmpmask_latch, :rst]
  port :lrat_entry7_cmpmask_latch_act => [:lrat_entry7_cmpmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry7_cmpmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry7_cmpmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry7_cmpmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry7_cmpmask_latch, :sg]
  port :lrat_entry7_cmpmask_latch_delay_lclkr => [:lrat_entry7_cmpmask_latch, :delay_lclkr]
  port :lrat_entry7_cmpmask_latch_mpw1_b => [:lrat_entry7_cmpmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry7_cmpmask_latch, :mpw2_b]
  port :lrat_entry7_cmpmask_latch_scin => [:lrat_entry7_cmpmask_latch, :scin]
  port :lrat_entry7_cmpmask_d => [:lrat_entry7_cmpmask_latch, :din]
  port [:lrat_entry7_cmpmask_latch, :scout] => :lrat_entry7_cmpmask_latch_scout
  port [:lrat_entry7_cmpmask_latch, :dout] => :lrat_entry7_cmpmask_q

  instance :lrat_entry7_xbitmask_latch, TriRlmregP31
  port :vdd => [:lrat_entry7_xbitmask_latch, :vd]
  port :gnd => [:lrat_entry7_xbitmask_latch, :gd]
  port :clk => [:lrat_entry7_xbitmask_latch, :clk]
  port :rst => [:lrat_entry7_xbitmask_latch, :rst]
  port :lrat_entry7_xbitmask_latch_act => [:lrat_entry7_xbitmask_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_entry7_xbitmask_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_entry7_xbitmask_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_entry7_xbitmask_latch, :d_mode]
  port :pc_sg_0 => [:lrat_entry7_xbitmask_latch, :sg]
  port :lrat_entry7_xbitmask_latch_delay_lclkr => [:lrat_entry7_xbitmask_latch, :delay_lclkr]
  port :lrat_entry7_xbitmask_latch_mpw1_b => [:lrat_entry7_xbitmask_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_entry7_xbitmask_latch, :mpw2_b]
  port :lrat_entry7_xbitmask_latch_scin => [:lrat_entry7_xbitmask_latch, :scin]
  port :lrat_entry7_xbitmask_d => [:lrat_entry7_xbitmask_latch, :din]
  port [:lrat_entry7_xbitmask_latch, :scout] => :lrat_entry7_xbitmask_latch_scout
  port [:lrat_entry7_xbitmask_latch, :dout] => :lrat_entry7_xbitmask_q

  instance :lrat_datain_lpn_latch, TriRlmregP94
  port :vdd => [:lrat_datain_lpn_latch, :vd]
  port :gnd => [:lrat_datain_lpn_latch, :gd]
  port :clk => [:lrat_datain_lpn_latch, :clk]
  port :rst => [:lrat_datain_lpn_latch, :rst]
  port :lrat_datain_lpn_latch_act => [:lrat_datain_lpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_datain_lpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_datain_lpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_datain_lpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_datain_lpn_latch, :sg]
  port :lrat_datain_lpn_latch_delay_lclkr => [:lrat_datain_lpn_latch, :delay_lclkr]
  port :lrat_datain_lpn_latch_mpw1_b => [:lrat_datain_lpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_datain_lpn_latch, :mpw2_b]
  port :lrat_datain_lpn_latch_scin => [:lrat_datain_lpn_latch, :scin]
  port :lrat_datain_lpn_d => [:lrat_datain_lpn_latch, :din]
  port [:lrat_datain_lpn_latch, :scout] => :lrat_datain_lpn_latch_scout
  port [:lrat_datain_lpn_latch, :dout] => :lrat_datain_lpn_q

  instance :lrat_datain_rpn_latch, TriRlmregP94
  port :vdd => [:lrat_datain_rpn_latch, :vd]
  port :gnd => [:lrat_datain_rpn_latch, :gd]
  port :clk => [:lrat_datain_rpn_latch, :clk]
  port :rst => [:lrat_datain_rpn_latch, :rst]
  port :lrat_datain_rpn_latch_act => [:lrat_datain_rpn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_datain_rpn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_datain_rpn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_datain_rpn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_datain_rpn_latch, :sg]
  port :lrat_datain_rpn_latch_delay_lclkr => [:lrat_datain_rpn_latch, :delay_lclkr]
  port :lrat_datain_rpn_latch_mpw1_b => [:lrat_datain_rpn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_datain_rpn_latch, :mpw2_b]
  port :lrat_datain_rpn_latch_scin => [:lrat_datain_rpn_latch, :scin]
  port :lrat_datain_rpn_d => [:lrat_datain_rpn_latch, :din]
  port [:lrat_datain_rpn_latch, :scout] => :lrat_datain_rpn_latch_scout
  port [:lrat_datain_rpn_latch, :dout] => :lrat_datain_rpn_q

  instance :lrat_datain_lpid_latch, TriRlmregP16
  port :vdd => [:lrat_datain_lpid_latch, :vd]
  port :gnd => [:lrat_datain_lpid_latch, :gd]
  port :clk => [:lrat_datain_lpid_latch, :clk]
  port :rst => [:lrat_datain_lpid_latch, :rst]
  port :lrat_datain_lpid_latch_act => [:lrat_datain_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_datain_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_datain_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_datain_lpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_datain_lpid_latch, :sg]
  port :lrat_datain_lpid_latch_delay_lclkr => [:lrat_datain_lpid_latch, :delay_lclkr]
  port :lrat_datain_lpid_latch_mpw1_b => [:lrat_datain_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_datain_lpid_latch, :mpw2_b]
  port :lrat_datain_lpid_latch_scin => [:lrat_datain_lpid_latch, :scin]
  port :lrat_datain_lpid_d => [:lrat_datain_lpid_latch, :din]
  port [:lrat_datain_lpid_latch, :scout] => :lrat_datain_lpid_latch_scout
  port [:lrat_datain_lpid_latch, :dout] => :lrat_datain_lpid_q

  instance :lrat_datain_size_latch, TriRlmregP14
  port :vdd => [:lrat_datain_size_latch, :vd]
  port :gnd => [:lrat_datain_size_latch, :gd]
  port :clk => [:lrat_datain_size_latch, :clk]
  port :rst => [:lrat_datain_size_latch, :rst]
  port :lrat_datain_size_latch_act => [:lrat_datain_size_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_datain_size_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_datain_size_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_datain_size_latch, :d_mode]
  port :pc_sg_0 => [:lrat_datain_size_latch, :sg]
  port :lrat_datain_size_latch_delay_lclkr => [:lrat_datain_size_latch, :delay_lclkr]
  port :lrat_datain_size_latch_mpw1_b => [:lrat_datain_size_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_datain_size_latch, :mpw2_b]
  port :lrat_datain_size_latch_scin => [:lrat_datain_size_latch, :scin]
  port :lrat_datain_size_d => [:lrat_datain_size_latch, :din]
  port [:lrat_datain_size_latch, :scout] => :lrat_datain_size_latch_scout
  port [:lrat_datain_size_latch, :dout] => :lrat_datain_size_q

  instance :lrat_datain_valid_latch, TriRlmlatchP
  port :vdd => [:lrat_datain_valid_latch, :vd]
  port :gnd => [:lrat_datain_valid_latch, :gd]
  port :clk => [:lrat_datain_valid_latch, :clk]
  port :rst => [:lrat_datain_valid_latch, :rst]
  port :lrat_datain_valid_latch_act => [:lrat_datain_valid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_datain_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_datain_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_datain_valid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_datain_valid_latch, :sg]
  port :lrat_datain_valid_latch_delay_lclkr => [:lrat_datain_valid_latch, :delay_lclkr]
  port :lrat_datain_valid_latch_mpw1_b => [:lrat_datain_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_datain_valid_latch, :mpw2_b]
  port :lrat_datain_valid_latch_scin => [:lrat_datain_valid_latch, :scin]
  port :lrat_datain_valid_d => [:lrat_datain_valid_latch, :din]
  port [:lrat_datain_valid_latch, :scout] => :lrat_datain_valid_latch_scout
  port [:lrat_datain_valid_latch, :dout] => :lrat_datain_valid_q

  instance :lrat_datain_xbit_latch, TriRlmlatchP
  port :vdd => [:lrat_datain_xbit_latch, :vd]
  port :gnd => [:lrat_datain_xbit_latch, :gd]
  port :clk => [:lrat_datain_xbit_latch, :clk]
  port :rst => [:lrat_datain_xbit_latch, :rst]
  port :lrat_datain_xbit_latch_act => [:lrat_datain_xbit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_datain_xbit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_datain_xbit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_datain_xbit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_datain_xbit_latch, :sg]
  port :lrat_datain_xbit_latch_delay_lclkr => [:lrat_datain_xbit_latch, :delay_lclkr]
  port :lrat_datain_xbit_latch_mpw1_b => [:lrat_datain_xbit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_datain_xbit_latch, :mpw2_b]
  port :lrat_datain_xbit_latch_scin => [:lrat_datain_xbit_latch, :scin]
  port :lrat_datain_xbit_d => [:lrat_datain_xbit_latch, :din]
  port [:lrat_datain_xbit_latch, :scout] => :lrat_datain_xbit_latch_scout
  port [:lrat_datain_xbit_latch, :dout] => :lrat_datain_xbit_q

  instance :lrat_mas1_v_latch, TriRlmlatchP
  port :vdd => [:lrat_mas1_v_latch, :vd]
  port :gnd => [:lrat_mas1_v_latch, :gd]
  port :clk => [:lrat_mas1_v_latch, :clk]
  port :rst => [:lrat_mas1_v_latch, :rst]
  port :lrat_mas1_v_latch_act => [:lrat_mas1_v_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas1_v_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas1_v_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas1_v_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas1_v_latch, :sg]
  port :lrat_mas1_v_latch_delay_lclkr => [:lrat_mas1_v_latch, :delay_lclkr]
  port :lrat_mas1_v_latch_mpw1_b => [:lrat_mas1_v_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas1_v_latch, :mpw2_b]
  port :lrat_mas1_v_latch_scin => [:lrat_mas1_v_latch, :scin]
  port :lrat_mas1_v_d => [:lrat_mas1_v_latch, :din]
  port [:lrat_mas1_v_latch, :scout] => :lrat_mas1_v_latch_scout
  port [:lrat_mas1_v_latch, :dout] => :lrat_mas1_v_q

  instance :lrat_mmucr3_x_latch, TriRlmlatchP
  port :vdd => [:lrat_mmucr3_x_latch, :vd]
  port :gnd => [:lrat_mmucr3_x_latch, :gd]
  port :clk => [:lrat_mmucr3_x_latch, :clk]
  port :rst => [:lrat_mmucr3_x_latch, :rst]
  port :lrat_mmucr3_x_latch_act => [:lrat_mmucr3_x_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mmucr3_x_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mmucr3_x_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mmucr3_x_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mmucr3_x_latch, :sg]
  port :lrat_mmucr3_x_latch_delay_lclkr => [:lrat_mmucr3_x_latch, :delay_lclkr]
  port :lrat_mmucr3_x_latch_mpw1_b => [:lrat_mmucr3_x_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mmucr3_x_latch, :mpw2_b]
  port :lrat_mmucr3_x_latch_scin => [:lrat_mmucr3_x_latch, :scin]
  port :lrat_mmucr3_x_d => [:lrat_mmucr3_x_latch, :din]
  port [:lrat_mmucr3_x_latch, :scout] => :lrat_mmucr3_x_latch_scout
  port [:lrat_mmucr3_x_latch, :dout] => :lrat_mmucr3_x_q

  instance :lrat_mas1_tsize_latch, TriRlmregP14
  port :vdd => [:lrat_mas1_tsize_latch, :vd]
  port :gnd => [:lrat_mas1_tsize_latch, :gd]
  port :clk => [:lrat_mas1_tsize_latch, :clk]
  port :rst => [:lrat_mas1_tsize_latch, :rst]
  port :lrat_mas1_tsize_latch_act => [:lrat_mas1_tsize_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas1_tsize_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas1_tsize_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas1_tsize_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas1_tsize_latch, :sg]
  port :lrat_mas1_tsize_latch_delay_lclkr => [:lrat_mas1_tsize_latch, :delay_lclkr]
  port :lrat_mas1_tsize_latch_mpw1_b => [:lrat_mas1_tsize_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas1_tsize_latch, :mpw2_b]
  port :lrat_mas1_tsize_latch_scin => [:lrat_mas1_tsize_latch, :scin]
  port :lrat_mas1_tsize_d => [:lrat_mas1_tsize_latch, :din]
  port [:lrat_mas1_tsize_latch, :scout] => :lrat_mas1_tsize_latch_scout
  port [:lrat_mas1_tsize_latch, :dout] => :lrat_mas1_tsize_q

  instance :lrat_mas2_epn_latch, TriRlmregP69
  port :vdd => [:lrat_mas2_epn_latch, :vd]
  port :gnd => [:lrat_mas2_epn_latch, :gd]
  port :clk => [:lrat_mas2_epn_latch, :clk]
  port :rst => [:lrat_mas2_epn_latch, :rst]
  port :lrat_mas2_epn_latch_act => [:lrat_mas2_epn_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas2_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas2_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas2_epn_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas2_epn_latch, :sg]
  port :lrat_mas2_epn_latch_delay_lclkr => [:lrat_mas2_epn_latch, :delay_lclkr]
  port :lrat_mas2_epn_latch_mpw1_b => [:lrat_mas2_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas2_epn_latch, :mpw2_b]
  port :lrat_mas2_epn_latch_scin => [:lrat_mas2_epn_latch, :scin]
  port :lrat_mas2_epn_d => [:lrat_mas2_epn_latch, :din]
  port [:lrat_mas2_epn_latch, :scout] => :lrat_mas2_epn_latch_scout
  port [:lrat_mas2_epn_latch, :dout] => :lrat_mas2_epn_q

  instance :lrat_mas3_rpnl_latch, TriRlmregP30
  port :vdd => [:lrat_mas3_rpnl_latch, :vd]
  port :gnd => [:lrat_mas3_rpnl_latch, :gd]
  port :clk => [:lrat_mas3_rpnl_latch, :clk]
  port :rst => [:lrat_mas3_rpnl_latch, :rst]
  port :lrat_mas3_rpnl_latch_act => [:lrat_mas3_rpnl_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas3_rpnl_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas3_rpnl_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas3_rpnl_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas3_rpnl_latch, :sg]
  port :lrat_mas3_rpnl_latch_delay_lclkr => [:lrat_mas3_rpnl_latch, :delay_lclkr]
  port :lrat_mas3_rpnl_latch_mpw1_b => [:lrat_mas3_rpnl_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas3_rpnl_latch, :mpw2_b]
  port :lrat_mas3_rpnl_latch_scin => [:lrat_mas3_rpnl_latch, :scin]
  port :lrat_mas3_rpnl_d => [:lrat_mas3_rpnl_latch, :din]
  port [:lrat_mas3_rpnl_latch, :scout] => :lrat_mas3_rpnl_latch_scout
  port [:lrat_mas3_rpnl_latch, :dout] => :lrat_mas3_rpnl_q

  instance :lrat_mas7_rpnu_latch, TriRlmregP15
  port :vdd => [:lrat_mas7_rpnu_latch, :vd]
  port :gnd => [:lrat_mas7_rpnu_latch, :gd]
  port :clk => [:lrat_mas7_rpnu_latch, :clk]
  port :rst => [:lrat_mas7_rpnu_latch, :rst]
  port :lrat_mas7_rpnu_latch_act => [:lrat_mas7_rpnu_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas7_rpnu_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas7_rpnu_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas7_rpnu_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas7_rpnu_latch, :sg]
  port :lrat_mas7_rpnu_latch_delay_lclkr => [:lrat_mas7_rpnu_latch, :delay_lclkr]
  port :lrat_mas7_rpnu_latch_mpw1_b => [:lrat_mas7_rpnu_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas7_rpnu_latch, :mpw2_b]
  port :lrat_mas7_rpnu_latch_scin => [:lrat_mas7_rpnu_latch, :scin]
  port :lrat_mas7_rpnu_d => [:lrat_mas7_rpnu_latch, :din]
  port [:lrat_mas7_rpnu_latch, :scout] => :lrat_mas7_rpnu_latch_scout
  port [:lrat_mas7_rpnu_latch, :dout] => :lrat_mas7_rpnu_q

  instance :lrat_mas8_tlpid_latch, TriRlmregP16
  port :vdd => [:lrat_mas8_tlpid_latch, :vd]
  port :gnd => [:lrat_mas8_tlpid_latch, :gd]
  port :clk => [:lrat_mas8_tlpid_latch, :clk]
  port :rst => [:lrat_mas8_tlpid_latch, :rst]
  port :lrat_mas8_tlpid_latch_act => [:lrat_mas8_tlpid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas8_tlpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas8_tlpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas8_tlpid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas8_tlpid_latch, :sg]
  port :lrat_mas8_tlpid_latch_delay_lclkr => [:lrat_mas8_tlpid_latch, :delay_lclkr]
  port :lrat_mas8_tlpid_latch_mpw1_b => [:lrat_mas8_tlpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas8_tlpid_latch, :mpw2_b]
  port :lrat_mas8_tlpid_latch_scin => [:lrat_mas8_tlpid_latch, :scin]
  port :lrat_mas8_tlpid_d => [:lrat_mas8_tlpid_latch, :din]
  port [:lrat_mas8_tlpid_latch, :scout] => :lrat_mas8_tlpid_latch_scout
  port [:lrat_mas8_tlpid_latch, :dout] => :lrat_mas8_tlpid_q

  instance :lrat_mas_thdid_latch, TriRlmregP13
  port :vdd => [:lrat_mas_thdid_latch, :vd]
  port :gnd => [:lrat_mas_thdid_latch, :gd]
  port :clk => [:lrat_mas_thdid_latch, :clk]
  port :rst => [:lrat_mas_thdid_latch, :rst]
  port :lrat_mas_thdid_latch_act => [:lrat_mas_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas_thdid_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas_thdid_latch, :sg]
  port :lrat_mas_thdid_latch_delay_lclkr => [:lrat_mas_thdid_latch, :delay_lclkr]
  port :lrat_mas_thdid_latch_mpw1_b => [:lrat_mas_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas_thdid_latch, :mpw2_b]
  port :lrat_mas_thdid_latch_scin => [:lrat_mas_thdid_latch, :scin]
  port :lrat_mas_thdid_d => [:lrat_mas_thdid_latch, :din]
  port [:lrat_mas_thdid_latch, :scout] => :lrat_mas_thdid_latch_scout
  port [:lrat_mas_thdid_latch, :dout] => :lrat_mas_thdid_q

  instance :lrat_mas_tlbre_latch, TriRlmlatchP
  port :vdd => [:lrat_mas_tlbre_latch, :vd]
  port :gnd => [:lrat_mas_tlbre_latch, :gd]
  port :clk => [:lrat_mas_tlbre_latch, :clk]
  port :rst => [:lrat_mas_tlbre_latch, :rst]
  port :lrat_mas_tlbre_latch_act => [:lrat_mas_tlbre_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas_tlbre_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas_tlbre_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas_tlbre_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas_tlbre_latch, :sg]
  port :lrat_mas_tlbre_latch_delay_lclkr => [:lrat_mas_tlbre_latch, :delay_lclkr]
  port :lrat_mas_tlbre_latch_mpw1_b => [:lrat_mas_tlbre_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas_tlbre_latch, :mpw2_b]
  port :lrat_mas_tlbre_latch_scin => [:lrat_mas_tlbre_latch, :scin]
  port :lrat_mas_tlbre_d => [:lrat_mas_tlbre_latch, :din]
  port [:lrat_mas_tlbre_latch, :scout] => :lrat_mas_tlbre_latch_scout
  port [:lrat_mas_tlbre_latch, :dout] => :lrat_mas_tlbre_q

  instance :lrat_mas_tlbsx_hit_latch, TriRlmlatchP
  port :vdd => [:lrat_mas_tlbsx_hit_latch, :vd]
  port :gnd => [:lrat_mas_tlbsx_hit_latch, :gd]
  port :clk => [:lrat_mas_tlbsx_hit_latch, :clk]
  port :rst => [:lrat_mas_tlbsx_hit_latch, :rst]
  port :lrat_mas_tlbsx_hit_latch_act => [:lrat_mas_tlbsx_hit_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas_tlbsx_hit_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas_tlbsx_hit_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas_tlbsx_hit_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas_tlbsx_hit_latch, :sg]
  port :lrat_mas_tlbsx_hit_latch_delay_lclkr => [:lrat_mas_tlbsx_hit_latch, :delay_lclkr]
  port :lrat_mas_tlbsx_hit_latch_mpw1_b => [:lrat_mas_tlbsx_hit_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas_tlbsx_hit_latch, :mpw2_b]
  port :lrat_mas_tlbsx_hit_latch_scin => [:lrat_mas_tlbsx_hit_latch, :scin]
  port :lrat_mas_tlbsx_hit_d => [:lrat_mas_tlbsx_hit_latch, :din]
  port [:lrat_mas_tlbsx_hit_latch, :scout] => :lrat_mas_tlbsx_hit_latch_scout
  port [:lrat_mas_tlbsx_hit_latch, :dout] => :lrat_mas_tlbsx_hit_q

  instance :lrat_mas_tlbsx_miss_latch, TriRlmlatchP
  port :vdd => [:lrat_mas_tlbsx_miss_latch, :vd]
  port :gnd => [:lrat_mas_tlbsx_miss_latch, :gd]
  port :clk => [:lrat_mas_tlbsx_miss_latch, :clk]
  port :rst => [:lrat_mas_tlbsx_miss_latch, :rst]
  port :lrat_mas_tlbsx_miss_latch_act => [:lrat_mas_tlbsx_miss_latch, :act]
  port :pc_func_slp_sl_force => [:lrat_mas_tlbsx_miss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:lrat_mas_tlbsx_miss_latch, :thold_b]
  port :lcb_d_mode_dc => [:lrat_mas_tlbsx_miss_latch, :d_mode]
  port :pc_sg_0 => [:lrat_mas_tlbsx_miss_latch, :sg]
  port :lrat_mas_tlbsx_miss_latch_delay_lclkr => [:lrat_mas_tlbsx_miss_latch, :delay_lclkr]
  port :lrat_mas_tlbsx_miss_latch_mpw1_b => [:lrat_mas_tlbsx_miss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:lrat_mas_tlbsx_miss_latch, :mpw2_b]
  port :lrat_mas_tlbsx_miss_latch_scin => [:lrat_mas_tlbsx_miss_latch, :scin]
  port :lrat_mas_tlbsx_miss_d => [:lrat_mas_tlbsx_miss_latch, :din]
  port [:lrat_mas_tlbsx_miss_latch, :scout] => :lrat_mas_tlbsx_miss_latch_scout
  port [:lrat_mas_tlbsx_miss_latch, :dout] => :lrat_mas_tlbsx_miss_q

  instance :perv_2to1_reg, TriPlat12
  port :vdd => [:perv_2to1_reg, :vd]
  port :gnd => [:perv_2to1_reg, :gd]
  port :clk => [:perv_2to1_reg, :clk]
  port :rst => [:perv_2to1_reg, :rst]
  port :tc_ccflush_dc => [:perv_2to1_reg, :flush]
  port :perv_2to1_reg_din => [:perv_2to1_reg, :din]
  port [:perv_2to1_reg, :q] => :perv_2to1_reg_q

  instance :perv_1to0_reg, TriPlat12
  port :vdd => [:perv_1to0_reg, :vd]
  port :gnd => [:perv_1to0_reg, :gd]
  port :clk => [:perv_1to0_reg, :clk]
  port :rst => [:perv_1to0_reg, :rst]
  port :tc_ccflush_dc => [:perv_1to0_reg, :flush]
  port :perv_1to0_reg_din => [:perv_1to0_reg, :din]
  port [:perv_1to0_reg, :q] => :perv_1to0_reg_q

  instance :perv_lcbor_func_sl, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_lcbor_func_sl, :clkoff_b]
  port :pc_func_sl_thold_0 => [:perv_lcbor_func_sl, :thold]
  port :pc_sg_0 => [:perv_lcbor_func_sl, :sg]
  port :lcb_act_dis_dc => [:perv_lcbor_func_sl, :act_dis]
  port [:perv_lcbor_func_sl, :force_t] => :pc_func_sl_force
  port [:perv_lcbor_func_sl, :thold_b] => :pc_func_sl_thold_0_b

  instance :perv_lcbor_func_slp_sl, TriLcbor
  port :lcb_clkoff_dc_b => [:perv_lcbor_func_slp_sl, :clkoff_b]
  port :pc_func_slp_sl_thold_0 => [:perv_lcbor_func_slp_sl, :thold]
  port :pc_sg_0 => [:perv_lcbor_func_slp_sl, :sg]
  port :lcb_act_dis_dc => [:perv_lcbor_func_slp_sl, :act_dis]
  port [:perv_lcbor_func_slp_sl, :force_t] => :pc_func_slp_sl_force
  port [:perv_lcbor_func_slp_sl, :thold_b] => :pc_func_slp_sl_thold_0_b

  behavior do
    tiup <= lit(1, width: 1)
    lrat_tag1_size_d <= mux((tlb_tag0_addr_cap == lit(1, width: 1)), tlb_tag0_size, lrat_tag1_size_q)
    _lrat_tag1_lpn_d_1 = (((tlb_tag0_addr_cap == lit(1, width: 1)) & (tlb_tag0_thdid[3] == lit(1, width: 1))) & (tlb_tag0_type[1] == lit(1, width: 1)))
    _lrat_tag1_lpn_d_2 = (((tlb_tag0_addr_cap == lit(1, width: 1)) & (tlb_tag0_thdid[2] == lit(1, width: 1))) & (tlb_tag0_type[1] == lit(1, width: 1)))
    _lrat_tag1_lpn_d_3 = mux(_lrat_tag1_lpn_d_1, cat(mas7_0_rpnu, mas3_0_rpnl), mux(_lrat_tag1_lpn_d_2, cat(mas7_1_rpnu, mas3_1_rpnl), lrat_tag1_lpn_q))
    _lrat_tag1_lpn_d_4 = mux(((tlb_tag0_addr_cap == lit(1, width: 1)) & (tlb_tag0_type[0] == lit(1, width: 1))), pte_tag0_lpn, _lrat_tag1_lpn_d_3)
    lrat_tag1_lpn_d <= mux(((tlb_tag0_addr_cap == lit(1, width: 1)) & (tlb_tag0_type[5] == lit(1, width: 1))), tlb_tag0_epn, _lrat_tag1_lpn_d_4)
    _lrat_tag1_lpid_d_5 = mux(((tlb_tag0_addr_cap == lit(1, width: 1)) & (tlb_tag0_type[0] == lit(1, width: 1))), pte_tag0_lpid, mux(_lrat_tag1_lpn_d_1, mas8_0_tlpid, mux(_lrat_tag1_lpn_d_2, mas8_1_tlpid, lrat_tag1_lpid_q)))
    lrat_tag1_lpid_d <= mux(((tlb_tag0_addr_cap == lit(1, width: 1)) & (tlb_tag0_type[5] == lit(1, width: 1))), tlb_tag0_lpid, _lrat_tag1_lpid_d_5)
    ex4_valid_d <= (tlb_ctl_ex3_valid & (~xu_ex3_flush))
    ex4_ttype_d <= tlb_ctl_ex3_ttype
    ex4_hv_state_d <= tlb_ctl_ex3_hv_state
    addr_enable <= tlb_addr_cap_q[1]
    lpid_enable <= tlb_addr_cap_q[1]
    lrat_tag2_lpn_d <= lrat_tag1_lpn_q
    lrat_tag2_matchline_d <= lrat_tag1_matchline
    lrat_tag2_size_d <= lrat_tag1_size_q
    _lrat_tag2_entry_size_d_6 = ((lrat_entry0_size_q & matchline_comb0_match.replicate(4)) | (lrat_entry1_size_q & matchline_comb1_match.replicate(4)))
    _lrat_tag2_entry_size_d_7 = ((_lrat_tag2_entry_size_d_6 | (lrat_entry2_size_q & matchline_comb2_match.replicate(4))) | (lrat_entry3_size_q & matchline_comb3_match.replicate(4)))
    _lrat_tag2_entry_size_d_8 = ((_lrat_tag2_entry_size_d_7 | (lrat_entry4_size_q & matchline_comb4_match.replicate(4))) | (lrat_entry5_size_q & matchline_comb5_match.replicate(4)))
    lrat_tag2_entry_size_d <= ((_lrat_tag2_entry_size_d_8 | (lrat_entry6_size_q & matchline_comb6_match.replicate(4))) | (lrat_entry7_size_q & matchline_comb7_match.replicate(4)))
    ex5_valid_d <= (ex4_valid_q & (~xu_ex4_flush))
    ex5_ttype_d <= ex4_ttype_q
    ex5_esel_d <= ((mas0_0_esel & ex4_valid_q[1].replicate(3)) | (mas0_1_esel & ex4_valid_q[0].replicate(3)))
    ex5_atsel_d <= ((mas0_0_atsel & ex4_valid_q[1]) | (mas0_1_atsel & ex4_valid_q[0]))
    ex5_hes_d <= ((mas0_0_hes & ex4_valid_q[1]) | (mas0_1_hes & ex4_valid_q[0]))
    ex5_wq_d <= ((mas0_0_wq & ex4_valid_q[1].replicate(2)) | (mas0_1_wq & ex4_valid_q[0].replicate(2)))
    ex5_hv_state_d <= ex4_hv_state_q
    lrat_tag3_lpn_d <= lrat_tag2_lpn_q
    _multihit_9 = (((lrat_tag2_matchline_q == lit(0, width: 8)) | (lrat_tag2_matchline_q == lit(128, width: 8))) | (lrat_tag2_matchline_q == lit(64, width: 8)))
    _multihit_10 = ((_multihit_9 | (lrat_tag2_matchline_q == lit(32, width: 8))) | (lrat_tag2_matchline_q == lit(16, width: 8)))
    _multihit_11 = ((_multihit_10 | (lrat_tag2_matchline_q == lit(8, width: 8))) | (lrat_tag2_matchline_q == lit(4, width: 8)))
    _multihit_12 = ((_multihit_11 | (lrat_tag2_matchline_q == lit(2, width: 8))) | (lrat_tag2_matchline_q == lit(1, width: 8)))
    multihit <= (~_multihit_12)
    lrat_tag3_hit_entry_d <= case_expr(lrat_tag2_matchline_q, {
      64 => lit(1, width: 3),
      32 => lit(2, width: 3),
      16 => lit(3, width: 3),
      8 => lit(4, width: 3),
      4 => lit(5, width: 3),
      2 => lit(6, width: 3),
      1 => lit(7, width: 3)
    }, default: lit(0, width: 3), width: 3)
    _lrat_tag2_size_gt_entry_size_13 = (((lrat_tag2_size_q == lit(7, width: 4)) & (lrat_tag2_entry_size_q == lit(5, width: 4))) | ((lrat_tag2_size_q == lit(10, width: 4)) & (lrat_tag2_entry_size_q == lit(5, width: 4))))
    _lrat_tag2_size_gt_entry_size_14 = (_lrat_tag2_size_gt_entry_size_13 | ((lrat_tag2_size_q == lit(10, width: 4)) & (lrat_tag2_entry_size_q == lit(7, width: 4))))
    lrat_tag2_size_gt_entry_size <= (_lrat_tag2_size_gt_entry_size_14 | ((lrat_tag2_size_q == lit(10, width: 4)) & (lrat_tag2_entry_size_q == lit(9, width: 4))))
    _lrat_supp_pgsize_15 = (((lrat_tag2_entry_size_q == lit(5, width: 4)) | (lrat_tag2_entry_size_q == lit(7, width: 4))) | (lrat_tag2_entry_size_q == lit(9, width: 4)))
    _lrat_supp_pgsize_16 = ((_lrat_supp_pgsize_15 | (lrat_tag2_entry_size_q == lit(10, width: 4))) | (lrat_tag2_entry_size_q == lit(11, width: 4)))
    _lrat_supp_pgsize_17 = ((_lrat_supp_pgsize_16 | (lrat_tag2_entry_size_q == lit(12, width: 4))) | (lrat_tag2_entry_size_q == lit(14, width: 4)))
    lrat_supp_pgsize <= (_lrat_supp_pgsize_17 | (lrat_tag2_entry_size_q == lit(15, width: 4)))
    ex6_valid_d <= (ex5_valid_q & (~xu_ex5_flush))
    ex6_ttype_d <= ex5_ttype_q
    ex6_esel_d <= ex5_esel_q
    ex6_atsel_d <= ex5_atsel_q
    ex6_hes_d <= ex5_hes_q
    ex6_wq_d <= ex5_wq_q
    ex6_hv_state_d <= ex5_hv_state_q
    lrat_tag4_lpn_d <= lrat_tag3_lpn_q
    lrat_tag4_rpn_d <= lrat_tag3_rpn_q
    lrat_tag4_hit_status_d <= lrat_tag3_hit_status_q
    lrat_tag4_hit_entry_d <= lrat_tag3_hit_entry_q
    lrat_datain_lpn_d <= mux((ex5_valid_q[1] == lit(1, width: 1)), mas2_0_epn[29..8], mux((ex5_valid_q[0] == lit(1, width: 1)), mas2_1_epn[29..8], lrat_datain_lpn_q))
    lrat_datain_lpid_d <= mux((ex5_valid_q[1] == lit(1, width: 1)), mas8_0_tlpid, mux((ex5_valid_q[0] == lit(1, width: 1)), mas8_1_tlpid, lrat_datain_lpid_q))
    lrat_datain_size_d <= mux((ex5_valid_q[1] == lit(1, width: 1)), mas1_0_tsize, mux((ex5_valid_q[0] == lit(1, width: 1)), mas1_1_tsize, lrat_datain_size_q))
    lrat_datain_valid_d <= mux((ex5_valid_q[1] == lit(1, width: 1)), mas1_0_v, mux((ex5_valid_q[0] == lit(1, width: 1)), mas1_1_v, lrat_datain_valid_q))
    lrat_datain_xbit_d <= mux((ex5_valid_q[1] == lit(1, width: 1)), mmucr3_0_x, mux((ex5_valid_q[0] == lit(1, width: 1)), mmucr3_1_x, lrat_datain_xbit_q))
    _lrat_mmucr3_x_d_18 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(7, width: 3))), lrat_entry7_xbit_q, lrat_mmucr3_x_q)
    _lrat_mmucr3_x_d_19 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(6, width: 3))), lrat_entry6_xbit_q, _lrat_mmucr3_x_d_18)
    _lrat_mmucr3_x_d_20 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(5, width: 3))), lrat_entry5_xbit_q, _lrat_mmucr3_x_d_19)
    _lrat_mmucr3_x_d_21 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(4, width: 3))), lrat_entry4_xbit_q, _lrat_mmucr3_x_d_20)
    _lrat_mmucr3_x_d_22 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(3, width: 3))), lrat_entry3_xbit_q, _lrat_mmucr3_x_d_21)
    _lrat_mmucr3_x_d_23 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(2, width: 3))), lrat_entry2_xbit_q, _lrat_mmucr3_x_d_22)
    _lrat_mmucr3_x_d_24 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(1, width: 3))), lrat_entry1_xbit_q, _lrat_mmucr3_x_d_23)
    lrat_mmucr3_x_d <= mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(0, width: 3))), lrat_entry0_xbit_q, _lrat_mmucr3_x_d_24)
    _lrat_mas1_v_d_25 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(7, width: 3))), lrat_entry7_valid_q, lrat_mas1_v_q)
    _lrat_mas1_v_d_26 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(6, width: 3))), lrat_entry6_valid_q, _lrat_mas1_v_d_25)
    _lrat_mas1_v_d_27 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(5, width: 3))), lrat_entry5_valid_q, _lrat_mas1_v_d_26)
    _lrat_mas1_v_d_28 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(4, width: 3))), lrat_entry4_valid_q, _lrat_mas1_v_d_27)
    _lrat_mas1_v_d_29 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(3, width: 3))), lrat_entry3_valid_q, _lrat_mas1_v_d_28)
    _lrat_mas1_v_d_30 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(2, width: 3))), lrat_entry2_valid_q, _lrat_mas1_v_d_29)
    _lrat_mas1_v_d_31 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(1, width: 3))), lrat_entry1_valid_q, _lrat_mas1_v_d_30)
    lrat_mas1_v_d <= mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(0, width: 3))), lrat_entry0_valid_q, _lrat_mas1_v_d_31)
    _lrat_mas1_tsize_d_32 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(7, width: 3))), lrat_entry7_size_q, lrat_mas1_tsize_q)
    _lrat_mas1_tsize_d_33 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(6, width: 3))), lrat_entry6_size_q, _lrat_mas1_tsize_d_32)
    _lrat_mas1_tsize_d_34 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(5, width: 3))), lrat_entry5_size_q, _lrat_mas1_tsize_d_33)
    _lrat_mas1_tsize_d_35 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(4, width: 3))), lrat_entry4_size_q, _lrat_mas1_tsize_d_34)
    _lrat_mas1_tsize_d_36 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(3, width: 3))), lrat_entry3_size_q, _lrat_mas1_tsize_d_35)
    _lrat_mas1_tsize_d_37 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(2, width: 3))), lrat_entry2_size_q, _lrat_mas1_tsize_d_36)
    _lrat_mas1_tsize_d_38 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(1, width: 3))), lrat_entry1_size_q, _lrat_mas1_tsize_d_37)
    lrat_mas1_tsize_d <= mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(0, width: 3))), lrat_entry0_size_q, _lrat_mas1_tsize_d_38)
    _lrat_mas7_rpnu_d_39 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(7, width: 3))), lrat_entry7_rpn_q[21..12], lrat_mas7_rpnu_q)
    _lrat_mas7_rpnu_d_40 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(6, width: 3))), lrat_entry6_rpn_q[21..12], _lrat_mas7_rpnu_d_39)
    _lrat_mas7_rpnu_d_41 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(5, width: 3))), lrat_entry5_rpn_q[21..12], _lrat_mas7_rpnu_d_40)
    _lrat_mas7_rpnu_d_42 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(4, width: 3))), lrat_entry4_rpn_q[21..12], _lrat_mas7_rpnu_d_41)
    _lrat_mas7_rpnu_d_43 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(3, width: 3))), lrat_entry3_rpn_q[21..12], _lrat_mas7_rpnu_d_42)
    _lrat_mas7_rpnu_d_44 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(2, width: 3))), lrat_entry2_rpn_q[21..12], _lrat_mas7_rpnu_d_43)
    _lrat_mas7_rpnu_d_45 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(1, width: 3))), lrat_entry1_rpn_q[21..12], _lrat_mas7_rpnu_d_44)
    lrat_mas7_rpnu_d <= mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(0, width: 3))), lrat_entry0_rpn_q[21..12], _lrat_mas7_rpnu_d_45)
    _lrat_mas8_tlpid_d_46 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(7, width: 3))), lrat_entry7_lpid_q, lrat_mas8_tlpid_q)
    _lrat_mas8_tlpid_d_47 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(6, width: 3))), lrat_entry6_lpid_q, _lrat_mas8_tlpid_d_46)
    _lrat_mas8_tlpid_d_48 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(5, width: 3))), lrat_entry5_lpid_q, _lrat_mas8_tlpid_d_47)
    _lrat_mas8_tlpid_d_49 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(4, width: 3))), lrat_entry4_lpid_q, _lrat_mas8_tlpid_d_48)
    _lrat_mas8_tlpid_d_50 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(3, width: 3))), lrat_entry3_lpid_q, _lrat_mas8_tlpid_d_49)
    _lrat_mas8_tlpid_d_51 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(2, width: 3))), lrat_entry2_lpid_q, _lrat_mas8_tlpid_d_50)
    _lrat_mas8_tlpid_d_52 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(1, width: 3))), lrat_entry1_lpid_q, _lrat_mas8_tlpid_d_51)
    lrat_mas8_tlpid_d <= mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(0, width: 3))), lrat_entry0_lpid_q, _lrat_mas8_tlpid_d_52)
    _lrat_mas_tlbre_d_53 = ((reduce_or((ex5_valid_q & (~xu_ex5_flush))) == lit(1, width: 1)) & (ex5_ttype_q[4] == lit(1, width: 1)))
    lrat_mas_tlbre_d <= ((_lrat_mas_tlbre_d_53 & (ex5_atsel_q == lit(1, width: 1))) & (ex5_hv_state_q == lit(1, width: 1)))
    _lrat_mas_tlbsx_hit_d_54 = (((reduce_or(ex6_valid_q) == lit(1, width: 1)) & (ex6_ttype_q[2..0] != lit(0, width: 3))) & (ex6_ttype_q[4] == lit(1, width: 1)))
    _lrat_mas_tlbsx_hit_d_55 = ((_lrat_mas_tlbsx_hit_d_54 & (ex6_atsel_q == lit(1, width: 1))) & (ex6_hv_state_q == lit(1, width: 1)))
    lrat_mas_tlbsx_hit_d <= (_lrat_mas_tlbsx_hit_d_55 & (lrat_tag3_hit_status_q[2] == lit(1, width: 1)))
    lrat_mas_tlbsx_miss_d <= (_lrat_mas_tlbsx_hit_d_55 & (lrat_tag3_hit_status_q[2] == lit(0, width: 1)))
    lrat_mas_thdid_d <= ((ex5_valid_q & ex5_ttype_q[4].replicate(2)) | (ex6_valid_q & reduce_or(ex6_ttype_q[2..0]).replicate(2)))
    _lrat_entry0_wren_56 = (((reduce_or(ex6_valid_q) == lit(1, width: 1)) & (ex6_ttype_q[3] == lit(1, width: 1))) & (ex6_hv_state_q == lit(1, width: 1)))
    _lrat_entry0_wren_57 = (((_lrat_entry0_wren_56 & (ex6_atsel_q == lit(1, width: 1))) & (ex6_hes_q == lit(0, width: 1))) & ((ex6_wq_q == lit(0, width: 2)) | (ex6_wq_q == lit(3, width: 2))))
    lrat_entry0_wren <= ((_lrat_entry0_wren_57 & (ex6_esel_q == lit(0, width: 3))) & (ex6_illeg_instr[0] == lit(0, width: 1)))
    lrat_entry0_lpn_d <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_lpn_q, lrat_entry0_lpn_q)
    lrat_entry0_rpn_d <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_rpn_q, lrat_entry0_rpn_q)
    lrat_entry0_lpid_d <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_lpid_q, lrat_entry0_lpid_q)
    lrat_entry0_size_d <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_size_q, lrat_entry0_size_q)
    lrat_entry0_xbit_d <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_xbit_q, lrat_entry0_xbit_q)
    lrat_entry0_valid_d <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_valid_q, lrat_entry0_valid_q)
    lrat_datain_size_gte_1TB <= (lrat_datain_size_q == lit(15, width: 4))
    lrat_datain_size_gte_256GB <= ((lrat_datain_size_q == lit(15, width: 4)) | (lrat_datain_size_q == lit(14, width: 4)))
    lrat_datain_size_gte_16GB <= (((lrat_datain_size_q == lit(15, width: 4)) | (lrat_datain_size_q == lit(14, width: 4))) | (lrat_datain_size_q == lit(12, width: 4)))
    _lrat_datain_size_gte_4gb_58 = (((lrat_datain_size_q == lit(15, width: 4)) | (lrat_datain_size_q == lit(14, width: 4))) | (lrat_datain_size_q == lit(12, width: 4)))
    lrat_datain_size_gte_4GB <= (_lrat_datain_size_gte_4gb_58 | (lrat_datain_size_q == lit(11, width: 4)))
    lrat_datain_size_gte_1GB <= ((_lrat_datain_size_gte_4gb_58 | (lrat_datain_size_q == lit(11, width: 4))) | (lrat_datain_size_q == lit(10, width: 4)))
    _lrat_datain_size_gte_256mb_59 = ((_lrat_datain_size_gte_4gb_58 | (lrat_datain_size_q == lit(11, width: 4))) | (lrat_datain_size_q == lit(10, width: 4)))
    lrat_datain_size_gte_256MB <= (_lrat_datain_size_gte_256mb_59 | (lrat_datain_size_q == lit(9, width: 4)))
    lrat_datain_size_gte_16MB <= ((_lrat_datain_size_gte_256mb_59 | (lrat_datain_size_q == lit(9, width: 4))) | (lrat_datain_size_q == lit(7, width: 4)))
    lrat_entry1_wren <= ((_lrat_entry0_wren_57 & (ex6_esel_q == lit(1, width: 3))) & (ex6_illeg_instr[0] == lit(0, width: 1)))
    lrat_entry1_lpn_d <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_lpn_q, lrat_entry1_lpn_q)
    lrat_entry1_rpn_d <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_rpn_q, lrat_entry1_rpn_q)
    lrat_entry1_lpid_d <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_lpid_q, lrat_entry1_lpid_q)
    lrat_entry1_size_d <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_size_q, lrat_entry1_size_q)
    lrat_entry1_xbit_d <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_xbit_q, lrat_entry1_xbit_q)
    lrat_entry1_valid_d <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_valid_q, lrat_entry1_valid_q)
    lrat_entry2_wren <= ((_lrat_entry0_wren_57 & (ex6_esel_q == lit(2, width: 3))) & (ex6_illeg_instr[0] == lit(0, width: 1)))
    lrat_entry2_lpn_d <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_lpn_q, lrat_entry2_lpn_q)
    lrat_entry2_rpn_d <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_rpn_q, lrat_entry2_rpn_q)
    lrat_entry2_lpid_d <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_lpid_q, lrat_entry2_lpid_q)
    lrat_entry2_size_d <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_size_q, lrat_entry2_size_q)
    lrat_entry2_xbit_d <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_xbit_q, lrat_entry2_xbit_q)
    lrat_entry2_valid_d <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_valid_q, lrat_entry2_valid_q)
    lrat_entry3_wren <= ((_lrat_entry0_wren_57 & (ex6_esel_q == lit(3, width: 3))) & (ex6_illeg_instr[0] == lit(0, width: 1)))
    lrat_entry3_lpn_d <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_lpn_q, lrat_entry3_lpn_q)
    lrat_entry3_rpn_d <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_rpn_q, lrat_entry3_rpn_q)
    lrat_entry3_lpid_d <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_lpid_q, lrat_entry3_lpid_q)
    lrat_entry3_size_d <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_size_q, lrat_entry3_size_q)
    lrat_entry3_xbit_d <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_xbit_q, lrat_entry3_xbit_q)
    lrat_entry3_valid_d <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_valid_q, lrat_entry3_valid_q)
    lrat_entry4_wren <= ((_lrat_entry0_wren_57 & (ex6_esel_q == lit(4, width: 3))) & (ex6_illeg_instr[0] == lit(0, width: 1)))
    lrat_entry4_lpn_d <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_lpn_q, lrat_entry4_lpn_q)
    lrat_entry4_rpn_d <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_rpn_q, lrat_entry4_rpn_q)
    lrat_entry4_lpid_d <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_lpid_q, lrat_entry4_lpid_q)
    lrat_entry4_size_d <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_size_q, lrat_entry4_size_q)
    lrat_entry4_xbit_d <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_xbit_q, lrat_entry4_xbit_q)
    lrat_entry4_valid_d <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_valid_q, lrat_entry4_valid_q)
    lrat_entry5_wren <= ((_lrat_entry0_wren_57 & (ex6_esel_q == lit(5, width: 3))) & (ex6_illeg_instr[0] == lit(0, width: 1)))
    lrat_entry5_lpn_d <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_lpn_q, lrat_entry5_lpn_q)
    lrat_entry5_rpn_d <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_rpn_q, lrat_entry5_rpn_q)
    lrat_entry5_lpid_d <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_lpid_q, lrat_entry5_lpid_q)
    lrat_entry5_size_d <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_size_q, lrat_entry5_size_q)
    lrat_entry5_xbit_d <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_xbit_q, lrat_entry5_xbit_q)
    lrat_entry5_valid_d <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_valid_q, lrat_entry5_valid_q)
    lrat_entry6_wren <= ((_lrat_entry0_wren_57 & (ex6_esel_q == lit(6, width: 3))) & (ex6_illeg_instr[0] == lit(0, width: 1)))
    lrat_entry6_lpn_d <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_lpn_q, lrat_entry6_lpn_q)
    lrat_entry6_rpn_d <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_rpn_q, lrat_entry6_rpn_q)
    lrat_entry6_lpid_d <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_lpid_q, lrat_entry6_lpid_q)
    lrat_entry6_size_d <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_size_q, lrat_entry6_size_q)
    lrat_entry6_xbit_d <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_xbit_q, lrat_entry6_xbit_q)
    lrat_entry6_valid_d <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_valid_q, lrat_entry6_valid_q)
    lrat_entry7_wren <= ((_lrat_entry0_wren_57 & (ex6_esel_q == lit(7, width: 3))) & (ex6_illeg_instr[0] == lit(0, width: 1)))
    lrat_entry7_lpn_d <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_lpn_q, lrat_entry7_lpn_q)
    lrat_entry7_rpn_d <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_rpn_q, lrat_entry7_rpn_q)
    lrat_entry7_lpid_d <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_lpid_q, lrat_entry7_lpid_q)
    lrat_entry7_size_d <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_size_q, lrat_entry7_size_q)
    lrat_entry7_xbit_d <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_xbit_q, lrat_entry7_xbit_q)
    lrat_entry7_valid_d <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_valid_q, lrat_entry7_valid_q)
    lrat_entry_act_d <= (((reduce_or(ex5_valid_q) & ex5_atsel_q) | mmucr2_act_override) & xu_mm_ccr2_notlb_b).replicate(8)
    lrat_tag3_lpn <= lrat_tag3_lpn_q
    lrat_tag3_rpn <= lrat_tag3_rpn_q
    lrat_tag3_hit_status <= lrat_tag3_hit_status_q
    lrat_tag3_hit_entry <= lrat_tag3_hit_entry_q
    lrat_tag4_lpn <= lrat_tag4_lpn_q
    lrat_tag4_rpn <= lrat_tag4_rpn_q
    lrat_tag4_hit_status <= lrat_tag4_hit_status_q
    lrat_tag4_hit_entry <= lrat_tag4_hit_entry_q
    lrat_mas0_esel <= lrat_tag4_hit_entry_q
    lrat_mas1_v <= lrat_mas1_v_q
    lrat_mas1_tsize <= lrat_mas1_tsize_q
    lrat_mas3_rpnl <= lrat_mas3_rpnl_q
    lrat_mas7_rpnu <= lrat_mas7_rpnu_q
    lrat_mas8_tlpid <= lrat_mas8_tlpid_q
    lrat_mas_tlbre <= lrat_mas_tlbre_q
    lrat_mas_tlbsx_hit <= lrat_mas_tlbsx_hit_q
    lrat_mas_tlbsx_miss <= lrat_mas_tlbsx_miss_q
    lrat_mas_thdid <= lrat_mas_thdid_q
    lrat_mmucr3_x <= lrat_mmucr3_x_q
    lrat_dbg_tag1_addr_enable <= addr_enable
    lrat_dbg_tag2_matchline_q <= lrat_tag2_matchline_q
    lrat_dbg_entry0_addr_match <= lrat_entry0_addr_match
    lrat_dbg_entry0_lpid_match <= lrat_entry0_lpid_match
    lrat_dbg_entry0_entry_v <= lrat_entry0_valid_q
    lrat_dbg_entry0_entry_x <= lrat_entry0_xbit_q
    lrat_dbg_entry0_size <= lrat_entry0_size_q
    lrat_dbg_entry1_addr_match <= lrat_entry1_addr_match
    lrat_dbg_entry1_lpid_match <= lrat_entry1_lpid_match
    lrat_dbg_entry1_entry_v <= lrat_entry1_valid_q
    lrat_dbg_entry1_entry_x <= lrat_entry1_xbit_q
    lrat_dbg_entry1_size <= lrat_entry1_size_q
    lrat_dbg_entry2_addr_match <= lrat_entry2_addr_match
    lrat_dbg_entry2_lpid_match <= lrat_entry2_lpid_match
    lrat_dbg_entry2_entry_v <= lrat_entry2_valid_q
    lrat_dbg_entry2_entry_x <= lrat_entry2_xbit_q
    lrat_dbg_entry2_size <= lrat_entry2_size_q
    lrat_dbg_entry3_addr_match <= lrat_entry3_addr_match
    lrat_dbg_entry3_lpid_match <= lrat_entry3_lpid_match
    lrat_dbg_entry3_entry_v <= lrat_entry3_valid_q
    lrat_dbg_entry3_entry_x <= lrat_entry3_xbit_q
    lrat_dbg_entry3_size <= lrat_entry3_size_q
    lrat_dbg_entry4_addr_match <= lrat_entry4_addr_match
    lrat_dbg_entry4_lpid_match <= lrat_entry4_lpid_match
    lrat_dbg_entry4_entry_v <= lrat_entry4_valid_q
    lrat_dbg_entry4_entry_x <= lrat_entry4_xbit_q
    lrat_dbg_entry4_size <= lrat_entry4_size_q
    lrat_dbg_entry5_addr_match <= lrat_entry5_addr_match
    lrat_dbg_entry5_lpid_match <= lrat_entry5_lpid_match
    lrat_dbg_entry5_entry_v <= lrat_entry5_valid_q
    lrat_dbg_entry5_entry_x <= lrat_entry5_xbit_q
    lrat_dbg_entry5_size <= lrat_entry5_size_q
    lrat_dbg_entry6_addr_match <= lrat_entry6_addr_match
    lrat_dbg_entry6_lpid_match <= lrat_entry6_lpid_match
    lrat_dbg_entry6_entry_v <= lrat_entry6_valid_q
    lrat_dbg_entry6_entry_x <= lrat_entry6_xbit_q
    lrat_dbg_entry6_size <= lrat_entry6_size_q
    lrat_dbg_entry7_addr_match <= lrat_entry7_addr_match
    lrat_dbg_entry7_lpid_match <= lrat_entry7_lpid_match
    lrat_dbg_entry7_entry_v <= lrat_entry7_valid_q
    lrat_dbg_entry7_entry_x <= lrat_entry7_xbit_q
    lrat_dbg_entry7_size <= lrat_entry7_size_q
    _siv_60 = cat(
      ex4_valid_latch_scout[0], ex4_ttype_latch_scout, ex4_hv_state_latch_scout,
      ex5_valid_latch_scout, ex5_ttype_latch_scout, ex5_esel_latch_scout, ex5_atsel_latch_scout,
      ex5_wq_latch_scout, ex5_hes_latch_scout, ex5_hv_state_latch_scout, ex6_valid_latch_scout,
      ex6_ttype_latch_scout, ex6_esel_latch_scout, ex6_atsel_latch_scout, ex6_wq_latch_scout,
      ex6_hes_latch_scout, ex6_hv_state_latch_scout, lrat_tag1_lpn_latch_scout,
      lrat_tag2_lpn_latch_scout, lrat_tag3_lpn_latch_scout, lrat_tag3_rpn_latch_scout,
      lrat_tag4_lpn_latch_scout, lrat_tag4_rpn_latch_scout, lrat_tag1_lpid_latch_scout,
      lrat_tag1_size_latch_scout, lrat_tag2_size_latch_scout, lrat_tag2_entry_size_latch_scout,
      lrat_tag2_matchline_latch_scout, lrat_tag3_hit_status_latch_scout,
      lrat_tag3_hit_entry_latch_scout, lrat_tag4_hit_status_latch_scout,
      lrat_tag4_hit_entry_latch_scout, tlb_addr_cap_latch_scout, lrat_entry0_lpn_latch_scout,
      lrat_entry0_rpn_latch_scout, lrat_entry0_lpid_latch_scout, lrat_entry0_size_latch_scout,
      lrat_entry0_cmpmask_latch_scout, lrat_entry0_xbitmask_latch_scout, lrat_entry0_xbit_latch_scout,
      lrat_entry0_valid_latch_scout, lrat_entry1_lpn_latch_scout, lrat_entry1_rpn_latch_scout,
      lrat_entry1_lpid_latch_scout, lrat_entry1_size_latch_scout, lrat_entry1_cmpmask_latch_scout,
      lrat_entry1_xbitmask_latch_scout, lrat_entry1_xbit_latch_scout, lrat_entry1_valid_latch_scout,
      lrat_entry2_lpn_latch_scout, lrat_entry2_rpn_latch_scout, lrat_entry2_lpid_latch_scout,
      lrat_entry2_size_latch_scout, lrat_entry2_cmpmask_latch_scout, lrat_entry2_xbitmask_latch_scout,
      lrat_entry2_xbit_latch_scout, lrat_entry2_valid_latch_scout, lrat_entry3_lpn_latch_scout,
      lrat_entry3_rpn_latch_scout, lrat_entry3_lpid_latch_scout, lrat_entry3_size_latch_scout,
      lrat_entry3_cmpmask_latch_scout, lrat_entry3_xbitmask_latch_scout, lrat_entry3_xbit_latch_scout,
      lrat_entry3_valid_latch_scout, lrat_entry4_lpn_latch_scout, lrat_entry4_rpn_latch_scout,
      lrat_entry4_lpid_latch_scout, lrat_entry4_size_latch_scout, lrat_entry4_cmpmask_latch_scout,
      lrat_entry4_xbitmask_latch_scout, lrat_entry4_xbit_latch_scout, lrat_entry4_valid_latch_scout,
      lrat_entry5_lpn_latch_scout, lrat_entry5_rpn_latch_scout, lrat_entry5_lpid_latch_scout,
      lrat_entry5_size_latch_scout, lrat_entry5_cmpmask_latch_scout, lrat_entry5_xbitmask_latch_scout,
      lrat_entry5_xbit_latch_scout, lrat_entry5_valid_latch_scout, lrat_entry6_lpn_latch_scout,
      lrat_entry6_rpn_latch_scout, lrat_entry6_lpid_latch_scout, lrat_entry6_size_latch_scout,
      lrat_entry6_cmpmask_latch_scout, lrat_entry6_xbitmask_latch_scout, lrat_entry6_xbit_latch_scout,
      lrat_entry6_valid_latch_scout, lrat_entry7_lpn_latch_scout, lrat_entry7_rpn_latch_scout,
      lrat_entry7_lpid_latch_scout, lrat_entry7_size_latch_scout, lrat_entry7_cmpmask_latch_scout,
      lrat_entry7_xbitmask_latch_scout, lrat_entry7_xbit_latch_scout, lrat_entry7_valid_latch_scout,
      lrat_datain_lpn_latch_scout, lrat_datain_rpn_latch_scout, lrat_datain_lpid_latch_scout,
      lrat_datain_size_latch_scout, lrat_datain_xbit_latch_scout, lrat_datain_valid_latch_scout,
      lrat_mas1_v_latch_scout, lrat_mas1_tsize_latch_scout, lrat_mas2_epn_latch_scout,
      lrat_mas3_rpnl_latch_scout, lrat_mas7_rpnu_latch_scout, lrat_mas8_tlpid_latch_scout,
      lrat_mas_tlbre_latch_scout, lrat_mas_tlbsx_hit_latch_scout, lrat_mas_tlbsx_miss_latch_scout,
      lrat_mas_thdid_latch_scout, lrat_mmucr3_x_latch_scout, lrat_entry_act_latch_scout,
      lrat_mas_act_latch_scout, lrat_datain_act_latch_scout, spare_latch_scout
    )
    siv <= cat(_siv_60, ac_func_scan_in)
    ac_func_scan_out <= ex4_valid_latch_scout[1]
    matchline_comb0_addr_in <= lrat_tag1_lpn_q[29..8]
    matchline_comb1_addr_in <= lrat_tag1_lpn_q[29..8]
    matchline_comb2_addr_in <= lrat_tag1_lpn_q[29..8]
    matchline_comb3_addr_in <= lrat_tag1_lpn_q[29..8]
    matchline_comb4_addr_in <= lrat_tag1_lpn_q[29..8]
    matchline_comb5_addr_in <= lrat_tag1_lpn_q[29..8]
    matchline_comb6_addr_in <= lrat_tag1_lpn_q[29..8]
    matchline_comb7_addr_in <= lrat_tag1_lpn_q[29..8]
    ex4_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_valid_latch_scin <= cat(ex4_valid_latch_scout[0], ex4_ttype_latch_scout[4])
    ex4_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_ttype_latch_scin <= cat(ex4_ttype_latch_scout[3..0], ex4_hv_state_latch_scout)
    ex4_hv_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex4_hv_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex4_hv_state_latch_scin <= ex5_valid_latch_scout[1]
    ex5_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_valid_latch_scin <= cat(ex5_valid_latch_scout[0], ex5_ttype_latch_scout[4])
    ex5_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_ttype_latch_scin <= cat(ex5_ttype_latch_scout[3..0], ex5_esel_latch_scout[2])
    ex5_hv_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_hv_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_hv_state_latch_scin <= ex6_valid_latch_scout[1]
    ex6_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_valid_latch_scin <= cat(ex6_valid_latch_scout[0], ex6_ttype_latch_scout[4])
    ex6_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_ttype_latch_scin <= cat(ex6_ttype_latch_scout[3..0], ex6_esel_latch_scout[2])
    ex6_hv_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_hv_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_hv_state_latch_scin <= lrat_tag1_lpn_latch_scout[29]
    ex5_esel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_esel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_esel_latch_scin <= cat(ex5_esel_latch_scout[1..0], ex5_atsel_latch_scout)
    ex5_atsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_atsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_atsel_latch_scin <= ex5_wq_latch_scout[1]
    ex5_hes_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_hes_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_hes_latch_scin <= ex5_hv_state_latch_scout
    ex5_wq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex5_wq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex5_wq_latch_scin <= cat(ex5_wq_latch_scout[0], ex5_hes_latch_scout)
    ex6_esel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_esel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_esel_latch_scin <= cat(ex6_esel_latch_scout[1..0], ex6_atsel_latch_scout)
    ex6_atsel_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_atsel_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_atsel_latch_scin <= ex6_wq_latch_scout[1]
    ex6_hes_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_hes_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_hes_latch_scin <= ex6_hv_state_latch_scout
    ex6_wq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ex6_wq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ex6_wq_latch_scin <= cat(ex6_wq_latch_scout[0], ex6_hes_latch_scout)
    lrat_tag1_lpn_latch_act <= tlb_delayed_act[3]
    lrat_tag1_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag1_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag1_lpn_latch_scin <= cat(lrat_tag1_lpn_latch_scout[28..0], lrat_tag2_lpn_latch_scout[29])
    lrat_tag1_lpn_q <= lrat_tag1_lpn_latch_dout
    lrat_tag2_lpn_latch_act <= tlb_delayed_act[2]
    lrat_tag2_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag2_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag2_lpn_latch_scin <= cat(lrat_tag2_lpn_latch_scout[28..0], lrat_tag3_lpn_latch_scout[29])
    lrat_tag2_lpn_q <= lrat_tag2_lpn_latch_dout
    lrat_tag3_lpn_latch_act <= tlb_delayed_act[1]
    lrat_tag3_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag3_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag3_lpn_latch_scin <= cat(lrat_tag3_lpn_latch_scout[28..0], lrat_tag3_rpn_latch_scout[29])
    lrat_tag3_lpn_q <= lrat_tag3_lpn_latch_dout
    lrat_tag4_lpn_latch_act <= tlb_delayed_act[0]
    lrat_tag4_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag4_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag4_lpn_latch_scin <= cat(lrat_tag4_lpn_latch_scout[28..0], lrat_tag4_rpn_latch_scout[29])
    lrat_tag4_lpn_q <= lrat_tag4_lpn_latch_dout
    lrat_tag3_rpn_latch_act <= tlb_delayed_act[1]
    lrat_tag3_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag3_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag3_rpn_latch_scin <= cat(lrat_tag3_rpn_latch_scout[28..0], lrat_tag4_lpn_latch_scout[29])
    lrat_tag3_rpn_q <= lrat_tag3_rpn_latch_dout
    lrat_tag4_rpn_latch_act <= tlb_delayed_act[0]
    lrat_tag4_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag4_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag4_rpn_latch_scin <= cat(lrat_tag4_rpn_latch_scout[28..0], lrat_tag1_lpid_latch_scout[7])
    lrat_tag4_rpn_q <= lrat_tag4_rpn_latch_dout
    lrat_tag3_hit_status_latch_act <= tlb_delayed_act[1]
    lrat_tag3_hit_status_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag3_hit_status_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag3_hit_status_latch_scin <= cat(lrat_tag3_hit_status_latch_scout[2..0], lrat_tag3_hit_entry_latch_scout[2])
    lrat_tag3_hit_entry_latch_act <= tlb_delayed_act[1]
    lrat_tag3_hit_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag3_hit_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag3_hit_entry_latch_scin <= cat(lrat_tag3_hit_entry_latch_scout[1..0], lrat_tag4_hit_status_latch_scout[3])
    lrat_tag4_hit_status_latch_act <= tlb_delayed_act[0]
    lrat_tag4_hit_status_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag4_hit_status_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag4_hit_status_latch_scin <= cat(lrat_tag4_hit_status_latch_scout[2..0], lrat_tag4_hit_entry_latch_scout[2])
    lrat_tag4_hit_entry_latch_act <= tlb_delayed_act[0]
    lrat_tag4_hit_entry_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag4_hit_entry_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag4_hit_entry_latch_scin <= cat(lrat_tag4_hit_entry_latch_scout[1..0], tlb_addr_cap_latch_scout[1])
    lrat_tag1_lpid_latch_act <= tlb_delayed_act[3]
    lrat_tag1_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag1_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag1_lpid_latch_scin <= cat(lrat_tag1_lpid_latch_scout[6..0], lrat_tag1_size_latch_scout[3])
    lrat_tag1_size_latch_act <= tlb_delayed_act[3]
    lrat_tag1_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag1_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag1_size_latch_scin <= cat(lrat_tag1_size_latch_scout[2..0], lrat_tag2_size_latch_scout[3])
    lrat_tag2_size_latch_act <= tlb_delayed_act[2]
    lrat_tag2_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag2_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag2_size_latch_scin <= cat(lrat_tag2_size_latch_scout[2..0], lrat_tag2_entry_size_latch_scout[3])
    lrat_tag2_entry_size_latch_act <= tlb_delayed_act[2]
    lrat_tag2_entry_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag2_entry_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag2_entry_size_latch_scin <= cat(lrat_tag2_entry_size_latch_scout[2..0], lrat_tag2_matchline_latch_scout[7])
    lrat_tag2_matchline_latch_act <= tlb_delayed_act[2]
    lrat_tag2_matchline_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_tag2_matchline_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_tag2_matchline_latch_scin <= cat(lrat_tag2_matchline_latch_scout[6..0], lrat_tag3_hit_status_latch_scout[3])
    tlb_addr_cap_latch_act <= tlb_delayed_act[3]
    tlb_addr_cap_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_addr_cap_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_addr_cap_latch_scin <= cat(tlb_addr_cap_latch_scout[0], lrat_entry0_lpn_latch_scout[21])
    spare_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_latch_scin <= cat(spare_latch_scout[62..0], ac_func_scan_in)
    lrat_entry_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry_act_latch_scin <= cat(lrat_entry_act_latch_scout[6..0], lrat_mas_act_latch_scout[2])
    lrat_mas_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas_act_latch_scin <= cat(lrat_mas_act_latch_scout[1..0], lrat_datain_act_latch_scout[1])
    lrat_datain_act_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_datain_act_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_datain_act_latch_scin <= cat(lrat_datain_act_latch_scout[0], spare_latch_scout[63])
    lrat_entry0_valid_latch_act <= lrat_entry_act_q[7]
    lrat_entry0_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry0_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry0_valid_latch_scin <= lrat_entry1_lpn_latch_scout[21]
    lrat_entry0_xbit_latch_act <= lrat_entry_act_q[7]
    lrat_entry0_xbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry0_xbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry0_xbit_latch_scin <= lrat_entry0_valid_latch_scout
    lrat_entry0_lpn_latch_act <= lrat_entry_act_q[7]
    lrat_entry0_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry0_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry0_lpn_latch_scin <= cat(lrat_entry0_lpn_latch_scout[20..0], lrat_entry0_rpn_latch_scout[21])
    lrat_entry0_rpn_latch_act <= lrat_entry_act_q[7]
    lrat_entry0_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry0_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry0_rpn_latch_scin <= cat(lrat_entry0_rpn_latch_scout[20..0], lrat_entry0_lpid_latch_scout[7])
    lrat_entry0_lpid_latch_act <= lrat_entry_act_q[7]
    lrat_entry0_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry0_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry0_lpid_latch_scin <= cat(lrat_entry0_lpid_latch_scout[6..0], lrat_entry0_size_latch_scout[3])
    lrat_entry0_size_latch_act <= lrat_entry_act_q[7]
    lrat_entry0_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry0_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry0_size_latch_scin <= cat(lrat_entry0_size_latch_scout[2..0], lrat_entry0_cmpmask_latch_scout[6])
    lrat_entry0_cmpmask_latch_act <= lrat_entry_act_q[7]
    lrat_entry0_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry0_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry0_cmpmask_latch_scin <= cat(lrat_entry0_cmpmask_latch_scout[5..0], lrat_entry0_xbitmask_latch_scout[6])
    lrat_entry0_xbitmask_latch_act <= lrat_entry_act_q[7]
    lrat_entry0_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry0_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry0_xbitmask_latch_scin <= cat(lrat_entry0_xbitmask_latch_scout[5..0], lrat_entry0_xbit_latch_scout)
    lrat_entry1_valid_latch_act <= lrat_entry_act_q[6]
    lrat_entry1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry1_valid_latch_scin <= lrat_entry2_lpn_latch_scout[21]
    lrat_entry1_xbit_latch_act <= lrat_entry_act_q[6]
    lrat_entry1_xbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry1_xbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry1_xbit_latch_scin <= lrat_entry1_valid_latch_scout
    lrat_entry1_lpn_latch_act <= lrat_entry_act_q[6]
    lrat_entry1_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry1_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry1_lpn_latch_scin <= cat(lrat_entry1_lpn_latch_scout[20..0], lrat_entry1_rpn_latch_scout[21])
    lrat_entry1_rpn_latch_act <= lrat_entry_act_q[6]
    lrat_entry1_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry1_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry1_rpn_latch_scin <= cat(lrat_entry1_rpn_latch_scout[20..0], lrat_entry1_lpid_latch_scout[7])
    lrat_entry1_lpid_latch_act <= lrat_entry_act_q[6]
    lrat_entry1_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry1_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry1_lpid_latch_scin <= cat(lrat_entry1_lpid_latch_scout[6..0], lrat_entry1_size_latch_scout[3])
    lrat_entry1_size_latch_act <= lrat_entry_act_q[6]
    lrat_entry1_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry1_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry1_size_latch_scin <= cat(lrat_entry1_size_latch_scout[2..0], lrat_entry1_cmpmask_latch_scout[6])
    lrat_entry1_cmpmask_latch_act <= lrat_entry_act_q[6]
    lrat_entry1_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry1_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry1_cmpmask_latch_scin <= cat(lrat_entry1_cmpmask_latch_scout[5..0], lrat_entry1_xbitmask_latch_scout[6])
    lrat_entry1_xbitmask_latch_act <= lrat_entry_act_q[6]
    lrat_entry1_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry1_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry1_xbitmask_latch_scin <= cat(lrat_entry1_xbitmask_latch_scout[5..0], lrat_entry1_xbit_latch_scout)
    lrat_entry2_valid_latch_act <= lrat_entry_act_q[5]
    lrat_entry2_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry2_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry2_valid_latch_scin <= lrat_entry3_lpn_latch_scout[21]
    lrat_entry2_xbit_latch_act <= lrat_entry_act_q[5]
    lrat_entry2_xbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry2_xbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry2_xbit_latch_scin <= lrat_entry2_valid_latch_scout
    lrat_entry2_lpn_latch_act <= lrat_entry_act_q[5]
    lrat_entry2_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry2_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry2_lpn_latch_scin <= cat(lrat_entry2_lpn_latch_scout[20..0], lrat_entry2_rpn_latch_scout[21])
    lrat_entry2_rpn_latch_act <= lrat_entry_act_q[5]
    lrat_entry2_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry2_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry2_rpn_latch_scin <= cat(lrat_entry2_rpn_latch_scout[20..0], lrat_entry2_lpid_latch_scout[7])
    lrat_entry2_lpid_latch_act <= lrat_entry_act_q[5]
    lrat_entry2_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry2_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry2_lpid_latch_scin <= cat(lrat_entry2_lpid_latch_scout[6..0], lrat_entry2_size_latch_scout[3])
    lrat_entry2_size_latch_act <= lrat_entry_act_q[5]
    lrat_entry2_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry2_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry2_size_latch_scin <= cat(lrat_entry2_size_latch_scout[2..0], lrat_entry2_cmpmask_latch_scout[6])
    lrat_entry2_cmpmask_latch_act <= lrat_entry_act_q[5]
    lrat_entry2_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry2_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry2_cmpmask_latch_scin <= cat(lrat_entry2_cmpmask_latch_scout[5..0], lrat_entry2_xbitmask_latch_scout[6])
    lrat_entry2_xbitmask_latch_act <= lrat_entry_act_q[5]
    lrat_entry2_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry2_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry2_xbitmask_latch_scin <= cat(lrat_entry2_xbitmask_latch_scout[5..0], lrat_entry2_xbit_latch_scout)
    lrat_entry3_valid_latch_act <= lrat_entry_act_q[4]
    lrat_entry3_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry3_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry3_valid_latch_scin <= lrat_entry4_lpn_latch_scout[21]
    lrat_entry3_xbit_latch_act <= lrat_entry_act_q[4]
    lrat_entry3_xbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry3_xbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry3_xbit_latch_scin <= lrat_entry3_valid_latch_scout
    lrat_entry3_lpn_latch_act <= lrat_entry_act_q[4]
    lrat_entry3_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry3_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry3_lpn_latch_scin <= cat(lrat_entry3_lpn_latch_scout[20..0], lrat_entry3_rpn_latch_scout[21])
    lrat_entry3_rpn_latch_act <= lrat_entry_act_q[4]
    lrat_entry3_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry3_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry3_rpn_latch_scin <= cat(lrat_entry3_rpn_latch_scout[20..0], lrat_entry3_lpid_latch_scout[7])
    lrat_entry3_lpid_latch_act <= lrat_entry_act_q[4]
    lrat_entry3_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry3_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry3_lpid_latch_scin <= cat(lrat_entry3_lpid_latch_scout[6..0], lrat_entry3_size_latch_scout[3])
    lrat_entry3_size_latch_act <= lrat_entry_act_q[4]
    lrat_entry3_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry3_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry3_size_latch_scin <= cat(lrat_entry3_size_latch_scout[2..0], lrat_entry3_cmpmask_latch_scout[6])
    lrat_entry3_cmpmask_latch_act <= lrat_entry_act_q[4]
    lrat_entry3_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry3_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry3_cmpmask_latch_scin <= cat(lrat_entry3_cmpmask_latch_scout[5..0], lrat_entry3_xbitmask_latch_scout[6])
    lrat_entry3_xbitmask_latch_act <= lrat_entry_act_q[4]
    lrat_entry3_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry3_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry3_xbitmask_latch_scin <= cat(lrat_entry3_xbitmask_latch_scout[5..0], lrat_entry3_xbit_latch_scout)
    lrat_entry4_valid_latch_act <= lrat_entry_act_q[3]
    lrat_entry4_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry4_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry4_valid_latch_scin <= lrat_entry5_lpn_latch_scout[21]
    lrat_entry4_xbit_latch_act <= lrat_entry_act_q[3]
    lrat_entry4_xbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry4_xbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry4_xbit_latch_scin <= lrat_entry4_valid_latch_scout
    lrat_entry4_lpn_latch_act <= lrat_entry_act_q[3]
    lrat_entry4_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry4_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry4_lpn_latch_scin <= cat(lrat_entry4_lpn_latch_scout[20..0], lrat_entry4_rpn_latch_scout[21])
    lrat_entry4_rpn_latch_act <= lrat_entry_act_q[3]
    lrat_entry4_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry4_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry4_rpn_latch_scin <= cat(lrat_entry4_rpn_latch_scout[20..0], lrat_entry4_lpid_latch_scout[7])
    lrat_entry4_lpid_latch_act <= lrat_entry_act_q[3]
    lrat_entry4_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry4_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry4_lpid_latch_scin <= cat(lrat_entry4_lpid_latch_scout[6..0], lrat_entry4_size_latch_scout[3])
    lrat_entry4_size_latch_act <= lrat_entry_act_q[3]
    lrat_entry4_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry4_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry4_size_latch_scin <= cat(lrat_entry4_size_latch_scout[2..0], lrat_entry4_cmpmask_latch_scout[6])
    lrat_entry4_cmpmask_latch_act <= lrat_entry_act_q[3]
    lrat_entry4_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry4_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry4_cmpmask_latch_scin <= cat(lrat_entry4_cmpmask_latch_scout[5..0], lrat_entry4_xbitmask_latch_scout[6])
    lrat_entry4_xbitmask_latch_act <= lrat_entry_act_q[3]
    lrat_entry4_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry4_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry4_xbitmask_latch_scin <= cat(lrat_entry4_xbitmask_latch_scout[5..0], lrat_entry4_xbit_latch_scout)
    lrat_entry5_valid_latch_act <= lrat_entry_act_q[2]
    lrat_entry5_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry5_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry5_valid_latch_scin <= lrat_entry6_lpn_latch_scout[21]
    lrat_entry5_xbit_latch_act <= lrat_entry_act_q[2]
    lrat_entry5_xbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry5_xbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry5_xbit_latch_scin <= lrat_entry5_valid_latch_scout
    lrat_entry5_lpn_latch_act <= lrat_entry_act_q[2]
    lrat_entry5_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry5_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry5_lpn_latch_scin <= cat(lrat_entry5_lpn_latch_scout[20..0], lrat_entry5_rpn_latch_scout[21])
    lrat_entry5_rpn_latch_act <= lrat_entry_act_q[2]
    lrat_entry5_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry5_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry5_rpn_latch_scin <= cat(lrat_entry5_rpn_latch_scout[20..0], lrat_entry5_lpid_latch_scout[7])
    lrat_entry5_lpid_latch_act <= lrat_entry_act_q[2]
    lrat_entry5_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry5_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry5_lpid_latch_scin <= cat(lrat_entry5_lpid_latch_scout[6..0], lrat_entry5_size_latch_scout[3])
    lrat_entry5_size_latch_act <= lrat_entry_act_q[2]
    lrat_entry5_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry5_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry5_size_latch_scin <= cat(lrat_entry5_size_latch_scout[2..0], lrat_entry5_cmpmask_latch_scout[6])
    lrat_entry5_cmpmask_latch_act <= lrat_entry_act_q[2]
    lrat_entry5_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry5_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry5_cmpmask_latch_scin <= cat(lrat_entry5_cmpmask_latch_scout[5..0], lrat_entry5_xbitmask_latch_scout[6])
    lrat_entry5_xbitmask_latch_act <= lrat_entry_act_q[2]
    lrat_entry5_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry5_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry5_xbitmask_latch_scin <= cat(lrat_entry5_xbitmask_latch_scout[5..0], lrat_entry5_xbit_latch_scout)
    lrat_entry6_valid_latch_act <= lrat_entry_act_q[1]
    lrat_entry6_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry6_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry6_valid_latch_scin <= lrat_entry7_lpn_latch_scout[21]
    lrat_entry6_xbit_latch_act <= lrat_entry_act_q[1]
    lrat_entry6_xbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry6_xbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry6_xbit_latch_scin <= lrat_entry6_valid_latch_scout
    lrat_entry6_lpn_latch_act <= lrat_entry_act_q[1]
    lrat_entry6_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry6_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry6_lpn_latch_scin <= cat(lrat_entry6_lpn_latch_scout[20..0], lrat_entry6_rpn_latch_scout[21])
    lrat_entry6_rpn_latch_act <= lrat_entry_act_q[1]
    lrat_entry6_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry6_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry6_rpn_latch_scin <= cat(lrat_entry6_rpn_latch_scout[20..0], lrat_entry6_lpid_latch_scout[7])
    lrat_entry6_lpid_latch_act <= lrat_entry_act_q[1]
    lrat_entry6_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry6_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry6_lpid_latch_scin <= cat(lrat_entry6_lpid_latch_scout[6..0], lrat_entry6_size_latch_scout[3])
    lrat_entry6_size_latch_act <= lrat_entry_act_q[1]
    lrat_entry6_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry6_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry6_size_latch_scin <= cat(lrat_entry6_size_latch_scout[2..0], lrat_entry6_cmpmask_latch_scout[6])
    lrat_entry6_cmpmask_latch_act <= lrat_entry_act_q[1]
    lrat_entry6_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry6_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry6_cmpmask_latch_scin <= cat(lrat_entry6_cmpmask_latch_scout[5..0], lrat_entry6_xbitmask_latch_scout[6])
    lrat_entry6_xbitmask_latch_act <= lrat_entry_act_q[1]
    lrat_entry6_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry6_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry6_xbitmask_latch_scin <= cat(lrat_entry6_xbitmask_latch_scout[5..0], lrat_entry6_xbit_latch_scout)
    lrat_entry7_valid_latch_act <= lrat_entry_act_q[0]
    lrat_entry7_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry7_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry7_valid_latch_scin <= lrat_datain_lpn_latch_scout[21]
    lrat_entry7_xbit_latch_act <= lrat_entry_act_q[0]
    lrat_entry7_xbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry7_xbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry7_xbit_latch_scin <= lrat_entry7_valid_latch_scout
    lrat_entry7_lpn_latch_act <= lrat_entry_act_q[0]
    lrat_entry7_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry7_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry7_lpn_latch_scin <= cat(lrat_entry7_lpn_latch_scout[20..0], lrat_entry7_rpn_latch_scout[21])
    lrat_entry7_rpn_latch_act <= lrat_entry_act_q[0]
    lrat_entry7_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry7_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry7_rpn_latch_scin <= cat(lrat_entry7_rpn_latch_scout[20..0], lrat_entry7_lpid_latch_scout[7])
    lrat_entry7_lpid_latch_act <= lrat_entry_act_q[0]
    lrat_entry7_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry7_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry7_lpid_latch_scin <= cat(lrat_entry7_lpid_latch_scout[6..0], lrat_entry7_size_latch_scout[3])
    lrat_entry7_size_latch_act <= lrat_entry_act_q[0]
    lrat_entry7_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry7_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry7_size_latch_scin <= cat(lrat_entry7_size_latch_scout[2..0], lrat_entry7_cmpmask_latch_scout[6])
    lrat_entry7_cmpmask_latch_act <= lrat_entry_act_q[0]
    lrat_entry7_cmpmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry7_cmpmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry7_cmpmask_latch_scin <= cat(lrat_entry7_cmpmask_latch_scout[5..0], lrat_entry7_xbitmask_latch_scout[6])
    lrat_entry7_xbitmask_latch_act <= lrat_entry_act_q[0]
    lrat_entry7_xbitmask_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_entry7_xbitmask_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_entry7_xbitmask_latch_scin <= cat(lrat_entry7_xbitmask_latch_scout[5..0], lrat_entry7_xbit_latch_scout)
    lrat_datain_lpn_latch_act <= lrat_datain_act_q[1]
    lrat_datain_lpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_datain_lpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_datain_lpn_latch_scin <= cat(lrat_datain_lpn_latch_scout[20..0], lrat_datain_rpn_latch_scout[21])
    lrat_datain_rpn_latch_act <= lrat_datain_act_q[0]
    lrat_datain_rpn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_datain_rpn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_datain_rpn_latch_scin <= cat(lrat_datain_rpn_latch_scout[20..0], lrat_datain_lpid_latch_scout[7])
    lrat_datain_lpid_latch_act <= lrat_datain_act_q[1]
    lrat_datain_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_datain_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_datain_lpid_latch_scin <= cat(lrat_datain_lpid_latch_scout[6..0], lrat_datain_size_latch_scout[3])
    lrat_datain_size_latch_act <= lrat_datain_act_q[1]
    lrat_datain_size_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_datain_size_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_datain_size_latch_scin <= cat(lrat_datain_size_latch_scout[2..0], lrat_datain_xbit_latch_scout)
    lrat_datain_valid_latch_act <= lrat_datain_act_q[1]
    lrat_datain_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_datain_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_datain_valid_latch_scin <= lrat_mas1_v_latch_scout
    lrat_datain_xbit_latch_act <= lrat_datain_act_q[1]
    lrat_datain_xbit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_datain_xbit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_datain_xbit_latch_scin <= lrat_datain_valid_latch_scout
    lrat_mas1_v_latch_act <= lrat_mas_act_q[2]
    lrat_mas1_v_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas1_v_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas1_v_latch_scin <= lrat_mas1_tsize_latch_scout[3]
    lrat_mmucr3_x_latch_act <= lrat_mas_act_q[2]
    lrat_mmucr3_x_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mmucr3_x_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mmucr3_x_latch_scin <= lrat_entry_act_latch_scout[7]
    lrat_mas1_tsize_latch_act <= lrat_mas_act_q[2]
    lrat_mas1_tsize_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas1_tsize_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas1_tsize_latch_scin <= cat(lrat_mas1_tsize_latch_scout[2..0], lrat_mas2_epn_latch_scout[29])
    lrat_mas2_epn_latch_act <= lrat_mas_act_q[2]
    lrat_mas2_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas2_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas2_epn_latch_scin <= cat(lrat_mas2_epn_latch_scout[28..0], lrat_mas3_rpnl_latch_scout[19])
    lrat_mas3_rpnl_latch_act <= lrat_mas_act_q[1]
    lrat_mas3_rpnl_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas3_rpnl_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas3_rpnl_latch_scin <= cat(lrat_mas3_rpnl_latch_scout[18..0], lrat_mas7_rpnu_latch_scout[9])
    lrat_mas7_rpnu_latch_act <= lrat_mas_act_q[1]
    lrat_mas7_rpnu_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas7_rpnu_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas7_rpnu_latch_scin <= cat(lrat_mas7_rpnu_latch_scout[8..0], lrat_mas8_tlpid_latch_scout[7])
    lrat_mas8_tlpid_latch_act <= lrat_mas_act_q[1]
    lrat_mas8_tlpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas8_tlpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas8_tlpid_latch_scin <= cat(lrat_mas8_tlpid_latch_scout[6..0], lrat_mas_tlbre_latch_scout)
    lrat_mas_thdid_latch_act <= lrat_mas_act_q[0]
    lrat_mas_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas_thdid_latch_scin <= cat(lrat_mas_thdid_latch_scout[0], lrat_mmucr3_x_latch_scout)
    lrat_mas_tlbre_latch_act <= lrat_mas_act_q[0]
    lrat_mas_tlbre_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas_tlbre_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas_tlbre_latch_scin <= lrat_mas_tlbsx_hit_latch_scout
    lrat_mas_tlbsx_hit_latch_act <= lrat_mas_act_q[0]
    lrat_mas_tlbsx_hit_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas_tlbsx_hit_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas_tlbsx_hit_latch_scin <= lrat_mas_tlbsx_miss_latch_scout
    lrat_mas_tlbsx_miss_latch_act <= lrat_mas_act_q[0]
    lrat_mas_tlbsx_miss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    lrat_mas_tlbsx_miss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    lrat_mas_tlbsx_miss_latch_scin <= lrat_mas_thdid_latch_scout[1]
    perv_2to1_reg_din <= cat(pc_func_sl_thold_2, pc_func_slp_sl_thold_2, pc_sg_2)
    pc_sg_1 <= perv_2to1_reg_q[0]
    pc_func_slp_sl_thold_1 <= perv_2to1_reg_q[1]
    pc_func_sl_thold_1 <= perv_2to1_reg_q[2]
    perv_1to0_reg_din <= cat(pc_func_sl_thold_1, pc_func_slp_sl_thold_1, pc_sg_1)
    pc_sg_0 <= perv_1to0_reg_q[0]
    pc_func_slp_sl_thold_0 <= perv_1to0_reg_q[1]
    pc_func_sl_thold_0 <= perv_1to0_reg_q[2]
    tlb_addr_cap_d_0_0 <= tlb_addr_cap_q[1]
    tlb_addr_cap_d_1_1 <= (tlb_tag0_addr_cap & (((tlb_tag0_type[5] & tlb_tag0_atsel) | tlb_tag0_type[0]) | tlb_tag0_type[1]))
    tlb_addr_cap_d <= cat(tlb_addr_cap_d_1_1, tlb_addr_cap_d_0_0)
    lrat_tag3_hit_status_d_0_0 <= (tlb_addr_cap_q[0] & ((~lrat_supp_pgsize) | lrat_tag2_size_gt_entry_size))
    lrat_tag3_hit_status_d_1_1 <= (tlb_addr_cap_q[0] & multihit)
    lrat_tag3_hit_status_d_2_2 <= (tlb_addr_cap_q[0] & reduce_or(lrat_tag2_matchline_q))
    lrat_tag3_hit_status_d_3_3 <= tlb_addr_cap_q[0]
    lrat_tag3_hit_status_d <= cat(
      lrat_tag3_hit_status_d_3_3, lrat_tag3_hit_status_d_2_2, lrat_tag3_hit_status_d_1_1,
      lrat_tag3_hit_status_d_0_0
    )
    lrat_tag3_rpn_d_7_0 <= lrat_tag2_lpn_q[7..0]
    _lrat_tag3_rpn_d_11_8_61 = mux(((lrat_tag2_entry_size_q == lit(5, width: 4)) & (lrat_tag2_matchline_q[0] == lit(1, width: 1))), lrat_entry7_rpn_q[3..0], lrat_tag2_lpn_q[11..8])
    _lrat_tag3_rpn_d_11_8_62 = mux(((lrat_tag2_entry_size_q == lit(5, width: 4)) & (lrat_tag2_matchline_q[1] == lit(1, width: 1))), lrat_entry6_rpn_q[3..0], _lrat_tag3_rpn_d_11_8_61)
    _lrat_tag3_rpn_d_11_8_63 = mux(((lrat_tag2_entry_size_q == lit(5, width: 4)) & (lrat_tag2_matchline_q[2] == lit(1, width: 1))), lrat_entry5_rpn_q[3..0], _lrat_tag3_rpn_d_11_8_62)
    _lrat_tag3_rpn_d_11_8_64 = mux(((lrat_tag2_entry_size_q == lit(5, width: 4)) & (lrat_tag2_matchline_q[3] == lit(1, width: 1))), lrat_entry4_rpn_q[3..0], _lrat_tag3_rpn_d_11_8_63)
    _lrat_tag3_rpn_d_11_8_65 = mux(((lrat_tag2_entry_size_q == lit(5, width: 4)) & (lrat_tag2_matchline_q[4] == lit(1, width: 1))), lrat_entry3_rpn_q[3..0], _lrat_tag3_rpn_d_11_8_64)
    _lrat_tag3_rpn_d_11_8_66 = mux(((lrat_tag2_entry_size_q == lit(5, width: 4)) & (lrat_tag2_matchline_q[5] == lit(1, width: 1))), lrat_entry2_rpn_q[3..0], _lrat_tag3_rpn_d_11_8_65)
    _lrat_tag3_rpn_d_11_8_67 = mux(((lrat_tag2_entry_size_q == lit(5, width: 4)) & (lrat_tag2_matchline_q[6] == lit(1, width: 1))), lrat_entry1_rpn_q[3..0], _lrat_tag3_rpn_d_11_8_66)
    lrat_tag3_rpn_d_11_8 <= mux(((lrat_tag2_entry_size_q == lit(5, width: 4)) & (lrat_tag2_matchline_q[7] == lit(1, width: 1))), lrat_entry0_rpn_q[3..0], _lrat_tag3_rpn_d_11_8_67)
    _lrat_tag3_rpn_d_15_12_68 = (((lrat_tag2_entry_size_q == lit(5, width: 4)) | (lrat_tag2_entry_size_q == lit(7, width: 4))) & (lrat_tag2_matchline_q[7] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_15_12_69 = (((lrat_tag2_entry_size_q == lit(5, width: 4)) | (lrat_tag2_entry_size_q == lit(7, width: 4))) & (lrat_tag2_matchline_q[6] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_15_12_70 = (((lrat_tag2_entry_size_q == lit(5, width: 4)) | (lrat_tag2_entry_size_q == lit(7, width: 4))) & (lrat_tag2_matchline_q[5] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_15_12_71 = (((lrat_tag2_entry_size_q == lit(5, width: 4)) | (lrat_tag2_entry_size_q == lit(7, width: 4))) & (lrat_tag2_matchline_q[4] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_15_12_72 = (((lrat_tag2_entry_size_q == lit(5, width: 4)) | (lrat_tag2_entry_size_q == lit(7, width: 4))) & (lrat_tag2_matchline_q[3] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_15_12_73 = (((lrat_tag2_entry_size_q == lit(5, width: 4)) | (lrat_tag2_entry_size_q == lit(7, width: 4))) & (lrat_tag2_matchline_q[2] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_15_12_74 = (((lrat_tag2_entry_size_q == lit(5, width: 4)) | (lrat_tag2_entry_size_q == lit(7, width: 4))) & (lrat_tag2_matchline_q[1] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_15_12_75 = (((lrat_tag2_entry_size_q == lit(5, width: 4)) | (lrat_tag2_entry_size_q == lit(7, width: 4))) & (lrat_tag2_matchline_q[0] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_15_12_76 = mux(_lrat_tag3_rpn_d_15_12_74, lrat_entry6_rpn_q[7..4], mux(_lrat_tag3_rpn_d_15_12_75, lrat_entry7_rpn_q[7..4], lrat_tag2_lpn_q[15..12]))
    _lrat_tag3_rpn_d_15_12_77 = mux(_lrat_tag3_rpn_d_15_12_72, lrat_entry4_rpn_q[7..4], mux(_lrat_tag3_rpn_d_15_12_73, lrat_entry5_rpn_q[7..4], _lrat_tag3_rpn_d_15_12_76))
    _lrat_tag3_rpn_d_15_12_78 = mux(_lrat_tag3_rpn_d_15_12_70, lrat_entry2_rpn_q[7..4], mux(_lrat_tag3_rpn_d_15_12_71, lrat_entry3_rpn_q[7..4], _lrat_tag3_rpn_d_15_12_77))
    lrat_tag3_rpn_d_15_12 <= mux(_lrat_tag3_rpn_d_15_12_68, lrat_entry0_rpn_q[7..4], mux(_lrat_tag3_rpn_d_15_12_69, lrat_entry1_rpn_q[7..4], _lrat_tag3_rpn_d_15_12_78))
    _lrat_tag3_rpn_d_17_16_79 = mux((_lrat_supp_pgsize_15 & (lrat_tag2_matchline_q[0] == lit(1, width: 1))), lrat_entry7_rpn_q[9..8], lrat_tag2_lpn_q[17..16])
    _lrat_tag3_rpn_d_17_16_80 = mux((_lrat_supp_pgsize_15 & (lrat_tag2_matchline_q[1] == lit(1, width: 1))), lrat_entry6_rpn_q[9..8], _lrat_tag3_rpn_d_17_16_79)
    _lrat_tag3_rpn_d_17_16_81 = mux((_lrat_supp_pgsize_15 & (lrat_tag2_matchline_q[2] == lit(1, width: 1))), lrat_entry5_rpn_q[9..8], _lrat_tag3_rpn_d_17_16_80)
    _lrat_tag3_rpn_d_17_16_82 = mux((_lrat_supp_pgsize_15 & (lrat_tag2_matchline_q[3] == lit(1, width: 1))), lrat_entry4_rpn_q[9..8], _lrat_tag3_rpn_d_17_16_81)
    _lrat_tag3_rpn_d_17_16_83 = mux((_lrat_supp_pgsize_15 & (lrat_tag2_matchline_q[4] == lit(1, width: 1))), lrat_entry3_rpn_q[9..8], _lrat_tag3_rpn_d_17_16_82)
    _lrat_tag3_rpn_d_17_16_84 = mux((_lrat_supp_pgsize_15 & (lrat_tag2_matchline_q[5] == lit(1, width: 1))), lrat_entry2_rpn_q[9..8], _lrat_tag3_rpn_d_17_16_83)
    _lrat_tag3_rpn_d_17_16_85 = mux((_lrat_supp_pgsize_15 & (lrat_tag2_matchline_q[6] == lit(1, width: 1))), lrat_entry1_rpn_q[9..8], _lrat_tag3_rpn_d_17_16_84)
    lrat_tag3_rpn_d_17_16 <= mux((_lrat_supp_pgsize_15 & (lrat_tag2_matchline_q[7] == lit(1, width: 1))), lrat_entry0_rpn_q[9..8], _lrat_tag3_rpn_d_17_16_85)
    _lrat_tag3_rpn_d_19_18_86 = ((_lrat_supp_pgsize_15 | (lrat_tag2_entry_size_q == lit(10, width: 4))) & (lrat_tag2_matchline_q[7] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_19_18_87 = ((_lrat_supp_pgsize_15 | (lrat_tag2_entry_size_q == lit(10, width: 4))) & (lrat_tag2_matchline_q[6] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_19_18_88 = ((_lrat_supp_pgsize_15 | (lrat_tag2_entry_size_q == lit(10, width: 4))) & (lrat_tag2_matchline_q[5] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_19_18_89 = ((_lrat_supp_pgsize_15 | (lrat_tag2_entry_size_q == lit(10, width: 4))) & (lrat_tag2_matchline_q[4] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_19_18_90 = ((_lrat_supp_pgsize_15 | (lrat_tag2_entry_size_q == lit(10, width: 4))) & (lrat_tag2_matchline_q[3] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_19_18_91 = ((_lrat_supp_pgsize_15 | (lrat_tag2_entry_size_q == lit(10, width: 4))) & (lrat_tag2_matchline_q[2] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_19_18_92 = ((_lrat_supp_pgsize_15 | (lrat_tag2_entry_size_q == lit(10, width: 4))) & (lrat_tag2_matchline_q[1] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_19_18_93 = ((_lrat_supp_pgsize_15 | (lrat_tag2_entry_size_q == lit(10, width: 4))) & (lrat_tag2_matchline_q[0] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_19_18_94 = mux(_lrat_tag3_rpn_d_19_18_92, lrat_entry6_rpn_q[11..10], mux(_lrat_tag3_rpn_d_19_18_93, lrat_entry7_rpn_q[11..10], lrat_tag2_lpn_q[19..18]))
    _lrat_tag3_rpn_d_19_18_95 = mux(_lrat_tag3_rpn_d_19_18_90, lrat_entry4_rpn_q[11..10], mux(_lrat_tag3_rpn_d_19_18_91, lrat_entry5_rpn_q[11..10], _lrat_tag3_rpn_d_19_18_94))
    _lrat_tag3_rpn_d_19_18_96 = mux(_lrat_tag3_rpn_d_19_18_88, lrat_entry2_rpn_q[11..10], mux(_lrat_tag3_rpn_d_19_18_89, lrat_entry3_rpn_q[11..10], _lrat_tag3_rpn_d_19_18_95))
    lrat_tag3_rpn_d_19_18 <= mux(_lrat_tag3_rpn_d_19_18_86, lrat_entry0_rpn_q[11..10], mux(_lrat_tag3_rpn_d_19_18_87, lrat_entry1_rpn_q[11..10], _lrat_tag3_rpn_d_19_18_96))
    _lrat_tag3_rpn_d_21_20_97 = mux((_lrat_supp_pgsize_16 & (lrat_tag2_matchline_q[0] == lit(1, width: 1))), lrat_entry7_rpn_q[13..12], lrat_tag2_lpn_q[21..20])
    _lrat_tag3_rpn_d_21_20_98 = mux((_lrat_supp_pgsize_16 & (lrat_tag2_matchline_q[1] == lit(1, width: 1))), lrat_entry6_rpn_q[13..12], _lrat_tag3_rpn_d_21_20_97)
    _lrat_tag3_rpn_d_21_20_99 = mux((_lrat_supp_pgsize_16 & (lrat_tag2_matchline_q[2] == lit(1, width: 1))), lrat_entry5_rpn_q[13..12], _lrat_tag3_rpn_d_21_20_98)
    _lrat_tag3_rpn_d_21_20_100 = mux((_lrat_supp_pgsize_16 & (lrat_tag2_matchline_q[3] == lit(1, width: 1))), lrat_entry4_rpn_q[13..12], _lrat_tag3_rpn_d_21_20_99)
    _lrat_tag3_rpn_d_21_20_101 = mux((_lrat_supp_pgsize_16 & (lrat_tag2_matchline_q[4] == lit(1, width: 1))), lrat_entry3_rpn_q[13..12], _lrat_tag3_rpn_d_21_20_100)
    _lrat_tag3_rpn_d_21_20_102 = mux((_lrat_supp_pgsize_16 & (lrat_tag2_matchline_q[5] == lit(1, width: 1))), lrat_entry2_rpn_q[13..12], _lrat_tag3_rpn_d_21_20_101)
    _lrat_tag3_rpn_d_21_20_103 = mux((_lrat_supp_pgsize_16 & (lrat_tag2_matchline_q[6] == lit(1, width: 1))), lrat_entry1_rpn_q[13..12], _lrat_tag3_rpn_d_21_20_102)
    lrat_tag3_rpn_d_21_20 <= mux((_lrat_supp_pgsize_16 & (lrat_tag2_matchline_q[7] == lit(1, width: 1))), lrat_entry0_rpn_q[13..12], _lrat_tag3_rpn_d_21_20_103)
    _lrat_tag3_rpn_d_25_22_104 = ((_lrat_supp_pgsize_16 | (lrat_tag2_entry_size_q == lit(12, width: 4))) & (lrat_tag2_matchline_q[7] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_25_22_105 = ((_lrat_supp_pgsize_16 | (lrat_tag2_entry_size_q == lit(12, width: 4))) & (lrat_tag2_matchline_q[6] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_25_22_106 = ((_lrat_supp_pgsize_16 | (lrat_tag2_entry_size_q == lit(12, width: 4))) & (lrat_tag2_matchline_q[5] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_25_22_107 = ((_lrat_supp_pgsize_16 | (lrat_tag2_entry_size_q == lit(12, width: 4))) & (lrat_tag2_matchline_q[4] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_25_22_108 = ((_lrat_supp_pgsize_16 | (lrat_tag2_entry_size_q == lit(12, width: 4))) & (lrat_tag2_matchline_q[3] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_25_22_109 = ((_lrat_supp_pgsize_16 | (lrat_tag2_entry_size_q == lit(12, width: 4))) & (lrat_tag2_matchline_q[2] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_25_22_110 = ((_lrat_supp_pgsize_16 | (lrat_tag2_entry_size_q == lit(12, width: 4))) & (lrat_tag2_matchline_q[1] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_25_22_111 = ((_lrat_supp_pgsize_16 | (lrat_tag2_entry_size_q == lit(12, width: 4))) & (lrat_tag2_matchline_q[0] == lit(1, width: 1)))
    _lrat_tag3_rpn_d_25_22_112 = mux(_lrat_tag3_rpn_d_25_22_110, lrat_entry6_rpn_q[17..14], mux(_lrat_tag3_rpn_d_25_22_111, lrat_entry7_rpn_q[17..14], lrat_tag2_lpn_q[25..22]))
    _lrat_tag3_rpn_d_25_22_113 = mux(_lrat_tag3_rpn_d_25_22_108, lrat_entry4_rpn_q[17..14], mux(_lrat_tag3_rpn_d_25_22_109, lrat_entry5_rpn_q[17..14], _lrat_tag3_rpn_d_25_22_112))
    _lrat_tag3_rpn_d_25_22_114 = mux(_lrat_tag3_rpn_d_25_22_106, lrat_entry2_rpn_q[17..14], mux(_lrat_tag3_rpn_d_25_22_107, lrat_entry3_rpn_q[17..14], _lrat_tag3_rpn_d_25_22_113))
    lrat_tag3_rpn_d_25_22 <= mux(_lrat_tag3_rpn_d_25_22_104, lrat_entry0_rpn_q[17..14], mux(_lrat_tag3_rpn_d_25_22_105, lrat_entry1_rpn_q[17..14], _lrat_tag3_rpn_d_25_22_114))
    _lrat_tag3_rpn_d_27_26_115 = mux((_lrat_supp_pgsize_17 & (lrat_tag2_matchline_q[0] == lit(1, width: 1))), lrat_entry7_rpn_q[19..18], lrat_tag2_lpn_q[27..26])
    _lrat_tag3_rpn_d_27_26_116 = mux((_lrat_supp_pgsize_17 & (lrat_tag2_matchline_q[1] == lit(1, width: 1))), lrat_entry6_rpn_q[19..18], _lrat_tag3_rpn_d_27_26_115)
    _lrat_tag3_rpn_d_27_26_117 = mux((_lrat_supp_pgsize_17 & (lrat_tag2_matchline_q[2] == lit(1, width: 1))), lrat_entry5_rpn_q[19..18], _lrat_tag3_rpn_d_27_26_116)
    _lrat_tag3_rpn_d_27_26_118 = mux((_lrat_supp_pgsize_17 & (lrat_tag2_matchline_q[3] == lit(1, width: 1))), lrat_entry4_rpn_q[19..18], _lrat_tag3_rpn_d_27_26_117)
    _lrat_tag3_rpn_d_27_26_119 = mux((_lrat_supp_pgsize_17 & (lrat_tag2_matchline_q[4] == lit(1, width: 1))), lrat_entry3_rpn_q[19..18], _lrat_tag3_rpn_d_27_26_118)
    _lrat_tag3_rpn_d_27_26_120 = mux((_lrat_supp_pgsize_17 & (lrat_tag2_matchline_q[5] == lit(1, width: 1))), lrat_entry2_rpn_q[19..18], _lrat_tag3_rpn_d_27_26_119)
    _lrat_tag3_rpn_d_27_26_121 = mux((_lrat_supp_pgsize_17 & (lrat_tag2_matchline_q[6] == lit(1, width: 1))), lrat_entry1_rpn_q[19..18], _lrat_tag3_rpn_d_27_26_120)
    lrat_tag3_rpn_d_27_26 <= mux((_lrat_supp_pgsize_17 & (lrat_tag2_matchline_q[7] == lit(1, width: 1))), lrat_entry0_rpn_q[19..18], _lrat_tag3_rpn_d_27_26_121)
    _lrat_tag3_rpn_d_29_28_122 = mux((lrat_tag2_matchline_q[0] == lit(1, width: 1)), lrat_entry7_rpn_q[21..20], lrat_tag2_lpn_q[29..28])
    _lrat_tag3_rpn_d_29_28_123 = mux((lrat_tag2_matchline_q[1] == lit(1, width: 1)), lrat_entry6_rpn_q[21..20], _lrat_tag3_rpn_d_29_28_122)
    _lrat_tag3_rpn_d_29_28_124 = mux((lrat_tag2_matchline_q[2] == lit(1, width: 1)), lrat_entry5_rpn_q[21..20], _lrat_tag3_rpn_d_29_28_123)
    _lrat_tag3_rpn_d_29_28_125 = mux((lrat_tag2_matchline_q[3] == lit(1, width: 1)), lrat_entry4_rpn_q[21..20], _lrat_tag3_rpn_d_29_28_124)
    _lrat_tag3_rpn_d_29_28_126 = mux((lrat_tag2_matchline_q[4] == lit(1, width: 1)), lrat_entry3_rpn_q[21..20], _lrat_tag3_rpn_d_29_28_125)
    _lrat_tag3_rpn_d_29_28_127 = mux((lrat_tag2_matchline_q[5] == lit(1, width: 1)), lrat_entry2_rpn_q[21..20], _lrat_tag3_rpn_d_29_28_126)
    _lrat_tag3_rpn_d_29_28_128 = mux((lrat_tag2_matchline_q[6] == lit(1, width: 1)), lrat_entry1_rpn_q[21..20], _lrat_tag3_rpn_d_29_28_127)
    lrat_tag3_rpn_d_29_28 <= mux((lrat_tag2_matchline_q[7] == lit(1, width: 1)), lrat_entry0_rpn_q[21..20], _lrat_tag3_rpn_d_29_28_128)
    lrat_tag3_rpn_d <= cat(
      lrat_tag3_rpn_d_29_28, lrat_tag3_rpn_d_27_26, lrat_tag3_rpn_d_25_22, lrat_tag3_rpn_d_21_20,
      lrat_tag3_rpn_d_19_18, lrat_tag3_rpn_d_17_16, lrat_tag3_rpn_d_15_12, lrat_tag3_rpn_d_11_8,
      lrat_tag3_rpn_d_7_0
    )
    lrat_datain_rpn_d_11_0 <= mux((ex5_valid_q[1] == lit(1, width: 1)), mas3_0_rpnl[19..8], mux((ex5_valid_q[0] == lit(1, width: 1)), mas3_1_rpnl[19..8], lrat_datain_rpn_q[11..0]))
    lrat_datain_rpn_d_21_12 <= mux((ex5_valid_q[1] == lit(1, width: 1)), mas7_0_rpnu, mux((ex5_valid_q[0] == lit(1, width: 1)), mas7_1_rpnu, lrat_datain_rpn_q[21..12]))
    lrat_datain_rpn_d <= cat(lrat_datain_rpn_d_21_12, lrat_datain_rpn_d_11_0)
    _lrat_mas2_epn_d_7_0_129 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(7, width: 3))), lit(0, width: 8), lrat_mas2_epn_q[7..0])
    _lrat_mas2_epn_d_7_0_130 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(6, width: 3))), lit(0, width: 8), _lrat_mas2_epn_d_7_0_129)
    _lrat_mas2_epn_d_7_0_131 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(5, width: 3))), lit(0, width: 8), _lrat_mas2_epn_d_7_0_130)
    _lrat_mas2_epn_d_7_0_132 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(4, width: 3))), lit(0, width: 8), _lrat_mas2_epn_d_7_0_131)
    _lrat_mas2_epn_d_7_0_133 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(3, width: 3))), lit(0, width: 8), _lrat_mas2_epn_d_7_0_132)
    _lrat_mas2_epn_d_7_0_134 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(2, width: 3))), lit(0, width: 8), _lrat_mas2_epn_d_7_0_133)
    _lrat_mas2_epn_d_7_0_135 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(1, width: 3))), lit(0, width: 8), _lrat_mas2_epn_d_7_0_134)
    lrat_mas2_epn_d_7_0 <= mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(0, width: 3))), lit(0, width: 8), _lrat_mas2_epn_d_7_0_135)
    _lrat_mas2_epn_d_29_8_136 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(7, width: 3))), lrat_entry7_lpn_q, lrat_mas2_epn_q[29..8])
    _lrat_mas2_epn_d_29_8_137 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(6, width: 3))), lrat_entry6_lpn_q, _lrat_mas2_epn_d_29_8_136)
    _lrat_mas2_epn_d_29_8_138 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(5, width: 3))), lrat_entry5_lpn_q, _lrat_mas2_epn_d_29_8_137)
    _lrat_mas2_epn_d_29_8_139 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(4, width: 3))), lrat_entry4_lpn_q, _lrat_mas2_epn_d_29_8_138)
    _lrat_mas2_epn_d_29_8_140 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(3, width: 3))), lrat_entry3_lpn_q, _lrat_mas2_epn_d_29_8_139)
    _lrat_mas2_epn_d_29_8_141 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(2, width: 3))), lrat_entry2_lpn_q, _lrat_mas2_epn_d_29_8_140)
    _lrat_mas2_epn_d_29_8_142 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(1, width: 3))), lrat_entry1_lpn_q, _lrat_mas2_epn_d_29_8_141)
    lrat_mas2_epn_d_29_8 <= mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(0, width: 3))), lrat_entry0_lpn_q, _lrat_mas2_epn_d_29_8_142)
    lrat_mas2_epn_d <= cat(lrat_mas2_epn_d_29_8, lrat_mas2_epn_d_7_0)
    _lrat_mas3_rpnl_d_7_0_143 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(7, width: 3))), lit(0, width: 8), lrat_mas3_rpnl_q[7..0])
    _lrat_mas3_rpnl_d_7_0_144 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(6, width: 3))), lit(0, width: 8), _lrat_mas3_rpnl_d_7_0_143)
    _lrat_mas3_rpnl_d_7_0_145 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(5, width: 3))), lit(0, width: 8), _lrat_mas3_rpnl_d_7_0_144)
    _lrat_mas3_rpnl_d_7_0_146 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(4, width: 3))), lit(0, width: 8), _lrat_mas3_rpnl_d_7_0_145)
    _lrat_mas3_rpnl_d_7_0_147 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(3, width: 3))), lit(0, width: 8), _lrat_mas3_rpnl_d_7_0_146)
    _lrat_mas3_rpnl_d_7_0_148 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(2, width: 3))), lit(0, width: 8), _lrat_mas3_rpnl_d_7_0_147)
    _lrat_mas3_rpnl_d_7_0_149 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(1, width: 3))), lit(0, width: 8), _lrat_mas3_rpnl_d_7_0_148)
    lrat_mas3_rpnl_d_7_0 <= mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(0, width: 3))), lit(0, width: 8), _lrat_mas3_rpnl_d_7_0_149)
    _lrat_mas3_rpnl_d_19_8_150 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(7, width: 3))), lrat_entry7_rpn_q[11..0], lrat_mas3_rpnl_q[19..8])
    _lrat_mas3_rpnl_d_19_8_151 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(6, width: 3))), lrat_entry6_rpn_q[11..0], _lrat_mas3_rpnl_d_19_8_150)
    _lrat_mas3_rpnl_d_19_8_152 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(5, width: 3))), lrat_entry5_rpn_q[11..0], _lrat_mas3_rpnl_d_19_8_151)
    _lrat_mas3_rpnl_d_19_8_153 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(4, width: 3))), lrat_entry4_rpn_q[11..0], _lrat_mas3_rpnl_d_19_8_152)
    _lrat_mas3_rpnl_d_19_8_154 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(3, width: 3))), lrat_entry3_rpn_q[11..0], _lrat_mas3_rpnl_d_19_8_153)
    _lrat_mas3_rpnl_d_19_8_155 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(2, width: 3))), lrat_entry2_rpn_q[11..0], _lrat_mas3_rpnl_d_19_8_154)
    _lrat_mas3_rpnl_d_19_8_156 = mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(1, width: 3))), lrat_entry1_rpn_q[11..0], _lrat_mas3_rpnl_d_19_8_155)
    lrat_mas3_rpnl_d_19_8 <= mux(((reduce_or(ex5_valid_q) == lit(1, width: 1)) & (ex5_esel_q == lit(0, width: 3))), lrat_entry0_rpn_q[11..0], _lrat_mas3_rpnl_d_19_8_156)
    lrat_mas3_rpnl_d <= cat(lrat_mas3_rpnl_d_19_8, lrat_mas3_rpnl_d_7_0)
    _lrat_mas_act_d_0_0_157 = (((reduce_or(ex4_valid_q) & reduce_or(ex4_ttype_q)) | mmucr2_act_override) & xu_mm_ccr2_notlb_b)
    _lrat_mas_act_d_0_0_158 = (((reduce_or(ex5_valid_q) & reduce_or(ex5_ttype_q)) | mmucr2_act_override) & xu_mm_ccr2_notlb_b)
    _lrat_mas_act_d_0_0_159 = (((reduce_or(ex6_valid_q) & reduce_or(ex6_ttype_q)) | mmucr2_act_override) & xu_mm_ccr2_notlb_b)
    lrat_mas_act_d_0_0 <= ((_lrat_mas_act_d_0_0_157 | _lrat_mas_act_d_0_0_158) | _lrat_mas_act_d_0_0_159)
    lrat_mas_act_d_1_1 <= _lrat_mas_act_d_0_0_157
    lrat_mas_act_d_2_2 <= _lrat_mas_act_d_0_0_157
    lrat_mas_act_d <= cat(lrat_mas_act_d_2_2, lrat_mas_act_d_1_1, lrat_mas_act_d_0_0)
    lrat_datain_act_d_0_0 <= _lrat_mas_act_d_0_0_157
    lrat_datain_act_d_1_1 <= _lrat_mas_act_d_0_0_157
    lrat_datain_act_d <= cat(lrat_datain_act_d_1_1, lrat_datain_act_d_0_0)
    lrat_entry0_cmpmask_d_0_0 <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_size_gte_16MB, lrat_entry0_cmpmask_q[0])
    lrat_entry0_cmpmask_d_1_1 <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_size_gte_256MB, lrat_entry0_cmpmask_q[1])
    lrat_entry0_cmpmask_d_2_2 <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_size_gte_1GB, lrat_entry0_cmpmask_q[2])
    lrat_entry0_cmpmask_d_3_3 <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_size_gte_4GB, lrat_entry0_cmpmask_q[3])
    lrat_entry0_cmpmask_d_4_4 <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_size_gte_16GB, lrat_entry0_cmpmask_q[4])
    lrat_entry0_cmpmask_d_5_5 <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_size_gte_256GB, lrat_entry0_cmpmask_q[5])
    lrat_entry0_cmpmask_d_6_6 <= mux((lrat_entry0_wren == lit(1, width: 1)), lrat_datain_size_gte_1TB, lrat_entry0_cmpmask_q[6])
    lrat_entry0_cmpmask_d <= cat(
      lrat_entry0_cmpmask_d_6_6, lrat_entry0_cmpmask_d_5_5, lrat_entry0_cmpmask_d_4_4,
      lrat_entry0_cmpmask_d_3_3, lrat_entry0_cmpmask_d_2_2, lrat_entry0_cmpmask_d_1_1,
      lrat_entry0_cmpmask_d_0_0
    )
    lrat_entry0_xbitmask_d_0_0 <= mux((lrat_entry0_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(7, width: 4)), lrat_entry0_xbitmask_q[0])
    lrat_entry0_xbitmask_d_1_1 <= mux((lrat_entry0_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(9, width: 4)), lrat_entry0_xbitmask_q[1])
    lrat_entry0_xbitmask_d_2_2 <= mux((lrat_entry0_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(10, width: 4)), lrat_entry0_xbitmask_q[2])
    lrat_entry0_xbitmask_d_3_3 <= mux((lrat_entry0_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(11, width: 4)), lrat_entry0_xbitmask_q[3])
    lrat_entry0_xbitmask_d_4_4 <= mux((lrat_entry0_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(12, width: 4)), lrat_entry0_xbitmask_q[4])
    lrat_entry0_xbitmask_d_5_5 <= mux((lrat_entry0_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(14, width: 4)), lrat_entry0_xbitmask_q[5])
    lrat_entry0_xbitmask_d_6_6 <= mux((lrat_entry0_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(15, width: 4)), lrat_entry0_xbitmask_q[6])
    lrat_entry0_xbitmask_d <= cat(
      lrat_entry0_xbitmask_d_6_6, lrat_entry0_xbitmask_d_5_5, lrat_entry0_xbitmask_d_4_4,
      lrat_entry0_xbitmask_d_3_3, lrat_entry0_xbitmask_d_2_2, lrat_entry0_xbitmask_d_1_1,
      lrat_entry0_xbitmask_d_0_0
    )
    lrat_entry1_cmpmask_d_0_0 <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_size_gte_16MB, lrat_entry1_cmpmask_q[0])
    lrat_entry1_cmpmask_d_1_1 <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_size_gte_256MB, lrat_entry1_cmpmask_q[1])
    lrat_entry1_cmpmask_d_2_2 <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_size_gte_1GB, lrat_entry1_cmpmask_q[2])
    lrat_entry1_cmpmask_d_3_3 <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_size_gte_4GB, lrat_entry1_cmpmask_q[3])
    lrat_entry1_cmpmask_d_4_4 <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_size_gte_16GB, lrat_entry1_cmpmask_q[4])
    lrat_entry1_cmpmask_d_5_5 <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_size_gte_256GB, lrat_entry1_cmpmask_q[5])
    lrat_entry1_cmpmask_d_6_6 <= mux((lrat_entry1_wren == lit(1, width: 1)), lrat_datain_size_gte_1TB, lrat_entry1_cmpmask_q[6])
    lrat_entry1_cmpmask_d <= cat(
      lrat_entry1_cmpmask_d_6_6, lrat_entry1_cmpmask_d_5_5, lrat_entry1_cmpmask_d_4_4,
      lrat_entry1_cmpmask_d_3_3, lrat_entry1_cmpmask_d_2_2, lrat_entry1_cmpmask_d_1_1,
      lrat_entry1_cmpmask_d_0_0
    )
    lrat_entry1_xbitmask_d_0_0 <= mux((lrat_entry1_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(7, width: 4)), lrat_entry1_xbitmask_q[0])
    lrat_entry1_xbitmask_d_1_1 <= mux((lrat_entry1_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(9, width: 4)), lrat_entry1_xbitmask_q[1])
    lrat_entry1_xbitmask_d_2_2 <= mux((lrat_entry1_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(10, width: 4)), lrat_entry1_xbitmask_q[2])
    lrat_entry1_xbitmask_d_3_3 <= mux((lrat_entry1_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(11, width: 4)), lrat_entry1_xbitmask_q[3])
    lrat_entry1_xbitmask_d_4_4 <= mux((lrat_entry1_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(12, width: 4)), lrat_entry1_xbitmask_q[4])
    lrat_entry1_xbitmask_d_5_5 <= mux((lrat_entry1_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(14, width: 4)), lrat_entry1_xbitmask_q[5])
    lrat_entry1_xbitmask_d_6_6 <= mux((lrat_entry1_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(15, width: 4)), lrat_entry1_xbitmask_q[6])
    lrat_entry1_xbitmask_d <= cat(
      lrat_entry1_xbitmask_d_6_6, lrat_entry1_xbitmask_d_5_5, lrat_entry1_xbitmask_d_4_4,
      lrat_entry1_xbitmask_d_3_3, lrat_entry1_xbitmask_d_2_2, lrat_entry1_xbitmask_d_1_1,
      lrat_entry1_xbitmask_d_0_0
    )
    lrat_entry2_cmpmask_d_0_0 <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_size_gte_16MB, lrat_entry2_cmpmask_q[0])
    lrat_entry2_cmpmask_d_1_1 <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_size_gte_256MB, lrat_entry2_cmpmask_q[1])
    lrat_entry2_cmpmask_d_2_2 <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_size_gte_1GB, lrat_entry2_cmpmask_q[2])
    lrat_entry2_cmpmask_d_3_3 <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_size_gte_4GB, lrat_entry2_cmpmask_q[3])
    lrat_entry2_cmpmask_d_4_4 <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_size_gte_16GB, lrat_entry2_cmpmask_q[4])
    lrat_entry2_cmpmask_d_5_5 <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_size_gte_256GB, lrat_entry2_cmpmask_q[5])
    lrat_entry2_cmpmask_d_6_6 <= mux((lrat_entry2_wren == lit(1, width: 1)), lrat_datain_size_gte_1TB, lrat_entry2_cmpmask_q[6])
    lrat_entry2_cmpmask_d <= cat(
      lrat_entry2_cmpmask_d_6_6, lrat_entry2_cmpmask_d_5_5, lrat_entry2_cmpmask_d_4_4,
      lrat_entry2_cmpmask_d_3_3, lrat_entry2_cmpmask_d_2_2, lrat_entry2_cmpmask_d_1_1,
      lrat_entry2_cmpmask_d_0_0
    )
    lrat_entry2_xbitmask_d_0_0 <= mux((lrat_entry2_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(7, width: 4)), lrat_entry2_xbitmask_q[0])
    lrat_entry2_xbitmask_d_1_1 <= mux((lrat_entry2_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(9, width: 4)), lrat_entry2_xbitmask_q[1])
    lrat_entry2_xbitmask_d_2_2 <= mux((lrat_entry2_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(10, width: 4)), lrat_entry2_xbitmask_q[2])
    lrat_entry2_xbitmask_d_3_3 <= mux((lrat_entry2_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(11, width: 4)), lrat_entry2_xbitmask_q[3])
    lrat_entry2_xbitmask_d_4_4 <= mux((lrat_entry2_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(12, width: 4)), lrat_entry2_xbitmask_q[4])
    lrat_entry2_xbitmask_d_5_5 <= mux((lrat_entry2_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(14, width: 4)), lrat_entry2_xbitmask_q[5])
    lrat_entry2_xbitmask_d_6_6 <= mux((lrat_entry2_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(15, width: 4)), lrat_entry2_xbitmask_q[6])
    lrat_entry2_xbitmask_d <= cat(
      lrat_entry2_xbitmask_d_6_6, lrat_entry2_xbitmask_d_5_5, lrat_entry2_xbitmask_d_4_4,
      lrat_entry2_xbitmask_d_3_3, lrat_entry2_xbitmask_d_2_2, lrat_entry2_xbitmask_d_1_1,
      lrat_entry2_xbitmask_d_0_0
    )
    lrat_entry3_cmpmask_d_0_0 <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_size_gte_16MB, lrat_entry3_cmpmask_q[0])
    lrat_entry3_cmpmask_d_1_1 <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_size_gte_256MB, lrat_entry3_cmpmask_q[1])
    lrat_entry3_cmpmask_d_2_2 <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_size_gte_1GB, lrat_entry3_cmpmask_q[2])
    lrat_entry3_cmpmask_d_3_3 <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_size_gte_4GB, lrat_entry3_cmpmask_q[3])
    lrat_entry3_cmpmask_d_4_4 <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_size_gte_16GB, lrat_entry3_cmpmask_q[4])
    lrat_entry3_cmpmask_d_5_5 <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_size_gte_256GB, lrat_entry3_cmpmask_q[5])
    lrat_entry3_cmpmask_d_6_6 <= mux((lrat_entry3_wren == lit(1, width: 1)), lrat_datain_size_gte_1TB, lrat_entry3_cmpmask_q[6])
    lrat_entry3_cmpmask_d <= cat(
      lrat_entry3_cmpmask_d_6_6, lrat_entry3_cmpmask_d_5_5, lrat_entry3_cmpmask_d_4_4,
      lrat_entry3_cmpmask_d_3_3, lrat_entry3_cmpmask_d_2_2, lrat_entry3_cmpmask_d_1_1,
      lrat_entry3_cmpmask_d_0_0
    )
    lrat_entry3_xbitmask_d_0_0 <= mux((lrat_entry3_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(7, width: 4)), lrat_entry3_xbitmask_q[0])
    lrat_entry3_xbitmask_d_1_1 <= mux((lrat_entry3_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(9, width: 4)), lrat_entry3_xbitmask_q[1])
    lrat_entry3_xbitmask_d_2_2 <= mux((lrat_entry3_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(10, width: 4)), lrat_entry3_xbitmask_q[2])
    lrat_entry3_xbitmask_d_3_3 <= mux((lrat_entry3_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(11, width: 4)), lrat_entry3_xbitmask_q[3])
    lrat_entry3_xbitmask_d_4_4 <= mux((lrat_entry3_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(12, width: 4)), lrat_entry3_xbitmask_q[4])
    lrat_entry3_xbitmask_d_5_5 <= mux((lrat_entry3_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(14, width: 4)), lrat_entry3_xbitmask_q[5])
    lrat_entry3_xbitmask_d_6_6 <= mux((lrat_entry3_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(15, width: 4)), lrat_entry3_xbitmask_q[6])
    lrat_entry3_xbitmask_d <= cat(
      lrat_entry3_xbitmask_d_6_6, lrat_entry3_xbitmask_d_5_5, lrat_entry3_xbitmask_d_4_4,
      lrat_entry3_xbitmask_d_3_3, lrat_entry3_xbitmask_d_2_2, lrat_entry3_xbitmask_d_1_1,
      lrat_entry3_xbitmask_d_0_0
    )
    lrat_entry4_cmpmask_d_0_0 <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_size_gte_16MB, lrat_entry4_cmpmask_q[0])
    lrat_entry4_cmpmask_d_1_1 <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_size_gte_256MB, lrat_entry4_cmpmask_q[1])
    lrat_entry4_cmpmask_d_2_2 <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_size_gte_1GB, lrat_entry4_cmpmask_q[2])
    lrat_entry4_cmpmask_d_3_3 <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_size_gte_4GB, lrat_entry4_cmpmask_q[3])
    lrat_entry4_cmpmask_d_4_4 <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_size_gte_16GB, lrat_entry4_cmpmask_q[4])
    lrat_entry4_cmpmask_d_5_5 <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_size_gte_256GB, lrat_entry4_cmpmask_q[5])
    lrat_entry4_cmpmask_d_6_6 <= mux((lrat_entry4_wren == lit(1, width: 1)), lrat_datain_size_gte_1TB, lrat_entry4_cmpmask_q[6])
    lrat_entry4_cmpmask_d <= cat(
      lrat_entry4_cmpmask_d_6_6, lrat_entry4_cmpmask_d_5_5, lrat_entry4_cmpmask_d_4_4,
      lrat_entry4_cmpmask_d_3_3, lrat_entry4_cmpmask_d_2_2, lrat_entry4_cmpmask_d_1_1,
      lrat_entry4_cmpmask_d_0_0
    )
    lrat_entry4_xbitmask_d_0_0 <= mux((lrat_entry4_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(7, width: 4)), lrat_entry4_xbitmask_q[0])
    lrat_entry4_xbitmask_d_1_1 <= mux((lrat_entry4_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(9, width: 4)), lrat_entry4_xbitmask_q[1])
    lrat_entry4_xbitmask_d_2_2 <= mux((lrat_entry4_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(10, width: 4)), lrat_entry4_xbitmask_q[2])
    lrat_entry4_xbitmask_d_3_3 <= mux((lrat_entry4_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(11, width: 4)), lrat_entry4_xbitmask_q[3])
    lrat_entry4_xbitmask_d_4_4 <= mux((lrat_entry4_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(12, width: 4)), lrat_entry4_xbitmask_q[4])
    lrat_entry4_xbitmask_d_5_5 <= mux((lrat_entry4_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(14, width: 4)), lrat_entry4_xbitmask_q[5])
    lrat_entry4_xbitmask_d_6_6 <= mux((lrat_entry4_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(15, width: 4)), lrat_entry4_xbitmask_q[6])
    lrat_entry4_xbitmask_d <= cat(
      lrat_entry4_xbitmask_d_6_6, lrat_entry4_xbitmask_d_5_5, lrat_entry4_xbitmask_d_4_4,
      lrat_entry4_xbitmask_d_3_3, lrat_entry4_xbitmask_d_2_2, lrat_entry4_xbitmask_d_1_1,
      lrat_entry4_xbitmask_d_0_0
    )
    lrat_entry5_cmpmask_d_0_0 <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_size_gte_16MB, lrat_entry5_cmpmask_q[0])
    lrat_entry5_cmpmask_d_1_1 <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_size_gte_256MB, lrat_entry5_cmpmask_q[1])
    lrat_entry5_cmpmask_d_2_2 <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_size_gte_1GB, lrat_entry5_cmpmask_q[2])
    lrat_entry5_cmpmask_d_3_3 <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_size_gte_4GB, lrat_entry5_cmpmask_q[3])
    lrat_entry5_cmpmask_d_4_4 <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_size_gte_16GB, lrat_entry5_cmpmask_q[4])
    lrat_entry5_cmpmask_d_5_5 <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_size_gte_256GB, lrat_entry5_cmpmask_q[5])
    lrat_entry5_cmpmask_d_6_6 <= mux((lrat_entry5_wren == lit(1, width: 1)), lrat_datain_size_gte_1TB, lrat_entry5_cmpmask_q[6])
    lrat_entry5_cmpmask_d <= cat(
      lrat_entry5_cmpmask_d_6_6, lrat_entry5_cmpmask_d_5_5, lrat_entry5_cmpmask_d_4_4,
      lrat_entry5_cmpmask_d_3_3, lrat_entry5_cmpmask_d_2_2, lrat_entry5_cmpmask_d_1_1,
      lrat_entry5_cmpmask_d_0_0
    )
    lrat_entry5_xbitmask_d_0_0 <= mux((lrat_entry5_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(7, width: 4)), lrat_entry5_xbitmask_q[0])
    lrat_entry5_xbitmask_d_1_1 <= mux((lrat_entry5_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(9, width: 4)), lrat_entry5_xbitmask_q[1])
    lrat_entry5_xbitmask_d_2_2 <= mux((lrat_entry5_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(10, width: 4)), lrat_entry5_xbitmask_q[2])
    lrat_entry5_xbitmask_d_3_3 <= mux((lrat_entry5_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(11, width: 4)), lrat_entry5_xbitmask_q[3])
    lrat_entry5_xbitmask_d_4_4 <= mux((lrat_entry5_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(12, width: 4)), lrat_entry5_xbitmask_q[4])
    lrat_entry5_xbitmask_d_5_5 <= mux((lrat_entry5_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(14, width: 4)), lrat_entry5_xbitmask_q[5])
    lrat_entry5_xbitmask_d_6_6 <= mux((lrat_entry5_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(15, width: 4)), lrat_entry5_xbitmask_q[6])
    lrat_entry5_xbitmask_d <= cat(
      lrat_entry5_xbitmask_d_6_6, lrat_entry5_xbitmask_d_5_5, lrat_entry5_xbitmask_d_4_4,
      lrat_entry5_xbitmask_d_3_3, lrat_entry5_xbitmask_d_2_2, lrat_entry5_xbitmask_d_1_1,
      lrat_entry5_xbitmask_d_0_0
    )
    lrat_entry6_cmpmask_d_0_0 <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_size_gte_16MB, lrat_entry6_cmpmask_q[0])
    lrat_entry6_cmpmask_d_1_1 <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_size_gte_256MB, lrat_entry6_cmpmask_q[1])
    lrat_entry6_cmpmask_d_2_2 <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_size_gte_1GB, lrat_entry6_cmpmask_q[2])
    lrat_entry6_cmpmask_d_3_3 <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_size_gte_4GB, lrat_entry6_cmpmask_q[3])
    lrat_entry6_cmpmask_d_4_4 <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_size_gte_16GB, lrat_entry6_cmpmask_q[4])
    lrat_entry6_cmpmask_d_5_5 <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_size_gte_256GB, lrat_entry6_cmpmask_q[5])
    lrat_entry6_cmpmask_d_6_6 <= mux((lrat_entry6_wren == lit(1, width: 1)), lrat_datain_size_gte_1TB, lrat_entry6_cmpmask_q[6])
    lrat_entry6_cmpmask_d <= cat(
      lrat_entry6_cmpmask_d_6_6, lrat_entry6_cmpmask_d_5_5, lrat_entry6_cmpmask_d_4_4,
      lrat_entry6_cmpmask_d_3_3, lrat_entry6_cmpmask_d_2_2, lrat_entry6_cmpmask_d_1_1,
      lrat_entry6_cmpmask_d_0_0
    )
    lrat_entry6_xbitmask_d_0_0 <= mux((lrat_entry6_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(7, width: 4)), lrat_entry6_xbitmask_q[0])
    lrat_entry6_xbitmask_d_1_1 <= mux((lrat_entry6_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(9, width: 4)), lrat_entry6_xbitmask_q[1])
    lrat_entry6_xbitmask_d_2_2 <= mux((lrat_entry6_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(10, width: 4)), lrat_entry6_xbitmask_q[2])
    lrat_entry6_xbitmask_d_3_3 <= mux((lrat_entry6_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(11, width: 4)), lrat_entry6_xbitmask_q[3])
    lrat_entry6_xbitmask_d_4_4 <= mux((lrat_entry6_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(12, width: 4)), lrat_entry6_xbitmask_q[4])
    lrat_entry6_xbitmask_d_5_5 <= mux((lrat_entry6_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(14, width: 4)), lrat_entry6_xbitmask_q[5])
    lrat_entry6_xbitmask_d_6_6 <= mux((lrat_entry6_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(15, width: 4)), lrat_entry6_xbitmask_q[6])
    lrat_entry6_xbitmask_d <= cat(
      lrat_entry6_xbitmask_d_6_6, lrat_entry6_xbitmask_d_5_5, lrat_entry6_xbitmask_d_4_4,
      lrat_entry6_xbitmask_d_3_3, lrat_entry6_xbitmask_d_2_2, lrat_entry6_xbitmask_d_1_1,
      lrat_entry6_xbitmask_d_0_0
    )
    lrat_entry7_cmpmask_d_0_0 <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_size_gte_16MB, lrat_entry7_cmpmask_q[0])
    lrat_entry7_cmpmask_d_1_1 <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_size_gte_256MB, lrat_entry7_cmpmask_q[1])
    lrat_entry7_cmpmask_d_2_2 <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_size_gte_1GB, lrat_entry7_cmpmask_q[2])
    lrat_entry7_cmpmask_d_3_3 <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_size_gte_4GB, lrat_entry7_cmpmask_q[3])
    lrat_entry7_cmpmask_d_4_4 <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_size_gte_16GB, lrat_entry7_cmpmask_q[4])
    lrat_entry7_cmpmask_d_5_5 <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_size_gte_256GB, lrat_entry7_cmpmask_q[5])
    lrat_entry7_cmpmask_d_6_6 <= mux((lrat_entry7_wren == lit(1, width: 1)), lrat_datain_size_gte_1TB, lrat_entry7_cmpmask_q[6])
    lrat_entry7_cmpmask_d <= cat(
      lrat_entry7_cmpmask_d_6_6, lrat_entry7_cmpmask_d_5_5, lrat_entry7_cmpmask_d_4_4,
      lrat_entry7_cmpmask_d_3_3, lrat_entry7_cmpmask_d_2_2, lrat_entry7_cmpmask_d_1_1,
      lrat_entry7_cmpmask_d_0_0
    )
    lrat_entry7_xbitmask_d_0_0 <= mux((lrat_entry7_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(7, width: 4)), lrat_entry7_xbitmask_q[0])
    lrat_entry7_xbitmask_d_1_1 <= mux((lrat_entry7_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(9, width: 4)), lrat_entry7_xbitmask_q[1])
    lrat_entry7_xbitmask_d_2_2 <= mux((lrat_entry7_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(10, width: 4)), lrat_entry7_xbitmask_q[2])
    lrat_entry7_xbitmask_d_3_3 <= mux((lrat_entry7_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(11, width: 4)), lrat_entry7_xbitmask_q[3])
    lrat_entry7_xbitmask_d_4_4 <= mux((lrat_entry7_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(12, width: 4)), lrat_entry7_xbitmask_q[4])
    lrat_entry7_xbitmask_d_5_5 <= mux((lrat_entry7_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(14, width: 4)), lrat_entry7_xbitmask_q[5])
    lrat_entry7_xbitmask_d_6_6 <= mux((lrat_entry7_wren == lit(1, width: 1)), (lrat_datain_size_q == lit(15, width: 4)), lrat_entry7_xbitmask_q[6])
    lrat_entry7_xbitmask_d <= cat(
      lrat_entry7_xbitmask_d_6_6, lrat_entry7_xbitmask_d_5_5, lrat_entry7_xbitmask_d_4_4,
      lrat_entry7_xbitmask_d_3_3, lrat_entry7_xbitmask_d_2_2, lrat_entry7_xbitmask_d_1_1,
      lrat_entry7_xbitmask_d_0_0
    )
    lrat_mas2_epn_19_0 <= lrat_mas2_epn_q[19..0]
    lrat_mas2_epn_29_20 <= lrat_mas2_epn_q[29..20]
    lrat_mas2_epn <= cat(lit(0, width: 22), lrat_mas2_epn_29_20, lrat_mas2_epn_19_0)
    unused_dc_0_0 <= ex6_illeg_instr[1]
    unused_dc_1_1 <= (reduce_or(mas2_0_epn[1..0]) | reduce_or(mas2_1_epn[1..0]))
    unused_dc_2_2 <= (reduce_or(mas2_0_epn[3..2]) | reduce_or(mas2_1_epn[3..2]))
    unused_dc_3_3 <= (reduce_or(mas2_0_epn[5..4]) | reduce_or(mas2_1_epn[5..4]))
    unused_dc_4_4 <= (reduce_or(mas2_0_epn[7..6]) | reduce_or(mas2_1_epn[7..6]))
    unused_dc_5_5 <= ex6_ttype_q[4]
    unused_dc_6_6 <= reduce_or(cat(tlb_tag0_type[7..6], tlb_tag0_type[4..2]))
    unused_dc_12_12 <= reduce_or(lcb_mpw1_dc_b[3..0])
    unused_dc_13_13 <= reduce_or(lcb_delay_lclkr_dc[3..0])
    unused_dc <= cat(
      unused_dc_13_13, unused_dc_12_12, pc_func_sl_force, pc_func_sl_thold_0_b, tc_scan_dis_dc_b,
      tc_scan_diag_dc, tc_lbist_en_dc, unused_dc_6_6, unused_dc_5_5, unused_dc_4_4, unused_dc_3_3,
      unused_dc_2_2, unused_dc_1_1, unused_dc_0_0
    )
    unused_dc_threads_0_0 <= tlb_tag0_thdid[0]
    unused_dc_threads_1_1 <= tlb_tag0_thdid[1]
    unused_dc_threads <= cat(unused_dc_threads_1_1, unused_dc_threads_0_0)
    lrat_tag1_matchline <= cat(
      matchline_comb0_match, matchline_comb1_match, matchline_comb2_match, matchline_comb3_match,
      matchline_comb4_match, matchline_comb5_match, matchline_comb6_match, matchline_comb7_match
    )
    sov <= cat(
      ex4_valid_latch_scout, ex4_ttype_latch_scout, ex4_hv_state_latch_scout, ex5_valid_latch_scout,
      ex5_ttype_latch_scout, ex5_esel_latch_scout, ex5_atsel_latch_scout, ex5_wq_latch_scout,
      ex5_hes_latch_scout, ex5_hv_state_latch_scout, ex6_valid_latch_scout, ex6_ttype_latch_scout,
      ex6_esel_latch_scout, ex6_atsel_latch_scout, ex6_wq_latch_scout, ex6_hes_latch_scout,
      ex6_hv_state_latch_scout, lrat_tag1_lpn_latch_scout, lrat_tag2_lpn_latch_scout,
      lrat_tag3_lpn_latch_scout, lrat_tag3_rpn_latch_scout, lrat_tag4_lpn_latch_scout,
      lrat_tag4_rpn_latch_scout, lrat_tag1_lpid_latch_scout, lrat_tag1_size_latch_scout,
      lrat_tag2_size_latch_scout, lrat_tag2_entry_size_latch_scout, lrat_tag2_matchline_latch_scout,
      lrat_tag3_hit_status_latch_scout, lrat_tag3_hit_entry_latch_scout,
      lrat_tag4_hit_status_latch_scout, lrat_tag4_hit_entry_latch_scout, tlb_addr_cap_latch_scout,
      lrat_entry0_lpn_latch_scout, lrat_entry0_rpn_latch_scout, lrat_entry0_lpid_latch_scout,
      lrat_entry0_size_latch_scout, lrat_entry0_cmpmask_latch_scout, lrat_entry0_xbitmask_latch_scout,
      lrat_entry0_xbit_latch_scout, lrat_entry0_valid_latch_scout, lrat_entry1_lpn_latch_scout,
      lrat_entry1_rpn_latch_scout, lrat_entry1_lpid_latch_scout, lrat_entry1_size_latch_scout,
      lrat_entry1_cmpmask_latch_scout, lrat_entry1_xbitmask_latch_scout, lrat_entry1_xbit_latch_scout,
      lrat_entry1_valid_latch_scout, lrat_entry2_lpn_latch_scout, lrat_entry2_rpn_latch_scout,
      lrat_entry2_lpid_latch_scout, lrat_entry2_size_latch_scout, lrat_entry2_cmpmask_latch_scout,
      lrat_entry2_xbitmask_latch_scout, lrat_entry2_xbit_latch_scout, lrat_entry2_valid_latch_scout,
      lrat_entry3_lpn_latch_scout, lrat_entry3_rpn_latch_scout, lrat_entry3_lpid_latch_scout,
      lrat_entry3_size_latch_scout, lrat_entry3_cmpmask_latch_scout, lrat_entry3_xbitmask_latch_scout,
      lrat_entry3_xbit_latch_scout, lrat_entry3_valid_latch_scout, lrat_entry4_lpn_latch_scout,
      lrat_entry4_rpn_latch_scout, lrat_entry4_lpid_latch_scout, lrat_entry4_size_latch_scout,
      lrat_entry4_cmpmask_latch_scout, lrat_entry4_xbitmask_latch_scout, lrat_entry4_xbit_latch_scout,
      lrat_entry4_valid_latch_scout, lrat_entry5_lpn_latch_scout, lrat_entry5_rpn_latch_scout,
      lrat_entry5_lpid_latch_scout, lrat_entry5_size_latch_scout, lrat_entry5_cmpmask_latch_scout,
      lrat_entry5_xbitmask_latch_scout, lrat_entry5_xbit_latch_scout, lrat_entry5_valid_latch_scout,
      lrat_entry6_lpn_latch_scout, lrat_entry6_rpn_latch_scout, lrat_entry6_lpid_latch_scout,
      lrat_entry6_size_latch_scout, lrat_entry6_cmpmask_latch_scout, lrat_entry6_xbitmask_latch_scout,
      lrat_entry6_xbit_latch_scout, lrat_entry6_valid_latch_scout, lrat_entry7_lpn_latch_scout,
      lrat_entry7_rpn_latch_scout, lrat_entry7_lpid_latch_scout, lrat_entry7_size_latch_scout,
      lrat_entry7_cmpmask_latch_scout, lrat_entry7_xbitmask_latch_scout, lrat_entry7_xbit_latch_scout,
      lrat_entry7_valid_latch_scout, lrat_datain_lpn_latch_scout, lrat_datain_rpn_latch_scout,
      lrat_datain_lpid_latch_scout, lrat_datain_size_latch_scout, lrat_datain_xbit_latch_scout,
      lrat_datain_valid_latch_scout, lrat_mas1_v_latch_scout, lrat_mas1_tsize_latch_scout,
      lrat_mas2_epn_latch_scout, lrat_mas3_rpnl_latch_scout, lrat_mas7_rpnu_latch_scout,
      lrat_mas8_tlpid_latch_scout, lrat_mas_tlbre_latch_scout, lrat_mas_tlbsx_hit_latch_scout,
      lrat_mas_tlbsx_miss_latch_scout, lrat_mas_thdid_latch_scout, lrat_mmucr3_x_latch_scout,
      lrat_entry_act_latch_scout, lrat_mas_act_latch_scout, lrat_datain_act_latch_scout,
      spare_latch_scout
    )
  end
end
