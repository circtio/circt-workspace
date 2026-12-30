# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_mbctl.v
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

# design/sys/iop/sctag/rtl/sctag_mbctl.v:35 (fixed configuration)
class SctagMbctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_mbctl"
  end

  output :so
  output :mbctl_arbctl_cnt12_px2_prev
  output :mbctl_arbctl_snp_cnt8_px1
  output :mbctl_arbctl_vld_px1
  output :mbctl_nondep_fbhit_c3
  output :mbctl_hit_c3
  output :mbctl_arbctl_hit_c3
  output :mbctl_arbdp_ctrue_px2
  output :mbctl_arb_l2rd_en
  output :mbctl_arb_dramrd_en
  output :mbctl_tagctl_hit_unqual_c2
  output :mbctl_corr_err_c2
  output :mbctl_uncorr_err_c2
  output :mbctl_wr64_miss_comp_c3
  output :mbctl_wbctl_mbid_c4, width: 4
  output :mbf_insert_mbid_c4, width: 4
  output :mbf_insert_c4
  output :mbctl_hit_c4
  output :mbf_delete_c4
  output :mbctl_fbctl_next_vld_c4
  output :mbctl_fbctl_next_link_c4, width: 4
  output :mbctl_fbctl_dram_pick
  output :mbctl_fbctl_fbid, width: 3
  output :mbctl_fbctl_way, width: 4
  output :mbctl_fbctl_way_fbid_vld
  output :mbtag_wr_en_c2
  output :mb_write_wl, width: 16
  output :mbctl_buf_rd_en
  output :mb_read_wl, width: 16
  output :mbctl_dep_c8
  output :mb_data_write_wl, width: 16
  output :mbctl_evict_c8
  output :mbctl_tecc_c8
  output :mbctl_mbentry_c8, width: 4
  output :mbdata_wr_en_c8
  output :sctag_dram_rd_req
  output :sctag_dram_rd_dummy_req
  input :tagctl_miss_unqual_c2
  input :tagctl_hit_unqual_c2
  input :tagctl_hit_c3
  input :tagctl_lru_way_c4, width: 4
  input :tagctl_rdma_vld_px0_p
  input :mbctl_rdma_reg_vld_c2
  input :tagctl_hit_not_comp_c3
  input :alt_tagctl_miss_unqual_c3
  input :arbdp_pst_with_ctrue_c2
  input :arbdp_mbctl_pst_no_ctrue_c2
  input :decdp_cas2_inst_c2
  input :arbdp_inst_mb_c2
  input :decdp_pst_inst_c2
  input :decdp_cas1_inst_c2
  input :arbdp_inst_mb_entry_c1, width: 4
  input :arbdp_tecc_inst_mb_c8
  input :arbdp_rdma_inst_c1
  input :decdp_ld64_inst_c2
  input :decdp_wr64_inst_c2
  input :decdp_bis_inst_c3
  input :arbctl_csr_st_c2
  input :arbctl_evict_vld_c2
  input :arbctl_mbctl_inst_vld_c2
  input :arbctl_pst_ctrue_en_c8
  input :arbctl_mbctl_hit_off_c1
  input :arbctl_evict_tecc_vld_c2
  input :arbdp_inst_dep_c2
  input :arbdp_addr_c1c2comp_c1
  input :arbdp_addr_c1c3comp_c1
  input :idx_c1c2comp_c1
  input :idx_c1c3comp_c1
  input :arbctl_mbctl_cas1_hit_c8
  input :arbctl_mbctl_ctrue_c9
  input :arbctl_mbctl_mbsel_c1
  input :mb_cam_match, width: 16
  input :mb_cam_match_idx, width: 16
  input :decc_uncorr_err_c8
  input :decc_spcd_corr_err_c8
  input :decc_spcfb_corr_err_c8
  input :fbctl_mbctl_match_c2
  input :fbctl_mbctl_stinst_match_c2
  input :fbctl_mbctl_entry_avail
  input :fbf_ready_miss_r1
  input :fbf_enc_ld_mbid_r1, width: 4
  input :fbf_st_or_dep_rdy_c4
  input :fbf_enc_dep_mbid_c4, width: 4
  input :fb_count_eq_0
  input :fbctl_mbctl_fbid_d2, width: 3
  input :fbctl_mbctl_nofill_d2
  input :wbctl_hit_unqual_c2
  input :wbctl_mbctl_dep_rdy_en
  input :wbctl_mbctl_dep_mbid, width: 4
  input :rdmatctl_hit_unqual_c2
  input :rdmatctl_mbctl_dep_mbid, width: 4
  input :rdmatctl_mbctl_dep_rdy_en
  input :tagctl_mbctl_par_err_c3
  input :dram_sctag_rd_ack
  input :l2_bypass_mode_on
  input :l2_dir_map_on
  input :rclk
  input :arst_l
  input :grst_l
  input :dbginit_l
  input :si
  input :se
  input :rst_tri_en
  input :arbctl_tecc_c2
  input :arbctl_mbctl_inval_inst_c2

  wire :mbf_insert_c2
  wire :mbf_delete_miss_c2
  wire :mbf_delete_c2
  wire :mbf_delete_c3
  wire :reset_valid_bit_c3, width: 16
  wire :mb_write_ptr_c2, width: 16
  wire :mb_write_ptr_c3, width: 16
  wire :mb_entry_c3, width: 4
  wire :dec_mb_entry_c3, width: 16
  wire :mb_count_prev, width: 5
  wire :mb_count_c4, width: 5
  wire :mb_count_plus1, width: 5
  wire :mb_count_minus1, width: 5
  wire :cnt_reset
  wire :mb_count_en
  wire :mb_tag_wr_wl_c3, width: 16
  wire :inst_mb_entry_c2, width: 4
  wire :cam_hit_vec_c1, width: 16
  wire :hit_off_bypass_vec_c1, width: 16
  wire :hit_on_bypass_vec_c1, width: 16
  wire :tmp_cam_hit_vec_c1, width: 16
  wire :tmp_cam_hit_vec_c2, width: 16
  wire :tmp_cam_hit_c2
  wire :mbctl_hit_c2
  wire :mbctl_hit_vec_c2, width: 16
  wire :mbctl_hit_vec_c3, width: 16
  wire :dec_mb_entry_c2, width: 16
  wire :inst_mb_c3
  wire :mb_inst_vld_c3
  wire :mb_rewrite_en_c3
  wire :mbdata_wr_en_c3
  wire :mbdata_wr_en_c4
  wire :mbdata_wr_en_c5
  wire :mbdata_wr_en_c6
  wire :mbdata_wr_en_c7
  wire :enc_tag_wr_wl_c2, width: 4
  wire :enc_tag_wr_wl_c3, width: 4
  wire :insert_ptr_c8, width: 16
  wire :mb_data_wr_wl_c8, width: 16
  wire :enc_data_wr_wl_c4, width: 4
  wire :enc_data_wr_wl_c5, width: 4
  wire :enc_data_wr_wl_c6, width: 4
  wire :enc_data_wr_wl_c7, width: 4
  wire :enc_data_wr_wl_c8, width: 4
  wire :mb_valid_prev, width: 16
  wire :mb_valid, width: 16
  wire :mb_bis_prev, width: 16
  wire :mb_bis, width: 16
  wire :mb_rdma_prev, width: 16
  wire :mb_rdma, width: 16
  wire :mb_young_prev, width: 16
  wire :mb_young, width: 16
  wire :mb_ctrue_prev, width: 16
  wire :mb_ctrue, width: 16
  wire :mb_dram_ready, width: 16
  wire :mb_dram_ready_in, width: 16
  wire :mb_evict_ready, width: 16
  wire :mb_evict_ready_in, width: 16
  wire :mb_tecc_ready, width: 16
  wire :mb_tecc_ready_in, width: 16
  wire :mb_data_vld_in, width: 16
  wire :mb_data_vld, width: 16
  wire :mb_l2_ready_in, width: 16
  wire :mb_l2_ready, width: 16
  wire :mb_way_vld_in, width: 16
  wire :mb_way_vld, width: 16
  wire :mb_fbid_vld_in, width: 16
  wire :mb_fbid_vld, width: 16
  wire :mb_corr_err_in, width: 16
  wire :mb_corr_err, width: 16
  wire :mb_uncorr_err_in, width: 16
  wire :mb_uncorr_err, width: 16
  wire :way0, width: 4
  wire :way1, width: 4
  wire :way2, width: 4
  wire :way3, width: 4
  wire :way4, width: 4
  wire :way5, width: 4
  wire :way6, width: 4
  wire :way7, width: 4
  wire :way8, width: 4
  wire :way9, width: 4
  wire :way10, width: 4
  wire :way11, width: 4
  wire :way12, width: 4
  wire :way13, width: 4
  wire :way14, width: 4
  wire :way15, width: 4
  wire :next_link_entry0, width: 4
  wire :next_link_entry1, width: 4
  wire :next_link_entry2, width: 4
  wire :next_link_entry3, width: 4
  wire :next_link_entry4, width: 4
  wire :next_link_entry5, width: 4
  wire :next_link_entry6, width: 4
  wire :next_link_entry7, width: 4
  wire :next_link_entry8, width: 4
  wire :next_link_entry9, width: 4
  wire :next_link_entry10, width: 4
  wire :next_link_entry11, width: 4
  wire :next_link_entry12, width: 4
  wire :next_link_entry13, width: 4
  wire :next_link_entry14, width: 4
  wire :next_link_entry15, width: 4
  wire :fbid0, width: 3
  wire :fbid1, width: 3
  wire :fbid2, width: 3
  wire :fbid3, width: 3
  wire :fbid4, width: 3
  wire :fbid5, width: 3
  wire :fbid6, width: 3
  wire :fbid7, width: 3
  wire :fbid8, width: 3
  wire :fbid9, width: 3
  wire :fbid10, width: 3
  wire :fbid11, width: 3
  wire :fbid12, width: 3
  wire :fbid13, width: 3
  wire :fbid14, width: 3
  wire :fbid15, width: 3
  wire :mb_way_fb_vld_reset, width: 16
  wire :way_fbid_vld, width: 16
  wire :sel_0to3
  wire :sel_4to7
  wire :sel_8to11
  wire :sel_12to15
  wire :sel_default_0123
  wire :sel_default_4567
  wire :sel_default_89ab
  wire :sel_default_cdef
  wire :sel_default_nlink
  wire :mbctl_next_vld_c3
  wire :mbctl_next_link_c3, width: 4
  wire :inst_mb_c4
  wire :inst_mb_c5
  wire :inst_mb_c6
  wire :inst_mb_c7
  wire :inst_mb_c8
  wire :cas_rdy_set_c9, width: 16
  wire :cas_ctrue_set_c9, width: 16
  wire :mbctl_ctrue_rdy_entry, width: 4
  wire :nextlink_id0123, width: 4
  wire :nextlink_id4567, width: 4
  wire :nextlink_id89ab, width: 4
  wire :nextlink_idcdef, width: 4
  wire :next_link_wr_en_c3, width: 16
  wire :enc_data_wr_wl_c3, width: 4
  wire :mb_hit_off_c1_d1
  wire :mbctl_dep_inst_c3
  wire :mbctl_dep_inst_c4
  wire :mbctl_dep_inst_c5
  wire :mbctl_dep_inst_c6
  wire :mbctl_dep_inst_c7
  wire :mbctl_mark_evict_tmp_c2
  wire :mbctl_mark_evict_tmp_c3
  wire :mbctl_mark_dram_rdy_c3
  wire :dram_rdy_c4
  wire :dram_rdy_c5
  wire :dram_rdy_c6
  wire :dram_rdy_c7
  wire :dram_rdy_c8
  wire :mbctl_evict_c7
  wire :mbctl_tecc_c4
  wire :mbctl_tecc_c5
  wire :mbctl_tecc_c6
  wire :mbctl_tecc_c7
  wire :dram_ready_set_c8, width: 16
  wire :reset_dram_ready, width: 16
  wire :dram_pick
  wire :dram_ack_pending_in
  wire :dram_ack_pend_state
  wire :dram_sctag_rd_ack_d1
  wire :ready_miss_r2
  wire :ld_mbid_r2, width: 4
  wire :mb_miss_rdy_r2, width: 16
  wire :st_or_dep_rdy_c5
  wire :dep_mbid_c5, width: 4
  wire :fb_dep_rdy_c5, width: 16
  wire :cas1_inst_c3
  wire :mb_dep_rdy_en_c3
  wire :mb_dep_rdy_en_c4
  wire :mb_dep_rdy_c4, width: 16
  wire :wbb_dep_mbid_d1, width: 4
  wire :wbb_dep_rdy_en_d1
  wire :wbb_dep_rdy_d1, width: 16
  wire :rdmat_dep_rdy_en_d1
  wire :rdmat_dep_mbid_d1, width: 4
  wire :rdmat_dep_rdy_d1, width: 16
  wire :mbid_vld_in
  wire :mbid_vld
  wire :set_mbid_vld
  wire :reset_mbid_vld
  wire :set_mbid_vld_prev
  wire :rdy_csr_inst_en
  wire :csr_mbid, width: 4
  wire :csr_inst_rdy, width: 16
  wire :cas2_or_pst_rdy_c8, width: 16
  wire :dram_pick_prev
  wire :l2_pick_vec, width: 16
  wire :dram_pick_vec, width: 16
  wire :mb_read_pick_vec, width: 16
  wire :pick_quad0_in, width: 4
  wire :pick_quad1_in, width: 4
  wire :pick_quad2_in, width: 4
  wire :pick_quad3_in, width: 4
  wire :pick_quad_in, width: 4
  wire :sel_dram_lshift
  wire :sel_dram_same
  wire :dram_pick_state_lshift, width: 4
  wire :dram_pick_state, width: 4
  wire :dram_pick_state_prev, width: 4
  wire :sel_dram_lshift_quad0
  wire :sel_dram_same_quad0
  wire :dram_pick_state_lshift_quad0, width: 4
  wire :dram_pick_state_quad0, width: 4
  wire :dram_pick_state_prev_quad0, width: 4
  wire :sel_dram_lshift_quad1
  wire :sel_dram_same_quad1
  wire :dram_pick_state_lshift_quad1, width: 4
  wire :dram_pick_state_quad1, width: 4
  wire :dram_pick_state_prev_quad1, width: 4
  wire :sel_dram_lshift_quad2
  wire :sel_dram_same_quad2
  wire :dram_pick_state_lshift_quad2, width: 4
  wire :dram_pick_state_quad2, width: 4
  wire :dram_pick_state_prev_quad2, width: 4
  wire :sel_dram_lshift_quad3
  wire :sel_dram_same_quad3
  wire :dram_pick_state_lshift_quad3, width: 4
  wire :dram_pick_state_quad3, width: 4
  wire :dram_pick_state_prev_quad3, width: 4
  wire :sel_l2_lshift
  wire :sel_l2_same
  wire :init_pick_state
  wire :l2_pick_state_prev, width: 4
  wire :l2_pick_state_lshift, width: 4
  wire :l2_pick_state, width: 4
  wire :sel_l2_lshift_quad0
  wire :sel_l2_same_quad0
  wire :l2_pick_state_prev_quad0, width: 4
  wire :l2_pick_state_lshift_quad0, width: 4
  wire :l2_pick_state_quad0, width: 4
  wire :sel_l2_lshift_quad1
  wire :sel_l2_same_quad1
  wire :l2_pick_state_prev_quad1, width: 4
  wire :l2_pick_state_lshift_quad1, width: 4
  wire :l2_pick_state_quad1, width: 4
  wire :sel_l2_lshift_quad2
  wire :sel_l2_same_quad2
  wire :l2_pick_state_prev_quad2, width: 4
  wire :l2_pick_state_lshift_quad2, width: 4
  wire :l2_pick_state_quad2, width: 4
  wire :sel_l2_lshift_quad3
  wire :sel_l2_same_quad3
  wire :l2_pick_state_prev_quad3, width: 4
  wire :l2_pick_state_lshift_quad3, width: 4
  wire :l2_pick_state_quad3, width: 4
  wire :pick_state, width: 4
  wire :pick_state_quad0, width: 4
  wire :pick_state_quad1, width: 4
  wire :pick_state_quad2, width: 4
  wire :pick_state_quad3, width: 4
  wire :pick_s0_quad0
  wire :pick_s1_quad0
  wire :pick_s2_quad0
  wire :pick_s3_quad0
  wire :pick_s0_quad1
  wire :pick_s1_quad1
  wire :pick_s2_quad1
  wire :pick_s3_quad1
  wire :pick_s0_quad2
  wire :pick_s1_quad2
  wire :pick_s2_quad2
  wire :pick_s3_quad2
  wire :pick_s0_quad3
  wire :pick_s1_quad3
  wire :pick_s2_quad3
  wire :pick_s3_quad3
  wire :pick_s0
  wire :pick_s1
  wire :pick_s2
  wire :pick_s3
  wire :pick_quad0_sel, width: 4
  wire :pick_quad1_sel, width: 4
  wire :pick_quad2_sel, width: 4
  wire :pick_quad3_sel, width: 4
  wire :pick_quad_sel, width: 4
  wire :picker_out, width: 16
  wire :picker_out_d1, width: 16
  wire :picker_out_d2, width: 16
  wire :picker_out_qual
  wire :l2_pick
  wire :l2_pick_d1
  wire :l2_wait_set
  wire :l2_wait_reset
  wire :l2_wait_in
  wire :l2_wait
  wire :l2_pick_read_ctrue
  wire :evict_vld_unqual_c3
  wire :evict_vld_c3
  wire :evict_vld_c4
  wire :dec_wr_wl_c4, width: 16
  wire :dec_dram_pick_d2, width: 16
  wire :way_fbid_rd_vld_prev
  wire :fbsel_0to3
  wire :fbsel_4to7
  wire :fbsel_8to11
  wire :fbsel_def_0123
  wire :fbsel_def_4567
  wire :fbsel_def_89ab
  wire :fbsel_def_cdef
  wire :fbsel_def_vld
  wire :way0123, width: 4
  wire :way4567, width: 4
  wire :way89ab, width: 4
  wire :waycdef, width: 4
  wire :fbid0123, width: 3
  wire :fbid4567, width: 3
  wire :fbid89ab, width: 3
  wire :fbidcdef, width: 3
  wire :mb_entry_dec_c1, width: 16
  wire :mbctl_corr_err_unqual_c2
  wire :mbctl_uncorr_err_unqual_c2
  wire :mbctl_corr_err_c1
  wire :mbctl_uncorr_err_c1
  wire :mbf_insert_mbid_c3, width: 4
  wire :mbf_insert_c3
  wire :nondep_fbhit_c2_unqual
  wire :rdma_inst_c3
  wire :mb_l2_ready_qual_in, width: 16
  wire :mb_l2_ready_qual, width: 16
  wire :mbf_insert_c3_tmp
  wire :inst_mb_c3_1
  wire :wr64_inst_c3
  wire :mb_rdma_count_en
  wire :mb_rdma_count_c4, width: 4
  wire :mb_rdma_count_plus1, width: 4
  wire :mb_rdma_count_prev, width: 4
  wire :mb_rdma_count_minus1, width: 4
  wire :inc_rdma_cnt_c3
  wire :buffer_miss_vld_c2
  wire :buffer_miss_vld_c3
  wire :rdma_comp_rdy_c3
  wire :rdma_comp_rdy_c4
  wire :rdma_comp_rdy_c5
  wire :rdma_comp_rdy_c6
  wire :rdma_comp_rdy_c7
  wire :rdma_comp_rdy_c8
  wire :wr64_miss_not_comp_c3
  wire :ld64_inst_c3
  wire :ld64_inst_c4
  wire :ld64_inst_c5
  wire :ld64_inst_c6
  wire :ld64_inst_c7
  wire :fbctl_match_c3
  wire :fbctl_match_c3_unqual
  wire :l2_bypass_mode_on_d1
  wire :mbctl_rdma_gate_off_c2
  wire :rdma_reg_vld_c3
  wire :fbctl_stinst_match_c3
  wire :dummy_req_d1
  wire :dummy_req_d2
  wire :mb_cam_hit_vec_c1, width: 16
  wire :tmp_cam_hit_c1_3to0
  wire :tmp_cam_hit_c1_7to4
  wire :tmp_cam_hit_c1_11to8
  wire :tmp_cam_hit_c1_15to12
  wire :tmp_cam_hit_c2_3to0
  wire :tmp_cam_hit_c2_7to4
  wire :tmp_cam_hit_c2_11to8
  wire :tmp_cam_hit_c2_15to12
  wire :l2_dir_map_on_d1
  wire :mbctl_c1c3_match_c1
  wire :mbctl_c1c2_match_c1
  wire :mbctl_c1c2_match_c1_d1
  wire :mb_valid_ifin, width: 16
  wire :dram_pick_1
  wire :dram_pick_2_l
  wire :evict_par_err_c3
  wire :evict_par_err_c4
  wire :evict_par_err_c5
  wire :evict_par_err_c6
  wire :evict_par_err_c7
  wire :mb_tag_wr_wl_c3_tmp, width: 16
  wire :cam_idx_hit_vec_c1, width: 16
  wire :idx_on_bypass_vec_c1, width: 16
  wire :tmp_idx_hit_vec_c1, width: 16
  wire :tmp_idx_hit_vec_c2, width: 16
  wire :mbctl_idx_hit_vec_c2, width: 16
  wire :mbctl_idx_hit_vec_c3, width: 16
  wire :tmp_hit_unqual_c2
  wire :nondep_fbhit_c3_unqual
  wire :hit_vec_qual
  wire :idx_hit_vec_qual
  wire :mbissue_inst_vld_c2
  wire :cout1, width: 2
  wire :cout2, width: 2
  wire :cout3, width: 2
  wire :cout4, width: 2
  wire :cout5, width: 2
  wire :cout2_1, width: 3
  wire :cout2_2, width: 3
  wire :cout2_3, width: 3
  wire :cout3_tmp, width: 4
  wire :cout3_final, width: 5
  wire :set_mb_idx_full_c4
  wire :reset_mb_idx_full_c4
  wire :mb_idx_count_full_c4
  wire :mb_idx_count_full_c5
  wire :hit_count_c4, width: 5
  wire :mb_rewrite_en_c4
  wire :mb_rewrite_en_c5
  wire :mb_rewrite_en_c6
  wire :mb_rewrite_en_c7
  wire :mb_rewrite_en_c8
  wire :dec_low_insert_ptr, width: 4
  wire :dec_hi_insert_ptr, width: 4
  wire :mb_inst_vld_c3_1
  wire :mb_way_fb_vld_tmp, width: 16
  wire :mb_way_fb_vld_tmp_0to3
  wire :mb_way_fb_vld_tmp_4to7
  wire :mb_way_fb_vld_tmp_8to11
  wire :dbb_rst_l
  wire :mbctl_tecc_c3
  wire :tagctl_hit_unqual_c3
  wire :mb_inst_vld_c3_2
  wire :mbctl_c1c2_match_c1_d1_1
  wire :mbf_insert_c3_tmp_1
  wire :mbf_delete_c3_tmp_1
  wire :inst_mb_c3_2
  wire :dram_pick_2
  wire :evict_tecc_vld_c3
  wire :mbctl_dep_inst_c2
  wire :dep_inst_c3
  wire :tecc_c3
  wire :inst_mb_c9
  wire :enc_data_wr_wl_c9, width: 4
  wire :cas1_hit_c9
  wire :uncorr_err_c9
  wire :pst_ctrue_set_c8, width: 16
  wire :mbctl_corr_err_c8
  wire :rdma_inst_c2
  wire :fbsel_0to3_d1
  wire :fbsel_4to7_d1
  wire :fbsel_8to11_d1
  wire :fbsel_def_vld_d1
  wire :sel_mux0
  wire :sel_mux1
  wire :sel_mux2
  wire :sel_mux3
  wire :way0123_d1, width: 4
  wire :way4567_d1, width: 4
  wire :way89ab_d1, width: 4
  wire :waycdef_d1, width: 4
  wire :fbid0123_d1, width: 3
  wire :fbid4567_d1, width: 3
  wire :fbid89ab_d1, width: 3
  wire :fbidcdef_d1, width: 3
  wire :enc_data_wr_wl_c7_1, width: 4
  wire :mb_entry_c3_1, width: 4
  wire :mb_inval_inst_c3
  wire :mbf_delete_c3_tmp
  wire :idx_c1c2comp_c1_d1
  wire :mbctl_dep_inst_c3_tmp
  wire :dram_pick_d1
  wire :dram_pick_d2
  wire :reset_flop_si
  wire :ff_tagctl_hit_unqual_c3_si
  wire :ff_mbf_insert_c3_si
  wire :ff_mbf_insert_c3_1_si
  wire :ff_inst_mb_c3_1_si
  wire :ff_mbf_delete_c3_si
  wire :ff_mbf_delete_c3_1_si
  wire :ff_mbctl_nondep_fbhit_c3_si
  wire :mux_mbf_count_dout, width: 5
  wire :mux_mbf_count_sel1
  wire :ff_mb_count_c4_q, width: 5
  wire :ff_mb_count_c4_si, width: 5
  wire :ff_rdma_inst_c2_si
  wire :ff_rdma_inst_c3_si
  wire :mux_mbf_rdma_count_dout, width: 4
  wire :mux_mbf_rdma_count_sel1
  wire :ff_mb_rdma_count_c4_q, width: 4
  wire :ff_mb_rdma_count_c4_si, width: 4
  wire :ff_inst_mb_entry_c2_q, width: 4
  wire :ff_inst_mb_entry_c2_si, width: 4
  wire :ff_l2_dir_map_on_d1_si
  wire :ff_tmp_cam_hit_c2_3to0_si
  wire :ff_tmp_cam_hit_c1_7to4_si
  wire :ff_tmp_cam_hit_c2_11to8_si
  wire :ff_tmp_cam_hit_c2_15to12_si
  wire :ff_tmp_cam_hit_vec_c2_q, width: 16
  wire :ff_tmp_cam_hit_vec_c2_si, width: 16
  wire :ff_tmp_idx_hit_vec_c2_q, width: 16
  wire :ff_tmp_idx_hit_vec_c2_si, width: 16
  wire :ff_mbctl_c1c2_match_c1_d1_si
  wire :ff_mbctl_c1c2_match_c1_d1_1_si
  wire :ff_mb_hit_off_c1_d1_si
  wire :ff_mbctl_hit_vec_c3_q, width: 16
  wire :ff_mbctl_hit_vec_c3_si, width: 16
  wire :ff_idx_c1c2comp_c1_d1_si
  wire :ff_mbctl_idx_hit_vec_c3_q, width: 16
  wire :ff_mbctl_idx_hit_vec_c3_si, width: 16
  wire :bit0_2_cout
  wire :bit0_2_sum
  wire :bit0_2_oper1
  wire :bit0_2_oper2
  wire :bit0_2_cin
  wire :bit3_5_cout
  wire :bit3_5_sum
  wire :bit3_5_oper1
  wire :bit3_5_oper2
  wire :bit3_5_cin
  wire :bit6_8_cout
  wire :bit6_8_sum
  wire :bit6_8_oper1
  wire :bit6_8_oper2
  wire :bit6_8_cin
  wire :bit9_11_cout
  wire :bit9_11_sum
  wire :bit9_11_oper1
  wire :bit9_11_oper2
  wire :bit9_11_cin
  wire :bit12_14_cout
  wire :bit12_14_sum
  wire :bit12_14_oper1
  wire :bit12_14_oper2
  wire :bit12_14_cin
  wire :bits0_5_sum, width: 2
  wire :bits0_5_cout
  wire :bits0_5_cin
  wire :bits6_11_sum, width: 2
  wire :bits6_11_cout
  wire :bits6_11_cin
  wire :bits12_16_sum, width: 2
  wire :bits12_16_cout
  wire :bits12_16_oper2, width: 2
  wire :bits12_16_cin
  wire :bits0_10_sum, width: 3
  wire :bits0_10_cout
  wire :bits0_10_cin
  wire :bits0_15_sum, width: 4
  wire :bits0_15_cout
  wire :bits0_15_oper2, width: 4
  wire :bits0_15_cin
  wire :ff_hit_count_c4_q, width: 5
  wire :ff_hit_count_c4_si, width: 5
  wire :ff_mb_idx_count_full_c5_si
  wire :ff_inst_mb_c3_si
  wire :ff_inst_mb_c3_2_si
  wire :ff_mb_inst_vld_c3_si
  wire :ff_mb_inst_vld_c3_1_si
  wire :ff_mb_inst_vld_c3_2_si
  wire :ff_mb_rewrite_en_c4_si
  wire :ff_mb_rewrite_en_c5_si
  wire :ff_mb_rewrite_en_c6_si
  wire :ff_mb_rewrite_en_c7_si
  wire :ff_mb_rewrite_en_c8_si
  wire :ff_mbdata_wr_en_c4_si
  wire :ff_mbdata_wr_en_c5_si
  wire :ff_mbdata_wr_en_c6_si
  wire :ff_mbdata_wr_en_c7_si
  wire :ff_mbdata_wr_en_c8_si
  wire :ff_enc_tag_wr_wl_c3_q, width: 4
  wire :ff_enc_tag_wr_wl_c3_si, width: 4
  wire :mux_enc_data_wr_wl_c3_dout, width: 4
  wire :mux_enc_data_wr_wl_c3_sel2
  wire :ff_enc_data_wr_wl_c4_q, width: 4
  wire :ff_enc_data_wr_wl_c4_si, width: 4
  wire :ff_enc_data_wr_wl_c5_q, width: 4
  wire :ff_enc_data_wr_wl_c5_si, width: 4
  wire :ff_enc_data_wr_wl_c6_q, width: 4
  wire :ff_enc_data_wr_wl_c6_si, width: 4
  wire :ff_enc_data_wr_wl_c7_q, width: 4
  wire :ff_enc_data_wr_wl_c7_si, width: 4
  wire :ff_enc_data_wr_wl_c8_q, width: 4
  wire :ff_enc_data_wr_wl_c8_si, width: 4
  wire :ff_enc_data_wr_wl_c9_q, width: 4
  wire :ff_enc_data_wr_wl_c9_si, width: 4
  wire :ff_mbf_dep_c3_si
  wire :ff_dep_inst_c3_si
  wire :ff_tecc_c3_si
  wire :ff_mbf_dep_c4_si
  wire :ff_mbf_dep_c5_si
  wire :ff_mbf_dep_c6_si
  wire :ff_mbf_dep_c7_si
  wire :ff_mbf_dep_c8_si
  wire :ff_mbctl_mark_evict_tmp_c3_si
  wire :ff_evict_vld_unqual_c3_si
  wire :ff_decdp_wr64_inst_c3_si
  wire :ff_decdp_ld64_inst_c3_si
  wire :ff_ld64_inst_c4_si
  wire :ff_ld64_inst_c5_si
  wire :ff_ld64_inst_c6_si
  wire :ff_ld64_inst_c7_si
  wire :ff_dram_rdy_c4_si
  wire :ff_dram_rdy_c5_si
  wire :ff_dram_rdy_c6_si
  wire :ff_dram_rdy_c7_si
  wire :ff_dram_rdy_c8_si
  wire :ff_evict_par_err_c3_si
  wire :ff_evict_par_err_c4_si
  wire :ff_evict_par_err_c5_si
  wire :ff_evict_par_err_c6_si
  wire :ff_evict_par_err_c7_si
  wire :ff_mbctl_evict_c8_si
  wire :ff_buffer_miss_vld_c3_si
  wire :ff_rdma_reg_vld_c3_si
  wire :ff_rdma_comp_rdy_c4_si
  wire :ff_rdma_comp_rdy_c5_si
  wire :ff_rdma_comp_rdy_c6_si
  wire :ff_rdma_comp_rdy_c7_si
  wire :ff_rdma_comp_rdy_c8_si
  wire :ff_mbctl_tecc_c4_si
  wire :ff_mbctl_tecc_c5_si
  wire :ff_mbctl_tecc_c6_si
  wire :ff_mbctl_tecc_c7_si
  wire :ff_mbctl_tecc_c8_si
  wire :ff_mb_write_ptr_c3_q, width: 16
  wire :ff_mb_write_ptr_c3_si, width: 16
  wire :ff_mb_entry_c3_q, width: 4
  wire :ff_mb_entry_c3_si, width: 4
  wire :ff_mb_entry_c3_1_q, width: 4
  wire :ff_mb_entry_c3_1_si, width: 4
  wire :ff_valid_bit_q, width: 16
  wire :ff_valid_bit_si, width: 16
  wire :ff_rdma_bit_q, width: 16
  wire :ff_rdma_bit_si, width: 16
  wire :ff_bis_bit_q, width: 16
  wire :ff_bis_bit_si, width: 16
  wire :ff_dram_ready_bit_q, width: 16
  wire :ff_dram_ready_bit_si, width: 16
  wire :ff_young_bit_q, width: 16
  wire :ff_young_bit_si, width: 16
  wire :ff_next_link0_en
  wire :ff_next_link0_q, width: 4
  wire :ff_next_link0_si, width: 4
  wire :ff_next_link1_en
  wire :ff_next_link1_q, width: 4
  wire :ff_next_link1_si, width: 4
  wire :ff_next_link2_en
  wire :ff_next_link2_q, width: 4
  wire :ff_next_link2_si, width: 4
  wire :ff_next_link3_en
  wire :ff_next_link3_q, width: 4
  wire :ff_next_link3_si, width: 4
  wire :ff_next_link4_en
  wire :ff_next_link4_q, width: 4
  wire :ff_next_link4_si, width: 4
  wire :ff_next_link5_en
  wire :ff_next_link5_q, width: 4
  wire :ff_next_link5_si, width: 4
  wire :ff_next_link6_en
  wire :ff_next_link6_q, width: 4
  wire :ff_next_link6_si, width: 4
  wire :ff_next_link7_en
  wire :ff_next_link7_q, width: 4
  wire :ff_next_link7_si, width: 4
  wire :ff_next_link8_en
  wire :ff_next_link8_q, width: 4
  wire :ff_next_link8_si, width: 4
  wire :ff_next_link9_en
  wire :ff_next_link9_q, width: 4
  wire :ff_next_link9_si, width: 4
  wire :ff_next_link10_en
  wire :ff_next_link10_q, width: 4
  wire :ff_next_link10_si, width: 4
  wire :ff_next_link11_en
  wire :ff_next_link11_q, width: 4
  wire :ff_next_link11_si, width: 4
  wire :ff_next_link12_en
  wire :ff_next_link12_q, width: 4
  wire :ff_next_link12_si, width: 4
  wire :ff_next_link13_en
  wire :ff_next_link13_q, width: 4
  wire :ff_next_link13_si, width: 4
  wire :ff_next_link14_en
  wire :ff_next_link14_q, width: 4
  wire :ff_next_link14_si, width: 4
  wire :ff_next_link15_en
  wire :ff_next_link15_q, width: 4
  wire :ff_next_link15_si, width: 4
  wire :ff_inst_mb_c4_si
  wire :ff_inst_mb_c5_si
  wire :ff_inst_mb_c6_si
  wire :ff_inst_mb_c7_si
  wire :ff_inst_mb_c8_si
  wire :ff_inst_mb_c9_si
  wire :ff_enc_data_wr_wl_c7_1_q, width: 4
  wire :ff_enc_data_wr_wl_c7_1_si, width: 4
  wire :mux_ctrue_entry_dout, width: 4
  wire :mux_ctrue_entry_sel1
  wire :ff_cas1_hit_c9_si
  wire :ff_uncorr_err_c9_si
  wire :ff_ctrue_bit_q, width: 16
  wire :ff_ctrue_bit_si, width: 16
  wire :ff_mbf_insert_mbid_c4_q, width: 4
  wire :ff_mbf_insert_mbid_c4_si, width: 4
  wire :ff_mbf_insert_c4_si
  wire :ff_mbctl_hit_c3_si
  wire :ff_mbctl_arbctl_hit_c3_si
  wire :ff_mbctl_hit_c4_si
  wire :ff_mbctl_fbctl_next_vld_c4_si
  wire :ff_mbf_delete_c4_si
  wire :mux_nextlink_0123_dout, width: 4
  wire :mux_nextlink_0123_sel0
  wire :mux_nextlink_0123_sel1
  wire :mux_nextlink_0123_sel2
  wire :mux_nextlink_4567_dout, width: 4
  wire :mux_nextlink_4567_sel0
  wire :mux_nextlink_4567_sel1
  wire :mux_nextlink_4567_sel2
  wire :mux_nextlink_89ab_dout, width: 4
  wire :mux_nextlink_89ab_sel0
  wire :mux_nextlink_89ab_sel1
  wire :mux_nextlink_89ab_sel2
  wire :mux_nextlink_cdef_dout, width: 4
  wire :mux_nextlink_cdef_sel0
  wire :mux_nextlink_cdef_sel1
  wire :mux_nextlink_cdef_sel2
  wire :mux_next_link_c3_dout, width: 4
  wire :ff_mbctl_fbctl_next_link_c4_q, width: 4
  wire :ff_mbctl_fbctl_next_link_c4_si, width: 4
  wire :ff_mb_data_vld_q, width: 16
  wire :ff_mb_data_vld_si, width: 16
  wire :ff_mb_evict_ready_q, width: 16
  wire :ff_mb_evict_ready_si, width: 16
  wire :ff_mb_tecc_ready_q, width: 16
  wire :ff_mb_tecc_ready_si, width: 16
  wire :ff_ready_miss_r2_si
  wire :ff_fbf_enc_ld_mbid_r1_q, width: 4
  wire :ff_fbf_enc_ld_mbid_r1_si, width: 4
  wire :ff_fbf_st_or_dep_rdy_c5_si
  wire :ff_fbf_enc_dep_mbid_c5_q, width: 4
  wire :ff_fbf_enc_dep_mbid_c5_si, width: 4
  wire :ff_decdp_cas1_inst_c2_si
  wire :ff_l2_bypass_mode_on_d1_si
  wire :ff_fbctl_match_c3_si
  wire :ff_fbctl_stinst_match_c3_si
  wire :ff_mb_inval_inst_c3_si
  wire :ff_mb_dep_rdy_en_c4_si
  wire :ff_wbb_dep_rdy_en_d1_si
  wire :ff_dep_mbid_d1_q, width: 4
  wire :ff_dep_mbid_d1_si, width: 4
  wire :ff_rdmatb_dep_rdy_en_d1_si
  wire :ff_dep_rdmat_mbid_d1_q, width: 4
  wire :ff_dep_rdmat_mbid_d1_si, width: 4
  wire :ff_set_mbid_vld_si
  wire :ff_mbid_vld_si
  wire :ff_mbid_q, width: 4
  wire :ff_mbid_si, width: 4
  wire :ff_mb_l2_ready_q, width: 16
  wire :ff_mb_l2_ready_si, width: 16
  wire :ff_l2_pick_d1_si
  wire :ff_l2_wait_si
  wire :ff_read_reg_ctrue_in_si
  wire :ff_dram_sctag_rd_ack_d1_si
  wire :ff_mbctl_fbctl_dram_pick_si
  wire :ff_dram_pick_si
  wire :ff_dram_pick_2_si
  wire :ff_dram_pick_d1_si
  wire :ff_dram_pick_d2_si
  wire :ff_dummy_req_d2_si
  wire :ff_dram_ack_pend_state_si
  wire :ff_evict_vld_c4_si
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
  wire :ff_way8_en
  wire :ff_way8_q, width: 4
  wire :ff_way8_si, width: 4
  wire :ff_way9_en
  wire :ff_way9_q, width: 4
  wire :ff_way9_si, width: 4
  wire :ff_way10_en
  wire :ff_way10_q, width: 4
  wire :ff_way10_si, width: 4
  wire :ff_way11_en
  wire :ff_way11_q, width: 4
  wire :ff_way11_si, width: 4
  wire :ff_way12_en
  wire :ff_way12_q, width: 4
  wire :ff_way12_si, width: 4
  wire :ff_way13_en
  wire :ff_way13_q, width: 4
  wire :ff_way13_si, width: 4
  wire :ff_way14_en
  wire :ff_way14_q, width: 4
  wire :ff_way14_si, width: 4
  wire :ff_way15_en
  wire :ff_way15_q, width: 4
  wire :ff_way15_si, width: 4
  wire :ff_mb_way_vld_q, width: 16
  wire :ff_mb_way_vld_si, width: 16
  wire :ff_fbid0_en
  wire :ff_fbid0_q, width: 3
  wire :ff_fbid0_si, width: 3
  wire :ff_fbid1_en
  wire :ff_fbid1_q, width: 3
  wire :ff_fbid1_si, width: 3
  wire :ff_fbid2_en
  wire :ff_fbid2_q, width: 3
  wire :ff_fbid2_si, width: 3
  wire :ff_fbid3_en
  wire :ff_fbid3_q, width: 3
  wire :ff_fbid3_si, width: 3
  wire :ff_fbid4_en
  wire :ff_fbid4_q, width: 3
  wire :ff_fbid4_si, width: 3
  wire :ff_fbid5_en
  wire :ff_fbid5_q, width: 3
  wire :ff_fbid5_si, width: 3
  wire :ff_fbid6_en
  wire :ff_fbid6_q, width: 3
  wire :ff_fbid6_si, width: 3
  wire :ff_fbid7_en
  wire :ff_fbid7_q, width: 3
  wire :ff_fbid7_si, width: 3
  wire :ff_fbid8_en
  wire :ff_fbid8_q, width: 3
  wire :ff_fbid8_si, width: 3
  wire :ff_fbid9_en
  wire :ff_fbid9_q, width: 3
  wire :ff_fbid9_si, width: 3
  wire :ff_fbid10_en
  wire :ff_fbid10_q, width: 3
  wire :ff_fbid10_si, width: 3
  wire :ff_fbid11_en
  wire :ff_fbid11_q, width: 3
  wire :ff_fbid11_si, width: 3
  wire :ff_fbid12_en
  wire :ff_fbid12_q, width: 3
  wire :ff_fbid12_si, width: 3
  wire :ff_fbid13_en
  wire :ff_fbid13_q, width: 3
  wire :ff_fbid13_si, width: 3
  wire :ff_fbid14_en
  wire :ff_fbid14_q, width: 3
  wire :ff_fbid14_si, width: 3
  wire :ff_fbid15_en
  wire :ff_fbid15_q, width: 3
  wire :ff_fbid15_si, width: 3
  wire :ff_mb_fbid_vld_q, width: 16
  wire :ff_mb_fbid_vld_si, width: 16
  wire :ff_mbctl_fbctl_way_fbid_vld_si
  wire :ff_fbsel_0to3_d1_si
  wire :ff_fbsel_4to7_d1_si
  wire :ff_fbsel_8tob_d1_si
  wire :ff_fbsel_ctof_d1_si
  wire :mux_way_0123_dout, width: 4
  wire :mux_way_0123_sel0
  wire :mux_way_0123_sel1
  wire :mux_way_0123_sel2
  wire :mux_way_4567_dout, width: 4
  wire :mux_way_4567_sel0
  wire :mux_way_4567_sel1
  wire :mux_way_4567_sel2
  wire :mux_way_89ab_dout, width: 4
  wire :mux_way_89ab_sel0
  wire :mux_way_89ab_sel1
  wire :mux_way_89ab_sel2
  wire :mux_way_cdef_dout, width: 4
  wire :mux_way_cdef_sel0
  wire :mux_way_cdef_sel1
  wire :mux_way_cdef_sel2
  wire :ff_mbctl_fbctl_way_0123_q, width: 4
  wire :ff_mbctl_fbctl_way_0123_si, width: 4
  wire :ff_mbctl_fbctl_way_4567_q, width: 4
  wire :ff_mbctl_fbctl_way_4567_si, width: 4
  wire :ff_mbctl_fbctl_way_89ab_q, width: 4
  wire :ff_mbctl_fbctl_way_89ab_si, width: 4
  wire :ff_mbctl_fbctl_way_cdef_q, width: 4
  wire :ff_mbctl_fbctl_way_cdef_si, width: 4
  wire :mux_way_prev_dout, width: 4
  wire :mux_fbid_0123_dout, width: 3
  wire :mux_fbid_0123_sel0
  wire :mux_fbid_0123_sel1
  wire :mux_fbid_0123_sel2
  wire :mux_fbid_4567_dout, width: 3
  wire :mux_fbid_4567_sel0
  wire :mux_fbid_4567_sel1
  wire :mux_fbid_4567_sel2
  wire :mux_fbid_89ab_dout, width: 3
  wire :mux_fbid_89ab_sel0
  wire :mux_fbid_89ab_sel1
  wire :mux_fbid_89ab_sel2
  wire :mux_fbid_cdef_dout, width: 3
  wire :mux_fbid_cdef_sel0
  wire :mux_fbid_cdef_sel1
  wire :mux_fbid_cdef_sel2
  wire :ff_mbctl_fbctl_fbid_0123_q, width: 3
  wire :ff_mbctl_fbctl_fbid_0123_si, width: 3
  wire :ff_mbctl_fbctl_fbid_4567_q, width: 3
  wire :ff_mbctl_fbctl_fbid_4567_si, width: 3
  wire :ff_mbctl_fbctl_fbid_89ab_q, width: 3
  wire :ff_mbctl_fbctl_fbid_89ab_si, width: 3
  wire :ff_mbctl_fbctl_fbid_cdef_q, width: 3
  wire :ff_mbctl_fbctl_fbid_cdef_si, width: 3
  wire :mux_fbid_dout, width: 3
  wire :ff_mb_corr_err_q, width: 16
  wire :ff_mb_corr_err_si, width: 16
  wire :ff_mb_uncorr_err_q, width: 16
  wire :ff_mb_uncorr_err_si, width: 16
  wire :ff_mbctl_corr_err_c2_si
  wire :ff_mbctl_uncorr_err_c2_si
  wire :ff_mb_l2_ready_qual_q, width: 16
  wire :ff_mb_l2_ready_qual_si, width: 16
  wire :ff_dram_pick_1_si
  wire :ff_dram_pick_2_l_din
  wire :ff_dram_pick_2_l_si
  wire :mux_mb_read_pick_vec_dout, width: 16
  wire :mux_dram_st_dout, width: 4
  wire :mux_dram_st_in0, width: 4
  wire :ff_dram_state_q, width: 4
  wire :ff_dram_state_si, width: 4
  wire :mux_dram_st_quad0_dout, width: 4
  wire :mux_dram_st_quad0_in0, width: 4
  wire :ff_dram_state_quad0_q, width: 4
  wire :ff_dram_state_quad0_si, width: 4
  wire :mux_dram_st_quad1_dout, width: 4
  wire :mux_dram_st_quad1_in0, width: 4
  wire :ff_dram_state_quad1_q, width: 4
  wire :ff_dram_state_quad1_si, width: 4
  wire :mux_dram_st_quad2_dout, width: 4
  wire :mux_dram_st_quad2_in0, width: 4
  wire :ff_dram_state_quad2_q, width: 4
  wire :ff_dram_state_quad2_si, width: 4
  wire :mux_dram_st_quad3_dout, width: 4
  wire :mux_dram_st_quad3_in0, width: 4
  wire :ff_dram_state_quad3_q, width: 4
  wire :ff_dram_state_quad3_si, width: 4
  wire :mux_l2_st_dout, width: 4
  wire :mux_l2_st_in0, width: 4
  wire :ff_l2_state_q, width: 4
  wire :ff_l2_state_si, width: 4
  wire :mux_l2_st_quad0_dout, width: 4
  wire :mux_l2_st_quad0_in0, width: 4
  wire :ff_l2_state_quad0_q, width: 4
  wire :ff_l2_state_quad0_si, width: 4
  wire :mux_l2_st_quad1_dout, width: 4
  wire :mux_l2_st_quad1_in0, width: 4
  wire :ff_l2_state_quad1_q, width: 4
  wire :ff_l2_state_quad1_si, width: 4
  wire :mux_l2_st_quad2_dout, width: 4
  wire :mux_l2_st_quad2_in0, width: 4
  wire :ff_l2_state_quad2_q, width: 4
  wire :ff_l2_state_quad2_si, width: 4
  wire :mux_l2_st_quad3_dout, width: 4
  wire :mux_l2_st_quad3_in0, width: 4
  wire :ff_l2_state_quad3_q, width: 4
  wire :ff_l2_state_quad3_si, width: 4
  wire :mux_pick_state_dout, width: 4
  wire :mux_pick_state_sel0
  wire :mux_pick_state_quad0_dout, width: 4
  wire :mux_pick_state_quad0_sel0
  wire :mux_pick_state_quad1_dout, width: 4
  wire :mux_pick_state_quad1_sel0
  wire :mux_pick_state_quad2_dout, width: 4
  wire :mux_pick_state_quad2_sel0
  wire :mux_pick_state_quad3_dout, width: 4
  wire :mux_pick_state_quad3_sel0
  wire :ff_picker_out_d1_q, width: 16
  wire :ff_picker_out_d1_si, width: 16
  wire :ff_picker_out_d2_q, width: 16
  wire :ff_picker_out_d2_si, width: 16
  wire :mb_write_ptr_c2_0_0
  wire :mb_write_ptr_c2_1_1
  wire :mb_write_ptr_c2_2_2
  wire :mb_write_ptr_c2_3_3
  wire :mb_write_ptr_c2_4_4
  wire :mb_write_ptr_c2_5_5
  wire :mb_write_ptr_c2_6_6
  wire :mb_write_ptr_c2_7_7
  wire :mb_write_ptr_c2_8_8
  wire :mb_write_ptr_c2_9_9
  wire :mb_write_ptr_c2_10_10
  wire :mb_write_ptr_c2_11_11
  wire :mb_write_ptr_c2_12_12
  wire :mb_write_ptr_c2_13_13
  wire :mb_write_ptr_c2_14_14
  wire :mb_write_ptr_c2_15_15
  wire :dec_mb_entry_c2_0_0
  wire :dec_mb_entry_c2_1_1
  wire :dec_mb_entry_c2_2_2
  wire :dec_mb_entry_c2_3_3
  wire :dec_mb_entry_c2_4_4
  wire :dec_mb_entry_c2_5_5
  wire :dec_mb_entry_c2_6_6
  wire :dec_mb_entry_c2_7_7
  wire :dec_mb_entry_c2_8_8
  wire :dec_mb_entry_c2_9_9
  wire :dec_mb_entry_c2_10_10
  wire :dec_mb_entry_c2_11_11
  wire :dec_mb_entry_c2_12_12
  wire :dec_mb_entry_c2_13_13
  wire :dec_mb_entry_c2_14_14
  wire :dec_mb_entry_c2_15_15
  wire :enc_tag_wr_wl_c2_0_0
  wire :enc_tag_wr_wl_c2_1_1
  wire :enc_tag_wr_wl_c2_2_2
  wire :enc_tag_wr_wl_c2_3_3
  wire :dec_low_insert_ptr_0_0
  wire :dec_low_insert_ptr_1_1
  wire :dec_low_insert_ptr_2_2
  wire :dec_low_insert_ptr_3_3
  wire :dec_hi_insert_ptr_0_0
  wire :dec_hi_insert_ptr_1_1
  wire :dec_hi_insert_ptr_2_2
  wire :dec_hi_insert_ptr_3_3
  wire :insert_ptr_c8_0_0
  wire :insert_ptr_c8_1_1
  wire :insert_ptr_c8_2_2
  wire :insert_ptr_c8_3_3
  wire :insert_ptr_c8_4_4
  wire :insert_ptr_c8_5_5
  wire :insert_ptr_c8_6_6
  wire :insert_ptr_c8_7_7
  wire :insert_ptr_c8_8_8
  wire :insert_ptr_c8_9_9
  wire :insert_ptr_c8_10_10
  wire :insert_ptr_c8_11_11
  wire :insert_ptr_c8_12_12
  wire :insert_ptr_c8_13_13
  wire :insert_ptr_c8_14_14
  wire :insert_ptr_c8_15_15
  wire :dec_mb_entry_c3_0_0
  wire :dec_mb_entry_c3_1_1
  wire :dec_mb_entry_c3_2_2
  wire :dec_mb_entry_c3_3_3
  wire :dec_mb_entry_c3_4_4
  wire :dec_mb_entry_c3_5_5
  wire :dec_mb_entry_c3_6_6
  wire :dec_mb_entry_c3_7_7
  wire :dec_mb_entry_c3_8_8
  wire :dec_mb_entry_c3_9_9
  wire :dec_mb_entry_c3_10_10
  wire :dec_mb_entry_c3_11_11
  wire :dec_mb_entry_c3_12_12
  wire :dec_mb_entry_c3_13_13
  wire :dec_mb_entry_c3_14_14
  wire :dec_mb_entry_c3_15_15
  wire :cas_rdy_set_c9_0_0
  wire :cas_rdy_set_c9_1_1
  wire :cas_rdy_set_c9_2_2
  wire :cas_rdy_set_c9_3_3
  wire :cas_rdy_set_c9_4_4
  wire :cas_rdy_set_c9_5_5
  wire :cas_rdy_set_c9_6_6
  wire :cas_rdy_set_c9_7_7
  wire :cas_rdy_set_c9_8_8
  wire :cas_rdy_set_c9_9_9
  wire :cas_rdy_set_c9_10_10
  wire :cas_rdy_set_c9_11_11
  wire :cas_rdy_set_c9_12_12
  wire :cas_rdy_set_c9_13_13
  wire :cas_rdy_set_c9_14_14
  wire :cas_rdy_set_c9_15_15
  wire :mb_miss_rdy_r2_0_0
  wire :mb_miss_rdy_r2_1_1
  wire :mb_miss_rdy_r2_2_2
  wire :mb_miss_rdy_r2_3_3
  wire :mb_miss_rdy_r2_4_4
  wire :mb_miss_rdy_r2_5_5
  wire :mb_miss_rdy_r2_6_6
  wire :mb_miss_rdy_r2_7_7
  wire :mb_miss_rdy_r2_8_8
  wire :mb_miss_rdy_r2_9_9
  wire :mb_miss_rdy_r2_10_10
  wire :mb_miss_rdy_r2_11_11
  wire :mb_miss_rdy_r2_12_12
  wire :mb_miss_rdy_r2_13_13
  wire :mb_miss_rdy_r2_14_14
  wire :mb_miss_rdy_r2_15_15
  wire :fb_dep_rdy_c5_0_0
  wire :fb_dep_rdy_c5_1_1
  wire :fb_dep_rdy_c5_2_2
  wire :fb_dep_rdy_c5_3_3
  wire :fb_dep_rdy_c5_4_4
  wire :fb_dep_rdy_c5_5_5
  wire :fb_dep_rdy_c5_6_6
  wire :fb_dep_rdy_c5_7_7
  wire :fb_dep_rdy_c5_8_8
  wire :fb_dep_rdy_c5_9_9
  wire :fb_dep_rdy_c5_10_10
  wire :fb_dep_rdy_c5_11_11
  wire :fb_dep_rdy_c5_12_12
  wire :fb_dep_rdy_c5_13_13
  wire :fb_dep_rdy_c5_14_14
  wire :fb_dep_rdy_c5_15_15
  wire :mb_dep_rdy_c4_0_0
  wire :mb_dep_rdy_c4_1_1
  wire :mb_dep_rdy_c4_2_2
  wire :mb_dep_rdy_c4_3_3
  wire :mb_dep_rdy_c4_4_4
  wire :mb_dep_rdy_c4_5_5
  wire :mb_dep_rdy_c4_6_6
  wire :mb_dep_rdy_c4_7_7
  wire :mb_dep_rdy_c4_8_8
  wire :mb_dep_rdy_c4_9_9
  wire :mb_dep_rdy_c4_10_10
  wire :mb_dep_rdy_c4_11_11
  wire :mb_dep_rdy_c4_12_12
  wire :mb_dep_rdy_c4_13_13
  wire :mb_dep_rdy_c4_14_14
  wire :mb_dep_rdy_c4_15_15
  wire :wbb_dep_rdy_d1_0_0
  wire :wbb_dep_rdy_d1_1_1
  wire :wbb_dep_rdy_d1_2_2
  wire :wbb_dep_rdy_d1_3_3
  wire :wbb_dep_rdy_d1_4_4
  wire :wbb_dep_rdy_d1_5_5
  wire :wbb_dep_rdy_d1_6_6
  wire :wbb_dep_rdy_d1_7_7
  wire :wbb_dep_rdy_d1_8_8
  wire :wbb_dep_rdy_d1_9_9
  wire :wbb_dep_rdy_d1_10_10
  wire :wbb_dep_rdy_d1_11_11
  wire :wbb_dep_rdy_d1_12_12
  wire :wbb_dep_rdy_d1_13_13
  wire :wbb_dep_rdy_d1_14_14
  wire :wbb_dep_rdy_d1_15_15
  wire :rdmat_dep_rdy_d1_0_0
  wire :rdmat_dep_rdy_d1_1_1
  wire :rdmat_dep_rdy_d1_2_2
  wire :rdmat_dep_rdy_d1_3_3
  wire :rdmat_dep_rdy_d1_4_4
  wire :rdmat_dep_rdy_d1_5_5
  wire :rdmat_dep_rdy_d1_6_6
  wire :rdmat_dep_rdy_d1_7_7
  wire :rdmat_dep_rdy_d1_8_8
  wire :rdmat_dep_rdy_d1_9_9
  wire :rdmat_dep_rdy_d1_10_10
  wire :rdmat_dep_rdy_d1_11_11
  wire :rdmat_dep_rdy_d1_12_12
  wire :rdmat_dep_rdy_d1_13_13
  wire :rdmat_dep_rdy_d1_14_14
  wire :rdmat_dep_rdy_d1_15_15
  wire :csr_inst_rdy_0_0
  wire :csr_inst_rdy_1_1
  wire :csr_inst_rdy_2_2
  wire :csr_inst_rdy_3_3
  wire :csr_inst_rdy_4_4
  wire :csr_inst_rdy_5_5
  wire :csr_inst_rdy_6_6
  wire :csr_inst_rdy_7_7
  wire :csr_inst_rdy_8_8
  wire :csr_inst_rdy_9_9
  wire :csr_inst_rdy_10_10
  wire :csr_inst_rdy_11_11
  wire :csr_inst_rdy_12_12
  wire :csr_inst_rdy_13_13
  wire :csr_inst_rdy_14_14
  wire :csr_inst_rdy_15_15
  wire :dec_wr_wl_c4_0_0
  wire :dec_wr_wl_c4_1_1
  wire :dec_wr_wl_c4_2_2
  wire :dec_wr_wl_c4_3_3
  wire :dec_wr_wl_c4_4_4
  wire :dec_wr_wl_c4_5_5
  wire :dec_wr_wl_c4_6_6
  wire :dec_wr_wl_c4_7_7
  wire :dec_wr_wl_c4_8_8
  wire :dec_wr_wl_c4_9_9
  wire :dec_wr_wl_c4_10_10
  wire :dec_wr_wl_c4_11_11
  wire :dec_wr_wl_c4_12_12
  wire :dec_wr_wl_c4_13_13
  wire :dec_wr_wl_c4_14_14
  wire :dec_wr_wl_c4_15_15
  wire :mb_way_fb_vld_tmp_0_0
  wire :mb_way_fb_vld_tmp_1_1
  wire :mb_way_fb_vld_tmp_2_2
  wire :mb_way_fb_vld_tmp_3_3
  wire :mb_way_fb_vld_tmp_4_4
  wire :mb_way_fb_vld_tmp_5_5
  wire :mb_way_fb_vld_tmp_6_6
  wire :mb_way_fb_vld_tmp_7_7
  wire :mb_way_fb_vld_tmp_8_8
  wire :mb_way_fb_vld_tmp_9_9
  wire :mb_way_fb_vld_tmp_10_10
  wire :mb_way_fb_vld_tmp_11_11
  wire :mb_way_fb_vld_tmp_12_12
  wire :mb_way_fb_vld_tmp_13_13
  wire :mb_way_fb_vld_tmp_14_14
  wire :mb_way_fb_vld_tmp_15_15
  wire :mb_way_fb_vld_reset_3_0, width: 4
  wire :mb_way_fb_vld_reset_7_4, width: 4
  wire :mb_way_fb_vld_reset_11_8, width: 4
  wire :mb_way_fb_vld_reset_15_12, width: 4
  wire :mb_entry_dec_c1_0_0
  wire :mb_entry_dec_c1_1_1
  wire :mb_entry_dec_c1_2_2
  wire :mb_entry_dec_c1_3_3
  wire :mb_entry_dec_c1_4_4
  wire :mb_entry_dec_c1_5_5
  wire :mb_entry_dec_c1_6_6
  wire :mb_entry_dec_c1_7_7
  wire :mb_entry_dec_c1_8_8
  wire :mb_entry_dec_c1_9_9
  wire :mb_entry_dec_c1_10_10
  wire :mb_entry_dec_c1_11_11
  wire :mb_entry_dec_c1_12_12
  wire :mb_entry_dec_c1_13_13
  wire :mb_entry_dec_c1_14_14
  wire :mb_entry_dec_c1_15_15
  wire :pick_quad_in_0_0
  wire :pick_quad_in_1_1
  wire :pick_quad_in_2_2
  wire :pick_quad_in_3_3
  wire :pick_quad0_sel_0_0
  wire :pick_quad0_sel_1_1
  wire :pick_quad0_sel_2_2
  wire :pick_quad0_sel_3_3
  wire :pick_quad1_sel_0_0
  wire :pick_quad1_sel_1_1
  wire :pick_quad1_sel_2_2
  wire :pick_quad1_sel_3_3
  wire :pick_quad2_sel_0_0
  wire :pick_quad2_sel_1_1
  wire :pick_quad2_sel_2_2
  wire :pick_quad2_sel_3_3
  wire :pick_quad3_sel_0_0
  wire :pick_quad3_sel_1_1
  wire :pick_quad3_sel_2_2
  wire :pick_quad3_sel_3_3
  wire :pick_quad_sel_0_0
  wire :pick_quad_sel_1_1
  wire :pick_quad_sel_2_2
  wire :pick_quad_sel_3_3
  wire :picker_out_3_0, width: 4
  wire :picker_out_7_4, width: 4
  wire :picker_out_11_8, width: 4
  wire :picker_out_15_12, width: 4

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_tagctl_hit_unqual_c3, DffS0, SIZE: 1
  port :tagctl_hit_unqual_c2 => [:ff_tagctl_hit_unqual_c3, :din]
  port :rclk => [:ff_tagctl_hit_unqual_c3, :clk]
  port [:ff_tagctl_hit_unqual_c3, :q] => :tagctl_hit_unqual_c3
  port :se => [:ff_tagctl_hit_unqual_c3, :se]
  port :ff_tagctl_hit_unqual_c3_si => [:ff_tagctl_hit_unqual_c3, :si]

  instance :ff_mbf_insert_c3, DffS0, SIZE: 1
  port :mbf_insert_c2 => [:ff_mbf_insert_c3, :din]
  port :rclk => [:ff_mbf_insert_c3, :clk]
  port [:ff_mbf_insert_c3, :q] => :mbf_insert_c3_tmp
  port :se => [:ff_mbf_insert_c3, :se]
  port :ff_mbf_insert_c3_si => [:ff_mbf_insert_c3, :si]

  instance :ff_mbf_insert_c3_1, DffS0, SIZE: 1
  port :mbf_insert_c2 => [:ff_mbf_insert_c3_1, :din]
  port :rclk => [:ff_mbf_insert_c3_1, :clk]
  port [:ff_mbf_insert_c3_1, :q] => :mbf_insert_c3_tmp_1
  port :se => [:ff_mbf_insert_c3_1, :se]
  port :ff_mbf_insert_c3_1_si => [:ff_mbf_insert_c3_1, :si]

  instance :ff_inst_mb_c3_1, DffS0, SIZE: 1
  port :arbdp_inst_mb_c2 => [:ff_inst_mb_c3_1, :din]
  port :rclk => [:ff_inst_mb_c3_1, :clk]
  port [:ff_inst_mb_c3_1, :q] => :inst_mb_c3_1
  port :se => [:ff_inst_mb_c3_1, :se]
  port :ff_inst_mb_c3_1_si => [:ff_inst_mb_c3_1, :si]

  instance :ff_mbf_delete_c3, DffS0, SIZE: 1
  port :mbf_delete_c2 => [:ff_mbf_delete_c3, :din]
  port :rclk => [:ff_mbf_delete_c3, :clk]
  port [:ff_mbf_delete_c3, :q] => :mbf_delete_c3_tmp
  port :se => [:ff_mbf_delete_c3, :se]
  port :ff_mbf_delete_c3_si => [:ff_mbf_delete_c3, :si]

  instance :ff_mbf_delete_c3_1, DffS0, SIZE: 1
  port :mbf_delete_c2 => [:ff_mbf_delete_c3_1, :din]
  port :rclk => [:ff_mbf_delete_c3_1, :clk]
  port [:ff_mbf_delete_c3_1, :q] => :mbf_delete_c3_tmp_1
  port :se => [:ff_mbf_delete_c3_1, :se]
  port :ff_mbf_delete_c3_1_si => [:ff_mbf_delete_c3_1, :si]

  instance :ff_mbctl_nondep_fbhit_c3, DffS0, SIZE: 1
  port :nondep_fbhit_c2_unqual => [:ff_mbctl_nondep_fbhit_c3, :din]
  port :rclk => [:ff_mbctl_nondep_fbhit_c3, :clk]
  port [:ff_mbctl_nondep_fbhit_c3, :q] => :mbctl_nondep_fbhit_c3
  port :se => [:ff_mbctl_nondep_fbhit_c3, :se]
  port :ff_mbctl_nondep_fbhit_c3_si => [:ff_mbctl_nondep_fbhit_c3, :si]

  instance :mux_mbf_count, Mux2ds109, SIZE: 5
  port [:mux_mbf_count, :dout] => :mux_mbf_count_dout
  port :mb_count_plus1 => [:mux_mbf_count, :in0]
  port :mb_count_minus1 => [:mux_mbf_count, :in1]
  port :mbf_insert_c3 => [:mux_mbf_count, :sel0]
  port :mux_mbf_count_sel1 => [:mux_mbf_count, :sel1]

  instance :ff_mb_count_c4, DffreS110, SIZE: 5
  port :mb_count_prev => [:ff_mb_count_c4, :din]
  port :cnt_reset => [:ff_mb_count_c4, :rst]
  port :mb_count_en => [:ff_mb_count_c4, :en]
  port :rclk => [:ff_mb_count_c4, :clk]
  port [:ff_mb_count_c4, :q] => :ff_mb_count_c4_q
  port :se => [:ff_mb_count_c4, :se]
  port :ff_mb_count_c4_si => [:ff_mb_count_c4, :si]

  instance :ff_rdma_inst_c2, DffS0, SIZE: 1
  port :arbdp_rdma_inst_c1 => [:ff_rdma_inst_c2, :din]
  port :rclk => [:ff_rdma_inst_c2, :clk]
  port [:ff_rdma_inst_c2, :q] => :rdma_inst_c2
  port :se => [:ff_rdma_inst_c2, :se]
  port :ff_rdma_inst_c2_si => [:ff_rdma_inst_c2, :si]

  instance :ff_rdma_inst_c3, DffS0, SIZE: 1
  port :rdma_inst_c2 => [:ff_rdma_inst_c3, :din]
  port :rclk => [:ff_rdma_inst_c3, :clk]
  port [:ff_rdma_inst_c3, :q] => :rdma_inst_c3
  port :se => [:ff_rdma_inst_c3, :se]
  port :ff_rdma_inst_c3_si => [:ff_rdma_inst_c3, :si]

  instance :mux_mbf_rdma_count, Mux2ds94, SIZE: 4
  port [:mux_mbf_rdma_count, :dout] => :mux_mbf_rdma_count_dout
  port :mb_rdma_count_plus1 => [:mux_mbf_rdma_count, :in0]
  port :mb_rdma_count_minus1 => [:mux_mbf_rdma_count, :in1]
  port :inc_rdma_cnt_c3 => [:mux_mbf_rdma_count, :sel0]
  port :mux_mbf_rdma_count_sel1 => [:mux_mbf_rdma_count, :sel1]

  instance :ff_mb_rdma_count_c4, DffreS, SIZE: 4
  port :mb_rdma_count_prev => [:ff_mb_rdma_count_c4, :din]
  port :cnt_reset => [:ff_mb_rdma_count_c4, :rst]
  port :mb_rdma_count_en => [:ff_mb_rdma_count_c4, :en]
  port :rclk => [:ff_mb_rdma_count_c4, :clk]
  port [:ff_mb_rdma_count_c4, :q] => :ff_mb_rdma_count_c4_q
  port :se => [:ff_mb_rdma_count_c4, :se]
  port :ff_mb_rdma_count_c4_si => [:ff_mb_rdma_count_c4, :si]

  instance :ff_inst_mb_entry_c2, DffS73, SIZE: 4
  port :arbdp_inst_mb_entry_c1 => [:ff_inst_mb_entry_c2, :din]
  port :rclk => [:ff_inst_mb_entry_c2, :clk]
  port [:ff_inst_mb_entry_c2, :q] => :ff_inst_mb_entry_c2_q
  port :se => [:ff_inst_mb_entry_c2, :se]
  port :ff_inst_mb_entry_c2_si => [:ff_inst_mb_entry_c2, :si]

  instance :ff_l2_dir_map_on_d1, DffS0, SIZE: 1
  port :l2_dir_map_on => [:ff_l2_dir_map_on_d1, :din]
  port :rclk => [:ff_l2_dir_map_on_d1, :clk]
  port [:ff_l2_dir_map_on_d1, :q] => :l2_dir_map_on_d1
  port :se => [:ff_l2_dir_map_on_d1, :se]
  port :ff_l2_dir_map_on_d1_si => [:ff_l2_dir_map_on_d1, :si]

  instance :ff_tmp_cam_hit_c2_3to0, DffS0, SIZE: 1
  port :tmp_cam_hit_c1_3to0 => [:ff_tmp_cam_hit_c2_3to0, :din]
  port :rclk => [:ff_tmp_cam_hit_c2_3to0, :clk]
  port [:ff_tmp_cam_hit_c2_3to0, :q] => :tmp_cam_hit_c2_3to0
  port :se => [:ff_tmp_cam_hit_c2_3to0, :se]
  port :ff_tmp_cam_hit_c2_3to0_si => [:ff_tmp_cam_hit_c2_3to0, :si]

  instance :ff_tmp_cam_hit_c1_7to4, DffS0, SIZE: 1
  port :tmp_cam_hit_c1_7to4 => [:ff_tmp_cam_hit_c1_7to4, :din]
  port :rclk => [:ff_tmp_cam_hit_c1_7to4, :clk]
  port [:ff_tmp_cam_hit_c1_7to4, :q] => :tmp_cam_hit_c2_7to4
  port :se => [:ff_tmp_cam_hit_c1_7to4, :se]
  port :ff_tmp_cam_hit_c1_7to4_si => [:ff_tmp_cam_hit_c1_7to4, :si]

  instance :ff_tmp_cam_hit_c2_11to8, DffS0, SIZE: 1
  port :tmp_cam_hit_c1_11to8 => [:ff_tmp_cam_hit_c2_11to8, :din]
  port :rclk => [:ff_tmp_cam_hit_c2_11to8, :clk]
  port [:ff_tmp_cam_hit_c2_11to8, :q] => :tmp_cam_hit_c2_11to8
  port :se => [:ff_tmp_cam_hit_c2_11to8, :se]
  port :ff_tmp_cam_hit_c2_11to8_si => [:ff_tmp_cam_hit_c2_11to8, :si]

  instance :ff_tmp_cam_hit_c2_15to12, DffS0, SIZE: 1
  port :tmp_cam_hit_c1_15to12 => [:ff_tmp_cam_hit_c2_15to12, :din]
  port :rclk => [:ff_tmp_cam_hit_c2_15to12, :clk]
  port [:ff_tmp_cam_hit_c2_15to12, :q] => :tmp_cam_hit_c2_15to12
  port :se => [:ff_tmp_cam_hit_c2_15to12, :se]
  port :ff_tmp_cam_hit_c2_15to12_si => [:ff_tmp_cam_hit_c2_15to12, :si]

  instance :ff_tmp_cam_hit_vec_c2, DffS66, SIZE: 16
  port :tmp_cam_hit_vec_c1 => [:ff_tmp_cam_hit_vec_c2, :din]
  port :rclk => [:ff_tmp_cam_hit_vec_c2, :clk]
  port [:ff_tmp_cam_hit_vec_c2, :q] => :ff_tmp_cam_hit_vec_c2_q
  port :se => [:ff_tmp_cam_hit_vec_c2, :se]
  port :ff_tmp_cam_hit_vec_c2_si => [:ff_tmp_cam_hit_vec_c2, :si]

  instance :ff_tmp_idx_hit_vec_c2, DffS66, SIZE: 16
  port :tmp_idx_hit_vec_c1 => [:ff_tmp_idx_hit_vec_c2, :din]
  port :rclk => [:ff_tmp_idx_hit_vec_c2, :clk]
  port [:ff_tmp_idx_hit_vec_c2, :q] => :ff_tmp_idx_hit_vec_c2_q
  port :se => [:ff_tmp_idx_hit_vec_c2, :se]
  port :ff_tmp_idx_hit_vec_c2_si => [:ff_tmp_idx_hit_vec_c2, :si]

  instance :ff_mbctl_c1c2_match_c1_d1, DffS0, SIZE: 1
  port :mbctl_c1c2_match_c1 => [:ff_mbctl_c1c2_match_c1_d1, :din]
  port :rclk => [:ff_mbctl_c1c2_match_c1_d1, :clk]
  port [:ff_mbctl_c1c2_match_c1_d1, :q] => :mbctl_c1c2_match_c1_d1
  port :se => [:ff_mbctl_c1c2_match_c1_d1, :se]
  port :ff_mbctl_c1c2_match_c1_d1_si => [:ff_mbctl_c1c2_match_c1_d1, :si]

  instance :ff_mbctl_c1c2_match_c1_d1_1, DffS0, SIZE: 1
  port :mbctl_c1c2_match_c1 => [:ff_mbctl_c1c2_match_c1_d1_1, :din]
  port :rclk => [:ff_mbctl_c1c2_match_c1_d1_1, :clk]
  port [:ff_mbctl_c1c2_match_c1_d1_1, :q] => :mbctl_c1c2_match_c1_d1_1
  port :se => [:ff_mbctl_c1c2_match_c1_d1_1, :se]
  port :ff_mbctl_c1c2_match_c1_d1_1_si => [:ff_mbctl_c1c2_match_c1_d1_1, :si]

  instance :ff_mb_hit_off_c1_d1, DffS0, SIZE: 1
  port :arbctl_mbctl_hit_off_c1 => [:ff_mb_hit_off_c1_d1, :din]
  port :rclk => [:ff_mb_hit_off_c1_d1, :clk]
  port [:ff_mb_hit_off_c1_d1, :q] => :mb_hit_off_c1_d1
  port :se => [:ff_mb_hit_off_c1_d1, :se]
  port :ff_mb_hit_off_c1_d1_si => [:ff_mb_hit_off_c1_d1, :si]

  instance :ff_mbctl_hit_vec_c3, DffS66, SIZE: 16
  port :mbctl_hit_vec_c2 => [:ff_mbctl_hit_vec_c3, :din]
  port :rclk => [:ff_mbctl_hit_vec_c3, :clk]
  port [:ff_mbctl_hit_vec_c3, :q] => :ff_mbctl_hit_vec_c3_q
  port :se => [:ff_mbctl_hit_vec_c3, :se]
  port :ff_mbctl_hit_vec_c3_si => [:ff_mbctl_hit_vec_c3, :si]

  instance :ff_idx_c1c2comp_c1_d1, DffS0, SIZE: 1
  port :idx_c1c2comp_c1 => [:ff_idx_c1c2comp_c1_d1, :din]
  port :rclk => [:ff_idx_c1c2comp_c1_d1, :clk]
  port [:ff_idx_c1c2comp_c1_d1, :q] => :idx_c1c2comp_c1_d1
  port :se => [:ff_idx_c1c2comp_c1_d1, :se]
  port :ff_idx_c1c2comp_c1_d1_si => [:ff_idx_c1c2comp_c1_d1, :si]

  instance :ff_mbctl_idx_hit_vec_c3, DffS66, SIZE: 16
  port :mbctl_idx_hit_vec_c2 => [:ff_mbctl_idx_hit_vec_c3, :din]
  port :rclk => [:ff_mbctl_idx_hit_vec_c3, :clk]
  port [:ff_mbctl_idx_hit_vec_c3, :q] => :ff_mbctl_idx_hit_vec_c3_q
  port :se => [:ff_mbctl_idx_hit_vec_c3, :se]
  port :ff_mbctl_idx_hit_vec_c3_si => [:ff_mbctl_idx_hit_vec_c3, :si]

  instance :bit0_2, Adder1b
  port [:bit0_2, :cout] => :bit0_2_cout
  port [:bit0_2, :sum] => :bit0_2_sum
  port :bit0_2_oper1 => [:bit0_2, :oper1]
  port :bit0_2_oper2 => [:bit0_2, :oper2]
  port :bit0_2_cin => [:bit0_2, :cin]

  instance :bit3_5, Adder1b
  port [:bit3_5, :cout] => :bit3_5_cout
  port [:bit3_5, :sum] => :bit3_5_sum
  port :bit3_5_oper1 => [:bit3_5, :oper1]
  port :bit3_5_oper2 => [:bit3_5, :oper2]
  port :bit3_5_cin => [:bit3_5, :cin]

  instance :bit6_8, Adder1b
  port [:bit6_8, :cout] => :bit6_8_cout
  port [:bit6_8, :sum] => :bit6_8_sum
  port :bit6_8_oper1 => [:bit6_8, :oper1]
  port :bit6_8_oper2 => [:bit6_8, :oper2]
  port :bit6_8_cin => [:bit6_8, :cin]

  instance :bit9_11, Adder1b
  port [:bit9_11, :cout] => :bit9_11_cout
  port [:bit9_11, :sum] => :bit9_11_sum
  port :bit9_11_oper1 => [:bit9_11, :oper1]
  port :bit9_11_oper2 => [:bit9_11, :oper2]
  port :bit9_11_cin => [:bit9_11, :cin]

  instance :bit12_14, Adder1b
  port [:bit12_14, :cout] => :bit12_14_cout
  port [:bit12_14, :sum] => :bit12_14_sum
  port :bit12_14_oper1 => [:bit12_14, :oper1]
  port :bit12_14_oper2 => [:bit12_14, :oper2]
  port :bit12_14_cin => [:bit12_14, :cin]

  instance :bits0_5, Adder2b
  port [:bits0_5, :sum] => :bits0_5_sum
  port [:bits0_5, :cout] => :bits0_5_cout
  port :cout1 => [:bits0_5, :oper1]
  port :cout2 => [:bits0_5, :oper2]
  port :bits0_5_cin => [:bits0_5, :cin]

  instance :bits6_11, Adder2b
  port [:bits6_11, :sum] => :bits6_11_sum
  port [:bits6_11, :cout] => :bits6_11_cout
  port :cout3 => [:bits6_11, :oper1]
  port :cout4 => [:bits6_11, :oper2]
  port :bits6_11_cin => [:bits6_11, :cin]

  instance :bits12_16, Adder2b
  port [:bits12_16, :sum] => :bits12_16_sum
  port [:bits12_16, :cout] => :bits12_16_cout
  port :cout5 => [:bits12_16, :oper1]
  port :bits12_16_oper2 => [:bits12_16, :oper2]
  port :bits12_16_cin => [:bits12_16, :cin]

  instance :bits0_10, Adder3b
  port [:bits0_10, :sum] => :bits0_10_sum
  port [:bits0_10, :cout] => :bits0_10_cout
  port :cout2_1 => [:bits0_10, :oper1]
  port :cout2_2 => [:bits0_10, :oper2]
  port :bits0_10_cin => [:bits0_10, :cin]

  instance :bits0_15, Adder4b
  port [:bits0_15, :sum] => :bits0_15_sum
  port [:bits0_15, :cout] => :bits0_15_cout
  port :cout3_tmp => [:bits0_15, :oper1]
  port :bits0_15_oper2 => [:bits0_15, :oper2]
  port :bits0_15_cin => [:bits0_15, :cin]

  instance :ff_hit_count_c4, DffS101, SIZE: 5
  port :cout3_final => [:ff_hit_count_c4, :din]
  port :rclk => [:ff_hit_count_c4, :clk]
  port [:ff_hit_count_c4, :q] => :ff_hit_count_c4_q
  port :se => [:ff_hit_count_c4, :se]
  port :ff_hit_count_c4_si => [:ff_hit_count_c4, :si]

  instance :ff_mb_idx_count_full_c5, DffrlS, SIZE: 1
  port :mb_idx_count_full_c4 => [:ff_mb_idx_count_full_c5, :din]
  port :rclk => [:ff_mb_idx_count_full_c5, :clk]
  port :dbb_rst_l => [:ff_mb_idx_count_full_c5, :rst_l]
  port [:ff_mb_idx_count_full_c5, :q] => :mb_idx_count_full_c5
  port :se => [:ff_mb_idx_count_full_c5, :se]
  port :ff_mb_idx_count_full_c5_si => [:ff_mb_idx_count_full_c5, :si]

  instance :ff_inst_mb_c3, DffS0, SIZE: 1
  port :arbdp_inst_mb_c2 => [:ff_inst_mb_c3, :din]
  port :rclk => [:ff_inst_mb_c3, :clk]
  port [:ff_inst_mb_c3, :q] => :inst_mb_c3
  port :se => [:ff_inst_mb_c3, :se]
  port :ff_inst_mb_c3_si => [:ff_inst_mb_c3, :si]

  instance :ff_inst_mb_c3_2, DffS0, SIZE: 1
  port :arbdp_inst_mb_c2 => [:ff_inst_mb_c3_2, :din]
  port :rclk => [:ff_inst_mb_c3_2, :clk]
  port [:ff_inst_mb_c3_2, :q] => :inst_mb_c3_2
  port :se => [:ff_inst_mb_c3_2, :se]
  port :ff_inst_mb_c3_2_si => [:ff_inst_mb_c3_2, :si]

  instance :ff_mb_inst_vld_c3, DffS0, SIZE: 1
  port :arbctl_mbctl_inst_vld_c2 => [:ff_mb_inst_vld_c3, :din]
  port :rclk => [:ff_mb_inst_vld_c3, :clk]
  port [:ff_mb_inst_vld_c3, :q] => :mb_inst_vld_c3
  port :se => [:ff_mb_inst_vld_c3, :se]
  port :ff_mb_inst_vld_c3_si => [:ff_mb_inst_vld_c3, :si]

  instance :ff_mb_inst_vld_c3_1, DffS0, SIZE: 1
  port :arbctl_mbctl_inst_vld_c2 => [:ff_mb_inst_vld_c3_1, :din]
  port :rclk => [:ff_mb_inst_vld_c3_1, :clk]
  port [:ff_mb_inst_vld_c3_1, :q] => :mb_inst_vld_c3_1
  port :se => [:ff_mb_inst_vld_c3_1, :se]
  port :ff_mb_inst_vld_c3_1_si => [:ff_mb_inst_vld_c3_1, :si]

  instance :ff_mb_inst_vld_c3_2, DffS0, SIZE: 1
  port :arbctl_mbctl_inst_vld_c2 => [:ff_mb_inst_vld_c3_2, :din]
  port :rclk => [:ff_mb_inst_vld_c3_2, :clk]
  port [:ff_mb_inst_vld_c3_2, :q] => :mb_inst_vld_c3_2
  port :se => [:ff_mb_inst_vld_c3_2, :se]
  port :ff_mb_inst_vld_c3_2_si => [:ff_mb_inst_vld_c3_2, :si]

  instance :ff_mb_rewrite_en_c4, DffS0, SIZE: 1
  port :mb_rewrite_en_c3 => [:ff_mb_rewrite_en_c4, :din]
  port :rclk => [:ff_mb_rewrite_en_c4, :clk]
  port [:ff_mb_rewrite_en_c4, :q] => :mb_rewrite_en_c4
  port :se => [:ff_mb_rewrite_en_c4, :se]
  port :ff_mb_rewrite_en_c4_si => [:ff_mb_rewrite_en_c4, :si]

  instance :ff_mb_rewrite_en_c5, DffS0, SIZE: 1
  port :mb_rewrite_en_c4 => [:ff_mb_rewrite_en_c5, :din]
  port :rclk => [:ff_mb_rewrite_en_c5, :clk]
  port [:ff_mb_rewrite_en_c5, :q] => :mb_rewrite_en_c5
  port :se => [:ff_mb_rewrite_en_c5, :se]
  port :ff_mb_rewrite_en_c5_si => [:ff_mb_rewrite_en_c5, :si]

  instance :ff_mb_rewrite_en_c6, DffS0, SIZE: 1
  port :mb_rewrite_en_c5 => [:ff_mb_rewrite_en_c6, :din]
  port :rclk => [:ff_mb_rewrite_en_c6, :clk]
  port [:ff_mb_rewrite_en_c6, :q] => :mb_rewrite_en_c6
  port :se => [:ff_mb_rewrite_en_c6, :se]
  port :ff_mb_rewrite_en_c6_si => [:ff_mb_rewrite_en_c6, :si]

  instance :ff_mb_rewrite_en_c7, DffS0, SIZE: 1
  port :mb_rewrite_en_c6 => [:ff_mb_rewrite_en_c7, :din]
  port :rclk => [:ff_mb_rewrite_en_c7, :clk]
  port [:ff_mb_rewrite_en_c7, :q] => :mb_rewrite_en_c7
  port :se => [:ff_mb_rewrite_en_c7, :se]
  port :ff_mb_rewrite_en_c7_si => [:ff_mb_rewrite_en_c7, :si]

  instance :ff_mb_rewrite_en_c8, DffS0, SIZE: 1
  port :mb_rewrite_en_c7 => [:ff_mb_rewrite_en_c8, :din]
  port :rclk => [:ff_mb_rewrite_en_c8, :clk]
  port [:ff_mb_rewrite_en_c8, :q] => :mb_rewrite_en_c8
  port :se => [:ff_mb_rewrite_en_c8, :se]
  port :ff_mb_rewrite_en_c8_si => [:ff_mb_rewrite_en_c8, :si]

  instance :ff_mbdata_wr_en_c4, DffS0, SIZE: 1
  port :mbdata_wr_en_c3 => [:ff_mbdata_wr_en_c4, :din]
  port :rclk => [:ff_mbdata_wr_en_c4, :clk]
  port [:ff_mbdata_wr_en_c4, :q] => :mbdata_wr_en_c4
  port :se => [:ff_mbdata_wr_en_c4, :se]
  port :ff_mbdata_wr_en_c4_si => [:ff_mbdata_wr_en_c4, :si]

  instance :ff_mbdata_wr_en_c5, DffS0, SIZE: 1
  port :mbdata_wr_en_c4 => [:ff_mbdata_wr_en_c5, :din]
  port :rclk => [:ff_mbdata_wr_en_c5, :clk]
  port [:ff_mbdata_wr_en_c5, :q] => :mbdata_wr_en_c5
  port :se => [:ff_mbdata_wr_en_c5, :se]
  port :ff_mbdata_wr_en_c5_si => [:ff_mbdata_wr_en_c5, :si]

  instance :ff_mbdata_wr_en_c6, DffS0, SIZE: 1
  port :mbdata_wr_en_c5 => [:ff_mbdata_wr_en_c6, :din]
  port :rclk => [:ff_mbdata_wr_en_c6, :clk]
  port [:ff_mbdata_wr_en_c6, :q] => :mbdata_wr_en_c6
  port :se => [:ff_mbdata_wr_en_c6, :se]
  port :ff_mbdata_wr_en_c6_si => [:ff_mbdata_wr_en_c6, :si]

  instance :ff_mbdata_wr_en_c7, DffS0, SIZE: 1
  port :mbdata_wr_en_c6 => [:ff_mbdata_wr_en_c7, :din]
  port :rclk => [:ff_mbdata_wr_en_c7, :clk]
  port [:ff_mbdata_wr_en_c7, :q] => :mbdata_wr_en_c7
  port :se => [:ff_mbdata_wr_en_c7, :se]
  port :ff_mbdata_wr_en_c7_si => [:ff_mbdata_wr_en_c7, :si]

  instance :ff_mbdata_wr_en_c8, DffS0, SIZE: 1
  port :mbdata_wr_en_c7 => [:ff_mbdata_wr_en_c8, :din]
  port :rclk => [:ff_mbdata_wr_en_c8, :clk]
  port [:ff_mbdata_wr_en_c8, :q] => :mbdata_wr_en_c8
  port :se => [:ff_mbdata_wr_en_c8, :se]
  port :ff_mbdata_wr_en_c8_si => [:ff_mbdata_wr_en_c8, :si]

  instance :ff_enc_tag_wr_wl_c3, DffS73, SIZE: 4
  port :enc_tag_wr_wl_c2 => [:ff_enc_tag_wr_wl_c3, :din]
  port :rclk => [:ff_enc_tag_wr_wl_c3, :clk]
  port [:ff_enc_tag_wr_wl_c3, :q] => :ff_enc_tag_wr_wl_c3_q
  port :se => [:ff_enc_tag_wr_wl_c3, :se]
  port :ff_enc_tag_wr_wl_c3_si => [:ff_enc_tag_wr_wl_c3, :si]

  instance :mux_enc_data_wr_wl_c3, Mux3ds92, SIZE: 4
  port [:mux_enc_data_wr_wl_c3, :dout] => :mux_enc_data_wr_wl_c3_dout
  port :enc_tag_wr_wl_c3 => [:mux_enc_data_wr_wl_c3, :in0]
  port :mb_entry_c3 => [:mux_enc_data_wr_wl_c3, :in1]
  port :mbctl_next_link_c3 => [:mux_enc_data_wr_wl_c3, :in2]
  port :mbf_insert_c3 => [:mux_enc_data_wr_wl_c3, :sel0]
  port :mb_rewrite_en_c3 => [:mux_enc_data_wr_wl_c3, :sel1]
  port :mux_enc_data_wr_wl_c3_sel2 => [:mux_enc_data_wr_wl_c3, :sel2]

  instance :ff_enc_data_wr_wl_c4, DffS73, SIZE: 4
  port :enc_data_wr_wl_c3 => [:ff_enc_data_wr_wl_c4, :din]
  port :rclk => [:ff_enc_data_wr_wl_c4, :clk]
  port [:ff_enc_data_wr_wl_c4, :q] => :ff_enc_data_wr_wl_c4_q
  port :se => [:ff_enc_data_wr_wl_c4, :se]
  port :ff_enc_data_wr_wl_c4_si => [:ff_enc_data_wr_wl_c4, :si]

  instance :ff_enc_data_wr_wl_c5, DffS73, SIZE: 4
  port :enc_data_wr_wl_c4 => [:ff_enc_data_wr_wl_c5, :din]
  port :rclk => [:ff_enc_data_wr_wl_c5, :clk]
  port [:ff_enc_data_wr_wl_c5, :q] => :ff_enc_data_wr_wl_c5_q
  port :se => [:ff_enc_data_wr_wl_c5, :se]
  port :ff_enc_data_wr_wl_c5_si => [:ff_enc_data_wr_wl_c5, :si]

  instance :ff_enc_data_wr_wl_c6, DffS73, SIZE: 4
  port :enc_data_wr_wl_c5 => [:ff_enc_data_wr_wl_c6, :din]
  port :rclk => [:ff_enc_data_wr_wl_c6, :clk]
  port [:ff_enc_data_wr_wl_c6, :q] => :ff_enc_data_wr_wl_c6_q
  port :se => [:ff_enc_data_wr_wl_c6, :se]
  port :ff_enc_data_wr_wl_c6_si => [:ff_enc_data_wr_wl_c6, :si]

  instance :ff_enc_data_wr_wl_c7, DffS73, SIZE: 4
  port :enc_data_wr_wl_c6 => [:ff_enc_data_wr_wl_c7, :din]
  port :rclk => [:ff_enc_data_wr_wl_c7, :clk]
  port [:ff_enc_data_wr_wl_c7, :q] => :ff_enc_data_wr_wl_c7_q
  port :se => [:ff_enc_data_wr_wl_c7, :se]
  port :ff_enc_data_wr_wl_c7_si => [:ff_enc_data_wr_wl_c7, :si]

  instance :ff_enc_data_wr_wl_c8, DffS73, SIZE: 4
  port :enc_data_wr_wl_c7 => [:ff_enc_data_wr_wl_c8, :din]
  port :rclk => [:ff_enc_data_wr_wl_c8, :clk]
  port [:ff_enc_data_wr_wl_c8, :q] => :ff_enc_data_wr_wl_c8_q
  port :se => [:ff_enc_data_wr_wl_c8, :se]
  port :ff_enc_data_wr_wl_c8_si => [:ff_enc_data_wr_wl_c8, :si]

  instance :ff_enc_data_wr_wl_c9, DffS73, SIZE: 4
  port :enc_data_wr_wl_c8 => [:ff_enc_data_wr_wl_c9, :din]
  port :rclk => [:ff_enc_data_wr_wl_c9, :clk]
  port [:ff_enc_data_wr_wl_c9, :q] => :ff_enc_data_wr_wl_c9_q
  port :se => [:ff_enc_data_wr_wl_c9, :se]
  port :ff_enc_data_wr_wl_c9_si => [:ff_enc_data_wr_wl_c9, :si]

  instance :ff_mbf_dep_c3, DffS0, SIZE: 1
  port :mbctl_dep_inst_c2 => [:ff_mbf_dep_c3, :din]
  port :rclk => [:ff_mbf_dep_c3, :clk]
  port [:ff_mbf_dep_c3, :q] => :mbctl_dep_inst_c3_tmp
  port :se => [:ff_mbf_dep_c3, :se]
  port :ff_mbf_dep_c3_si => [:ff_mbf_dep_c3, :si]

  instance :ff_dep_inst_c3, DffS0, SIZE: 1
  port :arbdp_inst_dep_c2 => [:ff_dep_inst_c3, :din]
  port :rclk => [:ff_dep_inst_c3, :clk]
  port [:ff_dep_inst_c3, :q] => :dep_inst_c3
  port :se => [:ff_dep_inst_c3, :se]
  port :ff_dep_inst_c3_si => [:ff_dep_inst_c3, :si]

  instance :ff_tecc_c3, DffS0, SIZE: 1
  port :arbctl_tecc_c2 => [:ff_tecc_c3, :din]
  port :rclk => [:ff_tecc_c3, :clk]
  port [:ff_tecc_c3, :q] => :tecc_c3
  port :se => [:ff_tecc_c3, :se]
  port :ff_tecc_c3_si => [:ff_tecc_c3, :si]

  instance :ff_mbf_dep_c4, DffS0, SIZE: 1
  port :mbctl_dep_inst_c3 => [:ff_mbf_dep_c4, :din]
  port :rclk => [:ff_mbf_dep_c4, :clk]
  port [:ff_mbf_dep_c4, :q] => :mbctl_dep_inst_c4
  port :se => [:ff_mbf_dep_c4, :se]
  port :ff_mbf_dep_c4_si => [:ff_mbf_dep_c4, :si]

  instance :ff_mbf_dep_c5, DffS0, SIZE: 1
  port :mbctl_dep_inst_c4 => [:ff_mbf_dep_c5, :din]
  port :rclk => [:ff_mbf_dep_c5, :clk]
  port [:ff_mbf_dep_c5, :q] => :mbctl_dep_inst_c5
  port :se => [:ff_mbf_dep_c5, :se]
  port :ff_mbf_dep_c5_si => [:ff_mbf_dep_c5, :si]

  instance :ff_mbf_dep_c6, DffS0, SIZE: 1
  port :mbctl_dep_inst_c5 => [:ff_mbf_dep_c6, :din]
  port :rclk => [:ff_mbf_dep_c6, :clk]
  port [:ff_mbf_dep_c6, :q] => :mbctl_dep_inst_c6
  port :se => [:ff_mbf_dep_c6, :se]
  port :ff_mbf_dep_c6_si => [:ff_mbf_dep_c6, :si]

  instance :ff_mbf_dep_c7, DffS0, SIZE: 1
  port :mbctl_dep_inst_c6 => [:ff_mbf_dep_c7, :din]
  port :rclk => [:ff_mbf_dep_c7, :clk]
  port [:ff_mbf_dep_c7, :q] => :mbctl_dep_inst_c7
  port :se => [:ff_mbf_dep_c7, :se]
  port :ff_mbf_dep_c7_si => [:ff_mbf_dep_c7, :si]

  instance :ff_mbf_dep_c8, DffS0, SIZE: 1
  port :mbctl_dep_inst_c7 => [:ff_mbf_dep_c8, :din]
  port :rclk => [:ff_mbf_dep_c8, :clk]
  port [:ff_mbf_dep_c8, :q] => :mbctl_dep_c8
  port :se => [:ff_mbf_dep_c8, :se]
  port :ff_mbf_dep_c8_si => [:ff_mbf_dep_c8, :si]

  instance :ff_mbctl_mark_evict_tmp_c3, DffS0, SIZE: 1
  port :mbctl_mark_evict_tmp_c2 => [:ff_mbctl_mark_evict_tmp_c3, :din]
  port :rclk => [:ff_mbctl_mark_evict_tmp_c3, :clk]
  port [:ff_mbctl_mark_evict_tmp_c3, :q] => :mbctl_mark_evict_tmp_c3
  port :se => [:ff_mbctl_mark_evict_tmp_c3, :se]
  port :ff_mbctl_mark_evict_tmp_c3_si => [:ff_mbctl_mark_evict_tmp_c3, :si]

  instance :ff_evict_vld_unqual_c3, DffS0, SIZE: 1
  port :arbctl_evict_vld_c2 => [:ff_evict_vld_unqual_c3, :din]
  port :rclk => [:ff_evict_vld_unqual_c3, :clk]
  port [:ff_evict_vld_unqual_c3, :q] => :evict_vld_unqual_c3
  port :se => [:ff_evict_vld_unqual_c3, :se]
  port :ff_evict_vld_unqual_c3_si => [:ff_evict_vld_unqual_c3, :si]

  instance :ff_decdp_wr64_inst_c3, DffS0, SIZE: 1
  port :decdp_wr64_inst_c2 => [:ff_decdp_wr64_inst_c3, :din]
  port :rclk => [:ff_decdp_wr64_inst_c3, :clk]
  port [:ff_decdp_wr64_inst_c3, :q] => :wr64_inst_c3
  port :se => [:ff_decdp_wr64_inst_c3, :se]
  port :ff_decdp_wr64_inst_c3_si => [:ff_decdp_wr64_inst_c3, :si]

  instance :ff_decdp_ld64_inst_c3, DffS0, SIZE: 1
  port :decdp_ld64_inst_c2 => [:ff_decdp_ld64_inst_c3, :din]
  port :rclk => [:ff_decdp_ld64_inst_c3, :clk]
  port [:ff_decdp_ld64_inst_c3, :q] => :ld64_inst_c3
  port :se => [:ff_decdp_ld64_inst_c3, :se]
  port :ff_decdp_ld64_inst_c3_si => [:ff_decdp_ld64_inst_c3, :si]

  instance :ff_ld64_inst_c4, DffS0, SIZE: 1
  port :ld64_inst_c3 => [:ff_ld64_inst_c4, :din]
  port :rclk => [:ff_ld64_inst_c4, :clk]
  port [:ff_ld64_inst_c4, :q] => :ld64_inst_c4
  port :se => [:ff_ld64_inst_c4, :se]
  port :ff_ld64_inst_c4_si => [:ff_ld64_inst_c4, :si]

  instance :ff_ld64_inst_c5, DffS0, SIZE: 1
  port :ld64_inst_c4 => [:ff_ld64_inst_c5, :din]
  port :rclk => [:ff_ld64_inst_c5, :clk]
  port [:ff_ld64_inst_c5, :q] => :ld64_inst_c5
  port :se => [:ff_ld64_inst_c5, :se]
  port :ff_ld64_inst_c5_si => [:ff_ld64_inst_c5, :si]

  instance :ff_ld64_inst_c6, DffS0, SIZE: 1
  port :ld64_inst_c5 => [:ff_ld64_inst_c6, :din]
  port :rclk => [:ff_ld64_inst_c6, :clk]
  port [:ff_ld64_inst_c6, :q] => :ld64_inst_c6
  port :se => [:ff_ld64_inst_c6, :se]
  port :ff_ld64_inst_c6_si => [:ff_ld64_inst_c6, :si]

  instance :ff_ld64_inst_c7, DffS0, SIZE: 1
  port :ld64_inst_c6 => [:ff_ld64_inst_c7, :din]
  port :rclk => [:ff_ld64_inst_c7, :clk]
  port [:ff_ld64_inst_c7, :q] => :ld64_inst_c7
  port :se => [:ff_ld64_inst_c7, :se]
  port :ff_ld64_inst_c7_si => [:ff_ld64_inst_c7, :si]

  instance :ff_dram_rdy_c4, DffS0, SIZE: 1
  port :mbctl_mark_dram_rdy_c3 => [:ff_dram_rdy_c4, :din]
  port :rclk => [:ff_dram_rdy_c4, :clk]
  port [:ff_dram_rdy_c4, :q] => :dram_rdy_c4
  port :se => [:ff_dram_rdy_c4, :se]
  port :ff_dram_rdy_c4_si => [:ff_dram_rdy_c4, :si]

  instance :ff_dram_rdy_c5, DffS0, SIZE: 1
  port :dram_rdy_c4 => [:ff_dram_rdy_c5, :din]
  port :rclk => [:ff_dram_rdy_c5, :clk]
  port [:ff_dram_rdy_c5, :q] => :dram_rdy_c5
  port :se => [:ff_dram_rdy_c5, :se]
  port :ff_dram_rdy_c5_si => [:ff_dram_rdy_c5, :si]

  instance :ff_dram_rdy_c6, DffS0, SIZE: 1
  port :dram_rdy_c5 => [:ff_dram_rdy_c6, :din]
  port :rclk => [:ff_dram_rdy_c6, :clk]
  port [:ff_dram_rdy_c6, :q] => :dram_rdy_c6
  port :se => [:ff_dram_rdy_c6, :se]
  port :ff_dram_rdy_c6_si => [:ff_dram_rdy_c6, :si]

  instance :ff_dram_rdy_c7, DffS0, SIZE: 1
  port :dram_rdy_c6 => [:ff_dram_rdy_c7, :din]
  port :rclk => [:ff_dram_rdy_c7, :clk]
  port [:ff_dram_rdy_c7, :q] => :dram_rdy_c7
  port :se => [:ff_dram_rdy_c7, :se]
  port :ff_dram_rdy_c7_si => [:ff_dram_rdy_c7, :si]

  instance :ff_dram_rdy_c8, DffS0, SIZE: 1
  port :dram_rdy_c7 => [:ff_dram_rdy_c8, :din]
  port :rclk => [:ff_dram_rdy_c8, :clk]
  port [:ff_dram_rdy_c8, :q] => :dram_rdy_c8
  port :se => [:ff_dram_rdy_c8, :se]
  port :ff_dram_rdy_c8_si => [:ff_dram_rdy_c8, :si]

  instance :ff_evict_par_err_c3, DffS0, SIZE: 1
  port :arbctl_evict_tecc_vld_c2 => [:ff_evict_par_err_c3, :din]
  port :rclk => [:ff_evict_par_err_c3, :clk]
  port [:ff_evict_par_err_c3, :q] => :evict_tecc_vld_c3
  port :se => [:ff_evict_par_err_c3, :se]
  port :ff_evict_par_err_c3_si => [:ff_evict_par_err_c3, :si]

  instance :ff_evict_par_err_c4, DffS0, SIZE: 1
  port :evict_par_err_c3 => [:ff_evict_par_err_c4, :din]
  port :rclk => [:ff_evict_par_err_c4, :clk]
  port [:ff_evict_par_err_c4, :q] => :evict_par_err_c4
  port :se => [:ff_evict_par_err_c4, :se]
  port :ff_evict_par_err_c4_si => [:ff_evict_par_err_c4, :si]

  instance :ff_evict_par_err_c5, DffS0, SIZE: 1
  port :evict_par_err_c4 => [:ff_evict_par_err_c5, :din]
  port :rclk => [:ff_evict_par_err_c5, :clk]
  port [:ff_evict_par_err_c5, :q] => :evict_par_err_c5
  port :se => [:ff_evict_par_err_c5, :se]
  port :ff_evict_par_err_c5_si => [:ff_evict_par_err_c5, :si]

  instance :ff_evict_par_err_c6, DffS0, SIZE: 1
  port :evict_par_err_c5 => [:ff_evict_par_err_c6, :din]
  port :rclk => [:ff_evict_par_err_c6, :clk]
  port [:ff_evict_par_err_c6, :q] => :evict_par_err_c6
  port :se => [:ff_evict_par_err_c6, :se]
  port :ff_evict_par_err_c6_si => [:ff_evict_par_err_c6, :si]

  instance :ff_evict_par_err_c7, DffS0, SIZE: 1
  port :evict_par_err_c6 => [:ff_evict_par_err_c7, :din]
  port :rclk => [:ff_evict_par_err_c7, :clk]
  port [:ff_evict_par_err_c7, :q] => :evict_par_err_c7
  port :se => [:ff_evict_par_err_c7, :se]
  port :ff_evict_par_err_c7_si => [:ff_evict_par_err_c7, :si]

  instance :ff_mbctl_evict_c8, DffS0, SIZE: 1
  port :mbctl_evict_c7 => [:ff_mbctl_evict_c8, :din]
  port :rclk => [:ff_mbctl_evict_c8, :clk]
  port [:ff_mbctl_evict_c8, :q] => :mbctl_evict_c8
  port :se => [:ff_mbctl_evict_c8, :se]
  port :ff_mbctl_evict_c8_si => [:ff_mbctl_evict_c8, :si]

  instance :ff_buffer_miss_vld_c3, DffS0, SIZE: 1
  port :buffer_miss_vld_c2 => [:ff_buffer_miss_vld_c3, :din]
  port :rclk => [:ff_buffer_miss_vld_c3, :clk]
  port [:ff_buffer_miss_vld_c3, :q] => :buffer_miss_vld_c3
  port :se => [:ff_buffer_miss_vld_c3, :se]
  port :ff_buffer_miss_vld_c3_si => [:ff_buffer_miss_vld_c3, :si]

  instance :ff_rdma_reg_vld_c3, DffS0, SIZE: 1
  port :mbctl_rdma_reg_vld_c2 => [:ff_rdma_reg_vld_c3, :din]
  port :rclk => [:ff_rdma_reg_vld_c3, :clk]
  port [:ff_rdma_reg_vld_c3, :q] => :rdma_reg_vld_c3
  port :se => [:ff_rdma_reg_vld_c3, :se]
  port :ff_rdma_reg_vld_c3_si => [:ff_rdma_reg_vld_c3, :si]

  instance :ff_rdma_comp_rdy_c4, DffS0, SIZE: 1
  port :rdma_comp_rdy_c3 => [:ff_rdma_comp_rdy_c4, :din]
  port :rclk => [:ff_rdma_comp_rdy_c4, :clk]
  port [:ff_rdma_comp_rdy_c4, :q] => :rdma_comp_rdy_c4
  port :se => [:ff_rdma_comp_rdy_c4, :se]
  port :ff_rdma_comp_rdy_c4_si => [:ff_rdma_comp_rdy_c4, :si]

  instance :ff_rdma_comp_rdy_c5, DffS0, SIZE: 1
  port :rdma_comp_rdy_c4 => [:ff_rdma_comp_rdy_c5, :din]
  port :rclk => [:ff_rdma_comp_rdy_c5, :clk]
  port [:ff_rdma_comp_rdy_c5, :q] => :rdma_comp_rdy_c5
  port :se => [:ff_rdma_comp_rdy_c5, :se]
  port :ff_rdma_comp_rdy_c5_si => [:ff_rdma_comp_rdy_c5, :si]

  instance :ff_rdma_comp_rdy_c6, DffS0, SIZE: 1
  port :rdma_comp_rdy_c5 => [:ff_rdma_comp_rdy_c6, :din]
  port :rclk => [:ff_rdma_comp_rdy_c6, :clk]
  port [:ff_rdma_comp_rdy_c6, :q] => :rdma_comp_rdy_c6
  port :se => [:ff_rdma_comp_rdy_c6, :se]
  port :ff_rdma_comp_rdy_c6_si => [:ff_rdma_comp_rdy_c6, :si]

  instance :ff_rdma_comp_rdy_c7, DffS0, SIZE: 1
  port :rdma_comp_rdy_c6 => [:ff_rdma_comp_rdy_c7, :din]
  port :rclk => [:ff_rdma_comp_rdy_c7, :clk]
  port [:ff_rdma_comp_rdy_c7, :q] => :rdma_comp_rdy_c7
  port :se => [:ff_rdma_comp_rdy_c7, :se]
  port :ff_rdma_comp_rdy_c7_si => [:ff_rdma_comp_rdy_c7, :si]

  instance :ff_rdma_comp_rdy_c8, DffS0, SIZE: 1
  port :rdma_comp_rdy_c7 => [:ff_rdma_comp_rdy_c8, :din]
  port :rclk => [:ff_rdma_comp_rdy_c8, :clk]
  port [:ff_rdma_comp_rdy_c8, :q] => :rdma_comp_rdy_c8
  port :se => [:ff_rdma_comp_rdy_c8, :se]
  port :ff_rdma_comp_rdy_c8_si => [:ff_rdma_comp_rdy_c8, :si]

  instance :ff_mbctl_tecc_c4, DffS0, SIZE: 1
  port :mbctl_tecc_c3 => [:ff_mbctl_tecc_c4, :din]
  port :rclk => [:ff_mbctl_tecc_c4, :clk]
  port [:ff_mbctl_tecc_c4, :q] => :mbctl_tecc_c4
  port :se => [:ff_mbctl_tecc_c4, :se]
  port :ff_mbctl_tecc_c4_si => [:ff_mbctl_tecc_c4, :si]

  instance :ff_mbctl_tecc_c5, DffS0, SIZE: 1
  port :mbctl_tecc_c4 => [:ff_mbctl_tecc_c5, :din]
  port :rclk => [:ff_mbctl_tecc_c5, :clk]
  port [:ff_mbctl_tecc_c5, :q] => :mbctl_tecc_c5
  port :se => [:ff_mbctl_tecc_c5, :se]
  port :ff_mbctl_tecc_c5_si => [:ff_mbctl_tecc_c5, :si]

  instance :ff_mbctl_tecc_c6, DffS0, SIZE: 1
  port :mbctl_tecc_c5 => [:ff_mbctl_tecc_c6, :din]
  port :rclk => [:ff_mbctl_tecc_c6, :clk]
  port [:ff_mbctl_tecc_c6, :q] => :mbctl_tecc_c6
  port :se => [:ff_mbctl_tecc_c6, :se]
  port :ff_mbctl_tecc_c6_si => [:ff_mbctl_tecc_c6, :si]

  instance :ff_mbctl_tecc_c7, DffS0, SIZE: 1
  port :mbctl_tecc_c6 => [:ff_mbctl_tecc_c7, :din]
  port :rclk => [:ff_mbctl_tecc_c7, :clk]
  port [:ff_mbctl_tecc_c7, :q] => :mbctl_tecc_c7
  port :se => [:ff_mbctl_tecc_c7, :se]
  port :ff_mbctl_tecc_c7_si => [:ff_mbctl_tecc_c7, :si]

  instance :ff_mbctl_tecc_c8, DffS0, SIZE: 1
  port :mbctl_tecc_c7 => [:ff_mbctl_tecc_c8, :din]
  port :rclk => [:ff_mbctl_tecc_c8, :clk]
  port [:ff_mbctl_tecc_c8, :q] => :mbctl_tecc_c8
  port :se => [:ff_mbctl_tecc_c8, :se]
  port :ff_mbctl_tecc_c8_si => [:ff_mbctl_tecc_c8, :si]

  instance :ff_mb_write_ptr_c3, DffrlS111, SIZE: 16
  port :mb_write_ptr_c2 => [:ff_mb_write_ptr_c3, :din]
  port :rclk => [:ff_mb_write_ptr_c3, :clk]
  port :dbb_rst_l => [:ff_mb_write_ptr_c3, :rst_l]
  port [:ff_mb_write_ptr_c3, :q] => :ff_mb_write_ptr_c3_q
  port :se => [:ff_mb_write_ptr_c3, :se]
  port :ff_mb_write_ptr_c3_si => [:ff_mb_write_ptr_c3, :si]

  instance :ff_mb_entry_c3, DffS73, SIZE: 4
  port :inst_mb_entry_c2 => [:ff_mb_entry_c3, :din]
  port :rclk => [:ff_mb_entry_c3, :clk]
  port [:ff_mb_entry_c3, :q] => :ff_mb_entry_c3_q
  port :se => [:ff_mb_entry_c3, :se]
  port :ff_mb_entry_c3_si => [:ff_mb_entry_c3, :si]

  instance :ff_mb_entry_c3_1, DffS73, SIZE: 4
  port :inst_mb_entry_c2 => [:ff_mb_entry_c3_1, :din]
  port :rclk => [:ff_mb_entry_c3_1, :clk]
  port [:ff_mb_entry_c3_1, :q] => :ff_mb_entry_c3_1_q
  port :se => [:ff_mb_entry_c3_1, :se]
  port :ff_mb_entry_c3_1_si => [:ff_mb_entry_c3_1, :si]

  instance :ff_valid_bit, DffrlS111, SIZE: 16
  port :mb_valid_prev => [:ff_valid_bit, :din]
  port :rclk => [:ff_valid_bit, :clk]
  port :dbb_rst_l => [:ff_valid_bit, :rst_l]
  port [:ff_valid_bit, :q] => :ff_valid_bit_q
  port :se => [:ff_valid_bit, :se]
  port :ff_valid_bit_si => [:ff_valid_bit, :si]

  instance :ff_rdma_bit, DffrlS111, SIZE: 16
  port :mb_rdma_prev => [:ff_rdma_bit, :din]
  port :rclk => [:ff_rdma_bit, :clk]
  port :dbb_rst_l => [:ff_rdma_bit, :rst_l]
  port [:ff_rdma_bit, :q] => :ff_rdma_bit_q
  port :se => [:ff_rdma_bit, :se]
  port :ff_rdma_bit_si => [:ff_rdma_bit, :si]

  instance :ff_bis_bit, DffrlS111, SIZE: 16
  port :mb_bis_prev => [:ff_bis_bit, :din]
  port :rclk => [:ff_bis_bit, :clk]
  port :dbb_rst_l => [:ff_bis_bit, :rst_l]
  port [:ff_bis_bit, :q] => :ff_bis_bit_q
  port :se => [:ff_bis_bit, :se]
  port :ff_bis_bit_si => [:ff_bis_bit, :si]

  instance :ff_dram_ready_bit, DffrlS111, SIZE: 16
  port :mb_dram_ready_in => [:ff_dram_ready_bit, :din]
  port :rclk => [:ff_dram_ready_bit, :clk]
  port :dbb_rst_l => [:ff_dram_ready_bit, :rst_l]
  port [:ff_dram_ready_bit, :q] => :ff_dram_ready_bit_q
  port :se => [:ff_dram_ready_bit, :se]
  port :ff_dram_ready_bit_si => [:ff_dram_ready_bit, :si]

  instance :ff_young_bit, DffrlS111, SIZE: 16
  port :mb_young_prev => [:ff_young_bit, :din]
  port :rclk => [:ff_young_bit, :clk]
  port :dbb_rst_l => [:ff_young_bit, :rst_l]
  port [:ff_young_bit, :q] => :ff_young_bit_q
  port :se => [:ff_young_bit, :se]
  port :ff_young_bit_si => [:ff_young_bit, :si]

  instance :ff_next_link0, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link0, :din]
  port :ff_next_link0_en => [:ff_next_link0, :en]
  port :rclk => [:ff_next_link0, :clk]
  port [:ff_next_link0, :q] => :ff_next_link0_q
  port :se => [:ff_next_link0, :se]
  port :ff_next_link0_si => [:ff_next_link0, :si]

  instance :ff_next_link1, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link1, :din]
  port :ff_next_link1_en => [:ff_next_link1, :en]
  port :rclk => [:ff_next_link1, :clk]
  port [:ff_next_link1, :q] => :ff_next_link1_q
  port :se => [:ff_next_link1, :se]
  port :ff_next_link1_si => [:ff_next_link1, :si]

  instance :ff_next_link2, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link2, :din]
  port :ff_next_link2_en => [:ff_next_link2, :en]
  port :rclk => [:ff_next_link2, :clk]
  port [:ff_next_link2, :q] => :ff_next_link2_q
  port :se => [:ff_next_link2, :se]
  port :ff_next_link2_si => [:ff_next_link2, :si]

  instance :ff_next_link3, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link3, :din]
  port :ff_next_link3_en => [:ff_next_link3, :en]
  port :rclk => [:ff_next_link3, :clk]
  port [:ff_next_link3, :q] => :ff_next_link3_q
  port :se => [:ff_next_link3, :se]
  port :ff_next_link3_si => [:ff_next_link3, :si]

  instance :ff_next_link4, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link4, :din]
  port :ff_next_link4_en => [:ff_next_link4, :en]
  port :rclk => [:ff_next_link4, :clk]
  port [:ff_next_link4, :q] => :ff_next_link4_q
  port :se => [:ff_next_link4, :se]
  port :ff_next_link4_si => [:ff_next_link4, :si]

  instance :ff_next_link5, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link5, :din]
  port :ff_next_link5_en => [:ff_next_link5, :en]
  port :rclk => [:ff_next_link5, :clk]
  port [:ff_next_link5, :q] => :ff_next_link5_q
  port :se => [:ff_next_link5, :se]
  port :ff_next_link5_si => [:ff_next_link5, :si]

  instance :ff_next_link6, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link6, :din]
  port :ff_next_link6_en => [:ff_next_link6, :en]
  port :rclk => [:ff_next_link6, :clk]
  port [:ff_next_link6, :q] => :ff_next_link6_q
  port :se => [:ff_next_link6, :se]
  port :ff_next_link6_si => [:ff_next_link6, :si]

  instance :ff_next_link7, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link7, :din]
  port :ff_next_link7_en => [:ff_next_link7, :en]
  port :rclk => [:ff_next_link7, :clk]
  port [:ff_next_link7, :q] => :ff_next_link7_q
  port :se => [:ff_next_link7, :se]
  port :ff_next_link7_si => [:ff_next_link7, :si]

  instance :ff_next_link8, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link8, :din]
  port :ff_next_link8_en => [:ff_next_link8, :en]
  port :rclk => [:ff_next_link8, :clk]
  port [:ff_next_link8, :q] => :ff_next_link8_q
  port :se => [:ff_next_link8, :se]
  port :ff_next_link8_si => [:ff_next_link8, :si]

  instance :ff_next_link9, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link9, :din]
  port :ff_next_link9_en => [:ff_next_link9, :en]
  port :rclk => [:ff_next_link9, :clk]
  port [:ff_next_link9, :q] => :ff_next_link9_q
  port :se => [:ff_next_link9, :se]
  port :ff_next_link9_si => [:ff_next_link9, :si]

  instance :ff_next_link10, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link10, :din]
  port :ff_next_link10_en => [:ff_next_link10, :en]
  port :rclk => [:ff_next_link10, :clk]
  port [:ff_next_link10, :q] => :ff_next_link10_q
  port :se => [:ff_next_link10, :se]
  port :ff_next_link10_si => [:ff_next_link10, :si]

  instance :ff_next_link11, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link11, :din]
  port :ff_next_link11_en => [:ff_next_link11, :en]
  port :rclk => [:ff_next_link11, :clk]
  port [:ff_next_link11, :q] => :ff_next_link11_q
  port :se => [:ff_next_link11, :se]
  port :ff_next_link11_si => [:ff_next_link11, :si]

  instance :ff_next_link12, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link12, :din]
  port :ff_next_link12_en => [:ff_next_link12, :en]
  port :rclk => [:ff_next_link12, :clk]
  port [:ff_next_link12, :q] => :ff_next_link12_q
  port :se => [:ff_next_link12, :se]
  port :ff_next_link12_si => [:ff_next_link12, :si]

  instance :ff_next_link13, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link13, :din]
  port :ff_next_link13_en => [:ff_next_link13, :en]
  port :rclk => [:ff_next_link13, :clk]
  port [:ff_next_link13, :q] => :ff_next_link13_q
  port :se => [:ff_next_link13, :se]
  port :ff_next_link13_si => [:ff_next_link13, :si]

  instance :ff_next_link14, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link14, :din]
  port :ff_next_link14_en => [:ff_next_link14, :en]
  port :rclk => [:ff_next_link14, :clk]
  port [:ff_next_link14, :q] => :ff_next_link14_q
  port :se => [:ff_next_link14, :se]
  port :ff_next_link14_si => [:ff_next_link14, :si]

  instance :ff_next_link15, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_next_link15, :din]
  port :ff_next_link15_en => [:ff_next_link15, :en]
  port :rclk => [:ff_next_link15, :clk]
  port [:ff_next_link15, :q] => :ff_next_link15_q
  port :se => [:ff_next_link15, :se]
  port :ff_next_link15_si => [:ff_next_link15, :si]

  instance :ff_inst_mb_c4, DffS0, SIZE: 1
  port :inst_mb_c3 => [:ff_inst_mb_c4, :din]
  port :rclk => [:ff_inst_mb_c4, :clk]
  port [:ff_inst_mb_c4, :q] => :inst_mb_c4
  port :se => [:ff_inst_mb_c4, :se]
  port :ff_inst_mb_c4_si => [:ff_inst_mb_c4, :si]

  instance :ff_inst_mb_c5, DffS0, SIZE: 1
  port :inst_mb_c4 => [:ff_inst_mb_c5, :din]
  port :rclk => [:ff_inst_mb_c5, :clk]
  port [:ff_inst_mb_c5, :q] => :inst_mb_c5
  port :se => [:ff_inst_mb_c5, :se]
  port :ff_inst_mb_c5_si => [:ff_inst_mb_c5, :si]

  instance :ff_inst_mb_c6, DffS0, SIZE: 1
  port :inst_mb_c5 => [:ff_inst_mb_c6, :din]
  port :rclk => [:ff_inst_mb_c6, :clk]
  port [:ff_inst_mb_c6, :q] => :inst_mb_c6
  port :se => [:ff_inst_mb_c6, :se]
  port :ff_inst_mb_c6_si => [:ff_inst_mb_c6, :si]

  instance :ff_inst_mb_c7, DffS0, SIZE: 1
  port :inst_mb_c6 => [:ff_inst_mb_c7, :din]
  port :rclk => [:ff_inst_mb_c7, :clk]
  port [:ff_inst_mb_c7, :q] => :inst_mb_c7
  port :se => [:ff_inst_mb_c7, :se]
  port :ff_inst_mb_c7_si => [:ff_inst_mb_c7, :si]

  instance :ff_inst_mb_c8, DffS0, SIZE: 1
  port :inst_mb_c7 => [:ff_inst_mb_c8, :din]
  port :rclk => [:ff_inst_mb_c8, :clk]
  port [:ff_inst_mb_c8, :q] => :inst_mb_c8
  port :se => [:ff_inst_mb_c8, :se]
  port :ff_inst_mb_c8_si => [:ff_inst_mb_c8, :si]

  instance :ff_inst_mb_c9, DffS0, SIZE: 1
  port :inst_mb_c8 => [:ff_inst_mb_c9, :din]
  port :rclk => [:ff_inst_mb_c9, :clk]
  port [:ff_inst_mb_c9, :q] => :inst_mb_c9
  port :se => [:ff_inst_mb_c9, :se]
  port :ff_inst_mb_c9_si => [:ff_inst_mb_c9, :si]

  instance :ff_enc_data_wr_wl_c7_1, DffS73, SIZE: 4
  port :enc_data_wr_wl_c6 => [:ff_enc_data_wr_wl_c7_1, :din]
  port :rclk => [:ff_enc_data_wr_wl_c7_1, :clk]
  port [:ff_enc_data_wr_wl_c7_1, :q] => :ff_enc_data_wr_wl_c7_1_q
  port :se => [:ff_enc_data_wr_wl_c7_1, :se]
  port :ff_enc_data_wr_wl_c7_1_si => [:ff_enc_data_wr_wl_c7_1, :si]

  instance :mux_ctrue_entry, Mux2ds94, SIZE: 4
  port [:mux_ctrue_entry, :dout] => :mux_ctrue_entry_dout
  port :enc_data_wr_wl_c9 => [:mux_ctrue_entry, :in0]
  port :enc_data_wr_wl_c7_1 => [:mux_ctrue_entry, :in1]
  port :inst_mb_c9 => [:mux_ctrue_entry, :sel0]
  port :mux_ctrue_entry_sel1 => [:mux_ctrue_entry, :sel1]

  instance :ff_cas1_hit_c9, DffS0, SIZE: 1
  port :arbctl_mbctl_cas1_hit_c8 => [:ff_cas1_hit_c9, :din]
  port :rclk => [:ff_cas1_hit_c9, :clk]
  port [:ff_cas1_hit_c9, :q] => :cas1_hit_c9
  port :se => [:ff_cas1_hit_c9, :se]
  port :ff_cas1_hit_c9_si => [:ff_cas1_hit_c9, :si]

  instance :ff_uncorr_err_c9, DffS0, SIZE: 1
  port :decc_uncorr_err_c8 => [:ff_uncorr_err_c9, :din]
  port :rclk => [:ff_uncorr_err_c9, :clk]
  port [:ff_uncorr_err_c9, :q] => :uncorr_err_c9
  port :se => [:ff_uncorr_err_c9, :se]
  port :ff_uncorr_err_c9_si => [:ff_uncorr_err_c9, :si]

  instance :ff_ctrue_bit, DffrlS111, SIZE: 16
  port :mb_ctrue_prev => [:ff_ctrue_bit, :din]
  port :rclk => [:ff_ctrue_bit, :clk]
  port :dbb_rst_l => [:ff_ctrue_bit, :rst_l]
  port [:ff_ctrue_bit, :q] => :ff_ctrue_bit_q
  port :se => [:ff_ctrue_bit, :se]
  port :ff_ctrue_bit_si => [:ff_ctrue_bit, :si]

  instance :ff_mbf_insert_mbid_c4, DffS73, SIZE: 4
  port :mbf_insert_mbid_c3 => [:ff_mbf_insert_mbid_c4, :din]
  port :rclk => [:ff_mbf_insert_mbid_c4, :clk]
  port [:ff_mbf_insert_mbid_c4, :q] => :ff_mbf_insert_mbid_c4_q
  port :se => [:ff_mbf_insert_mbid_c4, :se]
  port :ff_mbf_insert_mbid_c4_si => [:ff_mbf_insert_mbid_c4, :si]

  instance :ff_mbf_insert_c4, DffS0, SIZE: 1
  port :mbf_insert_c3 => [:ff_mbf_insert_c4, :din]
  port :rclk => [:ff_mbf_insert_c4, :clk]
  port [:ff_mbf_insert_c4, :q] => :mbf_insert_c4
  port :se => [:ff_mbf_insert_c4, :se]
  port :ff_mbf_insert_c4_si => [:ff_mbf_insert_c4, :si]

  instance :ff_mbctl_hit_c3, DffS0, SIZE: 1
  port :mbctl_hit_c2 => [:ff_mbctl_hit_c3, :din]
  port :rclk => [:ff_mbctl_hit_c3, :clk]
  port [:ff_mbctl_hit_c3, :q] => :mbctl_hit_c3
  port :se => [:ff_mbctl_hit_c3, :se]
  port :ff_mbctl_hit_c3_si => [:ff_mbctl_hit_c3, :si]

  instance :ff_mbctl_arbctl_hit_c3, DffS0, SIZE: 1
  port :mbctl_hit_c2 => [:ff_mbctl_arbctl_hit_c3, :din]
  port :rclk => [:ff_mbctl_arbctl_hit_c3, :clk]
  port [:ff_mbctl_arbctl_hit_c3, :q] => :mbctl_arbctl_hit_c3
  port :se => [:ff_mbctl_arbctl_hit_c3, :se]
  port :ff_mbctl_arbctl_hit_c3_si => [:ff_mbctl_arbctl_hit_c3, :si]

  instance :ff_mbctl_hit_c4, DffS0, SIZE: 1
  port :mbctl_hit_c3 => [:ff_mbctl_hit_c4, :din]
  port :rclk => [:ff_mbctl_hit_c4, :clk]
  port [:ff_mbctl_hit_c4, :q] => :mbctl_hit_c4
  port :se => [:ff_mbctl_hit_c4, :se]
  port :ff_mbctl_hit_c4_si => [:ff_mbctl_hit_c4, :si]

  instance :ff_mbctl_fbctl_next_vld_c4, DffS0, SIZE: 1
  port :mbctl_next_vld_c3 => [:ff_mbctl_fbctl_next_vld_c4, :din]
  port :rclk => [:ff_mbctl_fbctl_next_vld_c4, :clk]
  port [:ff_mbctl_fbctl_next_vld_c4, :q] => :mbctl_fbctl_next_vld_c4
  port :se => [:ff_mbctl_fbctl_next_vld_c4, :se]
  port :ff_mbctl_fbctl_next_vld_c4_si => [:ff_mbctl_fbctl_next_vld_c4, :si]

  instance :ff_mbf_delete_c4, DffS0, SIZE: 1
  port :mbf_delete_c3 => [:ff_mbf_delete_c4, :din]
  port :rclk => [:ff_mbf_delete_c4, :clk]
  port [:ff_mbf_delete_c4, :q] => :mbf_delete_c4
  port :se => [:ff_mbf_delete_c4, :se]
  port :ff_mbf_delete_c4_si => [:ff_mbf_delete_c4, :si]

  instance :mux_nextlink_0123, Mux4ds112, SIZE: 4
  port [:mux_nextlink_0123, :dout] => :mux_nextlink_0123_dout
  port :next_link_entry0 => [:mux_nextlink_0123, :in0]
  port :next_link_entry1 => [:mux_nextlink_0123, :in1]
  port :next_link_entry2 => [:mux_nextlink_0123, :in2]
  port :next_link_entry3 => [:mux_nextlink_0123, :in3]
  port :mux_nextlink_0123_sel0 => [:mux_nextlink_0123, :sel0]
  port :mux_nextlink_0123_sel1 => [:mux_nextlink_0123, :sel1]
  port :mux_nextlink_0123_sel2 => [:mux_nextlink_0123, :sel2]
  port :sel_default_0123 => [:mux_nextlink_0123, :sel3]

  instance :mux_nextlink_4567, Mux4ds112, SIZE: 4
  port [:mux_nextlink_4567, :dout] => :mux_nextlink_4567_dout
  port :next_link_entry4 => [:mux_nextlink_4567, :in0]
  port :next_link_entry5 => [:mux_nextlink_4567, :in1]
  port :next_link_entry6 => [:mux_nextlink_4567, :in2]
  port :next_link_entry7 => [:mux_nextlink_4567, :in3]
  port :mux_nextlink_4567_sel0 => [:mux_nextlink_4567, :sel0]
  port :mux_nextlink_4567_sel1 => [:mux_nextlink_4567, :sel1]
  port :mux_nextlink_4567_sel2 => [:mux_nextlink_4567, :sel2]
  port :sel_default_4567 => [:mux_nextlink_4567, :sel3]

  instance :mux_nextlink_89ab, Mux4ds112, SIZE: 4
  port [:mux_nextlink_89ab, :dout] => :mux_nextlink_89ab_dout
  port :next_link_entry8 => [:mux_nextlink_89ab, :in0]
  port :next_link_entry9 => [:mux_nextlink_89ab, :in1]
  port :next_link_entry10 => [:mux_nextlink_89ab, :in2]
  port :next_link_entry11 => [:mux_nextlink_89ab, :in3]
  port :mux_nextlink_89ab_sel0 => [:mux_nextlink_89ab, :sel0]
  port :mux_nextlink_89ab_sel1 => [:mux_nextlink_89ab, :sel1]
  port :mux_nextlink_89ab_sel2 => [:mux_nextlink_89ab, :sel2]
  port :sel_default_89ab => [:mux_nextlink_89ab, :sel3]

  instance :mux_nextlink_cdef, Mux4ds112, SIZE: 4
  port [:mux_nextlink_cdef, :dout] => :mux_nextlink_cdef_dout
  port :next_link_entry12 => [:mux_nextlink_cdef, :in0]
  port :next_link_entry13 => [:mux_nextlink_cdef, :in1]
  port :next_link_entry14 => [:mux_nextlink_cdef, :in2]
  port :next_link_entry15 => [:mux_nextlink_cdef, :in3]
  port :mux_nextlink_cdef_sel0 => [:mux_nextlink_cdef, :sel0]
  port :mux_nextlink_cdef_sel1 => [:mux_nextlink_cdef, :sel1]
  port :mux_nextlink_cdef_sel2 => [:mux_nextlink_cdef, :sel2]
  port :sel_default_cdef => [:mux_nextlink_cdef, :sel3]

  instance :mux_next_link_c3, Mux4ds112, SIZE: 4
  port [:mux_next_link_c3, :dout] => :mux_next_link_c3_dout
  port :nextlink_id0123 => [:mux_next_link_c3, :in0]
  port :nextlink_id4567 => [:mux_next_link_c3, :in1]
  port :nextlink_id89ab => [:mux_next_link_c3, :in2]
  port :nextlink_idcdef => [:mux_next_link_c3, :in3]
  port :sel_0to3 => [:mux_next_link_c3, :sel0]
  port :sel_4to7 => [:mux_next_link_c3, :sel1]
  port :sel_8to11 => [:mux_next_link_c3, :sel2]
  port :sel_default_nlink => [:mux_next_link_c3, :sel3]

  instance :ff_mbctl_fbctl_next_link_c4, DffS73, SIZE: 4
  port :mbctl_next_link_c3 => [:ff_mbctl_fbctl_next_link_c4, :din]
  port :rclk => [:ff_mbctl_fbctl_next_link_c4, :clk]
  port [:ff_mbctl_fbctl_next_link_c4, :q] => :ff_mbctl_fbctl_next_link_c4_q
  port :se => [:ff_mbctl_fbctl_next_link_c4, :se]
  port :ff_mbctl_fbctl_next_link_c4_si => [:ff_mbctl_fbctl_next_link_c4, :si]

  instance :ff_mb_data_vld, DffrlS111, SIZE: 16
  port :mb_data_vld_in => [:ff_mb_data_vld, :din]
  port :rclk => [:ff_mb_data_vld, :clk]
  port :dbb_rst_l => [:ff_mb_data_vld, :rst_l]
  port [:ff_mb_data_vld, :q] => :ff_mb_data_vld_q
  port :se => [:ff_mb_data_vld, :se]
  port :ff_mb_data_vld_si => [:ff_mb_data_vld, :si]

  instance :ff_mb_evict_ready, DffrlS111, SIZE: 16
  port :mb_evict_ready_in => [:ff_mb_evict_ready, :din]
  port :rclk => [:ff_mb_evict_ready, :clk]
  port :dbb_rst_l => [:ff_mb_evict_ready, :rst_l]
  port [:ff_mb_evict_ready, :q] => :ff_mb_evict_ready_q
  port :se => [:ff_mb_evict_ready, :se]
  port :ff_mb_evict_ready_si => [:ff_mb_evict_ready, :si]

  instance :ff_mb_tecc_ready, DffrlS111, SIZE: 16
  port :mb_tecc_ready_in => [:ff_mb_tecc_ready, :din]
  port :rclk => [:ff_mb_tecc_ready, :clk]
  port :dbb_rst_l => [:ff_mb_tecc_ready, :rst_l]
  port [:ff_mb_tecc_ready, :q] => :ff_mb_tecc_ready_q
  port :se => [:ff_mb_tecc_ready, :se]
  port :ff_mb_tecc_ready_si => [:ff_mb_tecc_ready, :si]

  instance :ff_ready_miss_r2, DffS0, SIZE: 1
  port :fbf_ready_miss_r1 => [:ff_ready_miss_r2, :din]
  port :rclk => [:ff_ready_miss_r2, :clk]
  port [:ff_ready_miss_r2, :q] => :ready_miss_r2
  port :se => [:ff_ready_miss_r2, :se]
  port :ff_ready_miss_r2_si => [:ff_ready_miss_r2, :si]

  instance :ff_fbf_enc_ld_mbid_r1, DffS73, SIZE: 4
  port :fbf_enc_ld_mbid_r1 => [:ff_fbf_enc_ld_mbid_r1, :din]
  port :rclk => [:ff_fbf_enc_ld_mbid_r1, :clk]
  port [:ff_fbf_enc_ld_mbid_r1, :q] => :ff_fbf_enc_ld_mbid_r1_q
  port :se => [:ff_fbf_enc_ld_mbid_r1, :se]
  port :ff_fbf_enc_ld_mbid_r1_si => [:ff_fbf_enc_ld_mbid_r1, :si]

  instance :ff_fbf_st_or_dep_rdy_c5, DffS0, SIZE: 1
  port :fbf_st_or_dep_rdy_c4 => [:ff_fbf_st_or_dep_rdy_c5, :din]
  port :rclk => [:ff_fbf_st_or_dep_rdy_c5, :clk]
  port [:ff_fbf_st_or_dep_rdy_c5, :q] => :st_or_dep_rdy_c5
  port :se => [:ff_fbf_st_or_dep_rdy_c5, :se]
  port :ff_fbf_st_or_dep_rdy_c5_si => [:ff_fbf_st_or_dep_rdy_c5, :si]

  instance :ff_fbf_enc_dep_mbid_c5, DffS73, SIZE: 4
  port :fbf_enc_dep_mbid_c4 => [:ff_fbf_enc_dep_mbid_c5, :din]
  port :rclk => [:ff_fbf_enc_dep_mbid_c5, :clk]
  port [:ff_fbf_enc_dep_mbid_c5, :q] => :ff_fbf_enc_dep_mbid_c5_q
  port :se => [:ff_fbf_enc_dep_mbid_c5, :se]
  port :ff_fbf_enc_dep_mbid_c5_si => [:ff_fbf_enc_dep_mbid_c5, :si]

  instance :ff_decdp_cas1_inst_c2, DffS0, SIZE: 1
  port :decdp_cas1_inst_c2 => [:ff_decdp_cas1_inst_c2, :din]
  port :rclk => [:ff_decdp_cas1_inst_c2, :clk]
  port [:ff_decdp_cas1_inst_c2, :q] => :cas1_inst_c3
  port :se => [:ff_decdp_cas1_inst_c2, :se]
  port :ff_decdp_cas1_inst_c2_si => [:ff_decdp_cas1_inst_c2, :si]

  instance :ff_l2_bypass_mode_on_d1, DffS0, SIZE: 1
  port :l2_bypass_mode_on => [:ff_l2_bypass_mode_on_d1, :din]
  port :rclk => [:ff_l2_bypass_mode_on_d1, :clk]
  port [:ff_l2_bypass_mode_on_d1, :q] => :l2_bypass_mode_on_d1
  port :se => [:ff_l2_bypass_mode_on_d1, :se]
  port :ff_l2_bypass_mode_on_d1_si => [:ff_l2_bypass_mode_on_d1, :si]

  instance :ff_fbctl_match_c3, DffS0, SIZE: 1
  port :fbctl_mbctl_match_c2 => [:ff_fbctl_match_c3, :din]
  port :rclk => [:ff_fbctl_match_c3, :clk]
  port [:ff_fbctl_match_c3, :q] => :fbctl_match_c3_unqual
  port :se => [:ff_fbctl_match_c3, :se]
  port :ff_fbctl_match_c3_si => [:ff_fbctl_match_c3, :si]

  instance :ff_fbctl_stinst_match_c3, DffS0, SIZE: 1
  port :fbctl_mbctl_stinst_match_c2 => [:ff_fbctl_stinst_match_c3, :din]
  port :rclk => [:ff_fbctl_stinst_match_c3, :clk]
  port [:ff_fbctl_stinst_match_c3, :q] => :fbctl_stinst_match_c3
  port :se => [:ff_fbctl_stinst_match_c3, :se]
  port :ff_fbctl_stinst_match_c3_si => [:ff_fbctl_stinst_match_c3, :si]

  instance :ff_mb_inval_inst_c3, DffS0, SIZE: 1
  port :arbctl_mbctl_inval_inst_c2 => [:ff_mb_inval_inst_c3, :din]
  port :rclk => [:ff_mb_inval_inst_c3, :clk]
  port [:ff_mb_inval_inst_c3, :q] => :mb_inval_inst_c3
  port :se => [:ff_mb_inval_inst_c3, :se]
  port :ff_mb_inval_inst_c3_si => [:ff_mb_inval_inst_c3, :si]

  instance :ff_mb_dep_rdy_en_c4, DffS0, SIZE: 1
  port :mb_dep_rdy_en_c3 => [:ff_mb_dep_rdy_en_c4, :din]
  port :rclk => [:ff_mb_dep_rdy_en_c4, :clk]
  port [:ff_mb_dep_rdy_en_c4, :q] => :mb_dep_rdy_en_c4
  port :se => [:ff_mb_dep_rdy_en_c4, :se]
  port :ff_mb_dep_rdy_en_c4_si => [:ff_mb_dep_rdy_en_c4, :si]

  instance :ff_wbb_dep_rdy_en_d1, DffS0, SIZE: 1
  port :wbctl_mbctl_dep_rdy_en => [:ff_wbb_dep_rdy_en_d1, :din]
  port :rclk => [:ff_wbb_dep_rdy_en_d1, :clk]
  port [:ff_wbb_dep_rdy_en_d1, :q] => :wbb_dep_rdy_en_d1
  port :se => [:ff_wbb_dep_rdy_en_d1, :se]
  port :ff_wbb_dep_rdy_en_d1_si => [:ff_wbb_dep_rdy_en_d1, :si]

  instance :ff_dep_mbid_d1, DffS73, SIZE: 4
  port :wbctl_mbctl_dep_mbid => [:ff_dep_mbid_d1, :din]
  port :rclk => [:ff_dep_mbid_d1, :clk]
  port [:ff_dep_mbid_d1, :q] => :ff_dep_mbid_d1_q
  port :se => [:ff_dep_mbid_d1, :se]
  port :ff_dep_mbid_d1_si => [:ff_dep_mbid_d1, :si]

  instance :ff_rdmatb_dep_rdy_en_d1, DffS0, SIZE: 1
  port :rdmatctl_mbctl_dep_rdy_en => [:ff_rdmatb_dep_rdy_en_d1, :din]
  port :rclk => [:ff_rdmatb_dep_rdy_en_d1, :clk]
  port [:ff_rdmatb_dep_rdy_en_d1, :q] => :rdmat_dep_rdy_en_d1
  port :se => [:ff_rdmatb_dep_rdy_en_d1, :se]
  port :ff_rdmatb_dep_rdy_en_d1_si => [:ff_rdmatb_dep_rdy_en_d1, :si]

  instance :ff_dep_rdmat_mbid_d1, DffS73, SIZE: 4
  port :rdmatctl_mbctl_dep_mbid => [:ff_dep_rdmat_mbid_d1, :din]
  port :rclk => [:ff_dep_rdmat_mbid_d1, :clk]
  port [:ff_dep_rdmat_mbid_d1, :q] => :ff_dep_rdmat_mbid_d1_q
  port :se => [:ff_dep_rdmat_mbid_d1, :se]
  port :ff_dep_rdmat_mbid_d1_si => [:ff_dep_rdmat_mbid_d1, :si]

  instance :ff_set_mbid_vld, DffS0, SIZE: 1
  port :set_mbid_vld_prev => [:ff_set_mbid_vld, :din]
  port :rclk => [:ff_set_mbid_vld, :clk]
  port [:ff_set_mbid_vld, :q] => :set_mbid_vld
  port :se => [:ff_set_mbid_vld, :se]
  port :ff_set_mbid_vld_si => [:ff_set_mbid_vld, :si]

  instance :ff_mbid_vld, DffrlS, SIZE: 1
  port :mbid_vld_in => [:ff_mbid_vld, :din]
  port :rclk => [:ff_mbid_vld, :clk]
  port :dbb_rst_l => [:ff_mbid_vld, :rst_l]
  port [:ff_mbid_vld, :q] => :mbid_vld
  port :se => [:ff_mbid_vld, :se]
  port :ff_mbid_vld_si => [:ff_mbid_vld, :si]

  instance :ff_mbid, DffeS, SIZE: 4
  port :enc_tag_wr_wl_c3 => [:ff_mbid, :din]
  port :set_mbid_vld => [:ff_mbid, :en]
  port :rclk => [:ff_mbid, :clk]
  port [:ff_mbid, :q] => :ff_mbid_q
  port :se => [:ff_mbid, :se]
  port :ff_mbid_si => [:ff_mbid, :si]

  instance :ff_mb_l2_ready, DffrlS111, SIZE: 16
  port :mb_l2_ready_in => [:ff_mb_l2_ready, :din]
  port :rclk => [:ff_mb_l2_ready, :clk]
  port :dbb_rst_l => [:ff_mb_l2_ready, :rst_l]
  port [:ff_mb_l2_ready, :q] => :ff_mb_l2_ready_q
  port :se => [:ff_mb_l2_ready, :se]
  port :ff_mb_l2_ready_si => [:ff_mb_l2_ready, :si]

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

  instance :ff_read_reg_ctrue_in, DffeS113, SIZE: 1
  port :l2_pick_read_ctrue => [:ff_read_reg_ctrue_in, :din]
  port :l2_pick_d1 => [:ff_read_reg_ctrue_in, :en]
  port :rclk => [:ff_read_reg_ctrue_in, :clk]
  port [:ff_read_reg_ctrue_in, :q] => :mbctl_arbdp_ctrue_px2
  port :se => [:ff_read_reg_ctrue_in, :se]
  port :ff_read_reg_ctrue_in_si => [:ff_read_reg_ctrue_in, :si]

  instance :ff_dram_sctag_rd_ack_d1, DffS0, SIZE: 1
  port :dram_sctag_rd_ack => [:ff_dram_sctag_rd_ack_d1, :din]
  port :rclk => [:ff_dram_sctag_rd_ack_d1, :clk]
  port [:ff_dram_sctag_rd_ack_d1, :q] => :dram_sctag_rd_ack_d1
  port :se => [:ff_dram_sctag_rd_ack_d1, :se]
  port :ff_dram_sctag_rd_ack_d1_si => [:ff_dram_sctag_rd_ack_d1, :si]

  instance :ff_mbctl_fbctl_dram_pick, DffS0, SIZE: 1
  port :dram_pick_prev => [:ff_mbctl_fbctl_dram_pick, :din]
  port :rclk => [:ff_mbctl_fbctl_dram_pick, :clk]
  port [:ff_mbctl_fbctl_dram_pick, :q] => :mbctl_fbctl_dram_pick
  port :se => [:ff_mbctl_fbctl_dram_pick, :se]
  port :ff_mbctl_fbctl_dram_pick_si => [:ff_mbctl_fbctl_dram_pick, :si]

  instance :ff_dram_pick, DffS0, SIZE: 1
  port :dram_pick_prev => [:ff_dram_pick, :din]
  port :rclk => [:ff_dram_pick, :clk]
  port [:ff_dram_pick, :q] => :dram_pick
  port :se => [:ff_dram_pick, :se]
  port :ff_dram_pick_si => [:ff_dram_pick, :si]

  instance :ff_dram_pick_2, DffS0, SIZE: 1
  port :dram_pick_prev => [:ff_dram_pick_2, :din]
  port :rclk => [:ff_dram_pick_2, :clk]
  port [:ff_dram_pick_2, :q] => :dram_pick_2
  port :se => [:ff_dram_pick_2, :se]
  port :ff_dram_pick_2_si => [:ff_dram_pick_2, :si]

  instance :ff_dram_pick_d1, DffS0, SIZE: 1
  port :dram_pick => [:ff_dram_pick_d1, :din]
  port :rclk => [:ff_dram_pick_d1, :clk]
  port [:ff_dram_pick_d1, :q] => :dram_pick_d1
  port :se => [:ff_dram_pick_d1, :se]
  port :ff_dram_pick_d1_si => [:ff_dram_pick_d1, :si]

  instance :ff_dram_pick_d2, DffS0, SIZE: 1
  port :dram_pick_d1 => [:ff_dram_pick_d2, :din]
  port :rclk => [:ff_dram_pick_d2, :clk]
  port [:ff_dram_pick_d2, :q] => :dram_pick_d2
  port :se => [:ff_dram_pick_d2, :se]
  port :ff_dram_pick_d2_si => [:ff_dram_pick_d2, :si]

  instance :ff_dummy_req_d2, DffS0, SIZE: 1
  port :dummy_req_d1 => [:ff_dummy_req_d2, :din]
  port :rclk => [:ff_dummy_req_d2, :clk]
  port [:ff_dummy_req_d2, :q] => :dummy_req_d2
  port :se => [:ff_dummy_req_d2, :se]
  port :ff_dummy_req_d2_si => [:ff_dummy_req_d2, :si]

  instance :ff_dram_ack_pend_state, DffrlS, SIZE: 1
  port :dram_ack_pending_in => [:ff_dram_ack_pend_state, :din]
  port :rclk => [:ff_dram_ack_pend_state, :clk]
  port :dbb_rst_l => [:ff_dram_ack_pend_state, :rst_l]
  port [:ff_dram_ack_pend_state, :q] => :dram_ack_pend_state
  port :se => [:ff_dram_ack_pend_state, :se]
  port :ff_dram_ack_pend_state_si => [:ff_dram_ack_pend_state, :si]

  instance :ff_evict_vld_c4, DffS0, SIZE: 1
  port :evict_vld_c3 => [:ff_evict_vld_c4, :din]
  port :rclk => [:ff_evict_vld_c4, :clk]
  port [:ff_evict_vld_c4, :q] => :evict_vld_c4
  port :se => [:ff_evict_vld_c4, :se]
  port :ff_evict_vld_c4_si => [:ff_evict_vld_c4, :si]

  instance :ff_way0, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way0, :din]
  port :ff_way0_en => [:ff_way0, :en]
  port :rclk => [:ff_way0, :clk]
  port [:ff_way0, :q] => :ff_way0_q
  port :se => [:ff_way0, :se]
  port :ff_way0_si => [:ff_way0, :si]

  instance :ff_way1, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way1, :din]
  port :ff_way1_en => [:ff_way1, :en]
  port :rclk => [:ff_way1, :clk]
  port [:ff_way1, :q] => :ff_way1_q
  port :se => [:ff_way1, :se]
  port :ff_way1_si => [:ff_way1, :si]

  instance :ff_way2, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way2, :din]
  port :ff_way2_en => [:ff_way2, :en]
  port :rclk => [:ff_way2, :clk]
  port [:ff_way2, :q] => :ff_way2_q
  port :se => [:ff_way2, :se]
  port :ff_way2_si => [:ff_way2, :si]

  instance :ff_way3, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way3, :din]
  port :ff_way3_en => [:ff_way3, :en]
  port :rclk => [:ff_way3, :clk]
  port [:ff_way3, :q] => :ff_way3_q
  port :se => [:ff_way3, :se]
  port :ff_way3_si => [:ff_way3, :si]

  instance :ff_way4, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way4, :din]
  port :ff_way4_en => [:ff_way4, :en]
  port :rclk => [:ff_way4, :clk]
  port [:ff_way4, :q] => :ff_way4_q
  port :se => [:ff_way4, :se]
  port :ff_way4_si => [:ff_way4, :si]

  instance :ff_way5, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way5, :din]
  port :ff_way5_en => [:ff_way5, :en]
  port :rclk => [:ff_way5, :clk]
  port [:ff_way5, :q] => :ff_way5_q
  port :se => [:ff_way5, :se]
  port :ff_way5_si => [:ff_way5, :si]

  instance :ff_way6, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way6, :din]
  port :ff_way6_en => [:ff_way6, :en]
  port :rclk => [:ff_way6, :clk]
  port [:ff_way6, :q] => :ff_way6_q
  port :se => [:ff_way6, :se]
  port :ff_way6_si => [:ff_way6, :si]

  instance :ff_way7, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way7, :din]
  port :ff_way7_en => [:ff_way7, :en]
  port :rclk => [:ff_way7, :clk]
  port [:ff_way7, :q] => :ff_way7_q
  port :se => [:ff_way7, :se]
  port :ff_way7_si => [:ff_way7, :si]

  instance :ff_way8, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way8, :din]
  port :ff_way8_en => [:ff_way8, :en]
  port :rclk => [:ff_way8, :clk]
  port [:ff_way8, :q] => :ff_way8_q
  port :se => [:ff_way8, :se]
  port :ff_way8_si => [:ff_way8, :si]

  instance :ff_way9, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way9, :din]
  port :ff_way9_en => [:ff_way9, :en]
  port :rclk => [:ff_way9, :clk]
  port [:ff_way9, :q] => :ff_way9_q
  port :se => [:ff_way9, :se]
  port :ff_way9_si => [:ff_way9, :si]

  instance :ff_way10, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way10, :din]
  port :ff_way10_en => [:ff_way10, :en]
  port :rclk => [:ff_way10, :clk]
  port [:ff_way10, :q] => :ff_way10_q
  port :se => [:ff_way10, :se]
  port :ff_way10_si => [:ff_way10, :si]

  instance :ff_way11, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way11, :din]
  port :ff_way11_en => [:ff_way11, :en]
  port :rclk => [:ff_way11, :clk]
  port [:ff_way11, :q] => :ff_way11_q
  port :se => [:ff_way11, :se]
  port :ff_way11_si => [:ff_way11, :si]

  instance :ff_way12, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way12, :din]
  port :ff_way12_en => [:ff_way12, :en]
  port :rclk => [:ff_way12, :clk]
  port [:ff_way12, :q] => :ff_way12_q
  port :se => [:ff_way12, :se]
  port :ff_way12_si => [:ff_way12, :si]

  instance :ff_way13, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way13, :din]
  port :ff_way13_en => [:ff_way13, :en]
  port :rclk => [:ff_way13, :clk]
  port [:ff_way13, :q] => :ff_way13_q
  port :se => [:ff_way13, :se]
  port :ff_way13_si => [:ff_way13, :si]

  instance :ff_way14, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way14, :din]
  port :ff_way14_en => [:ff_way14, :en]
  port :rclk => [:ff_way14, :clk]
  port [:ff_way14, :q] => :ff_way14_q
  port :se => [:ff_way14, :se]
  port :ff_way14_si => [:ff_way14, :si]

  instance :ff_way15, DffeS, SIZE: 4
  port :tagctl_lru_way_c4 => [:ff_way15, :din]
  port :ff_way15_en => [:ff_way15, :en]
  port :rclk => [:ff_way15, :clk]
  port [:ff_way15, :q] => :ff_way15_q
  port :se => [:ff_way15, :se]
  port :ff_way15_si => [:ff_way15, :si]

  instance :ff_mb_way_vld, DffrlS111, SIZE: 16
  port :mb_way_vld_in => [:ff_mb_way_vld, :din]
  port :rclk => [:ff_mb_way_vld, :clk]
  port :dbb_rst_l => [:ff_mb_way_vld, :rst_l]
  port [:ff_mb_way_vld, :q] => :ff_mb_way_vld_q
  port :se => [:ff_mb_way_vld, :se]
  port :ff_mb_way_vld_si => [:ff_mb_way_vld, :si]

  instance :ff_fbid0, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid0, :din]
  port :ff_fbid0_en => [:ff_fbid0, :en]
  port :rclk => [:ff_fbid0, :clk]
  port [:ff_fbid0, :q] => :ff_fbid0_q
  port :se => [:ff_fbid0, :se]
  port :ff_fbid0_si => [:ff_fbid0, :si]

  instance :ff_fbid1, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid1, :din]
  port :ff_fbid1_en => [:ff_fbid1, :en]
  port :rclk => [:ff_fbid1, :clk]
  port [:ff_fbid1, :q] => :ff_fbid1_q
  port :se => [:ff_fbid1, :se]
  port :ff_fbid1_si => [:ff_fbid1, :si]

  instance :ff_fbid2, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid2, :din]
  port :ff_fbid2_en => [:ff_fbid2, :en]
  port :rclk => [:ff_fbid2, :clk]
  port [:ff_fbid2, :q] => :ff_fbid2_q
  port :se => [:ff_fbid2, :se]
  port :ff_fbid2_si => [:ff_fbid2, :si]

  instance :ff_fbid3, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid3, :din]
  port :ff_fbid3_en => [:ff_fbid3, :en]
  port :rclk => [:ff_fbid3, :clk]
  port [:ff_fbid3, :q] => :ff_fbid3_q
  port :se => [:ff_fbid3, :se]
  port :ff_fbid3_si => [:ff_fbid3, :si]

  instance :ff_fbid4, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid4, :din]
  port :ff_fbid4_en => [:ff_fbid4, :en]
  port :rclk => [:ff_fbid4, :clk]
  port [:ff_fbid4, :q] => :ff_fbid4_q
  port :se => [:ff_fbid4, :se]
  port :ff_fbid4_si => [:ff_fbid4, :si]

  instance :ff_fbid5, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid5, :din]
  port :ff_fbid5_en => [:ff_fbid5, :en]
  port :rclk => [:ff_fbid5, :clk]
  port [:ff_fbid5, :q] => :ff_fbid5_q
  port :se => [:ff_fbid5, :se]
  port :ff_fbid5_si => [:ff_fbid5, :si]

  instance :ff_fbid6, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid6, :din]
  port :ff_fbid6_en => [:ff_fbid6, :en]
  port :rclk => [:ff_fbid6, :clk]
  port [:ff_fbid6, :q] => :ff_fbid6_q
  port :se => [:ff_fbid6, :se]
  port :ff_fbid6_si => [:ff_fbid6, :si]

  instance :ff_fbid7, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid7, :din]
  port :ff_fbid7_en => [:ff_fbid7, :en]
  port :rclk => [:ff_fbid7, :clk]
  port [:ff_fbid7, :q] => :ff_fbid7_q
  port :se => [:ff_fbid7, :se]
  port :ff_fbid7_si => [:ff_fbid7, :si]

  instance :ff_fbid8, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid8, :din]
  port :ff_fbid8_en => [:ff_fbid8, :en]
  port :rclk => [:ff_fbid8, :clk]
  port [:ff_fbid8, :q] => :ff_fbid8_q
  port :se => [:ff_fbid8, :se]
  port :ff_fbid8_si => [:ff_fbid8, :si]

  instance :ff_fbid9, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid9, :din]
  port :ff_fbid9_en => [:ff_fbid9, :en]
  port :rclk => [:ff_fbid9, :clk]
  port [:ff_fbid9, :q] => :ff_fbid9_q
  port :se => [:ff_fbid9, :se]
  port :ff_fbid9_si => [:ff_fbid9, :si]

  instance :ff_fbid10, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid10, :din]
  port :ff_fbid10_en => [:ff_fbid10, :en]
  port :rclk => [:ff_fbid10, :clk]
  port [:ff_fbid10, :q] => :ff_fbid10_q
  port :se => [:ff_fbid10, :se]
  port :ff_fbid10_si => [:ff_fbid10, :si]

  instance :ff_fbid11, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid11, :din]
  port :ff_fbid11_en => [:ff_fbid11, :en]
  port :rclk => [:ff_fbid11, :clk]
  port [:ff_fbid11, :q] => :ff_fbid11_q
  port :se => [:ff_fbid11, :se]
  port :ff_fbid11_si => [:ff_fbid11, :si]

  instance :ff_fbid12, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid12, :din]
  port :ff_fbid12_en => [:ff_fbid12, :en]
  port :rclk => [:ff_fbid12, :clk]
  port [:ff_fbid12, :q] => :ff_fbid12_q
  port :se => [:ff_fbid12, :se]
  port :ff_fbid12_si => [:ff_fbid12, :si]

  instance :ff_fbid13, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid13, :din]
  port :ff_fbid13_en => [:ff_fbid13, :en]
  port :rclk => [:ff_fbid13, :clk]
  port [:ff_fbid13, :q] => :ff_fbid13_q
  port :se => [:ff_fbid13, :se]
  port :ff_fbid13_si => [:ff_fbid13, :si]

  instance :ff_fbid14, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid14, :din]
  port :ff_fbid14_en => [:ff_fbid14, :en]
  port :rclk => [:ff_fbid14, :clk]
  port [:ff_fbid14, :q] => :ff_fbid14_q
  port :se => [:ff_fbid14, :se]
  port :ff_fbid14_si => [:ff_fbid14, :si]

  instance :ff_fbid15, DffeS114, SIZE: 3
  port :fbctl_mbctl_fbid_d2 => [:ff_fbid15, :din]
  port :ff_fbid15_en => [:ff_fbid15, :en]
  port :rclk => [:ff_fbid15, :clk]
  port [:ff_fbid15, :q] => :ff_fbid15_q
  port :se => [:ff_fbid15, :se]
  port :ff_fbid15_si => [:ff_fbid15, :si]

  instance :ff_mb_fbid_vld, DffrlS111, SIZE: 16
  port :mb_fbid_vld_in => [:ff_mb_fbid_vld, :din]
  port :rclk => [:ff_mb_fbid_vld, :clk]
  port :dbb_rst_l => [:ff_mb_fbid_vld, :rst_l]
  port [:ff_mb_fbid_vld, :q] => :ff_mb_fbid_vld_q
  port :se => [:ff_mb_fbid_vld, :se]
  port :ff_mb_fbid_vld_si => [:ff_mb_fbid_vld, :si]

  instance :ff_mbctl_fbctl_way_fbid_vld, DffS0, SIZE: 1
  port :way_fbid_rd_vld_prev => [:ff_mbctl_fbctl_way_fbid_vld, :din]
  port :rclk => [:ff_mbctl_fbctl_way_fbid_vld, :clk]
  port [:ff_mbctl_fbctl_way_fbid_vld, :q] => :mbctl_fbctl_way_fbid_vld
  port :se => [:ff_mbctl_fbctl_way_fbid_vld, :se]
  port :ff_mbctl_fbctl_way_fbid_vld_si => [:ff_mbctl_fbctl_way_fbid_vld, :si]

  instance :ff_fbsel_0to3_d1, DffS0, SIZE: 1
  port :fbsel_0to3 => [:ff_fbsel_0to3_d1, :din]
  port :rclk => [:ff_fbsel_0to3_d1, :clk]
  port [:ff_fbsel_0to3_d1, :q] => :fbsel_0to3_d1
  port :se => [:ff_fbsel_0to3_d1, :se]
  port :ff_fbsel_0to3_d1_si => [:ff_fbsel_0to3_d1, :si]

  instance :ff_fbsel_4to7_d1, DffS0, SIZE: 1
  port :fbsel_4to7 => [:ff_fbsel_4to7_d1, :din]
  port :rclk => [:ff_fbsel_4to7_d1, :clk]
  port [:ff_fbsel_4to7_d1, :q] => :fbsel_4to7_d1
  port :se => [:ff_fbsel_4to7_d1, :se]
  port :ff_fbsel_4to7_d1_si => [:ff_fbsel_4to7_d1, :si]

  instance :ff_fbsel_8tob_d1, DffS0, SIZE: 1
  port :fbsel_8to11 => [:ff_fbsel_8tob_d1, :din]
  port :rclk => [:ff_fbsel_8tob_d1, :clk]
  port [:ff_fbsel_8tob_d1, :q] => :fbsel_8to11_d1
  port :se => [:ff_fbsel_8tob_d1, :se]
  port :ff_fbsel_8tob_d1_si => [:ff_fbsel_8tob_d1, :si]

  instance :ff_fbsel_ctof_d1, DffS0, SIZE: 1
  port :fbsel_def_vld => [:ff_fbsel_ctof_d1, :din]
  port :rclk => [:ff_fbsel_ctof_d1, :clk]
  port [:ff_fbsel_ctof_d1, :q] => :fbsel_def_vld_d1
  port :se => [:ff_fbsel_ctof_d1, :se]
  port :ff_fbsel_ctof_d1_si => [:ff_fbsel_ctof_d1, :si]

  instance :mux_way_0123, Mux4ds112, SIZE: 4
  port [:mux_way_0123, :dout] => :mux_way_0123_dout
  port :way0 => [:mux_way_0123, :in0]
  port :way1 => [:mux_way_0123, :in1]
  port :way2 => [:mux_way_0123, :in2]
  port :way3 => [:mux_way_0123, :in3]
  port :mux_way_0123_sel0 => [:mux_way_0123, :sel0]
  port :mux_way_0123_sel1 => [:mux_way_0123, :sel1]
  port :mux_way_0123_sel2 => [:mux_way_0123, :sel2]
  port :fbsel_def_0123 => [:mux_way_0123, :sel3]

  instance :mux_way_4567, Mux4ds112, SIZE: 4
  port [:mux_way_4567, :dout] => :mux_way_4567_dout
  port :way4 => [:mux_way_4567, :in0]
  port :way5 => [:mux_way_4567, :in1]
  port :way6 => [:mux_way_4567, :in2]
  port :way7 => [:mux_way_4567, :in3]
  port :mux_way_4567_sel0 => [:mux_way_4567, :sel0]
  port :mux_way_4567_sel1 => [:mux_way_4567, :sel1]
  port :mux_way_4567_sel2 => [:mux_way_4567, :sel2]
  port :fbsel_def_4567 => [:mux_way_4567, :sel3]

  instance :mux_way_89ab, Mux4ds112, SIZE: 4
  port [:mux_way_89ab, :dout] => :mux_way_89ab_dout
  port :way8 => [:mux_way_89ab, :in0]
  port :way9 => [:mux_way_89ab, :in1]
  port :way10 => [:mux_way_89ab, :in2]
  port :way11 => [:mux_way_89ab, :in3]
  port :mux_way_89ab_sel0 => [:mux_way_89ab, :sel0]
  port :mux_way_89ab_sel1 => [:mux_way_89ab, :sel1]
  port :mux_way_89ab_sel2 => [:mux_way_89ab, :sel2]
  port :fbsel_def_89ab => [:mux_way_89ab, :sel3]

  instance :mux_way_cdef, Mux4ds112, SIZE: 4
  port [:mux_way_cdef, :dout] => :mux_way_cdef_dout
  port :way12 => [:mux_way_cdef, :in0]
  port :way13 => [:mux_way_cdef, :in1]
  port :way14 => [:mux_way_cdef, :in2]
  port :way15 => [:mux_way_cdef, :in3]
  port :mux_way_cdef_sel0 => [:mux_way_cdef, :sel0]
  port :mux_way_cdef_sel1 => [:mux_way_cdef, :sel1]
  port :mux_way_cdef_sel2 => [:mux_way_cdef, :sel2]
  port :fbsel_def_cdef => [:mux_way_cdef, :sel3]

  instance :ff_mbctl_fbctl_way_0123, DffS73, SIZE: 4
  port :way0123 => [:ff_mbctl_fbctl_way_0123, :din]
  port :rclk => [:ff_mbctl_fbctl_way_0123, :clk]
  port [:ff_mbctl_fbctl_way_0123, :q] => :ff_mbctl_fbctl_way_0123_q
  port :se => [:ff_mbctl_fbctl_way_0123, :se]
  port :ff_mbctl_fbctl_way_0123_si => [:ff_mbctl_fbctl_way_0123, :si]

  instance :ff_mbctl_fbctl_way_4567, DffS73, SIZE: 4
  port :way4567 => [:ff_mbctl_fbctl_way_4567, :din]
  port :rclk => [:ff_mbctl_fbctl_way_4567, :clk]
  port [:ff_mbctl_fbctl_way_4567, :q] => :ff_mbctl_fbctl_way_4567_q
  port :se => [:ff_mbctl_fbctl_way_4567, :se]
  port :ff_mbctl_fbctl_way_4567_si => [:ff_mbctl_fbctl_way_4567, :si]

  instance :ff_mbctl_fbctl_way_89ab, DffS73, SIZE: 4
  port :way89ab => [:ff_mbctl_fbctl_way_89ab, :din]
  port :rclk => [:ff_mbctl_fbctl_way_89ab, :clk]
  port [:ff_mbctl_fbctl_way_89ab, :q] => :ff_mbctl_fbctl_way_89ab_q
  port :se => [:ff_mbctl_fbctl_way_89ab, :se]
  port :ff_mbctl_fbctl_way_89ab_si => [:ff_mbctl_fbctl_way_89ab, :si]

  instance :ff_mbctl_fbctl_way_cdef, DffS73, SIZE: 4
  port :waycdef => [:ff_mbctl_fbctl_way_cdef, :din]
  port :rclk => [:ff_mbctl_fbctl_way_cdef, :clk]
  port [:ff_mbctl_fbctl_way_cdef, :q] => :ff_mbctl_fbctl_way_cdef_q
  port :se => [:ff_mbctl_fbctl_way_cdef, :se]
  port :ff_mbctl_fbctl_way_cdef_si => [:ff_mbctl_fbctl_way_cdef, :si]

  instance :mux_way_prev, Mux4ds112, SIZE: 4
  port [:mux_way_prev, :dout] => :mux_way_prev_dout
  port :way0123_d1 => [:mux_way_prev, :in0]
  port :way4567_d1 => [:mux_way_prev, :in1]
  port :way89ab_d1 => [:mux_way_prev, :in2]
  port :waycdef_d1 => [:mux_way_prev, :in3]
  port :sel_mux0 => [:mux_way_prev, :sel0]
  port :sel_mux1 => [:mux_way_prev, :sel1]
  port :sel_mux2 => [:mux_way_prev, :sel2]
  port :sel_mux3 => [:mux_way_prev, :sel3]

  instance :mux_fbid_0123, Mux4ds115, SIZE: 3
  port [:mux_fbid_0123, :dout] => :mux_fbid_0123_dout
  port :fbid0 => [:mux_fbid_0123, :in0]
  port :fbid1 => [:mux_fbid_0123, :in1]
  port :fbid2 => [:mux_fbid_0123, :in2]
  port :fbid3 => [:mux_fbid_0123, :in3]
  port :mux_fbid_0123_sel0 => [:mux_fbid_0123, :sel0]
  port :mux_fbid_0123_sel1 => [:mux_fbid_0123, :sel1]
  port :mux_fbid_0123_sel2 => [:mux_fbid_0123, :sel2]
  port :fbsel_def_0123 => [:mux_fbid_0123, :sel3]

  instance :mux_fbid_4567, Mux4ds115, SIZE: 3
  port [:mux_fbid_4567, :dout] => :mux_fbid_4567_dout
  port :fbid4 => [:mux_fbid_4567, :in0]
  port :fbid5 => [:mux_fbid_4567, :in1]
  port :fbid6 => [:mux_fbid_4567, :in2]
  port :fbid7 => [:mux_fbid_4567, :in3]
  port :mux_fbid_4567_sel0 => [:mux_fbid_4567, :sel0]
  port :mux_fbid_4567_sel1 => [:mux_fbid_4567, :sel1]
  port :mux_fbid_4567_sel2 => [:mux_fbid_4567, :sel2]
  port :fbsel_def_4567 => [:mux_fbid_4567, :sel3]

  instance :mux_fbid_89ab, Mux4ds115, SIZE: 3
  port [:mux_fbid_89ab, :dout] => :mux_fbid_89ab_dout
  port :fbid8 => [:mux_fbid_89ab, :in0]
  port :fbid9 => [:mux_fbid_89ab, :in1]
  port :fbid10 => [:mux_fbid_89ab, :in2]
  port :fbid11 => [:mux_fbid_89ab, :in3]
  port :mux_fbid_89ab_sel0 => [:mux_fbid_89ab, :sel0]
  port :mux_fbid_89ab_sel1 => [:mux_fbid_89ab, :sel1]
  port :mux_fbid_89ab_sel2 => [:mux_fbid_89ab, :sel2]
  port :fbsel_def_89ab => [:mux_fbid_89ab, :sel3]

  instance :mux_fbid_cdef, Mux4ds115, SIZE: 3
  port [:mux_fbid_cdef, :dout] => :mux_fbid_cdef_dout
  port :fbid12 => [:mux_fbid_cdef, :in0]
  port :fbid13 => [:mux_fbid_cdef, :in1]
  port :fbid14 => [:mux_fbid_cdef, :in2]
  port :fbid15 => [:mux_fbid_cdef, :in3]
  port :mux_fbid_cdef_sel0 => [:mux_fbid_cdef, :sel0]
  port :mux_fbid_cdef_sel1 => [:mux_fbid_cdef, :sel1]
  port :mux_fbid_cdef_sel2 => [:mux_fbid_cdef, :sel2]
  port :fbsel_def_cdef => [:mux_fbid_cdef, :sel3]

  instance :ff_mbctl_fbctl_fbid_0123, DffS67, SIZE: 3
  port :fbid0123 => [:ff_mbctl_fbctl_fbid_0123, :din]
  port :rclk => [:ff_mbctl_fbctl_fbid_0123, :clk]
  port [:ff_mbctl_fbctl_fbid_0123, :q] => :ff_mbctl_fbctl_fbid_0123_q
  port :se => [:ff_mbctl_fbctl_fbid_0123, :se]
  port :ff_mbctl_fbctl_fbid_0123_si => [:ff_mbctl_fbctl_fbid_0123, :si]

  instance :ff_mbctl_fbctl_fbid_4567, DffS67, SIZE: 3
  port :fbid4567 => [:ff_mbctl_fbctl_fbid_4567, :din]
  port :rclk => [:ff_mbctl_fbctl_fbid_4567, :clk]
  port [:ff_mbctl_fbctl_fbid_4567, :q] => :ff_mbctl_fbctl_fbid_4567_q
  port :se => [:ff_mbctl_fbctl_fbid_4567, :se]
  port :ff_mbctl_fbctl_fbid_4567_si => [:ff_mbctl_fbctl_fbid_4567, :si]

  instance :ff_mbctl_fbctl_fbid_89ab, DffS67, SIZE: 3
  port :fbid89ab => [:ff_mbctl_fbctl_fbid_89ab, :din]
  port :rclk => [:ff_mbctl_fbctl_fbid_89ab, :clk]
  port [:ff_mbctl_fbctl_fbid_89ab, :q] => :ff_mbctl_fbctl_fbid_89ab_q
  port :se => [:ff_mbctl_fbctl_fbid_89ab, :se]
  port :ff_mbctl_fbctl_fbid_89ab_si => [:ff_mbctl_fbctl_fbid_89ab, :si]

  instance :ff_mbctl_fbctl_fbid_cdef, DffS67, SIZE: 3
  port :fbidcdef => [:ff_mbctl_fbctl_fbid_cdef, :din]
  port :rclk => [:ff_mbctl_fbctl_fbid_cdef, :clk]
  port [:ff_mbctl_fbctl_fbid_cdef, :q] => :ff_mbctl_fbctl_fbid_cdef_q
  port :se => [:ff_mbctl_fbctl_fbid_cdef, :se]
  port :ff_mbctl_fbctl_fbid_cdef_si => [:ff_mbctl_fbctl_fbid_cdef, :si]

  instance :mux_fbid, Mux4ds115, SIZE: 3
  port [:mux_fbid, :dout] => :mux_fbid_dout
  port :fbid0123_d1 => [:mux_fbid, :in0]
  port :fbid4567_d1 => [:mux_fbid, :in1]
  port :fbid89ab_d1 => [:mux_fbid, :in2]
  port :fbidcdef_d1 => [:mux_fbid, :in3]
  port :sel_mux0 => [:mux_fbid, :sel0]
  port :sel_mux1 => [:mux_fbid, :sel1]
  port :sel_mux2 => [:mux_fbid, :sel2]
  port :sel_mux3 => [:mux_fbid, :sel3]

  instance :ff_mb_corr_err, DffrlS111, SIZE: 16
  port :mb_corr_err_in => [:ff_mb_corr_err, :din]
  port :rclk => [:ff_mb_corr_err, :clk]
  port :dbb_rst_l => [:ff_mb_corr_err, :rst_l]
  port [:ff_mb_corr_err, :q] => :ff_mb_corr_err_q
  port :se => [:ff_mb_corr_err, :se]
  port :ff_mb_corr_err_si => [:ff_mb_corr_err, :si]

  instance :ff_mb_uncorr_err, DffrlS111, SIZE: 16
  port :mb_uncorr_err_in => [:ff_mb_uncorr_err, :din]
  port :rclk => [:ff_mb_uncorr_err, :clk]
  port :dbb_rst_l => [:ff_mb_uncorr_err, :rst_l]
  port [:ff_mb_uncorr_err, :q] => :ff_mb_uncorr_err_q
  port :se => [:ff_mb_uncorr_err, :se]
  port :ff_mb_uncorr_err_si => [:ff_mb_uncorr_err, :si]

  instance :ff_mbctl_corr_err_c2, DffS0, SIZE: 1
  port :mbctl_corr_err_c1 => [:ff_mbctl_corr_err_c2, :din]
  port :rclk => [:ff_mbctl_corr_err_c2, :clk]
  port [:ff_mbctl_corr_err_c2, :q] => :mbctl_corr_err_unqual_c2
  port :se => [:ff_mbctl_corr_err_c2, :se]
  port :ff_mbctl_corr_err_c2_si => [:ff_mbctl_corr_err_c2, :si]

  instance :ff_mbctl_uncorr_err_c2, DffS0, SIZE: 1
  port :mbctl_uncorr_err_c1 => [:ff_mbctl_uncorr_err_c2, :din]
  port :rclk => [:ff_mbctl_uncorr_err_c2, :clk]
  port [:ff_mbctl_uncorr_err_c2, :q] => :mbctl_uncorr_err_unqual_c2
  port :se => [:ff_mbctl_uncorr_err_c2, :se]
  port :ff_mbctl_uncorr_err_c2_si => [:ff_mbctl_uncorr_err_c2, :si]

  instance :ff_mb_l2_ready_qual, DffS66, SIZE: 16
  port :mb_l2_ready_qual_in => [:ff_mb_l2_ready_qual, :din]
  port :rclk => [:ff_mb_l2_ready_qual, :clk]
  port [:ff_mb_l2_ready_qual, :q] => :ff_mb_l2_ready_qual_q
  port :se => [:ff_mb_l2_ready_qual, :se]
  port :ff_mb_l2_ready_qual_si => [:ff_mb_l2_ready_qual, :si]

  instance :ff_dram_pick_1, DffS0, SIZE: 1
  port :dram_pick_prev => [:ff_dram_pick_1, :din]
  port :rclk => [:ff_dram_pick_1, :clk]
  port [:ff_dram_pick_1, :q] => :dram_pick_1
  port :se => [:ff_dram_pick_1, :se]
  port :ff_dram_pick_1_si => [:ff_dram_pick_1, :si]

  instance :ff_dram_pick_2_l, DffS0, SIZE: 1
  port :ff_dram_pick_2_l_din => [:ff_dram_pick_2_l, :din]
  port :rclk => [:ff_dram_pick_2_l, :clk]
  port [:ff_dram_pick_2_l, :q] => :dram_pick_2_l
  port :se => [:ff_dram_pick_2_l, :se]
  port :ff_dram_pick_2_l_si => [:ff_dram_pick_2_l, :si]

  instance :mux_mb_read_pick_vec, Mux2ds105, SIZE: 16
  port [:mux_mb_read_pick_vec, :dout] => :mux_mb_read_pick_vec_dout
  port :dram_pick_vec => [:mux_mb_read_pick_vec, :in0]
  port :l2_pick_vec => [:mux_mb_read_pick_vec, :in1]
  port :dram_pick_1 => [:mux_mb_read_pick_vec, :sel0]
  port :dram_pick_2_l => [:mux_mb_read_pick_vec, :sel1]

  instance :mux_dram_st, Mux3ds92, SIZE: 4
  port [:mux_dram_st, :dout] => :mux_dram_st_dout
  port :mux_dram_st_in0 => [:mux_dram_st, :in0]
  port :dram_pick_state_lshift => [:mux_dram_st, :in1]
  port :dram_pick_state => [:mux_dram_st, :in2]
  port :init_pick_state => [:mux_dram_st, :sel0]
  port :sel_dram_lshift => [:mux_dram_st, :sel1]
  port :sel_dram_same => [:mux_dram_st, :sel2]

  instance :ff_dram_state, DffS73, SIZE: 4
  port :dram_pick_state_prev => [:ff_dram_state, :din]
  port :rclk => [:ff_dram_state, :clk]
  port [:ff_dram_state, :q] => :ff_dram_state_q
  port :se => [:ff_dram_state, :se]
  port :ff_dram_state_si => [:ff_dram_state, :si]

  instance :mux_dram_st_quad0, Mux3ds92, SIZE: 4
  port [:mux_dram_st_quad0, :dout] => :mux_dram_st_quad0_dout
  port :mux_dram_st_quad0_in0 => [:mux_dram_st_quad0, :in0]
  port :dram_pick_state_lshift_quad0 => [:mux_dram_st_quad0, :in1]
  port :dram_pick_state_quad0 => [:mux_dram_st_quad0, :in2]
  port :init_pick_state => [:mux_dram_st_quad0, :sel0]
  port :sel_dram_lshift_quad0 => [:mux_dram_st_quad0, :sel1]
  port :sel_dram_same_quad0 => [:mux_dram_st_quad0, :sel2]

  instance :ff_dram_state_quad0, DffS73, SIZE: 4
  port :dram_pick_state_prev_quad0 => [:ff_dram_state_quad0, :din]
  port :rclk => [:ff_dram_state_quad0, :clk]
  port [:ff_dram_state_quad0, :q] => :ff_dram_state_quad0_q
  port :se => [:ff_dram_state_quad0, :se]
  port :ff_dram_state_quad0_si => [:ff_dram_state_quad0, :si]

  instance :mux_dram_st_quad1, Mux3ds92, SIZE: 4
  port [:mux_dram_st_quad1, :dout] => :mux_dram_st_quad1_dout
  port :mux_dram_st_quad1_in0 => [:mux_dram_st_quad1, :in0]
  port :dram_pick_state_lshift_quad1 => [:mux_dram_st_quad1, :in1]
  port :dram_pick_state_quad1 => [:mux_dram_st_quad1, :in2]
  port :init_pick_state => [:mux_dram_st_quad1, :sel0]
  port :sel_dram_lshift_quad1 => [:mux_dram_st_quad1, :sel1]
  port :sel_dram_same_quad1 => [:mux_dram_st_quad1, :sel2]

  instance :ff_dram_state_quad1, DffS73, SIZE: 4
  port :dram_pick_state_prev_quad1 => [:ff_dram_state_quad1, :din]
  port :rclk => [:ff_dram_state_quad1, :clk]
  port [:ff_dram_state_quad1, :q] => :ff_dram_state_quad1_q
  port :se => [:ff_dram_state_quad1, :se]
  port :ff_dram_state_quad1_si => [:ff_dram_state_quad1, :si]

  instance :mux_dram_st_quad2, Mux3ds92, SIZE: 4
  port [:mux_dram_st_quad2, :dout] => :mux_dram_st_quad2_dout
  port :mux_dram_st_quad2_in0 => [:mux_dram_st_quad2, :in0]
  port :dram_pick_state_lshift_quad2 => [:mux_dram_st_quad2, :in1]
  port :dram_pick_state_quad2 => [:mux_dram_st_quad2, :in2]
  port :init_pick_state => [:mux_dram_st_quad2, :sel0]
  port :sel_dram_lshift_quad2 => [:mux_dram_st_quad2, :sel1]
  port :sel_dram_same_quad2 => [:mux_dram_st_quad2, :sel2]

  instance :ff_dram_state_quad2, DffS73, SIZE: 4
  port :dram_pick_state_prev_quad2 => [:ff_dram_state_quad2, :din]
  port :rclk => [:ff_dram_state_quad2, :clk]
  port [:ff_dram_state_quad2, :q] => :ff_dram_state_quad2_q
  port :se => [:ff_dram_state_quad2, :se]
  port :ff_dram_state_quad2_si => [:ff_dram_state_quad2, :si]

  instance :mux_dram_st_quad3, Mux3ds92, SIZE: 4
  port [:mux_dram_st_quad3, :dout] => :mux_dram_st_quad3_dout
  port :mux_dram_st_quad3_in0 => [:mux_dram_st_quad3, :in0]
  port :dram_pick_state_lshift_quad3 => [:mux_dram_st_quad3, :in1]
  port :dram_pick_state_quad3 => [:mux_dram_st_quad3, :in2]
  port :init_pick_state => [:mux_dram_st_quad3, :sel0]
  port :sel_dram_lshift_quad3 => [:mux_dram_st_quad3, :sel1]
  port :sel_dram_same_quad3 => [:mux_dram_st_quad3, :sel2]

  instance :ff_dram_state_quad3, DffS73, SIZE: 4
  port :dram_pick_state_prev_quad3 => [:ff_dram_state_quad3, :din]
  port :rclk => [:ff_dram_state_quad3, :clk]
  port [:ff_dram_state_quad3, :q] => :ff_dram_state_quad3_q
  port :se => [:ff_dram_state_quad3, :se]
  port :ff_dram_state_quad3_si => [:ff_dram_state_quad3, :si]

  instance :mux_l2_st, Mux3ds92, SIZE: 4
  port [:mux_l2_st, :dout] => :mux_l2_st_dout
  port :mux_l2_st_in0 => [:mux_l2_st, :in0]
  port :l2_pick_state_lshift => [:mux_l2_st, :in1]
  port :l2_pick_state => [:mux_l2_st, :in2]
  port :init_pick_state => [:mux_l2_st, :sel0]
  port :sel_l2_lshift => [:mux_l2_st, :sel1]
  port :sel_l2_same => [:mux_l2_st, :sel2]

  instance :ff_l2_state, DffS73, SIZE: 4
  port :l2_pick_state_prev => [:ff_l2_state, :din]
  port :rclk => [:ff_l2_state, :clk]
  port [:ff_l2_state, :q] => :ff_l2_state_q
  port :se => [:ff_l2_state, :se]
  port :ff_l2_state_si => [:ff_l2_state, :si]

  instance :mux_l2_st_quad0, Mux3ds92, SIZE: 4
  port [:mux_l2_st_quad0, :dout] => :mux_l2_st_quad0_dout
  port :mux_l2_st_quad0_in0 => [:mux_l2_st_quad0, :in0]
  port :l2_pick_state_lshift_quad0 => [:mux_l2_st_quad0, :in1]
  port :l2_pick_state_quad0 => [:mux_l2_st_quad0, :in2]
  port :init_pick_state => [:mux_l2_st_quad0, :sel0]
  port :sel_l2_lshift_quad0 => [:mux_l2_st_quad0, :sel1]
  port :sel_l2_same_quad0 => [:mux_l2_st_quad0, :sel2]

  instance :ff_l2_state_quad0, DffS73, SIZE: 4
  port :l2_pick_state_prev_quad0 => [:ff_l2_state_quad0, :din]
  port :rclk => [:ff_l2_state_quad0, :clk]
  port [:ff_l2_state_quad0, :q] => :ff_l2_state_quad0_q
  port :se => [:ff_l2_state_quad0, :se]
  port :ff_l2_state_quad0_si => [:ff_l2_state_quad0, :si]

  instance :mux_l2_st_quad1, Mux3ds92, SIZE: 4
  port [:mux_l2_st_quad1, :dout] => :mux_l2_st_quad1_dout
  port :mux_l2_st_quad1_in0 => [:mux_l2_st_quad1, :in0]
  port :l2_pick_state_lshift_quad1 => [:mux_l2_st_quad1, :in1]
  port :l2_pick_state_quad1 => [:mux_l2_st_quad1, :in2]
  port :init_pick_state => [:mux_l2_st_quad1, :sel0]
  port :sel_l2_lshift_quad1 => [:mux_l2_st_quad1, :sel1]
  port :sel_l2_same_quad1 => [:mux_l2_st_quad1, :sel2]

  instance :ff_l2_state_quad1, DffS73, SIZE: 4
  port :l2_pick_state_prev_quad1 => [:ff_l2_state_quad1, :din]
  port :rclk => [:ff_l2_state_quad1, :clk]
  port [:ff_l2_state_quad1, :q] => :ff_l2_state_quad1_q
  port :se => [:ff_l2_state_quad1, :se]
  port :ff_l2_state_quad1_si => [:ff_l2_state_quad1, :si]

  instance :mux_l2_st_quad2, Mux3ds92, SIZE: 4
  port [:mux_l2_st_quad2, :dout] => :mux_l2_st_quad2_dout
  port :mux_l2_st_quad2_in0 => [:mux_l2_st_quad2, :in0]
  port :l2_pick_state_lshift_quad2 => [:mux_l2_st_quad2, :in1]
  port :l2_pick_state_quad2 => [:mux_l2_st_quad2, :in2]
  port :init_pick_state => [:mux_l2_st_quad2, :sel0]
  port :sel_l2_lshift_quad2 => [:mux_l2_st_quad2, :sel1]
  port :sel_l2_same_quad2 => [:mux_l2_st_quad2, :sel2]

  instance :ff_l2_state_quad2, DffS73, SIZE: 4
  port :l2_pick_state_prev_quad2 => [:ff_l2_state_quad2, :din]
  port :rclk => [:ff_l2_state_quad2, :clk]
  port [:ff_l2_state_quad2, :q] => :ff_l2_state_quad2_q
  port :se => [:ff_l2_state_quad2, :se]
  port :ff_l2_state_quad2_si => [:ff_l2_state_quad2, :si]

  instance :mux_l2_st_quad3, Mux3ds92, SIZE: 4
  port [:mux_l2_st_quad3, :dout] => :mux_l2_st_quad3_dout
  port :mux_l2_st_quad3_in0 => [:mux_l2_st_quad3, :in0]
  port :l2_pick_state_lshift_quad3 => [:mux_l2_st_quad3, :in1]
  port :l2_pick_state_quad3 => [:mux_l2_st_quad3, :in2]
  port :init_pick_state => [:mux_l2_st_quad3, :sel0]
  port :sel_l2_lshift_quad3 => [:mux_l2_st_quad3, :sel1]
  port :sel_l2_same_quad3 => [:mux_l2_st_quad3, :sel2]

  instance :ff_l2_state_quad3, DffS73, SIZE: 4
  port :l2_pick_state_prev_quad3 => [:ff_l2_state_quad3, :din]
  port :rclk => [:ff_l2_state_quad3, :clk]
  port [:ff_l2_state_quad3, :q] => :ff_l2_state_quad3_q
  port :se => [:ff_l2_state_quad3, :se]
  port :ff_l2_state_quad3_si => [:ff_l2_state_quad3, :si]

  instance :mux_pick_state, Mux2ds94, SIZE: 4
  port [:mux_pick_state, :dout] => :mux_pick_state_dout
  port :l2_pick_state => [:mux_pick_state, :in0]
  port :dram_pick_state => [:mux_pick_state, :in1]
  port :mux_pick_state_sel0 => [:mux_pick_state, :sel0]
  port :dram_pick => [:mux_pick_state, :sel1]

  instance :mux_pick_state_quad0, Mux2ds94, SIZE: 4
  port [:mux_pick_state_quad0, :dout] => :mux_pick_state_quad0_dout
  port :l2_pick_state_quad0 => [:mux_pick_state_quad0, :in0]
  port :dram_pick_state_quad0 => [:mux_pick_state_quad0, :in1]
  port :mux_pick_state_quad0_sel0 => [:mux_pick_state_quad0, :sel0]
  port :dram_pick => [:mux_pick_state_quad0, :sel1]

  instance :mux_pick_state_quad1, Mux2ds94, SIZE: 4
  port [:mux_pick_state_quad1, :dout] => :mux_pick_state_quad1_dout
  port :l2_pick_state_quad1 => [:mux_pick_state_quad1, :in0]
  port :dram_pick_state_quad1 => [:mux_pick_state_quad1, :in1]
  port :mux_pick_state_quad1_sel0 => [:mux_pick_state_quad1, :sel0]
  port :dram_pick => [:mux_pick_state_quad1, :sel1]

  instance :mux_pick_state_quad2, Mux2ds94, SIZE: 4
  port [:mux_pick_state_quad2, :dout] => :mux_pick_state_quad2_dout
  port :l2_pick_state_quad2 => [:mux_pick_state_quad2, :in0]
  port :dram_pick_state_quad2 => [:mux_pick_state_quad2, :in1]
  port :mux_pick_state_quad2_sel0 => [:mux_pick_state_quad2, :sel0]
  port :dram_pick => [:mux_pick_state_quad2, :sel1]

  instance :mux_pick_state_quad3, Mux2ds94, SIZE: 4
  port [:mux_pick_state_quad3, :dout] => :mux_pick_state_quad3_dout
  port :l2_pick_state_quad3 => [:mux_pick_state_quad3, :in0]
  port :dram_pick_state_quad3 => [:mux_pick_state_quad3, :in1]
  port :mux_pick_state_quad3_sel0 => [:mux_pick_state_quad3, :sel0]
  port :dram_pick => [:mux_pick_state_quad3, :sel1]

  instance :ff_picker_out_d1, DffS66, SIZE: 16
  port :picker_out => [:ff_picker_out_d1, :din]
  port :rclk => [:ff_picker_out_d1, :clk]
  port [:ff_picker_out_d1, :q] => :ff_picker_out_d1_q
  port :se => [:ff_picker_out_d1, :se]
  port :ff_picker_out_d1_si => [:ff_picker_out_d1, :si]

  instance :ff_picker_out_d2, DffS66, SIZE: 16
  port :picker_out_d1 => [:ff_picker_out_d2, :din]
  port :rclk => [:ff_picker_out_d2, :clk]
  port [:ff_picker_out_d2, :q] => :ff_picker_out_d2_q
  port :se => [:ff_picker_out_d2, :se]
  port :ff_picker_out_d2_si => [:ff_picker_out_d2, :si]

  behavior do
    mbctl_rdma_gate_off_c2 <= (mbctl_rdma_reg_vld_c2 & rdma_inst_c2)
    mbtag_wr_en_c2 <= ((~arbdp_inst_mb_c2) & arbctl_mbctl_inst_vld_c2)
    _mbf_insert_c2_1 = ((((arbdp_mbctl_pst_no_ctrue_c2 | decdp_cas2_inst_c2) | arbctl_csr_st_c2) | wbctl_hit_unqual_c2) | rdmatctl_hit_unqual_c2)
    mbf_insert_c2 <= ((((_mbf_insert_c2_1 | mbctl_rdma_gate_off_c2) & mbtag_wr_en_c2) | mbctl_hit_c2) | ((tagctl_miss_unqual_c2 & (~(decdp_wr64_inst_c2 & (~fbctl_mbctl_match_c2)))) & mbtag_wr_en_c2))
    mbf_insert_c3 <= (mbf_insert_c3_tmp | (((~inst_mb_c3_1) & tagctl_mbctl_par_err_c3) & (~tagctl_hit_unqual_c3)))
    mbf_delete_miss_c2 <= ((((~decdp_pst_inst_c2) | arbdp_pst_with_ctrue_c2) & mbissue_inst_vld_c2) & (tagctl_hit_unqual_c2 | (fbctl_mbctl_match_c2 & (~mbctl_rdma_gate_off_c2))))
    mbf_delete_c2 <= (((arbctl_csr_st_c2 | arbctl_mbctl_inval_inst_c2) & mbissue_inst_vld_c2) | mbf_delete_miss_c2)
    mbf_delete_c3 <= (((inst_mb_c3 & mbctl_wr64_miss_comp_c3) & (~tagctl_mbctl_par_err_c3)) | mbf_delete_c3_tmp)
    nondep_fbhit_c2_unqual <= (fbctl_mbctl_match_c2 & (~mbctl_tagctl_hit_unqual_c2))
    mb_valid_ifin <= (mb_valid | (mb_write_ptr_c3 & mb_inst_vld_c3_1.replicate(16)))
    mb_write_wl <= mb_write_ptr_c2
    cnt_reset <= (~dbb_rst_l)
    mb_count_en <= (mbf_insert_c3 | mbf_delete_c3)
    mb_count_plus1 <= (mb_count_c4 + lit(1, width: 5)).resize(5)
    mb_count_minus1 <= (mb_count_c4 - lit(1, width: 5))
    _mbctl_arbctl_cnt12_px2_prev_2 = (mb_idx_count_full_c4 | (((mb_count_c4 == lit(11, width: 5)) & mb_inst_vld_c3) & (~inst_mb_c3)))
    mbctl_arbctl_cnt12_px2_prev <= (_mbctl_arbctl_cnt12_px2_prev_2 | (mb_count_c4 > lit(11, width: 5)))
    mb_rdma_count_en <= ((mbf_insert_c3 | mbf_delete_c3) & rdma_inst_c3)
    mb_rdma_count_plus1 <= (mb_rdma_count_c4 + lit(1, width: 4)).resize(4)
    mb_rdma_count_minus1 <= (mb_rdma_count_c4 - lit(1, width: 4))
    inc_rdma_cnt_c3 <= (mbf_insert_c3 & rdma_inst_c3)
    mbctl_arbctl_snp_cnt8_px1 <= mb_rdma_count_c4.uge(lit(8, width: 4))
    mb_cam_hit_vec_c1 <= ((mb_cam_match_idx & l2_dir_map_on_d1.replicate(16)) | mb_cam_match)
    mbctl_c1c3_match_c1 <= ((idx_c1c3comp_c1 & l2_dir_map_on_d1) | arbdp_addr_c1c3comp_c1)
    mbctl_c1c2_match_c1 <= ((idx_c1c2comp_c1 & l2_dir_map_on_d1) | arbdp_addr_c1c2comp_c1)
    cam_hit_vec_c1 <= (mb_cam_hit_vec_c1 & mb_valid)
    cam_idx_hit_vec_c1 <= (mb_cam_match_idx & mb_valid)
    mbissue_inst_vld_c2 <= (arbdp_inst_mb_c2 & arbctl_mbctl_inst_vld_c2)
    hit_off_bypass_vec_c1 <= ((dec_mb_entry_c3 & mbf_delete_c3_tmp.replicate(16)) | (dec_mb_entry_c2 & mbissue_inst_vld_c2.replicate(16)))
    hit_on_bypass_vec_c1 <= (mbctl_c1c3_match_c1.replicate(16) & mb_tag_wr_wl_c3_tmp)
    idx_on_bypass_vec_c1 <= (idx_c1c3comp_c1.replicate(16) & mb_tag_wr_wl_c3_tmp)
    tmp_cam_hit_vec_c1 <= ((cam_hit_vec_c1 | hit_on_bypass_vec_c1) & (~hit_off_bypass_vec_c1))
    tmp_idx_hit_vec_c1 <= ((cam_idx_hit_vec_c1 | idx_on_bypass_vec_c1) & (~hit_off_bypass_vec_c1))
    tmp_cam_hit_c1_3to0 <= reduce_or(tmp_cam_hit_vec_c1[3..0])
    tmp_cam_hit_c1_7to4 <= reduce_or(tmp_cam_hit_vec_c1[7..4])
    tmp_cam_hit_c1_11to8 <= reduce_or(tmp_cam_hit_vec_c1[11..8])
    tmp_cam_hit_c1_15to12 <= reduce_or(tmp_cam_hit_vec_c1[15..12])
    hit_vec_qual <= ((~mb_hit_off_c1_d1) & arbctl_mbctl_inst_vld_c2)
    _mbctl_hit_vec_c2_3 = (((mbctl_c1c2_match_c1_d1 & mb_inst_vld_c3_1) & inst_mb_c3) & (~mbf_delete_c3_tmp)).replicate(16)
    _mbctl_hit_vec_c2_4 = ((tmp_cam_hit_vec_c2 | (mbctl_c1c2_match_c1_d1.replicate(16) & mb_tag_wr_wl_c3_tmp)) | (_mbctl_hit_vec_c2_3 & dec_mb_entry_c3))
    mbctl_hit_vec_c2 <= (hit_vec_qual.replicate(16) & _mbctl_hit_vec_c2_4)
    tmp_cam_hit_c2 <= (((tmp_cam_hit_c2_3to0 | tmp_cam_hit_c2_7to4) | tmp_cam_hit_c2_11to8) | tmp_cam_hit_c2_15to12)
    tmp_hit_unqual_c2 <= ((mbctl_c1c2_match_c1_d1_1 & mbf_insert_c3_tmp_1) | (((mbctl_c1c2_match_c1_d1_1 & inst_mb_c3_2) & mb_inst_vld_c3_2) & (~mbf_delete_c3_tmp_1)))
    mbctl_tagctl_hit_unqual_c2 <= ((tmp_hit_unqual_c2 | tmp_cam_hit_c2) & (~mb_hit_off_c1_d1))
    mbctl_hit_c2 <= (mbctl_tagctl_hit_unqual_c2 & arbctl_mbctl_inst_vld_c2)
    idx_hit_vec_qual <= ((~mb_hit_off_c1_d1) & arbctl_mbctl_inst_vld_c2)
    _mbctl_idx_hit_vec_c2_5 = ((((idx_c1c2comp_c1_d1 & mb_inst_vld_c3_1) & inst_mb_c3) & (~mbf_delete_c3_tmp)).replicate(16) & dec_mb_entry_c3)
    _mbctl_idx_hit_vec_c2_6 = ((tmp_idx_hit_vec_c2 | (idx_c1c2comp_c1_d1.replicate(16) & mb_tag_wr_wl_c3_tmp)) | _mbctl_idx_hit_vec_c2_5)
    mbctl_idx_hit_vec_c2 <= (idx_hit_vec_qual.replicate(16) & _mbctl_idx_hit_vec_c2_6)
    set_mb_idx_full_c4 <= ((hit_count_c4[3] | hit_count_c4[4]) | ((hit_count_c4[2] & hit_count_c4[1]) & hit_count_c4[0]))
    reset_mb_idx_full_c4 <= ((~mb_count_c4[3]) & (~mb_count_c4[4]))
    mb_idx_count_full_c4 <= ((mb_idx_count_full_c5 | set_mb_idx_full_c4) & (~reset_mb_idx_full_c4))
    mb_rewrite_en_c3 <= ((inst_mb_c3 & (~mbf_delete_c3)) & mb_inst_vld_c3_1)
    mbdata_wr_en_c3 <= (mbf_insert_c3 | mb_rewrite_en_c3)
    mbctl_wbctl_mbid_c4 <= enc_data_wr_wl_c4
    mb_data_wr_wl_c8 <= (insert_ptr_c8 & mbdata_wr_en_c8.replicate(16))
    mb_data_write_wl <= mb_data_wr_wl_c8
    mbctl_mbentry_c8 <= enc_data_wr_wl_c8
    mbctl_dep_inst_c2 <= mbctl_hit_c2
    _mbctl_dep_inst_c3_7 = ((mbctl_dep_inst_c3_tmp | ((dep_inst_c3 & tagctl_mbctl_par_err_c3) & (~tagctl_hit_unqual_c3))) | (dep_inst_c3 & tecc_c3))
    mbctl_dep_inst_c3 <= (_mbctl_dep_inst_c3_7 | (((~inst_mb_c3) & tagctl_mbctl_par_err_c3) & (~tagctl_hit_unqual_c3)))
    _buffer_miss_vld_c2_8 = ((((~mbctl_tagctl_hit_unqual_c2) & (~fbctl_mbctl_match_c2)) & (~wbctl_hit_unqual_c2)) & (~rdmatctl_hit_unqual_c2))
    buffer_miss_vld_c2 <= (_buffer_miss_vld_c2_8 & arbctl_mbctl_inst_vld_c2)
    mbctl_mark_evict_tmp_c2 <= (tagctl_miss_unqual_c2 & buffer_miss_vld_c2)
    mbctl_mark_dram_rdy_c3 <= ((mbctl_mark_evict_tmp_c3 & (~wr64_inst_c3)) & (~tagctl_mbctl_par_err_c3))
    evict_par_err_c3 <= ((evict_vld_unqual_c3 & tagctl_mbctl_par_err_c3) | evict_tecc_vld_c3)
    mbctl_evict_c7 <= (((dram_rdy_c7 & (~ld64_inst_c7)) & (~l2_bypass_mode_on_d1)) | evict_par_err_c7)
    mbctl_wr64_miss_comp_c3 <= (mbctl_mark_evict_tmp_c3 & wr64_inst_c3)
    _wr64_miss_not_comp_c3_9 = (((buffer_miss_vld_c3 & alt_tagctl_miss_unqual_c3) & (~tagctl_mbctl_par_err_c3)) & wr64_inst_c3)
    wr64_miss_not_comp_c3 <= (_wr64_miss_not_comp_c3_9 & rdma_reg_vld_c3)
    rdma_comp_rdy_c3 <= (wr64_miss_not_comp_c3 | tagctl_hit_not_comp_c3)
    mbctl_tecc_c3 <= ((tagctl_mbctl_par_err_c3 & (~tagctl_hit_unqual_c3)) & buffer_miss_vld_c3)
    mb_tag_wr_wl_c3 <= (mb_write_ptr_c3 & mbf_insert_c3.replicate(16))
    mb_tag_wr_wl_c3_tmp <= (mb_write_ptr_c3 & mbf_insert_c3_tmp.replicate(16))
    reset_valid_bit_c3 <= (dec_mb_entry_c3 & mbf_delete_c3.replicate(16))
    mb_valid_prev <= ((mb_tag_wr_wl_c3 | mb_valid) & (~reset_valid_bit_c3))
    mb_rdma_prev <= (((mb_tag_wr_wl_c3 & rdma_inst_c3.replicate(16)) | mb_rdma) & (~reset_valid_bit_c3))
    mb_bis_prev <= (((mb_tag_wr_wl_c3 & decdp_bis_inst_c3.replicate(16)) | mb_bis) & (~reset_valid_bit_c3))
    dram_ready_set_c8 <= (insert_ptr_c8 & (mbdata_wr_en_c8 & dram_rdy_c8).replicate(16))
    reset_dram_ready <= (picker_out & dram_pick.replicate(16))
    mb_dram_ready_in <= ((mb_dram_ready | dram_ready_set_c8) & (~reset_dram_ready))
    mb_young_prev <= ((mb_tag_wr_wl_c3 | mb_young) & (~(mbctl_hit_vec_c3 | reset_valid_bit_c3)))
    next_link_wr_en_c3 <= (mb_young & mbctl_hit_vec_c3)
    cas_ctrue_set_c9 <= (cas_rdy_set_c9 & (arbctl_mbctl_ctrue_c9 & (~uncorr_err_c9)).replicate(16))
    pst_ctrue_set_c8 <= (insert_ptr_c8 & arbctl_pst_ctrue_en_c8.replicate(16))
    mb_ctrue_prev <= (((pst_ctrue_set_c8 | cas_ctrue_set_c9) | mb_ctrue) & (~reset_valid_bit_c3))
    mbf_insert_mbid_c3 <= enc_tag_wr_wl_c3
    mbctl_next_vld_c3 <= ((reduce_or((dec_mb_entry_c3 & (~mb_young))) & inst_mb_c3) & mb_inst_vld_c3_1)
    sel_0to3 <= reduce_or(cat(dec_mb_entry_c3_3_3, dec_mb_entry_c3_2_2, dec_mb_entry_c3_1_1, dec_mb_entry_c3_0_0))
    sel_4to7 <= reduce_or(cat(dec_mb_entry_c3_7_7, dec_mb_entry_c3_6_6, dec_mb_entry_c3_5_5, dec_mb_entry_c3_4_4))
    sel_8to11 <= reduce_or(cat(dec_mb_entry_c3_11_11, dec_mb_entry_c3_10_10, dec_mb_entry_c3_9_9, dec_mb_entry_c3_8_8))
    sel_12to15 <= reduce_or(cat(dec_mb_entry_c3_15_15, dec_mb_entry_c3_14_14, dec_mb_entry_c3_13_13, dec_mb_entry_c3_12_12))
    sel_default_0123 <= ((~sel_0to3) | dec_mb_entry_c3_3_3)
    sel_default_4567 <= ((~sel_4to7) | dec_mb_entry_c3_7_7)
    sel_default_89ab <= ((~sel_8to11) | dec_mb_entry_c3_11_11)
    sel_default_cdef <= ((~sel_12to15) | dec_mb_entry_c3_15_15)
    sel_default_nlink <= (~((sel_0to3 | sel_4to7) | sel_8to11))
    mb_data_vld_in <= (((insert_ptr_c8 & mbdata_wr_en_c8.replicate(16)) | mb_data_vld) & (~(picker_out_d1 & l2_pick_d1.replicate(16))))
    mb_evict_ready_in <= (((insert_ptr_c8 & mbctl_evict_c8.replicate(16)) | mb_evict_ready) & (~(picker_out_d1 & l2_pick_d1.replicate(16))))
    mb_tecc_ready_in <= (((insert_ptr_c8 & (mbctl_tecc_c8 & mbdata_wr_en_c8).replicate(16)) | mb_tecc_ready) & (~(picker_out_d1 & l2_pick_d1.replicate(16))))
    fbctl_match_c3 <= (fbctl_match_c3_unqual & mb_inst_vld_c3)
    _mb_dep_rdy_en_c3_10 = (((tagctl_hit_c3 & (~cas1_inst_c3)) | mb_inval_inst_c3) | (mbctl_wr64_miss_comp_c3 & (~tagctl_mbctl_par_err_c3)))
    _mb_dep_rdy_en_c3_11 = ((fbctl_match_c3 & (~cas1_inst_c3)) & (ld64_inst_c3 | (l2_bypass_mode_on_d1 & (~fbctl_stinst_match_c3))))
    mb_dep_rdy_en_c3 <= ((mbctl_next_vld_c3 & mbf_delete_c3) & (_mb_dep_rdy_en_c3_10 | _mb_dep_rdy_en_c3_11))
    _cas2_or_pst_rdy_c8_12 = (mb_data_wr_wl_c8 & ((arbctl_pst_ctrue_en_c8 | arbdp_tecc_inst_mb_c8) | rdma_comp_rdy_c8).replicate(16))
    cas2_or_pst_rdy_c8 <= (_cas2_or_pst_rdy_c8_12 | cas_rdy_set_c9)
    set_mbid_vld_prev <= (arbctl_csr_st_c2 & mbtag_wr_en_c2)
    reset_mbid_vld <= ((mb_count_c4 == lit(1, width: 5)) & fb_count_eq_0)
    mbid_vld_in <= ((mbid_vld & (~reset_mbid_vld)) | set_mbid_vld)
    rdy_csr_inst_en <= (mbid_vld & reset_mbid_vld)
    _mb_l2_ready_in_13 = (((((mb_miss_rdy_r2 | fb_dep_rdy_c5) | mb_dep_rdy_c4) | wbb_dep_rdy_d1) | rdmat_dep_rdy_d1) | cas2_or_pst_rdy_c8)
    mb_l2_ready_in <= (((_mb_l2_ready_in_13 | csr_inst_rdy) | mb_l2_ready) & (~(((picker_out_d1 & (~mb_evict_ready)) & (~mb_tecc_ready)) & l2_pick_d1.replicate(16))))
    l2_pick <= (((reduce_or(l2_pick_vec) & picker_out_qual) & (~dram_pick_2)) & (~mb_rewrite_en_c8))
    l2_wait_set <= (l2_pick & ((~l2_wait) | arbctl_mbctl_mbsel_c1))
    l2_wait_reset <= arbctl_mbctl_mbsel_c1
    l2_wait_in <= ((l2_wait & (~l2_wait_reset)) | l2_wait_set)
    picker_out_qual <= (((~l2_wait) | arbctl_mbctl_mbsel_c1) | dram_pick_2)
    mbctl_buf_rd_en <= (l2_pick | dram_pick_2)
    mbctl_arb_l2rd_en <= l2_pick_d1
    mbctl_arbctl_vld_px1 <= l2_wait
    l2_pick_read_ctrue <= reduce_or((picker_out_d1 & mb_ctrue))
    _dram_pick_prev_14 = ((((~dram_pick) & (~mb_rewrite_en_c7)) & (dram_sctag_rd_ack_d1 | (~dram_ack_pend_state))) & fbctl_mbctl_entry_avail)
    dram_pick_prev <= (_dram_pick_prev_14 & (reduce_or(mb_dram_ready) | (mbdata_wr_en_c8 & dram_rdy_c8)))
    mbctl_arb_dramrd_en <= dram_pick_d1
    sctag_dram_rd_req <= dram_pick_d2
    dummy_req_d1 <= (reduce_or((mb_bis & picker_out_d1)) & dram_pick_d1)
    sctag_dram_rd_dummy_req <= dummy_req_d2
    dram_ack_pending_in <= ((dram_ack_pend_state | dram_pick) & (~dram_sctag_rd_ack_d1))
    evict_vld_c3 <= (evict_vld_unqual_c3 & (~tagctl_mbctl_par_err_c3))
    mb_way_vld_in <= ((mb_way_vld | dec_wr_wl_c4) & (~mb_way_fb_vld_reset))
    dec_dram_pick_d2 <= (picker_out_d2 & (dram_pick_d2 & (~fbctl_mbctl_nofill_d2)).replicate(16))
    mb_fbid_vld_in <= ((mb_fbid_vld | dec_dram_pick_d2) & (~(mb_way_fb_vld_reset | reset_valid_bit_c3)))
    way_fbid_vld <= (mb_fbid_vld & mb_way_vld)
    way_fbid_rd_vld_prev <= reduce_or(way_fbid_vld)
    fbsel_def_0123 <= (~reduce_or(way_fbid_vld[2..0]))
    fbsel_def_4567 <= (~reduce_or(way_fbid_vld[6..4]))
    fbsel_def_89ab <= (~reduce_or(way_fbid_vld[10..8]))
    fbsel_def_cdef <= (~reduce_or(way_fbid_vld[14..12]))
    mb_way_fb_vld_tmp_0to3 <= reduce_or(way_fbid_vld[3..0])
    mb_way_fb_vld_tmp_4to7 <= reduce_or(way_fbid_vld[7..4])
    mb_way_fb_vld_tmp_8to11 <= reduce_or(way_fbid_vld[11..8])
    fbsel_0to3 <= mb_way_fb_vld_tmp_0to3
    fbsel_4to7 <= (mb_way_fb_vld_tmp_4to7 & (~mb_way_fb_vld_tmp_0to3))
    fbsel_8to11 <= ((mb_way_fb_vld_tmp_8to11 & (~mb_way_fb_vld_tmp_0to3)) & (~mb_way_fb_vld_tmp_4to7))
    fbsel_def_vld <= (~((fbsel_0to3 | fbsel_4to7) | fbsel_8to11))
    sel_mux0 <= (fbsel_0to3_d1 & (~rst_tri_en))
    sel_mux1 <= (fbsel_4to7_d1 & (~rst_tri_en))
    sel_mux2 <= (fbsel_8to11_d1 & (~rst_tri_en))
    sel_mux3 <= (fbsel_def_vld_d1 | rst_tri_en)
    mbctl_corr_err_c8 <= (decc_spcd_corr_err_c8 | decc_spcfb_corr_err_c8)
    mb_corr_err_in <= (((pst_ctrue_set_c8 & mbctl_corr_err_c8.replicate(16)) | mb_corr_err) & (~reset_valid_bit_c3))
    _mb_uncorr_err_in_15 = ((pst_ctrue_set_c8 & decc_uncorr_err_c8.replicate(16)) | (cas_ctrue_set_c9 & uncorr_err_c9.replicate(16)))
    mb_uncorr_err_in <= ((_mb_uncorr_err_in_15 | mb_uncorr_err) & (~reset_valid_bit_c3))
    mbctl_corr_err_c1 <= reduce_or((mb_entry_dec_c1 & mb_corr_err))
    mbctl_uncorr_err_c1 <= reduce_or((mb_entry_dec_c1 & mb_uncorr_err))
    mbctl_corr_err_c2 <= mbctl_corr_err_unqual_c2
    mbctl_uncorr_err_c2 <= mbctl_uncorr_err_unqual_c2
    mb_l2_ready_qual_in <= (mb_l2_ready_in & (~(tagctl_rdma_vld_px0_p.replicate(16) & mb_rdma)))
    dram_pick_vec <= mb_dram_ready
    l2_pick_vec <= (((mb_l2_ready_qual | mb_evict_ready) | mb_tecc_ready) & mb_data_vld)
    pick_quad0_in <= mb_read_pick_vec[3..0]
    pick_quad1_in <= mb_read_pick_vec[7..4]
    pick_quad2_in <= mb_read_pick_vec[11..8]
    pick_quad3_in <= mb_read_pick_vec[15..12]
    init_pick_state <= ((~dbb_rst_l) | (~dbginit_l))
    sel_dram_lshift <= (dram_pick_d1 & (~init_pick_state))
    sel_dram_same <= ((~dram_pick_d1) & (~init_pick_state))
    dram_pick_state_lshift <= cat(dram_pick_state[2..0], dram_pick_state[3])
    sel_dram_lshift_quad0 <= ((dram_pick_d1 & reduce_or(picker_out_d1[3..0])) & (~init_pick_state))
    sel_dram_same_quad0 <= ((~(dram_pick_d1 & reduce_or(picker_out_d1[3..0]))) & (~init_pick_state))
    dram_pick_state_lshift_quad0 <= cat(dram_pick_state_quad0[2..0], dram_pick_state_quad0[3])
    sel_dram_lshift_quad1 <= ((dram_pick_d1 & reduce_or(picker_out_d1[7..4])) & (~init_pick_state))
    sel_dram_same_quad1 <= ((~(dram_pick_d1 & reduce_or(picker_out_d1[7..4]))) & (~init_pick_state))
    dram_pick_state_lshift_quad1 <= cat(dram_pick_state_quad1[2..0], dram_pick_state_quad1[3])
    sel_dram_lshift_quad2 <= ((dram_pick_d1 & reduce_or(picker_out_d1[11..8])) & (~init_pick_state))
    sel_dram_same_quad2 <= ((~(dram_pick_d1 & reduce_or(picker_out_d1[11..8]))) & (~init_pick_state))
    dram_pick_state_lshift_quad2 <= cat(dram_pick_state_quad2[2..0], dram_pick_state_quad2[3])
    sel_dram_lshift_quad3 <= ((dram_pick_d1 & reduce_or(picker_out_d1[15..12])) & (~init_pick_state))
    sel_dram_same_quad3 <= ((~(dram_pick_d1 & reduce_or(picker_out_d1[15..12]))) & (~init_pick_state))
    dram_pick_state_lshift_quad3 <= cat(dram_pick_state_quad3[2..0], dram_pick_state_quad3[3])
    sel_l2_lshift <= (l2_pick_d1 & (~init_pick_state))
    sel_l2_same <= ((~l2_pick_d1) & (~init_pick_state))
    l2_pick_state_lshift <= cat(l2_pick_state[2..0], l2_pick_state[3])
    sel_l2_lshift_quad0 <= ((l2_pick_d1 & reduce_or(picker_out_d1[3..0])) & (~init_pick_state))
    sel_l2_same_quad0 <= ((~(l2_pick_d1 & reduce_or(picker_out_d1[3..0]))) & (~init_pick_state))
    l2_pick_state_lshift_quad0 <= cat(l2_pick_state_quad0[2..0], l2_pick_state_quad0[3])
    sel_l2_lshift_quad1 <= ((l2_pick_d1 & reduce_or(picker_out_d1[7..4])) & (~init_pick_state))
    sel_l2_same_quad1 <= ((~(l2_pick_d1 & reduce_or(picker_out_d1[7..4]))) & (~init_pick_state))
    l2_pick_state_lshift_quad1 <= cat(l2_pick_state_quad1[2..0], l2_pick_state_quad1[3])
    sel_l2_lshift_quad2 <= ((l2_pick_d1 & reduce_or(picker_out_d1[11..8])) & (~init_pick_state))
    sel_l2_same_quad2 <= ((~(l2_pick_d1 & reduce_or(picker_out_d1[11..8]))) & (~init_pick_state))
    l2_pick_state_lshift_quad2 <= cat(l2_pick_state_quad2[2..0], l2_pick_state_quad2[3])
    sel_l2_lshift_quad3 <= ((l2_pick_d1 & reduce_or(picker_out_d1[15..12])) & (~init_pick_state))
    sel_l2_same_quad3 <= ((~(l2_pick_d1 & reduce_or(picker_out_d1[15..12]))) & (~init_pick_state))
    l2_pick_state_lshift_quad3 <= cat(l2_pick_state_quad3[2..0], l2_pick_state_quad3[3])
    pick_s0 <= pick_state[0]
    pick_s1 <= pick_state[1]
    pick_s2 <= pick_state[2]
    pick_s3 <= pick_state[3]
    pick_s0_quad0 <= pick_state_quad0[0]
    pick_s1_quad0 <= pick_state_quad0[1]
    pick_s2_quad0 <= pick_state_quad0[2]
    pick_s3_quad0 <= pick_state_quad0[3]
    pick_s0_quad1 <= pick_state_quad1[0]
    pick_s1_quad1 <= pick_state_quad1[1]
    pick_s2_quad1 <= pick_state_quad1[2]
    pick_s3_quad1 <= pick_state_quad1[3]
    pick_s0_quad2 <= pick_state_quad2[0]
    pick_s1_quad2 <= pick_state_quad2[1]
    pick_s2_quad2 <= pick_state_quad2[2]
    pick_s3_quad2 <= pick_state_quad2[3]
    pick_s0_quad3 <= pick_state_quad3[0]
    pick_s1_quad3 <= pick_state_quad3[1]
    pick_s2_quad3 <= pick_state_quad3[2]
    pick_s3_quad3 <= pick_state_quad3[3]
    mb_read_wl <= picker_out
    reset_flop_si <= lit(0, width: 1)
    ff_tagctl_hit_unqual_c3_si <= lit(0, width: 1)
    ff_mbf_insert_c3_si <= lit(0, width: 1)
    ff_mbf_insert_c3_1_si <= lit(0, width: 1)
    ff_inst_mb_c3_1_si <= lit(0, width: 1)
    ff_mbf_delete_c3_si <= lit(0, width: 1)
    ff_mbf_delete_c3_1_si <= lit(0, width: 1)
    ff_mbctl_nondep_fbhit_c3_si <= lit(0, width: 1)
    mb_count_prev <= mux_mbf_count_dout
    mux_mbf_count_sel1 <= (~mbf_insert_c3)
    mb_count_c4 <= ff_mb_count_c4_q
    ff_mb_count_c4_si <= lit(0, width: 5)
    ff_rdma_inst_c2_si <= lit(0, width: 1)
    ff_rdma_inst_c3_si <= lit(0, width: 1)
    mb_rdma_count_prev <= mux_mbf_rdma_count_dout
    mux_mbf_rdma_count_sel1 <= (~inc_rdma_cnt_c3)
    mb_rdma_count_c4 <= ff_mb_rdma_count_c4_q
    ff_mb_rdma_count_c4_si <= lit(0, width: 4)
    inst_mb_entry_c2 <= ff_inst_mb_entry_c2_q
    ff_inst_mb_entry_c2_si <= lit(0, width: 4)
    ff_l2_dir_map_on_d1_si <= lit(0, width: 1)
    ff_tmp_cam_hit_c2_3to0_si <= lit(0, width: 1)
    ff_tmp_cam_hit_c1_7to4_si <= lit(0, width: 1)
    ff_tmp_cam_hit_c2_11to8_si <= lit(0, width: 1)
    ff_tmp_cam_hit_c2_15to12_si <= lit(0, width: 1)
    tmp_cam_hit_vec_c2 <= ff_tmp_cam_hit_vec_c2_q
    ff_tmp_cam_hit_vec_c2_si <= lit(0, width: 16)
    tmp_idx_hit_vec_c2 <= ff_tmp_idx_hit_vec_c2_q
    ff_tmp_idx_hit_vec_c2_si <= lit(0, width: 16)
    ff_mbctl_c1c2_match_c1_d1_si <= lit(0, width: 1)
    ff_mbctl_c1c2_match_c1_d1_1_si <= lit(0, width: 1)
    ff_mb_hit_off_c1_d1_si <= lit(0, width: 1)
    mbctl_hit_vec_c3 <= ff_mbctl_hit_vec_c3_q
    ff_mbctl_hit_vec_c3_si <= lit(0, width: 16)
    ff_idx_c1c2comp_c1_d1_si <= lit(0, width: 1)
    mbctl_idx_hit_vec_c3 <= ff_mbctl_idx_hit_vec_c3_q
    ff_mbctl_idx_hit_vec_c3_si <= lit(0, width: 16)
    bit0_2_oper1 <= mbctl_idx_hit_vec_c3[0]
    bit0_2_oper2 <= mbctl_idx_hit_vec_c3[1]
    bit0_2_cin <= mbctl_idx_hit_vec_c3[2]
    bit3_5_oper1 <= mbctl_idx_hit_vec_c3[3]
    bit3_5_oper2 <= mbctl_idx_hit_vec_c3[4]
    bit3_5_cin <= mbctl_idx_hit_vec_c3[5]
    bit6_8_oper1 <= mbctl_idx_hit_vec_c3[6]
    bit6_8_oper2 <= mbctl_idx_hit_vec_c3[7]
    bit6_8_cin <= mbctl_idx_hit_vec_c3[8]
    bit9_11_oper1 <= mbctl_idx_hit_vec_c3[9]
    bit9_11_oper2 <= mbctl_idx_hit_vec_c3[10]
    bit9_11_cin <= mbctl_idx_hit_vec_c3[11]
    bit12_14_oper1 <= mbctl_idx_hit_vec_c3[12]
    bit12_14_oper2 <= mbctl_idx_hit_vec_c3[13]
    bit12_14_cin <= mbctl_idx_hit_vec_c3[14]
    bits0_5_cin <= mbctl_idx_hit_vec_c3[15]
    bits6_11_cin <= lit(0, width: 1)
    bits12_16_oper2 <= lit(0, width: 2)
    bits12_16_cin <= lit(0, width: 1)
    bits0_10_cin <= lit(0, width: 1)
    bits0_15_oper2 <= cat(lit(0, width: 1), cout2_3)
    bits0_15_cin <= lit(0, width: 1)
    hit_count_c4 <= ff_hit_count_c4_q
    ff_hit_count_c4_si <= lit(0, width: 5)
    ff_mb_idx_count_full_c5_si <= lit(0, width: 1)
    ff_inst_mb_c3_si <= lit(0, width: 1)
    ff_inst_mb_c3_2_si <= lit(0, width: 1)
    ff_mb_inst_vld_c3_si <= lit(0, width: 1)
    ff_mb_inst_vld_c3_1_si <= lit(0, width: 1)
    ff_mb_inst_vld_c3_2_si <= lit(0, width: 1)
    ff_mb_rewrite_en_c4_si <= lit(0, width: 1)
    ff_mb_rewrite_en_c5_si <= lit(0, width: 1)
    ff_mb_rewrite_en_c6_si <= lit(0, width: 1)
    ff_mb_rewrite_en_c7_si <= lit(0, width: 1)
    ff_mb_rewrite_en_c8_si <= lit(0, width: 1)
    ff_mbdata_wr_en_c4_si <= lit(0, width: 1)
    ff_mbdata_wr_en_c5_si <= lit(0, width: 1)
    ff_mbdata_wr_en_c6_si <= lit(0, width: 1)
    ff_mbdata_wr_en_c7_si <= lit(0, width: 1)
    ff_mbdata_wr_en_c8_si <= lit(0, width: 1)
    enc_tag_wr_wl_c3 <= ff_enc_tag_wr_wl_c3_q
    ff_enc_tag_wr_wl_c3_si <= lit(0, width: 4)
    enc_data_wr_wl_c3 <= mux_enc_data_wr_wl_c3_dout
    mux_enc_data_wr_wl_c3_sel2 <= (~mbdata_wr_en_c3)
    enc_data_wr_wl_c4 <= ff_enc_data_wr_wl_c4_q
    ff_enc_data_wr_wl_c4_si <= lit(0, width: 4)
    enc_data_wr_wl_c5 <= ff_enc_data_wr_wl_c5_q
    ff_enc_data_wr_wl_c5_si <= lit(0, width: 4)
    enc_data_wr_wl_c6 <= ff_enc_data_wr_wl_c6_q
    ff_enc_data_wr_wl_c6_si <= lit(0, width: 4)
    enc_data_wr_wl_c7 <= ff_enc_data_wr_wl_c7_q
    ff_enc_data_wr_wl_c7_si <= lit(0, width: 4)
    enc_data_wr_wl_c8 <= ff_enc_data_wr_wl_c8_q
    ff_enc_data_wr_wl_c8_si <= lit(0, width: 4)
    enc_data_wr_wl_c9 <= ff_enc_data_wr_wl_c9_q
    ff_enc_data_wr_wl_c9_si <= lit(0, width: 4)
    ff_mbf_dep_c3_si <= lit(0, width: 1)
    ff_dep_inst_c3_si <= lit(0, width: 1)
    ff_tecc_c3_si <= lit(0, width: 1)
    ff_mbf_dep_c4_si <= lit(0, width: 1)
    ff_mbf_dep_c5_si <= lit(0, width: 1)
    ff_mbf_dep_c6_si <= lit(0, width: 1)
    ff_mbf_dep_c7_si <= lit(0, width: 1)
    ff_mbf_dep_c8_si <= lit(0, width: 1)
    ff_mbctl_mark_evict_tmp_c3_si <= lit(0, width: 1)
    ff_evict_vld_unqual_c3_si <= lit(0, width: 1)
    ff_decdp_wr64_inst_c3_si <= lit(0, width: 1)
    ff_decdp_ld64_inst_c3_si <= lit(0, width: 1)
    ff_ld64_inst_c4_si <= lit(0, width: 1)
    ff_ld64_inst_c5_si <= lit(0, width: 1)
    ff_ld64_inst_c6_si <= lit(0, width: 1)
    ff_ld64_inst_c7_si <= lit(0, width: 1)
    ff_dram_rdy_c4_si <= lit(0, width: 1)
    ff_dram_rdy_c5_si <= lit(0, width: 1)
    ff_dram_rdy_c6_si <= lit(0, width: 1)
    ff_dram_rdy_c7_si <= lit(0, width: 1)
    ff_dram_rdy_c8_si <= lit(0, width: 1)
    ff_evict_par_err_c3_si <= lit(0, width: 1)
    ff_evict_par_err_c4_si <= lit(0, width: 1)
    ff_evict_par_err_c5_si <= lit(0, width: 1)
    ff_evict_par_err_c6_si <= lit(0, width: 1)
    ff_evict_par_err_c7_si <= lit(0, width: 1)
    ff_mbctl_evict_c8_si <= lit(0, width: 1)
    ff_buffer_miss_vld_c3_si <= lit(0, width: 1)
    ff_rdma_reg_vld_c3_si <= lit(0, width: 1)
    ff_rdma_comp_rdy_c4_si <= lit(0, width: 1)
    ff_rdma_comp_rdy_c5_si <= lit(0, width: 1)
    ff_rdma_comp_rdy_c6_si <= lit(0, width: 1)
    ff_rdma_comp_rdy_c7_si <= lit(0, width: 1)
    ff_rdma_comp_rdy_c8_si <= lit(0, width: 1)
    ff_mbctl_tecc_c4_si <= lit(0, width: 1)
    ff_mbctl_tecc_c5_si <= lit(0, width: 1)
    ff_mbctl_tecc_c6_si <= lit(0, width: 1)
    ff_mbctl_tecc_c7_si <= lit(0, width: 1)
    ff_mbctl_tecc_c8_si <= lit(0, width: 1)
    mb_write_ptr_c3 <= ff_mb_write_ptr_c3_q
    ff_mb_write_ptr_c3_si <= lit(0, width: 16)
    mb_entry_c3 <= ff_mb_entry_c3_q
    ff_mb_entry_c3_si <= lit(0, width: 4)
    mb_entry_c3_1 <= ff_mb_entry_c3_1_q
    ff_mb_entry_c3_1_si <= lit(0, width: 4)
    mb_valid <= ff_valid_bit_q
    ff_valid_bit_si <= lit(0, width: 16)
    mb_rdma <= ff_rdma_bit_q
    ff_rdma_bit_si <= lit(0, width: 16)
    mb_bis <= ff_bis_bit_q
    ff_bis_bit_si <= lit(0, width: 16)
    mb_dram_ready <= ff_dram_ready_bit_q
    ff_dram_ready_bit_si <= lit(0, width: 16)
    mb_young <= ff_young_bit_q
    ff_young_bit_si <= lit(0, width: 16)
    ff_next_link0_en <= next_link_wr_en_c3[0]
    next_link_entry0 <= ff_next_link0_q
    ff_next_link0_si <= lit(0, width: 4)
    ff_next_link1_en <= next_link_wr_en_c3[1]
    next_link_entry1 <= ff_next_link1_q
    ff_next_link1_si <= lit(0, width: 4)
    ff_next_link2_en <= next_link_wr_en_c3[2]
    next_link_entry2 <= ff_next_link2_q
    ff_next_link2_si <= lit(0, width: 4)
    ff_next_link3_en <= next_link_wr_en_c3[3]
    next_link_entry3 <= ff_next_link3_q
    ff_next_link3_si <= lit(0, width: 4)
    ff_next_link4_en <= next_link_wr_en_c3[4]
    next_link_entry4 <= ff_next_link4_q
    ff_next_link4_si <= lit(0, width: 4)
    ff_next_link5_en <= next_link_wr_en_c3[5]
    next_link_entry5 <= ff_next_link5_q
    ff_next_link5_si <= lit(0, width: 4)
    ff_next_link6_en <= next_link_wr_en_c3[6]
    next_link_entry6 <= ff_next_link6_q
    ff_next_link6_si <= lit(0, width: 4)
    ff_next_link7_en <= next_link_wr_en_c3[7]
    next_link_entry7 <= ff_next_link7_q
    ff_next_link7_si <= lit(0, width: 4)
    ff_next_link8_en <= next_link_wr_en_c3[8]
    next_link_entry8 <= ff_next_link8_q
    ff_next_link8_si <= lit(0, width: 4)
    ff_next_link9_en <= next_link_wr_en_c3[9]
    next_link_entry9 <= ff_next_link9_q
    ff_next_link9_si <= lit(0, width: 4)
    ff_next_link10_en <= next_link_wr_en_c3[10]
    next_link_entry10 <= ff_next_link10_q
    ff_next_link10_si <= lit(0, width: 4)
    ff_next_link11_en <= next_link_wr_en_c3[11]
    next_link_entry11 <= ff_next_link11_q
    ff_next_link11_si <= lit(0, width: 4)
    ff_next_link12_en <= next_link_wr_en_c3[12]
    next_link_entry12 <= ff_next_link12_q
    ff_next_link12_si <= lit(0, width: 4)
    ff_next_link13_en <= next_link_wr_en_c3[13]
    next_link_entry13 <= ff_next_link13_q
    ff_next_link13_si <= lit(0, width: 4)
    ff_next_link14_en <= next_link_wr_en_c3[14]
    next_link_entry14 <= ff_next_link14_q
    ff_next_link14_si <= lit(0, width: 4)
    ff_next_link15_en <= next_link_wr_en_c3[15]
    next_link_entry15 <= ff_next_link15_q
    ff_next_link15_si <= lit(0, width: 4)
    ff_inst_mb_c4_si <= lit(0, width: 1)
    ff_inst_mb_c5_si <= lit(0, width: 1)
    ff_inst_mb_c6_si <= lit(0, width: 1)
    ff_inst_mb_c7_si <= lit(0, width: 1)
    ff_inst_mb_c8_si <= lit(0, width: 1)
    ff_inst_mb_c9_si <= lit(0, width: 1)
    enc_data_wr_wl_c7_1 <= ff_enc_data_wr_wl_c7_1_q
    ff_enc_data_wr_wl_c7_1_si <= lit(0, width: 4)
    mbctl_ctrue_rdy_entry <= mux_ctrue_entry_dout
    mux_ctrue_entry_sel1 <= (~inst_mb_c9)
    ff_cas1_hit_c9_si <= lit(0, width: 1)
    ff_uncorr_err_c9_si <= lit(0, width: 1)
    mb_ctrue <= ff_ctrue_bit_q
    ff_ctrue_bit_si <= lit(0, width: 16)
    mbf_insert_mbid_c4 <= ff_mbf_insert_mbid_c4_q
    ff_mbf_insert_mbid_c4_si <= lit(0, width: 4)
    ff_mbf_insert_c4_si <= lit(0, width: 1)
    ff_mbctl_hit_c3_si <= lit(0, width: 1)
    ff_mbctl_arbctl_hit_c3_si <= lit(0, width: 1)
    ff_mbctl_hit_c4_si <= lit(0, width: 1)
    ff_mbctl_fbctl_next_vld_c4_si <= lit(0, width: 1)
    ff_mbf_delete_c4_si <= lit(0, width: 1)
    nextlink_id0123 <= mux_nextlink_0123_dout
    mux_nextlink_0123_sel0 <= dec_mb_entry_c3_0_0
    mux_nextlink_0123_sel1 <= dec_mb_entry_c3_1_1
    mux_nextlink_0123_sel2 <= dec_mb_entry_c3_2_2
    nextlink_id4567 <= mux_nextlink_4567_dout
    mux_nextlink_4567_sel0 <= dec_mb_entry_c3_4_4
    mux_nextlink_4567_sel1 <= dec_mb_entry_c3_5_5
    mux_nextlink_4567_sel2 <= dec_mb_entry_c3_6_6
    nextlink_id89ab <= mux_nextlink_89ab_dout
    mux_nextlink_89ab_sel0 <= dec_mb_entry_c3_8_8
    mux_nextlink_89ab_sel1 <= dec_mb_entry_c3_9_9
    mux_nextlink_89ab_sel2 <= dec_mb_entry_c3_10_10
    nextlink_idcdef <= mux_nextlink_cdef_dout
    mux_nextlink_cdef_sel0 <= dec_mb_entry_c3_12_12
    mux_nextlink_cdef_sel1 <= dec_mb_entry_c3_13_13
    mux_nextlink_cdef_sel2 <= dec_mb_entry_c3_14_14
    mbctl_next_link_c3 <= mux_next_link_c3_dout
    mbctl_fbctl_next_link_c4 <= ff_mbctl_fbctl_next_link_c4_q
    ff_mbctl_fbctl_next_link_c4_si <= lit(0, width: 4)
    mb_data_vld <= ff_mb_data_vld_q
    ff_mb_data_vld_si <= lit(0, width: 16)
    mb_evict_ready <= ff_mb_evict_ready_q
    ff_mb_evict_ready_si <= lit(0, width: 16)
    mb_tecc_ready <= ff_mb_tecc_ready_q
    ff_mb_tecc_ready_si <= lit(0, width: 16)
    ff_ready_miss_r2_si <= lit(0, width: 1)
    ld_mbid_r2 <= ff_fbf_enc_ld_mbid_r1_q
    ff_fbf_enc_ld_mbid_r1_si <= lit(0, width: 4)
    ff_fbf_st_or_dep_rdy_c5_si <= lit(0, width: 1)
    dep_mbid_c5 <= ff_fbf_enc_dep_mbid_c5_q
    ff_fbf_enc_dep_mbid_c5_si <= lit(0, width: 4)
    ff_decdp_cas1_inst_c2_si <= lit(0, width: 1)
    ff_l2_bypass_mode_on_d1_si <= lit(0, width: 1)
    ff_fbctl_match_c3_si <= lit(0, width: 1)
    ff_fbctl_stinst_match_c3_si <= lit(0, width: 1)
    ff_mb_inval_inst_c3_si <= lit(0, width: 1)
    ff_mb_dep_rdy_en_c4_si <= lit(0, width: 1)
    ff_wbb_dep_rdy_en_d1_si <= lit(0, width: 1)
    wbb_dep_mbid_d1 <= ff_dep_mbid_d1_q
    ff_dep_mbid_d1_si <= lit(0, width: 4)
    ff_rdmatb_dep_rdy_en_d1_si <= lit(0, width: 1)
    rdmat_dep_mbid_d1 <= ff_dep_rdmat_mbid_d1_q
    ff_dep_rdmat_mbid_d1_si <= lit(0, width: 4)
    ff_set_mbid_vld_si <= lit(0, width: 1)
    ff_mbid_vld_si <= lit(0, width: 1)
    csr_mbid <= ff_mbid_q
    ff_mbid_si <= lit(0, width: 4)
    mb_l2_ready <= ff_mb_l2_ready_q
    ff_mb_l2_ready_si <= lit(0, width: 16)
    ff_l2_pick_d1_si <= lit(0, width: 1)
    ff_l2_wait_si <= lit(0, width: 1)
    ff_read_reg_ctrue_in_si <= lit(0, width: 1)
    ff_dram_sctag_rd_ack_d1_si <= lit(0, width: 1)
    ff_mbctl_fbctl_dram_pick_si <= lit(0, width: 1)
    ff_dram_pick_si <= lit(0, width: 1)
    ff_dram_pick_2_si <= lit(0, width: 1)
    ff_dram_pick_d1_si <= lit(0, width: 1)
    ff_dram_pick_d2_si <= lit(0, width: 1)
    ff_dummy_req_d2_si <= lit(0, width: 1)
    ff_dram_ack_pend_state_si <= lit(0, width: 1)
    ff_evict_vld_c4_si <= lit(0, width: 1)
    ff_way0_en <= dec_wr_wl_c4_0_0
    way0 <= ff_way0_q
    ff_way0_si <= lit(0, width: 4)
    ff_way1_en <= dec_wr_wl_c4_1_1
    way1 <= ff_way1_q
    ff_way1_si <= lit(0, width: 4)
    ff_way2_en <= dec_wr_wl_c4_2_2
    way2 <= ff_way2_q
    ff_way2_si <= lit(0, width: 4)
    ff_way3_en <= dec_wr_wl_c4_3_3
    way3 <= ff_way3_q
    ff_way3_si <= lit(0, width: 4)
    ff_way4_en <= dec_wr_wl_c4_4_4
    way4 <= ff_way4_q
    ff_way4_si <= lit(0, width: 4)
    ff_way5_en <= dec_wr_wl_c4_5_5
    way5 <= ff_way5_q
    ff_way5_si <= lit(0, width: 4)
    ff_way6_en <= dec_wr_wl_c4_6_6
    way6 <= ff_way6_q
    ff_way6_si <= lit(0, width: 4)
    ff_way7_en <= dec_wr_wl_c4_7_7
    way7 <= ff_way7_q
    ff_way7_si <= lit(0, width: 4)
    ff_way8_en <= dec_wr_wl_c4_8_8
    way8 <= ff_way8_q
    ff_way8_si <= lit(0, width: 4)
    ff_way9_en <= dec_wr_wl_c4_9_9
    way9 <= ff_way9_q
    ff_way9_si <= lit(0, width: 4)
    ff_way10_en <= dec_wr_wl_c4_10_10
    way10 <= ff_way10_q
    ff_way10_si <= lit(0, width: 4)
    ff_way11_en <= dec_wr_wl_c4_11_11
    way11 <= ff_way11_q
    ff_way11_si <= lit(0, width: 4)
    ff_way12_en <= dec_wr_wl_c4_12_12
    way12 <= ff_way12_q
    ff_way12_si <= lit(0, width: 4)
    ff_way13_en <= dec_wr_wl_c4_13_13
    way13 <= ff_way13_q
    ff_way13_si <= lit(0, width: 4)
    ff_way14_en <= dec_wr_wl_c4_14_14
    way14 <= ff_way14_q
    ff_way14_si <= lit(0, width: 4)
    ff_way15_en <= dec_wr_wl_c4_15_15
    way15 <= ff_way15_q
    ff_way15_si <= lit(0, width: 4)
    mb_way_vld <= ff_mb_way_vld_q
    ff_mb_way_vld_si <= lit(0, width: 16)
    ff_fbid0_en <= dec_dram_pick_d2[0]
    fbid0 <= ff_fbid0_q
    ff_fbid0_si <= lit(0, width: 3)
    ff_fbid1_en <= dec_dram_pick_d2[1]
    fbid1 <= ff_fbid1_q
    ff_fbid1_si <= lit(0, width: 3)
    ff_fbid2_en <= dec_dram_pick_d2[2]
    fbid2 <= ff_fbid2_q
    ff_fbid2_si <= lit(0, width: 3)
    ff_fbid3_en <= dec_dram_pick_d2[3]
    fbid3 <= ff_fbid3_q
    ff_fbid3_si <= lit(0, width: 3)
    ff_fbid4_en <= dec_dram_pick_d2[4]
    fbid4 <= ff_fbid4_q
    ff_fbid4_si <= lit(0, width: 3)
    ff_fbid5_en <= dec_dram_pick_d2[5]
    fbid5 <= ff_fbid5_q
    ff_fbid5_si <= lit(0, width: 3)
    ff_fbid6_en <= dec_dram_pick_d2[6]
    fbid6 <= ff_fbid6_q
    ff_fbid6_si <= lit(0, width: 3)
    ff_fbid7_en <= dec_dram_pick_d2[7]
    fbid7 <= ff_fbid7_q
    ff_fbid7_si <= lit(0, width: 3)
    ff_fbid8_en <= dec_dram_pick_d2[8]
    fbid8 <= ff_fbid8_q
    ff_fbid8_si <= lit(0, width: 3)
    ff_fbid9_en <= dec_dram_pick_d2[9]
    fbid9 <= ff_fbid9_q
    ff_fbid9_si <= lit(0, width: 3)
    ff_fbid10_en <= dec_dram_pick_d2[10]
    fbid10 <= ff_fbid10_q
    ff_fbid10_si <= lit(0, width: 3)
    ff_fbid11_en <= dec_dram_pick_d2[11]
    fbid11 <= ff_fbid11_q
    ff_fbid11_si <= lit(0, width: 3)
    ff_fbid12_en <= dec_dram_pick_d2[12]
    fbid12 <= ff_fbid12_q
    ff_fbid12_si <= lit(0, width: 3)
    ff_fbid13_en <= dec_dram_pick_d2[13]
    fbid13 <= ff_fbid13_q
    ff_fbid13_si <= lit(0, width: 3)
    ff_fbid14_en <= dec_dram_pick_d2[14]
    fbid14 <= ff_fbid14_q
    ff_fbid14_si <= lit(0, width: 3)
    ff_fbid15_en <= dec_dram_pick_d2[15]
    fbid15 <= ff_fbid15_q
    ff_fbid15_si <= lit(0, width: 3)
    mb_fbid_vld <= ff_mb_fbid_vld_q
    ff_mb_fbid_vld_si <= lit(0, width: 16)
    ff_mbctl_fbctl_way_fbid_vld_si <= lit(0, width: 1)
    ff_fbsel_0to3_d1_si <= lit(0, width: 1)
    ff_fbsel_4to7_d1_si <= lit(0, width: 1)
    ff_fbsel_8tob_d1_si <= lit(0, width: 1)
    ff_fbsel_ctof_d1_si <= lit(0, width: 1)
    way0123 <= mux_way_0123_dout
    mux_way_0123_sel0 <= mb_way_fb_vld_tmp_0_0
    mux_way_0123_sel1 <= mb_way_fb_vld_tmp_1_1
    mux_way_0123_sel2 <= mb_way_fb_vld_tmp_2_2
    way4567 <= mux_way_4567_dout
    mux_way_4567_sel0 <= mb_way_fb_vld_tmp_4_4
    mux_way_4567_sel1 <= mb_way_fb_vld_tmp_5_5
    mux_way_4567_sel2 <= mb_way_fb_vld_tmp_6_6
    way89ab <= mux_way_89ab_dout
    mux_way_89ab_sel0 <= mb_way_fb_vld_tmp_8_8
    mux_way_89ab_sel1 <= mb_way_fb_vld_tmp_9_9
    mux_way_89ab_sel2 <= mb_way_fb_vld_tmp_10_10
    waycdef <= mux_way_cdef_dout
    mux_way_cdef_sel0 <= mb_way_fb_vld_tmp_12_12
    mux_way_cdef_sel1 <= mb_way_fb_vld_tmp_13_13
    mux_way_cdef_sel2 <= mb_way_fb_vld_tmp_14_14
    way0123_d1 <= ff_mbctl_fbctl_way_0123_q
    ff_mbctl_fbctl_way_0123_si <= lit(0, width: 4)
    way4567_d1 <= ff_mbctl_fbctl_way_4567_q
    ff_mbctl_fbctl_way_4567_si <= lit(0, width: 4)
    way89ab_d1 <= ff_mbctl_fbctl_way_89ab_q
    ff_mbctl_fbctl_way_89ab_si <= lit(0, width: 4)
    waycdef_d1 <= ff_mbctl_fbctl_way_cdef_q
    ff_mbctl_fbctl_way_cdef_si <= lit(0, width: 4)
    mbctl_fbctl_way <= mux_way_prev_dout
    fbid0123 <= mux_fbid_0123_dout
    mux_fbid_0123_sel0 <= mb_way_fb_vld_tmp_0_0
    mux_fbid_0123_sel1 <= mb_way_fb_vld_tmp_1_1
    mux_fbid_0123_sel2 <= mb_way_fb_vld_tmp_2_2
    fbid4567 <= mux_fbid_4567_dout
    mux_fbid_4567_sel0 <= mb_way_fb_vld_tmp_4_4
    mux_fbid_4567_sel1 <= mb_way_fb_vld_tmp_5_5
    mux_fbid_4567_sel2 <= mb_way_fb_vld_tmp_6_6
    fbid89ab <= mux_fbid_89ab_dout
    mux_fbid_89ab_sel0 <= mb_way_fb_vld_tmp_8_8
    mux_fbid_89ab_sel1 <= mb_way_fb_vld_tmp_9_9
    mux_fbid_89ab_sel2 <= mb_way_fb_vld_tmp_10_10
    fbidcdef <= mux_fbid_cdef_dout
    mux_fbid_cdef_sel0 <= mb_way_fb_vld_tmp_12_12
    mux_fbid_cdef_sel1 <= mb_way_fb_vld_tmp_13_13
    mux_fbid_cdef_sel2 <= mb_way_fb_vld_tmp_14_14
    fbid0123_d1 <= ff_mbctl_fbctl_fbid_0123_q
    ff_mbctl_fbctl_fbid_0123_si <= lit(0, width: 3)
    fbid4567_d1 <= ff_mbctl_fbctl_fbid_4567_q
    ff_mbctl_fbctl_fbid_4567_si <= lit(0, width: 3)
    fbid89ab_d1 <= ff_mbctl_fbctl_fbid_89ab_q
    ff_mbctl_fbctl_fbid_89ab_si <= lit(0, width: 3)
    fbidcdef_d1 <= ff_mbctl_fbctl_fbid_cdef_q
    ff_mbctl_fbctl_fbid_cdef_si <= lit(0, width: 3)
    mbctl_fbctl_fbid <= mux_fbid_dout
    mb_corr_err <= ff_mb_corr_err_q
    ff_mb_corr_err_si <= lit(0, width: 16)
    mb_uncorr_err <= ff_mb_uncorr_err_q
    ff_mb_uncorr_err_si <= lit(0, width: 16)
    ff_mbctl_corr_err_c2_si <= lit(0, width: 1)
    ff_mbctl_uncorr_err_c2_si <= lit(0, width: 1)
    mb_l2_ready_qual <= ff_mb_l2_ready_qual_q
    ff_mb_l2_ready_qual_si <= lit(0, width: 16)
    ff_dram_pick_1_si <= lit(0, width: 1)
    ff_dram_pick_2_l_din <= (~dram_pick_prev)
    ff_dram_pick_2_l_si <= lit(0, width: 1)
    mb_read_pick_vec <= mux_mb_read_pick_vec_dout
    dram_pick_state_prev <= mux_dram_st_dout
    mux_dram_st_in0 <= lit(1, width: 4)
    dram_pick_state <= ff_dram_state_q
    ff_dram_state_si <= lit(0, width: 4)
    dram_pick_state_prev_quad0 <= mux_dram_st_quad0_dout
    mux_dram_st_quad0_in0 <= lit(1, width: 4)
    dram_pick_state_quad0 <= ff_dram_state_quad0_q
    ff_dram_state_quad0_si <= lit(0, width: 4)
    dram_pick_state_prev_quad1 <= mux_dram_st_quad1_dout
    mux_dram_st_quad1_in0 <= lit(1, width: 4)
    dram_pick_state_quad1 <= ff_dram_state_quad1_q
    ff_dram_state_quad1_si <= lit(0, width: 4)
    dram_pick_state_prev_quad2 <= mux_dram_st_quad2_dout
    mux_dram_st_quad2_in0 <= lit(1, width: 4)
    dram_pick_state_quad2 <= ff_dram_state_quad2_q
    ff_dram_state_quad2_si <= lit(0, width: 4)
    dram_pick_state_prev_quad3 <= mux_dram_st_quad3_dout
    mux_dram_st_quad3_in0 <= lit(1, width: 4)
    dram_pick_state_quad3 <= ff_dram_state_quad3_q
    ff_dram_state_quad3_si <= lit(0, width: 4)
    l2_pick_state_prev <= mux_l2_st_dout
    mux_l2_st_in0 <= lit(1, width: 4)
    l2_pick_state <= ff_l2_state_q
    ff_l2_state_si <= lit(0, width: 4)
    l2_pick_state_prev_quad0 <= mux_l2_st_quad0_dout
    mux_l2_st_quad0_in0 <= lit(1, width: 4)
    l2_pick_state_quad0 <= ff_l2_state_quad0_q
    ff_l2_state_quad0_si <= lit(0, width: 4)
    l2_pick_state_prev_quad1 <= mux_l2_st_quad1_dout
    mux_l2_st_quad1_in0 <= lit(1, width: 4)
    l2_pick_state_quad1 <= ff_l2_state_quad1_q
    ff_l2_state_quad1_si <= lit(0, width: 4)
    l2_pick_state_prev_quad2 <= mux_l2_st_quad2_dout
    mux_l2_st_quad2_in0 <= lit(1, width: 4)
    l2_pick_state_quad2 <= ff_l2_state_quad2_q
    ff_l2_state_quad2_si <= lit(0, width: 4)
    l2_pick_state_prev_quad3 <= mux_l2_st_quad3_dout
    mux_l2_st_quad3_in0 <= lit(1, width: 4)
    l2_pick_state_quad3 <= ff_l2_state_quad3_q
    ff_l2_state_quad3_si <= lit(0, width: 4)
    pick_state <= mux_pick_state_dout
    mux_pick_state_sel0 <= (~dram_pick)
    pick_state_quad0 <= mux_pick_state_quad0_dout
    mux_pick_state_quad0_sel0 <= (~dram_pick)
    pick_state_quad1 <= mux_pick_state_quad1_dout
    mux_pick_state_quad1_sel0 <= (~dram_pick)
    pick_state_quad2 <= mux_pick_state_quad2_dout
    mux_pick_state_quad2_sel0 <= (~dram_pick)
    pick_state_quad3 <= mux_pick_state_quad3_dout
    mux_pick_state_quad3_sel0 <= (~dram_pick)
    picker_out_d1 <= ff_picker_out_d1_q
    ff_picker_out_d1_si <= lit(0, width: 16)
    picker_out_d2 <= ff_picker_out_d2_q
    ff_picker_out_d2_si <= lit(0, width: 16)
    mb_write_ptr_c2_0_0 <= (~mb_valid_ifin[0])
    mb_write_ptr_c2_1_1 <= ((~mb_valid_ifin[1]) & mb_valid_ifin[0])
    mb_write_ptr_c2_2_2 <= ((~mb_valid_ifin[2]) & reduce_and(mb_valid_ifin[1..0]))
    mb_write_ptr_c2_3_3 <= ((~mb_valid_ifin[3]) & reduce_and(mb_valid_ifin[2..0]))
    mb_write_ptr_c2_4_4 <= ((~mb_valid_ifin[4]) & reduce_and(mb_valid_ifin[3..0]))
    mb_write_ptr_c2_5_5 <= ((~mb_valid_ifin[5]) & reduce_and(mb_valid_ifin[4..0]))
    mb_write_ptr_c2_6_6 <= ((~mb_valid_ifin[6]) & reduce_and(mb_valid_ifin[5..0]))
    mb_write_ptr_c2_7_7 <= ((~mb_valid_ifin[7]) & reduce_and(mb_valid_ifin[6..0]))
    mb_write_ptr_c2_8_8 <= ((~mb_valid_ifin[8]) & reduce_and(mb_valid_ifin[7..0]))
    mb_write_ptr_c2_9_9 <= ((~mb_valid_ifin[9]) & reduce_and(mb_valid_ifin[8..0]))
    mb_write_ptr_c2_10_10 <= ((~mb_valid_ifin[10]) & reduce_and(mb_valid_ifin[9..0]))
    mb_write_ptr_c2_11_11 <= ((~mb_valid_ifin[11]) & reduce_and(mb_valid_ifin[10..0]))
    mb_write_ptr_c2_12_12 <= ((~mb_valid_ifin[12]) & reduce_and(mb_valid_ifin[11..0]))
    mb_write_ptr_c2_13_13 <= ((~mb_valid_ifin[13]) & reduce_and(mb_valid_ifin[12..0]))
    mb_write_ptr_c2_14_14 <= ((~mb_valid_ifin[14]) & reduce_and(mb_valid_ifin[13..0]))
    mb_write_ptr_c2_15_15 <= ((~mb_valid_ifin[15]) & reduce_and(mb_valid_ifin[14..0]))
    mb_write_ptr_c2 <= cat(
      mb_write_ptr_c2_15_15, mb_write_ptr_c2_14_14, mb_write_ptr_c2_13_13, mb_write_ptr_c2_12_12,
      mb_write_ptr_c2_11_11, mb_write_ptr_c2_10_10, mb_write_ptr_c2_9_9, mb_write_ptr_c2_8_8,
      mb_write_ptr_c2_7_7, mb_write_ptr_c2_6_6, mb_write_ptr_c2_5_5, mb_write_ptr_c2_4_4,
      mb_write_ptr_c2_3_3, mb_write_ptr_c2_2_2, mb_write_ptr_c2_1_1, mb_write_ptr_c2_0_0
    )
    dec_mb_entry_c2_0_0 <= (inst_mb_entry_c2 == lit(0, width: 4))
    dec_mb_entry_c2_1_1 <= (inst_mb_entry_c2 == lit(1, width: 4))
    dec_mb_entry_c2_2_2 <= (inst_mb_entry_c2 == lit(2, width: 4))
    dec_mb_entry_c2_3_3 <= (inst_mb_entry_c2 == lit(3, width: 4))
    dec_mb_entry_c2_4_4 <= (inst_mb_entry_c2 == lit(4, width: 4))
    dec_mb_entry_c2_5_5 <= (inst_mb_entry_c2 == lit(5, width: 4))
    dec_mb_entry_c2_6_6 <= (inst_mb_entry_c2 == lit(6, width: 4))
    dec_mb_entry_c2_7_7 <= (inst_mb_entry_c2 == lit(7, width: 4))
    dec_mb_entry_c2_8_8 <= (inst_mb_entry_c2 == lit(8, width: 4))
    dec_mb_entry_c2_9_9 <= (inst_mb_entry_c2 == lit(9, width: 4))
    dec_mb_entry_c2_10_10 <= (inst_mb_entry_c2 == lit(10, width: 4))
    dec_mb_entry_c2_11_11 <= (inst_mb_entry_c2 == lit(11, width: 4))
    dec_mb_entry_c2_12_12 <= (inst_mb_entry_c2 == lit(12, width: 4))
    dec_mb_entry_c2_13_13 <= (inst_mb_entry_c2 == lit(13, width: 4))
    dec_mb_entry_c2_14_14 <= (inst_mb_entry_c2 == lit(14, width: 4))
    dec_mb_entry_c2_15_15 <= (inst_mb_entry_c2 == lit(15, width: 4))
    dec_mb_entry_c2 <= cat(
      dec_mb_entry_c2_15_15, dec_mb_entry_c2_14_14, dec_mb_entry_c2_13_13, dec_mb_entry_c2_12_12,
      dec_mb_entry_c2_11_11, dec_mb_entry_c2_10_10, dec_mb_entry_c2_9_9, dec_mb_entry_c2_8_8,
      dec_mb_entry_c2_7_7, dec_mb_entry_c2_6_6, dec_mb_entry_c2_5_5, dec_mb_entry_c2_4_4,
      dec_mb_entry_c2_3_3, dec_mb_entry_c2_2_2, dec_mb_entry_c2_1_1, dec_mb_entry_c2_0_0
    )
    _enc_tag_wr_wl_c2_0_0_16 = ((((mb_write_ptr_c2_1_1 | mb_write_ptr_c2_3_3) | mb_write_ptr_c2_5_5) | mb_write_ptr_c2_7_7) | mb_write_ptr_c2_9_9)
    enc_tag_wr_wl_c2_0_0 <= (((_enc_tag_wr_wl_c2_0_0_16 | mb_write_ptr_c2_11_11) | mb_write_ptr_c2_13_13) | mb_write_ptr_c2_15_15)
    _enc_tag_wr_wl_c2_1_1_17 = ((((mb_write_ptr_c2_2_2 | mb_write_ptr_c2_3_3) | mb_write_ptr_c2_6_6) | mb_write_ptr_c2_7_7) | mb_write_ptr_c2_10_10)
    enc_tag_wr_wl_c2_1_1 <= (((_enc_tag_wr_wl_c2_1_1_17 | mb_write_ptr_c2_11_11) | mb_write_ptr_c2_14_14) | mb_write_ptr_c2_15_15)
    _enc_tag_wr_wl_c2_2_2_18 = ((((mb_write_ptr_c2_4_4 | mb_write_ptr_c2_5_5) | mb_write_ptr_c2_6_6) | mb_write_ptr_c2_7_7) | mb_write_ptr_c2_12_12)
    enc_tag_wr_wl_c2_2_2 <= (((_enc_tag_wr_wl_c2_2_2_18 | mb_write_ptr_c2_13_13) | mb_write_ptr_c2_14_14) | mb_write_ptr_c2_15_15)
    _enc_tag_wr_wl_c2_3_3_19 = ((((mb_write_ptr_c2_8_8 | mb_write_ptr_c2_9_9) | mb_write_ptr_c2_10_10) | mb_write_ptr_c2_11_11) | mb_write_ptr_c2_12_12)
    enc_tag_wr_wl_c2_3_3 <= (((_enc_tag_wr_wl_c2_3_3_19 | mb_write_ptr_c2_13_13) | mb_write_ptr_c2_14_14) | mb_write_ptr_c2_15_15)
    enc_tag_wr_wl_c2 <= cat(enc_tag_wr_wl_c2_3_3, enc_tag_wr_wl_c2_2_2, enc_tag_wr_wl_c2_1_1, enc_tag_wr_wl_c2_0_0)
    dec_low_insert_ptr_0_0 <= (enc_data_wr_wl_c8[1..0] == lit(0, width: 2))
    dec_low_insert_ptr_1_1 <= (enc_data_wr_wl_c8[1..0] == lit(1, width: 2))
    dec_low_insert_ptr_2_2 <= (enc_data_wr_wl_c8[1..0] == lit(2, width: 2))
    dec_low_insert_ptr_3_3 <= (enc_data_wr_wl_c8[1..0] == lit(3, width: 2))
    dec_low_insert_ptr <= cat(
      dec_low_insert_ptr_3_3, dec_low_insert_ptr_2_2, dec_low_insert_ptr_1_1, dec_low_insert_ptr_0_0
    )
    dec_hi_insert_ptr_0_0 <= (enc_data_wr_wl_c8[3..2] == lit(0, width: 2))
    dec_hi_insert_ptr_1_1 <= (enc_data_wr_wl_c8[3..2] == lit(1, width: 2))
    dec_hi_insert_ptr_2_2 <= (enc_data_wr_wl_c8[3..2] == lit(2, width: 2))
    dec_hi_insert_ptr_3_3 <= (enc_data_wr_wl_c8[3..2] == lit(3, width: 2))
    dec_hi_insert_ptr <= cat(dec_hi_insert_ptr_3_3, dec_hi_insert_ptr_2_2, dec_hi_insert_ptr_1_1, dec_hi_insert_ptr_0_0)
    insert_ptr_c8_0_0 <= (dec_hi_insert_ptr_0_0 & dec_low_insert_ptr_0_0)
    insert_ptr_c8_1_1 <= (dec_hi_insert_ptr_0_0 & dec_low_insert_ptr_1_1)
    insert_ptr_c8_2_2 <= (dec_hi_insert_ptr_0_0 & dec_low_insert_ptr_2_2)
    insert_ptr_c8_3_3 <= (dec_hi_insert_ptr_0_0 & dec_low_insert_ptr_3_3)
    insert_ptr_c8_4_4 <= (dec_hi_insert_ptr_1_1 & dec_low_insert_ptr_0_0)
    insert_ptr_c8_5_5 <= (dec_hi_insert_ptr_1_1 & dec_low_insert_ptr_1_1)
    insert_ptr_c8_6_6 <= (dec_hi_insert_ptr_1_1 & dec_low_insert_ptr_2_2)
    insert_ptr_c8_7_7 <= (dec_hi_insert_ptr_1_1 & dec_low_insert_ptr_3_3)
    insert_ptr_c8_8_8 <= (dec_hi_insert_ptr_2_2 & dec_low_insert_ptr_0_0)
    insert_ptr_c8_9_9 <= (dec_hi_insert_ptr_2_2 & dec_low_insert_ptr_1_1)
    insert_ptr_c8_10_10 <= (dec_hi_insert_ptr_2_2 & dec_low_insert_ptr_2_2)
    insert_ptr_c8_11_11 <= (dec_hi_insert_ptr_2_2 & dec_low_insert_ptr_3_3)
    insert_ptr_c8_12_12 <= (dec_hi_insert_ptr_3_3 & dec_low_insert_ptr_0_0)
    insert_ptr_c8_13_13 <= (dec_hi_insert_ptr_3_3 & dec_low_insert_ptr_1_1)
    insert_ptr_c8_14_14 <= (dec_hi_insert_ptr_3_3 & dec_low_insert_ptr_2_2)
    insert_ptr_c8_15_15 <= (dec_hi_insert_ptr_3_3 & dec_low_insert_ptr_3_3)
    insert_ptr_c8 <= cat(
      insert_ptr_c8_15_15, insert_ptr_c8_14_14, insert_ptr_c8_13_13, insert_ptr_c8_12_12,
      insert_ptr_c8_11_11, insert_ptr_c8_10_10, insert_ptr_c8_9_9, insert_ptr_c8_8_8,
      insert_ptr_c8_7_7, insert_ptr_c8_6_6, insert_ptr_c8_5_5, insert_ptr_c8_4_4, insert_ptr_c8_3_3,
      insert_ptr_c8_2_2, insert_ptr_c8_1_1, insert_ptr_c8_0_0
    )
    dec_mb_entry_c3_0_0 <= (mb_entry_c3_1 == lit(0, width: 4))
    dec_mb_entry_c3_1_1 <= (mb_entry_c3_1 == lit(1, width: 4))
    dec_mb_entry_c3_2_2 <= (mb_entry_c3_1 == lit(2, width: 4))
    dec_mb_entry_c3_3_3 <= (mb_entry_c3_1 == lit(3, width: 4))
    dec_mb_entry_c3_4_4 <= (mb_entry_c3_1 == lit(4, width: 4))
    dec_mb_entry_c3_5_5 <= (mb_entry_c3_1 == lit(5, width: 4))
    dec_mb_entry_c3_6_6 <= (mb_entry_c3_1 == lit(6, width: 4))
    dec_mb_entry_c3_7_7 <= (mb_entry_c3_1 == lit(7, width: 4))
    dec_mb_entry_c3_8_8 <= (mb_entry_c3_1 == lit(8, width: 4))
    dec_mb_entry_c3_9_9 <= (mb_entry_c3_1 == lit(9, width: 4))
    dec_mb_entry_c3_10_10 <= (mb_entry_c3_1 == lit(10, width: 4))
    dec_mb_entry_c3_11_11 <= (mb_entry_c3_1 == lit(11, width: 4))
    dec_mb_entry_c3_12_12 <= (mb_entry_c3_1 == lit(12, width: 4))
    dec_mb_entry_c3_13_13 <= (mb_entry_c3_1 == lit(13, width: 4))
    dec_mb_entry_c3_14_14 <= (mb_entry_c3_1 == lit(14, width: 4))
    dec_mb_entry_c3_15_15 <= (mb_entry_c3_1 == lit(15, width: 4))
    dec_mb_entry_c3 <= cat(
      dec_mb_entry_c3_15_15, dec_mb_entry_c3_14_14, dec_mb_entry_c3_13_13, dec_mb_entry_c3_12_12,
      dec_mb_entry_c3_11_11, dec_mb_entry_c3_10_10, dec_mb_entry_c3_9_9, dec_mb_entry_c3_8_8,
      dec_mb_entry_c3_7_7, dec_mb_entry_c3_6_6, dec_mb_entry_c3_5_5, dec_mb_entry_c3_4_4,
      dec_mb_entry_c3_3_3, dec_mb_entry_c3_2_2, dec_mb_entry_c3_1_1, dec_mb_entry_c3_0_0
    )
    cas_rdy_set_c9_0_0 <= ((mbctl_ctrue_rdy_entry == lit(0, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_1_1 <= ((mbctl_ctrue_rdy_entry == lit(1, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_2_2 <= ((mbctl_ctrue_rdy_entry == lit(2, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_3_3 <= ((mbctl_ctrue_rdy_entry == lit(3, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_4_4 <= ((mbctl_ctrue_rdy_entry == lit(4, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_5_5 <= ((mbctl_ctrue_rdy_entry == lit(5, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_6_6 <= ((mbctl_ctrue_rdy_entry == lit(6, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_7_7 <= ((mbctl_ctrue_rdy_entry == lit(7, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_8_8 <= ((mbctl_ctrue_rdy_entry == lit(8, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_9_9 <= ((mbctl_ctrue_rdy_entry == lit(9, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_10_10 <= ((mbctl_ctrue_rdy_entry == lit(10, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_11_11 <= ((mbctl_ctrue_rdy_entry == lit(11, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_12_12 <= ((mbctl_ctrue_rdy_entry == lit(12, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_13_13 <= ((mbctl_ctrue_rdy_entry == lit(13, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_14_14 <= ((mbctl_ctrue_rdy_entry == lit(14, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9_15_15 <= ((mbctl_ctrue_rdy_entry == lit(15, width: 4)) & cas1_hit_c9)
    cas_rdy_set_c9 <= cat(
      cas_rdy_set_c9_15_15, cas_rdy_set_c9_14_14, cas_rdy_set_c9_13_13, cas_rdy_set_c9_12_12,
      cas_rdy_set_c9_11_11, cas_rdy_set_c9_10_10, cas_rdy_set_c9_9_9, cas_rdy_set_c9_8_8,
      cas_rdy_set_c9_7_7, cas_rdy_set_c9_6_6, cas_rdy_set_c9_5_5, cas_rdy_set_c9_4_4,
      cas_rdy_set_c9_3_3, cas_rdy_set_c9_2_2, cas_rdy_set_c9_1_1, cas_rdy_set_c9_0_0
    )
    mb_miss_rdy_r2_0_0 <= ((ld_mbid_r2 == lit(0, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_1_1 <= ((ld_mbid_r2 == lit(1, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_2_2 <= ((ld_mbid_r2 == lit(2, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_3_3 <= ((ld_mbid_r2 == lit(3, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_4_4 <= ((ld_mbid_r2 == lit(4, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_5_5 <= ((ld_mbid_r2 == lit(5, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_6_6 <= ((ld_mbid_r2 == lit(6, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_7_7 <= ((ld_mbid_r2 == lit(7, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_8_8 <= ((ld_mbid_r2 == lit(8, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_9_9 <= ((ld_mbid_r2 == lit(9, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_10_10 <= ((ld_mbid_r2 == lit(10, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_11_11 <= ((ld_mbid_r2 == lit(11, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_12_12 <= ((ld_mbid_r2 == lit(12, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_13_13 <= ((ld_mbid_r2 == lit(13, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_14_14 <= ((ld_mbid_r2 == lit(14, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2_15_15 <= ((ld_mbid_r2 == lit(15, width: 4)) & ready_miss_r2)
    mb_miss_rdy_r2 <= cat(
      mb_miss_rdy_r2_15_15, mb_miss_rdy_r2_14_14, mb_miss_rdy_r2_13_13, mb_miss_rdy_r2_12_12,
      mb_miss_rdy_r2_11_11, mb_miss_rdy_r2_10_10, mb_miss_rdy_r2_9_9, mb_miss_rdy_r2_8_8,
      mb_miss_rdy_r2_7_7, mb_miss_rdy_r2_6_6, mb_miss_rdy_r2_5_5, mb_miss_rdy_r2_4_4,
      mb_miss_rdy_r2_3_3, mb_miss_rdy_r2_2_2, mb_miss_rdy_r2_1_1, mb_miss_rdy_r2_0_0
    )
    fb_dep_rdy_c5_0_0 <= ((dep_mbid_c5 == lit(0, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_1_1 <= ((dep_mbid_c5 == lit(1, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_2_2 <= ((dep_mbid_c5 == lit(2, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_3_3 <= ((dep_mbid_c5 == lit(3, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_4_4 <= ((dep_mbid_c5 == lit(4, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_5_5 <= ((dep_mbid_c5 == lit(5, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_6_6 <= ((dep_mbid_c5 == lit(6, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_7_7 <= ((dep_mbid_c5 == lit(7, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_8_8 <= ((dep_mbid_c5 == lit(8, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_9_9 <= ((dep_mbid_c5 == lit(9, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_10_10 <= ((dep_mbid_c5 == lit(10, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_11_11 <= ((dep_mbid_c5 == lit(11, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_12_12 <= ((dep_mbid_c5 == lit(12, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_13_13 <= ((dep_mbid_c5 == lit(13, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_14_14 <= ((dep_mbid_c5 == lit(14, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5_15_15 <= ((dep_mbid_c5 == lit(15, width: 4)) & st_or_dep_rdy_c5)
    fb_dep_rdy_c5 <= cat(
      fb_dep_rdy_c5_15_15, fb_dep_rdy_c5_14_14, fb_dep_rdy_c5_13_13, fb_dep_rdy_c5_12_12,
      fb_dep_rdy_c5_11_11, fb_dep_rdy_c5_10_10, fb_dep_rdy_c5_9_9, fb_dep_rdy_c5_8_8,
      fb_dep_rdy_c5_7_7, fb_dep_rdy_c5_6_6, fb_dep_rdy_c5_5_5, fb_dep_rdy_c5_4_4, fb_dep_rdy_c5_3_3,
      fb_dep_rdy_c5_2_2, fb_dep_rdy_c5_1_1, fb_dep_rdy_c5_0_0
    )
    mb_dep_rdy_c4_0_0 <= ((mbctl_fbctl_next_link_c4 == lit(0, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_1_1 <= ((mbctl_fbctl_next_link_c4 == lit(1, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_2_2 <= ((mbctl_fbctl_next_link_c4 == lit(2, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_3_3 <= ((mbctl_fbctl_next_link_c4 == lit(3, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_4_4 <= ((mbctl_fbctl_next_link_c4 == lit(4, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_5_5 <= ((mbctl_fbctl_next_link_c4 == lit(5, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_6_6 <= ((mbctl_fbctl_next_link_c4 == lit(6, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_7_7 <= ((mbctl_fbctl_next_link_c4 == lit(7, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_8_8 <= ((mbctl_fbctl_next_link_c4 == lit(8, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_9_9 <= ((mbctl_fbctl_next_link_c4 == lit(9, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_10_10 <= ((mbctl_fbctl_next_link_c4 == lit(10, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_11_11 <= ((mbctl_fbctl_next_link_c4 == lit(11, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_12_12 <= ((mbctl_fbctl_next_link_c4 == lit(12, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_13_13 <= ((mbctl_fbctl_next_link_c4 == lit(13, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_14_14 <= ((mbctl_fbctl_next_link_c4 == lit(14, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4_15_15 <= ((mbctl_fbctl_next_link_c4 == lit(15, width: 4)) & mb_dep_rdy_en_c4)
    mb_dep_rdy_c4 <= cat(
      mb_dep_rdy_c4_15_15, mb_dep_rdy_c4_14_14, mb_dep_rdy_c4_13_13, mb_dep_rdy_c4_12_12,
      mb_dep_rdy_c4_11_11, mb_dep_rdy_c4_10_10, mb_dep_rdy_c4_9_9, mb_dep_rdy_c4_8_8,
      mb_dep_rdy_c4_7_7, mb_dep_rdy_c4_6_6, mb_dep_rdy_c4_5_5, mb_dep_rdy_c4_4_4, mb_dep_rdy_c4_3_3,
      mb_dep_rdy_c4_2_2, mb_dep_rdy_c4_1_1, mb_dep_rdy_c4_0_0
    )
    wbb_dep_rdy_d1_0_0 <= ((wbb_dep_mbid_d1 == lit(0, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_1_1 <= ((wbb_dep_mbid_d1 == lit(1, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_2_2 <= ((wbb_dep_mbid_d1 == lit(2, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_3_3 <= ((wbb_dep_mbid_d1 == lit(3, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_4_4 <= ((wbb_dep_mbid_d1 == lit(4, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_5_5 <= ((wbb_dep_mbid_d1 == lit(5, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_6_6 <= ((wbb_dep_mbid_d1 == lit(6, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_7_7 <= ((wbb_dep_mbid_d1 == lit(7, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_8_8 <= ((wbb_dep_mbid_d1 == lit(8, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_9_9 <= ((wbb_dep_mbid_d1 == lit(9, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_10_10 <= ((wbb_dep_mbid_d1 == lit(10, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_11_11 <= ((wbb_dep_mbid_d1 == lit(11, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_12_12 <= ((wbb_dep_mbid_d1 == lit(12, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_13_13 <= ((wbb_dep_mbid_d1 == lit(13, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_14_14 <= ((wbb_dep_mbid_d1 == lit(14, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1_15_15 <= ((wbb_dep_mbid_d1 == lit(15, width: 4)) & wbb_dep_rdy_en_d1)
    wbb_dep_rdy_d1 <= cat(
      wbb_dep_rdy_d1_15_15, wbb_dep_rdy_d1_14_14, wbb_dep_rdy_d1_13_13, wbb_dep_rdy_d1_12_12,
      wbb_dep_rdy_d1_11_11, wbb_dep_rdy_d1_10_10, wbb_dep_rdy_d1_9_9, wbb_dep_rdy_d1_8_8,
      wbb_dep_rdy_d1_7_7, wbb_dep_rdy_d1_6_6, wbb_dep_rdy_d1_5_5, wbb_dep_rdy_d1_4_4,
      wbb_dep_rdy_d1_3_3, wbb_dep_rdy_d1_2_2, wbb_dep_rdy_d1_1_1, wbb_dep_rdy_d1_0_0
    )
    rdmat_dep_rdy_d1_0_0 <= ((rdmat_dep_mbid_d1 == lit(0, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_1_1 <= ((rdmat_dep_mbid_d1 == lit(1, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_2_2 <= ((rdmat_dep_mbid_d1 == lit(2, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_3_3 <= ((rdmat_dep_mbid_d1 == lit(3, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_4_4 <= ((rdmat_dep_mbid_d1 == lit(4, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_5_5 <= ((rdmat_dep_mbid_d1 == lit(5, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_6_6 <= ((rdmat_dep_mbid_d1 == lit(6, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_7_7 <= ((rdmat_dep_mbid_d1 == lit(7, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_8_8 <= ((rdmat_dep_mbid_d1 == lit(8, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_9_9 <= ((rdmat_dep_mbid_d1 == lit(9, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_10_10 <= ((rdmat_dep_mbid_d1 == lit(10, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_11_11 <= ((rdmat_dep_mbid_d1 == lit(11, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_12_12 <= ((rdmat_dep_mbid_d1 == lit(12, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_13_13 <= ((rdmat_dep_mbid_d1 == lit(13, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_14_14 <= ((rdmat_dep_mbid_d1 == lit(14, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1_15_15 <= ((rdmat_dep_mbid_d1 == lit(15, width: 4)) & rdmat_dep_rdy_en_d1)
    rdmat_dep_rdy_d1 <= cat(
      rdmat_dep_rdy_d1_15_15, rdmat_dep_rdy_d1_14_14, rdmat_dep_rdy_d1_13_13, rdmat_dep_rdy_d1_12_12,
      rdmat_dep_rdy_d1_11_11, rdmat_dep_rdy_d1_10_10, rdmat_dep_rdy_d1_9_9, rdmat_dep_rdy_d1_8_8,
      rdmat_dep_rdy_d1_7_7, rdmat_dep_rdy_d1_6_6, rdmat_dep_rdy_d1_5_5, rdmat_dep_rdy_d1_4_4,
      rdmat_dep_rdy_d1_3_3, rdmat_dep_rdy_d1_2_2, rdmat_dep_rdy_d1_1_1, rdmat_dep_rdy_d1_0_0
    )
    csr_inst_rdy_0_0 <= ((csr_mbid == lit(0, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_1_1 <= ((csr_mbid == lit(1, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_2_2 <= ((csr_mbid == lit(2, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_3_3 <= ((csr_mbid == lit(3, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_4_4 <= ((csr_mbid == lit(4, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_5_5 <= ((csr_mbid == lit(5, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_6_6 <= ((csr_mbid == lit(6, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_7_7 <= ((csr_mbid == lit(7, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_8_8 <= ((csr_mbid == lit(8, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_9_9 <= ((csr_mbid == lit(9, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_10_10 <= ((csr_mbid == lit(10, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_11_11 <= ((csr_mbid == lit(11, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_12_12 <= ((csr_mbid == lit(12, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_13_13 <= ((csr_mbid == lit(13, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_14_14 <= ((csr_mbid == lit(14, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy_15_15 <= ((csr_mbid == lit(15, width: 4)) & rdy_csr_inst_en)
    csr_inst_rdy <= cat(
      csr_inst_rdy_15_15, csr_inst_rdy_14_14, csr_inst_rdy_13_13, csr_inst_rdy_12_12,
      csr_inst_rdy_11_11, csr_inst_rdy_10_10, csr_inst_rdy_9_9, csr_inst_rdy_8_8, csr_inst_rdy_7_7,
      csr_inst_rdy_6_6, csr_inst_rdy_5_5, csr_inst_rdy_4_4, csr_inst_rdy_3_3, csr_inst_rdy_2_2,
      csr_inst_rdy_1_1, csr_inst_rdy_0_0
    )
    dec_wr_wl_c4_0_0 <= ((enc_data_wr_wl_c4 == lit(0, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_1_1 <= ((enc_data_wr_wl_c4 == lit(1, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_2_2 <= ((enc_data_wr_wl_c4 == lit(2, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_3_3 <= ((enc_data_wr_wl_c4 == lit(3, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_4_4 <= ((enc_data_wr_wl_c4 == lit(4, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_5_5 <= ((enc_data_wr_wl_c4 == lit(5, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_6_6 <= ((enc_data_wr_wl_c4 == lit(6, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_7_7 <= ((enc_data_wr_wl_c4 == lit(7, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_8_8 <= ((enc_data_wr_wl_c4 == lit(8, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_9_9 <= ((enc_data_wr_wl_c4 == lit(9, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_10_10 <= ((enc_data_wr_wl_c4 == lit(10, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_11_11 <= ((enc_data_wr_wl_c4 == lit(11, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_12_12 <= ((enc_data_wr_wl_c4 == lit(12, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_13_13 <= ((enc_data_wr_wl_c4 == lit(13, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_14_14 <= ((enc_data_wr_wl_c4 == lit(14, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4_15_15 <= ((enc_data_wr_wl_c4 == lit(15, width: 4)) & evict_vld_c4)
    dec_wr_wl_c4 <= cat(
      dec_wr_wl_c4_15_15, dec_wr_wl_c4_14_14, dec_wr_wl_c4_13_13, dec_wr_wl_c4_12_12,
      dec_wr_wl_c4_11_11, dec_wr_wl_c4_10_10, dec_wr_wl_c4_9_9, dec_wr_wl_c4_8_8, dec_wr_wl_c4_7_7,
      dec_wr_wl_c4_6_6, dec_wr_wl_c4_5_5, dec_wr_wl_c4_4_4, dec_wr_wl_c4_3_3, dec_wr_wl_c4_2_2,
      dec_wr_wl_c4_1_1, dec_wr_wl_c4_0_0
    )
    mb_way_fb_vld_tmp_0_0 <= way_fbid_vld[0]
    mb_way_fb_vld_tmp_1_1 <= (way_fbid_vld[1] & (~way_fbid_vld[0]))
    mb_way_fb_vld_tmp_2_2 <= (way_fbid_vld[2] & (~reduce_or(way_fbid_vld[1..0])))
    mb_way_fb_vld_tmp_3_3 <= (way_fbid_vld[3] & (~reduce_or(way_fbid_vld[2..0])))
    mb_way_fb_vld_tmp_4_4 <= way_fbid_vld[4]
    mb_way_fb_vld_tmp_5_5 <= (way_fbid_vld[5] & (~way_fbid_vld[4]))
    mb_way_fb_vld_tmp_6_6 <= (way_fbid_vld[6] & (~reduce_or(way_fbid_vld[5..4])))
    mb_way_fb_vld_tmp_7_7 <= (way_fbid_vld[7] & (~reduce_or(way_fbid_vld[6..4])))
    mb_way_fb_vld_tmp_8_8 <= way_fbid_vld[8]
    mb_way_fb_vld_tmp_9_9 <= (way_fbid_vld[9] & (~way_fbid_vld[8]))
    mb_way_fb_vld_tmp_10_10 <= (way_fbid_vld[10] & (~reduce_or(way_fbid_vld[9..8])))
    mb_way_fb_vld_tmp_11_11 <= (way_fbid_vld[11] & (~reduce_or(way_fbid_vld[10..8])))
    mb_way_fb_vld_tmp_12_12 <= way_fbid_vld[12]
    mb_way_fb_vld_tmp_13_13 <= (way_fbid_vld[13] & (~way_fbid_vld[12]))
    mb_way_fb_vld_tmp_14_14 <= (way_fbid_vld[14] & (~reduce_or(way_fbid_vld[13..12])))
    mb_way_fb_vld_tmp_15_15 <= (way_fbid_vld[15] & (~reduce_or(way_fbid_vld[14..12])))
    mb_way_fb_vld_tmp <= cat(
      mb_way_fb_vld_tmp_15_15, mb_way_fb_vld_tmp_14_14, mb_way_fb_vld_tmp_13_13,
      mb_way_fb_vld_tmp_12_12, mb_way_fb_vld_tmp_11_11, mb_way_fb_vld_tmp_10_10,
      mb_way_fb_vld_tmp_9_9, mb_way_fb_vld_tmp_8_8, mb_way_fb_vld_tmp_7_7, mb_way_fb_vld_tmp_6_6,
      mb_way_fb_vld_tmp_5_5, mb_way_fb_vld_tmp_4_4, mb_way_fb_vld_tmp_3_3, mb_way_fb_vld_tmp_2_2,
      mb_way_fb_vld_tmp_1_1, mb_way_fb_vld_tmp_0_0
    )
    mb_way_fb_vld_reset_3_0 <= cat(mb_way_fb_vld_tmp_3_3, mb_way_fb_vld_tmp_2_2, mb_way_fb_vld_tmp_1_1, mb_way_fb_vld_tmp_0_0)
    mb_way_fb_vld_reset_7_4 <= (cat(mb_way_fb_vld_tmp_7_7, mb_way_fb_vld_tmp_6_6, mb_way_fb_vld_tmp_5_5, mb_way_fb_vld_tmp_4_4) & (~mb_way_fb_vld_tmp_0to3.replicate(4)))
    _mb_way_fb_vld_reset_11_8_20 = cat(
      mb_way_fb_vld_tmp_11_11, mb_way_fb_vld_tmp_10_10, mb_way_fb_vld_tmp_9_9, mb_way_fb_vld_tmp_8_8
    )
    mb_way_fb_vld_reset_11_8 <= ((_mb_way_fb_vld_reset_11_8_20 & (~mb_way_fb_vld_tmp_0to3.replicate(4))) & (~mb_way_fb_vld_tmp_4to7.replicate(4)))
    _mb_way_fb_vld_reset_15_12_21 = cat(
      mb_way_fb_vld_tmp_15_15, mb_way_fb_vld_tmp_14_14, mb_way_fb_vld_tmp_13_13,
      mb_way_fb_vld_tmp_12_12
    )
    _mb_way_fb_vld_reset_15_12_22 = ((_mb_way_fb_vld_reset_15_12_21 & (~mb_way_fb_vld_tmp_0to3.replicate(4))) & (~mb_way_fb_vld_tmp_4to7.replicate(4)))
    mb_way_fb_vld_reset_15_12 <= (_mb_way_fb_vld_reset_15_12_22 & (~mb_way_fb_vld_tmp_8to11.replicate(4)))
    mb_way_fb_vld_reset <= cat(
      mb_way_fb_vld_reset_15_12, mb_way_fb_vld_reset_11_8, mb_way_fb_vld_reset_7_4,
      mb_way_fb_vld_reset_3_0
    )
    mb_entry_dec_c1_0_0 <= (arbdp_inst_mb_entry_c1 == lit(0, width: 4))
    mb_entry_dec_c1_1_1 <= (arbdp_inst_mb_entry_c1 == lit(1, width: 4))
    mb_entry_dec_c1_2_2 <= (arbdp_inst_mb_entry_c1 == lit(2, width: 4))
    mb_entry_dec_c1_3_3 <= (arbdp_inst_mb_entry_c1 == lit(3, width: 4))
    mb_entry_dec_c1_4_4 <= (arbdp_inst_mb_entry_c1 == lit(4, width: 4))
    mb_entry_dec_c1_5_5 <= (arbdp_inst_mb_entry_c1 == lit(5, width: 4))
    mb_entry_dec_c1_6_6 <= (arbdp_inst_mb_entry_c1 == lit(6, width: 4))
    mb_entry_dec_c1_7_7 <= (arbdp_inst_mb_entry_c1 == lit(7, width: 4))
    mb_entry_dec_c1_8_8 <= (arbdp_inst_mb_entry_c1 == lit(8, width: 4))
    mb_entry_dec_c1_9_9 <= (arbdp_inst_mb_entry_c1 == lit(9, width: 4))
    mb_entry_dec_c1_10_10 <= (arbdp_inst_mb_entry_c1 == lit(10, width: 4))
    mb_entry_dec_c1_11_11 <= (arbdp_inst_mb_entry_c1 == lit(11, width: 4))
    mb_entry_dec_c1_12_12 <= (arbdp_inst_mb_entry_c1 == lit(12, width: 4))
    mb_entry_dec_c1_13_13 <= (arbdp_inst_mb_entry_c1 == lit(13, width: 4))
    mb_entry_dec_c1_14_14 <= (arbdp_inst_mb_entry_c1 == lit(14, width: 4))
    mb_entry_dec_c1_15_15 <= (arbdp_inst_mb_entry_c1 == lit(15, width: 4))
    mb_entry_dec_c1 <= cat(
      mb_entry_dec_c1_15_15, mb_entry_dec_c1_14_14, mb_entry_dec_c1_13_13, mb_entry_dec_c1_12_12,
      mb_entry_dec_c1_11_11, mb_entry_dec_c1_10_10, mb_entry_dec_c1_9_9, mb_entry_dec_c1_8_8,
      mb_entry_dec_c1_7_7, mb_entry_dec_c1_6_6, mb_entry_dec_c1_5_5, mb_entry_dec_c1_4_4,
      mb_entry_dec_c1_3_3, mb_entry_dec_c1_2_2, mb_entry_dec_c1_1_1, mb_entry_dec_c1_0_0
    )
    pick_quad_in_0_0 <= reduce_or(pick_quad0_in)
    pick_quad_in_1_1 <= reduce_or(pick_quad1_in)
    pick_quad_in_2_2 <= reduce_or(pick_quad2_in)
    pick_quad_in_3_3 <= reduce_or(pick_quad3_in)
    pick_quad_in <= cat(pick_quad_in_3_3, pick_quad_in_2_2, pick_quad_in_1_1, pick_quad_in_0_0)
    _pick_quad0_sel_0_0_23 = (pick_s0_quad0 | (pick_s1_quad0 & (~((pick_quad0_in[1] | pick_quad0_in[2]) | pick_quad0_in[3]))))
    _pick_quad0_sel_0_0_24 = ((_pick_quad0_sel_0_0_23 | (pick_s2_quad0 & (~(pick_quad0_in[2] | pick_quad0_in[3])))) | (pick_s3_quad0 & (~pick_quad0_in[3])))
    pick_quad0_sel_0_0 <= (pick_quad0_in[0] & _pick_quad0_sel_0_0_24)
    _pick_quad0_sel_1_1_25 = (pick_s1_quad0 | (pick_s2_quad0 & (~((pick_quad0_in[2] | pick_quad0_in[3]) | pick_quad0_in[0]))))
    _pick_quad0_sel_1_1_26 = ((_pick_quad0_sel_1_1_25 | (pick_s3_quad0 & (~(pick_quad0_in[3] | pick_quad0_in[0])))) | (pick_s0_quad0 & (~pick_quad0_in[0])))
    pick_quad0_sel_1_1 <= (pick_quad0_in[1] & _pick_quad0_sel_1_1_26)
    _pick_quad0_sel_2_2_27 = (pick_s2_quad0 | (pick_s3_quad0 & (~((pick_quad0_in[3] | pick_quad0_in[0]) | pick_quad0_in[1]))))
    _pick_quad0_sel_2_2_28 = ((_pick_quad0_sel_2_2_27 | (pick_s0_quad0 & (~(pick_quad0_in[0] | pick_quad0_in[1])))) | (pick_s1_quad0 & (~pick_quad0_in[1])))
    pick_quad0_sel_2_2 <= (pick_quad0_in[2] & _pick_quad0_sel_2_2_28)
    _pick_quad0_sel_3_3_29 = (pick_s3_quad0 | (pick_s0_quad0 & (~((pick_quad0_in[0] | pick_quad0_in[1]) | pick_quad0_in[2]))))
    _pick_quad0_sel_3_3_30 = ((_pick_quad0_sel_3_3_29 | (pick_s1_quad0 & (~(pick_quad0_in[1] | pick_quad0_in[2])))) | (pick_s2_quad0 & (~pick_quad0_in[2])))
    pick_quad0_sel_3_3 <= (pick_quad0_in[3] & _pick_quad0_sel_3_3_30)
    pick_quad0_sel <= cat(pick_quad0_sel_3_3, pick_quad0_sel_2_2, pick_quad0_sel_1_1, pick_quad0_sel_0_0)
    _pick_quad1_sel_0_0_31 = (pick_s0_quad1 | (pick_s1_quad1 & (~((pick_quad1_in[1] | pick_quad1_in[2]) | pick_quad1_in[3]))))
    _pick_quad1_sel_0_0_32 = ((_pick_quad1_sel_0_0_31 | (pick_s2_quad1 & (~(pick_quad1_in[2] | pick_quad1_in[3])))) | (pick_s3_quad1 & (~pick_quad1_in[3])))
    pick_quad1_sel_0_0 <= (pick_quad1_in[0] & _pick_quad1_sel_0_0_32)
    _pick_quad1_sel_1_1_33 = (pick_s1_quad1 | (pick_s2_quad1 & (~((pick_quad1_in[2] | pick_quad1_in[3]) | pick_quad1_in[0]))))
    _pick_quad1_sel_1_1_34 = ((_pick_quad1_sel_1_1_33 | (pick_s3_quad1 & (~(pick_quad1_in[3] | pick_quad1_in[0])))) | (pick_s0_quad1 & (~pick_quad1_in[0])))
    pick_quad1_sel_1_1 <= (pick_quad1_in[1] & _pick_quad1_sel_1_1_34)
    _pick_quad1_sel_2_2_35 = (pick_s2_quad1 | (pick_s3_quad1 & (~((pick_quad1_in[3] | pick_quad1_in[0]) | pick_quad1_in[1]))))
    _pick_quad1_sel_2_2_36 = ((_pick_quad1_sel_2_2_35 | (pick_s0_quad1 & (~(pick_quad1_in[0] | pick_quad1_in[1])))) | (pick_s1_quad1 & (~pick_quad1_in[1])))
    pick_quad1_sel_2_2 <= (pick_quad1_in[2] & _pick_quad1_sel_2_2_36)
    _pick_quad1_sel_3_3_37 = (pick_s3_quad1 | (pick_s0_quad1 & (~((pick_quad1_in[0] | pick_quad1_in[1]) | pick_quad1_in[2]))))
    _pick_quad1_sel_3_3_38 = ((_pick_quad1_sel_3_3_37 | (pick_s1_quad1 & (~(pick_quad1_in[1] | pick_quad1_in[2])))) | (pick_s2_quad1 & (~pick_quad1_in[2])))
    pick_quad1_sel_3_3 <= (pick_quad1_in[3] & _pick_quad1_sel_3_3_38)
    pick_quad1_sel <= cat(pick_quad1_sel_3_3, pick_quad1_sel_2_2, pick_quad1_sel_1_1, pick_quad1_sel_0_0)
    _pick_quad2_sel_0_0_39 = (pick_s0_quad2 | (pick_s1_quad2 & (~((pick_quad2_in[1] | pick_quad2_in[2]) | pick_quad2_in[3]))))
    _pick_quad2_sel_0_0_40 = ((_pick_quad2_sel_0_0_39 | (pick_s2_quad2 & (~(pick_quad2_in[2] | pick_quad2_in[3])))) | (pick_s3_quad2 & (~pick_quad2_in[3])))
    pick_quad2_sel_0_0 <= (pick_quad2_in[0] & _pick_quad2_sel_0_0_40)
    _pick_quad2_sel_1_1_41 = (pick_s1_quad2 | (pick_s2_quad2 & (~((pick_quad2_in[2] | pick_quad2_in[3]) | pick_quad2_in[0]))))
    _pick_quad2_sel_1_1_42 = ((_pick_quad2_sel_1_1_41 | (pick_s3_quad2 & (~(pick_quad2_in[3] | pick_quad2_in[0])))) | (pick_s0_quad2 & (~pick_quad2_in[0])))
    pick_quad2_sel_1_1 <= (pick_quad2_in[1] & _pick_quad2_sel_1_1_42)
    _pick_quad2_sel_2_2_43 = (pick_s2_quad2 | (pick_s3_quad2 & (~((pick_quad2_in[3] | pick_quad2_in[0]) | pick_quad2_in[1]))))
    _pick_quad2_sel_2_2_44 = ((_pick_quad2_sel_2_2_43 | (pick_s0_quad2 & (~(pick_quad2_in[0] | pick_quad2_in[1])))) | (pick_s1_quad2 & (~pick_quad2_in[1])))
    pick_quad2_sel_2_2 <= (pick_quad2_in[2] & _pick_quad2_sel_2_2_44)
    _pick_quad2_sel_3_3_45 = (pick_s3_quad2 | (pick_s0_quad2 & (~((pick_quad2_in[0] | pick_quad2_in[1]) | pick_quad2_in[2]))))
    _pick_quad2_sel_3_3_46 = ((_pick_quad2_sel_3_3_45 | (pick_s1_quad2 & (~(pick_quad2_in[1] | pick_quad2_in[2])))) | (pick_s2_quad2 & (~pick_quad2_in[2])))
    pick_quad2_sel_3_3 <= (pick_quad2_in[3] & _pick_quad2_sel_3_3_46)
    pick_quad2_sel <= cat(pick_quad2_sel_3_3, pick_quad2_sel_2_2, pick_quad2_sel_1_1, pick_quad2_sel_0_0)
    _pick_quad3_sel_0_0_47 = (pick_s0_quad3 | (pick_s1_quad3 & (~((pick_quad3_in[1] | pick_quad3_in[2]) | pick_quad3_in[3]))))
    _pick_quad3_sel_0_0_48 = ((_pick_quad3_sel_0_0_47 | (pick_s2_quad3 & (~(pick_quad3_in[2] | pick_quad3_in[3])))) | (pick_s3_quad3 & (~pick_quad3_in[3])))
    pick_quad3_sel_0_0 <= (pick_quad3_in[0] & _pick_quad3_sel_0_0_48)
    _pick_quad3_sel_1_1_49 = (pick_s1_quad3 | (pick_s2_quad3 & (~((pick_quad3_in[2] | pick_quad3_in[3]) | pick_quad3_in[0]))))
    _pick_quad3_sel_1_1_50 = ((_pick_quad3_sel_1_1_49 | (pick_s3_quad3 & (~(pick_quad3_in[3] | pick_quad3_in[0])))) | (pick_s0_quad3 & (~pick_quad3_in[0])))
    pick_quad3_sel_1_1 <= (pick_quad3_in[1] & _pick_quad3_sel_1_1_50)
    _pick_quad3_sel_2_2_51 = (pick_s2_quad3 | (pick_s3_quad3 & (~((pick_quad3_in[3] | pick_quad3_in[0]) | pick_quad3_in[1]))))
    _pick_quad3_sel_2_2_52 = ((_pick_quad3_sel_2_2_51 | (pick_s0_quad3 & (~(pick_quad3_in[0] | pick_quad3_in[1])))) | (pick_s1_quad3 & (~pick_quad3_in[1])))
    pick_quad3_sel_2_2 <= (pick_quad3_in[2] & _pick_quad3_sel_2_2_52)
    _pick_quad3_sel_3_3_53 = (pick_s3_quad3 | (pick_s0_quad3 & (~((pick_quad3_in[0] | pick_quad3_in[1]) | pick_quad3_in[2]))))
    _pick_quad3_sel_3_3_54 = ((_pick_quad3_sel_3_3_53 | (pick_s1_quad3 & (~(pick_quad3_in[1] | pick_quad3_in[2])))) | (pick_s2_quad3 & (~pick_quad3_in[2])))
    pick_quad3_sel_3_3 <= (pick_quad3_in[3] & _pick_quad3_sel_3_3_54)
    pick_quad3_sel <= cat(pick_quad3_sel_3_3, pick_quad3_sel_2_2, pick_quad3_sel_1_1, pick_quad3_sel_0_0)
    _pick_quad_sel_0_0_55 = ((pick_s0 | (pick_s1 & (~((pick_quad_in_1_1 | pick_quad_in_2_2) | pick_quad_in_3_3)))) | (pick_s2 & (~(pick_quad_in_2_2 | pick_quad_in_3_3))))
    pick_quad_sel_0_0 <= (pick_quad_in_0_0 & (_pick_quad_sel_0_0_55 | (pick_s3 & (~pick_quad_in_3_3))))
    _pick_quad_sel_1_1_56 = ((pick_s1 | (pick_s2 & (~((pick_quad_in_2_2 | pick_quad_in_3_3) | pick_quad_in_0_0)))) | (pick_s3 & (~(pick_quad_in_3_3 | pick_quad_in_0_0))))
    pick_quad_sel_1_1 <= (pick_quad_in_1_1 & (_pick_quad_sel_1_1_56 | (pick_s0 & (~pick_quad_in_0_0))))
    _pick_quad_sel_2_2_57 = ((pick_s2 | (pick_s3 & (~((pick_quad_in_3_3 | pick_quad_in_0_0) | pick_quad_in_1_1)))) | (pick_s0 & (~(pick_quad_in_0_0 | pick_quad_in_1_1))))
    pick_quad_sel_2_2 <= (pick_quad_in_2_2 & (_pick_quad_sel_2_2_57 | (pick_s1 & (~pick_quad_in_1_1))))
    _pick_quad_sel_3_3_58 = ((pick_s3 | (pick_s0 & (~((pick_quad_in_0_0 | pick_quad_in_1_1) | pick_quad_in_2_2)))) | (pick_s1 & (~(pick_quad_in_1_1 | pick_quad_in_2_2))))
    pick_quad_sel_3_3 <= (pick_quad_in_3_3 & (_pick_quad_sel_3_3_58 | (pick_s2 & (~pick_quad_in_2_2))))
    pick_quad_sel <= cat(pick_quad_sel_3_3, pick_quad_sel_2_2, pick_quad_sel_1_1, pick_quad_sel_0_0)
    picker_out_3_0 <= (pick_quad0_sel & (pick_quad_sel_0_0 & picker_out_qual).replicate(4))
    picker_out_7_4 <= (pick_quad1_sel & (pick_quad_sel_1_1 & picker_out_qual).replicate(4))
    picker_out_11_8 <= (pick_quad2_sel & (pick_quad_sel_2_2 & picker_out_qual).replicate(4))
    picker_out_15_12 <= (pick_quad3_sel & (pick_quad_sel_3_3 & picker_out_qual).replicate(4))
    picker_out <= cat(picker_out_15_12, picker_out_11_8, picker_out_7_4, picker_out_3_0)
    cout1 <= cat(bit0_2_cout, bit0_2_sum)
    cout2 <= cat(bit3_5_cout, bit3_5_sum)
    cout3 <= cat(bit6_8_cout, bit6_8_sum)
    cout4 <= cat(bit9_11_cout, bit9_11_sum)
    cout5 <= cat(bit12_14_cout, bit12_14_sum)
    cout2_1 <= cat(bits0_5_cout, bits0_5_sum)
    cout2_2 <= cat(bits6_11_cout, bits6_11_sum)
    cout2_3 <= cat(bits12_16_cout, bits12_16_sum)
    cout3_tmp <= cat(bits0_10_cout, bits0_10_sum)
    cout3_final <= cat(bits0_15_cout, bits0_15_sum)
    so <= lit(0, width: 1)
  end
end
