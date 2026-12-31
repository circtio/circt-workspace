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
# //* TITLE: Memory Management Unit TLB Input Request Queue from ERATs
# //* NAME: mmq_tlb_req.v
# //*********************************************************************

# dev/verilog/work/mmq_tlb_req.v:40 (fixed configuration)
class MmqTlbReq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "mmq_tlb_req"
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
  input :mmucr2_act_override
  input :pid0, width: 14
  input :pid1, width: 14
  input :lpidr, width: 8
  input :iu_mm_ierat_req
  input :iu_mm_ierat_epn, width: 52
  input :iu_mm_ierat_thdid, width: 4
  input :iu_mm_ierat_state, width: 4
  input :iu_mm_ierat_tid, width: 14
  input :iu_mm_ierat_flush, width: 4
  input :iu_mm_ierat_req_nonspec
  input :xu_mm_derat_req
  input :xu_mm_derat_epn, width: 52
  input :xu_mm_derat_thdid, width: 4
  input :xu_mm_derat_ttype, width: 2
  input :xu_mm_derat_state, width: 4
  input :xu_mm_derat_tid, width: 14
  input :xu_mm_derat_lpid, width: 8
  input :lq_mm_derat_req_nonspec
  input :lq_mm_derat_req_itag, width: 7
  input :lq_mm_derat_req_emq, width: 4
  output :ierat_req0_pid, width: 14
  output :ierat_req0_as
  output :ierat_req0_gs
  output :ierat_req0_epn, width: 52
  output :ierat_req0_thdid, width: 4
  output :ierat_req0_valid
  output :ierat_req0_nonspec
  output :ierat_req1_pid, width: 14
  output :ierat_req1_as
  output :ierat_req1_gs
  output :ierat_req1_epn, width: 52
  output :ierat_req1_thdid, width: 4
  output :ierat_req1_valid
  output :ierat_req1_nonspec
  output :ierat_req2_pid, width: 14
  output :ierat_req2_as
  output :ierat_req2_gs
  output :ierat_req2_epn, width: 52
  output :ierat_req2_thdid, width: 4
  output :ierat_req2_valid
  output :ierat_req2_nonspec
  output :ierat_req3_pid, width: 14
  output :ierat_req3_as
  output :ierat_req3_gs
  output :ierat_req3_epn, width: 52
  output :ierat_req3_thdid, width: 4
  output :ierat_req3_valid
  output :ierat_req3_nonspec
  output :ierat_iu4_pid, width: 14
  output :ierat_iu4_gs
  output :ierat_iu4_as
  output :ierat_iu4_epn, width: 52
  output :ierat_iu4_thdid, width: 4
  output :ierat_iu4_valid
  output :derat_req0_lpid, width: 8
  output :derat_req0_pid, width: 14
  output :derat_req0_as
  output :derat_req0_gs
  output :derat_req0_epn, width: 52
  output :derat_req0_thdid, width: 4
  output :derat_req0_emq, width: 4
  output :derat_req0_valid
  output :derat_req0_nonspec
  output :derat_req1_lpid, width: 8
  output :derat_req1_pid, width: 14
  output :derat_req1_as
  output :derat_req1_gs
  output :derat_req1_epn, width: 52
  output :derat_req1_thdid, width: 4
  output :derat_req1_emq, width: 4
  output :derat_req1_valid
  output :derat_req1_nonspec
  output :derat_req2_lpid, width: 8
  output :derat_req2_pid, width: 14
  output :derat_req2_as
  output :derat_req2_gs
  output :derat_req2_epn, width: 52
  output :derat_req2_thdid, width: 4
  output :derat_req2_emq, width: 4
  output :derat_req2_valid
  output :derat_req2_nonspec
  output :derat_req3_lpid, width: 8
  output :derat_req3_pid, width: 14
  output :derat_req3_as
  output :derat_req3_gs
  output :derat_req3_epn, width: 52
  output :derat_req3_thdid, width: 4
  output :derat_req3_emq, width: 4
  output :derat_req3_valid
  output :derat_req3_nonspec
  output :derat_ex5_lpid, width: 8
  output :derat_ex5_pid, width: 14
  output :derat_ex5_gs
  output :derat_ex5_as
  output :derat_ex5_epn, width: 52
  output :derat_ex5_thdid, width: 4
  output :derat_ex5_valid
  input :xu_ex3_flush, width: 4
  input :xu_mm_ex4_flush, width: 4
  input :xu_mm_ex5_flush, width: 4
  input :xu_mm_ierat_miss, width: 4
  input :xu_mm_ierat_flush, width: 4
  input :tlb_cmp_ierat_dup_val, width: 7
  input :tlb_cmp_derat_dup_val, width: 7
  output :tlb_seq_ierat_req
  output :tlb_seq_derat_req
  input :tlb_seq_ierat_done
  input :tlb_seq_derat_done
  input :ierat_req_taken
  input :derat_req_taken
  output :ierat_req_epn, width: 52
  output :ierat_req_pid, width: 14
  output :ierat_req_state, width: 4
  output :ierat_req_thdid, width: 4
  output :ierat_req_dup, width: 2
  output :ierat_req_nonspec
  output :derat_req_epn, width: 52
  output :derat_req_pid, width: 14
  output :derat_req_lpid, width: 8
  output :derat_req_state, width: 4
  output :derat_req_ttype, width: 2
  output :derat_req_thdid, width: 4
  output :derat_req_dup, width: 2
  output :derat_req_itag, width: 7
  output :derat_req_emq, width: 4
  output :derat_req_nonspec
  output :tlb_req_quiesce, width: 4
  output :tlb_req_dbg_ierat_iu5_valid_q
  output :tlb_req_dbg_ierat_iu5_thdid, width: 2
  output :tlb_req_dbg_ierat_iu5_state_q, width: 4
  output :tlb_req_dbg_ierat_inptr_q, width: 2
  output :tlb_req_dbg_ierat_outptr_q, width: 2
  output :tlb_req_dbg_ierat_req_valid_q, width: 4
  output :tlb_req_dbg_ierat_req_nonspec_q, width: 4
  output :tlb_req_dbg_ierat_req_thdid, width: 8
  output :tlb_req_dbg_ierat_req_dup_q, width: 4
  output :tlb_req_dbg_derat_ex6_valid_q
  output :tlb_req_dbg_derat_ex6_thdid, width: 2
  output :tlb_req_dbg_derat_ex6_state_q, width: 4
  output :tlb_req_dbg_derat_inptr_q, width: 2
  output :tlb_req_dbg_derat_outptr_q, width: 2
  output :tlb_req_dbg_derat_req_valid_q, width: 4
  output :tlb_req_dbg_derat_req_thdid, width: 8
  output :tlb_req_dbg_derat_req_ttype_q, width: 8
  output :tlb_req_dbg_derat_req_dup_q, width: 4

  wire :ierat_req0_valid_d
  wire :ierat_req0_valid_q
  wire :ierat_req0_nonspec_d
  wire :ierat_req0_nonspec_q
  wire :ierat_req0_thdid_d, width: 4
  wire :ierat_req0_thdid_q, width: 4
  wire :ierat_req0_epn_d, width: 52
  wire :ierat_req0_epn_q, width: 52
  wire :ierat_req0_state_d, width: 4
  wire :ierat_req0_state_q, width: 4
  wire :ierat_req0_pid_d, width: 14
  wire :ierat_req0_pid_q, width: 14
  wire :ierat_req0_dup_d, width: 2
  wire :ierat_req0_dup_q, width: 2
  wire :ierat_req1_valid_d
  wire :ierat_req1_valid_q
  wire :ierat_req1_nonspec_d
  wire :ierat_req1_nonspec_q
  wire :ierat_req1_thdid_d, width: 4
  wire :ierat_req1_thdid_q, width: 4
  wire :ierat_req1_epn_d, width: 52
  wire :ierat_req1_epn_q, width: 52
  wire :ierat_req1_state_d, width: 4
  wire :ierat_req1_state_q, width: 4
  wire :ierat_req1_pid_d, width: 14
  wire :ierat_req1_pid_q, width: 14
  wire :ierat_req1_dup_d, width: 2
  wire :ierat_req1_dup_q, width: 2
  wire :ierat_req2_valid_d
  wire :ierat_req2_valid_q
  wire :ierat_req2_nonspec_d
  wire :ierat_req2_nonspec_q
  wire :ierat_req2_thdid_d, width: 4
  wire :ierat_req2_thdid_q, width: 4
  wire :ierat_req2_epn_d, width: 52
  wire :ierat_req2_epn_q, width: 52
  wire :ierat_req2_state_d, width: 4
  wire :ierat_req2_state_q, width: 4
  wire :ierat_req2_pid_d, width: 14
  wire :ierat_req2_pid_q, width: 14
  wire :ierat_req2_dup_d, width: 2
  wire :ierat_req2_dup_q, width: 2
  wire :ierat_req3_valid_d
  wire :ierat_req3_valid_q
  wire :ierat_req3_nonspec_d
  wire :ierat_req3_nonspec_q
  wire :ierat_req3_thdid_d, width: 4
  wire :ierat_req3_thdid_q, width: 4
  wire :ierat_req3_epn_d, width: 52
  wire :ierat_req3_epn_q, width: 52
  wire :ierat_req3_state_d, width: 4
  wire :ierat_req3_state_q, width: 4
  wire :ierat_req3_pid_d, width: 14
  wire :ierat_req3_pid_q, width: 14
  wire :ierat_req3_dup_d, width: 2
  wire :ierat_req3_dup_q, width: 2
  wire :ierat_iu3_valid_d
  wire :ierat_iu3_valid_q
  wire :ierat_iu3_thdid_d, width: 4
  wire :ierat_iu3_thdid_q, width: 4
  wire :ierat_iu3_epn_d, width: 52
  wire :ierat_iu3_epn_q, width: 52
  wire :ierat_iu3_state_d, width: 4
  wire :ierat_iu3_state_q, width: 4
  wire :ierat_iu3_pid_d, width: 14
  wire :ierat_iu3_pid_q, width: 14
  wire :ierat_iu3_nonspec_d
  wire :ierat_iu3_nonspec_q
  wire :ierat_iu4_valid_d
  wire :ierat_iu4_valid_q
  wire :ierat_iu4_thdid_d, width: 4
  wire :ierat_iu4_thdid_q, width: 4
  wire :ierat_iu4_epn_d, width: 52
  wire :ierat_iu4_epn_q, width: 52
  wire :ierat_iu4_state_d, width: 4
  wire :ierat_iu4_state_q, width: 4
  wire :ierat_iu4_pid_d, width: 14
  wire :ierat_iu4_pid_q, width: 14
  wire :ierat_iu4_nonspec_d
  wire :ierat_iu4_nonspec_q
  wire :ierat_iu5_valid_d
  wire :ierat_iu5_valid_q
  wire :ierat_iu5_thdid_d, width: 4
  wire :ierat_iu5_thdid_q, width: 4
  wire :ierat_iu5_epn_d, width: 52
  wire :ierat_iu5_epn_q, width: 52
  wire :ierat_iu5_state_d, width: 4
  wire :ierat_iu5_state_q, width: 4
  wire :ierat_iu5_pid_d, width: 14
  wire :ierat_iu5_pid_q, width: 14
  wire :ierat_iu5_nonspec_d
  wire :ierat_iu5_nonspec_q
  wire :ierat_iu3_flush_d, width: 4
  wire :ierat_iu3_flush_q, width: 4
  wire :xu_mm_ierat_flush_d, width: 4
  wire :xu_mm_ierat_flush_q, width: 4
  wire :xu_mm_ierat_miss_d, width: 4
  wire :xu_mm_ierat_miss_q, width: 4
  wire :ierat_inptr_d, width: 2
  wire :ierat_inptr_q, width: 2
  wire :ierat_outptr_d, width: 2
  wire :ierat_outptr_q, width: 2
  wire :tlb_seq_ierat_req_d
  wire :tlb_seq_ierat_req_q
  wire :derat_req0_valid_d
  wire :derat_req0_valid_q
  wire :derat_req0_thdid_d, width: 4
  wire :derat_req0_thdid_q, width: 4
  wire :derat_req0_epn_d, width: 52
  wire :derat_req0_epn_q, width: 52
  wire :derat_req0_state_d, width: 4
  wire :derat_req0_state_q, width: 4
  wire :derat_req0_ttype_d, width: 2
  wire :derat_req0_ttype_q, width: 2
  wire :derat_req0_pid_d, width: 14
  wire :derat_req0_pid_q, width: 14
  wire :derat_req0_lpid_d, width: 8
  wire :derat_req0_lpid_q, width: 8
  wire :derat_req0_dup_d, width: 2
  wire :derat_req0_dup_q, width: 2
  wire :derat_req0_itag_d, width: 7
  wire :derat_req0_itag_q, width: 7
  wire :derat_req0_emq_d, width: 4
  wire :derat_req0_emq_q, width: 4
  wire :derat_req0_nonspec_d
  wire :derat_req0_nonspec_q
  wire :derat_req1_valid_d
  wire :derat_req1_valid_q
  wire :derat_req1_thdid_d, width: 4
  wire :derat_req1_thdid_q, width: 4
  wire :derat_req1_epn_d, width: 52
  wire :derat_req1_epn_q, width: 52
  wire :derat_req1_state_d, width: 4
  wire :derat_req1_state_q, width: 4
  wire :derat_req1_ttype_d, width: 2
  wire :derat_req1_ttype_q, width: 2
  wire :derat_req1_pid_d, width: 14
  wire :derat_req1_pid_q, width: 14
  wire :derat_req1_lpid_d, width: 8
  wire :derat_req1_lpid_q, width: 8
  wire :derat_req1_dup_d, width: 2
  wire :derat_req1_dup_q, width: 2
  wire :derat_req1_itag_d, width: 7
  wire :derat_req1_itag_q, width: 7
  wire :derat_req1_emq_d, width: 4
  wire :derat_req1_emq_q, width: 4
  wire :derat_req1_nonspec_d
  wire :derat_req1_nonspec_q
  wire :derat_req2_valid_d
  wire :derat_req2_valid_q
  wire :derat_req2_thdid_d, width: 4
  wire :derat_req2_thdid_q, width: 4
  wire :derat_req2_epn_d, width: 52
  wire :derat_req2_epn_q, width: 52
  wire :derat_req2_state_d, width: 4
  wire :derat_req2_state_q, width: 4
  wire :derat_req2_ttype_d, width: 2
  wire :derat_req2_ttype_q, width: 2
  wire :derat_req2_pid_d, width: 14
  wire :derat_req2_pid_q, width: 14
  wire :derat_req2_lpid_d, width: 8
  wire :derat_req2_lpid_q, width: 8
  wire :derat_req2_dup_d, width: 2
  wire :derat_req2_dup_q, width: 2
  wire :derat_req2_itag_d, width: 7
  wire :derat_req2_itag_q, width: 7
  wire :derat_req2_emq_d, width: 4
  wire :derat_req2_emq_q, width: 4
  wire :derat_req2_nonspec_d
  wire :derat_req2_nonspec_q
  wire :derat_req3_valid_d
  wire :derat_req3_valid_q
  wire :derat_req3_thdid_d, width: 4
  wire :derat_req3_thdid_q, width: 4
  wire :derat_req3_epn_d, width: 52
  wire :derat_req3_epn_q, width: 52
  wire :derat_req3_state_d, width: 4
  wire :derat_req3_state_q, width: 4
  wire :derat_req3_ttype_d, width: 2
  wire :derat_req3_ttype_q, width: 2
  wire :derat_req3_pid_d, width: 14
  wire :derat_req3_pid_q, width: 14
  wire :derat_req3_lpid_d, width: 8
  wire :derat_req3_lpid_q, width: 8
  wire :derat_req3_dup_d, width: 2
  wire :derat_req3_dup_q, width: 2
  wire :derat_req3_itag_d, width: 7
  wire :derat_req3_itag_q, width: 7
  wire :derat_req3_emq_d, width: 4
  wire :derat_req3_emq_q, width: 4
  wire :derat_req3_nonspec_d
  wire :derat_req3_nonspec_q
  wire :derat_ex4_valid_d
  wire :derat_ex4_valid_q
  wire :derat_ex4_thdid_d, width: 4
  wire :derat_ex4_thdid_q, width: 4
  wire :derat_ex4_epn_d, width: 52
  wire :derat_ex4_epn_q, width: 52
  wire :derat_ex4_state_d, width: 4
  wire :derat_ex4_state_q, width: 4
  wire :derat_ex4_ttype_d, width: 2
  wire :derat_ex4_ttype_q, width: 2
  wire :derat_ex4_pid_d, width: 14
  wire :derat_ex4_pid_q, width: 14
  wire :derat_ex4_lpid_d, width: 8
  wire :derat_ex4_lpid_q, width: 8
  wire :derat_ex4_itag_d, width: 7
  wire :derat_ex4_itag_q, width: 7
  wire :derat_ex4_emq_d, width: 4
  wire :derat_ex4_emq_q, width: 4
  wire :derat_ex4_nonspec_d
  wire :derat_ex4_nonspec_q
  wire :derat_ex5_valid_d
  wire :derat_ex5_valid_q
  wire :derat_ex5_thdid_d, width: 4
  wire :derat_ex5_thdid_q, width: 4
  wire :derat_ex5_epn_d, width: 52
  wire :derat_ex5_epn_q, width: 52
  wire :derat_ex5_state_d, width: 4
  wire :derat_ex5_state_q, width: 4
  wire :derat_ex5_ttype_d, width: 2
  wire :derat_ex5_ttype_q, width: 2
  wire :derat_ex5_pid_d, width: 14
  wire :derat_ex5_pid_q, width: 14
  wire :derat_ex5_lpid_d, width: 8
  wire :derat_ex5_lpid_q, width: 8
  wire :derat_ex5_itag_d, width: 7
  wire :derat_ex5_itag_q, width: 7
  wire :derat_ex5_emq_d, width: 4
  wire :derat_ex5_emq_q, width: 4
  wire :derat_ex5_nonspec_d
  wire :derat_ex5_nonspec_q
  wire :derat_ex6_valid_d
  wire :derat_ex6_valid_q
  wire :derat_ex6_thdid_d, width: 4
  wire :derat_ex6_thdid_q, width: 4
  wire :derat_ex6_epn_d, width: 52
  wire :derat_ex6_epn_q, width: 52
  wire :derat_ex6_state_d, width: 4
  wire :derat_ex6_state_q, width: 4
  wire :derat_ex6_ttype_d, width: 2
  wire :derat_ex6_ttype_q, width: 2
  wire :derat_ex6_pid_d, width: 14
  wire :derat_ex6_pid_q, width: 14
  wire :derat_ex6_lpid_d, width: 8
  wire :derat_ex6_lpid_q, width: 8
  wire :derat_ex6_itag_d, width: 7
  wire :derat_ex6_itag_q, width: 7
  wire :derat_ex6_emq_d, width: 4
  wire :derat_ex6_emq_q, width: 4
  wire :derat_ex6_nonspec_d
  wire :derat_ex6_nonspec_q
  wire :derat_inptr_d, width: 2
  wire :derat_inptr_q, width: 2
  wire :derat_outptr_d, width: 2
  wire :derat_outptr_q, width: 2
  wire :tlb_seq_derat_req_d
  wire :tlb_seq_derat_req_q
  wire :spare_q, width: 32
  wire :ierat_req_pid_mux, width: 14
  wire :tlb_req_quiesce_b, width: 4
  wire :unused_dc, width: 17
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
  wire :siv, width: 1281
  wire :sov, width: 1281
  wire :ierat_req0_valid_latch_delay_lclkr
  wire :ierat_req0_valid_latch_mpw1_b
  wire :ierat_req0_valid_latch_scin
  wire :ierat_req0_valid_latch_scout
  wire :ierat_req0_nonspec_latch_delay_lclkr
  wire :ierat_req0_nonspec_latch_mpw1_b
  wire :ierat_req0_nonspec_latch_scin
  wire :ierat_req0_nonspec_latch_scout
  wire :ierat_req0_thdid_latch_delay_lclkr
  wire :ierat_req0_thdid_latch_mpw1_b
  wire :ierat_req0_thdid_latch_scin, width: 4
  wire :ierat_req0_thdid_latch_scout, width: 4
  wire :ierat_req0_thdid_latch_dout, width: 4
  wire :ierat_req0_epn_latch_delay_lclkr
  wire :ierat_req0_epn_latch_mpw1_b
  wire :ierat_req0_epn_latch_scin, width: 52
  wire :ierat_req0_epn_latch_scout, width: 52
  wire :ierat_req0_epn_latch_dout, width: 52
  wire :ierat_req0_state_latch_delay_lclkr
  wire :ierat_req0_state_latch_mpw1_b
  wire :ierat_req0_state_latch_scin, width: 4
  wire :ierat_req0_state_latch_scout, width: 4
  wire :ierat_req0_state_latch_dout, width: 4
  wire :ierat_req0_pid_latch_delay_lclkr
  wire :ierat_req0_pid_latch_mpw1_b
  wire :ierat_req0_pid_latch_scin, width: 14
  wire :ierat_req0_pid_latch_scout, width: 14
  wire :ierat_req0_pid_latch_dout, width: 14
  wire :ierat_req0_dup_latch_delay_lclkr
  wire :ierat_req0_dup_latch_mpw1_b
  wire :ierat_req0_dup_latch_scin, width: 2
  wire :ierat_req0_dup_latch_scout, width: 2
  wire :ierat_req1_valid_latch_delay_lclkr
  wire :ierat_req1_valid_latch_mpw1_b
  wire :ierat_req1_valid_latch_scin
  wire :ierat_req1_valid_latch_scout
  wire :ierat_req1_nonspec_latch_delay_lclkr
  wire :ierat_req1_nonspec_latch_mpw1_b
  wire :ierat_req1_nonspec_latch_scin
  wire :ierat_req1_nonspec_latch_scout
  wire :ierat_req1_thdid_latch_delay_lclkr
  wire :ierat_req1_thdid_latch_mpw1_b
  wire :ierat_req1_thdid_latch_scin, width: 4
  wire :ierat_req1_thdid_latch_scout, width: 4
  wire :ierat_req1_thdid_latch_dout, width: 4
  wire :ierat_req1_epn_latch_delay_lclkr
  wire :ierat_req1_epn_latch_mpw1_b
  wire :ierat_req1_epn_latch_scin, width: 52
  wire :ierat_req1_epn_latch_scout, width: 52
  wire :ierat_req1_epn_latch_dout, width: 52
  wire :ierat_req1_state_latch_delay_lclkr
  wire :ierat_req1_state_latch_mpw1_b
  wire :ierat_req1_state_latch_scin, width: 4
  wire :ierat_req1_state_latch_scout, width: 4
  wire :ierat_req1_state_latch_dout, width: 4
  wire :ierat_req1_pid_latch_delay_lclkr
  wire :ierat_req1_pid_latch_mpw1_b
  wire :ierat_req1_pid_latch_scin, width: 14
  wire :ierat_req1_pid_latch_scout, width: 14
  wire :ierat_req1_pid_latch_dout, width: 14
  wire :ierat_req1_dup_latch_delay_lclkr
  wire :ierat_req1_dup_latch_mpw1_b
  wire :ierat_req1_dup_latch_scin, width: 2
  wire :ierat_req1_dup_latch_scout, width: 2
  wire :ierat_req2_valid_latch_delay_lclkr
  wire :ierat_req2_valid_latch_mpw1_b
  wire :ierat_req2_valid_latch_scin
  wire :ierat_req2_valid_latch_scout
  wire :ierat_req2_nonspec_latch_delay_lclkr
  wire :ierat_req2_nonspec_latch_mpw1_b
  wire :ierat_req2_nonspec_latch_scin
  wire :ierat_req2_nonspec_latch_scout
  wire :ierat_req2_thdid_latch_delay_lclkr
  wire :ierat_req2_thdid_latch_mpw1_b
  wire :ierat_req2_thdid_latch_scin, width: 4
  wire :ierat_req2_thdid_latch_scout, width: 4
  wire :ierat_req2_thdid_latch_dout, width: 4
  wire :ierat_req2_epn_latch_delay_lclkr
  wire :ierat_req2_epn_latch_mpw1_b
  wire :ierat_req2_epn_latch_scin, width: 52
  wire :ierat_req2_epn_latch_scout, width: 52
  wire :ierat_req2_epn_latch_dout, width: 52
  wire :ierat_req2_state_latch_delay_lclkr
  wire :ierat_req2_state_latch_mpw1_b
  wire :ierat_req2_state_latch_scin, width: 4
  wire :ierat_req2_state_latch_scout, width: 4
  wire :ierat_req2_state_latch_dout, width: 4
  wire :ierat_req2_pid_latch_delay_lclkr
  wire :ierat_req2_pid_latch_mpw1_b
  wire :ierat_req2_pid_latch_scin, width: 14
  wire :ierat_req2_pid_latch_scout, width: 14
  wire :ierat_req2_pid_latch_dout, width: 14
  wire :ierat_req2_dup_latch_delay_lclkr
  wire :ierat_req2_dup_latch_mpw1_b
  wire :ierat_req2_dup_latch_scin, width: 2
  wire :ierat_req2_dup_latch_scout, width: 2
  wire :ierat_req3_valid_latch_delay_lclkr
  wire :ierat_req3_valid_latch_mpw1_b
  wire :ierat_req3_valid_latch_scin
  wire :ierat_req3_valid_latch_scout
  wire :ierat_req3_nonspec_latch_delay_lclkr
  wire :ierat_req3_nonspec_latch_mpw1_b
  wire :ierat_req3_nonspec_latch_scin
  wire :ierat_req3_nonspec_latch_scout
  wire :ierat_req3_thdid_latch_delay_lclkr
  wire :ierat_req3_thdid_latch_mpw1_b
  wire :ierat_req3_thdid_latch_scin, width: 4
  wire :ierat_req3_thdid_latch_scout, width: 4
  wire :ierat_req3_thdid_latch_dout, width: 4
  wire :ierat_req3_epn_latch_delay_lclkr
  wire :ierat_req3_epn_latch_mpw1_b
  wire :ierat_req3_epn_latch_scin, width: 52
  wire :ierat_req3_epn_latch_scout, width: 52
  wire :ierat_req3_epn_latch_dout, width: 52
  wire :ierat_req3_state_latch_delay_lclkr
  wire :ierat_req3_state_latch_mpw1_b
  wire :ierat_req3_state_latch_scin, width: 4
  wire :ierat_req3_state_latch_scout, width: 4
  wire :ierat_req3_state_latch_dout, width: 4
  wire :ierat_req3_pid_latch_delay_lclkr
  wire :ierat_req3_pid_latch_mpw1_b
  wire :ierat_req3_pid_latch_scin, width: 14
  wire :ierat_req3_pid_latch_scout, width: 14
  wire :ierat_req3_pid_latch_dout, width: 14
  wire :ierat_req3_dup_latch_delay_lclkr
  wire :ierat_req3_dup_latch_mpw1_b
  wire :ierat_req3_dup_latch_scin, width: 2
  wire :ierat_req3_dup_latch_scout, width: 2
  wire :ierat_inptr_latch_delay_lclkr
  wire :ierat_inptr_latch_mpw1_b
  wire :ierat_inptr_latch_scin, width: 2
  wire :ierat_inptr_latch_scout, width: 2
  wire :ierat_outptr_latch_delay_lclkr
  wire :ierat_outptr_latch_mpw1_b
  wire :ierat_outptr_latch_scin, width: 2
  wire :ierat_outptr_latch_scout, width: 2
  wire :ierat_iu3_flush_latch_delay_lclkr
  wire :ierat_iu3_flush_latch_mpw1_b
  wire :ierat_iu3_flush_latch_scin, width: 4
  wire :ierat_iu3_flush_latch_scout, width: 4
  wire :tlb_seq_ierat_req_latch_delay_lclkr
  wire :tlb_seq_ierat_req_latch_mpw1_b
  wire :tlb_seq_ierat_req_latch_scin
  wire :tlb_seq_ierat_req_latch_scout
  wire :xu_mm_ierat_flush_latch_delay_lclkr
  wire :xu_mm_ierat_flush_latch_mpw1_b
  wire :xu_mm_ierat_flush_latch_scin, width: 4
  wire :xu_mm_ierat_flush_latch_scout, width: 4
  wire :xu_mm_ierat_miss_latch_delay_lclkr
  wire :xu_mm_ierat_miss_latch_mpw1_b
  wire :xu_mm_ierat_miss_latch_scin, width: 4
  wire :xu_mm_ierat_miss_latch_scout, width: 4
  wire :ierat_iu3_valid_latch_delay_lclkr
  wire :ierat_iu3_valid_latch_mpw1_b
  wire :ierat_iu3_valid_latch_scin
  wire :ierat_iu3_valid_latch_scout
  wire :ierat_iu3_thdid_latch_delay_lclkr
  wire :ierat_iu3_thdid_latch_mpw1_b
  wire :ierat_iu3_thdid_latch_scin, width: 4
  wire :ierat_iu3_thdid_latch_scout, width: 4
  wire :ierat_iu3_thdid_latch_dout, width: 4
  wire :ierat_iu3_epn_latch_delay_lclkr
  wire :ierat_iu3_epn_latch_mpw1_b
  wire :ierat_iu3_epn_latch_scin, width: 52
  wire :ierat_iu3_epn_latch_scout, width: 52
  wire :ierat_iu3_epn_latch_dout, width: 52
  wire :ierat_iu3_state_latch_delay_lclkr
  wire :ierat_iu3_state_latch_mpw1_b
  wire :ierat_iu3_state_latch_scin, width: 4
  wire :ierat_iu3_state_latch_scout, width: 4
  wire :ierat_iu3_state_latch_dout, width: 4
  wire :ierat_iu3_pid_latch_delay_lclkr
  wire :ierat_iu3_pid_latch_mpw1_b
  wire :ierat_iu3_pid_latch_scin, width: 14
  wire :ierat_iu3_pid_latch_scout, width: 14
  wire :ierat_iu3_pid_latch_dout, width: 14
  wire :ierat_iu3_nonspec_latch_delay_lclkr
  wire :ierat_iu3_nonspec_latch_mpw1_b
  wire :ierat_iu3_nonspec_latch_scin
  wire :ierat_iu3_nonspec_latch_scout
  wire :ierat_iu4_valid_latch_delay_lclkr
  wire :ierat_iu4_valid_latch_mpw1_b
  wire :ierat_iu4_valid_latch_scin
  wire :ierat_iu4_valid_latch_scout
  wire :ierat_iu4_thdid_latch_delay_lclkr
  wire :ierat_iu4_thdid_latch_mpw1_b
  wire :ierat_iu4_thdid_latch_scin, width: 4
  wire :ierat_iu4_thdid_latch_scout, width: 4
  wire :ierat_iu4_thdid_latch_dout, width: 4
  wire :ierat_iu4_epn_latch_delay_lclkr
  wire :ierat_iu4_epn_latch_mpw1_b
  wire :ierat_iu4_epn_latch_scin, width: 52
  wire :ierat_iu4_epn_latch_scout, width: 52
  wire :ierat_iu4_epn_latch_dout, width: 52
  wire :ierat_iu4_state_latch_delay_lclkr
  wire :ierat_iu4_state_latch_mpw1_b
  wire :ierat_iu4_state_latch_scin, width: 4
  wire :ierat_iu4_state_latch_scout, width: 4
  wire :ierat_iu4_state_latch_dout, width: 4
  wire :ierat_iu4_pid_latch_delay_lclkr
  wire :ierat_iu4_pid_latch_mpw1_b
  wire :ierat_iu4_pid_latch_scin, width: 14
  wire :ierat_iu4_pid_latch_scout, width: 14
  wire :ierat_iu4_pid_latch_dout, width: 14
  wire :ierat_iu4_nonspec_latch_delay_lclkr
  wire :ierat_iu4_nonspec_latch_mpw1_b
  wire :ierat_iu4_nonspec_latch_scin
  wire :ierat_iu4_nonspec_latch_scout
  wire :ierat_iu5_valid_latch_delay_lclkr
  wire :ierat_iu5_valid_latch_mpw1_b
  wire :ierat_iu5_valid_latch_scin
  wire :ierat_iu5_valid_latch_scout
  wire :ierat_iu5_thdid_latch_delay_lclkr
  wire :ierat_iu5_thdid_latch_mpw1_b
  wire :ierat_iu5_thdid_latch_scin, width: 4
  wire :ierat_iu5_thdid_latch_scout, width: 4
  wire :ierat_iu5_thdid_latch_dout, width: 4
  wire :ierat_iu5_epn_latch_delay_lclkr
  wire :ierat_iu5_epn_latch_mpw1_b
  wire :ierat_iu5_epn_latch_scin, width: 52
  wire :ierat_iu5_epn_latch_scout, width: 52
  wire :ierat_iu5_epn_latch_dout, width: 52
  wire :ierat_iu5_state_latch_delay_lclkr
  wire :ierat_iu5_state_latch_mpw1_b
  wire :ierat_iu5_state_latch_scin, width: 4
  wire :ierat_iu5_state_latch_scout, width: 4
  wire :ierat_iu5_state_latch_dout, width: 4
  wire :ierat_iu5_pid_latch_delay_lclkr
  wire :ierat_iu5_pid_latch_mpw1_b
  wire :ierat_iu5_pid_latch_scin, width: 14
  wire :ierat_iu5_pid_latch_scout, width: 14
  wire :ierat_iu5_pid_latch_dout, width: 14
  wire :ierat_iu5_nonspec_latch_delay_lclkr
  wire :ierat_iu5_nonspec_latch_mpw1_b
  wire :ierat_iu5_nonspec_latch_scin
  wire :ierat_iu5_nonspec_latch_scout
  wire :derat_req0_valid_latch_delay_lclkr
  wire :derat_req0_valid_latch_mpw1_b
  wire :derat_req0_valid_latch_scin
  wire :derat_req0_valid_latch_scout
  wire :derat_req0_thdid_latch_delay_lclkr
  wire :derat_req0_thdid_latch_mpw1_b
  wire :derat_req0_thdid_latch_scin, width: 4
  wire :derat_req0_thdid_latch_scout, width: 4
  wire :derat_req0_thdid_latch_dout, width: 4
  wire :derat_req0_epn_latch_delay_lclkr
  wire :derat_req0_epn_latch_mpw1_b
  wire :derat_req0_epn_latch_scin, width: 52
  wire :derat_req0_epn_latch_scout, width: 52
  wire :derat_req0_epn_latch_dout, width: 52
  wire :derat_req0_state_latch_delay_lclkr
  wire :derat_req0_state_latch_mpw1_b
  wire :derat_req0_state_latch_scin, width: 4
  wire :derat_req0_state_latch_scout, width: 4
  wire :derat_req0_state_latch_dout, width: 4
  wire :derat_req0_ttype_latch_delay_lclkr
  wire :derat_req0_ttype_latch_mpw1_b
  wire :derat_req0_ttype_latch_scin, width: 2
  wire :derat_req0_ttype_latch_scout, width: 2
  wire :derat_req0_pid_latch_delay_lclkr
  wire :derat_req0_pid_latch_mpw1_b
  wire :derat_req0_pid_latch_scin, width: 14
  wire :derat_req0_pid_latch_scout, width: 14
  wire :derat_req0_pid_latch_dout, width: 14
  wire :derat_req0_lpid_latch_delay_lclkr
  wire :derat_req0_lpid_latch_mpw1_b
  wire :derat_req0_lpid_latch_scin, width: 8
  wire :derat_req0_lpid_latch_scout, width: 8
  wire :derat_req0_lpid_latch_dout, width: 8
  wire :derat_req0_dup_latch_delay_lclkr
  wire :derat_req0_dup_latch_mpw1_b
  wire :derat_req0_dup_latch_scin, width: 2
  wire :derat_req0_dup_latch_scout, width: 2
  wire :derat_req0_itag_latch_delay_lclkr
  wire :derat_req0_itag_latch_mpw1_b
  wire :derat_req0_itag_latch_scin, width: 7
  wire :derat_req0_itag_latch_scout, width: 7
  wire :derat_req0_emq_latch_delay_lclkr
  wire :derat_req0_emq_latch_mpw1_b
  wire :derat_req0_emq_latch_scin, width: 4
  wire :derat_req0_emq_latch_scout, width: 4
  wire :derat_req0_nonspec_latch_delay_lclkr
  wire :derat_req0_nonspec_latch_mpw1_b
  wire :derat_req0_nonspec_latch_scin
  wire :derat_req0_nonspec_latch_scout
  wire :derat_req1_valid_latch_delay_lclkr
  wire :derat_req1_valid_latch_mpw1_b
  wire :derat_req1_valid_latch_scin
  wire :derat_req1_valid_latch_scout
  wire :derat_req1_thdid_latch_delay_lclkr
  wire :derat_req1_thdid_latch_mpw1_b
  wire :derat_req1_thdid_latch_scin, width: 4
  wire :derat_req1_thdid_latch_scout, width: 4
  wire :derat_req1_thdid_latch_dout, width: 4
  wire :derat_req1_epn_latch_delay_lclkr
  wire :derat_req1_epn_latch_mpw1_b
  wire :derat_req1_epn_latch_scin, width: 52
  wire :derat_req1_epn_latch_scout, width: 52
  wire :derat_req1_epn_latch_dout, width: 52
  wire :derat_req1_state_latch_delay_lclkr
  wire :derat_req1_state_latch_mpw1_b
  wire :derat_req1_state_latch_scin, width: 4
  wire :derat_req1_state_latch_scout, width: 4
  wire :derat_req1_state_latch_dout, width: 4
  wire :derat_req1_ttype_latch_delay_lclkr
  wire :derat_req1_ttype_latch_mpw1_b
  wire :derat_req1_ttype_latch_scin, width: 2
  wire :derat_req1_ttype_latch_scout, width: 2
  wire :derat_req1_pid_latch_delay_lclkr
  wire :derat_req1_pid_latch_mpw1_b
  wire :derat_req1_pid_latch_scin, width: 14
  wire :derat_req1_pid_latch_scout, width: 14
  wire :derat_req1_pid_latch_dout, width: 14
  wire :derat_req1_lpid_latch_delay_lclkr
  wire :derat_req1_lpid_latch_mpw1_b
  wire :derat_req1_lpid_latch_scin, width: 8
  wire :derat_req1_lpid_latch_scout, width: 8
  wire :derat_req1_lpid_latch_dout, width: 8
  wire :derat_req1_dup_latch_delay_lclkr
  wire :derat_req1_dup_latch_mpw1_b
  wire :derat_req1_dup_latch_scin, width: 2
  wire :derat_req1_dup_latch_scout, width: 2
  wire :derat_req1_itag_latch_delay_lclkr
  wire :derat_req1_itag_latch_mpw1_b
  wire :derat_req1_itag_latch_scin, width: 7
  wire :derat_req1_itag_latch_scout, width: 7
  wire :derat_req1_emq_latch_delay_lclkr
  wire :derat_req1_emq_latch_mpw1_b
  wire :derat_req1_emq_latch_scin, width: 4
  wire :derat_req1_emq_latch_scout, width: 4
  wire :derat_req1_nonspec_latch_delay_lclkr
  wire :derat_req1_nonspec_latch_mpw1_b
  wire :derat_req1_nonspec_latch_scin
  wire :derat_req1_nonspec_latch_scout
  wire :derat_req2_valid_latch_delay_lclkr
  wire :derat_req2_valid_latch_mpw1_b
  wire :derat_req2_valid_latch_scin
  wire :derat_req2_valid_latch_scout
  wire :derat_req2_thdid_latch_delay_lclkr
  wire :derat_req2_thdid_latch_mpw1_b
  wire :derat_req2_thdid_latch_scin, width: 4
  wire :derat_req2_thdid_latch_scout, width: 4
  wire :derat_req2_thdid_latch_dout, width: 4
  wire :derat_req2_epn_latch_delay_lclkr
  wire :derat_req2_epn_latch_mpw1_b
  wire :derat_req2_epn_latch_scin, width: 52
  wire :derat_req2_epn_latch_scout, width: 52
  wire :derat_req2_epn_latch_dout, width: 52
  wire :derat_req2_state_latch_delay_lclkr
  wire :derat_req2_state_latch_mpw1_b
  wire :derat_req2_state_latch_scin, width: 4
  wire :derat_req2_state_latch_scout, width: 4
  wire :derat_req2_state_latch_dout, width: 4
  wire :derat_req2_ttype_latch_delay_lclkr
  wire :derat_req2_ttype_latch_mpw1_b
  wire :derat_req2_ttype_latch_scin, width: 2
  wire :derat_req2_ttype_latch_scout, width: 2
  wire :derat_req2_pid_latch_delay_lclkr
  wire :derat_req2_pid_latch_mpw1_b
  wire :derat_req2_pid_latch_scin, width: 14
  wire :derat_req2_pid_latch_scout, width: 14
  wire :derat_req2_pid_latch_dout, width: 14
  wire :derat_req2_lpid_latch_delay_lclkr
  wire :derat_req2_lpid_latch_mpw1_b
  wire :derat_req2_lpid_latch_scin, width: 8
  wire :derat_req2_lpid_latch_scout, width: 8
  wire :derat_req2_lpid_latch_dout, width: 8
  wire :derat_req2_dup_latch_delay_lclkr
  wire :derat_req2_dup_latch_mpw1_b
  wire :derat_req2_dup_latch_scin, width: 2
  wire :derat_req2_dup_latch_scout, width: 2
  wire :derat_req2_itag_latch_delay_lclkr
  wire :derat_req2_itag_latch_mpw1_b
  wire :derat_req2_itag_latch_scin, width: 7
  wire :derat_req2_itag_latch_scout, width: 7
  wire :derat_req2_emq_latch_delay_lclkr
  wire :derat_req2_emq_latch_mpw1_b
  wire :derat_req2_emq_latch_scin, width: 4
  wire :derat_req2_emq_latch_scout, width: 4
  wire :derat_req2_nonspec_latch_delay_lclkr
  wire :derat_req2_nonspec_latch_mpw1_b
  wire :derat_req2_nonspec_latch_scin
  wire :derat_req2_nonspec_latch_scout
  wire :derat_req3_valid_latch_delay_lclkr
  wire :derat_req3_valid_latch_mpw1_b
  wire :derat_req3_valid_latch_scin
  wire :derat_req3_valid_latch_scout
  wire :derat_req3_thdid_latch_delay_lclkr
  wire :derat_req3_thdid_latch_mpw1_b
  wire :derat_req3_thdid_latch_scin, width: 4
  wire :derat_req3_thdid_latch_scout, width: 4
  wire :derat_req3_thdid_latch_dout, width: 4
  wire :derat_req3_epn_latch_delay_lclkr
  wire :derat_req3_epn_latch_mpw1_b
  wire :derat_req3_epn_latch_scin, width: 52
  wire :derat_req3_epn_latch_scout, width: 52
  wire :derat_req3_epn_latch_dout, width: 52
  wire :derat_req3_state_latch_delay_lclkr
  wire :derat_req3_state_latch_mpw1_b
  wire :derat_req3_state_latch_scin, width: 4
  wire :derat_req3_state_latch_scout, width: 4
  wire :derat_req3_state_latch_dout, width: 4
  wire :derat_req3_ttype_latch_delay_lclkr
  wire :derat_req3_ttype_latch_mpw1_b
  wire :derat_req3_ttype_latch_scin, width: 2
  wire :derat_req3_ttype_latch_scout, width: 2
  wire :derat_req3_pid_latch_delay_lclkr
  wire :derat_req3_pid_latch_mpw1_b
  wire :derat_req3_pid_latch_scin, width: 14
  wire :derat_req3_pid_latch_scout, width: 14
  wire :derat_req3_pid_latch_dout, width: 14
  wire :derat_req3_lpid_latch_delay_lclkr
  wire :derat_req3_lpid_latch_mpw1_b
  wire :derat_req3_lpid_latch_scin, width: 8
  wire :derat_req3_lpid_latch_scout, width: 8
  wire :derat_req3_lpid_latch_dout, width: 8
  wire :derat_req3_dup_latch_delay_lclkr
  wire :derat_req3_dup_latch_mpw1_b
  wire :derat_req3_dup_latch_scin, width: 2
  wire :derat_req3_dup_latch_scout, width: 2
  wire :derat_req3_itag_latch_delay_lclkr
  wire :derat_req3_itag_latch_mpw1_b
  wire :derat_req3_itag_latch_scin, width: 7
  wire :derat_req3_itag_latch_scout, width: 7
  wire :derat_req3_emq_latch_delay_lclkr
  wire :derat_req3_emq_latch_mpw1_b
  wire :derat_req3_emq_latch_scin, width: 4
  wire :derat_req3_emq_latch_scout, width: 4
  wire :derat_req3_nonspec_latch_delay_lclkr
  wire :derat_req3_nonspec_latch_mpw1_b
  wire :derat_req3_nonspec_latch_scin
  wire :derat_req3_nonspec_latch_scout
  wire :derat_inptr_latch_delay_lclkr
  wire :derat_inptr_latch_mpw1_b
  wire :derat_inptr_latch_scin, width: 2
  wire :derat_inptr_latch_scout, width: 2
  wire :derat_outptr_latch_delay_lclkr
  wire :derat_outptr_latch_mpw1_b
  wire :derat_outptr_latch_scin, width: 2
  wire :derat_outptr_latch_scout, width: 2
  wire :tlb_seq_derat_req_latch_delay_lclkr
  wire :tlb_seq_derat_req_latch_mpw1_b
  wire :tlb_seq_derat_req_latch_scin
  wire :tlb_seq_derat_req_latch_scout
  wire :derat_ex4_valid_latch_delay_lclkr
  wire :derat_ex4_valid_latch_mpw1_b
  wire :derat_ex4_valid_latch_scin
  wire :derat_ex4_valid_latch_scout
  wire :derat_ex4_thdid_latch_delay_lclkr
  wire :derat_ex4_thdid_latch_mpw1_b
  wire :derat_ex4_thdid_latch_scin, width: 4
  wire :derat_ex4_thdid_latch_scout, width: 4
  wire :derat_ex4_thdid_latch_dout, width: 4
  wire :derat_ex4_epn_latch_delay_lclkr
  wire :derat_ex4_epn_latch_mpw1_b
  wire :derat_ex4_epn_latch_scin, width: 52
  wire :derat_ex4_epn_latch_scout, width: 52
  wire :derat_ex4_epn_latch_dout, width: 52
  wire :derat_ex4_state_latch_delay_lclkr
  wire :derat_ex4_state_latch_mpw1_b
  wire :derat_ex4_state_latch_scin, width: 4
  wire :derat_ex4_state_latch_scout, width: 4
  wire :derat_ex4_state_latch_dout, width: 4
  wire :derat_ex4_ttype_latch_delay_lclkr
  wire :derat_ex4_ttype_latch_mpw1_b
  wire :derat_ex4_ttype_latch_scin, width: 2
  wire :derat_ex4_ttype_latch_scout, width: 2
  wire :derat_ex4_pid_latch_delay_lclkr
  wire :derat_ex4_pid_latch_mpw1_b
  wire :derat_ex4_pid_latch_scin, width: 14
  wire :derat_ex4_pid_latch_scout, width: 14
  wire :derat_ex4_pid_latch_dout, width: 14
  wire :derat_ex4_lpid_latch_delay_lclkr
  wire :derat_ex4_lpid_latch_mpw1_b
  wire :derat_ex4_lpid_latch_scin, width: 8
  wire :derat_ex4_lpid_latch_scout, width: 8
  wire :derat_ex4_lpid_latch_dout, width: 8
  wire :derat_ex4_itag_latch_delay_lclkr
  wire :derat_ex4_itag_latch_mpw1_b
  wire :derat_ex4_itag_latch_scin, width: 7
  wire :derat_ex4_itag_latch_scout, width: 7
  wire :derat_ex4_emq_latch_delay_lclkr
  wire :derat_ex4_emq_latch_mpw1_b
  wire :derat_ex4_emq_latch_scin, width: 4
  wire :derat_ex4_emq_latch_scout, width: 4
  wire :derat_ex4_nonspec_latch_delay_lclkr
  wire :derat_ex4_nonspec_latch_mpw1_b
  wire :derat_ex4_nonspec_latch_scin
  wire :derat_ex4_nonspec_latch_scout
  wire :derat_ex5_valid_latch_delay_lclkr
  wire :derat_ex5_valid_latch_mpw1_b
  wire :derat_ex5_valid_latch_scin
  wire :derat_ex5_valid_latch_scout
  wire :derat_ex5_thdid_latch_delay_lclkr
  wire :derat_ex5_thdid_latch_mpw1_b
  wire :derat_ex5_thdid_latch_scin, width: 4
  wire :derat_ex5_thdid_latch_scout, width: 4
  wire :derat_ex5_thdid_latch_dout, width: 4
  wire :derat_ex5_epn_latch_delay_lclkr
  wire :derat_ex5_epn_latch_mpw1_b
  wire :derat_ex5_epn_latch_scin, width: 52
  wire :derat_ex5_epn_latch_scout, width: 52
  wire :derat_ex5_epn_latch_dout, width: 52
  wire :derat_ex5_state_latch_delay_lclkr
  wire :derat_ex5_state_latch_mpw1_b
  wire :derat_ex5_state_latch_scin, width: 4
  wire :derat_ex5_state_latch_scout, width: 4
  wire :derat_ex5_state_latch_dout, width: 4
  wire :derat_ex5_ttype_latch_delay_lclkr
  wire :derat_ex5_ttype_latch_mpw1_b
  wire :derat_ex5_ttype_latch_scin, width: 2
  wire :derat_ex5_ttype_latch_scout, width: 2
  wire :derat_ex5_pid_latch_delay_lclkr
  wire :derat_ex5_pid_latch_mpw1_b
  wire :derat_ex5_pid_latch_scin, width: 14
  wire :derat_ex5_pid_latch_scout, width: 14
  wire :derat_ex5_pid_latch_dout, width: 14
  wire :derat_ex5_lpid_latch_delay_lclkr
  wire :derat_ex5_lpid_latch_mpw1_b
  wire :derat_ex5_lpid_latch_scin, width: 8
  wire :derat_ex5_lpid_latch_scout, width: 8
  wire :derat_ex5_lpid_latch_dout, width: 8
  wire :derat_ex5_itag_latch_delay_lclkr
  wire :derat_ex5_itag_latch_mpw1_b
  wire :derat_ex5_itag_latch_scin, width: 7
  wire :derat_ex5_itag_latch_scout, width: 7
  wire :derat_ex5_emq_latch_delay_lclkr
  wire :derat_ex5_emq_latch_mpw1_b
  wire :derat_ex5_emq_latch_scin, width: 4
  wire :derat_ex5_emq_latch_scout, width: 4
  wire :derat_ex5_nonspec_latch_delay_lclkr
  wire :derat_ex5_nonspec_latch_mpw1_b
  wire :derat_ex5_nonspec_latch_scin
  wire :derat_ex5_nonspec_latch_scout
  wire :derat_ex6_valid_latch_delay_lclkr
  wire :derat_ex6_valid_latch_mpw1_b
  wire :derat_ex6_valid_latch_scin
  wire :derat_ex6_valid_latch_scout
  wire :derat_ex6_thdid_latch_delay_lclkr
  wire :derat_ex6_thdid_latch_mpw1_b
  wire :derat_ex6_thdid_latch_scin, width: 4
  wire :derat_ex6_thdid_latch_scout, width: 4
  wire :derat_ex6_thdid_latch_dout, width: 4
  wire :derat_ex6_epn_latch_delay_lclkr
  wire :derat_ex6_epn_latch_mpw1_b
  wire :derat_ex6_epn_latch_scin, width: 52
  wire :derat_ex6_epn_latch_scout, width: 52
  wire :derat_ex6_epn_latch_dout, width: 52
  wire :derat_ex6_state_latch_delay_lclkr
  wire :derat_ex6_state_latch_mpw1_b
  wire :derat_ex6_state_latch_scin, width: 4
  wire :derat_ex6_state_latch_scout, width: 4
  wire :derat_ex6_state_latch_dout, width: 4
  wire :derat_ex6_ttype_latch_delay_lclkr
  wire :derat_ex6_ttype_latch_mpw1_b
  wire :derat_ex6_ttype_latch_scin, width: 2
  wire :derat_ex6_ttype_latch_scout, width: 2
  wire :derat_ex6_pid_latch_delay_lclkr
  wire :derat_ex6_pid_latch_mpw1_b
  wire :derat_ex6_pid_latch_scin, width: 14
  wire :derat_ex6_pid_latch_scout, width: 14
  wire :derat_ex6_pid_latch_dout, width: 14
  wire :derat_ex6_lpid_latch_delay_lclkr
  wire :derat_ex6_lpid_latch_mpw1_b
  wire :derat_ex6_lpid_latch_scin, width: 8
  wire :derat_ex6_lpid_latch_scout, width: 8
  wire :derat_ex6_lpid_latch_dout, width: 8
  wire :derat_ex6_itag_latch_delay_lclkr
  wire :derat_ex6_itag_latch_mpw1_b
  wire :derat_ex6_itag_latch_scin, width: 7
  wire :derat_ex6_itag_latch_scout, width: 7
  wire :derat_ex6_emq_latch_delay_lclkr
  wire :derat_ex6_emq_latch_mpw1_b
  wire :derat_ex6_emq_latch_scin, width: 4
  wire :derat_ex6_emq_latch_scout, width: 4
  wire :derat_ex6_nonspec_latch_delay_lclkr
  wire :derat_ex6_nonspec_latch_mpw1_b
  wire :derat_ex6_nonspec_latch_scin
  wire :derat_ex6_nonspec_latch_scout
  wire :spare_latch_delay_lclkr
  wire :spare_latch_mpw1_b
  wire :spare_latch_scin, width: 32
  wire :spare_latch_scout, width: 32
  wire :perv_2to1_reg_din, width: 3
  wire :perv_2to1_reg_q, width: 3
  wire :perv_1to0_reg_din, width: 3
  wire :perv_1to0_reg_q, width: 3
  wire :ierat_req0_dup_d_0_0
  wire :ierat_req1_dup_d_0_0
  wire :ierat_req2_dup_d_0_0
  wire :ierat_req3_dup_d_0_0
  wire :derat_req0_dup_d_0_0
  wire :derat_req1_dup_d_0_0
  wire :derat_req2_dup_d_0_0
  wire :derat_req3_dup_d_0_0
  wire :tlb_req_dbg_ierat_iu5_thdid_0_0
  wire :tlb_req_dbg_ierat_iu5_thdid_1_1
  wire :tlb_req_dbg_ierat_req_thdid_0_0
  wire :tlb_req_dbg_ierat_req_thdid_1_1
  wire :tlb_req_dbg_ierat_req_thdid_2_2
  wire :tlb_req_dbg_ierat_req_thdid_3_3
  wire :tlb_req_dbg_ierat_req_thdid_4_4
  wire :tlb_req_dbg_ierat_req_thdid_5_5
  wire :tlb_req_dbg_ierat_req_thdid_6_6
  wire :tlb_req_dbg_ierat_req_thdid_7_7
  wire :tlb_req_dbg_derat_ex6_thdid_0_0
  wire :tlb_req_dbg_derat_ex6_thdid_1_1
  wire :tlb_req_dbg_derat_req_thdid_0_0
  wire :tlb_req_dbg_derat_req_thdid_1_1
  wire :tlb_req_dbg_derat_req_thdid_2_2
  wire :tlb_req_dbg_derat_req_thdid_3_3
  wire :tlb_req_dbg_derat_req_thdid_4_4
  wire :tlb_req_dbg_derat_req_thdid_5_5
  wire :tlb_req_dbg_derat_req_thdid_6_6
  wire :tlb_req_dbg_derat_req_thdid_7_7
  wire :unused_dc_0_0
  wire :unused_dc_1_1
  wire :unused_dc_2_2
  wire :unused_dc_3_3
  wire :unused_dc_9_9
  wire :unused_dc_15_15
  wire :unused_dc_16_16

  instance :ierat_req0_valid_latch, TriRlmlatchP
  port :vdd => [:ierat_req0_valid_latch, :vd]
  port :gnd => [:ierat_req0_valid_latch, :gd]
  port :clk => [:ierat_req0_valid_latch, :clk]
  port :rst => [:ierat_req0_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req0_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req0_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req0_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req0_valid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req0_valid_latch, :sg]
  port :ierat_req0_valid_latch_delay_lclkr => [:ierat_req0_valid_latch, :delay_lclkr]
  port :ierat_req0_valid_latch_mpw1_b => [:ierat_req0_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req0_valid_latch, :mpw2_b]
  port :ierat_req0_valid_latch_scin => [:ierat_req0_valid_latch, :scin]
  port :ierat_req0_valid_d => [:ierat_req0_valid_latch, :din]
  port [:ierat_req0_valid_latch, :scout] => :ierat_req0_valid_latch_scout
  port [:ierat_req0_valid_latch, :dout] => :ierat_req0_valid_q

  instance :ierat_req0_nonspec_latch, TriRlmlatchP
  port :vdd => [:ierat_req0_nonspec_latch, :vd]
  port :gnd => [:ierat_req0_nonspec_latch, :gd]
  port :clk => [:ierat_req0_nonspec_latch, :clk]
  port :rst => [:ierat_req0_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req0_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req0_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req0_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req0_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req0_nonspec_latch, :sg]
  port :ierat_req0_nonspec_latch_delay_lclkr => [:ierat_req0_nonspec_latch, :delay_lclkr]
  port :ierat_req0_nonspec_latch_mpw1_b => [:ierat_req0_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req0_nonspec_latch, :mpw2_b]
  port :ierat_req0_nonspec_latch_scin => [:ierat_req0_nonspec_latch, :scin]
  port :ierat_req0_nonspec_d => [:ierat_req0_nonspec_latch, :din]
  port [:ierat_req0_nonspec_latch, :scout] => :ierat_req0_nonspec_latch_scout
  port [:ierat_req0_nonspec_latch, :dout] => :ierat_req0_nonspec_q

  instance :ierat_req0_thdid_latch, TriRlmregP14
  port :vdd => [:ierat_req0_thdid_latch, :vd]
  port :gnd => [:ierat_req0_thdid_latch, :gd]
  port :clk => [:ierat_req0_thdid_latch, :clk]
  port :rst => [:ierat_req0_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req0_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req0_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req0_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req0_thdid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req0_thdid_latch, :sg]
  port :ierat_req0_thdid_latch_delay_lclkr => [:ierat_req0_thdid_latch, :delay_lclkr]
  port :ierat_req0_thdid_latch_mpw1_b => [:ierat_req0_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req0_thdid_latch, :mpw2_b]
  port :ierat_req0_thdid_latch_scin => [:ierat_req0_thdid_latch, :scin]
  port :ierat_req0_thdid_d => [:ierat_req0_thdid_latch, :din]
  port [:ierat_req0_thdid_latch, :scout] => :ierat_req0_thdid_latch_scout
  port [:ierat_req0_thdid_latch, :dout] => :ierat_req0_thdid_latch_dout

  instance :ierat_req0_epn_latch, TriRlmregP56
  port :vdd => [:ierat_req0_epn_latch, :vd]
  port :gnd => [:ierat_req0_epn_latch, :gd]
  port :clk => [:ierat_req0_epn_latch, :clk]
  port :rst => [:ierat_req0_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req0_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req0_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req0_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req0_epn_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req0_epn_latch, :sg]
  port :ierat_req0_epn_latch_delay_lclkr => [:ierat_req0_epn_latch, :delay_lclkr]
  port :ierat_req0_epn_latch_mpw1_b => [:ierat_req0_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req0_epn_latch, :mpw2_b]
  port :ierat_req0_epn_latch_scin => [:ierat_req0_epn_latch, :scin]
  port :ierat_req0_epn_d => [:ierat_req0_epn_latch, :din]
  port [:ierat_req0_epn_latch, :scout] => :ierat_req0_epn_latch_scout
  port [:ierat_req0_epn_latch, :dout] => :ierat_req0_epn_latch_dout

  instance :ierat_req0_state_latch, TriRlmregP14
  port :vdd => [:ierat_req0_state_latch, :vd]
  port :gnd => [:ierat_req0_state_latch, :gd]
  port :clk => [:ierat_req0_state_latch, :clk]
  port :rst => [:ierat_req0_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req0_state_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req0_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req0_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req0_state_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req0_state_latch, :sg]
  port :ierat_req0_state_latch_delay_lclkr => [:ierat_req0_state_latch, :delay_lclkr]
  port :ierat_req0_state_latch_mpw1_b => [:ierat_req0_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req0_state_latch, :mpw2_b]
  port :ierat_req0_state_latch_scin => [:ierat_req0_state_latch, :scin]
  port :ierat_req0_state_d => [:ierat_req0_state_latch, :din]
  port [:ierat_req0_state_latch, :scout] => :ierat_req0_state_latch_scout
  port [:ierat_req0_state_latch, :dout] => :ierat_req0_state_latch_dout

  instance :ierat_req0_pid_latch, TriRlmregP54
  port :vdd => [:ierat_req0_pid_latch, :vd]
  port :gnd => [:ierat_req0_pid_latch, :gd]
  port :clk => [:ierat_req0_pid_latch, :clk]
  port :rst => [:ierat_req0_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req0_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req0_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req0_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req0_pid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req0_pid_latch, :sg]
  port :ierat_req0_pid_latch_delay_lclkr => [:ierat_req0_pid_latch, :delay_lclkr]
  port :ierat_req0_pid_latch_mpw1_b => [:ierat_req0_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req0_pid_latch, :mpw2_b]
  port :ierat_req0_pid_latch_scin => [:ierat_req0_pid_latch, :scin]
  port :ierat_req0_pid_d => [:ierat_req0_pid_latch, :din]
  port [:ierat_req0_pid_latch, :scout] => :ierat_req0_pid_latch_scout
  port [:ierat_req0_pid_latch, :dout] => :ierat_req0_pid_latch_dout

  instance :ierat_req0_dup_latch, TriRlmregP13
  port :vdd => [:ierat_req0_dup_latch, :vd]
  port :gnd => [:ierat_req0_dup_latch, :gd]
  port :clk => [:ierat_req0_dup_latch, :clk]
  port :rst => [:ierat_req0_dup_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req0_dup_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req0_dup_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req0_dup_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req0_dup_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req0_dup_latch, :sg]
  port :ierat_req0_dup_latch_delay_lclkr => [:ierat_req0_dup_latch, :delay_lclkr]
  port :ierat_req0_dup_latch_mpw1_b => [:ierat_req0_dup_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req0_dup_latch, :mpw2_b]
  port :ierat_req0_dup_latch_scin => [:ierat_req0_dup_latch, :scin]
  port :ierat_req0_dup_d => [:ierat_req0_dup_latch, :din]
  port [:ierat_req0_dup_latch, :scout] => :ierat_req0_dup_latch_scout
  port [:ierat_req0_dup_latch, :dout] => :ierat_req0_dup_q

  instance :ierat_req1_valid_latch, TriRlmlatchP
  port :vdd => [:ierat_req1_valid_latch, :vd]
  port :gnd => [:ierat_req1_valid_latch, :gd]
  port :clk => [:ierat_req1_valid_latch, :clk]
  port :rst => [:ierat_req1_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req1_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req1_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req1_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req1_valid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req1_valid_latch, :sg]
  port :ierat_req1_valid_latch_delay_lclkr => [:ierat_req1_valid_latch, :delay_lclkr]
  port :ierat_req1_valid_latch_mpw1_b => [:ierat_req1_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req1_valid_latch, :mpw2_b]
  port :ierat_req1_valid_latch_scin => [:ierat_req1_valid_latch, :scin]
  port :ierat_req1_valid_d => [:ierat_req1_valid_latch, :din]
  port [:ierat_req1_valid_latch, :scout] => :ierat_req1_valid_latch_scout
  port [:ierat_req1_valid_latch, :dout] => :ierat_req1_valid_q

  instance :ierat_req1_nonspec_latch, TriRlmlatchP
  port :vdd => [:ierat_req1_nonspec_latch, :vd]
  port :gnd => [:ierat_req1_nonspec_latch, :gd]
  port :clk => [:ierat_req1_nonspec_latch, :clk]
  port :rst => [:ierat_req1_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req1_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req1_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req1_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req1_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req1_nonspec_latch, :sg]
  port :ierat_req1_nonspec_latch_delay_lclkr => [:ierat_req1_nonspec_latch, :delay_lclkr]
  port :ierat_req1_nonspec_latch_mpw1_b => [:ierat_req1_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req1_nonspec_latch, :mpw2_b]
  port :ierat_req1_nonspec_latch_scin => [:ierat_req1_nonspec_latch, :scin]
  port :ierat_req1_nonspec_d => [:ierat_req1_nonspec_latch, :din]
  port [:ierat_req1_nonspec_latch, :scout] => :ierat_req1_nonspec_latch_scout
  port [:ierat_req1_nonspec_latch, :dout] => :ierat_req1_nonspec_q

  instance :ierat_req1_thdid_latch, TriRlmregP14
  port :vdd => [:ierat_req1_thdid_latch, :vd]
  port :gnd => [:ierat_req1_thdid_latch, :gd]
  port :clk => [:ierat_req1_thdid_latch, :clk]
  port :rst => [:ierat_req1_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req1_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req1_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req1_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req1_thdid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req1_thdid_latch, :sg]
  port :ierat_req1_thdid_latch_delay_lclkr => [:ierat_req1_thdid_latch, :delay_lclkr]
  port :ierat_req1_thdid_latch_mpw1_b => [:ierat_req1_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req1_thdid_latch, :mpw2_b]
  port :ierat_req1_thdid_latch_scin => [:ierat_req1_thdid_latch, :scin]
  port :ierat_req1_thdid_d => [:ierat_req1_thdid_latch, :din]
  port [:ierat_req1_thdid_latch, :scout] => :ierat_req1_thdid_latch_scout
  port [:ierat_req1_thdid_latch, :dout] => :ierat_req1_thdid_latch_dout

  instance :ierat_req1_epn_latch, TriRlmregP56
  port :vdd => [:ierat_req1_epn_latch, :vd]
  port :gnd => [:ierat_req1_epn_latch, :gd]
  port :clk => [:ierat_req1_epn_latch, :clk]
  port :rst => [:ierat_req1_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req1_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req1_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req1_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req1_epn_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req1_epn_latch, :sg]
  port :ierat_req1_epn_latch_delay_lclkr => [:ierat_req1_epn_latch, :delay_lclkr]
  port :ierat_req1_epn_latch_mpw1_b => [:ierat_req1_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req1_epn_latch, :mpw2_b]
  port :ierat_req1_epn_latch_scin => [:ierat_req1_epn_latch, :scin]
  port :ierat_req1_epn_d => [:ierat_req1_epn_latch, :din]
  port [:ierat_req1_epn_latch, :scout] => :ierat_req1_epn_latch_scout
  port [:ierat_req1_epn_latch, :dout] => :ierat_req1_epn_latch_dout

  instance :ierat_req1_state_latch, TriRlmregP14
  port :vdd => [:ierat_req1_state_latch, :vd]
  port :gnd => [:ierat_req1_state_latch, :gd]
  port :clk => [:ierat_req1_state_latch, :clk]
  port :rst => [:ierat_req1_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req1_state_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req1_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req1_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req1_state_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req1_state_latch, :sg]
  port :ierat_req1_state_latch_delay_lclkr => [:ierat_req1_state_latch, :delay_lclkr]
  port :ierat_req1_state_latch_mpw1_b => [:ierat_req1_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req1_state_latch, :mpw2_b]
  port :ierat_req1_state_latch_scin => [:ierat_req1_state_latch, :scin]
  port :ierat_req1_state_d => [:ierat_req1_state_latch, :din]
  port [:ierat_req1_state_latch, :scout] => :ierat_req1_state_latch_scout
  port [:ierat_req1_state_latch, :dout] => :ierat_req1_state_latch_dout

  instance :ierat_req1_pid_latch, TriRlmregP54
  port :vdd => [:ierat_req1_pid_latch, :vd]
  port :gnd => [:ierat_req1_pid_latch, :gd]
  port :clk => [:ierat_req1_pid_latch, :clk]
  port :rst => [:ierat_req1_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req1_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req1_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req1_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req1_pid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req1_pid_latch, :sg]
  port :ierat_req1_pid_latch_delay_lclkr => [:ierat_req1_pid_latch, :delay_lclkr]
  port :ierat_req1_pid_latch_mpw1_b => [:ierat_req1_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req1_pid_latch, :mpw2_b]
  port :ierat_req1_pid_latch_scin => [:ierat_req1_pid_latch, :scin]
  port :ierat_req1_pid_d => [:ierat_req1_pid_latch, :din]
  port [:ierat_req1_pid_latch, :scout] => :ierat_req1_pid_latch_scout
  port [:ierat_req1_pid_latch, :dout] => :ierat_req1_pid_latch_dout

  instance :ierat_req1_dup_latch, TriRlmregP13
  port :vdd => [:ierat_req1_dup_latch, :vd]
  port :gnd => [:ierat_req1_dup_latch, :gd]
  port :clk => [:ierat_req1_dup_latch, :clk]
  port :rst => [:ierat_req1_dup_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req1_dup_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req1_dup_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req1_dup_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req1_dup_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req1_dup_latch, :sg]
  port :ierat_req1_dup_latch_delay_lclkr => [:ierat_req1_dup_latch, :delay_lclkr]
  port :ierat_req1_dup_latch_mpw1_b => [:ierat_req1_dup_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req1_dup_latch, :mpw2_b]
  port :ierat_req1_dup_latch_scin => [:ierat_req1_dup_latch, :scin]
  port :ierat_req1_dup_d => [:ierat_req1_dup_latch, :din]
  port [:ierat_req1_dup_latch, :scout] => :ierat_req1_dup_latch_scout
  port [:ierat_req1_dup_latch, :dout] => :ierat_req1_dup_q

  instance :ierat_req2_valid_latch, TriRlmlatchP
  port :vdd => [:ierat_req2_valid_latch, :vd]
  port :gnd => [:ierat_req2_valid_latch, :gd]
  port :clk => [:ierat_req2_valid_latch, :clk]
  port :rst => [:ierat_req2_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req2_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req2_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req2_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req2_valid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req2_valid_latch, :sg]
  port :ierat_req2_valid_latch_delay_lclkr => [:ierat_req2_valid_latch, :delay_lclkr]
  port :ierat_req2_valid_latch_mpw1_b => [:ierat_req2_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req2_valid_latch, :mpw2_b]
  port :ierat_req2_valid_latch_scin => [:ierat_req2_valid_latch, :scin]
  port :ierat_req2_valid_d => [:ierat_req2_valid_latch, :din]
  port [:ierat_req2_valid_latch, :scout] => :ierat_req2_valid_latch_scout
  port [:ierat_req2_valid_latch, :dout] => :ierat_req2_valid_q

  instance :ierat_req2_nonspec_latch, TriRlmlatchP
  port :vdd => [:ierat_req2_nonspec_latch, :vd]
  port :gnd => [:ierat_req2_nonspec_latch, :gd]
  port :clk => [:ierat_req2_nonspec_latch, :clk]
  port :rst => [:ierat_req2_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req2_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req2_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req2_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req2_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req2_nonspec_latch, :sg]
  port :ierat_req2_nonspec_latch_delay_lclkr => [:ierat_req2_nonspec_latch, :delay_lclkr]
  port :ierat_req2_nonspec_latch_mpw1_b => [:ierat_req2_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req2_nonspec_latch, :mpw2_b]
  port :ierat_req2_nonspec_latch_scin => [:ierat_req2_nonspec_latch, :scin]
  port :ierat_req2_nonspec_d => [:ierat_req2_nonspec_latch, :din]
  port [:ierat_req2_nonspec_latch, :scout] => :ierat_req2_nonspec_latch_scout
  port [:ierat_req2_nonspec_latch, :dout] => :ierat_req2_nonspec_q

  instance :ierat_req2_thdid_latch, TriRlmregP14
  port :vdd => [:ierat_req2_thdid_latch, :vd]
  port :gnd => [:ierat_req2_thdid_latch, :gd]
  port :clk => [:ierat_req2_thdid_latch, :clk]
  port :rst => [:ierat_req2_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req2_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req2_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req2_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req2_thdid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req2_thdid_latch, :sg]
  port :ierat_req2_thdid_latch_delay_lclkr => [:ierat_req2_thdid_latch, :delay_lclkr]
  port :ierat_req2_thdid_latch_mpw1_b => [:ierat_req2_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req2_thdid_latch, :mpw2_b]
  port :ierat_req2_thdid_latch_scin => [:ierat_req2_thdid_latch, :scin]
  port :ierat_req2_thdid_d => [:ierat_req2_thdid_latch, :din]
  port [:ierat_req2_thdid_latch, :scout] => :ierat_req2_thdid_latch_scout
  port [:ierat_req2_thdid_latch, :dout] => :ierat_req2_thdid_latch_dout

  instance :ierat_req2_epn_latch, TriRlmregP56
  port :vdd => [:ierat_req2_epn_latch, :vd]
  port :gnd => [:ierat_req2_epn_latch, :gd]
  port :clk => [:ierat_req2_epn_latch, :clk]
  port :rst => [:ierat_req2_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req2_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req2_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req2_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req2_epn_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req2_epn_latch, :sg]
  port :ierat_req2_epn_latch_delay_lclkr => [:ierat_req2_epn_latch, :delay_lclkr]
  port :ierat_req2_epn_latch_mpw1_b => [:ierat_req2_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req2_epn_latch, :mpw2_b]
  port :ierat_req2_epn_latch_scin => [:ierat_req2_epn_latch, :scin]
  port :ierat_req2_epn_d => [:ierat_req2_epn_latch, :din]
  port [:ierat_req2_epn_latch, :scout] => :ierat_req2_epn_latch_scout
  port [:ierat_req2_epn_latch, :dout] => :ierat_req2_epn_latch_dout

  instance :ierat_req2_state_latch, TriRlmregP14
  port :vdd => [:ierat_req2_state_latch, :vd]
  port :gnd => [:ierat_req2_state_latch, :gd]
  port :clk => [:ierat_req2_state_latch, :clk]
  port :rst => [:ierat_req2_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req2_state_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req2_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req2_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req2_state_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req2_state_latch, :sg]
  port :ierat_req2_state_latch_delay_lclkr => [:ierat_req2_state_latch, :delay_lclkr]
  port :ierat_req2_state_latch_mpw1_b => [:ierat_req2_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req2_state_latch, :mpw2_b]
  port :ierat_req2_state_latch_scin => [:ierat_req2_state_latch, :scin]
  port :ierat_req2_state_d => [:ierat_req2_state_latch, :din]
  port [:ierat_req2_state_latch, :scout] => :ierat_req2_state_latch_scout
  port [:ierat_req2_state_latch, :dout] => :ierat_req2_state_latch_dout

  instance :ierat_req2_pid_latch, TriRlmregP54
  port :vdd => [:ierat_req2_pid_latch, :vd]
  port :gnd => [:ierat_req2_pid_latch, :gd]
  port :clk => [:ierat_req2_pid_latch, :clk]
  port :rst => [:ierat_req2_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req2_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req2_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req2_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req2_pid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req2_pid_latch, :sg]
  port :ierat_req2_pid_latch_delay_lclkr => [:ierat_req2_pid_latch, :delay_lclkr]
  port :ierat_req2_pid_latch_mpw1_b => [:ierat_req2_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req2_pid_latch, :mpw2_b]
  port :ierat_req2_pid_latch_scin => [:ierat_req2_pid_latch, :scin]
  port :ierat_req2_pid_d => [:ierat_req2_pid_latch, :din]
  port [:ierat_req2_pid_latch, :scout] => :ierat_req2_pid_latch_scout
  port [:ierat_req2_pid_latch, :dout] => :ierat_req2_pid_latch_dout

  instance :ierat_req2_dup_latch, TriRlmregP13
  port :vdd => [:ierat_req2_dup_latch, :vd]
  port :gnd => [:ierat_req2_dup_latch, :gd]
  port :clk => [:ierat_req2_dup_latch, :clk]
  port :rst => [:ierat_req2_dup_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req2_dup_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req2_dup_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req2_dup_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req2_dup_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req2_dup_latch, :sg]
  port :ierat_req2_dup_latch_delay_lclkr => [:ierat_req2_dup_latch, :delay_lclkr]
  port :ierat_req2_dup_latch_mpw1_b => [:ierat_req2_dup_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req2_dup_latch, :mpw2_b]
  port :ierat_req2_dup_latch_scin => [:ierat_req2_dup_latch, :scin]
  port :ierat_req2_dup_d => [:ierat_req2_dup_latch, :din]
  port [:ierat_req2_dup_latch, :scout] => :ierat_req2_dup_latch_scout
  port [:ierat_req2_dup_latch, :dout] => :ierat_req2_dup_q

  instance :ierat_req3_valid_latch, TriRlmlatchP
  port :vdd => [:ierat_req3_valid_latch, :vd]
  port :gnd => [:ierat_req3_valid_latch, :gd]
  port :clk => [:ierat_req3_valid_latch, :clk]
  port :rst => [:ierat_req3_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req3_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req3_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req3_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req3_valid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req3_valid_latch, :sg]
  port :ierat_req3_valid_latch_delay_lclkr => [:ierat_req3_valid_latch, :delay_lclkr]
  port :ierat_req3_valid_latch_mpw1_b => [:ierat_req3_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req3_valid_latch, :mpw2_b]
  port :ierat_req3_valid_latch_scin => [:ierat_req3_valid_latch, :scin]
  port :ierat_req3_valid_d => [:ierat_req3_valid_latch, :din]
  port [:ierat_req3_valid_latch, :scout] => :ierat_req3_valid_latch_scout
  port [:ierat_req3_valid_latch, :dout] => :ierat_req3_valid_q

  instance :ierat_req3_nonspec_latch, TriRlmlatchP
  port :vdd => [:ierat_req3_nonspec_latch, :vd]
  port :gnd => [:ierat_req3_nonspec_latch, :gd]
  port :clk => [:ierat_req3_nonspec_latch, :clk]
  port :rst => [:ierat_req3_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req3_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req3_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req3_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req3_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req3_nonspec_latch, :sg]
  port :ierat_req3_nonspec_latch_delay_lclkr => [:ierat_req3_nonspec_latch, :delay_lclkr]
  port :ierat_req3_nonspec_latch_mpw1_b => [:ierat_req3_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req3_nonspec_latch, :mpw2_b]
  port :ierat_req3_nonspec_latch_scin => [:ierat_req3_nonspec_latch, :scin]
  port :ierat_req3_nonspec_d => [:ierat_req3_nonspec_latch, :din]
  port [:ierat_req3_nonspec_latch, :scout] => :ierat_req3_nonspec_latch_scout
  port [:ierat_req3_nonspec_latch, :dout] => :ierat_req3_nonspec_q

  instance :ierat_req3_thdid_latch, TriRlmregP14
  port :vdd => [:ierat_req3_thdid_latch, :vd]
  port :gnd => [:ierat_req3_thdid_latch, :gd]
  port :clk => [:ierat_req3_thdid_latch, :clk]
  port :rst => [:ierat_req3_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req3_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req3_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req3_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req3_thdid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req3_thdid_latch, :sg]
  port :ierat_req3_thdid_latch_delay_lclkr => [:ierat_req3_thdid_latch, :delay_lclkr]
  port :ierat_req3_thdid_latch_mpw1_b => [:ierat_req3_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req3_thdid_latch, :mpw2_b]
  port :ierat_req3_thdid_latch_scin => [:ierat_req3_thdid_latch, :scin]
  port :ierat_req3_thdid_d => [:ierat_req3_thdid_latch, :din]
  port [:ierat_req3_thdid_latch, :scout] => :ierat_req3_thdid_latch_scout
  port [:ierat_req3_thdid_latch, :dout] => :ierat_req3_thdid_latch_dout

  instance :ierat_req3_epn_latch, TriRlmregP56
  port :vdd => [:ierat_req3_epn_latch, :vd]
  port :gnd => [:ierat_req3_epn_latch, :gd]
  port :clk => [:ierat_req3_epn_latch, :clk]
  port :rst => [:ierat_req3_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req3_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req3_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req3_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req3_epn_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req3_epn_latch, :sg]
  port :ierat_req3_epn_latch_delay_lclkr => [:ierat_req3_epn_latch, :delay_lclkr]
  port :ierat_req3_epn_latch_mpw1_b => [:ierat_req3_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req3_epn_latch, :mpw2_b]
  port :ierat_req3_epn_latch_scin => [:ierat_req3_epn_latch, :scin]
  port :ierat_req3_epn_d => [:ierat_req3_epn_latch, :din]
  port [:ierat_req3_epn_latch, :scout] => :ierat_req3_epn_latch_scout
  port [:ierat_req3_epn_latch, :dout] => :ierat_req3_epn_latch_dout

  instance :ierat_req3_state_latch, TriRlmregP14
  port :vdd => [:ierat_req3_state_latch, :vd]
  port :gnd => [:ierat_req3_state_latch, :gd]
  port :clk => [:ierat_req3_state_latch, :clk]
  port :rst => [:ierat_req3_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req3_state_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req3_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req3_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req3_state_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req3_state_latch, :sg]
  port :ierat_req3_state_latch_delay_lclkr => [:ierat_req3_state_latch, :delay_lclkr]
  port :ierat_req3_state_latch_mpw1_b => [:ierat_req3_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req3_state_latch, :mpw2_b]
  port :ierat_req3_state_latch_scin => [:ierat_req3_state_latch, :scin]
  port :ierat_req3_state_d => [:ierat_req3_state_latch, :din]
  port [:ierat_req3_state_latch, :scout] => :ierat_req3_state_latch_scout
  port [:ierat_req3_state_latch, :dout] => :ierat_req3_state_latch_dout

  instance :ierat_req3_pid_latch, TriRlmregP54
  port :vdd => [:ierat_req3_pid_latch, :vd]
  port :gnd => [:ierat_req3_pid_latch, :gd]
  port :clk => [:ierat_req3_pid_latch, :clk]
  port :rst => [:ierat_req3_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req3_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req3_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req3_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req3_pid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req3_pid_latch, :sg]
  port :ierat_req3_pid_latch_delay_lclkr => [:ierat_req3_pid_latch, :delay_lclkr]
  port :ierat_req3_pid_latch_mpw1_b => [:ierat_req3_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req3_pid_latch, :mpw2_b]
  port :ierat_req3_pid_latch_scin => [:ierat_req3_pid_latch, :scin]
  port :ierat_req3_pid_d => [:ierat_req3_pid_latch, :din]
  port [:ierat_req3_pid_latch, :scout] => :ierat_req3_pid_latch_scout
  port [:ierat_req3_pid_latch, :dout] => :ierat_req3_pid_latch_dout

  instance :ierat_req3_dup_latch, TriRlmregP13
  port :vdd => [:ierat_req3_dup_latch, :vd]
  port :gnd => [:ierat_req3_dup_latch, :gd]
  port :clk => [:ierat_req3_dup_latch, :clk]
  port :rst => [:ierat_req3_dup_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_req3_dup_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_req3_dup_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_req3_dup_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_req3_dup_latch, :d_mode]
  port :pc_sg_0 => [:ierat_req3_dup_latch, :sg]
  port :ierat_req3_dup_latch_delay_lclkr => [:ierat_req3_dup_latch, :delay_lclkr]
  port :ierat_req3_dup_latch_mpw1_b => [:ierat_req3_dup_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_req3_dup_latch, :mpw2_b]
  port :ierat_req3_dup_latch_scin => [:ierat_req3_dup_latch, :scin]
  port :ierat_req3_dup_d => [:ierat_req3_dup_latch, :din]
  port [:ierat_req3_dup_latch, :scout] => :ierat_req3_dup_latch_scout
  port [:ierat_req3_dup_latch, :dout] => :ierat_req3_dup_q

  instance :ierat_inptr_latch, TriRlmregP13
  port :vdd => [:ierat_inptr_latch, :vd]
  port :gnd => [:ierat_inptr_latch, :gd]
  port :clk => [:ierat_inptr_latch, :clk]
  port :rst => [:ierat_inptr_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_inptr_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_inptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_inptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_inptr_latch, :d_mode]
  port :pc_sg_0 => [:ierat_inptr_latch, :sg]
  port :ierat_inptr_latch_delay_lclkr => [:ierat_inptr_latch, :delay_lclkr]
  port :ierat_inptr_latch_mpw1_b => [:ierat_inptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_inptr_latch, :mpw2_b]
  port :ierat_inptr_latch_scin => [:ierat_inptr_latch, :scin]
  port :ierat_inptr_d => [:ierat_inptr_latch, :din]
  port [:ierat_inptr_latch, :scout] => :ierat_inptr_latch_scout
  port [:ierat_inptr_latch, :dout] => :ierat_inptr_q

  instance :ierat_outptr_latch, TriRlmregP13
  port :vdd => [:ierat_outptr_latch, :vd]
  port :gnd => [:ierat_outptr_latch, :gd]
  port :clk => [:ierat_outptr_latch, :clk]
  port :rst => [:ierat_outptr_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_outptr_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_outptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_outptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_outptr_latch, :d_mode]
  port :pc_sg_0 => [:ierat_outptr_latch, :sg]
  port :ierat_outptr_latch_delay_lclkr => [:ierat_outptr_latch, :delay_lclkr]
  port :ierat_outptr_latch_mpw1_b => [:ierat_outptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_outptr_latch, :mpw2_b]
  port :ierat_outptr_latch_scin => [:ierat_outptr_latch, :scin]
  port :ierat_outptr_d => [:ierat_outptr_latch, :din]
  port [:ierat_outptr_latch, :scout] => :ierat_outptr_latch_scout
  port [:ierat_outptr_latch, :dout] => :ierat_outptr_q

  instance :ierat_iu3_flush_latch, TriRlmregP14
  port :vdd => [:ierat_iu3_flush_latch, :vd]
  port :gnd => [:ierat_iu3_flush_latch, :gd]
  port :clk => [:ierat_iu3_flush_latch, :clk]
  port :rst => [:ierat_iu3_flush_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu3_flush_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu3_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu3_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu3_flush_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu3_flush_latch, :sg]
  port :ierat_iu3_flush_latch_delay_lclkr => [:ierat_iu3_flush_latch, :delay_lclkr]
  port :ierat_iu3_flush_latch_mpw1_b => [:ierat_iu3_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu3_flush_latch, :mpw2_b]
  port :ierat_iu3_flush_latch_scin => [:ierat_iu3_flush_latch, :scin]
  port :ierat_iu3_flush_d => [:ierat_iu3_flush_latch, :din]
  port [:ierat_iu3_flush_latch, :scout] => :ierat_iu3_flush_latch_scout
  port [:ierat_iu3_flush_latch, :dout] => :ierat_iu3_flush_q

  instance :tlb_seq_ierat_req_latch, TriRlmlatchP
  port :vdd => [:tlb_seq_ierat_req_latch, :vd]
  port :gnd => [:tlb_seq_ierat_req_latch, :gd]
  port :clk => [:tlb_seq_ierat_req_latch, :clk]
  port :rst => [:tlb_seq_ierat_req_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_seq_ierat_req_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_seq_ierat_req_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_seq_ierat_req_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_seq_ierat_req_latch, :d_mode]
  port :pc_sg_0 => [:tlb_seq_ierat_req_latch, :sg]
  port :tlb_seq_ierat_req_latch_delay_lclkr => [:tlb_seq_ierat_req_latch, :delay_lclkr]
  port :tlb_seq_ierat_req_latch_mpw1_b => [:tlb_seq_ierat_req_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_seq_ierat_req_latch, :mpw2_b]
  port :tlb_seq_ierat_req_latch_scin => [:tlb_seq_ierat_req_latch, :scin]
  port :tlb_seq_ierat_req_d => [:tlb_seq_ierat_req_latch, :din]
  port [:tlb_seq_ierat_req_latch, :scout] => :tlb_seq_ierat_req_latch_scout
  port [:tlb_seq_ierat_req_latch, :dout] => :tlb_seq_ierat_req_q

  instance :xu_mm_ierat_flush_latch, TriRlmregP14
  port :vdd => [:xu_mm_ierat_flush_latch, :vd]
  port :gnd => [:xu_mm_ierat_flush_latch, :gd]
  port :clk => [:xu_mm_ierat_flush_latch, :clk]
  port :rst => [:xu_mm_ierat_flush_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:xu_mm_ierat_flush_latch, :act]
  port :pc_func_slp_sl_force => [:xu_mm_ierat_flush_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_mm_ierat_flush_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_mm_ierat_flush_latch, :d_mode]
  port :pc_sg_0 => [:xu_mm_ierat_flush_latch, :sg]
  port :xu_mm_ierat_flush_latch_delay_lclkr => [:xu_mm_ierat_flush_latch, :delay_lclkr]
  port :xu_mm_ierat_flush_latch_mpw1_b => [:xu_mm_ierat_flush_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_mm_ierat_flush_latch, :mpw2_b]
  port :xu_mm_ierat_flush_latch_scin => [:xu_mm_ierat_flush_latch, :scin]
  port :xu_mm_ierat_flush_d => [:xu_mm_ierat_flush_latch, :din]
  port [:xu_mm_ierat_flush_latch, :scout] => :xu_mm_ierat_flush_latch_scout
  port [:xu_mm_ierat_flush_latch, :dout] => :xu_mm_ierat_flush_q

  instance :xu_mm_ierat_miss_latch, TriRlmregP14
  port :vdd => [:xu_mm_ierat_miss_latch, :vd]
  port :gnd => [:xu_mm_ierat_miss_latch, :gd]
  port :clk => [:xu_mm_ierat_miss_latch, :clk]
  port :rst => [:xu_mm_ierat_miss_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:xu_mm_ierat_miss_latch, :act]
  port :pc_func_slp_sl_force => [:xu_mm_ierat_miss_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:xu_mm_ierat_miss_latch, :thold_b]
  port :lcb_d_mode_dc => [:xu_mm_ierat_miss_latch, :d_mode]
  port :pc_sg_0 => [:xu_mm_ierat_miss_latch, :sg]
  port :xu_mm_ierat_miss_latch_delay_lclkr => [:xu_mm_ierat_miss_latch, :delay_lclkr]
  port :xu_mm_ierat_miss_latch_mpw1_b => [:xu_mm_ierat_miss_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:xu_mm_ierat_miss_latch, :mpw2_b]
  port :xu_mm_ierat_miss_latch_scin => [:xu_mm_ierat_miss_latch, :scin]
  port :xu_mm_ierat_miss_d => [:xu_mm_ierat_miss_latch, :din]
  port [:xu_mm_ierat_miss_latch, :scout] => :xu_mm_ierat_miss_latch_scout
  port [:xu_mm_ierat_miss_latch, :dout] => :xu_mm_ierat_miss_q

  instance :ierat_iu3_valid_latch, TriRlmlatchP
  port :vdd => [:ierat_iu3_valid_latch, :vd]
  port :gnd => [:ierat_iu3_valid_latch, :gd]
  port :clk => [:ierat_iu3_valid_latch, :clk]
  port :rst => [:ierat_iu3_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu3_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu3_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu3_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu3_valid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu3_valid_latch, :sg]
  port :ierat_iu3_valid_latch_delay_lclkr => [:ierat_iu3_valid_latch, :delay_lclkr]
  port :ierat_iu3_valid_latch_mpw1_b => [:ierat_iu3_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu3_valid_latch, :mpw2_b]
  port :ierat_iu3_valid_latch_scin => [:ierat_iu3_valid_latch, :scin]
  port :ierat_iu3_valid_d => [:ierat_iu3_valid_latch, :din]
  port [:ierat_iu3_valid_latch, :scout] => :ierat_iu3_valid_latch_scout
  port [:ierat_iu3_valid_latch, :dout] => :ierat_iu3_valid_q

  instance :ierat_iu3_thdid_latch, TriRlmregP14
  port :vdd => [:ierat_iu3_thdid_latch, :vd]
  port :gnd => [:ierat_iu3_thdid_latch, :gd]
  port :clk => [:ierat_iu3_thdid_latch, :clk]
  port :rst => [:ierat_iu3_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu3_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu3_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu3_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu3_thdid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu3_thdid_latch, :sg]
  port :ierat_iu3_thdid_latch_delay_lclkr => [:ierat_iu3_thdid_latch, :delay_lclkr]
  port :ierat_iu3_thdid_latch_mpw1_b => [:ierat_iu3_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu3_thdid_latch, :mpw2_b]
  port :ierat_iu3_thdid_latch_scin => [:ierat_iu3_thdid_latch, :scin]
  port :ierat_iu3_thdid_d => [:ierat_iu3_thdid_latch, :din]
  port [:ierat_iu3_thdid_latch, :scout] => :ierat_iu3_thdid_latch_scout
  port [:ierat_iu3_thdid_latch, :dout] => :ierat_iu3_thdid_latch_dout

  instance :ierat_iu3_epn_latch, TriRlmregP56
  port :vdd => [:ierat_iu3_epn_latch, :vd]
  port :gnd => [:ierat_iu3_epn_latch, :gd]
  port :clk => [:ierat_iu3_epn_latch, :clk]
  port :rst => [:ierat_iu3_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu3_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu3_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu3_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu3_epn_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu3_epn_latch, :sg]
  port :ierat_iu3_epn_latch_delay_lclkr => [:ierat_iu3_epn_latch, :delay_lclkr]
  port :ierat_iu3_epn_latch_mpw1_b => [:ierat_iu3_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu3_epn_latch, :mpw2_b]
  port :ierat_iu3_epn_latch_scin => [:ierat_iu3_epn_latch, :scin]
  port :ierat_iu3_epn_d => [:ierat_iu3_epn_latch, :din]
  port [:ierat_iu3_epn_latch, :scout] => :ierat_iu3_epn_latch_scout
  port [:ierat_iu3_epn_latch, :dout] => :ierat_iu3_epn_latch_dout

  instance :ierat_iu3_state_latch, TriRlmregP14
  port :vdd => [:ierat_iu3_state_latch, :vd]
  port :gnd => [:ierat_iu3_state_latch, :gd]
  port :clk => [:ierat_iu3_state_latch, :clk]
  port :rst => [:ierat_iu3_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu3_state_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu3_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu3_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu3_state_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu3_state_latch, :sg]
  port :ierat_iu3_state_latch_delay_lclkr => [:ierat_iu3_state_latch, :delay_lclkr]
  port :ierat_iu3_state_latch_mpw1_b => [:ierat_iu3_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu3_state_latch, :mpw2_b]
  port :ierat_iu3_state_latch_scin => [:ierat_iu3_state_latch, :scin]
  port :ierat_iu3_state_d => [:ierat_iu3_state_latch, :din]
  port [:ierat_iu3_state_latch, :scout] => :ierat_iu3_state_latch_scout
  port [:ierat_iu3_state_latch, :dout] => :ierat_iu3_state_latch_dout

  instance :ierat_iu3_pid_latch, TriRlmregP54
  port :vdd => [:ierat_iu3_pid_latch, :vd]
  port :gnd => [:ierat_iu3_pid_latch, :gd]
  port :clk => [:ierat_iu3_pid_latch, :clk]
  port :rst => [:ierat_iu3_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu3_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu3_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu3_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu3_pid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu3_pid_latch, :sg]
  port :ierat_iu3_pid_latch_delay_lclkr => [:ierat_iu3_pid_latch, :delay_lclkr]
  port :ierat_iu3_pid_latch_mpw1_b => [:ierat_iu3_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu3_pid_latch, :mpw2_b]
  port :ierat_iu3_pid_latch_scin => [:ierat_iu3_pid_latch, :scin]
  port :ierat_iu3_pid_d => [:ierat_iu3_pid_latch, :din]
  port [:ierat_iu3_pid_latch, :scout] => :ierat_iu3_pid_latch_scout
  port [:ierat_iu3_pid_latch, :dout] => :ierat_iu3_pid_latch_dout

  instance :ierat_iu3_nonspec_latch, TriRlmlatchP
  port :vdd => [:ierat_iu3_nonspec_latch, :vd]
  port :gnd => [:ierat_iu3_nonspec_latch, :gd]
  port :clk => [:ierat_iu3_nonspec_latch, :clk]
  port :rst => [:ierat_iu3_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu3_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu3_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu3_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu3_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu3_nonspec_latch, :sg]
  port :ierat_iu3_nonspec_latch_delay_lclkr => [:ierat_iu3_nonspec_latch, :delay_lclkr]
  port :ierat_iu3_nonspec_latch_mpw1_b => [:ierat_iu3_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu3_nonspec_latch, :mpw2_b]
  port :ierat_iu3_nonspec_latch_scin => [:ierat_iu3_nonspec_latch, :scin]
  port :ierat_iu3_nonspec_d => [:ierat_iu3_nonspec_latch, :din]
  port [:ierat_iu3_nonspec_latch, :scout] => :ierat_iu3_nonspec_latch_scout
  port [:ierat_iu3_nonspec_latch, :dout] => :ierat_iu3_nonspec_q

  instance :ierat_iu4_valid_latch, TriRlmlatchP
  port :vdd => [:ierat_iu4_valid_latch, :vd]
  port :gnd => [:ierat_iu4_valid_latch, :gd]
  port :clk => [:ierat_iu4_valid_latch, :clk]
  port :rst => [:ierat_iu4_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu4_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu4_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu4_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu4_valid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu4_valid_latch, :sg]
  port :ierat_iu4_valid_latch_delay_lclkr => [:ierat_iu4_valid_latch, :delay_lclkr]
  port :ierat_iu4_valid_latch_mpw1_b => [:ierat_iu4_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu4_valid_latch, :mpw2_b]
  port :ierat_iu4_valid_latch_scin => [:ierat_iu4_valid_latch, :scin]
  port :ierat_iu4_valid_d => [:ierat_iu4_valid_latch, :din]
  port [:ierat_iu4_valid_latch, :scout] => :ierat_iu4_valid_latch_scout
  port [:ierat_iu4_valid_latch, :dout] => :ierat_iu4_valid_q

  instance :ierat_iu4_thdid_latch, TriRlmregP14
  port :vdd => [:ierat_iu4_thdid_latch, :vd]
  port :gnd => [:ierat_iu4_thdid_latch, :gd]
  port :clk => [:ierat_iu4_thdid_latch, :clk]
  port :rst => [:ierat_iu4_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu4_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu4_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu4_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu4_thdid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu4_thdid_latch, :sg]
  port :ierat_iu4_thdid_latch_delay_lclkr => [:ierat_iu4_thdid_latch, :delay_lclkr]
  port :ierat_iu4_thdid_latch_mpw1_b => [:ierat_iu4_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu4_thdid_latch, :mpw2_b]
  port :ierat_iu4_thdid_latch_scin => [:ierat_iu4_thdid_latch, :scin]
  port :ierat_iu4_thdid_d => [:ierat_iu4_thdid_latch, :din]
  port [:ierat_iu4_thdid_latch, :scout] => :ierat_iu4_thdid_latch_scout
  port [:ierat_iu4_thdid_latch, :dout] => :ierat_iu4_thdid_latch_dout

  instance :ierat_iu4_epn_latch, TriRlmregP56
  port :vdd => [:ierat_iu4_epn_latch, :vd]
  port :gnd => [:ierat_iu4_epn_latch, :gd]
  port :clk => [:ierat_iu4_epn_latch, :clk]
  port :rst => [:ierat_iu4_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu4_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu4_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu4_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu4_epn_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu4_epn_latch, :sg]
  port :ierat_iu4_epn_latch_delay_lclkr => [:ierat_iu4_epn_latch, :delay_lclkr]
  port :ierat_iu4_epn_latch_mpw1_b => [:ierat_iu4_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu4_epn_latch, :mpw2_b]
  port :ierat_iu4_epn_latch_scin => [:ierat_iu4_epn_latch, :scin]
  port :ierat_iu4_epn_d => [:ierat_iu4_epn_latch, :din]
  port [:ierat_iu4_epn_latch, :scout] => :ierat_iu4_epn_latch_scout
  port [:ierat_iu4_epn_latch, :dout] => :ierat_iu4_epn_latch_dout

  instance :ierat_iu4_state_latch, TriRlmregP14
  port :vdd => [:ierat_iu4_state_latch, :vd]
  port :gnd => [:ierat_iu4_state_latch, :gd]
  port :clk => [:ierat_iu4_state_latch, :clk]
  port :rst => [:ierat_iu4_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu4_state_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu4_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu4_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu4_state_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu4_state_latch, :sg]
  port :ierat_iu4_state_latch_delay_lclkr => [:ierat_iu4_state_latch, :delay_lclkr]
  port :ierat_iu4_state_latch_mpw1_b => [:ierat_iu4_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu4_state_latch, :mpw2_b]
  port :ierat_iu4_state_latch_scin => [:ierat_iu4_state_latch, :scin]
  port :ierat_iu4_state_d => [:ierat_iu4_state_latch, :din]
  port [:ierat_iu4_state_latch, :scout] => :ierat_iu4_state_latch_scout
  port [:ierat_iu4_state_latch, :dout] => :ierat_iu4_state_latch_dout

  instance :ierat_iu4_pid_latch, TriRlmregP54
  port :vdd => [:ierat_iu4_pid_latch, :vd]
  port :gnd => [:ierat_iu4_pid_latch, :gd]
  port :clk => [:ierat_iu4_pid_latch, :clk]
  port :rst => [:ierat_iu4_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu4_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu4_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu4_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu4_pid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu4_pid_latch, :sg]
  port :ierat_iu4_pid_latch_delay_lclkr => [:ierat_iu4_pid_latch, :delay_lclkr]
  port :ierat_iu4_pid_latch_mpw1_b => [:ierat_iu4_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu4_pid_latch, :mpw2_b]
  port :ierat_iu4_pid_latch_scin => [:ierat_iu4_pid_latch, :scin]
  port :ierat_iu4_pid_d => [:ierat_iu4_pid_latch, :din]
  port [:ierat_iu4_pid_latch, :scout] => :ierat_iu4_pid_latch_scout
  port [:ierat_iu4_pid_latch, :dout] => :ierat_iu4_pid_latch_dout

  instance :ierat_iu4_nonspec_latch, TriRlmlatchP
  port :vdd => [:ierat_iu4_nonspec_latch, :vd]
  port :gnd => [:ierat_iu4_nonspec_latch, :gd]
  port :clk => [:ierat_iu4_nonspec_latch, :clk]
  port :rst => [:ierat_iu4_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu4_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu4_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu4_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu4_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu4_nonspec_latch, :sg]
  port :ierat_iu4_nonspec_latch_delay_lclkr => [:ierat_iu4_nonspec_latch, :delay_lclkr]
  port :ierat_iu4_nonspec_latch_mpw1_b => [:ierat_iu4_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu4_nonspec_latch, :mpw2_b]
  port :ierat_iu4_nonspec_latch_scin => [:ierat_iu4_nonspec_latch, :scin]
  port :ierat_iu4_nonspec_d => [:ierat_iu4_nonspec_latch, :din]
  port [:ierat_iu4_nonspec_latch, :scout] => :ierat_iu4_nonspec_latch_scout
  port [:ierat_iu4_nonspec_latch, :dout] => :ierat_iu4_nonspec_q

  instance :ierat_iu5_valid_latch, TriRlmlatchP
  port :vdd => [:ierat_iu5_valid_latch, :vd]
  port :gnd => [:ierat_iu5_valid_latch, :gd]
  port :clk => [:ierat_iu5_valid_latch, :clk]
  port :rst => [:ierat_iu5_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu5_valid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu5_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu5_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu5_valid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu5_valid_latch, :sg]
  port :ierat_iu5_valid_latch_delay_lclkr => [:ierat_iu5_valid_latch, :delay_lclkr]
  port :ierat_iu5_valid_latch_mpw1_b => [:ierat_iu5_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu5_valid_latch, :mpw2_b]
  port :ierat_iu5_valid_latch_scin => [:ierat_iu5_valid_latch, :scin]
  port :ierat_iu5_valid_d => [:ierat_iu5_valid_latch, :din]
  port [:ierat_iu5_valid_latch, :scout] => :ierat_iu5_valid_latch_scout
  port [:ierat_iu5_valid_latch, :dout] => :ierat_iu5_valid_q

  instance :ierat_iu5_thdid_latch, TriRlmregP14
  port :vdd => [:ierat_iu5_thdid_latch, :vd]
  port :gnd => [:ierat_iu5_thdid_latch, :gd]
  port :clk => [:ierat_iu5_thdid_latch, :clk]
  port :rst => [:ierat_iu5_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu5_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu5_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu5_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu5_thdid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu5_thdid_latch, :sg]
  port :ierat_iu5_thdid_latch_delay_lclkr => [:ierat_iu5_thdid_latch, :delay_lclkr]
  port :ierat_iu5_thdid_latch_mpw1_b => [:ierat_iu5_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu5_thdid_latch, :mpw2_b]
  port :ierat_iu5_thdid_latch_scin => [:ierat_iu5_thdid_latch, :scin]
  port :ierat_iu5_thdid_d => [:ierat_iu5_thdid_latch, :din]
  port [:ierat_iu5_thdid_latch, :scout] => :ierat_iu5_thdid_latch_scout
  port [:ierat_iu5_thdid_latch, :dout] => :ierat_iu5_thdid_latch_dout

  instance :ierat_iu5_epn_latch, TriRlmregP56
  port :vdd => [:ierat_iu5_epn_latch, :vd]
  port :gnd => [:ierat_iu5_epn_latch, :gd]
  port :clk => [:ierat_iu5_epn_latch, :clk]
  port :rst => [:ierat_iu5_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu5_epn_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu5_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu5_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu5_epn_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu5_epn_latch, :sg]
  port :ierat_iu5_epn_latch_delay_lclkr => [:ierat_iu5_epn_latch, :delay_lclkr]
  port :ierat_iu5_epn_latch_mpw1_b => [:ierat_iu5_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu5_epn_latch, :mpw2_b]
  port :ierat_iu5_epn_latch_scin => [:ierat_iu5_epn_latch, :scin]
  port :ierat_iu5_epn_d => [:ierat_iu5_epn_latch, :din]
  port [:ierat_iu5_epn_latch, :scout] => :ierat_iu5_epn_latch_scout
  port [:ierat_iu5_epn_latch, :dout] => :ierat_iu5_epn_latch_dout

  instance :ierat_iu5_state_latch, TriRlmregP14
  port :vdd => [:ierat_iu5_state_latch, :vd]
  port :gnd => [:ierat_iu5_state_latch, :gd]
  port :clk => [:ierat_iu5_state_latch, :clk]
  port :rst => [:ierat_iu5_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu5_state_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu5_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu5_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu5_state_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu5_state_latch, :sg]
  port :ierat_iu5_state_latch_delay_lclkr => [:ierat_iu5_state_latch, :delay_lclkr]
  port :ierat_iu5_state_latch_mpw1_b => [:ierat_iu5_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu5_state_latch, :mpw2_b]
  port :ierat_iu5_state_latch_scin => [:ierat_iu5_state_latch, :scin]
  port :ierat_iu5_state_d => [:ierat_iu5_state_latch, :din]
  port [:ierat_iu5_state_latch, :scout] => :ierat_iu5_state_latch_scout
  port [:ierat_iu5_state_latch, :dout] => :ierat_iu5_state_latch_dout

  instance :ierat_iu5_pid_latch, TriRlmregP54
  port :vdd => [:ierat_iu5_pid_latch, :vd]
  port :gnd => [:ierat_iu5_pid_latch, :gd]
  port :clk => [:ierat_iu5_pid_latch, :clk]
  port :rst => [:ierat_iu5_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu5_pid_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu5_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu5_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu5_pid_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu5_pid_latch, :sg]
  port :ierat_iu5_pid_latch_delay_lclkr => [:ierat_iu5_pid_latch, :delay_lclkr]
  port :ierat_iu5_pid_latch_mpw1_b => [:ierat_iu5_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu5_pid_latch, :mpw2_b]
  port :ierat_iu5_pid_latch_scin => [:ierat_iu5_pid_latch, :scin]
  port :ierat_iu5_pid_d => [:ierat_iu5_pid_latch, :din]
  port [:ierat_iu5_pid_latch, :scout] => :ierat_iu5_pid_latch_scout
  port [:ierat_iu5_pid_latch, :dout] => :ierat_iu5_pid_latch_dout

  instance :ierat_iu5_nonspec_latch, TriRlmlatchP
  port :vdd => [:ierat_iu5_nonspec_latch, :vd]
  port :gnd => [:ierat_iu5_nonspec_latch, :gd]
  port :clk => [:ierat_iu5_nonspec_latch, :clk]
  port :rst => [:ierat_iu5_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:ierat_iu5_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:ierat_iu5_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:ierat_iu5_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:ierat_iu5_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:ierat_iu5_nonspec_latch, :sg]
  port :ierat_iu5_nonspec_latch_delay_lclkr => [:ierat_iu5_nonspec_latch, :delay_lclkr]
  port :ierat_iu5_nonspec_latch_mpw1_b => [:ierat_iu5_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:ierat_iu5_nonspec_latch, :mpw2_b]
  port :ierat_iu5_nonspec_latch_scin => [:ierat_iu5_nonspec_latch, :scin]
  port :ierat_iu5_nonspec_d => [:ierat_iu5_nonspec_latch, :din]
  port [:ierat_iu5_nonspec_latch, :scout] => :ierat_iu5_nonspec_latch_scout
  port [:ierat_iu5_nonspec_latch, :dout] => :ierat_iu5_nonspec_q

  instance :derat_req0_valid_latch, TriRlmlatchP
  port :vdd => [:derat_req0_valid_latch, :vd]
  port :gnd => [:derat_req0_valid_latch, :gd]
  port :clk => [:derat_req0_valid_latch, :clk]
  port :rst => [:derat_req0_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_valid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_valid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_valid_latch, :sg]
  port :derat_req0_valid_latch_delay_lclkr => [:derat_req0_valid_latch, :delay_lclkr]
  port :derat_req0_valid_latch_mpw1_b => [:derat_req0_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_valid_latch, :mpw2_b]
  port :derat_req0_valid_latch_scin => [:derat_req0_valid_latch, :scin]
  port :derat_req0_valid_d => [:derat_req0_valid_latch, :din]
  port [:derat_req0_valid_latch, :scout] => :derat_req0_valid_latch_scout
  port [:derat_req0_valid_latch, :dout] => :derat_req0_valid_q

  instance :derat_req0_thdid_latch, TriRlmregP14
  port :vdd => [:derat_req0_thdid_latch, :vd]
  port :gnd => [:derat_req0_thdid_latch, :gd]
  port :clk => [:derat_req0_thdid_latch, :clk]
  port :rst => [:derat_req0_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_thdid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_thdid_latch, :sg]
  port :derat_req0_thdid_latch_delay_lclkr => [:derat_req0_thdid_latch, :delay_lclkr]
  port :derat_req0_thdid_latch_mpw1_b => [:derat_req0_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_thdid_latch, :mpw2_b]
  port :derat_req0_thdid_latch_scin => [:derat_req0_thdid_latch, :scin]
  port :derat_req0_thdid_d => [:derat_req0_thdid_latch, :din]
  port [:derat_req0_thdid_latch, :scout] => :derat_req0_thdid_latch_scout
  port [:derat_req0_thdid_latch, :dout] => :derat_req0_thdid_latch_dout

  instance :derat_req0_epn_latch, TriRlmregP56
  port :vdd => [:derat_req0_epn_latch, :vd]
  port :gnd => [:derat_req0_epn_latch, :gd]
  port :clk => [:derat_req0_epn_latch, :clk]
  port :rst => [:derat_req0_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_epn_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_epn_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_epn_latch, :sg]
  port :derat_req0_epn_latch_delay_lclkr => [:derat_req0_epn_latch, :delay_lclkr]
  port :derat_req0_epn_latch_mpw1_b => [:derat_req0_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_epn_latch, :mpw2_b]
  port :derat_req0_epn_latch_scin => [:derat_req0_epn_latch, :scin]
  port :derat_req0_epn_d => [:derat_req0_epn_latch, :din]
  port [:derat_req0_epn_latch, :scout] => :derat_req0_epn_latch_scout
  port [:derat_req0_epn_latch, :dout] => :derat_req0_epn_latch_dout

  instance :derat_req0_state_latch, TriRlmregP14
  port :vdd => [:derat_req0_state_latch, :vd]
  port :gnd => [:derat_req0_state_latch, :gd]
  port :clk => [:derat_req0_state_latch, :clk]
  port :rst => [:derat_req0_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_state_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_state_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_state_latch, :sg]
  port :derat_req0_state_latch_delay_lclkr => [:derat_req0_state_latch, :delay_lclkr]
  port :derat_req0_state_latch_mpw1_b => [:derat_req0_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_state_latch, :mpw2_b]
  port :derat_req0_state_latch_scin => [:derat_req0_state_latch, :scin]
  port :derat_req0_state_d => [:derat_req0_state_latch, :din]
  port [:derat_req0_state_latch, :scout] => :derat_req0_state_latch_scout
  port [:derat_req0_state_latch, :dout] => :derat_req0_state_latch_dout

  instance :derat_req0_ttype_latch, TriRlmregP13
  port :vdd => [:derat_req0_ttype_latch, :vd]
  port :gnd => [:derat_req0_ttype_latch, :gd]
  port :clk => [:derat_req0_ttype_latch, :clk]
  port :rst => [:derat_req0_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_ttype_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_ttype_latch, :sg]
  port :derat_req0_ttype_latch_delay_lclkr => [:derat_req0_ttype_latch, :delay_lclkr]
  port :derat_req0_ttype_latch_mpw1_b => [:derat_req0_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_ttype_latch, :mpw2_b]
  port :derat_req0_ttype_latch_scin => [:derat_req0_ttype_latch, :scin]
  port :derat_req0_ttype_d => [:derat_req0_ttype_latch, :din]
  port [:derat_req0_ttype_latch, :scout] => :derat_req0_ttype_latch_scout
  port [:derat_req0_ttype_latch, :dout] => :derat_req0_ttype_q

  instance :derat_req0_pid_latch, TriRlmregP54
  port :vdd => [:derat_req0_pid_latch, :vd]
  port :gnd => [:derat_req0_pid_latch, :gd]
  port :clk => [:derat_req0_pid_latch, :clk]
  port :rst => [:derat_req0_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_pid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_pid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_pid_latch, :sg]
  port :derat_req0_pid_latch_delay_lclkr => [:derat_req0_pid_latch, :delay_lclkr]
  port :derat_req0_pid_latch_mpw1_b => [:derat_req0_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_pid_latch, :mpw2_b]
  port :derat_req0_pid_latch_scin => [:derat_req0_pid_latch, :scin]
  port :derat_req0_pid_d => [:derat_req0_pid_latch, :din]
  port [:derat_req0_pid_latch, :scout] => :derat_req0_pid_latch_scout
  port [:derat_req0_pid_latch, :dout] => :derat_req0_pid_latch_dout

  instance :derat_req0_lpid_latch, TriRlmregP16
  port :vdd => [:derat_req0_lpid_latch, :vd]
  port :gnd => [:derat_req0_lpid_latch, :gd]
  port :clk => [:derat_req0_lpid_latch, :clk]
  port :rst => [:derat_req0_lpid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_lpid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_lpid_latch, :sg]
  port :derat_req0_lpid_latch_delay_lclkr => [:derat_req0_lpid_latch, :delay_lclkr]
  port :derat_req0_lpid_latch_mpw1_b => [:derat_req0_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_lpid_latch, :mpw2_b]
  port :derat_req0_lpid_latch_scin => [:derat_req0_lpid_latch, :scin]
  port :derat_req0_lpid_d => [:derat_req0_lpid_latch, :din]
  port [:derat_req0_lpid_latch, :scout] => :derat_req0_lpid_latch_scout
  port [:derat_req0_lpid_latch, :dout] => :derat_req0_lpid_latch_dout

  instance :derat_req0_dup_latch, TriRlmregP13
  port :vdd => [:derat_req0_dup_latch, :vd]
  port :gnd => [:derat_req0_dup_latch, :gd]
  port :clk => [:derat_req0_dup_latch, :clk]
  port :rst => [:derat_req0_dup_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_dup_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_dup_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_dup_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_dup_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_dup_latch, :sg]
  port :derat_req0_dup_latch_delay_lclkr => [:derat_req0_dup_latch, :delay_lclkr]
  port :derat_req0_dup_latch_mpw1_b => [:derat_req0_dup_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_dup_latch, :mpw2_b]
  port :derat_req0_dup_latch_scin => [:derat_req0_dup_latch, :scin]
  port :derat_req0_dup_d => [:derat_req0_dup_latch, :din]
  port [:derat_req0_dup_latch, :scout] => :derat_req0_dup_latch_scout
  port [:derat_req0_dup_latch, :dout] => :derat_req0_dup_q

  instance :derat_req0_itag_latch, TriRlmregP31
  port :vdd => [:derat_req0_itag_latch, :vd]
  port :gnd => [:derat_req0_itag_latch, :gd]
  port :clk => [:derat_req0_itag_latch, :clk]
  port :rst => [:derat_req0_itag_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_itag_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_itag_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_itag_latch, :sg]
  port :derat_req0_itag_latch_delay_lclkr => [:derat_req0_itag_latch, :delay_lclkr]
  port :derat_req0_itag_latch_mpw1_b => [:derat_req0_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_itag_latch, :mpw2_b]
  port :derat_req0_itag_latch_scin => [:derat_req0_itag_latch, :scin]
  port :derat_req0_itag_d => [:derat_req0_itag_latch, :din]
  port [:derat_req0_itag_latch, :scout] => :derat_req0_itag_latch_scout
  port [:derat_req0_itag_latch, :dout] => :derat_req0_itag_q

  instance :derat_req0_emq_latch, TriRlmregP14
  port :vdd => [:derat_req0_emq_latch, :vd]
  port :gnd => [:derat_req0_emq_latch, :gd]
  port :clk => [:derat_req0_emq_latch, :clk]
  port :rst => [:derat_req0_emq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_emq_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_emq_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_emq_latch, :sg]
  port :derat_req0_emq_latch_delay_lclkr => [:derat_req0_emq_latch, :delay_lclkr]
  port :derat_req0_emq_latch_mpw1_b => [:derat_req0_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_emq_latch, :mpw2_b]
  port :derat_req0_emq_latch_scin => [:derat_req0_emq_latch, :scin]
  port :derat_req0_emq_d => [:derat_req0_emq_latch, :din]
  port [:derat_req0_emq_latch, :scout] => :derat_req0_emq_latch_scout
  port [:derat_req0_emq_latch, :dout] => :derat_req0_emq_q

  instance :derat_req0_nonspec_latch, TriRlmlatchP
  port :vdd => [:derat_req0_nonspec_latch, :vd]
  port :gnd => [:derat_req0_nonspec_latch, :gd]
  port :clk => [:derat_req0_nonspec_latch, :clk]
  port :rst => [:derat_req0_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req0_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req0_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req0_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req0_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:derat_req0_nonspec_latch, :sg]
  port :derat_req0_nonspec_latch_delay_lclkr => [:derat_req0_nonspec_latch, :delay_lclkr]
  port :derat_req0_nonspec_latch_mpw1_b => [:derat_req0_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req0_nonspec_latch, :mpw2_b]
  port :derat_req0_nonspec_latch_scin => [:derat_req0_nonspec_latch, :scin]
  port :derat_req0_nonspec_d => [:derat_req0_nonspec_latch, :din]
  port [:derat_req0_nonspec_latch, :scout] => :derat_req0_nonspec_latch_scout
  port [:derat_req0_nonspec_latch, :dout] => :derat_req0_nonspec_q

  instance :derat_req1_valid_latch, TriRlmlatchP
  port :vdd => [:derat_req1_valid_latch, :vd]
  port :gnd => [:derat_req1_valid_latch, :gd]
  port :clk => [:derat_req1_valid_latch, :clk]
  port :rst => [:derat_req1_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_valid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_valid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_valid_latch, :sg]
  port :derat_req1_valid_latch_delay_lclkr => [:derat_req1_valid_latch, :delay_lclkr]
  port :derat_req1_valid_latch_mpw1_b => [:derat_req1_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_valid_latch, :mpw2_b]
  port :derat_req1_valid_latch_scin => [:derat_req1_valid_latch, :scin]
  port :derat_req1_valid_d => [:derat_req1_valid_latch, :din]
  port [:derat_req1_valid_latch, :scout] => :derat_req1_valid_latch_scout
  port [:derat_req1_valid_latch, :dout] => :derat_req1_valid_q

  instance :derat_req1_thdid_latch, TriRlmregP14
  port :vdd => [:derat_req1_thdid_latch, :vd]
  port :gnd => [:derat_req1_thdid_latch, :gd]
  port :clk => [:derat_req1_thdid_latch, :clk]
  port :rst => [:derat_req1_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_thdid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_thdid_latch, :sg]
  port :derat_req1_thdid_latch_delay_lclkr => [:derat_req1_thdid_latch, :delay_lclkr]
  port :derat_req1_thdid_latch_mpw1_b => [:derat_req1_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_thdid_latch, :mpw2_b]
  port :derat_req1_thdid_latch_scin => [:derat_req1_thdid_latch, :scin]
  port :derat_req1_thdid_d => [:derat_req1_thdid_latch, :din]
  port [:derat_req1_thdid_latch, :scout] => :derat_req1_thdid_latch_scout
  port [:derat_req1_thdid_latch, :dout] => :derat_req1_thdid_latch_dout

  instance :derat_req1_epn_latch, TriRlmregP56
  port :vdd => [:derat_req1_epn_latch, :vd]
  port :gnd => [:derat_req1_epn_latch, :gd]
  port :clk => [:derat_req1_epn_latch, :clk]
  port :rst => [:derat_req1_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_epn_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_epn_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_epn_latch, :sg]
  port :derat_req1_epn_latch_delay_lclkr => [:derat_req1_epn_latch, :delay_lclkr]
  port :derat_req1_epn_latch_mpw1_b => [:derat_req1_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_epn_latch, :mpw2_b]
  port :derat_req1_epn_latch_scin => [:derat_req1_epn_latch, :scin]
  port :derat_req1_epn_d => [:derat_req1_epn_latch, :din]
  port [:derat_req1_epn_latch, :scout] => :derat_req1_epn_latch_scout
  port [:derat_req1_epn_latch, :dout] => :derat_req1_epn_latch_dout

  instance :derat_req1_state_latch, TriRlmregP14
  port :vdd => [:derat_req1_state_latch, :vd]
  port :gnd => [:derat_req1_state_latch, :gd]
  port :clk => [:derat_req1_state_latch, :clk]
  port :rst => [:derat_req1_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_state_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_state_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_state_latch, :sg]
  port :derat_req1_state_latch_delay_lclkr => [:derat_req1_state_latch, :delay_lclkr]
  port :derat_req1_state_latch_mpw1_b => [:derat_req1_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_state_latch, :mpw2_b]
  port :derat_req1_state_latch_scin => [:derat_req1_state_latch, :scin]
  port :derat_req1_state_d => [:derat_req1_state_latch, :din]
  port [:derat_req1_state_latch, :scout] => :derat_req1_state_latch_scout
  port [:derat_req1_state_latch, :dout] => :derat_req1_state_latch_dout

  instance :derat_req1_ttype_latch, TriRlmregP13
  port :vdd => [:derat_req1_ttype_latch, :vd]
  port :gnd => [:derat_req1_ttype_latch, :gd]
  port :clk => [:derat_req1_ttype_latch, :clk]
  port :rst => [:derat_req1_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_ttype_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_ttype_latch, :sg]
  port :derat_req1_ttype_latch_delay_lclkr => [:derat_req1_ttype_latch, :delay_lclkr]
  port :derat_req1_ttype_latch_mpw1_b => [:derat_req1_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_ttype_latch, :mpw2_b]
  port :derat_req1_ttype_latch_scin => [:derat_req1_ttype_latch, :scin]
  port :derat_req1_ttype_d => [:derat_req1_ttype_latch, :din]
  port [:derat_req1_ttype_latch, :scout] => :derat_req1_ttype_latch_scout
  port [:derat_req1_ttype_latch, :dout] => :derat_req1_ttype_q

  instance :derat_req1_pid_latch, TriRlmregP54
  port :vdd => [:derat_req1_pid_latch, :vd]
  port :gnd => [:derat_req1_pid_latch, :gd]
  port :clk => [:derat_req1_pid_latch, :clk]
  port :rst => [:derat_req1_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_pid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_pid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_pid_latch, :sg]
  port :derat_req1_pid_latch_delay_lclkr => [:derat_req1_pid_latch, :delay_lclkr]
  port :derat_req1_pid_latch_mpw1_b => [:derat_req1_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_pid_latch, :mpw2_b]
  port :derat_req1_pid_latch_scin => [:derat_req1_pid_latch, :scin]
  port :derat_req1_pid_d => [:derat_req1_pid_latch, :din]
  port [:derat_req1_pid_latch, :scout] => :derat_req1_pid_latch_scout
  port [:derat_req1_pid_latch, :dout] => :derat_req1_pid_latch_dout

  instance :derat_req1_lpid_latch, TriRlmregP16
  port :vdd => [:derat_req1_lpid_latch, :vd]
  port :gnd => [:derat_req1_lpid_latch, :gd]
  port :clk => [:derat_req1_lpid_latch, :clk]
  port :rst => [:derat_req1_lpid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_lpid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_lpid_latch, :sg]
  port :derat_req1_lpid_latch_delay_lclkr => [:derat_req1_lpid_latch, :delay_lclkr]
  port :derat_req1_lpid_latch_mpw1_b => [:derat_req1_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_lpid_latch, :mpw2_b]
  port :derat_req1_lpid_latch_scin => [:derat_req1_lpid_latch, :scin]
  port :derat_req1_lpid_d => [:derat_req1_lpid_latch, :din]
  port [:derat_req1_lpid_latch, :scout] => :derat_req1_lpid_latch_scout
  port [:derat_req1_lpid_latch, :dout] => :derat_req1_lpid_latch_dout

  instance :derat_req1_dup_latch, TriRlmregP13
  port :vdd => [:derat_req1_dup_latch, :vd]
  port :gnd => [:derat_req1_dup_latch, :gd]
  port :clk => [:derat_req1_dup_latch, :clk]
  port :rst => [:derat_req1_dup_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_dup_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_dup_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_dup_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_dup_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_dup_latch, :sg]
  port :derat_req1_dup_latch_delay_lclkr => [:derat_req1_dup_latch, :delay_lclkr]
  port :derat_req1_dup_latch_mpw1_b => [:derat_req1_dup_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_dup_latch, :mpw2_b]
  port :derat_req1_dup_latch_scin => [:derat_req1_dup_latch, :scin]
  port :derat_req1_dup_d => [:derat_req1_dup_latch, :din]
  port [:derat_req1_dup_latch, :scout] => :derat_req1_dup_latch_scout
  port [:derat_req1_dup_latch, :dout] => :derat_req1_dup_q

  instance :derat_req1_itag_latch, TriRlmregP31
  port :vdd => [:derat_req1_itag_latch, :vd]
  port :gnd => [:derat_req1_itag_latch, :gd]
  port :clk => [:derat_req1_itag_latch, :clk]
  port :rst => [:derat_req1_itag_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_itag_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_itag_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_itag_latch, :sg]
  port :derat_req1_itag_latch_delay_lclkr => [:derat_req1_itag_latch, :delay_lclkr]
  port :derat_req1_itag_latch_mpw1_b => [:derat_req1_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_itag_latch, :mpw2_b]
  port :derat_req1_itag_latch_scin => [:derat_req1_itag_latch, :scin]
  port :derat_req1_itag_d => [:derat_req1_itag_latch, :din]
  port [:derat_req1_itag_latch, :scout] => :derat_req1_itag_latch_scout
  port [:derat_req1_itag_latch, :dout] => :derat_req1_itag_q

  instance :derat_req1_emq_latch, TriRlmregP14
  port :vdd => [:derat_req1_emq_latch, :vd]
  port :gnd => [:derat_req1_emq_latch, :gd]
  port :clk => [:derat_req1_emq_latch, :clk]
  port :rst => [:derat_req1_emq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_emq_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_emq_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_emq_latch, :sg]
  port :derat_req1_emq_latch_delay_lclkr => [:derat_req1_emq_latch, :delay_lclkr]
  port :derat_req1_emq_latch_mpw1_b => [:derat_req1_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_emq_latch, :mpw2_b]
  port :derat_req1_emq_latch_scin => [:derat_req1_emq_latch, :scin]
  port :derat_req1_emq_d => [:derat_req1_emq_latch, :din]
  port [:derat_req1_emq_latch, :scout] => :derat_req1_emq_latch_scout
  port [:derat_req1_emq_latch, :dout] => :derat_req1_emq_q

  instance :derat_req1_nonspec_latch, TriRlmlatchP
  port :vdd => [:derat_req1_nonspec_latch, :vd]
  port :gnd => [:derat_req1_nonspec_latch, :gd]
  port :clk => [:derat_req1_nonspec_latch, :clk]
  port :rst => [:derat_req1_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req1_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req1_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req1_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req1_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:derat_req1_nonspec_latch, :sg]
  port :derat_req1_nonspec_latch_delay_lclkr => [:derat_req1_nonspec_latch, :delay_lclkr]
  port :derat_req1_nonspec_latch_mpw1_b => [:derat_req1_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req1_nonspec_latch, :mpw2_b]
  port :derat_req1_nonspec_latch_scin => [:derat_req1_nonspec_latch, :scin]
  port :derat_req1_nonspec_d => [:derat_req1_nonspec_latch, :din]
  port [:derat_req1_nonspec_latch, :scout] => :derat_req1_nonspec_latch_scout
  port [:derat_req1_nonspec_latch, :dout] => :derat_req1_nonspec_q

  instance :derat_req2_valid_latch, TriRlmlatchP
  port :vdd => [:derat_req2_valid_latch, :vd]
  port :gnd => [:derat_req2_valid_latch, :gd]
  port :clk => [:derat_req2_valid_latch, :clk]
  port :rst => [:derat_req2_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_valid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_valid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_valid_latch, :sg]
  port :derat_req2_valid_latch_delay_lclkr => [:derat_req2_valid_latch, :delay_lclkr]
  port :derat_req2_valid_latch_mpw1_b => [:derat_req2_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_valid_latch, :mpw2_b]
  port :derat_req2_valid_latch_scin => [:derat_req2_valid_latch, :scin]
  port :derat_req2_valid_d => [:derat_req2_valid_latch, :din]
  port [:derat_req2_valid_latch, :scout] => :derat_req2_valid_latch_scout
  port [:derat_req2_valid_latch, :dout] => :derat_req2_valid_q

  instance :derat_req2_thdid_latch, TriRlmregP14
  port :vdd => [:derat_req2_thdid_latch, :vd]
  port :gnd => [:derat_req2_thdid_latch, :gd]
  port :clk => [:derat_req2_thdid_latch, :clk]
  port :rst => [:derat_req2_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_thdid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_thdid_latch, :sg]
  port :derat_req2_thdid_latch_delay_lclkr => [:derat_req2_thdid_latch, :delay_lclkr]
  port :derat_req2_thdid_latch_mpw1_b => [:derat_req2_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_thdid_latch, :mpw2_b]
  port :derat_req2_thdid_latch_scin => [:derat_req2_thdid_latch, :scin]
  port :derat_req2_thdid_d => [:derat_req2_thdid_latch, :din]
  port [:derat_req2_thdid_latch, :scout] => :derat_req2_thdid_latch_scout
  port [:derat_req2_thdid_latch, :dout] => :derat_req2_thdid_latch_dout

  instance :derat_req2_epn_latch, TriRlmregP56
  port :vdd => [:derat_req2_epn_latch, :vd]
  port :gnd => [:derat_req2_epn_latch, :gd]
  port :clk => [:derat_req2_epn_latch, :clk]
  port :rst => [:derat_req2_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_epn_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_epn_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_epn_latch, :sg]
  port :derat_req2_epn_latch_delay_lclkr => [:derat_req2_epn_latch, :delay_lclkr]
  port :derat_req2_epn_latch_mpw1_b => [:derat_req2_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_epn_latch, :mpw2_b]
  port :derat_req2_epn_latch_scin => [:derat_req2_epn_latch, :scin]
  port :derat_req2_epn_d => [:derat_req2_epn_latch, :din]
  port [:derat_req2_epn_latch, :scout] => :derat_req2_epn_latch_scout
  port [:derat_req2_epn_latch, :dout] => :derat_req2_epn_latch_dout

  instance :derat_req2_state_latch, TriRlmregP14
  port :vdd => [:derat_req2_state_latch, :vd]
  port :gnd => [:derat_req2_state_latch, :gd]
  port :clk => [:derat_req2_state_latch, :clk]
  port :rst => [:derat_req2_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_state_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_state_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_state_latch, :sg]
  port :derat_req2_state_latch_delay_lclkr => [:derat_req2_state_latch, :delay_lclkr]
  port :derat_req2_state_latch_mpw1_b => [:derat_req2_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_state_latch, :mpw2_b]
  port :derat_req2_state_latch_scin => [:derat_req2_state_latch, :scin]
  port :derat_req2_state_d => [:derat_req2_state_latch, :din]
  port [:derat_req2_state_latch, :scout] => :derat_req2_state_latch_scout
  port [:derat_req2_state_latch, :dout] => :derat_req2_state_latch_dout

  instance :derat_req2_ttype_latch, TriRlmregP13
  port :vdd => [:derat_req2_ttype_latch, :vd]
  port :gnd => [:derat_req2_ttype_latch, :gd]
  port :clk => [:derat_req2_ttype_latch, :clk]
  port :rst => [:derat_req2_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_ttype_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_ttype_latch, :sg]
  port :derat_req2_ttype_latch_delay_lclkr => [:derat_req2_ttype_latch, :delay_lclkr]
  port :derat_req2_ttype_latch_mpw1_b => [:derat_req2_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_ttype_latch, :mpw2_b]
  port :derat_req2_ttype_latch_scin => [:derat_req2_ttype_latch, :scin]
  port :derat_req2_ttype_d => [:derat_req2_ttype_latch, :din]
  port [:derat_req2_ttype_latch, :scout] => :derat_req2_ttype_latch_scout
  port [:derat_req2_ttype_latch, :dout] => :derat_req2_ttype_q

  instance :derat_req2_pid_latch, TriRlmregP54
  port :vdd => [:derat_req2_pid_latch, :vd]
  port :gnd => [:derat_req2_pid_latch, :gd]
  port :clk => [:derat_req2_pid_latch, :clk]
  port :rst => [:derat_req2_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_pid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_pid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_pid_latch, :sg]
  port :derat_req2_pid_latch_delay_lclkr => [:derat_req2_pid_latch, :delay_lclkr]
  port :derat_req2_pid_latch_mpw1_b => [:derat_req2_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_pid_latch, :mpw2_b]
  port :derat_req2_pid_latch_scin => [:derat_req2_pid_latch, :scin]
  port :derat_req2_pid_d => [:derat_req2_pid_latch, :din]
  port [:derat_req2_pid_latch, :scout] => :derat_req2_pid_latch_scout
  port [:derat_req2_pid_latch, :dout] => :derat_req2_pid_latch_dout

  instance :derat_req2_lpid_latch, TriRlmregP16
  port :vdd => [:derat_req2_lpid_latch, :vd]
  port :gnd => [:derat_req2_lpid_latch, :gd]
  port :clk => [:derat_req2_lpid_latch, :clk]
  port :rst => [:derat_req2_lpid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_lpid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_lpid_latch, :sg]
  port :derat_req2_lpid_latch_delay_lclkr => [:derat_req2_lpid_latch, :delay_lclkr]
  port :derat_req2_lpid_latch_mpw1_b => [:derat_req2_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_lpid_latch, :mpw2_b]
  port :derat_req2_lpid_latch_scin => [:derat_req2_lpid_latch, :scin]
  port :derat_req2_lpid_d => [:derat_req2_lpid_latch, :din]
  port [:derat_req2_lpid_latch, :scout] => :derat_req2_lpid_latch_scout
  port [:derat_req2_lpid_latch, :dout] => :derat_req2_lpid_latch_dout

  instance :derat_req2_dup_latch, TriRlmregP13
  port :vdd => [:derat_req2_dup_latch, :vd]
  port :gnd => [:derat_req2_dup_latch, :gd]
  port :clk => [:derat_req2_dup_latch, :clk]
  port :rst => [:derat_req2_dup_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_dup_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_dup_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_dup_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_dup_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_dup_latch, :sg]
  port :derat_req2_dup_latch_delay_lclkr => [:derat_req2_dup_latch, :delay_lclkr]
  port :derat_req2_dup_latch_mpw1_b => [:derat_req2_dup_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_dup_latch, :mpw2_b]
  port :derat_req2_dup_latch_scin => [:derat_req2_dup_latch, :scin]
  port :derat_req2_dup_d => [:derat_req2_dup_latch, :din]
  port [:derat_req2_dup_latch, :scout] => :derat_req2_dup_latch_scout
  port [:derat_req2_dup_latch, :dout] => :derat_req2_dup_q

  instance :derat_req2_itag_latch, TriRlmregP31
  port :vdd => [:derat_req2_itag_latch, :vd]
  port :gnd => [:derat_req2_itag_latch, :gd]
  port :clk => [:derat_req2_itag_latch, :clk]
  port :rst => [:derat_req2_itag_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_itag_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_itag_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_itag_latch, :sg]
  port :derat_req2_itag_latch_delay_lclkr => [:derat_req2_itag_latch, :delay_lclkr]
  port :derat_req2_itag_latch_mpw1_b => [:derat_req2_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_itag_latch, :mpw2_b]
  port :derat_req2_itag_latch_scin => [:derat_req2_itag_latch, :scin]
  port :derat_req2_itag_d => [:derat_req2_itag_latch, :din]
  port [:derat_req2_itag_latch, :scout] => :derat_req2_itag_latch_scout
  port [:derat_req2_itag_latch, :dout] => :derat_req2_itag_q

  instance :derat_req2_emq_latch, TriRlmregP14
  port :vdd => [:derat_req2_emq_latch, :vd]
  port :gnd => [:derat_req2_emq_latch, :gd]
  port :clk => [:derat_req2_emq_latch, :clk]
  port :rst => [:derat_req2_emq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_emq_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_emq_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_emq_latch, :sg]
  port :derat_req2_emq_latch_delay_lclkr => [:derat_req2_emq_latch, :delay_lclkr]
  port :derat_req2_emq_latch_mpw1_b => [:derat_req2_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_emq_latch, :mpw2_b]
  port :derat_req2_emq_latch_scin => [:derat_req2_emq_latch, :scin]
  port :derat_req2_emq_d => [:derat_req2_emq_latch, :din]
  port [:derat_req2_emq_latch, :scout] => :derat_req2_emq_latch_scout
  port [:derat_req2_emq_latch, :dout] => :derat_req2_emq_q

  instance :derat_req2_nonspec_latch, TriRlmlatchP
  port :vdd => [:derat_req2_nonspec_latch, :vd]
  port :gnd => [:derat_req2_nonspec_latch, :gd]
  port :clk => [:derat_req2_nonspec_latch, :clk]
  port :rst => [:derat_req2_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req2_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req2_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req2_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req2_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:derat_req2_nonspec_latch, :sg]
  port :derat_req2_nonspec_latch_delay_lclkr => [:derat_req2_nonspec_latch, :delay_lclkr]
  port :derat_req2_nonspec_latch_mpw1_b => [:derat_req2_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req2_nonspec_latch, :mpw2_b]
  port :derat_req2_nonspec_latch_scin => [:derat_req2_nonspec_latch, :scin]
  port :derat_req2_nonspec_d => [:derat_req2_nonspec_latch, :din]
  port [:derat_req2_nonspec_latch, :scout] => :derat_req2_nonspec_latch_scout
  port [:derat_req2_nonspec_latch, :dout] => :derat_req2_nonspec_q

  instance :derat_req3_valid_latch, TriRlmlatchP
  port :vdd => [:derat_req3_valid_latch, :vd]
  port :gnd => [:derat_req3_valid_latch, :gd]
  port :clk => [:derat_req3_valid_latch, :clk]
  port :rst => [:derat_req3_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_valid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_valid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_valid_latch, :sg]
  port :derat_req3_valid_latch_delay_lclkr => [:derat_req3_valid_latch, :delay_lclkr]
  port :derat_req3_valid_latch_mpw1_b => [:derat_req3_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_valid_latch, :mpw2_b]
  port :derat_req3_valid_latch_scin => [:derat_req3_valid_latch, :scin]
  port :derat_req3_valid_d => [:derat_req3_valid_latch, :din]
  port [:derat_req3_valid_latch, :scout] => :derat_req3_valid_latch_scout
  port [:derat_req3_valid_latch, :dout] => :derat_req3_valid_q

  instance :derat_req3_thdid_latch, TriRlmregP14
  port :vdd => [:derat_req3_thdid_latch, :vd]
  port :gnd => [:derat_req3_thdid_latch, :gd]
  port :clk => [:derat_req3_thdid_latch, :clk]
  port :rst => [:derat_req3_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_thdid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_thdid_latch, :sg]
  port :derat_req3_thdid_latch_delay_lclkr => [:derat_req3_thdid_latch, :delay_lclkr]
  port :derat_req3_thdid_latch_mpw1_b => [:derat_req3_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_thdid_latch, :mpw2_b]
  port :derat_req3_thdid_latch_scin => [:derat_req3_thdid_latch, :scin]
  port :derat_req3_thdid_d => [:derat_req3_thdid_latch, :din]
  port [:derat_req3_thdid_latch, :scout] => :derat_req3_thdid_latch_scout
  port [:derat_req3_thdid_latch, :dout] => :derat_req3_thdid_latch_dout

  instance :derat_req3_epn_latch, TriRlmregP56
  port :vdd => [:derat_req3_epn_latch, :vd]
  port :gnd => [:derat_req3_epn_latch, :gd]
  port :clk => [:derat_req3_epn_latch, :clk]
  port :rst => [:derat_req3_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_epn_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_epn_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_epn_latch, :sg]
  port :derat_req3_epn_latch_delay_lclkr => [:derat_req3_epn_latch, :delay_lclkr]
  port :derat_req3_epn_latch_mpw1_b => [:derat_req3_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_epn_latch, :mpw2_b]
  port :derat_req3_epn_latch_scin => [:derat_req3_epn_latch, :scin]
  port :derat_req3_epn_d => [:derat_req3_epn_latch, :din]
  port [:derat_req3_epn_latch, :scout] => :derat_req3_epn_latch_scout
  port [:derat_req3_epn_latch, :dout] => :derat_req3_epn_latch_dout

  instance :derat_req3_state_latch, TriRlmregP14
  port :vdd => [:derat_req3_state_latch, :vd]
  port :gnd => [:derat_req3_state_latch, :gd]
  port :clk => [:derat_req3_state_latch, :clk]
  port :rst => [:derat_req3_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_state_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_state_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_state_latch, :sg]
  port :derat_req3_state_latch_delay_lclkr => [:derat_req3_state_latch, :delay_lclkr]
  port :derat_req3_state_latch_mpw1_b => [:derat_req3_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_state_latch, :mpw2_b]
  port :derat_req3_state_latch_scin => [:derat_req3_state_latch, :scin]
  port :derat_req3_state_d => [:derat_req3_state_latch, :din]
  port [:derat_req3_state_latch, :scout] => :derat_req3_state_latch_scout
  port [:derat_req3_state_latch, :dout] => :derat_req3_state_latch_dout

  instance :derat_req3_ttype_latch, TriRlmregP13
  port :vdd => [:derat_req3_ttype_latch, :vd]
  port :gnd => [:derat_req3_ttype_latch, :gd]
  port :clk => [:derat_req3_ttype_latch, :clk]
  port :rst => [:derat_req3_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_ttype_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_ttype_latch, :sg]
  port :derat_req3_ttype_latch_delay_lclkr => [:derat_req3_ttype_latch, :delay_lclkr]
  port :derat_req3_ttype_latch_mpw1_b => [:derat_req3_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_ttype_latch, :mpw2_b]
  port :derat_req3_ttype_latch_scin => [:derat_req3_ttype_latch, :scin]
  port :derat_req3_ttype_d => [:derat_req3_ttype_latch, :din]
  port [:derat_req3_ttype_latch, :scout] => :derat_req3_ttype_latch_scout
  port [:derat_req3_ttype_latch, :dout] => :derat_req3_ttype_q

  instance :derat_req3_pid_latch, TriRlmregP54
  port :vdd => [:derat_req3_pid_latch, :vd]
  port :gnd => [:derat_req3_pid_latch, :gd]
  port :clk => [:derat_req3_pid_latch, :clk]
  port :rst => [:derat_req3_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_pid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_pid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_pid_latch, :sg]
  port :derat_req3_pid_latch_delay_lclkr => [:derat_req3_pid_latch, :delay_lclkr]
  port :derat_req3_pid_latch_mpw1_b => [:derat_req3_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_pid_latch, :mpw2_b]
  port :derat_req3_pid_latch_scin => [:derat_req3_pid_latch, :scin]
  port :derat_req3_pid_d => [:derat_req3_pid_latch, :din]
  port [:derat_req3_pid_latch, :scout] => :derat_req3_pid_latch_scout
  port [:derat_req3_pid_latch, :dout] => :derat_req3_pid_latch_dout

  instance :derat_req3_lpid_latch, TriRlmregP16
  port :vdd => [:derat_req3_lpid_latch, :vd]
  port :gnd => [:derat_req3_lpid_latch, :gd]
  port :clk => [:derat_req3_lpid_latch, :clk]
  port :rst => [:derat_req3_lpid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_lpid_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_lpid_latch, :sg]
  port :derat_req3_lpid_latch_delay_lclkr => [:derat_req3_lpid_latch, :delay_lclkr]
  port :derat_req3_lpid_latch_mpw1_b => [:derat_req3_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_lpid_latch, :mpw2_b]
  port :derat_req3_lpid_latch_scin => [:derat_req3_lpid_latch, :scin]
  port :derat_req3_lpid_d => [:derat_req3_lpid_latch, :din]
  port [:derat_req3_lpid_latch, :scout] => :derat_req3_lpid_latch_scout
  port [:derat_req3_lpid_latch, :dout] => :derat_req3_lpid_latch_dout

  instance :derat_req3_dup_latch, TriRlmregP13
  port :vdd => [:derat_req3_dup_latch, :vd]
  port :gnd => [:derat_req3_dup_latch, :gd]
  port :clk => [:derat_req3_dup_latch, :clk]
  port :rst => [:derat_req3_dup_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_dup_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_dup_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_dup_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_dup_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_dup_latch, :sg]
  port :derat_req3_dup_latch_delay_lclkr => [:derat_req3_dup_latch, :delay_lclkr]
  port :derat_req3_dup_latch_mpw1_b => [:derat_req3_dup_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_dup_latch, :mpw2_b]
  port :derat_req3_dup_latch_scin => [:derat_req3_dup_latch, :scin]
  port :derat_req3_dup_d => [:derat_req3_dup_latch, :din]
  port [:derat_req3_dup_latch, :scout] => :derat_req3_dup_latch_scout
  port [:derat_req3_dup_latch, :dout] => :derat_req3_dup_q

  instance :derat_req3_itag_latch, TriRlmregP31
  port :vdd => [:derat_req3_itag_latch, :vd]
  port :gnd => [:derat_req3_itag_latch, :gd]
  port :clk => [:derat_req3_itag_latch, :clk]
  port :rst => [:derat_req3_itag_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_itag_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_itag_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_itag_latch, :sg]
  port :derat_req3_itag_latch_delay_lclkr => [:derat_req3_itag_latch, :delay_lclkr]
  port :derat_req3_itag_latch_mpw1_b => [:derat_req3_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_itag_latch, :mpw2_b]
  port :derat_req3_itag_latch_scin => [:derat_req3_itag_latch, :scin]
  port :derat_req3_itag_d => [:derat_req3_itag_latch, :din]
  port [:derat_req3_itag_latch, :scout] => :derat_req3_itag_latch_scout
  port [:derat_req3_itag_latch, :dout] => :derat_req3_itag_q

  instance :derat_req3_emq_latch, TriRlmregP14
  port :vdd => [:derat_req3_emq_latch, :vd]
  port :gnd => [:derat_req3_emq_latch, :gd]
  port :clk => [:derat_req3_emq_latch, :clk]
  port :rst => [:derat_req3_emq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_emq_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_emq_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_emq_latch, :sg]
  port :derat_req3_emq_latch_delay_lclkr => [:derat_req3_emq_latch, :delay_lclkr]
  port :derat_req3_emq_latch_mpw1_b => [:derat_req3_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_emq_latch, :mpw2_b]
  port :derat_req3_emq_latch_scin => [:derat_req3_emq_latch, :scin]
  port :derat_req3_emq_d => [:derat_req3_emq_latch, :din]
  port [:derat_req3_emq_latch, :scout] => :derat_req3_emq_latch_scout
  port [:derat_req3_emq_latch, :dout] => :derat_req3_emq_q

  instance :derat_req3_nonspec_latch, TriRlmlatchP
  port :vdd => [:derat_req3_nonspec_latch, :vd]
  port :gnd => [:derat_req3_nonspec_latch, :gd]
  port :clk => [:derat_req3_nonspec_latch, :clk]
  port :rst => [:derat_req3_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_req3_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:derat_req3_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_req3_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_req3_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:derat_req3_nonspec_latch, :sg]
  port :derat_req3_nonspec_latch_delay_lclkr => [:derat_req3_nonspec_latch, :delay_lclkr]
  port :derat_req3_nonspec_latch_mpw1_b => [:derat_req3_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_req3_nonspec_latch, :mpw2_b]
  port :derat_req3_nonspec_latch_scin => [:derat_req3_nonspec_latch, :scin]
  port :derat_req3_nonspec_d => [:derat_req3_nonspec_latch, :din]
  port [:derat_req3_nonspec_latch, :scout] => :derat_req3_nonspec_latch_scout
  port [:derat_req3_nonspec_latch, :dout] => :derat_req3_nonspec_q

  instance :derat_inptr_latch, TriRlmregP13
  port :vdd => [:derat_inptr_latch, :vd]
  port :gnd => [:derat_inptr_latch, :gd]
  port :clk => [:derat_inptr_latch, :clk]
  port :rst => [:derat_inptr_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_inptr_latch, :act]
  port :pc_func_slp_sl_force => [:derat_inptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_inptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_inptr_latch, :d_mode]
  port :pc_sg_0 => [:derat_inptr_latch, :sg]
  port :derat_inptr_latch_delay_lclkr => [:derat_inptr_latch, :delay_lclkr]
  port :derat_inptr_latch_mpw1_b => [:derat_inptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_inptr_latch, :mpw2_b]
  port :derat_inptr_latch_scin => [:derat_inptr_latch, :scin]
  port :derat_inptr_d => [:derat_inptr_latch, :din]
  port [:derat_inptr_latch, :scout] => :derat_inptr_latch_scout
  port [:derat_inptr_latch, :dout] => :derat_inptr_q

  instance :derat_outptr_latch, TriRlmregP13
  port :vdd => [:derat_outptr_latch, :vd]
  port :gnd => [:derat_outptr_latch, :gd]
  port :clk => [:derat_outptr_latch, :clk]
  port :rst => [:derat_outptr_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_outptr_latch, :act]
  port :pc_func_slp_sl_force => [:derat_outptr_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_outptr_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_outptr_latch, :d_mode]
  port :pc_sg_0 => [:derat_outptr_latch, :sg]
  port :derat_outptr_latch_delay_lclkr => [:derat_outptr_latch, :delay_lclkr]
  port :derat_outptr_latch_mpw1_b => [:derat_outptr_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_outptr_latch, :mpw2_b]
  port :derat_outptr_latch_scin => [:derat_outptr_latch, :scin]
  port :derat_outptr_d => [:derat_outptr_latch, :din]
  port [:derat_outptr_latch, :scout] => :derat_outptr_latch_scout
  port [:derat_outptr_latch, :dout] => :derat_outptr_q

  instance :tlb_seq_derat_req_latch, TriRlmlatchP
  port :vdd => [:tlb_seq_derat_req_latch, :vd]
  port :gnd => [:tlb_seq_derat_req_latch, :gd]
  port :clk => [:tlb_seq_derat_req_latch, :clk]
  port :rst => [:tlb_seq_derat_req_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:tlb_seq_derat_req_latch, :act]
  port :pc_func_slp_sl_force => [:tlb_seq_derat_req_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:tlb_seq_derat_req_latch, :thold_b]
  port :lcb_d_mode_dc => [:tlb_seq_derat_req_latch, :d_mode]
  port :pc_sg_0 => [:tlb_seq_derat_req_latch, :sg]
  port :tlb_seq_derat_req_latch_delay_lclkr => [:tlb_seq_derat_req_latch, :delay_lclkr]
  port :tlb_seq_derat_req_latch_mpw1_b => [:tlb_seq_derat_req_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:tlb_seq_derat_req_latch, :mpw2_b]
  port :tlb_seq_derat_req_latch_scin => [:tlb_seq_derat_req_latch, :scin]
  port :tlb_seq_derat_req_d => [:tlb_seq_derat_req_latch, :din]
  port [:tlb_seq_derat_req_latch, :scout] => :tlb_seq_derat_req_latch_scout
  port [:tlb_seq_derat_req_latch, :dout] => :tlb_seq_derat_req_q

  instance :derat_ex4_valid_latch, TriRlmlatchP
  port :vdd => [:derat_ex4_valid_latch, :vd]
  port :gnd => [:derat_ex4_valid_latch, :gd]
  port :clk => [:derat_ex4_valid_latch, :clk]
  port :rst => [:derat_ex4_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_valid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_valid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_valid_latch, :sg]
  port :derat_ex4_valid_latch_delay_lclkr => [:derat_ex4_valid_latch, :delay_lclkr]
  port :derat_ex4_valid_latch_mpw1_b => [:derat_ex4_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_valid_latch, :mpw2_b]
  port :derat_ex4_valid_latch_scin => [:derat_ex4_valid_latch, :scin]
  port :derat_ex4_valid_d => [:derat_ex4_valid_latch, :din]
  port [:derat_ex4_valid_latch, :scout] => :derat_ex4_valid_latch_scout
  port [:derat_ex4_valid_latch, :dout] => :derat_ex4_valid_q

  instance :derat_ex4_thdid_latch, TriRlmregP14
  port :vdd => [:derat_ex4_thdid_latch, :vd]
  port :gnd => [:derat_ex4_thdid_latch, :gd]
  port :clk => [:derat_ex4_thdid_latch, :clk]
  port :rst => [:derat_ex4_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_thdid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_thdid_latch, :sg]
  port :derat_ex4_thdid_latch_delay_lclkr => [:derat_ex4_thdid_latch, :delay_lclkr]
  port :derat_ex4_thdid_latch_mpw1_b => [:derat_ex4_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_thdid_latch, :mpw2_b]
  port :derat_ex4_thdid_latch_scin => [:derat_ex4_thdid_latch, :scin]
  port :derat_ex4_thdid_d => [:derat_ex4_thdid_latch, :din]
  port [:derat_ex4_thdid_latch, :scout] => :derat_ex4_thdid_latch_scout
  port [:derat_ex4_thdid_latch, :dout] => :derat_ex4_thdid_latch_dout

  instance :derat_ex4_epn_latch, TriRlmregP56
  port :vdd => [:derat_ex4_epn_latch, :vd]
  port :gnd => [:derat_ex4_epn_latch, :gd]
  port :clk => [:derat_ex4_epn_latch, :clk]
  port :rst => [:derat_ex4_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_epn_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_epn_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_epn_latch, :sg]
  port :derat_ex4_epn_latch_delay_lclkr => [:derat_ex4_epn_latch, :delay_lclkr]
  port :derat_ex4_epn_latch_mpw1_b => [:derat_ex4_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_epn_latch, :mpw2_b]
  port :derat_ex4_epn_latch_scin => [:derat_ex4_epn_latch, :scin]
  port :derat_ex4_epn_d => [:derat_ex4_epn_latch, :din]
  port [:derat_ex4_epn_latch, :scout] => :derat_ex4_epn_latch_scout
  port [:derat_ex4_epn_latch, :dout] => :derat_ex4_epn_latch_dout

  instance :derat_ex4_state_latch, TriRlmregP14
  port :vdd => [:derat_ex4_state_latch, :vd]
  port :gnd => [:derat_ex4_state_latch, :gd]
  port :clk => [:derat_ex4_state_latch, :clk]
  port :rst => [:derat_ex4_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_state_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_state_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_state_latch, :sg]
  port :derat_ex4_state_latch_delay_lclkr => [:derat_ex4_state_latch, :delay_lclkr]
  port :derat_ex4_state_latch_mpw1_b => [:derat_ex4_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_state_latch, :mpw2_b]
  port :derat_ex4_state_latch_scin => [:derat_ex4_state_latch, :scin]
  port :derat_ex4_state_d => [:derat_ex4_state_latch, :din]
  port [:derat_ex4_state_latch, :scout] => :derat_ex4_state_latch_scout
  port [:derat_ex4_state_latch, :dout] => :derat_ex4_state_latch_dout

  instance :derat_ex4_ttype_latch, TriRlmregP13
  port :vdd => [:derat_ex4_ttype_latch, :vd]
  port :gnd => [:derat_ex4_ttype_latch, :gd]
  port :clk => [:derat_ex4_ttype_latch, :clk]
  port :rst => [:derat_ex4_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_ttype_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_ttype_latch, :sg]
  port :derat_ex4_ttype_latch_delay_lclkr => [:derat_ex4_ttype_latch, :delay_lclkr]
  port :derat_ex4_ttype_latch_mpw1_b => [:derat_ex4_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_ttype_latch, :mpw2_b]
  port :derat_ex4_ttype_latch_scin => [:derat_ex4_ttype_latch, :scin]
  port :derat_ex4_ttype_d => [:derat_ex4_ttype_latch, :din]
  port [:derat_ex4_ttype_latch, :scout] => :derat_ex4_ttype_latch_scout
  port [:derat_ex4_ttype_latch, :dout] => :derat_ex4_ttype_q

  instance :derat_ex4_pid_latch, TriRlmregP54
  port :vdd => [:derat_ex4_pid_latch, :vd]
  port :gnd => [:derat_ex4_pid_latch, :gd]
  port :clk => [:derat_ex4_pid_latch, :clk]
  port :rst => [:derat_ex4_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_pid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_pid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_pid_latch, :sg]
  port :derat_ex4_pid_latch_delay_lclkr => [:derat_ex4_pid_latch, :delay_lclkr]
  port :derat_ex4_pid_latch_mpw1_b => [:derat_ex4_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_pid_latch, :mpw2_b]
  port :derat_ex4_pid_latch_scin => [:derat_ex4_pid_latch, :scin]
  port :derat_ex4_pid_d => [:derat_ex4_pid_latch, :din]
  port [:derat_ex4_pid_latch, :scout] => :derat_ex4_pid_latch_scout
  port [:derat_ex4_pid_latch, :dout] => :derat_ex4_pid_latch_dout

  instance :derat_ex4_lpid_latch, TriRlmregP16
  port :vdd => [:derat_ex4_lpid_latch, :vd]
  port :gnd => [:derat_ex4_lpid_latch, :gd]
  port :clk => [:derat_ex4_lpid_latch, :clk]
  port :rst => [:derat_ex4_lpid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_lpid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_lpid_latch, :sg]
  port :derat_ex4_lpid_latch_delay_lclkr => [:derat_ex4_lpid_latch, :delay_lclkr]
  port :derat_ex4_lpid_latch_mpw1_b => [:derat_ex4_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_lpid_latch, :mpw2_b]
  port :derat_ex4_lpid_latch_scin => [:derat_ex4_lpid_latch, :scin]
  port :derat_ex4_lpid_d => [:derat_ex4_lpid_latch, :din]
  port [:derat_ex4_lpid_latch, :scout] => :derat_ex4_lpid_latch_scout
  port [:derat_ex4_lpid_latch, :dout] => :derat_ex4_lpid_latch_dout

  instance :derat_ex4_itag_latch, TriRlmregP31
  port :vdd => [:derat_ex4_itag_latch, :vd]
  port :gnd => [:derat_ex4_itag_latch, :gd]
  port :clk => [:derat_ex4_itag_latch, :clk]
  port :rst => [:derat_ex4_itag_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_itag_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_itag_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_itag_latch, :sg]
  port :derat_ex4_itag_latch_delay_lclkr => [:derat_ex4_itag_latch, :delay_lclkr]
  port :derat_ex4_itag_latch_mpw1_b => [:derat_ex4_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_itag_latch, :mpw2_b]
  port :derat_ex4_itag_latch_scin => [:derat_ex4_itag_latch, :scin]
  port :derat_ex4_itag_d => [:derat_ex4_itag_latch, :din]
  port [:derat_ex4_itag_latch, :scout] => :derat_ex4_itag_latch_scout
  port [:derat_ex4_itag_latch, :dout] => :derat_ex4_itag_q

  instance :derat_ex4_emq_latch, TriRlmregP14
  port :vdd => [:derat_ex4_emq_latch, :vd]
  port :gnd => [:derat_ex4_emq_latch, :gd]
  port :clk => [:derat_ex4_emq_latch, :clk]
  port :rst => [:derat_ex4_emq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_emq_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_emq_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_emq_latch, :sg]
  port :derat_ex4_emq_latch_delay_lclkr => [:derat_ex4_emq_latch, :delay_lclkr]
  port :derat_ex4_emq_latch_mpw1_b => [:derat_ex4_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_emq_latch, :mpw2_b]
  port :derat_ex4_emq_latch_scin => [:derat_ex4_emq_latch, :scin]
  port :derat_ex4_emq_d => [:derat_ex4_emq_latch, :din]
  port [:derat_ex4_emq_latch, :scout] => :derat_ex4_emq_latch_scout
  port [:derat_ex4_emq_latch, :dout] => :derat_ex4_emq_q

  instance :derat_ex4_nonspec_latch, TriRlmlatchP
  port :vdd => [:derat_ex4_nonspec_latch, :vd]
  port :gnd => [:derat_ex4_nonspec_latch, :gd]
  port :clk => [:derat_ex4_nonspec_latch, :clk]
  port :rst => [:derat_ex4_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex4_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex4_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex4_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex4_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex4_nonspec_latch, :sg]
  port :derat_ex4_nonspec_latch_delay_lclkr => [:derat_ex4_nonspec_latch, :delay_lclkr]
  port :derat_ex4_nonspec_latch_mpw1_b => [:derat_ex4_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex4_nonspec_latch, :mpw2_b]
  port :derat_ex4_nonspec_latch_scin => [:derat_ex4_nonspec_latch, :scin]
  port :derat_ex4_nonspec_d => [:derat_ex4_nonspec_latch, :din]
  port [:derat_ex4_nonspec_latch, :scout] => :derat_ex4_nonspec_latch_scout
  port [:derat_ex4_nonspec_latch, :dout] => :derat_ex4_nonspec_q

  instance :derat_ex5_valid_latch, TriRlmlatchP
  port :vdd => [:derat_ex5_valid_latch, :vd]
  port :gnd => [:derat_ex5_valid_latch, :gd]
  port :clk => [:derat_ex5_valid_latch, :clk]
  port :rst => [:derat_ex5_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_valid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_valid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_valid_latch, :sg]
  port :derat_ex5_valid_latch_delay_lclkr => [:derat_ex5_valid_latch, :delay_lclkr]
  port :derat_ex5_valid_latch_mpw1_b => [:derat_ex5_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_valid_latch, :mpw2_b]
  port :derat_ex5_valid_latch_scin => [:derat_ex5_valid_latch, :scin]
  port :derat_ex5_valid_d => [:derat_ex5_valid_latch, :din]
  port [:derat_ex5_valid_latch, :scout] => :derat_ex5_valid_latch_scout
  port [:derat_ex5_valid_latch, :dout] => :derat_ex5_valid_q

  instance :derat_ex5_thdid_latch, TriRlmregP14
  port :vdd => [:derat_ex5_thdid_latch, :vd]
  port :gnd => [:derat_ex5_thdid_latch, :gd]
  port :clk => [:derat_ex5_thdid_latch, :clk]
  port :rst => [:derat_ex5_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_thdid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_thdid_latch, :sg]
  port :derat_ex5_thdid_latch_delay_lclkr => [:derat_ex5_thdid_latch, :delay_lclkr]
  port :derat_ex5_thdid_latch_mpw1_b => [:derat_ex5_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_thdid_latch, :mpw2_b]
  port :derat_ex5_thdid_latch_scin => [:derat_ex5_thdid_latch, :scin]
  port :derat_ex5_thdid_d => [:derat_ex5_thdid_latch, :din]
  port [:derat_ex5_thdid_latch, :scout] => :derat_ex5_thdid_latch_scout
  port [:derat_ex5_thdid_latch, :dout] => :derat_ex5_thdid_latch_dout

  instance :derat_ex5_epn_latch, TriRlmregP56
  port :vdd => [:derat_ex5_epn_latch, :vd]
  port :gnd => [:derat_ex5_epn_latch, :gd]
  port :clk => [:derat_ex5_epn_latch, :clk]
  port :rst => [:derat_ex5_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_epn_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_epn_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_epn_latch, :sg]
  port :derat_ex5_epn_latch_delay_lclkr => [:derat_ex5_epn_latch, :delay_lclkr]
  port :derat_ex5_epn_latch_mpw1_b => [:derat_ex5_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_epn_latch, :mpw2_b]
  port :derat_ex5_epn_latch_scin => [:derat_ex5_epn_latch, :scin]
  port :derat_ex5_epn_d => [:derat_ex5_epn_latch, :din]
  port [:derat_ex5_epn_latch, :scout] => :derat_ex5_epn_latch_scout
  port [:derat_ex5_epn_latch, :dout] => :derat_ex5_epn_latch_dout

  instance :derat_ex5_state_latch, TriRlmregP14
  port :vdd => [:derat_ex5_state_latch, :vd]
  port :gnd => [:derat_ex5_state_latch, :gd]
  port :clk => [:derat_ex5_state_latch, :clk]
  port :rst => [:derat_ex5_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_state_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_state_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_state_latch, :sg]
  port :derat_ex5_state_latch_delay_lclkr => [:derat_ex5_state_latch, :delay_lclkr]
  port :derat_ex5_state_latch_mpw1_b => [:derat_ex5_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_state_latch, :mpw2_b]
  port :derat_ex5_state_latch_scin => [:derat_ex5_state_latch, :scin]
  port :derat_ex5_state_d => [:derat_ex5_state_latch, :din]
  port [:derat_ex5_state_latch, :scout] => :derat_ex5_state_latch_scout
  port [:derat_ex5_state_latch, :dout] => :derat_ex5_state_latch_dout

  instance :derat_ex5_ttype_latch, TriRlmregP13
  port :vdd => [:derat_ex5_ttype_latch, :vd]
  port :gnd => [:derat_ex5_ttype_latch, :gd]
  port :clk => [:derat_ex5_ttype_latch, :clk]
  port :rst => [:derat_ex5_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_ttype_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_ttype_latch, :sg]
  port :derat_ex5_ttype_latch_delay_lclkr => [:derat_ex5_ttype_latch, :delay_lclkr]
  port :derat_ex5_ttype_latch_mpw1_b => [:derat_ex5_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_ttype_latch, :mpw2_b]
  port :derat_ex5_ttype_latch_scin => [:derat_ex5_ttype_latch, :scin]
  port :derat_ex5_ttype_d => [:derat_ex5_ttype_latch, :din]
  port [:derat_ex5_ttype_latch, :scout] => :derat_ex5_ttype_latch_scout
  port [:derat_ex5_ttype_latch, :dout] => :derat_ex5_ttype_q

  instance :derat_ex5_pid_latch, TriRlmregP54
  port :vdd => [:derat_ex5_pid_latch, :vd]
  port :gnd => [:derat_ex5_pid_latch, :gd]
  port :clk => [:derat_ex5_pid_latch, :clk]
  port :rst => [:derat_ex5_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_pid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_pid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_pid_latch, :sg]
  port :derat_ex5_pid_latch_delay_lclkr => [:derat_ex5_pid_latch, :delay_lclkr]
  port :derat_ex5_pid_latch_mpw1_b => [:derat_ex5_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_pid_latch, :mpw2_b]
  port :derat_ex5_pid_latch_scin => [:derat_ex5_pid_latch, :scin]
  port :derat_ex5_pid_d => [:derat_ex5_pid_latch, :din]
  port [:derat_ex5_pid_latch, :scout] => :derat_ex5_pid_latch_scout
  port [:derat_ex5_pid_latch, :dout] => :derat_ex5_pid_latch_dout

  instance :derat_ex5_lpid_latch, TriRlmregP16
  port :vdd => [:derat_ex5_lpid_latch, :vd]
  port :gnd => [:derat_ex5_lpid_latch, :gd]
  port :clk => [:derat_ex5_lpid_latch, :clk]
  port :rst => [:derat_ex5_lpid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_lpid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_lpid_latch, :sg]
  port :derat_ex5_lpid_latch_delay_lclkr => [:derat_ex5_lpid_latch, :delay_lclkr]
  port :derat_ex5_lpid_latch_mpw1_b => [:derat_ex5_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_lpid_latch, :mpw2_b]
  port :derat_ex5_lpid_latch_scin => [:derat_ex5_lpid_latch, :scin]
  port :derat_ex5_lpid_d => [:derat_ex5_lpid_latch, :din]
  port [:derat_ex5_lpid_latch, :scout] => :derat_ex5_lpid_latch_scout
  port [:derat_ex5_lpid_latch, :dout] => :derat_ex5_lpid_latch_dout

  instance :derat_ex5_itag_latch, TriRlmregP31
  port :vdd => [:derat_ex5_itag_latch, :vd]
  port :gnd => [:derat_ex5_itag_latch, :gd]
  port :clk => [:derat_ex5_itag_latch, :clk]
  port :rst => [:derat_ex5_itag_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_itag_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_itag_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_itag_latch, :sg]
  port :derat_ex5_itag_latch_delay_lclkr => [:derat_ex5_itag_latch, :delay_lclkr]
  port :derat_ex5_itag_latch_mpw1_b => [:derat_ex5_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_itag_latch, :mpw2_b]
  port :derat_ex5_itag_latch_scin => [:derat_ex5_itag_latch, :scin]
  port :derat_ex5_itag_d => [:derat_ex5_itag_latch, :din]
  port [:derat_ex5_itag_latch, :scout] => :derat_ex5_itag_latch_scout
  port [:derat_ex5_itag_latch, :dout] => :derat_ex5_itag_q

  instance :derat_ex5_emq_latch, TriRlmregP14
  port :vdd => [:derat_ex5_emq_latch, :vd]
  port :gnd => [:derat_ex5_emq_latch, :gd]
  port :clk => [:derat_ex5_emq_latch, :clk]
  port :rst => [:derat_ex5_emq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_emq_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_emq_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_emq_latch, :sg]
  port :derat_ex5_emq_latch_delay_lclkr => [:derat_ex5_emq_latch, :delay_lclkr]
  port :derat_ex5_emq_latch_mpw1_b => [:derat_ex5_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_emq_latch, :mpw2_b]
  port :derat_ex5_emq_latch_scin => [:derat_ex5_emq_latch, :scin]
  port :derat_ex5_emq_d => [:derat_ex5_emq_latch, :din]
  port [:derat_ex5_emq_latch, :scout] => :derat_ex5_emq_latch_scout
  port [:derat_ex5_emq_latch, :dout] => :derat_ex5_emq_q

  instance :derat_ex5_nonspec_latch, TriRlmlatchP
  port :vdd => [:derat_ex5_nonspec_latch, :vd]
  port :gnd => [:derat_ex5_nonspec_latch, :gd]
  port :clk => [:derat_ex5_nonspec_latch, :clk]
  port :rst => [:derat_ex5_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex5_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex5_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex5_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex5_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex5_nonspec_latch, :sg]
  port :derat_ex5_nonspec_latch_delay_lclkr => [:derat_ex5_nonspec_latch, :delay_lclkr]
  port :derat_ex5_nonspec_latch_mpw1_b => [:derat_ex5_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex5_nonspec_latch, :mpw2_b]
  port :derat_ex5_nonspec_latch_scin => [:derat_ex5_nonspec_latch, :scin]
  port :derat_ex5_nonspec_d => [:derat_ex5_nonspec_latch, :din]
  port [:derat_ex5_nonspec_latch, :scout] => :derat_ex5_nonspec_latch_scout
  port [:derat_ex5_nonspec_latch, :dout] => :derat_ex5_nonspec_q

  instance :derat_ex6_valid_latch, TriRlmlatchP
  port :vdd => [:derat_ex6_valid_latch, :vd]
  port :gnd => [:derat_ex6_valid_latch, :gd]
  port :clk => [:derat_ex6_valid_latch, :clk]
  port :rst => [:derat_ex6_valid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_valid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_valid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_valid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_valid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_valid_latch, :sg]
  port :derat_ex6_valid_latch_delay_lclkr => [:derat_ex6_valid_latch, :delay_lclkr]
  port :derat_ex6_valid_latch_mpw1_b => [:derat_ex6_valid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_valid_latch, :mpw2_b]
  port :derat_ex6_valid_latch_scin => [:derat_ex6_valid_latch, :scin]
  port :derat_ex6_valid_d => [:derat_ex6_valid_latch, :din]
  port [:derat_ex6_valid_latch, :scout] => :derat_ex6_valid_latch_scout
  port [:derat_ex6_valid_latch, :dout] => :derat_ex6_valid_q

  instance :derat_ex6_thdid_latch, TriRlmregP14
  port :vdd => [:derat_ex6_thdid_latch, :vd]
  port :gnd => [:derat_ex6_thdid_latch, :gd]
  port :clk => [:derat_ex6_thdid_latch, :clk]
  port :rst => [:derat_ex6_thdid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_thdid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_thdid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_thdid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_thdid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_thdid_latch, :sg]
  port :derat_ex6_thdid_latch_delay_lclkr => [:derat_ex6_thdid_latch, :delay_lclkr]
  port :derat_ex6_thdid_latch_mpw1_b => [:derat_ex6_thdid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_thdid_latch, :mpw2_b]
  port :derat_ex6_thdid_latch_scin => [:derat_ex6_thdid_latch, :scin]
  port :derat_ex6_thdid_d => [:derat_ex6_thdid_latch, :din]
  port [:derat_ex6_thdid_latch, :scout] => :derat_ex6_thdid_latch_scout
  port [:derat_ex6_thdid_latch, :dout] => :derat_ex6_thdid_latch_dout

  instance :derat_ex6_epn_latch, TriRlmregP56
  port :vdd => [:derat_ex6_epn_latch, :vd]
  port :gnd => [:derat_ex6_epn_latch, :gd]
  port :clk => [:derat_ex6_epn_latch, :clk]
  port :rst => [:derat_ex6_epn_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_epn_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_epn_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_epn_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_epn_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_epn_latch, :sg]
  port :derat_ex6_epn_latch_delay_lclkr => [:derat_ex6_epn_latch, :delay_lclkr]
  port :derat_ex6_epn_latch_mpw1_b => [:derat_ex6_epn_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_epn_latch, :mpw2_b]
  port :derat_ex6_epn_latch_scin => [:derat_ex6_epn_latch, :scin]
  port :derat_ex6_epn_d => [:derat_ex6_epn_latch, :din]
  port [:derat_ex6_epn_latch, :scout] => :derat_ex6_epn_latch_scout
  port [:derat_ex6_epn_latch, :dout] => :derat_ex6_epn_latch_dout

  instance :derat_ex6_state_latch, TriRlmregP14
  port :vdd => [:derat_ex6_state_latch, :vd]
  port :gnd => [:derat_ex6_state_latch, :gd]
  port :clk => [:derat_ex6_state_latch, :clk]
  port :rst => [:derat_ex6_state_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_state_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_state_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_state_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_state_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_state_latch, :sg]
  port :derat_ex6_state_latch_delay_lclkr => [:derat_ex6_state_latch, :delay_lclkr]
  port :derat_ex6_state_latch_mpw1_b => [:derat_ex6_state_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_state_latch, :mpw2_b]
  port :derat_ex6_state_latch_scin => [:derat_ex6_state_latch, :scin]
  port :derat_ex6_state_d => [:derat_ex6_state_latch, :din]
  port [:derat_ex6_state_latch, :scout] => :derat_ex6_state_latch_scout
  port [:derat_ex6_state_latch, :dout] => :derat_ex6_state_latch_dout

  instance :derat_ex6_ttype_latch, TriRlmregP13
  port :vdd => [:derat_ex6_ttype_latch, :vd]
  port :gnd => [:derat_ex6_ttype_latch, :gd]
  port :clk => [:derat_ex6_ttype_latch, :clk]
  port :rst => [:derat_ex6_ttype_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_ttype_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_ttype_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_ttype_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_ttype_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_ttype_latch, :sg]
  port :derat_ex6_ttype_latch_delay_lclkr => [:derat_ex6_ttype_latch, :delay_lclkr]
  port :derat_ex6_ttype_latch_mpw1_b => [:derat_ex6_ttype_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_ttype_latch, :mpw2_b]
  port :derat_ex6_ttype_latch_scin => [:derat_ex6_ttype_latch, :scin]
  port :derat_ex6_ttype_d => [:derat_ex6_ttype_latch, :din]
  port [:derat_ex6_ttype_latch, :scout] => :derat_ex6_ttype_latch_scout
  port [:derat_ex6_ttype_latch, :dout] => :derat_ex6_ttype_q

  instance :derat_ex6_pid_latch, TriRlmregP54
  port :vdd => [:derat_ex6_pid_latch, :vd]
  port :gnd => [:derat_ex6_pid_latch, :gd]
  port :clk => [:derat_ex6_pid_latch, :clk]
  port :rst => [:derat_ex6_pid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_pid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_pid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_pid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_pid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_pid_latch, :sg]
  port :derat_ex6_pid_latch_delay_lclkr => [:derat_ex6_pid_latch, :delay_lclkr]
  port :derat_ex6_pid_latch_mpw1_b => [:derat_ex6_pid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_pid_latch, :mpw2_b]
  port :derat_ex6_pid_latch_scin => [:derat_ex6_pid_latch, :scin]
  port :derat_ex6_pid_d => [:derat_ex6_pid_latch, :din]
  port [:derat_ex6_pid_latch, :scout] => :derat_ex6_pid_latch_scout
  port [:derat_ex6_pid_latch, :dout] => :derat_ex6_pid_latch_dout

  instance :derat_ex6_lpid_latch, TriRlmregP16
  port :vdd => [:derat_ex6_lpid_latch, :vd]
  port :gnd => [:derat_ex6_lpid_latch, :gd]
  port :clk => [:derat_ex6_lpid_latch, :clk]
  port :rst => [:derat_ex6_lpid_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_lpid_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_lpid_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_lpid_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_lpid_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_lpid_latch, :sg]
  port :derat_ex6_lpid_latch_delay_lclkr => [:derat_ex6_lpid_latch, :delay_lclkr]
  port :derat_ex6_lpid_latch_mpw1_b => [:derat_ex6_lpid_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_lpid_latch, :mpw2_b]
  port :derat_ex6_lpid_latch_scin => [:derat_ex6_lpid_latch, :scin]
  port :derat_ex6_lpid_d => [:derat_ex6_lpid_latch, :din]
  port [:derat_ex6_lpid_latch, :scout] => :derat_ex6_lpid_latch_scout
  port [:derat_ex6_lpid_latch, :dout] => :derat_ex6_lpid_latch_dout

  instance :derat_ex6_itag_latch, TriRlmregP31
  port :vdd => [:derat_ex6_itag_latch, :vd]
  port :gnd => [:derat_ex6_itag_latch, :gd]
  port :clk => [:derat_ex6_itag_latch, :clk]
  port :rst => [:derat_ex6_itag_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_itag_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_itag_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_itag_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_itag_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_itag_latch, :sg]
  port :derat_ex6_itag_latch_delay_lclkr => [:derat_ex6_itag_latch, :delay_lclkr]
  port :derat_ex6_itag_latch_mpw1_b => [:derat_ex6_itag_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_itag_latch, :mpw2_b]
  port :derat_ex6_itag_latch_scin => [:derat_ex6_itag_latch, :scin]
  port :derat_ex6_itag_d => [:derat_ex6_itag_latch, :din]
  port [:derat_ex6_itag_latch, :scout] => :derat_ex6_itag_latch_scout
  port [:derat_ex6_itag_latch, :dout] => :derat_ex6_itag_q

  instance :derat_ex6_emq_latch, TriRlmregP14
  port :vdd => [:derat_ex6_emq_latch, :vd]
  port :gnd => [:derat_ex6_emq_latch, :gd]
  port :clk => [:derat_ex6_emq_latch, :clk]
  port :rst => [:derat_ex6_emq_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_emq_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_emq_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_emq_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_emq_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_emq_latch, :sg]
  port :derat_ex6_emq_latch_delay_lclkr => [:derat_ex6_emq_latch, :delay_lclkr]
  port :derat_ex6_emq_latch_mpw1_b => [:derat_ex6_emq_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_emq_latch, :mpw2_b]
  port :derat_ex6_emq_latch_scin => [:derat_ex6_emq_latch, :scin]
  port :derat_ex6_emq_d => [:derat_ex6_emq_latch, :din]
  port [:derat_ex6_emq_latch, :scout] => :derat_ex6_emq_latch_scout
  port [:derat_ex6_emq_latch, :dout] => :derat_ex6_emq_q

  instance :derat_ex6_nonspec_latch, TriRlmlatchP
  port :vdd => [:derat_ex6_nonspec_latch, :vd]
  port :gnd => [:derat_ex6_nonspec_latch, :gd]
  port :clk => [:derat_ex6_nonspec_latch, :clk]
  port :rst => [:derat_ex6_nonspec_latch, :rst]
  port :xu_mm_ccr2_notlb_b => [:derat_ex6_nonspec_latch, :act]
  port :pc_func_slp_sl_force => [:derat_ex6_nonspec_latch, :force_t]
  port :pc_func_slp_sl_thold_0_b => [:derat_ex6_nonspec_latch, :thold_b]
  port :lcb_d_mode_dc => [:derat_ex6_nonspec_latch, :d_mode]
  port :pc_sg_0 => [:derat_ex6_nonspec_latch, :sg]
  port :derat_ex6_nonspec_latch_delay_lclkr => [:derat_ex6_nonspec_latch, :delay_lclkr]
  port :derat_ex6_nonspec_latch_mpw1_b => [:derat_ex6_nonspec_latch, :mpw1_b]
  port :lcb_mpw2_dc_b => [:derat_ex6_nonspec_latch, :mpw2_b]
  port :derat_ex6_nonspec_latch_scin => [:derat_ex6_nonspec_latch, :scin]
  port :derat_ex6_nonspec_d => [:derat_ex6_nonspec_latch, :din]
  port [:derat_ex6_nonspec_latch, :scout] => :derat_ex6_nonspec_latch_scout
  port [:derat_ex6_nonspec_latch, :dout] => :derat_ex6_nonspec_q

  instance :spare_latch, TriRlmregP26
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
    _tlb_req_quiesce_b_1 = ((ierat_req0_valid_q.replicate(4) & ierat_req0_thdid_q) | (ierat_req1_valid_q.replicate(4) & ierat_req1_thdid_q))
    _tlb_req_quiesce_b_2 = ((_tlb_req_quiesce_b_1 | (ierat_req2_valid_q.replicate(4) & ierat_req2_thdid_q)) | (ierat_req3_valid_q.replicate(4) & ierat_req3_thdid_q))
    _tlb_req_quiesce_b_3 = ((_tlb_req_quiesce_b_2 | (derat_req0_valid_q.replicate(4) & derat_req0_thdid_q)) | (derat_req1_valid_q.replicate(4) & derat_req1_thdid_q))
    _tlb_req_quiesce_b_4 = ((_tlb_req_quiesce_b_3 | (derat_req2_valid_q.replicate(4) & derat_req2_thdid_q)) | (derat_req3_valid_q.replicate(4) & derat_req3_thdid_q))
    _tlb_req_quiesce_b_5 = ((_tlb_req_quiesce_b_4 | (derat_ex4_valid_q.replicate(4) & derat_ex4_thdid_q)) | (derat_ex5_valid_q.replicate(4) & derat_ex5_thdid_q))
    _tlb_req_quiesce_b_6 = ((_tlb_req_quiesce_b_5 | (derat_ex6_valid_q.replicate(4) & derat_ex6_thdid_q)) | (ierat_iu3_valid_q.replicate(4) & ierat_iu3_thdid_q))
    tlb_req_quiesce_b <= ((_tlb_req_quiesce_b_6 | (ierat_iu4_valid_q.replicate(4) & ierat_iu4_thdid_q)) | (ierat_iu5_valid_q.replicate(4) & ierat_iu5_thdid_q))
    tlb_req_quiesce <= (~tlb_req_quiesce_b)
    xu_mm_ierat_flush_d <= xu_mm_ierat_flush
    xu_mm_ierat_miss_d <= xu_mm_ierat_miss
    ierat_iu3_flush_d <= iu_mm_ierat_flush
    ierat_iu3_valid_d <= iu_mm_ierat_req
    _ierat_iu4_valid_d_7 = (reduce_or(((ierat_iu3_thdid_q & (~ierat_iu3_flush_q)) & (~xu_mm_ierat_flush_q))) == lit(1, width: 1))
    ierat_iu4_valid_d <= ((ierat_iu3_valid_q == lit(1, width: 1)) & _ierat_iu4_valid_d_7)
    _ierat_iu5_valid_d_8 = (reduce_or(((ierat_iu4_thdid_q & (~ierat_iu3_flush_q)) & (~xu_mm_ierat_flush_q))) == lit(1, width: 1))
    ierat_iu5_valid_d <= ((ierat_iu4_valid_q == lit(1, width: 1)) & _ierat_iu5_valid_d_8)
    ierat_iu3_thdid_d <= iu_mm_ierat_thdid
    ierat_iu3_state_d <= iu_mm_ierat_state
    ierat_iu3_pid_d <= iu_mm_ierat_tid
    ierat_iu3_epn_d <= iu_mm_ierat_epn
    ierat_iu4_thdid_d <= ierat_iu3_thdid_q
    ierat_iu4_epn_d <= ierat_iu3_epn_q
    ierat_iu4_state_d <= ierat_iu3_state_q
    ierat_iu4_pid_d <= ierat_iu3_pid_q
    ierat_iu5_thdid_d <= ierat_iu4_thdid_q
    ierat_iu5_epn_d <= ierat_iu4_epn_q
    ierat_iu5_state_d <= ierat_iu4_state_q
    ierat_iu5_pid_d <= ierat_iu4_pid_q
    ierat_iu3_nonspec_d <= iu_mm_ierat_req_nonspec
    ierat_iu4_nonspec_d <= ierat_iu3_nonspec_q
    ierat_iu5_nonspec_d <= ierat_iu4_nonspec_q
    _ierat_inptr_d_9 = (((ierat_inptr_q == lit(0, width: 2)) & (ierat_req1_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_10 = (((ierat_inptr_q == lit(0, width: 2)) & (ierat_req2_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_11 = (((ierat_inptr_q == lit(0, width: 2)) & (ierat_req3_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_12 = (((ierat_inptr_q == lit(1, width: 2)) & (ierat_req2_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_13 = (((ierat_inptr_q == lit(1, width: 2)) & (ierat_req3_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_14 = (((ierat_inptr_q == lit(1, width: 2)) & (ierat_req0_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_15 = (((ierat_inptr_q == lit(2, width: 2)) & (ierat_req3_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_16 = (((ierat_inptr_q == lit(2, width: 2)) & (ierat_req0_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_17 = (((ierat_inptr_q == lit(2, width: 2)) & (ierat_req1_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_18 = (((ierat_inptr_q == lit(3, width: 2)) & (ierat_req0_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_19 = (((ierat_inptr_q == lit(3, width: 2)) & (ierat_req1_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_20 = (((ierat_inptr_q == lit(3, width: 2)) & (ierat_req2_valid_q == lit(0, width: 1))) & (ierat_iu5_valid_q == lit(1, width: 1)))
    _ierat_inptr_d_21 = mux(_ierat_inptr_d_20, lit(2, width: 2), mux((ierat_req_taken == lit(1, width: 1)), ierat_outptr_q, ierat_inptr_q))
    _ierat_inptr_d_22 = mux(_ierat_inptr_d_18, lit(0, width: 2), mux(_ierat_inptr_d_19, lit(1, width: 2), _ierat_inptr_d_21))
    _ierat_inptr_d_23 = mux(_ierat_inptr_d_16, lit(0, width: 2), mux(_ierat_inptr_d_17, lit(1, width: 2), _ierat_inptr_d_22))
    _ierat_inptr_d_24 = mux(_ierat_inptr_d_14, lit(0, width: 2), mux(_ierat_inptr_d_15, lit(3, width: 2), _ierat_inptr_d_23))
    _ierat_inptr_d_25 = mux(_ierat_inptr_d_12, lit(2, width: 2), mux(_ierat_inptr_d_13, lit(3, width: 2), _ierat_inptr_d_24))
    _ierat_inptr_d_26 = mux(_ierat_inptr_d_10, lit(2, width: 2), mux(_ierat_inptr_d_11, lit(3, width: 2), _ierat_inptr_d_25))
    ierat_inptr_d <= mux(_ierat_inptr_d_9, lit(1, width: 2), _ierat_inptr_d_26)
    _ierat_outptr_d_27 = (((ierat_outptr_q == lit(0, width: 2)) & (ierat_req0_valid_q == lit(1, width: 1))) & (ierat_req_taken == lit(1, width: 1)))
    _ierat_outptr_d_28 = (((ierat_outptr_q == lit(1, width: 2)) & (ierat_req1_valid_q == lit(1, width: 1))) & (ierat_req_taken == lit(1, width: 1)))
    _ierat_outptr_d_29 = (((ierat_outptr_q == lit(2, width: 2)) & (ierat_req2_valid_q == lit(1, width: 1))) & (ierat_req_taken == lit(1, width: 1)))
    _ierat_outptr_d_30 = (((ierat_outptr_q == lit(3, width: 2)) & (ierat_req3_valid_q == lit(1, width: 1))) & (ierat_req_taken == lit(1, width: 1)))
    _ierat_outptr_d_31 = (((ierat_outptr_q == lit(0, width: 2)) & (ierat_req0_valid_q == lit(0, width: 1))) & (ierat_req1_valid_q == lit(1, width: 1)))
    _ierat_outptr_d_32 = (((ierat_outptr_q == lit(0, width: 2)) & (ierat_req0_valid_q == lit(0, width: 1))) & (ierat_req1_valid_q == lit(0, width: 1)))
    _ierat_outptr_d_33 = ((_ierat_outptr_d_32 & (ierat_req2_valid_q == lit(0, width: 1))) & (ierat_req3_valid_q == lit(1, width: 1)))
    _ierat_outptr_d_34 = (((ierat_outptr_q == lit(1, width: 2)) & (ierat_req1_valid_q == lit(0, width: 1))) & (ierat_req2_valid_q == lit(1, width: 1)))
    _ierat_outptr_d_35 = (((ierat_outptr_q == lit(1, width: 2)) & (ierat_req1_valid_q == lit(0, width: 1))) & (ierat_req2_valid_q == lit(0, width: 1)))
    _ierat_outptr_d_36 = ((_ierat_outptr_d_35 & (ierat_req3_valid_q == lit(0, width: 1))) & (ierat_req0_valid_q == lit(1, width: 1)))
    _ierat_outptr_d_37 = (((ierat_outptr_q == lit(2, width: 2)) & (ierat_req2_valid_q == lit(0, width: 1))) & (ierat_req3_valid_q == lit(1, width: 1)))
    _ierat_outptr_d_38 = (((ierat_outptr_q == lit(2, width: 2)) & (ierat_req2_valid_q == lit(0, width: 1))) & (ierat_req3_valid_q == lit(0, width: 1)))
    _ierat_outptr_d_39 = ((_ierat_outptr_d_38 & (ierat_req0_valid_q == lit(0, width: 1))) & (ierat_req1_valid_q == lit(1, width: 1)))
    _ierat_outptr_d_40 = (((ierat_outptr_q == lit(3, width: 2)) & (ierat_req3_valid_q == lit(0, width: 1))) & (ierat_req0_valid_q == lit(1, width: 1)))
    _ierat_outptr_d_41 = (((ierat_outptr_q == lit(3, width: 2)) & (ierat_req3_valid_q == lit(0, width: 1))) & (ierat_req0_valid_q == lit(0, width: 1)))
    _ierat_outptr_d_42 = ((_ierat_outptr_d_41 & (ierat_req1_valid_q == lit(0, width: 1))) & (ierat_req2_valid_q == lit(1, width: 1)))
    _ierat_outptr_d_43 = mux((_ierat_outptr_d_41 & (ierat_req1_valid_q == lit(1, width: 1))), lit(1, width: 2), mux(_ierat_outptr_d_42, lit(2, width: 2), ierat_outptr_q))
    _ierat_outptr_d_44 = mux(_ierat_outptr_d_39, lit(1, width: 2), mux(_ierat_outptr_d_40, lit(0, width: 2), _ierat_outptr_d_43))
    _ierat_outptr_d_45 = mux((_ierat_outptr_d_38 & (ierat_req0_valid_q == lit(1, width: 1))), lit(0, width: 2), _ierat_outptr_d_44)
    _ierat_outptr_d_46 = mux(_ierat_outptr_d_36, lit(0, width: 2), mux(_ierat_outptr_d_37, lit(3, width: 2), _ierat_outptr_d_45))
    _ierat_outptr_d_47 = mux((_ierat_outptr_d_35 & (ierat_req3_valid_q == lit(1, width: 1))), lit(3, width: 2), _ierat_outptr_d_46)
    _ierat_outptr_d_48 = mux(_ierat_outptr_d_33, lit(3, width: 2), mux(_ierat_outptr_d_34, lit(2, width: 2), _ierat_outptr_d_47))
    _ierat_outptr_d_49 = mux((_ierat_outptr_d_32 & (ierat_req2_valid_q == lit(1, width: 1))), lit(2, width: 2), _ierat_outptr_d_48)
    _ierat_outptr_d_50 = mux(_ierat_outptr_d_30, lit(0, width: 2), mux(_ierat_outptr_d_31, lit(1, width: 2), _ierat_outptr_d_49))
    _ierat_outptr_d_51 = mux(_ierat_outptr_d_28, lit(2, width: 2), mux(_ierat_outptr_d_29, lit(3, width: 2), _ierat_outptr_d_50))
    ierat_outptr_d <= mux(_ierat_outptr_d_27, lit(1, width: 2), _ierat_outptr_d_51)
    _tlb_seq_ierat_req_d_52 = (((ierat_outptr_q == lit(0, width: 2)) & (ierat_req0_valid_q == lit(1, width: 1))) & (reduce_or((ierat_req0_thdid_q & (~xu_mm_ierat_flush_q))) == lit(1, width: 1)))
    _tlb_seq_ierat_req_d_53 = (((ierat_outptr_q == lit(1, width: 2)) & (ierat_req1_valid_q == lit(1, width: 1))) & (reduce_or((ierat_req1_thdid_q & (~xu_mm_ierat_flush_q))) == lit(1, width: 1)))
    _tlb_seq_ierat_req_d_54 = (((ierat_outptr_q == lit(2, width: 2)) & (ierat_req2_valid_q == lit(1, width: 1))) & (reduce_or((ierat_req2_thdid_q & (~xu_mm_ierat_flush_q))) == lit(1, width: 1)))
    _tlb_seq_ierat_req_d_55 = (((ierat_outptr_q == lit(3, width: 2)) & (ierat_req3_valid_q == lit(1, width: 1))) & (reduce_or((ierat_req3_thdid_q & (~xu_mm_ierat_flush_q))) == lit(1, width: 1)))
    tlb_seq_ierat_req_d <= (((_tlb_seq_ierat_req_d_52 | _tlb_seq_ierat_req_d_53) | _tlb_seq_ierat_req_d_54) | _tlb_seq_ierat_req_d_55)
    tlb_seq_ierat_req <= tlb_seq_ierat_req_q
    _ierat_req0_valid_d_56 = (reduce_or(((ierat_iu5_thdid_q & (~ierat_iu3_flush_q)) & (~xu_mm_ierat_flush_q))) == lit(1, width: 1))
    _ierat_req0_valid_d_57 = (((ierat_iu5_valid_q == lit(1, width: 1)) & _ierat_req0_valid_d_56) & (ierat_req0_valid_q == lit(0, width: 1)))
    _ierat_req0_valid_d_58 = (((ierat_req_taken == lit(1, width: 1)) & (ierat_req0_valid_q == lit(1, width: 1))) & (ierat_outptr_q == lit(0, width: 2)))
    _ierat_req0_valid_d_59 = ((tlb_cmp_ierat_dup_val[6] == lit(1, width: 1)) & (tlb_cmp_ierat_dup_val[2] == lit(1, width: 1)))
    _ierat_req0_valid_d_60 = mux(_ierat_req0_valid_d_58, lit(0, width: 1), mux(_ierat_req0_valid_d_59, lit(0, width: 1), ierat_req0_valid_q))
    ierat_req0_valid_d <= mux((_ierat_req0_valid_d_57 & (ierat_inptr_q == lit(0, width: 2))), lit(1, width: 1), _ierat_req0_valid_d_60)
    _ierat_req0_nonspec_d_61 = mux(_ierat_req0_valid_d_58, lit(0, width: 1), mux(_ierat_req0_valid_d_59, lit(0, width: 1), ierat_req0_nonspec_q))
    ierat_req0_nonspec_d <= mux((_ierat_req0_valid_d_57 & (ierat_inptr_q == lit(0, width: 2))), ierat_iu5_nonspec_q, _ierat_req0_nonspec_d_61)
    _ierat_req0_thdid_d_62 = (((ierat_iu5_valid_q == lit(1, width: 1)) & (ierat_req0_valid_q == lit(0, width: 1))) & (ierat_inptr_q == lit(0, width: 2)))
    ierat_req0_thdid_d <= mux(_ierat_req0_thdid_d_62, ierat_iu5_thdid_q, ierat_req0_thdid_q)
    ierat_req0_epn_d <= mux(_ierat_req0_thdid_d_62, ierat_iu5_epn_q, ierat_req0_epn_q)
    ierat_req0_state_d <= mux(_ierat_req0_thdid_d_62, ierat_iu5_state_q, ierat_req0_state_q)
    ierat_req0_pid_d <= mux(_ierat_req0_thdid_d_62, ierat_iu5_pid_q, ierat_req0_pid_q)
    _ierat_req1_valid_d_63 = (((ierat_iu5_valid_q == lit(1, width: 1)) & _ierat_req0_valid_d_56) & (ierat_req1_valid_q == lit(0, width: 1)))
    _ierat_req1_valid_d_64 = (((ierat_req_taken == lit(1, width: 1)) & (ierat_req1_valid_q == lit(1, width: 1))) & (ierat_outptr_q == lit(1, width: 2)))
    _ierat_req1_valid_d_65 = ((tlb_cmp_ierat_dup_val[5] == lit(1, width: 1)) & (tlb_cmp_ierat_dup_val[2] == lit(1, width: 1)))
    _ierat_req1_valid_d_66 = mux(_ierat_req1_valid_d_64, lit(0, width: 1), mux(_ierat_req1_valid_d_65, lit(0, width: 1), ierat_req1_valid_q))
    ierat_req1_valid_d <= mux((_ierat_req1_valid_d_63 & (ierat_inptr_q == lit(1, width: 2))), lit(1, width: 1), _ierat_req1_valid_d_66)
    _ierat_req1_nonspec_d_67 = mux(_ierat_req1_valid_d_64, lit(0, width: 1), mux(_ierat_req1_valid_d_65, lit(0, width: 1), ierat_req1_nonspec_q))
    ierat_req1_nonspec_d <= mux((_ierat_req1_valid_d_63 & (ierat_inptr_q == lit(1, width: 2))), ierat_iu5_nonspec_q, _ierat_req1_nonspec_d_67)
    _ierat_req1_thdid_d_68 = (((ierat_iu5_valid_q == lit(1, width: 1)) & (ierat_req1_valid_q == lit(0, width: 1))) & (ierat_inptr_q == lit(1, width: 2)))
    ierat_req1_thdid_d <= mux(_ierat_req1_thdid_d_68, ierat_iu5_thdid_q, ierat_req1_thdid_q)
    ierat_req1_epn_d <= mux(_ierat_req1_thdid_d_68, ierat_iu5_epn_q, ierat_req1_epn_q)
    ierat_req1_state_d <= mux(_ierat_req1_thdid_d_68, ierat_iu5_state_q, ierat_req1_state_q)
    ierat_req1_pid_d <= mux(_ierat_req1_thdid_d_68, ierat_iu5_pid_q, ierat_req1_pid_q)
    _ierat_req2_valid_d_69 = (((ierat_iu5_valid_q == lit(1, width: 1)) & _ierat_req0_valid_d_56) & (ierat_req2_valid_q == lit(0, width: 1)))
    _ierat_req2_valid_d_70 = (((ierat_req_taken == lit(1, width: 1)) & (ierat_req2_valid_q == lit(1, width: 1))) & (ierat_outptr_q == lit(2, width: 2)))
    _ierat_req2_valid_d_71 = ((tlb_cmp_ierat_dup_val[4] == lit(1, width: 1)) & (tlb_cmp_ierat_dup_val[2] == lit(1, width: 1)))
    _ierat_req2_valid_d_72 = mux(_ierat_req2_valid_d_70, lit(0, width: 1), mux(_ierat_req2_valid_d_71, lit(0, width: 1), ierat_req2_valid_q))
    ierat_req2_valid_d <= mux((_ierat_req2_valid_d_69 & (ierat_inptr_q == lit(2, width: 2))), lit(1, width: 1), _ierat_req2_valid_d_72)
    _ierat_req2_nonspec_d_73 = mux(_ierat_req2_valid_d_70, lit(0, width: 1), mux(_ierat_req2_valid_d_71, lit(0, width: 1), ierat_req2_nonspec_q))
    ierat_req2_nonspec_d <= mux((_ierat_req2_valid_d_69 & (ierat_inptr_q == lit(2, width: 2))), ierat_iu5_nonspec_q, _ierat_req2_nonspec_d_73)
    _ierat_req2_thdid_d_74 = (((ierat_iu5_valid_q == lit(1, width: 1)) & (ierat_req2_valid_q == lit(0, width: 1))) & (ierat_inptr_q == lit(2, width: 2)))
    ierat_req2_thdid_d <= mux(_ierat_req2_thdid_d_74, ierat_iu5_thdid_q, ierat_req2_thdid_q)
    ierat_req2_epn_d <= mux(_ierat_req2_thdid_d_74, ierat_iu5_epn_q, ierat_req2_epn_q)
    ierat_req2_state_d <= mux(_ierat_req2_thdid_d_74, ierat_iu5_state_q, ierat_req2_state_q)
    ierat_req2_pid_d <= mux(_ierat_req2_thdid_d_74, ierat_iu5_pid_q, ierat_req2_pid_q)
    _ierat_req3_valid_d_75 = (((ierat_iu5_valid_q == lit(1, width: 1)) & _ierat_req0_valid_d_56) & (ierat_req3_valid_q == lit(0, width: 1)))
    _ierat_req3_valid_d_76 = (((ierat_req_taken == lit(1, width: 1)) & (ierat_req3_valid_q == lit(1, width: 1))) & (ierat_outptr_q == lit(3, width: 2)))
    _ierat_req3_valid_d_77 = ((tlb_cmp_ierat_dup_val[3] == lit(1, width: 1)) & (tlb_cmp_ierat_dup_val[2] == lit(1, width: 1)))
    _ierat_req3_valid_d_78 = mux(_ierat_req3_valid_d_76, lit(0, width: 1), mux(_ierat_req3_valid_d_77, lit(0, width: 1), ierat_req3_valid_q))
    ierat_req3_valid_d <= mux((_ierat_req3_valid_d_75 & (ierat_inptr_q == lit(3, width: 2))), lit(1, width: 1), _ierat_req3_valid_d_78)
    _ierat_req3_nonspec_d_79 = mux(_ierat_req3_valid_d_76, lit(0, width: 1), mux(_ierat_req3_valid_d_77, lit(0, width: 1), ierat_req3_nonspec_q))
    ierat_req3_nonspec_d <= mux((_ierat_req3_valid_d_75 & (ierat_inptr_q == lit(3, width: 2))), ierat_iu5_nonspec_q, _ierat_req3_nonspec_d_79)
    _ierat_req3_thdid_d_80 = (((ierat_iu5_valid_q == lit(1, width: 1)) & (ierat_req3_valid_q == lit(0, width: 1))) & (ierat_inptr_q == lit(3, width: 2)))
    ierat_req3_thdid_d <= mux(_ierat_req3_thdid_d_80, ierat_iu5_thdid_q, ierat_req3_thdid_q)
    ierat_req3_epn_d <= mux(_ierat_req3_thdid_d_80, ierat_iu5_epn_q, ierat_req3_epn_q)
    ierat_req3_state_d <= mux(_ierat_req3_thdid_d_80, ierat_iu5_state_q, ierat_req3_state_q)
    ierat_req3_pid_d <= mux(_ierat_req3_thdid_d_80, ierat_iu5_pid_q, ierat_req3_pid_q)
    ierat_req_pid_mux <= ((pid0 & iu_mm_ierat_thdid[3].replicate(14)) | (pid1 & iu_mm_ierat_thdid[2].replicate(14)))
    derat_ex4_valid_d <= xu_mm_derat_req
    derat_ex5_valid_d <= derat_ex4_valid_q
    derat_ex6_valid_d <= derat_ex5_valid_q
    derat_ex4_epn_d <= xu_mm_derat_epn
    derat_ex4_thdid_d <= xu_mm_derat_thdid
    derat_ex4_state_d <= xu_mm_derat_state
    derat_ex4_ttype_d <= xu_mm_derat_ttype
    derat_ex4_pid_d <= xu_mm_derat_tid
    derat_ex4_lpid_d <= xu_mm_derat_lpid
    derat_ex4_itag_d <= lq_mm_derat_req_itag
    derat_ex4_emq_d <= lq_mm_derat_req_emq
    derat_ex4_nonspec_d <= lq_mm_derat_req_nonspec
    derat_ex5_thdid_d <= derat_ex4_thdid_q
    derat_ex5_epn_d <= derat_ex4_epn_q
    derat_ex5_state_d <= derat_ex4_state_q
    derat_ex5_ttype_d <= derat_ex4_ttype_q
    derat_ex5_pid_d <= derat_ex4_pid_q
    derat_ex5_itag_d <= derat_ex4_itag_q
    derat_ex5_emq_d <= derat_ex4_emq_q
    derat_ex5_nonspec_d <= derat_ex4_nonspec_q
    derat_ex6_thdid_d <= derat_ex5_thdid_q
    derat_ex6_epn_d <= derat_ex5_epn_q
    derat_ex6_state_d <= derat_ex5_state_q
    derat_ex6_ttype_d <= derat_ex5_ttype_q
    derat_ex6_pid_d <= derat_ex5_pid_q
    derat_ex6_itag_d <= derat_ex5_itag_q
    derat_ex6_emq_d <= derat_ex5_emq_q
    derat_ex6_nonspec_d <= derat_ex5_nonspec_q
    derat_ex5_lpid_d <= mux(((derat_ex4_valid_q == lit(1, width: 1)) & (derat_ex4_ttype_q[1] == lit(1, width: 1))), derat_ex4_lpid_q, lpidr)
    derat_ex6_lpid_d <= mux(((derat_ex5_valid_q == lit(1, width: 1)) & (derat_ex5_ttype_q[1] == lit(1, width: 1))), derat_ex5_lpid_q, lpidr)
    _derat_inptr_d_81 = (((derat_inptr_q == lit(0, width: 2)) & (derat_req1_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_82 = (((derat_inptr_q == lit(0, width: 2)) & (derat_req2_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_83 = (((derat_inptr_q == lit(0, width: 2)) & (derat_req3_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_84 = (((derat_inptr_q == lit(1, width: 2)) & (derat_req2_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_85 = (((derat_inptr_q == lit(1, width: 2)) & (derat_req3_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_86 = (((derat_inptr_q == lit(1, width: 2)) & (derat_req0_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_87 = (((derat_inptr_q == lit(2, width: 2)) & (derat_req3_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_88 = (((derat_inptr_q == lit(2, width: 2)) & (derat_req0_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_89 = (((derat_inptr_q == lit(2, width: 2)) & (derat_req1_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_90 = (((derat_inptr_q == lit(3, width: 2)) & (derat_req0_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_91 = (((derat_inptr_q == lit(3, width: 2)) & (derat_req1_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_92 = (((derat_inptr_q == lit(3, width: 2)) & (derat_req2_valid_q == lit(0, width: 1))) & (derat_ex6_valid_q == lit(1, width: 1)))
    _derat_inptr_d_93 = mux(_derat_inptr_d_92, lit(2, width: 2), mux((derat_req_taken == lit(1, width: 1)), derat_outptr_q, derat_inptr_q))
    _derat_inptr_d_94 = mux(_derat_inptr_d_90, lit(0, width: 2), mux(_derat_inptr_d_91, lit(1, width: 2), _derat_inptr_d_93))
    _derat_inptr_d_95 = mux(_derat_inptr_d_88, lit(0, width: 2), mux(_derat_inptr_d_89, lit(1, width: 2), _derat_inptr_d_94))
    _derat_inptr_d_96 = mux(_derat_inptr_d_86, lit(0, width: 2), mux(_derat_inptr_d_87, lit(3, width: 2), _derat_inptr_d_95))
    _derat_inptr_d_97 = mux(_derat_inptr_d_84, lit(2, width: 2), mux(_derat_inptr_d_85, lit(3, width: 2), _derat_inptr_d_96))
    _derat_inptr_d_98 = mux(_derat_inptr_d_82, lit(2, width: 2), mux(_derat_inptr_d_83, lit(3, width: 2), _derat_inptr_d_97))
    derat_inptr_d <= mux(_derat_inptr_d_81, lit(1, width: 2), _derat_inptr_d_98)
    _derat_outptr_d_99 = (((derat_outptr_q == lit(0, width: 2)) & (derat_req0_valid_q == lit(1, width: 1))) & (derat_req_taken == lit(1, width: 1)))
    _derat_outptr_d_100 = (((derat_outptr_q == lit(1, width: 2)) & (derat_req1_valid_q == lit(1, width: 1))) & (derat_req_taken == lit(1, width: 1)))
    _derat_outptr_d_101 = (((derat_outptr_q == lit(2, width: 2)) & (derat_req2_valid_q == lit(1, width: 1))) & (derat_req_taken == lit(1, width: 1)))
    _derat_outptr_d_102 = (((derat_outptr_q == lit(3, width: 2)) & (derat_req3_valid_q == lit(1, width: 1))) & (derat_req_taken == lit(1, width: 1)))
    _derat_outptr_d_103 = (((derat_outptr_q == lit(0, width: 2)) & (derat_req0_valid_q == lit(0, width: 1))) & (derat_req1_valid_q == lit(1, width: 1)))
    _derat_outptr_d_104 = (((derat_outptr_q == lit(0, width: 2)) & (derat_req0_valid_q == lit(0, width: 1))) & (derat_req1_valid_q == lit(0, width: 1)))
    _derat_outptr_d_105 = ((_derat_outptr_d_104 & (derat_req2_valid_q == lit(0, width: 1))) & (derat_req3_valid_q == lit(1, width: 1)))
    _derat_outptr_d_106 = (((derat_outptr_q == lit(1, width: 2)) & (derat_req1_valid_q == lit(0, width: 1))) & (derat_req2_valid_q == lit(1, width: 1)))
    _derat_outptr_d_107 = (((derat_outptr_q == lit(1, width: 2)) & (derat_req1_valid_q == lit(0, width: 1))) & (derat_req2_valid_q == lit(0, width: 1)))
    _derat_outptr_d_108 = ((_derat_outptr_d_107 & (derat_req3_valid_q == lit(0, width: 1))) & (derat_req0_valid_q == lit(1, width: 1)))
    _derat_outptr_d_109 = (((derat_outptr_q == lit(2, width: 2)) & (derat_req2_valid_q == lit(0, width: 1))) & (derat_req3_valid_q == lit(1, width: 1)))
    _derat_outptr_d_110 = (((derat_outptr_q == lit(2, width: 2)) & (derat_req2_valid_q == lit(0, width: 1))) & (derat_req3_valid_q == lit(0, width: 1)))
    _derat_outptr_d_111 = ((_derat_outptr_d_110 & (derat_req0_valid_q == lit(0, width: 1))) & (derat_req1_valid_q == lit(1, width: 1)))
    _derat_outptr_d_112 = (((derat_outptr_q == lit(3, width: 2)) & (derat_req3_valid_q == lit(0, width: 1))) & (derat_req0_valid_q == lit(1, width: 1)))
    _derat_outptr_d_113 = (((derat_outptr_q == lit(3, width: 2)) & (derat_req3_valid_q == lit(0, width: 1))) & (derat_req0_valid_q == lit(0, width: 1)))
    _derat_outptr_d_114 = ((_derat_outptr_d_113 & (derat_req1_valid_q == lit(0, width: 1))) & (derat_req2_valid_q == lit(1, width: 1)))
    _derat_outptr_d_115 = mux((_derat_outptr_d_113 & (derat_req1_valid_q == lit(1, width: 1))), lit(1, width: 2), mux(_derat_outptr_d_114, lit(2, width: 2), derat_outptr_q))
    _derat_outptr_d_116 = mux(_derat_outptr_d_111, lit(1, width: 2), mux(_derat_outptr_d_112, lit(0, width: 2), _derat_outptr_d_115))
    _derat_outptr_d_117 = mux((_derat_outptr_d_110 & (derat_req0_valid_q == lit(1, width: 1))), lit(0, width: 2), _derat_outptr_d_116)
    _derat_outptr_d_118 = mux(_derat_outptr_d_108, lit(0, width: 2), mux(_derat_outptr_d_109, lit(3, width: 2), _derat_outptr_d_117))
    _derat_outptr_d_119 = mux((_derat_outptr_d_107 & (derat_req3_valid_q == lit(1, width: 1))), lit(3, width: 2), _derat_outptr_d_118)
    _derat_outptr_d_120 = mux(_derat_outptr_d_105, lit(3, width: 2), mux(_derat_outptr_d_106, lit(2, width: 2), _derat_outptr_d_119))
    _derat_outptr_d_121 = mux((_derat_outptr_d_104 & (derat_req2_valid_q == lit(1, width: 1))), lit(2, width: 2), _derat_outptr_d_120)
    _derat_outptr_d_122 = mux(_derat_outptr_d_102, lit(0, width: 2), mux(_derat_outptr_d_103, lit(1, width: 2), _derat_outptr_d_121))
    _derat_outptr_d_123 = mux(_derat_outptr_d_100, lit(2, width: 2), mux(_derat_outptr_d_101, lit(3, width: 2), _derat_outptr_d_122))
    derat_outptr_d <= mux(_derat_outptr_d_99, lit(1, width: 2), _derat_outptr_d_123)
    _tlb_seq_derat_req_d_124 = (((derat_outptr_q == lit(0, width: 2)) & (derat_req0_valid_q == lit(1, width: 1))) | ((derat_outptr_q == lit(1, width: 2)) & (derat_req1_valid_q == lit(1, width: 1))))
    _tlb_seq_derat_req_d_125 = (_tlb_seq_derat_req_d_124 | ((derat_outptr_q == lit(2, width: 2)) & (derat_req2_valid_q == lit(1, width: 1))))
    tlb_seq_derat_req_d <= (_tlb_seq_derat_req_d_125 | ((derat_outptr_q == lit(3, width: 2)) & (derat_req3_valid_q == lit(1, width: 1))))
    tlb_seq_derat_req <= tlb_seq_derat_req_q
    _derat_req0_valid_d_126 = (((derat_ex6_valid_q == lit(1, width: 1)) & (derat_req0_valid_q == lit(0, width: 1))) & (derat_inptr_q == lit(0, width: 2)))
    _derat_req0_valid_d_127 = (((derat_req_taken == lit(1, width: 1)) & (derat_req0_valid_q == lit(1, width: 1))) & (derat_outptr_q == lit(0, width: 2)))
    _derat_req0_valid_d_128 = ((tlb_cmp_derat_dup_val[6] == lit(1, width: 1)) & (tlb_cmp_derat_dup_val[2] == lit(1, width: 1)))
    _derat_req0_valid_d_129 = mux(_derat_req0_valid_d_127, lit(0, width: 1), mux(_derat_req0_valid_d_128, lit(0, width: 1), derat_req0_valid_q))
    derat_req0_valid_d <= mux(_derat_req0_valid_d_126, lit(1, width: 1), _derat_req0_valid_d_129)
    derat_req0_thdid_d <= mux(_derat_req0_valid_d_126, derat_ex6_thdid_q, derat_req0_thdid_q)
    derat_req0_epn_d <= mux(_derat_req0_valid_d_126, derat_ex6_epn_q, derat_req0_epn_q)
    derat_req0_state_d <= mux(_derat_req0_valid_d_126, derat_ex6_state_q, derat_req0_state_q)
    derat_req0_ttype_d <= mux(_derat_req0_valid_d_126, derat_ex6_ttype_q, derat_req0_ttype_q)
    derat_req0_pid_d <= mux(_derat_req0_valid_d_126, derat_ex6_pid_q, derat_req0_pid_q)
    derat_req0_lpid_d <= mux(_derat_req0_valid_d_126, derat_ex6_lpid_q, derat_req0_lpid_q)
    derat_req0_itag_d <= mux(_derat_req0_valid_d_126, derat_ex6_itag_q, derat_req0_itag_q)
    derat_req0_emq_d <= mux(_derat_req0_valid_d_126, derat_ex6_emq_q, derat_req0_emq_q)
    _derat_req0_nonspec_d_130 = mux(_derat_req0_valid_d_127, lit(0, width: 1), mux(_derat_req0_valid_d_128, lit(0, width: 1), derat_req0_nonspec_q))
    derat_req0_nonspec_d <= mux(_derat_req0_valid_d_126, derat_ex6_nonspec_q, _derat_req0_nonspec_d_130)
    _derat_req1_valid_d_131 = (((derat_ex6_valid_q == lit(1, width: 1)) & (derat_req1_valid_q == lit(0, width: 1))) & (derat_inptr_q == lit(1, width: 2)))
    _derat_req1_valid_d_132 = (((derat_req_taken == lit(1, width: 1)) & (derat_req1_valid_q == lit(1, width: 1))) & (derat_outptr_q == lit(1, width: 2)))
    _derat_req1_valid_d_133 = ((tlb_cmp_derat_dup_val[5] == lit(1, width: 1)) & (tlb_cmp_derat_dup_val[2] == lit(1, width: 1)))
    _derat_req1_valid_d_134 = mux(_derat_req1_valid_d_132, lit(0, width: 1), mux(_derat_req1_valid_d_133, lit(0, width: 1), derat_req1_valid_q))
    derat_req1_valid_d <= mux(_derat_req1_valid_d_131, lit(1, width: 1), _derat_req1_valid_d_134)
    derat_req1_thdid_d <= mux(_derat_req1_valid_d_131, derat_ex6_thdid_q, derat_req1_thdid_q)
    derat_req1_epn_d <= mux(_derat_req1_valid_d_131, derat_ex6_epn_q, derat_req1_epn_q)
    derat_req1_state_d <= mux(_derat_req1_valid_d_131, derat_ex6_state_q, derat_req1_state_q)
    derat_req1_ttype_d <= mux(_derat_req1_valid_d_131, derat_ex6_ttype_q, derat_req1_ttype_q)
    derat_req1_pid_d <= mux(_derat_req1_valid_d_131, derat_ex6_pid_q, derat_req1_pid_q)
    derat_req1_lpid_d <= mux(_derat_req1_valid_d_131, derat_ex6_lpid_q, derat_req1_lpid_q)
    derat_req1_itag_d <= mux(_derat_req1_valid_d_131, derat_ex6_itag_q, derat_req1_itag_q)
    derat_req1_emq_d <= mux(_derat_req1_valid_d_131, derat_ex6_emq_q, derat_req1_emq_q)
    _derat_req1_nonspec_d_135 = mux(_derat_req1_valid_d_132, lit(0, width: 1), mux(_derat_req1_valid_d_133, lit(0, width: 1), derat_req1_nonspec_q))
    derat_req1_nonspec_d <= mux(_derat_req1_valid_d_131, derat_ex6_nonspec_q, _derat_req1_nonspec_d_135)
    _derat_req2_valid_d_136 = (((derat_ex6_valid_q == lit(1, width: 1)) & (derat_req2_valid_q == lit(0, width: 1))) & (derat_inptr_q == lit(2, width: 2)))
    _derat_req2_valid_d_137 = (((derat_req_taken == lit(1, width: 1)) & (derat_req2_valid_q == lit(1, width: 1))) & (derat_outptr_q == lit(2, width: 2)))
    _derat_req2_valid_d_138 = ((tlb_cmp_derat_dup_val[4] == lit(1, width: 1)) & (tlb_cmp_derat_dup_val[2] == lit(1, width: 1)))
    _derat_req2_valid_d_139 = mux(_derat_req2_valid_d_137, lit(0, width: 1), mux(_derat_req2_valid_d_138, lit(0, width: 1), derat_req2_valid_q))
    derat_req2_valid_d <= mux(_derat_req2_valid_d_136, lit(1, width: 1), _derat_req2_valid_d_139)
    derat_req2_thdid_d <= mux(_derat_req2_valid_d_136, derat_ex6_thdid_q, derat_req2_thdid_q)
    derat_req2_epn_d <= mux(_derat_req2_valid_d_136, derat_ex6_epn_q, derat_req2_epn_q)
    derat_req2_state_d <= mux(_derat_req2_valid_d_136, derat_ex6_state_q, derat_req2_state_q)
    derat_req2_ttype_d <= mux(_derat_req2_valid_d_136, derat_ex6_ttype_q, derat_req2_ttype_q)
    derat_req2_pid_d <= mux(_derat_req2_valid_d_136, derat_ex6_pid_q, derat_req2_pid_q)
    derat_req2_lpid_d <= mux(_derat_req2_valid_d_136, derat_ex6_lpid_q, derat_req2_lpid_q)
    derat_req2_itag_d <= mux(_derat_req2_valid_d_136, derat_ex6_itag_q, derat_req2_itag_q)
    derat_req2_emq_d <= mux(_derat_req2_valid_d_136, derat_ex6_emq_q, derat_req2_emq_q)
    _derat_req2_nonspec_d_140 = mux(_derat_req2_valid_d_137, lit(0, width: 1), mux(_derat_req2_valid_d_138, lit(0, width: 1), derat_req2_nonspec_q))
    derat_req2_nonspec_d <= mux(_derat_req2_valid_d_136, derat_ex6_nonspec_q, _derat_req2_nonspec_d_140)
    _derat_req3_valid_d_141 = (((derat_ex6_valid_q == lit(1, width: 1)) & (derat_req3_valid_q == lit(0, width: 1))) & (derat_inptr_q == lit(3, width: 2)))
    _derat_req3_valid_d_142 = (((derat_req_taken == lit(1, width: 1)) & (derat_req3_valid_q == lit(1, width: 1))) & (derat_outptr_q == lit(3, width: 2)))
    _derat_req3_valid_d_143 = ((tlb_cmp_derat_dup_val[3] == lit(1, width: 1)) & (tlb_cmp_derat_dup_val[2] == lit(1, width: 1)))
    _derat_req3_valid_d_144 = mux(_derat_req3_valid_d_142, lit(0, width: 1), mux(_derat_req3_valid_d_143, lit(0, width: 1), derat_req3_valid_q))
    derat_req3_valid_d <= mux(_derat_req3_valid_d_141, lit(1, width: 1), _derat_req3_valid_d_144)
    derat_req3_thdid_d <= mux(_derat_req3_valid_d_141, derat_ex6_thdid_q, derat_req3_thdid_q)
    derat_req3_epn_d <= mux(_derat_req3_valid_d_141, derat_ex6_epn_q, derat_req3_epn_q)
    derat_req3_state_d <= mux(_derat_req3_valid_d_141, derat_ex6_state_q, derat_req3_state_q)
    derat_req3_ttype_d <= mux(_derat_req3_valid_d_141, derat_ex6_ttype_q, derat_req3_ttype_q)
    derat_req3_pid_d <= mux(_derat_req3_valid_d_141, derat_ex6_pid_q, derat_req3_pid_q)
    derat_req3_lpid_d <= mux(_derat_req3_valid_d_141, derat_ex6_lpid_q, derat_req3_lpid_q)
    derat_req3_itag_d <= mux(_derat_req3_valid_d_141, derat_ex6_itag_q, derat_req3_itag_q)
    derat_req3_emq_d <= mux(_derat_req3_valid_d_141, derat_ex6_emq_q, derat_req3_emq_q)
    _derat_req3_nonspec_d_145 = mux(_derat_req3_valid_d_142, lit(0, width: 1), mux(_derat_req3_valid_d_143, lit(0, width: 1), derat_req3_nonspec_q))
    derat_req3_nonspec_d <= mux(_derat_req3_valid_d_141, derat_ex6_nonspec_q, _derat_req3_nonspec_d_145)
    ierat_req_epn <= case_expr(ierat_outptr_q, {
      1 => ierat_req1_epn_q,
      2 => ierat_req2_epn_q,
      3 => ierat_req3_epn_q
    }, default: ierat_req0_epn_q, width: 52)
    ierat_req_pid <= case_expr(ierat_outptr_q, {
      1 => ierat_req1_pid_q,
      2 => ierat_req2_pid_q,
      3 => ierat_req3_pid_q
    }, default: ierat_req0_pid_q, width: 14)
    ierat_req_state <= case_expr(ierat_outptr_q, {
      1 => ierat_req1_state_q,
      2 => ierat_req2_state_q,
      3 => ierat_req3_state_q
    }, default: ierat_req0_state_q, width: 4)
    ierat_req_thdid <= case_expr(ierat_outptr_q, {
      1 => ierat_req1_thdid_q,
      2 => ierat_req2_thdid_q,
      3 => ierat_req3_thdid_q
    }, default: ierat_req0_thdid_q, width: 4)
    ierat_req_dup <= case_expr(ierat_outptr_q, {
      1 => ierat_req1_dup_q,
      2 => ierat_req2_dup_q,
      3 => ierat_req3_dup_q
    }, default: ierat_req0_dup_q, width: 2)
    ierat_req_nonspec <= case_expr(ierat_outptr_q, {
      1 => ierat_req1_nonspec_q,
      2 => ierat_req2_nonspec_q,
      3 => ierat_req3_nonspec_q
    }, default: ierat_req0_nonspec_q, width: 1)
    derat_req_epn <= case_expr(derat_outptr_q, {
      1 => derat_req1_epn_q,
      2 => derat_req2_epn_q,
      3 => derat_req3_epn_q
    }, default: derat_req0_epn_q, width: 52)
    derat_req_pid <= case_expr(derat_outptr_q, {
      1 => derat_req1_pid_q,
      2 => derat_req2_pid_q,
      3 => derat_req3_pid_q
    }, default: derat_req0_pid_q, width: 14)
    derat_req_lpid <= case_expr(derat_outptr_q, {
      1 => derat_req1_lpid_q,
      2 => derat_req2_lpid_q,
      3 => derat_req3_lpid_q
    }, default: derat_req0_lpid_q, width: 8)
    derat_req_state <= case_expr(derat_outptr_q, {
      1 => derat_req1_state_q,
      2 => derat_req2_state_q,
      3 => derat_req3_state_q
    }, default: derat_req0_state_q, width: 4)
    derat_req_ttype <= case_expr(derat_outptr_q, {
      1 => derat_req1_ttype_q,
      2 => derat_req2_ttype_q,
      3 => derat_req3_ttype_q
    }, default: derat_req0_ttype_q, width: 2)
    derat_req_thdid <= case_expr(derat_outptr_q, {
      1 => derat_req1_thdid_q,
      2 => derat_req2_thdid_q,
      3 => derat_req3_thdid_q
    }, default: derat_req0_thdid_q, width: 4)
    derat_req_dup <= case_expr(derat_outptr_q, {
      1 => derat_req1_dup_q,
      2 => derat_req2_dup_q,
      3 => derat_req3_dup_q
    }, default: derat_req0_dup_q, width: 2)
    derat_req_itag <= case_expr(derat_outptr_q, {
      1 => derat_req1_itag_q,
      2 => derat_req2_itag_q,
      3 => derat_req3_itag_q
    }, default: derat_req0_itag_q, width: 7)
    derat_req_emq <= case_expr(derat_outptr_q, {
      1 => derat_req1_emq_q,
      2 => derat_req2_emq_q,
      3 => derat_req3_emq_q
    }, default: derat_req0_emq_q, width: 4)
    derat_req_nonspec <= case_expr(derat_outptr_q, {
      1 => derat_req1_nonspec_q,
      2 => derat_req2_nonspec_q,
      3 => derat_req3_nonspec_q
    }, default: derat_req0_nonspec_q, width: 1)
    ierat_req0_pid <= ierat_req0_pid_q
    ierat_req0_gs <= ierat_req0_state_q[2]
    ierat_req0_as <= ierat_req0_state_q[1]
    ierat_req0_epn <= ierat_req0_epn_q
    ierat_req0_thdid <= ierat_req0_thdid_q
    ierat_req0_valid <= ierat_req0_valid_q
    ierat_req0_nonspec <= ierat_req0_nonspec_q
    ierat_req1_pid <= ierat_req1_pid_q
    ierat_req1_gs <= ierat_req1_state_q[2]
    ierat_req1_as <= ierat_req1_state_q[1]
    ierat_req1_epn <= ierat_req1_epn_q
    ierat_req1_thdid <= ierat_req1_thdid_q
    ierat_req1_valid <= ierat_req1_valid_q
    ierat_req1_nonspec <= ierat_req1_nonspec_q
    ierat_req2_pid <= ierat_req2_pid_q
    ierat_req2_gs <= ierat_req2_state_q[2]
    ierat_req2_as <= ierat_req2_state_q[1]
    ierat_req2_epn <= ierat_req2_epn_q
    ierat_req2_thdid <= ierat_req2_thdid_q
    ierat_req2_valid <= ierat_req2_valid_q
    ierat_req2_nonspec <= ierat_req2_nonspec_q
    ierat_req3_pid <= ierat_req3_pid_q
    ierat_req3_gs <= ierat_req3_state_q[2]
    ierat_req3_as <= ierat_req3_state_q[1]
    ierat_req3_epn <= ierat_req3_epn_q
    ierat_req3_thdid <= ierat_req3_thdid_q
    ierat_req3_valid <= ierat_req3_valid_q
    ierat_req3_nonspec <= ierat_req3_nonspec_q
    ierat_iu4_pid <= ierat_iu4_pid_q
    ierat_iu4_gs <= ierat_iu4_state_q[2]
    ierat_iu4_as <= ierat_iu4_state_q[1]
    ierat_iu4_epn <= ierat_iu4_epn_q
    ierat_iu4_thdid <= ierat_iu4_thdid_q
    ierat_iu4_valid <= ierat_iu4_valid_q
    derat_req0_lpid <= derat_req0_lpid_q
    derat_req0_pid <= derat_req0_pid_q
    derat_req0_gs <= derat_req0_state_q[2]
    derat_req0_as <= derat_req0_state_q[1]
    derat_req0_epn <= derat_req0_epn_q
    derat_req0_thdid <= derat_req0_thdid_q
    derat_req0_emq <= derat_req0_emq_q
    derat_req0_valid <= derat_req0_valid_q
    derat_req0_nonspec <= derat_req0_nonspec_q
    derat_req1_lpid <= derat_req1_lpid_q
    derat_req1_pid <= derat_req1_pid_q
    derat_req1_gs <= derat_req1_state_q[2]
    derat_req1_as <= derat_req1_state_q[1]
    derat_req1_epn <= derat_req1_epn_q
    derat_req1_thdid <= derat_req1_thdid_q
    derat_req1_emq <= derat_req1_emq_q
    derat_req1_valid <= derat_req1_valid_q
    derat_req1_nonspec <= derat_req1_nonspec_q
    derat_req2_lpid <= derat_req2_lpid_q
    derat_req2_pid <= derat_req2_pid_q
    derat_req2_gs <= derat_req2_state_q[2]
    derat_req2_as <= derat_req2_state_q[1]
    derat_req2_epn <= derat_req2_epn_q
    derat_req2_thdid <= derat_req2_thdid_q
    derat_req2_emq <= derat_req2_emq_q
    derat_req2_valid <= derat_req2_valid_q
    derat_req2_nonspec <= derat_req2_nonspec_q
    derat_req3_lpid <= derat_req3_lpid_q
    derat_req3_pid <= derat_req3_pid_q
    derat_req3_gs <= derat_req3_state_q[2]
    derat_req3_as <= derat_req3_state_q[1]
    derat_req3_epn <= derat_req3_epn_q
    derat_req3_thdid <= derat_req3_thdid_q
    derat_req3_emq <= derat_req3_emq_q
    derat_req3_valid <= derat_req3_valid_q
    derat_req3_nonspec <= derat_req3_nonspec_q
    derat_ex5_lpid <= derat_ex5_lpid_q
    derat_ex5_pid <= derat_ex5_pid_q
    derat_ex5_gs <= derat_ex5_state_q[2]
    derat_ex5_as <= derat_ex5_state_q[1]
    derat_ex5_epn <= derat_ex5_epn_q
    derat_ex5_thdid <= derat_ex5_thdid_q
    derat_ex5_valid <= derat_ex5_valid_q
    tlb_req_dbg_ierat_iu5_valid_q <= ierat_iu5_valid_q
    tlb_req_dbg_ierat_iu5_state_q <= ierat_iu5_state_q
    tlb_req_dbg_ierat_inptr_q <= ierat_inptr_q
    tlb_req_dbg_ierat_outptr_q <= ierat_outptr_q
    tlb_req_dbg_ierat_req_valid_q <= cat(ierat_req0_valid_q, ierat_req1_valid_q, ierat_req2_valid_q, ierat_req3_valid_q)
    tlb_req_dbg_ierat_req_nonspec_q <= cat(ierat_req0_nonspec_q, ierat_req1_nonspec_q, ierat_req2_nonspec_q, ierat_req3_nonspec_q)
    tlb_req_dbg_ierat_req_dup_q <= cat(ierat_req0_dup_q[0], ierat_req1_dup_q[0], ierat_req2_dup_q[0], ierat_req3_dup_q[0])
    tlb_req_dbg_derat_ex6_valid_q <= derat_ex6_valid_q
    tlb_req_dbg_derat_ex6_state_q <= derat_ex6_state_q
    tlb_req_dbg_derat_inptr_q <= derat_inptr_q
    tlb_req_dbg_derat_outptr_q <= derat_outptr_q
    tlb_req_dbg_derat_req_valid_q <= cat(derat_req0_valid_q, derat_req1_valid_q, derat_req2_valid_q, derat_req3_valid_q)
    tlb_req_dbg_derat_req_dup_q <= cat(derat_req0_dup_q[0], derat_req1_dup_q[0], derat_req2_dup_q[0], derat_req3_dup_q[0])
    _siv_146 = cat(
      ierat_req0_nonspec_latch_scout, ierat_req0_thdid_latch_scout, ierat_req0_epn_latch_scout,
      ierat_req0_state_latch_scout, ierat_req0_pid_latch_scout, ierat_req0_dup_latch_scout,
      ierat_req1_valid_latch_scout, ierat_req1_nonspec_latch_scout, ierat_req1_thdid_latch_scout,
      ierat_req1_epn_latch_scout, ierat_req1_state_latch_scout, ierat_req1_pid_latch_scout,
      ierat_req1_dup_latch_scout, ierat_req2_valid_latch_scout, ierat_req2_nonspec_latch_scout,
      ierat_req2_thdid_latch_scout, ierat_req2_epn_latch_scout, ierat_req2_state_latch_scout,
      ierat_req2_pid_latch_scout, ierat_req2_dup_latch_scout, ierat_req3_valid_latch_scout,
      ierat_req3_nonspec_latch_scout, ierat_req3_thdid_latch_scout, ierat_req3_epn_latch_scout,
      ierat_req3_state_latch_scout, ierat_req3_pid_latch_scout, ierat_req3_dup_latch_scout,
      ierat_inptr_latch_scout, ierat_outptr_latch_scout, tlb_seq_ierat_req_latch_scout,
      ierat_iu3_flush_latch_scout, xu_mm_ierat_flush_latch_scout, xu_mm_ierat_miss_latch_scout,
      ierat_iu3_valid_latch_scout, ierat_iu3_thdid_latch_scout, ierat_iu3_epn_latch_scout,
      ierat_iu3_state_latch_scout, ierat_iu3_pid_latch_scout, ierat_iu4_valid_latch_scout,
      ierat_iu4_thdid_latch_scout, ierat_iu4_epn_latch_scout, ierat_iu4_state_latch_scout,
      ierat_iu4_pid_latch_scout, ierat_iu5_valid_latch_scout, ierat_iu5_thdid_latch_scout,
      ierat_iu5_epn_latch_scout, ierat_iu5_state_latch_scout, ierat_iu5_pid_latch_scout,
      ierat_iu3_nonspec_latch_scout, ierat_iu4_nonspec_latch_scout, ierat_iu5_nonspec_latch_scout,
      derat_req0_valid_latch_scout, derat_req0_thdid_latch_scout, derat_req0_epn_latch_scout,
      derat_req0_state_latch_scout, derat_req0_ttype_latch_scout, derat_req0_pid_latch_scout,
      derat_req0_lpid_latch_scout, derat_req0_dup_latch_scout, derat_req1_valid_latch_scout,
      derat_req1_thdid_latch_scout, derat_req1_epn_latch_scout, derat_req1_state_latch_scout,
      derat_req1_ttype_latch_scout, derat_req1_pid_latch_scout, derat_req1_lpid_latch_scout,
      derat_req1_dup_latch_scout, derat_req2_valid_latch_scout, derat_req2_thdid_latch_scout,
      derat_req2_epn_latch_scout, derat_req2_state_latch_scout, derat_req2_ttype_latch_scout,
      derat_req2_pid_latch_scout, derat_req2_lpid_latch_scout, derat_req2_dup_latch_scout,
      derat_req3_valid_latch_scout, derat_req3_thdid_latch_scout, derat_req3_epn_latch_scout,
      derat_req3_state_latch_scout, derat_req3_ttype_latch_scout, derat_req3_pid_latch_scout,
      derat_req3_lpid_latch_scout, derat_req3_dup_latch_scout, derat_inptr_latch_scout,
      derat_outptr_latch_scout, tlb_seq_derat_req_latch_scout, derat_ex4_valid_latch_scout,
      derat_ex4_thdid_latch_scout, derat_ex4_epn_latch_scout, derat_ex4_state_latch_scout,
      derat_ex4_ttype_latch_scout, derat_ex4_pid_latch_scout, derat_ex4_lpid_latch_scout,
      derat_ex5_valid_latch_scout, derat_ex5_thdid_latch_scout, derat_ex5_epn_latch_scout,
      derat_ex5_state_latch_scout, derat_ex5_ttype_latch_scout, derat_ex5_pid_latch_scout,
      derat_ex5_lpid_latch_scout, derat_ex6_valid_latch_scout, derat_ex6_thdid_latch_scout,
      derat_ex6_epn_latch_scout, derat_ex6_state_latch_scout, derat_ex6_ttype_latch_scout,
      derat_ex6_pid_latch_scout, derat_ex6_lpid_latch_scout, derat_ex4_itag_latch_scout,
      derat_ex4_emq_latch_scout, derat_ex4_nonspec_latch_scout, derat_ex5_itag_latch_scout,
      derat_ex5_emq_latch_scout, derat_ex5_nonspec_latch_scout, derat_ex6_itag_latch_scout,
      derat_ex6_emq_latch_scout, derat_ex6_nonspec_latch_scout, derat_req0_itag_latch_scout,
      derat_req0_emq_latch_scout, derat_req0_nonspec_latch_scout, derat_req1_itag_latch_scout,
      derat_req1_emq_latch_scout, derat_req1_nonspec_latch_scout, derat_req2_itag_latch_scout,
      derat_req2_emq_latch_scout, derat_req2_nonspec_latch_scout, derat_req3_itag_latch_scout,
      derat_req3_emq_latch_scout, derat_req3_nonspec_latch_scout, spare_latch_scout
    )
    siv <= cat(_siv_146, ac_func_scan_in)
    ac_func_scan_out <= ierat_req0_valid_latch_scout
    ierat_req0_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req0_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req0_valid_latch_scin <= ierat_req0_nonspec_latch_scout
    ierat_req0_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req0_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req0_nonspec_latch_scin <= ierat_req0_thdid_latch_scout[3]
    ierat_req0_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req0_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req0_thdid_latch_scin <= cat(ierat_req0_thdid_latch_scout[2..0], ierat_req0_epn_latch_scout[51])
    ierat_req0_thdid_q <= ierat_req0_thdid_latch_dout
    ierat_req0_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req0_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req0_epn_latch_scin <= cat(ierat_req0_epn_latch_scout[50..0], ierat_req0_state_latch_scout[3])
    ierat_req0_epn_q <= ierat_req0_epn_latch_dout
    ierat_req0_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req0_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req0_state_latch_scin <= cat(ierat_req0_state_latch_scout[2..0], ierat_req0_pid_latch_scout[13])
    ierat_req0_state_q <= ierat_req0_state_latch_dout
    ierat_req0_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req0_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req0_pid_latch_scin <= cat(ierat_req0_pid_latch_scout[12..0], ierat_req0_dup_latch_scout[1])
    ierat_req0_pid_q <= ierat_req0_pid_latch_dout
    ierat_req0_dup_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req0_dup_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req0_dup_latch_scin <= cat(ierat_req0_dup_latch_scout[0], ierat_req1_valid_latch_scout)
    ierat_req1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req1_valid_latch_scin <= ierat_req1_nonspec_latch_scout
    ierat_req1_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req1_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req1_nonspec_latch_scin <= ierat_req1_thdid_latch_scout[3]
    ierat_req1_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req1_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req1_thdid_latch_scin <= cat(ierat_req1_thdid_latch_scout[2..0], ierat_req1_epn_latch_scout[51])
    ierat_req1_thdid_q <= ierat_req1_thdid_latch_dout
    ierat_req1_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req1_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req1_epn_latch_scin <= cat(ierat_req1_epn_latch_scout[50..0], ierat_req1_state_latch_scout[3])
    ierat_req1_epn_q <= ierat_req1_epn_latch_dout
    ierat_req1_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req1_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req1_state_latch_scin <= cat(ierat_req1_state_latch_scout[2..0], ierat_req1_pid_latch_scout[13])
    ierat_req1_state_q <= ierat_req1_state_latch_dout
    ierat_req1_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req1_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req1_pid_latch_scin <= cat(ierat_req1_pid_latch_scout[12..0], ierat_req1_dup_latch_scout[1])
    ierat_req1_pid_q <= ierat_req1_pid_latch_dout
    ierat_req1_dup_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req1_dup_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req1_dup_latch_scin <= cat(ierat_req1_dup_latch_scout[0], ierat_req2_valid_latch_scout)
    ierat_req2_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req2_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req2_valid_latch_scin <= ierat_req2_nonspec_latch_scout
    ierat_req2_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req2_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req2_nonspec_latch_scin <= ierat_req2_thdid_latch_scout[3]
    ierat_req2_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req2_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req2_thdid_latch_scin <= cat(ierat_req2_thdid_latch_scout[2..0], ierat_req2_epn_latch_scout[51])
    ierat_req2_thdid_q <= ierat_req2_thdid_latch_dout
    ierat_req2_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req2_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req2_epn_latch_scin <= cat(ierat_req2_epn_latch_scout[50..0], ierat_req2_state_latch_scout[3])
    ierat_req2_epn_q <= ierat_req2_epn_latch_dout
    ierat_req2_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req2_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req2_state_latch_scin <= cat(ierat_req2_state_latch_scout[2..0], ierat_req2_pid_latch_scout[13])
    ierat_req2_state_q <= ierat_req2_state_latch_dout
    ierat_req2_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req2_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req2_pid_latch_scin <= cat(ierat_req2_pid_latch_scout[12..0], ierat_req2_dup_latch_scout[1])
    ierat_req2_pid_q <= ierat_req2_pid_latch_dout
    ierat_req2_dup_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req2_dup_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req2_dup_latch_scin <= cat(ierat_req2_dup_latch_scout[0], ierat_req3_valid_latch_scout)
    ierat_req3_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req3_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req3_valid_latch_scin <= ierat_req3_nonspec_latch_scout
    ierat_req3_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req3_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req3_nonspec_latch_scin <= ierat_req3_thdid_latch_scout[3]
    ierat_req3_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req3_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req3_thdid_latch_scin <= cat(ierat_req3_thdid_latch_scout[2..0], ierat_req3_epn_latch_scout[51])
    ierat_req3_thdid_q <= ierat_req3_thdid_latch_dout
    ierat_req3_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req3_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req3_epn_latch_scin <= cat(ierat_req3_epn_latch_scout[50..0], ierat_req3_state_latch_scout[3])
    ierat_req3_epn_q <= ierat_req3_epn_latch_dout
    ierat_req3_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req3_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req3_state_latch_scin <= cat(ierat_req3_state_latch_scout[2..0], ierat_req3_pid_latch_scout[13])
    ierat_req3_state_q <= ierat_req3_state_latch_dout
    ierat_req3_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req3_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req3_pid_latch_scin <= cat(ierat_req3_pid_latch_scout[12..0], ierat_req3_dup_latch_scout[1])
    ierat_req3_pid_q <= ierat_req3_pid_latch_dout
    ierat_req3_dup_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_req3_dup_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_req3_dup_latch_scin <= cat(ierat_req3_dup_latch_scout[0], ierat_inptr_latch_scout[1])
    ierat_inptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_inptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_inptr_latch_scin <= cat(ierat_inptr_latch_scout[0], ierat_outptr_latch_scout[1])
    ierat_outptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_outptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_outptr_latch_scin <= cat(ierat_outptr_latch_scout[0], tlb_seq_ierat_req_latch_scout)
    ierat_iu3_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu3_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu3_flush_latch_scin <= cat(ierat_iu3_flush_latch_scout[2..0], xu_mm_ierat_flush_latch_scout[3])
    tlb_seq_ierat_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_seq_ierat_req_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_seq_ierat_req_latch_scin <= ierat_iu3_flush_latch_scout[3]
    xu_mm_ierat_flush_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_mm_ierat_flush_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_mm_ierat_flush_latch_scin <= cat(xu_mm_ierat_flush_latch_scout[2..0], xu_mm_ierat_miss_latch_scout[3])
    xu_mm_ierat_miss_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    xu_mm_ierat_miss_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    xu_mm_ierat_miss_latch_scin <= cat(xu_mm_ierat_miss_latch_scout[2..0], ierat_iu3_valid_latch_scout)
    ierat_iu3_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu3_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu3_valid_latch_scin <= ierat_iu3_thdid_latch_scout[3]
    ierat_iu3_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu3_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu3_thdid_latch_scin <= cat(ierat_iu3_thdid_latch_scout[2..0], ierat_iu3_epn_latch_scout[51])
    ierat_iu3_thdid_q <= ierat_iu3_thdid_latch_dout
    ierat_iu3_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu3_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu3_epn_latch_scin <= cat(ierat_iu3_epn_latch_scout[50..0], ierat_iu3_state_latch_scout[3])
    ierat_iu3_epn_q <= ierat_iu3_epn_latch_dout
    ierat_iu3_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu3_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu3_state_latch_scin <= cat(ierat_iu3_state_latch_scout[2..0], ierat_iu3_pid_latch_scout[13])
    ierat_iu3_state_q <= ierat_iu3_state_latch_dout
    ierat_iu3_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu3_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu3_pid_latch_scin <= cat(ierat_iu3_pid_latch_scout[12..0], ierat_iu4_valid_latch_scout)
    ierat_iu3_pid_q <= ierat_iu3_pid_latch_dout
    ierat_iu3_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu3_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu3_nonspec_latch_scin <= ierat_iu4_nonspec_latch_scout
    ierat_iu4_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu4_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu4_valid_latch_scin <= ierat_iu4_thdid_latch_scout[3]
    ierat_iu4_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu4_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu4_thdid_latch_scin <= cat(ierat_iu4_thdid_latch_scout[2..0], ierat_iu4_epn_latch_scout[51])
    ierat_iu4_thdid_q <= ierat_iu4_thdid_latch_dout
    ierat_iu4_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu4_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu4_epn_latch_scin <= cat(ierat_iu4_epn_latch_scout[50..0], ierat_iu4_state_latch_scout[3])
    ierat_iu4_epn_q <= ierat_iu4_epn_latch_dout
    ierat_iu4_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu4_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu4_state_latch_scin <= cat(ierat_iu4_state_latch_scout[2..0], ierat_iu4_pid_latch_scout[13])
    ierat_iu4_state_q <= ierat_iu4_state_latch_dout
    ierat_iu4_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu4_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu4_pid_latch_scin <= cat(ierat_iu4_pid_latch_scout[12..0], ierat_iu5_valid_latch_scout)
    ierat_iu4_pid_q <= ierat_iu4_pid_latch_dout
    ierat_iu4_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu4_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu4_nonspec_latch_scin <= ierat_iu5_nonspec_latch_scout
    ierat_iu5_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu5_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu5_valid_latch_scin <= ierat_iu5_thdid_latch_scout[3]
    ierat_iu5_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu5_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu5_thdid_latch_scin <= cat(ierat_iu5_thdid_latch_scout[2..0], ierat_iu5_epn_latch_scout[51])
    ierat_iu5_thdid_q <= ierat_iu5_thdid_latch_dout
    ierat_iu5_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu5_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu5_epn_latch_scin <= cat(ierat_iu5_epn_latch_scout[50..0], ierat_iu5_state_latch_scout[3])
    ierat_iu5_epn_q <= ierat_iu5_epn_latch_dout
    ierat_iu5_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu5_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu5_state_latch_scin <= cat(ierat_iu5_state_latch_scout[2..0], ierat_iu5_pid_latch_scout[13])
    ierat_iu5_state_q <= ierat_iu5_state_latch_dout
    ierat_iu5_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu5_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu5_pid_latch_scin <= cat(ierat_iu5_pid_latch_scout[12..0], ierat_iu3_nonspec_latch_scout)
    ierat_iu5_pid_q <= ierat_iu5_pid_latch_dout
    ierat_iu5_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    ierat_iu5_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    ierat_iu5_nonspec_latch_scin <= derat_req0_valid_latch_scout
    derat_req0_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_valid_latch_scin <= derat_req0_thdid_latch_scout[3]
    derat_req0_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_thdid_latch_scin <= cat(derat_req0_thdid_latch_scout[2..0], derat_req0_epn_latch_scout[51])
    derat_req0_thdid_q <= derat_req0_thdid_latch_dout
    derat_req0_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_epn_latch_scin <= cat(derat_req0_epn_latch_scout[50..0], derat_req0_state_latch_scout[3])
    derat_req0_epn_q <= derat_req0_epn_latch_dout
    derat_req0_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_state_latch_scin <= cat(derat_req0_state_latch_scout[2..0], derat_req0_ttype_latch_scout[1])
    derat_req0_state_q <= derat_req0_state_latch_dout
    derat_req0_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_ttype_latch_scin <= cat(derat_req0_ttype_latch_scout[0], derat_req0_pid_latch_scout[13])
    derat_req0_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_pid_latch_scin <= cat(derat_req0_pid_latch_scout[12..0], derat_req0_lpid_latch_scout[7])
    derat_req0_pid_q <= derat_req0_pid_latch_dout
    derat_req0_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_lpid_latch_scin <= cat(derat_req0_lpid_latch_scout[6..0], derat_req0_dup_latch_scout[1])
    derat_req0_lpid_q <= derat_req0_lpid_latch_dout
    derat_req0_dup_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_dup_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_dup_latch_scin <= cat(derat_req0_dup_latch_scout[0], derat_req1_valid_latch_scout)
    derat_req0_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_itag_latch_scin <= cat(derat_req0_itag_latch_scout[5..0], derat_req0_emq_latch_scout[3])
    derat_req0_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_emq_latch_scin <= cat(derat_req0_emq_latch_scout[2..0], derat_req0_nonspec_latch_scout)
    derat_req0_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req0_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req0_nonspec_latch_scin <= derat_req1_itag_latch_scout[6]
    derat_req1_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_valid_latch_scin <= derat_req1_thdid_latch_scout[3]
    derat_req1_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_thdid_latch_scin <= cat(derat_req1_thdid_latch_scout[2..0], derat_req1_epn_latch_scout[51])
    derat_req1_thdid_q <= derat_req1_thdid_latch_dout
    derat_req1_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_epn_latch_scin <= cat(derat_req1_epn_latch_scout[50..0], derat_req1_state_latch_scout[3])
    derat_req1_epn_q <= derat_req1_epn_latch_dout
    derat_req1_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_state_latch_scin <= cat(derat_req1_state_latch_scout[2..0], derat_req1_ttype_latch_scout[1])
    derat_req1_state_q <= derat_req1_state_latch_dout
    derat_req1_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_ttype_latch_scin <= cat(derat_req1_ttype_latch_scout[0], derat_req1_pid_latch_scout[13])
    derat_req1_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_pid_latch_scin <= cat(derat_req1_pid_latch_scout[12..0], derat_req1_lpid_latch_scout[7])
    derat_req1_pid_q <= derat_req1_pid_latch_dout
    derat_req1_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_lpid_latch_scin <= cat(derat_req1_lpid_latch_scout[6..0], derat_req1_dup_latch_scout[1])
    derat_req1_lpid_q <= derat_req1_lpid_latch_dout
    derat_req1_dup_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_dup_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_dup_latch_scin <= cat(derat_req1_dup_latch_scout[0], derat_req2_valid_latch_scout)
    derat_req1_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_itag_latch_scin <= cat(derat_req1_itag_latch_scout[5..0], derat_req1_emq_latch_scout[3])
    derat_req1_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_emq_latch_scin <= cat(derat_req1_emq_latch_scout[2..0], derat_req1_nonspec_latch_scout)
    derat_req1_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req1_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req1_nonspec_latch_scin <= derat_req2_itag_latch_scout[6]
    derat_req2_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_valid_latch_scin <= derat_req2_thdid_latch_scout[3]
    derat_req2_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_thdid_latch_scin <= cat(derat_req2_thdid_latch_scout[2..0], derat_req2_epn_latch_scout[51])
    derat_req2_thdid_q <= derat_req2_thdid_latch_dout
    derat_req2_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_epn_latch_scin <= cat(derat_req2_epn_latch_scout[50..0], derat_req2_state_latch_scout[3])
    derat_req2_epn_q <= derat_req2_epn_latch_dout
    derat_req2_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_state_latch_scin <= cat(derat_req2_state_latch_scout[2..0], derat_req2_ttype_latch_scout[1])
    derat_req2_state_q <= derat_req2_state_latch_dout
    derat_req2_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_ttype_latch_scin <= cat(derat_req2_ttype_latch_scout[0], derat_req2_pid_latch_scout[13])
    derat_req2_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_pid_latch_scin <= cat(derat_req2_pid_latch_scout[12..0], derat_req2_lpid_latch_scout[7])
    derat_req2_pid_q <= derat_req2_pid_latch_dout
    derat_req2_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_lpid_latch_scin <= cat(derat_req2_lpid_latch_scout[6..0], derat_req2_dup_latch_scout[1])
    derat_req2_lpid_q <= derat_req2_lpid_latch_dout
    derat_req2_dup_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_dup_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_dup_latch_scin <= cat(derat_req2_dup_latch_scout[0], derat_req3_valid_latch_scout)
    derat_req2_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_itag_latch_scin <= cat(derat_req2_itag_latch_scout[5..0], derat_req2_emq_latch_scout[3])
    derat_req2_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_emq_latch_scin <= cat(derat_req2_emq_latch_scout[2..0], derat_req2_nonspec_latch_scout)
    derat_req2_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req2_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req2_nonspec_latch_scin <= derat_req3_itag_latch_scout[6]
    derat_req3_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_valid_latch_scin <= derat_req3_thdid_latch_scout[3]
    derat_req3_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_thdid_latch_scin <= cat(derat_req3_thdid_latch_scout[2..0], derat_req3_epn_latch_scout[51])
    derat_req3_thdid_q <= derat_req3_thdid_latch_dout
    derat_req3_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_epn_latch_scin <= cat(derat_req3_epn_latch_scout[50..0], derat_req3_state_latch_scout[3])
    derat_req3_epn_q <= derat_req3_epn_latch_dout
    derat_req3_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_state_latch_scin <= cat(derat_req3_state_latch_scout[2..0], derat_req3_ttype_latch_scout[1])
    derat_req3_state_q <= derat_req3_state_latch_dout
    derat_req3_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_ttype_latch_scin <= cat(derat_req3_ttype_latch_scout[0], derat_req3_pid_latch_scout[13])
    derat_req3_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_pid_latch_scin <= cat(derat_req3_pid_latch_scout[12..0], derat_req3_lpid_latch_scout[7])
    derat_req3_pid_q <= derat_req3_pid_latch_dout
    derat_req3_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_lpid_latch_scin <= cat(derat_req3_lpid_latch_scout[6..0], derat_req3_dup_latch_scout[1])
    derat_req3_lpid_q <= derat_req3_lpid_latch_dout
    derat_req3_dup_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_dup_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_dup_latch_scin <= cat(derat_req3_dup_latch_scout[0], derat_inptr_latch_scout[1])
    derat_req3_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_itag_latch_scin <= cat(derat_req3_itag_latch_scout[5..0], derat_req3_emq_latch_scout[3])
    derat_req3_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_emq_latch_scin <= cat(derat_req3_emq_latch_scout[2..0], derat_req3_nonspec_latch_scout)
    derat_req3_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_req3_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_req3_nonspec_latch_scin <= spare_latch_scout[31]
    derat_inptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_inptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_inptr_latch_scin <= cat(derat_inptr_latch_scout[0], derat_outptr_latch_scout[1])
    derat_outptr_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_outptr_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_outptr_latch_scin <= cat(derat_outptr_latch_scout[0], tlb_seq_derat_req_latch_scout)
    tlb_seq_derat_req_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    tlb_seq_derat_req_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    tlb_seq_derat_req_latch_scin <= derat_ex4_valid_latch_scout
    derat_ex4_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_valid_latch_scin <= derat_ex4_thdid_latch_scout[3]
    derat_ex4_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_thdid_latch_scin <= cat(derat_ex4_thdid_latch_scout[2..0], derat_ex4_epn_latch_scout[51])
    derat_ex4_thdid_q <= derat_ex4_thdid_latch_dout
    derat_ex4_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_epn_latch_scin <= cat(derat_ex4_epn_latch_scout[50..0], derat_ex4_state_latch_scout[3])
    derat_ex4_epn_q <= derat_ex4_epn_latch_dout
    derat_ex4_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_state_latch_scin <= cat(derat_ex4_state_latch_scout[2..0], derat_ex4_ttype_latch_scout[1])
    derat_ex4_state_q <= derat_ex4_state_latch_dout
    derat_ex4_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_ttype_latch_scin <= cat(derat_ex4_ttype_latch_scout[0], derat_ex4_pid_latch_scout[13])
    derat_ex4_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_pid_latch_scin <= cat(derat_ex4_pid_latch_scout[12..0], derat_ex4_lpid_latch_scout[7])
    derat_ex4_pid_q <= derat_ex4_pid_latch_dout
    derat_ex4_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_lpid_latch_scin <= cat(derat_ex4_lpid_latch_scout[6..0], derat_ex5_valid_latch_scout)
    derat_ex4_lpid_q <= derat_ex4_lpid_latch_dout
    derat_ex4_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_itag_latch_scin <= cat(derat_ex4_itag_latch_scout[5..0], derat_ex4_emq_latch_scout[3])
    derat_ex4_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_emq_latch_scin <= cat(derat_ex4_emq_latch_scout[2..0], derat_ex4_nonspec_latch_scout)
    derat_ex4_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex4_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex4_nonspec_latch_scin <= derat_ex5_itag_latch_scout[6]
    derat_ex5_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_valid_latch_scin <= derat_ex5_thdid_latch_scout[3]
    derat_ex5_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_thdid_latch_scin <= cat(derat_ex5_thdid_latch_scout[2..0], derat_ex5_epn_latch_scout[51])
    derat_ex5_thdid_q <= derat_ex5_thdid_latch_dout
    derat_ex5_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_epn_latch_scin <= cat(derat_ex5_epn_latch_scout[50..0], derat_ex5_state_latch_scout[3])
    derat_ex5_epn_q <= derat_ex5_epn_latch_dout
    derat_ex5_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_state_latch_scin <= cat(derat_ex5_state_latch_scout[2..0], derat_ex5_ttype_latch_scout[1])
    derat_ex5_state_q <= derat_ex5_state_latch_dout
    derat_ex5_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_ttype_latch_scin <= cat(derat_ex5_ttype_latch_scout[0], derat_ex5_pid_latch_scout[13])
    derat_ex5_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_pid_latch_scin <= cat(derat_ex5_pid_latch_scout[12..0], derat_ex5_lpid_latch_scout[7])
    derat_ex5_pid_q <= derat_ex5_pid_latch_dout
    derat_ex5_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_lpid_latch_scin <= cat(derat_ex5_lpid_latch_scout[6..0], derat_ex6_valid_latch_scout)
    derat_ex5_lpid_q <= derat_ex5_lpid_latch_dout
    derat_ex5_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_itag_latch_scin <= cat(derat_ex5_itag_latch_scout[5..0], derat_ex5_emq_latch_scout[3])
    derat_ex5_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_emq_latch_scin <= cat(derat_ex5_emq_latch_scout[2..0], derat_ex5_nonspec_latch_scout)
    derat_ex5_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex5_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex5_nonspec_latch_scin <= derat_ex6_itag_latch_scout[6]
    derat_ex6_valid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_valid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_valid_latch_scin <= derat_ex6_thdid_latch_scout[3]
    derat_ex6_thdid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_thdid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_thdid_latch_scin <= cat(derat_ex6_thdid_latch_scout[2..0], derat_ex6_epn_latch_scout[51])
    derat_ex6_thdid_q <= derat_ex6_thdid_latch_dout
    derat_ex6_epn_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_epn_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_epn_latch_scin <= cat(derat_ex6_epn_latch_scout[50..0], derat_ex6_state_latch_scout[3])
    derat_ex6_epn_q <= derat_ex6_epn_latch_dout
    derat_ex6_state_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_state_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_state_latch_scin <= cat(derat_ex6_state_latch_scout[2..0], derat_ex6_ttype_latch_scout[1])
    derat_ex6_state_q <= derat_ex6_state_latch_dout
    derat_ex6_ttype_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_ttype_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_ttype_latch_scin <= cat(derat_ex6_ttype_latch_scout[0], derat_ex6_pid_latch_scout[13])
    derat_ex6_pid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_pid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_pid_latch_scin <= cat(derat_ex6_pid_latch_scout[12..0], derat_ex6_lpid_latch_scout[7])
    derat_ex6_pid_q <= derat_ex6_pid_latch_dout
    derat_ex6_lpid_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_lpid_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_lpid_latch_scin <= cat(derat_ex6_lpid_latch_scout[6..0], derat_ex4_itag_latch_scout[6])
    derat_ex6_lpid_q <= derat_ex6_lpid_latch_dout
    derat_ex6_itag_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_itag_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_itag_latch_scin <= cat(derat_ex6_itag_latch_scout[5..0], derat_ex6_emq_latch_scout[3])
    derat_ex6_emq_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_emq_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_emq_latch_scin <= cat(derat_ex6_emq_latch_scout[2..0], derat_ex6_nonspec_latch_scout)
    derat_ex6_nonspec_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    derat_ex6_nonspec_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    derat_ex6_nonspec_latch_scin <= derat_req0_itag_latch_scout[6]
    spare_latch_delay_lclkr <= lcb_delay_lclkr_dc[4]
    spare_latch_mpw1_b <= lcb_mpw1_dc_b[4]
    spare_latch_scin <= cat(spare_latch_scout[30..0], ac_func_scan_in)
    perv_2to1_reg_din <= cat(pc_func_sl_thold_2, pc_func_slp_sl_thold_2, pc_sg_2)
    pc_sg_1 <= perv_2to1_reg_q[0]
    pc_func_slp_sl_thold_1 <= perv_2to1_reg_q[1]
    pc_func_sl_thold_1 <= perv_2to1_reg_q[2]
    perv_1to0_reg_din <= cat(pc_func_sl_thold_1, pc_func_slp_sl_thold_1, pc_sg_1)
    pc_sg_0 <= perv_1to0_reg_q[0]
    pc_func_slp_sl_thold_0 <= perv_1to0_reg_q[1]
    pc_func_sl_thold_0 <= perv_1to0_reg_q[2]
    _ierat_req0_dup_d_0_0_147 = (((ierat_req0_valid_q == lit(1, width: 1)) & (ierat_req0_dup_q[0] == lit(0, width: 1))) & (tlb_cmp_ierat_dup_val[2] == lit(0, width: 1)))
    _ierat_req0_dup_d_0_0_148 = mux((_ierat_req0_dup_d_0_0_147 & (tlb_cmp_ierat_dup_val[1] == lit(1, width: 1))), tlb_cmp_ierat_dup_val[6], ierat_req0_dup_q[0])
    ierat_req0_dup_d_0_0 <= mux(_ierat_req0_valid_d_58, lit(0, width: 1), mux(_ierat_req0_thdid_d_62, tlb_cmp_ierat_dup_val[0], _ierat_req0_dup_d_0_0_148))
    ierat_req0_dup_d <= cat(lit(0, width: 1), ierat_req0_dup_d_0_0)
    _ierat_req1_dup_d_0_0_149 = (((ierat_req1_valid_q == lit(1, width: 1)) & (ierat_req1_dup_q[0] == lit(0, width: 1))) & (tlb_cmp_ierat_dup_val[2] == lit(0, width: 1)))
    _ierat_req1_dup_d_0_0_150 = mux((_ierat_req1_dup_d_0_0_149 & (tlb_cmp_ierat_dup_val[1] == lit(1, width: 1))), tlb_cmp_ierat_dup_val[5], ierat_req1_dup_q[0])
    ierat_req1_dup_d_0_0 <= mux(_ierat_req1_valid_d_64, lit(0, width: 1), mux(_ierat_req1_thdid_d_68, tlb_cmp_ierat_dup_val[0], _ierat_req1_dup_d_0_0_150))
    ierat_req1_dup_d <= cat(lit(0, width: 1), ierat_req1_dup_d_0_0)
    _ierat_req2_dup_d_0_0_151 = (((ierat_req2_valid_q == lit(1, width: 1)) & (ierat_req2_dup_q[0] == lit(0, width: 1))) & (tlb_cmp_ierat_dup_val[2] == lit(0, width: 1)))
    _ierat_req2_dup_d_0_0_152 = mux((_ierat_req2_dup_d_0_0_151 & (tlb_cmp_ierat_dup_val[1] == lit(1, width: 1))), tlb_cmp_ierat_dup_val[4], ierat_req2_dup_q[0])
    ierat_req2_dup_d_0_0 <= mux(_ierat_req2_valid_d_70, lit(0, width: 1), mux(_ierat_req2_thdid_d_74, tlb_cmp_ierat_dup_val[0], _ierat_req2_dup_d_0_0_152))
    ierat_req2_dup_d <= cat(lit(0, width: 1), ierat_req2_dup_d_0_0)
    _ierat_req3_dup_d_0_0_153 = (((ierat_req3_valid_q == lit(1, width: 1)) & (ierat_req3_dup_q[0] == lit(0, width: 1))) & (tlb_cmp_ierat_dup_val[2] == lit(0, width: 1)))
    _ierat_req3_dup_d_0_0_154 = mux((_ierat_req3_dup_d_0_0_153 & (tlb_cmp_ierat_dup_val[1] == lit(1, width: 1))), tlb_cmp_ierat_dup_val[3], ierat_req3_dup_q[0])
    ierat_req3_dup_d_0_0 <= mux(_ierat_req3_valid_d_76, lit(0, width: 1), mux(_ierat_req3_thdid_d_80, tlb_cmp_ierat_dup_val[0], _ierat_req3_dup_d_0_0_154))
    ierat_req3_dup_d <= cat(lit(0, width: 1), ierat_req3_dup_d_0_0)
    _derat_req0_dup_d_0_0_155 = (((derat_req0_valid_q == lit(1, width: 1)) & (derat_req0_dup_q[0] == lit(0, width: 1))) & (tlb_cmp_derat_dup_val[2] == lit(0, width: 1)))
    _derat_req0_dup_d_0_0_156 = mux((_derat_req0_dup_d_0_0_155 & (tlb_cmp_derat_dup_val[1] == lit(1, width: 1))), tlb_cmp_derat_dup_val[6], derat_req0_dup_q[0])
    derat_req0_dup_d_0_0 <= mux(_derat_req0_valid_d_127, lit(0, width: 1), mux(_derat_req0_valid_d_126, tlb_cmp_derat_dup_val[0], _derat_req0_dup_d_0_0_156))
    derat_req0_dup_d <= cat(lit(0, width: 1), derat_req0_dup_d_0_0)
    _derat_req1_dup_d_0_0_157 = (((derat_req1_valid_q == lit(1, width: 1)) & (derat_req1_dup_q[0] == lit(0, width: 1))) & (tlb_cmp_derat_dup_val[2] == lit(0, width: 1)))
    _derat_req1_dup_d_0_0_158 = mux((_derat_req1_dup_d_0_0_157 & (tlb_cmp_derat_dup_val[1] == lit(1, width: 1))), tlb_cmp_derat_dup_val[5], derat_req1_dup_q[0])
    derat_req1_dup_d_0_0 <= mux(_derat_req1_valid_d_132, lit(0, width: 1), mux(_derat_req1_valid_d_131, tlb_cmp_derat_dup_val[0], _derat_req1_dup_d_0_0_158))
    derat_req1_dup_d <= cat(lit(0, width: 1), derat_req1_dup_d_0_0)
    _derat_req2_dup_d_0_0_159 = (((derat_req2_valid_q == lit(1, width: 1)) & (derat_req2_dup_q[0] == lit(0, width: 1))) & (tlb_cmp_derat_dup_val[2] == lit(0, width: 1)))
    _derat_req2_dup_d_0_0_160 = mux((_derat_req2_dup_d_0_0_159 & (tlb_cmp_derat_dup_val[1] == lit(1, width: 1))), tlb_cmp_derat_dup_val[4], derat_req2_dup_q[0])
    derat_req2_dup_d_0_0 <= mux(_derat_req2_valid_d_137, lit(0, width: 1), mux(_derat_req2_valid_d_136, tlb_cmp_derat_dup_val[0], _derat_req2_dup_d_0_0_160))
    derat_req2_dup_d <= cat(lit(0, width: 1), derat_req2_dup_d_0_0)
    _derat_req3_dup_d_0_0_161 = (((derat_req3_valid_q == lit(1, width: 1)) & (derat_req3_dup_q[0] == lit(0, width: 1))) & (tlb_cmp_derat_dup_val[2] == lit(0, width: 1)))
    _derat_req3_dup_d_0_0_162 = mux((_derat_req3_dup_d_0_0_161 & (tlb_cmp_derat_dup_val[1] == lit(1, width: 1))), tlb_cmp_derat_dup_val[3], derat_req3_dup_q[0])
    derat_req3_dup_d_0_0 <= mux(_derat_req3_valid_d_142, lit(0, width: 1), mux(_derat_req3_valid_d_141, tlb_cmp_derat_dup_val[0], _derat_req3_dup_d_0_0_162))
    derat_req3_dup_d <= cat(lit(0, width: 1), derat_req3_dup_d_0_0)
    tlb_req_dbg_ierat_iu5_thdid_0_0 <= (ierat_iu5_thdid_q[2] | ierat_iu5_thdid_q[0])
    tlb_req_dbg_ierat_iu5_thdid_1_1 <= (ierat_iu5_thdid_q[1] | ierat_iu5_thdid_q[0])
    tlb_req_dbg_ierat_iu5_thdid <= cat(tlb_req_dbg_ierat_iu5_thdid_1_1, tlb_req_dbg_ierat_iu5_thdid_0_0)
    tlb_req_dbg_ierat_req_thdid_0_0 <= (ierat_req3_thdid_q[2] | ierat_req3_thdid_q[0])
    tlb_req_dbg_ierat_req_thdid_1_1 <= (ierat_req3_thdid_q[1] | ierat_req3_thdid_q[0])
    tlb_req_dbg_ierat_req_thdid_2_2 <= (ierat_req2_thdid_q[2] | ierat_req2_thdid_q[0])
    tlb_req_dbg_ierat_req_thdid_3_3 <= (ierat_req2_thdid_q[1] | ierat_req2_thdid_q[0])
    tlb_req_dbg_ierat_req_thdid_4_4 <= (ierat_req1_thdid_q[2] | ierat_req1_thdid_q[0])
    tlb_req_dbg_ierat_req_thdid_5_5 <= (ierat_req1_thdid_q[1] | ierat_req1_thdid_q[0])
    tlb_req_dbg_ierat_req_thdid_6_6 <= (ierat_req0_thdid_q[2] | ierat_req0_thdid_q[0])
    tlb_req_dbg_ierat_req_thdid_7_7 <= (ierat_req0_thdid_q[1] | ierat_req0_thdid_q[0])
    tlb_req_dbg_ierat_req_thdid <= cat(
      tlb_req_dbg_ierat_req_thdid_7_7, tlb_req_dbg_ierat_req_thdid_6_6,
      tlb_req_dbg_ierat_req_thdid_5_5, tlb_req_dbg_ierat_req_thdid_4_4,
      tlb_req_dbg_ierat_req_thdid_3_3, tlb_req_dbg_ierat_req_thdid_2_2,
      tlb_req_dbg_ierat_req_thdid_1_1, tlb_req_dbg_ierat_req_thdid_0_0
    )
    tlb_req_dbg_derat_ex6_thdid_0_0 <= (derat_ex6_thdid_q[2] | derat_ex6_thdid_q[0])
    tlb_req_dbg_derat_ex6_thdid_1_1 <= (derat_ex6_thdid_q[1] | derat_ex6_thdid_q[0])
    tlb_req_dbg_derat_ex6_thdid <= cat(tlb_req_dbg_derat_ex6_thdid_1_1, tlb_req_dbg_derat_ex6_thdid_0_0)
    tlb_req_dbg_derat_req_thdid_0_0 <= (derat_req3_thdid_q[2] | derat_req3_thdid_q[0])
    tlb_req_dbg_derat_req_thdid_1_1 <= (derat_req3_thdid_q[1] | derat_req3_thdid_q[0])
    tlb_req_dbg_derat_req_thdid_2_2 <= (derat_req2_thdid_q[2] | derat_req2_thdid_q[0])
    tlb_req_dbg_derat_req_thdid_3_3 <= (derat_req2_thdid_q[1] | derat_req2_thdid_q[0])
    tlb_req_dbg_derat_req_thdid_4_4 <= (derat_req1_thdid_q[2] | derat_req1_thdid_q[0])
    tlb_req_dbg_derat_req_thdid_5_5 <= (derat_req1_thdid_q[1] | derat_req1_thdid_q[0])
    tlb_req_dbg_derat_req_thdid_6_6 <= (derat_req0_thdid_q[2] | derat_req0_thdid_q[0])
    tlb_req_dbg_derat_req_thdid_7_7 <= (derat_req0_thdid_q[1] | derat_req0_thdid_q[0])
    tlb_req_dbg_derat_req_thdid <= cat(
      tlb_req_dbg_derat_req_thdid_7_7, tlb_req_dbg_derat_req_thdid_6_6,
      tlb_req_dbg_derat_req_thdid_5_5, tlb_req_dbg_derat_req_thdid_4_4,
      tlb_req_dbg_derat_req_thdid_3_3, tlb_req_dbg_derat_req_thdid_2_2,
      tlb_req_dbg_derat_req_thdid_1_1, tlb_req_dbg_derat_req_thdid_0_0
    )
    tlb_req_dbg_derat_req_ttype_q <= cat(derat_req0_ttype_q, derat_req1_ttype_q, derat_req2_ttype_q, derat_req3_ttype_q)
    unused_dc_0_0 <= reduce_or(xu_mm_ex5_flush)
    unused_dc_1_1 <= reduce_or(xu_mm_ex4_flush)
    unused_dc_2_2 <= reduce_or(xu_ex3_flush)
    unused_dc_3_3 <= reduce_or(xu_mm_ierat_miss_q)
    unused_dc_9_9 <= reduce_or(ierat_req_pid_mux)
    unused_dc_15_15 <= reduce_or(lcb_mpw1_dc_b[3..0])
    unused_dc_16_16 <= reduce_or(lcb_delay_lclkr_dc[3..0])
    unused_dc <= cat(
      unused_dc_16_16, unused_dc_15_15, pc_func_sl_force, pc_func_sl_thold_0_b, tc_scan_dis_dc_b,
      tc_scan_diag_dc, tc_lbist_en_dc, unused_dc_9_9, lit(0, width: 1), lit(0, width: 1),
      tlb_seq_ierat_done, tlb_seq_derat_done, mmucr2_act_override, unused_dc_3_3, unused_dc_2_2,
      unused_dc_1_1, unused_dc_0_0
    )
    sov <= cat(
      ierat_req0_valid_latch_scout, ierat_req0_nonspec_latch_scout, ierat_req0_thdid_latch_scout,
      ierat_req0_epn_latch_scout, ierat_req0_state_latch_scout, ierat_req0_pid_latch_scout,
      ierat_req0_dup_latch_scout, ierat_req1_valid_latch_scout, ierat_req1_nonspec_latch_scout,
      ierat_req1_thdid_latch_scout, ierat_req1_epn_latch_scout, ierat_req1_state_latch_scout,
      ierat_req1_pid_latch_scout, ierat_req1_dup_latch_scout, ierat_req2_valid_latch_scout,
      ierat_req2_nonspec_latch_scout, ierat_req2_thdid_latch_scout, ierat_req2_epn_latch_scout,
      ierat_req2_state_latch_scout, ierat_req2_pid_latch_scout, ierat_req2_dup_latch_scout,
      ierat_req3_valid_latch_scout, ierat_req3_nonspec_latch_scout, ierat_req3_thdid_latch_scout,
      ierat_req3_epn_latch_scout, ierat_req3_state_latch_scout, ierat_req3_pid_latch_scout,
      ierat_req3_dup_latch_scout, ierat_inptr_latch_scout, ierat_outptr_latch_scout,
      tlb_seq_ierat_req_latch_scout, ierat_iu3_flush_latch_scout, xu_mm_ierat_flush_latch_scout,
      xu_mm_ierat_miss_latch_scout, ierat_iu3_valid_latch_scout, ierat_iu3_thdid_latch_scout,
      ierat_iu3_epn_latch_scout, ierat_iu3_state_latch_scout, ierat_iu3_pid_latch_scout,
      ierat_iu4_valid_latch_scout, ierat_iu4_thdid_latch_scout, ierat_iu4_epn_latch_scout,
      ierat_iu4_state_latch_scout, ierat_iu4_pid_latch_scout, ierat_iu5_valid_latch_scout,
      ierat_iu5_thdid_latch_scout, ierat_iu5_epn_latch_scout, ierat_iu5_state_latch_scout,
      ierat_iu5_pid_latch_scout, ierat_iu3_nonspec_latch_scout, ierat_iu4_nonspec_latch_scout,
      ierat_iu5_nonspec_latch_scout, derat_req0_valid_latch_scout, derat_req0_thdid_latch_scout,
      derat_req0_epn_latch_scout, derat_req0_state_latch_scout, derat_req0_ttype_latch_scout,
      derat_req0_pid_latch_scout, derat_req0_lpid_latch_scout, derat_req0_dup_latch_scout,
      derat_req1_valid_latch_scout, derat_req1_thdid_latch_scout, derat_req1_epn_latch_scout,
      derat_req1_state_latch_scout, derat_req1_ttype_latch_scout, derat_req1_pid_latch_scout,
      derat_req1_lpid_latch_scout, derat_req1_dup_latch_scout, derat_req2_valid_latch_scout,
      derat_req2_thdid_latch_scout, derat_req2_epn_latch_scout, derat_req2_state_latch_scout,
      derat_req2_ttype_latch_scout, derat_req2_pid_latch_scout, derat_req2_lpid_latch_scout,
      derat_req2_dup_latch_scout, derat_req3_valid_latch_scout, derat_req3_thdid_latch_scout,
      derat_req3_epn_latch_scout, derat_req3_state_latch_scout, derat_req3_ttype_latch_scout,
      derat_req3_pid_latch_scout, derat_req3_lpid_latch_scout, derat_req3_dup_latch_scout,
      derat_inptr_latch_scout, derat_outptr_latch_scout, tlb_seq_derat_req_latch_scout,
      derat_ex4_valid_latch_scout, derat_ex4_thdid_latch_scout, derat_ex4_epn_latch_scout,
      derat_ex4_state_latch_scout, derat_ex4_ttype_latch_scout, derat_ex4_pid_latch_scout,
      derat_ex4_lpid_latch_scout, derat_ex5_valid_latch_scout, derat_ex5_thdid_latch_scout,
      derat_ex5_epn_latch_scout, derat_ex5_state_latch_scout, derat_ex5_ttype_latch_scout,
      derat_ex5_pid_latch_scout, derat_ex5_lpid_latch_scout, derat_ex6_valid_latch_scout,
      derat_ex6_thdid_latch_scout, derat_ex6_epn_latch_scout, derat_ex6_state_latch_scout,
      derat_ex6_ttype_latch_scout, derat_ex6_pid_latch_scout, derat_ex6_lpid_latch_scout,
      derat_ex4_itag_latch_scout, derat_ex4_emq_latch_scout, derat_ex4_nonspec_latch_scout,
      derat_ex5_itag_latch_scout, derat_ex5_emq_latch_scout, derat_ex5_nonspec_latch_scout,
      derat_ex6_itag_latch_scout, derat_ex6_emq_latch_scout, derat_ex6_nonspec_latch_scout,
      derat_req0_itag_latch_scout, derat_req0_emq_latch_scout, derat_req0_nonspec_latch_scout,
      derat_req1_itag_latch_scout, derat_req1_emq_latch_scout, derat_req1_nonspec_latch_scout,
      derat_req2_itag_latch_scout, derat_req2_emq_latch_scout, derat_req2_nonspec_latch_scout,
      derat_req3_itag_latch_scout, derat_req3_emq_latch_scout, derat_req3_nonspec_latch_scout,
      spare_latch_scout
    )
  end
end
