# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_maaeqb.v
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

# design/sys/iop/sparc/spu/rtl/spu_maaeqb.v:30 (fixed configuration)
class SpuMaaeqb < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_maaeqb"
  end

  output :spu_maaeqb_memren
  output :spu_maaeqb_memwen
  output :spu_maaeqb_rst_iptr
  output :spu_maaeqb_rst_jptr
  output :spu_maaeqb_incr_iptr
  output :spu_maaeqb_incr_jptr
  output :spu_maaeqb_a_rd_oprnd_sel
  output :spu_maaeqb_ax_rd_oprnd_sel
  output :spu_maaeqb_m_rd_oprnd_sel
  output :spu_maaeqb_me_rd_oprnd_sel
  output :spu_maaeqb_n_rd_oprnd_sel
  output :spu_maaeqb_m_wr_oprnd_sel
  output :spu_maaeqb_me_wr_oprnd_sel
  output :spu_maaeqb_iminus1_ptr_sel
  output :spu_maaeqb_j_ptr_sel
  output :spu_maaeqb_iminusj_ptr_sel
  output :spu_maaeqb_iminuslenminus1_sel
  output :spu_maaeqb_irshft_sel
  output :spu_maaeqb_jjptr_wen
  output :spu_maaeqb_oprnd2_wen
  output :spu_maaeqb_oprnd2_bypass
  output :spu_maaeqb_a_leftshft
  output :spu_maaeqb_oprnd1_mxsel, width: 2
  output :spu_maaeqb_oprnd1_wen
  output :spu_maaeqb_mul_req_vld
  output :spu_maaeqb_mul_areg_shf
  output :spu_maaeqb_mul_acc
  output :spu_maaeqb_mul_areg_rst
  output :spu_maaeqb_mul_done
  output :spu_maaeqb_jjptr_sel
  input :spu_mactl_mulop
  input :spu_maaddr_iequtwolenplus2
  input :spu_maaddr_iequtwolenplus1
  input :spu_maaddr_jequiminus1
  input :spu_maaddr_jequlen
  input :spu_maaddr_halfpnt_set
  input :spu_mactl_iss_pulse_dly
  input :mul_spu_ack
  input :mul_spu_shf_ack
  input :spu_maexp_start_mulred_aequb
  input :spu_mactl_expop
  input :spu_maaddr_jequiminus1rshft
  input :spu_maaddr_iequtwolen
  input :spu_maaddr_ieven
  input :spu_maaddr_ieq0
  input :spu_maaddr_aequb
  input :spu_mactl_kill_op
  input :spu_mactl_stxa_force_abort
  input :se
  input :reset
  input :rclk

  wire :tr2mwrite_frm_accumshft_pre
  wire :tr2mwrite_frm_accumshft
  wire :spu_maaeqb_rd_aj
  wire :spu_maaeqb_rd_mj
  wire :spu_maaeqb_rd_niminusj
  wire :spu_maaeqb_rd_ai
  wire :spu_maaeqb_wr_mi
  wire :spu_maaeqb_wr_miminuslenminus1
  wire :spu_maaeqb_rd_n0
  wire :spu_maaeqb_rd_aiminusj
  wire :tr2accumshft_frm_mwrite
  wire :tr2accumshft_frm_iloopn
  wire :nxt_mwrite_state
  wire :local_stxa_abort
  wire :state_reset
  wire :nxt_idle_state
  wire :cur_idle_state
  wire :nxt_jloopa_state
  wire :cur_jloopa_state
  wire :nxt_ijloopa_state
  wire :cur_ijloopa_state
  wire :nxt_jloopn_state
  wire :cur_jloopn_state
  wire :nxt_jloopm_state
  wire :cur_jloopm_state
  wire :nxt_iloopa1_state
  wire :cur_iloopa1_state
  wire :nxt_iloopa_state
  wire :cur_iloopa_state
  wire :nxt_nprime_state
  wire :cur_nprime_state
  wire :cur_mwrite_state
  wire :nxt_iloopn_state
  wire :cur_iloopn_state
  wire :nxt_accumshft_state
  wire :cur_accumshft_state
  wire :spu_maaddr_aequb_q
  wire :tr2mwrite_frm_jloopn
  wire :mul_result_c0
  wire :mul_result_c1
  wire :mul_result_c2
  wire :mul_result_c3
  wire :mul_result_c4
  wire :mul_result_c5
  wire :tr2idle_frm_accumshft
  wire :spu_maaeqb_mul_done_pre
  wire :spu_maaeqb_mul_done_q
  wire :mulop_start
  wire :tr2jloopa_frm_ijloopa
  wire :tr2jloopa_frm_accumshft
  wire :tr2jloopa_frm_accumshft_dly
  wire :tr2iloopa1_frm_ijloopa
  wire :tr2iloopa1_frm_accumshft
  wire :tr2iloopa1_frm_accumshft_dly
  wire :tr2iloopa1_frm_idle
  wire :tr2iloopa1_frm_idle_dly
  wire :cur_iloopa1_state_dly
  wire :tr2jloopm_frm_ijloopa
  wire :tr2jloopm_frm_ijloopa_dly
  wire :tr2jloopm_frm_iloopa
  wire :tr2jloopm_frm_iloopa_dly
  wire :tr2jloopm_frm_jloopn
  wire :tr2nprime_frm_jloopn
  wire :tr2nprime_frm_iloopa
  wire :tr2nprime_frm_jloopn_dly
  wire :spu_maaeqb_wr_mi_oprnd2_wenbyp
  wire :spu_maaeqb_wr_miminuslenminus1_oprnd2_wenbyp
  wire :cur_accumshft_pulse
  wire :cur_accumshft_q
  wire :spu_maaeqb_m_wr_oprnd2_wen
  wire :spu_maaeqb_me_wr_oprnd2_wen
  wire :spu_maaeqb_mul_req_vld_pre
  wire :oprnd2_sel
  wire :oprnd2_sel_q
  wire :spu_maaeqb_memrd4op1
  wire :spu_maaeqb_memrd4op1_q
  wire :idle_state_ff_si
  wire :jloopa_state_ff_si
  wire :ijloopa_state_ff_si
  wire :jloopn_state_ff_si
  wire :jloopm_state_ff_si
  wire :iloopa1_state_ff_si
  wire :iloopa_state_ff_si
  wire :nprime_state_ff_si
  wire :mwrite_state_ff_si
  wire :iloopn_state_ff_si
  wire :accumshft_state_ff_si
  wire :spu_maaddr_aequb_ff_si
  wire :mul_res_ff_din, width: 5
  wire :mul_res_ff_q, width: 5
  wire :mul_res_ff_si, width: 5
  wire :muldone_dly_ff_si
  wire :tr2jloopa_frm_accumshft_dly_ff_si
  wire :tr2iloopa1_frm_accumshft_dly_ff_si
  wire :tr2iloopa1_frm_idle_ff_si
  wire :cur_iloopa1_state_dly_ff_si
  wire :tr2jloopm_frm_ijloopa_dly_ff_si
  wire :tr2jloopm_frm_iloopa_dly_ff_si
  wire :tr2nprime_frm_jloopn_dly_ff_si
  wire :tr2mwrite_frm_accumshft_ff_si
  wire :memwen_dly_ff_si
  wire :cur_accumshft_pulse_ff_si
  wire :spu_maaeqb_mul_req_vld_ff_si
  wire :oprnd2_wen_ff_si
  wire :spu_maaeqb_memrd4op1_ff_si
  wire :spu_maaeqb_oprnd1_mxsel_0_0
  wire :spu_maaeqb_oprnd1_mxsel_1_1

  instance :idle_state_ff, DffS0, SIZE: 1
  port :nxt_idle_state => [:idle_state_ff, :din]
  port :rclk => [:idle_state_ff, :clk]
  port [:idle_state_ff, :q] => :cur_idle_state
  port :se => [:idle_state_ff, :se]
  port :idle_state_ff_si => [:idle_state_ff, :si]

  instance :jloopa_state_ff, DffrS246, SIZE: 1
  port :nxt_jloopa_state => [:jloopa_state_ff, :din]
  port :rclk => [:jloopa_state_ff, :clk]
  port :state_reset => [:jloopa_state_ff, :rst]
  port [:jloopa_state_ff, :q] => :cur_jloopa_state
  port :se => [:jloopa_state_ff, :se]
  port :jloopa_state_ff_si => [:jloopa_state_ff, :si]

  instance :ijloopa_state_ff, DffrS246, SIZE: 1
  port :nxt_ijloopa_state => [:ijloopa_state_ff, :din]
  port :rclk => [:ijloopa_state_ff, :clk]
  port :state_reset => [:ijloopa_state_ff, :rst]
  port [:ijloopa_state_ff, :q] => :cur_ijloopa_state
  port :se => [:ijloopa_state_ff, :se]
  port :ijloopa_state_ff_si => [:ijloopa_state_ff, :si]

  instance :jloopn_state_ff, DffrS246, SIZE: 1
  port :nxt_jloopn_state => [:jloopn_state_ff, :din]
  port :rclk => [:jloopn_state_ff, :clk]
  port :state_reset => [:jloopn_state_ff, :rst]
  port [:jloopn_state_ff, :q] => :cur_jloopn_state
  port :se => [:jloopn_state_ff, :se]
  port :jloopn_state_ff_si => [:jloopn_state_ff, :si]

  instance :jloopm_state_ff, DffrS246, SIZE: 1
  port :nxt_jloopm_state => [:jloopm_state_ff, :din]
  port :rclk => [:jloopm_state_ff, :clk]
  port :state_reset => [:jloopm_state_ff, :rst]
  port [:jloopm_state_ff, :q] => :cur_jloopm_state
  port :se => [:jloopm_state_ff, :se]
  port :jloopm_state_ff_si => [:jloopm_state_ff, :si]

  instance :iloopa1_state_ff, DffrS246, SIZE: 1
  port :nxt_iloopa1_state => [:iloopa1_state_ff, :din]
  port :rclk => [:iloopa1_state_ff, :clk]
  port :state_reset => [:iloopa1_state_ff, :rst]
  port [:iloopa1_state_ff, :q] => :cur_iloopa1_state
  port :se => [:iloopa1_state_ff, :se]
  port :iloopa1_state_ff_si => [:iloopa1_state_ff, :si]

  instance :iloopa_state_ff, DffrS246, SIZE: 1
  port :nxt_iloopa_state => [:iloopa_state_ff, :din]
  port :rclk => [:iloopa_state_ff, :clk]
  port :state_reset => [:iloopa_state_ff, :rst]
  port [:iloopa_state_ff, :q] => :cur_iloopa_state
  port :se => [:iloopa_state_ff, :se]
  port :iloopa_state_ff_si => [:iloopa_state_ff, :si]

  instance :nprime_state_ff, DffrS246, SIZE: 1
  port :nxt_nprime_state => [:nprime_state_ff, :din]
  port :rclk => [:nprime_state_ff, :clk]
  port :state_reset => [:nprime_state_ff, :rst]
  port [:nprime_state_ff, :q] => :cur_nprime_state
  port :se => [:nprime_state_ff, :se]
  port :nprime_state_ff_si => [:nprime_state_ff, :si]

  instance :mwrite_state_ff, DffrS246, SIZE: 1
  port :nxt_mwrite_state => [:mwrite_state_ff, :din]
  port :rclk => [:mwrite_state_ff, :clk]
  port :state_reset => [:mwrite_state_ff, :rst]
  port [:mwrite_state_ff, :q] => :cur_mwrite_state
  port :se => [:mwrite_state_ff, :se]
  port :mwrite_state_ff_si => [:mwrite_state_ff, :si]

  instance :iloopn_state_ff, DffrS246, SIZE: 1
  port :nxt_iloopn_state => [:iloopn_state_ff, :din]
  port :rclk => [:iloopn_state_ff, :clk]
  port :state_reset => [:iloopn_state_ff, :rst]
  port [:iloopn_state_ff, :q] => :cur_iloopn_state
  port :se => [:iloopn_state_ff, :se]
  port :iloopn_state_ff_si => [:iloopn_state_ff, :si]

  instance :accumshft_state_ff, DffrS246, SIZE: 1
  port :nxt_accumshft_state => [:accumshft_state_ff, :din]
  port :rclk => [:accumshft_state_ff, :clk]
  port :state_reset => [:accumshft_state_ff, :rst]
  port [:accumshft_state_ff, :q] => :cur_accumshft_state
  port :se => [:accumshft_state_ff, :se]
  port :accumshft_state_ff_si => [:accumshft_state_ff, :si]

  instance :spu_maaddr_aequb_ff, DffS0, SIZE: 1
  port :spu_maaddr_aequb => [:spu_maaddr_aequb_ff, :din]
  port :rclk => [:spu_maaddr_aequb_ff, :clk]
  port [:spu_maaddr_aequb_ff, :q] => :spu_maaddr_aequb_q
  port :se => [:spu_maaddr_aequb_ff, :se]
  port :spu_maaddr_aequb_ff_si => [:spu_maaddr_aequb_ff, :si]

  instance :mul_res_ff, DffrS442, SIZE: 5
  port :mul_res_ff_din => [:mul_res_ff, :din]
  port :rclk => [:mul_res_ff, :clk]
  port :state_reset => [:mul_res_ff, :rst]
  port [:mul_res_ff, :q] => :mul_res_ff_q
  port :se => [:mul_res_ff, :se]
  port :mul_res_ff_si => [:mul_res_ff, :si]

  instance :muldone_dly_ff, DffS0, SIZE: 1
  port :spu_maaeqb_mul_done_pre => [:muldone_dly_ff, :din]
  port :rclk => [:muldone_dly_ff, :clk]
  port [:muldone_dly_ff, :q] => :spu_maaeqb_mul_done_q
  port :se => [:muldone_dly_ff, :se]
  port :muldone_dly_ff_si => [:muldone_dly_ff, :si]

  instance :tr2jloopa_frm_accumshft_dly_ff, DffrS246, SIZE: 1
  port :tr2jloopa_frm_accumshft => [:tr2jloopa_frm_accumshft_dly_ff, :din]
  port :rclk => [:tr2jloopa_frm_accumshft_dly_ff, :clk]
  port :state_reset => [:tr2jloopa_frm_accumshft_dly_ff, :rst]
  port [:tr2jloopa_frm_accumshft_dly_ff, :q] => :tr2jloopa_frm_accumshft_dly
  port :se => [:tr2jloopa_frm_accumshft_dly_ff, :se]
  port :tr2jloopa_frm_accumshft_dly_ff_si => [:tr2jloopa_frm_accumshft_dly_ff, :si]

  instance :tr2iloopa1_frm_accumshft_dly_ff, DffrS246, SIZE: 1
  port :tr2iloopa1_frm_accumshft => [:tr2iloopa1_frm_accumshft_dly_ff, :din]
  port :rclk => [:tr2iloopa1_frm_accumshft_dly_ff, :clk]
  port :state_reset => [:tr2iloopa1_frm_accumshft_dly_ff, :rst]
  port [:tr2iloopa1_frm_accumshft_dly_ff, :q] => :tr2iloopa1_frm_accumshft_dly
  port :se => [:tr2iloopa1_frm_accumshft_dly_ff, :se]
  port :tr2iloopa1_frm_accumshft_dly_ff_si => [:tr2iloopa1_frm_accumshft_dly_ff, :si]

  instance :tr2iloopa1_frm_idle_ff, DffrS246, SIZE: 1
  port :tr2iloopa1_frm_idle => [:tr2iloopa1_frm_idle_ff, :din]
  port :rclk => [:tr2iloopa1_frm_idle_ff, :clk]
  port :state_reset => [:tr2iloopa1_frm_idle_ff, :rst]
  port [:tr2iloopa1_frm_idle_ff, :q] => :tr2iloopa1_frm_idle_dly
  port :se => [:tr2iloopa1_frm_idle_ff, :se]
  port :tr2iloopa1_frm_idle_ff_si => [:tr2iloopa1_frm_idle_ff, :si]

  instance :cur_iloopa1_state_dly_ff, DffrS246, SIZE: 1
  port :cur_iloopa1_state => [:cur_iloopa1_state_dly_ff, :din]
  port :rclk => [:cur_iloopa1_state_dly_ff, :clk]
  port :state_reset => [:cur_iloopa1_state_dly_ff, :rst]
  port [:cur_iloopa1_state_dly_ff, :q] => :cur_iloopa1_state_dly
  port :se => [:cur_iloopa1_state_dly_ff, :se]
  port :cur_iloopa1_state_dly_ff_si => [:cur_iloopa1_state_dly_ff, :si]

  instance :tr2jloopm_frm_ijloopa_dly_ff, DffrS246, SIZE: 1
  port :tr2jloopm_frm_ijloopa => [:tr2jloopm_frm_ijloopa_dly_ff, :din]
  port :rclk => [:tr2jloopm_frm_ijloopa_dly_ff, :clk]
  port :state_reset => [:tr2jloopm_frm_ijloopa_dly_ff, :rst]
  port [:tr2jloopm_frm_ijloopa_dly_ff, :q] => :tr2jloopm_frm_ijloopa_dly
  port :se => [:tr2jloopm_frm_ijloopa_dly_ff, :se]
  port :tr2jloopm_frm_ijloopa_dly_ff_si => [:tr2jloopm_frm_ijloopa_dly_ff, :si]

  instance :tr2jloopm_frm_iloopa_dly_ff, DffrS246, SIZE: 1
  port :tr2jloopm_frm_iloopa => [:tr2jloopm_frm_iloopa_dly_ff, :din]
  port :rclk => [:tr2jloopm_frm_iloopa_dly_ff, :clk]
  port :state_reset => [:tr2jloopm_frm_iloopa_dly_ff, :rst]
  port [:tr2jloopm_frm_iloopa_dly_ff, :q] => :tr2jloopm_frm_iloopa_dly
  port :se => [:tr2jloopm_frm_iloopa_dly_ff, :se]
  port :tr2jloopm_frm_iloopa_dly_ff_si => [:tr2jloopm_frm_iloopa_dly_ff, :si]

  instance :tr2nprime_frm_jloopn_dly_ff, DffrS246, SIZE: 1
  port :tr2nprime_frm_jloopn => [:tr2nprime_frm_jloopn_dly_ff, :din]
  port :rclk => [:tr2nprime_frm_jloopn_dly_ff, :clk]
  port :state_reset => [:tr2nprime_frm_jloopn_dly_ff, :rst]
  port [:tr2nprime_frm_jloopn_dly_ff, :q] => :tr2nprime_frm_jloopn_dly
  port :se => [:tr2nprime_frm_jloopn_dly_ff, :se]
  port :tr2nprime_frm_jloopn_dly_ff_si => [:tr2nprime_frm_jloopn_dly_ff, :si]

  instance :tr2mwrite_frm_accumshft_ff, DffrS246, SIZE: 1
  port :tr2mwrite_frm_accumshft_pre => [:tr2mwrite_frm_accumshft_ff, :din]
  port :rclk => [:tr2mwrite_frm_accumshft_ff, :clk]
  port :state_reset => [:tr2mwrite_frm_accumshft_ff, :rst]
  port [:tr2mwrite_frm_accumshft_ff, :q] => :tr2mwrite_frm_accumshft
  port :se => [:tr2mwrite_frm_accumshft_ff, :se]
  port :tr2mwrite_frm_accumshft_ff_si => [:tr2mwrite_frm_accumshft_ff, :si]

  instance :memwen_dly_ff, DffS0, SIZE: 1
  port :spu_maaeqb_incr_iptr => [:memwen_dly_ff, :din]
  port :rclk => [:memwen_dly_ff, :clk]
  port [:memwen_dly_ff, :q] => :spu_maaeqb_memwen
  port :se => [:memwen_dly_ff, :se]
  port :memwen_dly_ff_si => [:memwen_dly_ff, :si]

  instance :cur_accumshft_pulse_ff, DffS0, SIZE: 1
  port :cur_accumshft_state => [:cur_accumshft_pulse_ff, :din]
  port :rclk => [:cur_accumshft_pulse_ff, :clk]
  port [:cur_accumshft_pulse_ff, :q] => :cur_accumshft_q
  port :se => [:cur_accumshft_pulse_ff, :se]
  port :cur_accumshft_pulse_ff_si => [:cur_accumshft_pulse_ff, :si]

  instance :spu_maaeqb_mul_req_vld_ff, DffrS246, SIZE: 1
  port :spu_maaeqb_mul_req_vld_pre => [:spu_maaeqb_mul_req_vld_ff, :din]
  port :rclk => [:spu_maaeqb_mul_req_vld_ff, :clk]
  port :state_reset => [:spu_maaeqb_mul_req_vld_ff, :rst]
  port [:spu_maaeqb_mul_req_vld_ff, :q] => :spu_maaeqb_mul_req_vld
  port :se => [:spu_maaeqb_mul_req_vld_ff, :se]
  port :spu_maaeqb_mul_req_vld_ff_si => [:spu_maaeqb_mul_req_vld_ff, :si]

  instance :oprnd2_wen_ff, DffS0, SIZE: 1
  port :oprnd2_sel => [:oprnd2_wen_ff, :din]
  port :rclk => [:oprnd2_wen_ff, :clk]
  port [:oprnd2_wen_ff, :q] => :oprnd2_sel_q
  port :se => [:oprnd2_wen_ff, :se]
  port :oprnd2_wen_ff_si => [:oprnd2_wen_ff, :si]

  instance :spu_maaeqb_memrd4op1_ff, DffS0, SIZE: 1
  port :spu_maaeqb_memrd4op1 => [:spu_maaeqb_memrd4op1_ff, :din]
  port :rclk => [:spu_maaeqb_memrd4op1_ff, :clk]
  port [:spu_maaeqb_memrd4op1_ff, :q] => :spu_maaeqb_memrd4op1_q
  port :se => [:spu_maaeqb_memrd4op1_ff, :se]
  port :spu_maaeqb_memrd4op1_ff_si => [:spu_maaeqb_memrd4op1_ff, :si]

  behavior do
    local_stxa_abort <= (nxt_mwrite_state & spu_mactl_stxa_force_abort)
    state_reset <= ((reset | spu_mactl_kill_op) | local_stxa_abort)
    tr2mwrite_frm_jloopn <= (((cur_jloopn_state & mul_spu_ack) & spu_maaddr_halfpnt_set) & spu_maaddr_jequlen)
    mul_result_c0 <= ((cur_nprime_state & mul_spu_ack) | tr2mwrite_frm_jloopn)
    tr2idle_frm_accumshft <= ((cur_accumshft_state & spu_maaddr_iequtwolenplus2) & mul_spu_shf_ack)
    spu_maaeqb_mul_done_pre <= tr2idle_frm_accumshft
    spu_maaeqb_mul_done <= (spu_maaeqb_mul_done_q | local_stxa_abort)
    spu_maaeqb_rst_iptr <= tr2idle_frm_accumshft
    mulop_start <= (((spu_mactl_iss_pulse_dly & spu_mactl_mulop) & spu_maaddr_aequb_q) | spu_maexp_start_mulred_aequb)
    spu_maaeqb_mul_areg_rst <= mulop_start
    nxt_idle_state <= ((state_reset | tr2idle_frm_accumshft) | (cur_idle_state & (~mulop_start)))
    tr2jloopa_frm_ijloopa <= ((cur_ijloopa_state & mul_spu_ack) & (~spu_maaddr_jequiminus1rshft))
    _tr2jloopa_frm_accumshft_1 = (((cur_accumshft_state & (~spu_maaddr_iequtwolenplus2)) & (~spu_maaddr_iequtwolenplus1)) & (~spu_maaddr_iequtwolen))
    tr2jloopa_frm_accumshft <= (_tr2jloopa_frm_accumshft_1 & mul_spu_shf_ack)
    nxt_jloopa_state <= (tr2jloopa_frm_ijloopa | tr2jloopa_frm_accumshft_dly)
    spu_maaeqb_rd_aj <= ((cur_ijloopa_state & (~spu_maaddr_jequiminus1rshft)) | tr2jloopa_frm_accumshft_dly)
    nxt_ijloopa_state <= (cur_jloopa_state | (cur_ijloopa_state & (~mul_spu_ack)))
    spu_maaeqb_a_leftshft <= cur_ijloopa_state
    spu_maaeqb_rd_aiminusj <= cur_jloopa_state
    tr2iloopa1_frm_ijloopa <= (((cur_ijloopa_state & mul_spu_ack) & spu_maaddr_ieven) & spu_maaddr_jequiminus1rshft)
    tr2iloopa1_frm_accumshft <= (((spu_maaddr_ieven & cur_accumshft_state) & mul_spu_shf_ack) & (spu_maaddr_iequtwolenplus1 | spu_maaddr_iequtwolen))
    tr2iloopa1_frm_idle <= (cur_idle_state & mulop_start)
    nxt_iloopa1_state <= ((tr2iloopa1_frm_accumshft_dly | tr2iloopa1_frm_ijloopa) | tr2iloopa1_frm_idle_dly)
    nxt_iloopa_state <= (cur_iloopa1_state_dly | (cur_iloopa_state & (~mul_spu_ack)))
    _spu_maaeqb_rd_ai_2 = (((cur_ijloopa_state & spu_maaddr_ieven) & spu_maaddr_jequiminus1rshft) | tr2iloopa1_frm_idle_dly)
    spu_maaeqb_rd_ai <= ((_spu_maaeqb_rd_ai_2 | tr2iloopa1_frm_accumshft_dly) | cur_iloopa1_state_dly)
    tr2jloopm_frm_ijloopa <= (((cur_ijloopa_state & mul_spu_ack) & (~spu_maaddr_ieven)) & spu_maaddr_jequiminus1rshft)
    tr2jloopm_frm_iloopa <= ((cur_iloopa_state & mul_spu_ack) & (~spu_maaddr_ieq0))
    _tr2jloopm_frm_jloopn_3 = (((~spu_maaddr_jequiminus1) & (~spu_maaddr_halfpnt_set)) | ((~spu_maaddr_jequlen) & spu_maaddr_halfpnt_set))
    tr2jloopm_frm_jloopn <= ((cur_jloopn_state & mul_spu_ack) & _tr2jloopm_frm_jloopn_3)
    nxt_jloopm_state <= ((tr2jloopm_frm_jloopn | tr2jloopm_frm_ijloopa_dly) | tr2jloopm_frm_iloopa_dly)
    spu_maaeqb_rd_mj <= ((tr2jloopm_frm_ijloopa_dly | tr2jloopm_frm_iloopa_dly) | (cur_jloopn_state & _tr2jloopm_frm_jloopn_3))
    nxt_jloopn_state <= (cur_jloopm_state | (cur_jloopn_state & (~mul_spu_ack)))
    spu_maaeqb_jjptr_wen <= (cur_jloopa_state | cur_jloopm_state)
    spu_maaeqb_incr_jptr <= (tr2jloopa_frm_ijloopa | tr2jloopm_frm_jloopn)
    spu_maaeqb_jjptr_sel <= (cur_ijloopa_state | cur_jloopn_state)
    spu_maaeqb_rd_niminusj <= cur_jloopm_state
    tr2nprime_frm_jloopn <= (((cur_jloopn_state & mul_spu_ack) & spu_maaddr_jequiminus1) & (~spu_maaddr_halfpnt_set))
    tr2nprime_frm_iloopa <= ((cur_iloopa_state & mul_spu_ack) & spu_maaddr_ieq0)
    nxt_nprime_state <= ((tr2nprime_frm_jloopn | tr2nprime_frm_iloopa) | (cur_nprime_state & (~mul_spu_ack)))
    tr2mwrite_frm_accumshft_pre <= ((cur_accumshft_state & mul_spu_shf_ack) & spu_maaddr_iequtwolenplus1)
    nxt_mwrite_state <= (tr2mwrite_frm_accumshft | mul_result_c5)
    spu_maaeqb_wr_mi_oprnd2_wenbyp <= (nxt_mwrite_state & (~spu_maaddr_halfpnt_set))
    spu_maaeqb_wr_miminuslenminus1_oprnd2_wenbyp <= (nxt_mwrite_state & spu_maaddr_halfpnt_set)
    nxt_iloopn_state <= ((cur_mwrite_state & (~spu_maaddr_halfpnt_set)) | (cur_iloopn_state & (~mul_spu_ack)))
    spu_maaeqb_rd_n0 <= cur_mwrite_state
    tr2accumshft_frm_mwrite <= (cur_mwrite_state & spu_maaddr_halfpnt_set)
    tr2accumshft_frm_iloopn <= (cur_iloopn_state & mul_spu_ack)
    nxt_accumshft_state <= ((tr2accumshft_frm_mwrite | tr2accumshft_frm_iloopn) | (cur_accumshft_state & (~mul_spu_shf_ack)))
    spu_maaeqb_incr_iptr <= (tr2accumshft_frm_mwrite | tr2accumshft_frm_iloopn)
    spu_maaeqb_wr_mi <= (spu_maaeqb_memwen & (~spu_maaddr_halfpnt_set))
    spu_maaeqb_wr_miminuslenminus1 <= (spu_maaeqb_memwen & spu_maaddr_halfpnt_set)
    cur_accumshft_pulse <= ((~cur_accumshft_q) & cur_accumshft_state)
    _spu_maaeqb_rst_jptr_4 = (((cur_accumshft_pulse & spu_maaddr_halfpnt_set) & (~spu_maaddr_iequtwolenplus2)) & (~spu_maaddr_iequtwolenplus1))
    spu_maaeqb_rst_jptr <= ((((mulop_start | tr2nprime_frm_jloopn_dly) | tr2jloopm_frm_ijloopa) | tr2iloopa1_frm_ijloopa) | _spu_maaeqb_rst_jptr_4)
    _spu_maaeqb_memren_5 = ((((spu_maaeqb_rd_aj | spu_maaeqb_rd_aiminusj) | spu_maaeqb_rd_mj) | spu_maaeqb_rd_niminusj) | spu_maaeqb_rd_ai)
    spu_maaeqb_memren <= (_spu_maaeqb_memren_5 | spu_maaeqb_rd_n0)
    spu_maaeqb_a_rd_oprnd_sel <= (((spu_maaeqb_rd_aj | spu_maaeqb_rd_ai) | spu_maaeqb_rd_aiminusj) & (~spu_mactl_expop))
    spu_maaeqb_ax_rd_oprnd_sel <= (((spu_maaeqb_rd_aj | spu_maaeqb_rd_ai) | spu_maaeqb_rd_aiminusj) & spu_mactl_expop)
    spu_maaeqb_m_rd_oprnd_sel <= (spu_maaeqb_rd_mj & (~spu_mactl_expop))
    spu_maaeqb_me_rd_oprnd_sel <= (spu_maaeqb_rd_mj & spu_mactl_expop)
    spu_maaeqb_n_rd_oprnd_sel <= ((spu_maaeqb_rd_niminusj & (~spu_maaeqb_rd_mj)) | spu_maaeqb_rd_n0)
    spu_maaeqb_m_wr_oprnd_sel <= ((spu_maaeqb_wr_mi | spu_maaeqb_wr_miminuslenminus1) & (~spu_mactl_expop))
    spu_maaeqb_me_wr_oprnd_sel <= ((spu_maaeqb_wr_mi | spu_maaeqb_wr_miminuslenminus1) & spu_mactl_expop)
    spu_maaeqb_m_wr_oprnd2_wen <= ((spu_maaeqb_wr_mi_oprnd2_wenbyp | spu_maaeqb_wr_miminuslenminus1_oprnd2_wenbyp) & (~spu_mactl_expop))
    spu_maaeqb_me_wr_oprnd2_wen <= ((spu_maaeqb_wr_mi_oprnd2_wenbyp | spu_maaeqb_wr_miminuslenminus1_oprnd2_wenbyp) & spu_mactl_expop)
    spu_maaeqb_iminus1_ptr_sel <= spu_maaeqb_wr_mi
    spu_maaeqb_j_ptr_sel <= (spu_maaeqb_rd_aj | spu_maaeqb_rd_mj)
    spu_maaeqb_iminusj_ptr_sel <= ((spu_maaeqb_rd_aiminusj | spu_maaeqb_rd_niminusj) & (~(spu_maaeqb_rd_aj | spu_maaeqb_rd_mj)))
    spu_maaeqb_iminuslenminus1_sel <= spu_maaeqb_wr_miminuslenminus1
    spu_maaeqb_irshft_sel <= spu_maaeqb_rd_ai
    spu_maaeqb_mul_req_vld_pre <= ((((nxt_ijloopa_state | nxt_jloopn_state) | nxt_nprime_state) | nxt_iloopn_state) | nxt_iloopa_state)
    spu_maaeqb_mul_areg_shf <= cur_accumshft_state
    oprnd2_sel <= ((nxt_jloopa_state | nxt_iloopa1_state) | nxt_jloopm_state)
    spu_maaeqb_oprnd2_wen <= ((oprnd2_sel_q | spu_maaeqb_m_wr_oprnd2_wen) | spu_maaeqb_me_wr_oprnd2_wen)
    spu_maaeqb_oprnd2_bypass <= (spu_maaeqb_m_wr_oprnd2_wen | spu_maaeqb_me_wr_oprnd2_wen)
    spu_maaeqb_mul_acc <= (spu_maaeqb_mul_req_vld & (~cur_nprime_state))
    spu_maaeqb_memrd4op1 <= (((spu_maaeqb_rd_aiminusj | cur_iloopa1_state_dly) | spu_maaeqb_rd_niminusj) | spu_maaeqb_rd_n0)
    spu_maaeqb_oprnd1_wen <= spu_maaeqb_memrd4op1_q
    idle_state_ff_si <= lit(0, width: 1)
    jloopa_state_ff_si <= lit(0, width: 1)
    ijloopa_state_ff_si <= lit(0, width: 1)
    jloopn_state_ff_si <= lit(0, width: 1)
    jloopm_state_ff_si <= lit(0, width: 1)
    iloopa1_state_ff_si <= lit(0, width: 1)
    iloopa_state_ff_si <= lit(0, width: 1)
    nprime_state_ff_si <= lit(0, width: 1)
    mwrite_state_ff_si <= lit(0, width: 1)
    iloopn_state_ff_si <= lit(0, width: 1)
    accumshft_state_ff_si <= lit(0, width: 1)
    spu_maaddr_aequb_ff_si <= lit(0, width: 1)
    mul_res_ff_din <= cat(mul_result_c0, mul_result_c1, mul_result_c2, mul_result_c3, mul_result_c4)
    mul_result_c5 <= mul_res_ff_q[0]
    mul_result_c4 <= mul_res_ff_q[1]
    mul_result_c3 <= mul_res_ff_q[2]
    mul_result_c2 <= mul_res_ff_q[3]
    mul_result_c1 <= mul_res_ff_q[4]
    mul_res_ff_si <= lit(0, width: 5)
    muldone_dly_ff_si <= lit(0, width: 1)
    tr2jloopa_frm_accumshft_dly_ff_si <= lit(0, width: 1)
    tr2iloopa1_frm_accumshft_dly_ff_si <= lit(0, width: 1)
    tr2iloopa1_frm_idle_ff_si <= lit(0, width: 1)
    cur_iloopa1_state_dly_ff_si <= lit(0, width: 1)
    tr2jloopm_frm_ijloopa_dly_ff_si <= lit(0, width: 1)
    tr2jloopm_frm_iloopa_dly_ff_si <= lit(0, width: 1)
    tr2nprime_frm_jloopn_dly_ff_si <= lit(0, width: 1)
    tr2mwrite_frm_accumshft_ff_si <= lit(0, width: 1)
    memwen_dly_ff_si <= lit(0, width: 1)
    cur_accumshft_pulse_ff_si <= lit(0, width: 1)
    spu_maaeqb_mul_req_vld_ff_si <= lit(0, width: 1)
    oprnd2_wen_ff_si <= lit(0, width: 1)
    spu_maaeqb_memrd4op1_ff_si <= lit(0, width: 1)
    spu_maaeqb_oprnd1_mxsel_0_0 <= ((~cur_nprime_state) & (~spu_maaeqb_memrd4op1_q))
    spu_maaeqb_oprnd1_mxsel_1_1 <= ((~cur_nprime_state) & spu_maaeqb_memrd4op1_q)
    spu_maaeqb_oprnd1_mxsel <= cat(spu_maaeqb_oprnd1_mxsel_1_1, spu_maaeqb_oprnd1_mxsel_0_0)
  end
end
