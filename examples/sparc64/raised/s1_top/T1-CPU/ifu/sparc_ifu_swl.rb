# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sparc_ifu_swl.v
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

# T1-CPU/ifu/sparc_ifu_swl.v:32 (fixed configuration)
class SparcIfuSwl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sparc_ifu_swl"
  end

  output :swl_sscan_thrstate, width: 11
  output :so
  output :dtu_reset
  output :swl_dec_mulbusy_e
  output :swl_dec_divbusy_e
  output :swl_dec_fpbusy_e
  output :swl_dec_fp_enable_d
  output :swl_dec_ibe_e
  output :dtu_fcl_ntr_s
  output :dtu_fcl_running_s
  output :dtu_fcl_rollback_g
  output :dtu_fcl_retract_d
  output :dtu_fcl_thr_active, width: 4
  output :dtu_fcl_nextthr_bf, width: 4
  output :swl_dcl_thr_d, width: 4
  output :swl_dcl_thr_w2, width: 4
  output :dtu_fdp_thrconf_e, width: 41
  input :rclk
  input :se
  input :si
  input :gdbginit_l
  input :arst_l
  input :grst_l
  input :ctu_sscan_tid, width: 4
  input :ifq_dtu_thrrdy, width: 4
  input :ifq_dtu_pred_rdy, width: 4
  input :ifu_tlu_inst_vld_w
  input :ifu_tlu_ttype_vld_m
  input :fcl_dtu_hprivmode_d
  input :fcl_dtu_hprivmode_w2
  input :tlu_ifu_flush_pipe_w
  input :fcl_swl_flush_w
  input :fcl_dtu_sync_intr_d
  input :fcl_dtu_nuke_thr_w
  input :fcl_dtu_rst_thr_w
  input :fcl_dtu_resum_thr_w
  input :fcl_dtu_thr_f, width: 4
  input :tlu_hpstate_ibe, width: 4
  input :lsu_ifu_ldsta_internal_e
  input :tlu_ifu_trappc_vld_w1
  input :dec_swl_ll_done_d
  input :dec_swl_br_done_d
  input :dec_swl_rdsr_sel_thr_d
  input :dec_swl_std_inst_d
  input :dec_swl_sta_inst_e
  input :wsr_fixed_inst_w
  input :dec_swl_ld_inst_d
  input :dec_swl_mul_inst_d
  input :dec_swl_div_inst_d
  input :dec_swl_fpop_d
  input :dec_swl_allfp_d
  input :dec_swl_frf_upper_d
  input :dec_swl_frf_lower_d
  input :dec_swl_wrtfprs_w
  input :dcl_swl_tcc_done_m
  input :exu_ifu_longop_done_g, width: 4
  input :exu_ifu_spill_e
  input :lsu_ifu_ldst_cmplt, width: 4
  input :lsu_ifu_dc_parity_error_w2
  input :lsu_ifu_stbcnt0, width: 4
  input :lsu_ifu_stbcnt1, width: 4
  input :lsu_ifu_stbcnt2, width: 4
  input :lsu_ifu_stbcnt3, width: 4
  input :lsu_ifu_quad_asi_e
  input :ffu_ifu_fpop_done_w2
  input :ffu_ifu_tid_w2, width: 2
  input :ffu_ifu_fst_ce_w
  input :tlu_ifu_trap_tid_w1, width: 2
  input :tlu_ifu_pstate_pef, width: 4
  input :lsu_ifu_ldst_miss_g
  input :fcl_swl_int_activate_i3, width: 4
  input :fcl_swl_flush_wake_w
  input :ifq_swl_stallreq
  input :fcl_dtu_stall_bf
  input :fcl_swl_swout_f
  input :fcl_swl_swcvld_s
  input :fdp_fcl_swc_s2
  input :fcl_ifq_icmiss_s1
  input :fcl_dtu_inst_vld_e
  input :fcl_dtu_intr_vld_e
  input :fcl_dtu_inst_vld_d
  input :erb_dtu_ifeterr_d1
  input :dtu_inst_anull_e
  input :const_cpuid, width: 4
  input :thr_config_in_m, width: 3
  input :dec_swl_wrt_tcr_w
  input :dec_swl_st_inst_d
  input :extra_longlat_compl, width: 4

  wire :count, width: 9
  wire :ibe_d
  wire :ibe_e
  wire :completion, width: 4
  wire :wm_imiss, width: 4
  wire :wm_other, width: 4
  wire :spec_ld_d, width: 4
  wire :issue_spec_ld, width: 4
  wire :ldmiss, width: 4
  wire :ldhit_thr, width: 4
  wire :spec_ld_g, width: 4
  wire :imiss, width: 4
  wire :trap, width: 4
  wire :ldmiss_non_crit, width: 4
  wire :ldmiss_crit, width: 4
  wire :trp_no_retr, width: 4
  wire :rt_st_thr_d, width: 4
  wire :rt_st_thr_e, width: 4
  wire :schedule, width: 4
  wire :int_activate, width: 4
  wire :start_thread, width: 4
  wire :thaw_thread, width: 4
  wire :resum_thread, width: 4
  wire :nuke_thread, width: 4
  wire :rst_thread, width: 4
  wire :rollback_g
  wire :rb_en_g
  wire :rollback_g_l
  wire :rollback_w2
  wire :sched_nt
  wire :fixedop_done, width: 4
  wire :wsr_done_w3, width: 4
  wire :wsr_inst_w2
  wire :wsr_inst_w3
  wire :wsr_fixed_qual_w
  wire :wsr_fixed_w2
  wire :llinst_done_e
  wire :ll_done_e, width: 4
  wire :branch_done_d, width: 4
  wire :std_tcc_done_m, width: 4
  wire :sta_done_e
  wire :killed_inst_done_e
  wire :killed_uniop_done_e, width: 4
  wire :uniop_d
  wire :uniop_e
  wire :thr_s1, width: 4
  wire :thr_s2, width: 4
  wire :thr_f, width: 4
  wire :thr_d, width: 4
  wire :thr_e, width: 4
  wire :thr_m, width: 4
  wire :thr_w, width: 4
  wire :st_thr_w2, width: 4
  wire :st_thr_w3, width: 4
  wire :flush_pipe_w_nxt
  wire :flush_all_w
  wire :flush_pipe_w2
  wire :flush_done_w
  wire :fp_flush_done_w2
  wire :fp_flush_done_w3
  wire :flush_done_w2
  wire :rbfor_fst_ce_w
  wire :flush_wake_w2, width: 4
  wire :fp_flush_wake_w3, width: 4
  wire :halt_thread, width: 4
  wire :wrt_spec_w
  wire :wrt_spec_w2
  wire :halt_w
  wire :halt_w2
  wire :en_spec_d
  wire :en_spec_m
  wire :en_spec_g
  wire :spec_next
  wire :ld_inst_e
  wire :ld_inst_next_e
  wire :ld_inst_qual_d
  wire :ld_inst_m
  wire :ld_inst_unq_w
  wire :ld_inst_w
  wire :ld_inst_w2
  wire :switch_out
  wire :sw_cond_s
  wire :swc_d
  wire :swc_next_d
  wire :swc_e
  wire :trp_noretr_d
  wire :all_stall, width: 4
  wire :rdy, width: 4
  wire :sprdy_or_urdy, width: 4
  wire :running_s2
  wire :atr_s
  wire :thr0_state, width: 5
  wire :thr1_state, width: 5
  wire :thr2_state, width: 5
  wire :thr3_state, width: 5
  wire :use_spec
  wire :wrt_tcr_w2, width: 4
  wire :enc_thr_d, width: 2
  wire :rd_thract_d
  wire :rd_thract_e
  wire :fmt_thrconf_e, width: 52
  wire :thrconf_out_e, width: 52
  wire :fmt_thrconf_adj, width: 52
  wire :hprivmode_e
  wire :rdsr_sel_thr_e
  wire :rd_tid_spec_e, width: 3
  wire :mul_busy_d, width: 4
  wire :mul_busy_e, width: 4
  wire :div_busy_d, width: 4
  wire :div_busy_e, width: 4
  wire :fp_busy_d, width: 4
  wire :fp_busy_e, width: 4
  wire :true_fpbusy_e
  wire :fpbusy_local_e
  wire :true_mulbusy_e
  wire :true_divbusy_e
  wire :fbusy_nxt_d
  wire :fbusy_crit_e
  wire :fbusy_d3
  wire :fbusy_d0
  wire :fbusy_d1
  wire :fbusy_d2
  wire :dbusy_d3
  wire :dbusy_d0
  wire :dbusy_d1
  wire :dbusy_d2
  wire :mbusy_d3
  wire :mbusy_d0
  wire :mbusy_d1
  wire :mbusy_d2
  wire :mul_wait, width: 4
  wire :mul_wait_nxt, width: 4
  wire :div_wait, width: 4
  wire :div_wait_nxt, width: 4
  wire :fp_wait, width: 4
  wire :fp_wait_nxt, width: 4
  wire :mul_wait_any
  wire :div_wait_any
  wire :fp_wait_any
  wire :mul_wake, width: 4
  wire :div_wake, width: 4
  wire :fp_wake, width: 4
  wire :exu_lop_done, width: 4
  wire :mul_done, width: 4
  wire :div_done, width: 4
  wire :fp_done, width: 4
  wire :retr_thr_wakeup, width: 4
  wire :trap_thrrdy, width: 4
  wire :trap_thr, width: 4
  wire :fp_thr, width: 4
  wire :fp_thrrdy, width: 4
  wire :same_thr_de
  wire :same_thr_dg
  wire :same_thr_fd
  wire :same_thr_fe
  wire :same_thr_fm
  wire :same_thr_fg
  wire :st_thisthr_e
  wire :st_inst_e
  wire :st_inst_qual_d
  wire :st_inst_qual_e
  wire :st_inst_m
  wire :st_inst_g
  wire :pipe_st_cnt_ge1
  wire :pipe_st_cnt_ge2
  wire :pipe_st_cnt_ge3
  wire :pipe_st_d
  wire :pipe_st_e
  wire :pipe_st_m
  wire :pipe_st_g
  wire :all_dst_ge1
  wire :all_dst_ge2
  wire :all_dst_ge3
  wire :all_dst_eq4
  wire :dst_cnt_ge1
  wire :dst_cnt_ge2
  wire :dst_cnt_ge3
  wire :stbcnt_s, width: 4
  wire :stbcnt_d, width: 4
  wire :stb_stall, width: 4
  wire :stb_blocked, width: 4
  wire :stb_blocked_d1, width: 4
  wire :st_in_pipe, width: 4
  wire :stb_retry, width: 4
  wire :wm_stbwait, width: 4
  wire :stb_wait_nxt, width: 4
  wire :switch_store_d
  wire :retract_store_e
  wire :retract_st_next_d
  wire :retract_store_d
  wire :retract_iferr_d
  wire :iferr_s
  wire :iferr_d
  wire :clear_wmo_e
  wire :sw_st_e
  wire :sw_st_m
  wire :sw_st_g
  wire :sw_st_w2
  wire :std_inst_e
  wire :std_done_e
  wire :std_done_m
  wire :fprs0, width: 3
  wire :fprs1, width: 3
  wire :fprs2, width: 3
  wire :fprs3, width: 3
  wire :fprs_d, width: 3
  wire :fprs_e, width: 3
  wire :fprs_wrt_data, width: 3
  wire :thr_config_in_w, width: 3
  wire :thr_config_in_w2, width: 3
  wire :fprs0_nxt, width: 3
  wire :fprs1_nxt, width: 3
  wire :fprs2_nxt, width: 3
  wire :fprs3_nxt, width: 3
  wire :new_fprs, width: 2
  wire :fprs_en_s, width: 4
  wire :fpen_vec_s, width: 4
  wire :wrt_fprs_w
  wire :wrt_fprs_w2
  wire :sel_wrt, width: 4
  wire :fprs_sel_set, width: 4
  wire :fprs_sel_wrt, width: 4
  wire :fprs_sel_old, width: 4
  wire :fpen_s
  wire :trap_tid_w2, width: 2
  wire :trappc_vld_w2
  wire :dtu_reset_l
  wire :sched_reset
  wire :clk
  wire :rstff_si
  wire :thrrdy_ctr_din, width: 9
  wire :thrrdy_ctr_si, width: 9
  wire :compl_completion, width: 4
  wire :compl_wm_imiss, width: 4
  wire :compl_wm_other, width: 4
  wire :thrd_reg_q, width: 4
  wire :thrd_reg_si, width: 4
  wire :thre_reg_si, width: 4
  wire :thrm_reg_si, width: 4
  wire :thrw_reg_si, width: 4
  wire :thrw2_reg_si, width: 4
  wire :thrw3_reg_si, width: 4
  wire :ibee_ff_si
  wire :lle_ff_si
  wire :wsrw2_ff_si
  wire :wsw3_ff_si
  wire :lde_ff_si
  wire :ldm_ff_si
  wire :ldw_ff_si
  wire :ldw2_ff_si
  wire :swcd_ff_si
  wire :swce_ff_si
  wire :uniop_ff_si
  wire :rbw2_ff_si
  wire :ld_trp_reg_si
  wire :trp_tid_reg_q, width: 2
  wire :trp_tid_reg_si, width: 2
  wire :flpw2_ff_si
  wire :flsh_ff_si
  wire :fpflsh_ff_si
  wire :fpflw_ff_si
  wire :thrfsm0_thr_state, width: 5
  wire :thrfsm0_completion
  wire :thrfsm0_schedule
  wire :thrfsm0_spec_ld
  wire :thrfsm0_ldhit
  wire :thrfsm0_stall
  wire :thrfsm0_int_activate
  wire :thrfsm0_start_thread
  wire :thrfsm0_thaw_thread
  wire :thrfsm0_nuke_thread
  wire :thrfsm0_rst_thread
  wire :thrfsm0_halt_thread
  wire :thrfsm1_thr_state, width: 5
  wire :thrfsm1_completion
  wire :thrfsm1_schedule
  wire :thrfsm1_spec_ld
  wire :thrfsm1_ldhit
  wire :thrfsm1_stall
  wire :thrfsm1_int_activate
  wire :thrfsm1_start_thread
  wire :thrfsm1_thaw_thread
  wire :thrfsm1_nuke_thread
  wire :thrfsm1_rst_thread
  wire :thrfsm1_halt_thread
  wire :thrfsm2_thr_state, width: 5
  wire :thrfsm2_completion
  wire :thrfsm2_schedule
  wire :thrfsm2_spec_ld
  wire :thrfsm2_ldhit
  wire :thrfsm2_stall
  wire :thrfsm2_int_activate
  wire :thrfsm2_start_thread
  wire :thrfsm2_thaw_thread
  wire :thrfsm2_nuke_thread
  wire :thrfsm2_rst_thread
  wire :thrfsm2_halt_thread
  wire :thrfsm3_thr_state, width: 5
  wire :thrfsm3_completion
  wire :thrfsm3_schedule
  wire :thrfsm3_spec_ld
  wire :thrfsm3_ldhit
  wire :thrfsm3_stall
  wire :thrfsm3_int_activate
  wire :thrfsm3_start_thread
  wire :thrfsm3_thaw_thread
  wire :thrfsm3_nuke_thread
  wire :thrfsm3_rst_thread
  wire :thrfsm3_halt_thread
  wire :thr_sched_grant_vec, width: 4
  wire :rdthr_ff_si
  wire :rdcf_reg_din, width: 3
  wire :rdcf_reg_si, width: 3
  wire :hpe_ff_si
  wire :rdthre_ff_si
  wire :sscan_mx_dout, width: 11
  wire :sscan_mx_in0, width: 11
  wire :sscan_mx_in1, width: 11
  wire :sscan_mx_in2, width: 11
  wire :sscan_mx_in3, width: 11
  wire :sscan_mx_sel0
  wire :sscan_mx_sel1
  wire :sscan_mx_sel2
  wire :sscan_mx_sel3
  wire :wrsw2_ff_si
  wire :hlt_ff_si
  wire :enspec_ff_si
  wire :enspecm_ff_din
  wire :enspecm_ff_si
  wire :enspecw_ff_si
  wire :mulb_ff_si, width: 4
  wire :divb_ff_si, width: 4
  wire :fpb_ff_si, width: 4
  wire :tfbe_ff_si
  wire :bd1_reg_din, width: 3
  wire :bd1_reg_q, width: 3
  wire :bd1_reg_si, width: 3
  wire :bd2_reg_din, width: 3
  wire :bd2_reg_q, width: 3
  wire :bd2_reg_si, width: 3
  wire :bd3_reg_din, width: 3
  wire :bd3_reg_q, width: 3
  wire :bd3_reg_si, width: 3
  wire :mw_ff_q, width: 4
  wire :mw_ff_si, width: 4
  wire :dw_ff_q, width: 4
  wire :dw_ff_si, width: 4
  wire :fw_ff_q, width: 4
  wire :fw_ff_si, width: 4
  wire :ste_ff_si
  wire :stm_ff_si
  wire :stg_ff_si
  wire :pste_ff_si
  wire :pstc_reg_din, width: 3
  wire :pstc_reg_q, width: 3
  wire :pstc_reg_si, width: 3
  wire :stbcnt_mux_sel0
  wire :stbcnt_mux_sel1
  wire :stbcnt_mux_sel2
  wire :stbcnt_mux_sel3
  wire :stbd_reg_si, width: 4
  wire :stbb_reg_si, width: 4
  wire :retr_se_si
  wire :stbw_reg_si, width: 4
  wire :stbrete_ff_si
  wire :stbretm_ff_si
  wire :stbretg_ff_si
  wire :stbretw2_ff_si
  wire :stde_ff_si
  wire :stdm_ff_si
  wire :wrtd_w_reg_q, width: 3
  wire :wrtd_w_reg_si, width: 3
  wire :wrtd_w2_reg_q, width: 3
  wire :wrtd_w2_reg_si, width: 3
  wire :fprs_mx0_in2, width: 3
  wire :fprs_mx0_sel0
  wire :fprs_mx0_sel1
  wire :fprs_mx0_sel2
  wire :fprs_mx1_in2, width: 3
  wire :fprs_mx1_sel0
  wire :fprs_mx1_sel1
  wire :fprs_mx1_sel2
  wire :fprs_mx2_in2, width: 3
  wire :fprs_mx2_sel0
  wire :fprs_mx2_sel1
  wire :fprs_mx2_sel2
  wire :fprs_mx3_in2, width: 3
  wire :fprs_mx3_sel0
  wire :fprs_mx3_sel1
  wire :fprs_mx3_sel2
  wire :t0_fprs_si, width: 3
  wire :t1_fprs_si, width: 3
  wire :t2_fprs_si, width: 3
  wire :t3_fprs_si, width: 3
  wire :fpend_ff_si
  wire :curr_fprs_mx_sel0
  wire :curr_fprs_mx_sel1
  wire :curr_fprs_mx_sel2
  wire :curr_fprs_mx_sel3
  wire :fprse_reg_si, width: 3
  wire :fpwr_ff_si
  wire :trap_thr_0_0
  wire :trap_thr_1_1
  wire :trap_thr_2_2
  wire :trap_thr_3_3
  wire :dtu_fcl_thr_active_0_0
  wire :dtu_fcl_thr_active_1_1
  wire :dtu_fcl_thr_active_2_2
  wire :dtu_fcl_thr_active_3_3
  wire :rdy_0_0
  wire :rdy_1_1
  wire :rdy_2_2
  wire :rdy_3_3
  wire :sprdy_or_urdy_0_0
  wire :sprdy_or_urdy_1_1
  wire :sprdy_or_urdy_2_2
  wire :sprdy_or_urdy_3_3
  wire :enc_thr_d_0_0
  wire :enc_thr_d_1_1
  wire :fmt_thrconf_adj_0_0
  wire :fmt_thrconf_adj_51_1, width: 51
  wire :fp_thr_0_0
  wire :fp_thr_1_1
  wire :fp_thr_2_2
  wire :fp_thr_3_3
  wire :new_fprs_0_0
  wire :new_fprs_1_1

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :dtu_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :thrrdy_ctr, DffrS, SIZE: 9
  port :thrrdy_ctr_din => [:thrrdy_ctr, :din]
  port :clk => [:thrrdy_ctr, :clk]
  port :dtu_reset => [:thrrdy_ctr, :rst]
  port [:thrrdy_ctr, :q] => :count
  port :se => [:thrrdy_ctr, :se]
  port :thrrdy_ctr_si => [:thrrdy_ctr, :si]

  instance :compl, SparcIfuThrcmpl
  port [:compl, :completion] => :compl_completion
  port [:compl, :wm_imiss] => :compl_wm_imiss
  port [:compl, :wm_other] => :compl_wm_other
  port :clk => [:compl, :clk]
  port :se => [:compl, :se]
  port :si => [:compl, :si]
  port :dtu_reset => [:compl, :reset]
  port :fcl_ifq_icmiss_s1 => [:compl, :fcl_ifq_icmiss_s1]
  port :erb_dtu_ifeterr_d1 => [:compl, :erb_dtu_ifeterr_d1]
  port :sw_cond_s => [:compl, :sw_cond_s]
  port :en_spec_g => [:compl, :en_spec_g]
  port :atr_s => [:compl, :atr_s]
  port :dtu_fcl_thr_active => [:compl, :dtu_fcl_thr_active]
  port :ifq_dtu_thrrdy => [:compl, :ifq_dtu_thrrdy]
  port :ifq_dtu_pred_rdy => [:compl, :ifq_dtu_pred_rdy]
  port :exu_lop_done => [:compl, :exu_lop_done]
  port :branch_done_d => [:compl, :branch_done_d]
  port :fixedop_done => [:compl, :fixedop_done]
  port :ldmiss => [:compl, :ldmiss]
  port :spec_ld_d => [:compl, :spec_ld_d]
  port :trap => [:compl, :trap]
  port :retr_thr_wakeup => [:compl, :retr_thr_wakeup]
  port :flush_wake_w2 => [:compl, :flush_wake_w2]
  port :ldhit_thr => [:compl, :ldhit_thr]
  port :spec_ld_g => [:compl, :spec_ld_g]
  port :clear_wmo_e => [:compl, :clear_wmo_e]
  port :wm_stbwait => [:compl, :wm_stbwait]
  port :stb_retry => [:compl, :stb_retry]
  port :rst_thread => [:compl, :rst_thread]
  port :trap_thrrdy => [:compl, :trap_thrrdy]
  port :thr_s2 => [:compl, :thr_s2]
  port :thr_e => [:compl, :thr_e]
  port :thr_s1 => [:compl, :thr_s1]
  port :fp_thrrdy => [:compl, :fp_thrrdy]
  port :lsu_ifu_ldst_cmplt => [:compl, :lsu_ifu_ldst_cmplt]
  port :sta_done_e => [:compl, :sta_done_e]
  port :killed_inst_done_e => [:compl, :killed_inst_done_e]

  instance :thrd_reg, DffS5, SIZE: 4
  port :thr_f => [:thrd_reg, :din]
  port :clk => [:thrd_reg, :clk]
  port [:thrd_reg, :q] => :thrd_reg_q
  port :se => [:thrd_reg, :se]
  port :thrd_reg_si => [:thrd_reg, :si]

  instance :thre_reg, DffS5, SIZE: 4
  port :thr_d => [:thre_reg, :din]
  port :clk => [:thre_reg, :clk]
  port [:thre_reg, :q] => :thr_e
  port :se => [:thre_reg, :se]
  port :thre_reg_si => [:thre_reg, :si]

  instance :thrm_reg, DffS5, SIZE: 4
  port :thr_e => [:thrm_reg, :din]
  port :clk => [:thrm_reg, :clk]
  port [:thrm_reg, :q] => :thr_m
  port :se => [:thrm_reg, :se]
  port :thrm_reg_si => [:thrm_reg, :si]

  instance :thrw_reg, DffS5, SIZE: 4
  port :thr_m => [:thrw_reg, :din]
  port :clk => [:thrw_reg, :clk]
  port [:thrw_reg, :q] => :thr_w
  port :se => [:thrw_reg, :se]
  port :thrw_reg_si => [:thrw_reg, :si]

  instance :thrw2_reg, DffS5, SIZE: 4
  port :thr_w => [:thrw2_reg, :din]
  port :clk => [:thrw2_reg, :clk]
  port [:thrw2_reg, :q] => :st_thr_w2
  port :se => [:thrw2_reg, :se]
  port :thrw2_reg_si => [:thrw2_reg, :si]

  instance :thrw3_reg, DffS5, SIZE: 4
  port :st_thr_w2 => [:thrw3_reg, :din]
  port :clk => [:thrw3_reg, :clk]
  port [:thrw3_reg, :q] => :st_thr_w3
  port :se => [:thrw3_reg, :se]
  port :thrw3_reg_si => [:thrw3_reg, :si]

  instance :ibee_ff, DffS, SIZE: 1
  port :ibe_d => [:ibee_ff, :din]
  port :clk => [:ibee_ff, :clk]
  port [:ibee_ff, :q] => :ibe_e
  port :se => [:ibee_ff, :se]
  port :ibee_ff_si => [:ibee_ff, :si]

  instance :lle_ff, DffS, SIZE: 1
  port :dec_swl_ll_done_d => [:lle_ff, :din]
  port :clk => [:lle_ff, :clk]
  port [:lle_ff, :q] => :llinst_done_e
  port :se => [:lle_ff, :se]
  port :lle_ff_si => [:lle_ff, :si]

  instance :wsrw2_ff, DffS, SIZE: 1
  port :wsr_fixed_qual_w => [:wsrw2_ff, :din]
  port :clk => [:wsrw2_ff, :clk]
  port [:wsrw2_ff, :q] => :wsr_fixed_w2
  port :se => [:wsrw2_ff, :se]
  port :wsrw2_ff_si => [:wsrw2_ff, :si]

  instance :wsw3_ff, DffS, SIZE: 1
  port :wsr_inst_w2 => [:wsw3_ff, :din]
  port :clk => [:wsw3_ff, :clk]
  port [:wsw3_ff, :q] => :wsr_inst_w3
  port :se => [:wsw3_ff, :se]
  port :wsw3_ff_si => [:wsw3_ff, :si]

  instance :lde_ff, DffS, SIZE: 1
  port :ld_inst_qual_d => [:lde_ff, :din]
  port :clk => [:lde_ff, :clk]
  port [:lde_ff, :q] => :ld_inst_e
  port :se => [:lde_ff, :se]
  port :lde_ff_si => [:lde_ff, :si]

  instance :ldm_ff, DffS, SIZE: 1
  port :ld_inst_next_e => [:ldm_ff, :din]
  port :clk => [:ldm_ff, :clk]
  port [:ldm_ff, :q] => :ld_inst_m
  port :se => [:ldm_ff, :se]
  port :ldm_ff_si => [:ldm_ff, :si]

  instance :ldw_ff, DffS, SIZE: 1
  port :ld_inst_m => [:ldw_ff, :din]
  port :clk => [:ldw_ff, :clk]
  port [:ldw_ff, :q] => :ld_inst_unq_w
  port :se => [:ldw_ff, :se]
  port :ldw_ff_si => [:ldw_ff, :si]

  instance :ldw2_ff, DffS, SIZE: 1
  port :ld_inst_w => [:ldw2_ff, :din]
  port :clk => [:ldw2_ff, :clk]
  port [:ldw2_ff, :q] => :ld_inst_w2
  port :se => [:ldw2_ff, :se]
  port :ldw2_ff_si => [:ldw2_ff, :si]

  instance :swcd_ff, DffS, SIZE: 1
  port :sw_cond_s => [:swcd_ff, :din]
  port :clk => [:swcd_ff, :clk]
  port [:swcd_ff, :q] => :swc_d
  port :se => [:swcd_ff, :se]
  port :swcd_ff_si => [:swcd_ff, :si]

  instance :swce_ff, DffS, SIZE: 1
  port :swc_next_d => [:swce_ff, :din]
  port :clk => [:swce_ff, :clk]
  port [:swce_ff, :q] => :swc_e
  port :se => [:swce_ff, :se]
  port :swce_ff_si => [:swce_ff, :si]

  instance :uniop_ff, DffS, SIZE: 1
  port :uniop_d => [:uniop_ff, :din]
  port :clk => [:uniop_ff, :clk]
  port [:uniop_ff, :q] => :uniop_e
  port :se => [:uniop_ff, :se]
  port :uniop_ff_si => [:uniop_ff, :si]

  instance :rbw2_ff, DffS, SIZE: 1
  port :rollback_g => [:rbw2_ff, :din]
  port :clk => [:rbw2_ff, :clk]
  port [:rbw2_ff, :q] => :rollback_w2
  port :se => [:rbw2_ff, :se]
  port :rbw2_ff_si => [:rbw2_ff, :si]

  instance :ld_trp_reg, DffS, SIZE: 1
  port :tlu_ifu_trappc_vld_w1 => [:ld_trp_reg, :din]
  port :clk => [:ld_trp_reg, :clk]
  port [:ld_trp_reg, :q] => :trappc_vld_w2
  port :se => [:ld_trp_reg, :se]
  port :ld_trp_reg_si => [:ld_trp_reg, :si]

  instance :trp_tid_reg, DffS4, SIZE: 2
  port :tlu_ifu_trap_tid_w1 => [:trp_tid_reg, :din]
  port :clk => [:trp_tid_reg, :clk]
  port [:trp_tid_reg, :q] => :trp_tid_reg_q
  port :se => [:trp_tid_reg, :se]
  port :trp_tid_reg_si => [:trp_tid_reg, :si]

  instance :flpw2_ff, DffS, SIZE: 1
  port :flush_pipe_w_nxt => [:flpw2_ff, :din]
  port :clk => [:flpw2_ff, :clk]
  port [:flpw2_ff, :q] => :flush_pipe_w2
  port :se => [:flpw2_ff, :se]
  port :flpw2_ff_si => [:flpw2_ff, :si]

  instance :flsh_ff, DffS, SIZE: 1
  port :flush_done_w => [:flsh_ff, :din]
  port :clk => [:flsh_ff, :clk]
  port [:flsh_ff, :q] => :flush_done_w2
  port :se => [:flsh_ff, :se]
  port :flsh_ff_si => [:flsh_ff, :si]

  instance :fpflsh_ff, DffS, SIZE: 1
  port :rbfor_fst_ce_w => [:fpflsh_ff, :din]
  port :clk => [:fpflsh_ff, :clk]
  port [:fpflsh_ff, :q] => :fp_flush_done_w2
  port :se => [:fpflsh_ff, :se]
  port :fpflsh_ff_si => [:fpflsh_ff, :si]

  instance :fpflw_ff, DffS, SIZE: 1
  port :fp_flush_done_w2 => [:fpflw_ff, :din]
  port :clk => [:fpflw_ff, :clk]
  port [:fpflw_ff, :q] => :fp_flush_done_w3
  port :se => [:fpflw_ff, :se]
  port :fpflw_ff_si => [:fpflw_ff, :si]

  instance :thrfsm0, SparcIfuThrfsm
  port [:thrfsm0, :thr_state] => :thrfsm0_thr_state
  port :thrfsm0_completion => [:thrfsm0, :completion]
  port :thrfsm0_schedule => [:thrfsm0, :schedule]
  port :thrfsm0_spec_ld => [:thrfsm0, :spec_ld]
  port :thrfsm0_ldhit => [:thrfsm0, :ldhit]
  port :thrfsm0_stall => [:thrfsm0, :stall]
  port :thrfsm0_int_activate => [:thrfsm0, :int_activate]
  port :thrfsm0_start_thread => [:thrfsm0, :start_thread]
  port :thrfsm0_thaw_thread => [:thrfsm0, :thaw_thread]
  port :thrfsm0_nuke_thread => [:thrfsm0, :nuke_thread]
  port :thrfsm0_rst_thread => [:thrfsm0, :rst_thread]
  port :switch_out => [:thrfsm0, :switch_out]
  port :thrfsm0_halt_thread => [:thrfsm0, :halt_thread]
  port :sw_cond_s => [:thrfsm0, :sw_cond]
  port :clk => [:thrfsm0, :clk]
  port :se => [:thrfsm0, :se]
  port :si => [:thrfsm0, :si]
  port :dtu_reset => [:thrfsm0, :reset]

  instance :thrfsm1, SparcIfuThrfsm
  port [:thrfsm1, :thr_state] => :thrfsm1_thr_state
  port :thrfsm1_completion => [:thrfsm1, :completion]
  port :thrfsm1_schedule => [:thrfsm1, :schedule]
  port :thrfsm1_spec_ld => [:thrfsm1, :spec_ld]
  port :thrfsm1_ldhit => [:thrfsm1, :ldhit]
  port :thrfsm1_stall => [:thrfsm1, :stall]
  port :thrfsm1_int_activate => [:thrfsm1, :int_activate]
  port :thrfsm1_start_thread => [:thrfsm1, :start_thread]
  port :thrfsm1_thaw_thread => [:thrfsm1, :thaw_thread]
  port :thrfsm1_nuke_thread => [:thrfsm1, :nuke_thread]
  port :thrfsm1_rst_thread => [:thrfsm1, :rst_thread]
  port :switch_out => [:thrfsm1, :switch_out]
  port :thrfsm1_halt_thread => [:thrfsm1, :halt_thread]
  port :sw_cond_s => [:thrfsm1, :sw_cond]
  port :clk => [:thrfsm1, :clk]
  port :se => [:thrfsm1, :se]
  port :si => [:thrfsm1, :si]
  port :dtu_reset => [:thrfsm1, :reset]

  instance :thrfsm2, SparcIfuThrfsm
  port [:thrfsm2, :thr_state] => :thrfsm2_thr_state
  port :thrfsm2_completion => [:thrfsm2, :completion]
  port :thrfsm2_schedule => [:thrfsm2, :schedule]
  port :thrfsm2_spec_ld => [:thrfsm2, :spec_ld]
  port :thrfsm2_ldhit => [:thrfsm2, :ldhit]
  port :thrfsm2_stall => [:thrfsm2, :stall]
  port :thrfsm2_int_activate => [:thrfsm2, :int_activate]
  port :thrfsm2_start_thread => [:thrfsm2, :start_thread]
  port :thrfsm2_thaw_thread => [:thrfsm2, :thaw_thread]
  port :thrfsm2_nuke_thread => [:thrfsm2, :nuke_thread]
  port :thrfsm2_rst_thread => [:thrfsm2, :rst_thread]
  port :switch_out => [:thrfsm2, :switch_out]
  port :thrfsm2_halt_thread => [:thrfsm2, :halt_thread]
  port :sw_cond_s => [:thrfsm2, :sw_cond]
  port :clk => [:thrfsm2, :clk]
  port :se => [:thrfsm2, :se]
  port :si => [:thrfsm2, :si]
  port :dtu_reset => [:thrfsm2, :reset]

  instance :thrfsm3, SparcIfuThrfsm
  port [:thrfsm3, :thr_state] => :thrfsm3_thr_state
  port :thrfsm3_completion => [:thrfsm3, :completion]
  port :thrfsm3_schedule => [:thrfsm3, :schedule]
  port :thrfsm3_spec_ld => [:thrfsm3, :spec_ld]
  port :thrfsm3_ldhit => [:thrfsm3, :ldhit]
  port :thrfsm3_stall => [:thrfsm3, :stall]
  port :thrfsm3_int_activate => [:thrfsm3, :int_activate]
  port :thrfsm3_start_thread => [:thrfsm3, :start_thread]
  port :thrfsm3_thaw_thread => [:thrfsm3, :thaw_thread]
  port :thrfsm3_nuke_thread => [:thrfsm3, :nuke_thread]
  port :thrfsm3_rst_thread => [:thrfsm3, :rst_thread]
  port :switch_out => [:thrfsm3, :switch_out]
  port :thrfsm3_halt_thread => [:thrfsm3, :halt_thread]
  port :sw_cond_s => [:thrfsm3, :sw_cond]
  port :clk => [:thrfsm3, :clk]
  port :se => [:thrfsm3, :se]
  port :si => [:thrfsm3, :si]
  port :dtu_reset => [:thrfsm3, :reset]

  instance :thr_sched, SparcIfuLru4
  port [:thr_sched, :grant_vec] => :thr_sched_grant_vec
  port [:thr_sched, :so] => :so
  port :clk => [:thr_sched, :clk]
  port :sched_reset => [:thr_sched, :reset]
  port :se => [:thr_sched, :se]
  port :si => [:thr_sched, :si]
  port :thr_e => [:thr_sched, :recent_vec]
  port :fcl_dtu_inst_vld_e => [:thr_sched, :load_recent]
  port :rdy => [:thr_sched, :req_vec]
  port :sprdy_or_urdy => [:thr_sched, :spec_vec]
  port :use_spec => [:thr_sched, :use_spec]

  instance :rdthr_ff, DffS, SIZE: 1
  port :rd_thract_d => [:rdthr_ff, :din]
  port :clk => [:rdthr_ff, :clk]
  port [:rdthr_ff, :q] => :rd_thract_e
  port :se => [:rdthr_ff, :se]
  port :rdthr_ff_si => [:rdthr_ff, :si]

  instance :rdcf_reg, DffS3, SIZE: 3
  port :rdcf_reg_din => [:rdcf_reg, :din]
  port :clk => [:rdcf_reg, :clk]
  port [:rdcf_reg, :q] => :rd_tid_spec_e
  port :se => [:rdcf_reg, :se]
  port :rdcf_reg_si => [:rdcf_reg, :si]

  instance :hpe_ff, DffS, SIZE: 1
  port :fcl_dtu_hprivmode_d => [:hpe_ff, :din]
  port :clk => [:hpe_ff, :clk]
  port [:hpe_ff, :q] => :hprivmode_e
  port :se => [:hpe_ff, :se]
  port :hpe_ff_si => [:hpe_ff, :si]

  instance :rdthre_ff, DffS, SIZE: 1
  port :dec_swl_rdsr_sel_thr_d => [:rdthre_ff, :din]
  port :clk => [:rdthre_ff, :clk]
  port [:rdthre_ff, :q] => :rdsr_sel_thr_e
  port :se => [:rdthre_ff, :se]
  port :rdthre_ff_si => [:rdthre_ff, :si]

  instance :sscan_mx, Mux4ds6, SIZE: 11
  port [:sscan_mx, :dout] => :sscan_mx_dout
  port :sscan_mx_in0 => [:sscan_mx, :in0]
  port :sscan_mx_in1 => [:sscan_mx, :in1]
  port :sscan_mx_in2 => [:sscan_mx, :in2]
  port :sscan_mx_in3 => [:sscan_mx, :in3]
  port :sscan_mx_sel0 => [:sscan_mx, :sel0]
  port :sscan_mx_sel1 => [:sscan_mx, :sel1]
  port :sscan_mx_sel2 => [:sscan_mx, :sel2]
  port :sscan_mx_sel3 => [:sscan_mx, :sel3]

  instance :wrsw2_ff, DffS, SIZE: 1
  port :wrt_spec_w => [:wrsw2_ff, :din]
  port :clk => [:wrsw2_ff, :clk]
  port [:wrsw2_ff, :q] => :wrt_spec_w2
  port :se => [:wrsw2_ff, :se]
  port :wrsw2_ff_si => [:wrsw2_ff, :si]

  instance :hlt_ff, DffS, SIZE: 1
  port :halt_w => [:hlt_ff, :din]
  port :clk => [:hlt_ff, :clk]
  port [:hlt_ff, :q] => :halt_w2
  port :se => [:hlt_ff, :se]
  port :hlt_ff_si => [:hlt_ff, :si]

  instance :enspec_ff, DffrS7, SIZE: 1
  port :spec_next => [:enspec_ff, :din]
  port :clk => [:enspec_ff, :clk]
  port :dtu_reset => [:enspec_ff, :rst]
  port [:enspec_ff, :q] => :en_spec_d
  port :se => [:enspec_ff, :se]
  port :enspec_ff_si => [:enspec_ff, :si]

  instance :enspecm_ff, DffS, SIZE: 1
  port :enspecm_ff_din => [:enspecm_ff, :din]
  port :clk => [:enspecm_ff, :clk]
  port [:enspecm_ff, :q] => :en_spec_m
  port :se => [:enspecm_ff, :se]
  port :enspecm_ff_si => [:enspecm_ff, :si]

  instance :enspecw_ff, DffS, SIZE: 1
  port :en_spec_m => [:enspecw_ff, :din]
  port :clk => [:enspecw_ff, :clk]
  port [:enspecw_ff, :q] => :en_spec_g
  port :se => [:enspecw_ff, :se]
  port :enspecw_ff_si => [:enspecw_ff, :si]

  instance :mulb_ff, DffrS8, SIZE: 4
  port :mul_busy_d => [:mulb_ff, :din]
  port :clk => [:mulb_ff, :clk]
  port :dtu_reset => [:mulb_ff, :rst]
  port [:mulb_ff, :q] => :mul_busy_e
  port :se => [:mulb_ff, :se]
  port :mulb_ff_si => [:mulb_ff, :si]

  instance :divb_ff, DffrS8, SIZE: 4
  port :div_busy_d => [:divb_ff, :din]
  port :clk => [:divb_ff, :clk]
  port :dtu_reset => [:divb_ff, :rst]
  port [:divb_ff, :q] => :div_busy_e
  port :se => [:divb_ff, :se]
  port :divb_ff_si => [:divb_ff, :si]

  instance :fpb_ff, DffrS8, SIZE: 4
  port :fp_busy_d => [:fpb_ff, :din]
  port :clk => [:fpb_ff, :clk]
  port :dtu_reset => [:fpb_ff, :rst]
  port [:fpb_ff, :q] => :fp_busy_e
  port :se => [:fpb_ff, :se]
  port :fpb_ff_si => [:fpb_ff, :si]

  instance :tfbe_ff, DffrS7, SIZE: 1
  port :fbusy_nxt_d => [:tfbe_ff, :din]
  port :clk => [:tfbe_ff, :clk]
  port :dtu_reset => [:tfbe_ff, :rst]
  port [:tfbe_ff, :q] => :fbusy_crit_e
  port :se => [:tfbe_ff, :se]
  port :tfbe_ff_si => [:tfbe_ff, :si]

  instance :bd1_reg, DffS3, SIZE: 3
  port :bd1_reg_din => [:bd1_reg, :din]
  port :clk => [:bd1_reg, :clk]
  port [:bd1_reg, :q] => :bd1_reg_q
  port :se => [:bd1_reg, :se]
  port :bd1_reg_si => [:bd1_reg, :si]

  instance :bd2_reg, DffS3, SIZE: 3
  port :bd2_reg_din => [:bd2_reg, :din]
  port :clk => [:bd2_reg, :clk]
  port [:bd2_reg, :q] => :bd2_reg_q
  port :se => [:bd2_reg, :se]
  port :bd2_reg_si => [:bd2_reg, :si]

  instance :bd3_reg, DffS3, SIZE: 3
  port :bd3_reg_din => [:bd3_reg, :din]
  port :clk => [:bd3_reg, :clk]
  port [:bd3_reg, :q] => :bd3_reg_q
  port :se => [:bd3_reg, :se]
  port :bd3_reg_si => [:bd3_reg, :si]

  instance :mw_ff, DffrS8, SIZE: 4
  port :mul_wait_nxt => [:mw_ff, :din]
  port :clk => [:mw_ff, :clk]
  port :dtu_reset => [:mw_ff, :rst]
  port [:mw_ff, :q] => :mw_ff_q
  port :se => [:mw_ff, :se]
  port :mw_ff_si => [:mw_ff, :si]

  instance :dw_ff, DffrS8, SIZE: 4
  port :div_wait_nxt => [:dw_ff, :din]
  port :clk => [:dw_ff, :clk]
  port :dtu_reset => [:dw_ff, :rst]
  port [:dw_ff, :q] => :dw_ff_q
  port :se => [:dw_ff, :se]
  port :dw_ff_si => [:dw_ff, :si]

  instance :fw_ff, DffrS8, SIZE: 4
  port :fp_wait_nxt => [:fw_ff, :din]
  port :clk => [:fw_ff, :clk]
  port :dtu_reset => [:fw_ff, :rst]
  port [:fw_ff, :q] => :fw_ff_q
  port :se => [:fw_ff, :se]
  port :fw_ff_si => [:fw_ff, :si]

  instance :ste_ff, DffS, SIZE: 1
  port :st_inst_qual_d => [:ste_ff, :din]
  port :clk => [:ste_ff, :clk]
  port [:ste_ff, :q] => :st_inst_e
  port :se => [:ste_ff, :se]
  port :ste_ff_si => [:ste_ff, :si]

  instance :stm_ff, DffS, SIZE: 1
  port :st_inst_qual_e => [:stm_ff, :din]
  port :clk => [:stm_ff, :clk]
  port [:stm_ff, :q] => :st_inst_m
  port :se => [:stm_ff, :se]
  port :stm_ff_si => [:stm_ff, :si]

  instance :stg_ff, DffS, SIZE: 1
  port :st_inst_m => [:stg_ff, :din]
  port :clk => [:stg_ff, :clk]
  port [:stg_ff, :q] => :st_inst_g
  port :se => [:stg_ff, :se]
  port :stg_ff_si => [:stg_ff, :si]

  instance :pste_ff, DffS, SIZE: 1
  port :pipe_st_d => [:pste_ff, :din]
  port :clk => [:pste_ff, :clk]
  port [:pste_ff, :q] => :st_thisthr_e
  port :se => [:pste_ff, :se]
  port :pste_ff_si => [:pste_ff, :si]

  instance :pstc_reg, DffS3, SIZE: 3
  port :pstc_reg_din => [:pstc_reg, :din]
  port :clk => [:pstc_reg, :clk]
  port [:pstc_reg, :q] => :pstc_reg_q
  port :se => [:pstc_reg, :se]
  port :pstc_reg_si => [:pstc_reg, :si]

  instance :stbcnt_mux, Mux4ds9, SIZE: 4
  port [:stbcnt_mux, :dout] => :stbcnt_s
  port :lsu_ifu_stbcnt0 => [:stbcnt_mux, :in0]
  port :lsu_ifu_stbcnt1 => [:stbcnt_mux, :in1]
  port :lsu_ifu_stbcnt2 => [:stbcnt_mux, :in2]
  port :lsu_ifu_stbcnt3 => [:stbcnt_mux, :in3]
  port :stbcnt_mux_sel0 => [:stbcnt_mux, :sel0]
  port :stbcnt_mux_sel1 => [:stbcnt_mux, :sel1]
  port :stbcnt_mux_sel2 => [:stbcnt_mux, :sel2]
  port :stbcnt_mux_sel3 => [:stbcnt_mux, :sel3]

  instance :stbd_reg, DffS5, SIZE: 4
  port :stbcnt_s => [:stbd_reg, :din]
  port :clk => [:stbd_reg, :clk]
  port [:stbd_reg, :q] => :stbcnt_d
  port :se => [:stbd_reg, :se]
  port :stbd_reg_si => [:stbd_reg, :si]

  instance :stbb_reg, DffS5, SIZE: 4
  port :stb_blocked => [:stbb_reg, :din]
  port :clk => [:stbb_reg, :clk]
  port [:stbb_reg, :q] => :stb_blocked_d1
  port :se => [:stbb_reg, :se]
  port :stbb_reg_si => [:stbb_reg, :si]

  instance :retr_se, DffS, SIZE: 1
  port :retract_st_next_d => [:retr_se, :din]
  port :clk => [:retr_se, :clk]
  port [:retr_se, :q] => :retract_store_e
  port :se => [:retr_se, :se]
  port :retr_se_si => [:retr_se, :si]

  instance :stbw_reg, DffrS8, SIZE: 4
  port :stb_wait_nxt => [:stbw_reg, :din]
  port :clk => [:stbw_reg, :clk]
  port :dtu_reset => [:stbw_reg, :rst]
  port [:stbw_reg, :q] => :wm_stbwait
  port :se => [:stbw_reg, :se]
  port :stbw_reg_si => [:stbw_reg, :si]

  instance :stbrete_ff, DffS, SIZE: 1
  port :switch_store_d => [:stbrete_ff, :din]
  port :clk => [:stbrete_ff, :clk]
  port [:stbrete_ff, :q] => :sw_st_e
  port :se => [:stbrete_ff, :se]
  port :stbrete_ff_si => [:stbrete_ff, :si]

  instance :stbretm_ff, DffS, SIZE: 1
  port :sw_st_e => [:stbretm_ff, :din]
  port :clk => [:stbretm_ff, :clk]
  port [:stbretm_ff, :q] => :sw_st_m
  port :se => [:stbretm_ff, :se]
  port :stbretm_ff_si => [:stbretm_ff, :si]

  instance :stbretg_ff, DffS, SIZE: 1
  port :sw_st_m => [:stbretg_ff, :din]
  port :clk => [:stbretg_ff, :clk]
  port [:stbretg_ff, :q] => :sw_st_g
  port :se => [:stbretg_ff, :se]
  port :stbretg_ff_si => [:stbretg_ff, :si]

  instance :stbretw2_ff, DffS, SIZE: 1
  port :sw_st_g => [:stbretw2_ff, :din]
  port :clk => [:stbretw2_ff, :clk]
  port [:stbretw2_ff, :q] => :sw_st_w2
  port :se => [:stbretw2_ff, :se]
  port :stbretw2_ff_si => [:stbretw2_ff, :si]

  instance :stde_ff, DffS, SIZE: 1
  port :dec_swl_std_inst_d => [:stde_ff, :din]
  port :clk => [:stde_ff, :clk]
  port [:stde_ff, :q] => :std_inst_e
  port :se => [:stde_ff, :se]
  port :stde_ff_si => [:stde_ff, :si]

  instance :stdm_ff, DffS, SIZE: 1
  port :std_done_e => [:stdm_ff, :din]
  port :clk => [:stdm_ff, :clk]
  port [:stdm_ff, :q] => :std_done_m
  port :se => [:stdm_ff, :se]
  port :stdm_ff_si => [:stdm_ff, :si]

  instance :wrtd_w_reg, DffS3, SIZE: 3
  port :thr_config_in_m => [:wrtd_w_reg, :din]
  port :clk => [:wrtd_w_reg, :clk]
  port [:wrtd_w_reg, :q] => :wrtd_w_reg_q
  port :se => [:wrtd_w_reg, :se]
  port :wrtd_w_reg_si => [:wrtd_w_reg, :si]

  instance :wrtd_w2_reg, DffS3, SIZE: 3
  port :thr_config_in_w => [:wrtd_w2_reg, :din]
  port :clk => [:wrtd_w2_reg, :clk]
  port [:wrtd_w2_reg, :q] => :wrtd_w2_reg_q
  port :se => [:wrtd_w2_reg, :se]
  port :wrtd_w2_reg_si => [:wrtd_w2_reg, :si]

  instance :fprs_mx0, Mux3ds, SIZE: 3
  port [:fprs_mx0, :dout] => :fprs0_nxt
  port :fprs_wrt_data => [:fprs_mx0, :in0]
  port :fprs0 => [:fprs_mx0, :in1]
  port :fprs_mx0_in2 => [:fprs_mx0, :in2]
  port :fprs_mx0_sel0 => [:fprs_mx0, :sel0]
  port :fprs_mx0_sel1 => [:fprs_mx0, :sel1]
  port :fprs_mx0_sel2 => [:fprs_mx0, :sel2]

  instance :fprs_mx1, Mux3ds, SIZE: 3
  port [:fprs_mx1, :dout] => :fprs1_nxt
  port :fprs_wrt_data => [:fprs_mx1, :in0]
  port :fprs1 => [:fprs_mx1, :in1]
  port :fprs_mx1_in2 => [:fprs_mx1, :in2]
  port :fprs_mx1_sel0 => [:fprs_mx1, :sel0]
  port :fprs_mx1_sel1 => [:fprs_mx1, :sel1]
  port :fprs_mx1_sel2 => [:fprs_mx1, :sel2]

  instance :fprs_mx2, Mux3ds, SIZE: 3
  port [:fprs_mx2, :dout] => :fprs2_nxt
  port :fprs_wrt_data => [:fprs_mx2, :in0]
  port :fprs2 => [:fprs_mx2, :in1]
  port :fprs_mx2_in2 => [:fprs_mx2, :in2]
  port :fprs_mx2_sel0 => [:fprs_mx2, :sel0]
  port :fprs_mx2_sel1 => [:fprs_mx2, :sel1]
  port :fprs_mx2_sel2 => [:fprs_mx2, :sel2]

  instance :fprs_mx3, Mux3ds, SIZE: 3
  port [:fprs_mx3, :dout] => :fprs3_nxt
  port :fprs_wrt_data => [:fprs_mx3, :in0]
  port :fprs3 => [:fprs_mx3, :in1]
  port :fprs_mx3_in2 => [:fprs_mx3, :in2]
  port :fprs_mx3_sel0 => [:fprs_mx3, :sel0]
  port :fprs_mx3_sel1 => [:fprs_mx3, :sel1]
  port :fprs_mx3_sel2 => [:fprs_mx3, :sel2]

  instance :t0_fprs, DffS3, SIZE: 3
  port :fprs0_nxt => [:t0_fprs, :din]
  port :clk => [:t0_fprs, :clk]
  port [:t0_fprs, :q] => :fprs0
  port :se => [:t0_fprs, :se]
  port :t0_fprs_si => [:t0_fprs, :si]

  instance :t1_fprs, DffS3, SIZE: 3
  port :fprs1_nxt => [:t1_fprs, :din]
  port :clk => [:t1_fprs, :clk]
  port [:t1_fprs, :q] => :fprs1
  port :se => [:t1_fprs, :se]
  port :t1_fprs_si => [:t1_fprs, :si]

  instance :t2_fprs, DffS3, SIZE: 3
  port :fprs2_nxt => [:t2_fprs, :din]
  port :clk => [:t2_fprs, :clk]
  port [:t2_fprs, :q] => :fprs2
  port :se => [:t2_fprs, :se]
  port :t2_fprs_si => [:t2_fprs, :si]

  instance :t3_fprs, DffS3, SIZE: 3
  port :fprs3_nxt => [:t3_fprs, :din]
  port :clk => [:t3_fprs, :clk]
  port [:t3_fprs, :q] => :fprs3
  port :se => [:t3_fprs, :se]
  port :t3_fprs_si => [:t3_fprs, :si]

  instance :fpend_ff, DffS, SIZE: 1
  port :fpen_s => [:fpend_ff, :din]
  port :clk => [:fpend_ff, :clk]
  port [:fpend_ff, :q] => :swl_dec_fp_enable_d
  port :se => [:fpend_ff, :se]
  port :fpend_ff_si => [:fpend_ff, :si]

  instance :curr_fprs_mx, Mux4ds, SIZE: 3
  port [:curr_fprs_mx, :dout] => :fprs_d
  port :fprs0 => [:curr_fprs_mx, :in0]
  port :fprs1 => [:curr_fprs_mx, :in1]
  port :fprs2 => [:curr_fprs_mx, :in2]
  port :fprs3 => [:curr_fprs_mx, :in3]
  port :curr_fprs_mx_sel0 => [:curr_fprs_mx, :sel0]
  port :curr_fprs_mx_sel1 => [:curr_fprs_mx, :sel1]
  port :curr_fprs_mx_sel2 => [:curr_fprs_mx, :sel2]
  port :curr_fprs_mx_sel3 => [:curr_fprs_mx, :sel3]

  instance :fprse_reg, DffS3, SIZE: 3
  port :fprs_d => [:fprse_reg, :din]
  port :clk => [:fprse_reg, :clk]
  port [:fprse_reg, :q] => :fprs_e
  port :se => [:fprse_reg, :se]
  port :fprse_reg_si => [:fprse_reg, :si]

  instance :fpwr_ff, DffS, SIZE: 1
  port :wrt_fprs_w => [:fpwr_ff, :din]
  port :clk => [:fpwr_ff, :clk]
  port [:fpwr_ff, :q] => :wrt_fprs_w2
  port :se => [:fpwr_ff, :se]
  port :fpwr_ff_si => [:fpwr_ff, :si]

  instance :s0, Sink10, SIZE: 52
  port :thrconf_out_e => [:s0, :_in]

  behavior do
    clk <= rclk
    dtu_reset <= (~dtu_reset_l)
    thr_f <= fcl_dtu_thr_f
    swl_dcl_thr_d <= thr_d
    swl_dcl_thr_w2 <= st_thr_w2
    _ibe_d_1 = (((thr_d[0] & tlu_hpstate_ibe[0]) | (thr_d[1] & tlu_hpstate_ibe[1])) | (thr_d[2] & tlu_hpstate_ibe[2]))
    ibe_d <= (_ibe_d_1 | (thr_d[3] & tlu_hpstate_ibe[3]))
    swl_dec_ibe_e <= ibe_e
    ll_done_e <= (thr_e & ((llinst_done_e & fcl_dtu_inst_vld_e) & (~exu_ifu_spill_e)).replicate(4))
    std_tcc_done_m <= (thr_m & (dcl_swl_tcc_done_m | std_done_m).replicate(4))
    wsr_fixed_qual_w <= ((wsr_fixed_inst_w & ifu_tlu_inst_vld_w) & (~fcl_swl_flush_w))
    wsr_inst_w2 <= (wsr_fixed_w2 & (~flush_pipe_w2))
    wsr_done_w3 <= (wsr_inst_w3.replicate(4) & st_thr_w3)
    fixedop_done <= ((((ll_done_e | wsr_done_w3) | std_tcc_done_m) | wrt_tcr_w2) | extra_longlat_compl)
    branch_done_d <= (thr_d & (dec_swl_br_done_d & fcl_dtu_inst_vld_d).replicate(4))
    sta_done_e <= ((dec_swl_sta_inst_e & fcl_dtu_inst_vld_e) & (~lsu_ifu_ldsta_internal_e))
    ld_inst_qual_d <= ((dec_swl_ld_inst_d & fcl_dtu_inst_vld_d) & (~iferr_d))
    ld_inst_next_e <= ld_inst_e
    ld_inst_w <= (ifu_tlu_inst_vld_w & ld_inst_unq_w)
    swc_next_d <= (swc_d & (~dec_swl_br_done_d))
    killed_inst_done_e <= ((fcl_dtu_inst_vld_e & swc_e) & dtu_inst_anull_e)
    uniop_d <= (((dec_swl_allfp_d | dec_swl_mul_inst_d) | dec_swl_div_inst_d) & fcl_dtu_inst_vld_d)
    killed_uniop_done_e <= (thr_e & (((dtu_inst_anull_e & uniop_e) & fcl_dtu_inst_vld_e) | clear_wmo_e).replicate(4))
    sched_nt <= (dtu_fcl_ntr_s & (~(fcl_dtu_stall_bf | ifq_swl_stallreq)))
    schedule <= (dtu_fcl_nextthr_bf & sched_nt.replicate(4))
    spec_ld_d <= (thr_d & (ld_inst_qual_d & en_spec_d).replicate(4))
    issue_spec_ld <= (((thr_d & (ld_inst_qual_d & en_spec_d).replicate(4)) & (~wm_imiss)) & (~wm_stbwait))
    spec_ld_g <= (thr_w & (ld_inst_w & en_spec_g).replicate(4))
    rb_en_g <= (en_spec_g & ld_inst_w)
    rollback_g_l <= (~(lsu_ifu_ldst_miss_g & rb_en_g))
    rollback_g <= (~rollback_g_l)
    dtu_fcl_rollback_g <= rollback_g
    ldhit_thr <= ((thr_w & (ld_inst_w & (~lsu_ifu_ldst_miss_g)).replicate(4)) | (thr_e & (ld_inst_e & dtu_inst_anull_e).replicate(4)))
    ldmiss_crit <= (thr_w & (ld_inst_w & lsu_ifu_ldst_miss_g).replicate(4))
    ldmiss_non_crit <= (st_thr_w2 & lsu_ifu_dc_parity_error_w2.replicate(4))
    ldmiss <= (ldmiss_crit | ldmiss_non_crit)
    rt_st_thr_d <= (thr_d & retract_store_d.replicate(4))
    rt_st_thr_e <= (thr_e & retract_store_e.replicate(4))
    trap_thrrdy <= (trap_thr & trappc_vld_w2.replicate(4))
    rbfor_fst_ce_w <= (((ifu_tlu_inst_vld_w & (~tlu_ifu_flush_pipe_w)) & ffu_ifu_fst_ce_w) & (~fcl_swl_flush_w))
    flush_all_w <= (tlu_ifu_flush_pipe_w | fcl_swl_flush_w)
    flush_pipe_w_nxt <= (tlu_ifu_flush_pipe_w & (~fcl_swl_flush_wake_w))
    _trap_2 = (((st_thr_w2 & flush_pipe_w2.replicate(4)) | (thr_w & fcl_swl_flush_w.replicate(4))) | (thr_e & (fcl_dtu_intr_vld_e & (~dtu_inst_anull_e)).replicate(4)))
    trap <= (_trap_2 | (thr_m & ifu_tlu_ttype_vld_m.replicate(4)))
    _trp_no_retr_3 = (st_thr_w2 & ((flush_pipe_w2 | (lsu_ifu_dc_parity_error_w2 & ld_inst_w2)) | rollback_w2).replicate(4))
    trp_no_retr <= (((_trp_no_retr_3 | (trap_thr & trappc_vld_w2.replicate(4))) | fp_flush_wake_w3) | (thr_w & fcl_swl_flush_w.replicate(4)))
    trp_noretr_d <= ((((thr_d[0] & trp_no_retr[0]) | (thr_d[1] & trp_no_retr[1])) | (thr_d[2] & trp_no_retr[2])) | (thr_d[3] & trp_no_retr[3]))
    flush_done_w <= fcl_swl_flush_wake_w
    flush_wake_w2 <= ((flush_done_w2.replicate(4) & st_thr_w2) | fp_flush_wake_w3)
    fp_flush_wake_w3 <= (st_thr_w3 & fp_flush_done_w3.replicate(4))
    thr_s1 <= thr_d
    imiss <= ((thr_s1 & fcl_ifq_icmiss_s1.replicate(4)) | (thr_e & erb_dtu_ifeterr_d1.replicate(4)))
    all_stall <= ((((imiss | ldmiss_non_crit) | trap) | stb_stall) | ldmiss_crit)
    switch_out <= (((dtu_fcl_ntr_s | fcl_dtu_stall_bf) | fcl_swl_swout_f) | ifq_swl_stallreq)
    sw_cond_s <= ((fdp_fcl_swc_s2 & fcl_swl_swcvld_s) & (~iferr_s))
    resum_thread <= (fcl_dtu_resum_thr_w.replicate(4) & thr_w)
    nuke_thread <= (fcl_dtu_nuke_thr_w.replicate(4) & thr_w)
    rst_thread <= (fcl_dtu_rst_thr_w.replicate(4) & thr_w)
    int_activate <= (fcl_swl_int_activate_i3 & (~wm_imiss))
    start_thread <= (cat(lit(0, width: 3), (count == lit(0x140, width: 9))) | ((resum_thread & ((~wm_imiss) | ifq_dtu_thrrdy)) & ((~wm_stbwait) | stb_retry)))
    thaw_thread <= (resum_thread & ((wm_imiss & (~ifq_dtu_thrrdy)) | (wm_stbwait & (~stb_retry))))
    running_s2 <= (((thr0_state[2] | thr1_state[2]) | thr2_state[2]) | thr3_state[2])
    dtu_fcl_running_s <= running_s2
    thr_s2 <= cat(thr3_state[2], thr2_state[2], thr1_state[2], thr0_state[2])
    dtu_fcl_ntr_s <= (((sprdy_or_urdy_0_0 | sprdy_or_urdy_1_1) | sprdy_or_urdy_2_2) | sprdy_or_urdy_3_3)
    atr_s <= (dtu_fcl_ntr_s | running_s2)
    use_spec <= (~(((rdy_3_3 | rdy_2_2) | rdy_1_1) | rdy_0_0))
    sched_reset <= (dtu_reset | (~gdbginit_l))
    rd_thract_d <= ((((thr0_state[0] & thr_d[0]) | (thr1_state[0] & thr_d[1])) | (thr2_state[0] & thr_d[2])) | (thr3_state[0] & thr_d[3]))
    fmt_thrconf_e <= cat(
      wm_stbwait, wm_other, wm_imiss, lit(0, width: 4), thr0_state, thr1_state, thr2_state,
      thr3_state, lit(0, width: 2), const_cpuid, rd_tid_spec_e[2..1], lit(0, width: 5),
      rd_tid_spec_e[0], lit(0, width: 1), rd_thract_e
    )
    thrconf_out_e <= mux(rdsr_sel_thr_e, fmt_thrconf_adj, cat(lit(0, width: 49), fprs_e))
    dtu_fdp_thrconf_e <= cat(thrconf_out_e[51..40], thrconf_out_e[35..16], thrconf_out_e[13..8], thrconf_out_e[2..0])
    wrt_spec_w <= ((dec_swl_wrt_tcr_w & ifu_tlu_inst_vld_w) & (~flush_all_w))
    spec_next <= mux((wrt_spec_w2 & fcl_dtu_hprivmode_w2), thr_config_in_w2[2], en_spec_d)
    halt_w <= (wrt_spec_w & (~thr_config_in_w[0]))
    wrt_tcr_w2 <= (st_thr_w2 & wrt_spec_w2.replicate(4))
    halt_thread <= (st_thr_w2 & halt_w2.replicate(4))
    _mul_busy_d_4 = ((((dec_swl_mul_inst_d & (~swl_dec_mulbusy_e)) & fcl_dtu_inst_vld_d) & (~iferr_d)).replicate(4) & thr_d)
    _mul_busy_d_5 = (((_mul_busy_d_4 & (~rt_st_thr_e)) | (mul_busy_e & (~killed_uniop_done_e))) & (~exu_ifu_longop_done_g))
    mul_busy_d <= (_mul_busy_d_5 & (~trp_no_retr))
    _div_busy_d_6 = ((((dec_swl_div_inst_d & (~swl_dec_divbusy_e)) & fcl_dtu_inst_vld_d) & (~iferr_d)).replicate(4) & thr_d)
    _div_busy_d_7 = (((_div_busy_d_6 & (~rt_st_thr_e)) | (div_busy_e & (~killed_uniop_done_e))) & (~exu_ifu_longop_done_g))
    div_busy_d <= (_div_busy_d_7 & (~trp_no_retr))
    _fp_busy_d_8 = ((((dec_swl_allfp_d & fcl_dtu_inst_vld_d) & (~fpbusy_local_e)) & (~iferr_d)).replicate(4) & thr_d)
    _fp_busy_d_9 = ((((_fp_busy_d_8 & (~rt_st_thr_d)) & (~rt_st_thr_e)) | (fp_busy_e & (~killed_uniop_done_e))) & (~ffu_ifu_fpop_done_w2).replicate(4))
    fp_busy_d <= (_fp_busy_d_9 & (~trp_no_retr))
    true_mulbusy_e <= reduce_or(mul_busy_e)
    mbusy_d0 <= (true_mulbusy_e & mul_wait_any)
    swl_dec_mulbusy_e <= (((true_mulbusy_e | mbusy_d3) | mbusy_d1) | mbusy_d2)
    true_divbusy_e <= reduce_or(div_busy_e)
    dbusy_d0 <= (true_divbusy_e & div_wait_any)
    swl_dec_divbusy_e <= (((true_divbusy_e | dbusy_d3) | dbusy_d1) | dbusy_d2)
    true_fpbusy_e <= reduce_or(fp_busy_e)
    fbusy_d0 <= (true_fpbusy_e & fp_wait_any)
    fbusy_nxt_d <= (((reduce_or(fp_busy_d) | fbusy_d0) | fbusy_d1) | fbusy_d2)
    swl_dec_fpbusy_e <= fbusy_crit_e
    fpbusy_local_e <= (((true_fpbusy_e | fbusy_d3) | fbusy_d1) | fbusy_d2)
    iferr_d <= (erb_dtu_ifeterr_d1 & same_thr_de)
    iferr_s <= (erb_dtu_ifeterr_d1 & same_thr_fe)
    retract_iferr_d <= ((erb_dtu_ifeterr_d1 & fcl_dtu_inst_vld_d) & same_thr_de)
    _dtu_fcl_retract_d_10 = (((dec_swl_mul_inst_d & swl_dec_mulbusy_e) | (dec_swl_div_inst_d & swl_dec_divbusy_e)) | (dec_swl_allfp_d & fpbusy_local_e))
    dtu_fcl_retract_d <= ((_dtu_fcl_retract_d_10 & fcl_dtu_inst_vld_d) | retract_store_d)
    _mul_wait_nxt_11 = ((((dec_swl_mul_inst_d & swl_dec_mulbusy_e) & fcl_dtu_inst_vld_d) & (~iferr_d)).replicate(4) & thr_d)
    _mul_wait_nxt_12 = (((_mul_wait_nxt_11 & (~rt_st_thr_e)) | mul_done) | ((mul_wait & (~retr_thr_wakeup)) & (~killed_uniop_done_e)))
    mul_wait_nxt <= (_mul_wait_nxt_12 & (~trp_no_retr))
    mul_wait_any <= reduce_or(mul_wait)
    _div_wait_nxt_13 = ((((dec_swl_div_inst_d & swl_dec_divbusy_e) & fcl_dtu_inst_vld_d) & (~iferr_d)).replicate(4) & thr_d)
    _div_wait_nxt_14 = (((_div_wait_nxt_13 & (~rt_st_thr_e)) | div_done) | ((div_wait & (~retr_thr_wakeup)) & (~killed_uniop_done_e)))
    div_wait_nxt <= (_div_wait_nxt_14 & (~trp_no_retr))
    div_wait_any <= reduce_or(div_wait)
    _fp_wait_nxt_15 = (((((dec_swl_allfp_d & fcl_dtu_inst_vld_d) & fpbusy_local_e) & (~iferr_d)).replicate(4) & thr_d) & (~rt_st_thr_d))
    _fp_wait_nxt_16 = (((_fp_wait_nxt_15 & (~rt_st_thr_e)) | fp_done) | ((fp_wait & (~retr_thr_wakeup)) & (~killed_uniop_done_e)))
    fp_wait_nxt <= (_fp_wait_nxt_16 & (~trp_no_retr))
    fp_wait_any <= reduce_or(fp_wait)
    mul_wake <= ((mul_wait & (~true_mulbusy_e).replicate(4)) & (~trp_no_retr))
    div_wake <= ((div_wait & (~true_divbusy_e).replicate(4)) & (~trp_no_retr))
    fp_wake <= ((fp_wait & (~true_fpbusy_e).replicate(4)) & (~trp_no_retr))
    retr_thr_wakeup <= ((mul_wake | div_wake) | fp_wake)
    mul_done <= ((exu_ifu_longop_done_g & mul_busy_e) & mul_wait_any.replicate(4))
    div_done <= ((exu_ifu_longop_done_g & div_busy_e) & div_wait_any.replicate(4))
    fp_done <= ((fp_thr & ffu_ifu_fpop_done_w2.replicate(4)) & fp_wait_any.replicate(4))
    fp_thrrdy <= ((fp_thr & ffu_ifu_fpop_done_w2.replicate(4)) & (~fp_wait_any).replicate(4))
    exu_lop_done <= ((exu_ifu_longop_done_g & ((~mul_busy_e) | (~mul_wait_any).replicate(4))) & ((~div_busy_e) | (~div_wait_any).replicate(4)))
    st_inst_qual_d <= (dec_swl_st_inst_d & fcl_dtu_inst_vld_d)
    st_inst_qual_e <= (st_inst_e & (~dtu_inst_anull_e))
    same_thr_de <= ((((thr_d[0] & thr_e[0]) | (thr_d[1] & thr_e[1])) | (thr_d[2] & thr_e[2])) | (thr_d[3] & thr_e[3]))
    same_thr_dg <= ((((thr_d[0] & thr_w[0]) | (thr_d[1] & thr_w[1])) | (thr_d[2] & thr_w[2])) | (thr_d[3] & thr_w[3]))
    same_thr_fd <= ((((thr_f[0] & thr_d[0]) | (thr_f[1] & thr_d[1])) | (thr_f[2] & thr_d[2])) | (thr_f[3] & thr_d[3]))
    same_thr_fe <= ((((thr_f[0] & thr_e[0]) | (thr_f[1] & thr_e[1])) | (thr_f[2] & thr_e[2])) | (thr_f[3] & thr_e[3]))
    same_thr_fm <= ((((thr_f[0] & thr_m[0]) | (thr_f[1] & thr_m[1])) | (thr_f[2] & thr_m[2])) | (thr_f[3] & thr_m[3]))
    same_thr_fg <= ((((thr_f[0] & thr_w[0]) | (thr_f[1] & thr_w[1])) | (thr_f[2] & thr_w[2])) | (thr_f[3] & thr_w[3]))
    pipe_st_e <= (same_thr_fe & st_inst_e)
    pipe_st_m <= (same_thr_fm & st_inst_m)
    pipe_st_g <= (same_thr_fg & st_inst_g)
    pipe_st_d <= (same_thr_fd & st_inst_qual_d)
    pipe_st_cnt_ge1 <= ((pipe_st_e | pipe_st_m) | pipe_st_g)
    pipe_st_cnt_ge2 <= (((pipe_st_e & pipe_st_m) | (pipe_st_e & pipe_st_g)) | (pipe_st_m & pipe_st_g))
    pipe_st_cnt_ge3 <= ((pipe_st_e & pipe_st_m) & pipe_st_g)
    all_dst_ge1 <= (dst_cnt_ge1 | st_thisthr_e)
    all_dst_ge2 <= ((dst_cnt_ge1 & st_thisthr_e) | dst_cnt_ge2)
    all_dst_ge3 <= ((dst_cnt_ge2 & st_thisthr_e) | dst_cnt_ge3)
    all_dst_eq4 <= (dst_cnt_ge3 & st_thisthr_e)
    _switch_store_d_17 = ((((stbcnt_d[2] & stbcnt_d[1]) & stbcnt_d[0]) | ((stbcnt_d[2] & stbcnt_d[1]) & all_dst_ge1)) | ((stbcnt_d[2] & stbcnt_d[0]) & all_dst_ge2))
    _switch_store_d_18 = ((_switch_store_d_17 | (stbcnt_d[2] & all_dst_ge3)) | ((stbcnt_d[1] & stbcnt_d[0]) & all_dst_eq4))
    switch_store_d <= ((stbcnt_d[3] & fcl_dtu_inst_vld_d) | ((dec_swl_st_inst_d & fcl_dtu_inst_vld_d) & _switch_store_d_18))
    stb_stall <= (switch_store_d.replicate(4) & thr_d)
    stb_blocked <= cat(lsu_ifu_stbcnt3[3], lsu_ifu_stbcnt2[3], lsu_ifu_stbcnt1[3], lsu_ifu_stbcnt0[3])
    _retract_store_d_19 = ((stbcnt_d[3] | (((stbcnt_d[2] & stbcnt_d[1]) & stbcnt_d[0]) & all_dst_ge1)) | ((stbcnt_d[2] & stbcnt_d[1]) & all_dst_ge2))
    _retract_store_d_20 = ((_retract_store_d_19 | ((stbcnt_d[2] & stbcnt_d[0]) & all_dst_ge3)) | (stbcnt_d[2] & all_dst_eq4))
    retract_store_d <= ((dec_swl_st_inst_d & fcl_dtu_inst_vld_d) & _retract_store_d_20)
    retract_st_next_d <= (((retract_store_d | retract_iferr_d) & (~(same_thr_dg & rollback_g))) & (~trp_noretr_d))
    clear_wmo_e <= (retract_store_e & ((swc_d & same_thr_de) | swc_e))
    stb_wait_nxt <= ((switch_store_d.replicate(4) & thr_d) | (wm_stbwait & (~stb_retry)))
    _st_in_pipe_21 = (((sw_st_e.replicate(4) & thr_e) | (sw_st_m.replicate(4) & thr_m)) | (sw_st_g.replicate(4) & thr_w))
    st_in_pipe <= (_st_in_pipe_21 | (sw_st_w2.replicate(4) & st_thr_w2))
    stb_retry <= (((~stb_blocked_d1) & (~st_in_pipe)) & wm_stbwait)
    std_done_e <= ((std_inst_e & (~lsu_ifu_quad_asi_e)) & fcl_dtu_inst_vld_e)
    fprs_wrt_data <= thr_config_in_w2
    fprs_en_s <= cat(fprs3[2], fprs2[2], fprs1[2], fprs0[2])
    fpen_vec_s <= ((tlu_ifu_pstate_pef & fprs_en_s) & thr_f)
    fpen_s <= reduce_or(fpen_vec_s)
    wrt_fprs_w <= ((ifu_tlu_inst_vld_w & dec_swl_wrtfprs_w) & (~flush_all_w))
    sel_wrt <= (st_thr_w2 & wrt_fprs_w2.replicate(4))
    fprs_sel_set <= (thr_d & ((dec_swl_fpop_d & swl_dec_fp_enable_d) & fcl_dtu_inst_vld_d).replicate(4))
    fprs_sel_wrt <= ((~fprs_sel_set) & sel_wrt)
    fprs_sel_old <= ((~sel_wrt) & (~fprs_sel_set))
    rstff_si <= lit(0, width: 1)
    thrrdy_ctr_din <= mux((count == lit(0x1ff, width: 9)), lit(0x1ff, width: 9), (count + lit(1, width: 9)).resize(9))
    thrrdy_ctr_si <= lit(0, width: 9)
    completion <= compl_completion
    wm_imiss <= compl_wm_imiss
    wm_other <= compl_wm_other
    thr_d <= thrd_reg_q
    thrd_reg_si <= lit(0, width: 4)
    thre_reg_si <= lit(0, width: 4)
    thrm_reg_si <= lit(0, width: 4)
    thrw_reg_si <= lit(0, width: 4)
    thrw2_reg_si <= lit(0, width: 4)
    thrw3_reg_si <= lit(0, width: 4)
    ibee_ff_si <= lit(0, width: 1)
    lle_ff_si <= lit(0, width: 1)
    wsrw2_ff_si <= lit(0, width: 1)
    wsw3_ff_si <= lit(0, width: 1)
    lde_ff_si <= lit(0, width: 1)
    ldm_ff_si <= lit(0, width: 1)
    ldw_ff_si <= lit(0, width: 1)
    ldw2_ff_si <= lit(0, width: 1)
    swcd_ff_si <= lit(0, width: 1)
    swce_ff_si <= lit(0, width: 1)
    uniop_ff_si <= lit(0, width: 1)
    rbw2_ff_si <= lit(0, width: 1)
    ld_trp_reg_si <= lit(0, width: 1)
    trap_tid_w2 <= trp_tid_reg_q
    trp_tid_reg_si <= lit(0, width: 2)
    flpw2_ff_si <= lit(0, width: 1)
    flsh_ff_si <= lit(0, width: 1)
    fpflsh_ff_si <= lit(0, width: 1)
    fpflw_ff_si <= lit(0, width: 1)
    thr0_state <= thrfsm0_thr_state
    thrfsm0_completion <= completion[0]
    thrfsm0_schedule <= schedule[0]
    thrfsm0_spec_ld <= issue_spec_ld[0]
    thrfsm0_ldhit <= ldhit_thr[0]
    thrfsm0_stall <= all_stall[0]
    thrfsm0_int_activate <= int_activate[0]
    thrfsm0_start_thread <= start_thread[0]
    thrfsm0_thaw_thread <= thaw_thread[0]
    thrfsm0_nuke_thread <= nuke_thread[0]
    thrfsm0_rst_thread <= rst_thread[0]
    thrfsm0_halt_thread <= halt_thread[0]
    thr1_state <= thrfsm1_thr_state
    thrfsm1_completion <= completion[1]
    thrfsm1_schedule <= schedule[1]
    thrfsm1_spec_ld <= issue_spec_ld[1]
    thrfsm1_ldhit <= ldhit_thr[1]
    thrfsm1_stall <= all_stall[1]
    thrfsm1_int_activate <= int_activate[1]
    thrfsm1_start_thread <= start_thread[1]
    thrfsm1_thaw_thread <= thaw_thread[1]
    thrfsm1_nuke_thread <= nuke_thread[1]
    thrfsm1_rst_thread <= rst_thread[1]
    thrfsm1_halt_thread <= halt_thread[1]
    thr2_state <= thrfsm2_thr_state
    thrfsm2_completion <= completion[2]
    thrfsm2_schedule <= schedule[2]
    thrfsm2_spec_ld <= issue_spec_ld[2]
    thrfsm2_ldhit <= ldhit_thr[2]
    thrfsm2_stall <= all_stall[2]
    thrfsm2_int_activate <= int_activate[2]
    thrfsm2_start_thread <= start_thread[2]
    thrfsm2_thaw_thread <= thaw_thread[2]
    thrfsm2_nuke_thread <= nuke_thread[2]
    thrfsm2_rst_thread <= rst_thread[2]
    thrfsm2_halt_thread <= halt_thread[2]
    thr3_state <= thrfsm3_thr_state
    thrfsm3_completion <= completion[3]
    thrfsm3_schedule <= schedule[3]
    thrfsm3_spec_ld <= issue_spec_ld[3]
    thrfsm3_ldhit <= ldhit_thr[3]
    thrfsm3_stall <= all_stall[3]
    thrfsm3_int_activate <= int_activate[3]
    thrfsm3_start_thread <= start_thread[3]
    thrfsm3_thaw_thread <= thaw_thread[3]
    thrfsm3_nuke_thread <= nuke_thread[3]
    thrfsm3_rst_thread <= rst_thread[3]
    thrfsm3_halt_thread <= halt_thread[3]
    dtu_fcl_nextthr_bf <= thr_sched_grant_vec
    rdthr_ff_si <= lit(0, width: 1)
    rdcf_reg_din <= cat(enc_thr_d, en_spec_d)
    rdcf_reg_si <= lit(0, width: 3)
    hpe_ff_si <= lit(0, width: 1)
    rdthre_ff_si <= lit(0, width: 1)
    swl_sscan_thrstate <= sscan_mx_dout
    sscan_mx_in0 <= cat(
      thr0_state, wm_imiss[0], wm_other[0], wm_stbwait[0], mul_busy_e[0], div_busy_e[0], fp_busy_e[0]
    )
    sscan_mx_in1 <= cat(
      thr1_state, wm_imiss[1], wm_other[1], wm_stbwait[1], mul_busy_e[1], div_busy_e[1], fp_busy_e[1]
    )
    sscan_mx_in2 <= cat(
      thr2_state, wm_imiss[2], wm_other[2], wm_stbwait[2], mul_busy_e[2], div_busy_e[2], fp_busy_e[2]
    )
    sscan_mx_in3 <= cat(
      thr3_state, wm_imiss[3], wm_other[3], wm_stbwait[3], mul_busy_e[3], div_busy_e[3], fp_busy_e[3]
    )
    sscan_mx_sel0 <= ctu_sscan_tid[0]
    sscan_mx_sel1 <= ctu_sscan_tid[1]
    sscan_mx_sel2 <= ctu_sscan_tid[2]
    sscan_mx_sel3 <= ctu_sscan_tid[3]
    wrsw2_ff_si <= lit(0, width: 1)
    hlt_ff_si <= lit(0, width: 1)
    enspec_ff_si <= lit(0, width: 1)
    enspecm_ff_din <= rd_tid_spec_e[0]
    enspecm_ff_si <= lit(0, width: 1)
    enspecw_ff_si <= lit(0, width: 1)
    mulb_ff_si <= lit(0, width: 4)
    divb_ff_si <= lit(0, width: 4)
    fpb_ff_si <= lit(0, width: 4)
    tfbe_ff_si <= lit(0, width: 1)
    bd1_reg_din <= cat(mbusy_d0, dbusy_d0, fbusy_d0)
    fbusy_d1 <= bd1_reg_q[0]
    dbusy_d1 <= bd1_reg_q[1]
    mbusy_d1 <= bd1_reg_q[2]
    bd1_reg_si <= lit(0, width: 3)
    bd2_reg_din <= cat(mbusy_d1, dbusy_d1, fbusy_d1)
    fbusy_d2 <= bd2_reg_q[0]
    dbusy_d2 <= bd2_reg_q[1]
    mbusy_d2 <= bd2_reg_q[2]
    bd2_reg_si <= lit(0, width: 3)
    bd3_reg_din <= cat(mbusy_d2, dbusy_d2, fbusy_d2)
    fbusy_d3 <= bd3_reg_q[0]
    dbusy_d3 <= bd3_reg_q[1]
    mbusy_d3 <= bd3_reg_q[2]
    bd3_reg_si <= lit(0, width: 3)
    mul_wait <= mw_ff_q
    mw_ff_si <= lit(0, width: 4)
    div_wait <= dw_ff_q
    dw_ff_si <= lit(0, width: 4)
    fp_wait <= fw_ff_q
    fw_ff_si <= lit(0, width: 4)
    ste_ff_si <= lit(0, width: 1)
    stm_ff_si <= lit(0, width: 1)
    stg_ff_si <= lit(0, width: 1)
    pste_ff_si <= lit(0, width: 1)
    pstc_reg_din <= cat(pipe_st_cnt_ge1, pipe_st_cnt_ge2, pipe_st_cnt_ge3)
    dst_cnt_ge3 <= pstc_reg_q[0]
    dst_cnt_ge2 <= pstc_reg_q[1]
    dst_cnt_ge1 <= pstc_reg_q[2]
    pstc_reg_si <= lit(0, width: 3)
    stbcnt_mux_sel0 <= thr_f[0]
    stbcnt_mux_sel1 <= thr_f[1]
    stbcnt_mux_sel2 <= thr_f[2]
    stbcnt_mux_sel3 <= thr_f[3]
    stbd_reg_si <= lit(0, width: 4)
    stbb_reg_si <= lit(0, width: 4)
    retr_se_si <= lit(0, width: 1)
    stbw_reg_si <= lit(0, width: 4)
    stbrete_ff_si <= lit(0, width: 1)
    stbretm_ff_si <= lit(0, width: 1)
    stbretg_ff_si <= lit(0, width: 1)
    stbretw2_ff_si <= lit(0, width: 1)
    stde_ff_si <= lit(0, width: 1)
    stdm_ff_si <= lit(0, width: 1)
    thr_config_in_w <= wrtd_w_reg_q
    wrtd_w_reg_si <= lit(0, width: 3)
    thr_config_in_w2 <= wrtd_w2_reg_q
    wrtd_w2_reg_si <= lit(0, width: 3)
    fprs_mx0_in2 <= cat(fprs0[2], new_fprs)
    fprs_mx0_sel0 <= fprs_sel_wrt[0]
    fprs_mx0_sel1 <= fprs_sel_old[0]
    fprs_mx0_sel2 <= fprs_sel_set[0]
    fprs_mx1_in2 <= cat(fprs1[2], new_fprs)
    fprs_mx1_sel0 <= fprs_sel_wrt[1]
    fprs_mx1_sel1 <= fprs_sel_old[1]
    fprs_mx1_sel2 <= fprs_sel_set[1]
    fprs_mx2_in2 <= cat(fprs2[2], new_fprs)
    fprs_mx2_sel0 <= fprs_sel_wrt[2]
    fprs_mx2_sel1 <= fprs_sel_old[2]
    fprs_mx2_sel2 <= fprs_sel_set[2]
    fprs_mx3_in2 <= cat(fprs3[2], new_fprs)
    fprs_mx3_sel0 <= fprs_sel_wrt[3]
    fprs_mx3_sel1 <= fprs_sel_old[3]
    fprs_mx3_sel2 <= fprs_sel_set[3]
    t0_fprs_si <= lit(0, width: 3)
    t1_fprs_si <= lit(0, width: 3)
    t2_fprs_si <= lit(0, width: 3)
    t3_fprs_si <= lit(0, width: 3)
    fpend_ff_si <= lit(0, width: 1)
    curr_fprs_mx_sel0 <= thr_d[0]
    curr_fprs_mx_sel1 <= thr_d[1]
    curr_fprs_mx_sel2 <= thr_d[2]
    curr_fprs_mx_sel3 <= thr_d[3]
    fprse_reg_si <= lit(0, width: 3)
    fpwr_ff_si <= lit(0, width: 1)
    trap_thr_0_0 <= ((~trap_tid_w2[1]) & (~trap_tid_w2[0]))
    trap_thr_1_1 <= ((~trap_tid_w2[1]) & trap_tid_w2[0])
    trap_thr_2_2 <= (trap_tid_w2[1] & (~trap_tid_w2[0]))
    trap_thr_3_3 <= (trap_tid_w2[1] & trap_tid_w2[0])
    trap_thr <= cat(trap_thr_3_3, trap_thr_2_2, trap_thr_1_1, trap_thr_0_0)
    dtu_fcl_thr_active_0_0 <= thr0_state[0]
    dtu_fcl_thr_active_1_1 <= thr1_state[0]
    dtu_fcl_thr_active_2_2 <= thr2_state[0]
    dtu_fcl_thr_active_3_3 <= thr3_state[0]
    dtu_fcl_thr_active <= cat(
      dtu_fcl_thr_active_3_3, dtu_fcl_thr_active_2_2, dtu_fcl_thr_active_1_1, dtu_fcl_thr_active_0_0
    )
    rdy_0_0 <= thr0_state[3]
    rdy_1_1 <= thr1_state[3]
    rdy_2_2 <= thr2_state[3]
    rdy_3_3 <= thr3_state[3]
    rdy <= cat(rdy_3_3, rdy_2_2, rdy_1_1, rdy_0_0)
    sprdy_or_urdy_0_0 <= thr0_state[4]
    sprdy_or_urdy_1_1 <= thr1_state[4]
    sprdy_or_urdy_2_2 <= thr2_state[4]
    sprdy_or_urdy_3_3 <= thr3_state[4]
    sprdy_or_urdy <= cat(sprdy_or_urdy_3_3, sprdy_or_urdy_2_2, sprdy_or_urdy_1_1, sprdy_or_urdy_0_0)
    enc_thr_d_0_0 <= (thr_d[3] | thr_d[1])
    enc_thr_d_1_1 <= (thr_d[3] | thr_d[2])
    enc_thr_d <= cat(enc_thr_d_1_1, enc_thr_d_0_0)
    fmt_thrconf_adj_0_0 <= fmt_thrconf_e[0]
    fmt_thrconf_adj_51_1 <= (fmt_thrconf_e[51..1] & hprivmode_e.replicate(51))
    fmt_thrconf_adj <= cat(fmt_thrconf_adj_51_1, fmt_thrconf_adj_0_0)
    fp_thr_0_0 <= ((~ffu_ifu_tid_w2[1]) & (~ffu_ifu_tid_w2[0]))
    fp_thr_1_1 <= ((~ffu_ifu_tid_w2[1]) & ffu_ifu_tid_w2[0])
    fp_thr_2_2 <= (ffu_ifu_tid_w2[1] & (~ffu_ifu_tid_w2[0]))
    fp_thr_3_3 <= (ffu_ifu_tid_w2[1] & ffu_ifu_tid_w2[0])
    fp_thr <= cat(fp_thr_3_3, fp_thr_2_2, fp_thr_1_1, fp_thr_0_0)
    new_fprs_0_0 <= (dec_swl_frf_lower_d | fprs_d[0])
    new_fprs_1_1 <= (dec_swl_frf_upper_d | fprs_d[1])
    new_fprs <= cat(new_fprs_1_1, new_fprs_0_0)
  end
end
