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
#
# //-----------------------------------------------------------------------------------------------------
# // Title:   rv.vhdl
# // Desc:       top level of Reservation station heirarchy.
# //             contains reservation stations for the three main fixed point functional units
# //             as well as the operand available scorecard and associated inline compare logic.
# //
# // Notes:
# //          All indexes are assumed to be physical register indices
# //
# //          Interface to the fetcher is actual instruction, renamed physical register fields, 20 bits of ifar, and 20 bits of
# //             the bta.  Lots of bits.
# //
# //-----------------------------------------------------------------------------------------------------

# dev/verilog/work/rv.v:48 (fixed configuration)
class Rv < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "rv"
  end

  input :iu_rv_iu6_t0_i0_vld
  input :iu_rv_iu6_t0_i0_rte_lq
  input :iu_rv_iu6_t0_i0_rte_sq
  input :iu_rv_iu6_t0_i0_rte_fx0
  input :iu_rv_iu6_t0_i0_rte_fx1
  input :iu_rv_iu6_t0_i0_rte_axu0
  input :iu_rv_iu6_t0_i0_rte_axu1
  input :iu_rv_iu6_t0_i0_act
  input :iu_rv_iu6_t0_i0_instr, width: 32
  input :iu_rv_iu6_t0_i0_ifar, width: 20
  input :iu_rv_iu6_t0_i0_ucode, width: 3
  input :iu_rv_iu6_t0_i0_2ucode
  input :iu_rv_iu6_t0_i0_ucode_cnt, width: 3
  input :iu_rv_iu6_t0_i0_itag, width: 7
  input :iu_rv_iu6_t0_i0_ord
  input :iu_rv_iu6_t0_i0_cord
  input :iu_rv_iu6_t0_i0_spec
  input :iu_rv_iu6_t0_i0_t1_v
  input :iu_rv_iu6_t0_i0_t1_t, width: 3
  input :iu_rv_iu6_t0_i0_t1_p, width: 6
  input :iu_rv_iu6_t0_i0_t2_v
  input :iu_rv_iu6_t0_i0_t2_p, width: 6
  input :iu_rv_iu6_t0_i0_t2_t, width: 3
  input :iu_rv_iu6_t0_i0_t3_v
  input :iu_rv_iu6_t0_i0_t3_p, width: 6
  input :iu_rv_iu6_t0_i0_t3_t, width: 3
  input :iu_rv_iu6_t0_i0_s1_v
  input :iu_rv_iu6_t0_i0_s1_p, width: 6
  input :iu_rv_iu6_t0_i0_s1_t, width: 3
  input :iu_rv_iu6_t0_i0_s2_v
  input :iu_rv_iu6_t0_i0_s2_p, width: 6
  input :iu_rv_iu6_t0_i0_s2_t, width: 3
  input :iu_rv_iu6_t0_i0_s3_v
  input :iu_rv_iu6_t0_i0_s3_p, width: 6
  input :iu_rv_iu6_t0_i0_s3_t, width: 3
  input :iu_rv_iu6_t0_i0_ilat, width: 4
  input :iu_rv_iu6_t0_i0_bta, width: 20
  input :iu_rv_iu6_t0_i0_bta_val
  input :iu_rv_iu6_t0_i0_br_pred
  input :iu_rv_iu6_t0_i0_fusion, width: 20
  input :iu_rv_iu6_t0_i0_ls_ptr, width: 3
  input :iu_rv_iu6_t0_i0_gshare, width: 18
  input :iu_rv_iu6_t0_i0_bh_update
  input :iu_rv_iu6_t0_i0_isLoad
  input :iu_rv_iu6_t0_i0_isStore
  input :iu_rv_iu6_t0_i0_s1_itag, width: 7
  input :iu_rv_iu6_t0_i0_s2_itag, width: 7
  input :iu_rv_iu6_t0_i0_s3_itag, width: 7
  input :iu_rv_iu6_t0_i1_vld
  input :iu_rv_iu6_t0_i1_rte_lq
  input :iu_rv_iu6_t0_i1_rte_sq
  input :iu_rv_iu6_t0_i1_rte_fx0
  input :iu_rv_iu6_t0_i1_rte_fx1
  input :iu_rv_iu6_t0_i1_rte_axu0
  input :iu_rv_iu6_t0_i1_rte_axu1
  input :iu_rv_iu6_t0_i1_act
  input :iu_rv_iu6_t0_i1_instr, width: 32
  input :iu_rv_iu6_t0_i1_ifar, width: 20
  input :iu_rv_iu6_t0_i1_ucode, width: 3
  input :iu_rv_iu6_t0_i1_ucode_cnt, width: 3
  input :iu_rv_iu6_t0_i1_itag, width: 7
  input :iu_rv_iu6_t0_i1_ord
  input :iu_rv_iu6_t0_i1_cord
  input :iu_rv_iu6_t0_i1_spec
  input :iu_rv_iu6_t0_i1_t1_v
  input :iu_rv_iu6_t0_i1_t1_t, width: 3
  input :iu_rv_iu6_t0_i1_t1_p, width: 6
  input :iu_rv_iu6_t0_i1_t2_v
  input :iu_rv_iu6_t0_i1_t2_p, width: 6
  input :iu_rv_iu6_t0_i1_t2_t, width: 3
  input :iu_rv_iu6_t0_i1_t3_v
  input :iu_rv_iu6_t0_i1_t3_p, width: 6
  input :iu_rv_iu6_t0_i1_t3_t, width: 3
  input :iu_rv_iu6_t0_i1_s1_v
  input :iu_rv_iu6_t0_i1_s1_p, width: 6
  input :iu_rv_iu6_t0_i1_s1_t, width: 3
  input :iu_rv_iu6_t0_i1_s2_v
  input :iu_rv_iu6_t0_i1_s2_p, width: 6
  input :iu_rv_iu6_t0_i1_s2_t, width: 3
  input :iu_rv_iu6_t0_i1_s3_v
  input :iu_rv_iu6_t0_i1_s3_p, width: 6
  input :iu_rv_iu6_t0_i1_s3_t, width: 3
  input :iu_rv_iu6_t0_i1_ilat, width: 4
  input :iu_rv_iu6_t0_i1_bta, width: 20
  input :iu_rv_iu6_t0_i1_bta_val
  input :iu_rv_iu6_t0_i1_br_pred
  input :iu_rv_iu6_t0_i1_fusion, width: 20
  input :iu_rv_iu6_t0_i1_ls_ptr, width: 3
  input :iu_rv_iu6_t0_i1_gshare, width: 18
  input :iu_rv_iu6_t0_i1_bh_update
  input :iu_rv_iu6_t0_i1_isLoad
  input :iu_rv_iu6_t0_i1_isStore
  input :iu_rv_iu6_t0_i1_s1_itag, width: 7
  input :iu_rv_iu6_t0_i1_s2_itag, width: 7
  input :iu_rv_iu6_t0_i1_s3_itag, width: 7
  input :iu_rv_iu6_t0_i1_s1_dep_hit
  input :iu_rv_iu6_t0_i1_s2_dep_hit
  input :iu_rv_iu6_t0_i1_s3_dep_hit
  input :cp_t0_next_itag, width: 7
  output :rv_iu_lq_credit_free
  output :rv_iu_fx0_credit_free
  output :rv_iu_fx1_credit_free
  output :rv_iu_axu0_credit_free
  output :rv_iu_axu1_credit_free
  input :cp_flush
  output :rv_fx0_vld
  output :rv_fx0_s1_v
  output :rv_fx0_s1_p, width: 6
  output :rv_fx0_s2_v
  output :rv_fx0_s2_p, width: 6
  output :rv_fx0_s3_v
  output :rv_fx0_s3_p, width: 6
  output :rv_fx0_ex0_itag, width: 7
  output :rv_fx0_ex0_instr, width: 32
  output :rv_fx0_ex0_ifar, width: 20
  output :rv_fx0_ex0_ucode, width: 3
  output :rv_fx0_ex0_ucode_cnt, width: 3
  output :rv_fx0_ex0_ord
  output :rv_fx0_ex0_t1_v
  output :rv_fx0_ex0_t1_p, width: 6
  output :rv_fx0_ex0_t1_t, width: 3
  output :rv_fx0_ex0_t2_v
  output :rv_fx0_ex0_t2_p, width: 6
  output :rv_fx0_ex0_t2_t, width: 3
  output :rv_fx0_ex0_t3_v
  output :rv_fx0_ex0_t3_p, width: 6
  output :rv_fx0_ex0_t3_t, width: 3
  output :rv_fx0_ex0_s1_v
  output :rv_fx0_ex0_s2_v
  output :rv_fx0_ex0_s2_t, width: 3
  output :rv_fx0_ex0_s3_v
  output :rv_fx0_ex0_s3_t, width: 3
  output :rv_fx0_ex0_fusion, width: 20
  output :rv_fx0_ex0_pred_bta, width: 20
  output :rv_fx0_ex0_bta_val
  output :rv_fx0_ex0_br_pred
  output :rv_fx0_ex0_ls_ptr, width: 3
  output :rv_fx0_ex0_gshare, width: 18
  output :rv_fx0_ex0_bh_update
  input :fx0_rv_ord_complete
  input :fx0_rv_ord_itag, width: 7
  input :fx0_rv_hold_all
  output :rv_fx1_vld
  output :rv_fx1_s1_v
  output :rv_fx1_s1_p, width: 6
  output :rv_fx1_s2_v
  output :rv_fx1_s2_p, width: 6
  output :rv_fx1_s3_v
  output :rv_fx1_s3_p, width: 6
  output :rv_fx1_ex0_itag, width: 7
  output :rv_fx1_ex0_instr, width: 32
  output :rv_fx1_ex0_ucode, width: 3
  output :rv_fx1_ex0_t1_v
  output :rv_fx1_ex0_t1_p, width: 6
  output :rv_fx1_ex0_t2_v
  output :rv_fx1_ex0_t2_p, width: 6
  output :rv_fx1_ex0_t3_v
  output :rv_fx1_ex0_t3_p, width: 6
  output :rv_fx1_ex0_s1_v
  output :rv_fx1_ex0_s3_t, width: 3
  output :rv_fx1_ex0_isStore
  input :fx1_rv_hold_all
  output :rv_lq_vld
  output :rv_lq_isLoad
  output :rv_lq_ex0_itag, width: 7
  output :rv_lq_ex0_instr, width: 32
  output :rv_lq_ex0_ucode, width: 3
  output :rv_lq_ex0_ucode_cnt, width: 3
  output :rv_lq_ex0_spec
  output :rv_lq_ex0_t1_v
  output :rv_lq_ex0_t1_p, width: 6
  output :rv_lq_ex0_t3_p, width: 6
  output :rv_lq_ex0_s1_v
  output :rv_lq_ex0_s2_v
  output :rv_lq_ex0_s2_t, width: 3
  input :lq_rv_itag0_vld
  input :lq_rv_itag0, width: 7
  input :lq_rv_itag0_abort
  input :lq_rv_itag1_vld
  input :lq_rv_itag1, width: 7
  input :lq_rv_itag1_abort
  input :lq_rv_itag1_restart
  input :lq_rv_itag1_hold
  input :lq_rv_itag1_cord
  input :lq_rv_itag2_vld
  input :lq_rv_itag2, width: 7
  input :lq_rv_clr_hold
  input :lq_rv_ord_complete
  input :lq_rv_hold_all
  output :rv_lq_rv1_i0_vld
  output :rv_lq_rv1_i0_ucode_preissue
  output :rv_lq_rv1_i0_2ucode
  output :rv_lq_rv1_i0_ucode_cnt, width: 3
  output :rv_lq_rv1_i0_s3_t, width: 3
  output :rv_lq_rv1_i0_isLoad
  output :rv_lq_rv1_i0_isStore
  output :rv_lq_rv1_i0_itag, width: 7
  output :rv_lq_rv1_i0_rte_lq
  output :rv_lq_rv1_i0_rte_sq
  output :rv_lq_rv1_i0_ifar, width: 12
  output :rv_lq_rv1_i1_vld
  output :rv_lq_rv1_i1_ucode_preissue
  output :rv_lq_rv1_i1_2ucode
  output :rv_lq_rv1_i1_ucode_cnt, width: 3
  output :rv_lq_rv1_i1_s3_t, width: 3
  output :rv_lq_rv1_i1_isLoad
  output :rv_lq_rv1_i1_isStore
  output :rv_lq_rv1_i1_itag, width: 7
  output :rv_lq_rv1_i1_rte_lq
  output :rv_lq_rv1_i1_rte_sq
  output :rv_lq_rv1_i1_ifar, width: 12
  output :rv_lq_rvs_empty
  output :rv_axu0_vld
  output :rv_axu0_s1_v
  output :rv_axu0_s1_p, width: 6
  output :rv_axu0_s2_v
  output :rv_axu0_s2_p, width: 6
  output :rv_axu0_s3_v
  output :rv_axu0_s3_p, width: 6
  output :rv_axu0_ex0_itag, width: 7
  output :rv_axu0_ex0_instr, width: 32
  output :rv_axu0_ex0_ucode, width: 3
  output :rv_axu0_ex0_t1_v
  output :rv_axu0_ex0_t1_p, width: 6
  output :rv_axu0_ex0_t2_p, width: 6
  output :rv_axu0_ex0_t3_p, width: 6
  input :axu0_rv_itag_vld
  input :axu0_rv_itag, width: 7
  input :axu0_rv_itag_abort
  input :axu0_rv_ord_complete
  input :axu0_rv_hold_all
  input :axu1_rv_itag_vld
  input :axu1_rv_itag, width: 7
  input :axu1_rv_itag_abort
  input :axu1_rv_hold_all
  input :lq_rv_ex2_s1_abort
  input :lq_rv_ex2_s2_abort
  input :fx0_rv_ex2_s1_abort
  input :fx0_rv_ex2_s2_abort
  input :fx0_rv_ex2_s3_abort
  input :fx1_rv_ex2_s1_abort
  input :fx1_rv_ex2_s2_abort
  input :fx1_rv_ex2_s3_abort
  input :axu0_rv_ex2_s1_abort
  input :axu0_rv_ex2_s2_abort
  input :axu0_rv_ex2_s3_abort
  output :rv_fx0_ex0_s1_fx0_sel, width: 11
  output :rv_fx0_ex0_s2_fx0_sel, width: 11
  output :rv_fx0_ex0_s3_fx0_sel, width: 11
  output :rv_fx0_ex0_s1_lq_sel, width: 5
  output :rv_fx0_ex0_s2_lq_sel, width: 5
  output :rv_fx0_ex0_s3_lq_sel, width: 5
  output :rv_fx0_ex0_s1_fx1_sel, width: 6
  output :rv_fx0_ex0_s2_fx1_sel, width: 6
  output :rv_fx0_ex0_s3_fx1_sel, width: 6
  output :rv_lq_ex0_s1_fx0_sel, width: 11
  output :rv_lq_ex0_s2_fx0_sel, width: 11
  output :rv_lq_ex0_s1_lq_sel, width: 5
  output :rv_lq_ex0_s2_lq_sel, width: 5
  output :rv_lq_ex0_s1_fx1_sel, width: 6
  output :rv_lq_ex0_s2_fx1_sel, width: 6
  output :rv_fx1_ex0_s1_fx0_sel, width: 11
  output :rv_fx1_ex0_s2_fx0_sel, width: 11
  output :rv_fx1_ex0_s3_fx0_sel, width: 11
  output :rv_fx1_ex0_s1_lq_sel, width: 5
  output :rv_fx1_ex0_s2_lq_sel, width: 5
  output :rv_fx1_ex0_s3_lq_sel, width: 5
  output :rv_fx1_ex0_s1_fx1_sel, width: 6
  output :rv_fx1_ex0_s2_fx1_sel, width: 6
  output :rv_fx1_ex0_s3_fx1_sel, width: 6
  output :rv_fx0_ex0_s1_rel_sel, width: 2
  output :rv_fx0_ex0_s2_rel_sel, width: 2
  output :rv_fx0_ex0_s3_rel_sel, width: 2
  output :rv_lq_ex0_s1_rel_sel, width: 2
  output :rv_lq_ex0_s2_rel_sel, width: 2
  output :rv_fx1_ex0_s1_rel_sel, width: 2
  output :rv_fx1_ex0_s2_rel_sel, width: 2
  output :rv_fx1_ex0_s3_rel_sel, width: 2
  input :xu0_gpr_ex6_we
  input :xu0_gpr_ex6_wa, width: 6
  input :xu0_gpr_ex6_wd, width: 72
  input :xu1_gpr_ex3_we
  input :xu1_gpr_ex3_wa, width: 6
  input :xu1_gpr_ex3_wd, width: 72
  input :lq_rv_gpr_ex6_we
  input :lq_rv_gpr_ex6_wa, width: 6
  input :lq_rv_gpr_ex6_wd, width: 72
  input :lq_rv_gpr_rel_we
  input :lq_rv_gpr_rel_wa, width: 6
  input :lq_rv_gpr_rel_wd, width: 72
  output :rv_lq_gpr_ex1_r0d, width: 72
  output :rv_lq_gpr_ex1_r1d, width: 72
  input :pc_rv_trace_bus_enable
  input :pc_rv_debug_mux_ctrls, width: 11
  input :pc_rv_event_bus_enable
  input :pc_rv_event_count_mode, width: 3
  input :pc_rv_event_mux_ctrls, width: 40
  input :rv_event_bus_in, width: 4
  output :rv_event_bus_out, width: 4
  output :debug_bus_out, width: 32
  input :debug_bus_in, width: 32
  input :coretrace_ctrls_in, width: 4
  output :coretrace_ctrls_out, width: 4
  input :spr_msr_gs
  input :spr_msr_pr
  input :clk
  input :rst
  input :rp_rv_ccflush_dc
  input :rp_rv_func_sl_thold_3
  input :rp_rv_gptr_sl_thold_3
  input :rp_rv_sg_3
  input :rp_rv_fce_3
  input :an_ac_scan_diag_dc
  input :an_ac_scan_dis_dc_b
  input :scan_in
  output :scan_out

  wire :cp_next_itag, width: 7
  wire :iu_rv_iu6_t0_i0_branch, width: 64
  wire :iu_rv_iu6_t0_i1_branch, width: 64
  wire :rv_fx0_ex0_branch, width: 64
  wire :rv0_fx0_instr_i0_vld
  wire :rv0_fx0_instr_i0_rte_fx0
  wire :rv0_fx0_instr_i0_instr, width: 32
  wire :rv0_fx0_instr_i0_ifar, width: 20
  wire :rv0_fx0_instr_i0_ucode, width: 3
  wire :rv0_fx0_instr_i0_ucode_cnt, width: 3
  wire :rv0_fx0_instr_i0_itag, width: 7
  wire :rv0_fx0_instr_i0_ord
  wire :rv0_fx0_instr_i0_cord
  wire :rv0_fx0_instr_i0_t1_v
  wire :rv0_fx0_instr_i0_t1_p, width: 6
  wire :rv0_fx0_instr_i0_t1_t, width: 3
  wire :rv0_fx0_instr_i0_t2_v
  wire :rv0_fx0_instr_i0_t2_p, width: 6
  wire :rv0_fx0_instr_i0_t2_t, width: 3
  wire :rv0_fx0_instr_i0_t3_v
  wire :rv0_fx0_instr_i0_t3_p, width: 6
  wire :rv0_fx0_instr_i0_t3_t, width: 3
  wire :rv0_fx0_instr_i0_s1_v
  wire :rv0_fx0_instr_i0_s1_p, width: 6
  wire :rv0_fx0_instr_i0_s1_t, width: 3
  wire :rv0_fx0_instr_i0_s2_v
  wire :rv0_fx0_instr_i0_s2_p, width: 6
  wire :rv0_fx0_instr_i0_s2_t, width: 3
  wire :rv0_fx0_instr_i0_s3_v
  wire :rv0_fx0_instr_i0_s3_p, width: 6
  wire :rv0_fx0_instr_i0_s3_t, width: 3
  wire :rv0_fx0_instr_i0_ilat, width: 4
  wire :rv0_fx0_instr_i0_branch, width: 64
  wire :rv0_fx0_instr_i0_spare, width: 4
  wire :rv0_fx0_instr_i0_is_brick
  wire :rv0_fx0_instr_i0_brick, width: 3
  wire :rv0_fx0_instr_i1_vld
  wire :rv0_fx0_instr_i1_rte_fx0
  wire :rv0_fx0_instr_i1_instr, width: 32
  wire :rv0_fx0_instr_i1_ifar, width: 20
  wire :rv0_fx0_instr_i1_ucode, width: 3
  wire :rv0_fx0_instr_i1_ucode_cnt, width: 3
  wire :rv0_fx0_instr_i1_itag, width: 7
  wire :rv0_fx0_instr_i1_ord
  wire :rv0_fx0_instr_i1_cord
  wire :rv0_fx0_instr_i1_t1_v
  wire :rv0_fx0_instr_i1_t1_p, width: 6
  wire :rv0_fx0_instr_i1_t1_t, width: 3
  wire :rv0_fx0_instr_i1_t2_v
  wire :rv0_fx0_instr_i1_t2_p, width: 6
  wire :rv0_fx0_instr_i1_t2_t, width: 3
  wire :rv0_fx0_instr_i1_t3_v
  wire :rv0_fx0_instr_i1_t3_p, width: 6
  wire :rv0_fx0_instr_i1_t3_t, width: 3
  wire :rv0_fx0_instr_i1_s1_v
  wire :rv0_fx0_instr_i1_s1_p, width: 6
  wire :rv0_fx0_instr_i1_s1_t, width: 3
  wire :rv0_fx0_instr_i1_s2_v
  wire :rv0_fx0_instr_i1_s2_p, width: 6
  wire :rv0_fx0_instr_i1_s2_t, width: 3
  wire :rv0_fx0_instr_i1_s3_v
  wire :rv0_fx0_instr_i1_s3_p, width: 6
  wire :rv0_fx0_instr_i1_s3_t, width: 3
  wire :rv0_fx0_instr_i1_ilat, width: 4
  wire :rv0_fx0_instr_i1_branch, width: 64
  wire :rv0_fx0_instr_i1_spare, width: 4
  wire :rv0_fx0_instr_i1_is_brick
  wire :rv0_fx0_instr_i1_brick, width: 3
  wire :rv0_fx0_instr_i0_s1_dep_hit
  wire :rv0_fx0_instr_i0_s1_itag, width: 7
  wire :rv0_fx0_instr_i0_s2_dep_hit
  wire :rv0_fx0_instr_i0_s2_itag, width: 7
  wire :rv0_fx0_instr_i0_s3_dep_hit
  wire :rv0_fx0_instr_i0_s3_itag, width: 7
  wire :rv0_fx0_instr_i1_s1_dep_hit
  wire :rv0_fx0_instr_i1_s1_itag, width: 7
  wire :rv0_fx0_instr_i1_s2_dep_hit
  wire :rv0_fx0_instr_i1_s2_itag, width: 7
  wire :rv0_fx0_instr_i1_s3_dep_hit
  wire :rv0_fx0_instr_i1_s3_itag, width: 7
  wire :rv0_fx1_instr_i0_vld
  wire :rv0_fx1_instr_i0_rte_fx1
  wire :rv0_fx1_instr_i0_instr, width: 32
  wire :rv0_fx1_instr_i0_ucode, width: 3
  wire :rv0_fx1_instr_i0_itag, width: 7
  wire :rv0_fx1_instr_i0_t1_v
  wire :rv0_fx1_instr_i0_t1_p, width: 6
  wire :rv0_fx1_instr_i0_t2_v
  wire :rv0_fx1_instr_i0_t2_p, width: 6
  wire :rv0_fx1_instr_i0_t3_v
  wire :rv0_fx1_instr_i0_t3_p, width: 6
  wire :rv0_fx1_instr_i0_s1_v
  wire :rv0_fx1_instr_i0_s1_p, width: 6
  wire :rv0_fx1_instr_i0_s1_t, width: 3
  wire :rv0_fx1_instr_i0_s2_v
  wire :rv0_fx1_instr_i0_s2_p, width: 6
  wire :rv0_fx1_instr_i0_s2_t, width: 3
  wire :rv0_fx1_instr_i0_s3_v
  wire :rv0_fx1_instr_i0_s3_p, width: 6
  wire :rv0_fx1_instr_i0_s3_t, width: 3
  wire :rv0_fx1_instr_i0_ilat, width: 4
  wire :rv0_fx1_instr_i0_isStore
  wire :rv0_fx1_instr_i0_spare, width: 4
  wire :rv0_fx1_instr_i0_is_brick
  wire :rv0_fx1_instr_i0_brick, width: 3
  wire :rv0_fx1_instr_i1_vld
  wire :rv0_fx1_instr_i1_rte_fx1
  wire :rv0_fx1_instr_i1_instr, width: 32
  wire :rv0_fx1_instr_i1_ucode, width: 3
  wire :rv0_fx1_instr_i1_itag, width: 7
  wire :rv0_fx1_instr_i1_t1_v
  wire :rv0_fx1_instr_i1_t1_p, width: 6
  wire :rv0_fx1_instr_i1_t2_v
  wire :rv0_fx1_instr_i1_t2_p, width: 6
  wire :rv0_fx1_instr_i1_t3_v
  wire :rv0_fx1_instr_i1_t3_p, width: 6
  wire :rv0_fx1_instr_i1_s1_v
  wire :rv0_fx1_instr_i1_s1_p, width: 6
  wire :rv0_fx1_instr_i1_s1_t, width: 3
  wire :rv0_fx1_instr_i1_s2_v
  wire :rv0_fx1_instr_i1_s2_p, width: 6
  wire :rv0_fx1_instr_i1_s2_t, width: 3
  wire :rv0_fx1_instr_i1_s3_v
  wire :rv0_fx1_instr_i1_s3_p, width: 6
  wire :rv0_fx1_instr_i1_s3_t, width: 3
  wire :rv0_fx1_instr_i1_ilat, width: 4
  wire :rv0_fx1_instr_i1_isStore
  wire :rv0_fx1_instr_i1_spare, width: 4
  wire :rv0_fx1_instr_i1_is_brick
  wire :rv0_fx1_instr_i1_brick, width: 3
  wire :rv0_fx1_instr_i0_s1_dep_hit
  wire :rv0_fx1_instr_i0_s1_itag, width: 7
  wire :rv0_fx1_instr_i0_s2_dep_hit
  wire :rv0_fx1_instr_i0_s2_itag, width: 7
  wire :rv0_fx1_instr_i0_s3_dep_hit
  wire :rv0_fx1_instr_i0_s3_itag, width: 7
  wire :rv0_fx1_instr_i1_s1_dep_hit
  wire :rv0_fx1_instr_i1_s1_itag, width: 7
  wire :rv0_fx1_instr_i1_s2_dep_hit
  wire :rv0_fx1_instr_i1_s2_itag, width: 7
  wire :rv0_fx1_instr_i1_s3_dep_hit
  wire :rv0_fx1_instr_i1_s3_itag, width: 7
  wire :rv0_lq_instr_i0_vld
  wire :rv0_lq_instr_i0_rte_lq
  wire :rv0_lq_instr_i0_instr, width: 32
  wire :rv0_lq_instr_i0_ucode, width: 3
  wire :rv0_lq_instr_i0_ucode_cnt, width: 3
  wire :rv0_lq_instr_i0_itag, width: 7
  wire :rv0_lq_instr_i0_ord
  wire :rv0_lq_instr_i0_cord
  wire :rv0_lq_instr_i0_spec
  wire :rv0_lq_instr_i0_t1_v
  wire :rv0_lq_instr_i0_t1_p, width: 6
  wire :rv0_lq_instr_i0_t2_v
  wire :rv0_lq_instr_i0_t2_p, width: 6
  wire :rv0_lq_instr_i0_t2_t, width: 3
  wire :rv0_lq_instr_i0_t3_v
  wire :rv0_lq_instr_i0_t3_p, width: 6
  wire :rv0_lq_instr_i0_t3_t, width: 3
  wire :rv0_lq_instr_i0_s1_v
  wire :rv0_lq_instr_i0_s1_p, width: 6
  wire :rv0_lq_instr_i0_s1_t, width: 3
  wire :rv0_lq_instr_i0_s2_v
  wire :rv0_lq_instr_i0_s2_p, width: 6
  wire :rv0_lq_instr_i0_s2_t, width: 3
  wire :rv0_lq_instr_i0_isLoad
  wire :rv0_lq_instr_i0_spare, width: 4
  wire :rv0_lq_instr_i0_is_brick
  wire :rv0_lq_instr_i0_brick, width: 3
  wire :rv0_lq_instr_i1_vld
  wire :rv0_lq_instr_i1_rte_lq
  wire :rv0_lq_instr_i1_instr, width: 32
  wire :rv0_lq_instr_i1_ucode, width: 3
  wire :rv0_lq_instr_i1_ucode_cnt, width: 3
  wire :rv0_lq_instr_i1_itag, width: 7
  wire :rv0_lq_instr_i1_ord
  wire :rv0_lq_instr_i1_cord
  wire :rv0_lq_instr_i1_spec
  wire :rv0_lq_instr_i1_t1_v
  wire :rv0_lq_instr_i1_t1_p, width: 6
  wire :rv0_lq_instr_i1_t2_v
  wire :rv0_lq_instr_i1_t2_p, width: 6
  wire :rv0_lq_instr_i1_t2_t, width: 3
  wire :rv0_lq_instr_i1_t3_v
  wire :rv0_lq_instr_i1_t3_p, width: 6
  wire :rv0_lq_instr_i1_t3_t, width: 3
  wire :rv0_lq_instr_i1_s1_v
  wire :rv0_lq_instr_i1_s1_p, width: 6
  wire :rv0_lq_instr_i1_s1_t, width: 3
  wire :rv0_lq_instr_i1_s2_v
  wire :rv0_lq_instr_i1_s2_p, width: 6
  wire :rv0_lq_instr_i1_s2_t, width: 3
  wire :rv0_lq_instr_i1_isLoad
  wire :rv0_lq_instr_i1_spare, width: 4
  wire :rv0_lq_instr_i1_is_brick
  wire :rv0_lq_instr_i1_brick, width: 3
  wire :rv0_lq_instr_i0_s1_dep_hit
  wire :rv0_lq_instr_i0_s1_itag, width: 7
  wire :rv0_lq_instr_i0_s2_dep_hit
  wire :rv0_lq_instr_i0_s2_itag, width: 7
  wire :rv0_lq_instr_i1_s1_dep_hit
  wire :rv0_lq_instr_i1_s1_itag, width: 7
  wire :rv0_lq_instr_i1_s2_dep_hit
  wire :rv0_lq_instr_i1_s2_itag, width: 7
  wire :rv0_axu0_instr_i0_vld
  wire :rv0_axu0_instr_i0_rte_axu0
  wire :rv0_axu0_instr_i0_instr, width: 32
  wire :rv0_axu0_instr_i0_ucode, width: 3
  wire :rv0_axu0_instr_i0_itag, width: 7
  wire :rv0_axu0_instr_i0_ord
  wire :rv0_axu0_instr_i0_cord
  wire :rv0_axu0_instr_i0_t1_v
  wire :rv0_axu0_instr_i0_t1_p, width: 6
  wire :rv0_axu0_instr_i0_t2_p, width: 6
  wire :rv0_axu0_instr_i0_t3_p, width: 6
  wire :rv0_axu0_instr_i0_s1_v
  wire :rv0_axu0_instr_i0_s1_p, width: 6
  wire :rv0_axu0_instr_i0_s2_v
  wire :rv0_axu0_instr_i0_s2_p, width: 6
  wire :rv0_axu0_instr_i0_s3_v
  wire :rv0_axu0_instr_i0_s3_p, width: 6
  wire :rv0_axu0_instr_i0_isStore
  wire :rv0_axu0_instr_i0_spare, width: 4
  wire :rv0_axu0_instr_i1_vld
  wire :rv0_axu0_instr_i1_rte_axu0
  wire :rv0_axu0_instr_i1_instr, width: 32
  wire :rv0_axu0_instr_i1_ucode, width: 3
  wire :rv0_axu0_instr_i1_itag, width: 7
  wire :rv0_axu0_instr_i1_ord
  wire :rv0_axu0_instr_i1_cord
  wire :rv0_axu0_instr_i1_t1_v
  wire :rv0_axu0_instr_i1_t1_p, width: 6
  wire :rv0_axu0_instr_i1_t2_p, width: 6
  wire :rv0_axu0_instr_i1_t3_p, width: 6
  wire :rv0_axu0_instr_i1_s1_v
  wire :rv0_axu0_instr_i1_s1_p, width: 6
  wire :rv0_axu0_instr_i1_s2_v
  wire :rv0_axu0_instr_i1_s2_p, width: 6
  wire :rv0_axu0_instr_i1_s3_v
  wire :rv0_axu0_instr_i1_s3_p, width: 6
  wire :rv0_axu0_instr_i1_isStore
  wire :rv0_axu0_instr_i1_spare, width: 4
  wire :rv0_axu0_instr_i0_s1_dep_hit
  wire :rv0_axu0_instr_i0_s1_itag, width: 7
  wire :rv0_axu0_instr_i0_s2_dep_hit
  wire :rv0_axu0_instr_i0_s2_itag, width: 7
  wire :rv0_axu0_instr_i0_s3_dep_hit
  wire :rv0_axu0_instr_i0_s3_itag, width: 7
  wire :rv0_axu0_instr_i1_s1_dep_hit
  wire :rv0_axu0_instr_i1_s1_itag, width: 7
  wire :rv0_axu0_instr_i1_s2_dep_hit
  wire :rv0_axu0_instr_i1_s2_itag, width: 7
  wire :rv0_axu0_instr_i1_s3_dep_hit
  wire :rv0_axu0_instr_i1_s3_itag, width: 7
  wire :fx0_rv_itag_vld
  wire :fx0_rv_itag_abort
  wire :fx0_rv_itag, width: 7
  wire :fx0_rv_ext_itag_vld
  wire :fx0_rv_ext_itag_abort
  wire :fx0_rv_ext_itag, width: 7
  wire :fx1_rv_itag_vld
  wire :fx1_rv_itag_abort
  wire :fx1_rv_itag, width: 7
  wire :fx1_rv_ext_itag_vld
  wire :fx1_rv_ext_itag_abort
  wire :fx1_rv_ext_itag, width: 7
  wire :rv_byp_fx0_vld
  wire :rv_byp_fx0_itag, width: 7
  wire :rv_byp_fx0_ilat, width: 4
  wire :rv_byp_fx0_ord
  wire :rv_byp_fx0_t1_v
  wire :rv_byp_fx0_t1_t, width: 3
  wire :rv_byp_fx0_t2_v
  wire :rv_byp_fx0_t2_t, width: 3
  wire :rv_byp_fx0_t3_v
  wire :rv_byp_fx0_t3_t, width: 3
  wire :rv_byp_fx0_s1_t, width: 3
  wire :rv_byp_fx0_s2_t, width: 3
  wire :rv_byp_fx0_s3_t, width: 3
  wire :rv_byp_lq_vld
  wire :rv_byp_lq_itag, width: 7
  wire :rv_byp_lq_ex0_s1_itag, width: 7
  wire :rv_byp_lq_ex0_s2_itag, width: 7
  wire :rv_byp_fx0_ex0_is_brick
  wire :rv_byp_lq_t1_v
  wire :rv_byp_lq_t3_v
  wire :rv_byp_lq_t3_t, width: 3
  wire :rv_byp_lq_s1_v
  wire :rv_byp_lq_s1_p, width: 6
  wire :rv_byp_lq_s1_t, width: 3
  wire :rv_byp_lq_s2_v
  wire :rv_byp_lq_s2_p, width: 6
  wire :rv_byp_lq_s2_t, width: 3
  wire :rv_byp_fx1_vld
  wire :rv_byp_fx1_itag, width: 7
  wire :rv_byp_fx1_ilat, width: 4
  wire :rv_byp_fx1_t1_v
  wire :rv_byp_fx1_t2_v
  wire :rv_byp_fx1_t3_v
  wire :rv_byp_fx1_s1_t, width: 3
  wire :rv_byp_fx1_s2_t, width: 3
  wire :rv_byp_fx1_s3_t, width: 3
  wire :rv_byp_fx0_s1_itag, width: 7
  wire :rv_byp_fx0_s2_itag, width: 7
  wire :rv_byp_fx0_s3_itag, width: 7
  wire :rv_byp_fx1_s1_itag, width: 7
  wire :rv_byp_fx1_s2_itag, width: 7
  wire :rv_byp_fx1_s3_itag, width: 7
  wire :rv_byp_fx1_ex0_isStore
  wire :rv_byp_fx0_ilat0_vld
  wire :rv_byp_fx0_ilat1_vld
  wire :rv_byp_fx1_ilat0_vld
  wire :rv_byp_fx1_ilat1_vld
  wire :rv1_fx0_ilat0_vld
  wire :rv1_fx0_ilat0_itag, width: 7
  wire :rv1_fx1_ilat0_vld
  wire :rv1_fx1_ilat0_itag, width: 7
  wire :fx0_release_ord_hold
  wire :fx0_rv_ord_tid
  wire :lq_rv_ext_itag0_vld
  wire :lq_rv_ext_itag0_abort
  wire :lq_rv_ext_itag0, width: 7
  wire :lq_rv_ext_itag1_vld
  wire :lq_rv_ext_itag1_abort
  wire :lq_rv_ext_itag1, width: 7
  wire :lq_rv_ext_itag2_vld
  wire :lq_rv_ext_itag2, width: 7
  wire :axu0_rv_ext_itag_vld
  wire :axu0_rv_ext_itag_abort
  wire :axu0_rv_ext_itag, width: 7
  wire :axu1_rv_ext_itag_vld
  wire :axu1_rv_ext_itag_abort
  wire :axu1_rv_ext_itag, width: 7
  wire :w_data_in_1, width: 78
  wire :w_data_in_2, width: 78
  wire :w_data_in_3, width: 78
  wire :w_data_in_4, width: 78
  wire :r_data_out_1, width: 78
  wire :r_data_out_2, width: 78
  wire :rv_lq_gpr_s1_p, width: 6
  wire :rv_lq_gpr_s2_p, width: 6
  wire :lqrf_si
  wire :lqrf_so
  wire :fx0_rvs_perf_bus, width: 8
  wire :fx0_rvs_dbg_bus, width: 32
  wire :fx1_rvs_perf_bus, width: 8
  wire :fx1_rvs_dbg_bus, width: 32
  wire :lq_rvs_perf_bus, width: 8
  wire :lq_rvs_dbg_bus, width: 32
  wire :axu0_rvs_perf_bus, width: 8
  wire :axu0_rvs_dbg_bus, width: 32
  wire :func_sl_thold_1
  wire :fce_1
  wire :sg_1
  wire :clkoff_dc_b
  wire :act_dis
  wire :delay_lclkr_dc, width: 10
  wire :mpw1_dc_b, width: 10
  wire :mpw2_dc_b
  wire :gptr_scan_in
  wire :gptr_scan_out
  wire :chip_b_sl_2_thold_0_b
  wire :force_t
  wire :d_mode
  wire :unused
  wire :siv, width: 7
  wire :sov, width: 7
  wire :vdd
  wire :gnd
  wire :rv_deps0_delay_lclkr
  wire :rv_deps0_mpw1_b
  wire :rv_deps0_scan_in
  wire :rv_deps0_scan_out
  wire :fx0_rvs_delay_lclkr
  wire :fx0_rvs_mpw1_b
  wire :fx0_rvs_scan_in
  wire :fx0_rvs_scan_out
  wire :fx1_rvs_delay_lclkr
  wire :fx1_rvs_mpw1_b
  wire :fx1_rvs_scan_in
  wire :fx1_rvs_scan_out
  wire :lq0_rvs_delay_lclkr
  wire :lq0_rvs_mpw1_b
  wire :lq0_rvs_scan_in
  wire :lq0_rvs_scan_out
  wire :axu0_rvs_delay_lclkr
  wire :axu0_rvs_mpw1_b
  wire :axu0_rvs_scan_in
  wire :axu0_rvs_scan_out
  wire :lqrf_delay_lclkr_dc
  wire :lqrf_mpw1_dc_b
  wire :rf_byp_delay_lclkr
  wire :rf_byp_mpw1_b
  wire :rf_byp_scan_in
  wire :rf_byp_scan_out
  wire :prv_scan_in
  wire :prv_scan_out

  instance :rv_deps0, RvDeps
  port :iu_rv_iu6_t0_i0_vld => [:rv_deps0, :iu_rv_iu6_t0_i0_vld]
  port :iu_rv_iu6_t0_i0_rte_lq => [:rv_deps0, :iu_rv_iu6_t0_i0_rte_lq]
  port :iu_rv_iu6_t0_i0_rte_sq => [:rv_deps0, :iu_rv_iu6_t0_i0_rte_sq]
  port :iu_rv_iu6_t0_i0_rte_fx0 => [:rv_deps0, :iu_rv_iu6_t0_i0_rte_fx0]
  port :iu_rv_iu6_t0_i0_rte_fx1 => [:rv_deps0, :iu_rv_iu6_t0_i0_rte_fx1]
  port :iu_rv_iu6_t0_i0_rte_axu0 => [:rv_deps0, :iu_rv_iu6_t0_i0_rte_axu0]
  port :iu_rv_iu6_t0_i0_rte_axu1 => [:rv_deps0, :iu_rv_iu6_t0_i0_rte_axu1]
  port :iu_rv_iu6_t0_i0_act => [:rv_deps0, :iu_rv_iu6_t0_i0_act]
  port :iu_rv_iu6_t0_i0_instr => [:rv_deps0, :iu_rv_iu6_t0_i0_instr]
  port :iu_rv_iu6_t0_i0_ifar => [:rv_deps0, :iu_rv_iu6_t0_i0_ifar]
  port :iu_rv_iu6_t0_i0_ucode => [:rv_deps0, :iu_rv_iu6_t0_i0_ucode]
  port :iu_rv_iu6_t0_i0_2ucode => [:rv_deps0, :iu_rv_iu6_t0_i0_2ucode]
  port :iu_rv_iu6_t0_i0_ucode_cnt => [:rv_deps0, :iu_rv_iu6_t0_i0_ucode_cnt]
  port :iu_rv_iu6_t0_i0_itag => [:rv_deps0, :iu_rv_iu6_t0_i0_itag]
  port :iu_rv_iu6_t0_i0_ord => [:rv_deps0, :iu_rv_iu6_t0_i0_ord]
  port :iu_rv_iu6_t0_i0_cord => [:rv_deps0, :iu_rv_iu6_t0_i0_cord]
  port :iu_rv_iu6_t0_i0_spec => [:rv_deps0, :iu_rv_iu6_t0_i0_spec]
  port :iu_rv_iu6_t0_i0_t1_v => [:rv_deps0, :iu_rv_iu6_t0_i0_t1_v]
  port :iu_rv_iu6_t0_i0_t1_t => [:rv_deps0, :iu_rv_iu6_t0_i0_t1_t]
  port :iu_rv_iu6_t0_i0_t1_p => [:rv_deps0, :iu_rv_iu6_t0_i0_t1_p]
  port :iu_rv_iu6_t0_i0_t2_v => [:rv_deps0, :iu_rv_iu6_t0_i0_t2_v]
  port :iu_rv_iu6_t0_i0_t2_p => [:rv_deps0, :iu_rv_iu6_t0_i0_t2_p]
  port :iu_rv_iu6_t0_i0_t2_t => [:rv_deps0, :iu_rv_iu6_t0_i0_t2_t]
  port :iu_rv_iu6_t0_i0_t3_v => [:rv_deps0, :iu_rv_iu6_t0_i0_t3_v]
  port :iu_rv_iu6_t0_i0_t3_p => [:rv_deps0, :iu_rv_iu6_t0_i0_t3_p]
  port :iu_rv_iu6_t0_i0_t3_t => [:rv_deps0, :iu_rv_iu6_t0_i0_t3_t]
  port :iu_rv_iu6_t0_i0_s1_v => [:rv_deps0, :iu_rv_iu6_t0_i0_s1_v]
  port :iu_rv_iu6_t0_i0_s1_p => [:rv_deps0, :iu_rv_iu6_t0_i0_s1_p]
  port :iu_rv_iu6_t0_i0_s1_t => [:rv_deps0, :iu_rv_iu6_t0_i0_s1_t]
  port :iu_rv_iu6_t0_i0_s2_v => [:rv_deps0, :iu_rv_iu6_t0_i0_s2_v]
  port :iu_rv_iu6_t0_i0_s2_p => [:rv_deps0, :iu_rv_iu6_t0_i0_s2_p]
  port :iu_rv_iu6_t0_i0_s2_t => [:rv_deps0, :iu_rv_iu6_t0_i0_s2_t]
  port :iu_rv_iu6_t0_i0_s3_v => [:rv_deps0, :iu_rv_iu6_t0_i0_s3_v]
  port :iu_rv_iu6_t0_i0_s3_p => [:rv_deps0, :iu_rv_iu6_t0_i0_s3_p]
  port :iu_rv_iu6_t0_i0_s3_t => [:rv_deps0, :iu_rv_iu6_t0_i0_s3_t]
  port :iu_rv_iu6_t0_i0_ilat => [:rv_deps0, :iu_rv_iu6_t0_i0_ilat]
  port :iu_rv_iu6_t0_i0_branch => [:rv_deps0, :iu_rv_iu6_t0_i0_branch]
  port :iu_rv_iu6_t0_i0_isLoad => [:rv_deps0, :iu_rv_iu6_t0_i0_isLoad]
  port :iu_rv_iu6_t0_i0_isStore => [:rv_deps0, :iu_rv_iu6_t0_i0_isStore]
  port :iu_rv_iu6_t0_i0_s1_itag => [:rv_deps0, :iu_rv_iu6_t0_i0_s1_itag]
  port :iu_rv_iu6_t0_i0_s2_itag => [:rv_deps0, :iu_rv_iu6_t0_i0_s2_itag]
  port :iu_rv_iu6_t0_i0_s3_itag => [:rv_deps0, :iu_rv_iu6_t0_i0_s3_itag]
  port :iu_rv_iu6_t0_i1_vld => [:rv_deps0, :iu_rv_iu6_t0_i1_vld]
  port :iu_rv_iu6_t0_i1_rte_lq => [:rv_deps0, :iu_rv_iu6_t0_i1_rte_lq]
  port :iu_rv_iu6_t0_i1_rte_sq => [:rv_deps0, :iu_rv_iu6_t0_i1_rte_sq]
  port :iu_rv_iu6_t0_i1_rte_fx0 => [:rv_deps0, :iu_rv_iu6_t0_i1_rte_fx0]
  port :iu_rv_iu6_t0_i1_rte_fx1 => [:rv_deps0, :iu_rv_iu6_t0_i1_rte_fx1]
  port :iu_rv_iu6_t0_i1_rte_axu0 => [:rv_deps0, :iu_rv_iu6_t0_i1_rte_axu0]
  port :iu_rv_iu6_t0_i1_rte_axu1 => [:rv_deps0, :iu_rv_iu6_t0_i1_rte_axu1]
  port :iu_rv_iu6_t0_i1_act => [:rv_deps0, :iu_rv_iu6_t0_i1_act]
  port :iu_rv_iu6_t0_i1_instr => [:rv_deps0, :iu_rv_iu6_t0_i1_instr]
  port :iu_rv_iu6_t0_i1_ifar => [:rv_deps0, :iu_rv_iu6_t0_i1_ifar]
  port :iu_rv_iu6_t0_i1_ucode => [:rv_deps0, :iu_rv_iu6_t0_i1_ucode]
  port :iu_rv_iu6_t0_i1_ucode_cnt => [:rv_deps0, :iu_rv_iu6_t0_i1_ucode_cnt]
  port :iu_rv_iu6_t0_i1_itag => [:rv_deps0, :iu_rv_iu6_t0_i1_itag]
  port :iu_rv_iu6_t0_i1_ord => [:rv_deps0, :iu_rv_iu6_t0_i1_ord]
  port :iu_rv_iu6_t0_i1_cord => [:rv_deps0, :iu_rv_iu6_t0_i1_cord]
  port :iu_rv_iu6_t0_i1_spec => [:rv_deps0, :iu_rv_iu6_t0_i1_spec]
  port :iu_rv_iu6_t0_i1_t1_v => [:rv_deps0, :iu_rv_iu6_t0_i1_t1_v]
  port :iu_rv_iu6_t0_i1_t1_t => [:rv_deps0, :iu_rv_iu6_t0_i1_t1_t]
  port :iu_rv_iu6_t0_i1_t1_p => [:rv_deps0, :iu_rv_iu6_t0_i1_t1_p]
  port :iu_rv_iu6_t0_i1_t2_v => [:rv_deps0, :iu_rv_iu6_t0_i1_t2_v]
  port :iu_rv_iu6_t0_i1_t2_p => [:rv_deps0, :iu_rv_iu6_t0_i1_t2_p]
  port :iu_rv_iu6_t0_i1_t2_t => [:rv_deps0, :iu_rv_iu6_t0_i1_t2_t]
  port :iu_rv_iu6_t0_i1_t3_v => [:rv_deps0, :iu_rv_iu6_t0_i1_t3_v]
  port :iu_rv_iu6_t0_i1_t3_p => [:rv_deps0, :iu_rv_iu6_t0_i1_t3_p]
  port :iu_rv_iu6_t0_i1_t3_t => [:rv_deps0, :iu_rv_iu6_t0_i1_t3_t]
  port :iu_rv_iu6_t0_i1_s1_v => [:rv_deps0, :iu_rv_iu6_t0_i1_s1_v]
  port :iu_rv_iu6_t0_i1_s1_p => [:rv_deps0, :iu_rv_iu6_t0_i1_s1_p]
  port :iu_rv_iu6_t0_i1_s1_t => [:rv_deps0, :iu_rv_iu6_t0_i1_s1_t]
  port :iu_rv_iu6_t0_i1_s2_v => [:rv_deps0, :iu_rv_iu6_t0_i1_s2_v]
  port :iu_rv_iu6_t0_i1_s2_p => [:rv_deps0, :iu_rv_iu6_t0_i1_s2_p]
  port :iu_rv_iu6_t0_i1_s2_t => [:rv_deps0, :iu_rv_iu6_t0_i1_s2_t]
  port :iu_rv_iu6_t0_i1_s3_v => [:rv_deps0, :iu_rv_iu6_t0_i1_s3_v]
  port :iu_rv_iu6_t0_i1_s3_p => [:rv_deps0, :iu_rv_iu6_t0_i1_s3_p]
  port :iu_rv_iu6_t0_i1_s3_t => [:rv_deps0, :iu_rv_iu6_t0_i1_s3_t]
  port :iu_rv_iu6_t0_i1_ilat => [:rv_deps0, :iu_rv_iu6_t0_i1_ilat]
  port :iu_rv_iu6_t0_i1_branch => [:rv_deps0, :iu_rv_iu6_t0_i1_branch]
  port :iu_rv_iu6_t0_i1_isLoad => [:rv_deps0, :iu_rv_iu6_t0_i1_isLoad]
  port :iu_rv_iu6_t0_i1_isStore => [:rv_deps0, :iu_rv_iu6_t0_i1_isStore]
  port :iu_rv_iu6_t0_i1_s1_itag => [:rv_deps0, :iu_rv_iu6_t0_i1_s1_itag]
  port :iu_rv_iu6_t0_i1_s2_itag => [:rv_deps0, :iu_rv_iu6_t0_i1_s2_itag]
  port :iu_rv_iu6_t0_i1_s3_itag => [:rv_deps0, :iu_rv_iu6_t0_i1_s3_itag]
  port :iu_rv_iu6_t0_i1_s1_dep_hit => [:rv_deps0, :iu_rv_iu6_t0_i1_s1_dep_hit]
  port :iu_rv_iu6_t0_i1_s2_dep_hit => [:rv_deps0, :iu_rv_iu6_t0_i1_s2_dep_hit]
  port :iu_rv_iu6_t0_i1_s3_dep_hit => [:rv_deps0, :iu_rv_iu6_t0_i1_s3_dep_hit]
  port :cp_flush => [:rv_deps0, :cp_flush]
  port :fx0_rv_itag_vld => [:rv_deps0, :fx0_rv_itag_vld]
  port :fx0_rv_itag => [:rv_deps0, :fx0_rv_itag]
  port :fx1_rv_itag_vld => [:rv_deps0, :fx1_rv_itag_vld]
  port :fx1_rv_itag => [:rv_deps0, :fx1_rv_itag]
  port :lq_rv_itag0_vld => [:rv_deps0, :lq_rv_itag0_vld]
  port :lq_rv_itag0 => [:rv_deps0, :lq_rv_itag0]
  port :lq_rv_itag1_vld => [:rv_deps0, :lq_rv_itag1_vld]
  port :lq_rv_itag1 => [:rv_deps0, :lq_rv_itag1]
  port :lq_rv_itag2_vld => [:rv_deps0, :lq_rv_itag2_vld]
  port :lq_rv_itag2 => [:rv_deps0, :lq_rv_itag2]
  port :axu0_rv_itag_vld => [:rv_deps0, :axu0_rv_itag_vld]
  port :axu0_rv_itag => [:rv_deps0, :axu0_rv_itag]
  port :axu1_rv_itag_vld => [:rv_deps0, :axu1_rv_itag_vld]
  port :axu1_rv_itag => [:rv_deps0, :axu1_rv_itag]
  port :fx0_rv_itag_abort => [:rv_deps0, :fx0_rv_itag_abort]
  port :fx1_rv_itag_abort => [:rv_deps0, :fx1_rv_itag_abort]
  port :lq_rv_itag0_abort => [:rv_deps0, :lq_rv_itag0_abort]
  port :lq_rv_itag1_abort => [:rv_deps0, :lq_rv_itag1_abort]
  port :axu0_rv_itag_abort => [:rv_deps0, :axu0_rv_itag_abort]
  port :axu1_rv_itag_abort => [:rv_deps0, :axu1_rv_itag_abort]
  port [:rv_deps0, :rv0_fx0_instr_i0_vld] => :rv0_fx0_instr_i0_vld
  port [:rv_deps0, :rv0_fx0_instr_i0_rte_fx0] => :rv0_fx0_instr_i0_rte_fx0
  port [:rv_deps0, :rv0_fx0_instr_i0_instr] => :rv0_fx0_instr_i0_instr
  port [:rv_deps0, :rv0_fx0_instr_i0_ifar] => :rv0_fx0_instr_i0_ifar
  port [:rv_deps0, :rv0_fx0_instr_i0_ucode] => :rv0_fx0_instr_i0_ucode
  port [:rv_deps0, :rv0_fx0_instr_i0_ucode_cnt] => :rv0_fx0_instr_i0_ucode_cnt
  port [:rv_deps0, :rv0_fx0_instr_i0_itag] => :rv0_fx0_instr_i0_itag
  port [:rv_deps0, :rv0_fx0_instr_i0_ord] => :rv0_fx0_instr_i0_ord
  port [:rv_deps0, :rv0_fx0_instr_i0_cord] => :rv0_fx0_instr_i0_cord
  port [:rv_deps0, :rv0_fx0_instr_i0_t1_v] => :rv0_fx0_instr_i0_t1_v
  port [:rv_deps0, :rv0_fx0_instr_i0_t1_p] => :rv0_fx0_instr_i0_t1_p
  port [:rv_deps0, :rv0_fx0_instr_i0_t1_t] => :rv0_fx0_instr_i0_t1_t
  port [:rv_deps0, :rv0_fx0_instr_i0_t2_v] => :rv0_fx0_instr_i0_t2_v
  port [:rv_deps0, :rv0_fx0_instr_i0_t2_p] => :rv0_fx0_instr_i0_t2_p
  port [:rv_deps0, :rv0_fx0_instr_i0_t2_t] => :rv0_fx0_instr_i0_t2_t
  port [:rv_deps0, :rv0_fx0_instr_i0_t3_v] => :rv0_fx0_instr_i0_t3_v
  port [:rv_deps0, :rv0_fx0_instr_i0_t3_p] => :rv0_fx0_instr_i0_t3_p
  port [:rv_deps0, :rv0_fx0_instr_i0_t3_t] => :rv0_fx0_instr_i0_t3_t
  port [:rv_deps0, :rv0_fx0_instr_i0_s1_v] => :rv0_fx0_instr_i0_s1_v
  port [:rv_deps0, :rv0_fx0_instr_i0_s1_p] => :rv0_fx0_instr_i0_s1_p
  port [:rv_deps0, :rv0_fx0_instr_i0_s1_t] => :rv0_fx0_instr_i0_s1_t
  port [:rv_deps0, :rv0_fx0_instr_i0_s2_v] => :rv0_fx0_instr_i0_s2_v
  port [:rv_deps0, :rv0_fx0_instr_i0_s2_p] => :rv0_fx0_instr_i0_s2_p
  port [:rv_deps0, :rv0_fx0_instr_i0_s2_t] => :rv0_fx0_instr_i0_s2_t
  port [:rv_deps0, :rv0_fx0_instr_i0_s3_v] => :rv0_fx0_instr_i0_s3_v
  port [:rv_deps0, :rv0_fx0_instr_i0_s3_p] => :rv0_fx0_instr_i0_s3_p
  port [:rv_deps0, :rv0_fx0_instr_i0_s3_t] => :rv0_fx0_instr_i0_s3_t
  port [:rv_deps0, :rv0_fx0_instr_i0_ilat] => :rv0_fx0_instr_i0_ilat
  port [:rv_deps0, :rv0_fx0_instr_i0_branch] => :rv0_fx0_instr_i0_branch
  port [:rv_deps0, :rv0_fx0_instr_i0_spare] => :rv0_fx0_instr_i0_spare
  port [:rv_deps0, :rv0_fx0_instr_i0_is_brick] => :rv0_fx0_instr_i0_is_brick
  port [:rv_deps0, :rv0_fx0_instr_i0_brick] => :rv0_fx0_instr_i0_brick
  port [:rv_deps0, :rv0_fx0_instr_i1_vld] => :rv0_fx0_instr_i1_vld
  port [:rv_deps0, :rv0_fx0_instr_i1_rte_fx0] => :rv0_fx0_instr_i1_rte_fx0
  port [:rv_deps0, :rv0_fx0_instr_i1_instr] => :rv0_fx0_instr_i1_instr
  port [:rv_deps0, :rv0_fx0_instr_i1_ifar] => :rv0_fx0_instr_i1_ifar
  port [:rv_deps0, :rv0_fx0_instr_i1_ucode] => :rv0_fx0_instr_i1_ucode
  port [:rv_deps0, :rv0_fx0_instr_i1_ucode_cnt] => :rv0_fx0_instr_i1_ucode_cnt
  port [:rv_deps0, :rv0_fx0_instr_i1_itag] => :rv0_fx0_instr_i1_itag
  port [:rv_deps0, :rv0_fx0_instr_i1_ord] => :rv0_fx0_instr_i1_ord
  port [:rv_deps0, :rv0_fx0_instr_i1_cord] => :rv0_fx0_instr_i1_cord
  port [:rv_deps0, :rv0_fx0_instr_i1_t1_v] => :rv0_fx0_instr_i1_t1_v
  port [:rv_deps0, :rv0_fx0_instr_i1_t1_p] => :rv0_fx0_instr_i1_t1_p
  port [:rv_deps0, :rv0_fx0_instr_i1_t1_t] => :rv0_fx0_instr_i1_t1_t
  port [:rv_deps0, :rv0_fx0_instr_i1_t2_v] => :rv0_fx0_instr_i1_t2_v
  port [:rv_deps0, :rv0_fx0_instr_i1_t2_p] => :rv0_fx0_instr_i1_t2_p
  port [:rv_deps0, :rv0_fx0_instr_i1_t2_t] => :rv0_fx0_instr_i1_t2_t
  port [:rv_deps0, :rv0_fx0_instr_i1_t3_v] => :rv0_fx0_instr_i1_t3_v
  port [:rv_deps0, :rv0_fx0_instr_i1_t3_p] => :rv0_fx0_instr_i1_t3_p
  port [:rv_deps0, :rv0_fx0_instr_i1_t3_t] => :rv0_fx0_instr_i1_t3_t
  port [:rv_deps0, :rv0_fx0_instr_i1_s1_v] => :rv0_fx0_instr_i1_s1_v
  port [:rv_deps0, :rv0_fx0_instr_i1_s1_p] => :rv0_fx0_instr_i1_s1_p
  port [:rv_deps0, :rv0_fx0_instr_i1_s1_t] => :rv0_fx0_instr_i1_s1_t
  port [:rv_deps0, :rv0_fx0_instr_i1_s2_v] => :rv0_fx0_instr_i1_s2_v
  port [:rv_deps0, :rv0_fx0_instr_i1_s2_p] => :rv0_fx0_instr_i1_s2_p
  port [:rv_deps0, :rv0_fx0_instr_i1_s2_t] => :rv0_fx0_instr_i1_s2_t
  port [:rv_deps0, :rv0_fx0_instr_i1_s3_v] => :rv0_fx0_instr_i1_s3_v
  port [:rv_deps0, :rv0_fx0_instr_i1_s3_p] => :rv0_fx0_instr_i1_s3_p
  port [:rv_deps0, :rv0_fx0_instr_i1_s3_t] => :rv0_fx0_instr_i1_s3_t
  port [:rv_deps0, :rv0_fx0_instr_i1_ilat] => :rv0_fx0_instr_i1_ilat
  port [:rv_deps0, :rv0_fx0_instr_i1_branch] => :rv0_fx0_instr_i1_branch
  port [:rv_deps0, :rv0_fx0_instr_i1_spare] => :rv0_fx0_instr_i1_spare
  port [:rv_deps0, :rv0_fx0_instr_i1_is_brick] => :rv0_fx0_instr_i1_is_brick
  port [:rv_deps0, :rv0_fx0_instr_i1_brick] => :rv0_fx0_instr_i1_brick
  port [:rv_deps0, :rv0_fx0_instr_i0_s1_dep_hit] => :rv0_fx0_instr_i0_s1_dep_hit
  port [:rv_deps0, :rv0_fx0_instr_i0_s1_itag] => :rv0_fx0_instr_i0_s1_itag
  port [:rv_deps0, :rv0_fx0_instr_i0_s2_dep_hit] => :rv0_fx0_instr_i0_s2_dep_hit
  port [:rv_deps0, :rv0_fx0_instr_i0_s2_itag] => :rv0_fx0_instr_i0_s2_itag
  port [:rv_deps0, :rv0_fx0_instr_i0_s3_dep_hit] => :rv0_fx0_instr_i0_s3_dep_hit
  port [:rv_deps0, :rv0_fx0_instr_i0_s3_itag] => :rv0_fx0_instr_i0_s3_itag
  port [:rv_deps0, :rv0_fx0_instr_i1_s1_dep_hit] => :rv0_fx0_instr_i1_s1_dep_hit
  port [:rv_deps0, :rv0_fx0_instr_i1_s1_itag] => :rv0_fx0_instr_i1_s1_itag
  port [:rv_deps0, :rv0_fx0_instr_i1_s2_dep_hit] => :rv0_fx0_instr_i1_s2_dep_hit
  port [:rv_deps0, :rv0_fx0_instr_i1_s2_itag] => :rv0_fx0_instr_i1_s2_itag
  port [:rv_deps0, :rv0_fx0_instr_i1_s3_dep_hit] => :rv0_fx0_instr_i1_s3_dep_hit
  port [:rv_deps0, :rv0_fx0_instr_i1_s3_itag] => :rv0_fx0_instr_i1_s3_itag
  port [:rv_deps0, :rv0_fx1_instr_i0_vld] => :rv0_fx1_instr_i0_vld
  port [:rv_deps0, :rv0_fx1_instr_i0_rte_fx1] => :rv0_fx1_instr_i0_rte_fx1
  port [:rv_deps0, :rv0_fx1_instr_i0_instr] => :rv0_fx1_instr_i0_instr
  port [:rv_deps0, :rv0_fx1_instr_i0_ucode] => :rv0_fx1_instr_i0_ucode
  port [:rv_deps0, :rv0_fx1_instr_i0_itag] => :rv0_fx1_instr_i0_itag
  port [:rv_deps0, :rv0_fx1_instr_i0_t1_v] => :rv0_fx1_instr_i0_t1_v
  port [:rv_deps0, :rv0_fx1_instr_i0_t1_p] => :rv0_fx1_instr_i0_t1_p
  port [:rv_deps0, :rv0_fx1_instr_i0_t2_v] => :rv0_fx1_instr_i0_t2_v
  port [:rv_deps0, :rv0_fx1_instr_i0_t2_p] => :rv0_fx1_instr_i0_t2_p
  port [:rv_deps0, :rv0_fx1_instr_i0_t3_v] => :rv0_fx1_instr_i0_t3_v
  port [:rv_deps0, :rv0_fx1_instr_i0_t3_p] => :rv0_fx1_instr_i0_t3_p
  port [:rv_deps0, :rv0_fx1_instr_i0_s1_v] => :rv0_fx1_instr_i0_s1_v
  port [:rv_deps0, :rv0_fx1_instr_i0_s1_p] => :rv0_fx1_instr_i0_s1_p
  port [:rv_deps0, :rv0_fx1_instr_i0_s1_t] => :rv0_fx1_instr_i0_s1_t
  port [:rv_deps0, :rv0_fx1_instr_i0_s2_v] => :rv0_fx1_instr_i0_s2_v
  port [:rv_deps0, :rv0_fx1_instr_i0_s2_p] => :rv0_fx1_instr_i0_s2_p
  port [:rv_deps0, :rv0_fx1_instr_i0_s2_t] => :rv0_fx1_instr_i0_s2_t
  port [:rv_deps0, :rv0_fx1_instr_i0_s3_v] => :rv0_fx1_instr_i0_s3_v
  port [:rv_deps0, :rv0_fx1_instr_i0_s3_p] => :rv0_fx1_instr_i0_s3_p
  port [:rv_deps0, :rv0_fx1_instr_i0_s3_t] => :rv0_fx1_instr_i0_s3_t
  port [:rv_deps0, :rv0_fx1_instr_i0_ilat] => :rv0_fx1_instr_i0_ilat
  port [:rv_deps0, :rv0_fx1_instr_i0_isStore] => :rv0_fx1_instr_i0_isStore
  port [:rv_deps0, :rv0_fx1_instr_i0_spare] => :rv0_fx1_instr_i0_spare
  port [:rv_deps0, :rv0_fx1_instr_i0_is_brick] => :rv0_fx1_instr_i0_is_brick
  port [:rv_deps0, :rv0_fx1_instr_i0_brick] => :rv0_fx1_instr_i0_brick
  port [:rv_deps0, :rv0_fx1_instr_i1_vld] => :rv0_fx1_instr_i1_vld
  port [:rv_deps0, :rv0_fx1_instr_i1_rte_fx1] => :rv0_fx1_instr_i1_rte_fx1
  port [:rv_deps0, :rv0_fx1_instr_i1_instr] => :rv0_fx1_instr_i1_instr
  port [:rv_deps0, :rv0_fx1_instr_i1_ucode] => :rv0_fx1_instr_i1_ucode
  port [:rv_deps0, :rv0_fx1_instr_i1_itag] => :rv0_fx1_instr_i1_itag
  port [:rv_deps0, :rv0_fx1_instr_i1_t1_v] => :rv0_fx1_instr_i1_t1_v
  port [:rv_deps0, :rv0_fx1_instr_i1_t1_p] => :rv0_fx1_instr_i1_t1_p
  port [:rv_deps0, :rv0_fx1_instr_i1_t2_v] => :rv0_fx1_instr_i1_t2_v
  port [:rv_deps0, :rv0_fx1_instr_i1_t2_p] => :rv0_fx1_instr_i1_t2_p
  port [:rv_deps0, :rv0_fx1_instr_i1_t3_v] => :rv0_fx1_instr_i1_t3_v
  port [:rv_deps0, :rv0_fx1_instr_i1_t3_p] => :rv0_fx1_instr_i1_t3_p
  port [:rv_deps0, :rv0_fx1_instr_i1_s1_v] => :rv0_fx1_instr_i1_s1_v
  port [:rv_deps0, :rv0_fx1_instr_i1_s1_p] => :rv0_fx1_instr_i1_s1_p
  port [:rv_deps0, :rv0_fx1_instr_i1_s1_t] => :rv0_fx1_instr_i1_s1_t
  port [:rv_deps0, :rv0_fx1_instr_i1_s2_v] => :rv0_fx1_instr_i1_s2_v
  port [:rv_deps0, :rv0_fx1_instr_i1_s2_p] => :rv0_fx1_instr_i1_s2_p
  port [:rv_deps0, :rv0_fx1_instr_i1_s2_t] => :rv0_fx1_instr_i1_s2_t
  port [:rv_deps0, :rv0_fx1_instr_i1_s3_v] => :rv0_fx1_instr_i1_s3_v
  port [:rv_deps0, :rv0_fx1_instr_i1_s3_p] => :rv0_fx1_instr_i1_s3_p
  port [:rv_deps0, :rv0_fx1_instr_i1_s3_t] => :rv0_fx1_instr_i1_s3_t
  port [:rv_deps0, :rv0_fx1_instr_i1_ilat] => :rv0_fx1_instr_i1_ilat
  port [:rv_deps0, :rv0_fx1_instr_i1_isStore] => :rv0_fx1_instr_i1_isStore
  port [:rv_deps0, :rv0_fx1_instr_i1_spare] => :rv0_fx1_instr_i1_spare
  port [:rv_deps0, :rv0_fx1_instr_i1_is_brick] => :rv0_fx1_instr_i1_is_brick
  port [:rv_deps0, :rv0_fx1_instr_i1_brick] => :rv0_fx1_instr_i1_brick
  port [:rv_deps0, :rv0_fx1_instr_i0_s1_dep_hit] => :rv0_fx1_instr_i0_s1_dep_hit
  port [:rv_deps0, :rv0_fx1_instr_i0_s1_itag] => :rv0_fx1_instr_i0_s1_itag
  port [:rv_deps0, :rv0_fx1_instr_i0_s2_dep_hit] => :rv0_fx1_instr_i0_s2_dep_hit
  port [:rv_deps0, :rv0_fx1_instr_i0_s2_itag] => :rv0_fx1_instr_i0_s2_itag
  port [:rv_deps0, :rv0_fx1_instr_i0_s3_dep_hit] => :rv0_fx1_instr_i0_s3_dep_hit
  port [:rv_deps0, :rv0_fx1_instr_i0_s3_itag] => :rv0_fx1_instr_i0_s3_itag
  port [:rv_deps0, :rv0_fx1_instr_i1_s1_dep_hit] => :rv0_fx1_instr_i1_s1_dep_hit
  port [:rv_deps0, :rv0_fx1_instr_i1_s1_itag] => :rv0_fx1_instr_i1_s1_itag
  port [:rv_deps0, :rv0_fx1_instr_i1_s2_dep_hit] => :rv0_fx1_instr_i1_s2_dep_hit
  port [:rv_deps0, :rv0_fx1_instr_i1_s2_itag] => :rv0_fx1_instr_i1_s2_itag
  port [:rv_deps0, :rv0_fx1_instr_i1_s3_dep_hit] => :rv0_fx1_instr_i1_s3_dep_hit
  port [:rv_deps0, :rv0_fx1_instr_i1_s3_itag] => :rv0_fx1_instr_i1_s3_itag
  port [:rv_deps0, :rv0_lq_instr_i0_vld] => :rv0_lq_instr_i0_vld
  port [:rv_deps0, :rv0_lq_instr_i0_rte_lq] => :rv0_lq_instr_i0_rte_lq
  port [:rv_deps0, :rv0_lq_instr_i0_instr] => :rv0_lq_instr_i0_instr
  port [:rv_deps0, :rv0_lq_instr_i0_ucode] => :rv0_lq_instr_i0_ucode
  port [:rv_deps0, :rv0_lq_instr_i0_ucode_cnt] => :rv0_lq_instr_i0_ucode_cnt
  port [:rv_deps0, :rv0_lq_instr_i0_itag] => :rv0_lq_instr_i0_itag
  port [:rv_deps0, :rv0_lq_instr_i0_ord] => :rv0_lq_instr_i0_ord
  port [:rv_deps0, :rv0_lq_instr_i0_cord] => :rv0_lq_instr_i0_cord
  port [:rv_deps0, :rv0_lq_instr_i0_spec] => :rv0_lq_instr_i0_spec
  port [:rv_deps0, :rv0_lq_instr_i0_t1_v] => :rv0_lq_instr_i0_t1_v
  port [:rv_deps0, :rv0_lq_instr_i0_t1_p] => :rv0_lq_instr_i0_t1_p
  port [:rv_deps0, :rv0_lq_instr_i0_t2_v] => :rv0_lq_instr_i0_t2_v
  port [:rv_deps0, :rv0_lq_instr_i0_t2_p] => :rv0_lq_instr_i0_t2_p
  port [:rv_deps0, :rv0_lq_instr_i0_t2_t] => :rv0_lq_instr_i0_t2_t
  port [:rv_deps0, :rv0_lq_instr_i0_t3_v] => :rv0_lq_instr_i0_t3_v
  port [:rv_deps0, :rv0_lq_instr_i0_t3_p] => :rv0_lq_instr_i0_t3_p
  port [:rv_deps0, :rv0_lq_instr_i0_t3_t] => :rv0_lq_instr_i0_t3_t
  port [:rv_deps0, :rv0_lq_instr_i0_s1_v] => :rv0_lq_instr_i0_s1_v
  port [:rv_deps0, :rv0_lq_instr_i0_s1_p] => :rv0_lq_instr_i0_s1_p
  port [:rv_deps0, :rv0_lq_instr_i0_s1_t] => :rv0_lq_instr_i0_s1_t
  port [:rv_deps0, :rv0_lq_instr_i0_s2_v] => :rv0_lq_instr_i0_s2_v
  port [:rv_deps0, :rv0_lq_instr_i0_s2_p] => :rv0_lq_instr_i0_s2_p
  port [:rv_deps0, :rv0_lq_instr_i0_s2_t] => :rv0_lq_instr_i0_s2_t
  port [:rv_deps0, :rv0_lq_instr_i0_isLoad] => :rv0_lq_instr_i0_isLoad
  port [:rv_deps0, :rv0_lq_instr_i0_spare] => :rv0_lq_instr_i0_spare
  port [:rv_deps0, :rv0_lq_instr_i0_is_brick] => :rv0_lq_instr_i0_is_brick
  port [:rv_deps0, :rv0_lq_instr_i0_brick] => :rv0_lq_instr_i0_brick
  port [:rv_deps0, :rv0_lq_instr_i1_vld] => :rv0_lq_instr_i1_vld
  port [:rv_deps0, :rv0_lq_instr_i1_rte_lq] => :rv0_lq_instr_i1_rte_lq
  port [:rv_deps0, :rv0_lq_instr_i1_instr] => :rv0_lq_instr_i1_instr
  port [:rv_deps0, :rv0_lq_instr_i1_ucode] => :rv0_lq_instr_i1_ucode
  port [:rv_deps0, :rv0_lq_instr_i1_ucode_cnt] => :rv0_lq_instr_i1_ucode_cnt
  port [:rv_deps0, :rv0_lq_instr_i1_itag] => :rv0_lq_instr_i1_itag
  port [:rv_deps0, :rv0_lq_instr_i1_ord] => :rv0_lq_instr_i1_ord
  port [:rv_deps0, :rv0_lq_instr_i1_cord] => :rv0_lq_instr_i1_cord
  port [:rv_deps0, :rv0_lq_instr_i1_spec] => :rv0_lq_instr_i1_spec
  port [:rv_deps0, :rv0_lq_instr_i1_t1_v] => :rv0_lq_instr_i1_t1_v
  port [:rv_deps0, :rv0_lq_instr_i1_t1_p] => :rv0_lq_instr_i1_t1_p
  port [:rv_deps0, :rv0_lq_instr_i1_t2_v] => :rv0_lq_instr_i1_t2_v
  port [:rv_deps0, :rv0_lq_instr_i1_t2_p] => :rv0_lq_instr_i1_t2_p
  port [:rv_deps0, :rv0_lq_instr_i1_t2_t] => :rv0_lq_instr_i1_t2_t
  port [:rv_deps0, :rv0_lq_instr_i1_t3_v] => :rv0_lq_instr_i1_t3_v
  port [:rv_deps0, :rv0_lq_instr_i1_t3_p] => :rv0_lq_instr_i1_t3_p
  port [:rv_deps0, :rv0_lq_instr_i1_t3_t] => :rv0_lq_instr_i1_t3_t
  port [:rv_deps0, :rv0_lq_instr_i1_s1_v] => :rv0_lq_instr_i1_s1_v
  port [:rv_deps0, :rv0_lq_instr_i1_s1_p] => :rv0_lq_instr_i1_s1_p
  port [:rv_deps0, :rv0_lq_instr_i1_s1_t] => :rv0_lq_instr_i1_s1_t
  port [:rv_deps0, :rv0_lq_instr_i1_s2_v] => :rv0_lq_instr_i1_s2_v
  port [:rv_deps0, :rv0_lq_instr_i1_s2_p] => :rv0_lq_instr_i1_s2_p
  port [:rv_deps0, :rv0_lq_instr_i1_s2_t] => :rv0_lq_instr_i1_s2_t
  port [:rv_deps0, :rv0_lq_instr_i1_isLoad] => :rv0_lq_instr_i1_isLoad
  port [:rv_deps0, :rv0_lq_instr_i1_spare] => :rv0_lq_instr_i1_spare
  port [:rv_deps0, :rv0_lq_instr_i1_is_brick] => :rv0_lq_instr_i1_is_brick
  port [:rv_deps0, :rv0_lq_instr_i1_brick] => :rv0_lq_instr_i1_brick
  port [:rv_deps0, :rv_lq_rv1_i0_vld] => :rv_lq_rv1_i0_vld
  port [:rv_deps0, :rv_lq_rv1_i0_ucode_preissue] => :rv_lq_rv1_i0_ucode_preissue
  port [:rv_deps0, :rv_lq_rv1_i0_2ucode] => :rv_lq_rv1_i0_2ucode
  port [:rv_deps0, :rv_lq_rv1_i0_ucode_cnt] => :rv_lq_rv1_i0_ucode_cnt
  port [:rv_deps0, :rv_lq_rv1_i0_s3_t] => :rv_lq_rv1_i0_s3_t
  port [:rv_deps0, :rv_lq_rv1_i0_isLoad] => :rv_lq_rv1_i0_isLoad
  port [:rv_deps0, :rv_lq_rv1_i0_isStore] => :rv_lq_rv1_i0_isStore
  port [:rv_deps0, :rv_lq_rv1_i0_itag] => :rv_lq_rv1_i0_itag
  port [:rv_deps0, :rv_lq_rv1_i0_rte_lq] => :rv_lq_rv1_i0_rte_lq
  port [:rv_deps0, :rv_lq_rv1_i0_rte_sq] => :rv_lq_rv1_i0_rte_sq
  port [:rv_deps0, :rv_lq_rv1_i0_ifar] => :rv_lq_rv1_i0_ifar
  port [:rv_deps0, :rv_lq_rv1_i1_vld] => :rv_lq_rv1_i1_vld
  port [:rv_deps0, :rv_lq_rv1_i1_ucode_preissue] => :rv_lq_rv1_i1_ucode_preissue
  port [:rv_deps0, :rv_lq_rv1_i1_2ucode] => :rv_lq_rv1_i1_2ucode
  port [:rv_deps0, :rv_lq_rv1_i1_ucode_cnt] => :rv_lq_rv1_i1_ucode_cnt
  port [:rv_deps0, :rv_lq_rv1_i1_s3_t] => :rv_lq_rv1_i1_s3_t
  port [:rv_deps0, :rv_lq_rv1_i1_isLoad] => :rv_lq_rv1_i1_isLoad
  port [:rv_deps0, :rv_lq_rv1_i1_isStore] => :rv_lq_rv1_i1_isStore
  port [:rv_deps0, :rv_lq_rv1_i1_itag] => :rv_lq_rv1_i1_itag
  port [:rv_deps0, :rv_lq_rv1_i1_rte_lq] => :rv_lq_rv1_i1_rte_lq
  port [:rv_deps0, :rv_lq_rv1_i1_rte_sq] => :rv_lq_rv1_i1_rte_sq
  port [:rv_deps0, :rv_lq_rv1_i1_ifar] => :rv_lq_rv1_i1_ifar
  port [:rv_deps0, :rv0_lq_instr_i0_s1_dep_hit] => :rv0_lq_instr_i0_s1_dep_hit
  port [:rv_deps0, :rv0_lq_instr_i0_s1_itag] => :rv0_lq_instr_i0_s1_itag
  port [:rv_deps0, :rv0_lq_instr_i0_s2_dep_hit] => :rv0_lq_instr_i0_s2_dep_hit
  port [:rv_deps0, :rv0_lq_instr_i0_s2_itag] => :rv0_lq_instr_i0_s2_itag
  port [:rv_deps0, :rv0_lq_instr_i1_s1_dep_hit] => :rv0_lq_instr_i1_s1_dep_hit
  port [:rv_deps0, :rv0_lq_instr_i1_s1_itag] => :rv0_lq_instr_i1_s1_itag
  port [:rv_deps0, :rv0_lq_instr_i1_s2_dep_hit] => :rv0_lq_instr_i1_s2_dep_hit
  port [:rv_deps0, :rv0_lq_instr_i1_s2_itag] => :rv0_lq_instr_i1_s2_itag
  port [:rv_deps0, :rv0_axu0_instr_i0_vld] => :rv0_axu0_instr_i0_vld
  port [:rv_deps0, :rv0_axu0_instr_i0_rte_axu0] => :rv0_axu0_instr_i0_rte_axu0
  port [:rv_deps0, :rv0_axu0_instr_i0_instr] => :rv0_axu0_instr_i0_instr
  port [:rv_deps0, :rv0_axu0_instr_i0_ucode] => :rv0_axu0_instr_i0_ucode
  port [:rv_deps0, :rv0_axu0_instr_i0_itag] => :rv0_axu0_instr_i0_itag
  port [:rv_deps0, :rv0_axu0_instr_i0_ord] => :rv0_axu0_instr_i0_ord
  port [:rv_deps0, :rv0_axu0_instr_i0_cord] => :rv0_axu0_instr_i0_cord
  port [:rv_deps0, :rv0_axu0_instr_i0_t1_v] => :rv0_axu0_instr_i0_t1_v
  port [:rv_deps0, :rv0_axu0_instr_i0_t1_p] => :rv0_axu0_instr_i0_t1_p
  port [:rv_deps0, :rv0_axu0_instr_i0_t2_p] => :rv0_axu0_instr_i0_t2_p
  port [:rv_deps0, :rv0_axu0_instr_i0_t3_p] => :rv0_axu0_instr_i0_t3_p
  port [:rv_deps0, :rv0_axu0_instr_i0_s1_v] => :rv0_axu0_instr_i0_s1_v
  port [:rv_deps0, :rv0_axu0_instr_i0_s1_p] => :rv0_axu0_instr_i0_s1_p
  port [:rv_deps0, :rv0_axu0_instr_i0_s2_v] => :rv0_axu0_instr_i0_s2_v
  port [:rv_deps0, :rv0_axu0_instr_i0_s2_p] => :rv0_axu0_instr_i0_s2_p
  port [:rv_deps0, :rv0_axu0_instr_i0_s3_v] => :rv0_axu0_instr_i0_s3_v
  port [:rv_deps0, :rv0_axu0_instr_i0_s3_p] => :rv0_axu0_instr_i0_s3_p
  port [:rv_deps0, :rv0_axu0_instr_i0_isStore] => :rv0_axu0_instr_i0_isStore
  port [:rv_deps0, :rv0_axu0_instr_i0_spare] => :rv0_axu0_instr_i0_spare
  port [:rv_deps0, :rv0_axu0_instr_i1_vld] => :rv0_axu0_instr_i1_vld
  port [:rv_deps0, :rv0_axu0_instr_i1_rte_axu0] => :rv0_axu0_instr_i1_rte_axu0
  port [:rv_deps0, :rv0_axu0_instr_i1_instr] => :rv0_axu0_instr_i1_instr
  port [:rv_deps0, :rv0_axu0_instr_i1_ucode] => :rv0_axu0_instr_i1_ucode
  port [:rv_deps0, :rv0_axu0_instr_i1_itag] => :rv0_axu0_instr_i1_itag
  port [:rv_deps0, :rv0_axu0_instr_i1_ord] => :rv0_axu0_instr_i1_ord
  port [:rv_deps0, :rv0_axu0_instr_i1_cord] => :rv0_axu0_instr_i1_cord
  port [:rv_deps0, :rv0_axu0_instr_i1_t1_v] => :rv0_axu0_instr_i1_t1_v
  port [:rv_deps0, :rv0_axu0_instr_i1_t1_p] => :rv0_axu0_instr_i1_t1_p
  port [:rv_deps0, :rv0_axu0_instr_i1_t2_p] => :rv0_axu0_instr_i1_t2_p
  port [:rv_deps0, :rv0_axu0_instr_i1_t3_p] => :rv0_axu0_instr_i1_t3_p
  port [:rv_deps0, :rv0_axu0_instr_i1_s1_v] => :rv0_axu0_instr_i1_s1_v
  port [:rv_deps0, :rv0_axu0_instr_i1_s1_p] => :rv0_axu0_instr_i1_s1_p
  port [:rv_deps0, :rv0_axu0_instr_i1_s2_v] => :rv0_axu0_instr_i1_s2_v
  port [:rv_deps0, :rv0_axu0_instr_i1_s2_p] => :rv0_axu0_instr_i1_s2_p
  port [:rv_deps0, :rv0_axu0_instr_i1_s3_v] => :rv0_axu0_instr_i1_s3_v
  port [:rv_deps0, :rv0_axu0_instr_i1_s3_p] => :rv0_axu0_instr_i1_s3_p
  port [:rv_deps0, :rv0_axu0_instr_i1_isStore] => :rv0_axu0_instr_i1_isStore
  port [:rv_deps0, :rv0_axu0_instr_i1_spare] => :rv0_axu0_instr_i1_spare
  port [:rv_deps0, :rv0_axu0_instr_i0_s1_dep_hit] => :rv0_axu0_instr_i0_s1_dep_hit
  port [:rv_deps0, :rv0_axu0_instr_i0_s1_itag] => :rv0_axu0_instr_i0_s1_itag
  port [:rv_deps0, :rv0_axu0_instr_i0_s2_dep_hit] => :rv0_axu0_instr_i0_s2_dep_hit
  port [:rv_deps0, :rv0_axu0_instr_i0_s2_itag] => :rv0_axu0_instr_i0_s2_itag
  port [:rv_deps0, :rv0_axu0_instr_i0_s3_dep_hit] => :rv0_axu0_instr_i0_s3_dep_hit
  port [:rv_deps0, :rv0_axu0_instr_i0_s3_itag] => :rv0_axu0_instr_i0_s3_itag
  port [:rv_deps0, :rv0_axu0_instr_i1_s1_dep_hit] => :rv0_axu0_instr_i1_s1_dep_hit
  port [:rv_deps0, :rv0_axu0_instr_i1_s1_itag] => :rv0_axu0_instr_i1_s1_itag
  port [:rv_deps0, :rv0_axu0_instr_i1_s2_dep_hit] => :rv0_axu0_instr_i1_s2_dep_hit
  port [:rv_deps0, :rv0_axu0_instr_i1_s2_itag] => :rv0_axu0_instr_i1_s2_itag
  port [:rv_deps0, :rv0_axu0_instr_i1_s3_dep_hit] => :rv0_axu0_instr_i1_s3_dep_hit
  port [:rv_deps0, :rv0_axu0_instr_i1_s3_itag] => :rv0_axu0_instr_i1_s3_itag
  port :vdd => [:rv_deps0, :vdd]
  port :gnd => [:rv_deps0, :gnd]
  port :clk => [:rv_deps0, :clk]
  port :rst => [:rv_deps0, :rst]
  port :func_sl_thold_1 => [:rv_deps0, :func_sl_thold_1]
  port :sg_1 => [:rv_deps0, :sg_1]
  port :clkoff_dc_b => [:rv_deps0, :clkoff_b]
  port :act_dis => [:rv_deps0, :act_dis]
  port :rp_rv_ccflush_dc => [:rv_deps0, :ccflush_dc]
  port :d_mode => [:rv_deps0, :d_mode]
  port :rv_deps0_delay_lclkr => [:rv_deps0, :delay_lclkr]
  port :rv_deps0_mpw1_b => [:rv_deps0, :mpw1_b]
  port :mpw2_dc_b => [:rv_deps0, :mpw2_b]
  port :rv_deps0_scan_in => [:rv_deps0, :scan_in]
  port [:rv_deps0, :scan_out] => :rv_deps0_scan_out

  instance :fx0_rvs, RvFx0Rvs
  port :rv0_fx0_instr_i0_vld => [:fx0_rvs, :rv0_instr_i0_vld]
  port :rv0_fx0_instr_i0_rte_fx0 => [:fx0_rvs, :rv0_instr_i0_rte_fx0]
  port :rv0_fx0_instr_i1_vld => [:fx0_rvs, :rv0_instr_i1_vld]
  port :rv0_fx0_instr_i1_rte_fx0 => [:fx0_rvs, :rv0_instr_i1_rte_fx0]
  port :rv0_fx0_instr_i0_instr => [:fx0_rvs, :rv0_instr_i0_instr]
  port :rv0_fx0_instr_i0_ifar => [:fx0_rvs, :rv0_instr_i0_ifar]
  port :rv0_fx0_instr_i0_ucode => [:fx0_rvs, :rv0_instr_i0_ucode]
  port :rv0_fx0_instr_i0_ucode_cnt => [:fx0_rvs, :rv0_instr_i0_ucode_cnt]
  port :rv0_fx0_instr_i0_itag => [:fx0_rvs, :rv0_instr_i0_itag]
  port :rv0_fx0_instr_i0_ord => [:fx0_rvs, :rv0_instr_i0_ord]
  port :rv0_fx0_instr_i0_cord => [:fx0_rvs, :rv0_instr_i0_cord]
  port :rv0_fx0_instr_i0_t1_v => [:fx0_rvs, :rv0_instr_i0_t1_v]
  port :rv0_fx0_instr_i0_t1_p => [:fx0_rvs, :rv0_instr_i0_t1_p]
  port :rv0_fx0_instr_i0_t1_t => [:fx0_rvs, :rv0_instr_i0_t1_t]
  port :rv0_fx0_instr_i0_t2_v => [:fx0_rvs, :rv0_instr_i0_t2_v]
  port :rv0_fx0_instr_i0_t2_p => [:fx0_rvs, :rv0_instr_i0_t2_p]
  port :rv0_fx0_instr_i0_t2_t => [:fx0_rvs, :rv0_instr_i0_t2_t]
  port :rv0_fx0_instr_i0_t3_v => [:fx0_rvs, :rv0_instr_i0_t3_v]
  port :rv0_fx0_instr_i0_t3_p => [:fx0_rvs, :rv0_instr_i0_t3_p]
  port :rv0_fx0_instr_i0_t3_t => [:fx0_rvs, :rv0_instr_i0_t3_t]
  port :rv0_fx0_instr_i0_s1_v => [:fx0_rvs, :rv0_instr_i0_s1_v]
  port :rv0_fx0_instr_i0_s1_p => [:fx0_rvs, :rv0_instr_i0_s1_p]
  port :rv0_fx0_instr_i0_s1_t => [:fx0_rvs, :rv0_instr_i0_s1_t]
  port :rv0_fx0_instr_i0_s2_v => [:fx0_rvs, :rv0_instr_i0_s2_v]
  port :rv0_fx0_instr_i0_s2_p => [:fx0_rvs, :rv0_instr_i0_s2_p]
  port :rv0_fx0_instr_i0_s2_t => [:fx0_rvs, :rv0_instr_i0_s2_t]
  port :rv0_fx0_instr_i0_s3_v => [:fx0_rvs, :rv0_instr_i0_s3_v]
  port :rv0_fx0_instr_i0_s3_p => [:fx0_rvs, :rv0_instr_i0_s3_p]
  port :rv0_fx0_instr_i0_s3_t => [:fx0_rvs, :rv0_instr_i0_s3_t]
  port :rv0_fx0_instr_i0_ilat => [:fx0_rvs, :rv0_instr_i0_ilat]
  port :rv0_fx0_instr_i0_spare => [:fx0_rvs, :rv0_instr_i0_spare]
  port :rv0_fx0_instr_i0_is_brick => [:fx0_rvs, :rv0_instr_i0_is_brick]
  port :rv0_fx0_instr_i0_brick => [:fx0_rvs, :rv0_instr_i0_brick]
  port :rv0_fx0_instr_i0_branch => [:fx0_rvs, :rv0_instr_i0_branch]
  port :rv0_fx0_instr_i1_instr => [:fx0_rvs, :rv0_instr_i1_instr]
  port :rv0_fx0_instr_i1_ifar => [:fx0_rvs, :rv0_instr_i1_ifar]
  port :rv0_fx0_instr_i1_ucode => [:fx0_rvs, :rv0_instr_i1_ucode]
  port :rv0_fx0_instr_i1_ucode_cnt => [:fx0_rvs, :rv0_instr_i1_ucode_cnt]
  port :rv0_fx0_instr_i1_itag => [:fx0_rvs, :rv0_instr_i1_itag]
  port :rv0_fx0_instr_i1_ord => [:fx0_rvs, :rv0_instr_i1_ord]
  port :rv0_fx0_instr_i1_cord => [:fx0_rvs, :rv0_instr_i1_cord]
  port :rv0_fx0_instr_i1_t1_v => [:fx0_rvs, :rv0_instr_i1_t1_v]
  port :rv0_fx0_instr_i1_t1_p => [:fx0_rvs, :rv0_instr_i1_t1_p]
  port :rv0_fx0_instr_i1_t1_t => [:fx0_rvs, :rv0_instr_i1_t1_t]
  port :rv0_fx0_instr_i1_t2_v => [:fx0_rvs, :rv0_instr_i1_t2_v]
  port :rv0_fx0_instr_i1_t2_p => [:fx0_rvs, :rv0_instr_i1_t2_p]
  port :rv0_fx0_instr_i1_t2_t => [:fx0_rvs, :rv0_instr_i1_t2_t]
  port :rv0_fx0_instr_i1_t3_v => [:fx0_rvs, :rv0_instr_i1_t3_v]
  port :rv0_fx0_instr_i1_t3_p => [:fx0_rvs, :rv0_instr_i1_t3_p]
  port :rv0_fx0_instr_i1_t3_t => [:fx0_rvs, :rv0_instr_i1_t3_t]
  port :rv0_fx0_instr_i1_s1_v => [:fx0_rvs, :rv0_instr_i1_s1_v]
  port :rv0_fx0_instr_i1_s1_p => [:fx0_rvs, :rv0_instr_i1_s1_p]
  port :rv0_fx0_instr_i1_s1_t => [:fx0_rvs, :rv0_instr_i1_s1_t]
  port :rv0_fx0_instr_i1_s2_v => [:fx0_rvs, :rv0_instr_i1_s2_v]
  port :rv0_fx0_instr_i1_s2_p => [:fx0_rvs, :rv0_instr_i1_s2_p]
  port :rv0_fx0_instr_i1_s2_t => [:fx0_rvs, :rv0_instr_i1_s2_t]
  port :rv0_fx0_instr_i1_s3_v => [:fx0_rvs, :rv0_instr_i1_s3_v]
  port :rv0_fx0_instr_i1_s3_p => [:fx0_rvs, :rv0_instr_i1_s3_p]
  port :rv0_fx0_instr_i1_s3_t => [:fx0_rvs, :rv0_instr_i1_s3_t]
  port :rv0_fx0_instr_i1_ilat => [:fx0_rvs, :rv0_instr_i1_ilat]
  port :rv0_fx0_instr_i1_spare => [:fx0_rvs, :rv0_instr_i1_spare]
  port :rv0_fx0_instr_i1_is_brick => [:fx0_rvs, :rv0_instr_i1_is_brick]
  port :rv0_fx0_instr_i1_brick => [:fx0_rvs, :rv0_instr_i1_brick]
  port :rv0_fx0_instr_i1_branch => [:fx0_rvs, :rv0_instr_i1_branch]
  port :rv0_fx0_instr_i0_s1_dep_hit => [:fx0_rvs, :rv0_instr_i0_s1_dep_hit]
  port :rv0_fx0_instr_i0_s1_itag => [:fx0_rvs, :rv0_instr_i0_s1_itag]
  port :rv0_fx0_instr_i0_s2_dep_hit => [:fx0_rvs, :rv0_instr_i0_s2_dep_hit]
  port :rv0_fx0_instr_i0_s2_itag => [:fx0_rvs, :rv0_instr_i0_s2_itag]
  port :rv0_fx0_instr_i0_s3_dep_hit => [:fx0_rvs, :rv0_instr_i0_s3_dep_hit]
  port :rv0_fx0_instr_i0_s3_itag => [:fx0_rvs, :rv0_instr_i0_s3_itag]
  port :rv0_fx0_instr_i1_s1_dep_hit => [:fx0_rvs, :rv0_instr_i1_s1_dep_hit]
  port :rv0_fx0_instr_i1_s1_itag => [:fx0_rvs, :rv0_instr_i1_s1_itag]
  port :rv0_fx0_instr_i1_s2_dep_hit => [:fx0_rvs, :rv0_instr_i1_s2_dep_hit]
  port :rv0_fx0_instr_i1_s2_itag => [:fx0_rvs, :rv0_instr_i1_s2_itag]
  port :rv0_fx0_instr_i1_s3_dep_hit => [:fx0_rvs, :rv0_instr_i1_s3_dep_hit]
  port :rv0_fx0_instr_i1_s3_itag => [:fx0_rvs, :rv0_instr_i1_s3_itag]
  port [:fx0_rvs, :rv_iu_fx0_credit_free] => :rv_iu_fx0_credit_free
  port :cp_flush => [:fx0_rvs, :cp_flush]
  port :cp_next_itag => [:fx0_rvs, :cp_next_itag]
  port [:fx0_rvs, :rv_byp_fx0_vld] => :rv_byp_fx0_vld
  port [:fx0_rvs, :rv_byp_fx0_itag] => :rv_byp_fx0_itag
  port [:fx0_rvs, :rv_byp_fx0_ord] => :rv_byp_fx0_ord
  port [:fx0_rvs, :rv_byp_fx0_t1_v] => :rv_byp_fx0_t1_v
  port [:fx0_rvs, :rv_byp_fx0_t1_t] => :rv_byp_fx0_t1_t
  port [:fx0_rvs, :rv_byp_fx0_t2_v] => :rv_byp_fx0_t2_v
  port [:fx0_rvs, :rv_byp_fx0_t2_t] => :rv_byp_fx0_t2_t
  port [:fx0_rvs, :rv_byp_fx0_t3_v] => :rv_byp_fx0_t3_v
  port [:fx0_rvs, :rv_byp_fx0_t3_t] => :rv_byp_fx0_t3_t
  port [:fx0_rvs, :rv_byp_fx0_s1_t] => :rv_byp_fx0_s1_t
  port [:fx0_rvs, :rv_byp_fx0_s2_t] => :rv_byp_fx0_s2_t
  port [:fx0_rvs, :rv_byp_fx0_s3_t] => :rv_byp_fx0_s3_t
  port [:fx0_rvs, :rv_byp_fx0_ilat] => :rv_byp_fx0_ilat
  port [:fx0_rvs, :rv_fx0_vld] => :rv_fx0_vld
  port [:fx0_rvs, :rv_fx0_s1_v] => :rv_fx0_s1_v
  port [:fx0_rvs, :rv_fx0_s1_p] => :rv_fx0_s1_p
  port [:fx0_rvs, :rv_fx0_s2_v] => :rv_fx0_s2_v
  port [:fx0_rvs, :rv_fx0_s2_p] => :rv_fx0_s2_p
  port [:fx0_rvs, :rv_fx0_s3_v] => :rv_fx0_s3_v
  port [:fx0_rvs, :rv_fx0_s3_p] => :rv_fx0_s3_p
  port [:fx0_rvs, :rv_fx0_ex0_itag] => :rv_fx0_ex0_itag
  port [:fx0_rvs, :rv_fx0_ex0_instr] => :rv_fx0_ex0_instr
  port [:fx0_rvs, :rv_fx0_ex0_ifar] => :rv_fx0_ex0_ifar
  port [:fx0_rvs, :rv_fx0_ex0_ucode] => :rv_fx0_ex0_ucode
  port [:fx0_rvs, :rv_fx0_ex0_ucode_cnt] => :rv_fx0_ex0_ucode_cnt
  port [:fx0_rvs, :rv_fx0_ex0_ord] => :rv_fx0_ex0_ord
  port [:fx0_rvs, :rv_fx0_ex0_t1_v] => :rv_fx0_ex0_t1_v
  port [:fx0_rvs, :rv_fx0_ex0_t1_p] => :rv_fx0_ex0_t1_p
  port [:fx0_rvs, :rv_fx0_ex0_t1_t] => :rv_fx0_ex0_t1_t
  port [:fx0_rvs, :rv_fx0_ex0_t2_v] => :rv_fx0_ex0_t2_v
  port [:fx0_rvs, :rv_fx0_ex0_t2_p] => :rv_fx0_ex0_t2_p
  port [:fx0_rvs, :rv_fx0_ex0_t2_t] => :rv_fx0_ex0_t2_t
  port [:fx0_rvs, :rv_fx0_ex0_t3_v] => :rv_fx0_ex0_t3_v
  port [:fx0_rvs, :rv_fx0_ex0_t3_p] => :rv_fx0_ex0_t3_p
  port [:fx0_rvs, :rv_fx0_ex0_t3_t] => :rv_fx0_ex0_t3_t
  port [:fx0_rvs, :rv_fx0_ex0_s1_v] => :rv_fx0_ex0_s1_v
  port [:fx0_rvs, :rv_fx0_ex0_s2_v] => :rv_fx0_ex0_s2_v
  port [:fx0_rvs, :rv_fx0_ex0_s2_t] => :rv_fx0_ex0_s2_t
  port [:fx0_rvs, :rv_fx0_ex0_s3_v] => :rv_fx0_ex0_s3_v
  port [:fx0_rvs, :rv_fx0_ex0_s3_t] => :rv_fx0_ex0_s3_t
  port [:fx0_rvs, :rv_fx0_ex0_branch] => :rv_fx0_ex0_branch
  port [:fx0_rvs, :rv_byp_fx0_s1_itag] => :rv_byp_fx0_s1_itag
  port [:fx0_rvs, :rv_byp_fx0_s2_itag] => :rv_byp_fx0_s2_itag
  port [:fx0_rvs, :rv_byp_fx0_s3_itag] => :rv_byp_fx0_s3_itag
  port [:fx0_rvs, :rv_byp_fx0_ex0_is_brick] => :rv_byp_fx0_ex0_is_brick
  port :fx0_rv_ex2_s1_abort => [:fx0_rvs, :fx0_rv_ex2_s1_abort]
  port :fx0_rv_ex2_s2_abort => [:fx0_rvs, :fx0_rv_ex2_s2_abort]
  port :fx0_rv_ex2_s3_abort => [:fx0_rvs, :fx0_rv_ex2_s3_abort]
  port :fx0_rv_itag_abort => [:fx0_rvs, :fx0_rv_itag_abort]
  port :fx1_rv_itag_abort => [:fx0_rvs, :fx1_rv_itag_abort]
  port :lq_rv_ext_itag0_abort => [:fx0_rvs, :lq_rv_ext_itag0_abort]
  port :lq_rv_ext_itag1_abort => [:fx0_rvs, :lq_rv_ext_itag1_abort]
  port :axu1_rv_ext_itag_abort => [:fx0_rvs, :axu1_rv_ext_itag_abort]
  port :axu0_rv_ext_itag_abort => [:fx0_rvs, :axu0_rv_ext_itag_abort]
  port :fx0_rv_itag_vld => [:fx0_rvs, :fx0_rv_itag_vld]
  port :fx0_rv_itag => [:fx0_rvs, :fx0_rv_itag]
  port :fx1_rv_itag_vld => [:fx0_rvs, :fx1_rv_itag_vld]
  port :fx1_rv_itag => [:fx0_rvs, :fx1_rv_itag]
  port :axu0_rv_ext_itag_vld => [:fx0_rvs, :axu0_rv_ext_itag_vld]
  port :axu0_rv_ext_itag => [:fx0_rvs, :axu0_rv_ext_itag]
  port :axu1_rv_ext_itag_vld => [:fx0_rvs, :axu1_rv_ext_itag_vld]
  port :axu1_rv_ext_itag => [:fx0_rvs, :axu1_rv_ext_itag]
  port :lq_rv_ext_itag0_vld => [:fx0_rvs, :lq_rv_ext_itag0_vld]
  port :lq_rv_ext_itag0 => [:fx0_rvs, :lq_rv_ext_itag0]
  port :lq_rv_itag1_vld => [:fx0_rvs, :lq_rv_itag1_vld]
  port :lq_rv_itag1 => [:fx0_rvs, :lq_rv_itag1]
  port :lq_rv_itag1_restart => [:fx0_rvs, :lq_rv_itag1_restart]
  port :lq_rv_itag1_hold => [:fx0_rvs, :lq_rv_itag1_hold]
  port :lq_rv_ext_itag1_vld => [:fx0_rvs, :lq_rv_ext_itag1_vld]
  port :lq_rv_ext_itag1 => [:fx0_rvs, :lq_rv_ext_itag1]
  port :lq_rv_ext_itag2_vld => [:fx0_rvs, :lq_rv_ext_itag2_vld]
  port :lq_rv_ext_itag2 => [:fx0_rvs, :lq_rv_ext_itag2]
  port :lq_rv_clr_hold => [:fx0_rvs, :lq_rv_clr_hold]
  port :fx0_release_ord_hold => [:fx0_rvs, :fx0_rv_ord_complete]
  port :fx0_rv_hold_all => [:fx0_rvs, :fx0_rv_hold_all]
  port [:fx0_rvs, :fx0_rv_ord_tid] => :fx0_rv_ord_tid
  port [:fx0_rvs, :rv_byp_fx0_ilat0_vld] => :rv_byp_fx0_ilat0_vld
  port [:fx0_rvs, :rv_byp_fx0_ilat1_vld] => :rv_byp_fx0_ilat1_vld
  port :rv1_fx1_ilat0_vld => [:fx0_rvs, :rv1_fx1_ilat0_vld]
  port :rv1_fx1_ilat0_itag => [:fx0_rvs, :rv1_fx1_ilat0_itag]
  port [:fx0_rvs, :rv1_fx0_ilat0_vld] => :rv1_fx0_ilat0_vld
  port [:fx0_rvs, :rv1_fx0_ilat0_itag] => :rv1_fx0_ilat0_itag
  port [:fx0_rvs, :fx0_rvs_perf_bus] => :fx0_rvs_perf_bus
  port [:fx0_rvs, :fx0_rvs_dbg_bus] => :fx0_rvs_dbg_bus
  port :vdd => [:fx0_rvs, :vdd]
  port :gnd => [:fx0_rvs, :gnd]
  port :clk => [:fx0_rvs, :clk]
  port :rst => [:fx0_rvs, :rst]
  port :func_sl_thold_1 => [:fx0_rvs, :func_sl_thold_1]
  port :sg_1 => [:fx0_rvs, :sg_1]
  port :clkoff_dc_b => [:fx0_rvs, :clkoff_b]
  port :act_dis => [:fx0_rvs, :act_dis]
  port :rp_rv_ccflush_dc => [:fx0_rvs, :ccflush_dc]
  port :d_mode => [:fx0_rvs, :d_mode]
  port :fx0_rvs_delay_lclkr => [:fx0_rvs, :delay_lclkr]
  port :fx0_rvs_mpw1_b => [:fx0_rvs, :mpw1_b]
  port :mpw2_dc_b => [:fx0_rvs, :mpw2_b]
  port :fx0_rvs_scan_in => [:fx0_rvs, :scan_in]
  port [:fx0_rvs, :scan_out] => :fx0_rvs_scan_out

  instance :fx1_rvs, RvFx1Rvs
  port :rv0_fx1_instr_i0_vld => [:fx1_rvs, :rv0_instr_i0_vld]
  port :rv0_fx1_instr_i0_rte_fx1 => [:fx1_rvs, :rv0_instr_i0_rte_fx1]
  port :rv0_fx1_instr_i1_vld => [:fx1_rvs, :rv0_instr_i1_vld]
  port :rv0_fx1_instr_i1_rte_fx1 => [:fx1_rvs, :rv0_instr_i1_rte_fx1]
  port :rv0_fx1_instr_i0_instr => [:fx1_rvs, :rv0_instr_i0_instr]
  port :rv0_fx1_instr_i0_ucode => [:fx1_rvs, :rv0_instr_i0_ucode]
  port :rv0_fx1_instr_i0_itag => [:fx1_rvs, :rv0_instr_i0_itag]
  port :rv0_fx1_instr_i0_t1_v => [:fx1_rvs, :rv0_instr_i0_t1_v]
  port :rv0_fx1_instr_i0_t1_p => [:fx1_rvs, :rv0_instr_i0_t1_p]
  port :rv0_fx1_instr_i0_t2_v => [:fx1_rvs, :rv0_instr_i0_t2_v]
  port :rv0_fx1_instr_i0_t2_p => [:fx1_rvs, :rv0_instr_i0_t2_p]
  port :rv0_fx1_instr_i0_t3_v => [:fx1_rvs, :rv0_instr_i0_t3_v]
  port :rv0_fx1_instr_i0_t3_p => [:fx1_rvs, :rv0_instr_i0_t3_p]
  port :rv0_fx1_instr_i0_s1_v => [:fx1_rvs, :rv0_instr_i0_s1_v]
  port :rv0_fx1_instr_i0_s1_p => [:fx1_rvs, :rv0_instr_i0_s1_p]
  port :rv0_fx1_instr_i0_s1_t => [:fx1_rvs, :rv0_instr_i0_s1_t]
  port :rv0_fx1_instr_i0_s2_v => [:fx1_rvs, :rv0_instr_i0_s2_v]
  port :rv0_fx1_instr_i0_s2_p => [:fx1_rvs, :rv0_instr_i0_s2_p]
  port :rv0_fx1_instr_i0_s2_t => [:fx1_rvs, :rv0_instr_i0_s2_t]
  port :rv0_fx1_instr_i0_s3_v => [:fx1_rvs, :rv0_instr_i0_s3_v]
  port :rv0_fx1_instr_i0_s3_p => [:fx1_rvs, :rv0_instr_i0_s3_p]
  port :rv0_fx1_instr_i0_s3_t => [:fx1_rvs, :rv0_instr_i0_s3_t]
  port :rv0_fx1_instr_i0_ilat => [:fx1_rvs, :rv0_instr_i0_ilat]
  port :rv0_fx1_instr_i0_isStore => [:fx1_rvs, :rv0_instr_i0_isStore]
  port :rv0_fx1_instr_i0_spare => [:fx1_rvs, :rv0_instr_i0_spare]
  port :rv0_fx1_instr_i0_is_brick => [:fx1_rvs, :rv0_instr_i0_is_brick]
  port :rv0_fx1_instr_i0_brick => [:fx1_rvs, :rv0_instr_i0_brick]
  port :rv0_fx1_instr_i1_instr => [:fx1_rvs, :rv0_instr_i1_instr]
  port :rv0_fx1_instr_i1_ucode => [:fx1_rvs, :rv0_instr_i1_ucode]
  port :rv0_fx1_instr_i1_itag => [:fx1_rvs, :rv0_instr_i1_itag]
  port :rv0_fx1_instr_i1_t1_v => [:fx1_rvs, :rv0_instr_i1_t1_v]
  port :rv0_fx1_instr_i1_t1_p => [:fx1_rvs, :rv0_instr_i1_t1_p]
  port :rv0_fx1_instr_i1_t2_v => [:fx1_rvs, :rv0_instr_i1_t2_v]
  port :rv0_fx1_instr_i1_t2_p => [:fx1_rvs, :rv0_instr_i1_t2_p]
  port :rv0_fx1_instr_i1_t3_v => [:fx1_rvs, :rv0_instr_i1_t3_v]
  port :rv0_fx1_instr_i1_t3_p => [:fx1_rvs, :rv0_instr_i1_t3_p]
  port :rv0_fx1_instr_i1_s1_v => [:fx1_rvs, :rv0_instr_i1_s1_v]
  port :rv0_fx1_instr_i1_s1_p => [:fx1_rvs, :rv0_instr_i1_s1_p]
  port :rv0_fx1_instr_i1_s1_t => [:fx1_rvs, :rv0_instr_i1_s1_t]
  port :rv0_fx1_instr_i1_s2_v => [:fx1_rvs, :rv0_instr_i1_s2_v]
  port :rv0_fx1_instr_i1_s2_p => [:fx1_rvs, :rv0_instr_i1_s2_p]
  port :rv0_fx1_instr_i1_s2_t => [:fx1_rvs, :rv0_instr_i1_s2_t]
  port :rv0_fx1_instr_i1_s3_v => [:fx1_rvs, :rv0_instr_i1_s3_v]
  port :rv0_fx1_instr_i1_s3_p => [:fx1_rvs, :rv0_instr_i1_s3_p]
  port :rv0_fx1_instr_i1_s3_t => [:fx1_rvs, :rv0_instr_i1_s3_t]
  port :rv0_fx1_instr_i1_ilat => [:fx1_rvs, :rv0_instr_i1_ilat]
  port :rv0_fx1_instr_i1_isStore => [:fx1_rvs, :rv0_instr_i1_isStore]
  port :rv0_fx1_instr_i1_spare => [:fx1_rvs, :rv0_instr_i1_spare]
  port :rv0_fx1_instr_i1_is_brick => [:fx1_rvs, :rv0_instr_i1_is_brick]
  port :rv0_fx1_instr_i1_brick => [:fx1_rvs, :rv0_instr_i1_brick]
  port :rv0_fx1_instr_i0_s1_dep_hit => [:fx1_rvs, :rv0_instr_i0_s1_dep_hit]
  port :rv0_fx1_instr_i0_s1_itag => [:fx1_rvs, :rv0_instr_i0_s1_itag]
  port :rv0_fx1_instr_i0_s2_dep_hit => [:fx1_rvs, :rv0_instr_i0_s2_dep_hit]
  port :rv0_fx1_instr_i0_s2_itag => [:fx1_rvs, :rv0_instr_i0_s2_itag]
  port :rv0_fx1_instr_i0_s3_dep_hit => [:fx1_rvs, :rv0_instr_i0_s3_dep_hit]
  port :rv0_fx1_instr_i0_s3_itag => [:fx1_rvs, :rv0_instr_i0_s3_itag]
  port :rv0_fx1_instr_i1_s1_dep_hit => [:fx1_rvs, :rv0_instr_i1_s1_dep_hit]
  port :rv0_fx1_instr_i1_s1_itag => [:fx1_rvs, :rv0_instr_i1_s1_itag]
  port :rv0_fx1_instr_i1_s2_dep_hit => [:fx1_rvs, :rv0_instr_i1_s2_dep_hit]
  port :rv0_fx1_instr_i1_s2_itag => [:fx1_rvs, :rv0_instr_i1_s2_itag]
  port :rv0_fx1_instr_i1_s3_dep_hit => [:fx1_rvs, :rv0_instr_i1_s3_dep_hit]
  port :rv0_fx1_instr_i1_s3_itag => [:fx1_rvs, :rv0_instr_i1_s3_itag]
  port [:fx1_rvs, :rv_iu_fx1_credit_free] => :rv_iu_fx1_credit_free
  port :cp_flush => [:fx1_rvs, :cp_flush]
  port [:fx1_rvs, :rv_fx1_vld] => :rv_fx1_vld
  port [:fx1_rvs, :rv_fx1_s1_v] => :rv_fx1_s1_v
  port [:fx1_rvs, :rv_fx1_s1_p] => :rv_fx1_s1_p
  port [:fx1_rvs, :rv_fx1_s2_v] => :rv_fx1_s2_v
  port [:fx1_rvs, :rv_fx1_s2_p] => :rv_fx1_s2_p
  port [:fx1_rvs, :rv_fx1_s3_v] => :rv_fx1_s3_v
  port [:fx1_rvs, :rv_fx1_s3_p] => :rv_fx1_s3_p
  port [:fx1_rvs, :rv_byp_fx1_vld] => :rv_byp_fx1_vld
  port [:fx1_rvs, :rv_byp_fx1_itag] => :rv_byp_fx1_itag
  port [:fx1_rvs, :rv_byp_fx1_t1_v] => :rv_byp_fx1_t1_v
  port [:fx1_rvs, :rv_byp_fx1_t2_v] => :rv_byp_fx1_t2_v
  port [:fx1_rvs, :rv_byp_fx1_t3_v] => :rv_byp_fx1_t3_v
  port [:fx1_rvs, :rv_byp_fx1_s1_t] => :rv_byp_fx1_s1_t
  port [:fx1_rvs, :rv_byp_fx1_s2_t] => :rv_byp_fx1_s2_t
  port [:fx1_rvs, :rv_byp_fx1_s3_t] => :rv_byp_fx1_s3_t
  port [:fx1_rvs, :rv_byp_fx1_ilat] => :rv_byp_fx1_ilat
  port [:fx1_rvs, :rv_byp_fx1_ex0_isStore] => :rv_byp_fx1_ex0_isStore
  port [:fx1_rvs, :rv_fx1_ex0_itag] => :rv_fx1_ex0_itag
  port [:fx1_rvs, :rv_fx1_ex0_instr] => :rv_fx1_ex0_instr
  port [:fx1_rvs, :rv_fx1_ex0_ucode] => :rv_fx1_ex0_ucode
  port [:fx1_rvs, :rv_fx1_ex0_t1_v] => :rv_fx1_ex0_t1_v
  port [:fx1_rvs, :rv_fx1_ex0_t1_p] => :rv_fx1_ex0_t1_p
  port [:fx1_rvs, :rv_fx1_ex0_t2_v] => :rv_fx1_ex0_t2_v
  port [:fx1_rvs, :rv_fx1_ex0_t2_p] => :rv_fx1_ex0_t2_p
  port [:fx1_rvs, :rv_fx1_ex0_t3_v] => :rv_fx1_ex0_t3_v
  port [:fx1_rvs, :rv_fx1_ex0_t3_p] => :rv_fx1_ex0_t3_p
  port [:fx1_rvs, :rv_fx1_ex0_s1_v] => :rv_fx1_ex0_s1_v
  port [:fx1_rvs, :rv_fx1_ex0_s3_t] => :rv_fx1_ex0_s3_t
  port [:fx1_rvs, :rv_fx1_ex0_isStore] => :rv_fx1_ex0_isStore
  port [:fx1_rvs, :rv_byp_fx1_s1_itag] => :rv_byp_fx1_s1_itag
  port [:fx1_rvs, :rv_byp_fx1_s2_itag] => :rv_byp_fx1_s2_itag
  port [:fx1_rvs, :rv_byp_fx1_s3_itag] => :rv_byp_fx1_s3_itag
  port :fx1_rv_ex2_s1_abort => [:fx1_rvs, :fx1_rv_ex2_s1_abort]
  port :fx1_rv_ex2_s2_abort => [:fx1_rvs, :fx1_rv_ex2_s2_abort]
  port :fx1_rv_ex2_s3_abort => [:fx1_rvs, :fx1_rv_ex2_s3_abort]
  port :fx0_rv_itag_abort => [:fx1_rvs, :fx0_rv_itag_abort]
  port :fx1_rv_itag_abort => [:fx1_rvs, :fx1_rv_itag_abort]
  port :lq_rv_ext_itag0_abort => [:fx1_rvs, :lq_rv_ext_itag0_abort]
  port :lq_rv_ext_itag1_abort => [:fx1_rvs, :lq_rv_ext_itag1_abort]
  port :axu1_rv_ext_itag_abort => [:fx1_rvs, :axu1_rv_ext_itag_abort]
  port :axu0_rv_ext_itag_abort => [:fx1_rvs, :axu0_rv_ext_itag_abort]
  port :fx0_rv_itag_vld => [:fx1_rvs, :fx0_rv_itag_vld]
  port :fx0_rv_itag => [:fx1_rvs, :fx0_rv_itag]
  port :fx1_rv_itag_vld => [:fx1_rvs, :fx1_rv_itag_vld]
  port :fx1_rv_itag => [:fx1_rvs, :fx1_rv_itag]
  port :axu0_rv_ext_itag_vld => [:fx1_rvs, :axu0_rv_ext_itag_vld]
  port :axu0_rv_ext_itag => [:fx1_rvs, :axu0_rv_ext_itag]
  port :axu1_rv_ext_itag_vld => [:fx1_rvs, :axu1_rv_ext_itag_vld]
  port :axu1_rv_ext_itag => [:fx1_rvs, :axu1_rv_ext_itag]
  port :lq_rv_ext_itag0_vld => [:fx1_rvs, :lq_rv_ext_itag0_vld]
  port :lq_rv_ext_itag0 => [:fx1_rvs, :lq_rv_ext_itag0]
  port :lq_rv_itag1_vld => [:fx1_rvs, :lq_rv_itag1_vld]
  port :lq_rv_itag1 => [:fx1_rvs, :lq_rv_itag1]
  port :lq_rv_itag1_restart => [:fx1_rvs, :lq_rv_itag1_restart]
  port :lq_rv_itag1_hold => [:fx1_rvs, :lq_rv_itag1_hold]
  port :lq_rv_ext_itag1_vld => [:fx1_rvs, :lq_rv_ext_itag1_vld]
  port :lq_rv_ext_itag1 => [:fx1_rvs, :lq_rv_ext_itag1]
  port :lq_rv_ext_itag2_vld => [:fx1_rvs, :lq_rv_ext_itag2_vld]
  port :lq_rv_ext_itag2 => [:fx1_rvs, :lq_rv_ext_itag2]
  port :lq_rv_clr_hold => [:fx1_rvs, :lq_rv_clr_hold]
  port :fx1_rv_hold_all => [:fx1_rvs, :fx1_rv_hold_all]
  port [:fx1_rvs, :rv_byp_fx1_ilat0_vld] => :rv_byp_fx1_ilat0_vld
  port [:fx1_rvs, :rv_byp_fx1_ilat1_vld] => :rv_byp_fx1_ilat1_vld
  port :rv1_fx0_ilat0_vld => [:fx1_rvs, :rv1_fx0_ilat0_vld]
  port :rv1_fx0_ilat0_itag => [:fx1_rvs, :rv1_fx0_ilat0_itag]
  port [:fx1_rvs, :rv1_fx1_ilat0_vld] => :rv1_fx1_ilat0_vld
  port [:fx1_rvs, :rv1_fx1_ilat0_itag] => :rv1_fx1_ilat0_itag
  port [:fx1_rvs, :fx1_rvs_perf_bus] => :fx1_rvs_perf_bus
  port [:fx1_rvs, :fx1_rvs_dbg_bus] => :fx1_rvs_dbg_bus
  port :vdd => [:fx1_rvs, :vdd]
  port :gnd => [:fx1_rvs, :gnd]
  port :clk => [:fx1_rvs, :clk]
  port :rst => [:fx1_rvs, :rst]
  port :func_sl_thold_1 => [:fx1_rvs, :func_sl_thold_1]
  port :sg_1 => [:fx1_rvs, :sg_1]
  port :clkoff_dc_b => [:fx1_rvs, :clkoff_b]
  port :act_dis => [:fx1_rvs, :act_dis]
  port :rp_rv_ccflush_dc => [:fx1_rvs, :ccflush_dc]
  port :d_mode => [:fx1_rvs, :d_mode]
  port :fx1_rvs_delay_lclkr => [:fx1_rvs, :delay_lclkr]
  port :fx1_rvs_mpw1_b => [:fx1_rvs, :mpw1_b]
  port :mpw2_dc_b => [:fx1_rvs, :mpw2_b]
  port :fx1_rvs_scan_in => [:fx1_rvs, :scan_in]
  port [:fx1_rvs, :scan_out] => :fx1_rvs_scan_out

  instance :lq0_rvs, RvLqRvs
  port :rv0_lq_instr_i0_vld => [:lq0_rvs, :rv0_instr_i0_vld]
  port :rv0_lq_instr_i0_rte_lq => [:lq0_rvs, :rv0_instr_i0_rte]
  port :rv0_lq_instr_i0_instr => [:lq0_rvs, :rv0_instr_i0_instr]
  port :rv0_lq_instr_i0_ucode => [:lq0_rvs, :rv0_instr_i0_ucode]
  port :rv0_lq_instr_i0_ucode_cnt => [:lq0_rvs, :rv0_instr_i0_ucode_cnt]
  port :rv0_lq_instr_i0_itag => [:lq0_rvs, :rv0_instr_i0_itag]
  port :rv0_lq_instr_i0_ord => [:lq0_rvs, :rv0_instr_i0_ord]
  port :rv0_lq_instr_i0_cord => [:lq0_rvs, :rv0_instr_i0_cord]
  port :rv0_lq_instr_i0_spec => [:lq0_rvs, :rv0_instr_i0_spec]
  port :rv0_lq_instr_i0_t1_v => [:lq0_rvs, :rv0_instr_i0_t1_v]
  port :rv0_lq_instr_i0_t1_p => [:lq0_rvs, :rv0_instr_i0_t1_p]
  port :rv0_lq_instr_i0_t2_v => [:lq0_rvs, :rv0_instr_i0_t2_v]
  port :rv0_lq_instr_i0_t2_p => [:lq0_rvs, :rv0_instr_i0_t2_p]
  port :rv0_lq_instr_i0_t2_t => [:lq0_rvs, :rv0_instr_i0_t2_t]
  port :rv0_lq_instr_i0_t3_v => [:lq0_rvs, :rv0_instr_i0_t3_v]
  port :rv0_lq_instr_i0_t3_p => [:lq0_rvs, :rv0_instr_i0_t3_p]
  port :rv0_lq_instr_i0_t3_t => [:lq0_rvs, :rv0_instr_i0_t3_t]
  port :rv0_lq_instr_i0_s1_v => [:lq0_rvs, :rv0_instr_i0_s1_v]
  port :rv0_lq_instr_i0_s1_p => [:lq0_rvs, :rv0_instr_i0_s1_p]
  port :rv0_lq_instr_i0_s1_t => [:lq0_rvs, :rv0_instr_i0_s1_t]
  port :rv0_lq_instr_i0_s2_v => [:lq0_rvs, :rv0_instr_i0_s2_v]
  port :rv0_lq_instr_i0_s2_p => [:lq0_rvs, :rv0_instr_i0_s2_p]
  port :rv0_lq_instr_i0_s2_t => [:lq0_rvs, :rv0_instr_i0_s2_t]
  port :rv0_lq_instr_i0_isLoad => [:lq0_rvs, :rv0_instr_i0_isLoad]
  port :rv0_lq_instr_i0_spare => [:lq0_rvs, :rv0_instr_i0_spare]
  port :rv0_lq_instr_i0_is_brick => [:lq0_rvs, :rv0_instr_i0_is_brick]
  port :rv0_lq_instr_i0_brick => [:lq0_rvs, :rv0_instr_i0_brick]
  port :rv0_lq_instr_i1_vld => [:lq0_rvs, :rv0_instr_i1_vld]
  port :rv0_lq_instr_i1_rte_lq => [:lq0_rvs, :rv0_instr_i1_rte]
  port :rv0_lq_instr_i1_instr => [:lq0_rvs, :rv0_instr_i1_instr]
  port :rv0_lq_instr_i1_ucode => [:lq0_rvs, :rv0_instr_i1_ucode]
  port :rv0_lq_instr_i1_ucode_cnt => [:lq0_rvs, :rv0_instr_i1_ucode_cnt]
  port :rv0_lq_instr_i1_itag => [:lq0_rvs, :rv0_instr_i1_itag]
  port :rv0_lq_instr_i1_ord => [:lq0_rvs, :rv0_instr_i1_ord]
  port :rv0_lq_instr_i1_cord => [:lq0_rvs, :rv0_instr_i1_cord]
  port :rv0_lq_instr_i1_spec => [:lq0_rvs, :rv0_instr_i1_spec]
  port :rv0_lq_instr_i1_t1_v => [:lq0_rvs, :rv0_instr_i1_t1_v]
  port :rv0_lq_instr_i1_t1_p => [:lq0_rvs, :rv0_instr_i1_t1_p]
  port :rv0_lq_instr_i1_t2_v => [:lq0_rvs, :rv0_instr_i1_t2_v]
  port :rv0_lq_instr_i1_t2_p => [:lq0_rvs, :rv0_instr_i1_t2_p]
  port :rv0_lq_instr_i1_t2_t => [:lq0_rvs, :rv0_instr_i1_t2_t]
  port :rv0_lq_instr_i1_t3_v => [:lq0_rvs, :rv0_instr_i1_t3_v]
  port :rv0_lq_instr_i1_t3_p => [:lq0_rvs, :rv0_instr_i1_t3_p]
  port :rv0_lq_instr_i1_t3_t => [:lq0_rvs, :rv0_instr_i1_t3_t]
  port :rv0_lq_instr_i1_s1_v => [:lq0_rvs, :rv0_instr_i1_s1_v]
  port :rv0_lq_instr_i1_s1_p => [:lq0_rvs, :rv0_instr_i1_s1_p]
  port :rv0_lq_instr_i1_s1_t => [:lq0_rvs, :rv0_instr_i1_s1_t]
  port :rv0_lq_instr_i1_s2_v => [:lq0_rvs, :rv0_instr_i1_s2_v]
  port :rv0_lq_instr_i1_s2_p => [:lq0_rvs, :rv0_instr_i1_s2_p]
  port :rv0_lq_instr_i1_s2_t => [:lq0_rvs, :rv0_instr_i1_s2_t]
  port :rv0_lq_instr_i1_isLoad => [:lq0_rvs, :rv0_instr_i1_isLoad]
  port :rv0_lq_instr_i1_spare => [:lq0_rvs, :rv0_instr_i1_spare]
  port :rv0_lq_instr_i1_is_brick => [:lq0_rvs, :rv0_instr_i1_is_brick]
  port :rv0_lq_instr_i1_brick => [:lq0_rvs, :rv0_instr_i1_brick]
  port :rv0_lq_instr_i0_s1_dep_hit => [:lq0_rvs, :rv0_instr_i0_s1_dep_hit]
  port :rv0_lq_instr_i0_s1_itag => [:lq0_rvs, :rv0_instr_i0_s1_itag]
  port :rv0_lq_instr_i0_s2_dep_hit => [:lq0_rvs, :rv0_instr_i0_s2_dep_hit]
  port :rv0_lq_instr_i0_s2_itag => [:lq0_rvs, :rv0_instr_i0_s2_itag]
  port :rv0_lq_instr_i1_s1_dep_hit => [:lq0_rvs, :rv0_instr_i1_s1_dep_hit]
  port :rv0_lq_instr_i1_s1_itag => [:lq0_rvs, :rv0_instr_i1_s1_itag]
  port :rv0_lq_instr_i1_s2_dep_hit => [:lq0_rvs, :rv0_instr_i1_s2_dep_hit]
  port :rv0_lq_instr_i1_s2_itag => [:lq0_rvs, :rv0_instr_i1_s2_itag]
  port [:lq0_rvs, :rv_iu_lq_credit_free] => :rv_iu_lq_credit_free
  port :cp_flush => [:lq0_rvs, :cp_flush]
  port :cp_next_itag => [:lq0_rvs, :cp_next_itag]
  port [:lq0_rvs, :rv_lq_vld] => :rv_byp_lq_vld
  port [:lq0_rvs, :rv_lq_itag] => :rv_byp_lq_itag
  port [:lq0_rvs, :rv_lq_isLoad] => :rv_lq_isLoad
  port [:lq0_rvs, :rv_lq_t1_v] => :rv_byp_lq_t1_v
  port [:lq0_rvs, :rv_lq_t3_v] => :rv_byp_lq_t3_v
  port [:lq0_rvs, :rv_lq_t3_t] => :rv_byp_lq_t3_t
  port [:lq0_rvs, :rv_lq_s1_v] => :rv_byp_lq_s1_v
  port [:lq0_rvs, :rv_lq_s1_p] => :rv_byp_lq_s1_p
  port [:lq0_rvs, :rv_lq_s1_t] => :rv_byp_lq_s1_t
  port [:lq0_rvs, :rv_lq_s2_v] => :rv_byp_lq_s2_v
  port [:lq0_rvs, :rv_lq_s2_p] => :rv_byp_lq_s2_p
  port [:lq0_rvs, :rv_lq_s2_t] => :rv_byp_lq_s2_t
  port [:lq0_rvs, :rv_lq_ex0_s1_itag] => :rv_byp_lq_ex0_s1_itag
  port [:lq0_rvs, :rv_lq_ex0_s2_itag] => :rv_byp_lq_ex0_s2_itag
  port [:lq0_rvs, :rv_lq_ex0_itag] => :rv_lq_ex0_itag
  port [:lq0_rvs, :rv_lq_ex0_instr] => :rv_lq_ex0_instr
  port [:lq0_rvs, :rv_lq_ex0_ucode] => :rv_lq_ex0_ucode
  port [:lq0_rvs, :rv_lq_ex0_ucode_cnt] => :rv_lq_ex0_ucode_cnt
  port [:lq0_rvs, :rv_lq_ex0_spec] => :rv_lq_ex0_spec
  port [:lq0_rvs, :rv_lq_ex0_t1_v] => :rv_lq_ex0_t1_v
  port [:lq0_rvs, :rv_lq_ex0_t1_p] => :rv_lq_ex0_t1_p
  port [:lq0_rvs, :rv_lq_ex0_t3_p] => :rv_lq_ex0_t3_p
  port [:lq0_rvs, :rv_lq_ex0_s1_v] => :rv_lq_ex0_s1_v
  port [:lq0_rvs, :rv_lq_ex0_s2_v] => :rv_lq_ex0_s2_v
  port [:lq0_rvs, :rv_lq_ex0_s2_t] => :rv_lq_ex0_s2_t
  port [:lq0_rvs, :rv_lq_rvs_empty] => :rv_lq_rvs_empty
  port :lq_rv_ex2_s1_abort => [:lq0_rvs, :lq_rv_ex2_s1_abort]
  port :lq_rv_ex2_s2_abort => [:lq0_rvs, :lq_rv_ex2_s2_abort]
  port :fx0_rv_ext_itag_abort => [:lq0_rvs, :fx0_rv_ext_itag_abort]
  port :fx1_rv_ext_itag_abort => [:lq0_rvs, :fx1_rv_ext_itag_abort]
  port :lq_rv_itag0_abort => [:lq0_rvs, :lq_rv_itag0_abort]
  port :lq_rv_itag1_abort => [:lq0_rvs, :lq_rv_itag1_abort]
  port :axu0_rv_ext_itag_abort => [:lq0_rvs, :axu0_rv_ext_itag_abort]
  port :axu1_rv_ext_itag_abort => [:lq0_rvs, :axu1_rv_ext_itag_abort]
  port :fx0_rv_ext_itag_vld => [:lq0_rvs, :fx0_rv_ext_itag_vld]
  port :fx0_rv_ext_itag => [:lq0_rvs, :fx0_rv_ext_itag]
  port :fx1_rv_ext_itag_vld => [:lq0_rvs, :fx1_rv_ext_itag_vld]
  port :fx1_rv_ext_itag => [:lq0_rvs, :fx1_rv_ext_itag]
  port :axu0_rv_ext_itag_vld => [:lq0_rvs, :axu0_rv_ext_itag_vld]
  port :axu0_rv_ext_itag => [:lq0_rvs, :axu0_rv_ext_itag]
  port :axu1_rv_ext_itag_vld => [:lq0_rvs, :axu1_rv_ext_itag_vld]
  port :axu1_rv_ext_itag => [:lq0_rvs, :axu1_rv_ext_itag]
  port :lq_rv_itag0_vld => [:lq0_rvs, :lq_rv_itag0_vld]
  port :lq_rv_itag0 => [:lq0_rvs, :lq_rv_itag0]
  port :lq_rv_itag1_vld => [:lq0_rvs, :lq_rv_itag1_vld]
  port :lq_rv_itag1 => [:lq0_rvs, :lq_rv_itag1]
  port :lq_rv_itag1_restart => [:lq0_rvs, :lq_rv_itag1_restart]
  port :lq_rv_itag1_hold => [:lq0_rvs, :lq_rv_itag1_hold]
  port :lq_rv_itag1_cord => [:lq0_rvs, :lq_rv_itag1_cord]
  port :lq_rv_itag2_vld => [:lq0_rvs, :lq_rv_itag2_vld]
  port :lq_rv_itag2 => [:lq0_rvs, :lq_rv_itag2]
  port :lq_rv_clr_hold => [:lq0_rvs, :lq_rv_clr_hold]
  port :lq_rv_ord_complete => [:lq0_rvs, :lq_rv_ord_complete]
  port :lq_rv_hold_all => [:lq0_rvs, :lq_rv_hold_all]
  port [:lq0_rvs, :lq_rv_ext_itag0_vld] => :lq_rv_ext_itag0_vld
  port [:lq0_rvs, :lq_rv_ext_itag1_vld] => :lq_rv_ext_itag1_vld
  port [:lq0_rvs, :lq_rv_ext_itag2_vld] => :lq_rv_ext_itag2_vld
  port [:lq0_rvs, :lq_rv_ext_itag0_abort] => :lq_rv_ext_itag0_abort
  port [:lq0_rvs, :lq_rv_ext_itag1_abort] => :lq_rv_ext_itag1_abort
  port [:lq0_rvs, :lq_rv_ext_itag0] => :lq_rv_ext_itag0
  port [:lq0_rvs, :lq_rv_ext_itag1] => :lq_rv_ext_itag1
  port [:lq0_rvs, :lq_rv_ext_itag2] => :lq_rv_ext_itag2
  port [:lq0_rvs, :lq_rvs_perf_bus] => :lq_rvs_perf_bus
  port [:lq0_rvs, :lq_rvs_dbg_bus] => :lq_rvs_dbg_bus
  port :vdd => [:lq0_rvs, :vdd]
  port :gnd => [:lq0_rvs, :gnd]
  port :clk => [:lq0_rvs, :clk]
  port :rst => [:lq0_rvs, :rst]
  port :func_sl_thold_1 => [:lq0_rvs, :func_sl_thold_1]
  port :sg_1 => [:lq0_rvs, :sg_1]
  port :clkoff_dc_b => [:lq0_rvs, :clkoff_b]
  port :act_dis => [:lq0_rvs, :act_dis]
  port :rp_rv_ccflush_dc => [:lq0_rvs, :ccflush_dc]
  port :d_mode => [:lq0_rvs, :d_mode]
  port :lq0_rvs_delay_lclkr => [:lq0_rvs, :delay_lclkr]
  port :lq0_rvs_mpw1_b => [:lq0_rvs, :mpw1_b]
  port :mpw2_dc_b => [:lq0_rvs, :mpw2_b]
  port :lq0_rvs_scan_in => [:lq0_rvs, :scan_in]
  port [:lq0_rvs, :scan_out] => :lq0_rvs_scan_out

  instance :axu0_rvs, RvAxu0Rvs
  port :rv0_axu0_instr_i0_vld => [:axu0_rvs, :rv0_instr_i0_vld]
  port :rv0_axu0_instr_i0_rte_axu0 => [:axu0_rvs, :rv0_instr_i0_rte_axu0]
  port :rv0_axu0_instr_i1_vld => [:axu0_rvs, :rv0_instr_i1_vld]
  port :rv0_axu0_instr_i1_rte_axu0 => [:axu0_rvs, :rv0_instr_i1_rte_axu0]
  port :rv0_axu0_instr_i0_instr => [:axu0_rvs, :rv0_instr_i0_instr]
  port :rv0_axu0_instr_i0_ucode => [:axu0_rvs, :rv0_instr_i0_ucode]
  port :rv0_axu0_instr_i0_itag => [:axu0_rvs, :rv0_instr_i0_itag]
  port :rv0_axu0_instr_i0_ord => [:axu0_rvs, :rv0_instr_i0_ord]
  port :rv0_axu0_instr_i0_cord => [:axu0_rvs, :rv0_instr_i0_cord]
  port :rv0_axu0_instr_i0_t1_v => [:axu0_rvs, :rv0_instr_i0_t1_v]
  port :rv0_axu0_instr_i0_t1_p => [:axu0_rvs, :rv0_instr_i0_t1_p]
  port :rv0_axu0_instr_i0_t2_p => [:axu0_rvs, :rv0_instr_i0_t2_p]
  port :rv0_axu0_instr_i0_t3_p => [:axu0_rvs, :rv0_instr_i0_t3_p]
  port :rv0_axu0_instr_i0_s1_v => [:axu0_rvs, :rv0_instr_i0_s1_v]
  port :rv0_axu0_instr_i0_s1_p => [:axu0_rvs, :rv0_instr_i0_s1_p]
  port :rv0_axu0_instr_i0_s2_v => [:axu0_rvs, :rv0_instr_i0_s2_v]
  port :rv0_axu0_instr_i0_s2_p => [:axu0_rvs, :rv0_instr_i0_s2_p]
  port :rv0_axu0_instr_i0_s3_v => [:axu0_rvs, :rv0_instr_i0_s3_v]
  port :rv0_axu0_instr_i0_s3_p => [:axu0_rvs, :rv0_instr_i0_s3_p]
  port :rv0_axu0_instr_i0_isStore => [:axu0_rvs, :rv0_instr_i0_isStore]
  port :rv0_axu0_instr_i0_spare => [:axu0_rvs, :rv0_instr_i0_spare]
  port :rv0_axu0_instr_i1_instr => [:axu0_rvs, :rv0_instr_i1_instr]
  port :rv0_axu0_instr_i1_ucode => [:axu0_rvs, :rv0_instr_i1_ucode]
  port :rv0_axu0_instr_i1_itag => [:axu0_rvs, :rv0_instr_i1_itag]
  port :rv0_axu0_instr_i1_ord => [:axu0_rvs, :rv0_instr_i1_ord]
  port :rv0_axu0_instr_i1_cord => [:axu0_rvs, :rv0_instr_i1_cord]
  port :rv0_axu0_instr_i1_t1_v => [:axu0_rvs, :rv0_instr_i1_t1_v]
  port :rv0_axu0_instr_i1_t1_p => [:axu0_rvs, :rv0_instr_i1_t1_p]
  port :rv0_axu0_instr_i1_t2_p => [:axu0_rvs, :rv0_instr_i1_t2_p]
  port :rv0_axu0_instr_i1_t3_p => [:axu0_rvs, :rv0_instr_i1_t3_p]
  port :rv0_axu0_instr_i1_s1_v => [:axu0_rvs, :rv0_instr_i1_s1_v]
  port :rv0_axu0_instr_i1_s1_p => [:axu0_rvs, :rv0_instr_i1_s1_p]
  port :rv0_axu0_instr_i1_s2_v => [:axu0_rvs, :rv0_instr_i1_s2_v]
  port :rv0_axu0_instr_i1_s2_p => [:axu0_rvs, :rv0_instr_i1_s2_p]
  port :rv0_axu0_instr_i1_s3_v => [:axu0_rvs, :rv0_instr_i1_s3_v]
  port :rv0_axu0_instr_i1_s3_p => [:axu0_rvs, :rv0_instr_i1_s3_p]
  port :rv0_axu0_instr_i1_isStore => [:axu0_rvs, :rv0_instr_i1_isStore]
  port :rv0_axu0_instr_i1_spare => [:axu0_rvs, :rv0_instr_i1_spare]
  port :rv0_axu0_instr_i0_s1_dep_hit => [:axu0_rvs, :rv0_instr_i0_s1_dep_hit]
  port :rv0_axu0_instr_i0_s1_itag => [:axu0_rvs, :rv0_instr_i0_s1_itag]
  port :rv0_axu0_instr_i0_s2_dep_hit => [:axu0_rvs, :rv0_instr_i0_s2_dep_hit]
  port :rv0_axu0_instr_i0_s2_itag => [:axu0_rvs, :rv0_instr_i0_s2_itag]
  port :rv0_axu0_instr_i0_s3_dep_hit => [:axu0_rvs, :rv0_instr_i0_s3_dep_hit]
  port :rv0_axu0_instr_i0_s3_itag => [:axu0_rvs, :rv0_instr_i0_s3_itag]
  port :rv0_axu0_instr_i1_s1_dep_hit => [:axu0_rvs, :rv0_instr_i1_s1_dep_hit]
  port :rv0_axu0_instr_i1_s1_itag => [:axu0_rvs, :rv0_instr_i1_s1_itag]
  port :rv0_axu0_instr_i1_s2_dep_hit => [:axu0_rvs, :rv0_instr_i1_s2_dep_hit]
  port :rv0_axu0_instr_i1_s2_itag => [:axu0_rvs, :rv0_instr_i1_s2_itag]
  port :rv0_axu0_instr_i1_s3_dep_hit => [:axu0_rvs, :rv0_instr_i1_s3_dep_hit]
  port :rv0_axu0_instr_i1_s3_itag => [:axu0_rvs, :rv0_instr_i1_s3_itag]
  port [:axu0_rvs, :rv_iu_axu0_credit_free] => :rv_iu_axu0_credit_free
  port :cp_flush => [:axu0_rvs, :cp_flush]
  port :cp_next_itag => [:axu0_rvs, :cp_next_itag]
  port [:axu0_rvs, :rv_axu0_vld] => :rv_axu0_vld
  port [:axu0_rvs, :rv_axu0_s1_v] => :rv_axu0_s1_v
  port [:axu0_rvs, :rv_axu0_s1_p] => :rv_axu0_s1_p
  port [:axu0_rvs, :rv_axu0_s2_v] => :rv_axu0_s2_v
  port [:axu0_rvs, :rv_axu0_s2_p] => :rv_axu0_s2_p
  port [:axu0_rvs, :rv_axu0_s3_v] => :rv_axu0_s3_v
  port [:axu0_rvs, :rv_axu0_s3_p] => :rv_axu0_s3_p
  port [:axu0_rvs, :rv_axu0_ex0_itag] => :rv_axu0_ex0_itag
  port [:axu0_rvs, :rv_axu0_ex0_instr] => :rv_axu0_ex0_instr
  port [:axu0_rvs, :rv_axu0_ex0_ucode] => :rv_axu0_ex0_ucode
  port [:axu0_rvs, :rv_axu0_ex0_t1_v] => :rv_axu0_ex0_t1_v
  port [:axu0_rvs, :rv_axu0_ex0_t1_p] => :rv_axu0_ex0_t1_p
  port [:axu0_rvs, :rv_axu0_ex0_t2_p] => :rv_axu0_ex0_t2_p
  port [:axu0_rvs, :rv_axu0_ex0_t3_p] => :rv_axu0_ex0_t3_p
  port :axu0_rv_ord_complete => [:axu0_rvs, :axu0_rv_ord_complete]
  port :axu0_rv_hold_all => [:axu0_rvs, :axu0_rv_hold_all]
  port :axu0_rv_ex2_s1_abort => [:axu0_rvs, :axu0_rv_ex2_s1_abort]
  port :axu0_rv_ex2_s2_abort => [:axu0_rvs, :axu0_rv_ex2_s2_abort]
  port :axu0_rv_ex2_s3_abort => [:axu0_rvs, :axu0_rv_ex2_s3_abort]
  port :fx0_rv_ext_itag_abort => [:axu0_rvs, :fx0_rv_ext_itag_abort]
  port :fx1_rv_ext_itag_abort => [:axu0_rvs, :fx1_rv_ext_itag_abort]
  port :lq_rv_ext_itag0_abort => [:axu0_rvs, :lq_rv_ext_itag0_abort]
  port :lq_rv_ext_itag1_abort => [:axu0_rvs, :lq_rv_ext_itag1_abort]
  port :axu0_rv_itag_abort => [:axu0_rvs, :axu0_rv_itag_abort]
  port :axu1_rv_itag_abort => [:axu0_rvs, :axu1_rv_itag_abort]
  port :fx0_rv_ext_itag_vld => [:axu0_rvs, :fx0_rv_ext_itag_vld]
  port :fx0_rv_ext_itag => [:axu0_rvs, :fx0_rv_ext_itag]
  port :fx1_rv_ext_itag_vld => [:axu0_rvs, :fx1_rv_ext_itag_vld]
  port :fx1_rv_ext_itag => [:axu0_rvs, :fx1_rv_ext_itag]
  port :axu0_rv_itag_vld => [:axu0_rvs, :axu0_rv_itag_vld]
  port :axu0_rv_itag => [:axu0_rvs, :axu0_rv_itag]
  port :axu1_rv_itag_vld => [:axu0_rvs, :axu1_rv_itag_vld]
  port :axu1_rv_itag => [:axu0_rvs, :axu1_rv_itag]
  port :lq_rv_ext_itag0_vld => [:axu0_rvs, :lq_rv_ext_itag0_vld]
  port :lq_rv_ext_itag0 => [:axu0_rvs, :lq_rv_ext_itag0]
  port :lq_rv_itag1_vld => [:axu0_rvs, :lq_rv_itag1_vld]
  port :lq_rv_itag1 => [:axu0_rvs, :lq_rv_itag1]
  port :lq_rv_itag1_restart => [:axu0_rvs, :lq_rv_itag1_restart]
  port :lq_rv_itag1_hold => [:axu0_rvs, :lq_rv_itag1_hold]
  port :lq_rv_ext_itag1_vld => [:axu0_rvs, :lq_rv_ext_itag1_vld]
  port :lq_rv_ext_itag1 => [:axu0_rvs, :lq_rv_ext_itag1]
  port :lq_rv_ext_itag2_vld => [:axu0_rvs, :lq_rv_ext_itag2_vld]
  port :lq_rv_ext_itag2 => [:axu0_rvs, :lq_rv_ext_itag2]
  port :lq_rv_clr_hold => [:axu0_rvs, :lq_rv_clr_hold]
  port [:axu0_rvs, :axu0_rv_ext_itag_vld] => :axu0_rv_ext_itag_vld
  port [:axu0_rvs, :axu0_rv_ext_itag_abort] => :axu0_rv_ext_itag_abort
  port [:axu0_rvs, :axu0_rv_ext_itag] => :axu0_rv_ext_itag
  port [:axu0_rvs, :axu0_rvs_perf_bus] => :axu0_rvs_perf_bus
  port [:axu0_rvs, :axu0_rvs_dbg_bus] => :axu0_rvs_dbg_bus
  port :vdd => [:axu0_rvs, :vdd]
  port :gnd => [:axu0_rvs, :gnd]
  port :clk => [:axu0_rvs, :clk]
  port :rst => [:axu0_rvs, :rst]
  port :func_sl_thold_1 => [:axu0_rvs, :func_sl_thold_1]
  port :sg_1 => [:axu0_rvs, :sg_1]
  port :clkoff_dc_b => [:axu0_rvs, :clkoff_b]
  port :act_dis => [:axu0_rvs, :act_dis]
  port :rp_rv_ccflush_dc => [:axu0_rvs, :ccflush_dc]
  port :d_mode => [:axu0_rvs, :d_mode]
  port :axu0_rvs_delay_lclkr => [:axu0_rvs, :delay_lclkr]
  port :axu0_rvs_mpw1_b => [:axu0_rvs, :mpw1_b]
  port :mpw2_dc_b => [:axu0_rvs, :mpw2_b]
  port :axu0_rvs_scan_in => [:axu0_rvs, :scan_in]
  port [:axu0_rvs, :scan_out] => :axu0_rvs_scan_out

  instance :lqrf, Tri144x782r4w
  port :vdd => [:lqrf, :vdd]
  port :gnd => [:lqrf, :gnd]
  port :clk => [:lqrf, :clk]
  port :rst => [:lqrf, :rst]
  port :lqrf_delay_lclkr_dc => [:lqrf, :delay_lclkr_dc]
  port :lqrf_mpw1_dc_b => [:lqrf, :mpw1_dc_b]
  port :mpw2_dc_b => [:lqrf, :mpw2_dc_b]
  port :force_t => [:lqrf, :func_sl_force]
  port :chip_b_sl_2_thold_0_b => [:lqrf, :func_sl_thold_0_b]
  port :force_t => [:lqrf, :func_slp_sl_force]
  port :chip_b_sl_2_thold_0_b => [:lqrf, :func_slp_sl_thold_0_b]
  port :sg_1 => [:lqrf, :sg_0]
  port :lqrf_si => [:lqrf, :scan_in]
  port [:lqrf, :scan_out] => :lqrf_so
  port :rv_byp_lq_s1_v => [:lqrf, :r_late_en_1]
  port :rv_lq_gpr_s1_p => [:lqrf, :r_addr_in_1]
  port [:lqrf, :r_data_out_1] => :r_data_out_1
  port :rv_byp_lq_s2_v => [:lqrf, :r_late_en_2]
  port :rv_lq_gpr_s2_p => [:lqrf, :r_addr_in_2]
  port [:lqrf, :r_data_out_2] => :r_data_out_2
  port :xu0_gpr_ex6_we => [:lqrf, :w_late_en_1]
  port :xu0_gpr_ex6_wa => [:lqrf, :w_addr_in_1]
  port :w_data_in_1 => [:lqrf, :w_data_in_1]
  port :lq_rv_gpr_ex6_we => [:lqrf, :w_late_en_2]
  port :lq_rv_gpr_ex6_wa => [:lqrf, :w_addr_in_2]
  port :w_data_in_2 => [:lqrf, :w_data_in_2]
  port :lq_rv_gpr_rel_we => [:lqrf, :w_late_en_3]
  port :lq_rv_gpr_rel_wa => [:lqrf, :w_addr_in_3]
  port :w_data_in_3 => [:lqrf, :w_data_in_3]
  port :xu1_gpr_ex3_we => [:lqrf, :w_late_en_4]
  port :xu1_gpr_ex3_wa => [:lqrf, :w_addr_in_4]
  port :w_data_in_4 => [:lqrf, :w_data_in_4]

  instance :rf_byp, RvRfByp
  port :cp_flush => [:rf_byp, :cp_flush]
  port :rv_byp_fx0_vld => [:rf_byp, :rv_byp_fx0_vld]
  port :rv_byp_fx0_itag => [:rf_byp, :rv_byp_fx0_itag]
  port :rv_byp_fx0_ilat => [:rf_byp, :rv_byp_fx0_ilat]
  port :rv_byp_fx0_ord => [:rf_byp, :rv_byp_fx0_ord]
  port :rv_byp_fx0_t1_v => [:rf_byp, :rv_byp_fx0_t1_v]
  port :rv_byp_fx0_t1_t => [:rf_byp, :rv_byp_fx0_t1_t]
  port :rv_byp_fx0_t2_v => [:rf_byp, :rv_byp_fx0_t2_v]
  port :rv_byp_fx0_t2_t => [:rf_byp, :rv_byp_fx0_t2_t]
  port :rv_byp_fx0_t3_v => [:rf_byp, :rv_byp_fx0_t3_v]
  port :rv_byp_fx0_t3_t => [:rf_byp, :rv_byp_fx0_t3_t]
  port :rv_byp_fx0_s1_t => [:rf_byp, :rv_byp_fx0_s1_t]
  port :rv_byp_fx0_s2_t => [:rf_byp, :rv_byp_fx0_s2_t]
  port :rv_byp_fx0_s3_t => [:rf_byp, :rv_byp_fx0_s3_t]
  port :rv_byp_fx0_ex0_is_brick => [:rf_byp, :rv_byp_fx0_ex0_is_brick]
  port :rv_byp_fx0_ilat0_vld => [:rf_byp, :rv_byp_fx0_ilat0_vld]
  port :rv_byp_fx0_ilat1_vld => [:rf_byp, :rv_byp_fx0_ilat1_vld]
  port :rv_byp_lq_vld => [:rf_byp, :rv_byp_lq_vld]
  port :rv_byp_lq_t1_v => [:rf_byp, :rv_byp_lq_t1_v]
  port :rv_byp_lq_t3_v => [:rf_byp, :rv_byp_lq_t3_v]
  port :rv_byp_lq_t3_t => [:rf_byp, :rv_byp_lq_t3_t]
  port :rv_byp_lq_s1_t => [:rf_byp, :rv_byp_lq_s1_t]
  port :rv_byp_lq_s2_t => [:rf_byp, :rv_byp_lq_s2_t]
  port :rv_byp_lq_ex0_s1_itag => [:rf_byp, :rv_byp_lq_ex0_s1_itag]
  port :rv_byp_lq_ex0_s2_itag => [:rf_byp, :rv_byp_lq_ex0_s2_itag]
  port :rv_byp_fx1_vld => [:rf_byp, :rv_byp_fx1_vld]
  port :rv_byp_fx1_itag => [:rf_byp, :rv_byp_fx1_itag]
  port :rv_byp_fx1_ilat => [:rf_byp, :rv_byp_fx1_ilat]
  port :rv_byp_fx1_t1_v => [:rf_byp, :rv_byp_fx1_t1_v]
  port :rv_byp_fx1_t2_v => [:rf_byp, :rv_byp_fx1_t2_v]
  port :rv_byp_fx1_t3_v => [:rf_byp, :rv_byp_fx1_t3_v]
  port :rv_byp_fx1_s1_t => [:rf_byp, :rv_byp_fx1_s1_t]
  port :rv_byp_fx1_s2_t => [:rf_byp, :rv_byp_fx1_s2_t]
  port :rv_byp_fx1_s3_t => [:rf_byp, :rv_byp_fx1_s3_t]
  port :rv_byp_fx1_ex0_isStore => [:rf_byp, :rv_byp_fx1_ex0_isStore]
  port :rv_byp_fx1_ilat0_vld => [:rf_byp, :rv_byp_fx1_ilat0_vld]
  port :rv_byp_fx1_ilat1_vld => [:rf_byp, :rv_byp_fx1_ilat1_vld]
  port [:rf_byp, :rv_fx0_ex0_s1_fx0_sel] => :rv_fx0_ex0_s1_fx0_sel
  port [:rf_byp, :rv_fx0_ex0_s2_fx0_sel] => :rv_fx0_ex0_s2_fx0_sel
  port [:rf_byp, :rv_fx0_ex0_s3_fx0_sel] => :rv_fx0_ex0_s3_fx0_sel
  port [:rf_byp, :rv_fx0_ex0_s1_lq_sel] => :rv_fx0_ex0_s1_lq_sel
  port [:rf_byp, :rv_fx0_ex0_s2_lq_sel] => :rv_fx0_ex0_s2_lq_sel
  port [:rf_byp, :rv_fx0_ex0_s3_lq_sel] => :rv_fx0_ex0_s3_lq_sel
  port [:rf_byp, :rv_fx0_ex0_s1_fx1_sel] => :rv_fx0_ex0_s1_fx1_sel
  port [:rf_byp, :rv_fx0_ex0_s2_fx1_sel] => :rv_fx0_ex0_s2_fx1_sel
  port [:rf_byp, :rv_fx0_ex0_s3_fx1_sel] => :rv_fx0_ex0_s3_fx1_sel
  port [:rf_byp, :rv_lq_ex0_s1_fx0_sel] => :rv_lq_ex0_s1_fx0_sel
  port [:rf_byp, :rv_lq_ex0_s2_fx0_sel] => :rv_lq_ex0_s2_fx0_sel
  port [:rf_byp, :rv_lq_ex0_s1_lq_sel] => :rv_lq_ex0_s1_lq_sel
  port [:rf_byp, :rv_lq_ex0_s2_lq_sel] => :rv_lq_ex0_s2_lq_sel
  port [:rf_byp, :rv_lq_ex0_s1_fx1_sel] => :rv_lq_ex0_s1_fx1_sel
  port [:rf_byp, :rv_lq_ex0_s2_fx1_sel] => :rv_lq_ex0_s2_fx1_sel
  port [:rf_byp, :rv_fx1_ex0_s1_fx0_sel] => :rv_fx1_ex0_s1_fx0_sel
  port [:rf_byp, :rv_fx1_ex0_s2_fx0_sel] => :rv_fx1_ex0_s2_fx0_sel
  port [:rf_byp, :rv_fx1_ex0_s3_fx0_sel] => :rv_fx1_ex0_s3_fx0_sel
  port [:rf_byp, :rv_fx1_ex0_s1_lq_sel] => :rv_fx1_ex0_s1_lq_sel
  port [:rf_byp, :rv_fx1_ex0_s2_lq_sel] => :rv_fx1_ex0_s2_lq_sel
  port [:rf_byp, :rv_fx1_ex0_s3_lq_sel] => :rv_fx1_ex0_s3_lq_sel
  port [:rf_byp, :rv_fx1_ex0_s1_fx1_sel] => :rv_fx1_ex0_s1_fx1_sel
  port [:rf_byp, :rv_fx1_ex0_s2_fx1_sel] => :rv_fx1_ex0_s2_fx1_sel
  port [:rf_byp, :rv_fx1_ex0_s3_fx1_sel] => :rv_fx1_ex0_s3_fx1_sel
  port [:rf_byp, :rv_fx0_ex0_s1_rel_sel] => :rv_fx0_ex0_s1_rel_sel
  port [:rf_byp, :rv_fx0_ex0_s2_rel_sel] => :rv_fx0_ex0_s2_rel_sel
  port [:rf_byp, :rv_fx0_ex0_s3_rel_sel] => :rv_fx0_ex0_s3_rel_sel
  port [:rf_byp, :rv_lq_ex0_s1_rel_sel] => :rv_lq_ex0_s1_rel_sel
  port [:rf_byp, :rv_lq_ex0_s2_rel_sel] => :rv_lq_ex0_s2_rel_sel
  port [:rf_byp, :rv_fx1_ex0_s1_rel_sel] => :rv_fx1_ex0_s1_rel_sel
  port [:rf_byp, :rv_fx1_ex0_s2_rel_sel] => :rv_fx1_ex0_s2_rel_sel
  port [:rf_byp, :rv_fx1_ex0_s3_rel_sel] => :rv_fx1_ex0_s3_rel_sel
  port [:rf_byp, :fx0_rv_itag_vld] => :fx0_rv_itag_vld
  port [:rf_byp, :fx0_rv_itag_abort] => :fx0_rv_itag_abort
  port [:rf_byp, :fx0_rv_itag] => :fx0_rv_itag
  port [:rf_byp, :fx0_release_ord_hold] => :fx0_release_ord_hold
  port [:rf_byp, :fx0_rv_ext_itag_vld] => :fx0_rv_ext_itag_vld
  port [:rf_byp, :fx0_rv_ext_itag_abort] => :fx0_rv_ext_itag_abort
  port [:rf_byp, :fx0_rv_ext_itag] => :fx0_rv_ext_itag
  port :fx0_rv_ord_complete => [:rf_byp, :fx0_rv_ord_complete]
  port :fx0_rv_ord_tid => [:rf_byp, :fx0_rv_ord_tid]
  port :fx0_rv_ord_itag => [:rf_byp, :fx0_rv_ord_itag]
  port :rv_byp_fx0_s1_itag => [:rf_byp, :rv_fx0_s1_itag]
  port :rv_byp_fx0_s2_itag => [:rf_byp, :rv_fx0_s2_itag]
  port :rv_byp_fx0_s3_itag => [:rf_byp, :rv_fx0_s3_itag]
  port :fx0_rv_ex2_s1_abort => [:rf_byp, :fx0_rv_ex2_s1_abort]
  port :fx0_rv_ex2_s2_abort => [:rf_byp, :fx0_rv_ex2_s2_abort]
  port :fx0_rv_ex2_s3_abort => [:rf_byp, :fx0_rv_ex2_s3_abort]
  port [:rf_byp, :fx1_rv_itag_vld] => :fx1_rv_itag_vld
  port [:rf_byp, :fx1_rv_itag_abort] => :fx1_rv_itag_abort
  port [:rf_byp, :fx1_rv_itag] => :fx1_rv_itag
  port [:rf_byp, :fx1_rv_ext_itag_vld] => :fx1_rv_ext_itag_vld
  port [:rf_byp, :fx1_rv_ext_itag_abort] => :fx1_rv_ext_itag_abort
  port [:rf_byp, :fx1_rv_ext_itag] => :fx1_rv_ext_itag
  port :rv_byp_fx1_s1_itag => [:rf_byp, :rv_fx1_s1_itag]
  port :rv_byp_fx1_s2_itag => [:rf_byp, :rv_fx1_s2_itag]
  port :rv_byp_fx1_s3_itag => [:rf_byp, :rv_fx1_s3_itag]
  port :fx1_rv_ex2_s1_abort => [:rf_byp, :fx1_rv_ex2_s1_abort]
  port :fx1_rv_ex2_s2_abort => [:rf_byp, :fx1_rv_ex2_s2_abort]
  port :fx1_rv_ex2_s3_abort => [:rf_byp, :fx1_rv_ex2_s3_abort]
  port :rv_byp_lq_itag => [:rf_byp, :rv_byp_lq_itag]
  port :lq_rv_itag2_vld => [:rf_byp, :lq_rv_itag2_vld]
  port :lq_rv_itag2 => [:rf_byp, :lq_rv_itag2]
  port :vdd => [:rf_byp, :vdd]
  port :gnd => [:rf_byp, :gnd]
  port :clk => [:rf_byp, :clk]
  port :rst => [:rf_byp, :rst]
  port :func_sl_thold_1 => [:rf_byp, :func_sl_thold_1]
  port :sg_1 => [:rf_byp, :sg_1]
  port :clkoff_dc_b => [:rf_byp, :clkoff_b]
  port :act_dis => [:rf_byp, :act_dis]
  port :rp_rv_ccflush_dc => [:rf_byp, :ccflush_dc]
  port :rf_byp_delay_lclkr => [:rf_byp, :delay_lclkr]
  port :rf_byp_mpw1_b => [:rf_byp, :mpw1_b]
  port :mpw2_dc_b => [:rf_byp, :mpw2_b]
  port :rf_byp_scan_in => [:rf_byp, :scan_in]
  port [:rf_byp, :scan_out] => :rf_byp_scan_out

  instance :prv, RvPerv
  port :vdd => [:prv, :vdd]
  port :gnd => [:prv, :gnd]
  port :clk => [:prv, :clk]
  port :rst => [:prv, :rst]
  port :rp_rv_ccflush_dc => [:prv, :rp_rv_ccflush_dc]
  port :rp_rv_func_sl_thold_3 => [:prv, :rp_rv_func_sl_thold_3]
  port :rp_rv_gptr_sl_thold_3 => [:prv, :rp_rv_gptr_sl_thold_3]
  port :rp_rv_sg_3 => [:prv, :rp_rv_sg_3]
  port :rp_rv_fce_3 => [:prv, :rp_rv_fce_3]
  port :an_ac_scan_diag_dc => [:prv, :an_ac_scan_diag_dc]
  port :an_ac_scan_dis_dc_b => [:prv, :an_ac_scan_dis_dc_b]
  port :d_mode => [:prv, :d_mode]
  port [:prv, :func_sl_thold_1] => :func_sl_thold_1
  port [:prv, :fce_1] => :fce_1
  port [:prv, :sg_1] => :sg_1
  port [:prv, :clkoff_dc_b] => :clkoff_dc_b
  port [:prv, :act_dis] => :act_dis
  port [:prv, :delay_lclkr_dc] => :delay_lclkr_dc
  port [:prv, :mpw1_dc_b] => :mpw1_dc_b
  port [:prv, :mpw2_dc_b] => :mpw2_dc_b
  port :gptr_scan_in => [:prv, :gptr_scan_in]
  port [:prv, :gptr_scan_out] => :gptr_scan_out
  port :prv_scan_in => [:prv, :scan_in]
  port [:prv, :scan_out] => :prv_scan_out
  port :fx0_rvs_perf_bus => [:prv, :fx0_rvs_perf_bus]
  port :fx0_rvs_dbg_bus => [:prv, :fx0_rvs_dbg_bus]
  port :fx1_rvs_perf_bus => [:prv, :fx1_rvs_perf_bus]
  port :fx1_rvs_dbg_bus => [:prv, :fx1_rvs_dbg_bus]
  port :lq_rvs_perf_bus => [:prv, :lq_rvs_perf_bus]
  port :lq_rvs_dbg_bus => [:prv, :lq_rvs_dbg_bus]
  port :axu0_rvs_perf_bus => [:prv, :axu0_rvs_perf_bus]
  port :axu0_rvs_dbg_bus => [:prv, :axu0_rvs_dbg_bus]
  port :spr_msr_gs => [:prv, :spr_msr_gs]
  port :spr_msr_pr => [:prv, :spr_msr_pr]
  port :pc_rv_trace_bus_enable => [:prv, :pc_rv_trace_bus_enable]
  port :pc_rv_debug_mux_ctrls => [:prv, :pc_rv_debug_mux_ctrls]
  port :pc_rv_event_bus_enable => [:prv, :pc_rv_event_bus_enable]
  port :pc_rv_event_count_mode => [:prv, :pc_rv_event_count_mode]
  port :pc_rv_event_mux_ctrls => [:prv, :pc_rv_event_mux_ctrls]
  port :rv_event_bus_in => [:prv, :rv_event_bus_in]
  port [:prv, :rv_event_bus_out] => :rv_event_bus_out
  port [:prv, :debug_bus_out] => :debug_bus_out
  port :debug_bus_in => [:prv, :debug_bus_in]
  port :coretrace_ctrls_in => [:prv, :coretrace_ctrls_in]
  port [:prv, :coretrace_ctrls_out] => :coretrace_ctrls_out

  behavior do
    vdd <= lit(1, width: 1)
    gnd <= lit(0, width: 1)
    unused <= axu1_rv_hold_all
    chip_b_sl_2_thold_0_b <= (~func_sl_thold_1)
    force_t <= lit(0, width: 1)
    d_mode <= lit(0, width: 1)
    iu_rv_iu6_t0_i0_branch <= cat(
      iu_rv_iu6_t0_i0_bta, iu_rv_iu6_t0_i0_bta_val, iu_rv_iu6_t0_i0_br_pred, iu_rv_iu6_t0_i0_fusion,
      iu_rv_iu6_t0_i0_ls_ptr, iu_rv_iu6_t0_i0_gshare, iu_rv_iu6_t0_i0_bh_update
    )
    iu_rv_iu6_t0_i1_branch <= cat(
      iu_rv_iu6_t0_i1_bta, iu_rv_iu6_t0_i1_bta_val, iu_rv_iu6_t0_i1_br_pred, iu_rv_iu6_t0_i1_fusion,
      iu_rv_iu6_t0_i1_ls_ptr, iu_rv_iu6_t0_i1_gshare, iu_rv_iu6_t0_i1_bh_update
    )
    cp_next_itag <= cp_t0_next_itag
    rv_fx0_ex0_pred_bta <= rv_fx0_ex0_branch[63..44]
    rv_fx0_ex0_bta_val <= rv_fx0_ex0_branch[43]
    rv_fx0_ex0_br_pred <= rv_fx0_ex0_branch[42]
    rv_fx0_ex0_fusion <= rv_fx0_ex0_branch[41..22]
    rv_fx0_ex0_ls_ptr <= rv_fx0_ex0_branch[21..19]
    rv_fx0_ex0_gshare <= rv_fx0_ex0_branch[18..1]
    rv_fx0_ex0_bh_update <= rv_fx0_ex0_branch[0]
    rv_lq_vld <= rv_byp_lq_vld
    rv_iu_axu1_credit_free <= lit(0, width: 1)
    axu1_rv_ext_itag_vld <= axu1_rv_itag_vld
    axu1_rv_ext_itag <= axu1_rv_itag
    axu1_rv_ext_itag_abort <= axu1_rv_itag_abort
    w_data_in_1 <= cat(xu0_gpr_ex6_wd, lit(0, width: 6))
    w_data_in_2 <= cat(lq_rv_gpr_ex6_wd, lit(0, width: 6))
    w_data_in_3 <= cat(lq_rv_gpr_rel_wd, lit(0, width: 6))
    w_data_in_4 <= cat(xu1_gpr_ex3_wd, lit(0, width: 6))
    rv_lq_gpr_ex1_r0d <= r_data_out_1[77..6]
    rv_lq_gpr_ex1_r1d <= r_data_out_2[77..6]
    rv_lq_gpr_s1_p <= rv_byp_lq_s1_p
    rv_lq_gpr_s2_p <= rv_byp_lq_s2_p
    lqrf_si <= lit(0, width: 1)
    gptr_scan_in <= lit(0, width: 1)
    _siv_1 = cat(
      fx0_rvs_scan_out, fx1_rvs_scan_out, lq0_rvs_scan_out, axu0_rvs_scan_out, rf_byp_scan_out,
      prv_scan_out
    )
    siv <= cat(_siv_1, scan_in)
    scan_out <= rv_deps0_scan_out
    rv_deps0_delay_lclkr <= delay_lclkr_dc[9]
    rv_deps0_mpw1_b <= mpw1_dc_b[9]
    rv_deps0_scan_in <= fx0_rvs_scan_out
    fx0_rvs_delay_lclkr <= delay_lclkr_dc[9]
    fx0_rvs_mpw1_b <= mpw1_dc_b[9]
    fx0_rvs_scan_in <= fx1_rvs_scan_out
    fx1_rvs_delay_lclkr <= delay_lclkr_dc[9]
    fx1_rvs_mpw1_b <= mpw1_dc_b[9]
    fx1_rvs_scan_in <= lq0_rvs_scan_out
    lq0_rvs_delay_lclkr <= delay_lclkr_dc[9]
    lq0_rvs_mpw1_b <= mpw1_dc_b[9]
    lq0_rvs_scan_in <= axu0_rvs_scan_out
    axu0_rvs_delay_lclkr <= delay_lclkr_dc[9]
    axu0_rvs_mpw1_b <= mpw1_dc_b[9]
    axu0_rvs_scan_in <= rf_byp_scan_out
    lqrf_delay_lclkr_dc <= delay_lclkr_dc[9]
    lqrf_mpw1_dc_b <= mpw1_dc_b[9]
    rf_byp_delay_lclkr <= delay_lclkr_dc[9]
    rf_byp_mpw1_b <= mpw1_dc_b[9]
    rf_byp_scan_in <= prv_scan_out
    prv_scan_in <= scan_in
    sov <= cat(
      rv_deps0_scan_out, fx0_rvs_scan_out, fx1_rvs_scan_out, lq0_rvs_scan_out, axu0_rvs_scan_out,
      rf_byp_scan_out, prv_scan_out
    )
  end
end
