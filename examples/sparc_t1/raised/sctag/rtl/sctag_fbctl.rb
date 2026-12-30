# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_fbctl.v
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

# design/sys/iop/sctag/rtl/sctag_fbctl.v:29 (fixed configuration)
class SctagFbctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_fbctl"
  end

  output :fbctl_fbtag_wr_ptr, width: 8
  output :fbctl_fbtag_wr_en
  output :fbctl_buf_rd_en
  output :fbctl_fbtag_rd_ptr, width: 8
  output :so
  output :fbctl_tagctl_hit_c2
  output :fbctl_fbd_rd_en_c2
  output :fbctl_fbd_rd_entry_c2, width: 3
  output :dram_sctag_chunk_id_r1, width: 2
  output :dram_sctag_data_vld_r1
  output :fbctl_fbd_wr_entry_r1, width: 3
  output :sctag_dram_rd_req_id, width: 3
  output :fb_count_eq_0
  output :fbctl_mbctl_entry_avail
  output :fbctl_mbctl_match_c2
  output :fbctl_mbctl_fbid_d2, width: 3
  output :fbf_enc_ld_mbid_r1, width: 4
  output :fbf_ready_miss_r1
  output :fbf_enc_dep_mbid_c4, width: 4
  output :fbf_st_or_dep_rdy_c4
  output :fbctl_mbctl_nofill_d2
  output :fbctl_mbctl_stinst_match_c2
  output :scdata_fb_hit_c3
  output :fbctl_vuad_bypassed_c3
  output :fbctl_arb_l2rd_en
  output :fbctl_arbdp_way_px2, width: 4
  output :fbctl_arbdp_tecc_px2
  output :fbctl_arbdp_entry_px2, width: 3
  output :fbctl_arbctl_vld_px1
  output :fbctl_corr_err_c8
  output :fbctl_uncorr_err_c8
  output :dram_scb_mecc_err_d1
  output :dram_scb_secc_err_d1
  output :fbctl_spc_corr_err_c7
  output :fbctl_spc_uncorr_err_c7
  output :fbctl_spc_rd_vld_c7
  output :fbctl_bsc_corr_err_c12
  output :fbctl_ld64_fb_hit_c12
  output :fbctl_dis_cerr_c3
  output :fbctl_dis_uerr_c3
  input :rdmard_cerr_c12
  input :rdmard_uerr_c12
  input :ev_cerr_r6
  input :ev_uerr_r6
  input :rst_tri_en
  input :mbctl_fbctl_next_vld_c4
  input :mbctl_fbctl_next_link_c4, width: 4
  input :mbf_delete_c4
  input :mbctl_hit_c4
  input :mbf_insert_c4
  input :mbdata_fbctl_mbf_entry, width: 4
  input :mbctl_fbctl_dram_pick
  input :mbctl_fbctl_fbid, width: 3
  input :mbctl_fbctl_way, width: 4
  input :mbctl_fbctl_way_fbid_vld
  input :mbf_insert_mbid_c4, width: 4
  input :mbdata_fbctl_rqtyp_d1, width: 5
  input :mbdata_fbctl_rsvd_d1
  input :decdp_imiss_inst_c2
  input :arbdp_inst_mb_entry_c1, width: 3
  input :decdp_cas1_inst_c2
  input :arbdp_rdma_inst_c1
  input :mbctl_rdma_reg_vld_c2
  input :decc_scrd_uncorr_err_c8
  input :decc_scrd_corr_err_c8
  input :decc_bscd_corr_err_c8
  input :decc_bscd_uncorr_err_c8
  input :tag_error_c8
  input :tagctl_rd64_complete_c11
  input :cerr_ack_tmp_c4
  input :uerr_ack_tmp_c4
  input :spc_rd_cond_c3
  input :csr_fbctl_scrub_ready
  input :arbctl_fbctl_fbsel_c1
  input :arbctl_fill_vld_c2
  input :arbctl_fbctl_hit_off_c1
  input :arbctl_fbctl_inst_vld_c2
  input :decdp_wr8_inst_c2
  input :arbdp_inst_mb_c2
  input :decdp_ld64_inst_c2
  input :fb_cam_match, width: 8
  input :l2_bypass_mode_on
  input :l2_dir_map_on
  input :dram_sctag_data_vld_r0
  input :dram_sctag_rd_req_id_r0, width: 3
  input :dram_sctag_chunk_id_r0, width: 2
  input :dram_sctag_secc_err_r2
  input :dram_sctag_mecc_err_r2
  input :dram_sctag_scb_mecc_err
  input :dram_sctag_scb_secc_err
  input :tagctl_rdma_gate_off_c2
  input :arst_l
  input :grst_l
  input :dbginit_l
  input :si
  input :se
  input :rclk

  wire :dram_pick_d1
  wire :fb_wr_ptr_d1, width: 8
  wire :enc_wr_ptr_d1, width: 3
  wire :fb_set_valid, width: 8
  wire :fb_valid_prev, width: 8
  wire :fb_valid, width: 8
  wire :fb_stinst, width: 8
  wire :fb_nofill, width: 8
  wire :fb_l2_ready_in, width: 8
  wire :fb_l2_ready, width: 8
  wire :fb_bypassed_in, width: 8
  wire :fb_bypassed, width: 8
  wire :way0, width: 4
  wire :way1, width: 4
  wire :way2, width: 4
  wire :way3, width: 4
  wire :way4, width: 4
  wire :way5, width: 4
  wire :way6, width: 4
  wire :way7, width: 4
  wire :fb_way_vld_in, width: 8
  wire :fb_way_vld, width: 8
  wire :mbid0, width: 4
  wire :mbid1, width: 4
  wire :mbid2, width: 4
  wire :mbid3, width: 4
  wire :mbid4, width: 4
  wire :mbid5, width: 4
  wire :mbid6, width: 4
  wire :mbid7, width: 4
  wire :fb_next_link_vld_in, width: 8
  wire :fb_next_link_vld, width: 8
  wire :fb_cerr, width: 8
  wire :fb_uerr, width: 8
  wire :fb_cerr_pend
  wire :fb_uerr_pend
  wire :fb_tecc_pend
  wire :fill_entry_num_c3, width: 8
  wire :fill_complete_c3, width: 8
  wire :fill_complete_c4, width: 8
  wire :fill_vld_c3
  wire :fb_count_en
  wire :fb_count_rst
  wire :fb_count_prev, width: 4
  wire :fb_count_plus1, width: 4
  wire :fb_count_minus1, width: 4
  wire :fb_count, width: 4
  wire :mbf_rqtyp_d2, width: 5
  wire :fb_set_valid_d2, width: 8
  wire :fb_stinst_d2
  wire :l2_bypass_mode_on_d1
  wire :mbctl_fbctl_fbid_d1, width: 3
  wire :mbctl_fbctl_way_d1, width: 4
  wire :mbctl_fbctl_way_vld_d1
  wire :dec_mb_fb_id_d1, width: 8
  wire :fb_hit_vec_c2, width: 8
  wire :imiss_ld64_fb_hit_c2
  wire :imiss_ld64_fb_hit_c3
  wire :dram_return_cnt, width: 2
  wire :dram_return_cnt_plus1, width: 2
  wire :dram_cnt_reset
  wire :dram_data_vld_r1
  wire :dram_rd_req_id_r1, width: 3
  wire :cas1_inst_c3
  wire :cas1_inst_c4
  wire :dram_count_state0
  wire :dram_count_state2
  wire :fb_hit_vec_c3, width: 8
  wire :fb_hit_vec_c4, width: 8
  wire :dec_rdreq_id_r0_d1, width: 8
  wire :dep_ptr_wr_en_c4
  wire :non_dep_mbf_insert_c4
  wire :dep_wr_ptr_c4, width: 8
  wire :non_dep_wr_ptr_c4, width: 8
  wire :mbf_entry_d2, width: 4
  wire :sel_def_mbid, width: 8
  wire :mbid0_in, width: 4
  wire :mbid1_in, width: 4
  wire :mbid2_in, width: 4
  wire :mbid3_in, width: 4
  wire :mbid4_in, width: 4
  wire :mbid5_in, width: 4
  wire :mbid6_in, width: 4
  wire :mbid7_in, width: 4
  wire :fb_l2_rd_ptr_in, width: 8
  wire :fb_l2_rd_ptr, width: 8
  wire :mux1_mbid_r1, width: 4
  wire :mux2_mbid_r1, width: 4
  wire :mux1_dep_mbid_c4, width: 4
  wire :mux2_dep_mbid_c4, width: 4
  wire :ready_ld_r0_d1
  wire :fill_entry_0to3_c4
  wire :fill_entry_num_c1, width: 8
  wire :fill_entry_num_c2, width: 8
  wire :pick_s0
  wire :pick_s1
  wire :pick_s2
  wire :pick_s3
  wire :pick_s0_quad0
  wire :pick_s1_quad0
  wire :pick_s2_quad0
  wire :pick_s3_quad0
  wire :pick_s0_quad1
  wire :pick_s1_quad1
  wire :pick_s2_quad1
  wire :pick_s3_quad1
  wire :pick_quad_s0
  wire :pick_quad_s1
  wire :pick_quad0_in, width: 4
  wire :pick_quad1_in, width: 4
  wire :pick_quad_in, width: 2
  wire :pick_quad0_sel, width: 4
  wire :pick_quad1_sel, width: 4
  wire :pick_quad_sel, width: 2
  wire :l2_pick_vec, width: 8
  wire :l2_pick
  wire :l2_pick_d1
  wire :l2_wait_in
  wire :l2_wait
  wire :init_pick_state
  wire :sel_l2st_lshift
  wire :sel_l2st_same
  wire :l2_rd_state_lshift, width: 4
  wire :l2_rd_state_in, width: 4
  wire :l2_rd_state, width: 4
  wire :sel_l2st_lshift_quad0
  wire :sel_l2st_same_quad0
  wire :l2_rd_state_lshift_quad0, width: 4
  wire :l2_rd_state_in_quad0, width: 4
  wire :l2_rd_state_quad0, width: 4
  wire :sel_l2st_lshift_quad1
  wire :sel_l2st_same_quad1
  wire :l2_rd_state_lshift_quad1, width: 4
  wire :l2_rd_state_in_quad1, width: 4
  wire :l2_rd_state_quad1, width: 4
  wire :enc_l2_rd_ptr, width: 3
  wire :mux1_way, width: 4
  wire :mux2_way, width: 4
  wire :fill_way, width: 4
  wire :sctag_scdata_fb_hit_c2
  wire :sel_c2_entry
  wire :fb_rd_entry_c2, width: 3
  wire :enc_hit_vec_c2, width: 3
  wire :enc_hit_vec_c3, width: 3
  wire :fill_entry_c2, width: 3
  wire :mecc_err_r3
  wire :secc_err_r3
  wire :fbctl_corr_err_c3
  wire :fbctl_corr_err_c4
  wire :fbctl_corr_err_c5
  wire :fbctl_corr_err_c6
  wire :fbctl_corr_err_c7
  wire :fbctl_uncorr_err_c3
  wire :fbctl_uncorr_err_c4
  wire :fbctl_uncorr_err_c5
  wire :fbctl_uncorr_err_c6
  wire :fbctl_uncorr_err_c7
  wire :dram_data_vld_r2
  wire :dram_data_vld_r3
  wire :dram_rd_req_id_r2, width: 3
  wire :dram_rd_req_id_r3, width: 3
  wire :fb_cerr_in, width: 8
  wire :fb_uerr_in, width: 8
  wire :fb_cerr_prev, width: 8
  wire :fb_uerr_prev, width: 8
  wire :fbctl_hit_c3
  wire :spc_rd_vld_c3
  wire :spc_rd_vld_c4
  wire :spc_rd_vld_c5
  wire :spc_rd_vld_c6
  wire :spc_rd_vld_c7
  wire :clear_err_c3, width: 8
  wire :spc_corr_err_c3
  wire :spc_corr_err_c4
  wire :spc_corr_err_c5
  wire :spc_corr_err_c6
  wire :spc_corr_err_c7
  wire :spc_uncorr_err_c3
  wire :spc_uncorr_err_c4
  wire :spc_uncorr_err_c5
  wire :spc_uncorr_err_c6
  wire :spc_uncorr_err_c7
  wire :fb_uerr_pend_set
  wire :fb_uerr_pend_reset
  wire :fb_uerr_pend_in
  wire :fb_cerr_pend_set
  wire :fb_cerr_pend_reset
  wire :fb_cerr_pend_in
  wire :fb_tecc_pend_set
  wire :fb_tecc_pend_reset
  wire :fb_tecc_pend_in
  wire :fbctl_hit_c2
  wire :fb_nofill_d2
  wire :no_fill_entry_dequeue_c3, width: 8
  wire :en_dequeue_c3
  wire :en_hit_dequeue_c2
  wire :ready_ld64_r0_d1
  wire :mbf_rsvd_d2
  wire :fb_nofill_rst
  wire :qual_hit_vec_c2
  wire :qual_hit_vec_c3
  wire :qual_hit_vec_c4
  wire :dep_wr_qual_c4, width: 8
  wire :fill_entry_c3, width: 3
  wire :sel_c2_fill_entry
  wire :sel_c3_fill_entry
  wire :sel_def_hit_entry_mux1
  wire :l2_dir_map_on_d1
  wire :dram_data_vld_r0_d1
  wire :dram_sctag_chunk_id_r0_d1, width: 2
  wire :dram_rd_req_id_r0_d1, width: 3
  wire :fbhit_cerr_err_c3
  wire :fbhit_uerr_err_c3
  wire :bsc_corr_err_c3
  wire :ld64_fb_hit_c3
  wire :wr8_inst_c3
  wire :wr8_inst_c4
  wire :dbb_rst_l
  wire :dec_fill_entry_c3, width: 8
  wire :cerr_ack_c4
  wire :uerr_ack_c4
  wire :inst_vld_c3
  wire :fbcerr0_d1
  wire :fbuerr0_d1
  wire :fill_complete_sel, width: 8
  wire :fill_complete_4to7_def
  wire :fill_complete_0to3_def
  wire :fb_l2_rd_ptr_sel, width: 8
  wire :way_mux1_def
  wire :way_mux2_def
  wire :rdreq_0to3_def
  wire :rdreq_4to7_def
  wire :dep_wr_ptr_c4_rst, width: 8
  wire :non_dep_wr_ptr_c4_rst, width: 8
  wire :fb_set_valid_d2_rst, width: 8
  wire :fb_tecc_pend_d1
  wire :rdma_inst_c2
  wire :fb_hit_off_c1_d1
  wire :fbctl_hit_c4
  wire :imiss_inst_c3
  wire :imiss_inst_c4
  wire :ld64_inst_c3
  wire :bsc_corr_err_c4
  wire :bsc_corr_err_c5
  wire :bsc_corr_err_c6
  wire :bsc_corr_err_c7
  wire :bsc_corr_err_c8
  wire :bsc_corr_err_c9
  wire :bsc_corr_err_c10
  wire :bsc_corr_err_c11
  wire :bsc_corr_err_c12
  wire :ld64_fb_hit_c4
  wire :ld64_fb_hit_c5
  wire :ld64_fb_hit_c6
  wire :ld64_fb_hit_c7
  wire :ld64_fb_hit_c8
  wire :ld64_fb_hit_c9
  wire :ld64_fb_hit_c10
  wire :ld64_fb_hit_c11
  wire :ld64_fb_hit_c12
  wire :reset_flop_si
  wire :ff_dram_pick_d1_si
  wire :ff_fbctl_mbctl_fbid_d2_q, width: 3
  wire :ff_fbctl_mbctl_fbid_d2_si, width: 3
  wire :ff_fill_vld_c3_si
  wire :ff_l2_bypass_mode_on_si
  wire :ff_l2_dir_map_on_d1_si
  wire :ff_rdma_inst_c2_si
  wire :ff_fb_set_valid_d2_q, width: 8
  wire :ff_fb_set_valid_d2_si, width: 8
  wire :ff_valid_bit_q, width: 8
  wire :ff_valid_bit_si, width: 8
  wire :mux_fb_count_dout, width: 4
  wire :mux_fb_count_sel1
  wire :ff_fb_count_q, width: 4
  wire :ff_fb_count_si, width: 4
  wire :ff_rqtyp_d2_q, width: 5
  wire :ff_rqtyp_d2_si, width: 5
  wire :ff_snp_d2_si
  wire :ff_stinst_0_en
  wire :ff_stinst_0_q
  wire :ff_stinst_0_si
  wire :ff_stinst_1_en
  wire :ff_stinst_1_q
  wire :ff_stinst_1_si
  wire :ff_stinst_2_en
  wire :ff_stinst_2_q
  wire :ff_stinst_2_si
  wire :ff_stinst_3_en
  wire :ff_stinst_3_q
  wire :ff_stinst_3_si
  wire :ff_stinst_4_en
  wire :ff_stinst_4_q
  wire :ff_stinst_4_si
  wire :ff_stinst_5_en
  wire :ff_stinst_5_q
  wire :ff_stinst_5_si
  wire :ff_stinst_6_en
  wire :ff_stinst_6_q
  wire :ff_stinst_6_si
  wire :ff_stinst_7_en
  wire :ff_stinst_7_q
  wire :ff_stinst_7_si
  wire :ff_nofill_0_en
  wire :ff_nofill_0_q
  wire :ff_nofill_0_si
  wire :ff_nofill_1_en
  wire :ff_nofill_1_q
  wire :ff_nofill_1_si
  wire :ff_nofill_2_en
  wire :ff_nofill_2_q
  wire :ff_nofill_2_si
  wire :ff_nofill_3_en
  wire :ff_nofill_3_q
  wire :ff_nofill_3_si
  wire :ff_nofill_4_en
  wire :ff_nofill_4_q
  wire :ff_nofill_4_si
  wire :ff_nofill_5_en
  wire :ff_nofill_5_q
  wire :ff_nofill_5_si
  wire :ff_nofill_6_en
  wire :ff_nofill_6_q
  wire :ff_nofill_6_si
  wire :ff_nofill_7_en
  wire :ff_nofill_7_q
  wire :ff_nofill_7_si
  wire :ff_fb_hit_off_c1_d1_si
  wire :ff_imiss_ld64_fb_hit_c3_si
  wire :ff_scdata_fb_hit_c3_si
  wire :ff_qual_hit_vec_c3_si
  wire :ff_qual_hit_vec_c4_si
  wire :ff_bypassed_q, width: 8
  wire :ff_bypassed_si, width: 8
  wire :ff_fill_entry_num_c2_q, width: 8
  wire :ff_fill_entry_num_c2_si, width: 8
  wire :ff_fill_entry_num_c3_q, width: 8
  wire :ff_fill_entry_num_c3_si, width: 8
  wire :ff_inst_vld_c3_si
  wire :ff_mbctl_fbctl_fbid_d1_q, width: 3
  wire :ff_mbctl_fbctl_fbid_d1_si, width: 3
  wire :ff_mbctl_fbctl_way_d1_q, width: 4
  wire :ff_mbctl_fbctl_way_d1_si, width: 4
  wire :ff_mbctl_fbctl_way_vld_d1_si
  wire :ff_way0_en
  wire :ff_way0_q, width: 4
  wire :ff_way0_si, width: 4
  wire :ff_way1_en
  wire :ff_way1_q, width: 4
  wire :ff_way1_si, width: 4
  wire :ff_way2_en
  wire :ff_way2_q, width: 4
  wire :ff_way2_si, width: 4
  wire :ff_way3_en
  wire :ff_way3_q, width: 4
  wire :ff_way3_si, width: 4
  wire :ff_way4_en
  wire :ff_way4_q, width: 4
  wire :ff_way4_si, width: 4
  wire :ff_way5_en
  wire :ff_way5_q, width: 4
  wire :ff_way5_si, width: 4
  wire :ff_way6_en
  wire :ff_way6_q, width: 4
  wire :ff_way6_si, width: 4
  wire :ff_way7_en
  wire :ff_way7_q, width: 4
  wire :ff_way7_si, width: 4
  wire :ff_way_vld_q, width: 8
  wire :ff_way_vld_si, width: 8
  wire :ff_data_vld_r0_d1_si
  wire :ff_data_vld_r1_si
  wire :ff_dram_sctag_chunk_id_r0_d1_q, width: 2
  wire :ff_dram_sctag_chunk_id_r0_d1_si, width: 2
  wire :ff_dram_sctag_chunk_id_r1_q, width: 2
  wire :ff_dram_sctag_chunk_id_r1_si, width: 2
  wire :ff_sctag_req_id_r0_d1_q, width: 3
  wire :ff_sctag_req_id_r0_d1_si, width: 3
  wire :ff_sctag_req_id_r1_q, width: 3
  wire :ff_sctag_req_id_r1_si, width: 3
  wire :ff_dram_cnt_q, width: 2
  wire :ff_dram_cnt_si, width: 2
  wire :mux1_rtn_mbid_dout, width: 4
  wire :mux1_rtn_mbid_sel0
  wire :mux1_rtn_mbid_sel1
  wire :mux1_rtn_mbid_sel2
  wire :mux2_rtn_mbid_dout, width: 4
  wire :mux2_rtn_mbid_sel0
  wire :mux2_rtn_mbid_sel1
  wire :mux2_rtn_mbid_sel2
  wire :mux3_rtn_mbid_dout, width: 4
  wire :mux3_rtn_mbid_sel0
  wire :mux3_rtn_mbid_sel1
  wire :ff_cas1_inst_c3_si
  wire :ff_cas1_inst_c4_si
  wire :ff_fb_hit_vec_c3_q, width: 8
  wire :ff_fb_hit_vec_c3_si, width: 8
  wire :ff_fb_hit_vec_c4_q, width: 8
  wire :ff_fb_hit_vec_c4_si, width: 8
  wire :ff_fb_l2_ready_q, width: 8
  wire :ff_fb_l2_ready_si, width: 8
  wire :ff_l2_pick_d1_si
  wire :ff_l2_wait_si
  wire :ff_l2_entry_px2_q, width: 3
  wire :ff_l2_entry_px2_si, width: 3
  wire :l2_way_mux1_dout, width: 4
  wire :l2_way_mux1_sel0
  wire :l2_way_mux1_sel1
  wire :l2_way_mux1_sel2
  wire :l2_way_mux1_sel3
  wire :l2_way_mux2_dout, width: 4
  wire :l2_way_mux2_sel0
  wire :l2_way_mux2_sel1
  wire :l2_way_mux2_sel2
  wire :l2_way_mux2_sel3
  wire :l2_way_mux_dout, width: 4
  wire :l2_way_mux_sel0
  wire :l2_way_mux_sel1
  wire :ff_l2_way_px2_q, width: 4
  wire :ff_l2_way_px2_si, width: 4
  wire :ff_mbf_entry_d2_q, width: 4
  wire :ff_mbf_entry_d2_si, width: 4
  wire :mux_mbid0_dout, width: 4
  wire :mux_mbid0_sel0
  wire :mux_mbid0_sel1
  wire :mux_mbid0_sel2
  wire :mux_mbid0_sel3
  wire :ff_mbid0_q, width: 4
  wire :ff_mbid0_si, width: 4
  wire :mux_mbid1_dout, width: 4
  wire :mux_mbid1_sel0
  wire :mux_mbid1_sel1
  wire :mux_mbid1_sel2
  wire :mux_mbid1_sel3
  wire :ff_mbid1_q, width: 4
  wire :ff_mbid1_si, width: 4
  wire :mux_mbid2_dout, width: 4
  wire :mux_mbid2_sel0
  wire :mux_mbid2_sel1
  wire :mux_mbid2_sel2
  wire :mux_mbid2_sel3
  wire :ff_mbid2_q, width: 4
  wire :ff_mbid2_si, width: 4
  wire :mux_mbid3_dout, width: 4
  wire :mux_mbid3_sel0
  wire :mux_mbid3_sel1
  wire :mux_mbid3_sel2
  wire :mux_mbid3_sel3
  wire :ff_mbid3_q, width: 4
  wire :ff_mbid3_si, width: 4
  wire :mux_mbid4_dout, width: 4
  wire :mux_mbid4_sel0
  wire :mux_mbid4_sel1
  wire :mux_mbid4_sel2
  wire :mux_mbid4_sel3
  wire :ff_mbid4_q, width: 4
  wire :ff_mbid4_si, width: 4
  wire :mux_mbid5_dout, width: 4
  wire :mux_mbid5_sel0
  wire :mux_mbid5_sel1
  wire :mux_mbid5_sel2
  wire :mux_mbid5_sel3
  wire :ff_mbid5_q, width: 4
  wire :ff_mbid5_si, width: 4
  wire :mux_mbid6_dout, width: 4
  wire :mux_mbid6_sel0
  wire :mux_mbid6_sel1
  wire :mux_mbid6_sel2
  wire :mux_mbid6_sel3
  wire :ff_mbid6_q, width: 4
  wire :ff_mbid6_si, width: 4
  wire :mux_mbid7_dout, width: 4
  wire :mux_mbid7_sel0
  wire :mux_mbid7_sel1
  wire :mux_mbid7_sel2
  wire :mux_mbid7_sel3
  wire :ff_mbid7_q, width: 4
  wire :ff_mbid7_si, width: 4
  wire :ff_fill_complete_c4_q, width: 8
  wire :ff_fill_complete_c4_si, width: 8
  wire :ff_fb_next_link_vld_q, width: 8
  wire :ff_fb_next_link_vld_si, width: 8
  wire :mux1_dep_mbid_dout, width: 4
  wire :mux1_dep_mbid_sel0
  wire :mux1_dep_mbid_sel1
  wire :mux1_dep_mbid_sel2
  wire :mux1_dep_mbid_sel3
  wire :mux2_dep_mbid_dout, width: 4
  wire :mux2_dep_mbid_sel0
  wire :mux2_dep_mbid_sel1
  wire :mux2_dep_mbid_sel2
  wire :mux2_dep_mbid_sel3
  wire :mux3_dep_mbid_dout, width: 4
  wire :mux3_dep_mbid_sel1
  wire :mux_fbwr_entry_c2_dout, width: 3
  wire :mux_fbwr_entry_c2_sel0
  wire :ff_enc_hit_vec_c3_q, width: 3
  wire :ff_enc_hit_vec_c3_si, width: 3
  wire :ff_fill_entry_c2_q, width: 3
  wire :ff_fill_entry_c2_si, width: 3
  wire :ff_fill_entry_c3_q, width: 3
  wire :ff_fill_entry_c3_si, width: 3
  wire :mux1_fb_entry_c2_dout, width: 3
  wire :mux2_fb_entry_c2_dout, width: 3
  wire :mux2_fb_entry_c2_sel1
  wire :mux_l2_rd_state_dout, width: 4
  wire :mux_l2_rd_state_in0, width: 4
  wire :ff_l2_rd_state_q, width: 4
  wire :ff_l2_rd_state_si, width: 4
  wire :mux_l2_rd_state_quad0_dout, width: 4
  wire :mux_l2_rd_state_quad0_in0, width: 4
  wire :ff_l2_rd_state_quad0_q, width: 4
  wire :ff_l2_rd_state_quad0_si, width: 4
  wire :mux_l2_rd_state_quad1_dout, width: 4
  wire :mux_l2_rd_state_quad1_in0, width: 4
  wire :ff_l2_rd_state_quad1_q, width: 4
  wire :ff_l2_rd_state_quad1_si, width: 4
  wire :ff_l2_rd_ptr_q, width: 8
  wire :ff_l2_rd_ptr_si, width: 8
  wire :ff_secc_err_r3_si
  wire :ff_mecc_err_r3_si
  wire :ff_data_vld_r2_si
  wire :ff_data_vld_r3_si
  wire :ff_dram_rd_req_id_r2_q, width: 3
  wire :ff_dram_rd_req_id_r2_si, width: 3
  wire :ff_dram_rd_req_id_r3_q, width: 3
  wire :ff_dram_rd_req_id_r3_si, width: 3
  wire :ff_wr8_inst_c3_si
  wire :ff_wr8_inst_c4_si
  wire :ff_fb_cerr_q, width: 8
  wire :ff_fb_cerr_si, width: 8
  wire :ff_fb_uerr_q, width: 8
  wire :ff_fb_uerr_si, width: 8
  wire :ff_fbctl_corr_err_c4_si
  wire :ff_fbctl_corr_err_c5_si
  wire :ff_fbctl_corr_err_c6_si
  wire :ff_fbctl_corr_err_c7_si
  wire :ff_fbctl_corr_err_c8_si
  wire :ff_fbctl_uncorr_err_c4_si
  wire :ff_fbctl_uncorr_err_c5_si
  wire :ff_fbctl_uncorr_err_c6_si
  wire :ff_fbctl_uncorr_err_c7_si
  wire :ff_fbctl_uncorr_err_c8_si
  wire :ff_fbctl_hit_c3_si
  wire :ff_fbctl_hit_c4_si
  wire :ff_imiss_inst_c3_si
  wire :ff_imiss_inst_c4_si
  wire :ff_ld64_inst_c3_si
  wire :ff_spc_rd_vld_c4_si
  wire :ff_spc_rd_vld_c5_si
  wire :ff_spc_rd_vld_c6_si
  wire :ff_spc_rd_vld_c7_si
  wire :ff_fbcerr0_d1_din
  wire :ff_fbcerr0_d1_si
  wire :ff_fbuerr0_d1_din
  wire :ff_fbuerr0_d1_si
  wire :ff_spc_corr_err_c4_si
  wire :ff_spc_corr_err_c5_si
  wire :ff_spc_corr_err_c6_si
  wire :ff_spc_corr_err_c7_si
  wire :ff_spc_uncorr_err_c4_si
  wire :ff_spc_uncorr_err_c5_si
  wire :ff_spc_uncorr_err_c6_si
  wire :ff_spc_uncorr_err_c7_si
  wire :ff_bsc_corr_err_c4_si
  wire :ff_bsc_corr_err_c5_si
  wire :ff_bsc_corr_err_c6_si
  wire :ff_bsc_corr_err_c7_si
  wire :ff_bsc_corr_err_c8_si
  wire :ff_bsc_corr_err_c9_si
  wire :ff_bsc_corr_err_c10_si
  wire :ff_bsc_corr_err_c11_si
  wire :ff_bsc_corr_err_c12_si
  wire :ff_ld64_fb_hit_c4_si
  wire :ff_ld64_fb_hit_c5_si
  wire :ff_ld64_fb_hit_c6_si
  wire :ff_ld64_fb_hit_c7_si
  wire :ff_ld64_fb_hit_c8_si
  wire :ff_ld64_fb_hit_c9_si
  wire :ff_ld64_fb_hit_c10_si
  wire :ff_ld64_fb_hit_c11_si
  wire :ff_ld64_fb_hit_c12_si
  wire :ff_dram_scb_mecc_err_d1_si
  wire :ff_dram_scb_secc_err_d1_si
  wire :ff_fb_uerr_pend_si
  wire :ff_fb_cerr_pend_si
  wire :ff_fb_tecc_pend_si
  wire :ff_fb_tecc_pend_d1_si
  wire :fb_wr_ptr_d1_0_0
  wire :fb_wr_ptr_d1_1_1
  wire :fb_wr_ptr_d1_2_2
  wire :fb_wr_ptr_d1_3_3
  wire :fb_wr_ptr_d1_4_4
  wire :fb_wr_ptr_d1_5_5
  wire :fb_wr_ptr_d1_6_6
  wire :fb_wr_ptr_d1_7_7
  wire :enc_wr_ptr_d1_0_0
  wire :enc_wr_ptr_d1_1_1
  wire :enc_wr_ptr_d1_2_2
  wire :dec_fill_entry_c3_0_0
  wire :dec_fill_entry_c3_7_1, width: 7
  wire :fill_complete_c3_0_0
  wire :fill_complete_c3_7_1, width: 7
  wire :fill_entry_num_c1_0_0
  wire :fill_entry_num_c1_1_1
  wire :fill_entry_num_c1_2_2
  wire :fill_entry_num_c1_3_3
  wire :fill_entry_num_c1_4_4
  wire :fill_entry_num_c1_5_5
  wire :fill_entry_num_c1_6_6
  wire :fill_entry_num_c1_7_7
  wire :dec_mb_fb_id_d1_0_0
  wire :dec_mb_fb_id_d1_1_1
  wire :dec_mb_fb_id_d1_2_2
  wire :dec_mb_fb_id_d1_3_3
  wire :dec_mb_fb_id_d1_4_4
  wire :dec_mb_fb_id_d1_5_5
  wire :dec_mb_fb_id_d1_6_6
  wire :dec_mb_fb_id_d1_7_7
  wire :dec_rdreq_id_r0_d1_0_0
  wire :dec_rdreq_id_r0_d1_1_1
  wire :dec_rdreq_id_r0_d1_2_2
  wire :dec_rdreq_id_r0_d1_3_3
  wire :dec_rdreq_id_r0_d1_4_4
  wire :dec_rdreq_id_r0_d1_5_5
  wire :dec_rdreq_id_r0_d1_6_6
  wire :dec_rdreq_id_r0_d1_7_7
  wire :fb_l2_ready_in_0_0
  wire :fb_l2_ready_in_7_1, width: 7
  wire :l2_pick_vec_0_0
  wire :l2_pick_vec_7_1, width: 7
  wire :enc_l2_rd_ptr_0_0
  wire :enc_l2_rd_ptr_1_1
  wire :enc_l2_rd_ptr_2_2
  wire :fb_l2_rd_ptr_sel_0_0
  wire :fb_l2_rd_ptr_sel_1_1
  wire :fb_l2_rd_ptr_sel_2_2
  wire :fb_l2_rd_ptr_sel_3_3
  wire :fb_l2_rd_ptr_sel_4_4
  wire :fb_l2_rd_ptr_sel_5_5
  wire :fb_l2_rd_ptr_sel_6_6
  wire :fb_l2_rd_ptr_sel_7_7
  wire :fill_complete_sel_0_0
  wire :fill_complete_sel_1_1
  wire :fill_complete_sel_2_2
  wire :fill_complete_sel_3_3
  wire :fill_complete_sel_4_4
  wire :fill_complete_sel_5_5
  wire :fill_complete_sel_6_6
  wire :fill_complete_sel_7_7
  wire :enc_hit_vec_c2_0_0
  wire :enc_hit_vec_c2_1_1
  wire :enc_hit_vec_c2_2_2
  wire :pick_quad_in_0_0
  wire :pick_quad_in_1_1
  wire :pick_quad0_sel_0_0
  wire :pick_quad0_sel_1_1
  wire :pick_quad0_sel_2_2
  wire :pick_quad0_sel_3_3
  wire :pick_quad1_sel_0_0
  wire :pick_quad1_sel_1_1
  wire :pick_quad1_sel_2_2
  wire :pick_quad1_sel_3_3
  wire :pick_quad_sel_0_0
  wire :pick_quad_sel_1_1
  wire :fb_l2_rd_ptr_in_3_0, width: 4
  wire :fb_l2_rd_ptr_in_7_4, width: 4
  wire :fb_cerr_in_0_0
  wire :fb_cerr_in_1_1
  wire :fb_cerr_in_2_2
  wire :fb_cerr_in_3_3
  wire :fb_cerr_in_4_4
  wire :fb_cerr_in_5_5
  wire :fb_cerr_in_6_6
  wire :fb_cerr_in_7_7
  wire :fb_uerr_in_0_0
  wire :fb_uerr_in_1_1
  wire :fb_uerr_in_2_2
  wire :fb_uerr_in_3_3
  wire :fb_uerr_in_4_4
  wire :fb_uerr_in_5_5
  wire :fb_uerr_in_6_6
  wire :fb_uerr_in_7_7

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_dram_pick_d1, DffS0, SIZE: 1
  port :mbctl_fbctl_dram_pick => [:ff_dram_pick_d1, :din]
  port :rclk => [:ff_dram_pick_d1, :clk]
  port [:ff_dram_pick_d1, :q] => :dram_pick_d1
  port :se => [:ff_dram_pick_d1, :se]
  port :ff_dram_pick_d1_si => [:ff_dram_pick_d1, :si]

  instance :ff_fbctl_mbctl_fbid_d2, DffS67, SIZE: 3
  port :enc_wr_ptr_d1 => [:ff_fbctl_mbctl_fbid_d2, :din]
  port :rclk => [:ff_fbctl_mbctl_fbid_d2, :clk]
  port [:ff_fbctl_mbctl_fbid_d2, :q] => :ff_fbctl_mbctl_fbid_d2_q
  port :se => [:ff_fbctl_mbctl_fbid_d2, :se]
  port :ff_fbctl_mbctl_fbid_d2_si => [:ff_fbctl_mbctl_fbid_d2, :si]

  instance :ff_fill_vld_c3, DffS0, SIZE: 1
  port :arbctl_fill_vld_c2 => [:ff_fill_vld_c3, :din]
  port :rclk => [:ff_fill_vld_c3, :clk]
  port [:ff_fill_vld_c3, :q] => :fill_vld_c3
  port :se => [:ff_fill_vld_c3, :se]
  port :ff_fill_vld_c3_si => [:ff_fill_vld_c3, :si]

  instance :ff_l2_bypass_mode_on, DffS0, SIZE: 1
  port :l2_bypass_mode_on => [:ff_l2_bypass_mode_on, :din]
  port :rclk => [:ff_l2_bypass_mode_on, :clk]
  port [:ff_l2_bypass_mode_on, :q] => :l2_bypass_mode_on_d1
  port :se => [:ff_l2_bypass_mode_on, :se]
  port :ff_l2_bypass_mode_on_si => [:ff_l2_bypass_mode_on, :si]

  instance :ff_l2_dir_map_on_d1, DffS0, SIZE: 1
  port :l2_dir_map_on => [:ff_l2_dir_map_on_d1, :din]
  port :rclk => [:ff_l2_dir_map_on_d1, :clk]
  port [:ff_l2_dir_map_on_d1, :q] => :l2_dir_map_on_d1
  port :se => [:ff_l2_dir_map_on_d1, :se]
  port :ff_l2_dir_map_on_d1_si => [:ff_l2_dir_map_on_d1, :si]

  instance :ff_rdma_inst_c2, DffS0, SIZE: 1
  port :arbdp_rdma_inst_c1 => [:ff_rdma_inst_c2, :din]
  port :rclk => [:ff_rdma_inst_c2, :clk]
  port [:ff_rdma_inst_c2, :q] => :rdma_inst_c2
  port :se => [:ff_rdma_inst_c2, :se]
  port :ff_rdma_inst_c2_si => [:ff_rdma_inst_c2, :si]

  instance :ff_fb_set_valid_d2, DffS99, SIZE: 8
  port :fb_set_valid => [:ff_fb_set_valid_d2, :din]
  port :rclk => [:ff_fb_set_valid_d2, :clk]
  port [:ff_fb_set_valid_d2, :q] => :ff_fb_set_valid_d2_q
  port :se => [:ff_fb_set_valid_d2, :se]
  port :ff_fb_set_valid_d2_si => [:ff_fb_set_valid_d2, :si]

  instance :ff_valid_bit, DffrlS116, SIZE: 8
  port :fb_valid_prev => [:ff_valid_bit, :din]
  port :rclk => [:ff_valid_bit, :clk]
  port :dbb_rst_l => [:ff_valid_bit, :rst_l]
  port [:ff_valid_bit, :q] => :ff_valid_bit_q
  port :se => [:ff_valid_bit, :se]
  port :ff_valid_bit_si => [:ff_valid_bit, :si]

  instance :mux_fb_count, Mux2ds94, SIZE: 4
  port [:mux_fb_count, :dout] => :mux_fb_count_dout
  port :fb_count_plus1 => [:mux_fb_count, :in0]
  port :fb_count_minus1 => [:mux_fb_count, :in1]
  port :dram_pick_d1 => [:mux_fb_count, :sel0]
  port :mux_fb_count_sel1 => [:mux_fb_count, :sel1]

  instance :ff_fb_count, DffreS, SIZE: 4
  port :fb_count_prev => [:ff_fb_count, :din]
  port :fb_count_rst => [:ff_fb_count, :rst]
  port :fb_count_en => [:ff_fb_count, :en]
  port :rclk => [:ff_fb_count, :clk]
  port [:ff_fb_count, :q] => :ff_fb_count_q
  port :se => [:ff_fb_count, :se]
  port :ff_fb_count_si => [:ff_fb_count, :si]

  instance :ff_rqtyp_d2, DffS101, SIZE: 5
  port :mbdata_fbctl_rqtyp_d1 => [:ff_rqtyp_d2, :din]
  port :rclk => [:ff_rqtyp_d2, :clk]
  port [:ff_rqtyp_d2, :q] => :ff_rqtyp_d2_q
  port :se => [:ff_rqtyp_d2, :se]
  port :ff_rqtyp_d2_si => [:ff_rqtyp_d2, :si]

  instance :ff_snp_d2, DffS0, SIZE: 1
  port :mbdata_fbctl_rsvd_d1 => [:ff_snp_d2, :din]
  port :rclk => [:ff_snp_d2, :clk]
  port [:ff_snp_d2, :q] => :mbf_rsvd_d2
  port :se => [:ff_snp_d2, :se]
  port :ff_snp_d2_si => [:ff_snp_d2, :si]

  instance :ff_stinst_0, DffeS113, SIZE: 1
  port :fb_stinst_d2 => [:ff_stinst_0, :din]
  port :ff_stinst_0_en => [:ff_stinst_0, :en]
  port :rclk => [:ff_stinst_0, :clk]
  port [:ff_stinst_0, :q] => :ff_stinst_0_q
  port :se => [:ff_stinst_0, :se]
  port :ff_stinst_0_si => [:ff_stinst_0, :si]

  instance :ff_stinst_1, DffeS113, SIZE: 1
  port :fb_stinst_d2 => [:ff_stinst_1, :din]
  port :ff_stinst_1_en => [:ff_stinst_1, :en]
  port :rclk => [:ff_stinst_1, :clk]
  port [:ff_stinst_1, :q] => :ff_stinst_1_q
  port :se => [:ff_stinst_1, :se]
  port :ff_stinst_1_si => [:ff_stinst_1, :si]

  instance :ff_stinst_2, DffeS113, SIZE: 1
  port :fb_stinst_d2 => [:ff_stinst_2, :din]
  port :ff_stinst_2_en => [:ff_stinst_2, :en]
  port :rclk => [:ff_stinst_2, :clk]
  port [:ff_stinst_2, :q] => :ff_stinst_2_q
  port :se => [:ff_stinst_2, :se]
  port :ff_stinst_2_si => [:ff_stinst_2, :si]

  instance :ff_stinst_3, DffeS113, SIZE: 1
  port :fb_stinst_d2 => [:ff_stinst_3, :din]
  port :ff_stinst_3_en => [:ff_stinst_3, :en]
  port :rclk => [:ff_stinst_3, :clk]
  port [:ff_stinst_3, :q] => :ff_stinst_3_q
  port :se => [:ff_stinst_3, :se]
  port :ff_stinst_3_si => [:ff_stinst_3, :si]

  instance :ff_stinst_4, DffeS113, SIZE: 1
  port :fb_stinst_d2 => [:ff_stinst_4, :din]
  port :ff_stinst_4_en => [:ff_stinst_4, :en]
  port :rclk => [:ff_stinst_4, :clk]
  port [:ff_stinst_4, :q] => :ff_stinst_4_q
  port :se => [:ff_stinst_4, :se]
  port :ff_stinst_4_si => [:ff_stinst_4, :si]

  instance :ff_stinst_5, DffeS113, SIZE: 1
  port :fb_stinst_d2 => [:ff_stinst_5, :din]
  port :ff_stinst_5_en => [:ff_stinst_5, :en]
  port :rclk => [:ff_stinst_5, :clk]
  port [:ff_stinst_5, :q] => :ff_stinst_5_q
  port :se => [:ff_stinst_5, :se]
  port :ff_stinst_5_si => [:ff_stinst_5, :si]

  instance :ff_stinst_6, DffeS113, SIZE: 1
  port :fb_stinst_d2 => [:ff_stinst_6, :din]
  port :ff_stinst_6_en => [:ff_stinst_6, :en]
  port :rclk => [:ff_stinst_6, :clk]
  port [:ff_stinst_6, :q] => :ff_stinst_6_q
  port :se => [:ff_stinst_6, :se]
  port :ff_stinst_6_si => [:ff_stinst_6, :si]

  instance :ff_stinst_7, DffeS113, SIZE: 1
  port :fb_stinst_d2 => [:ff_stinst_7, :din]
  port :ff_stinst_7_en => [:ff_stinst_7, :en]
  port :rclk => [:ff_stinst_7, :clk]
  port [:ff_stinst_7, :q] => :ff_stinst_7_q
  port :se => [:ff_stinst_7, :se]
  port :ff_stinst_7_si => [:ff_stinst_7, :si]

  instance :ff_nofill_0, DffreS107, SIZE: 1
  port :fb_nofill_d2 => [:ff_nofill_0, :din]
  port :fb_nofill_rst => [:ff_nofill_0, :rst]
  port :ff_nofill_0_en => [:ff_nofill_0, :en]
  port :rclk => [:ff_nofill_0, :clk]
  port [:ff_nofill_0, :q] => :ff_nofill_0_q
  port :se => [:ff_nofill_0, :se]
  port :ff_nofill_0_si => [:ff_nofill_0, :si]

  instance :ff_nofill_1, DffreS107, SIZE: 1
  port :fb_nofill_d2 => [:ff_nofill_1, :din]
  port :fb_nofill_rst => [:ff_nofill_1, :rst]
  port :ff_nofill_1_en => [:ff_nofill_1, :en]
  port :rclk => [:ff_nofill_1, :clk]
  port [:ff_nofill_1, :q] => :ff_nofill_1_q
  port :se => [:ff_nofill_1, :se]
  port :ff_nofill_1_si => [:ff_nofill_1, :si]

  instance :ff_nofill_2, DffreS107, SIZE: 1
  port :fb_nofill_d2 => [:ff_nofill_2, :din]
  port :fb_nofill_rst => [:ff_nofill_2, :rst]
  port :ff_nofill_2_en => [:ff_nofill_2, :en]
  port :rclk => [:ff_nofill_2, :clk]
  port [:ff_nofill_2, :q] => :ff_nofill_2_q
  port :se => [:ff_nofill_2, :se]
  port :ff_nofill_2_si => [:ff_nofill_2, :si]

  instance :ff_nofill_3, DffreS107, SIZE: 1
  port :fb_nofill_d2 => [:ff_nofill_3, :din]
  port :fb_nofill_rst => [:ff_nofill_3, :rst]
  port :ff_nofill_3_en => [:ff_nofill_3, :en]
  port :rclk => [:ff_nofill_3, :clk]
  port [:ff_nofill_3, :q] => :ff_nofill_3_q
  port :se => [:ff_nofill_3, :se]
  port :ff_nofill_3_si => [:ff_nofill_3, :si]

  instance :ff_nofill_4, DffreS107, SIZE: 1
  port :fb_nofill_d2 => [:ff_nofill_4, :din]
  port :fb_nofill_rst => [:ff_nofill_4, :rst]
  port :ff_nofill_4_en => [:ff_nofill_4, :en]
  port :rclk => [:ff_nofill_4, :clk]
  port [:ff_nofill_4, :q] => :ff_nofill_4_q
  port :se => [:ff_nofill_4, :se]
  port :ff_nofill_4_si => [:ff_nofill_4, :si]

  instance :ff_nofill_5, DffreS107, SIZE: 1
  port :fb_nofill_d2 => [:ff_nofill_5, :din]
  port :fb_nofill_rst => [:ff_nofill_5, :rst]
  port :ff_nofill_5_en => [:ff_nofill_5, :en]
  port :rclk => [:ff_nofill_5, :clk]
  port [:ff_nofill_5, :q] => :ff_nofill_5_q
  port :se => [:ff_nofill_5, :se]
  port :ff_nofill_5_si => [:ff_nofill_5, :si]

  instance :ff_nofill_6, DffreS107, SIZE: 1
  port :fb_nofill_d2 => [:ff_nofill_6, :din]
  port :fb_nofill_rst => [:ff_nofill_6, :rst]
  port :ff_nofill_6_en => [:ff_nofill_6, :en]
  port :rclk => [:ff_nofill_6, :clk]
  port [:ff_nofill_6, :q] => :ff_nofill_6_q
  port :se => [:ff_nofill_6, :se]
  port :ff_nofill_6_si => [:ff_nofill_6, :si]

  instance :ff_nofill_7, DffreS107, SIZE: 1
  port :fb_nofill_d2 => [:ff_nofill_7, :din]
  port :fb_nofill_rst => [:ff_nofill_7, :rst]
  port :ff_nofill_7_en => [:ff_nofill_7, :en]
  port :rclk => [:ff_nofill_7, :clk]
  port [:ff_nofill_7, :q] => :ff_nofill_7_q
  port :se => [:ff_nofill_7, :se]
  port :ff_nofill_7_si => [:ff_nofill_7, :si]

  instance :ff_fb_hit_off_c1_d1, DffS0, SIZE: 1
  port :arbctl_fbctl_hit_off_c1 => [:ff_fb_hit_off_c1_d1, :din]
  port :rclk => [:ff_fb_hit_off_c1_d1, :clk]
  port [:ff_fb_hit_off_c1_d1, :q] => :fb_hit_off_c1_d1
  port :se => [:ff_fb_hit_off_c1_d1, :se]
  port :ff_fb_hit_off_c1_d1_si => [:ff_fb_hit_off_c1_d1, :si]

  instance :ff_imiss_ld64_fb_hit_c3, DffS0, SIZE: 1
  port :imiss_ld64_fb_hit_c2 => [:ff_imiss_ld64_fb_hit_c3, :din]
  port :rclk => [:ff_imiss_ld64_fb_hit_c3, :clk]
  port [:ff_imiss_ld64_fb_hit_c3, :q] => :imiss_ld64_fb_hit_c3
  port :se => [:ff_imiss_ld64_fb_hit_c3, :se]
  port :ff_imiss_ld64_fb_hit_c3_si => [:ff_imiss_ld64_fb_hit_c3, :si]

  instance :ff_scdata_fb_hit_c3, DffS0, SIZE: 1
  port :sctag_scdata_fb_hit_c2 => [:ff_scdata_fb_hit_c3, :din]
  port :rclk => [:ff_scdata_fb_hit_c3, :clk]
  port [:ff_scdata_fb_hit_c3, :q] => :scdata_fb_hit_c3
  port :se => [:ff_scdata_fb_hit_c3, :se]
  port :ff_scdata_fb_hit_c3_si => [:ff_scdata_fb_hit_c3, :si]

  instance :ff_qual_hit_vec_c3, DffS0, SIZE: 1
  port :qual_hit_vec_c2 => [:ff_qual_hit_vec_c3, :din]
  port :rclk => [:ff_qual_hit_vec_c3, :clk]
  port [:ff_qual_hit_vec_c3, :q] => :qual_hit_vec_c3
  port :se => [:ff_qual_hit_vec_c3, :se]
  port :ff_qual_hit_vec_c3_si => [:ff_qual_hit_vec_c3, :si]

  instance :ff_qual_hit_vec_c4, DffS0, SIZE: 1
  port :qual_hit_vec_c3 => [:ff_qual_hit_vec_c4, :din]
  port :rclk => [:ff_qual_hit_vec_c4, :clk]
  port [:ff_qual_hit_vec_c4, :q] => :qual_hit_vec_c4
  port :se => [:ff_qual_hit_vec_c4, :se]
  port :ff_qual_hit_vec_c4_si => [:ff_qual_hit_vec_c4, :si]

  instance :ff_bypassed, DffrlS116, SIZE: 8
  port :fb_bypassed_in => [:ff_bypassed, :din]
  port :rclk => [:ff_bypassed, :clk]
  port :dbb_rst_l => [:ff_bypassed, :rst_l]
  port [:ff_bypassed, :q] => :ff_bypassed_q
  port :se => [:ff_bypassed, :se]
  port :ff_bypassed_si => [:ff_bypassed, :si]

  instance :ff_fill_entry_num_c2, DffS99, SIZE: 8
  port :fill_entry_num_c1 => [:ff_fill_entry_num_c2, :din]
  port :rclk => [:ff_fill_entry_num_c2, :clk]
  port [:ff_fill_entry_num_c2, :q] => :ff_fill_entry_num_c2_q
  port :se => [:ff_fill_entry_num_c2, :se]
  port :ff_fill_entry_num_c2_si => [:ff_fill_entry_num_c2, :si]

  instance :ff_fill_entry_num_c3, DffS99, SIZE: 8
  port :fill_entry_num_c2 => [:ff_fill_entry_num_c3, :din]
  port :rclk => [:ff_fill_entry_num_c3, :clk]
  port [:ff_fill_entry_num_c3, :q] => :ff_fill_entry_num_c3_q
  port :se => [:ff_fill_entry_num_c3, :se]
  port :ff_fill_entry_num_c3_si => [:ff_fill_entry_num_c3, :si]

  instance :ff_inst_vld_c3, DffS0, SIZE: 1
  port :arbctl_fbctl_inst_vld_c2 => [:ff_inst_vld_c3, :din]
  port :rclk => [:ff_inst_vld_c3, :clk]
  port [:ff_inst_vld_c3, :q] => :inst_vld_c3
  port :se => [:ff_inst_vld_c3, :se]
  port :ff_inst_vld_c3_si => [:ff_inst_vld_c3, :si]

  instance :ff_mbctl_fbctl_fbid_d1, DffS67, SIZE: 3
  port :mbctl_fbctl_fbid => [:ff_mbctl_fbctl_fbid_d1, :din]
  port :rclk => [:ff_mbctl_fbctl_fbid_d1, :clk]
  port [:ff_mbctl_fbctl_fbid_d1, :q] => :ff_mbctl_fbctl_fbid_d1_q
  port :se => [:ff_mbctl_fbctl_fbid_d1, :se]
  port :ff_mbctl_fbctl_fbid_d1_si => [:ff_mbctl_fbctl_fbid_d1, :si]

  instance :ff_mbctl_fbctl_way_d1, DffS73, SIZE: 4
  port :mbctl_fbctl_way => [:ff_mbctl_fbctl_way_d1, :din]
  port :rclk => [:ff_mbctl_fbctl_way_d1, :clk]
  port [:ff_mbctl_fbctl_way_d1, :q] => :ff_mbctl_fbctl_way_d1_q
  port :se => [:ff_mbctl_fbctl_way_d1, :se]
  port :ff_mbctl_fbctl_way_d1_si => [:ff_mbctl_fbctl_way_d1, :si]

  instance :ff_mbctl_fbctl_way_vld_d1, DffS0, SIZE: 1
  port :mbctl_fbctl_way_fbid_vld => [:ff_mbctl_fbctl_way_vld_d1, :din]
  port :rclk => [:ff_mbctl_fbctl_way_vld_d1, :clk]
  port [:ff_mbctl_fbctl_way_vld_d1, :q] => :mbctl_fbctl_way_vld_d1
  port :se => [:ff_mbctl_fbctl_way_vld_d1, :se]
  port :ff_mbctl_fbctl_way_vld_d1_si => [:ff_mbctl_fbctl_way_vld_d1, :si]

  instance :ff_way0, DffeS, SIZE: 4
  port :mbctl_fbctl_way_d1 => [:ff_way0, :din]
  port :ff_way0_en => [:ff_way0, :en]
  port :rclk => [:ff_way0, :clk]
  port [:ff_way0, :q] => :ff_way0_q
  port :se => [:ff_way0, :se]
  port :ff_way0_si => [:ff_way0, :si]

  instance :ff_way1, DffeS, SIZE: 4
  port :mbctl_fbctl_way_d1 => [:ff_way1, :din]
  port :ff_way1_en => [:ff_way1, :en]
  port :rclk => [:ff_way1, :clk]
  port [:ff_way1, :q] => :ff_way1_q
  port :se => [:ff_way1, :se]
  port :ff_way1_si => [:ff_way1, :si]

  instance :ff_way2, DffeS, SIZE: 4
  port :mbctl_fbctl_way_d1 => [:ff_way2, :din]
  port :ff_way2_en => [:ff_way2, :en]
  port :rclk => [:ff_way2, :clk]
  port [:ff_way2, :q] => :ff_way2_q
  port :se => [:ff_way2, :se]
  port :ff_way2_si => [:ff_way2, :si]

  instance :ff_way3, DffeS, SIZE: 4
  port :mbctl_fbctl_way_d1 => [:ff_way3, :din]
  port :ff_way3_en => [:ff_way3, :en]
  port :rclk => [:ff_way3, :clk]
  port [:ff_way3, :q] => :ff_way3_q
  port :se => [:ff_way3, :se]
  port :ff_way3_si => [:ff_way3, :si]

  instance :ff_way4, DffeS, SIZE: 4
  port :mbctl_fbctl_way_d1 => [:ff_way4, :din]
  port :ff_way4_en => [:ff_way4, :en]
  port :rclk => [:ff_way4, :clk]
  port [:ff_way4, :q] => :ff_way4_q
  port :se => [:ff_way4, :se]
  port :ff_way4_si => [:ff_way4, :si]

  instance :ff_way5, DffeS, SIZE: 4
  port :mbctl_fbctl_way_d1 => [:ff_way5, :din]
  port :ff_way5_en => [:ff_way5, :en]
  port :rclk => [:ff_way5, :clk]
  port [:ff_way5, :q] => :ff_way5_q
  port :se => [:ff_way5, :se]
  port :ff_way5_si => [:ff_way5, :si]

  instance :ff_way6, DffeS, SIZE: 4
  port :mbctl_fbctl_way_d1 => [:ff_way6, :din]
  port :ff_way6_en => [:ff_way6, :en]
  port :rclk => [:ff_way6, :clk]
  port [:ff_way6, :q] => :ff_way6_q
  port :se => [:ff_way6, :se]
  port :ff_way6_si => [:ff_way6, :si]

  instance :ff_way7, DffeS, SIZE: 4
  port :mbctl_fbctl_way_d1 => [:ff_way7, :din]
  port :ff_way7_en => [:ff_way7, :en]
  port :rclk => [:ff_way7, :clk]
  port [:ff_way7, :q] => :ff_way7_q
  port :se => [:ff_way7, :se]
  port :ff_way7_si => [:ff_way7, :si]

  instance :ff_way_vld, DffrlS116, SIZE: 8
  port :fb_way_vld_in => [:ff_way_vld, :din]
  port :rclk => [:ff_way_vld, :clk]
  port :dbb_rst_l => [:ff_way_vld, :rst_l]
  port [:ff_way_vld, :q] => :ff_way_vld_q
  port :se => [:ff_way_vld, :se]
  port :ff_way_vld_si => [:ff_way_vld, :si]

  instance :ff_data_vld_r0_d1, DffS0, SIZE: 1
  port :dram_sctag_data_vld_r0 => [:ff_data_vld_r0_d1, :din]
  port :rclk => [:ff_data_vld_r0_d1, :clk]
  port [:ff_data_vld_r0_d1, :q] => :dram_data_vld_r0_d1
  port :se => [:ff_data_vld_r0_d1, :se]
  port :ff_data_vld_r0_d1_si => [:ff_data_vld_r0_d1, :si]

  instance :ff_data_vld_r1, DffS0, SIZE: 1
  port :dram_data_vld_r0_d1 => [:ff_data_vld_r1, :din]
  port :rclk => [:ff_data_vld_r1, :clk]
  port [:ff_data_vld_r1, :q] => :dram_data_vld_r1
  port :se => [:ff_data_vld_r1, :se]
  port :ff_data_vld_r1_si => [:ff_data_vld_r1, :si]

  instance :ff_dram_sctag_chunk_id_r0_d1, DffS76, SIZE: 2
  port :dram_sctag_chunk_id_r0 => [:ff_dram_sctag_chunk_id_r0_d1, :din]
  port :rclk => [:ff_dram_sctag_chunk_id_r0_d1, :clk]
  port [:ff_dram_sctag_chunk_id_r0_d1, :q] => :ff_dram_sctag_chunk_id_r0_d1_q
  port :se => [:ff_dram_sctag_chunk_id_r0_d1, :se]
  port :ff_dram_sctag_chunk_id_r0_d1_si => [:ff_dram_sctag_chunk_id_r0_d1, :si]

  instance :ff_dram_sctag_chunk_id_r1, DffS76, SIZE: 2
  port :dram_sctag_chunk_id_r0_d1 => [:ff_dram_sctag_chunk_id_r1, :din]
  port :rclk => [:ff_dram_sctag_chunk_id_r1, :clk]
  port [:ff_dram_sctag_chunk_id_r1, :q] => :ff_dram_sctag_chunk_id_r1_q
  port :se => [:ff_dram_sctag_chunk_id_r1, :se]
  port :ff_dram_sctag_chunk_id_r1_si => [:ff_dram_sctag_chunk_id_r1, :si]

  instance :ff_sctag_req_id_r0_d1, DffS67, SIZE: 3
  port :dram_sctag_rd_req_id_r0 => [:ff_sctag_req_id_r0_d1, :din]
  port :rclk => [:ff_sctag_req_id_r0_d1, :clk]
  port [:ff_sctag_req_id_r0_d1, :q] => :ff_sctag_req_id_r0_d1_q
  port :se => [:ff_sctag_req_id_r0_d1, :se]
  port :ff_sctag_req_id_r0_d1_si => [:ff_sctag_req_id_r0_d1, :si]

  instance :ff_sctag_req_id_r1, DffS67, SIZE: 3
  port :dram_rd_req_id_r0_d1 => [:ff_sctag_req_id_r1, :din]
  port :rclk => [:ff_sctag_req_id_r1, :clk]
  port [:ff_sctag_req_id_r1, :q] => :ff_sctag_req_id_r1_q
  port :se => [:ff_sctag_req_id_r1, :se]
  port :ff_sctag_req_id_r1_si => [:ff_sctag_req_id_r1, :si]

  instance :ff_dram_cnt, DffreS117, SIZE: 2
  port :dram_return_cnt_plus1 => [:ff_dram_cnt, :din]
  port :dram_cnt_reset => [:ff_dram_cnt, :rst]
  port :dram_data_vld_r0_d1 => [:ff_dram_cnt, :en]
  port :rclk => [:ff_dram_cnt, :clk]
  port [:ff_dram_cnt, :q] => :ff_dram_cnt_q
  port :se => [:ff_dram_cnt, :se]
  port :ff_dram_cnt_si => [:ff_dram_cnt, :si]

  instance :mux1_rtn_mbid, Mux4ds112, SIZE: 4
  port [:mux1_rtn_mbid, :dout] => :mux1_rtn_mbid_dout
  port :mbid0 => [:mux1_rtn_mbid, :in0]
  port :mbid1 => [:mux1_rtn_mbid, :in1]
  port :mbid2 => [:mux1_rtn_mbid, :in2]
  port :mbid3 => [:mux1_rtn_mbid, :in3]
  port :mux1_rtn_mbid_sel0 => [:mux1_rtn_mbid, :sel0]
  port :mux1_rtn_mbid_sel1 => [:mux1_rtn_mbid, :sel1]
  port :mux1_rtn_mbid_sel2 => [:mux1_rtn_mbid, :sel2]
  port :rdreq_0to3_def => [:mux1_rtn_mbid, :sel3]

  instance :mux2_rtn_mbid, Mux4ds112, SIZE: 4
  port [:mux2_rtn_mbid, :dout] => :mux2_rtn_mbid_dout
  port :mbid4 => [:mux2_rtn_mbid, :in0]
  port :mbid5 => [:mux2_rtn_mbid, :in1]
  port :mbid6 => [:mux2_rtn_mbid, :in2]
  port :mbid7 => [:mux2_rtn_mbid, :in3]
  port :mux2_rtn_mbid_sel0 => [:mux2_rtn_mbid, :sel0]
  port :mux2_rtn_mbid_sel1 => [:mux2_rtn_mbid, :sel1]
  port :mux2_rtn_mbid_sel2 => [:mux2_rtn_mbid, :sel2]
  port :rdreq_4to7_def => [:mux2_rtn_mbid, :sel3]

  instance :mux3_rtn_mbid, Mux2ds94, SIZE: 4
  port [:mux3_rtn_mbid, :dout] => :mux3_rtn_mbid_dout
  port :mux1_mbid_r1 => [:mux3_rtn_mbid, :in0]
  port :mux2_mbid_r1 => [:mux3_rtn_mbid, :in1]
  port :mux3_rtn_mbid_sel0 => [:mux3_rtn_mbid, :sel0]
  port :mux3_rtn_mbid_sel1 => [:mux3_rtn_mbid, :sel1]

  instance :ff_cas1_inst_c3, DffS0, SIZE: 1
  port :decdp_cas1_inst_c2 => [:ff_cas1_inst_c3, :din]
  port :rclk => [:ff_cas1_inst_c3, :clk]
  port [:ff_cas1_inst_c3, :q] => :cas1_inst_c3
  port :se => [:ff_cas1_inst_c3, :se]
  port :ff_cas1_inst_c3_si => [:ff_cas1_inst_c3, :si]

  instance :ff_cas1_inst_c4, DffS0, SIZE: 1
  port :cas1_inst_c3 => [:ff_cas1_inst_c4, :din]
  port :rclk => [:ff_cas1_inst_c4, :clk]
  port [:ff_cas1_inst_c4, :q] => :cas1_inst_c4
  port :se => [:ff_cas1_inst_c4, :se]
  port :ff_cas1_inst_c4_si => [:ff_cas1_inst_c4, :si]

  instance :ff_fb_hit_vec_c3, DffS99, SIZE: 8
  port :fb_hit_vec_c2 => [:ff_fb_hit_vec_c3, :din]
  port :rclk => [:ff_fb_hit_vec_c3, :clk]
  port [:ff_fb_hit_vec_c3, :q] => :ff_fb_hit_vec_c3_q
  port :se => [:ff_fb_hit_vec_c3, :se]
  port :ff_fb_hit_vec_c3_si => [:ff_fb_hit_vec_c3, :si]

  instance :ff_fb_hit_vec_c4, DffS99, SIZE: 8
  port :fb_hit_vec_c3 => [:ff_fb_hit_vec_c4, :din]
  port :rclk => [:ff_fb_hit_vec_c4, :clk]
  port [:ff_fb_hit_vec_c4, :q] => :ff_fb_hit_vec_c4_q
  port :se => [:ff_fb_hit_vec_c4, :se]
  port :ff_fb_hit_vec_c4_si => [:ff_fb_hit_vec_c4, :si]

  instance :ff_fb_l2_ready, DffrlS116, SIZE: 8
  port :fb_l2_ready_in => [:ff_fb_l2_ready, :din]
  port :rclk => [:ff_fb_l2_ready, :clk]
  port :dbb_rst_l => [:ff_fb_l2_ready, :rst_l]
  port [:ff_fb_l2_ready, :q] => :ff_fb_l2_ready_q
  port :se => [:ff_fb_l2_ready, :se]
  port :ff_fb_l2_ready_si => [:ff_fb_l2_ready, :si]

  instance :ff_l2_pick_d1, DffS0, SIZE: 1
  port :l2_pick => [:ff_l2_pick_d1, :din]
  port :rclk => [:ff_l2_pick_d1, :clk]
  port [:ff_l2_pick_d1, :q] => :l2_pick_d1
  port :se => [:ff_l2_pick_d1, :se]
  port :ff_l2_pick_d1_si => [:ff_l2_pick_d1, :si]

  instance :ff_l2_wait, DffrlS, SIZE: 1
  port :l2_wait_in => [:ff_l2_wait, :din]
  port :rclk => [:ff_l2_wait, :clk]
  port :dbb_rst_l => [:ff_l2_wait, :rst_l]
  port [:ff_l2_wait, :q] => :l2_wait
  port :se => [:ff_l2_wait, :se]
  port :ff_l2_wait_si => [:ff_l2_wait, :si]

  instance :ff_l2_entry_px2, DffeS114, SIZE: 3
  port :enc_l2_rd_ptr => [:ff_l2_entry_px2, :din]
  port :l2_pick_d1 => [:ff_l2_entry_px2, :en]
  port :rclk => [:ff_l2_entry_px2, :clk]
  port [:ff_l2_entry_px2, :q] => :ff_l2_entry_px2_q
  port :se => [:ff_l2_entry_px2, :se]
  port :ff_l2_entry_px2_si => [:ff_l2_entry_px2, :si]

  instance :l2_way_mux1, Mux4ds112, SIZE: 4
  port [:l2_way_mux1, :dout] => :l2_way_mux1_dout
  port :way0 => [:l2_way_mux1, :in0]
  port :way1 => [:l2_way_mux1, :in1]
  port :way2 => [:l2_way_mux1, :in2]
  port :way3 => [:l2_way_mux1, :in3]
  port :l2_way_mux1_sel0 => [:l2_way_mux1, :sel0]
  port :l2_way_mux1_sel1 => [:l2_way_mux1, :sel1]
  port :l2_way_mux1_sel2 => [:l2_way_mux1, :sel2]
  port :l2_way_mux1_sel3 => [:l2_way_mux1, :sel3]

  instance :l2_way_mux2, Mux4ds112, SIZE: 4
  port [:l2_way_mux2, :dout] => :l2_way_mux2_dout
  port :way4 => [:l2_way_mux2, :in0]
  port :way5 => [:l2_way_mux2, :in1]
  port :way6 => [:l2_way_mux2, :in2]
  port :way7 => [:l2_way_mux2, :in3]
  port :l2_way_mux2_sel0 => [:l2_way_mux2, :sel0]
  port :l2_way_mux2_sel1 => [:l2_way_mux2, :sel1]
  port :l2_way_mux2_sel2 => [:l2_way_mux2, :sel2]
  port :l2_way_mux2_sel3 => [:l2_way_mux2, :sel3]

  instance :l2_way_mux, Mux2ds94, SIZE: 4
  port [:l2_way_mux, :dout] => :l2_way_mux_dout
  port :mux2_way => [:l2_way_mux, :in0]
  port :mux1_way => [:l2_way_mux, :in1]
  port :l2_way_mux_sel0 => [:l2_way_mux, :sel0]
  port :l2_way_mux_sel1 => [:l2_way_mux, :sel1]

  instance :ff_l2_way_px2, DffeS, SIZE: 4
  port :fill_way => [:ff_l2_way_px2, :din]
  port :l2_pick_d1 => [:ff_l2_way_px2, :en]
  port :rclk => [:ff_l2_way_px2, :clk]
  port [:ff_l2_way_px2, :q] => :ff_l2_way_px2_q
  port :se => [:ff_l2_way_px2, :se]
  port :ff_l2_way_px2_si => [:ff_l2_way_px2, :si]

  instance :ff_mbf_entry_d2, DffS73, SIZE: 4
  port :mbdata_fbctl_mbf_entry => [:ff_mbf_entry_d2, :din]
  port :rclk => [:ff_mbf_entry_d2, :clk]
  port [:ff_mbf_entry_d2, :q] => :ff_mbf_entry_d2_q
  port :se => [:ff_mbf_entry_d2, :se]
  port :ff_mbf_entry_d2_si => [:ff_mbf_entry_d2, :si]

  instance :mux_mbid0, Mux4ds112, SIZE: 4
  port [:mux_mbid0, :dout] => :mux_mbid0_dout
  port :mbctl_fbctl_next_link_c4 => [:mux_mbid0, :in0]
  port :mbf_entry_d2 => [:mux_mbid0, :in1]
  port :mbf_insert_mbid_c4 => [:mux_mbid0, :in2]
  port :mbid0 => [:mux_mbid0, :in3]
  port :mux_mbid0_sel0 => [:mux_mbid0, :sel0]
  port :mux_mbid0_sel1 => [:mux_mbid0, :sel1]
  port :mux_mbid0_sel2 => [:mux_mbid0, :sel2]
  port :mux_mbid0_sel3 => [:mux_mbid0, :sel3]

  instance :ff_mbid0, DffS73, SIZE: 4
  port :mbid0_in => [:ff_mbid0, :din]
  port :rclk => [:ff_mbid0, :clk]
  port [:ff_mbid0, :q] => :ff_mbid0_q
  port :se => [:ff_mbid0, :se]
  port :ff_mbid0_si => [:ff_mbid0, :si]

  instance :mux_mbid1, Mux4ds112, SIZE: 4
  port [:mux_mbid1, :dout] => :mux_mbid1_dout
  port :mbctl_fbctl_next_link_c4 => [:mux_mbid1, :in0]
  port :mbf_entry_d2 => [:mux_mbid1, :in1]
  port :mbf_insert_mbid_c4 => [:mux_mbid1, :in2]
  port :mbid1 => [:mux_mbid1, :in3]
  port :mux_mbid1_sel0 => [:mux_mbid1, :sel0]
  port :mux_mbid1_sel1 => [:mux_mbid1, :sel1]
  port :mux_mbid1_sel2 => [:mux_mbid1, :sel2]
  port :mux_mbid1_sel3 => [:mux_mbid1, :sel3]

  instance :ff_mbid1, DffS73, SIZE: 4
  port :mbid1_in => [:ff_mbid1, :din]
  port :rclk => [:ff_mbid1, :clk]
  port [:ff_mbid1, :q] => :ff_mbid1_q
  port :se => [:ff_mbid1, :se]
  port :ff_mbid1_si => [:ff_mbid1, :si]

  instance :mux_mbid2, Mux4ds112, SIZE: 4
  port [:mux_mbid2, :dout] => :mux_mbid2_dout
  port :mbctl_fbctl_next_link_c4 => [:mux_mbid2, :in0]
  port :mbf_entry_d2 => [:mux_mbid2, :in1]
  port :mbf_insert_mbid_c4 => [:mux_mbid2, :in2]
  port :mbid2 => [:mux_mbid2, :in3]
  port :mux_mbid2_sel0 => [:mux_mbid2, :sel0]
  port :mux_mbid2_sel1 => [:mux_mbid2, :sel1]
  port :mux_mbid2_sel2 => [:mux_mbid2, :sel2]
  port :mux_mbid2_sel3 => [:mux_mbid2, :sel3]

  instance :ff_mbid2, DffS73, SIZE: 4
  port :mbid2_in => [:ff_mbid2, :din]
  port :rclk => [:ff_mbid2, :clk]
  port [:ff_mbid2, :q] => :ff_mbid2_q
  port :se => [:ff_mbid2, :se]
  port :ff_mbid2_si => [:ff_mbid2, :si]

  instance :mux_mbid3, Mux4ds112, SIZE: 4
  port [:mux_mbid3, :dout] => :mux_mbid3_dout
  port :mbctl_fbctl_next_link_c4 => [:mux_mbid3, :in0]
  port :mbf_entry_d2 => [:mux_mbid3, :in1]
  port :mbf_insert_mbid_c4 => [:mux_mbid3, :in2]
  port :mbid3 => [:mux_mbid3, :in3]
  port :mux_mbid3_sel0 => [:mux_mbid3, :sel0]
  port :mux_mbid3_sel1 => [:mux_mbid3, :sel1]
  port :mux_mbid3_sel2 => [:mux_mbid3, :sel2]
  port :mux_mbid3_sel3 => [:mux_mbid3, :sel3]

  instance :ff_mbid3, DffS73, SIZE: 4
  port :mbid3_in => [:ff_mbid3, :din]
  port :rclk => [:ff_mbid3, :clk]
  port [:ff_mbid3, :q] => :ff_mbid3_q
  port :se => [:ff_mbid3, :se]
  port :ff_mbid3_si => [:ff_mbid3, :si]

  instance :mux_mbid4, Mux4ds112, SIZE: 4
  port [:mux_mbid4, :dout] => :mux_mbid4_dout
  port :mbctl_fbctl_next_link_c4 => [:mux_mbid4, :in0]
  port :mbf_entry_d2 => [:mux_mbid4, :in1]
  port :mbf_insert_mbid_c4 => [:mux_mbid4, :in2]
  port :mbid4 => [:mux_mbid4, :in3]
  port :mux_mbid4_sel0 => [:mux_mbid4, :sel0]
  port :mux_mbid4_sel1 => [:mux_mbid4, :sel1]
  port :mux_mbid4_sel2 => [:mux_mbid4, :sel2]
  port :mux_mbid4_sel3 => [:mux_mbid4, :sel3]

  instance :ff_mbid4, DffS73, SIZE: 4
  port :mbid4_in => [:ff_mbid4, :din]
  port :rclk => [:ff_mbid4, :clk]
  port [:ff_mbid4, :q] => :ff_mbid4_q
  port :se => [:ff_mbid4, :se]
  port :ff_mbid4_si => [:ff_mbid4, :si]

  instance :mux_mbid5, Mux4ds112, SIZE: 4
  port [:mux_mbid5, :dout] => :mux_mbid5_dout
  port :mbctl_fbctl_next_link_c4 => [:mux_mbid5, :in0]
  port :mbf_entry_d2 => [:mux_mbid5, :in1]
  port :mbf_insert_mbid_c4 => [:mux_mbid5, :in2]
  port :mbid5 => [:mux_mbid5, :in3]
  port :mux_mbid5_sel0 => [:mux_mbid5, :sel0]
  port :mux_mbid5_sel1 => [:mux_mbid5, :sel1]
  port :mux_mbid5_sel2 => [:mux_mbid5, :sel2]
  port :mux_mbid5_sel3 => [:mux_mbid5, :sel3]

  instance :ff_mbid5, DffS73, SIZE: 4
  port :mbid5_in => [:ff_mbid5, :din]
  port :rclk => [:ff_mbid5, :clk]
  port [:ff_mbid5, :q] => :ff_mbid5_q
  port :se => [:ff_mbid5, :se]
  port :ff_mbid5_si => [:ff_mbid5, :si]

  instance :mux_mbid6, Mux4ds112, SIZE: 4
  port [:mux_mbid6, :dout] => :mux_mbid6_dout
  port :mbctl_fbctl_next_link_c4 => [:mux_mbid6, :in0]
  port :mbf_entry_d2 => [:mux_mbid6, :in1]
  port :mbf_insert_mbid_c4 => [:mux_mbid6, :in2]
  port :mbid6 => [:mux_mbid6, :in3]
  port :mux_mbid6_sel0 => [:mux_mbid6, :sel0]
  port :mux_mbid6_sel1 => [:mux_mbid6, :sel1]
  port :mux_mbid6_sel2 => [:mux_mbid6, :sel2]
  port :mux_mbid6_sel3 => [:mux_mbid6, :sel3]

  instance :ff_mbid6, DffS73, SIZE: 4
  port :mbid6_in => [:ff_mbid6, :din]
  port :rclk => [:ff_mbid6, :clk]
  port [:ff_mbid6, :q] => :ff_mbid6_q
  port :se => [:ff_mbid6, :se]
  port :ff_mbid6_si => [:ff_mbid6, :si]

  instance :mux_mbid7, Mux4ds112, SIZE: 4
  port [:mux_mbid7, :dout] => :mux_mbid7_dout
  port :mbctl_fbctl_next_link_c4 => [:mux_mbid7, :in0]
  port :mbf_entry_d2 => [:mux_mbid7, :in1]
  port :mbf_insert_mbid_c4 => [:mux_mbid7, :in2]
  port :mbid7 => [:mux_mbid7, :in3]
  port :mux_mbid7_sel0 => [:mux_mbid7, :sel0]
  port :mux_mbid7_sel1 => [:mux_mbid7, :sel1]
  port :mux_mbid7_sel2 => [:mux_mbid7, :sel2]
  port :mux_mbid7_sel3 => [:mux_mbid7, :sel3]

  instance :ff_mbid7, DffS73, SIZE: 4
  port :mbid7_in => [:ff_mbid7, :din]
  port :rclk => [:ff_mbid7, :clk]
  port [:ff_mbid7, :q] => :ff_mbid7_q
  port :se => [:ff_mbid7, :se]
  port :ff_mbid7_si => [:ff_mbid7, :si]

  instance :ff_fill_complete_c4, DffS99, SIZE: 8
  port :fill_complete_c3 => [:ff_fill_complete_c4, :din]
  port :rclk => [:ff_fill_complete_c4, :clk]
  port [:ff_fill_complete_c4, :q] => :ff_fill_complete_c4_q
  port :se => [:ff_fill_complete_c4, :se]
  port :ff_fill_complete_c4_si => [:ff_fill_complete_c4, :si]

  instance :ff_fb_next_link_vld, DffrlS116, SIZE: 8
  port :fb_next_link_vld_in => [:ff_fb_next_link_vld, :din]
  port :rclk => [:ff_fb_next_link_vld, :clk]
  port :dbb_rst_l => [:ff_fb_next_link_vld, :rst_l]
  port [:ff_fb_next_link_vld, :q] => :ff_fb_next_link_vld_q
  port :se => [:ff_fb_next_link_vld, :se]
  port :ff_fb_next_link_vld_si => [:ff_fb_next_link_vld, :si]

  instance :mux1_dep_mbid, Mux4ds112, SIZE: 4
  port [:mux1_dep_mbid, :dout] => :mux1_dep_mbid_dout
  port :mbid0 => [:mux1_dep_mbid, :in0]
  port :mbid1 => [:mux1_dep_mbid, :in1]
  port :mbid2 => [:mux1_dep_mbid, :in2]
  port :mbid3 => [:mux1_dep_mbid, :in3]
  port :mux1_dep_mbid_sel0 => [:mux1_dep_mbid, :sel0]
  port :mux1_dep_mbid_sel1 => [:mux1_dep_mbid, :sel1]
  port :mux1_dep_mbid_sel2 => [:mux1_dep_mbid, :sel2]
  port :mux1_dep_mbid_sel3 => [:mux1_dep_mbid, :sel3]

  instance :mux2_dep_mbid, Mux4ds112, SIZE: 4
  port [:mux2_dep_mbid, :dout] => :mux2_dep_mbid_dout
  port :mbid4 => [:mux2_dep_mbid, :in0]
  port :mbid5 => [:mux2_dep_mbid, :in1]
  port :mbid6 => [:mux2_dep_mbid, :in2]
  port :mbid7 => [:mux2_dep_mbid, :in3]
  port :mux2_dep_mbid_sel0 => [:mux2_dep_mbid, :sel0]
  port :mux2_dep_mbid_sel1 => [:mux2_dep_mbid, :sel1]
  port :mux2_dep_mbid_sel2 => [:mux2_dep_mbid, :sel2]
  port :mux2_dep_mbid_sel3 => [:mux2_dep_mbid, :sel3]

  instance :mux3_dep_mbid, Mux2ds94, SIZE: 4
  port [:mux3_dep_mbid, :dout] => :mux3_dep_mbid_dout
  port :mux1_dep_mbid_c4 => [:mux3_dep_mbid, :in0]
  port :mux2_dep_mbid_c4 => [:mux3_dep_mbid, :in1]
  port :fill_entry_0to3_c4 => [:mux3_dep_mbid, :sel0]
  port :mux3_dep_mbid_sel1 => [:mux3_dep_mbid, :sel1]

  instance :mux_fbwr_entry_c2, Mux2ds91, SIZE: 3
  port [:mux_fbwr_entry_c2, :dout] => :mux_fbwr_entry_c2_dout
  port :enc_hit_vec_c2 => [:mux_fbwr_entry_c2, :in0]
  port :dram_rd_req_id_r1 => [:mux_fbwr_entry_c2, :in1]
  port :mux_fbwr_entry_c2_sel0 => [:mux_fbwr_entry_c2, :sel0]
  port :dram_sctag_data_vld_r1 => [:mux_fbwr_entry_c2, :sel1]

  instance :ff_enc_hit_vec_c3, DffS67, SIZE: 3
  port :enc_hit_vec_c2 => [:ff_enc_hit_vec_c3, :din]
  port :rclk => [:ff_enc_hit_vec_c3, :clk]
  port [:ff_enc_hit_vec_c3, :q] => :ff_enc_hit_vec_c3_q
  port :se => [:ff_enc_hit_vec_c3, :se]
  port :ff_enc_hit_vec_c3_si => [:ff_enc_hit_vec_c3, :si]

  instance :ff_fill_entry_c2, DffS67, SIZE: 3
  port :arbdp_inst_mb_entry_c1 => [:ff_fill_entry_c2, :din]
  port :rclk => [:ff_fill_entry_c2, :clk]
  port [:ff_fill_entry_c2, :q] => :ff_fill_entry_c2_q
  port :se => [:ff_fill_entry_c2, :se]
  port :ff_fill_entry_c2_si => [:ff_fill_entry_c2, :si]

  instance :ff_fill_entry_c3, DffS67, SIZE: 3
  port :fill_entry_c2 => [:ff_fill_entry_c3, :din]
  port :rclk => [:ff_fill_entry_c3, :clk]
  port [:ff_fill_entry_c3, :q] => :ff_fill_entry_c3_q
  port :se => [:ff_fill_entry_c3, :se]
  port :ff_fill_entry_c3_si => [:ff_fill_entry_c3, :si]

  instance :mux1_fb_entry_c2, Mux3ds93, SIZE: 3
  port [:mux1_fb_entry_c2, :dout] => :mux1_fb_entry_c2_dout
  port :fill_entry_c2 => [:mux1_fb_entry_c2, :in0]
  port :fill_entry_c3 => [:mux1_fb_entry_c2, :in1]
  port :enc_hit_vec_c3 => [:mux1_fb_entry_c2, :in2]
  port :sel_c2_fill_entry => [:mux1_fb_entry_c2, :sel0]
  port :sel_c3_fill_entry => [:mux1_fb_entry_c2, :sel1]
  port :sel_def_hit_entry_mux1 => [:mux1_fb_entry_c2, :sel2]

  instance :mux2_fb_entry_c2, Mux2ds91, SIZE: 3
  port [:mux2_fb_entry_c2, :dout] => :mux2_fb_entry_c2_dout
  port :enc_hit_vec_c2 => [:mux2_fb_entry_c2, :in0]
  port :fb_rd_entry_c2 => [:mux2_fb_entry_c2, :in1]
  port :sel_c2_entry => [:mux2_fb_entry_c2, :sel0]
  port :mux2_fb_entry_c2_sel1 => [:mux2_fb_entry_c2, :sel1]

  instance :mux_l2_rd_state, Mux3ds92, SIZE: 4
  port [:mux_l2_rd_state, :dout] => :mux_l2_rd_state_dout
  port :mux_l2_rd_state_in0 => [:mux_l2_rd_state, :in0]
  port :l2_rd_state_lshift => [:mux_l2_rd_state, :in1]
  port :l2_rd_state => [:mux_l2_rd_state, :in2]
  port :init_pick_state => [:mux_l2_rd_state, :sel0]
  port :sel_l2st_lshift => [:mux_l2_rd_state, :sel1]
  port :sel_l2st_same => [:mux_l2_rd_state, :sel2]

  instance :ff_l2_rd_state, DffS73, SIZE: 4
  port :l2_rd_state_in => [:ff_l2_rd_state, :din]
  port :rclk => [:ff_l2_rd_state, :clk]
  port [:ff_l2_rd_state, :q] => :ff_l2_rd_state_q
  port :se => [:ff_l2_rd_state, :se]
  port :ff_l2_rd_state_si => [:ff_l2_rd_state, :si]

  instance :mux_l2_rd_state_quad0, Mux3ds92, SIZE: 4
  port [:mux_l2_rd_state_quad0, :dout] => :mux_l2_rd_state_quad0_dout
  port :mux_l2_rd_state_quad0_in0 => [:mux_l2_rd_state_quad0, :in0]
  port :l2_rd_state_lshift_quad0 => [:mux_l2_rd_state_quad0, :in1]
  port :l2_rd_state_quad0 => [:mux_l2_rd_state_quad0, :in2]
  port :init_pick_state => [:mux_l2_rd_state_quad0, :sel0]
  port :sel_l2st_lshift_quad0 => [:mux_l2_rd_state_quad0, :sel1]
  port :sel_l2st_same_quad0 => [:mux_l2_rd_state_quad0, :sel2]

  instance :ff_l2_rd_state_quad0, DffS73, SIZE: 4
  port :l2_rd_state_in_quad0 => [:ff_l2_rd_state_quad0, :din]
  port :rclk => [:ff_l2_rd_state_quad0, :clk]
  port [:ff_l2_rd_state_quad0, :q] => :ff_l2_rd_state_quad0_q
  port :se => [:ff_l2_rd_state_quad0, :se]
  port :ff_l2_rd_state_quad0_si => [:ff_l2_rd_state_quad0, :si]

  instance :mux_l2_rd_state_quad1, Mux3ds92, SIZE: 4
  port [:mux_l2_rd_state_quad1, :dout] => :mux_l2_rd_state_quad1_dout
  port :mux_l2_rd_state_quad1_in0 => [:mux_l2_rd_state_quad1, :in0]
  port :l2_rd_state_lshift_quad1 => [:mux_l2_rd_state_quad1, :in1]
  port :l2_rd_state_quad1 => [:mux_l2_rd_state_quad1, :in2]
  port :init_pick_state => [:mux_l2_rd_state_quad1, :sel0]
  port :sel_l2st_lshift_quad1 => [:mux_l2_rd_state_quad1, :sel1]
  port :sel_l2st_same_quad1 => [:mux_l2_rd_state_quad1, :sel2]

  instance :ff_l2_rd_state_quad1, DffS73, SIZE: 4
  port :l2_rd_state_in_quad1 => [:ff_l2_rd_state_quad1, :din]
  port :rclk => [:ff_l2_rd_state_quad1, :clk]
  port [:ff_l2_rd_state_quad1, :q] => :ff_l2_rd_state_quad1_q
  port :se => [:ff_l2_rd_state_quad1, :se]
  port :ff_l2_rd_state_quad1_si => [:ff_l2_rd_state_quad1, :si]

  instance :ff_l2_rd_ptr, DffS99, SIZE: 8
  port :fb_l2_rd_ptr_in => [:ff_l2_rd_ptr, :din]
  port :rclk => [:ff_l2_rd_ptr, :clk]
  port [:ff_l2_rd_ptr, :q] => :ff_l2_rd_ptr_q
  port :se => [:ff_l2_rd_ptr, :se]
  port :ff_l2_rd_ptr_si => [:ff_l2_rd_ptr, :si]

  instance :ff_secc_err_r3, DffS0, SIZE: 1
  port :dram_sctag_secc_err_r2 => [:ff_secc_err_r3, :din]
  port :rclk => [:ff_secc_err_r3, :clk]
  port [:ff_secc_err_r3, :q] => :secc_err_r3
  port :se => [:ff_secc_err_r3, :se]
  port :ff_secc_err_r3_si => [:ff_secc_err_r3, :si]

  instance :ff_mecc_err_r3, DffS0, SIZE: 1
  port :dram_sctag_mecc_err_r2 => [:ff_mecc_err_r3, :din]
  port :rclk => [:ff_mecc_err_r3, :clk]
  port [:ff_mecc_err_r3, :q] => :mecc_err_r3
  port :se => [:ff_mecc_err_r3, :se]
  port :ff_mecc_err_r3_si => [:ff_mecc_err_r3, :si]

  instance :ff_data_vld_r2, DffS0, SIZE: 1
  port :dram_data_vld_r1 => [:ff_data_vld_r2, :din]
  port :rclk => [:ff_data_vld_r2, :clk]
  port [:ff_data_vld_r2, :q] => :dram_data_vld_r2
  port :se => [:ff_data_vld_r2, :se]
  port :ff_data_vld_r2_si => [:ff_data_vld_r2, :si]

  instance :ff_data_vld_r3, DffS0, SIZE: 1
  port :dram_data_vld_r2 => [:ff_data_vld_r3, :din]
  port :rclk => [:ff_data_vld_r3, :clk]
  port [:ff_data_vld_r3, :q] => :dram_data_vld_r3
  port :se => [:ff_data_vld_r3, :se]
  port :ff_data_vld_r3_si => [:ff_data_vld_r3, :si]

  instance :ff_dram_rd_req_id_r2, DffS67, SIZE: 3
  port :dram_rd_req_id_r1 => [:ff_dram_rd_req_id_r2, :din]
  port :rclk => [:ff_dram_rd_req_id_r2, :clk]
  port [:ff_dram_rd_req_id_r2, :q] => :ff_dram_rd_req_id_r2_q
  port :se => [:ff_dram_rd_req_id_r2, :se]
  port :ff_dram_rd_req_id_r2_si => [:ff_dram_rd_req_id_r2, :si]

  instance :ff_dram_rd_req_id_r3, DffS67, SIZE: 3
  port :dram_rd_req_id_r2 => [:ff_dram_rd_req_id_r3, :din]
  port :rclk => [:ff_dram_rd_req_id_r3, :clk]
  port [:ff_dram_rd_req_id_r3, :q] => :ff_dram_rd_req_id_r3_q
  port :se => [:ff_dram_rd_req_id_r3, :se]
  port :ff_dram_rd_req_id_r3_si => [:ff_dram_rd_req_id_r3, :si]

  instance :ff_wr8_inst_c3, DffS0, SIZE: 1
  port :decdp_wr8_inst_c2 => [:ff_wr8_inst_c3, :din]
  port :rclk => [:ff_wr8_inst_c3, :clk]
  port [:ff_wr8_inst_c3, :q] => :wr8_inst_c3
  port :se => [:ff_wr8_inst_c3, :se]
  port :ff_wr8_inst_c3_si => [:ff_wr8_inst_c3, :si]

  instance :ff_wr8_inst_c4, DffS0, SIZE: 1
  port :wr8_inst_c3 => [:ff_wr8_inst_c4, :din]
  port :rclk => [:ff_wr8_inst_c4, :clk]
  port [:ff_wr8_inst_c4, :q] => :wr8_inst_c4
  port :se => [:ff_wr8_inst_c4, :se]
  port :ff_wr8_inst_c4_si => [:ff_wr8_inst_c4, :si]

  instance :ff_fb_cerr, DffrlS116, SIZE: 8
  port :fb_cerr_prev => [:ff_fb_cerr, :din]
  port :rclk => [:ff_fb_cerr, :clk]
  port :dbb_rst_l => [:ff_fb_cerr, :rst_l]
  port [:ff_fb_cerr, :q] => :ff_fb_cerr_q
  port :se => [:ff_fb_cerr, :se]
  port :ff_fb_cerr_si => [:ff_fb_cerr, :si]

  instance :ff_fb_uerr, DffrlS116, SIZE: 8
  port :fb_uerr_prev => [:ff_fb_uerr, :din]
  port :rclk => [:ff_fb_uerr, :clk]
  port :dbb_rst_l => [:ff_fb_uerr, :rst_l]
  port [:ff_fb_uerr, :q] => :ff_fb_uerr_q
  port :se => [:ff_fb_uerr, :se]
  port :ff_fb_uerr_si => [:ff_fb_uerr, :si]

  instance :ff_fbctl_corr_err_c4, DffS0, SIZE: 1
  port :fbctl_corr_err_c3 => [:ff_fbctl_corr_err_c4, :din]
  port :rclk => [:ff_fbctl_corr_err_c4, :clk]
  port [:ff_fbctl_corr_err_c4, :q] => :fbctl_corr_err_c4
  port :se => [:ff_fbctl_corr_err_c4, :se]
  port :ff_fbctl_corr_err_c4_si => [:ff_fbctl_corr_err_c4, :si]

  instance :ff_fbctl_corr_err_c5, DffS0, SIZE: 1
  port :fbctl_corr_err_c4 => [:ff_fbctl_corr_err_c5, :din]
  port :rclk => [:ff_fbctl_corr_err_c5, :clk]
  port [:ff_fbctl_corr_err_c5, :q] => :fbctl_corr_err_c5
  port :se => [:ff_fbctl_corr_err_c5, :se]
  port :ff_fbctl_corr_err_c5_si => [:ff_fbctl_corr_err_c5, :si]

  instance :ff_fbctl_corr_err_c6, DffS0, SIZE: 1
  port :fbctl_corr_err_c5 => [:ff_fbctl_corr_err_c6, :din]
  port :rclk => [:ff_fbctl_corr_err_c6, :clk]
  port [:ff_fbctl_corr_err_c6, :q] => :fbctl_corr_err_c6
  port :se => [:ff_fbctl_corr_err_c6, :se]
  port :ff_fbctl_corr_err_c6_si => [:ff_fbctl_corr_err_c6, :si]

  instance :ff_fbctl_corr_err_c7, DffS0, SIZE: 1
  port :fbctl_corr_err_c6 => [:ff_fbctl_corr_err_c7, :din]
  port :rclk => [:ff_fbctl_corr_err_c7, :clk]
  port [:ff_fbctl_corr_err_c7, :q] => :fbctl_corr_err_c7
  port :se => [:ff_fbctl_corr_err_c7, :se]
  port :ff_fbctl_corr_err_c7_si => [:ff_fbctl_corr_err_c7, :si]

  instance :ff_fbctl_corr_err_c8, DffS0, SIZE: 1
  port :fbctl_corr_err_c7 => [:ff_fbctl_corr_err_c8, :din]
  port :rclk => [:ff_fbctl_corr_err_c8, :clk]
  port [:ff_fbctl_corr_err_c8, :q] => :fbctl_corr_err_c8
  port :se => [:ff_fbctl_corr_err_c8, :se]
  port :ff_fbctl_corr_err_c8_si => [:ff_fbctl_corr_err_c8, :si]

  instance :ff_fbctl_uncorr_err_c4, DffS0, SIZE: 1
  port :fbctl_uncorr_err_c3 => [:ff_fbctl_uncorr_err_c4, :din]
  port :rclk => [:ff_fbctl_uncorr_err_c4, :clk]
  port [:ff_fbctl_uncorr_err_c4, :q] => :fbctl_uncorr_err_c4
  port :se => [:ff_fbctl_uncorr_err_c4, :se]
  port :ff_fbctl_uncorr_err_c4_si => [:ff_fbctl_uncorr_err_c4, :si]

  instance :ff_fbctl_uncorr_err_c5, DffS0, SIZE: 1
  port :fbctl_uncorr_err_c4 => [:ff_fbctl_uncorr_err_c5, :din]
  port :rclk => [:ff_fbctl_uncorr_err_c5, :clk]
  port [:ff_fbctl_uncorr_err_c5, :q] => :fbctl_uncorr_err_c5
  port :se => [:ff_fbctl_uncorr_err_c5, :se]
  port :ff_fbctl_uncorr_err_c5_si => [:ff_fbctl_uncorr_err_c5, :si]

  instance :ff_fbctl_uncorr_err_c6, DffS0, SIZE: 1
  port :fbctl_uncorr_err_c5 => [:ff_fbctl_uncorr_err_c6, :din]
  port :rclk => [:ff_fbctl_uncorr_err_c6, :clk]
  port [:ff_fbctl_uncorr_err_c6, :q] => :fbctl_uncorr_err_c6
  port :se => [:ff_fbctl_uncorr_err_c6, :se]
  port :ff_fbctl_uncorr_err_c6_si => [:ff_fbctl_uncorr_err_c6, :si]

  instance :ff_fbctl_uncorr_err_c7, DffS0, SIZE: 1
  port :fbctl_uncorr_err_c6 => [:ff_fbctl_uncorr_err_c7, :din]
  port :rclk => [:ff_fbctl_uncorr_err_c7, :clk]
  port [:ff_fbctl_uncorr_err_c7, :q] => :fbctl_uncorr_err_c7
  port :se => [:ff_fbctl_uncorr_err_c7, :se]
  port :ff_fbctl_uncorr_err_c7_si => [:ff_fbctl_uncorr_err_c7, :si]

  instance :ff_fbctl_uncorr_err_c8, DffS0, SIZE: 1
  port :fbctl_uncorr_err_c7 => [:ff_fbctl_uncorr_err_c8, :din]
  port :rclk => [:ff_fbctl_uncorr_err_c8, :clk]
  port [:ff_fbctl_uncorr_err_c8, :q] => :fbctl_uncorr_err_c8
  port :se => [:ff_fbctl_uncorr_err_c8, :se]
  port :ff_fbctl_uncorr_err_c8_si => [:ff_fbctl_uncorr_err_c8, :si]

  instance :ff_fbctl_hit_c3, DffS0, SIZE: 1
  port :fbctl_hit_c2 => [:ff_fbctl_hit_c3, :din]
  port :rclk => [:ff_fbctl_hit_c3, :clk]
  port [:ff_fbctl_hit_c3, :q] => :fbctl_hit_c3
  port :se => [:ff_fbctl_hit_c3, :se]
  port :ff_fbctl_hit_c3_si => [:ff_fbctl_hit_c3, :si]

  instance :ff_fbctl_hit_c4, DffS0, SIZE: 1
  port :fbctl_hit_c3 => [:ff_fbctl_hit_c4, :din]
  port :rclk => [:ff_fbctl_hit_c4, :clk]
  port [:ff_fbctl_hit_c4, :q] => :fbctl_hit_c4
  port :se => [:ff_fbctl_hit_c4, :se]
  port :ff_fbctl_hit_c4_si => [:ff_fbctl_hit_c4, :si]

  instance :ff_imiss_inst_c3, DffS0, SIZE: 1
  port :decdp_imiss_inst_c2 => [:ff_imiss_inst_c3, :din]
  port :rclk => [:ff_imiss_inst_c3, :clk]
  port [:ff_imiss_inst_c3, :q] => :imiss_inst_c3
  port :se => [:ff_imiss_inst_c3, :se]
  port :ff_imiss_inst_c3_si => [:ff_imiss_inst_c3, :si]

  instance :ff_imiss_inst_c4, DffS0, SIZE: 1
  port :imiss_inst_c3 => [:ff_imiss_inst_c4, :din]
  port :rclk => [:ff_imiss_inst_c4, :clk]
  port [:ff_imiss_inst_c4, :q] => :imiss_inst_c4
  port :se => [:ff_imiss_inst_c4, :se]
  port :ff_imiss_inst_c4_si => [:ff_imiss_inst_c4, :si]

  instance :ff_ld64_inst_c3, DffS0, SIZE: 1
  port :decdp_ld64_inst_c2 => [:ff_ld64_inst_c3, :din]
  port :rclk => [:ff_ld64_inst_c3, :clk]
  port [:ff_ld64_inst_c3, :q] => :ld64_inst_c3
  port :se => [:ff_ld64_inst_c3, :se]
  port :ff_ld64_inst_c3_si => [:ff_ld64_inst_c3, :si]

  instance :ff_spc_rd_vld_c4, DffS0, SIZE: 1
  port :spc_rd_vld_c3 => [:ff_spc_rd_vld_c4, :din]
  port :rclk => [:ff_spc_rd_vld_c4, :clk]
  port [:ff_spc_rd_vld_c4, :q] => :spc_rd_vld_c4
  port :se => [:ff_spc_rd_vld_c4, :se]
  port :ff_spc_rd_vld_c4_si => [:ff_spc_rd_vld_c4, :si]

  instance :ff_spc_rd_vld_c5, DffS0, SIZE: 1
  port :spc_rd_vld_c4 => [:ff_spc_rd_vld_c5, :din]
  port :rclk => [:ff_spc_rd_vld_c5, :clk]
  port [:ff_spc_rd_vld_c5, :q] => :spc_rd_vld_c5
  port :se => [:ff_spc_rd_vld_c5, :se]
  port :ff_spc_rd_vld_c5_si => [:ff_spc_rd_vld_c5, :si]

  instance :ff_spc_rd_vld_c6, DffS0, SIZE: 1
  port :spc_rd_vld_c5 => [:ff_spc_rd_vld_c6, :din]
  port :rclk => [:ff_spc_rd_vld_c6, :clk]
  port [:ff_spc_rd_vld_c6, :q] => :spc_rd_vld_c6
  port :se => [:ff_spc_rd_vld_c6, :se]
  port :ff_spc_rd_vld_c6_si => [:ff_spc_rd_vld_c6, :si]

  instance :ff_spc_rd_vld_c7, DffS0, SIZE: 1
  port :spc_rd_vld_c6 => [:ff_spc_rd_vld_c7, :din]
  port :rclk => [:ff_spc_rd_vld_c7, :clk]
  port [:ff_spc_rd_vld_c7, :q] => :spc_rd_vld_c7
  port :se => [:ff_spc_rd_vld_c7, :se]
  port :ff_spc_rd_vld_c7_si => [:ff_spc_rd_vld_c7, :si]

  instance :ff_fbcerr0_d1, DffS0, SIZE: 1
  port :ff_fbcerr0_d1_din => [:ff_fbcerr0_d1, :din]
  port :rclk => [:ff_fbcerr0_d1, :clk]
  port [:ff_fbcerr0_d1, :q] => :fbcerr0_d1
  port :se => [:ff_fbcerr0_d1, :se]
  port :ff_fbcerr0_d1_si => [:ff_fbcerr0_d1, :si]

  instance :ff_fbuerr0_d1, DffS0, SIZE: 1
  port :ff_fbuerr0_d1_din => [:ff_fbuerr0_d1, :din]
  port :rclk => [:ff_fbuerr0_d1, :clk]
  port [:ff_fbuerr0_d1, :q] => :fbuerr0_d1
  port :se => [:ff_fbuerr0_d1, :se]
  port :ff_fbuerr0_d1_si => [:ff_fbuerr0_d1, :si]

  instance :ff_spc_corr_err_c4, DffS0, SIZE: 1
  port :spc_corr_err_c3 => [:ff_spc_corr_err_c4, :din]
  port :rclk => [:ff_spc_corr_err_c4, :clk]
  port [:ff_spc_corr_err_c4, :q] => :spc_corr_err_c4
  port :se => [:ff_spc_corr_err_c4, :se]
  port :ff_spc_corr_err_c4_si => [:ff_spc_corr_err_c4, :si]

  instance :ff_spc_corr_err_c5, DffS0, SIZE: 1
  port :spc_corr_err_c4 => [:ff_spc_corr_err_c5, :din]
  port :rclk => [:ff_spc_corr_err_c5, :clk]
  port [:ff_spc_corr_err_c5, :q] => :spc_corr_err_c5
  port :se => [:ff_spc_corr_err_c5, :se]
  port :ff_spc_corr_err_c5_si => [:ff_spc_corr_err_c5, :si]

  instance :ff_spc_corr_err_c6, DffS0, SIZE: 1
  port :spc_corr_err_c5 => [:ff_spc_corr_err_c6, :din]
  port :rclk => [:ff_spc_corr_err_c6, :clk]
  port [:ff_spc_corr_err_c6, :q] => :spc_corr_err_c6
  port :se => [:ff_spc_corr_err_c6, :se]
  port :ff_spc_corr_err_c6_si => [:ff_spc_corr_err_c6, :si]

  instance :ff_spc_corr_err_c7, DffS0, SIZE: 1
  port :spc_corr_err_c6 => [:ff_spc_corr_err_c7, :din]
  port :rclk => [:ff_spc_corr_err_c7, :clk]
  port [:ff_spc_corr_err_c7, :q] => :spc_corr_err_c7
  port :se => [:ff_spc_corr_err_c7, :se]
  port :ff_spc_corr_err_c7_si => [:ff_spc_corr_err_c7, :si]

  instance :ff_spc_uncorr_err_c4, DffS0, SIZE: 1
  port :spc_uncorr_err_c3 => [:ff_spc_uncorr_err_c4, :din]
  port :rclk => [:ff_spc_uncorr_err_c4, :clk]
  port [:ff_spc_uncorr_err_c4, :q] => :spc_uncorr_err_c4
  port :se => [:ff_spc_uncorr_err_c4, :se]
  port :ff_spc_uncorr_err_c4_si => [:ff_spc_uncorr_err_c4, :si]

  instance :ff_spc_uncorr_err_c5, DffS0, SIZE: 1
  port :spc_uncorr_err_c4 => [:ff_spc_uncorr_err_c5, :din]
  port :rclk => [:ff_spc_uncorr_err_c5, :clk]
  port [:ff_spc_uncorr_err_c5, :q] => :spc_uncorr_err_c5
  port :se => [:ff_spc_uncorr_err_c5, :se]
  port :ff_spc_uncorr_err_c5_si => [:ff_spc_uncorr_err_c5, :si]

  instance :ff_spc_uncorr_err_c6, DffS0, SIZE: 1
  port :spc_uncorr_err_c5 => [:ff_spc_uncorr_err_c6, :din]
  port :rclk => [:ff_spc_uncorr_err_c6, :clk]
  port [:ff_spc_uncorr_err_c6, :q] => :spc_uncorr_err_c6
  port :se => [:ff_spc_uncorr_err_c6, :se]
  port :ff_spc_uncorr_err_c6_si => [:ff_spc_uncorr_err_c6, :si]

  instance :ff_spc_uncorr_err_c7, DffS0, SIZE: 1
  port :spc_uncorr_err_c6 => [:ff_spc_uncorr_err_c7, :din]
  port :rclk => [:ff_spc_uncorr_err_c7, :clk]
  port [:ff_spc_uncorr_err_c7, :q] => :spc_uncorr_err_c7
  port :se => [:ff_spc_uncorr_err_c7, :se]
  port :ff_spc_uncorr_err_c7_si => [:ff_spc_uncorr_err_c7, :si]

  instance :ff_bsc_corr_err_c4, DffS0, SIZE: 1
  port :bsc_corr_err_c3 => [:ff_bsc_corr_err_c4, :din]
  port :rclk => [:ff_bsc_corr_err_c4, :clk]
  port [:ff_bsc_corr_err_c4, :q] => :bsc_corr_err_c4
  port :se => [:ff_bsc_corr_err_c4, :se]
  port :ff_bsc_corr_err_c4_si => [:ff_bsc_corr_err_c4, :si]

  instance :ff_bsc_corr_err_c5, DffS0, SIZE: 1
  port :bsc_corr_err_c4 => [:ff_bsc_corr_err_c5, :din]
  port :rclk => [:ff_bsc_corr_err_c5, :clk]
  port [:ff_bsc_corr_err_c5, :q] => :bsc_corr_err_c5
  port :se => [:ff_bsc_corr_err_c5, :se]
  port :ff_bsc_corr_err_c5_si => [:ff_bsc_corr_err_c5, :si]

  instance :ff_bsc_corr_err_c6, DffS0, SIZE: 1
  port :bsc_corr_err_c5 => [:ff_bsc_corr_err_c6, :din]
  port :rclk => [:ff_bsc_corr_err_c6, :clk]
  port [:ff_bsc_corr_err_c6, :q] => :bsc_corr_err_c6
  port :se => [:ff_bsc_corr_err_c6, :se]
  port :ff_bsc_corr_err_c6_si => [:ff_bsc_corr_err_c6, :si]

  instance :ff_bsc_corr_err_c7, DffS0, SIZE: 1
  port :bsc_corr_err_c6 => [:ff_bsc_corr_err_c7, :din]
  port :rclk => [:ff_bsc_corr_err_c7, :clk]
  port [:ff_bsc_corr_err_c7, :q] => :bsc_corr_err_c7
  port :se => [:ff_bsc_corr_err_c7, :se]
  port :ff_bsc_corr_err_c7_si => [:ff_bsc_corr_err_c7, :si]

  instance :ff_bsc_corr_err_c8, DffS0, SIZE: 1
  port :bsc_corr_err_c7 => [:ff_bsc_corr_err_c8, :din]
  port :rclk => [:ff_bsc_corr_err_c8, :clk]
  port [:ff_bsc_corr_err_c8, :q] => :bsc_corr_err_c8
  port :se => [:ff_bsc_corr_err_c8, :se]
  port :ff_bsc_corr_err_c8_si => [:ff_bsc_corr_err_c8, :si]

  instance :ff_bsc_corr_err_c9, DffS0, SIZE: 1
  port :bsc_corr_err_c8 => [:ff_bsc_corr_err_c9, :din]
  port :rclk => [:ff_bsc_corr_err_c9, :clk]
  port [:ff_bsc_corr_err_c9, :q] => :bsc_corr_err_c9
  port :se => [:ff_bsc_corr_err_c9, :se]
  port :ff_bsc_corr_err_c9_si => [:ff_bsc_corr_err_c9, :si]

  instance :ff_bsc_corr_err_c10, DffS0, SIZE: 1
  port :bsc_corr_err_c9 => [:ff_bsc_corr_err_c10, :din]
  port :rclk => [:ff_bsc_corr_err_c10, :clk]
  port [:ff_bsc_corr_err_c10, :q] => :bsc_corr_err_c10
  port :se => [:ff_bsc_corr_err_c10, :se]
  port :ff_bsc_corr_err_c10_si => [:ff_bsc_corr_err_c10, :si]

  instance :ff_bsc_corr_err_c11, DffS0, SIZE: 1
  port :bsc_corr_err_c10 => [:ff_bsc_corr_err_c11, :din]
  port :rclk => [:ff_bsc_corr_err_c11, :clk]
  port [:ff_bsc_corr_err_c11, :q] => :bsc_corr_err_c11
  port :se => [:ff_bsc_corr_err_c11, :se]
  port :ff_bsc_corr_err_c11_si => [:ff_bsc_corr_err_c11, :si]

  instance :ff_bsc_corr_err_c12, DffS0, SIZE: 1
  port :bsc_corr_err_c11 => [:ff_bsc_corr_err_c12, :din]
  port :rclk => [:ff_bsc_corr_err_c12, :clk]
  port [:ff_bsc_corr_err_c12, :q] => :bsc_corr_err_c12
  port :se => [:ff_bsc_corr_err_c12, :se]
  port :ff_bsc_corr_err_c12_si => [:ff_bsc_corr_err_c12, :si]

  instance :ff_ld64_fb_hit_c4, DffS0, SIZE: 1
  port :ld64_fb_hit_c3 => [:ff_ld64_fb_hit_c4, :din]
  port :rclk => [:ff_ld64_fb_hit_c4, :clk]
  port [:ff_ld64_fb_hit_c4, :q] => :ld64_fb_hit_c4
  port :se => [:ff_ld64_fb_hit_c4, :se]
  port :ff_ld64_fb_hit_c4_si => [:ff_ld64_fb_hit_c4, :si]

  instance :ff_ld64_fb_hit_c5, DffS0, SIZE: 1
  port :ld64_fb_hit_c4 => [:ff_ld64_fb_hit_c5, :din]
  port :rclk => [:ff_ld64_fb_hit_c5, :clk]
  port [:ff_ld64_fb_hit_c5, :q] => :ld64_fb_hit_c5
  port :se => [:ff_ld64_fb_hit_c5, :se]
  port :ff_ld64_fb_hit_c5_si => [:ff_ld64_fb_hit_c5, :si]

  instance :ff_ld64_fb_hit_c6, DffS0, SIZE: 1
  port :ld64_fb_hit_c5 => [:ff_ld64_fb_hit_c6, :din]
  port :rclk => [:ff_ld64_fb_hit_c6, :clk]
  port [:ff_ld64_fb_hit_c6, :q] => :ld64_fb_hit_c6
  port :se => [:ff_ld64_fb_hit_c6, :se]
  port :ff_ld64_fb_hit_c6_si => [:ff_ld64_fb_hit_c6, :si]

  instance :ff_ld64_fb_hit_c7, DffS0, SIZE: 1
  port :ld64_fb_hit_c6 => [:ff_ld64_fb_hit_c7, :din]
  port :rclk => [:ff_ld64_fb_hit_c7, :clk]
  port [:ff_ld64_fb_hit_c7, :q] => :ld64_fb_hit_c7
  port :se => [:ff_ld64_fb_hit_c7, :se]
  port :ff_ld64_fb_hit_c7_si => [:ff_ld64_fb_hit_c7, :si]

  instance :ff_ld64_fb_hit_c8, DffS0, SIZE: 1
  port :ld64_fb_hit_c7 => [:ff_ld64_fb_hit_c8, :din]
  port :rclk => [:ff_ld64_fb_hit_c8, :clk]
  port [:ff_ld64_fb_hit_c8, :q] => :ld64_fb_hit_c8
  port :se => [:ff_ld64_fb_hit_c8, :se]
  port :ff_ld64_fb_hit_c8_si => [:ff_ld64_fb_hit_c8, :si]

  instance :ff_ld64_fb_hit_c9, DffS0, SIZE: 1
  port :ld64_fb_hit_c8 => [:ff_ld64_fb_hit_c9, :din]
  port :rclk => [:ff_ld64_fb_hit_c9, :clk]
  port [:ff_ld64_fb_hit_c9, :q] => :ld64_fb_hit_c9
  port :se => [:ff_ld64_fb_hit_c9, :se]
  port :ff_ld64_fb_hit_c9_si => [:ff_ld64_fb_hit_c9, :si]

  instance :ff_ld64_fb_hit_c10, DffS0, SIZE: 1
  port :ld64_fb_hit_c9 => [:ff_ld64_fb_hit_c10, :din]
  port :rclk => [:ff_ld64_fb_hit_c10, :clk]
  port [:ff_ld64_fb_hit_c10, :q] => :ld64_fb_hit_c10
  port :se => [:ff_ld64_fb_hit_c10, :se]
  port :ff_ld64_fb_hit_c10_si => [:ff_ld64_fb_hit_c10, :si]

  instance :ff_ld64_fb_hit_c11, DffS0, SIZE: 1
  port :ld64_fb_hit_c10 => [:ff_ld64_fb_hit_c11, :din]
  port :rclk => [:ff_ld64_fb_hit_c11, :clk]
  port [:ff_ld64_fb_hit_c11, :q] => :ld64_fb_hit_c11
  port :se => [:ff_ld64_fb_hit_c11, :se]
  port :ff_ld64_fb_hit_c11_si => [:ff_ld64_fb_hit_c11, :si]

  instance :ff_ld64_fb_hit_c12, DffeS113, SIZE: 1
  port :ld64_fb_hit_c11 => [:ff_ld64_fb_hit_c12, :din]
  port :tagctl_rd64_complete_c11 => [:ff_ld64_fb_hit_c12, :en]
  port :rclk => [:ff_ld64_fb_hit_c12, :clk]
  port [:ff_ld64_fb_hit_c12, :q] => :ld64_fb_hit_c12
  port :se => [:ff_ld64_fb_hit_c12, :se]
  port :ff_ld64_fb_hit_c12_si => [:ff_ld64_fb_hit_c12, :si]

  instance :ff_dram_scb_mecc_err_d1, DffS0, SIZE: 1
  port :dram_sctag_scb_mecc_err => [:ff_dram_scb_mecc_err_d1, :din]
  port :rclk => [:ff_dram_scb_mecc_err_d1, :clk]
  port [:ff_dram_scb_mecc_err_d1, :q] => :dram_scb_mecc_err_d1
  port :se => [:ff_dram_scb_mecc_err_d1, :se]
  port :ff_dram_scb_mecc_err_d1_si => [:ff_dram_scb_mecc_err_d1, :si]

  instance :ff_dram_scb_secc_err_d1, DffS0, SIZE: 1
  port :dram_sctag_scb_secc_err => [:ff_dram_scb_secc_err_d1, :din]
  port :rclk => [:ff_dram_scb_secc_err_d1, :clk]
  port [:ff_dram_scb_secc_err_d1, :q] => :dram_scb_secc_err_d1
  port :se => [:ff_dram_scb_secc_err_d1, :se]
  port :ff_dram_scb_secc_err_d1_si => [:ff_dram_scb_secc_err_d1, :si]

  instance :ff_fb_uerr_pend, DffrlS, SIZE: 1
  port :fb_uerr_pend_in => [:ff_fb_uerr_pend, :din]
  port :rclk => [:ff_fb_uerr_pend, :clk]
  port :dbb_rst_l => [:ff_fb_uerr_pend, :rst_l]
  port [:ff_fb_uerr_pend, :q] => :fb_uerr_pend
  port :se => [:ff_fb_uerr_pend, :se]
  port :ff_fb_uerr_pend_si => [:ff_fb_uerr_pend, :si]

  instance :ff_fb_cerr_pend, DffrlS, SIZE: 1
  port :fb_cerr_pend_in => [:ff_fb_cerr_pend, :din]
  port :rclk => [:ff_fb_cerr_pend, :clk]
  port :dbb_rst_l => [:ff_fb_cerr_pend, :rst_l]
  port [:ff_fb_cerr_pend, :q] => :fb_cerr_pend
  port :se => [:ff_fb_cerr_pend, :se]
  port :ff_fb_cerr_pend_si => [:ff_fb_cerr_pend, :si]

  instance :ff_fb_tecc_pend, DffrlS, SIZE: 1
  port :fb_tecc_pend_in => [:ff_fb_tecc_pend, :din]
  port :rclk => [:ff_fb_tecc_pend, :clk]
  port :dbb_rst_l => [:ff_fb_tecc_pend, :rst_l]
  port [:ff_fb_tecc_pend, :q] => :fb_tecc_pend
  port :se => [:ff_fb_tecc_pend, :se]
  port :ff_fb_tecc_pend_si => [:ff_fb_tecc_pend, :si]

  instance :ff_fb_tecc_pend_d1, DffS0, SIZE: 1
  port :fb_tecc_pend => [:ff_fb_tecc_pend_d1, :din]
  port :rclk => [:ff_fb_tecc_pend_d1, :clk]
  port [:ff_fb_tecc_pend_d1, :q] => :fb_tecc_pend_d1
  port :se => [:ff_fb_tecc_pend_d1, :se]
  port :ff_fb_tecc_pend_d1_si => [:ff_fb_tecc_pend_d1, :si]

  behavior do
    fbctl_fbtag_wr_ptr <= fb_wr_ptr_d1
    fbctl_fbtag_wr_en <= dram_pick_d1
    sctag_dram_rd_req_id <= fbctl_mbctl_fbid_d2
    no_fill_entry_dequeue_c3 <= ((fb_hit_vec_c3 & fb_nofill) & qual_hit_vec_c3.replicate(8))
    _en_hit_dequeue_c2_1 = (((arbdp_inst_mb_c2 & arbctl_fbctl_inst_vld_c2) & (~(rdma_inst_c2 & mbctl_rdma_reg_vld_c2))) & fb_hit_vec_c2[0])
    en_hit_dequeue_c2 <= (((_en_hit_dequeue_c2_1 & (~ff_stinst_0_q)) & (~ff_nofill_0_q)) & l2_bypass_mode_on_d1)
    fb_set_valid <= (fb_wr_ptr_d1 & dram_pick_d1.replicate(8))
    fb_valid_prev <= ((fb_set_valid_d2 | fb_valid) & (~fill_complete_c3))
    en_dequeue_c3 <= ((reduce_or(no_fill_entry_dequeue_c3) | fill_vld_c3) | en_hit_dequeue_c2)
    fb_count_en <= ((dram_pick_d1 | en_dequeue_c3) & (~(dram_pick_d1 & en_dequeue_c3)))
    fb_count_plus1 <= (fb_count + lit(1, width: 4)).resize(4)
    fb_count_minus1 <= (fb_count - lit(1, width: 4))
    fb_count_rst <= (~dbb_rst_l)
    fb_count_eq_0 <= (fb_count == lit(0, width: 4))
    fbctl_mbctl_entry_avail <= (((~fb_count[3]) & (~l2_bypass_mode_on_d1)) | (fb_count_eq_0 & l2_bypass_mode_on_d1))
    _fb_stinst_d2_2 = (((~(mbf_rqtyp_d2 == lit(16, width: 5))) & (~(mbf_rqtyp_d2 == lit(0, width: 5)))) & (~(mbf_rqtyp_d2 == lit(4, width: 5))))
    fb_stinst_d2 <= (_fb_stinst_d2_2 & (~(mbf_rsvd_d2 & mbf_rqtyp_d2[0])))
    fb_nofill_d2 <= (mbf_rsvd_d2 & mbf_rqtyp_d2[0])
    fbctl_mbctl_nofill_d2 <= fb_nofill_d2
    fb_nofill_rst <= (~dbb_rst_l)
    fb_hit_vec_c2 <= ((fb_cam_match & fb_valid) & (~fb_hit_off_c1_d1).replicate(8))
    fbctl_tagctl_hit_c2 <= ((reduce_or(fb_hit_vec_c2) & arbdp_inst_mb_c2) & arbctl_fbctl_inst_vld_c2)
    fbctl_mbctl_match_c2 <= reduce_or(fb_hit_vec_c2)
    fbctl_mbctl_stinst_match_c2 <= (fb_hit_vec_c2[0] & ff_stinst_0_q)
    fbctl_hit_c2 <= (fbctl_tagctl_hit_c2 & (~tagctl_rdma_gate_off_c2))
    imiss_ld64_fb_hit_c2 <= ((decdp_imiss_inst_c2 | decdp_ld64_inst_c2) & fbctl_hit_c2)
    sctag_scdata_fb_hit_c2 <= ((fbctl_hit_c2 | imiss_ld64_fb_hit_c3) | (fill_vld_c3 & l2_bypass_mode_on_d1))
    qual_hit_vec_c2 <= (((~tagctl_rdma_gate_off_c2) & arbdp_inst_mb_c2) & arbctl_fbctl_inst_vld_c2)
    _fb_bypassed_in_3 = (((fb_hit_vec_c3 & qual_hit_vec_c3.replicate(8)) & (~fb_nofill)) & (~l2_bypass_mode_on_d1.replicate(8)))
    fb_bypassed_in <= ((fb_bypassed | _fb_bypassed_in_3) & (~fill_complete_c3))
    fbctl_vuad_bypassed_c3 <= (reduce_or((fb_bypassed & fill_entry_num_c3)) & inst_vld_c3)
    fb_way_vld_in <= ((fb_way_vld | dec_mb_fb_id_d1) & (~fill_complete_c3))
    dram_sctag_data_vld_r1 <= dram_data_vld_r1
    dram_return_cnt_plus1 <= (dram_return_cnt + lit(1, width: 2)).resize(2)
    dram_cnt_reset <= (~dbb_rst_l)
    dram_count_state0 <= (dram_return_cnt == lit(0, width: 2))
    dram_count_state2 <= (dram_return_cnt == lit(2, width: 2))
    rdreq_0to3_def <= (~reduce_or(cat(dec_rdreq_id_r0_d1_2_2, dec_rdreq_id_r0_d1_1_1, dec_rdreq_id_r0_d1_0_0)))
    rdreq_4to7_def <= (~reduce_or(cat(dec_rdreq_id_r0_d1_6_6, dec_rdreq_id_r0_d1_5_5, dec_rdreq_id_r0_d1_4_4)))
    ready_ld_r0_d1 <= reduce_or(((dec_rdreq_id_r0_d1 & (~fb_stinst)) & (~fb_nofill)))
    ready_ld64_r0_d1 <= reduce_or((dec_rdreq_id_r0_d1 & fb_nofill))
    _fbf_ready_miss_r1_4 = ((((dram_count_state0 & dram_data_vld_r0_d1) & (~l2_bypass_mode_on_d1)) & (~l2_dir_map_on_d1)) & ready_ld_r0_d1)
    fbf_ready_miss_r1 <= (_fbf_ready_miss_r1_4 | ((dram_count_state2 & dram_data_vld_r0_d1) & (l2_bypass_mode_on_d1 | ready_ld64_r0_d1)))
    l2_pick <= reduce_or(l2_pick_vec)
    l2_wait_in <= ((l2_pick | l2_wait) & (~arbctl_fbctl_fbsel_c1))
    fbctl_buf_rd_en <= l2_pick
    fbctl_arb_l2rd_en <= l2_pick_d1
    fbctl_arbctl_vld_px1 <= l2_wait
    way_mux1_def <= (~reduce_or(fb_l2_rd_ptr[2..0]))
    way_mux2_def <= (~reduce_or(fb_l2_rd_ptr[6..4]))
    dep_ptr_wr_en_c4 <= ((mbctl_fbctl_next_vld_c4 & mbf_delete_c4) & (~cas1_inst_c4))
    dep_wr_qual_c4 <= ((~l2_bypass_mode_on_d1).replicate(8) | fb_stinst)
    dep_wr_ptr_c4 <= ((fb_hit_vec_c4 & dep_wr_qual_c4) & dep_ptr_wr_en_c4.replicate(8))
    non_dep_mbf_insert_c4 <= (mbf_insert_c4 & (~mbctl_hit_c4))
    non_dep_wr_ptr_c4 <= (fb_hit_vec_c4 & non_dep_mbf_insert_c4.replicate(8))
    non_dep_wr_ptr_c4_rst <= (non_dep_wr_ptr_c4 & (~rst_tri_en.replicate(8)))
    dep_wr_ptr_c4_rst <= (dep_wr_ptr_c4 & (~rst_tri_en.replicate(8)))
    fb_set_valid_d2_rst <= (fb_set_valid_d2 & (~rst_tri_en.replicate(8)))
    sel_def_mbid <= ((~((dep_wr_ptr_c4 | fb_set_valid_d2_rst) | non_dep_wr_ptr_c4)) | rst_tri_en.replicate(8))
    fb_next_link_vld_in <= (((fb_next_link_vld | dep_wr_ptr_c4) | non_dep_wr_ptr_c4) & (~fill_complete_c4))
    fill_entry_0to3_c4 <= reduce_or(fill_complete_c4[3..0])
    fill_complete_0to3_def <= (~reduce_or(fill_complete_c4[2..0]))
    fill_complete_4to7_def <= (~reduce_or(fill_complete_c4[6..4]))
    _fbf_st_or_dep_rdy_c4_5 = ((fb_next_link_vld | (fb_stinst & (~l2_bypass_mode_on_d1.replicate(8)))) | (((~fb_stinst) & (~fb_nofill)) & l2_dir_map_on_d1.replicate(8)))
    fbf_st_or_dep_rdy_c4 <= reduce_or((fill_complete_c4 & _fbf_st_or_dep_rdy_c4_5))
    sel_c2_fill_entry <= (arbctl_fill_vld_c2 & (~l2_bypass_mode_on_d1))
    sel_c3_fill_entry <= (fill_vld_c3 & l2_bypass_mode_on_d1)
    fbctl_fbd_rd_en_c2 <= (((fbctl_tagctl_hit_c2 | imiss_ld64_fb_hit_c3) | sel_c2_fill_entry) | sel_c3_fill_entry)
    sel_def_hit_entry_mux1 <= ((~sel_c2_fill_entry) & (~sel_c3_fill_entry))
    sel_c2_entry <= (sel_def_hit_entry_mux1 & (~imiss_ld64_fb_hit_c3))
    init_pick_state <= ((~dbb_rst_l) | (~dbginit_l))
    sel_l2st_lshift <= (arbctl_fbctl_fbsel_c1 & (~init_pick_state))
    sel_l2st_same <= ((~arbctl_fbctl_fbsel_c1) & (~init_pick_state))
    l2_rd_state_lshift <= cat(l2_rd_state[2..0], l2_rd_state[3])
    sel_l2st_lshift_quad0 <= ((arbctl_fbctl_fbsel_c1 & reduce_or(fb_l2_rd_ptr[3..0])) & (~init_pick_state))
    sel_l2st_same_quad0 <= ((~(arbctl_fbctl_fbsel_c1 & reduce_or(fb_l2_rd_ptr[3..0]))) & (~init_pick_state))
    l2_rd_state_lshift_quad0 <= cat(l2_rd_state_quad0[2..0], l2_rd_state_quad0[3])
    sel_l2st_lshift_quad1 <= ((arbctl_fbctl_fbsel_c1 & reduce_or(fb_l2_rd_ptr[3..0])) & (~init_pick_state))
    sel_l2st_same_quad1 <= ((~(arbctl_fbctl_fbsel_c1 & reduce_or(fb_l2_rd_ptr[3..0]))) & (~init_pick_state))
    l2_rd_state_lshift_quad1 <= cat(l2_rd_state_quad1[2..0], l2_rd_state_quad1[3])
    pick_s0 <= l2_rd_state[0]
    pick_s1 <= l2_rd_state[1]
    pick_s2 <= l2_rd_state[2]
    pick_s3 <= l2_rd_state[3]
    pick_s0_quad0 <= l2_rd_state_quad0[0]
    pick_s1_quad0 <= l2_rd_state_quad0[1]
    pick_s2_quad0 <= l2_rd_state_quad0[2]
    pick_s3_quad0 <= l2_rd_state_quad0[3]
    pick_s0_quad1 <= l2_rd_state_quad1[0]
    pick_s1_quad1 <= l2_rd_state_quad1[1]
    pick_s2_quad1 <= l2_rd_state_quad1[2]
    pick_s3_quad1 <= l2_rd_state_quad1[3]
    pick_quad_s0 <= (pick_s0 | pick_s2)
    pick_quad_s1 <= (pick_s1 | pick_s3)
    pick_quad0_in <= cat(((fb_l2_ready[3..1] & fb_way_vld[3..1]) & (~l2_wait.replicate(3))), l2_pick_vec_0_0)
    pick_quad1_in <= ((fb_l2_ready[7..4] & fb_way_vld[7..4]) & (~l2_wait.replicate(4)))
    fbctl_fbtag_rd_ptr <= fb_l2_rd_ptr_in
    clear_err_c3 <= (fb_hit_vec_c3 & (fbctl_hit_c3 & (~wr8_inst_c3)).replicate(8))
    fb_cerr_prev <= ((fb_cerr & (~(fill_complete_c3 | clear_err_c3))) | fb_cerr_in)
    fb_uerr_prev <= ((fb_uerr & (~(fill_complete_c3 | clear_err_c3))) | fb_uerr_in)
    fbctl_corr_err_c3 <= reduce_or((dec_fill_entry_c3 & fb_cerr))
    fbctl_uncorr_err_c3 <= reduce_or((dec_fill_entry_c3 & fb_uerr))
    spc_rd_vld_c3 <= ((fbctl_hit_c3 & spc_rd_cond_c3) | (fbctl_hit_c4 & imiss_inst_c4))
    fbctl_spc_rd_vld_c7 <= spc_rd_vld_c7
    _fbhit_cerr_err_c3_6 = (reduce_or((fb_hit_vec_c3 & fb_cerr)) | ((fb_hit_vec_c3[0] & fbcerr0_d1) & l2_bypass_mode_on_d1))
    fbhit_cerr_err_c3 <= (_fbhit_cerr_err_c3_6 & qual_hit_vec_c3)
    _fbhit_uerr_err_c3_7 = (reduce_or((fb_hit_vec_c3 & fb_uerr)) | ((fb_hit_vec_c3[0] & fbuerr0_d1) & l2_bypass_mode_on_d1))
    fbhit_uerr_err_c3 <= (_fbhit_uerr_err_c3_7 & qual_hit_vec_c3)
    spc_corr_err_c3 <= (fbhit_cerr_err_c3 & spc_rd_vld_c3)
    spc_uncorr_err_c3 <= (fbhit_uerr_err_c3 & spc_rd_vld_c3)
    fbctl_spc_corr_err_c7 <= spc_corr_err_c7
    fbctl_spc_uncorr_err_c7 <= spc_uncorr_err_c7
    bsc_corr_err_c3 <= ((fbctl_hit_c3 & ld64_inst_c3) & fbhit_cerr_err_c3)
    fbctl_bsc_corr_err_c12 <= bsc_corr_err_c12
    ld64_fb_hit_c3 <= (fbctl_hit_c3 & ld64_inst_c3)
    fbctl_ld64_fb_hit_c12 <= ld64_fb_hit_c12
    uerr_ack_c4 <= (uerr_ack_tmp_c4 & wr8_inst_c4)
    _fb_uerr_pend_set_8 = ((((ev_uerr_r6 | uerr_ack_c4) | dram_scb_mecc_err_d1) | decc_scrd_uncorr_err_c8) | rdmard_uerr_c12)
    fb_uerr_pend_set <= (_fb_uerr_pend_set_8 | decc_bscd_uncorr_err_c8)
    fb_uerr_pend_reset <= ((~fb_uerr_pend_set) & fill_vld_c3)
    fb_uerr_pend_in <= ((fb_uerr_pend_set | fb_uerr_pend) & (~fb_uerr_pend_reset))
    cerr_ack_c4 <= (cerr_ack_tmp_c4 & wr8_inst_c4)
    _fb_cerr_pend_set_9 = (((((ev_cerr_r6 | cerr_ack_c4) | dram_scb_secc_err_d1) | tag_error_c8) | decc_scrd_corr_err_c8) | rdmard_cerr_c12)
    fb_cerr_pend_set <= ((_fb_cerr_pend_set_9 | fbctl_bsc_corr_err_c12) | decc_bscd_corr_err_c8)
    fb_cerr_pend_reset <= ((~fb_cerr_pend_set) & fill_vld_c3)
    fb_cerr_pend_in <= ((fb_cerr_pend_set | fb_cerr_pend) & (~fb_cerr_pend_reset))
    fbctl_dis_cerr_c3 <= (fbctl_corr_err_c3 | (fill_vld_c3 & fb_cerr_pend))
    fbctl_dis_uerr_c3 <= (fbctl_uncorr_err_c3 | (fill_vld_c3 & fb_uerr_pend))
    fb_tecc_pend_set <= csr_fbctl_scrub_ready
    fb_tecc_pend_reset <= (((~csr_fbctl_scrub_ready) & fb_tecc_pend_d1) & arbctl_fbctl_fbsel_c1)
    fb_tecc_pend_in <= ((fb_tecc_pend_set | fb_tecc_pend) & (~fb_tecc_pend_reset))
    fbctl_arbdp_tecc_px2 <= fb_tecc_pend
    reset_flop_si <= lit(0, width: 1)
    ff_dram_pick_d1_si <= lit(0, width: 1)
    fbctl_mbctl_fbid_d2 <= ff_fbctl_mbctl_fbid_d2_q
    ff_fbctl_mbctl_fbid_d2_si <= lit(0, width: 3)
    ff_fill_vld_c3_si <= lit(0, width: 1)
    ff_l2_bypass_mode_on_si <= lit(0, width: 1)
    ff_l2_dir_map_on_d1_si <= lit(0, width: 1)
    ff_rdma_inst_c2_si <= lit(0, width: 1)
    fb_set_valid_d2 <= ff_fb_set_valid_d2_q
    ff_fb_set_valid_d2_si <= lit(0, width: 8)
    fb_valid <= ff_valid_bit_q
    ff_valid_bit_si <= lit(0, width: 8)
    fb_count_prev <= mux_fb_count_dout
    mux_fb_count_sel1 <= (~dram_pick_d1)
    fb_count <= ff_fb_count_q
    ff_fb_count_si <= lit(0, width: 4)
    mbf_rqtyp_d2 <= ff_rqtyp_d2_q
    ff_rqtyp_d2_si <= lit(0, width: 5)
    ff_snp_d2_si <= lit(0, width: 1)
    ff_stinst_0_en <= fb_set_valid_d2[0]
    ff_stinst_0_si <= lit(0, width: 1)
    ff_stinst_1_en <= fb_set_valid_d2[1]
    ff_stinst_1_si <= lit(0, width: 1)
    ff_stinst_2_en <= fb_set_valid_d2[2]
    ff_stinst_2_si <= lit(0, width: 1)
    ff_stinst_3_en <= fb_set_valid_d2[3]
    ff_stinst_3_si <= lit(0, width: 1)
    ff_stinst_4_en <= fb_set_valid_d2[4]
    ff_stinst_4_si <= lit(0, width: 1)
    ff_stinst_5_en <= fb_set_valid_d2[5]
    ff_stinst_5_si <= lit(0, width: 1)
    ff_stinst_6_en <= fb_set_valid_d2[6]
    ff_stinst_6_si <= lit(0, width: 1)
    ff_stinst_7_en <= fb_set_valid_d2[7]
    ff_stinst_7_si <= lit(0, width: 1)
    ff_nofill_0_en <= fb_set_valid_d2[0]
    ff_nofill_0_si <= lit(0, width: 1)
    ff_nofill_1_en <= fb_set_valid_d2[1]
    ff_nofill_1_si <= lit(0, width: 1)
    ff_nofill_2_en <= fb_set_valid_d2[2]
    ff_nofill_2_si <= lit(0, width: 1)
    ff_nofill_3_en <= fb_set_valid_d2[3]
    ff_nofill_3_si <= lit(0, width: 1)
    ff_nofill_4_en <= fb_set_valid_d2[4]
    ff_nofill_4_si <= lit(0, width: 1)
    ff_nofill_5_en <= fb_set_valid_d2[5]
    ff_nofill_5_si <= lit(0, width: 1)
    ff_nofill_6_en <= fb_set_valid_d2[6]
    ff_nofill_6_si <= lit(0, width: 1)
    ff_nofill_7_en <= fb_set_valid_d2[7]
    ff_nofill_7_si <= lit(0, width: 1)
    ff_fb_hit_off_c1_d1_si <= lit(0, width: 1)
    ff_imiss_ld64_fb_hit_c3_si <= lit(0, width: 1)
    ff_scdata_fb_hit_c3_si <= lit(0, width: 1)
    ff_qual_hit_vec_c3_si <= lit(0, width: 1)
    ff_qual_hit_vec_c4_si <= lit(0, width: 1)
    fb_bypassed <= ff_bypassed_q
    ff_bypassed_si <= lit(0, width: 8)
    fill_entry_num_c2 <= ff_fill_entry_num_c2_q
    ff_fill_entry_num_c2_si <= lit(0, width: 8)
    fill_entry_num_c3 <= ff_fill_entry_num_c3_q
    ff_fill_entry_num_c3_si <= lit(0, width: 8)
    ff_inst_vld_c3_si <= lit(0, width: 1)
    mbctl_fbctl_fbid_d1 <= ff_mbctl_fbctl_fbid_d1_q
    ff_mbctl_fbctl_fbid_d1_si <= lit(0, width: 3)
    mbctl_fbctl_way_d1 <= ff_mbctl_fbctl_way_d1_q
    ff_mbctl_fbctl_way_d1_si <= lit(0, width: 4)
    ff_mbctl_fbctl_way_vld_d1_si <= lit(0, width: 1)
    ff_way0_en <= dec_mb_fb_id_d1_0_0
    way0 <= ff_way0_q
    ff_way0_si <= lit(0, width: 4)
    ff_way1_en <= dec_mb_fb_id_d1_1_1
    way1 <= ff_way1_q
    ff_way1_si <= lit(0, width: 4)
    ff_way2_en <= dec_mb_fb_id_d1_2_2
    way2 <= ff_way2_q
    ff_way2_si <= lit(0, width: 4)
    ff_way3_en <= dec_mb_fb_id_d1_3_3
    way3 <= ff_way3_q
    ff_way3_si <= lit(0, width: 4)
    ff_way4_en <= dec_mb_fb_id_d1_4_4
    way4 <= ff_way4_q
    ff_way4_si <= lit(0, width: 4)
    ff_way5_en <= dec_mb_fb_id_d1_5_5
    way5 <= ff_way5_q
    ff_way5_si <= lit(0, width: 4)
    ff_way6_en <= dec_mb_fb_id_d1_6_6
    way6 <= ff_way6_q
    ff_way6_si <= lit(0, width: 4)
    ff_way7_en <= dec_mb_fb_id_d1_7_7
    way7 <= ff_way7_q
    ff_way7_si <= lit(0, width: 4)
    fb_way_vld <= ff_way_vld_q
    ff_way_vld_si <= lit(0, width: 8)
    ff_data_vld_r0_d1_si <= lit(0, width: 1)
    ff_data_vld_r1_si <= lit(0, width: 1)
    dram_sctag_chunk_id_r0_d1 <= ff_dram_sctag_chunk_id_r0_d1_q
    ff_dram_sctag_chunk_id_r0_d1_si <= lit(0, width: 2)
    dram_sctag_chunk_id_r1 <= ff_dram_sctag_chunk_id_r1_q
    ff_dram_sctag_chunk_id_r1_si <= lit(0, width: 2)
    dram_rd_req_id_r0_d1 <= ff_sctag_req_id_r0_d1_q
    ff_sctag_req_id_r0_d1_si <= lit(0, width: 3)
    dram_rd_req_id_r1 <= ff_sctag_req_id_r1_q
    ff_sctag_req_id_r1_si <= lit(0, width: 3)
    dram_return_cnt <= ff_dram_cnt_q
    ff_dram_cnt_si <= lit(0, width: 2)
    mux1_mbid_r1 <= mux1_rtn_mbid_dout
    mux1_rtn_mbid_sel0 <= dec_rdreq_id_r0_d1_0_0
    mux1_rtn_mbid_sel1 <= dec_rdreq_id_r0_d1_1_1
    mux1_rtn_mbid_sel2 <= dec_rdreq_id_r0_d1_2_2
    mux2_mbid_r1 <= mux2_rtn_mbid_dout
    mux2_rtn_mbid_sel0 <= dec_rdreq_id_r0_d1_4_4
    mux2_rtn_mbid_sel1 <= dec_rdreq_id_r0_d1_5_5
    mux2_rtn_mbid_sel2 <= dec_rdreq_id_r0_d1_6_6
    fbf_enc_ld_mbid_r1 <= mux3_rtn_mbid_dout
    mux3_rtn_mbid_sel0 <= (~dram_rd_req_id_r0_d1[2])
    mux3_rtn_mbid_sel1 <= dram_rd_req_id_r0_d1[2]
    ff_cas1_inst_c3_si <= lit(0, width: 1)
    ff_cas1_inst_c4_si <= lit(0, width: 1)
    fb_hit_vec_c3 <= ff_fb_hit_vec_c3_q
    ff_fb_hit_vec_c3_si <= lit(0, width: 8)
    fb_hit_vec_c4 <= ff_fb_hit_vec_c4_q
    ff_fb_hit_vec_c4_si <= lit(0, width: 8)
    fb_l2_ready <= ff_fb_l2_ready_q
    ff_fb_l2_ready_si <= lit(0, width: 8)
    ff_l2_pick_d1_si <= lit(0, width: 1)
    ff_l2_wait_si <= lit(0, width: 1)
    fbctl_arbdp_entry_px2 <= ff_l2_entry_px2_q
    ff_l2_entry_px2_si <= lit(0, width: 3)
    mux1_way <= l2_way_mux1_dout
    l2_way_mux1_sel0 <= fb_l2_rd_ptr_sel_0_0
    l2_way_mux1_sel1 <= fb_l2_rd_ptr_sel_1_1
    l2_way_mux1_sel2 <= fb_l2_rd_ptr_sel_2_2
    l2_way_mux1_sel3 <= fb_l2_rd_ptr_sel_3_3
    mux2_way <= l2_way_mux2_dout
    l2_way_mux2_sel0 <= fb_l2_rd_ptr_sel_4_4
    l2_way_mux2_sel1 <= fb_l2_rd_ptr_sel_5_5
    l2_way_mux2_sel2 <= fb_l2_rd_ptr_sel_6_6
    l2_way_mux2_sel3 <= fb_l2_rd_ptr_sel_7_7
    fill_way <= l2_way_mux_dout
    l2_way_mux_sel0 <= enc_l2_rd_ptr_2_2
    l2_way_mux_sel1 <= (~enc_l2_rd_ptr_2_2)
    fbctl_arbdp_way_px2 <= ff_l2_way_px2_q
    ff_l2_way_px2_si <= lit(0, width: 4)
    mbf_entry_d2 <= ff_mbf_entry_d2_q
    ff_mbf_entry_d2_si <= lit(0, width: 4)
    mbid0_in <= mux_mbid0_dout
    mux_mbid0_sel0 <= dep_wr_ptr_c4_rst[0]
    mux_mbid0_sel1 <= fb_set_valid_d2_rst[0]
    mux_mbid0_sel2 <= non_dep_wr_ptr_c4_rst[0]
    mux_mbid0_sel3 <= sel_def_mbid[0]
    mbid0 <= ff_mbid0_q
    ff_mbid0_si <= lit(0, width: 4)
    mbid1_in <= mux_mbid1_dout
    mux_mbid1_sel0 <= dep_wr_ptr_c4_rst[1]
    mux_mbid1_sel1 <= fb_set_valid_d2_rst[1]
    mux_mbid1_sel2 <= non_dep_wr_ptr_c4_rst[1]
    mux_mbid1_sel3 <= sel_def_mbid[1]
    mbid1 <= ff_mbid1_q
    ff_mbid1_si <= lit(0, width: 4)
    mbid2_in <= mux_mbid2_dout
    mux_mbid2_sel0 <= dep_wr_ptr_c4_rst[2]
    mux_mbid2_sel1 <= fb_set_valid_d2_rst[2]
    mux_mbid2_sel2 <= non_dep_wr_ptr_c4_rst[2]
    mux_mbid2_sel3 <= sel_def_mbid[2]
    mbid2 <= ff_mbid2_q
    ff_mbid2_si <= lit(0, width: 4)
    mbid3_in <= mux_mbid3_dout
    mux_mbid3_sel0 <= dep_wr_ptr_c4_rst[3]
    mux_mbid3_sel1 <= fb_set_valid_d2_rst[3]
    mux_mbid3_sel2 <= non_dep_wr_ptr_c4_rst[3]
    mux_mbid3_sel3 <= sel_def_mbid[3]
    mbid3 <= ff_mbid3_q
    ff_mbid3_si <= lit(0, width: 4)
    mbid4_in <= mux_mbid4_dout
    mux_mbid4_sel0 <= dep_wr_ptr_c4_rst[4]
    mux_mbid4_sel1 <= fb_set_valid_d2_rst[4]
    mux_mbid4_sel2 <= non_dep_wr_ptr_c4_rst[4]
    mux_mbid4_sel3 <= sel_def_mbid[4]
    mbid4 <= ff_mbid4_q
    ff_mbid4_si <= lit(0, width: 4)
    mbid5_in <= mux_mbid5_dout
    mux_mbid5_sel0 <= dep_wr_ptr_c4_rst[5]
    mux_mbid5_sel1 <= fb_set_valid_d2_rst[5]
    mux_mbid5_sel2 <= non_dep_wr_ptr_c4_rst[5]
    mux_mbid5_sel3 <= sel_def_mbid[5]
    mbid5 <= ff_mbid5_q
    ff_mbid5_si <= lit(0, width: 4)
    mbid6_in <= mux_mbid6_dout
    mux_mbid6_sel0 <= dep_wr_ptr_c4_rst[6]
    mux_mbid6_sel1 <= fb_set_valid_d2_rst[6]
    mux_mbid6_sel2 <= non_dep_wr_ptr_c4_rst[6]
    mux_mbid6_sel3 <= sel_def_mbid[6]
    mbid6 <= ff_mbid6_q
    ff_mbid6_si <= lit(0, width: 4)
    mbid7_in <= mux_mbid7_dout
    mux_mbid7_sel0 <= dep_wr_ptr_c4_rst[7]
    mux_mbid7_sel1 <= fb_set_valid_d2_rst[7]
    mux_mbid7_sel2 <= non_dep_wr_ptr_c4_rst[7]
    mux_mbid7_sel3 <= sel_def_mbid[7]
    mbid7 <= ff_mbid7_q
    ff_mbid7_si <= lit(0, width: 4)
    fill_complete_c4 <= ff_fill_complete_c4_q
    ff_fill_complete_c4_si <= lit(0, width: 8)
    fb_next_link_vld <= ff_fb_next_link_vld_q
    ff_fb_next_link_vld_si <= lit(0, width: 8)
    mux1_dep_mbid_c4 <= mux1_dep_mbid_dout
    mux1_dep_mbid_sel0 <= fill_complete_sel_0_0
    mux1_dep_mbid_sel1 <= fill_complete_sel_1_1
    mux1_dep_mbid_sel2 <= fill_complete_sel_2_2
    mux1_dep_mbid_sel3 <= fill_complete_sel_3_3
    mux2_dep_mbid_c4 <= mux2_dep_mbid_dout
    mux2_dep_mbid_sel0 <= fill_complete_sel_4_4
    mux2_dep_mbid_sel1 <= fill_complete_sel_5_5
    mux2_dep_mbid_sel2 <= fill_complete_sel_6_6
    mux2_dep_mbid_sel3 <= fill_complete_sel_7_7
    fbf_enc_dep_mbid_c4 <= mux3_dep_mbid_dout
    mux3_dep_mbid_sel1 <= (~fill_entry_0to3_c4)
    fbctl_fbd_wr_entry_r1 <= mux_fbwr_entry_c2_dout
    mux_fbwr_entry_c2_sel0 <= (~dram_sctag_data_vld_r1)
    enc_hit_vec_c3 <= ff_enc_hit_vec_c3_q
    ff_enc_hit_vec_c3_si <= lit(0, width: 3)
    fill_entry_c2 <= ff_fill_entry_c2_q
    ff_fill_entry_c2_si <= lit(0, width: 3)
    fill_entry_c3 <= ff_fill_entry_c3_q
    ff_fill_entry_c3_si <= lit(0, width: 3)
    fb_rd_entry_c2 <= mux1_fb_entry_c2_dout
    fbctl_fbd_rd_entry_c2 <= mux2_fb_entry_c2_dout
    mux2_fb_entry_c2_sel1 <= (~sel_c2_entry)
    l2_rd_state_in <= mux_l2_rd_state_dout
    mux_l2_rd_state_in0 <= lit(1, width: 4)
    l2_rd_state <= ff_l2_rd_state_q
    ff_l2_rd_state_si <= lit(0, width: 4)
    l2_rd_state_in_quad0 <= mux_l2_rd_state_quad0_dout
    mux_l2_rd_state_quad0_in0 <= lit(1, width: 4)
    l2_rd_state_quad0 <= ff_l2_rd_state_quad0_q
    ff_l2_rd_state_quad0_si <= lit(0, width: 4)
    l2_rd_state_in_quad1 <= mux_l2_rd_state_quad1_dout
    mux_l2_rd_state_quad1_in0 <= lit(1, width: 4)
    l2_rd_state_quad1 <= ff_l2_rd_state_quad1_q
    ff_l2_rd_state_quad1_si <= lit(0, width: 4)
    fb_l2_rd_ptr <= ff_l2_rd_ptr_q
    ff_l2_rd_ptr_si <= lit(0, width: 8)
    ff_secc_err_r3_si <= lit(0, width: 1)
    ff_mecc_err_r3_si <= lit(0, width: 1)
    ff_data_vld_r2_si <= lit(0, width: 1)
    ff_data_vld_r3_si <= lit(0, width: 1)
    dram_rd_req_id_r2 <= ff_dram_rd_req_id_r2_q
    ff_dram_rd_req_id_r2_si <= lit(0, width: 3)
    dram_rd_req_id_r3 <= ff_dram_rd_req_id_r3_q
    ff_dram_rd_req_id_r3_si <= lit(0, width: 3)
    ff_wr8_inst_c3_si <= lit(0, width: 1)
    ff_wr8_inst_c4_si <= lit(0, width: 1)
    fb_cerr <= ff_fb_cerr_q
    ff_fb_cerr_si <= lit(0, width: 8)
    fb_uerr <= ff_fb_uerr_q
    ff_fb_uerr_si <= lit(0, width: 8)
    ff_fbctl_corr_err_c4_si <= lit(0, width: 1)
    ff_fbctl_corr_err_c5_si <= lit(0, width: 1)
    ff_fbctl_corr_err_c6_si <= lit(0, width: 1)
    ff_fbctl_corr_err_c7_si <= lit(0, width: 1)
    ff_fbctl_corr_err_c8_si <= lit(0, width: 1)
    ff_fbctl_uncorr_err_c4_si <= lit(0, width: 1)
    ff_fbctl_uncorr_err_c5_si <= lit(0, width: 1)
    ff_fbctl_uncorr_err_c6_si <= lit(0, width: 1)
    ff_fbctl_uncorr_err_c7_si <= lit(0, width: 1)
    ff_fbctl_uncorr_err_c8_si <= lit(0, width: 1)
    ff_fbctl_hit_c3_si <= lit(0, width: 1)
    ff_fbctl_hit_c4_si <= lit(0, width: 1)
    ff_imiss_inst_c3_si <= lit(0, width: 1)
    ff_imiss_inst_c4_si <= lit(0, width: 1)
    ff_ld64_inst_c3_si <= lit(0, width: 1)
    ff_spc_rd_vld_c4_si <= lit(0, width: 1)
    ff_spc_rd_vld_c5_si <= lit(0, width: 1)
    ff_spc_rd_vld_c6_si <= lit(0, width: 1)
    ff_spc_rd_vld_c7_si <= lit(0, width: 1)
    ff_fbcerr0_d1_din <= fb_cerr[0]
    ff_fbcerr0_d1_si <= lit(0, width: 1)
    ff_fbuerr0_d1_din <= fb_uerr[0]
    ff_fbuerr0_d1_si <= lit(0, width: 1)
    ff_spc_corr_err_c4_si <= lit(0, width: 1)
    ff_spc_corr_err_c5_si <= lit(0, width: 1)
    ff_spc_corr_err_c6_si <= lit(0, width: 1)
    ff_spc_corr_err_c7_si <= lit(0, width: 1)
    ff_spc_uncorr_err_c4_si <= lit(0, width: 1)
    ff_spc_uncorr_err_c5_si <= lit(0, width: 1)
    ff_spc_uncorr_err_c6_si <= lit(0, width: 1)
    ff_spc_uncorr_err_c7_si <= lit(0, width: 1)
    ff_bsc_corr_err_c4_si <= lit(0, width: 1)
    ff_bsc_corr_err_c5_si <= lit(0, width: 1)
    ff_bsc_corr_err_c6_si <= lit(0, width: 1)
    ff_bsc_corr_err_c7_si <= lit(0, width: 1)
    ff_bsc_corr_err_c8_si <= lit(0, width: 1)
    ff_bsc_corr_err_c9_si <= lit(0, width: 1)
    ff_bsc_corr_err_c10_si <= lit(0, width: 1)
    ff_bsc_corr_err_c11_si <= lit(0, width: 1)
    ff_bsc_corr_err_c12_si <= lit(0, width: 1)
    ff_ld64_fb_hit_c4_si <= lit(0, width: 1)
    ff_ld64_fb_hit_c5_si <= lit(0, width: 1)
    ff_ld64_fb_hit_c6_si <= lit(0, width: 1)
    ff_ld64_fb_hit_c7_si <= lit(0, width: 1)
    ff_ld64_fb_hit_c8_si <= lit(0, width: 1)
    ff_ld64_fb_hit_c9_si <= lit(0, width: 1)
    ff_ld64_fb_hit_c10_si <= lit(0, width: 1)
    ff_ld64_fb_hit_c11_si <= lit(0, width: 1)
    ff_ld64_fb_hit_c12_si <= lit(0, width: 1)
    ff_dram_scb_mecc_err_d1_si <= lit(0, width: 1)
    ff_dram_scb_secc_err_d1_si <= lit(0, width: 1)
    ff_fb_uerr_pend_si <= lit(0, width: 1)
    ff_fb_cerr_pend_si <= lit(0, width: 1)
    ff_fb_tecc_pend_si <= lit(0, width: 1)
    ff_fb_tecc_pend_d1_si <= lit(0, width: 1)
    fb_wr_ptr_d1_0_0 <= (~fb_valid[0])
    fb_wr_ptr_d1_1_1 <= (fb_valid[0] & (~fb_valid[1]))
    fb_wr_ptr_d1_2_2 <= (reduce_and(fb_valid[1..0]) & (~fb_valid[2]))
    fb_wr_ptr_d1_3_3 <= (reduce_and(fb_valid[2..0]) & (~fb_valid[3]))
    fb_wr_ptr_d1_4_4 <= (reduce_and(fb_valid[3..0]) & (~fb_valid[4]))
    fb_wr_ptr_d1_5_5 <= (reduce_and(fb_valid[4..0]) & (~fb_valid[5]))
    fb_wr_ptr_d1_6_6 <= (reduce_and(fb_valid[5..0]) & (~fb_valid[6]))
    fb_wr_ptr_d1_7_7 <= (reduce_and(fb_valid[6..0]) & (~fb_valid[7]))
    fb_wr_ptr_d1 <= cat(
      fb_wr_ptr_d1_7_7, fb_wr_ptr_d1_6_6, fb_wr_ptr_d1_5_5, fb_wr_ptr_d1_4_4, fb_wr_ptr_d1_3_3,
      fb_wr_ptr_d1_2_2, fb_wr_ptr_d1_1_1, fb_wr_ptr_d1_0_0
    )
    enc_wr_ptr_d1_0_0 <= (((fb_wr_ptr_d1_1_1 | fb_wr_ptr_d1_3_3) | fb_wr_ptr_d1_5_5) | fb_wr_ptr_d1_7_7)
    enc_wr_ptr_d1_1_1 <= (((fb_wr_ptr_d1_2_2 | fb_wr_ptr_d1_3_3) | fb_wr_ptr_d1_6_6) | fb_wr_ptr_d1_7_7)
    enc_wr_ptr_d1_2_2 <= (((fb_wr_ptr_d1_4_4 | fb_wr_ptr_d1_5_5) | fb_wr_ptr_d1_6_6) | fb_wr_ptr_d1_7_7)
    enc_wr_ptr_d1 <= cat(enc_wr_ptr_d1_2_2, enc_wr_ptr_d1_1_1, enc_wr_ptr_d1_0_0)
    dec_fill_entry_c3_0_0 <= (fill_entry_num_c3[0] & fill_vld_c3)
    dec_fill_entry_c3_7_1 <= (fill_entry_num_c3[7..1] & fill_vld_c3.replicate(7))
    dec_fill_entry_c3 <= cat(dec_fill_entry_c3_7_1, dec_fill_entry_c3_0_0)
    fill_complete_c3_0_0 <= ((dec_fill_entry_c3_0_0 | no_fill_entry_dequeue_c3[0]) | en_hit_dequeue_c2)
    fill_complete_c3_7_1 <= (dec_fill_entry_c3_7_1 | no_fill_entry_dequeue_c3[7..1])
    fill_complete_c3 <= cat(fill_complete_c3_7_1, fill_complete_c3_0_0)
    fill_entry_num_c1_0_0 <= (arbdp_inst_mb_entry_c1 == lit(0, width: 3))
    fill_entry_num_c1_1_1 <= (arbdp_inst_mb_entry_c1 == lit(1, width: 3))
    fill_entry_num_c1_2_2 <= (arbdp_inst_mb_entry_c1 == lit(2, width: 3))
    fill_entry_num_c1_3_3 <= (arbdp_inst_mb_entry_c1 == lit(3, width: 3))
    fill_entry_num_c1_4_4 <= (arbdp_inst_mb_entry_c1 == lit(4, width: 3))
    fill_entry_num_c1_5_5 <= (arbdp_inst_mb_entry_c1 == lit(5, width: 3))
    fill_entry_num_c1_6_6 <= (arbdp_inst_mb_entry_c1 == lit(6, width: 3))
    fill_entry_num_c1_7_7 <= (arbdp_inst_mb_entry_c1 == lit(7, width: 3))
    fill_entry_num_c1 <= cat(
      fill_entry_num_c1_7_7, fill_entry_num_c1_6_6, fill_entry_num_c1_5_5, fill_entry_num_c1_4_4,
      fill_entry_num_c1_3_3, fill_entry_num_c1_2_2, fill_entry_num_c1_1_1, fill_entry_num_c1_0_0
    )
    dec_mb_fb_id_d1_0_0 <= ((mbctl_fbctl_fbid_d1 == lit(0, width: 3)) & mbctl_fbctl_way_vld_d1)
    dec_mb_fb_id_d1_1_1 <= ((mbctl_fbctl_fbid_d1 == lit(1, width: 3)) & mbctl_fbctl_way_vld_d1)
    dec_mb_fb_id_d1_2_2 <= ((mbctl_fbctl_fbid_d1 == lit(2, width: 3)) & mbctl_fbctl_way_vld_d1)
    dec_mb_fb_id_d1_3_3 <= ((mbctl_fbctl_fbid_d1 == lit(3, width: 3)) & mbctl_fbctl_way_vld_d1)
    dec_mb_fb_id_d1_4_4 <= ((mbctl_fbctl_fbid_d1 == lit(4, width: 3)) & mbctl_fbctl_way_vld_d1)
    dec_mb_fb_id_d1_5_5 <= ((mbctl_fbctl_fbid_d1 == lit(5, width: 3)) & mbctl_fbctl_way_vld_d1)
    dec_mb_fb_id_d1_6_6 <= ((mbctl_fbctl_fbid_d1 == lit(6, width: 3)) & mbctl_fbctl_way_vld_d1)
    dec_mb_fb_id_d1_7_7 <= ((mbctl_fbctl_fbid_d1 == lit(7, width: 3)) & mbctl_fbctl_way_vld_d1)
    dec_mb_fb_id_d1 <= cat(
      dec_mb_fb_id_d1_7_7, dec_mb_fb_id_d1_6_6, dec_mb_fb_id_d1_5_5, dec_mb_fb_id_d1_4_4,
      dec_mb_fb_id_d1_3_3, dec_mb_fb_id_d1_2_2, dec_mb_fb_id_d1_1_1, dec_mb_fb_id_d1_0_0
    )
    dec_rdreq_id_r0_d1_0_0 <= (dram_rd_req_id_r0_d1 == lit(0, width: 3))
    dec_rdreq_id_r0_d1_1_1 <= (dram_rd_req_id_r0_d1 == lit(1, width: 3))
    dec_rdreq_id_r0_d1_2_2 <= (dram_rd_req_id_r0_d1 == lit(2, width: 3))
    dec_rdreq_id_r0_d1_3_3 <= (dram_rd_req_id_r0_d1 == lit(3, width: 3))
    dec_rdreq_id_r0_d1_4_4 <= (dram_rd_req_id_r0_d1 == lit(4, width: 3))
    dec_rdreq_id_r0_d1_5_5 <= (dram_rd_req_id_r0_d1 == lit(5, width: 3))
    dec_rdreq_id_r0_d1_6_6 <= (dram_rd_req_id_r0_d1 == lit(6, width: 3))
    dec_rdreq_id_r0_d1_7_7 <= (dram_rd_req_id_r0_d1 == lit(7, width: 3))
    dec_rdreq_id_r0_d1 <= cat(
      dec_rdreq_id_r0_d1_7_7, dec_rdreq_id_r0_d1_6_6, dec_rdreq_id_r0_d1_5_5, dec_rdreq_id_r0_d1_4_4,
      dec_rdreq_id_r0_d1_3_3, dec_rdreq_id_r0_d1_2_2, dec_rdreq_id_r0_d1_1_1, dec_rdreq_id_r0_d1_0_0
    )
    _fb_l2_ready_in_0_0_10 = ((((dram_count_state2 & (~l2_bypass_mode_on_d1)) & dram_data_vld_r0_d1) & (~ff_nofill_0_q)) & dec_rdreq_id_r0_d1_0_0)
    _fb_l2_ready_in_0_0_11 = ((((l2_bypass_mode_on_d1 & ff_stinst_0_q) & mbf_delete_c4) & fb_hit_vec_c4[0]) & qual_hit_vec_c4)
    fb_l2_ready_in_0_0 <= (((_fb_l2_ready_in_0_0_10 | (_fb_l2_ready_in_0_0_11 & (~cas1_inst_c4))) | fb_l2_ready[0]) & (~fb_l2_rd_ptr[0]))
    _fb_l2_ready_in_7_1_12 = cat(
      dec_rdreq_id_r0_d1_7_7, dec_rdreq_id_r0_d1_6_6, dec_rdreq_id_r0_d1_5_5, dec_rdreq_id_r0_d1_4_4,
      dec_rdreq_id_r0_d1_3_3, dec_rdreq_id_r0_d1_2_2, dec_rdreq_id_r0_d1_1_1
    )
    _fb_l2_ready_in_7_1_13 = cat(
      ff_nofill_7_q, ff_nofill_6_q, ff_nofill_5_q, ff_nofill_4_q, ff_nofill_3_q, ff_nofill_2_q,
      ff_nofill_1_q
    )
    _fb_l2_ready_in_7_1_14 = (((dram_count_state2 & dram_data_vld_r0_d1).replicate(7) & _fb_l2_ready_in_7_1_12) & (~_fb_l2_ready_in_7_1_13))
    fb_l2_ready_in_7_1 <= ((_fb_l2_ready_in_7_1_14 | fb_l2_ready[7..1]) & (~fb_l2_rd_ptr[7..1]))
    fb_l2_ready_in <= cat(fb_l2_ready_in_7_1, fb_l2_ready_in_0_0)
    l2_pick_vec_0_0 <= ((fb_l2_ready[0] & (fb_way_vld[0] | l2_bypass_mode_on_d1)) & (~l2_wait))
    l2_pick_vec_7_1 <= ((fb_l2_ready[7..1] & fb_way_vld[7..1]) & (~l2_wait.replicate(7)))
    l2_pick_vec <= cat(l2_pick_vec_7_1, l2_pick_vec_0_0)
    enc_l2_rd_ptr_0_0 <= (((fb_l2_rd_ptr[1] | fb_l2_rd_ptr[3]) | fb_l2_rd_ptr[5]) | fb_l2_rd_ptr[7])
    enc_l2_rd_ptr_1_1 <= (((fb_l2_rd_ptr[2] | fb_l2_rd_ptr[3]) | fb_l2_rd_ptr[6]) | fb_l2_rd_ptr[7])
    enc_l2_rd_ptr_2_2 <= (((fb_l2_rd_ptr[4] | fb_l2_rd_ptr[5]) | fb_l2_rd_ptr[6]) | fb_l2_rd_ptr[7])
    enc_l2_rd_ptr <= cat(enc_l2_rd_ptr_2_2, enc_l2_rd_ptr_1_1, enc_l2_rd_ptr_0_0)
    fb_l2_rd_ptr_sel_0_0 <= (fb_l2_rd_ptr[0] & (~rst_tri_en))
    fb_l2_rd_ptr_sel_1_1 <= (fb_l2_rd_ptr[1] & (~rst_tri_en))
    fb_l2_rd_ptr_sel_2_2 <= (fb_l2_rd_ptr[2] & (~rst_tri_en))
    fb_l2_rd_ptr_sel_3_3 <= (way_mux1_def | rst_tri_en)
    fb_l2_rd_ptr_sel_4_4 <= (fb_l2_rd_ptr[4] & (~rst_tri_en))
    fb_l2_rd_ptr_sel_5_5 <= (fb_l2_rd_ptr[5] & (~rst_tri_en))
    fb_l2_rd_ptr_sel_6_6 <= (fb_l2_rd_ptr[6] & (~rst_tri_en))
    fb_l2_rd_ptr_sel_7_7 <= (way_mux2_def | rst_tri_en)
    fb_l2_rd_ptr_sel <= cat(
      fb_l2_rd_ptr_sel_7_7, fb_l2_rd_ptr_sel_6_6, fb_l2_rd_ptr_sel_5_5, fb_l2_rd_ptr_sel_4_4,
      fb_l2_rd_ptr_sel_3_3, fb_l2_rd_ptr_sel_2_2, fb_l2_rd_ptr_sel_1_1, fb_l2_rd_ptr_sel_0_0
    )
    fill_complete_sel_0_0 <= (fill_complete_c4[0] & (~rst_tri_en))
    fill_complete_sel_1_1 <= (fill_complete_c4[1] & (~rst_tri_en))
    fill_complete_sel_2_2 <= (fill_complete_c4[2] & (~rst_tri_en))
    fill_complete_sel_3_3 <= (fill_complete_0to3_def | rst_tri_en)
    fill_complete_sel_4_4 <= (fill_complete_c4[4] & (~rst_tri_en))
    fill_complete_sel_5_5 <= (fill_complete_c4[5] & (~rst_tri_en))
    fill_complete_sel_6_6 <= (fill_complete_c4[6] & (~rst_tri_en))
    fill_complete_sel_7_7 <= (fill_complete_4to7_def | rst_tri_en)
    fill_complete_sel <= cat(
      fill_complete_sel_7_7, fill_complete_sel_6_6, fill_complete_sel_5_5, fill_complete_sel_4_4,
      fill_complete_sel_3_3, fill_complete_sel_2_2, fill_complete_sel_1_1, fill_complete_sel_0_0
    )
    enc_hit_vec_c2_0_0 <= (((fb_hit_vec_c2[1] | fb_hit_vec_c2[3]) | fb_hit_vec_c2[5]) | fb_hit_vec_c2[7])
    enc_hit_vec_c2_1_1 <= (((fb_hit_vec_c2[2] | fb_hit_vec_c2[3]) | fb_hit_vec_c2[6]) | fb_hit_vec_c2[7])
    enc_hit_vec_c2_2_2 <= (((fb_hit_vec_c2[4] | fb_hit_vec_c2[5]) | fb_hit_vec_c2[6]) | fb_hit_vec_c2[7])
    enc_hit_vec_c2 <= cat(enc_hit_vec_c2_2_2, enc_hit_vec_c2_1_1, enc_hit_vec_c2_0_0)
    pick_quad_in_0_0 <= reduce_or(pick_quad0_in)
    pick_quad_in_1_1 <= reduce_or(pick_quad1_in)
    pick_quad_in <= cat(pick_quad_in_1_1, pick_quad_in_0_0)
    _pick_quad0_sel_0_0_15 = (pick_s0_quad0 | (pick_s1_quad0 & (~((pick_quad0_in[1] | pick_quad0_in[2]) | pick_quad0_in[3]))))
    _pick_quad0_sel_0_0_16 = ((_pick_quad0_sel_0_0_15 | (pick_s2_quad0 & (~(pick_quad0_in[2] | pick_quad0_in[3])))) | (pick_s3_quad0 & (~pick_quad0_in[3])))
    pick_quad0_sel_0_0 <= (pick_quad0_in[0] & _pick_quad0_sel_0_0_16)
    _pick_quad0_sel_1_1_17 = (pick_s1_quad0 | (pick_s2_quad0 & (~((pick_quad0_in[2] | pick_quad0_in[3]) | pick_quad0_in[0]))))
    _pick_quad0_sel_1_1_18 = ((_pick_quad0_sel_1_1_17 | (pick_s3_quad0 & (~(pick_quad0_in[3] | pick_quad0_in[0])))) | (pick_s0_quad0 & (~pick_quad0_in[0])))
    pick_quad0_sel_1_1 <= (pick_quad0_in[1] & _pick_quad0_sel_1_1_18)
    _pick_quad0_sel_2_2_19 = (pick_s2_quad0 | (pick_s3_quad0 & (~((pick_quad0_in[3] | pick_quad0_in[0]) | pick_quad0_in[1]))))
    _pick_quad0_sel_2_2_20 = ((_pick_quad0_sel_2_2_19 | (pick_s0_quad0 & (~(pick_quad0_in[0] | pick_quad0_in[1])))) | (pick_s1_quad0 & (~pick_quad0_in[1])))
    pick_quad0_sel_2_2 <= (pick_quad0_in[2] & _pick_quad0_sel_2_2_20)
    _pick_quad0_sel_3_3_21 = (pick_s3_quad0 | (pick_s0_quad0 & (~((pick_quad0_in[0] | pick_quad0_in[1]) | pick_quad0_in[2]))))
    _pick_quad0_sel_3_3_22 = ((_pick_quad0_sel_3_3_21 | (pick_s1_quad0 & (~(pick_quad0_in[1] | pick_quad0_in[2])))) | (pick_s2_quad0 & (~pick_quad0_in[2])))
    pick_quad0_sel_3_3 <= (pick_quad0_in[3] & _pick_quad0_sel_3_3_22)
    pick_quad0_sel <= cat(pick_quad0_sel_3_3, pick_quad0_sel_2_2, pick_quad0_sel_1_1, pick_quad0_sel_0_0)
    _pick_quad1_sel_0_0_23 = (pick_s0_quad1 | (pick_s1_quad1 & (~((pick_quad1_in[1] | pick_quad1_in[2]) | pick_quad1_in[3]))))
    _pick_quad1_sel_0_0_24 = ((_pick_quad1_sel_0_0_23 | (pick_s2_quad1 & (~(pick_quad1_in[2] | pick_quad1_in[3])))) | (pick_s3_quad1 & (~pick_quad1_in[3])))
    pick_quad1_sel_0_0 <= (pick_quad1_in[0] & _pick_quad1_sel_0_0_24)
    _pick_quad1_sel_1_1_25 = (pick_s1_quad1 | (pick_s2_quad1 & (~((pick_quad1_in[2] | pick_quad1_in[3]) | pick_quad1_in[0]))))
    _pick_quad1_sel_1_1_26 = ((_pick_quad1_sel_1_1_25 | (pick_s3_quad1 & (~(pick_quad1_in[3] | pick_quad1_in[0])))) | (pick_s0_quad1 & (~pick_quad1_in[0])))
    pick_quad1_sel_1_1 <= (pick_quad1_in[1] & _pick_quad1_sel_1_1_26)
    _pick_quad1_sel_2_2_27 = (pick_s2_quad1 | (pick_s3_quad1 & (~((pick_quad1_in[3] | pick_quad1_in[0]) | pick_quad1_in[1]))))
    _pick_quad1_sel_2_2_28 = ((_pick_quad1_sel_2_2_27 | (pick_s0_quad1 & (~(pick_quad1_in[0] | pick_quad1_in[1])))) | (pick_s1_quad1 & (~pick_quad1_in[1])))
    pick_quad1_sel_2_2 <= (pick_quad1_in[2] & _pick_quad1_sel_2_2_28)
    _pick_quad1_sel_3_3_29 = (pick_s3_quad1 | (pick_s0_quad1 & (~((pick_quad1_in[0] | pick_quad1_in[1]) | pick_quad1_in[2]))))
    _pick_quad1_sel_3_3_30 = ((_pick_quad1_sel_3_3_29 | (pick_s1_quad1 & (~(pick_quad1_in[1] | pick_quad1_in[2])))) | (pick_s2_quad1 & (~pick_quad1_in[2])))
    pick_quad1_sel_3_3 <= (pick_quad1_in[3] & _pick_quad1_sel_3_3_30)
    pick_quad1_sel <= cat(pick_quad1_sel_3_3, pick_quad1_sel_2_2, pick_quad1_sel_1_1, pick_quad1_sel_0_0)
    pick_quad_sel_0_0 <= (pick_quad_in_0_0 & (pick_quad_s0 | (pick_quad_s1 & (~pick_quad_in_1_1))))
    pick_quad_sel_1_1 <= (pick_quad_in_1_1 & (pick_quad_s1 | (pick_quad_s0 & (~pick_quad_in_0_0))))
    pick_quad_sel <= cat(pick_quad_sel_1_1, pick_quad_sel_0_0)
    fb_l2_rd_ptr_in_3_0 <= (pick_quad0_sel & pick_quad_sel_0_0.replicate(4))
    fb_l2_rd_ptr_in_7_4 <= (pick_quad1_sel & pick_quad_sel_1_1.replicate(4))
    fb_l2_rd_ptr_in <= cat(fb_l2_rd_ptr_in_7_4, fb_l2_rd_ptr_in_3_0)
    fb_cerr_in_0_0 <= (((dram_rd_req_id_r3 == lit(0, width: 3)) & secc_err_r3) & dram_data_vld_r3)
    fb_cerr_in_1_1 <= (((dram_rd_req_id_r3 == lit(1, width: 3)) & secc_err_r3) & dram_data_vld_r3)
    fb_cerr_in_2_2 <= (((dram_rd_req_id_r3 == lit(2, width: 3)) & secc_err_r3) & dram_data_vld_r3)
    fb_cerr_in_3_3 <= (((dram_rd_req_id_r3 == lit(3, width: 3)) & secc_err_r3) & dram_data_vld_r3)
    fb_cerr_in_4_4 <= (((dram_rd_req_id_r3 == lit(4, width: 3)) & secc_err_r3) & dram_data_vld_r3)
    fb_cerr_in_5_5 <= (((dram_rd_req_id_r3 == lit(5, width: 3)) & secc_err_r3) & dram_data_vld_r3)
    fb_cerr_in_6_6 <= (((dram_rd_req_id_r3 == lit(6, width: 3)) & secc_err_r3) & dram_data_vld_r3)
    fb_cerr_in_7_7 <= (((dram_rd_req_id_r3 == lit(7, width: 3)) & secc_err_r3) & dram_data_vld_r3)
    fb_cerr_in <= cat(
      fb_cerr_in_7_7, fb_cerr_in_6_6, fb_cerr_in_5_5, fb_cerr_in_4_4, fb_cerr_in_3_3, fb_cerr_in_2_2,
      fb_cerr_in_1_1, fb_cerr_in_0_0
    )
    fb_uerr_in_0_0 <= (((dram_rd_req_id_r3 == lit(0, width: 3)) & mecc_err_r3) & dram_data_vld_r3)
    fb_uerr_in_1_1 <= (((dram_rd_req_id_r3 == lit(1, width: 3)) & mecc_err_r3) & dram_data_vld_r3)
    fb_uerr_in_2_2 <= (((dram_rd_req_id_r3 == lit(2, width: 3)) & mecc_err_r3) & dram_data_vld_r3)
    fb_uerr_in_3_3 <= (((dram_rd_req_id_r3 == lit(3, width: 3)) & mecc_err_r3) & dram_data_vld_r3)
    fb_uerr_in_4_4 <= (((dram_rd_req_id_r3 == lit(4, width: 3)) & mecc_err_r3) & dram_data_vld_r3)
    fb_uerr_in_5_5 <= (((dram_rd_req_id_r3 == lit(5, width: 3)) & mecc_err_r3) & dram_data_vld_r3)
    fb_uerr_in_6_6 <= (((dram_rd_req_id_r3 == lit(6, width: 3)) & mecc_err_r3) & dram_data_vld_r3)
    fb_uerr_in_7_7 <= (((dram_rd_req_id_r3 == lit(7, width: 3)) & mecc_err_r3) & dram_data_vld_r3)
    fb_uerr_in <= cat(
      fb_uerr_in_7_7, fb_uerr_in_6_6, fb_uerr_in_5_5, fb_uerr_in_4_4, fb_uerr_in_3_3, fb_uerr_in_2_2,
      fb_uerr_in_1_1, fb_uerr_in_0_0
    )
    fb_stinst <= cat(
      ff_stinst_7_q, ff_stinst_6_q, ff_stinst_5_q, ff_stinst_4_q, ff_stinst_3_q, ff_stinst_2_q,
      ff_stinst_1_q, ff_stinst_0_q
    )
    fb_nofill <= cat(
      ff_nofill_7_q, ff_nofill_6_q, ff_nofill_5_q, ff_nofill_4_q, ff_nofill_3_q, ff_nofill_2_q,
      ff_nofill_1_q, ff_nofill_0_q
    )
    so <= lit(0, width: 1)
  end
end
