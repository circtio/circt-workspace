# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_mared.v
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

# design/sys/iop/sparc/spu/rtl/spu_mared.v:27 (fixed configuration)
class SpuMared < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_mared"
  end

  output :spu_mared_data_sel_l, width: 4
  output :spu_mared_j_ptr_sel
  output :spu_mared_nm_rd_oprnd_sel
  output :spu_mared_m_rd_oprnd_sel
  output :spu_mared_me_rd_oprnd_sel
  output :spu_mared_x_wr_oprnd_sel
  output :spu_mared_xe_wr_oprnd_sel
  output :spu_mared_nr_rd_oprnd_sel
  output :spu_mared_a_rd_oprnd_sel
  output :spu_mared_r_wr_oprnd_sel
  output :spu_mared_update_jptr
  output :spu_mared_rst_jptr
  output :spu_mared_maxlen_wen
  output :spu_mared_rdn_wen
  output :spu_mared_oprnd2_wen
  output :spu_mared_memren
  output :spu_mared_memwen
  output :spu_mared_cin_set_4sub
  output :spu_mared_cin_oprnd_sub_mod
  output :spu_mared_done_set
  output :spu_mared_start_wen
  output :spu_mared_start_sel
  output :spu_mared_red_done
  output :spu_mared_update_redwr_jptr
  output :spu_mared_jjptr_wen
  output :spu_mared_not_idle
  input :mul_data_out_0
  input :spu_madp_m_eq_n
  input :spu_madp_m_lt_n
  input :spu_mactl_expop
  input :spu_mactl_mulop
  input :spu_mactl_redop
  input :spu_mamul_mul_done
  input :spu_mactl_iss_pulse_dly
  input :spu_maaddr_jptr_eqz
  input :spu_maaddr_len_eqmax
  input :spu_mast_stbuf_wen
  input :spu_madp_cout_oprnd_sub_mod
  input :spu_mactl_kill_op
  input :spu_mactl_stxa_force_abort
  input :se
  input :reset
  input :rclk

  wire :m_gt_n_rst
  wire :m_gt_n_set
  wire :m_lt_n_rst
  wire :m_lt_n_set
  wire :start_op
  wire :tr2idle_frm_wr0tox
  wire :tr2idle_frm_wrmtox
  wire :tr2idle_frm_wrstox
  wire :tr2rdm_frm_wr0tox
  wire :tr2rdm_frm_saveptrs
  wire :dly_saveptrs_state
  wire :tr2rdm_frm_wrstox
  wire :tr2rdm_frm_wrmtox
  wire :start_mtox_from_msw
  wire :local_stxa_abort
  wire :cur_rdm_state
  wire :state_reset
  wire :spu_mared_done_wen
  wire :spu_mared_done_rst
  wire :nxt_idle_state
  wire :cur_idle_state
  wire :nxt_rdm_state
  wire :nxt_rdmdly_state
  wire :cur_rdmdly_state
  wire :nxt_rdn_state
  wire :cur_rdn_state
  wire :nxt_cmpsub_state
  wire :cur_cmpsub_state
  wire :nxt_wr0tox_state
  wire :cur_wr0tox_state
  wire :nxt_wrmtox_state
  wire :cur_wrmtox_state
  wire :nxt_wrstox_state
  wire :cur_wrstox_state
  wire :nxt_saveptrs_state
  wire :cur_saveptrs_state
  wire :nxt_submn_state
  wire :cur_submn_state
  wire :m_gt_n_q
  wire :m_lt_n_q
  wire :spu_mared_m_eq_n
  wire :spu_mared_m_lt_n
  wire :mamulred_op_rst
  wire :spu_mamul_mul_done_qual
  wire :mamulred_op_set
  wire :mulred_start
  wire :mamulred_op_q
  wire :mulred_start_q
  wire :mared_start_p1
  wire :mared_start_p1_q
  wire :mared_start_q
  wire :spu_mared_red_done_pre
  wire :spu_mared_red_done_dly1
  wire :spu_mared_red_done_dly2
  wire :twodly_saveptrs_state
  wire :nxt_wr0tox_state_dly1
  wire :nxt_wr0tox_state_dly2
  wire :nxt_wr0tox_state_dly3
  wire :nxt_wrstox_state_dly1
  wire :nxt_wrstox_state_dly2
  wire :nxt_wrstox_state_dly3
  wire :nxt_wrmtox_state_dly1
  wire :nxt_wrmtox_state_dly2
  wire :spu_mared_start_wen_dly
  wire :spu_mared_start_wen_dly2
  wire :spu_mared_rst_jptr_dly
  wire :spu_mared_rst_jptr_dly2
  wire :spu_mared_memwen_dly
  wire :spu_mared_data_sel, width: 4
  wire :sel_cout_frm_prev_stage
  wire :spu_mared_cin_oprnd_sub_mod_pre
  wire :dly_cur_wrstox_state
  wire :cin_cout_wen
  wire :spu_mared_cin_oprnd_sub_mod_q
  wire :force_cin_to_zero
  wire :force_cin_to_zero_q
  wire :spu_mared_done_ff_din
  wire :spu_mared_done_ff_si
  wire :idle_state_ff_si
  wire :rdm_state_ff_si
  wire :rdmdly_state_ff_si
  wire :rdn_state_ff_si
  wire :cmpsub_state_ff_si
  wire :wr0tox_state_ff_si
  wire :wrmtox_state_ff_si
  wire :wrstox_state_ff_si
  wire :saveptrs_state_ff_si
  wire :submn_state_ff_si
  wire :mamulred_op_ff_din
  wire :mamulred_op_ff_si
  wire :m_gt_n_ff_din
  wire :m_gt_n_ff_si
  wire :m_lt_n_ff_din
  wire :m_lt_n_ff_si
  wire :dly_start_mulred_ff_si
  wire :dly_start_red_ff_din, width: 2
  wire :dly_start_red_ff_q, width: 2
  wire :dly_start_red_ff_si, width: 2
  wire :spu_mared_red_done_ff_din, width: 2
  wire :spu_mared_red_done_ff_q, width: 2
  wire :spu_mared_red_done_ff_si, width: 2
  wire :dly_saveptrs_ff_si
  wire :twodly_saveptrs_ff_si
  wire :nxt_wr0tox_state_ff_din, width: 3
  wire :nxt_wr0tox_state_ff_q, width: 3
  wire :nxt_wr0tox_state_ff_si, width: 3
  wire :nxt_wrstox_state_ff_din, width: 3
  wire :nxt_wrstox_state_ff_q, width: 3
  wire :nxt_wrstox_state_ff_si, width: 3
  wire :nxt_wrmtox_state_ff_din, width: 2
  wire :nxt_wrmtox_state_ff_q, width: 2
  wire :nxt_wrmtox_state_ff_si, width: 2
  wire :spu_mared_start_wen_ff_din, width: 2
  wire :spu_mared_start_wen_ff_q, width: 2
  wire :spu_mared_start_wen_ff_si, width: 2
  wire :spu_mared_rst_jptr_ff_din, width: 2
  wire :spu_mared_rst_jptr_ff_q, width: 2
  wire :spu_mared_rst_jptr_ff_si, width: 2
  wire :spu_mared_memwen_ff_si
  wire :cin_sel_mux_in0
  wire :cin_sel_mux_in1
  wire :cin_sel_mux_sel0
  wire :cin_sel_mux_sel1
  wire :cin_cout_ff_si
  wire :force_cin_to_zero_ff_si
  wire :dly_cur_wrstox_state_ff_si
  wire :spu_mared_data_sel_0_0
  wire :spu_mared_data_sel_1_1
  wire :spu_mared_data_sel_2_2
  wire :spu_mared_data_sel_3_3

  instance :spu_mared_done_ff, DffreS107, SIZE: 1
  port :spu_mared_done_ff_din => [:spu_mared_done_ff, :din]
  port :spu_mared_done_rst => [:spu_mared_done_ff, :rst]
  port :spu_mared_done_wen => [:spu_mared_done_ff, :en]
  port :rclk => [:spu_mared_done_ff, :clk]
  port [:spu_mared_done_ff, :q] => :spu_mared_done_set
  port :se => [:spu_mared_done_ff, :se]
  port :spu_mared_done_ff_si => [:spu_mared_done_ff, :si]

  instance :idle_state_ff, DffS0, SIZE: 1
  port :nxt_idle_state => [:idle_state_ff, :din]
  port :rclk => [:idle_state_ff, :clk]
  port [:idle_state_ff, :q] => :cur_idle_state
  port :se => [:idle_state_ff, :se]
  port :idle_state_ff_si => [:idle_state_ff, :si]

  instance :rdm_state_ff, DffrS246, SIZE: 1
  port :nxt_rdm_state => [:rdm_state_ff, :din]
  port :rclk => [:rdm_state_ff, :clk]
  port :state_reset => [:rdm_state_ff, :rst]
  port [:rdm_state_ff, :q] => :cur_rdm_state
  port :se => [:rdm_state_ff, :se]
  port :rdm_state_ff_si => [:rdm_state_ff, :si]

  instance :rdmdly_state_ff, DffrS246, SIZE: 1
  port :nxt_rdmdly_state => [:rdmdly_state_ff, :din]
  port :rclk => [:rdmdly_state_ff, :clk]
  port :state_reset => [:rdmdly_state_ff, :rst]
  port [:rdmdly_state_ff, :q] => :cur_rdmdly_state
  port :se => [:rdmdly_state_ff, :se]
  port :rdmdly_state_ff_si => [:rdmdly_state_ff, :si]

  instance :rdn_state_ff, DffrS246, SIZE: 1
  port :nxt_rdn_state => [:rdn_state_ff, :din]
  port :rclk => [:rdn_state_ff, :clk]
  port :state_reset => [:rdn_state_ff, :rst]
  port [:rdn_state_ff, :q] => :cur_rdn_state
  port :se => [:rdn_state_ff, :se]
  port :rdn_state_ff_si => [:rdn_state_ff, :si]

  instance :cmpsub_state_ff, DffrS246, SIZE: 1
  port :nxt_cmpsub_state => [:cmpsub_state_ff, :din]
  port :rclk => [:cmpsub_state_ff, :clk]
  port :state_reset => [:cmpsub_state_ff, :rst]
  port [:cmpsub_state_ff, :q] => :cur_cmpsub_state
  port :se => [:cmpsub_state_ff, :se]
  port :cmpsub_state_ff_si => [:cmpsub_state_ff, :si]

  instance :wr0tox_state_ff, DffrS246, SIZE: 1
  port :nxt_wr0tox_state => [:wr0tox_state_ff, :din]
  port :rclk => [:wr0tox_state_ff, :clk]
  port :state_reset => [:wr0tox_state_ff, :rst]
  port [:wr0tox_state_ff, :q] => :cur_wr0tox_state
  port :se => [:wr0tox_state_ff, :se]
  port :wr0tox_state_ff_si => [:wr0tox_state_ff, :si]

  instance :wrmtox_state_ff, DffrS246, SIZE: 1
  port :nxt_wrmtox_state => [:wrmtox_state_ff, :din]
  port :rclk => [:wrmtox_state_ff, :clk]
  port :state_reset => [:wrmtox_state_ff, :rst]
  port [:wrmtox_state_ff, :q] => :cur_wrmtox_state
  port :se => [:wrmtox_state_ff, :se]
  port :wrmtox_state_ff_si => [:wrmtox_state_ff, :si]

  instance :wrstox_state_ff, DffrS246, SIZE: 1
  port :nxt_wrstox_state => [:wrstox_state_ff, :din]
  port :rclk => [:wrstox_state_ff, :clk]
  port :state_reset => [:wrstox_state_ff, :rst]
  port [:wrstox_state_ff, :q] => :cur_wrstox_state
  port :se => [:wrstox_state_ff, :se]
  port :wrstox_state_ff_si => [:wrstox_state_ff, :si]

  instance :saveptrs_state_ff, DffrS246, SIZE: 1
  port :nxt_saveptrs_state => [:saveptrs_state_ff, :din]
  port :rclk => [:saveptrs_state_ff, :clk]
  port :state_reset => [:saveptrs_state_ff, :rst]
  port [:saveptrs_state_ff, :q] => :cur_saveptrs_state
  port :se => [:saveptrs_state_ff, :se]
  port :saveptrs_state_ff_si => [:saveptrs_state_ff, :si]

  instance :submn_state_ff, DffrS246, SIZE: 1
  port :nxt_submn_state => [:submn_state_ff, :din]
  port :rclk => [:submn_state_ff, :clk]
  port :state_reset => [:submn_state_ff, :rst]
  port [:submn_state_ff, :q] => :cur_submn_state
  port :se => [:submn_state_ff, :se]
  port :submn_state_ff_si => [:submn_state_ff, :si]

  instance :mamulred_op_ff, DffreS107, SIZE: 1
  port :mamulred_op_ff_din => [:mamulred_op_ff, :din]
  port :mamulred_op_rst => [:mamulred_op_ff, :rst]
  port :mamulred_op_set => [:mamulred_op_ff, :en]
  port :rclk => [:mamulred_op_ff, :clk]
  port [:mamulred_op_ff, :q] => :mamulred_op_q
  port :se => [:mamulred_op_ff, :se]
  port :mamulred_op_ff_si => [:mamulred_op_ff, :si]

  instance :m_gt_n_ff, DffreS107, SIZE: 1
  port :m_gt_n_ff_din => [:m_gt_n_ff, :din]
  port :m_gt_n_rst => [:m_gt_n_ff, :rst]
  port :m_gt_n_set => [:m_gt_n_ff, :en]
  port :rclk => [:m_gt_n_ff, :clk]
  port [:m_gt_n_ff, :q] => :m_gt_n_q
  port :se => [:m_gt_n_ff, :se]
  port :m_gt_n_ff_si => [:m_gt_n_ff, :si]

  instance :m_lt_n_ff, DffreS107, SIZE: 1
  port :m_lt_n_ff_din => [:m_lt_n_ff, :din]
  port :m_lt_n_rst => [:m_lt_n_ff, :rst]
  port :m_lt_n_set => [:m_lt_n_ff, :en]
  port :rclk => [:m_lt_n_ff, :clk]
  port [:m_lt_n_ff, :q] => :m_lt_n_q
  port :se => [:m_lt_n_ff, :se]
  port :m_lt_n_ff_si => [:m_lt_n_ff, :si]

  instance :dly_start_mulred_ff, DffS0, SIZE: 1
  port :mulred_start => [:dly_start_mulred_ff, :din]
  port :rclk => [:dly_start_mulred_ff, :clk]
  port [:dly_start_mulred_ff, :q] => :mulred_start_q
  port :se => [:dly_start_mulred_ff, :se]
  port :dly_start_mulred_ff_si => [:dly_start_mulred_ff, :si]

  instance :dly_start_red_ff, DffS76, SIZE: 2
  port :dly_start_red_ff_din => [:dly_start_red_ff, :din]
  port :rclk => [:dly_start_red_ff, :clk]
  port [:dly_start_red_ff, :q] => :dly_start_red_ff_q
  port :se => [:dly_start_red_ff, :se]
  port :dly_start_red_ff_si => [:dly_start_red_ff, :si]

  instance :spu_mared_red_done_ff, DffrS353, SIZE: 2
  port :spu_mared_red_done_ff_din => [:spu_mared_red_done_ff, :din]
  port :rclk => [:spu_mared_red_done_ff, :clk]
  port :state_reset => [:spu_mared_red_done_ff, :rst]
  port [:spu_mared_red_done_ff, :q] => :spu_mared_red_done_ff_q
  port :se => [:spu_mared_red_done_ff, :se]
  port :spu_mared_red_done_ff_si => [:spu_mared_red_done_ff, :si]

  instance :dly_saveptrs_ff, DffrS246, SIZE: 1
  port :cur_saveptrs_state => [:dly_saveptrs_ff, :din]
  port :rclk => [:dly_saveptrs_ff, :clk]
  port :state_reset => [:dly_saveptrs_ff, :rst]
  port [:dly_saveptrs_ff, :q] => :dly_saveptrs_state
  port :se => [:dly_saveptrs_ff, :se]
  port :dly_saveptrs_ff_si => [:dly_saveptrs_ff, :si]

  instance :twodly_saveptrs_ff, DffrS246, SIZE: 1
  port :dly_saveptrs_state => [:twodly_saveptrs_ff, :din]
  port :rclk => [:twodly_saveptrs_ff, :clk]
  port :state_reset => [:twodly_saveptrs_ff, :rst]
  port [:twodly_saveptrs_ff, :q] => :twodly_saveptrs_state
  port :se => [:twodly_saveptrs_ff, :se]
  port :twodly_saveptrs_ff_si => [:twodly_saveptrs_ff, :si]

  instance :nxt_wr0tox_state_ff, DffS67, SIZE: 3
  port :nxt_wr0tox_state_ff_din => [:nxt_wr0tox_state_ff, :din]
  port :rclk => [:nxt_wr0tox_state_ff, :clk]
  port [:nxt_wr0tox_state_ff, :q] => :nxt_wr0tox_state_ff_q
  port :se => [:nxt_wr0tox_state_ff, :se]
  port :nxt_wr0tox_state_ff_si => [:nxt_wr0tox_state_ff, :si]

  instance :nxt_wrstox_state_ff, DffS67, SIZE: 3
  port :nxt_wrstox_state_ff_din => [:nxt_wrstox_state_ff, :din]
  port :rclk => [:nxt_wrstox_state_ff, :clk]
  port [:nxt_wrstox_state_ff, :q] => :nxt_wrstox_state_ff_q
  port :se => [:nxt_wrstox_state_ff, :se]
  port :nxt_wrstox_state_ff_si => [:nxt_wrstox_state_ff, :si]

  instance :nxt_wrmtox_state_ff, DffS76, SIZE: 2
  port :nxt_wrmtox_state_ff_din => [:nxt_wrmtox_state_ff, :din]
  port :rclk => [:nxt_wrmtox_state_ff, :clk]
  port [:nxt_wrmtox_state_ff, :q] => :nxt_wrmtox_state_ff_q
  port :se => [:nxt_wrmtox_state_ff, :se]
  port :nxt_wrmtox_state_ff_si => [:nxt_wrmtox_state_ff, :si]

  instance :spu_mared_start_wen_ff, DffS76, SIZE: 2
  port :spu_mared_start_wen_ff_din => [:spu_mared_start_wen_ff, :din]
  port :rclk => [:spu_mared_start_wen_ff, :clk]
  port [:spu_mared_start_wen_ff, :q] => :spu_mared_start_wen_ff_q
  port :se => [:spu_mared_start_wen_ff, :se]
  port :spu_mared_start_wen_ff_si => [:spu_mared_start_wen_ff, :si]

  instance :spu_mared_rst_jptr_ff, DffS76, SIZE: 2
  port :spu_mared_rst_jptr_ff_din => [:spu_mared_rst_jptr_ff, :din]
  port :rclk => [:spu_mared_rst_jptr_ff, :clk]
  port [:spu_mared_rst_jptr_ff, :q] => :spu_mared_rst_jptr_ff_q
  port :se => [:spu_mared_rst_jptr_ff, :se]
  port :spu_mared_rst_jptr_ff_si => [:spu_mared_rst_jptr_ff, :si]

  instance :spu_mared_memwen_ff, DffS0, SIZE: 1
  port :spu_mared_memwen => [:spu_mared_memwen_ff, :din]
  port :rclk => [:spu_mared_memwen_ff, :clk]
  port [:spu_mared_memwen_ff, :q] => :spu_mared_memwen_dly
  port :se => [:spu_mared_memwen_ff, :se]
  port :spu_mared_memwen_ff_si => [:spu_mared_memwen_ff, :si]

  instance :cin_sel_mux, Mux3ds260, SIZE: 1
  port [:cin_sel_mux, :dout] => :spu_mared_cin_oprnd_sub_mod_pre
  port :cin_sel_mux_in0 => [:cin_sel_mux, :in0]
  port :cin_sel_mux_in1 => [:cin_sel_mux, :in1]
  port :spu_madp_cout_oprnd_sub_mod => [:cin_sel_mux, :in2]
  port :cin_sel_mux_sel0 => [:cin_sel_mux, :sel0]
  port :cin_sel_mux_sel1 => [:cin_sel_mux, :sel1]
  port :sel_cout_frm_prev_stage => [:cin_sel_mux, :sel2]

  instance :cin_cout_ff, DffreS107, SIZE: 1
  port :spu_mared_cin_oprnd_sub_mod_pre => [:cin_cout_ff, :din]
  port :reset => [:cin_cout_ff, :rst]
  port :cin_cout_wen => [:cin_cout_ff, :en]
  port :rclk => [:cin_cout_ff, :clk]
  port [:cin_cout_ff, :q] => :spu_mared_cin_oprnd_sub_mod_q
  port :se => [:cin_cout_ff, :se]
  port :cin_cout_ff_si => [:cin_cout_ff, :si]

  instance :force_cin_to_zero_ff, DffS0, SIZE: 1
  port :force_cin_to_zero => [:force_cin_to_zero_ff, :din]
  port :rclk => [:force_cin_to_zero_ff, :clk]
  port [:force_cin_to_zero_ff, :q] => :force_cin_to_zero_q
  port :se => [:force_cin_to_zero_ff, :se]
  port :force_cin_to_zero_ff_si => [:force_cin_to_zero_ff, :si]

  instance :dly_cur_wrstox_state_ff, DffS0, SIZE: 1
  port :cur_wrstox_state => [:dly_cur_wrstox_state_ff, :din]
  port :rclk => [:dly_cur_wrstox_state_ff, :clk]
  port [:dly_cur_wrstox_state_ff, :q] => :dly_cur_wrstox_state
  port :se => [:dly_cur_wrstox_state_ff, :se]
  port :dly_cur_wrstox_state_ff_si => [:dly_cur_wrstox_state_ff, :si]

  behavior do
    state_reset <= (((reset | spu_mared_red_done) | spu_mactl_kill_op) | local_stxa_abort)
    spu_mared_done_wen <= (((spu_mared_red_done | spu_mactl_kill_op) | local_stxa_abort) & (spu_mactl_mulop | spu_mactl_redop))
    spu_mared_done_rst <= (reset | spu_mactl_iss_pulse_dly)
    local_stxa_abort <= (cur_rdm_state & spu_mactl_stxa_force_abort)
    spu_mared_m_eq_n <= (spu_madp_m_eq_n & (~(m_lt_n_q | m_gt_n_q)))
    spu_mared_m_lt_n <= ((~(spu_madp_m_eq_n | m_gt_n_q)) & spu_madp_m_lt_n)
    mamulred_op_rst <= state_reset
    spu_mamul_mul_done_qual <= (spu_mamul_mul_done & (~spu_mactl_kill_op))
    mamulred_op_set <= ((spu_mactl_mulop | spu_mactl_expop) & spu_mamul_mul_done_qual)
    mulred_start <= mamulred_op_set
    m_gt_n_rst <= state_reset
    m_gt_n_set <= ((((spu_mactl_mulop | spu_mactl_expop) & mul_data_out_0) & spu_mamul_mul_done_qual) | (cur_saveptrs_state & (~m_lt_n_q)))
    m_lt_n_rst <= state_reset
    m_lt_n_set <= (cur_cmpsub_state & spu_mared_m_lt_n)
    mared_start_p1 <= (spu_mactl_redop & spu_mactl_iss_pulse_dly)
    spu_mared_start_wen <= ((mared_start_p1_q | start_mtox_from_msw) | spu_mamul_mul_done_qual)
    spu_mared_start_sel <= ((mared_start_p1_q | start_mtox_from_msw) | spu_mamul_mul_done)
    start_op <= (mulred_start_q | mared_start_q)
    tr2idle_frm_wr0tox <= (cur_wr0tox_state & spu_maaddr_jptr_eqz)
    tr2idle_frm_wrmtox <= (cur_wrmtox_state & spu_maaddr_jptr_eqz)
    tr2idle_frm_wrstox <= (cur_wrstox_state & spu_maaddr_len_eqmax)
    spu_mared_red_done_pre <= ((tr2idle_frm_wr0tox | tr2idle_frm_wrmtox) | tr2idle_frm_wrstox)
    spu_mared_red_done <= (spu_mared_red_done_dly2 | local_stxa_abort)
    spu_mared_not_idle <= (~cur_idle_state)
    nxt_idle_state <= ((state_reset | spu_mared_red_done) | (cur_idle_state & (~start_op)))
    tr2rdm_frm_wr0tox <= (cur_wr0tox_state & (~spu_maaddr_jptr_eqz))
    tr2rdm_frm_saveptrs <= (twodly_saveptrs_state & (~cur_idle_state))
    tr2rdm_frm_wrstox <= (cur_wrstox_state & (~spu_maaddr_len_eqmax))
    tr2rdm_frm_wrmtox <= ((cur_wrmtox_state & m_lt_n_q) & (~spu_maaddr_jptr_eqz))
    nxt_rdm_state <= ((((tr2rdm_frm_wrmtox | tr2rdm_frm_wr0tox) | tr2rdm_frm_saveptrs) | tr2rdm_frm_wrstox) | ((cur_idle_state & start_op) & (~(m_lt_n_q | m_gt_n_q))))
    spu_mared_oprnd2_wen <= cur_rdm_state
    nxt_rdmdly_state <= (cur_rdm_state & m_lt_n_q)
    nxt_rdn_state <= (cur_rdm_state & (~m_lt_n_q))
    spu_mared_rdn_wen <= (cur_rdn_state | spu_mast_stbuf_wen)
    nxt_cmpsub_state <= (cur_rdn_state & (~(m_lt_n_q | m_gt_n_q)))
    nxt_wr0tox_state <= (cur_cmpsub_state & spu_mared_m_eq_n)
    nxt_wrmtox_state <= cur_rdmdly_state
    nxt_wrstox_state <= cur_submn_state
    nxt_saveptrs_state <= (((cur_idle_state & start_op) & m_gt_n_q) | (cur_cmpsub_state & (~spu_mared_m_eq_n)))
    spu_mared_maxlen_wen <= (cur_saveptrs_state & (~m_lt_n_q))
    spu_mared_rst_jptr <= (dly_saveptrs_state & (~m_lt_n_q))
    start_mtox_from_msw <= (cur_saveptrs_state & m_lt_n_q)
    nxt_submn_state <= (cur_rdn_state & m_gt_n_q)
    spu_mared_update_jptr <= ((tr2rdm_frm_wr0tox | tr2rdm_frm_wrmtox) | tr2rdm_frm_wrstox)
    spu_mared_memren <= ((nxt_rdm_state | nxt_rdn_state) & (~spu_mactl_stxa_force_abort))
    spu_mared_jjptr_wen <= ((nxt_wr0tox_state | nxt_wrmtox_state) | nxt_wrstox_state)
    spu_mared_memwen <= ((nxt_wr0tox_state_dly3 | nxt_wrmtox_state_dly2) | nxt_wrstox_state_dly3)
    spu_mared_update_redwr_jptr <= ((spu_mared_rst_jptr_dly2 | spu_mared_start_wen_dly2) | spu_mared_memwen_dly)
    spu_mared_m_rd_oprnd_sel <= (nxt_rdm_state & spu_mactl_mulop)
    spu_mared_nm_rd_oprnd_sel <= (nxt_rdn_state & (spu_mactl_mulop | spu_mactl_expop))
    spu_mared_x_wr_oprnd_sel <= (spu_mared_memwen & spu_mactl_mulop)
    spu_mared_me_rd_oprnd_sel <= (nxt_rdm_state & spu_mactl_expop)
    spu_mared_xe_wr_oprnd_sel <= (spu_mared_memwen & spu_mactl_expop)
    spu_mared_a_rd_oprnd_sel <= (nxt_rdm_state & spu_mactl_redop)
    spu_mared_nr_rd_oprnd_sel <= (nxt_rdn_state & spu_mactl_redop)
    spu_mared_r_wr_oprnd_sel <= (spu_mared_memwen & spu_mactl_redop)
    spu_mared_j_ptr_sel <= spu_mared_memren
    spu_mared_data_sel_l <= (~spu_mared_data_sel)
    spu_mared_cin_set_4sub <= (spu_mared_data_sel_2_2 | spu_mared_data_sel_1_1)
    sel_cout_frm_prev_stage <= (((~spu_maaddr_jptr_eqz) & m_gt_n_q) & (~start_op))
    cin_cout_wen <= (start_op | dly_cur_wrstox_state)
    force_cin_to_zero <= ((spu_mactl_expop | spu_mactl_mulop) | spu_mactl_redop)
    spu_mared_cin_oprnd_sub_mod <= (spu_mared_cin_oprnd_sub_mod_q & force_cin_to_zero_q)
    spu_mared_done_ff_din <= lit(1, width: 1)
    spu_mared_done_ff_si <= lit(0, width: 1)
    idle_state_ff_si <= lit(0, width: 1)
    rdm_state_ff_si <= lit(0, width: 1)
    rdmdly_state_ff_si <= lit(0, width: 1)
    rdn_state_ff_si <= lit(0, width: 1)
    cmpsub_state_ff_si <= lit(0, width: 1)
    wr0tox_state_ff_si <= lit(0, width: 1)
    wrmtox_state_ff_si <= lit(0, width: 1)
    wrstox_state_ff_si <= lit(0, width: 1)
    saveptrs_state_ff_si <= lit(0, width: 1)
    submn_state_ff_si <= lit(0, width: 1)
    mamulred_op_ff_din <= lit(1, width: 1)
    mamulred_op_ff_si <= lit(0, width: 1)
    m_gt_n_ff_din <= lit(1, width: 1)
    m_gt_n_ff_si <= lit(0, width: 1)
    m_lt_n_ff_din <= lit(1, width: 1)
    m_lt_n_ff_si <= lit(0, width: 1)
    dly_start_mulred_ff_si <= lit(0, width: 1)
    dly_start_red_ff_din <= cat(mared_start_p1, mared_start_p1_q)
    mared_start_q <= dly_start_red_ff_q[0]
    mared_start_p1_q <= dly_start_red_ff_q[1]
    dly_start_red_ff_si <= lit(0, width: 2)
    spu_mared_red_done_ff_din <= cat(spu_mared_red_done_pre, spu_mared_red_done_dly1)
    spu_mared_red_done_dly2 <= spu_mared_red_done_ff_q[0]
    spu_mared_red_done_dly1 <= spu_mared_red_done_ff_q[1]
    spu_mared_red_done_ff_si <= lit(0, width: 2)
    dly_saveptrs_ff_si <= lit(0, width: 1)
    twodly_saveptrs_ff_si <= lit(0, width: 1)
    nxt_wr0tox_state_ff_din <= cat(nxt_wr0tox_state, nxt_wr0tox_state_dly1, nxt_wr0tox_state_dly2)
    nxt_wr0tox_state_dly3 <= nxt_wr0tox_state_ff_q[0]
    nxt_wr0tox_state_dly2 <= nxt_wr0tox_state_ff_q[1]
    nxt_wr0tox_state_dly1 <= nxt_wr0tox_state_ff_q[2]
    nxt_wr0tox_state_ff_si <= lit(0, width: 3)
    nxt_wrstox_state_ff_din <= cat(nxt_wrstox_state, nxt_wrstox_state_dly1, nxt_wrstox_state_dly2)
    nxt_wrstox_state_dly3 <= nxt_wrstox_state_ff_q[0]
    nxt_wrstox_state_dly2 <= nxt_wrstox_state_ff_q[1]
    nxt_wrstox_state_dly1 <= nxt_wrstox_state_ff_q[2]
    nxt_wrstox_state_ff_si <= lit(0, width: 3)
    nxt_wrmtox_state_ff_din <= cat(nxt_wrmtox_state, nxt_wrmtox_state_dly1)
    nxt_wrmtox_state_dly2 <= nxt_wrmtox_state_ff_q[0]
    nxt_wrmtox_state_dly1 <= nxt_wrmtox_state_ff_q[1]
    nxt_wrmtox_state_ff_si <= lit(0, width: 2)
    spu_mared_start_wen_ff_din <= cat(spu_mared_start_wen, spu_mared_start_wen_dly)
    spu_mared_start_wen_dly2 <= spu_mared_start_wen_ff_q[0]
    spu_mared_start_wen_dly <= spu_mared_start_wen_ff_q[1]
    spu_mared_start_wen_ff_si <= lit(0, width: 2)
    spu_mared_rst_jptr_ff_din <= cat(spu_mared_rst_jptr, spu_mared_rst_jptr_dly)
    spu_mared_rst_jptr_dly2 <= spu_mared_rst_jptr_ff_q[0]
    spu_mared_rst_jptr_dly <= spu_mared_rst_jptr_ff_q[1]
    spu_mared_rst_jptr_ff_si <= lit(0, width: 2)
    spu_mared_memwen_ff_si <= lit(0, width: 1)
    cin_sel_mux_in0 <= lit(0, width: 1)
    cin_sel_mux_in1 <= lit(1, width: 1)
    cin_sel_mux_sel0 <= lit(0, width: 1)
    cin_sel_mux_sel1 <= (~sel_cout_frm_prev_stage)
    cin_cout_ff_si <= lit(0, width: 1)
    force_cin_to_zero_ff_si <= lit(0, width: 1)
    dly_cur_wrstox_state_ff_si <= lit(0, width: 1)
    spu_mared_data_sel_0_0 <= (~(mamulred_op_q | spu_mactl_redop))
    spu_mared_data_sel_1_1 <= (((mamulred_op_q | spu_mactl_redop) & (~m_lt_n_q)) & (~m_gt_n_q))
    spu_mared_data_sel_2_2 <= (((mamulred_op_q | spu_mactl_redop) & m_lt_n_q) & (~m_gt_n_q))
    spu_mared_data_sel_3_3 <= ((mamulred_op_q | spu_mactl_redop) & m_gt_n_q)
    spu_mared_data_sel <= cat(
      spu_mared_data_sel_3_3, spu_mared_data_sel_2_2, spu_mared_data_sel_1_1, spu_mared_data_sel_0_0
    )
  end
end
