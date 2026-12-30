# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_exu_rml_cwp.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# T1-CPU/exu/sparc_exu_rml_cwp.v:39 (fixed configuration)
class SparcExuRmlCwp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_exu_rml_cwp"
  end

  output :rml_ecl_cwp_d, width: 3
  output :rml_ecl_cwp_e, width: 3
  output :exu_tlu_cwp0_w, width: 3
  output :exu_tlu_cwp1_w, width: 3
  output :exu_tlu_cwp2_w, width: 3
  output :exu_tlu_cwp3_w, width: 3
  output :rml_irf_cwpswap_tid_e, width: 2
  output :old_cwp_e, width: 3
  output :new_cwp_e, width: 3
  output :swap_locals_ins
  output :swap_outs
  output :exu_tlu_spill
  output :exu_tlu_spill_wtype, width: 3
  output :exu_tlu_spill_other
  output :exu_tlu_spill_tid, width: 2
  output :rml_ecl_swap_done, width: 4
  output :exu_tlu_cwp_cmplt
  output :exu_tlu_cwp_cmplt_tid, width: 2
  output :exu_tlu_cwp_retry
  output :oddwin_w, width: 4
  input :clk
  input :se
  input :reset
  input :rst_tri_en
  input :rml_ecl_wtype_e, width: 3
  input :rml_ecl_other_e
  input :exu_tlu_spill_e
  input :tlu_exu_cwpccr_update_m
  input :tlu_exu_cwp_retry_m
  input :tlu_exu_cwp_m, width: 3
  input :thr_d, width: 4
  input :ecl_rml_thr_m, width: 4
  input :ecl_rml_thr_w, width: 4
  input :tid_e, width: 2
  input :next_cwp_w, width: 3
  input :next_cwp_e, width: 3
  input :cwp_wen_w
  input :save_e
  input :restore_e
  input :ifu_exu_flushw_e
  input :ecl_rml_cwp_wen_e
  input :full_swap_e
  input :rml_kill_w
  output :next_cwp, width: 12

  wire :can_swap
  wire :swapping
  wire :just_swapped
  wire :full_swap_m
  wire :full_swap_w
  wire :swap_done_next_cycle, width: 4
  wire :swap_sel_input, width: 4
  wire :swap_sel_tlu, width: 4
  wire :swap_keep_value, width: 4
  wire :trap_old_cwp_m, width: 3
  wire :tlu_cwp_no_change
  wire :tlu_cwp_xor, width: 3
  wire :cwp_cmplt_next
  wire :cwp_cmplt_tid_next, width: 2
  wire :cwp_retry_next
  wire :cwp_fastcmplt_m
  wire :cwp_fastcmplt_w
  wire :cwpccr_update_w
  wire :valid_tlu_swap_w
  wire :tlu_exu_cwp_w, width: 3
  wire :tlu_exu_cwp_retry_w
  wire :swap_thr, width: 4
  wire :swap_tid, width: 2
  wire :swap_req_vec, width: 4
  wire :kill_swap_slot_w
  wire :thr_e, width: 4
  wire :swap_slot0_state, width: 2
  wire :swap_slot1_state, width: 2
  wire :swap_slot2_state, width: 2
  wire :swap_slot3_state, width: 2
  wire :swap_slot0_state_valid, width: 2
  wire :swap_slot1_state_valid, width: 2
  wire :swap_slot2_state_valid, width: 2
  wire :swap_slot3_state_valid, width: 2
  wire :next_slot0_state, width: 2
  wire :next_slot1_state, width: 2
  wire :next_slot2_state, width: 2
  wire :next_slot3_state, width: 2
  wire :swap_keep_state, width: 4
  wire :swap_next_state, width: 4
  wire :swap_state, width: 2
  wire :next_swap_thr, width: 4
  wire :swap_data, width: 13
  wire :tlu_swap_data, width: 13
  wire :swap_input_data, width: 13
  wire :next_slot0_data, width: 13
  wire :next_slot1_data, width: 13
  wire :next_slot2_data, width: 13
  wire :next_slot3_data, width: 13
  wire :swap_slot0_data, width: 13
  wire :swap_slot1_data, width: 13
  wire :swap_slot2_data, width: 13
  wire :swap_slot3_data, width: 13
  wire :new_cwp_sel_swap
  wire :old_swap_cwp, width: 3
  wire :new_swap_cwp, width: 3
  wire :cwp_thr0, width: 3
  wire :cwp_thr1, width: 3
  wire :cwp_thr2, width: 3
  wire :cwp_thr3, width: 3
  wire :cwp_thr0_next, width: 3
  wire :cwp_thr1_next, width: 3
  wire :cwp_thr2_next, width: 3
  wire :cwp_thr3_next, width: 3
  wire :cwp_wen_thr0_w
  wire :cwp_wen_thr1_w
  wire :cwp_wen_thr2_w
  wire :cwp_wen_thr3_w
  wire :cwp_wen_tlu_w, width: 4
  wire :cwp_wen_spill, width: 4
  wire :spill_cwp, width: 3
  wire :cwp_wen_l, width: 4
  wire :old_cwp_w, width: 3
  wire :spill_next
  wire :spill_tid_next, width: 2
  wire :spill_other_next
  wire :spill_wtype_next, width: 3
  wire :swap_sel, width: 4
  wire :irf_thr_mux_dout, width: 2
  wire :irf_thr_mux_sel0
  wire :mux_cwp_old_w_dout, width: 3
  wire :mux_cwp_old_w_sel0
  wire :mux_cwp_old_w_sel1
  wire :mux_cwp_old_w_sel2
  wire :mux_cwp_old_w_sel3
  wire :mux_cwp_out_d_dout, width: 3
  wire :mux_cwp_out_d_sel0
  wire :mux_cwp_out_d_sel1
  wire :mux_cwp_out_d_sel2
  wire :mux_cwp_out_d_sel3
  wire :mux_cwp_out_e_dout, width: 3
  wire :mux_cwp_out_e_sel0
  wire :mux_cwp_out_e_sel1
  wire :mux_cwp_out_e_sel2
  wire :mux_cwp_out_e_sel3
  wire :mux_cwp_trap_dout, width: 3
  wire :mux_cwp_trap_sel0
  wire :mux_cwp_trap_sel1
  wire :mux_cwp_trap_sel2
  wire :mux_cwp_trap_sel3
  wire :cwp_next0_mux_dout, width: 3
  wire :cwp_next0_mux_sel0
  wire :cwp_next0_mux_sel2
  wire :cwp_next0_mux_sel3
  wire :cwp_next1_mux_dout, width: 3
  wire :cwp_next1_mux_sel0
  wire :cwp_next1_mux_sel2
  wire :cwp_next1_mux_sel3
  wire :cwp_next2_mux_dout, width: 3
  wire :cwp_next2_mux_sel0
  wire :cwp_next2_mux_sel2
  wire :cwp_next2_mux_sel3
  wire :cwp_next3_mux_dout, width: 3
  wire :cwp_next3_mux_sel0
  wire :cwp_next3_mux_sel2
  wire :cwp_next3_mux_sel3
  wire :dff_cwp_thr0_q, width: 3
  wire :dff_cwp_thr0_si, width: 3
  wire :dff_cwp_thr1_q, width: 3
  wire :dff_cwp_thr1_si, width: 3
  wire :dff_cwp_thr2_q, width: 3
  wire :dff_cwp_thr2_si, width: 3
  wire :dff_cwp_thr3_q, width: 3
  wire :dff_cwp_thr3_si, width: 3
  wire :full_swap_e2m_si
  wire :full_swap_m2w_si
  wire :slot0_data_mux_dout, width: 13
  wire :slot0_data_mux_sel0
  wire :slot0_data_mux_sel1
  wire :slot0_data_mux_sel2
  wire :slot1_data_mux_dout, width: 13
  wire :slot1_data_mux_sel0
  wire :slot1_data_mux_sel1
  wire :slot1_data_mux_sel2
  wire :slot2_data_mux_dout, width: 13
  wire :slot2_data_mux_sel0
  wire :slot2_data_mux_sel1
  wire :slot2_data_mux_sel2
  wire :slot3_data_mux_dout, width: 13
  wire :slot3_data_mux_sel0
  wire :slot3_data_mux_sel1
  wire :slot3_data_mux_sel2
  wire :slot0_state_mux_dout, width: 2
  wire :slot0_state_mux_in0, width: 2
  wire :slot0_state_mux_in1, width: 2
  wire :slot0_state_mux_in3, width: 2
  wire :slot0_state_mux_sel0
  wire :slot0_state_mux_sel1
  wire :slot0_state_mux_sel2
  wire :slot0_state_mux_sel3
  wire :slot1_state_mux_dout, width: 2
  wire :slot1_state_mux_in0, width: 2
  wire :slot1_state_mux_in1, width: 2
  wire :slot1_state_mux_in3, width: 2
  wire :slot1_state_mux_sel0
  wire :slot1_state_mux_sel1
  wire :slot1_state_mux_sel2
  wire :slot1_state_mux_sel3
  wire :slot2_state_mux_dout, width: 2
  wire :slot2_state_mux_in0, width: 2
  wire :slot2_state_mux_in1, width: 2
  wire :slot2_state_mux_in3, width: 2
  wire :slot2_state_mux_sel0
  wire :slot2_state_mux_sel1
  wire :slot2_state_mux_sel2
  wire :slot2_state_mux_sel3
  wire :slot3_state_mux_dout, width: 2
  wire :slot3_state_mux_in0, width: 2
  wire :slot3_state_mux_in1, width: 2
  wire :slot3_state_mux_in3, width: 2
  wire :slot3_state_mux_sel0
  wire :slot3_state_mux_sel1
  wire :slot3_state_mux_sel2
  wire :slot3_state_mux_sel3
  wire :slot0_data_dff_din, width: 15
  wire :slot0_data_dff_q, width: 15
  wire :slot0_data_dff_si, width: 15
  wire :slot1_data_dff_din, width: 15
  wire :slot1_data_dff_q, width: 15
  wire :slot1_data_dff_si, width: 15
  wire :slot2_data_dff_din, width: 15
  wire :slot2_data_dff_q, width: 15
  wire :slot2_data_dff_si, width: 15
  wire :slot3_data_dff_din, width: 15
  wire :slot3_data_dff_q, width: 15
  wire :slot3_data_dff_si, width: 15
  wire :cwp_output_queue_grant_vec, width: 4
  wire :dff_swap_thr_q, width: 4
  wire :dff_swap_thr_si, width: 4
  wire :cwp_output_mux_dout, width: 15
  wire :cwp_output_mux_in0, width: 15
  wire :cwp_output_mux_in1, width: 15
  wire :cwp_output_mux_in2, width: 15
  wire :cwp_output_mux_in3, width: 15
  wire :cwp_output_mux_sel0
  wire :cwp_output_mux_sel1
  wire :cwp_output_mux_sel2
  wire :cwp_output_mux_sel3
  wire :can_swap_flop_si
  wire :spill_dff_din, width: 7
  wire :spill_dff_q, width: 7
  wire :spill_dff_si, width: 7
  wire :swap_done_dff_q, width: 4
  wire :swap_done_dff_si, width: 4
  wire :cwp_cmplt_dff_din, width: 4
  wire :cwp_cmplt_dff_q, width: 4
  wire :cwp_cmplt_dff_si, width: 4
  wire :fastcmplt_dff_si
  wire :tlu_data_dff_din, width: 5
  wire :tlu_data_dff_q, width: 5
  wire :tlu_data_dff_si, width: 5
  wire :thr_e_0_0
  wire :thr_e_1_1
  wire :thr_e_2_2
  wire :thr_e_3_3
  wire :swap_req_vec_0_0
  wire :swap_req_vec_1_1
  wire :swap_req_vec_2_2
  wire :swap_req_vec_3_3
  wire :swap_tid_0_0
  wire :swap_tid_1_1
  wire :swap_sel_0_0
  wire :swap_sel_3_1, width: 3
  wire :swap_done_next_cycle_0_0
  wire :swap_done_next_cycle_1_1
  wire :swap_done_next_cycle_2_2
  wire :swap_done_next_cycle_3_3

  instance :irf_thr_mux, Mux2ds116, SIZE: 2
  port [:irf_thr_mux, :dout] => :irf_thr_mux_dout
  port :tid_e => [:irf_thr_mux, :in0]
  port :swap_tid => [:irf_thr_mux, :in1]
  port :irf_thr_mux_sel0 => [:irf_thr_mux, :sel0]
  port :can_swap => [:irf_thr_mux, :sel1]

  instance :mux_cwp_old_w, Mux4ds, SIZE: 3
  port [:mux_cwp_old_w, :dout] => :mux_cwp_old_w_dout
  port :cwp_thr0 => [:mux_cwp_old_w, :in0]
  port :cwp_thr1 => [:mux_cwp_old_w, :in1]
  port :cwp_thr2 => [:mux_cwp_old_w, :in2]
  port :cwp_thr3 => [:mux_cwp_old_w, :in3]
  port :mux_cwp_old_w_sel0 => [:mux_cwp_old_w, :sel0]
  port :mux_cwp_old_w_sel1 => [:mux_cwp_old_w, :sel1]
  port :mux_cwp_old_w_sel2 => [:mux_cwp_old_w, :sel2]
  port :mux_cwp_old_w_sel3 => [:mux_cwp_old_w, :sel3]

  instance :mux_cwp_out_d, Mux4ds, SIZE: 3
  port [:mux_cwp_out_d, :dout] => :mux_cwp_out_d_dout
  port :cwp_thr0 => [:mux_cwp_out_d, :in0]
  port :cwp_thr1 => [:mux_cwp_out_d, :in1]
  port :cwp_thr2 => [:mux_cwp_out_d, :in2]
  port :cwp_thr3 => [:mux_cwp_out_d, :in3]
  port :mux_cwp_out_d_sel0 => [:mux_cwp_out_d, :sel0]
  port :mux_cwp_out_d_sel1 => [:mux_cwp_out_d, :sel1]
  port :mux_cwp_out_d_sel2 => [:mux_cwp_out_d, :sel2]
  port :mux_cwp_out_d_sel3 => [:mux_cwp_out_d, :sel3]

  instance :mux_cwp_out_e, Mux4ds, SIZE: 3
  port [:mux_cwp_out_e, :dout] => :mux_cwp_out_e_dout
  port :cwp_thr0 => [:mux_cwp_out_e, :in0]
  port :cwp_thr1 => [:mux_cwp_out_e, :in1]
  port :cwp_thr2 => [:mux_cwp_out_e, :in2]
  port :cwp_thr3 => [:mux_cwp_out_e, :in3]
  port :mux_cwp_out_e_sel0 => [:mux_cwp_out_e, :sel0]
  port :mux_cwp_out_e_sel1 => [:mux_cwp_out_e, :sel1]
  port :mux_cwp_out_e_sel2 => [:mux_cwp_out_e, :sel2]
  port :mux_cwp_out_e_sel3 => [:mux_cwp_out_e, :sel3]

  instance :mux_cwp_trap, Mux4ds, SIZE: 3
  port [:mux_cwp_trap, :dout] => :mux_cwp_trap_dout
  port :cwp_thr0 => [:mux_cwp_trap, :in0]
  port :cwp_thr1 => [:mux_cwp_trap, :in1]
  port :cwp_thr2 => [:mux_cwp_trap, :in2]
  port :cwp_thr3 => [:mux_cwp_trap, :in3]
  port :mux_cwp_trap_sel0 => [:mux_cwp_trap, :sel0]
  port :mux_cwp_trap_sel1 => [:mux_cwp_trap, :sel1]
  port :mux_cwp_trap_sel2 => [:mux_cwp_trap, :sel2]
  port :mux_cwp_trap_sel3 => [:mux_cwp_trap, :sel3]

  instance :cwp_next0_mux, Mux4ds, SIZE: 3
  port [:cwp_next0_mux, :dout] => :cwp_next0_mux_dout
  port :cwp_thr0 => [:cwp_next0_mux, :in0]
  port :next_cwp_w => [:cwp_next0_mux, :in1]
  port :tlu_exu_cwp_w => [:cwp_next0_mux, :in2]
  port :spill_cwp => [:cwp_next0_mux, :in3]
  port :cwp_next0_mux_sel0 => [:cwp_next0_mux, :sel0]
  port :cwp_wen_thr0_w => [:cwp_next0_mux, :sel1]
  port :cwp_next0_mux_sel2 => [:cwp_next0_mux, :sel2]
  port :cwp_next0_mux_sel3 => [:cwp_next0_mux, :sel3]

  instance :cwp_next1_mux, Mux4ds, SIZE: 3
  port [:cwp_next1_mux, :dout] => :cwp_next1_mux_dout
  port :cwp_thr1 => [:cwp_next1_mux, :in0]
  port :next_cwp_w => [:cwp_next1_mux, :in1]
  port :tlu_exu_cwp_w => [:cwp_next1_mux, :in2]
  port :spill_cwp => [:cwp_next1_mux, :in3]
  port :cwp_next1_mux_sel0 => [:cwp_next1_mux, :sel0]
  port :cwp_wen_thr1_w => [:cwp_next1_mux, :sel1]
  port :cwp_next1_mux_sel2 => [:cwp_next1_mux, :sel2]
  port :cwp_next1_mux_sel3 => [:cwp_next1_mux, :sel3]

  instance :cwp_next2_mux, Mux4ds, SIZE: 3
  port [:cwp_next2_mux, :dout] => :cwp_next2_mux_dout
  port :cwp_thr2 => [:cwp_next2_mux, :in0]
  port :next_cwp_w => [:cwp_next2_mux, :in1]
  port :tlu_exu_cwp_w => [:cwp_next2_mux, :in2]
  port :spill_cwp => [:cwp_next2_mux, :in3]
  port :cwp_next2_mux_sel0 => [:cwp_next2_mux, :sel0]
  port :cwp_wen_thr2_w => [:cwp_next2_mux, :sel1]
  port :cwp_next2_mux_sel2 => [:cwp_next2_mux, :sel2]
  port :cwp_next2_mux_sel3 => [:cwp_next2_mux, :sel3]

  instance :cwp_next3_mux, Mux4ds, SIZE: 3
  port [:cwp_next3_mux, :dout] => :cwp_next3_mux_dout
  port :cwp_thr3 => [:cwp_next3_mux, :in0]
  port :next_cwp_w => [:cwp_next3_mux, :in1]
  port :tlu_exu_cwp_w => [:cwp_next3_mux, :in2]
  port :spill_cwp => [:cwp_next3_mux, :in3]
  port :cwp_next3_mux_sel0 => [:cwp_next3_mux, :sel0]
  port :cwp_wen_thr3_w => [:cwp_next3_mux, :sel1]
  port :cwp_next3_mux_sel2 => [:cwp_next3_mux, :sel2]
  port :cwp_next3_mux_sel3 => [:cwp_next3_mux, :sel3]

  instance :dff_cwp_thr0, DffS3, SIZE: 3
  port :cwp_thr0_next => [:dff_cwp_thr0, :din]
  port :clk => [:dff_cwp_thr0, :clk]
  port [:dff_cwp_thr0, :q] => :dff_cwp_thr0_q
  port :se => [:dff_cwp_thr0, :se]
  port :dff_cwp_thr0_si => [:dff_cwp_thr0, :si]

  instance :dff_cwp_thr1, DffS3, SIZE: 3
  port :cwp_thr1_next => [:dff_cwp_thr1, :din]
  port :clk => [:dff_cwp_thr1, :clk]
  port [:dff_cwp_thr1, :q] => :dff_cwp_thr1_q
  port :se => [:dff_cwp_thr1, :se]
  port :dff_cwp_thr1_si => [:dff_cwp_thr1, :si]

  instance :dff_cwp_thr2, DffS3, SIZE: 3
  port :cwp_thr2_next => [:dff_cwp_thr2, :din]
  port :clk => [:dff_cwp_thr2, :clk]
  port [:dff_cwp_thr2, :q] => :dff_cwp_thr2_q
  port :se => [:dff_cwp_thr2, :se]
  port :dff_cwp_thr2_si => [:dff_cwp_thr2, :si]

  instance :dff_cwp_thr3, DffS3, SIZE: 3
  port :cwp_thr3_next => [:dff_cwp_thr3, :din]
  port :clk => [:dff_cwp_thr3, :clk]
  port [:dff_cwp_thr3, :q] => :dff_cwp_thr3_q
  port :se => [:dff_cwp_thr3, :se]
  port :dff_cwp_thr3_si => [:dff_cwp_thr3, :si]

  instance :full_swap_e2m, DffS, SIZE: 1
  port :full_swap_e => [:full_swap_e2m, :din]
  port :clk => [:full_swap_e2m, :clk]
  port [:full_swap_e2m, :q] => :full_swap_m
  port :se => [:full_swap_e2m, :se]
  port :full_swap_e2m_si => [:full_swap_e2m, :si]

  instance :full_swap_m2w, DffS, SIZE: 1
  port :full_swap_m => [:full_swap_m2w, :din]
  port :clk => [:full_swap_m2w, :clk]
  port [:full_swap_m2w, :q] => :full_swap_w
  port :se => [:full_swap_m2w, :se]
  port :full_swap_m2w_si => [:full_swap_m2w, :si]

  instance :slot0_data_mux, Mux3ds102, SIZE: 13
  port [:slot0_data_mux, :dout] => :slot0_data_mux_dout
  port :swap_input_data => [:slot0_data_mux, :in0]
  port :tlu_swap_data => [:slot0_data_mux, :in1]
  port :swap_slot0_data => [:slot0_data_mux, :in2]
  port :slot0_data_mux_sel0 => [:slot0_data_mux, :sel0]
  port :slot0_data_mux_sel1 => [:slot0_data_mux, :sel1]
  port :slot0_data_mux_sel2 => [:slot0_data_mux, :sel2]

  instance :slot1_data_mux, Mux3ds102, SIZE: 13
  port [:slot1_data_mux, :dout] => :slot1_data_mux_dout
  port :swap_input_data => [:slot1_data_mux, :in0]
  port :tlu_swap_data => [:slot1_data_mux, :in1]
  port :swap_slot1_data => [:slot1_data_mux, :in2]
  port :slot1_data_mux_sel0 => [:slot1_data_mux, :sel0]
  port :slot1_data_mux_sel1 => [:slot1_data_mux, :sel1]
  port :slot1_data_mux_sel2 => [:slot1_data_mux, :sel2]

  instance :slot2_data_mux, Mux3ds102, SIZE: 13
  port [:slot2_data_mux, :dout] => :slot2_data_mux_dout
  port :swap_input_data => [:slot2_data_mux, :in0]
  port :tlu_swap_data => [:slot2_data_mux, :in1]
  port :swap_slot2_data => [:slot2_data_mux, :in2]
  port :slot2_data_mux_sel0 => [:slot2_data_mux, :sel0]
  port :slot2_data_mux_sel1 => [:slot2_data_mux, :sel1]
  port :slot2_data_mux_sel2 => [:slot2_data_mux, :sel2]

  instance :slot3_data_mux, Mux3ds102, SIZE: 13
  port [:slot3_data_mux, :dout] => :slot3_data_mux_dout
  port :swap_input_data => [:slot3_data_mux, :in0]
  port :tlu_swap_data => [:slot3_data_mux, :in1]
  port :swap_slot3_data => [:slot3_data_mux, :in2]
  port :slot3_data_mux_sel0 => [:slot3_data_mux, :sel0]
  port :slot3_data_mux_sel1 => [:slot3_data_mux, :sel1]
  port :slot3_data_mux_sel2 => [:slot3_data_mux, :sel2]

  instance :slot0_state_mux, Mux4ds12, SIZE: 2
  port [:slot0_state_mux, :dout] => :slot0_state_mux_dout
  port :slot0_state_mux_in0 => [:slot0_state_mux, :in0]
  port :slot0_state_mux_in1 => [:slot0_state_mux, :in1]
  port :swap_slot0_state_valid => [:slot0_state_mux, :in2]
  port :slot0_state_mux_in3 => [:slot0_state_mux, :in3]
  port :slot0_state_mux_sel0 => [:slot0_state_mux, :sel0]
  port :slot0_state_mux_sel1 => [:slot0_state_mux, :sel1]
  port :slot0_state_mux_sel2 => [:slot0_state_mux, :sel2]
  port :slot0_state_mux_sel3 => [:slot0_state_mux, :sel3]

  instance :slot1_state_mux, Mux4ds12, SIZE: 2
  port [:slot1_state_mux, :dout] => :slot1_state_mux_dout
  port :slot1_state_mux_in0 => [:slot1_state_mux, :in0]
  port :slot1_state_mux_in1 => [:slot1_state_mux, :in1]
  port :swap_slot1_state_valid => [:slot1_state_mux, :in2]
  port :slot1_state_mux_in3 => [:slot1_state_mux, :in3]
  port :slot1_state_mux_sel0 => [:slot1_state_mux, :sel0]
  port :slot1_state_mux_sel1 => [:slot1_state_mux, :sel1]
  port :slot1_state_mux_sel2 => [:slot1_state_mux, :sel2]
  port :slot1_state_mux_sel3 => [:slot1_state_mux, :sel3]

  instance :slot2_state_mux, Mux4ds12, SIZE: 2
  port [:slot2_state_mux, :dout] => :slot2_state_mux_dout
  port :slot2_state_mux_in0 => [:slot2_state_mux, :in0]
  port :slot2_state_mux_in1 => [:slot2_state_mux, :in1]
  port :swap_slot2_state_valid => [:slot2_state_mux, :in2]
  port :slot2_state_mux_in3 => [:slot2_state_mux, :in3]
  port :slot2_state_mux_sel0 => [:slot2_state_mux, :sel0]
  port :slot2_state_mux_sel1 => [:slot2_state_mux, :sel1]
  port :slot2_state_mux_sel2 => [:slot2_state_mux, :sel2]
  port :slot2_state_mux_sel3 => [:slot2_state_mux, :sel3]

  instance :slot3_state_mux, Mux4ds12, SIZE: 2
  port [:slot3_state_mux, :dout] => :slot3_state_mux_dout
  port :slot3_state_mux_in0 => [:slot3_state_mux, :in0]
  port :slot3_state_mux_in1 => [:slot3_state_mux, :in1]
  port :swap_slot3_state_valid => [:slot3_state_mux, :in2]
  port :slot3_state_mux_in3 => [:slot3_state_mux, :in3]
  port :slot3_state_mux_sel0 => [:slot3_state_mux, :sel0]
  port :slot3_state_mux_sel1 => [:slot3_state_mux, :sel1]
  port :slot3_state_mux_sel2 => [:slot3_state_mux, :sel2]
  port :slot3_state_mux_sel3 => [:slot3_state_mux, :sel3]

  instance :slot0_data_dff, DffrS243, SIZE: 15
  port :slot0_data_dff_din => [:slot0_data_dff, :din]
  port :clk => [:slot0_data_dff, :clk]
  port :reset => [:slot0_data_dff, :rst]
  port [:slot0_data_dff, :q] => :slot0_data_dff_q
  port :se => [:slot0_data_dff, :se]
  port :slot0_data_dff_si => [:slot0_data_dff, :si]

  instance :slot1_data_dff, DffrS243, SIZE: 15
  port :slot1_data_dff_din => [:slot1_data_dff, :din]
  port :clk => [:slot1_data_dff, :clk]
  port :reset => [:slot1_data_dff, :rst]
  port [:slot1_data_dff, :q] => :slot1_data_dff_q
  port :se => [:slot1_data_dff, :se]
  port :slot1_data_dff_si => [:slot1_data_dff, :si]

  instance :slot2_data_dff, DffrS243, SIZE: 15
  port :slot2_data_dff_din => [:slot2_data_dff, :din]
  port :clk => [:slot2_data_dff, :clk]
  port :reset => [:slot2_data_dff, :rst]
  port [:slot2_data_dff, :q] => :slot2_data_dff_q
  port :se => [:slot2_data_dff, :se]
  port :slot2_data_dff_si => [:slot2_data_dff, :si]

  instance :slot3_data_dff, DffrS243, SIZE: 15
  port :slot3_data_dff_din => [:slot3_data_dff, :din]
  port :clk => [:slot3_data_dff, :clk]
  port :reset => [:slot3_data_dff, :rst]
  port [:slot3_data_dff, :q] => :slot3_data_dff_q
  port :se => [:slot3_data_dff, :se]
  port :slot3_data_dff_si => [:slot3_data_dff, :si]

  instance :cwp_output_queue, SparcExuRndrob
  port [:cwp_output_queue, :grant_vec] => :cwp_output_queue_grant_vec
  port :clk => [:cwp_output_queue, :clk]
  port :reset => [:cwp_output_queue, :reset]
  port :se => [:cwp_output_queue, :se]
  port :swap_req_vec => [:cwp_output_queue, :req_vec]
  port :can_swap => [:cwp_output_queue, :advance]

  instance :dff_swap_thr, DffS5, SIZE: 4
  port :next_swap_thr => [:dff_swap_thr, :din]
  port :clk => [:dff_swap_thr, :clk]
  port [:dff_swap_thr, :q] => :dff_swap_thr_q
  port :se => [:dff_swap_thr, :se]
  port :dff_swap_thr_si => [:dff_swap_thr, :si]

  instance :cwp_output_mux, Mux4ds172, SIZE: 15
  port [:cwp_output_mux, :dout] => :cwp_output_mux_dout
  port :cwp_output_mux_in0 => [:cwp_output_mux, :in0]
  port :cwp_output_mux_in1 => [:cwp_output_mux, :in1]
  port :cwp_output_mux_in2 => [:cwp_output_mux, :in2]
  port :cwp_output_mux_in3 => [:cwp_output_mux, :in3]
  port :cwp_output_mux_sel0 => [:cwp_output_mux, :sel0]
  port :cwp_output_mux_sel1 => [:cwp_output_mux, :sel1]
  port :cwp_output_mux_sel2 => [:cwp_output_mux, :sel2]
  port :cwp_output_mux_sel3 => [:cwp_output_mux, :sel3]

  instance :can_swap_flop, DffrS7, SIZE: 1
  port :swapping => [:can_swap_flop, :din]
  port :clk => [:can_swap_flop, :clk]
  port :reset => [:can_swap_flop, :rst]
  port [:can_swap_flop, :q] => :just_swapped
  port :se => [:can_swap_flop, :se]
  port :can_swap_flop_si => [:can_swap_flop, :si]

  instance :spill_dff, DffS54, SIZE: 7
  port :spill_dff_din => [:spill_dff, :din]
  port :clk => [:spill_dff, :clk]
  port [:spill_dff, :q] => :spill_dff_q
  port :se => [:spill_dff, :se]
  port :spill_dff_si => [:spill_dff, :si]

  instance :swap_done_dff, DffS5, SIZE: 4
  port :swap_done_next_cycle => [:swap_done_dff, :din]
  port :clk => [:swap_done_dff, :clk]
  port [:swap_done_dff, :q] => :swap_done_dff_q
  port :se => [:swap_done_dff, :se]
  port :swap_done_dff_si => [:swap_done_dff, :si]

  instance :cwp_cmplt_dff, DffS5, SIZE: 4
  port :cwp_cmplt_dff_din => [:cwp_cmplt_dff, :din]
  port :clk => [:cwp_cmplt_dff, :clk]
  port [:cwp_cmplt_dff, :q] => :cwp_cmplt_dff_q
  port :se => [:cwp_cmplt_dff, :se]
  port :cwp_cmplt_dff_si => [:cwp_cmplt_dff, :si]

  instance :fastcmplt_dff, DffS, SIZE: 1
  port :cwp_fastcmplt_m => [:fastcmplt_dff, :din]
  port :clk => [:fastcmplt_dff, :clk]
  port [:fastcmplt_dff, :q] => :cwp_fastcmplt_w
  port :se => [:fastcmplt_dff, :se]
  port :fastcmplt_dff_si => [:fastcmplt_dff, :si]

  instance :tlu_data_dff, DffS17, SIZE: 5
  port :tlu_data_dff_din => [:tlu_data_dff, :din]
  port :clk => [:tlu_data_dff, :clk]
  port [:tlu_data_dff, :q] => :tlu_data_dff_q
  port :se => [:tlu_data_dff, :se]
  port :tlu_data_dff_si => [:tlu_data_dff, :si]

  behavior do
    old_swap_cwp <= swap_data[2..0]
    new_swap_cwp <= swap_data[5..3]
    new_cwp_sel_swap <= can_swap
    new_cwp_e <= mux(new_cwp_sel_swap, new_swap_cwp, next_cwp_e)
    old_cwp_e <= mux(new_cwp_sel_swap, old_swap_cwp, rml_ecl_cwp_e)
    exu_tlu_cwp0_w <= cwp_thr0
    exu_tlu_cwp1_w <= cwp_thr1
    exu_tlu_cwp2_w <= cwp_thr2
    exu_tlu_cwp3_w <= cwp_thr3
    cwp_wen_spill <= (swap_thr & spill_next.replicate(4))
    cwp_wen_thr0_w <= ((ecl_rml_thr_w[0] & cwp_wen_w) & (~cwp_wen_spill[0]))
    cwp_wen_thr1_w <= ((ecl_rml_thr_w[1] & cwp_wen_w) & (~cwp_wen_spill[1]))
    cwp_wen_thr2_w <= ((ecl_rml_thr_w[2] & cwp_wen_w) & (~cwp_wen_spill[2]))
    cwp_wen_thr3_w <= ((ecl_rml_thr_w[3] & cwp_wen_w) & (~cwp_wen_spill[3]))
    cwp_wen_tlu_w <= (((ecl_rml_thr_w & valid_tlu_swap_w.replicate(4)) & (~cwp_wen_spill)) & cat((~cwp_wen_thr3_w), (~cwp_wen_thr2_w), (~cwp_wen_thr1_w), (~cwp_wen_thr0_w)))
    _cwp_wen_l_1 = ((cwp_wen_tlu_w | cwp_wen_spill) | cat(cwp_wen_thr3_w, cwp_wen_thr2_w, cwp_wen_thr1_w, cwp_wen_thr0_w))
    cwp_wen_l <= (~_cwp_wen_l_1)
    oddwin_w <= cat(cwp_thr3_next[0], cwp_thr2_next[0], cwp_thr1_next[0], cwp_thr0_next[0])
    next_cwp <= cat(cwp_thr3_next, cwp_thr2_next, cwp_thr1_next, cwp_thr0_next)
    swap_input_data <= cat(
      lit(0, width: 1), rml_ecl_wtype_e, rml_ecl_other_e, lit(0, width: 1), exu_tlu_spill_e,
      next_cwp_e, rml_ecl_cwp_e
    )
    tlu_swap_data <= cat(
      tlu_exu_cwp_retry_w, lit(0, width: 4), lit(1, width: 1), lit(0, width: 1), tlu_exu_cwp_w,
      old_cwp_w
    )
    swap_sel_input <= (thr_e & full_swap_e.replicate(4))
    swap_sel_tlu <= ((ecl_rml_thr_w & cwpccr_update_w.replicate(4)) & (~swap_sel_input))
    swap_keep_value <= (~(swap_sel_tlu | swap_sel_input))
    swap_keep_state <= ((~(swap_sel_tlu | swap_sel_input)) & (~(swap_thr & can_swap.replicate(4))))
    swap_next_state <= ((~(swap_sel_tlu | swap_sel_input)) & (swap_thr & can_swap.replicate(4)))
    kill_swap_slot_w <= (rml_kill_w & full_swap_w)
    swap_slot0_state_valid <= cat((swap_slot0_state[1] & (~(kill_swap_slot_w & ecl_rml_thr_w[0]))), swap_slot0_state[0])
    swap_slot1_state_valid <= cat((swap_slot1_state[1] & (~(kill_swap_slot_w & ecl_rml_thr_w[1]))), swap_slot1_state[0])
    swap_slot2_state_valid <= cat((swap_slot2_state[1] & (~(kill_swap_slot_w & ecl_rml_thr_w[2]))), swap_slot2_state[0])
    swap_slot3_state_valid <= cat((swap_slot3_state[1] & (~(kill_swap_slot_w & ecl_rml_thr_w[3]))), swap_slot3_state[0])
    can_swap <= (~((((save_e | restore_e) | ifu_exu_flushw_e) | ecl_rml_cwp_wen_e) | just_swapped))
    swap_locals_ins <= (can_swap & swap_state[0])
    swap_outs <= (can_swap & swap_state[1])
    swapping <= (((can_swap & reduce_or(swap_state)) | full_swap_e) | full_swap_m)
    spill_next <= ((swap_data[6] & (~swap_data[7])) & swap_outs)
    spill_tid_next <= swap_tid
    spill_other_next <= swap_data[8]
    spill_wtype_next <= swap_data[11..9]
    spill_cwp <= swap_data[5..3]
    cwp_cmplt_next <= (swap_outs & swap_data[7])
    cwp_cmplt_tid_next <= swap_tid
    cwp_retry_next <= swap_data[12]
    tlu_cwp_xor <= (trap_old_cwp_m ^ tlu_exu_cwp_m)
    tlu_cwp_no_change <= (~((tlu_cwp_xor[2] | tlu_cwp_xor[1]) | tlu_cwp_xor[0]))
    cwp_fastcmplt_m <= (tlu_exu_cwpccr_update_m & tlu_cwp_no_change)
    valid_tlu_swap_w <= ((cwpccr_update_w & (~rml_kill_w)) & (~cwp_fastcmplt_w))
    rml_irf_cwpswap_tid_e <= irf_thr_mux_dout
    irf_thr_mux_sel0 <= (~can_swap)
    old_cwp_w <= mux_cwp_old_w_dout
    mux_cwp_old_w_sel0 <= ecl_rml_thr_w[0]
    mux_cwp_old_w_sel1 <= ecl_rml_thr_w[1]
    mux_cwp_old_w_sel2 <= ecl_rml_thr_w[2]
    mux_cwp_old_w_sel3 <= ecl_rml_thr_w[3]
    rml_ecl_cwp_d <= mux_cwp_out_d_dout
    mux_cwp_out_d_sel0 <= thr_d[0]
    mux_cwp_out_d_sel1 <= thr_d[1]
    mux_cwp_out_d_sel2 <= thr_d[2]
    mux_cwp_out_d_sel3 <= thr_d[3]
    rml_ecl_cwp_e <= mux_cwp_out_e_dout
    mux_cwp_out_e_sel0 <= thr_e_0_0
    mux_cwp_out_e_sel1 <= thr_e_1_1
    mux_cwp_out_e_sel2 <= thr_e_2_2
    mux_cwp_out_e_sel3 <= thr_e_3_3
    trap_old_cwp_m <= mux_cwp_trap_dout
    mux_cwp_trap_sel0 <= ecl_rml_thr_m[0]
    mux_cwp_trap_sel1 <= ecl_rml_thr_m[1]
    mux_cwp_trap_sel2 <= ecl_rml_thr_m[2]
    mux_cwp_trap_sel3 <= ecl_rml_thr_m[3]
    cwp_thr0_next <= cwp_next0_mux_dout
    cwp_next0_mux_sel0 <= cwp_wen_l[0]
    cwp_next0_mux_sel2 <= cwp_wen_tlu_w[0]
    cwp_next0_mux_sel3 <= cwp_wen_spill[0]
    cwp_thr1_next <= cwp_next1_mux_dout
    cwp_next1_mux_sel0 <= cwp_wen_l[1]
    cwp_next1_mux_sel2 <= cwp_wen_tlu_w[1]
    cwp_next1_mux_sel3 <= cwp_wen_spill[1]
    cwp_thr2_next <= cwp_next2_mux_dout
    cwp_next2_mux_sel0 <= cwp_wen_l[2]
    cwp_next2_mux_sel2 <= cwp_wen_tlu_w[2]
    cwp_next2_mux_sel3 <= cwp_wen_spill[2]
    cwp_thr3_next <= cwp_next3_mux_dout
    cwp_next3_mux_sel0 <= cwp_wen_l[3]
    cwp_next3_mux_sel2 <= cwp_wen_tlu_w[3]
    cwp_next3_mux_sel3 <= cwp_wen_spill[3]
    cwp_thr0 <= dff_cwp_thr0_q
    dff_cwp_thr0_si <= lit(0, width: 3)
    cwp_thr1 <= dff_cwp_thr1_q
    dff_cwp_thr1_si <= lit(0, width: 3)
    cwp_thr2 <= dff_cwp_thr2_q
    dff_cwp_thr2_si <= lit(0, width: 3)
    cwp_thr3 <= dff_cwp_thr3_q
    dff_cwp_thr3_si <= lit(0, width: 3)
    full_swap_e2m_si <= lit(0, width: 1)
    full_swap_m2w_si <= lit(0, width: 1)
    next_slot0_data <= slot0_data_mux_dout
    slot0_data_mux_sel0 <= swap_sel_input[0]
    slot0_data_mux_sel1 <= swap_sel_tlu[0]
    slot0_data_mux_sel2 <= swap_keep_value[0]
    next_slot1_data <= slot1_data_mux_dout
    slot1_data_mux_sel0 <= swap_sel_input[1]
    slot1_data_mux_sel1 <= swap_sel_tlu[1]
    slot1_data_mux_sel2 <= swap_keep_value[1]
    next_slot2_data <= slot2_data_mux_dout
    slot2_data_mux_sel0 <= swap_sel_input[2]
    slot2_data_mux_sel1 <= swap_sel_tlu[2]
    slot2_data_mux_sel2 <= swap_keep_value[2]
    next_slot3_data <= slot3_data_mux_dout
    slot3_data_mux_sel0 <= swap_sel_input[3]
    slot3_data_mux_sel1 <= swap_sel_tlu[3]
    slot3_data_mux_sel2 <= swap_keep_value[3]
    next_slot0_state <= slot0_state_mux_dout
    slot0_state_mux_in0 <= lit(2, width: 2)
    slot0_state_mux_in1 <= cat(lit(0, width: 1), valid_tlu_swap_w)
    slot0_state_mux_in3 <= cat(swap_slot0_state_valid[0], lit(0, width: 1))
    slot0_state_mux_sel0 <= swap_sel_input[0]
    slot0_state_mux_sel1 <= swap_sel_tlu[0]
    slot0_state_mux_sel2 <= swap_keep_state[0]
    slot0_state_mux_sel3 <= swap_next_state[0]
    next_slot1_state <= slot1_state_mux_dout
    slot1_state_mux_in0 <= lit(2, width: 2)
    slot1_state_mux_in1 <= cat(lit(0, width: 1), valid_tlu_swap_w)
    slot1_state_mux_in3 <= cat(swap_slot1_state_valid[0], lit(0, width: 1))
    slot1_state_mux_sel0 <= swap_sel_input[1]
    slot1_state_mux_sel1 <= swap_sel_tlu[1]
    slot1_state_mux_sel2 <= swap_keep_state[1]
    slot1_state_mux_sel3 <= swap_next_state[1]
    next_slot2_state <= slot2_state_mux_dout
    slot2_state_mux_in0 <= lit(2, width: 2)
    slot2_state_mux_in1 <= cat(lit(0, width: 1), valid_tlu_swap_w)
    slot2_state_mux_in3 <= cat(swap_slot2_state_valid[0], lit(0, width: 1))
    slot2_state_mux_sel0 <= swap_sel_input[2]
    slot2_state_mux_sel1 <= swap_sel_tlu[2]
    slot2_state_mux_sel2 <= swap_keep_state[2]
    slot2_state_mux_sel3 <= swap_next_state[2]
    next_slot3_state <= slot3_state_mux_dout
    slot3_state_mux_in0 <= lit(2, width: 2)
    slot3_state_mux_in1 <= cat(lit(0, width: 1), valid_tlu_swap_w)
    slot3_state_mux_in3 <= cat(swap_slot3_state_valid[0], lit(0, width: 1))
    slot3_state_mux_sel0 <= swap_sel_input[3]
    slot3_state_mux_sel1 <= swap_sel_tlu[3]
    slot3_state_mux_sel2 <= swap_keep_state[3]
    slot3_state_mux_sel3 <= swap_next_state[3]
    slot0_data_dff_din <= cat(next_slot0_state, next_slot0_data)
    swap_slot0_data <= slot0_data_dff_q[12..0]
    swap_slot0_state <= slot0_data_dff_q[14..13]
    slot0_data_dff_si <= lit(0, width: 15)
    slot1_data_dff_din <= cat(next_slot1_state, next_slot1_data)
    swap_slot1_data <= slot1_data_dff_q[12..0]
    swap_slot1_state <= slot1_data_dff_q[14..13]
    slot1_data_dff_si <= lit(0, width: 15)
    slot2_data_dff_din <= cat(next_slot2_state, next_slot2_data)
    swap_slot2_data <= slot2_data_dff_q[12..0]
    swap_slot2_state <= slot2_data_dff_q[14..13]
    slot2_data_dff_si <= lit(0, width: 15)
    slot3_data_dff_din <= cat(next_slot3_state, next_slot3_data)
    swap_slot3_data <= slot3_data_dff_q[12..0]
    swap_slot3_state <= slot3_data_dff_q[14..13]
    slot3_data_dff_si <= lit(0, width: 15)
    next_swap_thr <= cwp_output_queue_grant_vec
    swap_thr <= dff_swap_thr_q
    dff_swap_thr_si <= lit(0, width: 4)
    swap_data <= cwp_output_mux_dout[12..0]
    swap_state <= cwp_output_mux_dout[14..13]
    cwp_output_mux_in0 <= cat(swap_slot0_state, swap_slot0_data)
    cwp_output_mux_in1 <= cat(swap_slot1_state, swap_slot1_data)
    cwp_output_mux_in2 <= cat(swap_slot2_state, swap_slot2_data)
    cwp_output_mux_in3 <= cat(swap_slot3_state, swap_slot3_data)
    cwp_output_mux_sel0 <= swap_sel_0_0
    cwp_output_mux_sel1 <= (swap_thr[1] & (~rst_tri_en))
    cwp_output_mux_sel2 <= (swap_thr[2] & (~rst_tri_en))
    cwp_output_mux_sel3 <= (swap_thr[3] & (~rst_tri_en))
    can_swap_flop_si <= lit(0, width: 1)
    spill_dff_din <= cat(spill_next, spill_tid_next, spill_other_next, spill_wtype_next)
    exu_tlu_spill_wtype <= spill_dff_q[2..0]
    exu_tlu_spill_other <= spill_dff_q[3]
    exu_tlu_spill_tid <= spill_dff_q[5..4]
    exu_tlu_spill <= spill_dff_q[6]
    spill_dff_si <= lit(0, width: 7)
    rml_ecl_swap_done <= swap_done_dff_q
    swap_done_dff_si <= lit(0, width: 4)
    cwp_cmplt_dff_din <= cat(cwp_cmplt_next, cwp_cmplt_tid_next, cwp_retry_next)
    exu_tlu_cwp_retry <= cwp_cmplt_dff_q[0]
    exu_tlu_cwp_cmplt_tid <= cwp_cmplt_dff_q[2..1]
    exu_tlu_cwp_cmplt <= cwp_cmplt_dff_q[3]
    cwp_cmplt_dff_si <= lit(0, width: 4)
    fastcmplt_dff_si <= lit(0, width: 1)
    tlu_data_dff_din <= cat(tlu_exu_cwpccr_update_m, tlu_exu_cwp_m, tlu_exu_cwp_retry_m)
    tlu_exu_cwp_retry_w <= tlu_data_dff_q[0]
    tlu_exu_cwp_w <= tlu_data_dff_q[3..1]
    cwpccr_update_w <= tlu_data_dff_q[4]
    tlu_data_dff_si <= lit(0, width: 5)
    thr_e_0_0 <= ((~tid_e[1]) & (~tid_e[0]))
    thr_e_1_1 <= ((~tid_e[1]) & tid_e[0])
    thr_e_2_2 <= (tid_e[1] & (~tid_e[0]))
    thr_e_3_3 <= (tid_e[1] & tid_e[0])
    thr_e <= cat(thr_e_3_3, thr_e_2_2, thr_e_1_1, thr_e_0_0)
    swap_req_vec_0_0 <= (swap_slot0_state[1] | swap_slot0_state[0])
    swap_req_vec_1_1 <= (swap_slot1_state[1] | swap_slot1_state[0])
    swap_req_vec_2_2 <= (swap_slot2_state[1] | swap_slot2_state[0])
    swap_req_vec_3_3 <= (swap_slot3_state[1] | swap_slot3_state[0])
    swap_req_vec <= cat(swap_req_vec_3_3, swap_req_vec_2_2, swap_req_vec_1_1, swap_req_vec_0_0)
    swap_tid_0_0 <= (swap_thr[3] | swap_thr[1])
    swap_tid_1_1 <= (swap_thr[3] | swap_thr[2])
    swap_tid <= cat(swap_tid_1_1, swap_tid_0_0)
    swap_sel_0_0 <= ((~((swap_thr[1] | swap_thr[2]) | swap_thr[3])) | rst_tri_en)
    swap_sel_3_1 <= (swap_thr[3..1] & (~rst_tri_en).replicate(3))
    swap_sel <= cat(swap_sel_3_1, swap_sel_0_0)
    swap_done_next_cycle_0_0 <= ((((swap_outs & (~swap_data[6])) & (~swap_data[7])) & (~swap_tid_1_1)) & (~swap_tid_0_0))
    swap_done_next_cycle_1_1 <= ((((swap_outs & (~swap_data[6])) & (~swap_data[7])) & (~swap_tid_1_1)) & swap_tid_0_0)
    swap_done_next_cycle_2_2 <= ((((swap_outs & (~swap_data[6])) & (~swap_data[7])) & swap_tid_1_1) & (~swap_tid_0_0))
    swap_done_next_cycle_3_3 <= ((((swap_outs & (~swap_data[6])) & (~swap_data[7])) & swap_tid_1_1) & swap_tid_0_0)
    swap_done_next_cycle <= cat(
      swap_done_next_cycle_3_3, swap_done_next_cycle_2_2, swap_done_next_cycle_1_1,
      swap_done_next_cycle_0_0
    )
  end
end
