# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: lsu_qctl1.v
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

# design/sys/iop/sparc/lsu/rtl/lsu_qctl1.v:42 (fixed configuration)
class LsuQctl1 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "lsu_qctl1"
  end

  output :lsu_bld_helper_cmplt_m
  output :lsu_bld_cnt_m, width: 3
  output :lsu_bld_reset
  output :lsu_pcx_rq_sz_b3
  output :lsu_ramtest_rd_w
  output :ld_stb_full_raw_w2
  output :lsu_ld_pcx_rq_sel_d2, width: 4
  output :spc_pcx_req_pq, width: 5
  output :spc_pcx_atom_pq
  output :lsu_ifu_pcxpkt_ack_d
  output :pcx_pkt_src_sel, width: 4
  output :lmq_enable, width: 4
  output :imiss_pcx_mx_sel
  output :fwd_int_fp_pcx_mx_sel, width: 3
  output :lsu_ffu_bld_cnt_w, width: 3
  output :lsu_ld_pcx_rq_mxsel, width: 4
  output :ld_pcx_thrd, width: 2
  output :lsu_spu_ldst_ack
  output :pcx_rq_for_stb, width: 4
  output :pcx_rq_for_stb_d1, width: 4
  output :lsu_ffu_ack
  output :lsu_ifu_ld_pcxpkt_vld
  output :lsu_pcx_req_squash0
  output :lsu_pcx_req_squash1
  output :lsu_pcx_req_squash2
  output :lsu_pcx_req_squash3
  output :lsu_pcx_req_squash_d1
  output :lsu_pcx_ld_dtag_perror_w2
  output :lsu_tlu_dcache_miss_w2, width: 4
  output :lsu_bld_pcx_rq
  output :lsu_bld_rq_addr, width: 2
  output :lsu_fwdpkt_pcx_rq_sel
  output :lsu_imiss_pcx_rq_sel_d1
  output :lsu_tlu_pcxpkt_ack
  output :lsu_intrpt_cmplt, width: 4
  output :lsu_lmq_byp_misc_sel, width: 4
  output :lsu_sscan_data, width: 13
  output :so
  output :lsu_dfq_byp_tid_d1_sel, width: 4
  output :lmq0_pcx_pkt_way, width: 2
  output :lmq1_pcx_pkt_way, width: 2
  output :lmq2_pcx_pkt_way, width: 2
  output :lmq3_pcx_pkt_way, width: 2
  output :lsu_st_pcx_rq_pick, width: 4
  output :lsu_stb_pcx_rvld_d1
  output :lsu_stb_rd_tid, width: 2
  output :lsu_ld0_spec_vld_kill_w2
  output :lsu_ld1_spec_vld_kill_w2
  output :lsu_ld2_spec_vld_kill_w2
  output :lsu_ld3_spec_vld_kill_w2
  output :lsu_st_pcx_rq_vld
  input :rclk
  input :si
  input :se
  input :sehold
  input :grst_l
  input :arst_l
  input :lsu_quad_word_access_g
  input :pcx_spc_grant_px, width: 5
  input :ld_inst_vld_e
  input :lsu_ldst_va_m, width: 2
  input :stb0_l2b_addr, width: 3
  input :stb1_l2b_addr, width: 3
  input :stb2_l2b_addr, width: 3
  input :stb3_l2b_addr, width: 3
  input :lsu_ld_miss_g
  input :ifu_lsu_ldst_fp_e
  input :ld_rawp_st_ced_w2
  input :ld_rawp_st_ackid_w2, width: 3
  input :stb0_crnt_ack_id, width: 3
  input :stb1_crnt_ack_id, width: 3
  input :stb2_crnt_ack_id, width: 3
  input :stb3_crnt_ack_id, width: 3
  input :ifu_tlu_thrid_e, width: 2
  input :ldxa_internal
  input :spu_lsu_ldst_pckt, width: 2
  input :spu_lsu_ldst_pckt_vld
  input :ifu_tlu_inst_vld_m
  input :ifu_lsu_flush_w
  input :ifu_lsu_casa_e
  input :lsu_ldstub_g
  input :lsu_swap_g
  input :stb0_atm_rq_type, width: 2
  input :stb1_atm_rq_type, width: 2
  input :stb2_atm_rq_type, width: 2
  input :stb3_atm_rq_type, width: 2
  input :tlb_pgnum_g, width: 3
  input :stb_rd_for_pcx, width: 4
  input :ffu_lsu_data, width: 2
  input :ffu_lsu_fpop_rq_vld
  input :ifu_lsu_ldst_dbl_e
  input :ifu_lsu_pcxreq_d
  input :ifu_lsu_destid_s, width: 3
  input :ifu_lsu_pref_inst_e
  input :tlb_cam_hit_g
  input :lsu_blk_asi_m
  input :stb_cam_hit_bf
  input :lsu_fwdpkt_vld
  input :lsu_dcfill_active_e
  input :dfq_byp_sel, width: 4
  input :lsu_dfq_ld_vld
  input :lsu_fldd_vld_en
  input :lsu_dfill_dcd_thrd, width: 4
  input :lsu_fwdpkt_dest, width: 5
  input :tlu_lsu_pcxpkt_tid, width: 2
  input :lsu_stb_empty, width: 4
  input :tlu_lsu_pcxpkt_vld
  input :tlu_lsu_pcxpkt_l2baddr, width: 2
  input :ld_sec_hit_thrd0
  input :ld_sec_hit_thrd1
  input :ld_sec_hit_thrd2
  input :ld_sec_hit_thrd3
  input :ld_thrd_byp_sel_e, width: 3
  input :lsu_st_pcx_rq_kill_w2, width: 4
  input :ifu_lsu_alt_space_e
  input :lsu_dfq_byp_tid, width: 2
  input :dfq_byp_ff_en
  input :stb_ld_full_raw, width: 8
  input :stb_ld_partial_raw, width: 8
  input :stb_cam_mhit
  input :lsu_ldquad_inst_m
  input :stb_cam_wr_no_ivld_m
  input :lsu_ldst_va_way_g, width: 2
  input :lsu_dcache_rand, width: 2
  input :lsu_encd_way_hit, width: 2
  input :lsu_way_hit_or
  input :dc_direct_map
  input :lsu_tlb_perr_ld_rq_kill_w
  input :lsu_dcache_tag_perror_g
  input :lsu_ld_inst_vld_g, width: 4
  input :asi_internal_m
  input :ifu_lsu_pcxpkt_e_b50
  input :lda_internal_m
  input :atomic_m
  input :lsu_dcache_iob_rd_w
  input :ifu_lsu_fwd_data_vld
  input :rst_tri_en
  input :lsu_no_spc_pref, width: 4
  input :tlu_early_flush_pipe2_w
  input :lsu_ttype_vld_m2

  wire :thread0_e
  wire :thread1_e
  wire :thread2_e
  wire :thread3_e
  wire :thread0_w2
  wire :thread1_w2
  wire :thread2_w2
  wire :thread3_w2
  wire :ld0_inst_vld_e
  wire :ld1_inst_vld_e
  wire :ld2_inst_vld_e
  wire :ld3_inst_vld_e
  wire :ld0_inst_vld_g
  wire :ld1_inst_vld_g
  wire :ld2_inst_vld_g
  wire :ld3_inst_vld_g
  wire :ld0_inst_vld_w2
  wire :ld1_inst_vld_w2
  wire :ld2_inst_vld_w2
  wire :ld3_inst_vld_w2
  wire :imiss_pcx_rq_sel_d1
  wire :strm_pcx_rq_sel_d1
  wire :imiss_pcx_rq_sel_d2
  wire :fpop_pcx_rq_sel_d1
  wire :fpop_pcx_rq_sel_d2
  wire :imiss_pcx_rq_sel
  wire :imiss_pkt_vld
  wire :imiss_l2bnk_addr, width: 3
  wire :imiss_l2bnk_dest, width: 5
  wire :fpst_vld_m
  wire :fpst_vld_g
  wire :fpop_vld_reset
  wire :fpop_pcx_rq_sel
  wire :fpop_pcx_rq_sel_tmp
  wire :fpop_vld_en
  wire :fpop_pkt1
  wire :fpop_pkt_vld
  wire :fpop_pkt_vld_unmasked
  wire :fpop_atom_req
  wire :fpop_atom_rq_pq
  wire :fpop_l2bnk_dest, width: 5
  wire :pcx_req_squash
  wire :strm_l2bnk_dest, width: 5
  wire :strm_pkt_vld
  wire :st0_pkt_vld
  wire :st1_pkt_vld
  wire :st2_pkt_vld
  wire :st3_pkt_vld
  wire :st0_pcx_rq_sel_d1
  wire :st1_pcx_rq_sel_d1
  wire :st2_pcx_rq_sel_d1
  wire :st3_pcx_rq_sel_d1
  wire :st0_pcx_rq_sel_d2
  wire :st1_pcx_rq_sel_d2
  wire :st2_pcx_rq_sel_d2
  wire :st3_pcx_rq_sel_d2
  wire :st0_pcx_rq_sel_d3
  wire :st1_pcx_rq_sel_d3
  wire :st2_pcx_rq_sel_d3
  wire :st3_pcx_rq_sel_d3
  wire :st0_cas_vld
  wire :st1_cas_vld
  wire :st2_cas_vld
  wire :st3_cas_vld
  wire :st0_atomic_vld
  wire :st1_atomic_vld
  wire :st2_atomic_vld
  wire :st3_atomic_vld
  wire :st0_l2bnk_dest, width: 5
  wire :st1_l2bnk_dest, width: 5
  wire :st2_l2bnk_dest, width: 5
  wire :st3_l2bnk_dest, width: 5
  wire :bld_helper_cmplt_e
  wire :bld_helper_cmplt_m
  wire :bld_helper_cmplt_g
  wire :bld_din
  wire :bld_dout
  wire :bld_g
  wire :bld_en
  wire :bld_cnt, width: 2
  wire :bcnt_din, width: 2
  wire :bld_rd_din, width: 3
  wire :bld_rd_dout, width: 3
  wire :bld_rd_dout_m, width: 3
  wire :bld_annul, width: 4
  wire :bld_annul_d1, width: 4
  wire :bld_rd_en
  wire :casa_m
  wire :casa_g
  wire :ld0_vld_reset
  wire :ld0_pkt_vld
  wire :ld0_pcx_rq_sel_d2
  wire :ld1_pcx_rq_sel_d2
  wire :ld2_pcx_rq_sel_d2
  wire :ld3_pcx_rq_sel_d2
  wire :ld0_fill_reset
  wire :ld1_fill_reset
  wire :ld2_fill_reset
  wire :ld3_fill_reset
  wire :ld0_fill_reset_d1
  wire :ld1_fill_reset_d1
  wire :ld2_fill_reset_d1
  wire :ld3_fill_reset_d1
  wire :ld0_fill_reset_d2
  wire :ld1_fill_reset_d2
  wire :ld2_fill_reset_d2
  wire :ld3_fill_reset_d2
  wire :ld0_fill_reset_d2_tmp
  wire :ld1_fill_reset_d2_tmp
  wire :ld2_fill_reset_d2_tmp
  wire :ld3_fill_reset_d2_tmp
  wire :ld0_l2bnk_dest, width: 5
  wire :ld1_l2bnk_dest, width: 5
  wire :ld2_l2bnk_dest, width: 5
  wire :ld3_l2bnk_dest, width: 5
  wire :ld1_vld_reset
  wire :ld1_pkt_vld
  wire :ld2_vld_reset
  wire :ld2_pkt_vld
  wire :ld3_vld_reset
  wire :ld3_pkt_vld
  wire :ld0_rawp_reset
  wire :ld0_rawp_en
  wire :ld0_rawp_disabled
  wire :ld1_rawp_reset
  wire :ld1_rawp_en
  wire :ld1_rawp_disabled
  wire :ld2_rawp_reset
  wire :ld2_rawp_en
  wire :ld2_rawp_disabled
  wire :ld3_rawp_reset
  wire :ld3_rawp_en
  wire :ld3_rawp_disabled
  wire :ld0_rawp_ackid, width: 3
  wire :ld1_rawp_ackid, width: 3
  wire :ld2_rawp_ackid, width: 3
  wire :ld3_rawp_ackid, width: 3
  wire :ld0_pcx_rq_vld
  wire :ld1_pcx_rq_vld
  wire :ld2_pcx_rq_vld
  wire :ld3_pcx_rq_vld
  wire :queue_write, width: 5
  wire :mcycle_squash_d1
  wire :st0_q_wr, width: 5
  wire :st1_q_wr, width: 5
  wire :st2_q_wr, width: 5
  wire :st3_q_wr, width: 5
  wire :sel_qentry0, width: 5
  wire :st0_atom_rq
  wire :st1_atom_rq
  wire :st2_atom_rq
  wire :st3_atom_rq
  wire :st0_atom_rq_d1
  wire :st1_atom_rq_d1
  wire :st2_atom_rq_d1
  wire :st3_atom_rq_d1
  wire :st0_cas_vld_d1
  wire :st1_cas_vld_d1
  wire :st2_cas_vld_d1
  wire :st3_cas_vld_d1
  wire :st0_atom_rq_d2
  wire :st1_atom_rq_d2
  wire :st2_atom_rq_d2
  wire :st3_atom_rq_d2
  wire :st0_cas_vld_d2
  wire :st1_cas_vld_d2
  wire :st2_cas_vld_d2
  wire :st3_cas_vld_d2
  wire :st_cas_rq_d2
  wire :st0_pcx_rq_vld
  wire :st1_pcx_rq_vld
  wire :st2_pcx_rq_vld
  wire :st3_pcx_rq_vld
  wire :st_atom_rq
  wire :st_atom_rq_d1
  wire :imiss_pcx_rq_vld
  wire :spc_pcx_req_update_g, width: 5
  wire :spc_pcx_req_update_w2, width: 5
  wire :strm_pcx_rq_vld
  wire :fwdpkt_rq_vld
  wire :intrpt_pcx_rq_vld
  wire :fpop_pcx_rq_vld
  wire :pre_qwr, width: 5
  wire :ld0_pcx_rq_sel
  wire :ld1_pcx_rq_sel
  wire :ld2_pcx_rq_sel
  wire :ld3_pcx_rq_sel
  wire :strm_pcx_rq_sel
  wire :intrpt_pcx_rq_sel
  wire :spc_pcx_req_g, width: 5
  wire :strm_l2bnk_addr, width: 2
  wire :ld0_l2bnk_addr, width: 3
  wire :ld1_l2bnk_addr, width: 3
  wire :ld2_l2bnk_addr, width: 3
  wire :ld3_l2bnk_addr, width: 3
  wire :current_pkt_dest, width: 5
  wire :ldst_va_m, width: 2
  wire :ldst_va_g, width: 2
  wire :ld_pkt_dest, width: 5
  wire :st_pkt_dest, width: 5
  wire :intrpt_l2bnk_dest, width: 5
  wire :pcx_req_squash_d1
  wire :pcx_req_squash_d2
  wire :intrpt_pcx_rq_sel_d1
  wire :intrpt_l2bnk_addr, width: 3
  wire :st0_pcx_rq_sel
  wire :st1_pcx_rq_sel
  wire :st2_pcx_rq_sel
  wire :st3_pcx_rq_sel
  wire :ld0_sec_hit_w2
  wire :ld1_sec_hit_w2
  wire :ld2_sec_hit_w2
  wire :ld3_sec_hit_w2
  wire :ld0_unfilled
  wire :ld1_unfilled
  wire :ld2_unfilled
  wire :ld3_unfilled
  wire :ld0_unfilled_tmp
  wire :ld1_unfilled_tmp
  wire :ld2_unfilled_tmp
  wire :ld3_unfilled_tmp
  wire :ld0_unfilled_wy, width: 2
  wire :ld1_unfilled_wy, width: 2
  wire :ld2_unfilled_wy, width: 2
  wire :ld3_unfilled_wy, width: 2
  wire :ld0_l2cache_rq
  wire :ld1_l2cache_rq
  wire :ld2_l2cache_rq
  wire :ld3_l2cache_rq
  wire :ld0_pcx_rq_sel_d1
  wire :ld1_pcx_rq_sel_d1
  wire :ld2_pcx_rq_sel_d1
  wire :ld3_pcx_rq_sel_d1
  wire :intrpt_pkt_vld
  wire :fwdpkt_pcx_rq_sel
  wire :fwdpkt_pcx_rq_sel_d1
  wire :fwdpkt_pcx_rq_sel_d2
  wire :fwdpkt_pcx_rq_sel_d3
  wire :reset
  wire :dbb_reset_l
  wire :clk
  wire :ldst_dbl_g
  wire :lsu_ld_sec_hit_l2access_w2
  wire :lsu_ld_sec_hit_wy_w2, width: 2
  wire :lsu_dtag_perror_w2, width: 4
  wire :lmq_enable_w2, width: 4
  wire :ld0_spec_pick_vld_g
  wire :ld0_spec_pick_vld_w2
  wire :ld1_spec_pick_vld_g
  wire :ld1_spec_pick_vld_w2
  wire :ld2_spec_pick_vld_g
  wire :ld2_spec_pick_vld_w2
  wire :ld3_spec_pick_vld_g
  wire :ld3_spec_pick_vld_w2
  wire :non_l2bnk_mx0_d1
  wire :non_l2bnk_mx1_d1
  wire :non_l2bnk_mx2_d1
  wire :non_l2bnk_mx3_d1
  wire :lsu_pcx_req_squash
  wire :spc_pcx_atom_pq_buf2
  wire :spc_pcx_req_pq_buf2, width: 5
  wire :lsu_ld0_pcx_rq_sel_d1
  wire :lsu_ld1_pcx_rq_sel_d1
  wire :lsu_ld2_pcx_rq_sel_d1
  wire :lsu_ld3_pcx_rq_sel_d1
  wire :ld_thrd_force_d1, width: 4
  wire :st_thrd_force_d1, width: 4
  wire :misc_thrd_force_d1, width: 4
  wire :ld_thrd_force_vld, width: 4
  wire :st_thrd_force_vld, width: 4
  wire :misc_thrd_force_vld, width: 4
  wire :all_thrd_force_vld, width: 4
  wire :ld_thrd_pick_din, width: 4
  wire :st_thrd_pick_din, width: 4
  wire :misc_thrd_pick_din, width: 4
  wire :ld_thrd_pick_status_din, width: 4
  wire :st_thrd_pick_status_din, width: 4
  wire :misc_thrd_pick_status_din, width: 4
  wire :ld_thrd_pick_status, width: 4
  wire :st_thrd_pick_status, width: 4
  wire :misc_thrd_pick_status, width: 4
  wire :ld_thrd_pick_rst
  wire :st_thrd_pick_rst
  wire :misc_thrd_pick_rst
  wire :all_thrd_pick_rst
  wire :atm_in_stb_g
  wire :ld_way_mx1_g, width: 2
  wire :ld_way_mx2_g, width: 2
  wire :ld_way_mx2_w2, width: 2
  wire :lsu_lmq_pkt_way_w2, width: 2
  wire :lmq0_pcx_pkt_way_tmp, width: 2
  wire :lmq1_pcx_pkt_way_tmp, width: 2
  wire :lmq2_pcx_pkt_way_tmp, width: 2
  wire :lmq3_pcx_pkt_way_tmp, width: 2
  wire :qword_access0
  wire :qword_access1
  wire :qword_access2
  wire :qword_access3
  wire :dfq_byp_tid_sel, width: 4
  wire :lsu_dfq_byp_tid_d1_sel_tmp, width: 4
  wire :thrid_m, width: 2
  wire :thrid_g, width: 2
  wire :flush_w_inst_vld_m
  wire :lsu_inst_vld_w
  wire :lsu_inst_vld_tmp
  wire :other_flush_pipe_w
  wire :qctl1_flush_pipe_w
  wire :ld_sec_hit_thrd0_w2
  wire :ld_sec_hit_thrd1_w2
  wire :ld_sec_hit_thrd2_w2
  wire :ld_sec_hit_thrd3_w2
  wire :lmq_byp_misc_sel_e, width: 4
  wire :lsu_lmq_byp_misc_sel_tmp, width: 4
  wire :ld0_inst_vld_m
  wire :ld1_inst_vld_m
  wire :ld2_inst_vld_m
  wire :ld3_inst_vld_m
  wire :ldst_fp_m
  wire :ldst_dbl_m
  wire :ld0_inst_vld_unflushed
  wire :ld1_inst_vld_unflushed
  wire :ld2_inst_vld_unflushed
  wire :ld3_inst_vld_unflushed
  wire :ldst_fp_g
  wire :thread0_m
  wire :thread1_m
  wire :thread2_m
  wire :thread3_m
  wire :thread0_g
  wire :thread1_g
  wire :thread2_g
  wire :thread3_g
  wire :ifu_destid_en
  wire :ifu_destid_d, width: 3
  wire :strm_pcx_rq_sel_d2
  wire :spu_ack_d1
  wire :strm_pkt_vld_unmasked
  wire :stb0_rqtype, width: 2
  wire :stb0_rqaddr, width: 3
  wire :stb1_rqtype, width: 2
  wire :stb1_rqaddr, width: 3
  wire :stb2_rqtype, width: 2
  wire :stb2_rqaddr, width: 3
  wire :stb3_rqtype, width: 2
  wire :stb3_rqaddr, width: 3
  wire :stb0_rd_for_pcx
  wire :stb1_rd_for_pcx
  wire :stb2_rd_for_pcx
  wire :stb3_rd_for_pcx
  wire :stb0_rd_for_pcx_tmp
  wire :stb1_rd_for_pcx_tmp
  wire :stb2_rd_for_pcx_tmp
  wire :stb3_rd_for_pcx_tmp
  wire :bld_thrd_din, width: 2
  wire :bld_thrd_dout, width: 2
  wire :bld_dcd_thrd, width: 4
  wire :ld_03_inst_vld_g
  wire :bld_pcx_rq_sel_d1
  wire :blk_asi_g
  wire :alt_space_m
  wire :alt_space_g
  wire :alt_space_w2
  wire :bld_w2
  wire :perr_ld_rq_kill_w2
  wire :bld_perr_kill_w2
  wire :bld_reset
  wire :bld_pcx_rq_sel
  wire :bld_dout_tmp
  wire :addr_b54, width: 2
  wire :pref_inst_m
  wire :pref_inst_g
  wire :ld0_l2cache_rq_w2
  wire :ld1_l2cache_rq_w2
  wire :ld2_l2cache_rq_w2
  wire :ld3_l2cache_rq_w2
  wire :pref_vld0_g
  wire :pref_vld1_g
  wire :pref_vld2_g
  wire :pref_vld3_g
  wire :pref_rq_vld0_g
  wire :pref_rq_vld1_g
  wire :pref_rq_vld2_g
  wire :pref_rq_vld3_g
  wire :pref_vld_g
  wire :ldquad_inst_g
  wire :io_ld
  wire :io_ld_w2
  wire :stb_not_empty
  wire :ldq_hit_g
  wire :ldq_hit_w2
  wire :ldq_stb_cam_hit
  wire :full_raw_g
  wire :partial_raw_g
  wire :full_raw_w2
  wire :partial_raw_w2
  wire :stb_cam_mhit_w2
  wire :stb_not_empty_w2
  wire :ld_stb_partial_raw_w2
  wire :stb_cam_hit_w2
  wire :ld0_ldbl_rq_w2
  wire :ld1_ldbl_rq_w2
  wire :ld2_ldbl_rq_w2
  wire :ld3_ldbl_rq_w2
  wire :pref_rq_vld0_w2
  wire :pref_rq_vld1_w2
  wire :pref_rq_vld2_w2
  wire :pref_rq_vld3_w2
  wire :non_l2bnk
  wire :non_l2bnk_w2
  wire :ldst_va_w2, width: 2
  wire :pref_rq_vld0_mx
  wire :pref_rq_vld1_mx
  wire :pref_rq_vld2_mx
  wire :pref_rq_vld3_mx
  wire :non_l2bnk_mx0
  wire :non_l2bnk_mx1
  wire :non_l2bnk_mx2
  wire :non_l2bnk_mx3
  wire :ldst_va_mx0, width: 2
  wire :ldst_va_mx1, width: 2
  wire :ldst_va_mx2, width: 2
  wire :ldst_va_mx3, width: 2
  wire :atomic_g
  wire :dbl_force_l2access_g
  wire :dbl_force_l2access_w2
  wire :atomic_w2
  wire :asi_internal_g
  wire :asi_internal_w2
  wire :ld0_l2cache_rq_kill
  wire :dtag_perr_pkt2_vld_d1, width: 4
  wire :ld0_l2cache_rq_g
  wire :ld0_pkt_vld_unmasked
  wire :ld1_pkt_vld_unmasked
  wire :ld2_pkt_vld_unmasked
  wire :ld3_pkt_vld_unmasked
  wire :pref_rq_vld0
  wire :atomic_or_ldxa_internal_rq_m
  wire :atomic_or_ldxa_internal_rq_g
  wire :ld0_spec_vld_g
  wire :ld0_pkt_vld_tmp
  wire :ld0_l2cache_rq_w2_tmp
  wire :ld0_l2cache_rq_g_tmp
  wire :ld0_unfilled_wy_en
  wire :ld0_l2cache_rq_tmp
  wire :ld0_l2bnk_addr_mx, width: 3
  wire :ld1_l2cache_rq_kill
  wire :ld1_l2cache_rq_g
  wire :pref_rq_vld1
  wire :ld1_spec_vld_g
  wire :ld1_pkt_vld_tmp
  wire :ld1_l2cache_rq_g_tmp
  wire :ld1_l2cache_rq_w2_tmp
  wire :ld1_unfilled_wy_en
  wire :ld1_l2cache_rq_tmp
  wire :ld1_l2bnk_addr_mx, width: 3
  wire :ld2_l2cache_rq_kill
  wire :ld2_l2cache_rq_g
  wire :pref_rq_vld2
  wire :ld2_spec_vld_g
  wire :ld2_pkt_vld_tmp
  wire :ld2_l2cache_rq_g_tmp
  wire :ld2_l2cache_rq_w2_tmp
  wire :ld2_unfilled_wy_en
  wire :ld2_l2cache_rq_tmp
  wire :ld2_l2bnk_addr_mx, width: 3
  wire :ld3_l2cache_rq_kill
  wire :ld3_l2cache_rq_g
  wire :pref_rq_vld3
  wire :ld3_spec_vld_g
  wire :ld3_pkt_vld_tmp
  wire :ld3_l2cache_rq_g_tmp
  wire :ld3_l2cache_rq_w2_tmp
  wire :ld3_unfilled_wy_en
  wire :ld3_l2cache_rq_tmp
  wire :ld3_l2bnk_addr_mx, width: 3
  wire :ld0_ldbl_rawp_en_w2
  wire :ld1_ldbl_rawp_en_w2
  wire :ld2_ldbl_rawp_en_w2
  wire :ld3_ldbl_rawp_en_w2
  wire :intrpt_pcx_rq_sel_d2
  wire :intrpt_vld_reset
  wire :intrpt_vld_en
  wire :intrpt_thread, width: 4
  wire :intrpt_clr
  wire :intrpt_pkt_vld_unmasked
  wire :intrpt_clr_d1
  wire :intrpt_cmplt, width: 4
  wire :fwd_int_fp_pcx_mx_sel_tmp, width: 3
  wire :st0_atomic_pend_d1
  wire :st1_atomic_pend_d1
  wire :st2_atomic_pend_d1
  wire :st3_atomic_pend_d1
  wire :spc_pcx_atom_w
  wire :spc_pcx_atom_pq_tmp
  wire :lsu_fwdpkt_vld_d1
  wire :fwdpkt_dest_d1, width: 5
  wire :fpop_q_wr, width: 5
  wire :all_pcx_rq_pick, width: 4
  wire :ld_events_raw, width: 4
  wire :ld3_pcx_rq_pick
  wire :ld2_pcx_rq_pick
  wire :ld1_pcx_rq_pick
  wire :ld0_pcx_rq_pick
  wire :ld0_nspec_pick_vld
  wire :ld1_nspec_pick_vld
  wire :ld2_nspec_pick_vld
  wire :ld3_nspec_pick_vld
  wire :st3_pcx_rq_pick
  wire :st2_pcx_rq_pick
  wire :st1_pcx_rq_pick
  wire :st0_pcx_rq_pick
  wire :pcx_rq_for_stb_en
  wire :st_events_raw, width: 4
  wire :stb_cam_hit_w
  wire :pcx_rq_for_stb_tmp, width: 4
  wire :st0_qmon_2entry_avail
  wire :st1_qmon_2entry_avail
  wire :st2_qmon_2entry_avail
  wire :st3_qmon_2entry_avail
  wire :strm_pcx_rq_pick
  wire :fpop_pcx_rq_pick
  wire :intrpt_pcx_rq_pick
  wire :fwdpkt_pcx_rq_pick
  wire :misc_events_raw, width: 4
  wire :fpop_qmon_2entry_avail
  wire :ld_pcx_rq_all
  wire :st_pcx_rq_all
  wire :misc_pcx_rq_all
  wire :all_pcx_rq_pick_no_iqual, width: 4
  wire :all_pick_status_set, width: 4
  wire :all_pcx_rq_dest_sel3
  wire :ld_pcxpkt_vld
  wire :ld_pcx_rq_sel, width: 4
  wire :dtag_perr_pkt2_vld, width: 4
  wire :ld_pcx_rq_sel_d1
  wire :st_pcx_rq_sel_d1
  wire :all_pcx_rq_pick_b2
  wire :pcx_pkt_src_sel_tmp, width: 4
  wire :misc_pkt_dest, width: 5
  wire :pcx_rq_sel
  wire :spc_pcx_req_pq_tmp, width: 5
  wire :mcycle_mask_qwr, width: 4
  wire :mcycle_mask_qwr_d1, width: 5
  wire :st0_atomic_pend
  wire :st1_atomic_pend
  wire :st2_atomic_pend
  wire :st3_atomic_pend
  wire :fpop_atomic_pend
  wire :fpop_atomic_pend_d1
  wire :error_en, width: 4
  wire :error_rst_thrd, width: 4
  wire :dtag_perror3
  wire :dtag_perror2
  wire :dtag_perror1
  wire :dtag_perror0
  wire :rstff_si
  wire :ff_ld_way_mx2_w2_q, width: 2
  wire :ff_ld_way_mx2_w2_se
  wire :ff_ld_way_mx2_w2_si, width: 2
  wire :ff_lmq0_pcx_pkt_way_en
  wire :ff_lmq0_pcx_pkt_way_q, width: 2
  wire :ff_lmq0_pcx_pkt_way_se
  wire :ff_lmq0_pcx_pkt_way_si, width: 2
  wire :ff_lmq1_pcx_pkt_way_en
  wire :ff_lmq1_pcx_pkt_way_q, width: 2
  wire :ff_lmq1_pcx_pkt_way_se
  wire :ff_lmq1_pcx_pkt_way_si, width: 2
  wire :ff_lmq2_pcx_pkt_way_en
  wire :ff_lmq2_pcx_pkt_way_q, width: 2
  wire :ff_lmq2_pcx_pkt_way_se
  wire :ff_lmq2_pcx_pkt_way_si, width: 2
  wire :ff_lmq3_pcx_pkt_way_en
  wire :ff_lmq3_pcx_pkt_way_q, width: 2
  wire :ff_lmq3_pcx_pkt_way_se
  wire :ff_lmq3_pcx_pkt_way_si, width: 2
  wire :ff_lmq0_qw_en
  wire :ff_lmq0_qw_se
  wire :ff_lmq0_qw_si
  wire :ff_lmq1_qw_en
  wire :ff_lmq1_qw_se
  wire :ff_lmq1_qw_si
  wire :ff_lmq2_qw_en
  wire :ff_lmq2_qw_se
  wire :ff_lmq2_qw_si
  wire :ff_lmq3_qw_en
  wire :ff_lmq3_qw_se
  wire :ff_lmq3_qw_si
  wire :dfq_byp_tid_sel_ff_q, width: 4
  wire :dfq_byp_tid_sel_ff_se
  wire :dfq_byp_tid_sel_ff_si, width: 4
  wire :stgm_thrid_q, width: 2
  wire :stgm_thrid_se
  wire :stgm_thrid_si, width: 2
  wire :stgg_thrid_q, width: 2
  wire :stgg_thrid_se
  wire :stgg_thrid_si, width: 2
  wire :stgw_ivld_se
  wire :stgw_ivld_si
  wire :ff_ld_sec_hit_thrd0to3_d1_din, width: 4
  wire :ff_ld_sec_hit_thrd0to3_d1_q, width: 4
  wire :ff_ld_sec_hit_thrd0to3_d1_se
  wire :ff_ld_sec_hit_thrd0to3_d1_si, width: 4
  wire :stgg_lbsel_q, width: 4
  wire :stgg_lbsel_se
  wire :stgg_lbsel_si, width: 4
  wire :stgm_ad_m_din, width: 6
  wire :stgm_ad_m_q, width: 6
  wire :stgm_ad_m_se
  wire :stgm_ad_m_si, width: 6
  wire :stgm_ad_g_din, width: 8
  wire :stgm_ad_g_q, width: 8
  wire :stgm_ad_g_se
  wire :stgm_ad_g_si, width: 8
  wire :ivld_stgw2_din, width: 4
  wire :ivld_stgw2_q, width: 4
  wire :ivld_stgw2_se
  wire :ivld_stgw2_si, width: 4
  wire :th_stgm_din, width: 4
  wire :th_stgm_q, width: 4
  wire :th_stgm_se
  wire :th_stgm_si, width: 4
  wire :th_stgg_din, width: 4
  wire :th_stgg_q, width: 4
  wire :th_stgg_se
  wire :th_stgg_si, width: 4
  wire :th_stgw2_din, width: 4
  wire :th_stgw2_q, width: 4
  wire :th_stgw2_se
  wire :th_stgw2_si, width: 4
  wire :ff_ifu_destid_d_q, width: 3
  wire :ff_ifu_destid_d_se
  wire :ff_ifu_destid_d_si, width: 3
  wire :fpst_stg_se
  wire :fpst_stg_si
  wire :fpop_vld_se
  wire :fpop_vld_si
  wire :fpatm_stg_se
  wire :fpatm_stg_si
  wire :rqsel_d2_se
  wire :rqsel_d2_si
  wire :spuack_d1_se
  wire :spuack_d1_si
  wire :ff_spu_lsu_ldst_pckt_d1_q, width: 2
  wire :ff_spu_lsu_ldst_pckt_d1_se
  wire :ff_spu_lsu_ldst_pckt_d1_si, width: 2
  wire :spu_pkt_vld_d1_se
  wire :spu_pkt_vld_d1_si
  wire :stgd1_s0rq_din, width: 5
  wire :stgd1_s0rq_q, width: 5
  wire :stgd1_s0rq_se
  wire :stgd1_s0rq_si, width: 5
  wire :stgd1_s1rq_din, width: 5
  wire :stgd1_s1rq_q, width: 5
  wire :stgd1_s1rq_se
  wire :stgd1_s1rq_si, width: 5
  wire :stgd1_s2rq_din, width: 5
  wire :stgd1_s2rq_q, width: 5
  wire :stgd1_s2rq_se
  wire :stgd1_s2rq_si, width: 5
  wire :stgd1_s3rq_din, width: 5
  wire :stgd1_s3rq_q, width: 5
  wire :stgd1_s3rq_se
  wire :stgd1_s3rq_si, width: 5
  wire :stgd1_rdpcx_q, width: 4
  wire :stgd1_rdpcx_se
  wire :stgd1_rdpcx_si, width: 4
  wire :stgg_blkasi_se
  wire :stgg_blkasi_si
  wire :stgm_bldhlpr_se
  wire :stgm_bldhlpr_si
  wire :stgg_bldhlpr_se
  wire :stgg_bldhlpr_si
  wire :stg_aspacem_se
  wire :stg_aspacem_si
  wire :stg_aspaceg_se
  wire :stg_aspaceg_si
  wire :stg_aspacew2_se
  wire :stg_aspacew2_si
  wire :bldstg_se
  wire :bldstg_si
  wire :bld_thrd_q, width: 2
  wire :bld_thrd_se
  wire :bld_thrd_si, width: 2
  wire :bld_pcx_cnt_din, width: 3
  wire :bld_pcx_cnt_q, width: 3
  wire :bld_pcx_cnt_se
  wire :bld_pcx_cnt_si, width: 3
  wire :bannul_d1_q, width: 4
  wire :bannul_d1_se
  wire :bannul_d1_si, width: 4
  wire :bld_cpx_cnt_q, width: 3
  wire :bld_cpx_cnt_se
  wire :bld_cpx_cnt_si, width: 3
  wire :bld_cnt_stg_q, width: 3
  wire :bld_cnt_stg_se
  wire :bld_cnt_stg_si, width: 3
  wire :blkrq_d1_q, width: 2
  wire :blkrq_d1_se
  wire :blkrq_d1_si, width: 2
  wire :stgm_prf_se
  wire :stgm_prf_si
  wire :stgg_prf_se
  wire :stgg_prf_si
  wire :stgg_dmiss_din, width: 4
  wire :stgg_dmiss_q, width: 4
  wire :stgg_dmiss_se
  wire :stgg_dmiss_si, width: 4
  wire :ldq_stgg_se
  wire :ldq_stgg_si
  wire :stgw2_rawcond_din, width: 6
  wire :stgw2_rawcond_q, width: 6
  wire :stgw2_rawcond_se
  wire :stgw2_rawcond_si, width: 6
  wire :stgw2_l2crqmx_din, width: 7
  wire :stgw2_l2crqmx_q, width: 7
  wire :stgw2_l2crqmx_se
  wire :stgw2_l2crqmx_si, width: 7
  wire :stgw2_atm_din, width: 2
  wire :stgw2_atm_q, width: 2
  wire :stgw2_atm_se
  wire :stgw2_atm_si, width: 2
  wire :stgw2_perrkill_se
  wire :stgw2_perrkill_si
  wire :stgg_intasi_se
  wire :stgg_intasi_si
  wire :stgw2_intasi_se
  wire :stgw2_intasi_si
  wire :ld0_vld_din, width: 2
  wire :ld0_vld_q, width: 2
  wire :ld0_vld_se
  wire :ld0_vld_si, width: 2
  wire :ff_atomic_or_ldxa_internal_rq_g_se
  wire :ff_atomic_or_ldxa_internal_rq_g_si
  wire :ff_ld0_spec_pick_vld_w2_se
  wire :ff_ld0_spec_pick_vld_w2_si
  wire :stgm_lduwyd1_din, width: 4
  wire :stgm_lduwyd1_q, width: 4
  wire :stgm_lduwyd1_se
  wire :stgm_lduwyd1_si, width: 4
  wire :stgm_lduwyd2_din, width: 4
  wire :stgm_lduwyd2_q, width: 4
  wire :stgm_lduwyd2_se
  wire :stgm_lduwyd2_si, width: 4
  wire :ff_ld0_l2cache_rq_w2_se
  wire :ff_ld0_l2cache_rq_w2_si
  wire :ld0out_state_se
  wire :ld0out_state_si
  wire :ld0out_state_way_q, width: 2
  wire :ld0out_state_way_se
  wire :ld0out_state_way_si, width: 2
  wire :ld0_l2bnka_din, width: 3
  wire :ld0_l2bnka_q, width: 3
  wire :ld0_l2bnka_se
  wire :ld0_l2bnka_si, width: 3
  wire :ff_non_l2bnk_mx0_d1_se
  wire :ff_non_l2bnk_mx0_d1_si
  wire :ld1_vld_din, width: 2
  wire :ld1_vld_q, width: 2
  wire :ld1_vld_se
  wire :ld1_vld_si, width: 2
  wire :ff_ld1_spec_pick_vld_w2_se
  wire :ff_ld1_spec_pick_vld_w2_si
  wire :ff_ld1_l2cache_rq_w2_se
  wire :ff_ld1_l2cache_rq_w2_si
  wire :ld1out_state_se
  wire :ld1out_state_si
  wire :ld1out_state_way_q, width: 2
  wire :ld1out_state_way_se
  wire :ld1out_state_way_si, width: 2
  wire :ld1_l2bnka_din, width: 3
  wire :ld1_l2bnka_q, width: 3
  wire :ld1_l2bnka_se
  wire :ld1_l2bnka_si, width: 3
  wire :ff_non_l2bnk_mx1_d1_se
  wire :ff_non_l2bnk_mx1_d1_si
  wire :ld2_vld_din, width: 2
  wire :ld2_vld_q, width: 2
  wire :ld2_vld_se
  wire :ld2_vld_si, width: 2
  wire :ff_ld2_spec_pick_vld_w2_se
  wire :ff_ld2_spec_pick_vld_w2_si
  wire :ff_ld2_l2cache_rq_w2_se
  wire :ff_ld2_l2cache_rq_w2_si
  wire :ld2out_state_se
  wire :ld2out_state_si
  wire :ld2out_state_way_q, width: 2
  wire :ld2out_state_way_se
  wire :ld2out_state_way_si, width: 2
  wire :ld2_l2bnka_din, width: 3
  wire :ld2_l2bnka_q, width: 3
  wire :ld2_l2bnka_se
  wire :ld2_l2bnka_si, width: 3
  wire :ff_non_l2bnk_mx2_d1_se
  wire :ff_non_l2bnk_mx2_d1_si
  wire :ld3_vld_din, width: 2
  wire :ld3_vld_q, width: 2
  wire :ld3_vld_se
  wire :ld3_vld_si, width: 2
  wire :ff_ld3_spec_pick_vld_w2_se
  wire :ff_ld3_spec_pick_vld_w2_si
  wire :ff_ld3_l2cache_rq_w2_se
  wire :ff_ld3_l2cache_rq_w2_si
  wire :ld3out_state_se
  wire :ld3out_state_si
  wire :ld3out_state_way_q, width: 2
  wire :ld3out_state_way_se
  wire :ld3out_state_way_si, width: 2
  wire :ld3_l2bnka_din, width: 3
  wire :ld3_l2bnka_q, width: 3
  wire :ld3_l2bnka_se
  wire :ld3_l2bnka_si, width: 3
  wire :ff_non_l2bnk_mx3_d1_se
  wire :ff_non_l2bnk_mx3_d1_si
  wire :stgm_cas_se
  wire :stgm_cas_si
  wire :stgg_cas_se
  wire :stgg_cas_si
  wire :ff_pcx_rq_for_stb_d1_q, width: 4
  wire :ff_pcx_rq_for_stb_d1_se
  wire :ff_pcx_rq_for_stb_d1_si, width: 4
  wire :srqsel_d1_q, width: 4
  wire :srqsel_d1_se
  wire :srqsel_d1_si, width: 4
  wire :srqsel_d2_din, width: 4
  wire :srqsel_d2_q, width: 4
  wire :srqsel_d2_se
  wire :srqsel_d2_si, width: 4
  wire :srqsel_d3_din, width: 4
  wire :srqsel_d3_q, width: 4
  wire :srqsel_d3_se
  wire :srqsel_d3_si, width: 4
  wire :ldrawp0_dis_se
  wire :ldrawp0_dis_si
  wire :ldrawp0_ackid_q, width: 3
  wire :ldrawp0_ackid_se
  wire :ldrawp0_ackid_si, width: 3
  wire :ldrawp1_dis_se
  wire :ldrawp1_dis_si
  wire :ldrawp1_ackid_q, width: 3
  wire :ldrawp1_ackid_se
  wire :ldrawp1_ackid_si, width: 3
  wire :ldrawp2_dis_se
  wire :ldrawp2_dis_si
  wire :ldrawp2_ackid_q, width: 3
  wire :ldrawp2_ackid_se
  wire :ldrawp2_ackid_si, width: 3
  wire :ldrawp3_dis_se
  wire :ldrawp3_dis_si
  wire :ldrawp3_ackid_q, width: 3
  wire :ldrawp3_ackid_se
  wire :ldrawp3_ackid_si, width: 3
  wire :intpkt_stgd2_se
  wire :intpkt_stgd2_si
  wire :intrpt_vld_se
  wire :intrpt_vld_si
  wire :intclr_stgd1_se
  wire :intclr_stgd1_si
  wire :intrpt_stg_q, width: 4
  wire :intrpt_stg_se
  wire :intrpt_stg_si, width: 4
  wire :intrpt_l2bnka_din, width: 3
  wire :intrpt_l2bnka_q, width: 3
  wire :intrpt_l2bnka_se
  wire :intrpt_l2bnka_si, width: 3
  wire :ff_lmq_enable_w2_q, width: 4
  wire :ff_lmq_enable_w2_se
  wire :ff_lmq_enable_w2_si, width: 4
  wire :avlds_d1_din, width: 8
  wire :avlds_d1_q, width: 8
  wire :avlds_d1_se
  wire :avlds_d1_si, width: 8
  wire :avlds_d2_din, width: 8
  wire :avlds_d2_q, width: 8
  wire :avlds_d2_se
  wire :avlds_d2_si, width: 8
  wire :ff_st_atom_pq_se
  wire :ff_st_atom_pq_si
  wire :ff_spc_pcx_atom_pq_se
  wire :ff_spc_pcx_atom_pq_si
  wire :fvld_stgd1_din, width: 6
  wire :fvld_stgd1_q, width: 6
  wire :fvld_stgd1_se
  wire :fvld_stgd1_si, width: 6
  wire :ld4_rrobin_pick_one_hot, width: 4
  wire :ld4_rrobin_si
  wire :ld4_rrobin_events, width: 4
  wire :ld4_rrobin_events_picked, width: 4
  wire :st4_rrobin_pick_one_hot, width: 4
  wire :st4_rrobin_si
  wire :st4_rrobin_events, width: 4
  wire :stb_cam_hit_stg_w2_se
  wire :stb_cam_hit_stg_w2_si
  wire :misc4_rrobin_pick_one_hot, width: 4
  wire :misc4_rrobin_si
  wire :misc4_rrobin_events, width: 4
  wire :misc4_rrobin_events_picked, width: 4
  wire :all4_rrobin_pick_one_hot, width: 4
  wire :all4_rrobin_si
  wire :all4_rrobin_events, width: 4
  wire :lrsel_stgd1_din, width: 4
  wire :lrsel_stgd1_q, width: 4
  wire :lrsel_stgd1_se
  wire :lrsel_stgd1_si, width: 4
  wire :lrsel_stgd2_din, width: 4
  wire :lrsel_stgd2_q, width: 4
  wire :lrsel_stgd2_se
  wire :lrsel_stgd2_si, width: 4
  wire :icindx_stgd1_se
  wire :icindx_stgd1_si
  wire :ff_dtag_perr_pkt2_vld_d1_q, width: 4
  wire :ff_dtag_perr_pkt2_vld_d1_se
  wire :ff_dtag_perr_pkt2_vld_d1_si, width: 4
  wire :sqsh_stgd1_se
  wire :sqsh_stgd1_si
  wire :sqsh_stgd2_se
  wire :sqsh_stgd2_si
  wire :rsel_stgd1_din, width: 5
  wire :rsel_stgd1_q, width: 5
  wire :rsel_stgd1_se
  wire :rsel_stgd1_si, width: 5
  wire :imrqs_stgd2_se
  wire :imrqs_stgd2_si
  wire :fwdrqs_stgd2_se
  wire :fwdrqs_stgd2_si
  wire :fwdrqs_stgd3_se
  wire :fwdrqs_stgd3_si
  wire :fpop_stgd2_se
  wire :fpop_stgd2_si
  wire :pick_stgd1_din, width: 2
  wire :pick_stgd1_q, width: 2
  wire :pick_stgd1_se
  wire :pick_stgd1_si, width: 2
  wire :ldsel_dest_dout, width: 5
  wire :stsel_dest_dout, width: 5
  wire :miscsel_dest_dout, width: 5
  wire :sel_final_dest_dout, width: 5
  wire :sel_final_dest_sel0
  wire :sel_final_dest_sel1
  wire :sel_final_dest_sel2
  wire :rq_stgpq_q, width: 5
  wire :rq_stgpq_se
  wire :rq_stgpq_si, width: 5
  wire :UZfix_spc_pcx_req_pq0_buf1_z
  wire :UZfix_spc_pcx_req_pq0_buf1_a
  wire :UZfix_spc_pcx_req_pq1_buf1_z
  wire :UZfix_spc_pcx_req_pq1_buf1_a
  wire :UZfix_spc_pcx_req_pq2_buf1_z
  wire :UZfix_spc_pcx_req_pq2_buf1_a
  wire :UZfix_spc_pcx_req_pq3_buf1_z
  wire :UZfix_spc_pcx_req_pq3_buf1_a
  wire :UZfix_spc_pcx_req_pq4_buf1_z
  wire :UZfix_spc_pcx_req_pq4_buf1_a
  wire :UZsize_spc_pcx_req_pq0_buf2_z
  wire :UZsize_spc_pcx_req_pq0_buf2_a
  wire :UZsize_spc_pcx_req_pq1_buf2_z
  wire :UZsize_spc_pcx_req_pq1_buf2_a
  wire :UZsize_spc_pcx_req_pq2_buf2_z
  wire :UZsize_spc_pcx_req_pq2_buf2_a
  wire :UZsize_spc_pcx_req_pq3_buf2_z
  wire :UZsize_spc_pcx_req_pq3_buf2_a
  wire :UZsize_spc_pcx_req_pq4_buf2_z
  wire :UZsize_spc_pcx_req_pq4_buf2_a
  wire :urq_stgpq_q, width: 5
  wire :urq_stgpq_se
  wire :urq_stgpq_si, width: 5
  wire :ff_st0to3_atomic_pend_d1_din, width: 4
  wire :ff_st0to3_atomic_pend_d1_q, width: 4
  wire :ff_st0to3_atomic_pend_d1_se
  wire :ff_st0to3_atomic_pend_d1_si, width: 4
  wire :ff_fpop_atomic_pend_d1_se
  wire :ff_fpop_atomic_pend_d1_si
  wire :ff_mcycle_mask_qwr_b4to0_din, width: 5
  wire :ff_mcycle_mask_qwr_b4to0_q, width: 5
  wire :ff_mcycle_mask_qwr_b4to0_se
  wire :ff_mcycle_mask_qwr_b4to0_si, width: 5
  wire :l2bank0_qmon_qwrite
  wire :l2bank0_qmon_sel_qentry0
  wire :l2bank0_qmon_si
  wire :l2bank0_qmon_send_by_pcx
  wire :l2bank0_qmon_send_to_pcx
  wire :l2bank1_qmon_qwrite
  wire :l2bank1_qmon_sel_qentry0
  wire :l2bank1_qmon_si
  wire :l2bank1_qmon_send_by_pcx
  wire :l2bank1_qmon_send_to_pcx
  wire :l2bank2_qmon_qwrite
  wire :l2bank2_qmon_sel_qentry0
  wire :l2bank2_qmon_si
  wire :l2bank2_qmon_send_by_pcx
  wire :l2bank2_qmon_send_to_pcx
  wire :l2bank3_qmon_qwrite
  wire :l2bank3_qmon_sel_qentry0
  wire :l2bank3_qmon_si
  wire :l2bank3_qmon_send_by_pcx
  wire :l2bank3_qmon_send_to_pcx
  wire :fpiobridge_qmon_qwrite
  wire :fpiobridge_qmon_sel_qentry0
  wire :fpiobridge_qmon_si
  wire :fpiobridge_qmon_send_by_pcx
  wire :fpiobridge_qmon_send_to_pcx
  wire :error_t0_rst
  wire :error_t0_en
  wire :error_t0_se
  wire :error_t0_si
  wire :error_t1_rst
  wire :error_t1_en
  wire :error_t1_se
  wire :error_t1_si
  wire :error_t2_rst
  wire :error_t2_en
  wire :error_t2_se
  wire :error_t2_si
  wire :error_t3_rst
  wire :error_t3_en
  wire :error_t3_se
  wire :error_t3_si
  wire :ff_ld_thrd_force_q, width: 4
  wire :ff_ld_thrd_force_se
  wire :ff_ld_thrd_force_si, width: 4
  wire :ff_st_thrd_force_q, width: 4
  wire :ff_st_thrd_force_se
  wire :ff_st_thrd_force_si, width: 4
  wire :ff_misc_thrd_force_q, width: 4
  wire :ff_misc_thrd_force_se
  wire :ff_misc_thrd_force_si, width: 4
  wire :lsu_stb_rd_tid_0_0
  wire :lsu_stb_rd_tid_1_1
  wire :lsu_sscan_data_3_0, width: 4
  wire :lsu_sscan_data_7_4, width: 4
  wire :dfq_byp_tid_sel_0_0
  wire :dfq_byp_tid_sel_1_1
  wire :dfq_byp_tid_sel_2_2
  wire :dfq_byp_tid_sel_3_3
  wire :lsu_dfq_byp_tid_d1_sel_2_0, width: 3
  wire :lsu_dfq_byp_tid_d1_sel_3_3
  wire :lmq_byp_misc_sel_e_0_0
  wire :lmq_byp_misc_sel_e_1_1
  wire :lmq_byp_misc_sel_e_2_2
  wire :lmq_byp_misc_sel_e_3_3
  wire :lsu_lmq_byp_misc_sel_2_0, width: 3
  wire :lsu_lmq_byp_misc_sel_3_3
  wire :imiss_l2bnk_dest_0_0
  wire :imiss_l2bnk_dest_1_1
  wire :imiss_l2bnk_dest_2_2
  wire :imiss_l2bnk_dest_3_3
  wire :imiss_l2bnk_dest_4_4
  wire :strm_l2bnk_dest_0_0
  wire :strm_l2bnk_dest_1_1
  wire :strm_l2bnk_dest_2_2
  wire :strm_l2bnk_dest_3_3
  wire :st0_l2bnk_dest_0_0
  wire :st0_l2bnk_dest_1_1
  wire :st0_l2bnk_dest_2_2
  wire :st0_l2bnk_dest_3_3
  wire :st0_l2bnk_dest_4_4
  wire :st1_l2bnk_dest_0_0
  wire :st1_l2bnk_dest_1_1
  wire :st1_l2bnk_dest_2_2
  wire :st1_l2bnk_dest_3_3
  wire :st1_l2bnk_dest_4_4
  wire :st2_l2bnk_dest_0_0
  wire :st2_l2bnk_dest_1_1
  wire :st2_l2bnk_dest_2_2
  wire :st2_l2bnk_dest_3_3
  wire :st2_l2bnk_dest_4_4
  wire :st3_l2bnk_dest_0_0
  wire :st3_l2bnk_dest_1_1
  wire :st3_l2bnk_dest_2_2
  wire :st3_l2bnk_dest_3_3
  wire :st3_l2bnk_dest_4_4
  wire :bld_thrd_din_0_0
  wire :bld_thrd_din_1_1
  wire :bld_dcd_thrd_0_0
  wire :bld_dcd_thrd_1_1
  wire :bld_dcd_thrd_2_2
  wire :bld_dcd_thrd_3_3
  wire :bld_annul_0_0
  wire :bld_annul_1_1
  wire :bld_annul_2_2
  wire :bld_annul_3_3
  wire :ld0_l2bnk_dest_0_0
  wire :ld0_l2bnk_dest_1_1
  wire :ld0_l2bnk_dest_2_2
  wire :ld0_l2bnk_dest_3_3
  wire :ld0_l2bnk_dest_4_4
  wire :ld1_l2bnk_dest_0_0
  wire :ld1_l2bnk_dest_1_1
  wire :ld1_l2bnk_dest_2_2
  wire :ld1_l2bnk_dest_3_3
  wire :ld1_l2bnk_dest_4_4
  wire :ld2_l2bnk_dest_0_0
  wire :ld2_l2bnk_dest_1_1
  wire :ld2_l2bnk_dest_2_2
  wire :ld2_l2bnk_dest_3_3
  wire :ld2_l2bnk_dest_4_4
  wire :ld3_l2bnk_dest_0_0
  wire :ld3_l2bnk_dest_1_1
  wire :ld3_l2bnk_dest_2_2
  wire :ld3_l2bnk_dest_3_3
  wire :ld3_l2bnk_dest_4_4
  wire :intrpt_thread_0_0
  wire :intrpt_thread_1_1
  wire :intrpt_thread_2_2
  wire :intrpt_thread_3_3
  wire :intrpt_cmplt_0_0
  wire :intrpt_cmplt_1_1
  wire :intrpt_cmplt_2_2
  wire :intrpt_cmplt_3_3
  wire :intrpt_l2bnk_dest_0_0
  wire :intrpt_l2bnk_dest_1_1
  wire :intrpt_l2bnk_dest_2_2
  wire :intrpt_l2bnk_dest_3_3
  wire :intrpt_l2bnk_dest_4_4
  wire :lmq_enable_0_0
  wire :lmq_enable_1_1
  wire :lmq_enable_2_2
  wire :lmq_enable_3_3
  wire :fwd_int_fp_pcx_mx_sel_tmp_0_0
  wire :fwd_int_fp_pcx_mx_sel_tmp_2_2
  wire :fwd_int_fp_pcx_mx_sel_1_0, width: 2
  wire :fwd_int_fp_pcx_mx_sel_2_2
  wire :ld_events_raw_0_0
  wire :ld_events_raw_1_1
  wire :ld_events_raw_2_2
  wire :ld_events_raw_3_3
  wire :st_events_raw_0_0
  wire :st_events_raw_1_1
  wire :st_events_raw_2_2
  wire :st_events_raw_3_3
  wire :pcx_rq_for_stb_tmp_0_0
  wire :pcx_rq_for_stb_tmp_1_1
  wire :pcx_rq_for_stb_tmp_2_2
  wire :pcx_rq_for_stb_tmp_3_3
  wire :pcx_rq_for_stb_0_0
  wire :pcx_rq_for_stb_1_1
  wire :pcx_rq_for_stb_2_2
  wire :pcx_rq_for_stb_3_3
  wire :misc_events_raw_0_0
  wire :misc_events_raw_1_1
  wire :misc_events_raw_2_2
  wire :misc_events_raw_3_3
  wire :all_pick_status_set_1_1
  wire :all_pick_status_set_2_2
  wire :all_pick_status_set_3_3
  wire :all_pcx_rq_pick_0_0
  wire :all_pcx_rq_pick_3_1, width: 3
  wire :ld_pcx_rq_sel_0_0
  wire :ld_pcx_rq_sel_1_1
  wire :ld_pcx_rq_sel_2_2
  wire :ld_pcx_rq_sel_3_3
  wire :lsu_ld_pcx_rq_mxsel_2_0, width: 3
  wire :lsu_ld_pcx_rq_mxsel_3_3
  wire :ld_pcx_thrd_0_0
  wire :ld_pcx_thrd_1_1
  wire :dtag_perr_pkt2_vld_0_0
  wire :dtag_perr_pkt2_vld_1_1
  wire :dtag_perr_pkt2_vld_2_2
  wire :dtag_perr_pkt2_vld_3_3
  wire :pcx_pkt_src_sel_tmp_0_0
  wire :pcx_pkt_src_sel_tmp_2_2
  wire :pcx_pkt_src_sel_tmp_3_3
  wire :pcx_pkt_src_sel_0_0
  wire :pcx_pkt_src_sel_1_1
  wire :pcx_pkt_src_sel_3_2, width: 2
  wire :error_en_0_0
  wire :error_en_1_1
  wire :error_en_2_2
  wire :error_en_3_3
  wire :error_rst_thrd_0_0
  wire :error_rst_thrd_1_1
  wire :error_rst_thrd_2_2
  wire :error_rst_thrd_3_3
  wire :ld_thrd_pick_din_0_0
  wire :ld_thrd_pick_din_1_1
  wire :ld_thrd_pick_din_2_2
  wire :ld_thrd_pick_din_3_3
  wire :st_thrd_pick_din_0_0
  wire :st_thrd_pick_din_1_1
  wire :st_thrd_pick_din_2_2
  wire :st_thrd_pick_din_3_3
  wire :misc_thrd_pick_din_0_0
  wire :misc_thrd_pick_din_1_1
  wire :misc_thrd_pick_din_2_2
  wire :misc_thrd_pick_din_3_3
  wire :ld_thrd_force_vld_0_0
  wire :ld_thrd_force_vld_1_1
  wire :ld_thrd_force_vld_2_2
  wire :ld_thrd_force_vld_3_3
  wire :st_thrd_force_vld_0_0
  wire :st_thrd_force_vld_1_1
  wire :st_thrd_force_vld_2_2
  wire :st_thrd_force_vld_3_3
  wire :misc_thrd_force_vld_0_0
  wire :misc_thrd_force_vld_1_1
  wire :misc_thrd_force_vld_2_2
  wire :misc_thrd_force_vld_3_3
  wire :all_thrd_force_vld_1_1
  wire :all_thrd_force_vld_2_2
  wire :all_thrd_force_vld_3_3

  instance :rstff, DffrlAsync, SIZE: 1
  port :grst_l => [:rstff, :din]
  port :clk => [:rstff, :clk]
  port :arst_l => [:rstff, :rst_l]
  port [:rstff, :q] => :dbb_reset_l
  port :se => [:rstff, :se]
  port :rstff_si => [:rstff, :si]

  instance :ff_ld_way_mx2_w2, DffS76, SIZE: 2
  port :ld_way_mx2_g => [:ff_ld_way_mx2_w2, :din]
  port :clk => [:ff_ld_way_mx2_w2, :clk]
  port [:ff_ld_way_mx2_w2, :q] => :ff_ld_way_mx2_w2_q
  port :ff_ld_way_mx2_w2_se => [:ff_ld_way_mx2_w2, :se]
  port :ff_ld_way_mx2_w2_si => [:ff_ld_way_mx2_w2, :si]

  instance :ff_lmq0_pcx_pkt_way, DffeS166, SIZE: 2
  port :lsu_lmq_pkt_way_w2 => [:ff_lmq0_pcx_pkt_way, :din]
  port :ff_lmq0_pcx_pkt_way_en => [:ff_lmq0_pcx_pkt_way, :en]
  port :clk => [:ff_lmq0_pcx_pkt_way, :clk]
  port [:ff_lmq0_pcx_pkt_way, :q] => :ff_lmq0_pcx_pkt_way_q
  port :ff_lmq0_pcx_pkt_way_se => [:ff_lmq0_pcx_pkt_way, :se]
  port :ff_lmq0_pcx_pkt_way_si => [:ff_lmq0_pcx_pkt_way, :si]

  instance :ff_lmq1_pcx_pkt_way, DffeS166, SIZE: 2
  port :lsu_lmq_pkt_way_w2 => [:ff_lmq1_pcx_pkt_way, :din]
  port :ff_lmq1_pcx_pkt_way_en => [:ff_lmq1_pcx_pkt_way, :en]
  port :clk => [:ff_lmq1_pcx_pkt_way, :clk]
  port [:ff_lmq1_pcx_pkt_way, :q] => :ff_lmq1_pcx_pkt_way_q
  port :ff_lmq1_pcx_pkt_way_se => [:ff_lmq1_pcx_pkt_way, :se]
  port :ff_lmq1_pcx_pkt_way_si => [:ff_lmq1_pcx_pkt_way, :si]

  instance :ff_lmq2_pcx_pkt_way, DffeS166, SIZE: 2
  port :lsu_lmq_pkt_way_w2 => [:ff_lmq2_pcx_pkt_way, :din]
  port :ff_lmq2_pcx_pkt_way_en => [:ff_lmq2_pcx_pkt_way, :en]
  port :clk => [:ff_lmq2_pcx_pkt_way, :clk]
  port [:ff_lmq2_pcx_pkt_way, :q] => :ff_lmq2_pcx_pkt_way_q
  port :ff_lmq2_pcx_pkt_way_se => [:ff_lmq2_pcx_pkt_way, :se]
  port :ff_lmq2_pcx_pkt_way_si => [:ff_lmq2_pcx_pkt_way, :si]

  instance :ff_lmq3_pcx_pkt_way, DffeS166, SIZE: 2
  port :lsu_lmq_pkt_way_w2 => [:ff_lmq3_pcx_pkt_way, :din]
  port :ff_lmq3_pcx_pkt_way_en => [:ff_lmq3_pcx_pkt_way, :en]
  port :clk => [:ff_lmq3_pcx_pkt_way, :clk]
  port [:ff_lmq3_pcx_pkt_way, :q] => :ff_lmq3_pcx_pkt_way_q
  port :ff_lmq3_pcx_pkt_way_se => [:ff_lmq3_pcx_pkt_way, :se]
  port :ff_lmq3_pcx_pkt_way_si => [:ff_lmq3_pcx_pkt_way, :si]

  instance :ff_lmq0_qw, DffeS113, SIZE: 1
  port :lsu_quad_word_access_g => [:ff_lmq0_qw, :din]
  port :ff_lmq0_qw_en => [:ff_lmq0_qw, :en]
  port :clk => [:ff_lmq0_qw, :clk]
  port [:ff_lmq0_qw, :q] => :qword_access0
  port :ff_lmq0_qw_se => [:ff_lmq0_qw, :se]
  port :ff_lmq0_qw_si => [:ff_lmq0_qw, :si]

  instance :ff_lmq1_qw, DffeS113, SIZE: 1
  port :lsu_quad_word_access_g => [:ff_lmq1_qw, :din]
  port :ff_lmq1_qw_en => [:ff_lmq1_qw, :en]
  port :clk => [:ff_lmq1_qw, :clk]
  port [:ff_lmq1_qw, :q] => :qword_access1
  port :ff_lmq1_qw_se => [:ff_lmq1_qw, :se]
  port :ff_lmq1_qw_si => [:ff_lmq1_qw, :si]

  instance :ff_lmq2_qw, DffeS113, SIZE: 1
  port :lsu_quad_word_access_g => [:ff_lmq2_qw, :din]
  port :ff_lmq2_qw_en => [:ff_lmq2_qw, :en]
  port :clk => [:ff_lmq2_qw, :clk]
  port [:ff_lmq2_qw, :q] => :qword_access2
  port :ff_lmq2_qw_se => [:ff_lmq2_qw, :se]
  port :ff_lmq2_qw_si => [:ff_lmq2_qw, :si]

  instance :ff_lmq3_qw, DffeS113, SIZE: 1
  port :lsu_quad_word_access_g => [:ff_lmq3_qw, :din]
  port :ff_lmq3_qw_en => [:ff_lmq3_qw, :en]
  port :clk => [:ff_lmq3_qw, :clk]
  port [:ff_lmq3_qw, :q] => :qword_access3
  port :ff_lmq3_qw_se => [:ff_lmq3_qw, :se]
  port :ff_lmq3_qw_si => [:ff_lmq3_qw, :si]

  instance :dfq_byp_tid_sel_ff, DffeS, SIZE: 4
  port :dfq_byp_tid_sel => [:dfq_byp_tid_sel_ff, :din]
  port :dfq_byp_ff_en => [:dfq_byp_tid_sel_ff, :en]
  port :clk => [:dfq_byp_tid_sel_ff, :clk]
  port [:dfq_byp_tid_sel_ff, :q] => :dfq_byp_tid_sel_ff_q
  port :dfq_byp_tid_sel_ff_se => [:dfq_byp_tid_sel_ff, :se]
  port :dfq_byp_tid_sel_ff_si => [:dfq_byp_tid_sel_ff, :si]

  instance :stgm_thrid, DffS76, SIZE: 2
  port :ifu_tlu_thrid_e => [:stgm_thrid, :din]
  port :clk => [:stgm_thrid, :clk]
  port [:stgm_thrid, :q] => :stgm_thrid_q
  port :stgm_thrid_se => [:stgm_thrid, :se]
  port :stgm_thrid_si => [:stgm_thrid, :si]

  instance :stgg_thrid, DffS76, SIZE: 2
  port :thrid_m => [:stgg_thrid, :din]
  port :clk => [:stgg_thrid, :clk]
  port [:stgg_thrid, :q] => :stgg_thrid_q
  port :stgg_thrid_se => [:stgg_thrid, :se]
  port :stgg_thrid_si => [:stgg_thrid, :si]

  instance :stgw_ivld, DffS0, SIZE: 1
  port :flush_w_inst_vld_m => [:stgw_ivld, :din]
  port :clk => [:stgw_ivld, :clk]
  port [:stgw_ivld, :q] => :lsu_inst_vld_tmp
  port :stgw_ivld_se => [:stgw_ivld, :se]
  port :stgw_ivld_si => [:stgw_ivld, :si]

  instance :ff_ld_sec_hit_thrd0to3_d1, DffS73, SIZE: 4
  port :ff_ld_sec_hit_thrd0to3_d1_din => [:ff_ld_sec_hit_thrd0to3_d1, :din]
  port :clk => [:ff_ld_sec_hit_thrd0to3_d1, :clk]
  port [:ff_ld_sec_hit_thrd0to3_d1, :q] => :ff_ld_sec_hit_thrd0to3_d1_q
  port :ff_ld_sec_hit_thrd0to3_d1_se => [:ff_ld_sec_hit_thrd0to3_d1, :se]
  port :ff_ld_sec_hit_thrd0to3_d1_si => [:ff_ld_sec_hit_thrd0to3_d1, :si]

  instance :stgg_lbsel, DffS73, SIZE: 4
  port :lmq_byp_misc_sel_e => [:stgg_lbsel, :din]
  port :clk => [:stgg_lbsel, :clk]
  port [:stgg_lbsel, :q] => :stgg_lbsel_q
  port :stgg_lbsel_se => [:stgg_lbsel, :se]
  port :stgg_lbsel_si => [:stgg_lbsel, :si]

  instance :stgm_ad_m, DffS98, SIZE: 6
  port :stgm_ad_m_din => [:stgm_ad_m, :din]
  port :clk => [:stgm_ad_m, :clk]
  port [:stgm_ad_m, :q] => :stgm_ad_m_q
  port :stgm_ad_m_se => [:stgm_ad_m, :se]
  port :stgm_ad_m_si => [:stgm_ad_m, :si]

  instance :stgm_ad_g, DffS99, SIZE: 8
  port :stgm_ad_g_din => [:stgm_ad_g, :din]
  port :clk => [:stgm_ad_g, :clk]
  port [:stgm_ad_g, :q] => :stgm_ad_g_q
  port :stgm_ad_g_se => [:stgm_ad_g, :se]
  port :stgm_ad_g_si => [:stgm_ad_g, :si]

  instance :ivld_stgw2, DffS73, SIZE: 4
  port :ivld_stgw2_din => [:ivld_stgw2, :din]
  port :clk => [:ivld_stgw2, :clk]
  port [:ivld_stgw2, :q] => :ivld_stgw2_q
  port :ivld_stgw2_se => [:ivld_stgw2, :se]
  port :ivld_stgw2_si => [:ivld_stgw2, :si]

  instance :th_stgm, DffS73, SIZE: 4
  port :th_stgm_din => [:th_stgm, :din]
  port :clk => [:th_stgm, :clk]
  port [:th_stgm, :q] => :th_stgm_q
  port :th_stgm_se => [:th_stgm, :se]
  port :th_stgm_si => [:th_stgm, :si]

  instance :th_stgg, DffS73, SIZE: 4
  port :th_stgg_din => [:th_stgg, :din]
  port :clk => [:th_stgg, :clk]
  port [:th_stgg, :q] => :th_stgg_q
  port :th_stgg_se => [:th_stgg, :se]
  port :th_stgg_si => [:th_stgg, :si]

  instance :th_stgw2, DffS73, SIZE: 4
  port :th_stgw2_din => [:th_stgw2, :din]
  port :clk => [:th_stgw2, :clk]
  port [:th_stgw2, :q] => :th_stgw2_q
  port :th_stgw2_se => [:th_stgw2, :se]
  port :th_stgw2_si => [:th_stgw2, :si]

  instance :ff_ifu_destid_d, DffeS114, SIZE: 3
  port :ifu_lsu_destid_s => [:ff_ifu_destid_d, :din]
  port :ifu_destid_en => [:ff_ifu_destid_d, :en]
  port :clk => [:ff_ifu_destid_d, :clk]
  port [:ff_ifu_destid_d, :q] => :ff_ifu_destid_d_q
  port :ff_ifu_destid_d_se => [:ff_ifu_destid_d, :se]
  port :ff_ifu_destid_d_si => [:ff_ifu_destid_d, :si]

  instance :fpst_stg, DffS0, SIZE: 1
  port :fpst_vld_m => [:fpst_stg, :din]
  port :clk => [:fpst_stg, :clk]
  port [:fpst_stg, :q] => :fpst_vld_g
  port :fpst_stg_se => [:fpst_stg, :se]
  port :fpst_stg_si => [:fpst_stg, :si]

  instance :fpop_vld, DffreS107, SIZE: 1
  port :ffu_lsu_fpop_rq_vld => [:fpop_vld, :din]
  port :fpop_vld_reset => [:fpop_vld, :rst]
  port :fpop_vld_en => [:fpop_vld, :en]
  port :clk => [:fpop_vld, :clk]
  port [:fpop_vld, :q] => :fpop_pkt_vld_unmasked
  port :fpop_vld_se => [:fpop_vld, :se]
  port :fpop_vld_si => [:fpop_vld, :si]

  instance :fpatm_stg, DffS0, SIZE: 1
  port :fpop_atom_req => [:fpatm_stg, :din]
  port :clk => [:fpatm_stg, :clk]
  port [:fpatm_stg, :q] => :fpop_atom_rq_pq
  port :fpatm_stg_se => [:fpatm_stg, :se]
  port :fpatm_stg_si => [:fpatm_stg, :si]

  instance :rqsel_d2, DffS0, SIZE: 1
  port :strm_pcx_rq_sel_d1 => [:rqsel_d2, :din]
  port :clk => [:rqsel_d2, :clk]
  port [:rqsel_d2, :q] => :strm_pcx_rq_sel_d2
  port :rqsel_d2_se => [:rqsel_d2, :se]
  port :rqsel_d2_si => [:rqsel_d2, :si]

  instance :spuack_d1, DffS0, SIZE: 1
  port :lsu_spu_ldst_ack => [:spuack_d1, :din]
  port :clk => [:spuack_d1, :clk]
  port [:spuack_d1, :q] => :spu_ack_d1
  port :spuack_d1_se => [:spuack_d1, :se]
  port :spuack_d1_si => [:spuack_d1, :si]

  instance :ff_spu_lsu_ldst_pckt_d1, DffS76, SIZE: 2
  port :spu_lsu_ldst_pckt => [:ff_spu_lsu_ldst_pckt_d1, :din]
  port :clk => [:ff_spu_lsu_ldst_pckt_d1, :clk]
  port [:ff_spu_lsu_ldst_pckt_d1, :q] => :ff_spu_lsu_ldst_pckt_d1_q
  port :ff_spu_lsu_ldst_pckt_d1_se => [:ff_spu_lsu_ldst_pckt_d1, :se]
  port :ff_spu_lsu_ldst_pckt_d1_si => [:ff_spu_lsu_ldst_pckt_d1, :si]

  instance :spu_pkt_vld_d1, DffS0, SIZE: 1
  port :spu_lsu_ldst_pckt_vld => [:spu_pkt_vld_d1, :din]
  port :clk => [:spu_pkt_vld_d1, :clk]
  port [:spu_pkt_vld_d1, :q] => :strm_pkt_vld_unmasked
  port :spu_pkt_vld_d1_se => [:spu_pkt_vld_d1, :se]
  port :spu_pkt_vld_d1_si => [:spu_pkt_vld_d1, :si]

  instance :stgd1_s0rq, DffS101, SIZE: 5
  port :stgd1_s0rq_din => [:stgd1_s0rq, :din]
  port :clk => [:stgd1_s0rq, :clk]
  port [:stgd1_s0rq, :q] => :stgd1_s0rq_q
  port :stgd1_s0rq_se => [:stgd1_s0rq, :se]
  port :stgd1_s0rq_si => [:stgd1_s0rq, :si]

  instance :stgd1_s1rq, DffS101, SIZE: 5
  port :stgd1_s1rq_din => [:stgd1_s1rq, :din]
  port :clk => [:stgd1_s1rq, :clk]
  port [:stgd1_s1rq, :q] => :stgd1_s1rq_q
  port :stgd1_s1rq_se => [:stgd1_s1rq, :se]
  port :stgd1_s1rq_si => [:stgd1_s1rq, :si]

  instance :stgd1_s2rq, DffS101, SIZE: 5
  port :stgd1_s2rq_din => [:stgd1_s2rq, :din]
  port :clk => [:stgd1_s2rq, :clk]
  port [:stgd1_s2rq, :q] => :stgd1_s2rq_q
  port :stgd1_s2rq_se => [:stgd1_s2rq, :se]
  port :stgd1_s2rq_si => [:stgd1_s2rq, :si]

  instance :stgd1_s3rq, DffS101, SIZE: 5
  port :stgd1_s3rq_din => [:stgd1_s3rq, :din]
  port :clk => [:stgd1_s3rq, :clk]
  port [:stgd1_s3rq, :q] => :stgd1_s3rq_q
  port :stgd1_s3rq_se => [:stgd1_s3rq, :se]
  port :stgd1_s3rq_si => [:stgd1_s3rq, :si]

  instance :stgd1_rdpcx, DffS73, SIZE: 4
  port :stb_rd_for_pcx => [:stgd1_rdpcx, :din]
  port :clk => [:stgd1_rdpcx, :clk]
  port [:stgd1_rdpcx, :q] => :stgd1_rdpcx_q
  port :stgd1_rdpcx_se => [:stgd1_rdpcx, :se]
  port :stgd1_rdpcx_si => [:stgd1_rdpcx, :si]

  instance :stgg_blkasi, DffS0, SIZE: 1
  port :lsu_blk_asi_m => [:stgg_blkasi, :din]
  port :clk => [:stgg_blkasi, :clk]
  port [:stgg_blkasi, :q] => :blk_asi_g
  port :stgg_blkasi_se => [:stgg_blkasi, :se]
  port :stgg_blkasi_si => [:stgg_blkasi, :si]

  instance :stgm_bldhlpr, DffS0, SIZE: 1
  port :bld_helper_cmplt_e => [:stgm_bldhlpr, :din]
  port :clk => [:stgm_bldhlpr, :clk]
  port [:stgm_bldhlpr, :q] => :bld_helper_cmplt_m
  port :stgm_bldhlpr_se => [:stgm_bldhlpr, :se]
  port :stgm_bldhlpr_si => [:stgm_bldhlpr, :si]

  instance :stgg_bldhlpr, DffS0, SIZE: 1
  port :bld_helper_cmplt_m => [:stgg_bldhlpr, :din]
  port :clk => [:stgg_bldhlpr, :clk]
  port [:stgg_bldhlpr, :q] => :bld_helper_cmplt_g
  port :stgg_bldhlpr_se => [:stgg_bldhlpr, :se]
  port :stgg_bldhlpr_si => [:stgg_bldhlpr, :si]

  instance :stg_aspacem, DffS0, SIZE: 1
  port :ifu_lsu_alt_space_e => [:stg_aspacem, :din]
  port :clk => [:stg_aspacem, :clk]
  port [:stg_aspacem, :q] => :alt_space_m
  port :stg_aspacem_se => [:stg_aspacem, :se]
  port :stg_aspacem_si => [:stg_aspacem, :si]

  instance :stg_aspaceg, DffS0, SIZE: 1
  port :alt_space_m => [:stg_aspaceg, :din]
  port :clk => [:stg_aspaceg, :clk]
  port [:stg_aspaceg, :q] => :alt_space_g
  port :stg_aspaceg_se => [:stg_aspaceg, :se]
  port :stg_aspaceg_si => [:stg_aspaceg, :si]

  instance :stg_aspacew2, DffS0, SIZE: 1
  port :alt_space_g => [:stg_aspacew2, :din]
  port :clk => [:stg_aspacew2, :clk]
  port [:stg_aspacew2, :q] => :alt_space_w2
  port :stg_aspacew2_se => [:stg_aspacew2, :se]
  port :stg_aspacew2_si => [:stg_aspacew2, :si]

  instance :bldstg, DffS0, SIZE: 1
  port :bld_g => [:bldstg, :din]
  port :clk => [:bldstg, :clk]
  port [:bldstg, :q] => :bld_w2
  port :bldstg_se => [:bldstg, :se]
  port :bldstg_si => [:bldstg, :si]

  instance :bld_thrd, DffreS117, SIZE: 2
  port :bld_thrd_din => [:bld_thrd, :din]
  port :bld_reset => [:bld_thrd, :rst]
  port :bld_g => [:bld_thrd, :en]
  port :clk => [:bld_thrd, :clk]
  port [:bld_thrd, :q] => :bld_thrd_q
  port :bld_thrd_se => [:bld_thrd, :se]
  port :bld_thrd_si => [:bld_thrd, :si]

  instance :bld_pcx_cnt, DffreS153, SIZE: 3
  port :bld_pcx_cnt_din => [:bld_pcx_cnt, :din]
  port :bld_reset => [:bld_pcx_cnt, :rst]
  port :bld_en => [:bld_pcx_cnt, :en]
  port :clk => [:bld_pcx_cnt, :clk]
  port [:bld_pcx_cnt, :q] => :bld_pcx_cnt_q
  port :bld_pcx_cnt_se => [:bld_pcx_cnt, :se]
  port :bld_pcx_cnt_si => [:bld_pcx_cnt, :si]

  instance :bannul_d1, DffS73, SIZE: 4
  port :bld_annul => [:bannul_d1, :din]
  port :clk => [:bannul_d1, :clk]
  port [:bannul_d1, :q] => :bannul_d1_q
  port :bannul_d1_se => [:bannul_d1, :se]
  port :bannul_d1_si => [:bannul_d1, :si]

  instance :bld_cpx_cnt, DffreS153, SIZE: 3
  port :bld_rd_din => [:bld_cpx_cnt, :din]
  port :bld_reset => [:bld_cpx_cnt, :rst]
  port :bld_rd_en => [:bld_cpx_cnt, :en]
  port :clk => [:bld_cpx_cnt, :clk]
  port [:bld_cpx_cnt, :q] => :bld_cpx_cnt_q
  port :bld_cpx_cnt_se => [:bld_cpx_cnt, :se]
  port :bld_cpx_cnt_si => [:bld_cpx_cnt, :si]

  instance :bld_cnt_stg, DffS67, SIZE: 3
  port :bld_rd_dout_m => [:bld_cnt_stg, :din]
  port :clk => [:bld_cnt_stg, :clk]
  port [:bld_cnt_stg, :q] => :bld_cnt_stg_q
  port :bld_cnt_stg_se => [:bld_cnt_stg, :se]
  port :bld_cnt_stg_si => [:bld_cnt_stg, :si]

  instance :blkrq_d1, DffS76, SIZE: 2
  port :addr_b54 => [:blkrq_d1, :din]
  port :clk => [:blkrq_d1, :clk]
  port [:blkrq_d1, :q] => :blkrq_d1_q
  port :blkrq_d1_se => [:blkrq_d1, :se]
  port :blkrq_d1_si => [:blkrq_d1, :si]

  instance :stgm_prf, DffS0, SIZE: 1
  port :ifu_lsu_pref_inst_e => [:stgm_prf, :din]
  port :clk => [:stgm_prf, :clk]
  port [:stgm_prf, :q] => :pref_inst_m
  port :stgm_prf_se => [:stgm_prf, :se]
  port :stgm_prf_si => [:stgm_prf, :si]

  instance :stgg_prf, DffS0, SIZE: 1
  port :pref_inst_m => [:stgg_prf, :din]
  port :clk => [:stgg_prf, :clk]
  port [:stgg_prf, :q] => :pref_inst_g
  port :stgg_prf_se => [:stgg_prf, :se]
  port :stgg_prf_si => [:stgg_prf, :si]

  instance :stgg_dmiss, DffS73, SIZE: 4
  port :stgg_dmiss_din => [:stgg_dmiss, :din]
  port :clk => [:stgg_dmiss, :clk]
  port [:stgg_dmiss, :q] => :stgg_dmiss_q
  port :stgg_dmiss_se => [:stgg_dmiss, :se]
  port :stgg_dmiss_si => [:stgg_dmiss, :si]

  instance :ldq_stgg, DffS0, SIZE: 1
  port :lsu_ldquad_inst_m => [:ldq_stgg, :din]
  port :clk => [:ldq_stgg, :clk]
  port [:ldq_stgg, :q] => :ldquad_inst_g
  port :ldq_stgg_se => [:ldq_stgg, :se]
  port :ldq_stgg_si => [:ldq_stgg, :si]

  instance :stgw2_rawcond, DffS98, SIZE: 6
  port :stgw2_rawcond_din => [:stgw2_rawcond, :din]
  port :clk => [:stgw2_rawcond, :clk]
  port [:stgw2_rawcond, :q] => :stgw2_rawcond_q
  port :stgw2_rawcond_se => [:stgw2_rawcond, :se]
  port :stgw2_rawcond_si => [:stgw2_rawcond, :si]

  instance :stgw2_l2crqmx, DffS120, SIZE: 7
  port :stgw2_l2crqmx_din => [:stgw2_l2crqmx, :din]
  port :clk => [:stgw2_l2crqmx, :clk]
  port [:stgw2_l2crqmx, :q] => :stgw2_l2crqmx_q
  port :stgw2_l2crqmx_se => [:stgw2_l2crqmx, :se]
  port :stgw2_l2crqmx_si => [:stgw2_l2crqmx, :si]

  instance :stgw2_atm, DffS76, SIZE: 2
  port :stgw2_atm_din => [:stgw2_atm, :din]
  port :clk => [:stgw2_atm, :clk]
  port [:stgw2_atm, :q] => :stgw2_atm_q
  port :stgw2_atm_se => [:stgw2_atm, :se]
  port :stgw2_atm_si => [:stgw2_atm, :si]

  instance :stgw2_perrkill, DffS0, SIZE: 1
  port :lsu_tlb_perr_ld_rq_kill_w => [:stgw2_perrkill, :din]
  port :clk => [:stgw2_perrkill, :clk]
  port [:stgw2_perrkill, :q] => :perr_ld_rq_kill_w2
  port :stgw2_perrkill_se => [:stgw2_perrkill, :se]
  port :stgw2_perrkill_si => [:stgw2_perrkill, :si]

  instance :stgg_intasi, DffS0, SIZE: 1
  port :asi_internal_m => [:stgg_intasi, :din]
  port :clk => [:stgg_intasi, :clk]
  port [:stgg_intasi, :q] => :asi_internal_g
  port :stgg_intasi_se => [:stgg_intasi, :se]
  port :stgg_intasi_si => [:stgg_intasi, :si]

  instance :stgw2_intasi, DffS0, SIZE: 1
  port :asi_internal_g => [:stgw2_intasi, :din]
  port :clk => [:stgw2_intasi, :clk]
  port [:stgw2_intasi, :q] => :asi_internal_w2
  port :stgw2_intasi_se => [:stgw2_intasi, :se]
  port :stgw2_intasi_si => [:stgw2_intasi, :si]

  instance :ld0_vld, DffreS117, SIZE: 2
  port :ld0_vld_din => [:ld0_vld, :din]
  port :ld0_vld_reset => [:ld0_vld, :rst]
  port :ld0_l2cache_rq => [:ld0_vld, :en]
  port :clk => [:ld0_vld, :clk]
  port [:ld0_vld, :q] => :ld0_vld_q
  port :ld0_vld_se => [:ld0_vld, :se]
  port :ld0_vld_si => [:ld0_vld, :si]

  instance :ff_atomic_or_ldxa_internal_rq_g, DffS0, SIZE: 1
  port :atomic_or_ldxa_internal_rq_m => [:ff_atomic_or_ldxa_internal_rq_g, :din]
  port :clk => [:ff_atomic_or_ldxa_internal_rq_g, :clk]
  port [:ff_atomic_or_ldxa_internal_rq_g, :q] => :atomic_or_ldxa_internal_rq_g
  port :ff_atomic_or_ldxa_internal_rq_g_se => [:ff_atomic_or_ldxa_internal_rq_g, :se]
  port :ff_atomic_or_ldxa_internal_rq_g_si => [:ff_atomic_or_ldxa_internal_rq_g, :si]

  instance :ff_ld0_spec_pick_vld_w2, DffS0, SIZE: 1
  port :ld0_spec_pick_vld_g => [:ff_ld0_spec_pick_vld_w2, :din]
  port :clk => [:ff_ld0_spec_pick_vld_w2, :clk]
  port [:ff_ld0_spec_pick_vld_w2, :q] => :ld0_spec_pick_vld_w2
  port :ff_ld0_spec_pick_vld_w2_se => [:ff_ld0_spec_pick_vld_w2, :se]
  port :ff_ld0_spec_pick_vld_w2_si => [:ff_ld0_spec_pick_vld_w2, :si]

  instance :stgm_lduwyd1, DffS73, SIZE: 4
  port :stgm_lduwyd1_din => [:stgm_lduwyd1, :din]
  port :clk => [:stgm_lduwyd1, :clk]
  port [:stgm_lduwyd1, :q] => :stgm_lduwyd1_q
  port :stgm_lduwyd1_se => [:stgm_lduwyd1, :se]
  port :stgm_lduwyd1_si => [:stgm_lduwyd1, :si]

  instance :stgm_lduwyd2, DffS73, SIZE: 4
  port :stgm_lduwyd2_din => [:stgm_lduwyd2, :din]
  port :clk => [:stgm_lduwyd2, :clk]
  port [:stgm_lduwyd2, :q] => :stgm_lduwyd2_q
  port :stgm_lduwyd2_se => [:stgm_lduwyd2, :se]
  port :stgm_lduwyd2_si => [:stgm_lduwyd2, :si]

  instance :ff_ld0_l2cache_rq_w2, DffS0, SIZE: 1
  port :ld0_l2cache_rq_g_tmp => [:ff_ld0_l2cache_rq_w2, :din]
  port :clk => [:ff_ld0_l2cache_rq_w2, :clk]
  port [:ff_ld0_l2cache_rq_w2, :q] => :ld0_l2cache_rq_w2_tmp
  port :ff_ld0_l2cache_rq_w2_se => [:ff_ld0_l2cache_rq_w2, :se]
  port :ff_ld0_l2cache_rq_w2_si => [:ff_ld0_l2cache_rq_w2, :si]

  instance :ld0out_state, DffreS107, SIZE: 1
  port :ld0_l2cache_rq_tmp => [:ld0out_state, :din]
  port :ld0_fill_reset_d2 => [:ld0out_state, :rst]
  port :ld0_unfilled_wy_en => [:ld0out_state, :en]
  port :clk => [:ld0out_state, :clk]
  port [:ld0out_state, :q] => :ld0_unfilled_tmp
  port :ld0out_state_se => [:ld0out_state, :se]
  port :ld0out_state_si => [:ld0out_state, :si]

  instance :ld0out_state_way, DffreS117, SIZE: 2
  port :lsu_lmq_pkt_way_w2 => [:ld0out_state_way, :din]
  port :ld0_fill_reset_d2 => [:ld0out_state_way, :rst]
  port :ld0_unfilled_wy_en => [:ld0out_state_way, :en]
  port :clk => [:ld0out_state_way, :clk]
  port [:ld0out_state_way, :q] => :ld0out_state_way_q
  port :ld0out_state_way_se => [:ld0out_state_way, :se]
  port :ld0out_state_way_si => [:ld0out_state_way, :si]

  instance :ld0_l2bnka, DffeS114, SIZE: 3
  port :ld0_l2bnka_din => [:ld0_l2bnka, :din]
  port :ld0_l2cache_rq => [:ld0_l2bnka, :en]
  port :clk => [:ld0_l2bnka, :clk]
  port [:ld0_l2bnka, :q] => :ld0_l2bnka_q
  port :ld0_l2bnka_se => [:ld0_l2bnka, :se]
  port :ld0_l2bnka_si => [:ld0_l2bnka, :si]

  instance :ff_non_l2bnk_mx0_d1, DffS0, SIZE: 1
  port :non_l2bnk_mx0 => [:ff_non_l2bnk_mx0_d1, :din]
  port :clk => [:ff_non_l2bnk_mx0_d1, :clk]
  port [:ff_non_l2bnk_mx0_d1, :q] => :non_l2bnk_mx0_d1
  port :ff_non_l2bnk_mx0_d1_se => [:ff_non_l2bnk_mx0_d1, :se]
  port :ff_non_l2bnk_mx0_d1_si => [:ff_non_l2bnk_mx0_d1, :si]

  instance :ld1_vld, DffreS117, SIZE: 2
  port :ld1_vld_din => [:ld1_vld, :din]
  port :ld1_vld_reset => [:ld1_vld, :rst]
  port :ld1_l2cache_rq => [:ld1_vld, :en]
  port :clk => [:ld1_vld, :clk]
  port [:ld1_vld, :q] => :ld1_vld_q
  port :ld1_vld_se => [:ld1_vld, :se]
  port :ld1_vld_si => [:ld1_vld, :si]

  instance :ff_ld1_spec_pick_vld_w2, DffS0, SIZE: 1
  port :ld1_spec_pick_vld_g => [:ff_ld1_spec_pick_vld_w2, :din]
  port :clk => [:ff_ld1_spec_pick_vld_w2, :clk]
  port [:ff_ld1_spec_pick_vld_w2, :q] => :ld1_spec_pick_vld_w2
  port :ff_ld1_spec_pick_vld_w2_se => [:ff_ld1_spec_pick_vld_w2, :se]
  port :ff_ld1_spec_pick_vld_w2_si => [:ff_ld1_spec_pick_vld_w2, :si]

  instance :ff_ld1_l2cache_rq_w2, DffS0, SIZE: 1
  port :ld1_l2cache_rq_g_tmp => [:ff_ld1_l2cache_rq_w2, :din]
  port :clk => [:ff_ld1_l2cache_rq_w2, :clk]
  port [:ff_ld1_l2cache_rq_w2, :q] => :ld1_l2cache_rq_w2_tmp
  port :ff_ld1_l2cache_rq_w2_se => [:ff_ld1_l2cache_rq_w2, :se]
  port :ff_ld1_l2cache_rq_w2_si => [:ff_ld1_l2cache_rq_w2, :si]

  instance :ld1out_state, DffreS107, SIZE: 1
  port :ld1_l2cache_rq_tmp => [:ld1out_state, :din]
  port :ld1_fill_reset_d2 => [:ld1out_state, :rst]
  port :ld1_unfilled_wy_en => [:ld1out_state, :en]
  port :clk => [:ld1out_state, :clk]
  port [:ld1out_state, :q] => :ld1_unfilled_tmp
  port :ld1out_state_se => [:ld1out_state, :se]
  port :ld1out_state_si => [:ld1out_state, :si]

  instance :ld1out_state_way, DffreS117, SIZE: 2
  port :lsu_lmq_pkt_way_w2 => [:ld1out_state_way, :din]
  port :ld1_fill_reset_d2 => [:ld1out_state_way, :rst]
  port :ld1_unfilled_wy_en => [:ld1out_state_way, :en]
  port :clk => [:ld1out_state_way, :clk]
  port [:ld1out_state_way, :q] => :ld1out_state_way_q
  port :ld1out_state_way_se => [:ld1out_state_way, :se]
  port :ld1out_state_way_si => [:ld1out_state_way, :si]

  instance :ld1_l2bnka, DffeS114, SIZE: 3
  port :ld1_l2bnka_din => [:ld1_l2bnka, :din]
  port :ld1_l2cache_rq => [:ld1_l2bnka, :en]
  port :clk => [:ld1_l2bnka, :clk]
  port [:ld1_l2bnka, :q] => :ld1_l2bnka_q
  port :ld1_l2bnka_se => [:ld1_l2bnka, :se]
  port :ld1_l2bnka_si => [:ld1_l2bnka, :si]

  instance :ff_non_l2bnk_mx1_d1, DffS0, SIZE: 1
  port :non_l2bnk_mx1 => [:ff_non_l2bnk_mx1_d1, :din]
  port :clk => [:ff_non_l2bnk_mx1_d1, :clk]
  port [:ff_non_l2bnk_mx1_d1, :q] => :non_l2bnk_mx1_d1
  port :ff_non_l2bnk_mx1_d1_se => [:ff_non_l2bnk_mx1_d1, :se]
  port :ff_non_l2bnk_mx1_d1_si => [:ff_non_l2bnk_mx1_d1, :si]

  instance :ld2_vld, DffreS117, SIZE: 2
  port :ld2_vld_din => [:ld2_vld, :din]
  port :ld2_vld_reset => [:ld2_vld, :rst]
  port :ld2_l2cache_rq => [:ld2_vld, :en]
  port :clk => [:ld2_vld, :clk]
  port [:ld2_vld, :q] => :ld2_vld_q
  port :ld2_vld_se => [:ld2_vld, :se]
  port :ld2_vld_si => [:ld2_vld, :si]

  instance :ff_ld2_spec_pick_vld_w2, DffS0, SIZE: 1
  port :ld2_spec_pick_vld_g => [:ff_ld2_spec_pick_vld_w2, :din]
  port :clk => [:ff_ld2_spec_pick_vld_w2, :clk]
  port [:ff_ld2_spec_pick_vld_w2, :q] => :ld2_spec_pick_vld_w2
  port :ff_ld2_spec_pick_vld_w2_se => [:ff_ld2_spec_pick_vld_w2, :se]
  port :ff_ld2_spec_pick_vld_w2_si => [:ff_ld2_spec_pick_vld_w2, :si]

  instance :ff_ld2_l2cache_rq_w2, DffS0, SIZE: 1
  port :ld2_l2cache_rq_g_tmp => [:ff_ld2_l2cache_rq_w2, :din]
  port :clk => [:ff_ld2_l2cache_rq_w2, :clk]
  port [:ff_ld2_l2cache_rq_w2, :q] => :ld2_l2cache_rq_w2_tmp
  port :ff_ld2_l2cache_rq_w2_se => [:ff_ld2_l2cache_rq_w2, :se]
  port :ff_ld2_l2cache_rq_w2_si => [:ff_ld2_l2cache_rq_w2, :si]

  instance :ld2out_state, DffreS107, SIZE: 1
  port :ld2_l2cache_rq_tmp => [:ld2out_state, :din]
  port :ld2_fill_reset_d2 => [:ld2out_state, :rst]
  port :ld2_unfilled_wy_en => [:ld2out_state, :en]
  port :clk => [:ld2out_state, :clk]
  port [:ld2out_state, :q] => :ld2_unfilled_tmp
  port :ld2out_state_se => [:ld2out_state, :se]
  port :ld2out_state_si => [:ld2out_state, :si]

  instance :ld2out_state_way, DffreS117, SIZE: 2
  port :lsu_lmq_pkt_way_w2 => [:ld2out_state_way, :din]
  port :ld2_fill_reset_d2 => [:ld2out_state_way, :rst]
  port :ld2_unfilled_wy_en => [:ld2out_state_way, :en]
  port :clk => [:ld2out_state_way, :clk]
  port [:ld2out_state_way, :q] => :ld2out_state_way_q
  port :ld2out_state_way_se => [:ld2out_state_way, :se]
  port :ld2out_state_way_si => [:ld2out_state_way, :si]

  instance :ld2_l2bnka, DffeS114, SIZE: 3
  port :ld2_l2bnka_din => [:ld2_l2bnka, :din]
  port :ld2_l2cache_rq => [:ld2_l2bnka, :en]
  port :clk => [:ld2_l2bnka, :clk]
  port [:ld2_l2bnka, :q] => :ld2_l2bnka_q
  port :ld2_l2bnka_se => [:ld2_l2bnka, :se]
  port :ld2_l2bnka_si => [:ld2_l2bnka, :si]

  instance :ff_non_l2bnk_mx2_d1, DffS0, SIZE: 1
  port :non_l2bnk_mx2 => [:ff_non_l2bnk_mx2_d1, :din]
  port :clk => [:ff_non_l2bnk_mx2_d1, :clk]
  port [:ff_non_l2bnk_mx2_d1, :q] => :non_l2bnk_mx2_d1
  port :ff_non_l2bnk_mx2_d1_se => [:ff_non_l2bnk_mx2_d1, :se]
  port :ff_non_l2bnk_mx2_d1_si => [:ff_non_l2bnk_mx2_d1, :si]

  instance :ld3_vld, DffreS117, SIZE: 2
  port :ld3_vld_din => [:ld3_vld, :din]
  port :ld3_vld_reset => [:ld3_vld, :rst]
  port :ld3_l2cache_rq => [:ld3_vld, :en]
  port :clk => [:ld3_vld, :clk]
  port [:ld3_vld, :q] => :ld3_vld_q
  port :ld3_vld_se => [:ld3_vld, :se]
  port :ld3_vld_si => [:ld3_vld, :si]

  instance :ff_ld3_spec_pick_vld_w2, DffS0, SIZE: 1
  port :ld3_spec_pick_vld_g => [:ff_ld3_spec_pick_vld_w2, :din]
  port :clk => [:ff_ld3_spec_pick_vld_w2, :clk]
  port [:ff_ld3_spec_pick_vld_w2, :q] => :ld3_spec_pick_vld_w2
  port :ff_ld3_spec_pick_vld_w2_se => [:ff_ld3_spec_pick_vld_w2, :se]
  port :ff_ld3_spec_pick_vld_w2_si => [:ff_ld3_spec_pick_vld_w2, :si]

  instance :ff_ld3_l2cache_rq_w2, DffS0, SIZE: 1
  port :ld3_l2cache_rq_g_tmp => [:ff_ld3_l2cache_rq_w2, :din]
  port :clk => [:ff_ld3_l2cache_rq_w2, :clk]
  port [:ff_ld3_l2cache_rq_w2, :q] => :ld3_l2cache_rq_w2_tmp
  port :ff_ld3_l2cache_rq_w2_se => [:ff_ld3_l2cache_rq_w2, :se]
  port :ff_ld3_l2cache_rq_w2_si => [:ff_ld3_l2cache_rq_w2, :si]

  instance :ld3out_state, DffreS107, SIZE: 1
  port :ld3_l2cache_rq_tmp => [:ld3out_state, :din]
  port :ld3_fill_reset_d2 => [:ld3out_state, :rst]
  port :ld3_unfilled_wy_en => [:ld3out_state, :en]
  port :clk => [:ld3out_state, :clk]
  port [:ld3out_state, :q] => :ld3_unfilled_tmp
  port :ld3out_state_se => [:ld3out_state, :se]
  port :ld3out_state_si => [:ld3out_state, :si]

  instance :ld3out_state_way, DffreS117, SIZE: 2
  port :lsu_lmq_pkt_way_w2 => [:ld3out_state_way, :din]
  port :ld3_fill_reset_d2 => [:ld3out_state_way, :rst]
  port :ld3_unfilled_wy_en => [:ld3out_state_way, :en]
  port :clk => [:ld3out_state_way, :clk]
  port [:ld3out_state_way, :q] => :ld3out_state_way_q
  port :ld3out_state_way_se => [:ld3out_state_way, :se]
  port :ld3out_state_way_si => [:ld3out_state_way, :si]

  instance :ld3_l2bnka, DffeS114, SIZE: 3
  port :ld3_l2bnka_din => [:ld3_l2bnka, :din]
  port :ld3_l2cache_rq => [:ld3_l2bnka, :en]
  port :clk => [:ld3_l2bnka, :clk]
  port [:ld3_l2bnka, :q] => :ld3_l2bnka_q
  port :ld3_l2bnka_se => [:ld3_l2bnka, :se]
  port :ld3_l2bnka_si => [:ld3_l2bnka, :si]

  instance :ff_non_l2bnk_mx3_d1, DffS0, SIZE: 1
  port :non_l2bnk_mx3 => [:ff_non_l2bnk_mx3_d1, :din]
  port :clk => [:ff_non_l2bnk_mx3_d1, :clk]
  port [:ff_non_l2bnk_mx3_d1, :q] => :non_l2bnk_mx3_d1
  port :ff_non_l2bnk_mx3_d1_se => [:ff_non_l2bnk_mx3_d1, :se]
  port :ff_non_l2bnk_mx3_d1_si => [:ff_non_l2bnk_mx3_d1, :si]

  instance :stgm_cas, DffS0, SIZE: 1
  port :ifu_lsu_casa_e => [:stgm_cas, :din]
  port :clk => [:stgm_cas, :clk]
  port [:stgm_cas, :q] => :casa_m
  port :stgm_cas_se => [:stgm_cas, :se]
  port :stgm_cas_si => [:stgm_cas, :si]

  instance :stgg_cas, DffS0, SIZE: 1
  port :casa_m => [:stgg_cas, :din]
  port :clk => [:stgg_cas, :clk]
  port [:stgg_cas, :q] => :casa_g
  port :stgg_cas_se => [:stgg_cas, :se]
  port :stgg_cas_si => [:stgg_cas, :si]

  instance :ff_pcx_rq_for_stb_d1, DffS73, SIZE: 4
  port :pcx_rq_for_stb => [:ff_pcx_rq_for_stb_d1, :din]
  port :clk => [:ff_pcx_rq_for_stb_d1, :clk]
  port [:ff_pcx_rq_for_stb_d1, :q] => :ff_pcx_rq_for_stb_d1_q
  port :ff_pcx_rq_for_stb_d1_se => [:ff_pcx_rq_for_stb_d1, :se]
  port :ff_pcx_rq_for_stb_d1_si => [:ff_pcx_rq_for_stb_d1, :si]

  instance :srqsel_d1, DffS73, SIZE: 4
  port :pcx_rq_for_stb => [:srqsel_d1, :din]
  port :clk => [:srqsel_d1, :clk]
  port [:srqsel_d1, :q] => :srqsel_d1_q
  port :srqsel_d1_se => [:srqsel_d1, :se]
  port :srqsel_d1_si => [:srqsel_d1, :si]

  instance :srqsel_d2, DffS73, SIZE: 4
  port :srqsel_d2_din => [:srqsel_d2, :din]
  port :clk => [:srqsel_d2, :clk]
  port [:srqsel_d2, :q] => :srqsel_d2_q
  port :srqsel_d2_se => [:srqsel_d2, :se]
  port :srqsel_d2_si => [:srqsel_d2, :si]

  instance :srqsel_d3, DffS73, SIZE: 4
  port :srqsel_d3_din => [:srqsel_d3, :din]
  port :clk => [:srqsel_d3, :clk]
  port [:srqsel_d3, :q] => :srqsel_d3_q
  port :srqsel_d3_se => [:srqsel_d3, :se]
  port :srqsel_d3_si => [:srqsel_d3, :si]

  instance :ldrawp0_dis, DffreS107, SIZE: 1
  port :ld0_rawp_en => [:ldrawp0_dis, :din]
  port :ld0_rawp_reset => [:ldrawp0_dis, :rst]
  port :ld0_rawp_en => [:ldrawp0_dis, :en]
  port :clk => [:ldrawp0_dis, :clk]
  port [:ldrawp0_dis, :q] => :ld0_rawp_disabled
  port :ldrawp0_dis_se => [:ldrawp0_dis, :se]
  port :ldrawp0_dis_si => [:ldrawp0_dis, :si]

  instance :ldrawp0_ackid, DffeS114, SIZE: 3
  port :ld_rawp_st_ackid_w2 => [:ldrawp0_ackid, :din]
  port :ld0_inst_vld_w2 => [:ldrawp0_ackid, :en]
  port :clk => [:ldrawp0_ackid, :clk]
  port [:ldrawp0_ackid, :q] => :ldrawp0_ackid_q
  port :ldrawp0_ackid_se => [:ldrawp0_ackid, :se]
  port :ldrawp0_ackid_si => [:ldrawp0_ackid, :si]

  instance :ldrawp1_dis, DffreS107, SIZE: 1
  port :ld1_rawp_en => [:ldrawp1_dis, :din]
  port :ld1_rawp_reset => [:ldrawp1_dis, :rst]
  port :ld1_rawp_en => [:ldrawp1_dis, :en]
  port :clk => [:ldrawp1_dis, :clk]
  port [:ldrawp1_dis, :q] => :ld1_rawp_disabled
  port :ldrawp1_dis_se => [:ldrawp1_dis, :se]
  port :ldrawp1_dis_si => [:ldrawp1_dis, :si]

  instance :ldrawp1_ackid, DffeS114, SIZE: 3
  port :ld_rawp_st_ackid_w2 => [:ldrawp1_ackid, :din]
  port :ld1_inst_vld_w2 => [:ldrawp1_ackid, :en]
  port :clk => [:ldrawp1_ackid, :clk]
  port [:ldrawp1_ackid, :q] => :ldrawp1_ackid_q
  port :ldrawp1_ackid_se => [:ldrawp1_ackid, :se]
  port :ldrawp1_ackid_si => [:ldrawp1_ackid, :si]

  instance :ldrawp2_dis, DffreS107, SIZE: 1
  port :ld2_rawp_en => [:ldrawp2_dis, :din]
  port :ld2_rawp_reset => [:ldrawp2_dis, :rst]
  port :ld2_rawp_en => [:ldrawp2_dis, :en]
  port :clk => [:ldrawp2_dis, :clk]
  port [:ldrawp2_dis, :q] => :ld2_rawp_disabled
  port :ldrawp2_dis_se => [:ldrawp2_dis, :se]
  port :ldrawp2_dis_si => [:ldrawp2_dis, :si]

  instance :ldrawp2_ackid, DffeS114, SIZE: 3
  port :ld_rawp_st_ackid_w2 => [:ldrawp2_ackid, :din]
  port :ld2_inst_vld_w2 => [:ldrawp2_ackid, :en]
  port :clk => [:ldrawp2_ackid, :clk]
  port [:ldrawp2_ackid, :q] => :ldrawp2_ackid_q
  port :ldrawp2_ackid_se => [:ldrawp2_ackid, :se]
  port :ldrawp2_ackid_si => [:ldrawp2_ackid, :si]

  instance :ldrawp3_dis, DffreS107, SIZE: 1
  port :ld3_rawp_en => [:ldrawp3_dis, :din]
  port :ld3_rawp_reset => [:ldrawp3_dis, :rst]
  port :ld3_rawp_en => [:ldrawp3_dis, :en]
  port :clk => [:ldrawp3_dis, :clk]
  port [:ldrawp3_dis, :q] => :ld3_rawp_disabled
  port :ldrawp3_dis_se => [:ldrawp3_dis, :se]
  port :ldrawp3_dis_si => [:ldrawp3_dis, :si]

  instance :ldrawp3_ackid, DffeS114, SIZE: 3
  port :ld_rawp_st_ackid_w2 => [:ldrawp3_ackid, :din]
  port :ld3_inst_vld_w2 => [:ldrawp3_ackid, :en]
  port :clk => [:ldrawp3_ackid, :clk]
  port [:ldrawp3_ackid, :q] => :ldrawp3_ackid_q
  port :ldrawp3_ackid_se => [:ldrawp3_ackid, :se]
  port :ldrawp3_ackid_si => [:ldrawp3_ackid, :si]

  instance :intpkt_stgd2, DffS0, SIZE: 1
  port :intrpt_pcx_rq_sel_d1 => [:intpkt_stgd2, :din]
  port :clk => [:intpkt_stgd2, :clk]
  port [:intpkt_stgd2, :q] => :intrpt_pcx_rq_sel_d2
  port :intpkt_stgd2_se => [:intpkt_stgd2, :se]
  port :intpkt_stgd2_si => [:intpkt_stgd2, :si]

  instance :intrpt_vld, DffreS107, SIZE: 1
  port :tlu_lsu_pcxpkt_vld => [:intrpt_vld, :din]
  port :intrpt_vld_reset => [:intrpt_vld, :rst]
  port :intrpt_vld_en => [:intrpt_vld, :en]
  port :clk => [:intrpt_vld, :clk]
  port [:intrpt_vld, :q] => :intrpt_pkt_vld_unmasked
  port :intrpt_vld_se => [:intrpt_vld, :se]
  port :intrpt_vld_si => [:intrpt_vld, :si]

  instance :intclr_stgd1, DffS0, SIZE: 1
  port :intrpt_clr => [:intclr_stgd1, :din]
  port :clk => [:intclr_stgd1, :clk]
  port [:intclr_stgd1, :q] => :intrpt_clr_d1
  port :intclr_stgd1_se => [:intclr_stgd1, :se]
  port :intclr_stgd1_si => [:intclr_stgd1, :si]

  instance :intrpt_stg, DffS73, SIZE: 4
  port :intrpt_cmplt => [:intrpt_stg, :din]
  port :clk => [:intrpt_stg, :clk]
  port [:intrpt_stg, :q] => :intrpt_stg_q
  port :intrpt_stg_se => [:intrpt_stg, :se]
  port :intrpt_stg_si => [:intrpt_stg, :si]

  instance :intrpt_l2bnka, DffeS114, SIZE: 3
  port :intrpt_l2bnka_din => [:intrpt_l2bnka, :din]
  port :intrpt_vld_en => [:intrpt_l2bnka, :en]
  port :clk => [:intrpt_l2bnka, :clk]
  port [:intrpt_l2bnka, :q] => :intrpt_l2bnka_q
  port :intrpt_l2bnka_se => [:intrpt_l2bnka, :se]
  port :intrpt_l2bnka_si => [:intrpt_l2bnka, :si]

  instance :ff_lmq_enable_w2, DffS73, SIZE: 4
  port :lmq_enable => [:ff_lmq_enable_w2, :din]
  port :clk => [:ff_lmq_enable_w2, :clk]
  port [:ff_lmq_enable_w2, :q] => :ff_lmq_enable_w2_q
  port :ff_lmq_enable_w2_se => [:ff_lmq_enable_w2, :se]
  port :ff_lmq_enable_w2_si => [:ff_lmq_enable_w2, :si]

  instance :avlds_d1, DffS99, SIZE: 8
  port :avlds_d1_din => [:avlds_d1, :din]
  port :clk => [:avlds_d1, :clk]
  port [:avlds_d1, :q] => :avlds_d1_q
  port :avlds_d1_se => [:avlds_d1, :se]
  port :avlds_d1_si => [:avlds_d1, :si]

  instance :avlds_d2, DffS99, SIZE: 8
  port :avlds_d2_din => [:avlds_d2, :din]
  port :clk => [:avlds_d2, :clk]
  port [:avlds_d2, :q] => :avlds_d2_q
  port :avlds_d2_se => [:avlds_d2, :se]
  port :avlds_d2_si => [:avlds_d2, :si]

  instance :ff_st_atom_pq, DffS0, SIZE: 1
  port :st_atom_rq => [:ff_st_atom_pq, :din]
  port :clk => [:ff_st_atom_pq, :clk]
  port [:ff_st_atom_pq, :q] => :st_atom_rq_d1
  port :ff_st_atom_pq_se => [:ff_st_atom_pq, :se]
  port :ff_st_atom_pq_si => [:ff_st_atom_pq, :si]

  instance :ff_spc_pcx_atom_pq, DffS0, SIZE: 1
  port :spc_pcx_atom_w => [:ff_spc_pcx_atom_pq, :din]
  port :clk => [:ff_spc_pcx_atom_pq, :clk]
  port [:ff_spc_pcx_atom_pq, :q] => :spc_pcx_atom_pq_tmp
  port :ff_spc_pcx_atom_pq_se => [:ff_spc_pcx_atom_pq, :se]
  port :ff_spc_pcx_atom_pq_si => [:ff_spc_pcx_atom_pq, :si]

  instance :UZfix_spc_pcx_atom_pq_buf1, BwU1Buf30x
  port [:UZfix_spc_pcx_atom_pq_buf1, :z] => :spc_pcx_atom_pq
  port :spc_pcx_atom_pq_tmp => [:UZfix_spc_pcx_atom_pq_buf1, :a]

  instance :UZsize_spc_pcx_atom_pq_buf2, BwU1Buf30x
  port [:UZsize_spc_pcx_atom_pq_buf2, :z] => :spc_pcx_atom_pq_buf2
  port :spc_pcx_atom_pq_tmp => [:UZsize_spc_pcx_atom_pq_buf2, :a]

  instance :fvld_stgd1, DffS98, SIZE: 6
  port :fvld_stgd1_din => [:fvld_stgd1, :din]
  port :clk => [:fvld_stgd1, :clk]
  port [:fvld_stgd1, :q] => :fvld_stgd1_q
  port :fvld_stgd1_se => [:fvld_stgd1, :se]
  port :fvld_stgd1_si => [:fvld_stgd1, :si]

  instance :ld4_rrobin, LsuRrobinPicker2
  port [:ld4_rrobin, :pick_one_hot] => :ld4_rrobin_pick_one_hot
  port :rclk => [:ld4_rrobin, :rclk]
  port :grst_l => [:ld4_rrobin, :grst_l]
  port :arst_l => [:ld4_rrobin, :arst_l]
  port :ld4_rrobin_si => [:ld4_rrobin, :si]
  port :se => [:ld4_rrobin, :se]
  port :ld4_rrobin_events => [:ld4_rrobin, :events]
  port :ld4_rrobin_events_picked => [:ld4_rrobin, :events_picked]
  port :ld_thrd_force_vld => [:ld4_rrobin, :thread_force]

  instance :st4_rrobin, LsuRrobinPicker2
  port [:st4_rrobin, :pick_one_hot] => :st4_rrobin_pick_one_hot
  port :rclk => [:st4_rrobin, :rclk]
  port :grst_l => [:st4_rrobin, :grst_l]
  port :arst_l => [:st4_rrobin, :arst_l]
  port :st4_rrobin_si => [:st4_rrobin, :si]
  port :se => [:st4_rrobin, :se]
  port :st4_rrobin_events => [:st4_rrobin, :events]
  port :pcx_rq_for_stb => [:st4_rrobin, :events_picked]
  port :st_thrd_force_vld => [:st4_rrobin, :thread_force]

  instance :stb_cam_hit_stg_w2, DffS0, SIZE: 1
  port :stb_cam_hit_w => [:stb_cam_hit_stg_w2, :din]
  port :clk => [:stb_cam_hit_stg_w2, :clk]
  port [:stb_cam_hit_stg_w2, :q] => :stb_cam_hit_w2
  port :stb_cam_hit_stg_w2_se => [:stb_cam_hit_stg_w2, :se]
  port :stb_cam_hit_stg_w2_si => [:stb_cam_hit_stg_w2, :si]

  instance :misc4_rrobin, LsuRrobinPicker2
  port [:misc4_rrobin, :pick_one_hot] => :misc4_rrobin_pick_one_hot
  port :rclk => [:misc4_rrobin, :rclk]
  port :grst_l => [:misc4_rrobin, :grst_l]
  port :arst_l => [:misc4_rrobin, :arst_l]
  port :misc4_rrobin_si => [:misc4_rrobin, :si]
  port :se => [:misc4_rrobin, :se]
  port :misc4_rrobin_events => [:misc4_rrobin, :events]
  port :misc4_rrobin_events_picked => [:misc4_rrobin, :events_picked]
  port :misc_thrd_force_vld => [:misc4_rrobin, :thread_force]

  instance :all4_rrobin, LsuRrobinPicker2
  port [:all4_rrobin, :pick_one_hot] => :all4_rrobin_pick_one_hot
  port :rclk => [:all4_rrobin, :rclk]
  port :grst_l => [:all4_rrobin, :grst_l]
  port :arst_l => [:all4_rrobin, :arst_l]
  port :all4_rrobin_si => [:all4_rrobin, :si]
  port :se => [:all4_rrobin, :se]
  port :all4_rrobin_events => [:all4_rrobin, :events]
  port :all_pick_status_set => [:all4_rrobin, :events_picked]
  port :all_thrd_force_vld => [:all4_rrobin, :thread_force]

  instance :lrsel_stgd1, DffS73, SIZE: 4
  port :lrsel_stgd1_din => [:lrsel_stgd1, :din]
  port :clk => [:lrsel_stgd1, :clk]
  port [:lrsel_stgd1, :q] => :lrsel_stgd1_q
  port :lrsel_stgd1_se => [:lrsel_stgd1, :se]
  port :lrsel_stgd1_si => [:lrsel_stgd1, :si]

  instance :lrsel_stgd2, DffS73, SIZE: 4
  port :lrsel_stgd2_din => [:lrsel_stgd2, :din]
  port :clk => [:lrsel_stgd2, :clk]
  port [:lrsel_stgd2, :q] => :lrsel_stgd2_q
  port :lrsel_stgd2_se => [:lrsel_stgd2, :se]
  port :lrsel_stgd2_si => [:lrsel_stgd2, :si]

  instance :icindx_stgd1, DffS0, SIZE: 1
  port :ld_pcxpkt_vld => [:icindx_stgd1, :din]
  port :clk => [:icindx_stgd1, :clk]
  port [:icindx_stgd1, :q] => :lsu_ifu_ld_pcxpkt_vld
  port :icindx_stgd1_se => [:icindx_stgd1, :se]
  port :icindx_stgd1_si => [:icindx_stgd1, :si]

  instance :ff_dtag_perr_pkt2_vld_d1, DffS73, SIZE: 4
  port :dtag_perr_pkt2_vld => [:ff_dtag_perr_pkt2_vld_d1, :din]
  port :clk => [:ff_dtag_perr_pkt2_vld_d1, :clk]
  port [:ff_dtag_perr_pkt2_vld_d1, :q] => :ff_dtag_perr_pkt2_vld_d1_q
  port :ff_dtag_perr_pkt2_vld_d1_se => [:ff_dtag_perr_pkt2_vld_d1, :se]
  port :ff_dtag_perr_pkt2_vld_d1_si => [:ff_dtag_perr_pkt2_vld_d1, :si]

  instance :sqsh_stgd1, DffS0, SIZE: 1
  port :pcx_req_squash => [:sqsh_stgd1, :din]
  port :clk => [:sqsh_stgd1, :clk]
  port [:sqsh_stgd1, :q] => :pcx_req_squash_d1
  port :sqsh_stgd1_se => [:sqsh_stgd1, :se]
  port :sqsh_stgd1_si => [:sqsh_stgd1, :si]

  instance :sqsh_stgd2, DffS0, SIZE: 1
  port :pcx_req_squash_d1 => [:sqsh_stgd2, :din]
  port :clk => [:sqsh_stgd2, :clk]
  port [:sqsh_stgd2, :q] => :pcx_req_squash_d2
  port :sqsh_stgd2_se => [:sqsh_stgd2, :se]
  port :sqsh_stgd2_si => [:sqsh_stgd2, :si]

  instance :rsel_stgd1, DffS101, SIZE: 5
  port :rsel_stgd1_din => [:rsel_stgd1, :din]
  port :clk => [:rsel_stgd1, :clk]
  port [:rsel_stgd1, :q] => :rsel_stgd1_q
  port :rsel_stgd1_se => [:rsel_stgd1, :se]
  port :rsel_stgd1_si => [:rsel_stgd1, :si]

  instance :imrqs_stgd2, DffS0, SIZE: 1
  port :imiss_pcx_rq_sel_d1 => [:imrqs_stgd2, :din]
  port :clk => [:imrqs_stgd2, :clk]
  port [:imrqs_stgd2, :q] => :imiss_pcx_rq_sel_d2
  port :imrqs_stgd2_se => [:imrqs_stgd2, :se]
  port :imrqs_stgd2_si => [:imrqs_stgd2, :si]

  instance :fwdrqs_stgd2, DffS0, SIZE: 1
  port :fwdpkt_pcx_rq_sel_d1 => [:fwdrqs_stgd2, :din]
  port :clk => [:fwdrqs_stgd2, :clk]
  port [:fwdrqs_stgd2, :q] => :fwdpkt_pcx_rq_sel_d2
  port :fwdrqs_stgd2_se => [:fwdrqs_stgd2, :se]
  port :fwdrqs_stgd2_si => [:fwdrqs_stgd2, :si]

  instance :fwdrqs_stgd3, DffS0, SIZE: 1
  port :fwdpkt_pcx_rq_sel_d2 => [:fwdrqs_stgd3, :din]
  port :clk => [:fwdrqs_stgd3, :clk]
  port [:fwdrqs_stgd3, :q] => :fwdpkt_pcx_rq_sel_d3
  port :fwdrqs_stgd3_se => [:fwdrqs_stgd3, :se]
  port :fwdrqs_stgd3_si => [:fwdrqs_stgd3, :si]

  instance :fpop_stgd2, DffS0, SIZE: 1
  port :fpop_pcx_rq_sel_d1 => [:fpop_stgd2, :din]
  port :clk => [:fpop_stgd2, :clk]
  port [:fpop_stgd2, :q] => :fpop_pcx_rq_sel_d2
  port :fpop_stgd2_se => [:fpop_stgd2, :se]
  port :fpop_stgd2_si => [:fpop_stgd2, :si]

  instance :pick_stgd1, DffS76, SIZE: 2
  port :pick_stgd1_din => [:pick_stgd1, :din]
  port :clk => [:pick_stgd1, :clk]
  port [:pick_stgd1, :q] => :pick_stgd1_q
  port :pick_stgd1_se => [:pick_stgd1, :se]
  port :pick_stgd1_si => [:pick_stgd1, :si]

  instance :ldsel_dest, Mux4ds129, SIZE: 5
  port [:ldsel_dest, :dout] => :ldsel_dest_dout
  port :ld0_l2bnk_dest => [:ldsel_dest, :in0]
  port :ld1_l2bnk_dest => [:ldsel_dest, :in1]
  port :ld2_l2bnk_dest => [:ldsel_dest, :in2]
  port :ld3_l2bnk_dest => [:ldsel_dest, :in3]
  port :ld0_pcx_rq_pick => [:ldsel_dest, :sel0]
  port :ld1_pcx_rq_pick => [:ldsel_dest, :sel1]
  port :ld2_pcx_rq_pick => [:ldsel_dest, :sel2]
  port :ld3_pcx_rq_pick => [:ldsel_dest, :sel3]

  instance :stsel_dest, Mux4ds129, SIZE: 5
  port [:stsel_dest, :dout] => :stsel_dest_dout
  port :st0_l2bnk_dest => [:stsel_dest, :in0]
  port :st1_l2bnk_dest => [:stsel_dest, :in1]
  port :st2_l2bnk_dest => [:stsel_dest, :in2]
  port :st3_l2bnk_dest => [:stsel_dest, :in3]
  port :st0_pcx_rq_pick => [:stsel_dest, :sel0]
  port :st1_pcx_rq_pick => [:stsel_dest, :sel1]
  port :st2_pcx_rq_pick => [:stsel_dest, :sel2]
  port :st3_pcx_rq_pick => [:stsel_dest, :sel3]

  instance :miscsel_dest, Mux4ds129, SIZE: 5
  port [:miscsel_dest, :dout] => :miscsel_dest_dout
  port :strm_l2bnk_dest => [:miscsel_dest, :in0]
  port :fpop_l2bnk_dest => [:miscsel_dest, :in1]
  port :intrpt_l2bnk_dest => [:miscsel_dest, :in2]
  port :fwdpkt_dest_d1 => [:miscsel_dest, :in3]
  port :strm_pcx_rq_pick => [:miscsel_dest, :sel0]
  port :fpop_pcx_rq_pick => [:miscsel_dest, :sel1]
  port :intrpt_pcx_rq_pick => [:miscsel_dest, :sel2]
  port :fwdpkt_pcx_rq_pick => [:miscsel_dest, :sel3]

  instance :sel_final_dest, Mux4ds129, SIZE: 5
  port [:sel_final_dest, :dout] => :sel_final_dest_dout
  port :imiss_l2bnk_dest => [:sel_final_dest, :in0]
  port :ld_pkt_dest => [:sel_final_dest, :in1]
  port :st_pkt_dest => [:sel_final_dest, :in2]
  port :misc_pkt_dest => [:sel_final_dest, :in3]
  port :sel_final_dest_sel0 => [:sel_final_dest, :sel0]
  port :sel_final_dest_sel1 => [:sel_final_dest, :sel1]
  port :sel_final_dest_sel2 => [:sel_final_dest, :sel2]
  port :all_pcx_rq_dest_sel3 => [:sel_final_dest, :sel3]

  instance :rq_stgpq, DffS101, SIZE: 5
  port :spc_pcx_req_g => [:rq_stgpq, :din]
  port :clk => [:rq_stgpq, :clk]
  port [:rq_stgpq, :q] => :rq_stgpq_q
  port :rq_stgpq_se => [:rq_stgpq, :se]
  port :rq_stgpq_si => [:rq_stgpq, :si]

  instance :UZfix_spc_pcx_req_pq0_buf1, BwU1Buf30x
  port [:UZfix_spc_pcx_req_pq0_buf1, :z] => :UZfix_spc_pcx_req_pq0_buf1_z
  port :UZfix_spc_pcx_req_pq0_buf1_a => [:UZfix_spc_pcx_req_pq0_buf1, :a]

  instance :UZfix_spc_pcx_req_pq1_buf1, BwU1Buf30x
  port [:UZfix_spc_pcx_req_pq1_buf1, :z] => :UZfix_spc_pcx_req_pq1_buf1_z
  port :UZfix_spc_pcx_req_pq1_buf1_a => [:UZfix_spc_pcx_req_pq1_buf1, :a]

  instance :UZfix_spc_pcx_req_pq2_buf1, BwU1Buf30x
  port [:UZfix_spc_pcx_req_pq2_buf1, :z] => :UZfix_spc_pcx_req_pq2_buf1_z
  port :UZfix_spc_pcx_req_pq2_buf1_a => [:UZfix_spc_pcx_req_pq2_buf1, :a]

  instance :UZfix_spc_pcx_req_pq3_buf1, BwU1Buf30x
  port [:UZfix_spc_pcx_req_pq3_buf1, :z] => :UZfix_spc_pcx_req_pq3_buf1_z
  port :UZfix_spc_pcx_req_pq3_buf1_a => [:UZfix_spc_pcx_req_pq3_buf1, :a]

  instance :UZfix_spc_pcx_req_pq4_buf1, BwU1Buf30x
  port [:UZfix_spc_pcx_req_pq4_buf1, :z] => :UZfix_spc_pcx_req_pq4_buf1_z
  port :UZfix_spc_pcx_req_pq4_buf1_a => [:UZfix_spc_pcx_req_pq4_buf1, :a]

  instance :UZsize_spc_pcx_req_pq0_buf2, BwU1Buf30x
  port [:UZsize_spc_pcx_req_pq0_buf2, :z] => :UZsize_spc_pcx_req_pq0_buf2_z
  port :UZsize_spc_pcx_req_pq0_buf2_a => [:UZsize_spc_pcx_req_pq0_buf2, :a]

  instance :UZsize_spc_pcx_req_pq1_buf2, BwU1Buf30x
  port [:UZsize_spc_pcx_req_pq1_buf2, :z] => :UZsize_spc_pcx_req_pq1_buf2_z
  port :UZsize_spc_pcx_req_pq1_buf2_a => [:UZsize_spc_pcx_req_pq1_buf2, :a]

  instance :UZsize_spc_pcx_req_pq2_buf2, BwU1Buf30x
  port [:UZsize_spc_pcx_req_pq2_buf2, :z] => :UZsize_spc_pcx_req_pq2_buf2_z
  port :UZsize_spc_pcx_req_pq2_buf2_a => [:UZsize_spc_pcx_req_pq2_buf2, :a]

  instance :UZsize_spc_pcx_req_pq3_buf2, BwU1Buf30x
  port [:UZsize_spc_pcx_req_pq3_buf2, :z] => :UZsize_spc_pcx_req_pq3_buf2_z
  port :UZsize_spc_pcx_req_pq3_buf2_a => [:UZsize_spc_pcx_req_pq3_buf2, :a]

  instance :UZsize_spc_pcx_req_pq4_buf2, BwU1Buf30x
  port [:UZsize_spc_pcx_req_pq4_buf2, :z] => :UZsize_spc_pcx_req_pq4_buf2_z
  port :UZsize_spc_pcx_req_pq4_buf2_a => [:UZsize_spc_pcx_req_pq4_buf2, :a]

  instance :urq_stgpq, DffS101, SIZE: 5
  port :spc_pcx_req_update_g => [:urq_stgpq, :din]
  port :clk => [:urq_stgpq, :clk]
  port [:urq_stgpq, :q] => :urq_stgpq_q
  port :urq_stgpq_se => [:urq_stgpq, :se]
  port :urq_stgpq_si => [:urq_stgpq, :si]

  instance :ff_st0to3_atomic_pend_d1, DffS73, SIZE: 4
  port :ff_st0to3_atomic_pend_d1_din => [:ff_st0to3_atomic_pend_d1, :din]
  port :clk => [:ff_st0to3_atomic_pend_d1, :clk]
  port [:ff_st0to3_atomic_pend_d1, :q] => :ff_st0to3_atomic_pend_d1_q
  port :ff_st0to3_atomic_pend_d1_se => [:ff_st0to3_atomic_pend_d1, :se]
  port :ff_st0to3_atomic_pend_d1_si => [:ff_st0to3_atomic_pend_d1, :si]

  instance :ff_fpop_atomic_pend_d1, DffS0, SIZE: 1
  port :fpop_atomic_pend => [:ff_fpop_atomic_pend_d1, :din]
  port :clk => [:ff_fpop_atomic_pend_d1, :clk]
  port [:ff_fpop_atomic_pend_d1, :q] => :fpop_atomic_pend_d1
  port :ff_fpop_atomic_pend_d1_se => [:ff_fpop_atomic_pend_d1, :se]
  port :ff_fpop_atomic_pend_d1_si => [:ff_fpop_atomic_pend_d1, :si]

  instance :ff_mcycle_mask_qwr_b4to0, DffS101, SIZE: 5
  port :ff_mcycle_mask_qwr_b4to0_din => [:ff_mcycle_mask_qwr_b4to0, :din]
  port :clk => [:ff_mcycle_mask_qwr_b4to0, :clk]
  port [:ff_mcycle_mask_qwr_b4to0, :q] => :ff_mcycle_mask_qwr_b4to0_q
  port :ff_mcycle_mask_qwr_b4to0_se => [:ff_mcycle_mask_qwr_b4to0, :se]
  port :ff_mcycle_mask_qwr_b4to0_si => [:ff_mcycle_mask_qwr_b4to0, :si]

  instance :l2bank0_qmon, LsuPcxQmon
  port [:l2bank0_qmon, :qwrite] => :l2bank0_qmon_qwrite
  port [:l2bank0_qmon, :sel_qentry0] => :l2bank0_qmon_sel_qentry0
  port :rclk => [:l2bank0_qmon, :rclk]
  port :grst_l => [:l2bank0_qmon, :grst_l]
  port :arst_l => [:l2bank0_qmon, :arst_l]
  port :l2bank0_qmon_si => [:l2bank0_qmon, :si]
  port :se => [:l2bank0_qmon, :se]
  port :l2bank0_qmon_send_by_pcx => [:l2bank0_qmon, :send_by_pcx]
  port :l2bank0_qmon_send_to_pcx => [:l2bank0_qmon, :send_to_pcx]

  instance :l2bank1_qmon, LsuPcxQmon
  port [:l2bank1_qmon, :qwrite] => :l2bank1_qmon_qwrite
  port [:l2bank1_qmon, :sel_qentry0] => :l2bank1_qmon_sel_qentry0
  port :rclk => [:l2bank1_qmon, :rclk]
  port :grst_l => [:l2bank1_qmon, :grst_l]
  port :arst_l => [:l2bank1_qmon, :arst_l]
  port :l2bank1_qmon_si => [:l2bank1_qmon, :si]
  port :se => [:l2bank1_qmon, :se]
  port :l2bank1_qmon_send_by_pcx => [:l2bank1_qmon, :send_by_pcx]
  port :l2bank1_qmon_send_to_pcx => [:l2bank1_qmon, :send_to_pcx]

  instance :l2bank2_qmon, LsuPcxQmon
  port [:l2bank2_qmon, :qwrite] => :l2bank2_qmon_qwrite
  port [:l2bank2_qmon, :sel_qentry0] => :l2bank2_qmon_sel_qentry0
  port :rclk => [:l2bank2_qmon, :rclk]
  port :grst_l => [:l2bank2_qmon, :grst_l]
  port :arst_l => [:l2bank2_qmon, :arst_l]
  port :l2bank2_qmon_si => [:l2bank2_qmon, :si]
  port :se => [:l2bank2_qmon, :se]
  port :l2bank2_qmon_send_by_pcx => [:l2bank2_qmon, :send_by_pcx]
  port :l2bank2_qmon_send_to_pcx => [:l2bank2_qmon, :send_to_pcx]

  instance :l2bank3_qmon, LsuPcxQmon
  port [:l2bank3_qmon, :qwrite] => :l2bank3_qmon_qwrite
  port [:l2bank3_qmon, :sel_qentry0] => :l2bank3_qmon_sel_qentry0
  port :rclk => [:l2bank3_qmon, :rclk]
  port :grst_l => [:l2bank3_qmon, :grst_l]
  port :arst_l => [:l2bank3_qmon, :arst_l]
  port :l2bank3_qmon_si => [:l2bank3_qmon, :si]
  port :se => [:l2bank3_qmon, :se]
  port :l2bank3_qmon_send_by_pcx => [:l2bank3_qmon, :send_by_pcx]
  port :l2bank3_qmon_send_to_pcx => [:l2bank3_qmon, :send_to_pcx]

  instance :fpiobridge_qmon, LsuPcxQmon
  port [:fpiobridge_qmon, :qwrite] => :fpiobridge_qmon_qwrite
  port [:fpiobridge_qmon, :sel_qentry0] => :fpiobridge_qmon_sel_qentry0
  port :rclk => [:fpiobridge_qmon, :rclk]
  port :grst_l => [:fpiobridge_qmon, :grst_l]
  port :arst_l => [:fpiobridge_qmon, :arst_l]
  port :fpiobridge_qmon_si => [:fpiobridge_qmon, :si]
  port :se => [:fpiobridge_qmon, :se]
  port :fpiobridge_qmon_send_by_pcx => [:fpiobridge_qmon, :send_by_pcx]
  port :fpiobridge_qmon_send_to_pcx => [:fpiobridge_qmon, :send_to_pcx]

  instance :error_t0, DffreS107, SIZE: 1
  port :lsu_dcache_tag_perror_g => [:error_t0, :din]
  port :error_t0_rst => [:error_t0, :rst]
  port :error_t0_en => [:error_t0, :en]
  port :clk => [:error_t0, :clk]
  port [:error_t0, :q] => :dtag_perror0
  port :error_t0_se => [:error_t0, :se]
  port :error_t0_si => [:error_t0, :si]

  instance :error_t1, DffreS107, SIZE: 1
  port :lsu_dcache_tag_perror_g => [:error_t1, :din]
  port :error_t1_rst => [:error_t1, :rst]
  port :error_t1_en => [:error_t1, :en]
  port :clk => [:error_t1, :clk]
  port [:error_t1, :q] => :dtag_perror1
  port :error_t1_se => [:error_t1, :se]
  port :error_t1_si => [:error_t1, :si]

  instance :error_t2, DffreS107, SIZE: 1
  port :lsu_dcache_tag_perror_g => [:error_t2, :din]
  port :error_t2_rst => [:error_t2, :rst]
  port :error_t2_en => [:error_t2, :en]
  port :clk => [:error_t2, :clk]
  port [:error_t2, :q] => :dtag_perror2
  port :error_t2_se => [:error_t2, :se]
  port :error_t2_si => [:error_t2, :si]

  instance :error_t3, DffreS107, SIZE: 1
  port :lsu_dcache_tag_perror_g => [:error_t3, :din]
  port :error_t3_rst => [:error_t3, :rst]
  port :error_t3_en => [:error_t3, :en]
  port :clk => [:error_t3, :clk]
  port [:error_t3, :q] => :dtag_perror3
  port :error_t3_se => [:error_t3, :se]
  port :error_t3_si => [:error_t3, :si]

  instance :ff_ld_thrd_force, DffS73, SIZE: 4
  port :ld_thrd_pick_status_din => [:ff_ld_thrd_force, :din]
  port :clk => [:ff_ld_thrd_force, :clk]
  port [:ff_ld_thrd_force, :q] => :ff_ld_thrd_force_q
  port :ff_ld_thrd_force_se => [:ff_ld_thrd_force, :se]
  port :ff_ld_thrd_force_si => [:ff_ld_thrd_force, :si]

  instance :ff_st_thrd_force, DffS73, SIZE: 4
  port :st_thrd_pick_status_din => [:ff_st_thrd_force, :din]
  port :clk => [:ff_st_thrd_force, :clk]
  port [:ff_st_thrd_force, :q] => :ff_st_thrd_force_q
  port :ff_st_thrd_force_se => [:ff_st_thrd_force, :se]
  port :ff_st_thrd_force_si => [:ff_st_thrd_force, :si]

  instance :ff_misc_thrd_force, DffS73, SIZE: 4
  port :misc_thrd_pick_status_din => [:ff_misc_thrd_force, :din]
  port :clk => [:ff_misc_thrd_force, :clk]
  port [:ff_misc_thrd_force, :q] => :ff_misc_thrd_force_q
  port :ff_misc_thrd_force_se => [:ff_misc_thrd_force, :se]
  port :ff_misc_thrd_force_si => [:ff_misc_thrd_force, :si]

  behavior do
    clk <= rclk
    reset <= (~dbb_reset_l)
    atm_in_stb_g <= lit(0, width: 1)
    lsu_stb_pcx_rvld_d1 <= (((st3_pcx_rq_sel_d1 | st2_pcx_rq_sel_d1) | st1_pcx_rq_sel_d1) | st0_pcx_rq_sel_d1)
    lsu_ramtest_rd_w <= (lsu_dcache_iob_rd_w | ifu_lsu_fwd_data_vld)
    ld_way_mx1_g <= mux(lsu_way_hit_or, lsu_encd_way_hit, mux(dc_direct_map, lsu_ldst_va_way_g, lsu_dcache_rand))
    ld_way_mx2_g <= mux(casa_g, lit(0, width: 2), ld_way_mx1_g)
    lsu_lmq_pkt_way_w2 <= mux(lsu_ld_sec_hit_l2access_w2, lsu_ld_sec_hit_wy_w2, ld_way_mx2_w2)
    lmq0_pcx_pkt_way <= mux(ld0_spec_pick_vld_w2, lsu_lmq_pkt_way_w2, lmq0_pcx_pkt_way_tmp)
    lmq1_pcx_pkt_way <= mux(ld1_spec_pick_vld_w2, lsu_lmq_pkt_way_w2, lmq1_pcx_pkt_way_tmp)
    lmq2_pcx_pkt_way <= mux(ld2_spec_pick_vld_w2, lsu_lmq_pkt_way_w2, lmq2_pcx_pkt_way_tmp)
    lmq3_pcx_pkt_way <= mux(ld3_spec_pick_vld_w2, lsu_lmq_pkt_way_w2, lmq3_pcx_pkt_way_tmp)
    _lsu_pcx_rq_sz_b3_1 = (((ld0_pcx_rq_sel_d1 & qword_access0) | (ld1_pcx_rq_sel_d1 & qword_access1)) | (ld2_pcx_rq_sel_d1 & qword_access2))
    lsu_pcx_rq_sz_b3 <= (_lsu_pcx_rq_sz_b3_1 | (ld3_pcx_rq_sel_d1 & qword_access3))
    flush_w_inst_vld_m <= (ifu_tlu_inst_vld_m & (~(qctl1_flush_pipe_w & (thrid_m == thrid_g))))
    other_flush_pipe_w <= (tlu_early_flush_pipe2_w | (lsu_ttype_vld_m2 & lsu_inst_vld_tmp))
    qctl1_flush_pipe_w <= (other_flush_pipe_w | ifu_lsu_flush_w)
    lsu_inst_vld_w <= (lsu_inst_vld_tmp & (~qctl1_flush_pipe_w))
    ld0_sec_hit_w2 <= (ld_sec_hit_thrd0_w2 & ld0_unfilled)
    ld1_sec_hit_w2 <= (ld_sec_hit_thrd1_w2 & ld1_unfilled)
    ld2_sec_hit_w2 <= (ld_sec_hit_thrd2_w2 & ld2_unfilled)
    ld3_sec_hit_w2 <= (ld_sec_hit_thrd3_w2 & ld3_unfilled)
    lsu_ld_sec_hit_l2access_w2 <= (((ld0_sec_hit_w2 | ld1_sec_hit_w2) | ld2_sec_hit_w2) | ld3_sec_hit_w2)
    _lsu_ld_sec_hit_wy_w2_2 = mux(ld1_sec_hit_w2, ld1_unfilled_wy, mux(ld2_sec_hit_w2, ld2_unfilled_wy, mux(ld3_sec_hit_w2, ld3_unfilled_wy, lit(0, width: 2))))
    lsu_ld_sec_hit_wy_w2 <= mux(ld0_sec_hit_w2, ld0_unfilled_wy, _lsu_ld_sec_hit_wy_w2_2)
    thread0_e <= ((~ifu_tlu_thrid_e[1]) & (~ifu_tlu_thrid_e[0]))
    thread1_e <= ((~ifu_tlu_thrid_e[1]) & ifu_tlu_thrid_e[0])
    thread2_e <= (ifu_tlu_thrid_e[1] & (~ifu_tlu_thrid_e[0]))
    thread3_e <= (ifu_tlu_thrid_e[1] & ifu_tlu_thrid_e[0])
    ld0_inst_vld_e <= (ld_inst_vld_e & thread0_e)
    ld1_inst_vld_e <= (ld_inst_vld_e & thread1_e)
    ld2_inst_vld_e <= (ld_inst_vld_e & thread2_e)
    ld3_inst_vld_e <= (ld_inst_vld_e & thread3_e)
    ldst_va_m <= lsu_ldst_va_m
    ld0_inst_vld_g <= (ld0_inst_vld_unflushed & lsu_inst_vld_w)
    ld1_inst_vld_g <= (ld1_inst_vld_unflushed & lsu_inst_vld_w)
    ld2_inst_vld_g <= (ld2_inst_vld_unflushed & lsu_inst_vld_w)
    ld3_inst_vld_g <= (ld3_inst_vld_unflushed & lsu_inst_vld_w)
    lsu_ifu_pcxpkt_ack_d <= (imiss_pcx_rq_sel_d2 & (~pcx_req_squash_d1))
    imiss_pkt_vld <= (ifu_lsu_pcxreq_d & (~(imiss_pcx_rq_sel_d1 | imiss_pcx_rq_sel_d2)))
    ifu_destid_en <= ((~ifu_lsu_pcxreq_d) | (lsu_ifu_pcxpkt_ack_d & (~ifu_lsu_pcxpkt_e_b50)))
    imiss_l2bnk_addr <= ifu_destid_d
    fpst_vld_m <= (ffu_lsu_data[1] & ffu_lsu_data[0])
    lsu_ffu_ack <= (fpop_pcx_rq_sel_d1 | fpst_vld_g)
    fpop_vld_reset <= (reset | fpop_pcx_rq_sel)
    fpop_vld_en <= ffu_lsu_fpop_rq_vld
    fpop_pkt1 <= (fpop_pkt_vld_unmasked & (~fpop_pcx_rq_sel_d1))
    fpop_pkt_vld <= fpop_pkt_vld_unmasked
    fpop_atom_req <= (fpop_pkt1 & fpop_pcx_rq_sel)
    fpop_l2bnk_dest <= lit(16, width: 5)
    lsu_spu_ldst_ack <= (strm_pcx_rq_sel_d2 & (~pcx_req_squash_d1))
    strm_pkt_vld <= (strm_pkt_vld_unmasked & (~((strm_pcx_rq_sel_d1 | lsu_spu_ldst_ack) | spu_ack_d1)))
    stb0_rd_for_pcx <= stb0_rd_for_pcx_tmp
    stb1_rd_for_pcx <= stb1_rd_for_pcx_tmp
    stb2_rd_for_pcx <= stb2_rd_for_pcx_tmp
    stb3_rd_for_pcx <= stb3_rd_for_pcx_tmp
    st0_pkt_vld <= (stb0_rd_for_pcx & (~st0_pcx_rq_sel_d1))
    st0_cas_vld <= ((~stb0_rqtype[1]) & stb0_rqtype[0])
    st0_atomic_vld <= st0_cas_vld
    st1_pkt_vld <= (stb1_rd_for_pcx & (~st1_pcx_rq_sel_d1))
    st1_cas_vld <= ((~stb1_rqtype[1]) & stb1_rqtype[0])
    st1_atomic_vld <= st1_cas_vld
    st2_pkt_vld <= (stb2_rd_for_pcx & (~st2_pcx_rq_sel_d1))
    st2_cas_vld <= ((~stb2_rqtype[1]) & stb2_rqtype[0])
    st2_atomic_vld <= st2_cas_vld
    st3_pkt_vld <= (stb3_rd_for_pcx & (~st3_pcx_rq_sel_d1))
    st3_cas_vld <= ((~stb3_rqtype[1]) & stb3_rqtype[0])
    st3_atomic_vld <= st3_cas_vld
    _bld_helper_cmplt_e_3 = (((bld_dcd_thrd_0_0 & lsu_dfill_dcd_thrd[0]) | (bld_dcd_thrd_1_1 & lsu_dfill_dcd_thrd[1])) | (bld_dcd_thrd_2_2 & lsu_dfill_dcd_thrd[2]))
    bld_helper_cmplt_e <= ((lsu_fldd_vld_en & bld_dout) & (_bld_helper_cmplt_e_3 | (bld_dcd_thrd_3_3 & lsu_dfill_dcd_thrd[3])))
    lsu_bld_helper_cmplt_m <= bld_helper_cmplt_m
    _ld_03_inst_vld_g_4 = (((ld0_inst_vld_unflushed | ld1_inst_vld_unflushed) | ld2_inst_vld_unflushed) | ld3_inst_vld_unflushed)
    ld_03_inst_vld_g <= (lsu_inst_vld_w & _ld_03_inst_vld_g_4)
    bld_g <= ((((blk_asi_g & ldst_fp_g) & ldst_dbl_g) & alt_space_g) & ld_03_inst_vld_g)
    bld_perr_kill_w2 <= (bld_w2 & perr_ld_rq_kill_w2)
    _bld_pcx_rq_sel_d1_5 = (((ld0_pcx_rq_sel_d1 & bld_dcd_thrd_0_0) | (ld1_pcx_rq_sel_d1 & bld_dcd_thrd_1_1)) | (ld2_pcx_rq_sel_d1 & bld_dcd_thrd_2_2))
    bld_pcx_rq_sel_d1 <= (_bld_pcx_rq_sel_d1_5 | (ld3_pcx_rq_sel_d1 & bld_dcd_thrd_3_3))
    _bld_pcx_rq_sel_6 = (((ld0_pcx_rq_sel_d2 & bld_dcd_thrd_0_0) | (ld1_pcx_rq_sel_d2 & bld_dcd_thrd_1_1)) | (ld2_pcx_rq_sel_d2 & bld_dcd_thrd_2_2))
    bld_pcx_rq_sel <= ((_bld_pcx_rq_sel_6 | (ld3_pcx_rq_sel_d2 & bld_dcd_thrd_3_3)) & (~pcx_req_squash_d1))
    bld_en <= (bld_g | ((bld_pcx_rq_sel & bld_dout) & (~(bld_cnt[1] & bld_cnt[0]))))
    bld_din <= (bld_g | bld_dout)
    bcnt_din <= (bld_cnt + cat(lit(0, width: 1), (bld_pcx_rq_sel & bld_dout))).resize(2)
    bld_reset <= ((reset | bld_perr_kill_w2) | (((bld_rd_dout[2] & bld_rd_dout[1]) & bld_rd_dout[0]) & bld_helper_cmplt_g))
    lsu_bld_reset <= bld_reset
    bld_dout <= (bld_dout_tmp & (~bld_perr_kill_w2))
    bld_rd_en <= (bld_helper_cmplt_m & bld_dout)
    bld_rd_din <= (bld_rd_dout_m + cat(lit(0, width: 2), (bld_helper_cmplt_m & bld_dout))).resize(3)
    lsu_ffu_bld_cnt_w <= bld_rd_dout
    lsu_bld_cnt_m <= bld_rd_dout_m
    addr_b54 <= bld_cnt
    lsu_bld_pcx_rq <= (bld_pcx_rq_sel_d1 & bld_dout)
    ld0_l2cache_rq_w2 <= lsu_tlu_dcache_miss_w2[0]
    ld1_l2cache_rq_w2 <= lsu_tlu_dcache_miss_w2[1]
    ld2_l2cache_rq_w2 <= lsu_tlu_dcache_miss_w2[2]
    ld3_l2cache_rq_w2 <= lsu_tlu_dcache_miss_w2[3]
    pref_vld_g <= ((pref_inst_g & (~tlb_pgnum_g[2])) & tlb_cam_hit_g)
    pref_rq_vld0_g <= ((pref_vld_g & thread0_g) & lsu_inst_vld_w)
    pref_rq_vld1_g <= ((pref_vld_g & thread1_g) & lsu_inst_vld_w)
    pref_rq_vld2_g <= ((pref_vld_g & thread2_g) & lsu_inst_vld_w)
    pref_rq_vld3_g <= ((pref_vld_g & thread3_g) & lsu_inst_vld_w)
    pref_vld0_g <= (pref_inst_g & thread0_g)
    pref_vld1_g <= (pref_inst_g & thread1_g)
    pref_vld2_g <= (pref_inst_g & thread2_g)
    pref_vld3_g <= (pref_inst_g & thread3_g)
    io_ld <= tlb_pgnum_g[2]
    stb_not_empty <= mux(thread0_g, (~lsu_stb_empty[0]), mux(thread1_g, (~lsu_stb_empty[1]), mux(thread2_g, (~lsu_stb_empty[2]), (~lsu_stb_empty[3]))))
    ldq_stb_cam_hit <= (stb_cam_hit_bf & ldquad_inst_g)
    ldq_hit_g <= ldq_stb_cam_hit
    full_raw_g <= reduce_or(stb_ld_full_raw)
    partial_raw_g <= reduce_or(stb_ld_partial_raw)
    ld_stb_full_raw_w2 <= (full_raw_w2 & (~((stb_cam_mhit_w2 | ldq_hit_w2) | io_ld_w2)))
    ld_stb_partial_raw_w2 <= (((partial_raw_w2 | stb_cam_mhit_w2) | ldq_hit_w2) | (io_ld_w2 & stb_not_empty_w2))
    pref_rq_vld0_mx <= mux(ld0_ldbl_rq_w2, pref_rq_vld0_w2, pref_rq_vld0_g)
    pref_rq_vld1_mx <= mux(ld1_ldbl_rq_w2, pref_rq_vld1_w2, pref_rq_vld1_g)
    pref_rq_vld2_mx <= mux(ld2_ldbl_rq_w2, pref_rq_vld2_w2, pref_rq_vld2_g)
    pref_rq_vld3_mx <= mux(ld3_ldbl_rq_w2, pref_rq_vld3_w2, pref_rq_vld3_g)
    non_l2bnk_mx0 <= mux(ld0_ldbl_rq_w2, non_l2bnk_w2, non_l2bnk)
    non_l2bnk_mx1 <= mux(ld1_ldbl_rq_w2, non_l2bnk_w2, non_l2bnk)
    non_l2bnk_mx2 <= mux(ld2_ldbl_rq_w2, non_l2bnk_w2, non_l2bnk)
    non_l2bnk_mx3 <= mux(ld3_ldbl_rq_w2, non_l2bnk_w2, non_l2bnk)
    ldst_va_mx0 <= mux(ld0_inst_vld_w2, ldst_va_w2, ldst_va_g)
    ldst_va_mx1 <= mux(ld1_inst_vld_w2, ldst_va_w2, ldst_va_g)
    ldst_va_mx2 <= mux(ld2_inst_vld_w2, ldst_va_w2, ldst_va_g)
    ldst_va_mx3 <= mux(ld3_inst_vld_w2, ldst_va_w2, ldst_va_g)
    atomic_g <= ((casa_g | lsu_swap_g) | lsu_ldstub_g)
    dbl_force_l2access_g <= (ldst_dbl_g & (~(ldst_fp_g & (~(alt_space_g & blk_asi_g)))))
    ld0_l2cache_rq_kill <= (ld0_inst_vld_w2 & ((ld_stb_full_raw_w2 & (~dbl_force_l2access_w2)) | perr_ld_rq_kill_w2))
    _ld0_ldbl_rq_w2_7 = ((((ld_stb_full_raw_w2 & dbl_force_l2access_w2) | ld_stb_partial_raw_w2) & (~atomic_w2)) & (~perr_ld_rq_kill_w2))
    ld0_ldbl_rq_w2 <= ((_ld0_ldbl_rq_w2_7 & (~(asi_internal_w2 & alt_space_w2))) & ld0_inst_vld_w2)
    _ld0_vld_reset_8 = (ld0_pcx_rq_sel_d2 & (~(((pcx_req_squash_d1 | ld0_inst_vld_g) | bld_annul_d1[0]) | dtag_perr_pkt2_vld_d1[0])))
    ld0_vld_reset <= ((reset | _ld0_vld_reset_8) | ld0_l2cache_rq_kill)
    ld0_l2cache_rq_g <= ((((lsu_ld_miss_g & (~ldxa_internal)) & (~atomic_g)) & ld0_inst_vld_g) | pref_rq_vld0_g)
    ld0_l2cache_rq <= (ld0_l2cache_rq_g | ld0_ldbl_rq_w2)
    atomic_or_ldxa_internal_rq_m <= (atomic_m | lda_internal_m)
    _ld0_spec_vld_g_9 = ((((ld0_inst_vld_unflushed & lsu_inst_vld_tmp) & (~dbl_force_l2access_g)) & tlb_cam_hit_g) & (~atomic_or_ldxa_internal_rq_g))
    ld0_spec_vld_g <= (_ld0_spec_vld_g_9 & (~((ld1_pkt_vld_unmasked | ld2_pkt_vld_unmasked) | ld3_pkt_vld_unmasked)))
    lsu_ld0_spec_vld_kill_w2 <= (ld0_spec_pick_vld_w2 & ((((~ld0_l2cache_rq_w2) | ld0_l2cache_rq_kill) | ld0_ldbl_rq_w2) | non_l2bnk_mx0_d1))
    _ld0_pkt_vld_tmp_10 = ((ld0_pkt_vld_unmasked & (~(ld0_pcx_rq_sel_d1 | ld0_pcx_rq_sel_d2))) & (~(ld0_l2cache_rq_kill | ld0_ldbl_rq_w2)))
    ld0_pkt_vld_tmp <= (_ld0_pkt_vld_tmp_10 & (~(pref_rq_vld0 & lsu_no_spc_pref[0])))
    ld0_pkt_vld <= (ld0_pkt_vld_tmp | ld0_spec_vld_g)
    ld0_fill_reset <= (reset | ((lsu_dfq_ld_vld & lsu_dcfill_active_e) & dfq_byp_sel[0]))
    ld0_l2cache_rq_g_tmp <= (ld0_l2cache_rq_g & (~pref_inst_g))
    ld0_unfilled_wy_en <= (ld0_l2cache_rq_w2_tmp | ld0_ldbl_rq_w2)
    ld0_l2cache_rq_tmp <= (ld0_unfilled_wy_en & (~ld0_l2cache_rq_kill))
    ld0_fill_reset_d2 <= (ld0_fill_reset_d2_tmp | ld0_l2cache_rq_kill)
    ld0_unfilled <= ld0_unfilled_tmp
    non_l2bnk <= (tlb_pgnum_g[2] & (~((~tlb_pgnum_g[1]) & tlb_pgnum_g[0])))
    ld0_l2bnk_addr_mx <= mux(ld0_pkt_vld_unmasked, ld0_l2bnk_addr, cat(lit(0, width: 1), ldst_va_mx0))
    ld1_l2cache_rq_kill <= (ld1_inst_vld_w2 & ((ld_stb_full_raw_w2 & (~dbl_force_l2access_w2)) | perr_ld_rq_kill_w2))
    ld1_ldbl_rq_w2 <= ((_ld0_ldbl_rq_w2_7 & (~(asi_internal_w2 & alt_space_w2))) & ld1_inst_vld_w2)
    _ld1_vld_reset_11 = (ld1_pcx_rq_sel_d2 & (~(((pcx_req_squash_d1 | ld1_inst_vld_g) | bld_annul_d1[1]) | dtag_perr_pkt2_vld_d1[1])))
    ld1_vld_reset <= ((reset | _ld1_vld_reset_11) | ld1_l2cache_rq_kill)
    ld1_l2cache_rq_g <= ((((lsu_ld_miss_g & (~ldxa_internal)) & (~atomic_g)) & ld1_inst_vld_g) | pref_rq_vld1_g)
    ld1_l2cache_rq <= (ld1_l2cache_rq_g | ld1_ldbl_rq_w2)
    _ld1_spec_vld_g_12 = ((((ld1_inst_vld_unflushed & lsu_inst_vld_tmp) & (~dbl_force_l2access_g)) & tlb_cam_hit_g) & (~atomic_or_ldxa_internal_rq_g))
    ld1_spec_vld_g <= (_ld1_spec_vld_g_12 & (~((ld0_pkt_vld_unmasked | ld2_pkt_vld_unmasked) | ld3_pkt_vld_unmasked)))
    lsu_ld1_spec_vld_kill_w2 <= (ld1_spec_pick_vld_w2 & ((((~ld1_l2cache_rq_w2) | ld1_l2cache_rq_kill) | ld1_ldbl_rq_w2) | non_l2bnk_mx1_d1))
    _ld1_pkt_vld_tmp_13 = ((ld1_pkt_vld_unmasked & (~(ld1_pcx_rq_sel_d1 | ld1_pcx_rq_sel_d2))) & (~(ld1_l2cache_rq_kill | ld1_ldbl_rq_w2)))
    ld1_pkt_vld_tmp <= (_ld1_pkt_vld_tmp_13 & (~(pref_rq_vld1 & lsu_no_spc_pref[1])))
    ld1_pkt_vld <= (ld1_pkt_vld_tmp | ld1_spec_vld_g)
    ld1_fill_reset <= (reset | ((lsu_dfq_ld_vld & lsu_dcfill_active_e) & dfq_byp_sel[1]))
    ld1_l2cache_rq_g_tmp <= (ld1_l2cache_rq_g & (~pref_inst_g))
    ld1_unfilled_wy_en <= (ld1_l2cache_rq_w2_tmp | ld1_ldbl_rq_w2)
    ld1_l2cache_rq_tmp <= (ld1_unfilled_wy_en & (~ld1_l2cache_rq_kill))
    ld1_fill_reset_d2 <= (ld1_fill_reset_d2_tmp | ld1_l2cache_rq_kill)
    ld1_unfilled <= ld1_unfilled_tmp
    ld1_l2bnk_addr_mx <= mux(ld1_pkt_vld_unmasked, ld1_l2bnk_addr, cat(lit(0, width: 1), ldst_va_mx1))
    ld2_l2cache_rq_kill <= (ld2_inst_vld_w2 & ((ld_stb_full_raw_w2 & (~dbl_force_l2access_w2)) | perr_ld_rq_kill_w2))
    ld2_ldbl_rq_w2 <= ((_ld0_ldbl_rq_w2_7 & (~(asi_internal_w2 & alt_space_w2))) & ld2_inst_vld_w2)
    _ld2_vld_reset_14 = (ld2_pcx_rq_sel_d2 & (~(((pcx_req_squash_d1 | ld2_inst_vld_g) | bld_annul_d1[2]) | dtag_perr_pkt2_vld_d1[2])))
    ld2_vld_reset <= ((reset | _ld2_vld_reset_14) | ld2_l2cache_rq_kill)
    ld2_l2cache_rq_g <= ((((lsu_ld_miss_g & (~ldxa_internal)) & (~atomic_g)) & ld2_inst_vld_g) | pref_rq_vld2_g)
    ld2_l2cache_rq <= (ld2_l2cache_rq_g | ld2_ldbl_rq_w2)
    _ld2_spec_vld_g_15 = ((((ld2_inst_vld_unflushed & lsu_inst_vld_tmp) & (~dbl_force_l2access_g)) & tlb_cam_hit_g) & (~atomic_or_ldxa_internal_rq_g))
    ld2_spec_vld_g <= (_ld2_spec_vld_g_15 & (~((ld0_pkt_vld_unmasked | ld1_pkt_vld_unmasked) | ld3_pkt_vld_unmasked)))
    lsu_ld2_spec_vld_kill_w2 <= (ld2_spec_pick_vld_w2 & ((((~ld2_l2cache_rq_w2) | ld2_l2cache_rq_kill) | ld2_ldbl_rq_w2) | non_l2bnk_mx2_d1))
    _ld2_pkt_vld_tmp_16 = ((ld2_pkt_vld_unmasked & (~(ld2_pcx_rq_sel_d1 | ld2_pcx_rq_sel_d2))) & (~(ld2_l2cache_rq_kill | ld2_ldbl_rq_w2)))
    ld2_pkt_vld_tmp <= (_ld2_pkt_vld_tmp_16 & (~(pref_rq_vld2 & lsu_no_spc_pref[2])))
    ld2_pkt_vld <= (ld2_pkt_vld_tmp | ld2_spec_vld_g)
    ld2_fill_reset <= (reset | ((lsu_dfq_ld_vld & lsu_dcfill_active_e) & dfq_byp_sel[2]))
    ld2_l2cache_rq_g_tmp <= (ld2_l2cache_rq_g & (~pref_inst_g))
    ld2_unfilled_wy_en <= (ld2_l2cache_rq_w2_tmp | ld2_ldbl_rq_w2)
    ld2_l2cache_rq_tmp <= (ld2_unfilled_wy_en & (~ld2_l2cache_rq_kill))
    ld2_fill_reset_d2 <= (ld2_fill_reset_d2_tmp | ld2_l2cache_rq_kill)
    ld2_unfilled <= ld2_unfilled_tmp
    ld2_l2bnk_addr_mx <= mux(ld2_pkt_vld_unmasked, ld2_l2bnk_addr, cat(lit(0, width: 1), ldst_va_mx2))
    ld3_l2cache_rq_kill <= (ld3_inst_vld_w2 & ((ld_stb_full_raw_w2 & (~dbl_force_l2access_w2)) | perr_ld_rq_kill_w2))
    ld3_ldbl_rq_w2 <= ((_ld0_ldbl_rq_w2_7 & (~(asi_internal_w2 & alt_space_w2))) & ld3_inst_vld_w2)
    _ld3_vld_reset_17 = (ld3_pcx_rq_sel_d2 & (~(((pcx_req_squash_d1 | ld3_inst_vld_g) | bld_annul_d1[3]) | dtag_perr_pkt2_vld_d1[3])))
    ld3_vld_reset <= ((reset | _ld3_vld_reset_17) | ld3_l2cache_rq_kill)
    ld3_l2cache_rq_g <= ((((lsu_ld_miss_g & (~ldxa_internal)) & (~atomic_g)) & ld3_inst_vld_g) | pref_rq_vld3_g)
    ld3_l2cache_rq <= (ld3_l2cache_rq_g | ld3_ldbl_rq_w2)
    _ld3_spec_vld_g_18 = ((((ld3_inst_vld_unflushed & lsu_inst_vld_tmp) & (~dbl_force_l2access_g)) & tlb_cam_hit_g) & (~atomic_or_ldxa_internal_rq_g))
    ld3_spec_vld_g <= (_ld3_spec_vld_g_18 & (~((ld0_pkt_vld_unmasked | ld1_pkt_vld_unmasked) | ld2_pkt_vld_unmasked)))
    lsu_ld3_spec_vld_kill_w2 <= (ld3_spec_pick_vld_w2 & ((((~ld3_l2cache_rq_w2) | ld3_l2cache_rq_kill) | ld3_ldbl_rq_w2) | non_l2bnk_mx3_d1))
    _ld3_pkt_vld_tmp_19 = ((ld3_pkt_vld_unmasked & (~(ld3_pcx_rq_sel_d1 | ld3_pcx_rq_sel_d2))) & (~(ld3_l2cache_rq_kill | ld3_ldbl_rq_w2)))
    ld3_pkt_vld_tmp <= (_ld3_pkt_vld_tmp_19 & (~(pref_rq_vld3 & lsu_no_spc_pref[3])))
    ld3_pkt_vld <= (ld3_pkt_vld_tmp | ld3_spec_vld_g)
    ld3_fill_reset <= (reset | ((lsu_dfq_ld_vld & lsu_dcfill_active_e) & dfq_byp_sel[3]))
    ld3_l2cache_rq_g_tmp <= (ld3_l2cache_rq_g & (~pref_inst_g))
    ld3_unfilled_wy_en <= (ld3_l2cache_rq_w2_tmp | ld3_ldbl_rq_w2)
    ld3_l2cache_rq_tmp <= (ld3_unfilled_wy_en & (~ld3_l2cache_rq_kill))
    ld3_fill_reset_d2 <= (ld3_fill_reset_d2_tmp | ld3_l2cache_rq_kill)
    ld3_unfilled <= ld3_unfilled_tmp
    ld3_l2bnk_addr_mx <= mux(ld3_pkt_vld_unmasked, ld3_l2bnk_addr, cat(lit(0, width: 1), ldst_va_mx3))
    ld0_ldbl_rawp_en_w2 <= ((ld0_ldbl_rq_w2 & (~ld_rawp_st_ced_w2)) & (~ld0_rawp_reset))
    _ld0_rawp_reset_20 = (((st0_pcx_rq_sel_d3 & (~pcx_req_squash_d2)) & ld0_rawp_disabled) & (ld0_rawp_ackid == stb0_crnt_ack_id))
    ld0_rawp_reset <= (reset | _ld0_rawp_reset_20)
    ld0_rawp_en <= ld0_ldbl_rawp_en_w2
    ld1_ldbl_rawp_en_w2 <= ((ld1_ldbl_rq_w2 & (~ld_rawp_st_ced_w2)) & (~ld1_rawp_reset))
    _ld1_rawp_reset_21 = (((st1_pcx_rq_sel_d3 & (~pcx_req_squash_d2)) & ld1_rawp_disabled) & (ld1_rawp_ackid == stb1_crnt_ack_id))
    ld1_rawp_reset <= (reset | _ld1_rawp_reset_21)
    ld1_rawp_en <= ld1_ldbl_rawp_en_w2
    ld2_ldbl_rawp_en_w2 <= ((ld2_ldbl_rq_w2 & (~ld_rawp_st_ced_w2)) & (~ld2_rawp_reset))
    _ld2_rawp_reset_22 = (((st2_pcx_rq_sel_d3 & (~pcx_req_squash_d2)) & ld2_rawp_disabled) & (ld2_rawp_ackid == stb2_crnt_ack_id))
    ld2_rawp_reset <= (reset | _ld2_rawp_reset_22)
    ld2_rawp_en <= ld2_ldbl_rawp_en_w2
    ld3_ldbl_rawp_en_w2 <= ((ld3_ldbl_rq_w2 & (~ld_rawp_st_ced_w2)) & (~ld3_rawp_reset))
    _ld3_rawp_reset_23 = (((st3_pcx_rq_sel_d3 & (~pcx_req_squash_d2)) & ld3_rawp_disabled) & (ld3_rawp_ackid == stb3_crnt_ack_id))
    ld3_rawp_reset <= (reset | _ld3_rawp_reset_23)
    ld3_rawp_en <= ld3_ldbl_rawp_en_w2
    lsu_tlu_pcxpkt_ack <= (intrpt_pcx_rq_sel_d2 & (~pcx_req_squash_d1))
    intrpt_vld_reset <= (reset | lsu_tlu_pcxpkt_ack)
    intrpt_vld_en <= (~intrpt_pkt_vld_unmasked)
    _intrpt_clr_24 = (((intrpt_thread_0_0 & lsu_stb_empty[0]) | (intrpt_thread_1_1 & lsu_stb_empty[1])) | (intrpt_thread_2_2 & lsu_stb_empty[2]))
    intrpt_clr <= (_intrpt_clr_24 | (intrpt_thread_3_3 & lsu_stb_empty[3]))
    intrpt_pkt_vld <= ((intrpt_pkt_vld_unmasked & (~(intrpt_pcx_rq_sel_d1 | intrpt_pcx_rq_sel_d2))) & intrpt_clr_d1)
    imiss_pcx_mx_sel <= imiss_pcx_rq_sel_d1
    ld0_pcx_rq_vld <= ((reduce_or((queue_write & ld0_l2bnk_dest)) & ld0_pkt_vld) & (~ld0_rawp_disabled))
    ld1_pcx_rq_vld <= ((reduce_or((queue_write & ld1_l2bnk_dest)) & ld1_pkt_vld) & (~ld1_rawp_disabled))
    ld2_pcx_rq_vld <= ((reduce_or((queue_write & ld2_l2bnk_dest)) & ld2_pkt_vld) & (~ld2_rawp_disabled))
    ld3_pcx_rq_vld <= ((reduce_or((queue_write & ld3_l2bnk_dest)) & ld3_pkt_vld) & (~ld3_rawp_disabled))
    st0_q_wr <= mux(st0_atomic_pend_d1, pre_qwr, queue_write)
    st1_q_wr <= mux(st1_atomic_pend_d1, pre_qwr, queue_write)
    st2_q_wr <= mux(st2_atomic_pend_d1, pre_qwr, queue_write)
    st3_q_wr <= mux(st3_atomic_pend_d1, pre_qwr, queue_write)
    st0_atom_rq <= (st0_pcx_rq_sel & st0_atomic_vld)
    st1_atom_rq <= (st1_pcx_rq_sel & st1_atomic_vld)
    st2_atom_rq <= (st2_pcx_rq_sel & st2_atomic_vld)
    st3_atom_rq <= (st3_pcx_rq_sel & st3_atomic_vld)
    st_atom_rq <= (((st0_atom_rq | st1_atom_rq) | st2_atom_rq) | st3_atom_rq)
    _st_cas_rq_d2_25 = (((st0_atom_rq_d2 & st0_cas_vld_d2) | (st1_atom_rq_d2 & st1_cas_vld_d2)) | (st2_atom_rq_d2 & st2_cas_vld_d2))
    st_cas_rq_d2 <= (_st_cas_rq_d2_25 | (st3_atom_rq_d2 & st3_cas_vld_d2))
    spc_pcx_atom_w <= (st_atom_rq | fpop_atom_req)
    st0_pcx_rq_vld <= (reduce_or((st0_q_wr & st0_l2bnk_dest)) & st0_pkt_vld)
    st1_pcx_rq_vld <= (reduce_or((st1_q_wr & st1_l2bnk_dest)) & st1_pkt_vld)
    st2_pcx_rq_vld <= (reduce_or((st2_q_wr & st2_l2bnk_dest)) & st2_pkt_vld)
    st3_pcx_rq_vld <= (reduce_or((st3_q_wr & st3_l2bnk_dest)) & st3_pkt_vld)
    imiss_pcx_rq_vld <= (reduce_or((queue_write & imiss_l2bnk_dest)) & imiss_pkt_vld)
    strm_pcx_rq_vld <= (reduce_or((queue_write & strm_l2bnk_dest)) & strm_pkt_vld)
    fwdpkt_rq_vld <= ((reduce_or((queue_write & fwdpkt_dest_d1)) & lsu_fwdpkt_vld_d1) & (~((fwdpkt_pcx_rq_sel_d1 | fwdpkt_pcx_rq_sel_d2) | fwdpkt_pcx_rq_sel_d3)))
    lsu_fwdpkt_pcx_rq_sel <= (fwdpkt_pcx_rq_sel_d2 & (~pcx_req_squash_d1))
    intrpt_pcx_rq_vld <= (reduce_or((queue_write & intrpt_l2bnk_dest)) & intrpt_pkt_vld)
    fpop_pcx_rq_vld <= (reduce_or((fpop_q_wr & fpop_l2bnk_dest)) & fpop_pkt_vld)
    _ld0_spec_pick_vld_g_26 = ((((ld0_spec_vld_g & (~lsu_way_hit_or)) & ld0_pcx_rq_pick) & ld0_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    ld0_spec_pick_vld_g <= (_ld0_spec_pick_vld_g_26 & (~mcycle_squash_d1))
    _ld0_nspec_pick_vld_27 = ((((~ld0_spec_vld_g) & ld0_pcx_rq_pick) & ld0_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    ld0_nspec_pick_vld <= (_ld0_nspec_pick_vld_27 & (~mcycle_squash_d1))
    _ld1_spec_pick_vld_g_28 = ((((ld1_spec_vld_g & (~lsu_way_hit_or)) & ld1_pcx_rq_pick) & ld1_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    ld1_spec_pick_vld_g <= (_ld1_spec_pick_vld_g_28 & (~mcycle_squash_d1))
    _ld1_nspec_pick_vld_29 = ((((~ld1_spec_vld_g) & ld1_pcx_rq_pick) & ld1_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    ld1_nspec_pick_vld <= (_ld1_nspec_pick_vld_29 & (~mcycle_squash_d1))
    _ld2_spec_pick_vld_g_30 = ((((ld2_spec_vld_g & (~lsu_way_hit_or)) & ld2_pcx_rq_pick) & ld2_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    ld2_spec_pick_vld_g <= (_ld2_spec_pick_vld_g_30 & (~mcycle_squash_d1))
    _ld2_nspec_pick_vld_31 = ((((~ld2_spec_vld_g) & ld2_pcx_rq_pick) & ld2_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    ld2_nspec_pick_vld <= (_ld2_nspec_pick_vld_31 & (~mcycle_squash_d1))
    _ld3_spec_pick_vld_g_32 = ((((ld3_spec_vld_g & (~lsu_way_hit_or)) & ld3_pcx_rq_pick) & ld3_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    ld3_spec_pick_vld_g <= (_ld3_spec_pick_vld_g_32 & (~mcycle_squash_d1))
    _ld3_nspec_pick_vld_33 = ((((~ld3_spec_vld_g) & ld3_pcx_rq_pick) & ld3_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    ld3_nspec_pick_vld <= (_ld3_nspec_pick_vld_33 & (~mcycle_squash_d1))
    ld0_pcx_rq_sel <= (ld0_spec_pick_vld_g | ld0_nspec_pick_vld)
    ld1_pcx_rq_sel <= (ld1_spec_pick_vld_g | ld1_nspec_pick_vld)
    ld2_pcx_rq_sel <= (ld2_spec_pick_vld_g | ld2_nspec_pick_vld)
    ld3_pcx_rq_sel <= (ld3_spec_pick_vld_g | ld3_nspec_pick_vld)
    lsu_st_pcx_rq_pick <= cat(st3_pcx_rq_pick, st2_pcx_rq_pick, st1_pcx_rq_pick, st0_pcx_rq_pick)
    lsu_st_pcx_rq_vld <= (((st0_pcx_rq_vld | st1_pcx_rq_vld) | st2_pcx_rq_vld) | st3_pcx_rq_vld)
    stb_cam_hit_w <= (stb_cam_hit_bf & lsu_inst_vld_w)
    pcx_rq_for_stb_en <= (((~stb_cam_hit_w2) & (~stb_cam_wr_no_ivld_m)) & (~mcycle_squash_d1))
    _strm_pcx_rq_sel_34 = ((strm_pcx_rq_pick & strm_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[3] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    strm_pcx_rq_sel <= (_strm_pcx_rq_sel_34 & (~mcycle_squash_d1))
    _fpop_pcx_rq_sel_tmp_35 = ((fpop_pcx_rq_pick & fpop_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[3] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    fpop_pcx_rq_sel_tmp <= (_fpop_pcx_rq_sel_tmp_35 & (~mcycle_squash_d1))
    fpop_pcx_rq_sel <= (fpop_pcx_rq_sel_tmp & fpop_qmon_2entry_avail)
    _intrpt_pcx_rq_sel_36 = ((intrpt_pcx_rq_pick & intrpt_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[3] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    intrpt_pcx_rq_sel <= (_intrpt_pcx_rq_sel_36 & (~mcycle_squash_d1))
    _fwdpkt_pcx_rq_sel_37 = ((fwdpkt_pcx_rq_pick & fwdpkt_rq_vld) & (all_pcx_rq_pick_no_iqual[3] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    fwdpkt_pcx_rq_sel <= (_fwdpkt_pcx_rq_sel_37 & (~mcycle_squash_d1))
    ld_pcx_rq_all <= (((ld3_pcx_rq_vld | ld2_pcx_rq_vld) | ld1_pcx_rq_vld) | ld0_pcx_rq_vld)
    st_pcx_rq_all <= (((st3_pcx_rq_vld | st2_pcx_rq_vld) | st1_pcx_rq_vld) | st0_pcx_rq_vld)
    misc_pcx_rq_all <= (((strm_pcx_rq_vld | fpop_pcx_rq_vld) | intrpt_pcx_rq_vld) | fwdpkt_rq_vld)
    _all_pcx_rq_dest_sel3_38 = cat(
      (all_pcx_rq_pick_no_iqual[2..1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1).replicate(2))),
      all_pcx_rq_pick_0_0
    )
    all_pcx_rq_dest_sel3 <= (~reduce_or(_all_pcx_rq_dest_sel3_38))
    imiss_pcx_rq_sel <= (imiss_pcx_rq_vld & (~mcycle_squash_d1))
    lsu_ld0_pcx_rq_sel_d1 <= (ld0_pcx_rq_sel_d1 & (~lsu_ld0_spec_vld_kill_w2))
    lsu_ld1_pcx_rq_sel_d1 <= (ld1_pcx_rq_sel_d1 & (~lsu_ld1_spec_vld_kill_w2))
    lsu_ld2_pcx_rq_sel_d1 <= (ld2_pcx_rq_sel_d1 & (~lsu_ld2_spec_vld_kill_w2))
    lsu_ld3_pcx_rq_sel_d1 <= (ld3_pcx_rq_sel_d1 & (~lsu_ld3_spec_vld_kill_w2))
    ld_pcxpkt_vld <= (((lsu_ld0_pcx_rq_sel_d1 | lsu_ld1_pcx_rq_sel_d1) | lsu_ld2_pcx_rq_sel_d1) | lsu_ld3_pcx_rq_sel_d1)
    st0_pcx_rq_sel <= pcx_rq_for_stb_0_0
    st1_pcx_rq_sel <= pcx_rq_for_stb_1_1
    st2_pcx_rq_sel <= pcx_rq_for_stb_2_2
    st3_pcx_rq_sel <= pcx_rq_for_stb_3_3
    pcx_req_squash <= reduce_or(((spc_pcx_req_pq_buf2 & (~pre_qwr)) & (~pcx_spc_grant_px)))
    mcycle_squash_d1 <= spc_pcx_atom_pq_buf2
    lsu_pcx_req_squash <= (pcx_req_squash & (~st_atom_rq_d1))
    lsu_pcx_req_squash0 <= lsu_pcx_req_squash
    lsu_pcx_req_squash1 <= lsu_pcx_req_squash
    lsu_pcx_req_squash2 <= lsu_pcx_req_squash
    lsu_pcx_req_squash3 <= lsu_pcx_req_squash
    lsu_pcx_req_squash_d1 <= pcx_req_squash_d1
    lsu_imiss_pcx_rq_sel_d1 <= imiss_pcx_rq_sel_d1
    all_pcx_rq_pick_b2 <= mux(sehold, st_pcx_rq_sel_d1, (all_pcx_rq_pick_no_iqual[2] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    _pcx_rq_sel_39 = (((((ld0_pcx_rq_sel | ld1_pcx_rq_sel) | ld2_pcx_rq_sel) | ld3_pcx_rq_sel) | st0_pcx_rq_sel) | st1_pcx_rq_sel)
    _pcx_rq_sel_40 = (((((_pcx_rq_sel_39 | st2_pcx_rq_sel) | st3_pcx_rq_sel) | imiss_pcx_rq_sel) | strm_pcx_rq_sel) | fpop_pcx_rq_sel)
    pcx_rq_sel <= ((_pcx_rq_sel_40 | intrpt_pcx_rq_sel) | fwdpkt_pcx_rq_sel)
    spc_pcx_req_g <= (current_pkt_dest & pcx_rq_sel.replicate(5))
    spc_pcx_req_update_g <= mux((st_atom_rq_d1 | fpop_atom_rq_pq), spc_pcx_req_pq_buf2, (current_pkt_dest & pcx_rq_sel.replicate(5)))
    _st0_qmon_2entry_avail_41 = cat(
      l2bank3_qmon_sel_qentry0, l2bank2_qmon_sel_qentry0, l2bank1_qmon_sel_qentry0,
      l2bank0_qmon_sel_qentry0
    )
    _st0_qmon_2entry_avail_42 = (cat(st0_l2bnk_dest_3_3, st0_l2bnk_dest_2_2, st0_l2bnk_dest_1_1, st0_l2bnk_dest_0_0) & _st0_qmon_2entry_avail_41)
    st0_qmon_2entry_avail <= reduce_or(_st0_qmon_2entry_avail_42)
    _st1_qmon_2entry_avail_43 = (cat(st1_l2bnk_dest_3_3, st1_l2bnk_dest_2_2, st1_l2bnk_dest_1_1, st1_l2bnk_dest_0_0) & _st0_qmon_2entry_avail_41)
    st1_qmon_2entry_avail <= reduce_or(_st1_qmon_2entry_avail_43)
    _st2_qmon_2entry_avail_44 = (cat(st2_l2bnk_dest_3_3, st2_l2bnk_dest_2_2, st2_l2bnk_dest_1_1, st2_l2bnk_dest_0_0) & _st0_qmon_2entry_avail_41)
    st2_qmon_2entry_avail <= reduce_or(_st2_qmon_2entry_avail_44)
    _st3_qmon_2entry_avail_45 = (cat(st3_l2bnk_dest_3_3, st3_l2bnk_dest_2_2, st3_l2bnk_dest_1_1, st3_l2bnk_dest_0_0) & _st0_qmon_2entry_avail_41)
    st3_qmon_2entry_avail <= reduce_or(_st3_qmon_2entry_avail_45)
    fpop_qmon_2entry_avail <= (fpop_l2bnk_dest[4] & fpiobridge_qmon_sel_qentry0)
    st0_atomic_pend <= (((pcx_rq_for_stb_tmp_0_0 & st0_atomic_vld) & (~st0_qmon_2entry_avail)) | (st0_atomic_pend_d1 & (~st0_qmon_2entry_avail)))
    st1_atomic_pend <= (((pcx_rq_for_stb_tmp_1_1 & st1_atomic_vld) & (~st1_qmon_2entry_avail)) | (st1_atomic_pend_d1 & (~st1_qmon_2entry_avail)))
    st2_atomic_pend <= (((pcx_rq_for_stb_tmp_2_2 & st2_atomic_vld) & (~st2_qmon_2entry_avail)) | (st2_atomic_pend_d1 & (~st2_qmon_2entry_avail)))
    st3_atomic_pend <= (((pcx_rq_for_stb_tmp_3_3 & st3_atomic_vld) & (~st3_qmon_2entry_avail)) | (st3_atomic_pend_d1 & (~st3_qmon_2entry_avail)))
    _mcycle_mask_qwr_46 = (st0_atomic_pend.replicate(4) & cat(st0_l2bnk_dest_3_3, st0_l2bnk_dest_2_2, st0_l2bnk_dest_1_1, st0_l2bnk_dest_0_0))
    _mcycle_mask_qwr_47 = (st1_atomic_pend.replicate(4) & cat(st1_l2bnk_dest_3_3, st1_l2bnk_dest_2_2, st1_l2bnk_dest_1_1, st1_l2bnk_dest_0_0))
    _mcycle_mask_qwr_48 = (st2_atomic_pend.replicate(4) & cat(st2_l2bnk_dest_3_3, st2_l2bnk_dest_2_2, st2_l2bnk_dest_1_1, st2_l2bnk_dest_0_0))
    _mcycle_mask_qwr_49 = (st3_atomic_pend.replicate(4) & cat(st3_l2bnk_dest_3_3, st3_l2bnk_dest_2_2, st3_l2bnk_dest_1_1, st3_l2bnk_dest_0_0))
    mcycle_mask_qwr <= (((_mcycle_mask_qwr_46 | _mcycle_mask_qwr_47) | _mcycle_mask_qwr_48) | _mcycle_mask_qwr_49)
    fpop_atomic_pend <= ((fpop_pcx_rq_sel_tmp & (~fpop_qmon_2entry_avail)) | (fpop_atomic_pend_d1 & (~fpop_qmon_2entry_avail)))
    fpop_q_wr <= mux(fpop_atomic_pend_d1, pre_qwr, queue_write)
    queue_write <= (pre_qwr & (~mcycle_mask_qwr_d1))
    lsu_pcx_ld_dtag_perror_w2 <= mux(ld_pcx_rq_sel_0_0, dtag_perror0, mux(ld_pcx_rq_sel_1_1, dtag_perror1, mux(ld_pcx_rq_sel_2_2, dtag_perror2, dtag_perror3)))
    ld_thrd_pick_rst <= (~reduce_or((ld_events_raw & (~ld_thrd_pick_din))))
    ld_thrd_pick_status_din <= (ld_thrd_pick_din & (~all_thrd_pick_rst.replicate(4)))
    st_thrd_pick_rst <= (~reduce_or((st_events_raw & (~st_thrd_pick_din))))
    st_thrd_pick_status_din <= (st_thrd_pick_din & (~all_thrd_pick_rst.replicate(4)))
    misc_thrd_pick_rst <= (~reduce_or((misc_events_raw & (~misc_thrd_pick_din))))
    misc_thrd_pick_status_din <= (misc_thrd_pick_din & (~all_thrd_pick_rst.replicate(4)))
    all_thrd_pick_rst <= ((ld_thrd_pick_rst & st_thrd_pick_rst) & misc_thrd_pick_rst)
    ld_thrd_force_d1 <= (~ld_thrd_pick_status)
    st_thrd_force_d1 <= (~st_thrd_pick_status)
    misc_thrd_force_d1 <= (~misc_thrd_pick_status)
    rstff_si <= lit(0, width: 1)
    ld_way_mx2_w2 <= ff_ld_way_mx2_w2_q
    ff_ld_way_mx2_w2_se <= lit(0, width: 1)
    ff_ld_way_mx2_w2_si <= lit(0, width: 2)
    ff_lmq0_pcx_pkt_way_en <= lmq_enable_w2[0]
    lmq0_pcx_pkt_way_tmp <= ff_lmq0_pcx_pkt_way_q
    ff_lmq0_pcx_pkt_way_se <= lit(0, width: 1)
    ff_lmq0_pcx_pkt_way_si <= lit(0, width: 2)
    ff_lmq1_pcx_pkt_way_en <= lmq_enable_w2[1]
    lmq1_pcx_pkt_way_tmp <= ff_lmq1_pcx_pkt_way_q
    ff_lmq1_pcx_pkt_way_se <= lit(0, width: 1)
    ff_lmq1_pcx_pkt_way_si <= lit(0, width: 2)
    ff_lmq2_pcx_pkt_way_en <= lmq_enable_w2[2]
    lmq2_pcx_pkt_way_tmp <= ff_lmq2_pcx_pkt_way_q
    ff_lmq2_pcx_pkt_way_se <= lit(0, width: 1)
    ff_lmq2_pcx_pkt_way_si <= lit(0, width: 2)
    ff_lmq3_pcx_pkt_way_en <= lmq_enable_w2[3]
    lmq3_pcx_pkt_way_tmp <= ff_lmq3_pcx_pkt_way_q
    ff_lmq3_pcx_pkt_way_se <= lit(0, width: 1)
    ff_lmq3_pcx_pkt_way_si <= lit(0, width: 2)
    ff_lmq0_qw_en <= lmq_enable_0_0
    ff_lmq0_qw_se <= lit(0, width: 1)
    ff_lmq0_qw_si <= lit(0, width: 1)
    ff_lmq1_qw_en <= lmq_enable_1_1
    ff_lmq1_qw_se <= lit(0, width: 1)
    ff_lmq1_qw_si <= lit(0, width: 1)
    ff_lmq2_qw_en <= lmq_enable_2_2
    ff_lmq2_qw_se <= lit(0, width: 1)
    ff_lmq2_qw_si <= lit(0, width: 1)
    ff_lmq3_qw_en <= lmq_enable_3_3
    ff_lmq3_qw_se <= lit(0, width: 1)
    ff_lmq3_qw_si <= lit(0, width: 1)
    lsu_dfq_byp_tid_d1_sel_tmp <= dfq_byp_tid_sel_ff_q
    dfq_byp_tid_sel_ff_se <= lit(0, width: 1)
    dfq_byp_tid_sel_ff_si <= lit(0, width: 4)
    thrid_m <= stgm_thrid_q
    stgm_thrid_se <= lit(0, width: 1)
    stgm_thrid_si <= lit(0, width: 2)
    thrid_g <= stgg_thrid_q
    stgg_thrid_se <= lit(0, width: 1)
    stgg_thrid_si <= lit(0, width: 2)
    stgw_ivld_se <= lit(0, width: 1)
    stgw_ivld_si <= lit(0, width: 1)
    ff_ld_sec_hit_thrd0to3_d1_din <= cat(ld_sec_hit_thrd0, ld_sec_hit_thrd1, ld_sec_hit_thrd2, ld_sec_hit_thrd3)
    ld_sec_hit_thrd3_w2 <= ff_ld_sec_hit_thrd0to3_d1_q[0]
    ld_sec_hit_thrd2_w2 <= ff_ld_sec_hit_thrd0to3_d1_q[1]
    ld_sec_hit_thrd1_w2 <= ff_ld_sec_hit_thrd0to3_d1_q[2]
    ld_sec_hit_thrd0_w2 <= ff_ld_sec_hit_thrd0to3_d1_q[3]
    ff_ld_sec_hit_thrd0to3_d1_se <= lit(0, width: 1)
    ff_ld_sec_hit_thrd0to3_d1_si <= lit(0, width: 4)
    lsu_lmq_byp_misc_sel_tmp <= stgg_lbsel_q
    stgg_lbsel_se <= lit(0, width: 1)
    stgg_lbsel_si <= lit(0, width: 4)
    stgm_ad_m_din <= cat(
      ld0_inst_vld_e, ld1_inst_vld_e, ld2_inst_vld_e, ld3_inst_vld_e, ifu_lsu_ldst_fp_e,
      ifu_lsu_ldst_dbl_e
    )
    ldst_dbl_m <= stgm_ad_m_q[0]
    ldst_fp_m <= stgm_ad_m_q[1]
    ld3_inst_vld_m <= stgm_ad_m_q[2]
    ld2_inst_vld_m <= stgm_ad_m_q[3]
    ld1_inst_vld_m <= stgm_ad_m_q[4]
    ld0_inst_vld_m <= stgm_ad_m_q[5]
    stgm_ad_m_se <= lit(0, width: 1)
    stgm_ad_m_si <= lit(0, width: 6)
    stgm_ad_g_din <= cat(
      ldst_va_m, ld0_inst_vld_m, ld1_inst_vld_m, ld2_inst_vld_m, ld3_inst_vld_m, ldst_fp_m,
      ldst_dbl_m
    )
    ldst_dbl_g <= stgm_ad_g_q[0]
    ldst_fp_g <= stgm_ad_g_q[1]
    ld3_inst_vld_unflushed <= stgm_ad_g_q[2]
    ld2_inst_vld_unflushed <= stgm_ad_g_q[3]
    ld1_inst_vld_unflushed <= stgm_ad_g_q[4]
    ld0_inst_vld_unflushed <= stgm_ad_g_q[5]
    ldst_va_g <= stgm_ad_g_q[7..6]
    stgm_ad_g_se <= lit(0, width: 1)
    stgm_ad_g_si <= lit(0, width: 8)
    ivld_stgw2_din <= cat(ld0_inst_vld_g, ld1_inst_vld_g, ld2_inst_vld_g, ld3_inst_vld_g)
    ld3_inst_vld_w2 <= ivld_stgw2_q[0]
    ld2_inst_vld_w2 <= ivld_stgw2_q[1]
    ld1_inst_vld_w2 <= ivld_stgw2_q[2]
    ld0_inst_vld_w2 <= ivld_stgw2_q[3]
    ivld_stgw2_se <= lit(0, width: 1)
    ivld_stgw2_si <= lit(0, width: 4)
    th_stgm_din <= cat(thread0_e, thread1_e, thread2_e, thread3_e)
    thread3_m <= th_stgm_q[0]
    thread2_m <= th_stgm_q[1]
    thread1_m <= th_stgm_q[2]
    thread0_m <= th_stgm_q[3]
    th_stgm_se <= lit(0, width: 1)
    th_stgm_si <= lit(0, width: 4)
    th_stgg_din <= cat(thread0_m, thread1_m, thread2_m, thread3_m)
    thread3_g <= th_stgg_q[0]
    thread2_g <= th_stgg_q[1]
    thread1_g <= th_stgg_q[2]
    thread0_g <= th_stgg_q[3]
    th_stgg_se <= lit(0, width: 1)
    th_stgg_si <= lit(0, width: 4)
    th_stgw2_din <= cat(thread0_g, thread1_g, thread2_g, thread3_g)
    thread3_w2 <= th_stgw2_q[0]
    thread2_w2 <= th_stgw2_q[1]
    thread1_w2 <= th_stgw2_q[2]
    thread0_w2 <= th_stgw2_q[3]
    th_stgw2_se <= lit(0, width: 1)
    th_stgw2_si <= lit(0, width: 4)
    ifu_destid_d <= ff_ifu_destid_d_q
    ff_ifu_destid_d_se <= lit(0, width: 1)
    ff_ifu_destid_d_si <= lit(0, width: 3)
    fpst_stg_se <= lit(0, width: 1)
    fpst_stg_si <= lit(0, width: 1)
    fpop_vld_se <= lit(0, width: 1)
    fpop_vld_si <= lit(0, width: 1)
    fpatm_stg_se <= lit(0, width: 1)
    fpatm_stg_si <= lit(0, width: 1)
    rqsel_d2_se <= lit(0, width: 1)
    rqsel_d2_si <= lit(0, width: 1)
    spuack_d1_se <= lit(0, width: 1)
    spuack_d1_si <= lit(0, width: 1)
    strm_l2bnk_addr <= ff_spu_lsu_ldst_pckt_d1_q
    ff_spu_lsu_ldst_pckt_d1_se <= lit(0, width: 1)
    ff_spu_lsu_ldst_pckt_d1_si <= lit(0, width: 2)
    spu_pkt_vld_d1_se <= lit(0, width: 1)
    spu_pkt_vld_d1_si <= lit(0, width: 1)
    stgd1_s0rq_din <= cat(stb0_atm_rq_type, stb0_l2b_addr)
    stb0_rqaddr <= stgd1_s0rq_q[2..0]
    stb0_rqtype <= stgd1_s0rq_q[4..3]
    stgd1_s0rq_se <= lit(0, width: 1)
    stgd1_s0rq_si <= lit(0, width: 5)
    stgd1_s1rq_din <= cat(stb1_atm_rq_type, stb1_l2b_addr)
    stb1_rqaddr <= stgd1_s1rq_q[2..0]
    stb1_rqtype <= stgd1_s1rq_q[4..3]
    stgd1_s1rq_se <= lit(0, width: 1)
    stgd1_s1rq_si <= lit(0, width: 5)
    stgd1_s2rq_din <= cat(stb2_atm_rq_type, stb2_l2b_addr)
    stb2_rqaddr <= stgd1_s2rq_q[2..0]
    stb2_rqtype <= stgd1_s2rq_q[4..3]
    stgd1_s2rq_se <= lit(0, width: 1)
    stgd1_s2rq_si <= lit(0, width: 5)
    stgd1_s3rq_din <= cat(stb3_atm_rq_type, stb3_l2b_addr)
    stb3_rqaddr <= stgd1_s3rq_q[2..0]
    stb3_rqtype <= stgd1_s3rq_q[4..3]
    stgd1_s3rq_se <= lit(0, width: 1)
    stgd1_s3rq_si <= lit(0, width: 5)
    stb0_rd_for_pcx_tmp <= stgd1_rdpcx_q[0]
    stb1_rd_for_pcx_tmp <= stgd1_rdpcx_q[1]
    stb2_rd_for_pcx_tmp <= stgd1_rdpcx_q[2]
    stb3_rd_for_pcx_tmp <= stgd1_rdpcx_q[3]
    stgd1_rdpcx_se <= lit(0, width: 1)
    stgd1_rdpcx_si <= lit(0, width: 4)
    stgg_blkasi_se <= lit(0, width: 1)
    stgg_blkasi_si <= lit(0, width: 1)
    stgm_bldhlpr_se <= lit(0, width: 1)
    stgm_bldhlpr_si <= lit(0, width: 1)
    stgg_bldhlpr_se <= lit(0, width: 1)
    stgg_bldhlpr_si <= lit(0, width: 1)
    stg_aspacem_se <= lit(0, width: 1)
    stg_aspacem_si <= lit(0, width: 1)
    stg_aspaceg_se <= lit(0, width: 1)
    stg_aspaceg_si <= lit(0, width: 1)
    stg_aspacew2_se <= lit(0, width: 1)
    stg_aspacew2_si <= lit(0, width: 1)
    bldstg_se <= lit(0, width: 1)
    bldstg_si <= lit(0, width: 1)
    bld_thrd_dout <= bld_thrd_q
    bld_thrd_se <= lit(0, width: 1)
    bld_thrd_si <= lit(0, width: 2)
    bld_pcx_cnt_din <= cat(bcnt_din, bld_din)
    bld_dout_tmp <= bld_pcx_cnt_q[0]
    bld_cnt <= bld_pcx_cnt_q[2..1]
    bld_pcx_cnt_se <= lit(0, width: 1)
    bld_pcx_cnt_si <= lit(0, width: 3)
    bld_annul_d1 <= bannul_d1_q
    bannul_d1_se <= lit(0, width: 1)
    bannul_d1_si <= lit(0, width: 4)
    bld_rd_dout_m <= bld_cpx_cnt_q
    bld_cpx_cnt_se <= lit(0, width: 1)
    bld_cpx_cnt_si <= lit(0, width: 3)
    bld_rd_dout <= bld_cnt_stg_q
    bld_cnt_stg_se <= lit(0, width: 1)
    bld_cnt_stg_si <= lit(0, width: 3)
    lsu_bld_rq_addr <= blkrq_d1_q
    blkrq_d1_se <= lit(0, width: 1)
    blkrq_d1_si <= lit(0, width: 2)
    stgm_prf_se <= lit(0, width: 1)
    stgm_prf_si <= lit(0, width: 1)
    stgg_prf_se <= lit(0, width: 1)
    stgg_prf_si <= lit(0, width: 1)
    stgg_dmiss_din <= cat(ld3_l2cache_rq, ld2_l2cache_rq, ld1_l2cache_rq, ld0_l2cache_rq)
    lsu_tlu_dcache_miss_w2 <= stgg_dmiss_q
    stgg_dmiss_se <= lit(0, width: 1)
    stgg_dmiss_si <= lit(0, width: 4)
    ldq_stgg_se <= lit(0, width: 1)
    ldq_stgg_si <= lit(0, width: 1)
    stgw2_rawcond_din <= cat(full_raw_g, partial_raw_g, stb_cam_mhit, ldq_hit_g, io_ld, stb_not_empty)
    stb_not_empty_w2 <= stgw2_rawcond_q[0]
    io_ld_w2 <= stgw2_rawcond_q[1]
    ldq_hit_w2 <= stgw2_rawcond_q[2]
    stb_cam_mhit_w2 <= stgw2_rawcond_q[3]
    partial_raw_w2 <= stgw2_rawcond_q[4]
    full_raw_w2 <= stgw2_rawcond_q[5]
    stgw2_rawcond_se <= lit(0, width: 1)
    stgw2_rawcond_si <= lit(0, width: 6)
    stgw2_l2crqmx_din <= cat(pref_rq_vld0_g, pref_rq_vld1_g, pref_rq_vld2_g, pref_rq_vld3_g, non_l2bnk, ldst_va_g)
    ldst_va_w2 <= stgw2_l2crqmx_q[1..0]
    non_l2bnk_w2 <= stgw2_l2crqmx_q[2]
    pref_rq_vld3_w2 <= stgw2_l2crqmx_q[3]
    pref_rq_vld2_w2 <= stgw2_l2crqmx_q[4]
    pref_rq_vld1_w2 <= stgw2_l2crqmx_q[5]
    pref_rq_vld0_w2 <= stgw2_l2crqmx_q[6]
    stgw2_l2crqmx_se <= lit(0, width: 1)
    stgw2_l2crqmx_si <= lit(0, width: 7)
    stgw2_atm_din <= cat(atomic_g, dbl_force_l2access_g)
    dbl_force_l2access_w2 <= stgw2_atm_q[0]
    atomic_w2 <= stgw2_atm_q[1]
    stgw2_atm_se <= lit(0, width: 1)
    stgw2_atm_si <= lit(0, width: 2)
    stgw2_perrkill_se <= lit(0, width: 1)
    stgw2_perrkill_si <= lit(0, width: 1)
    stgg_intasi_se <= lit(0, width: 1)
    stgg_intasi_si <= lit(0, width: 1)
    stgw2_intasi_se <= lit(0, width: 1)
    stgw2_intasi_si <= lit(0, width: 1)
    ld0_vld_din <= cat(ld0_l2cache_rq, pref_rq_vld0_mx)
    pref_rq_vld0 <= ld0_vld_q[0]
    ld0_pkt_vld_unmasked <= ld0_vld_q[1]
    ld0_vld_se <= lit(0, width: 1)
    ld0_vld_si <= lit(0, width: 2)
    ff_atomic_or_ldxa_internal_rq_g_se <= lit(0, width: 1)
    ff_atomic_or_ldxa_internal_rq_g_si <= lit(0, width: 1)
    ff_ld0_spec_pick_vld_w2_se <= lit(0, width: 1)
    ff_ld0_spec_pick_vld_w2_si <= lit(0, width: 1)
    stgm_lduwyd1_din <= cat(ld0_fill_reset, ld1_fill_reset, ld2_fill_reset, ld3_fill_reset)
    ld3_fill_reset_d1 <= stgm_lduwyd1_q[0]
    ld2_fill_reset_d1 <= stgm_lduwyd1_q[1]
    ld1_fill_reset_d1 <= stgm_lduwyd1_q[2]
    ld0_fill_reset_d1 <= stgm_lduwyd1_q[3]
    stgm_lduwyd1_se <= lit(0, width: 1)
    stgm_lduwyd1_si <= lit(0, width: 4)
    stgm_lduwyd2_din <= cat(ld0_fill_reset_d1, ld1_fill_reset_d1, ld2_fill_reset_d1, ld3_fill_reset_d1)
    ld3_fill_reset_d2_tmp <= stgm_lduwyd2_q[0]
    ld2_fill_reset_d2_tmp <= stgm_lduwyd2_q[1]
    ld1_fill_reset_d2_tmp <= stgm_lduwyd2_q[2]
    ld0_fill_reset_d2_tmp <= stgm_lduwyd2_q[3]
    stgm_lduwyd2_se <= lit(0, width: 1)
    stgm_lduwyd2_si <= lit(0, width: 4)
    ff_ld0_l2cache_rq_w2_se <= lit(0, width: 1)
    ff_ld0_l2cache_rq_w2_si <= lit(0, width: 1)
    ld0out_state_se <= lit(0, width: 1)
    ld0out_state_si <= lit(0, width: 1)
    ld0_unfilled_wy <= ld0out_state_way_q
    ld0out_state_way_se <= lit(0, width: 1)
    ld0out_state_way_si <= lit(0, width: 2)
    ld0_l2bnka_din <= cat(non_l2bnk_mx0, ldst_va_mx0)
    ld0_l2bnk_addr <= ld0_l2bnka_q
    ld0_l2bnka_se <= lit(0, width: 1)
    ld0_l2bnka_si <= lit(0, width: 3)
    ff_non_l2bnk_mx0_d1_se <= lit(0, width: 1)
    ff_non_l2bnk_mx0_d1_si <= lit(0, width: 1)
    ld1_vld_din <= cat(ld1_l2cache_rq, pref_rq_vld1_mx)
    pref_rq_vld1 <= ld1_vld_q[0]
    ld1_pkt_vld_unmasked <= ld1_vld_q[1]
    ld1_vld_se <= lit(0, width: 1)
    ld1_vld_si <= lit(0, width: 2)
    ff_ld1_spec_pick_vld_w2_se <= lit(0, width: 1)
    ff_ld1_spec_pick_vld_w2_si <= lit(0, width: 1)
    ff_ld1_l2cache_rq_w2_se <= lit(0, width: 1)
    ff_ld1_l2cache_rq_w2_si <= lit(0, width: 1)
    ld1out_state_se <= lit(0, width: 1)
    ld1out_state_si <= lit(0, width: 1)
    ld1_unfilled_wy <= ld1out_state_way_q
    ld1out_state_way_se <= lit(0, width: 1)
    ld1out_state_way_si <= lit(0, width: 2)
    ld1_l2bnka_din <= cat(non_l2bnk_mx1, ldst_va_mx1)
    ld1_l2bnk_addr <= ld1_l2bnka_q
    ld1_l2bnka_se <= lit(0, width: 1)
    ld1_l2bnka_si <= lit(0, width: 3)
    ff_non_l2bnk_mx1_d1_se <= lit(0, width: 1)
    ff_non_l2bnk_mx1_d1_si <= lit(0, width: 1)
    ld2_vld_din <= cat(ld2_l2cache_rq, pref_rq_vld2_mx)
    pref_rq_vld2 <= ld2_vld_q[0]
    ld2_pkt_vld_unmasked <= ld2_vld_q[1]
    ld2_vld_se <= lit(0, width: 1)
    ld2_vld_si <= lit(0, width: 2)
    ff_ld2_spec_pick_vld_w2_se <= lit(0, width: 1)
    ff_ld2_spec_pick_vld_w2_si <= lit(0, width: 1)
    ff_ld2_l2cache_rq_w2_se <= lit(0, width: 1)
    ff_ld2_l2cache_rq_w2_si <= lit(0, width: 1)
    ld2out_state_se <= lit(0, width: 1)
    ld2out_state_si <= lit(0, width: 1)
    ld2_unfilled_wy <= ld2out_state_way_q
    ld2out_state_way_se <= lit(0, width: 1)
    ld2out_state_way_si <= lit(0, width: 2)
    ld2_l2bnka_din <= cat(non_l2bnk_mx2, ldst_va_mx2)
    ld2_l2bnk_addr <= ld2_l2bnka_q
    ld2_l2bnka_se <= lit(0, width: 1)
    ld2_l2bnka_si <= lit(0, width: 3)
    ff_non_l2bnk_mx2_d1_se <= lit(0, width: 1)
    ff_non_l2bnk_mx2_d1_si <= lit(0, width: 1)
    ld3_vld_din <= cat(ld3_l2cache_rq, pref_rq_vld3_mx)
    pref_rq_vld3 <= ld3_vld_q[0]
    ld3_pkt_vld_unmasked <= ld3_vld_q[1]
    ld3_vld_se <= lit(0, width: 1)
    ld3_vld_si <= lit(0, width: 2)
    ff_ld3_spec_pick_vld_w2_se <= lit(0, width: 1)
    ff_ld3_spec_pick_vld_w2_si <= lit(0, width: 1)
    ff_ld3_l2cache_rq_w2_se <= lit(0, width: 1)
    ff_ld3_l2cache_rq_w2_si <= lit(0, width: 1)
    ld3out_state_se <= lit(0, width: 1)
    ld3out_state_si <= lit(0, width: 1)
    ld3_unfilled_wy <= ld3out_state_way_q
    ld3out_state_way_se <= lit(0, width: 1)
    ld3out_state_way_si <= lit(0, width: 2)
    ld3_l2bnka_din <= cat(non_l2bnk_mx3, ldst_va_mx3)
    ld3_l2bnk_addr <= ld3_l2bnka_q
    ld3_l2bnka_se <= lit(0, width: 1)
    ld3_l2bnka_si <= lit(0, width: 3)
    ff_non_l2bnk_mx3_d1_se <= lit(0, width: 1)
    ff_non_l2bnk_mx3_d1_si <= lit(0, width: 1)
    stgm_cas_se <= lit(0, width: 1)
    stgm_cas_si <= lit(0, width: 1)
    stgg_cas_se <= lit(0, width: 1)
    stgg_cas_si <= lit(0, width: 1)
    pcx_rq_for_stb_d1 <= ff_pcx_rq_for_stb_d1_q
    ff_pcx_rq_for_stb_d1_se <= lit(0, width: 1)
    ff_pcx_rq_for_stb_d1_si <= lit(0, width: 4)
    st0_pcx_rq_sel_d1 <= srqsel_d1_q[0]
    st1_pcx_rq_sel_d1 <= srqsel_d1_q[1]
    st2_pcx_rq_sel_d1 <= srqsel_d1_q[2]
    st3_pcx_rq_sel_d1 <= srqsel_d1_q[3]
    srqsel_d1_se <= lit(0, width: 1)
    srqsel_d1_si <= lit(0, width: 4)
    srqsel_d2_din <= cat(st3_pcx_rq_sel_d1, st2_pcx_rq_sel_d1, st1_pcx_rq_sel_d1, st0_pcx_rq_sel_d1)
    st0_pcx_rq_sel_d2 <= srqsel_d2_q[0]
    st1_pcx_rq_sel_d2 <= srqsel_d2_q[1]
    st2_pcx_rq_sel_d2 <= srqsel_d2_q[2]
    st3_pcx_rq_sel_d2 <= srqsel_d2_q[3]
    srqsel_d2_se <= lit(0, width: 1)
    srqsel_d2_si <= lit(0, width: 4)
    srqsel_d3_din <= cat(st3_pcx_rq_sel_d2, st2_pcx_rq_sel_d2, st1_pcx_rq_sel_d2, st0_pcx_rq_sel_d2)
    st0_pcx_rq_sel_d3 <= srqsel_d3_q[0]
    st1_pcx_rq_sel_d3 <= srqsel_d3_q[1]
    st2_pcx_rq_sel_d3 <= srqsel_d3_q[2]
    st3_pcx_rq_sel_d3 <= srqsel_d3_q[3]
    srqsel_d3_se <= lit(0, width: 1)
    srqsel_d3_si <= lit(0, width: 4)
    ldrawp0_dis_se <= lit(0, width: 1)
    ldrawp0_dis_si <= lit(0, width: 1)
    ld0_rawp_ackid <= ldrawp0_ackid_q
    ldrawp0_ackid_se <= lit(0, width: 1)
    ldrawp0_ackid_si <= lit(0, width: 3)
    ldrawp1_dis_se <= lit(0, width: 1)
    ldrawp1_dis_si <= lit(0, width: 1)
    ld1_rawp_ackid <= ldrawp1_ackid_q
    ldrawp1_ackid_se <= lit(0, width: 1)
    ldrawp1_ackid_si <= lit(0, width: 3)
    ldrawp2_dis_se <= lit(0, width: 1)
    ldrawp2_dis_si <= lit(0, width: 1)
    ld2_rawp_ackid <= ldrawp2_ackid_q
    ldrawp2_ackid_se <= lit(0, width: 1)
    ldrawp2_ackid_si <= lit(0, width: 3)
    ldrawp3_dis_se <= lit(0, width: 1)
    ldrawp3_dis_si <= lit(0, width: 1)
    ld3_rawp_ackid <= ldrawp3_ackid_q
    ldrawp3_ackid_se <= lit(0, width: 1)
    ldrawp3_ackid_si <= lit(0, width: 3)
    intpkt_stgd2_se <= lit(0, width: 1)
    intpkt_stgd2_si <= lit(0, width: 1)
    intrpt_vld_se <= lit(0, width: 1)
    intrpt_vld_si <= lit(0, width: 1)
    intclr_stgd1_se <= lit(0, width: 1)
    intclr_stgd1_si <= lit(0, width: 1)
    lsu_intrpt_cmplt <= intrpt_stg_q
    intrpt_stg_se <= lit(0, width: 1)
    intrpt_stg_si <= lit(0, width: 4)
    intrpt_l2bnka_din <= cat(lit(0, width: 1), tlu_lsu_pcxpkt_l2baddr)
    intrpt_l2bnk_addr <= intrpt_l2bnka_q
    intrpt_l2bnka_se <= lit(0, width: 1)
    intrpt_l2bnka_si <= lit(0, width: 3)
    lmq_enable_w2 <= ff_lmq_enable_w2_q
    ff_lmq_enable_w2_se <= lit(0, width: 1)
    ff_lmq_enable_w2_si <= lit(0, width: 4)
    avlds_d1_din <= cat(
      st0_atom_rq, st1_atom_rq, st2_atom_rq, st3_atom_rq, st0_cas_vld, st1_cas_vld, st2_cas_vld,
      st3_cas_vld
    )
    st3_cas_vld_d1 <= avlds_d1_q[0]
    st2_cas_vld_d1 <= avlds_d1_q[1]
    st1_cas_vld_d1 <= avlds_d1_q[2]
    st0_cas_vld_d1 <= avlds_d1_q[3]
    st3_atom_rq_d1 <= avlds_d1_q[4]
    st2_atom_rq_d1 <= avlds_d1_q[5]
    st1_atom_rq_d1 <= avlds_d1_q[6]
    st0_atom_rq_d1 <= avlds_d1_q[7]
    avlds_d1_se <= lit(0, width: 1)
    avlds_d1_si <= lit(0, width: 8)
    avlds_d2_din <= cat(
      st0_atom_rq_d1, st1_atom_rq_d1, st2_atom_rq_d1, st3_atom_rq_d1, st0_cas_vld_d1, st1_cas_vld_d1,
      st2_cas_vld_d1, st3_cas_vld_d1
    )
    st3_cas_vld_d2 <= avlds_d2_q[0]
    st2_cas_vld_d2 <= avlds_d2_q[1]
    st1_cas_vld_d2 <= avlds_d2_q[2]
    st0_cas_vld_d2 <= avlds_d2_q[3]
    st3_atom_rq_d2 <= avlds_d2_q[4]
    st2_atom_rq_d2 <= avlds_d2_q[5]
    st1_atom_rq_d2 <= avlds_d2_q[6]
    st0_atom_rq_d2 <= avlds_d2_q[7]
    avlds_d2_se <= lit(0, width: 1)
    avlds_d2_si <= lit(0, width: 8)
    ff_st_atom_pq_se <= lit(0, width: 1)
    ff_st_atom_pq_si <= lit(0, width: 1)
    ff_spc_pcx_atom_pq_se <= lit(0, width: 1)
    ff_spc_pcx_atom_pq_si <= lit(0, width: 1)
    fvld_stgd1_din <= cat(lsu_fwdpkt_vld, lsu_fwdpkt_dest)
    fwdpkt_dest_d1 <= fvld_stgd1_q[4..0]
    lsu_fwdpkt_vld_d1 <= fvld_stgd1_q[5]
    fvld_stgd1_se <= lit(0, width: 1)
    fvld_stgd1_si <= lit(0, width: 6)
    ld0_pcx_rq_pick <= ld4_rrobin_pick_one_hot[0]
    ld1_pcx_rq_pick <= ld4_rrobin_pick_one_hot[1]
    ld2_pcx_rq_pick <= ld4_rrobin_pick_one_hot[2]
    ld3_pcx_rq_pick <= ld4_rrobin_pick_one_hot[3]
    ld4_rrobin_si <= lit(0, width: 1)
    ld4_rrobin_events <= cat(ld3_pcx_rq_vld, ld2_pcx_rq_vld, ld1_pcx_rq_vld, ld0_pcx_rq_vld)
    ld4_rrobin_events_picked <= cat(ld3_pcx_rq_sel, ld2_pcx_rq_sel, ld1_pcx_rq_sel, ld0_pcx_rq_sel)
    st0_pcx_rq_pick <= st4_rrobin_pick_one_hot[0]
    st1_pcx_rq_pick <= st4_rrobin_pick_one_hot[1]
    st2_pcx_rq_pick <= st4_rrobin_pick_one_hot[2]
    st3_pcx_rq_pick <= st4_rrobin_pick_one_hot[3]
    st4_rrobin_si <= lit(0, width: 1)
    st4_rrobin_events <= cat(st3_pcx_rq_vld, st2_pcx_rq_vld, st1_pcx_rq_vld, st0_pcx_rq_vld)
    stb_cam_hit_stg_w2_se <= lit(0, width: 1)
    stb_cam_hit_stg_w2_si <= lit(0, width: 1)
    fwdpkt_pcx_rq_pick <= misc4_rrobin_pick_one_hot[0]
    intrpt_pcx_rq_pick <= misc4_rrobin_pick_one_hot[1]
    fpop_pcx_rq_pick <= misc4_rrobin_pick_one_hot[2]
    strm_pcx_rq_pick <= misc4_rrobin_pick_one_hot[3]
    misc4_rrobin_si <= lit(0, width: 1)
    misc4_rrobin_events <= cat(strm_pcx_rq_vld, fpop_pcx_rq_vld, intrpt_pcx_rq_vld, fwdpkt_rq_vld)
    misc4_rrobin_events_picked <= cat(strm_pcx_rq_sel, fpop_pcx_rq_sel, intrpt_pcx_rq_sel, fwdpkt_pcx_rq_sel)
    all_pcx_rq_pick_no_iqual <= all4_rrobin_pick_one_hot
    all4_rrobin_si <= lit(0, width: 1)
    all4_rrobin_events <= cat(misc_pcx_rq_all, st_pcx_rq_all, ld_pcx_rq_all, lit(0, width: 1))
    lrsel_stgd1_din <= cat(ld0_pcx_rq_sel, ld1_pcx_rq_sel, ld2_pcx_rq_sel, ld3_pcx_rq_sel)
    ld3_pcx_rq_sel_d1 <= lrsel_stgd1_q[0]
    ld2_pcx_rq_sel_d1 <= lrsel_stgd1_q[1]
    ld1_pcx_rq_sel_d1 <= lrsel_stgd1_q[2]
    ld0_pcx_rq_sel_d1 <= lrsel_stgd1_q[3]
    lrsel_stgd1_se <= lit(0, width: 1)
    lrsel_stgd1_si <= lit(0, width: 4)
    lrsel_stgd2_din <= cat(lsu_ld0_pcx_rq_sel_d1, lsu_ld1_pcx_rq_sel_d1, lsu_ld2_pcx_rq_sel_d1, lsu_ld3_pcx_rq_sel_d1)
    ld3_pcx_rq_sel_d2 <= lrsel_stgd2_q[0]
    ld2_pcx_rq_sel_d2 <= lrsel_stgd2_q[1]
    ld1_pcx_rq_sel_d2 <= lrsel_stgd2_q[2]
    ld0_pcx_rq_sel_d2 <= lrsel_stgd2_q[3]
    lrsel_stgd2_se <= lit(0, width: 1)
    lrsel_stgd2_si <= lit(0, width: 4)
    icindx_stgd1_se <= lit(0, width: 1)
    icindx_stgd1_si <= lit(0, width: 1)
    dtag_perr_pkt2_vld_d1 <= ff_dtag_perr_pkt2_vld_d1_q
    ff_dtag_perr_pkt2_vld_d1_se <= lit(0, width: 1)
    ff_dtag_perr_pkt2_vld_d1_si <= lit(0, width: 4)
    sqsh_stgd1_se <= lit(0, width: 1)
    sqsh_stgd1_si <= lit(0, width: 1)
    sqsh_stgd2_se <= lit(0, width: 1)
    sqsh_stgd2_si <= lit(0, width: 1)
    rsel_stgd1_din <= cat(imiss_pcx_rq_sel, strm_pcx_rq_sel, intrpt_pcx_rq_sel, fpop_pcx_rq_sel, fwdpkt_pcx_rq_sel)
    fwdpkt_pcx_rq_sel_d1 <= rsel_stgd1_q[0]
    fpop_pcx_rq_sel_d1 <= rsel_stgd1_q[1]
    intrpt_pcx_rq_sel_d1 <= rsel_stgd1_q[2]
    strm_pcx_rq_sel_d1 <= rsel_stgd1_q[3]
    imiss_pcx_rq_sel_d1 <= rsel_stgd1_q[4]
    rsel_stgd1_se <= lit(0, width: 1)
    rsel_stgd1_si <= lit(0, width: 5)
    imrqs_stgd2_se <= lit(0, width: 1)
    imrqs_stgd2_si <= lit(0, width: 1)
    fwdrqs_stgd2_se <= lit(0, width: 1)
    fwdrqs_stgd2_si <= lit(0, width: 1)
    fwdrqs_stgd3_se <= lit(0, width: 1)
    fwdrqs_stgd3_si <= lit(0, width: 1)
    fpop_stgd2_se <= lit(0, width: 1)
    fpop_stgd2_si <= lit(0, width: 1)
    pick_stgd1_din <= cat(
      all_pcx_rq_pick_b2, (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1)))
    )
    ld_pcx_rq_sel_d1 <= pick_stgd1_q[0]
    st_pcx_rq_sel_d1 <= pick_stgd1_q[1]
    pick_stgd1_se <= lit(0, width: 1)
    pick_stgd1_si <= lit(0, width: 2)
    ld_pkt_dest <= ldsel_dest_dout
    st_pkt_dest <= stsel_dest_dout
    misc_pkt_dest <= miscsel_dest_dout
    current_pkt_dest <= sel_final_dest_dout
    sel_final_dest_sel0 <= all_pcx_rq_pick_0_0
    sel_final_dest_sel1 <= (all_pcx_rq_pick_no_iqual[1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1)))
    sel_final_dest_sel2 <= (all_pcx_rq_pick_no_iqual[2] & (~(imiss_pcx_rq_vld | mcycle_squash_d1)))
    spc_pcx_req_pq_tmp <= rq_stgpq_q
    rq_stgpq_se <= lit(0, width: 1)
    rq_stgpq_si <= lit(0, width: 5)
    self.UZfix_spc_pcx_req_pq0_buf1_a <= spc_pcx_req_pq_tmp[0]
    self.UZfix_spc_pcx_req_pq1_buf1_a <= spc_pcx_req_pq_tmp[1]
    self.UZfix_spc_pcx_req_pq2_buf1_a <= spc_pcx_req_pq_tmp[2]
    self.UZfix_spc_pcx_req_pq3_buf1_a <= spc_pcx_req_pq_tmp[3]
    self.UZfix_spc_pcx_req_pq4_buf1_a <= spc_pcx_req_pq_tmp[4]
    self.UZsize_spc_pcx_req_pq0_buf2_a <= spc_pcx_req_pq_tmp[0]
    self.UZsize_spc_pcx_req_pq1_buf2_a <= spc_pcx_req_pq_tmp[1]
    self.UZsize_spc_pcx_req_pq2_buf2_a <= spc_pcx_req_pq_tmp[2]
    self.UZsize_spc_pcx_req_pq3_buf2_a <= spc_pcx_req_pq_tmp[3]
    self.UZsize_spc_pcx_req_pq4_buf2_a <= spc_pcx_req_pq_tmp[4]
    spc_pcx_req_update_w2 <= urq_stgpq_q
    urq_stgpq_se <= lit(0, width: 1)
    urq_stgpq_si <= lit(0, width: 5)
    ff_st0to3_atomic_pend_d1_din <= cat(st3_atomic_pend, st2_atomic_pend, st1_atomic_pend, st0_atomic_pend)
    st0_atomic_pend_d1 <= ff_st0to3_atomic_pend_d1_q[0]
    st1_atomic_pend_d1 <= ff_st0to3_atomic_pend_d1_q[1]
    st2_atomic_pend_d1 <= ff_st0to3_atomic_pend_d1_q[2]
    st3_atomic_pend_d1 <= ff_st0to3_atomic_pend_d1_q[3]
    ff_st0to3_atomic_pend_d1_se <= lit(0, width: 1)
    ff_st0to3_atomic_pend_d1_si <= lit(0, width: 4)
    ff_fpop_atomic_pend_d1_se <= lit(0, width: 1)
    ff_fpop_atomic_pend_d1_si <= lit(0, width: 1)
    ff_mcycle_mask_qwr_b4to0_din <= cat(fpop_atomic_pend, mcycle_mask_qwr)
    mcycle_mask_qwr_d1 <= ff_mcycle_mask_qwr_b4to0_q
    ff_mcycle_mask_qwr_b4to0_se <= lit(0, width: 1)
    ff_mcycle_mask_qwr_b4to0_si <= lit(0, width: 5)
    l2bank0_qmon_si <= lit(0, width: 1)
    l2bank0_qmon_send_by_pcx <= pcx_spc_grant_px[0]
    l2bank0_qmon_send_to_pcx <= spc_pcx_req_update_w2[0]
    l2bank1_qmon_si <= lit(0, width: 1)
    l2bank1_qmon_send_by_pcx <= pcx_spc_grant_px[1]
    l2bank1_qmon_send_to_pcx <= spc_pcx_req_update_w2[1]
    l2bank2_qmon_si <= lit(0, width: 1)
    l2bank2_qmon_send_by_pcx <= pcx_spc_grant_px[2]
    l2bank2_qmon_send_to_pcx <= spc_pcx_req_update_w2[2]
    l2bank3_qmon_si <= lit(0, width: 1)
    l2bank3_qmon_send_by_pcx <= pcx_spc_grant_px[3]
    l2bank3_qmon_send_to_pcx <= spc_pcx_req_update_w2[3]
    fpiobridge_qmon_si <= lit(0, width: 1)
    fpiobridge_qmon_send_by_pcx <= pcx_spc_grant_px[4]
    fpiobridge_qmon_send_to_pcx <= spc_pcx_req_update_w2[4]
    error_t0_rst <= error_rst_thrd_0_0
    error_t0_en <= error_en_0_0
    error_t0_se <= lit(0, width: 1)
    error_t0_si <= lit(0, width: 1)
    error_t1_rst <= error_rst_thrd_1_1
    error_t1_en <= error_en_1_1
    error_t1_se <= lit(0, width: 1)
    error_t1_si <= lit(0, width: 1)
    error_t2_rst <= error_rst_thrd_2_2
    error_t2_en <= error_en_2_2
    error_t2_se <= lit(0, width: 1)
    error_t2_si <= lit(0, width: 1)
    error_t3_rst <= error_rst_thrd_3_3
    error_t3_en <= error_en_3_3
    error_t3_se <= lit(0, width: 1)
    error_t3_si <= lit(0, width: 1)
    ld_thrd_pick_status <= ff_ld_thrd_force_q
    ff_ld_thrd_force_se <= lit(0, width: 1)
    ff_ld_thrd_force_si <= lit(0, width: 4)
    st_thrd_pick_status <= ff_st_thrd_force_q
    ff_st_thrd_force_se <= lit(0, width: 1)
    ff_st_thrd_force_si <= lit(0, width: 4)
    misc_thrd_pick_status <= ff_misc_thrd_force_q
    ff_misc_thrd_force_se <= lit(0, width: 1)
    ff_misc_thrd_force_si <= lit(0, width: 4)
    lsu_stb_rd_tid_0_0 <= (st1_pcx_rq_sel_d1 | st3_pcx_rq_sel_d1)
    lsu_stb_rd_tid_1_1 <= (st2_pcx_rq_sel_d1 | st3_pcx_rq_sel_d1)
    lsu_stb_rd_tid <= cat(lsu_stb_rd_tid_1_1, lsu_stb_rd_tid_0_0)
    lsu_sscan_data_3_0 <= cat(ld0_pcx_rq_vld, ld1_pcx_rq_vld, ld2_pcx_rq_vld, ld3_pcx_rq_vld)
    lsu_sscan_data_7_4 <= cat(st0_pcx_rq_vld, st1_pcx_rq_vld, st2_pcx_rq_vld, st3_pcx_rq_vld)
    lsu_sscan_data <= cat(
      fpop_pcx_rq_vld, intrpt_pcx_rq_vld, fwdpkt_rq_vld, strm_pcx_rq_vld, imiss_pcx_rq_vld,
      lsu_sscan_data_7_4, lsu_sscan_data_3_0
    )
    dfq_byp_tid_sel_0_0 <= (lsu_dfq_byp_tid == lit(0, width: 2))
    dfq_byp_tid_sel_1_1 <= (lsu_dfq_byp_tid == lit(1, width: 2))
    dfq_byp_tid_sel_2_2 <= (lsu_dfq_byp_tid == lit(2, width: 2))
    dfq_byp_tid_sel_3_3 <= (lsu_dfq_byp_tid == lit(3, width: 2))
    dfq_byp_tid_sel <= cat(dfq_byp_tid_sel_3_3, dfq_byp_tid_sel_2_2, dfq_byp_tid_sel_1_1, dfq_byp_tid_sel_0_0)
    lsu_dfq_byp_tid_d1_sel_2_0 <= (lsu_dfq_byp_tid_d1_sel_tmp[2..0] & (~rst_tri_en).replicate(3))
    lsu_dfq_byp_tid_d1_sel_3_3 <= (lsu_dfq_byp_tid_d1_sel_tmp[3] | rst_tri_en)
    lsu_dfq_byp_tid_d1_sel <= cat(lsu_dfq_byp_tid_d1_sel_3_3, lsu_dfq_byp_tid_d1_sel_2_0)
    lmq_byp_misc_sel_e_0_0 <= (ld_thrd_byp_sel_e[0] | dfq_byp_sel[0])
    lmq_byp_misc_sel_e_1_1 <= (ld_thrd_byp_sel_e[1] | dfq_byp_sel[1])
    lmq_byp_misc_sel_e_2_2 <= (ld_thrd_byp_sel_e[2] | dfq_byp_sel[2])
    lmq_byp_misc_sel_e_3_3 <= (~reduce_or(cat(lmq_byp_misc_sel_e_2_2, lmq_byp_misc_sel_e_1_1, lmq_byp_misc_sel_e_0_0)))
    lmq_byp_misc_sel_e <= cat(
      lmq_byp_misc_sel_e_3_3, lmq_byp_misc_sel_e_2_2, lmq_byp_misc_sel_e_1_1, lmq_byp_misc_sel_e_0_0
    )
    lsu_lmq_byp_misc_sel_2_0 <= (lsu_lmq_byp_misc_sel_tmp[2..0] & (~rst_tri_en).replicate(3))
    lsu_lmq_byp_misc_sel_3_3 <= (lsu_lmq_byp_misc_sel_tmp[3] | rst_tri_en)
    lsu_lmq_byp_misc_sel <= cat(lsu_lmq_byp_misc_sel_3_3, lsu_lmq_byp_misc_sel_2_0)
    imiss_l2bnk_dest_0_0 <= (((~imiss_l2bnk_addr[2]) & (~imiss_l2bnk_addr[1])) & (~imiss_l2bnk_addr[0]))
    imiss_l2bnk_dest_1_1 <= (((~imiss_l2bnk_addr[2]) & (~imiss_l2bnk_addr[1])) & imiss_l2bnk_addr[0])
    imiss_l2bnk_dest_2_2 <= (((~imiss_l2bnk_addr[2]) & imiss_l2bnk_addr[1]) & (~imiss_l2bnk_addr[0]))
    imiss_l2bnk_dest_3_3 <= (((~imiss_l2bnk_addr[2]) & imiss_l2bnk_addr[1]) & imiss_l2bnk_addr[0])
    imiss_l2bnk_dest_4_4 <= imiss_l2bnk_addr[2]
    imiss_l2bnk_dest <= cat(
      imiss_l2bnk_dest_4_4, imiss_l2bnk_dest_3_3, imiss_l2bnk_dest_2_2, imiss_l2bnk_dest_1_1,
      imiss_l2bnk_dest_0_0
    )
    strm_l2bnk_dest_0_0 <= ((~strm_l2bnk_addr[1]) & (~strm_l2bnk_addr[0]))
    strm_l2bnk_dest_1_1 <= ((~strm_l2bnk_addr[1]) & strm_l2bnk_addr[0])
    strm_l2bnk_dest_2_2 <= (strm_l2bnk_addr[1] & (~strm_l2bnk_addr[0]))
    strm_l2bnk_dest_3_3 <= (strm_l2bnk_addr[1] & strm_l2bnk_addr[0])
    strm_l2bnk_dest <= cat(
      lit(0, width: 1), strm_l2bnk_dest_3_3, strm_l2bnk_dest_2_2, strm_l2bnk_dest_1_1,
      strm_l2bnk_dest_0_0
    )
    st0_l2bnk_dest_0_0 <= (((~stb0_rqaddr[2]) & (~stb0_rqaddr[1])) & (~stb0_rqaddr[0]))
    st0_l2bnk_dest_1_1 <= (((~stb0_rqaddr[2]) & (~stb0_rqaddr[1])) & stb0_rqaddr[0])
    st0_l2bnk_dest_2_2 <= (((~stb0_rqaddr[2]) & stb0_rqaddr[1]) & (~stb0_rqaddr[0]))
    st0_l2bnk_dest_3_3 <= (((~stb0_rqaddr[2]) & stb0_rqaddr[1]) & stb0_rqaddr[0])
    st0_l2bnk_dest_4_4 <= stb0_rqaddr[2]
    st0_l2bnk_dest <= cat(
      st0_l2bnk_dest_4_4, st0_l2bnk_dest_3_3, st0_l2bnk_dest_2_2, st0_l2bnk_dest_1_1,
      st0_l2bnk_dest_0_0
    )
    st1_l2bnk_dest_0_0 <= (((~stb1_rqaddr[2]) & (~stb1_rqaddr[1])) & (~stb1_rqaddr[0]))
    st1_l2bnk_dest_1_1 <= (((~stb1_rqaddr[2]) & (~stb1_rqaddr[1])) & stb1_rqaddr[0])
    st1_l2bnk_dest_2_2 <= (((~stb1_rqaddr[2]) & stb1_rqaddr[1]) & (~stb1_rqaddr[0]))
    st1_l2bnk_dest_3_3 <= (((~stb1_rqaddr[2]) & stb1_rqaddr[1]) & stb1_rqaddr[0])
    st1_l2bnk_dest_4_4 <= stb1_rqaddr[2]
    st1_l2bnk_dest <= cat(
      st1_l2bnk_dest_4_4, st1_l2bnk_dest_3_3, st1_l2bnk_dest_2_2, st1_l2bnk_dest_1_1,
      st1_l2bnk_dest_0_0
    )
    st2_l2bnk_dest_0_0 <= (((~stb2_rqaddr[2]) & (~stb2_rqaddr[1])) & (~stb2_rqaddr[0]))
    st2_l2bnk_dest_1_1 <= (((~stb2_rqaddr[2]) & (~stb2_rqaddr[1])) & stb2_rqaddr[0])
    st2_l2bnk_dest_2_2 <= (((~stb2_rqaddr[2]) & stb2_rqaddr[1]) & (~stb2_rqaddr[0]))
    st2_l2bnk_dest_3_3 <= (((~stb2_rqaddr[2]) & stb2_rqaddr[1]) & stb2_rqaddr[0])
    st2_l2bnk_dest_4_4 <= stb2_rqaddr[2]
    st2_l2bnk_dest <= cat(
      st2_l2bnk_dest_4_4, st2_l2bnk_dest_3_3, st2_l2bnk_dest_2_2, st2_l2bnk_dest_1_1,
      st2_l2bnk_dest_0_0
    )
    st3_l2bnk_dest_0_0 <= (((~stb3_rqaddr[2]) & (~stb3_rqaddr[1])) & (~stb3_rqaddr[0]))
    st3_l2bnk_dest_1_1 <= (((~stb3_rqaddr[2]) & (~stb3_rqaddr[1])) & stb3_rqaddr[0])
    st3_l2bnk_dest_2_2 <= (((~stb3_rqaddr[2]) & stb3_rqaddr[1]) & (~stb3_rqaddr[0]))
    st3_l2bnk_dest_3_3 <= (((~stb3_rqaddr[2]) & stb3_rqaddr[1]) & stb3_rqaddr[0])
    st3_l2bnk_dest_4_4 <= stb3_rqaddr[2]
    st3_l2bnk_dest <= cat(
      st3_l2bnk_dest_4_4, st3_l2bnk_dest_3_3, st3_l2bnk_dest_2_2, st3_l2bnk_dest_1_1,
      st3_l2bnk_dest_0_0
    )
    bld_thrd_din_0_0 <= (ld1_inst_vld_unflushed | ld3_inst_vld_unflushed)
    bld_thrd_din_1_1 <= (ld2_inst_vld_unflushed | ld3_inst_vld_unflushed)
    bld_thrd_din <= cat(bld_thrd_din_1_1, bld_thrd_din_0_0)
    bld_dcd_thrd_0_0 <= ((~bld_thrd_dout[1]) & (~bld_thrd_dout[0]))
    bld_dcd_thrd_1_1 <= ((~bld_thrd_dout[1]) & bld_thrd_dout[0])
    bld_dcd_thrd_2_2 <= (bld_thrd_dout[1] & (~bld_thrd_dout[0]))
    bld_dcd_thrd_3_3 <= (bld_thrd_dout[1] & bld_thrd_dout[0])
    bld_dcd_thrd <= cat(bld_dcd_thrd_3_3, bld_dcd_thrd_2_2, bld_dcd_thrd_1_1, bld_dcd_thrd_0_0)
    bld_annul_0_0 <= (bld_dcd_thrd_0_0 & (bld_dout & (~(bld_cnt[1] & bld_cnt[0]))))
    bld_annul_1_1 <= (bld_dcd_thrd_1_1 & (bld_dout & (~(bld_cnt[1] & bld_cnt[0]))))
    bld_annul_2_2 <= (bld_dcd_thrd_2_2 & (bld_dout & (~(bld_cnt[1] & bld_cnt[0]))))
    bld_annul_3_3 <= (bld_dcd_thrd_3_3 & (bld_dout & (~(bld_cnt[1] & bld_cnt[0]))))
    bld_annul <= cat(bld_annul_3_3, bld_annul_2_2, bld_annul_1_1, bld_annul_0_0)
    ld0_l2bnk_dest_0_0 <= (((~ld0_l2bnk_addr_mx[2]) & (~ld0_l2bnk_addr_mx[1])) & (~ld0_l2bnk_addr_mx[0]))
    ld0_l2bnk_dest_1_1 <= (((~ld0_l2bnk_addr_mx[2]) & (~ld0_l2bnk_addr_mx[1])) & ld0_l2bnk_addr_mx[0])
    ld0_l2bnk_dest_2_2 <= (((~ld0_l2bnk_addr_mx[2]) & ld0_l2bnk_addr_mx[1]) & (~ld0_l2bnk_addr_mx[0]))
    ld0_l2bnk_dest_3_3 <= (((~ld0_l2bnk_addr_mx[2]) & ld0_l2bnk_addr_mx[1]) & ld0_l2bnk_addr_mx[0])
    ld0_l2bnk_dest_4_4 <= ld0_l2bnk_addr_mx[2]
    ld0_l2bnk_dest <= cat(
      ld0_l2bnk_dest_4_4, ld0_l2bnk_dest_3_3, ld0_l2bnk_dest_2_2, ld0_l2bnk_dest_1_1,
      ld0_l2bnk_dest_0_0
    )
    ld1_l2bnk_dest_0_0 <= (((~ld1_l2bnk_addr_mx[2]) & (~ld1_l2bnk_addr_mx[1])) & (~ld1_l2bnk_addr_mx[0]))
    ld1_l2bnk_dest_1_1 <= (((~ld1_l2bnk_addr_mx[2]) & (~ld1_l2bnk_addr_mx[1])) & ld1_l2bnk_addr_mx[0])
    ld1_l2bnk_dest_2_2 <= (((~ld1_l2bnk_addr_mx[2]) & ld1_l2bnk_addr_mx[1]) & (~ld1_l2bnk_addr_mx[0]))
    ld1_l2bnk_dest_3_3 <= (((~ld1_l2bnk_addr_mx[2]) & ld1_l2bnk_addr_mx[1]) & ld1_l2bnk_addr_mx[0])
    ld1_l2bnk_dest_4_4 <= ld1_l2bnk_addr_mx[2]
    ld1_l2bnk_dest <= cat(
      ld1_l2bnk_dest_4_4, ld1_l2bnk_dest_3_3, ld1_l2bnk_dest_2_2, ld1_l2bnk_dest_1_1,
      ld1_l2bnk_dest_0_0
    )
    ld2_l2bnk_dest_0_0 <= (((~ld2_l2bnk_addr_mx[2]) & (~ld2_l2bnk_addr_mx[1])) & (~ld2_l2bnk_addr_mx[0]))
    ld2_l2bnk_dest_1_1 <= (((~ld2_l2bnk_addr_mx[2]) & (~ld2_l2bnk_addr_mx[1])) & ld2_l2bnk_addr_mx[0])
    ld2_l2bnk_dest_2_2 <= (((~ld2_l2bnk_addr_mx[2]) & ld2_l2bnk_addr_mx[1]) & (~ld2_l2bnk_addr_mx[0]))
    ld2_l2bnk_dest_3_3 <= (((~ld2_l2bnk_addr_mx[2]) & ld2_l2bnk_addr_mx[1]) & ld2_l2bnk_addr_mx[0])
    ld2_l2bnk_dest_4_4 <= ld2_l2bnk_addr_mx[2]
    ld2_l2bnk_dest <= cat(
      ld2_l2bnk_dest_4_4, ld2_l2bnk_dest_3_3, ld2_l2bnk_dest_2_2, ld2_l2bnk_dest_1_1,
      ld2_l2bnk_dest_0_0
    )
    ld3_l2bnk_dest_0_0 <= (((~ld3_l2bnk_addr_mx[2]) & (~ld3_l2bnk_addr_mx[1])) & (~ld3_l2bnk_addr_mx[0]))
    ld3_l2bnk_dest_1_1 <= (((~ld3_l2bnk_addr_mx[2]) & (~ld3_l2bnk_addr_mx[1])) & ld3_l2bnk_addr_mx[0])
    ld3_l2bnk_dest_2_2 <= (((~ld3_l2bnk_addr_mx[2]) & ld3_l2bnk_addr_mx[1]) & (~ld3_l2bnk_addr_mx[0]))
    ld3_l2bnk_dest_3_3 <= (((~ld3_l2bnk_addr_mx[2]) & ld3_l2bnk_addr_mx[1]) & ld3_l2bnk_addr_mx[0])
    ld3_l2bnk_dest_4_4 <= ld3_l2bnk_addr_mx[2]
    ld3_l2bnk_dest <= cat(
      ld3_l2bnk_dest_4_4, ld3_l2bnk_dest_3_3, ld3_l2bnk_dest_2_2, ld3_l2bnk_dest_1_1,
      ld3_l2bnk_dest_0_0
    )
    intrpt_thread_0_0 <= ((~tlu_lsu_pcxpkt_tid[1]) & (~tlu_lsu_pcxpkt_tid[0]))
    intrpt_thread_1_1 <= ((~tlu_lsu_pcxpkt_tid[1]) & tlu_lsu_pcxpkt_tid[0])
    intrpt_thread_2_2 <= (tlu_lsu_pcxpkt_tid[1] & (~tlu_lsu_pcxpkt_tid[0]))
    intrpt_thread_3_3 <= (tlu_lsu_pcxpkt_tid[1] & tlu_lsu_pcxpkt_tid[0])
    intrpt_thread <= cat(intrpt_thread_3_3, intrpt_thread_2_2, intrpt_thread_1_1, intrpt_thread_0_0)
    intrpt_cmplt_0_0 <= (lsu_tlu_pcxpkt_ack & intrpt_thread_0_0)
    intrpt_cmplt_1_1 <= (lsu_tlu_pcxpkt_ack & intrpt_thread_1_1)
    intrpt_cmplt_2_2 <= (lsu_tlu_pcxpkt_ack & intrpt_thread_2_2)
    intrpt_cmplt_3_3 <= (lsu_tlu_pcxpkt_ack & intrpt_thread_3_3)
    intrpt_cmplt <= cat(intrpt_cmplt_3_3, intrpt_cmplt_2_2, intrpt_cmplt_1_1, intrpt_cmplt_0_0)
    intrpt_l2bnk_dest_0_0 <= (((~intrpt_l2bnk_addr[2]) & (~intrpt_l2bnk_addr[1])) & (~intrpt_l2bnk_addr[0]))
    intrpt_l2bnk_dest_1_1 <= (((~intrpt_l2bnk_addr[2]) & (~intrpt_l2bnk_addr[1])) & intrpt_l2bnk_addr[0])
    intrpt_l2bnk_dest_2_2 <= (((~intrpt_l2bnk_addr[2]) & intrpt_l2bnk_addr[1]) & (~intrpt_l2bnk_addr[0]))
    intrpt_l2bnk_dest_3_3 <= (((~intrpt_l2bnk_addr[2]) & intrpt_l2bnk_addr[1]) & intrpt_l2bnk_addr[0])
    intrpt_l2bnk_dest_4_4 <= intrpt_l2bnk_addr[2]
    intrpt_l2bnk_dest <= cat(
      intrpt_l2bnk_dest_4_4, intrpt_l2bnk_dest_3_3, intrpt_l2bnk_dest_2_2, intrpt_l2bnk_dest_1_1,
      intrpt_l2bnk_dest_0_0
    )
    lmq_enable_0_0 <= (((ld0_inst_vld_unflushed | pref_vld0_g) & lsu_inst_vld_tmp) & (~ifu_lsu_flush_w))
    lmq_enable_1_1 <= (((ld1_inst_vld_unflushed | pref_vld1_g) & lsu_inst_vld_tmp) & (~ifu_lsu_flush_w))
    lmq_enable_2_2 <= (((ld2_inst_vld_unflushed | pref_vld2_g) & lsu_inst_vld_tmp) & (~ifu_lsu_flush_w))
    lmq_enable_3_3 <= (((ld3_inst_vld_unflushed | pref_vld3_g) & lsu_inst_vld_tmp) & (~ifu_lsu_flush_w))
    lmq_enable <= cat(lmq_enable_3_3, lmq_enable_2_2, lmq_enable_1_1, lmq_enable_0_0)
    fwd_int_fp_pcx_mx_sel_tmp_0_0 <= ((~(intrpt_pcx_rq_sel_d1 & (~rst_tri_en))) & (~fwd_int_fp_pcx_mx_sel_2_2))
    fwd_int_fp_pcx_mx_sel_tmp_2_2 <= (fpop_pcx_rq_sel_d1 | fpop_pcx_rq_sel_d2)
    fwd_int_fp_pcx_mx_sel_tmp <= cat(fwd_int_fp_pcx_mx_sel_tmp_2_2, intrpt_pcx_rq_sel_d1, fwd_int_fp_pcx_mx_sel_tmp_0_0)
    fwd_int_fp_pcx_mx_sel_1_0 <= (cat(intrpt_pcx_rq_sel_d1, fwd_int_fp_pcx_mx_sel_tmp_0_0) & (~rst_tri_en.replicate(2)))
    fwd_int_fp_pcx_mx_sel_2_2 <= (fwd_int_fp_pcx_mx_sel_tmp_2_2 | rst_tri_en)
    fwd_int_fp_pcx_mx_sel <= cat(fwd_int_fp_pcx_mx_sel_2_2, fwd_int_fp_pcx_mx_sel_1_0)
    ld_events_raw_0_0 <= (((ld0_pkt_vld_unmasked & (~ld0_rawp_disabled)) | ld0_pcx_rq_sel_d1) | ld0_pcx_rq_sel_d2)
    ld_events_raw_1_1 <= (((ld1_pkt_vld_unmasked & (~ld1_rawp_disabled)) | ld1_pcx_rq_sel_d1) | ld1_pcx_rq_sel_d2)
    ld_events_raw_2_2 <= (((ld2_pkt_vld_unmasked & (~ld2_rawp_disabled)) | ld2_pcx_rq_sel_d1) | ld2_pcx_rq_sel_d2)
    ld_events_raw_3_3 <= (((ld3_pkt_vld_unmasked & (~ld3_rawp_disabled)) | ld3_pcx_rq_sel_d1) | ld3_pcx_rq_sel_d2)
    ld_events_raw <= cat(ld_events_raw_3_3, ld_events_raw_2_2, ld_events_raw_1_1, ld_events_raw_0_0)
    st_events_raw_0_0 <= ((stb0_rd_for_pcx | st0_pcx_rq_sel_d1) | st0_pcx_rq_sel_d2)
    st_events_raw_1_1 <= ((stb1_rd_for_pcx | st1_pcx_rq_sel_d1) | st1_pcx_rq_sel_d2)
    st_events_raw_2_2 <= ((stb2_rd_for_pcx | st2_pcx_rq_sel_d1) | st2_pcx_rq_sel_d2)
    st_events_raw_3_3 <= ((stb3_rd_for_pcx | st3_pcx_rq_sel_d1) | st3_pcx_rq_sel_d2)
    st_events_raw <= cat(st_events_raw_3_3, st_events_raw_2_2, st_events_raw_1_1, st_events_raw_0_0)
    _pcx_rq_for_stb_tmp_0_0_50 = ((st0_pcx_rq_pick & st0_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[2] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    pcx_rq_for_stb_tmp_0_0 <= (((_pcx_rq_for_stb_tmp_0_0_50 & pcx_rq_for_stb_en) & (~lsu_st_pcx_rq_kill_w2[0])) & (~mcycle_squash_d1))
    _pcx_rq_for_stb_tmp_1_1_51 = ((st1_pcx_rq_pick & st1_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[2] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    pcx_rq_for_stb_tmp_1_1 <= (((_pcx_rq_for_stb_tmp_1_1_51 & pcx_rq_for_stb_en) & (~lsu_st_pcx_rq_kill_w2[1])) & (~mcycle_squash_d1))
    _pcx_rq_for_stb_tmp_2_2_52 = ((st2_pcx_rq_pick & st2_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[2] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    pcx_rq_for_stb_tmp_2_2 <= (((_pcx_rq_for_stb_tmp_2_2_52 & pcx_rq_for_stb_en) & (~lsu_st_pcx_rq_kill_w2[2])) & (~mcycle_squash_d1))
    _pcx_rq_for_stb_tmp_3_3_53 = ((st3_pcx_rq_pick & st3_pcx_rq_vld) & (all_pcx_rq_pick_no_iqual[2] & (~(imiss_pcx_rq_vld | mcycle_squash_d1))))
    pcx_rq_for_stb_tmp_3_3 <= (((_pcx_rq_for_stb_tmp_3_3_53 & pcx_rq_for_stb_en) & (~lsu_st_pcx_rq_kill_w2[3])) & (~mcycle_squash_d1))
    pcx_rq_for_stb_tmp <= cat(
      pcx_rq_for_stb_tmp_3_3, pcx_rq_for_stb_tmp_2_2, pcx_rq_for_stb_tmp_1_1, pcx_rq_for_stb_tmp_0_0
    )
    pcx_rq_for_stb_0_0 <= (((st0_atomic_vld & st0_qmon_2entry_avail) | (~st0_atomic_vld)) & pcx_rq_for_stb_tmp_0_0)
    pcx_rq_for_stb_1_1 <= (((st1_atomic_vld & st1_qmon_2entry_avail) | (~st1_atomic_vld)) & pcx_rq_for_stb_tmp_1_1)
    pcx_rq_for_stb_2_2 <= (((st2_atomic_vld & st2_qmon_2entry_avail) | (~st2_atomic_vld)) & pcx_rq_for_stb_tmp_2_2)
    pcx_rq_for_stb_3_3 <= (((st3_atomic_vld & st3_qmon_2entry_avail) | (~st3_atomic_vld)) & pcx_rq_for_stb_tmp_3_3)
    pcx_rq_for_stb <= cat(pcx_rq_for_stb_3_3, pcx_rq_for_stb_2_2, pcx_rq_for_stb_1_1, pcx_rq_for_stb_0_0)
    misc_events_raw_0_0 <= ((lsu_fwdpkt_vld_d1 | fwdpkt_pcx_rq_sel_d1) | fwdpkt_pcx_rq_sel_d2)
    misc_events_raw_1_1 <= (((intrpt_pkt_vld_unmasked & intrpt_clr_d1) | intrpt_pcx_rq_sel_d1) | intrpt_pcx_rq_sel_d2)
    misc_events_raw_2_2 <= ((fpop_pkt_vld_unmasked | fpop_pcx_rq_sel_d1) | fpop_pcx_rq_sel_d2)
    misc_events_raw_3_3 <= ((strm_pkt_vld_unmasked | strm_pcx_rq_sel_d1) | strm_pcx_rq_sel_d2)
    misc_events_raw <= cat(misc_events_raw_3_3, misc_events_raw_2_2, misc_events_raw_1_1, misc_events_raw_0_0)
    all_pick_status_set_1_1 <= reduce_or(cat(ld0_pcx_rq_sel, ld1_pcx_rq_sel, ld2_pcx_rq_sel, ld3_pcx_rq_sel))
    all_pick_status_set_2_2 <= reduce_or(pcx_rq_for_stb)
    all_pick_status_set_3_3 <= reduce_or(cat(strm_pcx_rq_sel, intrpt_pcx_rq_sel, fpop_pcx_rq_sel, fwdpkt_pcx_rq_sel))
    all_pick_status_set <= cat(
      all_pick_status_set_3_3, all_pick_status_set_2_2, all_pick_status_set_1_1, lit(0, width: 1)
    )
    all_pcx_rq_pick_0_0 <= (imiss_pcx_rq_vld & (~mcycle_squash_d1))
    all_pcx_rq_pick_3_1 <= (all_pcx_rq_pick_no_iqual[3..1] & (~(imiss_pcx_rq_vld | mcycle_squash_d1).replicate(3)))
    all_pcx_rq_pick <= cat(all_pcx_rq_pick_3_1, all_pcx_rq_pick_0_0)
    lsu_ld_pcx_rq_sel_d2 <= cat(ld3_pcx_rq_sel_d2, ld2_pcx_rq_sel_d2, ld1_pcx_rq_sel_d2, ld0_pcx_rq_sel_d2)
    ld_pcx_rq_sel_0_0 <= (ld0_pcx_rq_sel_d1 | st0_atom_rq_d2)
    ld_pcx_rq_sel_1_1 <= (ld1_pcx_rq_sel_d1 | st1_atom_rq_d2)
    ld_pcx_rq_sel_2_2 <= (ld2_pcx_rq_sel_d1 | st2_atom_rq_d2)
    ld_pcx_rq_sel_3_3 <= (ld3_pcx_rq_sel_d1 | st3_atom_rq_d2)
    ld_pcx_rq_sel <= cat(ld_pcx_rq_sel_3_3, ld_pcx_rq_sel_2_2, ld_pcx_rq_sel_1_1, ld_pcx_rq_sel_0_0)
    lsu_ld_pcx_rq_mxsel_2_0 <= (cat(ld_pcx_rq_sel_2_2, ld_pcx_rq_sel_1_1, ld_pcx_rq_sel_0_0) & (~rst_tri_en).replicate(3))
    lsu_ld_pcx_rq_mxsel_3_3 <= ((~reduce_or(cat(ld_pcx_rq_sel_2_2, ld_pcx_rq_sel_1_1, ld_pcx_rq_sel_0_0))) | rst_tri_en)
    lsu_ld_pcx_rq_mxsel <= cat(lsu_ld_pcx_rq_mxsel_3_3, lsu_ld_pcx_rq_mxsel_2_0)
    ld_pcx_thrd_0_0 <= (ld_pcx_rq_sel_1_1 | ld_pcx_rq_sel_3_3)
    ld_pcx_thrd_1_1 <= (ld_pcx_rq_sel_2_2 | ld_pcx_rq_sel_3_3)
    ld_pcx_thrd <= cat(ld_pcx_thrd_1_1, ld_pcx_thrd_0_0)
    dtag_perr_pkt2_vld_0_0 <= (lsu_ld0_pcx_rq_sel_d1 & dtag_perror0)
    dtag_perr_pkt2_vld_1_1 <= (lsu_ld1_pcx_rq_sel_d1 & dtag_perror1)
    dtag_perr_pkt2_vld_2_2 <= (lsu_ld2_pcx_rq_sel_d1 & dtag_perror2)
    dtag_perr_pkt2_vld_3_3 <= (lsu_ld3_pcx_rq_sel_d1 & dtag_perror3)
    dtag_perr_pkt2_vld <= cat(
      dtag_perr_pkt2_vld_3_3, dtag_perr_pkt2_vld_2_2, dtag_perr_pkt2_vld_1_1, dtag_perr_pkt2_vld_0_0
    )
    pcx_pkt_src_sel_tmp_0_0 <= (ld_pcx_rq_sel_d1 | st_cas_rq_d2)
    _pcx_pkt_src_sel_tmp_2_2_54 = reduce_or(cat((pcx_pkt_src_sel_tmp_3_3 & (~rst_tri_en)), cat(pcx_pkt_src_sel_1_1, pcx_pkt_src_sel_0_0)))
    pcx_pkt_src_sel_tmp_2_2 <= (~_pcx_pkt_src_sel_tmp_2_2_54)
    pcx_pkt_src_sel_tmp_3_3 <= (((fpop_pcx_rq_sel_d1 | fpop_pcx_rq_sel_d2) | fwdpkt_pcx_rq_sel_d1) | intrpt_pcx_rq_sel_d1)
    pcx_pkt_src_sel_tmp <= cat(
      pcx_pkt_src_sel_tmp_3_3, pcx_pkt_src_sel_tmp_2_2, st_pcx_rq_sel_d1, pcx_pkt_src_sel_tmp_0_0
    )
    pcx_pkt_src_sel_0_0 <= (pcx_pkt_src_sel_tmp_0_0 & (~rst_tri_en))
    pcx_pkt_src_sel_1_1 <= (st_pcx_rq_sel_d1 | rst_tri_en)
    pcx_pkt_src_sel_3_2 <= (cat(pcx_pkt_src_sel_tmp_3_3, pcx_pkt_src_sel_tmp_2_2) & (~rst_tri_en).replicate(2))
    pcx_pkt_src_sel <= cat(pcx_pkt_src_sel_3_2, pcx_pkt_src_sel_1_1, pcx_pkt_src_sel_0_0)
    error_en_0_0 <= lsu_ld_inst_vld_g[0]
    error_en_1_1 <= lsu_ld_inst_vld_g[1]
    error_en_2_2 <= lsu_ld_inst_vld_g[2]
    error_en_3_3 <= lsu_ld_inst_vld_g[3]
    error_en <= cat(error_en_3_3, error_en_2_2, error_en_1_1, error_en_0_0)
    error_rst_thrd_0_0 <= ((reset | (ld0_pcx_rq_sel_d2 & (~pcx_req_squash_d1))) | (((ld0_inst_vld_w2 & ld_stb_full_raw_w2) & (~dbl_force_l2access_w2)) & thread0_w2))
    error_rst_thrd_1_1 <= ((reset | (ld1_pcx_rq_sel_d2 & (~pcx_req_squash_d1))) | (((ld1_inst_vld_w2 & ld_stb_full_raw_w2) & (~dbl_force_l2access_w2)) & thread1_w2))
    error_rst_thrd_2_2 <= ((reset | (ld2_pcx_rq_sel_d2 & (~pcx_req_squash_d1))) | (((ld2_inst_vld_w2 & ld_stb_full_raw_w2) & (~dbl_force_l2access_w2)) & thread2_w2))
    error_rst_thrd_3_3 <= ((reset | (ld3_pcx_rq_sel_d2 & (~pcx_req_squash_d1))) | (((ld3_inst_vld_w2 & ld_stb_full_raw_w2) & (~dbl_force_l2access_w2)) & thread3_w2))
    error_rst_thrd <= cat(error_rst_thrd_3_3, error_rst_thrd_2_2, error_rst_thrd_1_1, error_rst_thrd_0_0)
    lsu_dtag_perror_w2 <= cat(dtag_perror3, dtag_perror2, dtag_perror1, dtag_perror0)
    ld_thrd_pick_din_0_0 <= (ld_thrd_pick_status[0] | (ld0_pcx_rq_sel_d2 & (~pcx_req_squash_d1)))
    ld_thrd_pick_din_1_1 <= (ld_thrd_pick_status[1] | (ld1_pcx_rq_sel_d2 & (~pcx_req_squash_d1)))
    ld_thrd_pick_din_2_2 <= (ld_thrd_pick_status[2] | (ld2_pcx_rq_sel_d2 & (~pcx_req_squash_d1)))
    ld_thrd_pick_din_3_3 <= (ld_thrd_pick_status[3] | (ld3_pcx_rq_sel_d2 & (~pcx_req_squash_d1)))
    ld_thrd_pick_din <= cat(ld_thrd_pick_din_3_3, ld_thrd_pick_din_2_2, ld_thrd_pick_din_1_1, ld_thrd_pick_din_0_0)
    st_thrd_pick_din_0_0 <= (st_thrd_pick_status[0] | (st0_pcx_rq_sel_d2 & (~pcx_req_squash_d1)))
    st_thrd_pick_din_1_1 <= (st_thrd_pick_status[1] | (st1_pcx_rq_sel_d2 & (~pcx_req_squash_d1)))
    st_thrd_pick_din_2_2 <= (st_thrd_pick_status[2] | (st2_pcx_rq_sel_d2 & (~pcx_req_squash_d1)))
    st_thrd_pick_din_3_3 <= (st_thrd_pick_status[3] | (st3_pcx_rq_sel_d2 & (~pcx_req_squash_d1)))
    st_thrd_pick_din <= cat(st_thrd_pick_din_3_3, st_thrd_pick_din_2_2, st_thrd_pick_din_1_1, st_thrd_pick_din_0_0)
    misc_thrd_pick_din_0_0 <= (misc_thrd_pick_status[0] | lsu_fwdpkt_pcx_rq_sel)
    misc_thrd_pick_din_1_1 <= (misc_thrd_pick_status[1] | lsu_tlu_pcxpkt_ack)
    misc_thrd_pick_din_2_2 <= (misc_thrd_pick_status[2] | (fpop_pcx_rq_sel_d2 & (~pcx_req_squash_d1)))
    misc_thrd_pick_din_3_3 <= (misc_thrd_pick_status[3] | lsu_spu_ldst_ack)
    misc_thrd_pick_din <= cat(
      misc_thrd_pick_din_3_3, misc_thrd_pick_din_2_2, misc_thrd_pick_din_1_1, misc_thrd_pick_din_0_0
    )
    ld_thrd_force_vld_0_0 <= (ld_thrd_force_d1[0] & (~(ld0_pcx_rq_sel_d1 | ld0_pcx_rq_sel_d2)))
    ld_thrd_force_vld_1_1 <= (ld_thrd_force_d1[1] & (~(ld1_pcx_rq_sel_d1 | ld1_pcx_rq_sel_d2)))
    ld_thrd_force_vld_2_2 <= (ld_thrd_force_d1[2] & (~(ld2_pcx_rq_sel_d1 | ld2_pcx_rq_sel_d2)))
    ld_thrd_force_vld_3_3 <= (ld_thrd_force_d1[3] & (~(ld3_pcx_rq_sel_d1 | ld3_pcx_rq_sel_d2)))
    ld_thrd_force_vld <= cat(ld_thrd_force_vld_3_3, ld_thrd_force_vld_2_2, ld_thrd_force_vld_1_1, ld_thrd_force_vld_0_0)
    st_thrd_force_vld_0_0 <= (st_thrd_force_d1[0] & (~(st0_pcx_rq_sel_d1 | st0_pcx_rq_sel_d2)))
    st_thrd_force_vld_1_1 <= (st_thrd_force_d1[1] & (~(st1_pcx_rq_sel_d1 | st1_pcx_rq_sel_d2)))
    st_thrd_force_vld_2_2 <= (st_thrd_force_d1[2] & (~(st2_pcx_rq_sel_d1 | st2_pcx_rq_sel_d2)))
    st_thrd_force_vld_3_3 <= (st_thrd_force_d1[3] & (~(st3_pcx_rq_sel_d1 | st3_pcx_rq_sel_d2)))
    st_thrd_force_vld <= cat(st_thrd_force_vld_3_3, st_thrd_force_vld_2_2, st_thrd_force_vld_1_1, st_thrd_force_vld_0_0)
    misc_thrd_force_vld_0_0 <= (misc_thrd_force_d1[0] & (~(fwdpkt_pcx_rq_sel_d1 | fwdpkt_pcx_rq_sel_d2)))
    misc_thrd_force_vld_1_1 <= (misc_thrd_force_d1[1] & (~(intrpt_pcx_rq_sel_d1 | intrpt_pcx_rq_sel_d2)))
    misc_thrd_force_vld_2_2 <= (misc_thrd_force_d1[2] & (~(fpop_pcx_rq_sel_d1 | fpop_pcx_rq_sel_d2)))
    misc_thrd_force_vld_3_3 <= (misc_thrd_force_d1[3] & (~(strm_pcx_rq_sel_d1 | strm_pcx_rq_sel_d2)))
    misc_thrd_force_vld <= cat(
      misc_thrd_force_vld_3_3, misc_thrd_force_vld_2_2, misc_thrd_force_vld_1_1,
      misc_thrd_force_vld_0_0
    )
    all_thrd_force_vld_1_1 <= reduce_or((ld_thrd_force_vld & cat(ld3_pcx_rq_vld, ld2_pcx_rq_vld, ld1_pcx_rq_vld, ld0_pcx_rq_vld)))
    all_thrd_force_vld_2_2 <= reduce_or((st_thrd_force_vld & cat(st3_pcx_rq_vld, st2_pcx_rq_vld, st1_pcx_rq_vld, st0_pcx_rq_vld)))
    all_thrd_force_vld_3_3 <= reduce_or((misc_thrd_force_vld & cat(strm_pcx_rq_vld, fpop_pcx_rq_vld, intrpt_pcx_rq_vld, fwdpkt_rq_vld)))
    all_thrd_force_vld <= cat(all_thrd_force_vld_3_3, all_thrd_force_vld_2_2, all_thrd_force_vld_1_1, lit(0, width: 1))
    spc_pcx_req_pq <= cat(
      self.UZfix_spc_pcx_req_pq4_buf1_z, self.UZfix_spc_pcx_req_pq3_buf1_z,
      self.UZfix_spc_pcx_req_pq2_buf1_z, self.UZfix_spc_pcx_req_pq1_buf1_z,
      self.UZfix_spc_pcx_req_pq0_buf1_z
    )
    spc_pcx_req_pq_buf2 <= cat(
      self.UZsize_spc_pcx_req_pq4_buf2_z, self.UZsize_spc_pcx_req_pq3_buf2_z,
      self.UZsize_spc_pcx_req_pq2_buf2_z, self.UZsize_spc_pcx_req_pq1_buf2_z,
      self.UZsize_spc_pcx_req_pq0_buf2_z
    )
    pre_qwr <= cat(
      fpiobridge_qmon_qwrite, l2bank3_qmon_qwrite, l2bank2_qmon_qwrite, l2bank1_qmon_qwrite,
      l2bank0_qmon_qwrite
    )
    sel_qentry0 <= cat(
      fpiobridge_qmon_sel_qentry0, l2bank3_qmon_sel_qentry0, l2bank2_qmon_sel_qentry0,
      l2bank1_qmon_sel_qentry0, l2bank0_qmon_sel_qentry0
    )
    so <= lit(0, width: 1)
  end
end
