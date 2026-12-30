# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_stb_ctl.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_stb_ctl.v:37 (fixed configuration)
class LsuStbCtl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_stb_ctl"
  end

  output :so
  output :stb_clk_en_l, width: 8
  output :stb_crnt_ack_id, width: 3
  output :lsu_stb_empty
  output :stb_l2bnk_addr, width: 3
  output :stb_atm_rq_type, width: 2
  output :stb_wrptr, width: 3
  output :stb_rd_for_pcx
  output :stb_pcx_rptr, width: 3
  output :stb_wrptr_prev, width: 3
  output :stb_state_ced_mod, width: 8
  output :stb_state_vld_out, width: 8
  output :lsu_stbcnt, width: 4
  output :stb_rmo_st_issue
  output :stb_full
  output :st_pcx_rq_kill_w2
  input :rclk
  input :grst_l
  input :arst_l
  input :si
  input :se
  input :thrd_en_g
  input :cpx_st_ack_tid
  input :pcx_rq_for_stb
  input :st_ack_dq_stb
  input :stb_flush_st_g
  input :stb_cam_wvld_m
  input :lsu_blk_st_m
  input :tlb_pgnum_g, width: 3
  input :pcx_req_squash
  input :flshinst_rst
  input :lsu_stbctl_flush_pipe_w
  input :flsh_inst_m
  input :stb_state_si_0, width: 2
  input :stb_state_si_1, width: 2
  input :stb_state_si_2, width: 2
  input :stb_state_si_3, width: 2
  input :stb_state_si_4, width: 2
  input :stb_state_si_5, width: 2
  input :stb_state_si_6, width: 2
  input :stb_state_si_7, width: 2
  input :stb_state_rtype_0, width: 2
  input :stb_state_rtype_1, width: 2
  input :stb_state_rtype_2, width: 2
  input :stb_state_rtype_3, width: 2
  input :stb_state_rtype_4, width: 2
  input :stb_state_rtype_5, width: 2
  input :stb_state_rtype_6, width: 2
  input :stb_state_rtype_7, width: 2
  input :stb_state_rmo, width: 8
  input :stb_alt_sel
  input :stb_alt_addr, width: 3
  input :lsu_dtlb_bypass_e
  input :tlb_cam_hit
  input :lsu_outstanding_rmo_st_max
  input :st_dtlb_perr_g

  wire :stb_state_rst, width: 8
  wire :stb_state_vld, width: 8
  wire :stb_state_vld_din, width: 8
  wire :stb_state_vld_set, width: 8
  wire :stb_state_ced, width: 8
  wire :stb_state_ced_din, width: 8
  wire :stb_state_ced_set, width: 8
  wire :stb_state_ack, width: 8
  wire :stb_state_ack_din, width: 8
  wire :stb_state_ack_set, width: 8
  wire :stb_state_io, width: 8
  wire :stb_state_io_din, width: 8
  wire :stb_wptr_prev, width: 4
  wire :stb_rptr_dfq_en
  wire :update_stb_wptr
  wire :stb_rptr_dfq_new, width: 4
  wire :stb_rptr_dfq, width: 4
  wire :valid_entry_for_pcx
  wire :dec_wptr_g, width: 8
  wire :dec_rptr_dfq, width: 8
  wire :dec_rptr_pcx, width: 8
  wire :dec_ackptr, width: 8
  wire :dec_wptr_m, width: 8
  wire :ack_vld
  wire :stb_wptr_new, width: 4
  wire :stb_wptr, width: 4
  wire :stb_cam_wvld_g
  wire :inflight_vld_g, width: 8
  wire :dq_vld_d1
  wire :dq_vld_d2
  wire :dqptr_d1, width: 8
  wire :dqptr_d2, width: 8
  wire :pcx_rq_for_stb_d1
  wire :pcx_rq_for_stb_d2
  wire :pcx_req_squash_d2
  wire :clk
  wire :rst_l
  wire :stb_ctl_rst_l
  wire :reset
  wire :ffu_bst_wr_g
  wire :full_flush_st_g
  wire :tlb_cam_hit_g
  wire :tlb_hit_g
  wire :dtlb_bypass_m
  wire :dtlb_bypass_g
  wire :inflight_issue_g_tmp, width: 8
  wire :inflight_issue_g, width: 8
  wire :skid_ced
  wire :st_vld_rq_d2
  wire :rmo_st_satuated
  wire :stb_state_ced_spec, width: 8
  wire :any_inflight_iss_g
  wire :any_inflight_iss_w2
  wire :pick_inflight_iss_g
  wire :pick_inflight_iss_w2
  wire :st_pcx_rq_kill_g
  wire :st_vld_squash_g
  wire :st_vld_squash_w2
  wire :st_pcx_rq_kill_tmp
  wire :st_vld_squash_tmp
  wire :st_dtlb_perr_w2
  wire :incr_dfq_ptr
  wire :stb_dq_rmo
  wire :stb_wptr_m, width: 3
  wire :stb_wptr_w2, width: 4
  wire :stb_full_w2
  wire :stb_alt_addr_g, width: 3
  wire :stb_alt_sel_g
  wire :flsh_inst_g
  wire :stb_alt_io_g
  wire :tlb_pgnum_io_g
  wire :stb_non_l2bnk_g
  wire :stb_l2bnk_addr_b2, width: 8
  wire :stb_issue_rmo, width: 8
  wire :flush_vld_w2, width: 8
  wire :rmo_pend
  wire :rmo_pend_d1
  wire :rmo_pend_ackptr, width: 8
  wire :stb_dq_rmo_dfq_ptr, width: 8
  wire :rmo_pend_rst
  wire :stb_state_vld_tmp, width: 8
  wire :stb_state_vld_set_w2, width: 8
  wire :st_scm_vld, width: 8
  wire :spec_wrt, width: 8
  wire :rstff_si
  wire :rq_stgd1_din, width: 2
  wire :rq_stgd1_q, width: 2
  wire :rq_stgd1_si, width: 2
  wire :ff_bstg_si
  wire :ff_dtlb_bypass_m_si
  wire :ff_dtlb_bypass_g_si
  wire :ff_tlb_cam_hit_g_si
  wire :stkill_stgd1_din, width: 5
  wire :stkill_stgd1_q, width: 5
  wire :stkill_stgd1_si, width: 5
  wire :rptr_d_q, width: 4
  wire :rptr_d_si, width: 4
  wire :dq_stgd1_din, width: 9
  wire :dq_stgd1_q, width: 9
  wire :dq_stgd1_si, width: 9
  wire :dq_stgd2_din, width: 9
  wire :dq_stgd2_q, width: 9
  wire :dq_stgd2_si, width: 9
  wire :wvld_stgg_si
  wire :wptr_new_q, width: 4
  wire :wptr_new_si, width: 4
  wire :dwptr_stgg_q, width: 8
  wire :dwptr_stgg_si, width: 8
  wire :wptr_stgw2_q, width: 4
  wire :wptr_stgw2_si, width: 4
  wire :sfull_si
  wire :ackptr_ff_q, width: 8
  wire :ackptr_ff_si, width: 8
  wire :ff_alt_addr_g_din, width: 4
  wire :ff_alt_addr_g_q, width: 4
  wire :ff_alt_addr_g_si, width: 4
  wire :ff_flsh_inst_g_si
  wire :rqsel_stgg_si
  wire :ff_rmo_pend_si
  wire :ff_stb_state_vld_q, width: 8
  wire :ff_stb_state_vld_si, width: 8
  wire :ff_stb_state_vld_set_q, width: 8
  wire :ff_stb_state_vld_set_si, width: 8
  wire :ff_st_scm_vld_q, width: 8
  wire :ff_st_scm_vld_si, width: 8
  wire :ff_stb_state_ced_q, width: 8
  wire :ff_stb_state_ced_si, width: 8
  wire :ff_stb_state_ack_q, width: 8
  wire :ff_stb_state_ack_si, width: 8
  wire :ff_stb_state_io_q, width: 8
  wire :ff_stb_state_io_si, width: 8
  wire :stb_pcx_rptr_0_0
  wire :stb_pcx_rptr_1_1
  wire :stb_pcx_rptr_2_2
  wire :dec_rptr_dfq_0_0
  wire :dec_rptr_dfq_1_1
  wire :dec_rptr_dfq_2_2
  wire :dec_rptr_dfq_3_3
  wire :dec_rptr_dfq_4_4
  wire :dec_rptr_dfq_5_5
  wire :dec_rptr_dfq_6_6
  wire :dec_rptr_dfq_7_7
  wire :dec_wptr_m_0_0
  wire :dec_wptr_m_1_1
  wire :dec_wptr_m_2_2
  wire :dec_wptr_m_3_3
  wire :dec_wptr_m_4_4
  wire :dec_wptr_m_5_5
  wire :dec_wptr_m_6_6
  wire :dec_wptr_m_7_7
  wire :stb_crnt_ack_id_0_0
  wire :stb_crnt_ack_id_1_1
  wire :stb_crnt_ack_id_2_2
  wire :stb_l2bnk_addr_b2_0_0
  wire :stb_l2bnk_addr_b2_1_1
  wire :stb_l2bnk_addr_b2_2_2
  wire :stb_l2bnk_addr_b2_3_3
  wire :stb_l2bnk_addr_b2_4_4
  wire :stb_l2bnk_addr_b2_5_5
  wire :stb_l2bnk_addr_b2_6_6
  wire :stb_l2bnk_addr_b2_7_7

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :stb_ctl_rst_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :rq_stgd1, DffS76, SIZE: 2
  port :rq_stgd1_din => [:rq_stgd1, :din]
  port :clk => [:rq_stgd1, :clk]
  port [:rq_stgd1, :q] => :rq_stgd1_q
  port :se => [:rq_stgd1, :se]
  port :rq_stgd1_si => [:rq_stgd1, :si]

  instance :ff_bstg, DffS0, SIZE: 1
  port :lsu_blk_st_m => [:ff_bstg, :din]
  port :clk => [:ff_bstg, :clk]
  port [:ff_bstg, :q] => :ffu_bst_wr_g
  port :se => [:ff_bstg, :se]
  port :ff_bstg_si => [:ff_bstg, :si]

  instance :ff_dtlb_bypass_m, DffS0, SIZE: 1
  port :lsu_dtlb_bypass_e => [:ff_dtlb_bypass_m, :din]
  port :clk => [:ff_dtlb_bypass_m, :clk]
  port [:ff_dtlb_bypass_m, :q] => :dtlb_bypass_m
  port :se => [:ff_dtlb_bypass_m, :se]
  port :ff_dtlb_bypass_m_si => [:ff_dtlb_bypass_m, :si]

  instance :ff_dtlb_bypass_g, DffS0, SIZE: 1
  port :dtlb_bypass_m => [:ff_dtlb_bypass_g, :din]
  port :clk => [:ff_dtlb_bypass_g, :clk]
  port [:ff_dtlb_bypass_g, :q] => :dtlb_bypass_g
  port :se => [:ff_dtlb_bypass_g, :se]
  port :ff_dtlb_bypass_g_si => [:ff_dtlb_bypass_g, :si]

  instance :ff_tlb_cam_hit_g, DffS0, SIZE: 1
  port :tlb_cam_hit => [:ff_tlb_cam_hit_g, :din]
  port :clk => [:ff_tlb_cam_hit_g, :clk]
  port [:ff_tlb_cam_hit_g, :q] => :tlb_cam_hit_g
  port :se => [:ff_tlb_cam_hit_g, :se]
  port :ff_tlb_cam_hit_g_si => [:ff_tlb_cam_hit_g, :si]

  instance :stkill_stgd1, DffS101, SIZE: 5
  port :stkill_stgd1_din => [:stkill_stgd1, :din]
  port :clk => [:stkill_stgd1, :clk]
  port [:stkill_stgd1, :q] => :stkill_stgd1_q
  port :se => [:stkill_stgd1, :se]
  port :stkill_stgd1_si => [:stkill_stgd1, :si]

  instance :rptr_d, DffreS, SIZE: 4
  port :stb_rptr_dfq_new => [:rptr_d, :din]
  port :reset => [:rptr_d, :rst]
  port :stb_rptr_dfq_en => [:rptr_d, :en]
  port :clk => [:rptr_d, :clk]
  port [:rptr_d, :q] => :rptr_d_q
  port :se => [:rptr_d, :se]
  port :rptr_d_si => [:rptr_d, :si]

  instance :dq_stgd1, DffS82, SIZE: 9
  port :dq_stgd1_din => [:dq_stgd1, :din]
  port :clk => [:dq_stgd1, :clk]
  port [:dq_stgd1, :q] => :dq_stgd1_q
  port :se => [:dq_stgd1, :se]
  port :dq_stgd1_si => [:dq_stgd1, :si]

  instance :dq_stgd2, DffS82, SIZE: 9
  port :dq_stgd2_din => [:dq_stgd2, :din]
  port :clk => [:dq_stgd2, :clk]
  port [:dq_stgd2, :q] => :dq_stgd2_q
  port :se => [:dq_stgd2, :se]
  port :dq_stgd2_si => [:dq_stgd2, :si]

  instance :wvld_stgg, DffS0, SIZE: 1
  port :stb_cam_wvld_m => [:wvld_stgg, :din]
  port :clk => [:wvld_stgg, :clk]
  port [:wvld_stgg, :q] => :stb_cam_wvld_g
  port :se => [:wvld_stgg, :se]
  port :wvld_stgg_si => [:wvld_stgg, :si]

  instance :wptr_new, DffreS, SIZE: 4
  port :stb_wptr_new => [:wptr_new, :din]
  port :reset => [:wptr_new, :rst]
  port :update_stb_wptr => [:wptr_new, :en]
  port :clk => [:wptr_new, :clk]
  port [:wptr_new, :q] => :wptr_new_q
  port :se => [:wptr_new, :se]
  port :wptr_new_si => [:wptr_new, :si]

  instance :dwptr_stgg, DffS99, SIZE: 8
  port :dec_wptr_m => [:dwptr_stgg, :din]
  port :clk => [:dwptr_stgg, :clk]
  port [:dwptr_stgg, :q] => :dwptr_stgg_q
  port :se => [:dwptr_stgg, :se]
  port :dwptr_stgg_si => [:dwptr_stgg, :si]

  instance :wptr_stgw2, DffS73, SIZE: 4
  port :stb_wptr => [:wptr_stgw2, :din]
  port :clk => [:wptr_stgw2, :clk]
  port [:wptr_stgw2, :q] => :wptr_stgw2_q
  port :se => [:wptr_stgw2, :se]
  port :wptr_stgw2_si => [:wptr_stgw2, :si]

  instance :sfull, DffS0, SIZE: 1
  port :stb_full_w2 => [:sfull, :din]
  port :clk => [:sfull, :clk]
  port [:sfull, :q] => :stb_full
  port :se => [:sfull, :se]
  port :sfull_si => [:sfull, :si]

  instance :ackptr_ff, DffreS318, SIZE: 8
  port :dec_rptr_pcx => [:ackptr_ff, :din]
  port :reset => [:ackptr_ff, :rst]
  port :pcx_rq_for_stb => [:ackptr_ff, :en]
  port :clk => [:ackptr_ff, :clk]
  port [:ackptr_ff, :q] => :ackptr_ff_q
  port :se => [:ackptr_ff, :se]
  port :ackptr_ff_si => [:ackptr_ff, :si]

  instance :ff_alt_addr_g, DffS73, SIZE: 4
  port :ff_alt_addr_g_din => [:ff_alt_addr_g, :din]
  port :clk => [:ff_alt_addr_g, :clk]
  port [:ff_alt_addr_g, :q] => :ff_alt_addr_g_q
  port :se => [:ff_alt_addr_g, :se]
  port :ff_alt_addr_g_si => [:ff_alt_addr_g, :si]

  instance :ff_flsh_inst_g, DffS0, SIZE: 1
  port :flsh_inst_m => [:ff_flsh_inst_g, :din]
  port :clk => [:ff_flsh_inst_g, :clk]
  port [:ff_flsh_inst_g, :q] => :flsh_inst_g
  port :se => [:ff_flsh_inst_g, :se]
  port :ff_flsh_inst_g_si => [:ff_flsh_inst_g, :si]

  instance :rqsel_stgg, DffS0, SIZE: 1
  port :pcx_rq_for_stb => [:rqsel_stgg, :din]
  port :clk => [:rqsel_stgg, :clk]
  port [:rqsel_stgg, :q] => :pcx_rq_for_stb_d1
  port :se => [:rqsel_stgg, :se]
  port :rqsel_stgg_si => [:rqsel_stgg, :si]

  instance :ff_rmo_pend, DffreS107, SIZE: 1
  port :rmo_pend => [:ff_rmo_pend, :din]
  port :rmo_pend_rst => [:ff_rmo_pend, :rst]
  port :st_vld_rq_d2 => [:ff_rmo_pend, :en]
  port :clk => [:ff_rmo_pend, :clk]
  port [:ff_rmo_pend, :q] => :rmo_pend_d1
  port :se => [:ff_rmo_pend, :se]
  port :ff_rmo_pend_si => [:ff_rmo_pend, :si]

  instance :ff_stb_state_vld, DffS99, SIZE: 8
  port :stb_state_vld_din => [:ff_stb_state_vld, :din]
  port :clk => [:ff_stb_state_vld, :clk]
  port [:ff_stb_state_vld, :q] => :ff_stb_state_vld_q
  port :se => [:ff_stb_state_vld, :se]
  port :ff_stb_state_vld_si => [:ff_stb_state_vld, :si]

  instance :ff_stb_state_vld_set, DffS99, SIZE: 8
  port :stb_state_vld_set => [:ff_stb_state_vld_set, :din]
  port :clk => [:ff_stb_state_vld_set, :clk]
  port [:ff_stb_state_vld_set, :q] => :ff_stb_state_vld_set_q
  port :se => [:ff_stb_state_vld_set, :se]
  port :ff_stb_state_vld_set_si => [:ff_stb_state_vld_set, :si]

  instance :ff_st_scm_vld, DffS99, SIZE: 8
  port :st_scm_vld => [:ff_st_scm_vld, :din]
  port :clk => [:ff_st_scm_vld, :clk]
  port [:ff_st_scm_vld, :q] => :ff_st_scm_vld_q
  port :se => [:ff_st_scm_vld, :se]
  port :ff_st_scm_vld_si => [:ff_st_scm_vld, :si]

  instance :ff_stb_state_ced, DffS99, SIZE: 8
  port :stb_state_ced_din => [:ff_stb_state_ced, :din]
  port :clk => [:ff_stb_state_ced, :clk]
  port [:ff_stb_state_ced, :q] => :ff_stb_state_ced_q
  port :se => [:ff_stb_state_ced, :se]
  port :ff_stb_state_ced_si => [:ff_stb_state_ced, :si]

  instance :ff_stb_state_ack, DffS99, SIZE: 8
  port :stb_state_ack_din => [:ff_stb_state_ack, :din]
  port :clk => [:ff_stb_state_ack, :clk]
  port [:ff_stb_state_ack, :q] => :ff_stb_state_ack_q
  port :se => [:ff_stb_state_ack, :se]
  port :ff_stb_state_ack_si => [:ff_stb_state_ack, :si]

  instance :ff_stb_state_io, DffS99, SIZE: 8
  port :stb_state_io_din => [:ff_stb_state_io, :din]
  port :clk => [:ff_stb_state_io, :clk]
  port [:ff_stb_state_io, :q] => :ff_stb_state_io_q
  port :se => [:ff_stb_state_io, :se]
  port :ff_stb_state_io_si => [:ff_stb_state_io, :si]

  behavior do
    clk <= rclk
    rst_l <= stb_ctl_rst_l
    reset <= ((~rst_l) | flshinst_rst)
    full_flush_st_g <= ((stb_flush_st_g | (lsu_stbctl_flush_pipe_w & (~ffu_bst_wr_g))) & stb_cam_wvld_g)
    tlb_hit_g <= ((tlb_cam_hit_g | dtlb_bypass_g) | ffu_bst_wr_g)
    inflight_vld_g <= (dec_wptr_g & (stb_cam_wvld_g & thrd_en_g).replicate(8))
    inflight_issue_g_tmp <= (inflight_vld_g & tlb_hit_g.replicate(8))
    inflight_issue_g <= (inflight_issue_g_tmp & (~reduce_or((stb_state_vld & (~stb_state_ack)))).replicate(8))
    st_vld_rq_d2 <= (pcx_rq_for_stb_d2 & (~pcx_req_squash_d2))
    skid_ced <= (pcx_rq_for_stb_d1 | st_vld_rq_d2)
    stb_state_ced_mod <= ((dec_ackptr & st_vld_rq_d2.replicate(8)) | stb_state_ced)
    rmo_st_satuated <= lsu_outstanding_rmo_st_max
    stb_state_ced_spec <= (((dec_ackptr & skid_ced.replicate(8)) | stb_state_ced) | (stb_state_rmo & rmo_st_satuated.replicate(8)))
    _dec_rptr_pcx_1 = ((cat(stb_state_vld[6..0], stb_state_vld[7]) & cat(stb_state_ack[6..0], stb_state_ack[7])) | (~cat(stb_state_vld[6..0], stb_state_vld[7])))
    dec_rptr_pcx <= (((inflight_issue_g | stb_state_vld) & (~stb_state_ced_spec)) & (_dec_rptr_pcx_1 | dec_rptr_dfq))
    valid_entry_for_pcx <= reduce_or(dec_rptr_pcx)
    any_inflight_iss_g <= reduce_or(inflight_vld_g)
    pick_inflight_iss_g <= reduce_or((dec_rptr_pcx & inflight_issue_g))
    st_pcx_rq_kill_g <= (pick_inflight_iss_g & full_flush_st_g)
    st_vld_squash_g <= (any_inflight_iss_g & full_flush_st_g)
    st_pcx_rq_kill_w2 <= (st_pcx_rq_kill_tmp | (pick_inflight_iss_w2 & st_dtlb_perr_w2))
    st_vld_squash_w2 <= (st_vld_squash_tmp | (any_inflight_iss_w2 & st_dtlb_perr_w2))
    stb_rd_for_pcx <= valid_entry_for_pcx
    incr_dfq_ptr <= (st_ack_dq_stb | stb_dq_rmo)
    stb_rptr_dfq_new <= (stb_rptr_dfq + cat(lit(0, width: 3), incr_dfq_ptr)).resize(4)
    stb_rptr_dfq_en <= (st_ack_dq_stb | incr_dfq_ptr)
    update_stb_wptr <= (stb_cam_wvld_m ^ (full_flush_st_g | st_dtlb_perr_g))
    stb_wptr_new <= mux((full_flush_st_g | st_dtlb_perr_g), stb_wptr_prev, (stb_wptr + cat(lit(0, width: 3), stb_cam_wvld_m)).resize(4))
    stb_wrptr <= stb_wptr[2..0]
    stb_wptr_m <= stb_wptr[2..0]
    stb_wptr_prev <= (stb_wptr - lit(1, width: 4))
    stb_wrptr_prev <= stb_wptr_prev[2..0]
    lsu_stbcnt <= (stb_wptr_w2 - stb_rptr_dfq)
    stb_full_w2 <= ((lsu_stbcnt[2] & lsu_stbcnt[1]) & lsu_stbcnt[0])
    ack_vld <= cpx_st_ack_tid
    stb_alt_io_g <= (stb_alt_addr_g[2] & (~((~stb_alt_addr_g[1]) & stb_alt_addr_g[0])))
    tlb_pgnum_io_g <= ((tlb_pgnum_g[2] & (~((~tlb_pgnum_g[1]) & tlb_pgnum_g[0]))) & (~flsh_inst_g))
    stb_non_l2bnk_g <= mux(stb_alt_sel_g, stb_alt_io_g, tlb_pgnum_io_g)
    stb_issue_rmo <= ((dec_ackptr & st_vld_rq_d2.replicate(8)) & stb_state_rmo)
    stb_rmo_st_issue <= reduce_or(stb_issue_rmo)
    rmo_pend_ackptr <= (((dec_ackptr & stb_state_rmo) & (~dqptr_d2)) & (cat(stb_state_vld[6..0], stb_state_vld[7]) & (~cat(stb_state_rmo[6..0], stb_state_rmo[7]))))
    rmo_pend <= reduce_or(rmo_pend_ackptr)
    rmo_pend_rst <= (reset | stb_dq_rmo)
    stb_dq_rmo_dfq_ptr <= ((stb_issue_rmo & (~rmo_pend_ackptr)) | (dec_ackptr & (rmo_pend_d1 & (~rmo_pend)).replicate(8)))
    stb_dq_rmo <= reduce_or(stb_dq_rmo_dfq_ptr)
    stb_state_rst <= (((reset.replicate(8) | (dqptr_d2 & dq_vld_d2.replicate(8))) | stb_dq_rmo_dfq_ptr) | flush_vld_w2)
    stb_state_vld_set <= (dec_wptr_g & (stb_cam_wvld_g & thrd_en_g).replicate(8))
    stb_state_vld_din <= (stb_state_vld_set | ((~stb_state_rst) & stb_state_vld))
    stb_state_vld <= (stb_state_vld_tmp & (~flush_vld_w2))
    flush_vld_w2 <= (stb_state_vld_set_w2 & st_vld_squash_w2.replicate(8))
    st_scm_vld <= (stb_state_vld_din & (~stb_state_rmo))
    stb_state_ced_set <= (dec_ackptr & st_vld_rq_d2.replicate(8))
    stb_state_ced_din <= ((~stb_state_rst) & (stb_state_ced_set | stb_state_ced))
    stb_state_ack_set <= (dec_ackptr & ack_vld.replicate(8))
    stb_state_ack_din <= (stb_state_ack_set | ((~stb_state_rst) & stb_state_ack))
    spec_wrt <= (dec_wptr_m & stb_cam_wvld_m.replicate(8))
    stb_clk_en_l <= (~spec_wrt)
    stb_state_io_din <= ((stb_state_vld_set & stb_non_l2bnk_g.replicate(8)) | ((~stb_state_rst) & stb_state_io))
    lsu_stb_empty <= (~reduce_or(stb_state_vld))
    _stb_l2bnk_addr_2 = ((dec_rptr_pcx[0].replicate(3) & cat(stb_l2bnk_addr_b2_0_0, stb_state_si_0)) | (dec_rptr_pcx[1].replicate(3) & cat(stb_l2bnk_addr_b2_1_1, stb_state_si_1)))
    _stb_l2bnk_addr_3 = (_stb_l2bnk_addr_2 | (dec_rptr_pcx[2].replicate(3) & cat(stb_l2bnk_addr_b2_2_2, stb_state_si_2)))
    _stb_l2bnk_addr_4 = (_stb_l2bnk_addr_3 | (dec_rptr_pcx[3].replicate(3) & cat(stb_l2bnk_addr_b2_3_3, stb_state_si_3)))
    _stb_l2bnk_addr_5 = (_stb_l2bnk_addr_4 | (dec_rptr_pcx[4].replicate(3) & cat(stb_l2bnk_addr_b2_4_4, stb_state_si_4)))
    _stb_l2bnk_addr_6 = (_stb_l2bnk_addr_5 | (dec_rptr_pcx[5].replicate(3) & cat(stb_l2bnk_addr_b2_5_5, stb_state_si_5)))
    _stb_l2bnk_addr_7 = (_stb_l2bnk_addr_6 | (dec_rptr_pcx[6].replicate(3) & cat(stb_l2bnk_addr_b2_6_6, stb_state_si_6)))
    stb_l2bnk_addr <= (_stb_l2bnk_addr_7 | (dec_rptr_pcx[7].replicate(3) & cat(stb_l2bnk_addr_b2_7_7, stb_state_si_7)))
    _stb_atm_rq_type_8 = ((dec_rptr_pcx[0].replicate(2) & stb_state_rtype_0) | (dec_rptr_pcx[1].replicate(2) & stb_state_rtype_1))
    _stb_atm_rq_type_9 = ((_stb_atm_rq_type_8 | (dec_rptr_pcx[2].replicate(2) & stb_state_rtype_2)) | (dec_rptr_pcx[3].replicate(2) & stb_state_rtype_3))
    _stb_atm_rq_type_10 = ((_stb_atm_rq_type_9 | (dec_rptr_pcx[4].replicate(2) & stb_state_rtype_4)) | (dec_rptr_pcx[5].replicate(2) & stb_state_rtype_5))
    stb_atm_rq_type <= ((_stb_atm_rq_type_10 | (dec_rptr_pcx[6].replicate(2) & stb_state_rtype_6)) | (dec_rptr_pcx[7].replicate(2) & stb_state_rtype_7))
    rstff_si <= lit(0, width: 1)
    rq_stgd1_din <= cat(pcx_rq_for_stb_d1, pcx_req_squash)
    pcx_req_squash_d2 <= rq_stgd1_q[0]
    pcx_rq_for_stb_d2 <= rq_stgd1_q[1]
    rq_stgd1_si <= lit(0, width: 2)
    ff_bstg_si <= lit(0, width: 1)
    ff_dtlb_bypass_m_si <= lit(0, width: 1)
    ff_dtlb_bypass_g_si <= lit(0, width: 1)
    ff_tlb_cam_hit_g_si <= lit(0, width: 1)
    stkill_stgd1_din <= cat(st_pcx_rq_kill_g, st_vld_squash_g, any_inflight_iss_g, pick_inflight_iss_g, st_dtlb_perr_g)
    st_dtlb_perr_w2 <= stkill_stgd1_q[0]
    pick_inflight_iss_w2 <= stkill_stgd1_q[1]
    any_inflight_iss_w2 <= stkill_stgd1_q[2]
    st_vld_squash_tmp <= stkill_stgd1_q[3]
    st_pcx_rq_kill_tmp <= stkill_stgd1_q[4]
    stkill_stgd1_si <= lit(0, width: 5)
    stb_rptr_dfq <= rptr_d_q
    rptr_d_si <= lit(0, width: 4)
    dq_stgd1_din <= cat(dec_rptr_dfq, st_ack_dq_stb)
    dq_vld_d1 <= dq_stgd1_q[0]
    dqptr_d1 <= dq_stgd1_q[8..1]
    dq_stgd1_si <= lit(0, width: 9)
    dq_stgd2_din <= cat(dqptr_d1, dq_vld_d1)
    dq_vld_d2 <= dq_stgd2_q[0]
    dqptr_d2 <= dq_stgd2_q[8..1]
    dq_stgd2_si <= lit(0, width: 9)
    wvld_stgg_si <= lit(0, width: 1)
    stb_wptr <= wptr_new_q
    wptr_new_si <= lit(0, width: 4)
    dec_wptr_g <= dwptr_stgg_q
    dwptr_stgg_si <= lit(0, width: 8)
    stb_wptr_w2 <= wptr_stgw2_q
    wptr_stgw2_si <= lit(0, width: 4)
    sfull_si <= lit(0, width: 1)
    dec_ackptr <= ackptr_ff_q
    ackptr_ff_si <= lit(0, width: 8)
    ff_alt_addr_g_din <= cat(stb_alt_sel, stb_alt_addr)
    stb_alt_addr_g <= ff_alt_addr_g_q[2..0]
    stb_alt_sel_g <= ff_alt_addr_g_q[3]
    ff_alt_addr_g_si <= lit(0, width: 4)
    ff_flsh_inst_g_si <= lit(0, width: 1)
    rqsel_stgg_si <= lit(0, width: 1)
    ff_rmo_pend_si <= lit(0, width: 1)
    stb_state_vld_tmp <= ff_stb_state_vld_q
    ff_stb_state_vld_si <= lit(0, width: 8)
    stb_state_vld_set_w2 <= ff_stb_state_vld_set_q
    ff_stb_state_vld_set_si <= lit(0, width: 8)
    stb_state_vld_out <= ff_st_scm_vld_q
    ff_st_scm_vld_si <= lit(0, width: 8)
    stb_state_ced <= ff_stb_state_ced_q
    ff_stb_state_ced_si <= lit(0, width: 8)
    stb_state_ack <= ff_stb_state_ack_q
    ff_stb_state_ack_si <= lit(0, width: 8)
    stb_state_io <= ff_stb_state_io_q
    ff_stb_state_io_si <= lit(0, width: 8)
    stb_pcx_rptr_0_0 <= (((dec_rptr_pcx[1] | dec_rptr_pcx[3]) | dec_rptr_pcx[5]) | dec_rptr_pcx[7])
    stb_pcx_rptr_1_1 <= (((dec_rptr_pcx[2] | dec_rptr_pcx[3]) | dec_rptr_pcx[6]) | dec_rptr_pcx[7])
    stb_pcx_rptr_2_2 <= (((dec_rptr_pcx[4] | dec_rptr_pcx[5]) | dec_rptr_pcx[6]) | dec_rptr_pcx[7])
    stb_pcx_rptr <= cat(stb_pcx_rptr_2_2, stb_pcx_rptr_1_1, stb_pcx_rptr_0_0)
    dec_rptr_dfq_0_0 <= (((~stb_rptr_dfq[2]) & (~stb_rptr_dfq[1])) & (~stb_rptr_dfq[0]))
    dec_rptr_dfq_1_1 <= (((~stb_rptr_dfq[2]) & (~stb_rptr_dfq[1])) & stb_rptr_dfq[0])
    dec_rptr_dfq_2_2 <= (((~stb_rptr_dfq[2]) & stb_rptr_dfq[1]) & (~stb_rptr_dfq[0]))
    dec_rptr_dfq_3_3 <= (((~stb_rptr_dfq[2]) & stb_rptr_dfq[1]) & stb_rptr_dfq[0])
    dec_rptr_dfq_4_4 <= ((stb_rptr_dfq[2] & (~stb_rptr_dfq[1])) & (~stb_rptr_dfq[0]))
    dec_rptr_dfq_5_5 <= ((stb_rptr_dfq[2] & (~stb_rptr_dfq[1])) & stb_rptr_dfq[0])
    dec_rptr_dfq_6_6 <= ((stb_rptr_dfq[2] & stb_rptr_dfq[1]) & (~stb_rptr_dfq[0]))
    dec_rptr_dfq_7_7 <= ((stb_rptr_dfq[2] & stb_rptr_dfq[1]) & stb_rptr_dfq[0])
    dec_rptr_dfq <= cat(
      dec_rptr_dfq_7_7, dec_rptr_dfq_6_6, dec_rptr_dfq_5_5, dec_rptr_dfq_4_4, dec_rptr_dfq_3_3,
      dec_rptr_dfq_2_2, dec_rptr_dfq_1_1, dec_rptr_dfq_0_0
    )
    dec_wptr_m_0_0 <= (((~stb_wptr_m[2]) & (~stb_wptr_m[1])) & (~stb_wptr_m[0]))
    dec_wptr_m_1_1 <= (((~stb_wptr_m[2]) & (~stb_wptr_m[1])) & stb_wptr_m[0])
    dec_wptr_m_2_2 <= (((~stb_wptr_m[2]) & stb_wptr_m[1]) & (~stb_wptr_m[0]))
    dec_wptr_m_3_3 <= (((~stb_wptr_m[2]) & stb_wptr_m[1]) & stb_wptr_m[0])
    dec_wptr_m_4_4 <= ((stb_wptr_m[2] & (~stb_wptr_m[1])) & (~stb_wptr_m[0]))
    dec_wptr_m_5_5 <= ((stb_wptr_m[2] & (~stb_wptr_m[1])) & stb_wptr_m[0])
    dec_wptr_m_6_6 <= ((stb_wptr_m[2] & stb_wptr_m[1]) & (~stb_wptr_m[0]))
    dec_wptr_m_7_7 <= ((stb_wptr_m[2] & stb_wptr_m[1]) & stb_wptr_m[0])
    dec_wptr_m <= cat(
      dec_wptr_m_7_7, dec_wptr_m_6_6, dec_wptr_m_5_5, dec_wptr_m_4_4, dec_wptr_m_3_3, dec_wptr_m_2_2,
      dec_wptr_m_1_1, dec_wptr_m_0_0
    )
    stb_crnt_ack_id_0_0 <= (((dec_ackptr[1] | dec_ackptr[3]) | dec_ackptr[5]) | dec_ackptr[7])
    stb_crnt_ack_id_1_1 <= (((dec_ackptr[2] | dec_ackptr[3]) | dec_ackptr[6]) | dec_ackptr[7])
    stb_crnt_ack_id_2_2 <= (((dec_ackptr[4] | dec_ackptr[5]) | dec_ackptr[6]) | dec_ackptr[7])
    stb_crnt_ack_id <= cat(stb_crnt_ack_id_2_2, stb_crnt_ack_id_1_1, stb_crnt_ack_id_0_0)
    stb_l2bnk_addr_b2_0_0 <= mux(stb_state_vld[0], stb_state_io[0], mux(stb_alt_sel_g, stb_alt_io_g, tlb_pgnum_io_g))
    stb_l2bnk_addr_b2_1_1 <= mux(stb_state_vld[1], stb_state_io[1], mux(stb_alt_sel_g, stb_alt_io_g, tlb_pgnum_io_g))
    stb_l2bnk_addr_b2_2_2 <= mux(stb_state_vld[2], stb_state_io[2], mux(stb_alt_sel_g, stb_alt_io_g, tlb_pgnum_io_g))
    stb_l2bnk_addr_b2_3_3 <= mux(stb_state_vld[3], stb_state_io[3], mux(stb_alt_sel_g, stb_alt_io_g, tlb_pgnum_io_g))
    stb_l2bnk_addr_b2_4_4 <= mux(stb_state_vld[4], stb_state_io[4], mux(stb_alt_sel_g, stb_alt_io_g, tlb_pgnum_io_g))
    stb_l2bnk_addr_b2_5_5 <= mux(stb_state_vld[5], stb_state_io[5], mux(stb_alt_sel_g, stb_alt_io_g, tlb_pgnum_io_g))
    stb_l2bnk_addr_b2_6_6 <= mux(stb_state_vld[6], stb_state_io[6], mux(stb_alt_sel_g, stb_alt_io_g, tlb_pgnum_io_g))
    stb_l2bnk_addr_b2_7_7 <= mux(stb_state_vld[7], stb_state_io[7], mux(stb_alt_sel_g, stb_alt_io_g, tlb_pgnum_io_g))
    stb_l2bnk_addr_b2 <= cat(
      stb_l2bnk_addr_b2_7_7, stb_l2bnk_addr_b2_6_6, stb_l2bnk_addr_b2_5_5, stb_l2bnk_addr_b2_4_4,
      stb_l2bnk_addr_b2_3_3, stb_l2bnk_addr_b2_2_2, stb_l2bnk_addr_b2_1_1, stb_l2bnk_addr_b2_0_0
    )
    so <= lit(0, width: 1)
  end
end
