# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_tagctl.v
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

# design/sys/iop/sctag/rtl/sctag_tagctl.v:30 (fixed configuration)
class SctagTagctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_tagctl"
  end

  output :tagctl_hit_way_vld_c3, width: 12
  output :tagctl_st_to_data_array_c3
  output :tagctl_hit_l2orfb_c3
  output :tagctl_miss_unqual_c2
  output :tagctl_hit_unqual_c2
  output :tagctl_hit_c3
  output :tagctl_lru_way_c4, width: 4
  output :tagctl_rdma_vld_px0_p
  output :tagctl_hit_not_comp_c3
  output :alt_tagctl_miss_unqual_c3
  output :mbctl_rdma_reg_vld_c2
  output :scbuf_fbwr_wen_r2, width: 16
  output :scbuf_fbd_stdatasel_c3
  output :scdata_way_sel_c2, width: 12
  output :scdata_col_offset_c2, width: 4
  output :scdata_rd_wr_c2
  output :scdata_word_en_c2, width: 16
  output :tagctl_decc_addr3_c7
  output :decc_tag_acc_en_px2
  output :data_ecc_active_c3
  output :tagctl_decc_data_sel_c8
  output :tagctl_scrub_rd_vld_c7
  output :tagctl_spc_rd_vld_c7
  output :tagctl_bsc_rd_vld_c7
  output :scrub_addr_way, width: 4
  output :tagctl_imiss_hit_c5
  output :tagctl_ld_hit_c5
  output :tagctl_strst_ack_c5
  output :tagctl_st_ack_c5
  output :tagctl_st_req_c5
  output :tagctl_nonmem_comp_c6
  output :tagctl_uerr_ack_c5
  output :tagctl_cerr_ack_c5
  output :tagctl_int_ack_c5
  output :tagctl_fwd_req_ret_c5
  output :sel_rdma_inval_vec_c5
  output :tagctl_rdma_wr_comp_c4
  output :tagctl_rmo_st_ack_c5
  output :tagctl_inst_mb_c5
  output :tagctl_hit_c5
  output :tagctl_store_inst_c5
  output :tagctl_fwd_req_ld_c6
  output :tagctl_rdma_gate_off_c2
  output :tagctl_rd64_complete_c11
  output :uerr_ack_tmp_c4
  output :cerr_ack_tmp_c4
  output :spc_rd_cond_c3
  output :tagctl_rdma_vld_px1
  output :tagctl_rdma_ev_en_c4
  output :tagctl_inc_rdma_cnt_c4
  output :tagctl_set_rdma_reg_vld_c4
  output :tagctl_jbi_req_en_c6
  output :so
  output :tagctl_mbctl_par_err_c3
  input :tag_way_sel_c2, width: 12
  input :vuad_dp_valid_c2, width: 12
  input :lru_way_sel_c3, width: 12
  input :tagdp_tagctl_par_err_c3
  input :bist_data_enc_way_sel_c1, width: 4
  input :bist_data_enable_c1
  input :bist_data_wr_enable_c1
  input :bist_data_waddr_c1, width: 4
  input :arbdp_addr5to4_c1, width: 2
  input :arbdp_addr3to2_c1, width: 2
  input :arbaddr_addr22_c2
  input :arbdp_diag_wr_way_c2, width: 4
  input :arbdp_inst_way_c3, width: 4
  input :decdp_tagctl_wr_c1
  input :decdp_cas2_from_mb_ctrue_c2
  input :decdp_cas2_from_mb_c2
  input :decdp_strst_inst_c2
  input :arbdp_dword_st_c2
  input :decdp_rmo_st_c3
  input :arbdp_rdma_inst_c1
  input :decdp_ld64_inst_c1
  input :decdp_wr64_inst_c2
  input :decdp_wr8_inst_c2
  input :arbctl_tagctl_pst_with_ctrue_c1
  input :l2_bypass_mode_on
  input :bist_or_diag_acc_c1
  input :arbctl_fill_vld_c2
  input :arbctl_imiss_vld_c2
  input :arbctl_evict_vld_c2
  input :arbctl_tagctl_inst_vld_c2
  input :arbctl_waysel_gate_c2
  input :arbctl_data_diag_st_c2
  input :arbctl_csr_wr_en_c3
  input :arbctl_csr_rd_en_c3
  input :arbctl_diag_complete_c3
  input :decc_scrd_uncorr_err_c8
  input :mbctl_tagctl_hit_unqual_c2
  input :mbctl_uncorr_err_c2
  input :mbctl_corr_err_c2
  input :mbctl_wr64_miss_comp_c3
  input :decdp_swap_inst_c2
  input :arbdp_tagctl_pst_no_ctrue_c2
  input :decdp_cas1_inst_c2
  input :decdp_ld_inst_c2
  input :arbdp_inst_mb_c2
  input :arbdp_inst_dep_c2
  input :decdp_st_inst_c2
  input :decdp_st_with_ctrue_c2
  input :decdp_inst_int_c2
  input :decdp_fwd_req_c2
  input :arbctl_inst_diag_c2
  input :arbctl_inval_inst_c2
  input :arbctl_waysel_inst_vld_c2
  input :arbctl_coloff_inst_vld_c2
  input :arbctl_rdwr_inst_vld_c2
  input :wr8_inst_no_ctrue_c1
  input :fbctl_tagctl_hit_c2
  input :dram_sctag_chunk_id_r1, width: 2
  input :dram_sctag_data_vld_r1
  input :fbctl_dis_cerr_c3
  input :fbctl_dis_uerr_c3
  input :oqctl_st_complete_c7
  input :arbdp_tecc_c1
  input :arst_l
  input :grst_l
  input :dbginit_l
  input :rclk
  input :si
  input :se
  input :error_nceen
  input :error_ceen
  input :tagdp_mbctl_par_err_c3

  wire :tagctl_jbi_req_state_in, width: 3
  wire :tagctl_jbi_req_state, width: 3
  wire :mux1_way_sel_c1, width: 4
  wire :mux2_way_sel_c1, width: 4
  wire :mux3_way_sel_c1, width: 4
  wire :data_array_acc_active_c1
  wire :qual_way_sel_c1
  wire :dec_way_sel_c1, width: 12
  wire :evict_unqual_vld_c3
  wire :mux4_way_sel_c1, width: 12
  wire :hit_way_vld_c2, width: 12
  wire :temp_way_sel_c2, width: 12
  wire :encoded_lru_way_c3, width: 4
  wire :tagctl_hit_c2
  wire :mux1_col_offset_c1, width: 2
  wire :mux2_col_offset_c1, width: 2
  wire :mux3_col_offset_c1, width: 2
  wire :dec_col_offset_prev_c1, width: 4
  wire :col_offset_dec_prev_c2, width: 4
  wire :dec_col_offset_c2, width: 4
  wire :tagctl_wr_c2
  wire :prev_rd_wr_c1
  wire :prev_rd_wr_c2
  wire :bist_word_en_c1, width: 16
  wire :dec_word_addr_c2, width: 16
  wire :word_en_c2, width: 16
  wire :diag_word_en_c2, width: 16
  wire :mux1_wen_c1, width: 16
  wire :data_ecc_wen_c1, width: 16
  wire :mux2_wen_c1, width: 16
  wire :tmp_word_en_c2, width: 16
  wire :prev_wen_c1, width: 16
  wire :prev_wen_c2, width: 16
  wire :tecc_c2
  wire :scrub_fsm_reset
  wire :scrub_fsm_en
  wire :scrub_fsm_cnt, width: 4
  wire :scrub_fsm_cnt_plus1, width: 4
  wire :scrub_addr_reset
  wire :scrub_addr_en
  wire :scrub_addr_cnt_plus1, width: 7
  wire :scrub_addr_cnt, width: 7
  wire :dec_scrub_addr_way, width: 12
  wire :scrub_way_vld_c2
  wire :scrub_way_vld_c3
  wire :scrub_way_vld_c4
  wire :scrub_way_vld_c5
  wire :scrub_way_vld_c6
  wire :scrub_way_vld_c7
  wire :qual_col_offset_c1
  wire :data_array_wr_active_c1
  wire :scrub_rd_vld_c8
  wire :scrub_wr_disable_c8
  wire :scrub_wr_disable_c9
  wire :imiss_tag_hit_c3
  wire :imiss_tag_hit_c4
  wire :tagctl_spc_rd_vld_c3
  wire :tagctl_spc_rd_vld_c4
  wire :tagctl_spc_rd_vld_c5
  wire :tagctl_spc_rd_vld_c6
  wire :tagctl_hit_l2orfb_c2
  wire :waysel_match_c2
  wire :dram_fbd_wen_r1, width: 16
  wire :sctag_scbuf_fbwr_wen_r1, width: 16
  wire :imiss_vld_c3
  wire :imiss_hit_c3
  wire :imiss_hit_c4
  wire :imiss_hit_c5
  wire :swap_inst_c3
  wire :pst_no_ctrue_c3
  wire :cas1_inst_c3
  wire :ld_inst_c3
  wire :ld_hit_c3
  wire :ld_hit_c4
  wire :ld_hit_c5
  wire :inst_vld_c3
  wire :inst_diag_c3
  wire :inst_mb_c3
  wire :mbctl_hit_unqual_c3
  wire :inst_dep_c3
  wire :pst_with_ctrue_c3
  wire :inval_inst_c3
  wire :ack_c3
  wire :st_ack_c3
  wire :strst_ack_c3
  wire :cas2_from_mb_c3
  wire :csr_wr_en_c4
  wire :strstore_inst_c3
  wire :diag_complete_c4
  wire :st_ack_c4
  wire :st_ack_c5
  wire :strst_ack_c4
  wire :strst_ack_c5
  wire :st_req_c3
  wire :st_req_c4
  wire :st_req_c5
  wire :nonmem_comp_c4
  wire :nonmem_comp_c5
  wire :nonmem_comp_c6
  wire :st_with_ctrue_c3
  wire :mbctl_uerr_c3
  wire :mbctl_cerr_c3
  wire :uerr_ack_c3
  wire :uerr_ack_c4
  wire :uerr_ack_c5
  wire :cerr_ack_c3
  wire :cerr_ack_c4
  wire :cerr_ack_c5
  wire :inst_int_c3
  wire :int_ack_c3
  wire :int_ack_c4
  wire :int_ack_c5
  wire :fwd_req_c3
  wire :fwd_req_vld_diag_c3
  wire :fwd_req_vld_diagn_c3
  wire :fwd_req_vld_diag_c4
  wire :fwd_req_ret_c3
  wire :fwd_req_ret_c4
  wire :fwd_req_ret_c5
  wire :store_inst_c3
  wire :store_inst_c4
  wire :store_inst_c5
  wire :fwd_req_ld_c3
  wire :fwd_req_ld_c4
  wire :fwd_req_ld_c5
  wire :fwd_req_ld_c6
  wire :dram_sctag_data_vld_r2
  wire :sel_store_wen
  wire :fill_vld_c3
  wire :tagctl_rdmard_vld_c2
  wire :sel_c3_hit_way
  wire :ld64_inst_c3
  wire :wr64_inst_c3
  wire :wr8_inst_c3
  wire :set_rdma_reg_vld_c3
  wire :reset_rdma_reg_vld
  wire :rd64_complete_c3
  wire :wr64_hit_complete_c3
  wire :wr8_complete_c3
  wire :rdma_reg_vld_in
  wire :rdma_reg_vld
  wire :rdma_cnt_plus1, width: 4
  wire :rdma_cnt, width: 4
  wire :rdma_cnt_reset
  wire :inc_rdma_cnt_c3
  wire :set_rdma_reg_vld_c4
  wire :idle_state_in_l
  wire :idle_state_l
  wire :inc_rdma_cnt_c4
  wire :reset_rdma_vld_px0_p_in
  wire :rdma_vld_px0_p_in
  wire :rdma_vld_px0_p
  wire :reset_rdma_vld_px1_in
  wire :rdma_vld_px1_in
  wire :rdma_vld_px1
  wire :tagctl_rdma_ev_en_c3
  wire :tagctl_fb_hit_c2
  wire :fbd_word_en_c2, width: 16
  wire :alt_tagctl_hit_unqual_c2
  wire :tagctl_hit_not_comp_c2
  wire :alt_tagctl_miss_unqual_c2
  wire :sel_rdma_inval_vec_c3
  wire :sel_rdma_inval_vec_c4
  wire :tagctl_rdma_wr_comp_c3
  wire :dec_word_addr_c1, width: 16
  wire :addr5to4_c2, width: 2
  wire :rmo_st_ack_c3
  wire :rmo_st_ack_c4
  wire :rmo_st_ack_c5
  wire :inst_mb_c4
  wire :inst_mb_c5
  wire :tagctl_hit_c4
  wire :st_to_data_array_c3
  wire :rdma_inst_c3
  wire :tagctl_bsc_rd_vld_c3
  wire :tagctl_bsc_rd_vld_c4
  wire :tagctl_bsc_rd_vld_c5
  wire :tagctl_bsc_rd_vld_c6
  wire :rd64_complete_c4
  wire :rd64_complete_c5
  wire :rd64_complete_c6
  wire :rd64_complete_c7
  wire :rd64_complete_c8
  wire :rd64_complete_c9
  wire :rd64_complete_c10
  wire :rd64_complete_c11
  wire :dec_lo_way_sel_c1, width: 4
  wire :dec_hi_way_sel_c1, width: 4
  wire :dec_lo_scb_way, width: 4
  wire :dec_hi_scb_way, width: 3
  wire :dbb_rst_l
  wire :uerr_ack_tmp_c3
  wire :cerr_ack_tmp_c3
  wire :vld_mbf_miss_c2
  wire :st_to_data_array_c2
  wire :way_sel_unqual_c2_n, width: 12
  wire :vld_mbf_miss_c2_n
  wire :prev_rd_wr_c2_1
  wire :tagctl_hit_way_vld_c2, width: 12
  wire :rdma_inst_c2
  wire :tecc_c3
  wire :sel_prev_wen_c1
  wire :sel_prev_wen_c2
  wire :error_ceen_d1
  wire :error_nceen_d1
  wire :pst_with_ctrue_c2
  wire :tagctl_hit_unqual_c3
  wire :ld64_inst_c2
  wire :wr8_inst_no_ctrue_c2
  wire :bist_data_enable_c2
  wire :col_offset_sel_c2
  wire :decc_tag_acc_en_px1
  wire :dirty_bit_set_c2
  wire :l2_bypass_mode_on_d1
  wire :csr_rd_en_c4
  wire :reset_flop_si
  wire :ff_l2_bypass_mode_on_si
  wire :ff_fill_vld_c3_si
  wire :mux_mux1_way_sel_c1_dout, width: 4
  wire :mux_mux1_way_sel_c1_sel1
  wire :mux_mux2_way_sel_c1_dout, width: 4
  wire :mux_mux2_way_sel_c1_sel0
  wire :mux_mux3_way_sel_c1_dout, width: 4
  wire :mux_mux3_way_sel_c1_sel0
  wire :ff_ld64_inst_c2_si
  wire :mux_mu4_way_sel_c1_dout, width: 12
  wire :mux_mu4_way_sel_c1_sel0
  wire :ff_temp_way_sel_c2_q, width: 12
  wire :ff_temp_way_sel_c2_si, width: 12
  wire :ff_evict_unqual_vld_c3_si
  wire :ff_wr8_no_ctrue_c2_si
  wire :ff_tagctl_hit_way_vld_c3_q, width: 12
  wire :ff_tagctl_hit_way_vld_c3_si, width: 12
  wire :ff_alt_tagctl_miss_unqual_c3_si
  wire :ff_tagctl_hit_c3_si
  wire :ff_tagctl_hit_l2orfb_c3_si
  wire :ff_tagctl_hit_not_comp_c3_si
  wire :ff_encoded_lru_c4_q, width: 4
  wire :ff_encoded_lru_c4_si, width: 4
  wire :ff_addr5to4_c2_q, width: 2
  wire :ff_addr5to4_c2_si, width: 2
  wire :mux_mux1_col_c1_dout, width: 2
  wire :mux_mux1_col_c1_in0, width: 2
  wire :mux_mux1_col_c1_sel1
  wire :mux_mux2_col_c1_dout, width: 2
  wire :mux_mux2_col_c1_in1, width: 2
  wire :mux_mux2_col_c1_sel0
  wire :mux_mux3_col_c1_dout, width: 2
  wire :mux_mux3_col_c1_in1, width: 2
  wire :mux_mux3_col_c1_sel0
  wire :ff_dec_col_offset_prev_c2_q, width: 4
  wire :ff_dec_col_offset_prev_c2_si, width: 4
  wire :ff_bist_data_enable_c2_si
  wire :mux_mux4_col_c2_dout, width: 4
  wire :mux_mux4_col_c2_sel0
  wire :ff_imiss_tag_hit_c4_si
  wire :ff_rdma_inst_c2_si
  wire :ff_rdma_inst_c3_si
  wire :ff_st_to_data_array_c3_si
  wire :ff_tagctl_spc_rd_vld_c4_si
  wire :ff_tagctl_spc_rd_vld_c5_si
  wire :ff_tagctl_spc_rd_vld_c6_si
  wire :ff_tagctl_spc_rd_vld_c7_si
  wire :ff_tagctl_bsc_rd_vld_c4_si
  wire :ff_tagctl_bsc_rd_vld_c5_si
  wire :ff_tagctl_bsc_rd_vld_c6_si
  wire :ff_tagctl_bsc_rd_vld_c7_si
  wire :ff_decdp_tagctl_wr_c2_si
  wire :ff_prev_rd_wr_c2_si
  wire :ff_pst_with_ctrue_c2_si
  wire :ff_prev_rd_wr_c2_1_si
  wire :ff_tagctl_st_to_data_array_c3_si
  wire :mux_mux1_wen_c1_dout, width: 16
  wire :mux_mux1_wen_c1_sel1
  wire :mux_mux2_wen_c1_dout, width: 16
  wire :mux_mux2_wen_c1_sel1
  wire :ff_prev_wen_c1_q, width: 16
  wire :ff_prev_wen_c1_si, width: 16
  wire :ff_sel_prev_wen_c2_si
  wire :ff_dec_word_addr_c2_q, width: 16
  wire :ff_dec_word_addr_c2_si, width: 16
  wire :mux_word_en_c2_dout, width: 16
  wire :mux_word_en_c2_sel0
  wire :mux_tmp_word_en_c2_dout, width: 16
  wire :mux_tmp_word_en_c2_sel0
  wire :ff_tecc_c2_si
  wire :ff_scrub_fsm_cnt_q, width: 4
  wire :ff_scrub_fsm_cnt_si, width: 4
  wire :ff_scrub_addr_cnt_q, width: 7
  wire :ff_scrub_addr_cnt_si, width: 7
  wire :ff_decc_tag_acc_en_px2_si
  wire :ff_scrub_way_vld_c3_si
  wire :ff_scrub_way_vld_c4_si
  wire :ff_scrub_way_vld_c5_si
  wire :ff_scrub_way_vld_c6_si
  wire :ff_scrub_way_vld_c7_si
  wire :ff_scrub_rd_vld_c8_si
  wire :ff_scrub_wr_disable_c9_si
  wire :mux_fb_word_en_c2_dout, width: 16
  wire :mux_fb_word_en_c2_sel0
  wire :ff_scbuf_fbwr_wen_r2_q, width: 16
  wire :ff_scbuf_fbwr_wen_r2_si, width: 16
  wire :ff_data_vld_r3_si
  wire :ff_imiss_vld_c3_si
  wire :ff_imiss_hit_c4_si
  wire :ff_imiss_hit_c5_si
  wire :ff_swap_inst_c3_si
  wire :ff_pst_no_ctrue_c3_si
  wire :ff_cas1_inst_c3_si
  wire :ff_ld_inst_c3_si
  wire :ff_ld_hit_c4_si
  wire :ff_ld_hit_c5_si
  wire :ff_inst_vld_c3_si
  wire :ff_inst_diag_c3_si
  wire :ff_inst_mb_c3_si
  wire :ff_inst_mb_c4_si
  wire :ff_inst_mb_c5_si
  wire :ff_mbctl_hit_unqual_c3_si
  wire :ff_inst_dep_c3_si
  wire :ff_store_inst_c3_si
  wire :ff_store_inst_c4_si
  wire :ff_store_inst_c5_si
  wire :ff_cas2_from_mb_c3_si
  wire :ff_pst_with_ctrue_c3_si
  wire :ff_inval_inst_c3_si
  wire :ff_strstore_c3_si
  wire :ff_diag_rd_en_c3_si
  wire :ff_diag_wr_en_c3_si
  wire :ff_diag_complete_c4_si
  wire :ff_tecc_c3_si
  wire :ff_tagctl_hit_unqual_c3_si
  wire :ff_st_ack_c4_si
  wire :ff_st_ack_c5_si
  wire :ff_tagctl_hit_c4_si
  wire :ff_tagctl_hit_c5_si
  wire :ff_st_req_c4_si
  wire :ff_st_req_c5_si
  wire :ff_strst_ack_c4_si
  wire :ff_strst_ack_c5_si
  wire :ff_rmo_st_ack_c4_si
  wire :ff_rmo_st_ack_c5_si
  wire :ff_nonmem_comp_c5_si
  wire :ff_nonmem_comp_c6_si
  wire :ff_st_with_ctrue_c3_si
  wire :ff_mbctl_uerr_c3_si
  wire :ff_mbctl_cerr_c3_si
  wire :ff_uerr_ack_tmp_c4_si
  wire :ff_uerr_ack_c4_si
  wire :ff_uerr_ack_c5_si
  wire :ff_error_ceen_d1_si
  wire :ff_error_nceen_d1_si
  wire :ff_cerr_ack_tmp_c4_si
  wire :ff_cerr_ack_c4_si
  wire :ff_cerr_ack_c5_si
  wire :ff_inst_int_c3_si
  wire :ff_int_ack_c4_si
  wire :ff_int_ack_c5_si
  wire :ff_fwd_req_c3_si
  wire :ff_fwd_req_vld_diag_c4_si
  wire :ff_fwd_req_ret_c4_si
  wire :ff_fwd_req_ret_c5_si
  wire :ff_fwd_req_ld_c4_si
  wire :ff_fwd_req_ld_c5_si
  wire :ff_fwd_req_ld_c6_si
  wire :ff_ld64_inst_c3_si
  wire :ff_wr64_inst_c3_si
  wire :ff_wr8_inst_c3_si
  wire :ff_sel_rdma_inval_vec_c4_si
  wire :ff_sel_rdma_inval_vec_c5_si
  wire :ff_tagctl_rdma_ev_en_c3_si
  wire :ff_rdma_reg_vld_si
  wire :ff_tagctl_rdma_wr_comp_c4_si
  wire :ff_mbctl_rdma_reg_vld_c2_si
  wire :ff_rdma_vld_px0_p_si
  wire :ff_rdma_vld_px1_si
  wire :ff_set_rdma_reg_vld_c4_si
  wire :ff_tagctl_jbi_req_state_0_si
  wire :ff_tagctl_jbi_req_state_din, width: 2
  wire :ff_tagctl_jbi_req_state_q, width: 2
  wire :ff_tagctl_jbi_req_state_si, width: 2
  wire :ff_inc_rdma_cnt_c4_si
  wire :ff_rdmard_cnt_q, width: 4
  wire :ff_rdmard_cnt_si, width: 4
  wire :ff_rd64_complete_c4_si
  wire :ff_rd64_complete_c5_si
  wire :ff_rd64_complete_c6_si
  wire :ff_rd64_complete_c7_si
  wire :ff_rd64_complete_c8_si
  wire :ff_rd64_complete_c9_si
  wire :ff_rd64_complete_c10_si
  wire :ff_rd64_complete_c11_si
  wire :dec_lo_way_sel_c1_0_0
  wire :dec_lo_way_sel_c1_1_1
  wire :dec_lo_way_sel_c1_2_2
  wire :dec_lo_way_sel_c1_3_3
  wire :dec_hi_way_sel_c1_0_0
  wire :dec_hi_way_sel_c1_1_1
  wire :dec_hi_way_sel_c1_2_2
  wire :dec_hi_way_sel_c1_3_3
  wire :dec_way_sel_c1_0_0
  wire :dec_way_sel_c1_1_1
  wire :dec_way_sel_c1_2_2
  wire :dec_way_sel_c1_3_3
  wire :dec_way_sel_c1_4_4
  wire :dec_way_sel_c1_5_5
  wire :dec_way_sel_c1_6_6
  wire :dec_way_sel_c1_7_7
  wire :dec_way_sel_c1_8_8
  wire :dec_way_sel_c1_9_9
  wire :dec_way_sel_c1_10_10
  wire :dec_way_sel_c1_11_11
  wire :encoded_lru_way_c3_0_0
  wire :encoded_lru_way_c3_1_1
  wire :encoded_lru_way_c3_2_2
  wire :encoded_lru_way_c3_3_3
  wire :dec_col_offset_prev_c1_0_0
  wire :dec_col_offset_prev_c1_1_1
  wire :dec_col_offset_prev_c1_2_2
  wire :dec_col_offset_prev_c1_3_3
  wire :dec_col_offset_c2_0_0
  wire :dec_col_offset_c2_1_1
  wire :dec_col_offset_c2_2_2
  wire :dec_col_offset_c2_3_3
  wire :bist_word_en_c1_0_0
  wire :bist_word_en_c1_1_1
  wire :bist_word_en_c1_2_2
  wire :bist_word_en_c1_3_3
  wire :bist_word_en_c1_4_4
  wire :bist_word_en_c1_5_5
  wire :bist_word_en_c1_6_6
  wire :bist_word_en_c1_7_7
  wire :bist_word_en_c1_8_8
  wire :bist_word_en_c1_9_9
  wire :bist_word_en_c1_10_10
  wire :bist_word_en_c1_11_11
  wire :bist_word_en_c1_12_12
  wire :bist_word_en_c1_13_13
  wire :bist_word_en_c1_14_14
  wire :bist_word_en_c1_15_15
  wire :diag_word_en_c2_0_0
  wire :diag_word_en_c2_1_1
  wire :diag_word_en_c2_2_2
  wire :diag_word_en_c2_3_3
  wire :diag_word_en_c2_4_4
  wire :diag_word_en_c2_5_5
  wire :diag_word_en_c2_6_6
  wire :diag_word_en_c2_7_7
  wire :diag_word_en_c2_8_8
  wire :diag_word_en_c2_9_9
  wire :diag_word_en_c2_10_10
  wire :diag_word_en_c2_11_11
  wire :diag_word_en_c2_12_12
  wire :diag_word_en_c2_13_13
  wire :diag_word_en_c2_14_14
  wire :diag_word_en_c2_15_15
  wire :data_ecc_wen_c1_0_0
  wire :data_ecc_wen_c1_1_1
  wire :data_ecc_wen_c1_2_2
  wire :data_ecc_wen_c1_3_3
  wire :data_ecc_wen_c1_4_4
  wire :data_ecc_wen_c1_5_5
  wire :data_ecc_wen_c1_6_6
  wire :data_ecc_wen_c1_7_7
  wire :data_ecc_wen_c1_8_8
  wire :data_ecc_wen_c1_9_9
  wire :data_ecc_wen_c1_10_10
  wire :data_ecc_wen_c1_11_11
  wire :data_ecc_wen_c1_12_12
  wire :data_ecc_wen_c1_13_13
  wire :data_ecc_wen_c1_14_14
  wire :data_ecc_wen_c1_15_15
  wire :dec_word_addr_c1_0_0
  wire :dec_word_addr_c1_1_1
  wire :dec_word_addr_c1_2_2
  wire :dec_word_addr_c1_3_3
  wire :dec_word_addr_c1_4_4
  wire :dec_word_addr_c1_5_5
  wire :dec_word_addr_c1_6_6
  wire :dec_word_addr_c1_7_7
  wire :dec_word_addr_c1_8_8
  wire :dec_word_addr_c1_9_9
  wire :dec_word_addr_c1_10_10
  wire :dec_word_addr_c1_11_11
  wire :dec_word_addr_c1_12_12
  wire :dec_word_addr_c1_13_13
  wire :dec_word_addr_c1_14_14
  wire :dec_word_addr_c1_15_15
  wire :word_en_c2_0_0
  wire :word_en_c2_1_1
  wire :word_en_c2_2_2
  wire :word_en_c2_3_3
  wire :word_en_c2_4_4
  wire :word_en_c2_5_5
  wire :word_en_c2_6_6
  wire :word_en_c2_7_7
  wire :word_en_c2_8_8
  wire :word_en_c2_9_9
  wire :word_en_c2_10_10
  wire :word_en_c2_11_11
  wire :word_en_c2_12_12
  wire :word_en_c2_13_13
  wire :word_en_c2_14_14
  wire :word_en_c2_15_15
  wire :dec_lo_scb_way_0_0
  wire :dec_lo_scb_way_1_1
  wire :dec_lo_scb_way_2_2
  wire :dec_lo_scb_way_3_3
  wire :dec_hi_scb_way_0_0
  wire :dec_hi_scb_way_1_1
  wire :dec_hi_scb_way_2_2
  wire :dec_scrub_addr_way_0_0
  wire :dec_scrub_addr_way_1_1
  wire :dec_scrub_addr_way_2_2
  wire :dec_scrub_addr_way_3_3
  wire :dec_scrub_addr_way_4_4
  wire :dec_scrub_addr_way_5_5
  wire :dec_scrub_addr_way_6_6
  wire :dec_scrub_addr_way_7_7
  wire :dec_scrub_addr_way_8_8
  wire :dec_scrub_addr_way_9_9
  wire :dec_scrub_addr_way_10_10
  wire :dec_scrub_addr_way_11_11
  wire :dram_fbd_wen_r1_0_0
  wire :dram_fbd_wen_r1_1_1
  wire :dram_fbd_wen_r1_2_2
  wire :dram_fbd_wen_r1_3_3
  wire :dram_fbd_wen_r1_4_4
  wire :dram_fbd_wen_r1_5_5
  wire :dram_fbd_wen_r1_6_6
  wire :dram_fbd_wen_r1_7_7
  wire :dram_fbd_wen_r1_8_8
  wire :dram_fbd_wen_r1_9_9
  wire :dram_fbd_wen_r1_10_10
  wire :dram_fbd_wen_r1_11_11
  wire :dram_fbd_wen_r1_12_12
  wire :dram_fbd_wen_r1_13_13
  wire :dram_fbd_wen_r1_14_14
  wire :dram_fbd_wen_r1_15_15
  wire :tagctl_jbi_req_state_in_0_0
  wire :tagctl_jbi_req_state_in_1_1
  wire :tagctl_jbi_req_state_in_2_2
  wire :tagctl_jbi_req_state_0_0
  wire :scdata_col_offset_c2_0_0
  wire :scdata_col_offset_c2_1_1
  wire :scdata_col_offset_c2_2_2
  wire :scdata_col_offset_c2_3_3
  wire :scdata_word_en_c2_0_0
  wire :scdata_word_en_c2_1_1
  wire :scdata_word_en_c2_2_2
  wire :scdata_word_en_c2_3_3
  wire :scdata_word_en_c2_4_4
  wire :scdata_word_en_c2_5_5
  wire :scdata_word_en_c2_6_6
  wire :scdata_word_en_c2_7_7
  wire :scdata_word_en_c2_8_8
  wire :scdata_word_en_c2_9_9
  wire :scdata_word_en_c2_10_10
  wire :scdata_word_en_c2_11_11
  wire :scdata_word_en_c2_12_12
  wire :scdata_word_en_c2_13_13
  wire :scdata_word_en_c2_14_14
  wire :scdata_word_en_c2_15_15

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_l2_bypass_mode_on, DffS0, SIZE: 1
  port :l2_bypass_mode_on => [:ff_l2_bypass_mode_on, :din]
  port :rclk => [:ff_l2_bypass_mode_on, :clk]
  port [:ff_l2_bypass_mode_on, :q] => :l2_bypass_mode_on_d1
  port :se => [:ff_l2_bypass_mode_on, :se]
  port :ff_l2_bypass_mode_on_si => [:ff_l2_bypass_mode_on, :si]

  instance :ff_fill_vld_c3, DffS0, SIZE: 1
  port :arbctl_fill_vld_c2 => [:ff_fill_vld_c3, :din]
  port :rclk => [:ff_fill_vld_c3, :clk]
  port [:ff_fill_vld_c3, :q] => :fill_vld_c3
  port :se => [:ff_fill_vld_c3, :se]
  port :ff_fill_vld_c3_si => [:ff_fill_vld_c3, :si]

  instance :mux_mux1_way_sel_c1, Mux2ds94, SIZE: 4
  port [:mux_mux1_way_sel_c1, :dout] => :mux_mux1_way_sel_c1_dout
  port :bist_data_enc_way_sel_c1 => [:mux_mux1_way_sel_c1, :in0]
  port :arbdp_diag_wr_way_c2 => [:mux_mux1_way_sel_c1, :in1]
  port :bist_data_enable_c1 => [:mux_mux1_way_sel_c1, :sel0]
  port :mux_mux1_way_sel_c1_sel1 => [:mux_mux1_way_sel_c1, :sel1]

  instance :mux_mux2_way_sel_c1, Mux2ds94, SIZE: 4
  port [:mux_mux2_way_sel_c1, :dout] => :mux_mux2_way_sel_c1_dout
  port :mux1_way_sel_c1 => [:mux_mux2_way_sel_c1, :in0]
  port :scrub_addr_way => [:mux_mux2_way_sel_c1, :in1]
  port :mux_mux2_way_sel_c1_sel0 => [:mux_mux2_way_sel_c1, :sel0]
  port :data_array_acc_active_c1 => [:mux_mux2_way_sel_c1, :sel1]

  instance :mux_mux3_way_sel_c1, Mux2ds94, SIZE: 4
  port [:mux_mux3_way_sel_c1, :dout] => :mux_mux3_way_sel_c1_dout
  port :mux2_way_sel_c1 => [:mux_mux3_way_sel_c1, :in0]
  port :arbdp_inst_way_c3 => [:mux_mux3_way_sel_c1, :in1]
  port :mux_mux3_way_sel_c1_sel0 => [:mux_mux3_way_sel_c1, :sel0]
  port :fill_vld_c3 => [:mux_mux3_way_sel_c1, :sel1]

  instance :ff_ld64_inst_c2, DffS0, SIZE: 1
  port :decdp_ld64_inst_c1 => [:ff_ld64_inst_c2, :din]
  port :rclk => [:ff_ld64_inst_c2, :clk]
  port [:ff_ld64_inst_c2, :q] => :ld64_inst_c2
  port :se => [:ff_ld64_inst_c2, :se]
  port :ff_ld64_inst_c2_si => [:ff_ld64_inst_c2, :si]

  instance :mux_mu4_way_sel_c1, Mux2ds87, SIZE: 12
  port [:mux_mu4_way_sel_c1, :dout] => :mux_mu4_way_sel_c1_dout
  port :dec_way_sel_c1 => [:mux_mu4_way_sel_c1, :in0]
  port :hit_way_vld_c2 => [:mux_mu4_way_sel_c1, :in1]
  port :mux_mu4_way_sel_c1_sel0 => [:mux_mu4_way_sel_c1, :sel0]
  port :sel_c3_hit_way => [:mux_mu4_way_sel_c1, :sel1]

  instance :ff_temp_way_sel_c2, DffS6, SIZE: 12
  port :mux4_way_sel_c1 => [:ff_temp_way_sel_c2, :din]
  port :rclk => [:ff_temp_way_sel_c2, :clk]
  port [:ff_temp_way_sel_c2, :q] => :ff_temp_way_sel_c2_q
  port :se => [:ff_temp_way_sel_c2, :se]
  port :ff_temp_way_sel_c2_si => [:ff_temp_way_sel_c2, :si]

  instance :ff_evict_unqual_vld_c3, DffS0, SIZE: 1
  port :arbctl_evict_vld_c2 => [:ff_evict_unqual_vld_c3, :din]
  port :rclk => [:ff_evict_unqual_vld_c3, :clk]
  port [:ff_evict_unqual_vld_c3, :q] => :evict_unqual_vld_c3
  port :se => [:ff_evict_unqual_vld_c3, :se]
  port :ff_evict_unqual_vld_c3_si => [:ff_evict_unqual_vld_c3, :si]

  instance :ff_wr8_no_ctrue_c2, DffS0, SIZE: 1
  port :wr8_inst_no_ctrue_c1 => [:ff_wr8_no_ctrue_c2, :din]
  port :rclk => [:ff_wr8_no_ctrue_c2, :clk]
  port [:ff_wr8_no_ctrue_c2, :q] => :wr8_inst_no_ctrue_c2
  port :se => [:ff_wr8_no_ctrue_c2, :se]
  port :ff_wr8_no_ctrue_c2_si => [:ff_wr8_no_ctrue_c2, :si]

  instance :ff_tagctl_hit_way_vld_c3, DffS6, SIZE: 12
  port :tagctl_hit_way_vld_c2 => [:ff_tagctl_hit_way_vld_c3, :din]
  port :rclk => [:ff_tagctl_hit_way_vld_c3, :clk]
  port [:ff_tagctl_hit_way_vld_c3, :q] => :ff_tagctl_hit_way_vld_c3_q
  port :se => [:ff_tagctl_hit_way_vld_c3, :se]
  port :ff_tagctl_hit_way_vld_c3_si => [:ff_tagctl_hit_way_vld_c3, :si]

  instance :ff_alt_tagctl_miss_unqual_c3, DffS0, SIZE: 1
  port :alt_tagctl_miss_unqual_c2 => [:ff_alt_tagctl_miss_unqual_c3, :din]
  port :rclk => [:ff_alt_tagctl_miss_unqual_c3, :clk]
  port [:ff_alt_tagctl_miss_unqual_c3, :q] => :alt_tagctl_miss_unqual_c3
  port :se => [:ff_alt_tagctl_miss_unqual_c3, :se]
  port :ff_alt_tagctl_miss_unqual_c3_si => [:ff_alt_tagctl_miss_unqual_c3, :si]

  instance :ff_tagctl_hit_c3, DffS0, SIZE: 1
  port :tagctl_hit_c2 => [:ff_tagctl_hit_c3, :din]
  port :rclk => [:ff_tagctl_hit_c3, :clk]
  port [:ff_tagctl_hit_c3, :q] => :tagctl_hit_c3
  port :se => [:ff_tagctl_hit_c3, :se]
  port :ff_tagctl_hit_c3_si => [:ff_tagctl_hit_c3, :si]

  instance :ff_tagctl_hit_l2orfb_c3, DffS0, SIZE: 1
  port :tagctl_hit_l2orfb_c2 => [:ff_tagctl_hit_l2orfb_c3, :din]
  port :rclk => [:ff_tagctl_hit_l2orfb_c3, :clk]
  port [:ff_tagctl_hit_l2orfb_c3, :q] => :tagctl_hit_l2orfb_c3
  port :se => [:ff_tagctl_hit_l2orfb_c3, :se]
  port :ff_tagctl_hit_l2orfb_c3_si => [:ff_tagctl_hit_l2orfb_c3, :si]

  instance :ff_tagctl_hit_not_comp_c3, DffS0, SIZE: 1
  port :tagctl_hit_not_comp_c2 => [:ff_tagctl_hit_not_comp_c3, :din]
  port :rclk => [:ff_tagctl_hit_not_comp_c3, :clk]
  port [:ff_tagctl_hit_not_comp_c3, :q] => :tagctl_hit_not_comp_c3
  port :se => [:ff_tagctl_hit_not_comp_c3, :se]
  port :ff_tagctl_hit_not_comp_c3_si => [:ff_tagctl_hit_not_comp_c3, :si]

  instance :ff_encoded_lru_c4, DffS73, SIZE: 4
  port :encoded_lru_way_c3 => [:ff_encoded_lru_c4, :din]
  port :rclk => [:ff_encoded_lru_c4, :clk]
  port [:ff_encoded_lru_c4, :q] => :ff_encoded_lru_c4_q
  port :se => [:ff_encoded_lru_c4, :se]
  port :ff_encoded_lru_c4_si => [:ff_encoded_lru_c4, :si]

  instance :ff_addr5to4_c2, DffS76, SIZE: 2
  port :arbdp_addr5to4_c1 => [:ff_addr5to4_c2, :din]
  port :rclk => [:ff_addr5to4_c2, :clk]
  port [:ff_addr5to4_c2, :q] => :ff_addr5to4_c2_q
  port :se => [:ff_addr5to4_c2, :se]
  port :ff_addr5to4_c2_si => [:ff_addr5to4_c2, :si]

  instance :mux_mux1_col_c1, Mux2ds104, SIZE: 2
  port [:mux_mux1_col_c1, :dout] => :mux_mux1_col_c1_dout
  port :mux_mux1_col_c1_in0 => [:mux_mux1_col_c1, :in0]
  port :addr5to4_c2 => [:mux_mux1_col_c1, :in1]
  port :bist_data_enable_c1 => [:mux_mux1_col_c1, :sel0]
  port :mux_mux1_col_c1_sel1 => [:mux_mux1_col_c1, :sel1]

  instance :mux_mux2_col_c1, Mux2ds104, SIZE: 2
  port [:mux_mux2_col_c1, :dout] => :mux_mux2_col_c1_dout
  port :mux1_col_offset_c1 => [:mux_mux2_col_c1, :in0]
  port :mux_mux2_col_c1_in1 => [:mux_mux2_col_c1, :in1]
  port :mux_mux2_col_c1_sel0 => [:mux_mux2_col_c1, :sel0]
  port :data_array_acc_active_c1 => [:mux_mux2_col_c1, :sel1]

  instance :mux_mux3_col_c1, Mux2ds104, SIZE: 2
  port [:mux_mux3_col_c1, :dout] => :mux_mux3_col_c1_dout
  port :mux2_col_offset_c1 => [:mux_mux3_col_c1, :in0]
  port :mux_mux3_col_c1_in1 => [:mux_mux3_col_c1, :in1]
  port :mux_mux3_col_c1_sel0 => [:mux_mux3_col_c1, :sel0]
  port :arbctl_imiss_vld_c2 => [:mux_mux3_col_c1, :sel1]

  instance :ff_dec_col_offset_prev_c2, DffS73, SIZE: 4
  port :dec_col_offset_prev_c1 => [:ff_dec_col_offset_prev_c2, :din]
  port :rclk => [:ff_dec_col_offset_prev_c2, :clk]
  port [:ff_dec_col_offset_prev_c2, :q] => :ff_dec_col_offset_prev_c2_q
  port :se => [:ff_dec_col_offset_prev_c2, :se]
  port :ff_dec_col_offset_prev_c2_si => [:ff_dec_col_offset_prev_c2, :si]

  instance :ff_bist_data_enable_c2, DffS0, SIZE: 1
  port :bist_data_enable_c1 => [:ff_bist_data_enable_c2, :din]
  port :rclk => [:ff_bist_data_enable_c2, :clk]
  port [:ff_bist_data_enable_c2, :q] => :bist_data_enable_c2
  port :se => [:ff_bist_data_enable_c2, :se]
  port :ff_bist_data_enable_c2_si => [:ff_bist_data_enable_c2, :si]

  instance :mux_mux4_col_c2, Mux2ds94, SIZE: 4
  port [:mux_mux4_col_c2, :dout] => :mux_mux4_col_c2_dout
  port :col_offset_dec_prev_c2 => [:mux_mux4_col_c2, :in0]
  port :dec_col_offset_c2 => [:mux_mux4_col_c2, :in1]
  port :mux_mux4_col_c2_sel0 => [:mux_mux4_col_c2, :sel0]
  port :col_offset_sel_c2 => [:mux_mux4_col_c2, :sel1]

  instance :ff_imiss_tag_hit_c4, DffS0, SIZE: 1
  port :imiss_tag_hit_c3 => [:ff_imiss_tag_hit_c4, :din]
  port :rclk => [:ff_imiss_tag_hit_c4, :clk]
  port [:ff_imiss_tag_hit_c4, :q] => :imiss_tag_hit_c4
  port :se => [:ff_imiss_tag_hit_c4, :se]
  port :ff_imiss_tag_hit_c4_si => [:ff_imiss_tag_hit_c4, :si]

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

  instance :ff_st_to_data_array_c3, DffS0, SIZE: 1
  port :st_to_data_array_c2 => [:ff_st_to_data_array_c3, :din]
  port :rclk => [:ff_st_to_data_array_c3, :clk]
  port [:ff_st_to_data_array_c3, :q] => :st_to_data_array_c3
  port :se => [:ff_st_to_data_array_c3, :se]
  port :ff_st_to_data_array_c3_si => [:ff_st_to_data_array_c3, :si]

  instance :ff_tagctl_spc_rd_vld_c4, DffS0, SIZE: 1
  port :tagctl_spc_rd_vld_c3 => [:ff_tagctl_spc_rd_vld_c4, :din]
  port :rclk => [:ff_tagctl_spc_rd_vld_c4, :clk]
  port [:ff_tagctl_spc_rd_vld_c4, :q] => :tagctl_spc_rd_vld_c4
  port :se => [:ff_tagctl_spc_rd_vld_c4, :se]
  port :ff_tagctl_spc_rd_vld_c4_si => [:ff_tagctl_spc_rd_vld_c4, :si]

  instance :ff_tagctl_spc_rd_vld_c5, DffS0, SIZE: 1
  port :tagctl_spc_rd_vld_c4 => [:ff_tagctl_spc_rd_vld_c5, :din]
  port :rclk => [:ff_tagctl_spc_rd_vld_c5, :clk]
  port [:ff_tagctl_spc_rd_vld_c5, :q] => :tagctl_spc_rd_vld_c5
  port :se => [:ff_tagctl_spc_rd_vld_c5, :se]
  port :ff_tagctl_spc_rd_vld_c5_si => [:ff_tagctl_spc_rd_vld_c5, :si]

  instance :ff_tagctl_spc_rd_vld_c6, DffS0, SIZE: 1
  port :tagctl_spc_rd_vld_c5 => [:ff_tagctl_spc_rd_vld_c6, :din]
  port :rclk => [:ff_tagctl_spc_rd_vld_c6, :clk]
  port [:ff_tagctl_spc_rd_vld_c6, :q] => :tagctl_spc_rd_vld_c6
  port :se => [:ff_tagctl_spc_rd_vld_c6, :se]
  port :ff_tagctl_spc_rd_vld_c6_si => [:ff_tagctl_spc_rd_vld_c6, :si]

  instance :ff_tagctl_spc_rd_vld_c7, DffS0, SIZE: 1
  port :tagctl_spc_rd_vld_c6 => [:ff_tagctl_spc_rd_vld_c7, :din]
  port :rclk => [:ff_tagctl_spc_rd_vld_c7, :clk]
  port [:ff_tagctl_spc_rd_vld_c7, :q] => :tagctl_spc_rd_vld_c7
  port :se => [:ff_tagctl_spc_rd_vld_c7, :se]
  port :ff_tagctl_spc_rd_vld_c7_si => [:ff_tagctl_spc_rd_vld_c7, :si]

  instance :ff_tagctl_bsc_rd_vld_c4, DffS0, SIZE: 1
  port :tagctl_bsc_rd_vld_c3 => [:ff_tagctl_bsc_rd_vld_c4, :din]
  port :rclk => [:ff_tagctl_bsc_rd_vld_c4, :clk]
  port [:ff_tagctl_bsc_rd_vld_c4, :q] => :tagctl_bsc_rd_vld_c4
  port :se => [:ff_tagctl_bsc_rd_vld_c4, :se]
  port :ff_tagctl_bsc_rd_vld_c4_si => [:ff_tagctl_bsc_rd_vld_c4, :si]

  instance :ff_tagctl_bsc_rd_vld_c5, DffS0, SIZE: 1
  port :tagctl_bsc_rd_vld_c4 => [:ff_tagctl_bsc_rd_vld_c5, :din]
  port :rclk => [:ff_tagctl_bsc_rd_vld_c5, :clk]
  port [:ff_tagctl_bsc_rd_vld_c5, :q] => :tagctl_bsc_rd_vld_c5
  port :se => [:ff_tagctl_bsc_rd_vld_c5, :se]
  port :ff_tagctl_bsc_rd_vld_c5_si => [:ff_tagctl_bsc_rd_vld_c5, :si]

  instance :ff_tagctl_bsc_rd_vld_c6, DffS0, SIZE: 1
  port :tagctl_bsc_rd_vld_c5 => [:ff_tagctl_bsc_rd_vld_c6, :din]
  port :rclk => [:ff_tagctl_bsc_rd_vld_c6, :clk]
  port [:ff_tagctl_bsc_rd_vld_c6, :q] => :tagctl_bsc_rd_vld_c6
  port :se => [:ff_tagctl_bsc_rd_vld_c6, :se]
  port :ff_tagctl_bsc_rd_vld_c6_si => [:ff_tagctl_bsc_rd_vld_c6, :si]

  instance :ff_tagctl_bsc_rd_vld_c7, DffS0, SIZE: 1
  port :tagctl_bsc_rd_vld_c6 => [:ff_tagctl_bsc_rd_vld_c7, :din]
  port :rclk => [:ff_tagctl_bsc_rd_vld_c7, :clk]
  port [:ff_tagctl_bsc_rd_vld_c7, :q] => :tagctl_bsc_rd_vld_c7
  port :se => [:ff_tagctl_bsc_rd_vld_c7, :se]
  port :ff_tagctl_bsc_rd_vld_c7_si => [:ff_tagctl_bsc_rd_vld_c7, :si]

  instance :ff_decdp_tagctl_wr_c2, DffS0, SIZE: 1
  port :decdp_tagctl_wr_c1 => [:ff_decdp_tagctl_wr_c2, :din]
  port :rclk => [:ff_decdp_tagctl_wr_c2, :clk]
  port [:ff_decdp_tagctl_wr_c2, :q] => :tagctl_wr_c2
  port :se => [:ff_decdp_tagctl_wr_c2, :se]
  port :ff_decdp_tagctl_wr_c2_si => [:ff_decdp_tagctl_wr_c2, :si]

  instance :ff_prev_rd_wr_c2, DffS0, SIZE: 1
  port :prev_rd_wr_c1 => [:ff_prev_rd_wr_c2, :din]
  port :rclk => [:ff_prev_rd_wr_c2, :clk]
  port [:ff_prev_rd_wr_c2, :q] => :prev_rd_wr_c2
  port :se => [:ff_prev_rd_wr_c2, :se]
  port :ff_prev_rd_wr_c2_si => [:ff_prev_rd_wr_c2, :si]

  instance :ff_pst_with_ctrue_c2, DffS0, SIZE: 1
  port :arbctl_tagctl_pst_with_ctrue_c1 => [:ff_pst_with_ctrue_c2, :din]
  port :rclk => [:ff_pst_with_ctrue_c2, :clk]
  port [:ff_pst_with_ctrue_c2, :q] => :pst_with_ctrue_c2
  port :se => [:ff_pst_with_ctrue_c2, :se]
  port :ff_pst_with_ctrue_c2_si => [:ff_pst_with_ctrue_c2, :si]

  instance :ff_prev_rd_wr_c2_1, DffS0, SIZE: 1
  port :prev_rd_wr_c1 => [:ff_prev_rd_wr_c2_1, :din]
  port :rclk => [:ff_prev_rd_wr_c2_1, :clk]
  port [:ff_prev_rd_wr_c2_1, :q] => :prev_rd_wr_c2_1
  port :se => [:ff_prev_rd_wr_c2_1, :se]
  port :ff_prev_rd_wr_c2_1_si => [:ff_prev_rd_wr_c2_1, :si]

  instance :ff_tagctl_st_to_data_array_c3, DffS0, SIZE: 1
  port :dirty_bit_set_c2 => [:ff_tagctl_st_to_data_array_c3, :din]
  port :rclk => [:ff_tagctl_st_to_data_array_c3, :clk]
  port [:ff_tagctl_st_to_data_array_c3, :q] => :tagctl_st_to_data_array_c3
  port :se => [:ff_tagctl_st_to_data_array_c3, :se]
  port :ff_tagctl_st_to_data_array_c3_si => [:ff_tagctl_st_to_data_array_c3, :si]

  instance :mux_mux1_wen_c1, Mux2ds105, SIZE: 16
  port [:mux_mux1_wen_c1, :dout] => :mux_mux1_wen_c1_dout
  port :bist_word_en_c1 => [:mux_mux1_wen_c1, :in0]
  port :diag_word_en_c2 => [:mux_mux1_wen_c1, :in1]
  port :bist_data_enable_c1 => [:mux_mux1_wen_c1, :sel0]
  port :mux_mux1_wen_c1_sel1 => [:mux_mux1_wen_c1, :sel1]

  instance :mux_mux2_wen_c1, Mux2ds105, SIZE: 16
  port [:mux_mux2_wen_c1, :dout] => :mux_mux2_wen_c1_dout
  port :mux1_wen_c1 => [:mux_mux2_wen_c1, :in0]
  port :data_ecc_wen_c1 => [:mux_mux2_wen_c1, :in1]
  port :bist_or_diag_acc_c1 => [:mux_mux2_wen_c1, :sel0]
  port :mux_mux2_wen_c1_sel1 => [:mux_mux2_wen_c1, :sel1]

  instance :ff_prev_wen_c1, DffS66, SIZE: 16
  port :prev_wen_c1 => [:ff_prev_wen_c1, :din]
  port :rclk => [:ff_prev_wen_c1, :clk]
  port [:ff_prev_wen_c1, :q] => :ff_prev_wen_c1_q
  port :se => [:ff_prev_wen_c1, :se]
  port :ff_prev_wen_c1_si => [:ff_prev_wen_c1, :si]

  instance :ff_sel_prev_wen_c2, DffS0, SIZE: 1
  port :sel_prev_wen_c1 => [:ff_sel_prev_wen_c2, :din]
  port :rclk => [:ff_sel_prev_wen_c2, :clk]
  port [:ff_sel_prev_wen_c2, :q] => :sel_prev_wen_c2
  port :se => [:ff_sel_prev_wen_c2, :se]
  port :ff_sel_prev_wen_c2_si => [:ff_sel_prev_wen_c2, :si]

  instance :ff_dec_word_addr_c2, DffS66, SIZE: 16
  port :dec_word_addr_c1 => [:ff_dec_word_addr_c2, :din]
  port :rclk => [:ff_dec_word_addr_c2, :clk]
  port [:ff_dec_word_addr_c2, :q] => :ff_dec_word_addr_c2_q
  port :se => [:ff_dec_word_addr_c2, :se]
  port :ff_dec_word_addr_c2_si => [:ff_dec_word_addr_c2, :si]

  instance :mux_word_en_c2, Mux2ds105, SIZE: 16
  port [:mux_word_en_c2, :dout] => :mux_word_en_c2_dout
  port :word_en_c2 => [:mux_word_en_c2, :in0]
  port :prev_wen_c2 => [:mux_word_en_c2, :in1]
  port :mux_word_en_c2_sel0 => [:mux_word_en_c2, :sel0]
  port :sel_prev_wen_c2 => [:mux_word_en_c2, :sel1]

  instance :mux_tmp_word_en_c2, Mux2ds105, SIZE: 16
  port [:mux_tmp_word_en_c2, :dout] => :mux_tmp_word_en_c2_dout
  port :word_en_c2 => [:mux_tmp_word_en_c2, :in0]
  port :prev_wen_c2 => [:mux_tmp_word_en_c2, :in1]
  port :mux_tmp_word_en_c2_sel0 => [:mux_tmp_word_en_c2, :sel0]
  port :sel_prev_wen_c2 => [:mux_tmp_word_en_c2, :sel1]

  instance :ff_tecc_c2, DffS0, SIZE: 1
  port :arbdp_tecc_c1 => [:ff_tecc_c2, :din]
  port :rclk => [:ff_tecc_c2, :clk]
  port [:ff_tecc_c2, :q] => :tecc_c2
  port :se => [:ff_tecc_c2, :se]
  port :ff_tecc_c2_si => [:ff_tecc_c2, :si]

  instance :ff_scrub_fsm_cnt, DffreS, SIZE: 4
  port :scrub_fsm_cnt_plus1 => [:ff_scrub_fsm_cnt, :din]
  port :scrub_fsm_reset => [:ff_scrub_fsm_cnt, :rst]
  port :scrub_fsm_en => [:ff_scrub_fsm_cnt, :en]
  port :rclk => [:ff_scrub_fsm_cnt, :clk]
  port [:ff_scrub_fsm_cnt, :q] => :ff_scrub_fsm_cnt_q
  port :se => [:ff_scrub_fsm_cnt, :se]
  port :ff_scrub_fsm_cnt_si => [:ff_scrub_fsm_cnt, :si]

  instance :ff_scrub_addr_cnt, DffreS106, SIZE: 7
  port :scrub_addr_cnt_plus1 => [:ff_scrub_addr_cnt, :din]
  port :scrub_addr_reset => [:ff_scrub_addr_cnt, :rst]
  port :scrub_addr_en => [:ff_scrub_addr_cnt, :en]
  port :rclk => [:ff_scrub_addr_cnt, :clk]
  port [:ff_scrub_addr_cnt, :q] => :ff_scrub_addr_cnt_q
  port :se => [:ff_scrub_addr_cnt, :se]
  port :ff_scrub_addr_cnt_si => [:ff_scrub_addr_cnt, :si]

  instance :ff_decc_tag_acc_en_px2, DffreS107, SIZE: 1
  port :decc_tag_acc_en_px1 => [:ff_decc_tag_acc_en_px2, :din]
  port :scrub_fsm_reset => [:ff_decc_tag_acc_en_px2, :rst]
  port :scrub_fsm_en => [:ff_decc_tag_acc_en_px2, :en]
  port :rclk => [:ff_decc_tag_acc_en_px2, :clk]
  port [:ff_decc_tag_acc_en_px2, :q] => :decc_tag_acc_en_px2
  port :se => [:ff_decc_tag_acc_en_px2, :se]
  port :ff_decc_tag_acc_en_px2_si => [:ff_decc_tag_acc_en_px2, :si]

  instance :ff_scrub_way_vld_c3, DffS0, SIZE: 1
  port :scrub_way_vld_c2 => [:ff_scrub_way_vld_c3, :din]
  port :rclk => [:ff_scrub_way_vld_c3, :clk]
  port [:ff_scrub_way_vld_c3, :q] => :scrub_way_vld_c3
  port :se => [:ff_scrub_way_vld_c3, :se]
  port :ff_scrub_way_vld_c3_si => [:ff_scrub_way_vld_c3, :si]

  instance :ff_scrub_way_vld_c4, DffS0, SIZE: 1
  port :scrub_way_vld_c3 => [:ff_scrub_way_vld_c4, :din]
  port :rclk => [:ff_scrub_way_vld_c4, :clk]
  port [:ff_scrub_way_vld_c4, :q] => :scrub_way_vld_c4
  port :se => [:ff_scrub_way_vld_c4, :se]
  port :ff_scrub_way_vld_c4_si => [:ff_scrub_way_vld_c4, :si]

  instance :ff_scrub_way_vld_c5, DffS0, SIZE: 1
  port :scrub_way_vld_c4 => [:ff_scrub_way_vld_c5, :din]
  port :rclk => [:ff_scrub_way_vld_c5, :clk]
  port [:ff_scrub_way_vld_c5, :q] => :scrub_way_vld_c5
  port :se => [:ff_scrub_way_vld_c5, :se]
  port :ff_scrub_way_vld_c5_si => [:ff_scrub_way_vld_c5, :si]

  instance :ff_scrub_way_vld_c6, DffS0, SIZE: 1
  port :scrub_way_vld_c5 => [:ff_scrub_way_vld_c6, :din]
  port :rclk => [:ff_scrub_way_vld_c6, :clk]
  port [:ff_scrub_way_vld_c6, :q] => :scrub_way_vld_c6
  port :se => [:ff_scrub_way_vld_c6, :se]
  port :ff_scrub_way_vld_c6_si => [:ff_scrub_way_vld_c6, :si]

  instance :ff_scrub_way_vld_c7, DffS0, SIZE: 1
  port :scrub_way_vld_c6 => [:ff_scrub_way_vld_c7, :din]
  port :rclk => [:ff_scrub_way_vld_c7, :clk]
  port [:ff_scrub_way_vld_c7, :q] => :scrub_way_vld_c7
  port :se => [:ff_scrub_way_vld_c7, :se]
  port :ff_scrub_way_vld_c7_si => [:ff_scrub_way_vld_c7, :si]

  instance :ff_scrub_rd_vld_c8, DffS0, SIZE: 1
  port :tagctl_scrub_rd_vld_c7 => [:ff_scrub_rd_vld_c8, :din]
  port :rclk => [:ff_scrub_rd_vld_c8, :clk]
  port [:ff_scrub_rd_vld_c8, :q] => :scrub_rd_vld_c8
  port :se => [:ff_scrub_rd_vld_c8, :se]
  port :ff_scrub_rd_vld_c8_si => [:ff_scrub_rd_vld_c8, :si]

  instance :ff_scrub_wr_disable_c9, DffS0, SIZE: 1
  port :scrub_wr_disable_c8 => [:ff_scrub_wr_disable_c9, :din]
  port :rclk => [:ff_scrub_wr_disable_c9, :clk]
  port [:ff_scrub_wr_disable_c9, :q] => :scrub_wr_disable_c9
  port :se => [:ff_scrub_wr_disable_c9, :se]
  port :ff_scrub_wr_disable_c9_si => [:ff_scrub_wr_disable_c9, :si]

  instance :mux_fb_word_en_c2, Mux2ds105, SIZE: 16
  port [:mux_fb_word_en_c2, :dout] => :mux_fb_word_en_c2_dout
  port :dram_fbd_wen_r1 => [:mux_fb_word_en_c2, :in0]
  port :fbd_word_en_c2 => [:mux_fb_word_en_c2, :in1]
  port :mux_fb_word_en_c2_sel0 => [:mux_fb_word_en_c2, :sel0]
  port :sel_store_wen => [:mux_fb_word_en_c2, :sel1]

  instance :ff_scbuf_fbwr_wen_r2, DffS66, SIZE: 16
  port :sctag_scbuf_fbwr_wen_r1 => [:ff_scbuf_fbwr_wen_r2, :din]
  port :rclk => [:ff_scbuf_fbwr_wen_r2, :clk]
  port [:ff_scbuf_fbwr_wen_r2, :q] => :ff_scbuf_fbwr_wen_r2_q
  port :se => [:ff_scbuf_fbwr_wen_r2, :se]
  port :ff_scbuf_fbwr_wen_r2_si => [:ff_scbuf_fbwr_wen_r2, :si]

  instance :ff_data_vld_r3, DffS0, SIZE: 1
  port :dram_sctag_data_vld_r1 => [:ff_data_vld_r3, :din]
  port :rclk => [:ff_data_vld_r3, :clk]
  port [:ff_data_vld_r3, :q] => :dram_sctag_data_vld_r2
  port :se => [:ff_data_vld_r3, :se]
  port :ff_data_vld_r3_si => [:ff_data_vld_r3, :si]

  instance :ff_imiss_vld_c3, DffS0, SIZE: 1
  port :arbctl_imiss_vld_c2 => [:ff_imiss_vld_c3, :din]
  port :rclk => [:ff_imiss_vld_c3, :clk]
  port [:ff_imiss_vld_c3, :q] => :imiss_vld_c3
  port :se => [:ff_imiss_vld_c3, :se]
  port :ff_imiss_vld_c3_si => [:ff_imiss_vld_c3, :si]

  instance :ff_imiss_hit_c4, DffS0, SIZE: 1
  port :imiss_hit_c3 => [:ff_imiss_hit_c4, :din]
  port :rclk => [:ff_imiss_hit_c4, :clk]
  port [:ff_imiss_hit_c4, :q] => :imiss_hit_c4
  port :se => [:ff_imiss_hit_c4, :se]
  port :ff_imiss_hit_c4_si => [:ff_imiss_hit_c4, :si]

  instance :ff_imiss_hit_c5, DffS0, SIZE: 1
  port :imiss_hit_c4 => [:ff_imiss_hit_c5, :din]
  port :rclk => [:ff_imiss_hit_c5, :clk]
  port [:ff_imiss_hit_c5, :q] => :imiss_hit_c5
  port :se => [:ff_imiss_hit_c5, :se]
  port :ff_imiss_hit_c5_si => [:ff_imiss_hit_c5, :si]

  instance :ff_swap_inst_c3, DffS0, SIZE: 1
  port :decdp_swap_inst_c2 => [:ff_swap_inst_c3, :din]
  port :rclk => [:ff_swap_inst_c3, :clk]
  port [:ff_swap_inst_c3, :q] => :swap_inst_c3
  port :se => [:ff_swap_inst_c3, :se]
  port :ff_swap_inst_c3_si => [:ff_swap_inst_c3, :si]

  instance :ff_pst_no_ctrue_c3, DffS0, SIZE: 1
  port :arbdp_tagctl_pst_no_ctrue_c2 => [:ff_pst_no_ctrue_c3, :din]
  port :rclk => [:ff_pst_no_ctrue_c3, :clk]
  port [:ff_pst_no_ctrue_c3, :q] => :pst_no_ctrue_c3
  port :se => [:ff_pst_no_ctrue_c3, :se]
  port :ff_pst_no_ctrue_c3_si => [:ff_pst_no_ctrue_c3, :si]

  instance :ff_cas1_inst_c3, DffS0, SIZE: 1
  port :decdp_cas1_inst_c2 => [:ff_cas1_inst_c3, :din]
  port :rclk => [:ff_cas1_inst_c3, :clk]
  port [:ff_cas1_inst_c3, :q] => :cas1_inst_c3
  port :se => [:ff_cas1_inst_c3, :se]
  port :ff_cas1_inst_c3_si => [:ff_cas1_inst_c3, :si]

  instance :ff_ld_inst_c3, DffS0, SIZE: 1
  port :decdp_ld_inst_c2 => [:ff_ld_inst_c3, :din]
  port :rclk => [:ff_ld_inst_c3, :clk]
  port [:ff_ld_inst_c3, :q] => :ld_inst_c3
  port :se => [:ff_ld_inst_c3, :se]
  port :ff_ld_inst_c3_si => [:ff_ld_inst_c3, :si]

  instance :ff_ld_hit_c4, DffS0, SIZE: 1
  port :ld_hit_c3 => [:ff_ld_hit_c4, :din]
  port :rclk => [:ff_ld_hit_c4, :clk]
  port [:ff_ld_hit_c4, :q] => :ld_hit_c4
  port :se => [:ff_ld_hit_c4, :se]
  port :ff_ld_hit_c4_si => [:ff_ld_hit_c4, :si]

  instance :ff_ld_hit_c5, DffS0, SIZE: 1
  port :ld_hit_c4 => [:ff_ld_hit_c5, :din]
  port :rclk => [:ff_ld_hit_c5, :clk]
  port [:ff_ld_hit_c5, :q] => :ld_hit_c5
  port :se => [:ff_ld_hit_c5, :se]
  port :ff_ld_hit_c5_si => [:ff_ld_hit_c5, :si]

  instance :ff_inst_vld_c3, DffS0, SIZE: 1
  port :arbctl_tagctl_inst_vld_c2 => [:ff_inst_vld_c3, :din]
  port :rclk => [:ff_inst_vld_c3, :clk]
  port [:ff_inst_vld_c3, :q] => :inst_vld_c3
  port :se => [:ff_inst_vld_c3, :se]
  port :ff_inst_vld_c3_si => [:ff_inst_vld_c3, :si]

  instance :ff_inst_diag_c3, DffS0, SIZE: 1
  port :arbctl_inst_diag_c2 => [:ff_inst_diag_c3, :din]
  port :rclk => [:ff_inst_diag_c3, :clk]
  port [:ff_inst_diag_c3, :q] => :inst_diag_c3
  port :se => [:ff_inst_diag_c3, :se]
  port :ff_inst_diag_c3_si => [:ff_inst_diag_c3, :si]

  instance :ff_inst_mb_c3, DffS0, SIZE: 1
  port :arbdp_inst_mb_c2 => [:ff_inst_mb_c3, :din]
  port :rclk => [:ff_inst_mb_c3, :clk]
  port [:ff_inst_mb_c3, :q] => :inst_mb_c3
  port :se => [:ff_inst_mb_c3, :se]
  port :ff_inst_mb_c3_si => [:ff_inst_mb_c3, :si]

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

  instance :ff_mbctl_hit_unqual_c3, DffS0, SIZE: 1
  port :mbctl_tagctl_hit_unqual_c2 => [:ff_mbctl_hit_unqual_c3, :din]
  port :rclk => [:ff_mbctl_hit_unqual_c3, :clk]
  port [:ff_mbctl_hit_unqual_c3, :q] => :mbctl_hit_unqual_c3
  port :se => [:ff_mbctl_hit_unqual_c3, :se]
  port :ff_mbctl_hit_unqual_c3_si => [:ff_mbctl_hit_unqual_c3, :si]

  instance :ff_inst_dep_c3, DffS0, SIZE: 1
  port :arbdp_inst_dep_c2 => [:ff_inst_dep_c3, :din]
  port :rclk => [:ff_inst_dep_c3, :clk]
  port [:ff_inst_dep_c3, :q] => :inst_dep_c3
  port :se => [:ff_inst_dep_c3, :se]
  port :ff_inst_dep_c3_si => [:ff_inst_dep_c3, :si]

  instance :ff_store_inst_c3, DffS0, SIZE: 1
  port :decdp_st_inst_c2 => [:ff_store_inst_c3, :din]
  port :rclk => [:ff_store_inst_c3, :clk]
  port [:ff_store_inst_c3, :q] => :store_inst_c3
  port :se => [:ff_store_inst_c3, :se]
  port :ff_store_inst_c3_si => [:ff_store_inst_c3, :si]

  instance :ff_store_inst_c4, DffS0, SIZE: 1
  port :store_inst_c3 => [:ff_store_inst_c4, :din]
  port :rclk => [:ff_store_inst_c4, :clk]
  port [:ff_store_inst_c4, :q] => :store_inst_c4
  port :se => [:ff_store_inst_c4, :se]
  port :ff_store_inst_c4_si => [:ff_store_inst_c4, :si]

  instance :ff_store_inst_c5, DffS0, SIZE: 1
  port :store_inst_c4 => [:ff_store_inst_c5, :din]
  port :rclk => [:ff_store_inst_c5, :clk]
  port [:ff_store_inst_c5, :q] => :store_inst_c5
  port :se => [:ff_store_inst_c5, :se]
  port :ff_store_inst_c5_si => [:ff_store_inst_c5, :si]

  instance :ff_cas2_from_mb_c3, DffS0, SIZE: 1
  port :decdp_cas2_from_mb_c2 => [:ff_cas2_from_mb_c3, :din]
  port :rclk => [:ff_cas2_from_mb_c3, :clk]
  port [:ff_cas2_from_mb_c3, :q] => :cas2_from_mb_c3
  port :se => [:ff_cas2_from_mb_c3, :se]
  port :ff_cas2_from_mb_c3_si => [:ff_cas2_from_mb_c3, :si]

  instance :ff_pst_with_ctrue_c3, DffS0, SIZE: 1
  port :pst_with_ctrue_c2 => [:ff_pst_with_ctrue_c3, :din]
  port :rclk => [:ff_pst_with_ctrue_c3, :clk]
  port [:ff_pst_with_ctrue_c3, :q] => :pst_with_ctrue_c3
  port :se => [:ff_pst_with_ctrue_c3, :se]
  port :ff_pst_with_ctrue_c3_si => [:ff_pst_with_ctrue_c3, :si]

  instance :ff_inval_inst_c3, DffS0, SIZE: 1
  port :arbctl_inval_inst_c2 => [:ff_inval_inst_c3, :din]
  port :rclk => [:ff_inval_inst_c3, :clk]
  port [:ff_inval_inst_c3, :q] => :inval_inst_c3
  port :se => [:ff_inval_inst_c3, :se]
  port :ff_inval_inst_c3_si => [:ff_inval_inst_c3, :si]

  instance :ff_strstore_c3, DffS0, SIZE: 1
  port :decdp_strst_inst_c2 => [:ff_strstore_c3, :din]
  port :rclk => [:ff_strstore_c3, :clk]
  port [:ff_strstore_c3, :q] => :strstore_inst_c3
  port :se => [:ff_strstore_c3, :se]
  port :ff_strstore_c3_si => [:ff_strstore_c3, :si]

  instance :ff_diag_rd_en_c3, DffS0, SIZE: 1
  port :arbctl_csr_rd_en_c3 => [:ff_diag_rd_en_c3, :din]
  port :rclk => [:ff_diag_rd_en_c3, :clk]
  port [:ff_diag_rd_en_c3, :q] => :csr_rd_en_c4
  port :se => [:ff_diag_rd_en_c3, :se]
  port :ff_diag_rd_en_c3_si => [:ff_diag_rd_en_c3, :si]

  instance :ff_diag_wr_en_c3, DffS0, SIZE: 1
  port :arbctl_csr_wr_en_c3 => [:ff_diag_wr_en_c3, :din]
  port :rclk => [:ff_diag_wr_en_c3, :clk]
  port [:ff_diag_wr_en_c3, :q] => :csr_wr_en_c4
  port :se => [:ff_diag_wr_en_c3, :se]
  port :ff_diag_wr_en_c3_si => [:ff_diag_wr_en_c3, :si]

  instance :ff_diag_complete_c4, DffS0, SIZE: 1
  port :arbctl_diag_complete_c3 => [:ff_diag_complete_c4, :din]
  port :rclk => [:ff_diag_complete_c4, :clk]
  port [:ff_diag_complete_c4, :q] => :diag_complete_c4
  port :se => [:ff_diag_complete_c4, :se]
  port :ff_diag_complete_c4_si => [:ff_diag_complete_c4, :si]

  instance :ff_tecc_c3, DffS0, SIZE: 1
  port :tecc_c2 => [:ff_tecc_c3, :din]
  port :rclk => [:ff_tecc_c3, :clk]
  port [:ff_tecc_c3, :q] => :tecc_c3
  port :se => [:ff_tecc_c3, :se]
  port :ff_tecc_c3_si => [:ff_tecc_c3, :si]

  instance :ff_tagctl_hit_unqual_c3, DffS0, SIZE: 1
  port :tagctl_hit_unqual_c2 => [:ff_tagctl_hit_unqual_c3, :din]
  port :rclk => [:ff_tagctl_hit_unqual_c3, :clk]
  port [:ff_tagctl_hit_unqual_c3, :q] => :tagctl_hit_unqual_c3
  port :se => [:ff_tagctl_hit_unqual_c3, :se]
  port :ff_tagctl_hit_unqual_c3_si => [:ff_tagctl_hit_unqual_c3, :si]

  instance :ff_st_ack_c4, DffS0, SIZE: 1
  port :st_ack_c3 => [:ff_st_ack_c4, :din]
  port :rclk => [:ff_st_ack_c4, :clk]
  port [:ff_st_ack_c4, :q] => :st_ack_c4
  port :se => [:ff_st_ack_c4, :se]
  port :ff_st_ack_c4_si => [:ff_st_ack_c4, :si]

  instance :ff_st_ack_c5, DffS0, SIZE: 1
  port :st_ack_c4 => [:ff_st_ack_c5, :din]
  port :rclk => [:ff_st_ack_c5, :clk]
  port [:ff_st_ack_c5, :q] => :st_ack_c5
  port :se => [:ff_st_ack_c5, :se]
  port :ff_st_ack_c5_si => [:ff_st_ack_c5, :si]

  instance :ff_tagctl_hit_c4, DffS0, SIZE: 1
  port :tagctl_hit_c3 => [:ff_tagctl_hit_c4, :din]
  port :rclk => [:ff_tagctl_hit_c4, :clk]
  port [:ff_tagctl_hit_c4, :q] => :tagctl_hit_c4
  port :se => [:ff_tagctl_hit_c4, :se]
  port :ff_tagctl_hit_c4_si => [:ff_tagctl_hit_c4, :si]

  instance :ff_tagctl_hit_c5, DffS0, SIZE: 1
  port :tagctl_hit_c4 => [:ff_tagctl_hit_c5, :din]
  port :rclk => [:ff_tagctl_hit_c5, :clk]
  port [:ff_tagctl_hit_c5, :q] => :tagctl_hit_c5
  port :se => [:ff_tagctl_hit_c5, :se]
  port :ff_tagctl_hit_c5_si => [:ff_tagctl_hit_c5, :si]

  instance :ff_st_req_c4, DffS0, SIZE: 1
  port :st_req_c3 => [:ff_st_req_c4, :din]
  port :rclk => [:ff_st_req_c4, :clk]
  port [:ff_st_req_c4, :q] => :st_req_c4
  port :se => [:ff_st_req_c4, :se]
  port :ff_st_req_c4_si => [:ff_st_req_c4, :si]

  instance :ff_st_req_c5, DffS0, SIZE: 1
  port :st_req_c4 => [:ff_st_req_c5, :din]
  port :rclk => [:ff_st_req_c5, :clk]
  port [:ff_st_req_c5, :q] => :st_req_c5
  port :se => [:ff_st_req_c5, :se]
  port :ff_st_req_c5_si => [:ff_st_req_c5, :si]

  instance :ff_strst_ack_c4, DffS0, SIZE: 1
  port :strst_ack_c3 => [:ff_strst_ack_c4, :din]
  port :rclk => [:ff_strst_ack_c4, :clk]
  port [:ff_strst_ack_c4, :q] => :strst_ack_c4
  port :se => [:ff_strst_ack_c4, :se]
  port :ff_strst_ack_c4_si => [:ff_strst_ack_c4, :si]

  instance :ff_strst_ack_c5, DffS0, SIZE: 1
  port :strst_ack_c4 => [:ff_strst_ack_c5, :din]
  port :rclk => [:ff_strst_ack_c5, :clk]
  port [:ff_strst_ack_c5, :q] => :strst_ack_c5
  port :se => [:ff_strst_ack_c5, :se]
  port :ff_strst_ack_c5_si => [:ff_strst_ack_c5, :si]

  instance :ff_rmo_st_ack_c4, DffS0, SIZE: 1
  port :rmo_st_ack_c3 => [:ff_rmo_st_ack_c4, :din]
  port :rclk => [:ff_rmo_st_ack_c4, :clk]
  port [:ff_rmo_st_ack_c4, :q] => :rmo_st_ack_c4
  port :se => [:ff_rmo_st_ack_c4, :se]
  port :ff_rmo_st_ack_c4_si => [:ff_rmo_st_ack_c4, :si]

  instance :ff_rmo_st_ack_c5, DffS0, SIZE: 1
  port :rmo_st_ack_c4 => [:ff_rmo_st_ack_c5, :din]
  port :rclk => [:ff_rmo_st_ack_c5, :clk]
  port [:ff_rmo_st_ack_c5, :q] => :rmo_st_ack_c5
  port :se => [:ff_rmo_st_ack_c5, :se]
  port :ff_rmo_st_ack_c5_si => [:ff_rmo_st_ack_c5, :si]

  instance :ff_nonmem_comp_c5, DffS0, SIZE: 1
  port :nonmem_comp_c4 => [:ff_nonmem_comp_c5, :din]
  port :rclk => [:ff_nonmem_comp_c5, :clk]
  port [:ff_nonmem_comp_c5, :q] => :nonmem_comp_c5
  port :se => [:ff_nonmem_comp_c5, :se]
  port :ff_nonmem_comp_c5_si => [:ff_nonmem_comp_c5, :si]

  instance :ff_nonmem_comp_c6, DffS0, SIZE: 1
  port :nonmem_comp_c5 => [:ff_nonmem_comp_c6, :din]
  port :rclk => [:ff_nonmem_comp_c6, :clk]
  port [:ff_nonmem_comp_c6, :q] => :nonmem_comp_c6
  port :se => [:ff_nonmem_comp_c6, :se]
  port :ff_nonmem_comp_c6_si => [:ff_nonmem_comp_c6, :si]

  instance :ff_st_with_ctrue_c3, DffS0, SIZE: 1
  port :decdp_st_with_ctrue_c2 => [:ff_st_with_ctrue_c3, :din]
  port :rclk => [:ff_st_with_ctrue_c3, :clk]
  port [:ff_st_with_ctrue_c3, :q] => :st_with_ctrue_c3
  port :se => [:ff_st_with_ctrue_c3, :se]
  port :ff_st_with_ctrue_c3_si => [:ff_st_with_ctrue_c3, :si]

  instance :ff_mbctl_uerr_c3, DffS0, SIZE: 1
  port :mbctl_uncorr_err_c2 => [:ff_mbctl_uerr_c3, :din]
  port :rclk => [:ff_mbctl_uerr_c3, :clk]
  port [:ff_mbctl_uerr_c3, :q] => :mbctl_uerr_c3
  port :se => [:ff_mbctl_uerr_c3, :se]
  port :ff_mbctl_uerr_c3_si => [:ff_mbctl_uerr_c3, :si]

  instance :ff_mbctl_cerr_c3, DffS0, SIZE: 1
  port :mbctl_corr_err_c2 => [:ff_mbctl_cerr_c3, :din]
  port :rclk => [:ff_mbctl_cerr_c3, :clk]
  port [:ff_mbctl_cerr_c3, :q] => :mbctl_cerr_c3
  port :se => [:ff_mbctl_cerr_c3, :se]
  port :ff_mbctl_cerr_c3_si => [:ff_mbctl_cerr_c3, :si]

  instance :ff_uerr_ack_tmp_c4, DffS0, SIZE: 1
  port :uerr_ack_tmp_c3 => [:ff_uerr_ack_tmp_c4, :din]
  port :rclk => [:ff_uerr_ack_tmp_c4, :clk]
  port [:ff_uerr_ack_tmp_c4, :q] => :uerr_ack_tmp_c4
  port :se => [:ff_uerr_ack_tmp_c4, :se]
  port :ff_uerr_ack_tmp_c4_si => [:ff_uerr_ack_tmp_c4, :si]

  instance :ff_uerr_ack_c4, DffS0, SIZE: 1
  port :uerr_ack_c3 => [:ff_uerr_ack_c4, :din]
  port :rclk => [:ff_uerr_ack_c4, :clk]
  port [:ff_uerr_ack_c4, :q] => :uerr_ack_c4
  port :se => [:ff_uerr_ack_c4, :se]
  port :ff_uerr_ack_c4_si => [:ff_uerr_ack_c4, :si]

  instance :ff_uerr_ack_c5, DffS0, SIZE: 1
  port :uerr_ack_c4 => [:ff_uerr_ack_c5, :din]
  port :rclk => [:ff_uerr_ack_c5, :clk]
  port [:ff_uerr_ack_c5, :q] => :uerr_ack_c5
  port :se => [:ff_uerr_ack_c5, :se]
  port :ff_uerr_ack_c5_si => [:ff_uerr_ack_c5, :si]

  instance :ff_error_ceen_d1, DffS0, SIZE: 1
  port :error_ceen => [:ff_error_ceen_d1, :din]
  port :rclk => [:ff_error_ceen_d1, :clk]
  port [:ff_error_ceen_d1, :q] => :error_ceen_d1
  port :se => [:ff_error_ceen_d1, :se]
  port :ff_error_ceen_d1_si => [:ff_error_ceen_d1, :si]

  instance :ff_error_nceen_d1, DffS0, SIZE: 1
  port :error_nceen => [:ff_error_nceen_d1, :din]
  port :rclk => [:ff_error_nceen_d1, :clk]
  port [:ff_error_nceen_d1, :q] => :error_nceen_d1
  port :se => [:ff_error_nceen_d1, :se]
  port :ff_error_nceen_d1_si => [:ff_error_nceen_d1, :si]

  instance :ff_cerr_ack_tmp_c4, DffS0, SIZE: 1
  port :cerr_ack_tmp_c3 => [:ff_cerr_ack_tmp_c4, :din]
  port :rclk => [:ff_cerr_ack_tmp_c4, :clk]
  port [:ff_cerr_ack_tmp_c4, :q] => :cerr_ack_tmp_c4
  port :se => [:ff_cerr_ack_tmp_c4, :se]
  port :ff_cerr_ack_tmp_c4_si => [:ff_cerr_ack_tmp_c4, :si]

  instance :ff_cerr_ack_c4, DffS0, SIZE: 1
  port :cerr_ack_c3 => [:ff_cerr_ack_c4, :din]
  port :rclk => [:ff_cerr_ack_c4, :clk]
  port [:ff_cerr_ack_c4, :q] => :cerr_ack_c4
  port :se => [:ff_cerr_ack_c4, :se]
  port :ff_cerr_ack_c4_si => [:ff_cerr_ack_c4, :si]

  instance :ff_cerr_ack_c5, DffS0, SIZE: 1
  port :cerr_ack_c4 => [:ff_cerr_ack_c5, :din]
  port :rclk => [:ff_cerr_ack_c5, :clk]
  port [:ff_cerr_ack_c5, :q] => :cerr_ack_c5
  port :se => [:ff_cerr_ack_c5, :se]
  port :ff_cerr_ack_c5_si => [:ff_cerr_ack_c5, :si]

  instance :ff_inst_int_c3, DffS0, SIZE: 1
  port :decdp_inst_int_c2 => [:ff_inst_int_c3, :din]
  port :rclk => [:ff_inst_int_c3, :clk]
  port [:ff_inst_int_c3, :q] => :inst_int_c3
  port :se => [:ff_inst_int_c3, :se]
  port :ff_inst_int_c3_si => [:ff_inst_int_c3, :si]

  instance :ff_int_ack_c4, DffS0, SIZE: 1
  port :int_ack_c3 => [:ff_int_ack_c4, :din]
  port :rclk => [:ff_int_ack_c4, :clk]
  port [:ff_int_ack_c4, :q] => :int_ack_c4
  port :se => [:ff_int_ack_c4, :se]
  port :ff_int_ack_c4_si => [:ff_int_ack_c4, :si]

  instance :ff_int_ack_c5, DffS0, SIZE: 1
  port :int_ack_c4 => [:ff_int_ack_c5, :din]
  port :rclk => [:ff_int_ack_c5, :clk]
  port [:ff_int_ack_c5, :q] => :int_ack_c5
  port :se => [:ff_int_ack_c5, :se]
  port :ff_int_ack_c5_si => [:ff_int_ack_c5, :si]

  instance :ff_fwd_req_c3, DffS0, SIZE: 1
  port :decdp_fwd_req_c2 => [:ff_fwd_req_c3, :din]
  port :rclk => [:ff_fwd_req_c3, :clk]
  port [:ff_fwd_req_c3, :q] => :fwd_req_c3
  port :se => [:ff_fwd_req_c3, :se]
  port :ff_fwd_req_c3_si => [:ff_fwd_req_c3, :si]

  instance :ff_fwd_req_vld_diag_c4, DffS0, SIZE: 1
  port :fwd_req_vld_diag_c3 => [:ff_fwd_req_vld_diag_c4, :din]
  port :rclk => [:ff_fwd_req_vld_diag_c4, :clk]
  port [:ff_fwd_req_vld_diag_c4, :q] => :fwd_req_vld_diag_c4
  port :se => [:ff_fwd_req_vld_diag_c4, :se]
  port :ff_fwd_req_vld_diag_c4_si => [:ff_fwd_req_vld_diag_c4, :si]

  instance :ff_fwd_req_ret_c4, DffS0, SIZE: 1
  port :fwd_req_ret_c3 => [:ff_fwd_req_ret_c4, :din]
  port :rclk => [:ff_fwd_req_ret_c4, :clk]
  port [:ff_fwd_req_ret_c4, :q] => :fwd_req_ret_c4
  port :se => [:ff_fwd_req_ret_c4, :se]
  port :ff_fwd_req_ret_c4_si => [:ff_fwd_req_ret_c4, :si]

  instance :ff_fwd_req_ret_c5, DffS0, SIZE: 1
  port :fwd_req_ret_c4 => [:ff_fwd_req_ret_c5, :din]
  port :rclk => [:ff_fwd_req_ret_c5, :clk]
  port [:ff_fwd_req_ret_c5, :q] => :fwd_req_ret_c5
  port :se => [:ff_fwd_req_ret_c5, :se]
  port :ff_fwd_req_ret_c5_si => [:ff_fwd_req_ret_c5, :si]

  instance :ff_fwd_req_ld_c4, DffS0, SIZE: 1
  port :fwd_req_ld_c3 => [:ff_fwd_req_ld_c4, :din]
  port :rclk => [:ff_fwd_req_ld_c4, :clk]
  port [:ff_fwd_req_ld_c4, :q] => :fwd_req_ld_c4
  port :se => [:ff_fwd_req_ld_c4, :se]
  port :ff_fwd_req_ld_c4_si => [:ff_fwd_req_ld_c4, :si]

  instance :ff_fwd_req_ld_c5, DffS0, SIZE: 1
  port :fwd_req_ld_c4 => [:ff_fwd_req_ld_c5, :din]
  port :rclk => [:ff_fwd_req_ld_c5, :clk]
  port [:ff_fwd_req_ld_c5, :q] => :fwd_req_ld_c5
  port :se => [:ff_fwd_req_ld_c5, :se]
  port :ff_fwd_req_ld_c5_si => [:ff_fwd_req_ld_c5, :si]

  instance :ff_fwd_req_ld_c6, DffS0, SIZE: 1
  port :fwd_req_ld_c5 => [:ff_fwd_req_ld_c6, :din]
  port :rclk => [:ff_fwd_req_ld_c6, :clk]
  port [:ff_fwd_req_ld_c6, :q] => :fwd_req_ld_c6
  port :se => [:ff_fwd_req_ld_c6, :se]
  port :ff_fwd_req_ld_c6_si => [:ff_fwd_req_ld_c6, :si]

  instance :ff_ld64_inst_c3, DffS0, SIZE: 1
  port :ld64_inst_c2 => [:ff_ld64_inst_c3, :din]
  port :rclk => [:ff_ld64_inst_c3, :clk]
  port [:ff_ld64_inst_c3, :q] => :ld64_inst_c3
  port :se => [:ff_ld64_inst_c3, :se]
  port :ff_ld64_inst_c3_si => [:ff_ld64_inst_c3, :si]

  instance :ff_wr64_inst_c3, DffS0, SIZE: 1
  port :decdp_wr64_inst_c2 => [:ff_wr64_inst_c3, :din]
  port :rclk => [:ff_wr64_inst_c3, :clk]
  port [:ff_wr64_inst_c3, :q] => :wr64_inst_c3
  port :se => [:ff_wr64_inst_c3, :se]
  port :ff_wr64_inst_c3_si => [:ff_wr64_inst_c3, :si]

  instance :ff_wr8_inst_c3, DffS0, SIZE: 1
  port :decdp_wr8_inst_c2 => [:ff_wr8_inst_c3, :din]
  port :rclk => [:ff_wr8_inst_c3, :clk]
  port [:ff_wr8_inst_c3, :q] => :wr8_inst_c3
  port :se => [:ff_wr8_inst_c3, :se]
  port :ff_wr8_inst_c3_si => [:ff_wr8_inst_c3, :si]

  instance :ff_sel_rdma_inval_vec_c4, DffS0, SIZE: 1
  port :sel_rdma_inval_vec_c3 => [:ff_sel_rdma_inval_vec_c4, :din]
  port :rclk => [:ff_sel_rdma_inval_vec_c4, :clk]
  port [:ff_sel_rdma_inval_vec_c4, :q] => :sel_rdma_inval_vec_c4
  port :se => [:ff_sel_rdma_inval_vec_c4, :se]
  port :ff_sel_rdma_inval_vec_c4_si => [:ff_sel_rdma_inval_vec_c4, :si]

  instance :ff_sel_rdma_inval_vec_c5, DffS0, SIZE: 1
  port :sel_rdma_inval_vec_c4 => [:ff_sel_rdma_inval_vec_c5, :din]
  port :rclk => [:ff_sel_rdma_inval_vec_c5, :clk]
  port [:ff_sel_rdma_inval_vec_c5, :q] => :sel_rdma_inval_vec_c5
  port :se => [:ff_sel_rdma_inval_vec_c5, :se]
  port :ff_sel_rdma_inval_vec_c5_si => [:ff_sel_rdma_inval_vec_c5, :si]

  instance :ff_tagctl_rdma_ev_en_c3, DffS0, SIZE: 1
  port :tagctl_rdma_ev_en_c3 => [:ff_tagctl_rdma_ev_en_c3, :din]
  port :rclk => [:ff_tagctl_rdma_ev_en_c3, :clk]
  port [:ff_tagctl_rdma_ev_en_c3, :q] => :tagctl_rdma_ev_en_c4
  port :se => [:ff_tagctl_rdma_ev_en_c3, :se]
  port :ff_tagctl_rdma_ev_en_c3_si => [:ff_tagctl_rdma_ev_en_c3, :si]

  instance :ff_rdma_reg_vld, DffrlS, SIZE: 1
  port :rdma_reg_vld_in => [:ff_rdma_reg_vld, :din]
  port :rclk => [:ff_rdma_reg_vld, :clk]
  port :dbb_rst_l => [:ff_rdma_reg_vld, :rst_l]
  port [:ff_rdma_reg_vld, :q] => :rdma_reg_vld
  port :se => [:ff_rdma_reg_vld, :se]
  port :ff_rdma_reg_vld_si => [:ff_rdma_reg_vld, :si]

  instance :ff_tagctl_rdma_wr_comp_c4, DffS0, SIZE: 1
  port :tagctl_rdma_wr_comp_c3 => [:ff_tagctl_rdma_wr_comp_c4, :din]
  port :rclk => [:ff_tagctl_rdma_wr_comp_c4, :clk]
  port [:ff_tagctl_rdma_wr_comp_c4, :q] => :tagctl_rdma_wr_comp_c4
  port :se => [:ff_tagctl_rdma_wr_comp_c4, :se]
  port :ff_tagctl_rdma_wr_comp_c4_si => [:ff_tagctl_rdma_wr_comp_c4, :si]

  instance :ff_mbctl_rdma_reg_vld_c2, DffrlS, SIZE: 1
  port :rdma_reg_vld_in => [:ff_mbctl_rdma_reg_vld_c2, :din]
  port :rclk => [:ff_mbctl_rdma_reg_vld_c2, :clk]
  port :dbb_rst_l => [:ff_mbctl_rdma_reg_vld_c2, :rst_l]
  port [:ff_mbctl_rdma_reg_vld_c2, :q] => :mbctl_rdma_reg_vld_c2
  port :se => [:ff_mbctl_rdma_reg_vld_c2, :se]
  port :ff_mbctl_rdma_reg_vld_c2_si => [:ff_mbctl_rdma_reg_vld_c2, :si]

  instance :ff_rdma_vld_px0_p, DffrlS, SIZE: 1
  port :rdma_vld_px0_p_in => [:ff_rdma_vld_px0_p, :din]
  port :rclk => [:ff_rdma_vld_px0_p, :clk]
  port :dbb_rst_l => [:ff_rdma_vld_px0_p, :rst_l]
  port [:ff_rdma_vld_px0_p, :q] => :rdma_vld_px0_p
  port :se => [:ff_rdma_vld_px0_p, :se]
  port :ff_rdma_vld_px0_p_si => [:ff_rdma_vld_px0_p, :si]

  instance :ff_rdma_vld_px1, DffrlS, SIZE: 1
  port :rdma_vld_px1_in => [:ff_rdma_vld_px1, :din]
  port :rclk => [:ff_rdma_vld_px1, :clk]
  port :dbb_rst_l => [:ff_rdma_vld_px1, :rst_l]
  port [:ff_rdma_vld_px1, :q] => :rdma_vld_px1
  port :se => [:ff_rdma_vld_px1, :se]
  port :ff_rdma_vld_px1_si => [:ff_rdma_vld_px1, :si]

  instance :ff_set_rdma_reg_vld_c4, DffS0, SIZE: 1
  port :set_rdma_reg_vld_c3 => [:ff_set_rdma_reg_vld_c4, :din]
  port :rclk => [:ff_set_rdma_reg_vld_c4, :clk]
  port [:ff_set_rdma_reg_vld_c4, :q] => :set_rdma_reg_vld_c4
  port :se => [:ff_set_rdma_reg_vld_c4, :se]
  port :ff_set_rdma_reg_vld_c4_si => [:ff_set_rdma_reg_vld_c4, :si]

  instance :ff_tagctl_jbi_req_state_0, DffrlS, SIZE: 1
  port :idle_state_in_l => [:ff_tagctl_jbi_req_state_0, :din]
  port :rclk => [:ff_tagctl_jbi_req_state_0, :clk]
  port :dbb_rst_l => [:ff_tagctl_jbi_req_state_0, :rst_l]
  port [:ff_tagctl_jbi_req_state_0, :q] => :idle_state_l
  port :se => [:ff_tagctl_jbi_req_state_0, :se]
  port :ff_tagctl_jbi_req_state_0_si => [:ff_tagctl_jbi_req_state_0, :si]

  instance :ff_tagctl_jbi_req_state, DffrlS108, SIZE: 2
  port :ff_tagctl_jbi_req_state_din => [:ff_tagctl_jbi_req_state, :din]
  port :rclk => [:ff_tagctl_jbi_req_state, :clk]
  port :dbb_rst_l => [:ff_tagctl_jbi_req_state, :rst_l]
  port [:ff_tagctl_jbi_req_state, :q] => :ff_tagctl_jbi_req_state_q
  port :se => [:ff_tagctl_jbi_req_state, :se]
  port :ff_tagctl_jbi_req_state_si => [:ff_tagctl_jbi_req_state, :si]

  instance :ff_inc_rdma_cnt_c4, DffrlS, SIZE: 1
  port :inc_rdma_cnt_c3 => [:ff_inc_rdma_cnt_c4, :din]
  port :rclk => [:ff_inc_rdma_cnt_c4, :clk]
  port :dbb_rst_l => [:ff_inc_rdma_cnt_c4, :rst_l]
  port [:ff_inc_rdma_cnt_c4, :q] => :inc_rdma_cnt_c4
  port :se => [:ff_inc_rdma_cnt_c4, :se]
  port :ff_inc_rdma_cnt_c4_si => [:ff_inc_rdma_cnt_c4, :si]

  instance :ff_rdmard_cnt, DffreS, SIZE: 4
  port :rdma_cnt_plus1 => [:ff_rdmard_cnt, :din]
  port :rdma_cnt_reset => [:ff_rdmard_cnt, :rst]
  port :inc_rdma_cnt_c3 => [:ff_rdmard_cnt, :en]
  port :rclk => [:ff_rdmard_cnt, :clk]
  port [:ff_rdmard_cnt, :q] => :ff_rdmard_cnt_q
  port :se => [:ff_rdmard_cnt, :se]
  port :ff_rdmard_cnt_si => [:ff_rdmard_cnt, :si]

  instance :ff_rd64_complete_c4, DffS0, SIZE: 1
  port :rd64_complete_c3 => [:ff_rd64_complete_c4, :din]
  port :rclk => [:ff_rd64_complete_c4, :clk]
  port [:ff_rd64_complete_c4, :q] => :rd64_complete_c4
  port :se => [:ff_rd64_complete_c4, :se]
  port :ff_rd64_complete_c4_si => [:ff_rd64_complete_c4, :si]

  instance :ff_rd64_complete_c5, DffS0, SIZE: 1
  port :rd64_complete_c4 => [:ff_rd64_complete_c5, :din]
  port :rclk => [:ff_rd64_complete_c5, :clk]
  port [:ff_rd64_complete_c5, :q] => :rd64_complete_c5
  port :se => [:ff_rd64_complete_c5, :se]
  port :ff_rd64_complete_c5_si => [:ff_rd64_complete_c5, :si]

  instance :ff_rd64_complete_c6, DffS0, SIZE: 1
  port :rd64_complete_c5 => [:ff_rd64_complete_c6, :din]
  port :rclk => [:ff_rd64_complete_c6, :clk]
  port [:ff_rd64_complete_c6, :q] => :rd64_complete_c6
  port :se => [:ff_rd64_complete_c6, :se]
  port :ff_rd64_complete_c6_si => [:ff_rd64_complete_c6, :si]

  instance :ff_rd64_complete_c7, DffS0, SIZE: 1
  port :rd64_complete_c6 => [:ff_rd64_complete_c7, :din]
  port :rclk => [:ff_rd64_complete_c7, :clk]
  port [:ff_rd64_complete_c7, :q] => :rd64_complete_c7
  port :se => [:ff_rd64_complete_c7, :se]
  port :ff_rd64_complete_c7_si => [:ff_rd64_complete_c7, :si]

  instance :ff_rd64_complete_c8, DffS0, SIZE: 1
  port :rd64_complete_c7 => [:ff_rd64_complete_c8, :din]
  port :rclk => [:ff_rd64_complete_c8, :clk]
  port [:ff_rd64_complete_c8, :q] => :rd64_complete_c8
  port :se => [:ff_rd64_complete_c8, :se]
  port :ff_rd64_complete_c8_si => [:ff_rd64_complete_c8, :si]

  instance :ff_rd64_complete_c9, DffS0, SIZE: 1
  port :rd64_complete_c8 => [:ff_rd64_complete_c9, :din]
  port :rclk => [:ff_rd64_complete_c9, :clk]
  port [:ff_rd64_complete_c9, :q] => :rd64_complete_c9
  port :se => [:ff_rd64_complete_c9, :se]
  port :ff_rd64_complete_c9_si => [:ff_rd64_complete_c9, :si]

  instance :ff_rd64_complete_c10, DffS0, SIZE: 1
  port :rd64_complete_c9 => [:ff_rd64_complete_c10, :din]
  port :rclk => [:ff_rd64_complete_c10, :clk]
  port [:ff_rd64_complete_c10, :q] => :rd64_complete_c10
  port :se => [:ff_rd64_complete_c10, :se]
  port :ff_rd64_complete_c10_si => [:ff_rd64_complete_c10, :si]

  instance :ff_rd64_complete_c11, DffS0, SIZE: 1
  port :rd64_complete_c10 => [:ff_rd64_complete_c11, :din]
  port :rclk => [:ff_rd64_complete_c11, :clk]
  port [:ff_rd64_complete_c11, :q] => :rd64_complete_c11
  port :se => [:ff_rd64_complete_c11, :se]
  port :ff_rd64_complete_c11_si => [:ff_rd64_complete_c11, :si]

  behavior do
    tagctl_mbctl_par_err_c3 <= tagdp_mbctl_par_err_c3
    qual_way_sel_c1 <= ((bist_or_diag_acc_c1 | (fill_vld_c3 & (~l2_bypass_mode_on_d1))) | data_array_acc_active_c1)
    tagctl_rdmard_vld_c2 <= (ld64_inst_c2 & arbctl_tagctl_inst_vld_c2)
    sel_c3_hit_way <= (((arbctl_imiss_vld_c2 | tagctl_rdmard_vld_c2) & (~mbctl_tagctl_hit_unqual_c2)) & (~l2_bypass_mode_on_d1))
    tagctl_rdma_gate_off_c2 <= ((rdma_reg_vld & (~wr8_inst_no_ctrue_c2)) & rdma_inst_c2)
    _hit_way_vld_c2_1 = ((arbctl_waysel_inst_vld_c2 & (~tagctl_rdma_gate_off_c2)) & arbctl_waysel_gate_c2).replicate(12)
    hit_way_vld_c2 <= ((tag_way_sel_c2 & vuad_dp_valid_c2) & _hit_way_vld_c2_1)
    vld_mbf_miss_c2 <= ((~mbctl_tagctl_hit_unqual_c2) & arbctl_waysel_inst_vld_c2)
    tagctl_hit_way_vld_c2 <= (hit_way_vld_c2 & vld_mbf_miss_c2.replicate(12))
    _way_sel_unqual_c2_n_2 = (temp_way_sel_c2 | (hit_way_vld_c2 & ((~l2_bypass_mode_on_d1) & (~ld64_inst_c2)).replicate(12)))
    _way_sel_unqual_c2_n_3 = (_way_sel_unqual_c2_n_2 | (lru_way_sel_c3 & (evict_unqual_vld_c3 & (~tagdp_tagctl_par_err_c3)).replicate(12)))
    way_sel_unqual_c2_n <= (~_way_sel_unqual_c2_n_3)
    vld_mbf_miss_c2_n <= (mbctl_tagctl_hit_unqual_c2 & arbctl_waysel_inst_vld_c2)
    scdata_way_sel_c2 <= (~(way_sel_unqual_c2_n | vld_mbf_miss_c2_n.replicate(12)))
    waysel_match_c2 <= reduce_or((tag_way_sel_c2 & vuad_dp_valid_c2))
    tagctl_miss_unqual_c2 <= ((((~waysel_match_c2) | l2_bypass_mode_on_d1) & (~(rdma_reg_vld & decdp_wr64_inst_c2))) & arbctl_waysel_gate_c2)
    alt_tagctl_miss_unqual_c2 <= (((~waysel_match_c2) | l2_bypass_mode_on_d1) & arbctl_waysel_gate_c2)
    tagctl_hit_unqual_c2 <= (((waysel_match_c2 & arbctl_waysel_gate_c2) & (~tagctl_rdma_gate_off_c2)) & (~l2_bypass_mode_on_d1))
    tagctl_hit_c2 <= (tagctl_hit_unqual_c2 & vld_mbf_miss_c2)
    tagctl_fb_hit_c2 <= (fbctl_tagctl_hit_c2 & (~tagctl_rdma_gate_off_c2))
    tagctl_hit_l2orfb_c2 <= (tagctl_hit_c2 | tagctl_fb_hit_c2)
    alt_tagctl_hit_unqual_c2 <= ((waysel_match_c2 & arbctl_waysel_gate_c2) & (~l2_bypass_mode_on_d1))
    tagctl_hit_not_comp_c2 <= (((alt_tagctl_hit_unqual_c2 & vld_mbf_miss_c2) | fbctl_tagctl_hit_c2) & tagctl_rdma_gate_off_c2)
    qual_col_offset_c1 <= ((arbctl_imiss_vld_c2 | bist_or_diag_acc_c1) | data_array_acc_active_c1)
    col_offset_sel_c2 <= (arbctl_coloff_inst_vld_c2 & (~bist_data_enable_c2))
    imiss_tag_hit_c3 <= (imiss_vld_c3 & tagctl_hit_c3)
    spc_rd_cond_c3 <= ((((~pst_with_ctrue_c3) & (~cas2_from_mb_c3)) & (~st_to_data_array_c3)) & (~rdma_inst_c3))
    tagctl_spc_rd_vld_c3 <= ((tagctl_hit_c3 & spc_rd_cond_c3) | imiss_tag_hit_c4)
    tagctl_bsc_rd_vld_c3 <= (((tagctl_hit_c3 & (~st_to_data_array_c3)) & (~pst_with_ctrue_c3)) & wr8_inst_c3)
    prev_rd_wr_c1 <= (((fill_vld_c3 | arbctl_data_diag_st_c2) | (data_array_wr_active_c1 & (~scrub_wr_disable_c9))) | bist_data_wr_enable_c1)
    _scdata_rd_wr_c2_4 = (((tagctl_wr_c2 | decdp_cas2_from_mb_ctrue_c2) | (pst_with_ctrue_c2 & (~mbctl_uncorr_err_c2))) & arbctl_rdwr_inst_vld_c2)
    scdata_rd_wr_c2 <= ((~prev_rd_wr_c2) & (~(_scdata_rd_wr_c2_4 & (~arbctl_inst_diag_c2))))
    st_to_data_array_c2 <= ((~scdata_rd_wr_c2) & (~prev_rd_wr_c2_1))
    dirty_bit_set_c2 <= (st_to_data_array_c2 | pst_with_ctrue_c2)
    prev_wen_c1 <= (mux2_wen_c1 | fill_vld_c3.replicate(16))
    sel_prev_wen_c1 <= ((bist_or_diag_acc_c1 | data_array_wr_active_c1) | fill_vld_c3)
    scrub_fsm_reset <= (((~dbb_rst_l) | (~dbginit_l)) | (scrub_fsm_cnt == lit(12, width: 4)))
    scrub_fsm_en <= ((reduce_or(scrub_fsm_cnt) | reduce_or(scrub_addr_cnt)) | (fill_vld_c3 & tecc_c3))
    scrub_fsm_cnt_plus1 <= (scrub_fsm_cnt + lit(1, width: 4)).resize(4)
    scrub_addr_reset <= (((~dbb_rst_l) | (~dbginit_l)) | ((scrub_addr_cnt == lit(95, width: 7)) & (scrub_fsm_cnt == lit(12, width: 4))))
    scrub_addr_en <= ((scrub_fsm_cnt == lit(12, width: 4)) & (~scrub_addr_reset))
    scrub_addr_cnt_plus1 <= (scrub_addr_cnt + lit(1, width: 7)).resize(7)
    decc_tag_acc_en_px1 <= ((scrub_fsm_cnt == lit(1, width: 4)) & scrub_fsm_en)
    data_ecc_active_c3 <= scrub_fsm_en
    data_array_wr_active_c1 <= (scrub_fsm_cnt == lit(11, width: 4))
    data_array_acc_active_c1 <= ((scrub_fsm_cnt == lit(3, width: 4)) | data_array_wr_active_c1)
    tagctl_decc_data_sel_c8 <= (scrub_fsm_cnt == lit(10, width: 4))
    tagctl_decc_addr3_c7 <= scrub_addr_cnt[0]
    scrub_addr_way <= scrub_addr_cnt[6..3]
    scrub_way_vld_c2 <= reduce_or((dec_scrub_addr_way & vuad_dp_valid_c2))
    tagctl_scrub_rd_vld_c7 <= ((scrub_fsm_cnt == lit(9, width: 4)) & scrub_way_vld_c7)
    scrub_wr_disable_c8 <= ((~scrub_rd_vld_c8) | decc_scrd_uncorr_err_c8)
    sel_store_wen <= (((~dram_sctag_data_vld_r1) & st_to_data_array_c2) & l2_bypass_mode_on_d1)
    fbd_word_en_c2 <= (tmp_word_en_c2 & tagctl_fb_hit_c2.replicate(16))
    scbuf_fbd_stdatasel_c3 <= (~dram_sctag_data_vld_r2)
    imiss_hit_c3 <= (imiss_vld_c3 & tagctl_hit_l2orfb_c3)
    tagctl_imiss_hit_c5 <= imiss_hit_c5
    ld_hit_c3 <= ((((swap_inst_c3 & pst_no_ctrue_c3) | cas1_inst_c3) | ld_inst_c3) & tagctl_hit_l2orfb_c3)
    tagctl_ld_hit_c5 <= ld_hit_c5
    tagctl_inst_mb_c5 <= inst_mb_c5
    tagctl_store_inst_c5 <= store_inst_c5
    _ack_c3_5 = ((tagctl_hit_l2orfb_c3 | (~(tagdp_tagctl_par_err_c3 & (~tagctl_hit_unqual_c3)))) & (((~inst_mb_c3) & (~mbctl_hit_unqual_c3)) | inst_dep_c3))
    ack_c3 <= (((inst_vld_c3 & (~tecc_c3)) & (~inst_diag_c3)) & _ack_c3_5)
    _st_ack_c3_6 = ((store_inst_c3 & ack_c3) | ((cas2_from_mb_c3 | (pst_with_ctrue_c3 & swap_inst_c3)) & tagctl_hit_l2orfb_c3))
    st_ack_c3 <= (_st_ack_c3_6 | ((inval_inst_c3 & inst_vld_c3) & (~mbctl_hit_unqual_c3)))
    tagctl_st_ack_c5 <= st_ack_c5
    st_req_c3 <= ((st_ack_c3 | csr_wr_en_c4) | (store_inst_c4 & diag_complete_c4))
    tagctl_st_req_c5 <= st_req_c5
    strst_ack_c3 <= (strstore_inst_c3 & ack_c3)
    tagctl_strst_ack_c5 <= strst_ack_c5
    rmo_st_ack_c3 <= (decdp_rmo_st_c3 & ack_c3)
    tagctl_rmo_st_ack_c5 <= rmo_st_ack_c5
    nonmem_comp_c4 <= ((diag_complete_c4 | csr_wr_en_c4) | csr_rd_en_c4)
    tagctl_nonmem_comp_c6 <= nonmem_comp_c6
    uerr_ack_tmp_c3 <= ((((mbctl_uerr_c3 & st_with_ctrue_c3) & tagctl_hit_l2orfb_c3) & inst_vld_c3) | fbctl_dis_uerr_c3)
    uerr_ack_c3 <= (uerr_ack_tmp_c3 & (~wr8_inst_c3))
    tagctl_uerr_ack_c5 <= (uerr_ack_c5 & error_nceen_d1)
    cerr_ack_tmp_c3 <= ((((mbctl_cerr_c3 & st_with_ctrue_c3) & tagctl_hit_l2orfb_c3) & inst_vld_c3) | fbctl_dis_cerr_c3)
    cerr_ack_c3 <= (cerr_ack_tmp_c3 & (~wr8_inst_c3))
    tagctl_cerr_ack_c5 <= (cerr_ack_c5 & error_ceen_d1)
    int_ack_c3 <= (inst_int_c3 & inst_vld_c3)
    tagctl_int_ack_c5 <= int_ack_c5
    fwd_req_vld_diag_c3 <= ((fwd_req_c3 & inst_vld_c3) & inst_diag_c3)
    fwd_req_vld_diagn_c3 <= ((fwd_req_c3 & inst_vld_c3) & (~inst_diag_c3))
    fwd_req_ret_c3 <= (fwd_req_vld_diag_c4 | fwd_req_vld_diagn_c3)
    tagctl_fwd_req_ret_c5 <= fwd_req_ret_c5
    fwd_req_ld_c3 <= (fwd_req_vld_diagn_c3 & ld_inst_c3)
    tagctl_fwd_req_ld_c6 <= fwd_req_ld_c6
    rd64_complete_c3 <= (ld64_inst_c3 & tagctl_hit_l2orfb_c3)
    wr64_hit_complete_c3 <= (wr64_inst_c3 & tagctl_hit_l2orfb_c3)
    wr8_complete_c3 <= ((wr8_inst_c3 & (~pst_no_ctrue_c3)) & tagctl_hit_l2orfb_c3)
    sel_rdma_inval_vec_c3 <= ((wr8_inst_c3 | wr64_inst_c3) & tagctl_hit_l2orfb_c3)
    tagctl_rdma_ev_en_c3 <= ((mbctl_wr64_miss_comp_c3 & (~tagdp_tagctl_par_err_c3)) | wr64_hit_complete_c3)
    tagctl_rdma_wr_comp_c3 <= (((mbctl_wr64_miss_comp_c3 & (~tagdp_tagctl_par_err_c3)) | wr8_complete_c3) | wr64_hit_complete_c3)
    set_rdma_reg_vld_c3 <= (rd64_complete_c3 | tagctl_rdma_wr_comp_c3)
    reset_rdma_reg_vld <= (reduce_and(rdma_cnt) | oqctl_st_complete_c7)
    rdma_reg_vld_in <= ((rdma_reg_vld | set_rdma_reg_vld_c3) & (~reset_rdma_reg_vld))
    reset_rdma_vld_px0_p_in <= ((rdma_cnt == lit(11, width: 4)) | oqctl_st_complete_c7)
    rdma_vld_px0_p_in <= ((set_rdma_reg_vld_c3 | rdma_vld_px0_p) & (~reset_rdma_vld_px0_p_in))
    tagctl_rdma_vld_px0_p <= rdma_vld_px0_p
    reset_rdma_vld_px1_in <= ((rdma_cnt == lit(12, width: 4)) | oqctl_st_complete_c7)
    rdma_vld_px1_in <= ((set_rdma_reg_vld_c3 | rdma_vld_px1) & (~reset_rdma_vld_px1_in))
    tagctl_rdma_vld_px1 <= rdma_vld_px1
    tagctl_set_rdma_reg_vld_c4 <= set_rdma_reg_vld_c4
    idle_state_in_l <= (~tagctl_jbi_req_state_in_0_0)
    tagctl_jbi_req_en_c6 <= ((ff_tagctl_jbi_req_state_q[1] & (rdma_cnt == lit(3, width: 4))) | (ff_tagctl_jbi_req_state_q[0] & oqctl_st_complete_c7))
    inc_rdma_cnt_c3 <= (reduce_or(rdma_cnt) | rd64_complete_c3)
    tagctl_inc_rdma_cnt_c4 <= inc_rdma_cnt_c4
    rdma_cnt_plus1 <= (rdma_cnt + lit(1, width: 4)).resize(4)
    rdma_cnt_reset <= (~dbb_rst_l)
    tagctl_rd64_complete_c11 <= rd64_complete_c11
    reset_flop_si <= lit(0, width: 1)
    ff_l2_bypass_mode_on_si <= lit(0, width: 1)
    ff_fill_vld_c3_si <= lit(0, width: 1)
    mux1_way_sel_c1 <= mux_mux1_way_sel_c1_dout
    mux_mux1_way_sel_c1_sel1 <= (~bist_data_enable_c1)
    mux2_way_sel_c1 <= mux_mux2_way_sel_c1_dout
    mux_mux2_way_sel_c1_sel0 <= (~data_array_acc_active_c1)
    mux3_way_sel_c1 <= mux_mux3_way_sel_c1_dout
    mux_mux3_way_sel_c1_sel0 <= (~fill_vld_c3)
    ff_ld64_inst_c2_si <= lit(0, width: 1)
    mux4_way_sel_c1 <= mux_mu4_way_sel_c1_dout
    mux_mu4_way_sel_c1_sel0 <= (~sel_c3_hit_way)
    temp_way_sel_c2 <= ff_temp_way_sel_c2_q
    ff_temp_way_sel_c2_si <= lit(0, width: 12)
    ff_evict_unqual_vld_c3_si <= lit(0, width: 1)
    ff_wr8_no_ctrue_c2_si <= lit(0, width: 1)
    tagctl_hit_way_vld_c3 <= ff_tagctl_hit_way_vld_c3_q
    ff_tagctl_hit_way_vld_c3_si <= lit(0, width: 12)
    ff_alt_tagctl_miss_unqual_c3_si <= lit(0, width: 1)
    ff_tagctl_hit_c3_si <= lit(0, width: 1)
    ff_tagctl_hit_l2orfb_c3_si <= lit(0, width: 1)
    ff_tagctl_hit_not_comp_c3_si <= lit(0, width: 1)
    tagctl_lru_way_c4 <= ff_encoded_lru_c4_q
    ff_encoded_lru_c4_si <= lit(0, width: 4)
    addr5to4_c2 <= ff_addr5to4_c2_q
    ff_addr5to4_c2_si <= lit(0, width: 2)
    mux1_col_offset_c1 <= mux_mux1_col_c1_dout
    mux_mux1_col_c1_in0 <= bist_data_waddr_c1[3..2]
    mux_mux1_col_c1_sel1 <= (~bist_data_enable_c1)
    mux2_col_offset_c1 <= mux_mux2_col_c1_dout
    mux_mux2_col_c1_in1 <= scrub_addr_cnt[2..1]
    mux_mux2_col_c1_sel0 <= (~data_array_acc_active_c1)
    mux3_col_offset_c1 <= mux_mux3_col_c1_dout
    mux_mux3_col_c1_in1 <= cat(addr5to4_c2[1], lit(1, width: 1))
    mux_mux3_col_c1_sel0 <= (~arbctl_imiss_vld_c2)
    col_offset_dec_prev_c2 <= ff_dec_col_offset_prev_c2_q
    ff_dec_col_offset_prev_c2_si <= lit(0, width: 4)
    ff_bist_data_enable_c2_si <= lit(0, width: 1)
    mux_mux4_col_c2_sel0 <= (~col_offset_sel_c2)
    ff_imiss_tag_hit_c4_si <= lit(0, width: 1)
    ff_rdma_inst_c2_si <= lit(0, width: 1)
    ff_rdma_inst_c3_si <= lit(0, width: 1)
    ff_st_to_data_array_c3_si <= lit(0, width: 1)
    ff_tagctl_spc_rd_vld_c4_si <= lit(0, width: 1)
    ff_tagctl_spc_rd_vld_c5_si <= lit(0, width: 1)
    ff_tagctl_spc_rd_vld_c6_si <= lit(0, width: 1)
    ff_tagctl_spc_rd_vld_c7_si <= lit(0, width: 1)
    ff_tagctl_bsc_rd_vld_c4_si <= lit(0, width: 1)
    ff_tagctl_bsc_rd_vld_c5_si <= lit(0, width: 1)
    ff_tagctl_bsc_rd_vld_c6_si <= lit(0, width: 1)
    ff_tagctl_bsc_rd_vld_c7_si <= lit(0, width: 1)
    ff_decdp_tagctl_wr_c2_si <= lit(0, width: 1)
    ff_prev_rd_wr_c2_si <= lit(0, width: 1)
    ff_pst_with_ctrue_c2_si <= lit(0, width: 1)
    ff_prev_rd_wr_c2_1_si <= lit(0, width: 1)
    ff_tagctl_st_to_data_array_c3_si <= lit(0, width: 1)
    mux1_wen_c1 <= mux_mux1_wen_c1_dout
    mux_mux1_wen_c1_sel1 <= (~bist_data_enable_c1)
    mux2_wen_c1 <= mux_mux2_wen_c1_dout
    mux_mux2_wen_c1_sel1 <= (~bist_or_diag_acc_c1)
    prev_wen_c2 <= ff_prev_wen_c1_q
    ff_prev_wen_c1_si <= lit(0, width: 16)
    ff_sel_prev_wen_c2_si <= lit(0, width: 1)
    dec_word_addr_c2 <= ff_dec_word_addr_c2_q
    ff_dec_word_addr_c2_si <= lit(0, width: 16)
    mux_word_en_c2_sel0 <= (~sel_prev_wen_c2)
    tmp_word_en_c2 <= mux_tmp_word_en_c2_dout
    mux_tmp_word_en_c2_sel0 <= (~sel_prev_wen_c2)
    ff_tecc_c2_si <= lit(0, width: 1)
    scrub_fsm_cnt <= ff_scrub_fsm_cnt_q
    ff_scrub_fsm_cnt_si <= lit(0, width: 4)
    scrub_addr_cnt <= ff_scrub_addr_cnt_q
    ff_scrub_addr_cnt_si <= lit(0, width: 7)
    ff_decc_tag_acc_en_px2_si <= lit(0, width: 1)
    ff_scrub_way_vld_c3_si <= lit(0, width: 1)
    ff_scrub_way_vld_c4_si <= lit(0, width: 1)
    ff_scrub_way_vld_c5_si <= lit(0, width: 1)
    ff_scrub_way_vld_c6_si <= lit(0, width: 1)
    ff_scrub_way_vld_c7_si <= lit(0, width: 1)
    ff_scrub_rd_vld_c8_si <= lit(0, width: 1)
    ff_scrub_wr_disable_c9_si <= lit(0, width: 1)
    sctag_scbuf_fbwr_wen_r1 <= mux_fb_word_en_c2_dout
    mux_fb_word_en_c2_sel0 <= (~sel_store_wen)
    scbuf_fbwr_wen_r2 <= ff_scbuf_fbwr_wen_r2_q
    ff_scbuf_fbwr_wen_r2_si <= lit(0, width: 16)
    ff_data_vld_r3_si <= lit(0, width: 1)
    ff_imiss_vld_c3_si <= lit(0, width: 1)
    ff_imiss_hit_c4_si <= lit(0, width: 1)
    ff_imiss_hit_c5_si <= lit(0, width: 1)
    ff_swap_inst_c3_si <= lit(0, width: 1)
    ff_pst_no_ctrue_c3_si <= lit(0, width: 1)
    ff_cas1_inst_c3_si <= lit(0, width: 1)
    ff_ld_inst_c3_si <= lit(0, width: 1)
    ff_ld_hit_c4_si <= lit(0, width: 1)
    ff_ld_hit_c5_si <= lit(0, width: 1)
    ff_inst_vld_c3_si <= lit(0, width: 1)
    ff_inst_diag_c3_si <= lit(0, width: 1)
    ff_inst_mb_c3_si <= lit(0, width: 1)
    ff_inst_mb_c4_si <= lit(0, width: 1)
    ff_inst_mb_c5_si <= lit(0, width: 1)
    ff_mbctl_hit_unqual_c3_si <= lit(0, width: 1)
    ff_inst_dep_c3_si <= lit(0, width: 1)
    ff_store_inst_c3_si <= lit(0, width: 1)
    ff_store_inst_c4_si <= lit(0, width: 1)
    ff_store_inst_c5_si <= lit(0, width: 1)
    ff_cas2_from_mb_c3_si <= lit(0, width: 1)
    ff_pst_with_ctrue_c3_si <= lit(0, width: 1)
    ff_inval_inst_c3_si <= lit(0, width: 1)
    ff_strstore_c3_si <= lit(0, width: 1)
    ff_diag_rd_en_c3_si <= lit(0, width: 1)
    ff_diag_wr_en_c3_si <= lit(0, width: 1)
    ff_diag_complete_c4_si <= lit(0, width: 1)
    ff_tecc_c3_si <= lit(0, width: 1)
    ff_tagctl_hit_unqual_c3_si <= lit(0, width: 1)
    ff_st_ack_c4_si <= lit(0, width: 1)
    ff_st_ack_c5_si <= lit(0, width: 1)
    ff_tagctl_hit_c4_si <= lit(0, width: 1)
    ff_tagctl_hit_c5_si <= lit(0, width: 1)
    ff_st_req_c4_si <= lit(0, width: 1)
    ff_st_req_c5_si <= lit(0, width: 1)
    ff_strst_ack_c4_si <= lit(0, width: 1)
    ff_strst_ack_c5_si <= lit(0, width: 1)
    ff_rmo_st_ack_c4_si <= lit(0, width: 1)
    ff_rmo_st_ack_c5_si <= lit(0, width: 1)
    ff_nonmem_comp_c5_si <= lit(0, width: 1)
    ff_nonmem_comp_c6_si <= lit(0, width: 1)
    ff_st_with_ctrue_c3_si <= lit(0, width: 1)
    ff_mbctl_uerr_c3_si <= lit(0, width: 1)
    ff_mbctl_cerr_c3_si <= lit(0, width: 1)
    ff_uerr_ack_tmp_c4_si <= lit(0, width: 1)
    ff_uerr_ack_c4_si <= lit(0, width: 1)
    ff_uerr_ack_c5_si <= lit(0, width: 1)
    ff_error_ceen_d1_si <= lit(0, width: 1)
    ff_error_nceen_d1_si <= lit(0, width: 1)
    ff_cerr_ack_tmp_c4_si <= lit(0, width: 1)
    ff_cerr_ack_c4_si <= lit(0, width: 1)
    ff_cerr_ack_c5_si <= lit(0, width: 1)
    ff_inst_int_c3_si <= lit(0, width: 1)
    ff_int_ack_c4_si <= lit(0, width: 1)
    ff_int_ack_c5_si <= lit(0, width: 1)
    ff_fwd_req_c3_si <= lit(0, width: 1)
    ff_fwd_req_vld_diag_c4_si <= lit(0, width: 1)
    ff_fwd_req_ret_c4_si <= lit(0, width: 1)
    ff_fwd_req_ret_c5_si <= lit(0, width: 1)
    ff_fwd_req_ld_c4_si <= lit(0, width: 1)
    ff_fwd_req_ld_c5_si <= lit(0, width: 1)
    ff_fwd_req_ld_c6_si <= lit(0, width: 1)
    ff_ld64_inst_c3_si <= lit(0, width: 1)
    ff_wr64_inst_c3_si <= lit(0, width: 1)
    ff_wr8_inst_c3_si <= lit(0, width: 1)
    ff_sel_rdma_inval_vec_c4_si <= lit(0, width: 1)
    ff_sel_rdma_inval_vec_c5_si <= lit(0, width: 1)
    ff_tagctl_rdma_ev_en_c3_si <= lit(0, width: 1)
    ff_rdma_reg_vld_si <= lit(0, width: 1)
    ff_tagctl_rdma_wr_comp_c4_si <= lit(0, width: 1)
    ff_mbctl_rdma_reg_vld_c2_si <= lit(0, width: 1)
    ff_rdma_vld_px0_p_si <= lit(0, width: 1)
    ff_rdma_vld_px1_si <= lit(0, width: 1)
    ff_set_rdma_reg_vld_c4_si <= lit(0, width: 1)
    ff_tagctl_jbi_req_state_0_si <= lit(0, width: 1)
    ff_tagctl_jbi_req_state_din <= cat(tagctl_jbi_req_state_in_2_2, tagctl_jbi_req_state_in_1_1)
    ff_tagctl_jbi_req_state_si <= lit(0, width: 2)
    ff_inc_rdma_cnt_c4_si <= lit(0, width: 1)
    rdma_cnt <= ff_rdmard_cnt_q
    ff_rdmard_cnt_si <= lit(0, width: 4)
    ff_rd64_complete_c4_si <= lit(0, width: 1)
    ff_rd64_complete_c5_si <= lit(0, width: 1)
    ff_rd64_complete_c6_si <= lit(0, width: 1)
    ff_rd64_complete_c7_si <= lit(0, width: 1)
    ff_rd64_complete_c8_si <= lit(0, width: 1)
    ff_rd64_complete_c9_si <= lit(0, width: 1)
    ff_rd64_complete_c10_si <= lit(0, width: 1)
    ff_rd64_complete_c11_si <= lit(0, width: 1)
    dec_lo_way_sel_c1_0_0 <= ((mux3_way_sel_c1[1..0] == lit(0, width: 2)) & qual_way_sel_c1)
    dec_lo_way_sel_c1_1_1 <= ((mux3_way_sel_c1[1..0] == lit(1, width: 2)) & qual_way_sel_c1)
    dec_lo_way_sel_c1_2_2 <= ((mux3_way_sel_c1[1..0] == lit(2, width: 2)) & qual_way_sel_c1)
    dec_lo_way_sel_c1_3_3 <= ((mux3_way_sel_c1[1..0] == lit(3, width: 2)) & qual_way_sel_c1)
    dec_lo_way_sel_c1 <= cat(dec_lo_way_sel_c1_3_3, dec_lo_way_sel_c1_2_2, dec_lo_way_sel_c1_1_1, dec_lo_way_sel_c1_0_0)
    dec_hi_way_sel_c1_0_0 <= (mux3_way_sel_c1[3..2] == lit(0, width: 2))
    dec_hi_way_sel_c1_1_1 <= (mux3_way_sel_c1[3..2] == lit(1, width: 2))
    dec_hi_way_sel_c1_2_2 <= (mux3_way_sel_c1[3..2] == lit(2, width: 2))
    dec_hi_way_sel_c1_3_3 <= (mux3_way_sel_c1[3..2] == lit(3, width: 2))
    dec_hi_way_sel_c1 <= cat(dec_hi_way_sel_c1_3_3, dec_hi_way_sel_c1_2_2, dec_hi_way_sel_c1_1_1, dec_hi_way_sel_c1_0_0)
    dec_way_sel_c1_0_0 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_0_0)
    dec_way_sel_c1_1_1 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_1_1)
    dec_way_sel_c1_2_2 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_2_2)
    dec_way_sel_c1_3_3 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_3_3)
    dec_way_sel_c1_4_4 <= ((dec_hi_way_sel_c1_1_1 | dec_hi_way_sel_c1_3_3) & dec_lo_way_sel_c1_0_0)
    dec_way_sel_c1_5_5 <= ((dec_hi_way_sel_c1_1_1 | dec_hi_way_sel_c1_3_3) & dec_lo_way_sel_c1_1_1)
    dec_way_sel_c1_6_6 <= ((dec_hi_way_sel_c1_1_1 | dec_hi_way_sel_c1_3_3) & dec_lo_way_sel_c1_2_2)
    dec_way_sel_c1_7_7 <= ((dec_hi_way_sel_c1_1_1 | dec_hi_way_sel_c1_3_3) & dec_lo_way_sel_c1_3_3)
    dec_way_sel_c1_8_8 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_0_0)
    dec_way_sel_c1_9_9 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_1_1)
    dec_way_sel_c1_10_10 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_2_2)
    dec_way_sel_c1_11_11 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_3_3)
    dec_way_sel_c1 <= cat(
      dec_way_sel_c1_11_11, dec_way_sel_c1_10_10, dec_way_sel_c1_9_9, dec_way_sel_c1_8_8,
      dec_way_sel_c1_7_7, dec_way_sel_c1_6_6, dec_way_sel_c1_5_5, dec_way_sel_c1_4_4,
      dec_way_sel_c1_3_3, dec_way_sel_c1_2_2, dec_way_sel_c1_1_1, dec_way_sel_c1_0_0
    )
    _encoded_lru_way_c3_0_0_7 = ((((lru_way_sel_c3[1] | lru_way_sel_c3[3]) | lru_way_sel_c3[5]) | lru_way_sel_c3[7]) | lru_way_sel_c3[9])
    encoded_lru_way_c3_0_0 <= (_encoded_lru_way_c3_0_0_7 | lru_way_sel_c3[11])
    _encoded_lru_way_c3_1_1_8 = ((((lru_way_sel_c3[2] | lru_way_sel_c3[3]) | lru_way_sel_c3[6]) | lru_way_sel_c3[7]) | lru_way_sel_c3[10])
    encoded_lru_way_c3_1_1 <= (_encoded_lru_way_c3_1_1_8 | lru_way_sel_c3[11])
    encoded_lru_way_c3_2_2 <= (((lru_way_sel_c3[4] | lru_way_sel_c3[5]) | lru_way_sel_c3[6]) | lru_way_sel_c3[7])
    encoded_lru_way_c3_3_3 <= (((lru_way_sel_c3[8] | lru_way_sel_c3[9]) | lru_way_sel_c3[10]) | lru_way_sel_c3[11])
    encoded_lru_way_c3 <= cat(
      encoded_lru_way_c3_3_3, encoded_lru_way_c3_2_2, encoded_lru_way_c3_1_1, encoded_lru_way_c3_0_0
    )
    _dec_col_offset_prev_c1_0_0_9 = ((((mux3_col_offset_c1 == lit(0, width: 2)) & qual_col_offset_c1) | fill_vld_c3) | tagctl_rdmard_vld_c2)
    dec_col_offset_prev_c1_0_0 <= (_dec_col_offset_prev_c1_0_0_9 | arbctl_evict_vld_c2)
    _dec_col_offset_prev_c1_1_1_10 = ((((mux3_col_offset_c1 == lit(1, width: 2)) & qual_col_offset_c1) | fill_vld_c3) | tagctl_rdmard_vld_c2)
    dec_col_offset_prev_c1_1_1 <= (_dec_col_offset_prev_c1_1_1_10 | arbctl_evict_vld_c2)
    _dec_col_offset_prev_c1_2_2_11 = ((((mux3_col_offset_c1 == lit(2, width: 2)) & qual_col_offset_c1) | fill_vld_c3) | tagctl_rdmard_vld_c2)
    dec_col_offset_prev_c1_2_2 <= (_dec_col_offset_prev_c1_2_2_11 | arbctl_evict_vld_c2)
    _dec_col_offset_prev_c1_3_3_12 = ((((mux3_col_offset_c1 == lit(3, width: 2)) & qual_col_offset_c1) | fill_vld_c3) | tagctl_rdmard_vld_c2)
    dec_col_offset_prev_c1_3_3 <= (_dec_col_offset_prev_c1_3_3_12 | arbctl_evict_vld_c2)
    dec_col_offset_prev_c1 <= cat(
      dec_col_offset_prev_c1_3_3, dec_col_offset_prev_c1_2_2, dec_col_offset_prev_c1_1_1,
      dec_col_offset_prev_c1_0_0
    )
    dec_col_offset_c2_0_0 <= (addr5to4_c2 == lit(0, width: 2))
    dec_col_offset_c2_1_1 <= (addr5to4_c2 == lit(1, width: 2))
    dec_col_offset_c2_2_2 <= (addr5to4_c2 == lit(2, width: 2))
    dec_col_offset_c2_3_3 <= (addr5to4_c2 == lit(3, width: 2))
    dec_col_offset_c2 <= cat(dec_col_offset_c2_3_3, dec_col_offset_c2_2_2, dec_col_offset_c2_1_1, dec_col_offset_c2_0_0)
    bist_word_en_c1_0_0 <= (bist_data_waddr_c1 == lit(0, width: 4))
    bist_word_en_c1_1_1 <= (bist_data_waddr_c1 == lit(1, width: 4))
    bist_word_en_c1_2_2 <= (bist_data_waddr_c1 == lit(2, width: 4))
    bist_word_en_c1_3_3 <= (bist_data_waddr_c1 == lit(3, width: 4))
    bist_word_en_c1_4_4 <= (bist_data_waddr_c1 == lit(4, width: 4))
    bist_word_en_c1_5_5 <= (bist_data_waddr_c1 == lit(5, width: 4))
    bist_word_en_c1_6_6 <= (bist_data_waddr_c1 == lit(6, width: 4))
    bist_word_en_c1_7_7 <= (bist_data_waddr_c1 == lit(7, width: 4))
    bist_word_en_c1_8_8 <= (bist_data_waddr_c1 == lit(8, width: 4))
    bist_word_en_c1_9_9 <= (bist_data_waddr_c1 == lit(9, width: 4))
    bist_word_en_c1_10_10 <= (bist_data_waddr_c1 == lit(10, width: 4))
    bist_word_en_c1_11_11 <= (bist_data_waddr_c1 == lit(11, width: 4))
    bist_word_en_c1_12_12 <= (bist_data_waddr_c1 == lit(12, width: 4))
    bist_word_en_c1_13_13 <= (bist_data_waddr_c1 == lit(13, width: 4))
    bist_word_en_c1_14_14 <= (bist_data_waddr_c1 == lit(14, width: 4))
    bist_word_en_c1_15_15 <= (bist_data_waddr_c1 == lit(15, width: 4))
    bist_word_en_c1 <= cat(
      bist_word_en_c1_15_15, bist_word_en_c1_14_14, bist_word_en_c1_13_13, bist_word_en_c1_12_12,
      bist_word_en_c1_11_11, bist_word_en_c1_10_10, bist_word_en_c1_9_9, bist_word_en_c1_8_8,
      bist_word_en_c1_7_7, bist_word_en_c1_6_6, bist_word_en_c1_5_5, bist_word_en_c1_4_4,
      bist_word_en_c1_3_3, bist_word_en_c1_2_2, bist_word_en_c1_1_1, bist_word_en_c1_0_0
    )
    diag_word_en_c2_0_0 <= (word_en_c2_0_0 & (~arbaddr_addr22_c2))
    diag_word_en_c2_1_1 <= (word_en_c2_1_1 & arbaddr_addr22_c2)
    diag_word_en_c2_2_2 <= (word_en_c2_2_2 & (~arbaddr_addr22_c2))
    diag_word_en_c2_3_3 <= (word_en_c2_3_3 & arbaddr_addr22_c2)
    diag_word_en_c2_4_4 <= (word_en_c2_4_4 & (~arbaddr_addr22_c2))
    diag_word_en_c2_5_5 <= (word_en_c2_5_5 & arbaddr_addr22_c2)
    diag_word_en_c2_6_6 <= (word_en_c2_6_6 & (~arbaddr_addr22_c2))
    diag_word_en_c2_7_7 <= (word_en_c2_7_7 & arbaddr_addr22_c2)
    diag_word_en_c2_8_8 <= (word_en_c2_8_8 & (~arbaddr_addr22_c2))
    diag_word_en_c2_9_9 <= (word_en_c2_9_9 & arbaddr_addr22_c2)
    diag_word_en_c2_10_10 <= (word_en_c2_10_10 & (~arbaddr_addr22_c2))
    diag_word_en_c2_11_11 <= (word_en_c2_11_11 & arbaddr_addr22_c2)
    diag_word_en_c2_12_12 <= (word_en_c2_12_12 & (~arbaddr_addr22_c2))
    diag_word_en_c2_13_13 <= (word_en_c2_13_13 & arbaddr_addr22_c2)
    diag_word_en_c2_14_14 <= (word_en_c2_14_14 & (~arbaddr_addr22_c2))
    diag_word_en_c2_15_15 <= (word_en_c2_15_15 & arbaddr_addr22_c2)
    diag_word_en_c2 <= cat(
      diag_word_en_c2_15_15, diag_word_en_c2_14_14, diag_word_en_c2_13_13, diag_word_en_c2_12_12,
      diag_word_en_c2_11_11, diag_word_en_c2_10_10, diag_word_en_c2_9_9, diag_word_en_c2_8_8,
      diag_word_en_c2_7_7, diag_word_en_c2_6_6, diag_word_en_c2_5_5, diag_word_en_c2_4_4,
      diag_word_en_c2_3_3, diag_word_en_c2_2_2, diag_word_en_c2_1_1, diag_word_en_c2_0_0
    )
    data_ecc_wen_c1_0_0 <= (scrub_addr_cnt[2..0] == lit(0, width: 3))
    data_ecc_wen_c1_1_1 <= (scrub_addr_cnt[2..0] == lit(0, width: 3))
    data_ecc_wen_c1_2_2 <= (scrub_addr_cnt[2..0] == lit(1, width: 3))
    data_ecc_wen_c1_3_3 <= (scrub_addr_cnt[2..0] == lit(1, width: 3))
    data_ecc_wen_c1_4_4 <= (scrub_addr_cnt[2..0] == lit(2, width: 3))
    data_ecc_wen_c1_5_5 <= (scrub_addr_cnt[2..0] == lit(2, width: 3))
    data_ecc_wen_c1_6_6 <= (scrub_addr_cnt[2..0] == lit(3, width: 3))
    data_ecc_wen_c1_7_7 <= (scrub_addr_cnt[2..0] == lit(3, width: 3))
    data_ecc_wen_c1_8_8 <= (scrub_addr_cnt[2..0] == lit(4, width: 3))
    data_ecc_wen_c1_9_9 <= (scrub_addr_cnt[2..0] == lit(4, width: 3))
    data_ecc_wen_c1_10_10 <= (scrub_addr_cnt[2..0] == lit(5, width: 3))
    data_ecc_wen_c1_11_11 <= (scrub_addr_cnt[2..0] == lit(5, width: 3))
    data_ecc_wen_c1_12_12 <= (scrub_addr_cnt[2..0] == lit(6, width: 3))
    data_ecc_wen_c1_13_13 <= (scrub_addr_cnt[2..0] == lit(6, width: 3))
    data_ecc_wen_c1_14_14 <= (scrub_addr_cnt[2..0] == lit(7, width: 3))
    data_ecc_wen_c1_15_15 <= (scrub_addr_cnt[2..0] == lit(7, width: 3))
    data_ecc_wen_c1 <= cat(
      data_ecc_wen_c1_15_15, data_ecc_wen_c1_14_14, data_ecc_wen_c1_13_13, data_ecc_wen_c1_12_12,
      data_ecc_wen_c1_11_11, data_ecc_wen_c1_10_10, data_ecc_wen_c1_9_9, data_ecc_wen_c1_8_8,
      data_ecc_wen_c1_7_7, data_ecc_wen_c1_6_6, data_ecc_wen_c1_5_5, data_ecc_wen_c1_4_4,
      data_ecc_wen_c1_3_3, data_ecc_wen_c1_2_2, data_ecc_wen_c1_1_1, data_ecc_wen_c1_0_0
    )
    dec_word_addr_c1_0_0 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(0, width: 4))
    dec_word_addr_c1_1_1 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(1, width: 4))
    dec_word_addr_c1_2_2 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(2, width: 4))
    dec_word_addr_c1_3_3 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(3, width: 4))
    dec_word_addr_c1_4_4 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(4, width: 4))
    dec_word_addr_c1_5_5 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(5, width: 4))
    dec_word_addr_c1_6_6 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(6, width: 4))
    dec_word_addr_c1_7_7 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(7, width: 4))
    dec_word_addr_c1_8_8 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(8, width: 4))
    dec_word_addr_c1_9_9 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(9, width: 4))
    dec_word_addr_c1_10_10 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(10, width: 4))
    dec_word_addr_c1_11_11 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(11, width: 4))
    dec_word_addr_c1_12_12 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(12, width: 4))
    dec_word_addr_c1_13_13 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(13, width: 4))
    dec_word_addr_c1_14_14 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(14, width: 4))
    dec_word_addr_c1_15_15 <= (cat(arbdp_addr5to4_c1, arbdp_addr3to2_c1) == lit(15, width: 4))
    dec_word_addr_c1 <= cat(
      dec_word_addr_c1_15_15, dec_word_addr_c1_14_14, dec_word_addr_c1_13_13, dec_word_addr_c1_12_12,
      dec_word_addr_c1_11_11, dec_word_addr_c1_10_10, dec_word_addr_c1_9_9, dec_word_addr_c1_8_8,
      dec_word_addr_c1_7_7, dec_word_addr_c1_6_6, dec_word_addr_c1_5_5, dec_word_addr_c1_4_4,
      dec_word_addr_c1_3_3, dec_word_addr_c1_2_2, dec_word_addr_c1_1_1, dec_word_addr_c1_0_0
    )
    word_en_c2_0_0 <= (dec_word_addr_c2[0] | (dec_word_addr_c2[1] & arbdp_dword_st_c2))
    word_en_c2_1_1 <= (dec_word_addr_c2[1] | (dec_word_addr_c2[0] & arbdp_dword_st_c2))
    word_en_c2_2_2 <= (dec_word_addr_c2[2] | (dec_word_addr_c2[3] & arbdp_dword_st_c2))
    word_en_c2_3_3 <= (dec_word_addr_c2[3] | (dec_word_addr_c2[2] & arbdp_dword_st_c2))
    word_en_c2_4_4 <= (dec_word_addr_c2[4] | (dec_word_addr_c2[5] & arbdp_dword_st_c2))
    word_en_c2_5_5 <= (dec_word_addr_c2[5] | (dec_word_addr_c2[4] & arbdp_dword_st_c2))
    word_en_c2_6_6 <= (dec_word_addr_c2[6] | (dec_word_addr_c2[7] & arbdp_dword_st_c2))
    word_en_c2_7_7 <= (dec_word_addr_c2[7] | (dec_word_addr_c2[6] & arbdp_dword_st_c2))
    word_en_c2_8_8 <= (dec_word_addr_c2[8] | (dec_word_addr_c2[9] & arbdp_dword_st_c2))
    word_en_c2_9_9 <= (dec_word_addr_c2[9] | (dec_word_addr_c2[8] & arbdp_dword_st_c2))
    word_en_c2_10_10 <= (dec_word_addr_c2[10] | (dec_word_addr_c2[11] & arbdp_dword_st_c2))
    word_en_c2_11_11 <= (dec_word_addr_c2[11] | (dec_word_addr_c2[10] & arbdp_dword_st_c2))
    word_en_c2_12_12 <= (dec_word_addr_c2[12] | (dec_word_addr_c2[13] & arbdp_dword_st_c2))
    word_en_c2_13_13 <= (dec_word_addr_c2[13] | (dec_word_addr_c2[12] & arbdp_dword_st_c2))
    word_en_c2_14_14 <= (dec_word_addr_c2[14] | (dec_word_addr_c2[15] & arbdp_dword_st_c2))
    word_en_c2_15_15 <= (dec_word_addr_c2[15] | (dec_word_addr_c2[14] & arbdp_dword_st_c2))
    word_en_c2 <= cat(
      word_en_c2_15_15, word_en_c2_14_14, word_en_c2_13_13, word_en_c2_12_12, word_en_c2_11_11,
      word_en_c2_10_10, word_en_c2_9_9, word_en_c2_8_8, word_en_c2_7_7, word_en_c2_6_6,
      word_en_c2_5_5, word_en_c2_4_4, word_en_c2_3_3, word_en_c2_2_2, word_en_c2_1_1, word_en_c2_0_0
    )
    dec_lo_scb_way_0_0 <= (scrub_addr_way[1..0] == lit(0, width: 2))
    dec_lo_scb_way_1_1 <= (scrub_addr_way[1..0] == lit(1, width: 2))
    dec_lo_scb_way_2_2 <= (scrub_addr_way[1..0] == lit(2, width: 2))
    dec_lo_scb_way_3_3 <= (scrub_addr_way[1..0] == lit(3, width: 2))
    dec_lo_scb_way <= cat(dec_lo_scb_way_3_3, dec_lo_scb_way_2_2, dec_lo_scb_way_1_1, dec_lo_scb_way_0_0)
    dec_hi_scb_way_0_0 <= (scrub_addr_way[3..2] == lit(0, width: 2))
    dec_hi_scb_way_1_1 <= (scrub_addr_way[3..2] == lit(1, width: 2))
    dec_hi_scb_way_2_2 <= (scrub_addr_way[3..2] == lit(2, width: 2))
    dec_hi_scb_way <= cat(dec_hi_scb_way_2_2, dec_hi_scb_way_1_1, dec_hi_scb_way_0_0)
    dec_scrub_addr_way_0_0 <= (dec_hi_scb_way_0_0 & dec_lo_scb_way_0_0)
    dec_scrub_addr_way_1_1 <= (dec_hi_scb_way_0_0 & dec_lo_scb_way_1_1)
    dec_scrub_addr_way_2_2 <= (dec_hi_scb_way_0_0 & dec_lo_scb_way_2_2)
    dec_scrub_addr_way_3_3 <= (dec_hi_scb_way_0_0 & dec_lo_scb_way_3_3)
    dec_scrub_addr_way_4_4 <= (dec_hi_scb_way_1_1 & dec_lo_scb_way_0_0)
    dec_scrub_addr_way_5_5 <= (dec_hi_scb_way_1_1 & dec_lo_scb_way_1_1)
    dec_scrub_addr_way_6_6 <= (dec_hi_scb_way_1_1 & dec_lo_scb_way_2_2)
    dec_scrub_addr_way_7_7 <= (dec_hi_scb_way_1_1 & dec_lo_scb_way_3_3)
    dec_scrub_addr_way_8_8 <= (dec_hi_scb_way_2_2 & dec_lo_scb_way_0_0)
    dec_scrub_addr_way_9_9 <= (dec_hi_scb_way_2_2 & dec_lo_scb_way_1_1)
    dec_scrub_addr_way_10_10 <= (dec_hi_scb_way_2_2 & dec_lo_scb_way_2_2)
    dec_scrub_addr_way_11_11 <= (dec_hi_scb_way_2_2 & dec_lo_scb_way_3_3)
    dec_scrub_addr_way <= cat(
      dec_scrub_addr_way_11_11, dec_scrub_addr_way_10_10, dec_scrub_addr_way_9_9,
      dec_scrub_addr_way_8_8, dec_scrub_addr_way_7_7, dec_scrub_addr_way_6_6, dec_scrub_addr_way_5_5,
      dec_scrub_addr_way_4_4, dec_scrub_addr_way_3_3, dec_scrub_addr_way_2_2, dec_scrub_addr_way_1_1,
      dec_scrub_addr_way_0_0
    )
    dram_fbd_wen_r1_0_0 <= ((dram_sctag_chunk_id_r1 == lit(0, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_1_1 <= ((dram_sctag_chunk_id_r1 == lit(0, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_2_2 <= ((dram_sctag_chunk_id_r1 == lit(0, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_3_3 <= ((dram_sctag_chunk_id_r1 == lit(0, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_4_4 <= ((dram_sctag_chunk_id_r1 == lit(1, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_5_5 <= ((dram_sctag_chunk_id_r1 == lit(1, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_6_6 <= ((dram_sctag_chunk_id_r1 == lit(1, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_7_7 <= ((dram_sctag_chunk_id_r1 == lit(1, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_8_8 <= ((dram_sctag_chunk_id_r1 == lit(2, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_9_9 <= ((dram_sctag_chunk_id_r1 == lit(2, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_10_10 <= ((dram_sctag_chunk_id_r1 == lit(2, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_11_11 <= ((dram_sctag_chunk_id_r1 == lit(2, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_12_12 <= ((dram_sctag_chunk_id_r1 == lit(3, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_13_13 <= ((dram_sctag_chunk_id_r1 == lit(3, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_14_14 <= ((dram_sctag_chunk_id_r1 == lit(3, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1_15_15 <= ((dram_sctag_chunk_id_r1 == lit(3, width: 2)) & dram_sctag_data_vld_r1)
    dram_fbd_wen_r1 <= cat(
      dram_fbd_wen_r1_15_15, dram_fbd_wen_r1_14_14, dram_fbd_wen_r1_13_13, dram_fbd_wen_r1_12_12,
      dram_fbd_wen_r1_11_11, dram_fbd_wen_r1_10_10, dram_fbd_wen_r1_9_9, dram_fbd_wen_r1_8_8,
      dram_fbd_wen_r1_7_7, dram_fbd_wen_r1_6_6, dram_fbd_wen_r1_5_5, dram_fbd_wen_r1_4_4,
      dram_fbd_wen_r1_3_3, dram_fbd_wen_r1_2_2, dram_fbd_wen_r1_1_1, dram_fbd_wen_r1_0_0
    )
    _tagctl_jbi_req_state_in_0_0_13 = ((ff_tagctl_jbi_req_state_q[0] & oqctl_st_complete_c7) | (ff_tagctl_jbi_req_state_q[1] & reduce_and(rdma_cnt)))
    tagctl_jbi_req_state_in_0_0 <= ((_tagctl_jbi_req_state_in_0_0_13 | tagctl_jbi_req_state_0_0) & (~set_rdma_reg_vld_c3))
    _tagctl_jbi_req_state_in_1_1_14 = (((tagctl_jbi_req_state_0_0 & set_rdma_reg_vld_c3) & (~ld64_inst_c3)) | ff_tagctl_jbi_req_state_q[0])
    tagctl_jbi_req_state_in_1_1 <= (_tagctl_jbi_req_state_in_1_1_14 & (~oqctl_st_complete_c7))
    _tagctl_jbi_req_state_in_2_2_15 = (((tagctl_jbi_req_state_0_0 & set_rdma_reg_vld_c3) & ld64_inst_c3) | ff_tagctl_jbi_req_state_q[1])
    tagctl_jbi_req_state_in_2_2 <= (_tagctl_jbi_req_state_in_2_2_15 & (~reduce_and(rdma_cnt)))
    tagctl_jbi_req_state_in <= cat(tagctl_jbi_req_state_in_2_2, tagctl_jbi_req_state_in_1_1, tagctl_jbi_req_state_in_0_0)
    tagctl_jbi_req_state_0_0 <= (~idle_state_l)
    tagctl_jbi_req_state <= cat(ff_tagctl_jbi_req_state_q, tagctl_jbi_req_state_0_0)
    scdata_col_offset_c2_0_0 <= mux_mux4_col_c2_dout[3]
    scdata_col_offset_c2_1_1 <= mux_mux4_col_c2_dout[2]
    scdata_col_offset_c2_2_2 <= mux_mux4_col_c2_dout[1]
    scdata_col_offset_c2_3_3 <= mux_mux4_col_c2_dout[0]
    scdata_col_offset_c2 <= cat(
      scdata_col_offset_c2_3_3, scdata_col_offset_c2_2_2, scdata_col_offset_c2_1_1,
      scdata_col_offset_c2_0_0
    )
    scdata_word_en_c2_0_0 <= mux_word_en_c2_dout[15]
    scdata_word_en_c2_1_1 <= mux_word_en_c2_dout[14]
    scdata_word_en_c2_2_2 <= mux_word_en_c2_dout[13]
    scdata_word_en_c2_3_3 <= mux_word_en_c2_dout[12]
    scdata_word_en_c2_4_4 <= mux_word_en_c2_dout[11]
    scdata_word_en_c2_5_5 <= mux_word_en_c2_dout[10]
    scdata_word_en_c2_6_6 <= mux_word_en_c2_dout[9]
    scdata_word_en_c2_7_7 <= mux_word_en_c2_dout[8]
    scdata_word_en_c2_8_8 <= mux_word_en_c2_dout[7]
    scdata_word_en_c2_9_9 <= mux_word_en_c2_dout[6]
    scdata_word_en_c2_10_10 <= mux_word_en_c2_dout[5]
    scdata_word_en_c2_11_11 <= mux_word_en_c2_dout[4]
    scdata_word_en_c2_12_12 <= mux_word_en_c2_dout[3]
    scdata_word_en_c2_13_13 <= mux_word_en_c2_dout[2]
    scdata_word_en_c2_14_14 <= mux_word_en_c2_dout[1]
    scdata_word_en_c2_15_15 <= mux_word_en_c2_dout[0]
    scdata_word_en_c2 <= cat(
      scdata_word_en_c2_15_15, scdata_word_en_c2_14_14, scdata_word_en_c2_13_13,
      scdata_word_en_c2_12_12, scdata_word_en_c2_11_11, scdata_word_en_c2_10_10,
      scdata_word_en_c2_9_9, scdata_word_en_c2_8_8, scdata_word_en_c2_7_7, scdata_word_en_c2_6_6,
      scdata_word_en_c2_5_5, scdata_word_en_c2_4_4, scdata_word_en_c2_3_3, scdata_word_en_c2_2_2,
      scdata_word_en_c2_1_1, scdata_word_en_c2_0_0
    )
    so <= lit(0, width: 1)
  end
end
