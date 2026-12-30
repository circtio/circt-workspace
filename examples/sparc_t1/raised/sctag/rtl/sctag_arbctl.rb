# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_arbctl.v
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

# design/sys/iop/sctag/rtl/sctag_arbctl.v:38 (fixed configuration)
class SctagArbctl < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_arbctl"
  end

  output :arbctl_mbctl_inval_inst_c2
  output :arbctl_acc_vd_c2
  output :arbctl_acc_ua_c2
  output :so
  output :mux1_mbsel_px2
  output :mux2_snpsel_px2
  output :mux3_bufsel_px2
  output :mux4_c1sel_px2
  output :data_ecc_idx_en
  output :data_ecc_idx_reset
  output :sel_tecc_addr_px2
  output :sel_decc_addr_px2
  output :sel_diag_addr_px2
  output :sel_diag_tag_addr_px2
  output :inc_tag_ecc_cnt_c3_n
  output :sel_lkup_stalled_tag_px2
  output :bist_or_diag_acc_c1
  output :sel_decc_or_bist_idx
  output :sel_vuad_bist_px2
  output :arbctl_mbctl_inst_vld_c2
  output :arbctl_fbctl_inst_vld_c2
  output :arbctl_inst_vld_c2
  output :arbctl_tagctl_inst_vld_c2
  output :arbctl_wbctl_inst_vld_c2
  output :arbctl_imiss_hit_c10
  output :arbctl_imiss_hit_c4
  output :arbctl_evict_c3
  output :arbctl_evict_c4
  output :sel_c2_stall_idx_c1
  output :arbctl_vuad_acc_px2
  output :arbctl_tag_wr_px2
  output :arbctl_vuad_idx2_sel_px2_n
  output :arbctl_mb_camen_px2
  output :arbctl_fbctl_fbsel_c1
  output :arbctl_mbctl_mbsel_c1
  output :arbctl_iqsel_px2
  output :arbctl_evict_vld_c2
  output :arbctl_inst_diag_c1
  output :arbctl_inst_vld_c1
  output :scdata_fbrd_c3
  output :arbctl_mbctl_ctrue_c9
  output :arbctl_mbctl_cas1_hit_c8
  output :arbctl_decc_data_sel_c9
  output :arbctl_tecc_way_c2, width: 4
  output :arbctl_l2tag_vld_c4
  output :dword_mask_c8, width: 8
  output :arbctl_fill_vld_c2
  output :arbctl_imiss_vld_c2
  output :arbctl_normal_tagacc_c2
  output :arbctl_tagdp_tecc_c2
  output :arbctl_dir_vld_c3_l
  output :arbctl_dc_rd_en_c3
  output :arbctl_ic_rd_en_c3
  output :arbctl_dc_wr_en_c3
  output :arbctl_ic_wr_en_c3
  output :arbctl_dir_panel_dcd_c3, width: 5
  output :arbctl_dir_panel_icd_c3, width: 5
  output :arbctl_lkup_bank_ena_dcd_c3, width: 4
  output :arbctl_lkup_bank_ena_icd_c3, width: 4
  output :arbctl_inval_mask_dcd_c3, width: 8
  output :arbctl_inval_mask_icd_c3, width: 8
  output :arbctl_wr_dc_dir_entry_c3, width: 5
  output :arbctl_wr_ic_dir_entry_c3, width: 5
  output :dir_addr_c9, width: 11
  output :arbctl_dir_wr_en_c4
  output :arbctl_csr_wr_en_c7
  output :arbctl_csr_rd_en_c7
  output :arbctl_evict_c5
  output :arbctl_waysel_gate_c2
  output :arbctl_data_diag_st_c2
  output :arbctl_inval_inst_c2
  output :arbctl_inst_diag_c2
  output :decdp_ld64_inst_c1
  output :arbctl_waysel_inst_vld_c2
  output :arbctl_coloff_inst_vld_c2
  output :arbctl_rdwr_inst_vld_c2
  output :ic_inval_vld_c7
  output :dc_inval_vld_c7
  output :arbctl_inst_l2data_vld_c6
  output :arbctl_csr_wr_en_c3
  output :arbctl_csr_rd_en_c3
  output :arbctl_diag_complete_c3
  output :arbctl_tagctl_pst_with_ctrue_c1
  output :arbctl_csr_st_c2
  output :arbctl_mbctl_hit_off_c1
  output :arbctl_pst_ctrue_en_c8
  output :arbctl_evict_tecc_vld_c2
  output :arbctl_fbctl_hit_off_c1
  output :arbctl_wbctl_hit_off_c1
  output :arbctl_inst_l2vuad_vld_c6
  output :arbctl_inst_l2tag_vld_c6
  output :arbctl_snpsel_c1
  output :arbctl_dbgdp_inst_vld_c3
  output :decdp_tagctl_wr_c1
  output :decdp_pst_inst_c2
  output :decdp_fwd_req_c2
  output :decdp_swap_inst_c2
  output :decdp_imiss_inst_c2
  output :decdp_inst_int_c2
  output :decdp_inst_int_c1
  output :decdp_ld64_inst_c2
  output :decdp_bis_inst_c3
  output :decdp_rmo_st_c3
  output :decdp_strst_inst_c2
  output :decdp_wr8_inst_c2
  output :decdp_wr64_inst_c2
  output :decdp_st_inst_c2
  output :decdp_st_inst_c3
  output :decdp_st_with_ctrue_c2
  output :decdp_ld_inst_c2
  output :arbdp_dword_st_c2
  output :arbdp_pst_with_ctrue_c2
  output :decdp_cas1_inst_c2
  output :decdp_cas2_inst_c2
  output :decdp_cas2_from_mb_c2
  output :decdp_cas2_from_mb_ctrue_c2
  output :arbctl_inst_l2vuad_vld_c3
  output :write_req_c3
  output :atomic_req_c3
  output :prim_req_c3
  output :decdp_pf_inst_c5
  output :decdp_strld_inst_c6
  output :decdp_atm_inst_c6
  output :store_err_c8
  output :arbdp_tecc_inst_mb_c8
  output :arbctl_tagdp_perr_vld_c2
  output :arbdp_tagctl_pst_no_ctrue_c2
  output :arbdp_mbctl_pst_no_ctrue_c2
  output :arbdp_vuadctl_pst_no_ctrue_c2
  output :arbctl_tecc_c2
  output :vuadctl_no_bypass_px2
  output :sel_way_px2
  output :diag_or_tecc_write_px2
  output :arbctl_tag_rd_px2
  output :arbctl_tag_way_px2, width: 12
  output :mux1_mbsel_px1
  output :wr8_inst_no_ctrue_c1
  input :oqctl_arbctl_full_px2
  input :mbctl_arbctl_vld_px1
  input :mbctl_arbctl_cnt12_px2_prev
  input :mbctl_arbctl_snp_cnt8_px1
  input :wbctl_arbctl_full_px1
  input :mbctl_arbctl_hit_c3
  input :fbctl_arbctl_vld_px1
  input :iq_arbctl_vld_px2
  input :iq_arbctl_vbit_px2
  input :iq_arbctl_atm_px2
  input :iq_arbctl_csr_px2
  input :iq_arbctl_st_px2
  input :snpq_arbctl_vld_px1
  input :tagctl_decc_data_sel_c8
  input :tagctl_rdma_vld_px1
  input :data_ecc_active_c3
  input :decc_tag_acc_en_px2
  input :mbctl_nondep_fbhit_c3
  input :mbist_arb_l2d_en
  input :bist_vuad_rd_en_px1
  input :arbdp_inst_fb_c2
  input :arbdp_ioaddr_c1_39to37, width: 3
  input :arbdp_ioaddr_c1_35to33, width: 3
  input :size_field_c8, width: 2
  input :word_lower_cmp_c8
  input :word_upper_cmp_c8
  input :arbaddrdp_addr2_c8
  input :arbdp_inst_size_c7, width: 3
  input :arbdp_diag_wr_way_c2, width: 4
  input :arbdp_inst_byte_addr_c7, width: 3
  input :arbdp_inst_way_c1, width: 4
  input :arbdp_tecc_c1
  input :fbctl_arbdp_way_px2, width: 4
  input :arbdp_inst_mb_c2
  input :arbdp_inst_fb_c1
  input :arbdp_inst_dep_c2
  input :tagctl_hit_l2orfb_c3
  input :tagdp_arbctl_par_err_c3
  input :invalid_evict_c3
  input :arbdp_inst_nc_c3
  input :arbdp_cpuid_c3, width: 3
  input :arbdp_cpuid_c4, width: 3
  input :arbdp_cpuid_c5, width: 3
  input :arbdp_cpuid_c6, width: 3
  input :arbdp_l1way_c3, width: 2
  input :arbdp_addr11to8_c3, width: 4
  input :arbdp_new_addr5to4_px2, width: 2
  input :arbdp_addr5to4_c1, width: 2
  input :arbdp_addr5to4_c2
  input :arbdp_addr5to4_c3, width: 2
  input :arbdp_inst_fb_c3
  input :arbdp_inst_mb_c3
  input :arbdp_inst_tecc_c3
  input :arbdp_inst_bufidhi_c1
  input :arbdp_inst_bufid1_c1
  input :arbdp_inst_mb_c1
  input :arbdp_evict_c1
  input :arbdp_inst_rqtyp_c1, width: 5
  input :arbdp_inst_rsvd_c1
  input :arbdp_inst_nc_c1
  input :arbdp_word_addr_c1, width: 2
  input :arbdp_inst_ctrue_c1
  input :arbdp_inst_size_c1, width: 3
  input :arbdp_addr_start_c2
  input :arbdp_rdma_inst_c2
  input :arbdp_inst_bufidlo_c2
  input :arbdp_inst_rqtyp_c2, width: 5
  input :arbdp_inst_rqtyp_c6, width: 5
  input :arbaddr_addr22_c2
  input :bist_acc_vd_px1
  input :mbist_arbctl_l2t_write
  input :l2_bypass_mode_on
  input :rclk
  input :grst_l
  input :arst_l
  input :dbginit_l
  input :si
  input :se
  input :sehold

  wire :arbctl_tag_acc_px2
  wire :sel_delayed_fill_wr_c1
  wire :sel_fill_wr_px2
  wire :set_gate_off_prim_req_px2
  wire :gate_off_prim_req_c1
  wire :gate_off_prim_req_state
  wire :gate_off_prim_req_state_in
  wire :arbctl_inst_l2vuad_c2
  wire :inst_l2vuad_vld_c2
  wire :inst_l2vuad_vld_c3
  wire :inst_l2vuad_vld_c4
  wire :inst_l2tag_vld_c3
  wire :inst_l2tag_vld_c4
  wire :arbctl_multi_cyc_c1
  wire :arbctl_stall_c2
  wire :same_col_stall_c1
  wire :arbctl_prev_stall_c1
  wire :arbctl_stall_c1
  wire :decdp_st_inst_c3_1
  wire :mbf_valid_px1
  wire :mbf_valid_px2
  wire :snp_valid_px2
  wire :fbf_valid_px1
  wire :mbsel_px2
  wire :mbsel_c1
  wire :snpsel_px2
  wire :snpsel_c1
  wire :snpsel_c2
  wire :snpsel_c3
  wire :fbsel_px2
  wire :fbsel_c1
  wire :iqsel_px2
  wire :mbfull_px2
  wire :arbctl_inst_vld_px2
  wire :inst_vld_c2_prev
  wire :atm_instr_c1
  wire :atm_instr_px2
  wire :inc_tag_ecc_cnt_c3
  wire :arbctl_inst_l2tag_c2
  wire :inst_l2tag_vld_c2
  wire :arbctl_inst_l2data_c2
  wire :inst_l2data_vld_c2
  wire :inst_l2data_vld_c3
  wire :inst_l2data_vld_c4
  wire :inst_l2data_vld_c5
  wire :inst_l2data_vld_c6
  wire :cmp_lower_c9
  wire :cmp_upper_c9
  wire :cmp_dword_c9
  wire :tecc_st_cnt_plus1, width: 7
  wire :tecc_st_cnt, width: 7
  wire :tag_diag_or_tecc_way_c2, width: 4
  wire :stalled_tag, width: 4
  wire :inst_size_c7, width: 3
  wire :end_addr_2to0, width: 3
  wire :dec_start_addr, width: 8
  wire :dec_end_addr, width: 8
  wire :cum_or_start_addr_c7, width: 8
  wire :cum_or_end_addr_c7, width: 8
  wire :dword_mask_c7, width: 8
  wire :hit_l2orfb_c4
  wire :hit_l2orfb_c5
  wire :hit_l2orfb_c6
  wire :hit_l2orfb_c7
  wire :hit_l2orfb_c8
  wire :arbctl_inst_vld_c3
  wire :arbctl_inst_vld_c3_1
  wire :dir_addr_cnt_plus1, width: 11
  wire :dir_addr_cnt_c3, width: 11
  wire :dir_addr_cnt_c4, width: 11
  wire :dir_addr_cnt_c5, width: 11
  wire :dir_addr_cnt_c6, width: 11
  wire :dir_addr_cnt_c7, width: 11
  wire :dir_addr_cnt_c8, width: 11
  wire :dir_entry_c3, width: 5
  wire :dir_entry_c4, width: 5
  wire :dir_entry_c5, width: 5
  wire :dir_entry_c6, width: 5
  wire :tmp_wr_dir_entry_c3, width: 5
  wire :wr_dir_entry_c3, width: 5
  wire :def_inval_entry
  wire :dc_wr_panel_c3, width: 5
  wire :dc_wr_panel_c4, width: 5
  wire :dc_wr_panel_c5, width: 5
  wire :dc_wr_panel_c6, width: 5
  wire :tmp_dc_wr_panel_c3, width: 5
  wire :ic_wr_panel_c3, width: 5
  wire :ic_wr_panel_c4, width: 5
  wire :ic_wr_panel_c5, width: 5
  wire :ic_wr_panel_c6, width: 5
  wire :tmp_ic_wr_panel_c3, width: 5
  wire :self_inval_mask_c3, width: 8
  wire :others_inval_mask_c3, width: 8
  wire :tmp_inval_mask_c3, width: 8
  wire :cpuid_c3, width: 3
  wire :ld_inst_c3
  wire :ld_hit_c3
  wire :sel_stld_mask
  wire :inval_inst_vld_c2
  wire :dc_inval_vld_c3
  wire :ic_inval_vld_c3
  wire :inval_inst_vld_c3
  wire :dc_inval_vld_c4
  wire :ic_inval_vld_c4
  wire :inval_inst_vld_c4
  wire :dc_inval_vld_c5
  wire :ic_inval_vld_c5
  wire :inval_inst_vld_c5
  wire :dc_inval_vld_c6
  wire :ic_inval_vld_c6
  wire :inval_inst_vld_c6
  wire :dc_inval_c3
  wire :ic_inval_c3
  wire :dc_cam_addr_c3, width: 4
  wire :ic_cam_addr_c3, width: 4
  wire :enc_cam_addr_c4
  wire :dc_hitqual_cam_en0_c3
  wire :dc_hitqual_cam_en1_c3
  wire :ic_hitqual_cam_en_c2
  wire :tmp_bank_icd_c3
  wire :st_cam_en_c2
  wire :waysel_gate_c1
  wire :arbctl_imiss_hit_c5
  wire :arbctl_imiss_hit_c7
  wire :arbctl_imiss_hit_c8
  wire :arbctl_imiss_hit_c9
  wire :tecc_inst_c2
  wire :tecc_tag_acc_en_px2
  wire :inc_tag_ecc_cnt_c2
  wire :data_ecc_active_c4
  wire :arbctl_inst_csr_c2
  wire :imiss_inst_c3
  wire :st_cam_en_c3
  wire :sp_cam_en_c2
  wire :sp_cam_en_c3
  wire :ic_hitqual_cam_en_c3
  wire :imiss_hit_c3
  wire :arbctl_evict_unqual_c3
  wire :arbctl_csr_wr_en_c2
  wire :arbctl_csr_wr_en_c4
  wire :arbctl_csr_wr_en_c5
  wire :arbctl_csr_wr_en_c6
  wire :arbctl_csr_wr_en_c8
  wire :arbctl_csr_rd_en_c2
  wire :arbctl_csr_rd_en_c4
  wire :arbctl_csr_rd_en_c5
  wire :arbctl_csr_rd_en_c6
  wire :inst_l2vuad_vld_c5
  wire :inst_l2vuad_vld_c6
  wire :inst_l2tag_vld_c5
  wire :inst_l2tag_vld_c6
  wire :arbctl_inst_csr_c1
  wire :arbctl_inst_l2data_c1
  wire :arbctl_inst_l2tag_c1
  wire :arbctl_inst_l2vuad_c1
  wire :store_inst_en_c3
  wire :sp_tag_access_c1
  wire :sp_tag_access_px2
  wire :arbctl_tag_acc_c1
  wire :normal_tagacc_c1
  wire :normal_tagacc_c2
  wire :arbctl_stall_unqual_c2
  wire :wr64_inst_c3
  wire :rdma_64B_stall
  wire :arbctl_fill_vld_c3
  wire :arbctl_imiss_hit_c6
  wire :gate_off_buf_req_px2
  wire :snp_muxsel_px1
  wire :arbctl_dir_wr_en_c3
  wire :bist_enable_c1
  wire :bist_enable_c2
  wire :bist_acc_vd_c1
  wire :bist_acc_vd_c2
  wire :decdp_inst_int_or_inval_c1
  wire :arbdp_inst_mb_or_fb_c1
  wire :decdp_rmo_st_c2
  wire :decdp_bis_inst_c2
  wire :decdp_strst_inst_c1
  wire :decdp_wr8_inst_c1
  wire :decdp_wr64_inst_c1
  wire :decdp_st_inst_c1
  wire :dec_evict_c1
  wire :dec_evict_c2
  wire :decdp_strpst_inst_c1
  wire :decdp_rdmapst_inst_c1
  wire :decdp_pst_inst_c1
  wire :pst_with_ctrue_c1
  wire :decdp_cas1_inst_c1
  wire :decdp_cas2_inst_c1
  wire :decdp_cas2_from_mb_c1
  wire :decdp_cas2_from_mb_ctrue_c1
  wire :decdp_cas2_from_xbar_c1
  wire :decdp_pst_st_c1
  wire :pst_no_ctrue_c1
  wire :st_with_ctrue_c1
  wire :arbdp_tecc_inst_c1
  wire :store_err_c2
  wire :store_err_c3
  wire :store_err_c4
  wire :store_err_c5
  wire :store_err_c6
  wire :store_err_c7
  wire :decdp_fwd_req_c1
  wire :decdp_swap_inst_c1
  wire :decdp_camld_inst_c1
  wire :decdp_camld_inst_c2
  wire :decdp_imiss_inst_c1
  wire :decdp_ld_inst_c1
  wire :decdp_pf_inst_c1
  wire :decdp_pf_inst_c2
  wire :decdp_pf_inst_c3
  wire :decdp_pf_inst_c4
  wire :dword_st_c1
  wire :decdp_dc_inval_c1
  wire :decdp_dc_inval_c2
  wire :decdp_ic_inval_c1
  wire :decdp_ic_inval_c2
  wire :multi_cyc_op_c1
  wire :decdp_pst_inst_c3
  wire :decdp_pst_inst_c4
  wire :decdp_pst_inst_c5
  wire :decdp_pst_inst_c6
  wire :decdp_pst_inst_c7
  wire :pst_no_ctrue_c3
  wire :pst_no_ctrue_c4
  wire :pst_no_ctrue_c5
  wire :pst_no_ctrue_c6
  wire :pst_no_ctrue_c7
  wire :arbdp_pst_no_ctrue_c8
  wire :decdp_cas1_inst_c3
  wire :decdp_cas1_inst_c4
  wire :decdp_cas1_inst_c5
  wire :decdp_cas1_inst_c6
  wire :decdp_cas1_inst_c7
  wire :decdp_cas1_inst_c8
  wire :sp_pst_inst_c2
  wire :sp_pst_inst_c3
  wire :sp_pst_inst_c4
  wire :sp_pst_inst_c5
  wire :sp_pst_inst_c6
  wire :sp_pst_inst_c7
  wire :decdp_strpst_inst_c2
  wire :decdp_rdmapst_inst_c2
  wire :write_req_c2
  wire :atomic_req_c2
  wire :arbdp_tecc_inst_mb_c3
  wire :arbdp_tecc_inst_mb_c4
  wire :arbdp_tecc_inst_mb_c5
  wire :arbdp_tecc_inst_mb_c6
  wire :arbdp_tecc_inst_mb_c7
  wire :tecc_st_cnt_reset
  wire :arbctl_inst_vld_c2_1
  wire :arbctl_inst_vld_c2_2
  wire :arbctl_inst_vld_c2_3
  wire :arbctl_inst_vld_c2_4
  wire :arbctl_inst_vld_c2_5
  wire :arbctl_inst_vld_c2_6
  wire :arbctl_inst_vld_c2_7
  wire :imiss_stall_op_c1inc1
  wire :decdp_cas1_inst_c1_1
  wire :decdp_cas1_inst_c2_1
  wire :arbctl_stall_tmp_c1
  wire :mbf_valid_px2_1
  wire :fbf_valid_px2_1
  wire :snp_valid_px2_1
  wire :arbctl_inst_vld_c1_1
  wire :decdp_st_inst_c2_1
  wire :decdp_strst_inst_c2_1
  wire :tecc_tag_acc_en_px1
  wire :arbctl_tagdp_tecc_c1
  wire :arbctl_csr_wr_en_c3_1
  wire :decdp_wr64_inst_c2_1
  wire :arbdp_pst_no_ctrue_c2_1
  wire :parerr_gate_c1
  wire :parerr_gate_c2
  wire :dec_evict_tecc_c1
  wire :dec_evict_tecc_c2
  wire :arbdp_evict_c2
  wire :arbdp_evict_c3
  wire :arbctl_inst_vld_c2_8
  wire :arbctl_inst_vld_c2_9
  wire :arbctl_inst_vld_c2_10
  wire :bist_vuad_rd_en_px2
  wire :bist_acc_vd_px2
  wire :store_inst_vld_c3
  wire :store_inst_vld_c3_1
  wire :lower_cas_c8
  wire :lower_cas_c9
  wire :upper_cas_c8
  wire :upper_cas_c9
  wire :word_lower_cmp_c9
  wire :word_upper_cmp_c9
  wire :enc_tag_way_px2, width: 4
  wire :dec_lo_way_sel_c1, width: 4
  wire :dec_hi_way_sel_c1, width: 3
  wire :decdp_st_inst_c3_2
  wire :arbctl_inst_vld_c3_2
  wire :store_inst_vld_c3_2
  wire :arbctl_inst_l2tag_c2_1
  wire :scrub_fsm_count_eq_5_px1
  wire :scrub_fsm_count_eq_6_px2
  wire :diag_or_tecc_acc_px2
  wire :diag_or_tecc_acc_c1
  wire :diag_or_scr_way_sel
  wire :inst_l2tag_vld_c2_1
  wire :scrub_fsm_count_eq_0_px1
  wire :scrub_fsm_count_eq_1_px2
  wire :inst_bufid1_c2
  wire :mux3_bufsel_px1
  wire :snp_valid_px1
  wire :wr8_inst_pst_c1
  wire :arbdp_inst_fb_c1_qual
  wire :dbb_rst_l
  wire :l2_bypass_mode_on_d1
  wire :tecc_c2
  wire :arbctl_inst_nc_c2
  wire :reset_flop_si
  wire :ff_gate_off_prim_req_c1_si
  wire :ff_gate_off_prim_req_state_si
  wire :ff_l2_bypass_mode_on_d1_si
  wire :ff_mbf_valid_px2_si
  wire :ff_mbf_valid_px2_1_si
  wire :ff_fbf_valid_px2_1_si
  wire :ff_snp_valid_px2_si
  wire :ff_snp_valid_px2_1_si
  wire :ff_mux3_bufsel_px2_si
  wire :ff_atm_instr_c1_si
  wire :ff_tecc_c2_si
  wire :ff_arbctl_tecc_c2_si
  wire :ff_data_ecc_active_c4_si
  wire :ff_bist_vuad_rd_en_px1_si
  wire :ff_bist_enable_c1_si
  wire :ff_bist_enable_c2_si
  wire :ff_bist_acc_vd_px2_si
  wire :ff_bist_acc_vd_c1_si
  wire :ff_bist_acc_vd_c2_si
  wire :ff_arbctl_tag_acc_c1_si
  wire :ff_sp_tag_access_c1_si
  wire :ff_normal_tagacc_c2_si
  wire :ff_mbfull_px2_si
  wire :ff_mbsel_c1_si
  wire :ff_fbsel_c1_si
  wire :ff_snpsel_c1_si
  wire :ff_snpsel_c2_si
  wire :ff_snpsel_c3_si
  wire :ff_arbctl_evict_c3_si
  wire :ff_arbctl_evict_c4_si
  wire :ff_arbctl_evict_c5_si
  wire :ff_imiss_inst_c3_si
  wire :ff_arbctl_imiss_hit_c4_si
  wire :ff_arbctl_imiss_hit_c5_si
  wire :ff_arbctl_imiss_hit_c6_si
  wire :ff_arbctl_imiss_hit_c7_si
  wire :ff_arbctl_imiss_hit_c8_si
  wire :ff_arbctl_imiss_hit_c9_si
  wire :ff_arbctl_imiss_hit_c10_si
  wire :ff_arbctl_inst_diag_c2_si
  wire :ff_arbctl_inst_csr_c1_si
  wire :ff_arbctl_inst_l2data_c2_si
  wire :ff_inst_l2data_vld_c3_si
  wire :ff_inst_l2data_vld_c4_si
  wire :ff_inst_l2data_vld_c5_si
  wire :ff_inst_l2data_vld_c6_si
  wire :ff_arbctl_csr_wr_en_c3_si
  wire :ff_arbctl_csr_wr_en_c3_1_si
  wire :ff_arbctl_csr_wr_en_c4_si
  wire :ff_arbctl_csr_wr_en_c5_si
  wire :ff_arbctl_csr_wr_en_c6_si
  wire :ff_arbctl_csr_wr_en_c7_si
  wire :ff_arbctl_csr_wr_en_c8_si
  wire :ff_arbctl_csr_rd_en_c3_si
  wire :ff_arbctl_csr_rd_en_c4_si
  wire :ff_arbctl_csr_rd_en_c5_si
  wire :ff_arbctl_csr_rd_en_c6_si
  wire :ff_arbctl_csr_rd_en_c7_si
  wire :ff_arbctl_inst_l2tag_c2_si
  wire :ff_arbctl_inst_l2tag_c2_1_si
  wire :ff_inst_l2tag_vld_c3_si
  wire :ff_inst_l2tag_vld_c4_si
  wire :ff_inst_l2tag_vld_c5_si
  wire :ff_inst_l2tag_vld_c6_si
  wire :ff_arbctl_inst_l2vuad_c2_si
  wire :ff_inst_l2vuad_vld_c3_si
  wire :ff_inst_l2vuad_vld_c4_si
  wire :ff_inst_l2vuad_vld_c5_si
  wire :ff_inst_l2vuad_vld_c6_si
  wire :ff_decc_data_sel_c9_si
  wire :ff_lower_cas_c9_si
  wire :ff_upper_cas_c9_si
  wire :ff_word_lower_cmp_c9_si
  wire :ff_word_upper_cmp_c9_si
  wire :ff_tecc_inst_c2_si
  wire :ff_inc_tag_ecc_cnt_c3_si
  wire :ff_tag_ecc_fsm_count_q, width: 7
  wire :ff_tag_ecc_fsm_count_si, width: 7
  wire :ff_scrub_fsm_count_eq_6_px2_si
  wire :ff_scrub_fsm_count_eq_1_px2_si
  wire :ff_tecc_tag_acc_en_px2_si
  wire :ff_arbctl_tagdp_tecc_c2_si
  wire :ff_diag_or_tecc_acc_c1_si
  wire :mux1_tag_way_px_dout, width: 4
  wire :mux1_tag_way_px_in0, width: 4
  wire :mux1_tag_way_px_sel1
  wire :mux2_tag_way_px_dout, width: 4
  wire :mux2_tag_way_px_sel1
  wire :mux3_tag_way_px_dout, width: 4
  wire :mux3_tag_way_px_sel0
  wire :ff_hit_l2orfb_c4_si
  wire :ff_hit_l2orfb_c5_si
  wire :ff_hit_l2orfb_c6_si
  wire :ff_hit_l2orfb_c7_si
  wire :ff_hit_l2orfb_c8_si
  wire :ff_dword_mask_c8_q, width: 8
  wire :ff_dword_mask_c8_si, width: 8
  wire :ff_fbrd_c3_si
  wire :ff_st_cam_en_c3_si
  wire :ff_sp_cam_en_c3_si
  wire :ff_enc_cam_addr_c4_din
  wire :ff_enc_cam_addr_c4_si
  wire :ff_arbctl_inst_nc_c2_si
  wire :ff_ic_hitqual_cam_en_c3_si
  wire :mux_cpuid_c3_dout, width: 3
  wire :mux_cpuid_c3_sel1
  wire :ff_ld_inst_c3_si
  wire :mux1_inval_mask_c3_dout, width: 8
  wire :mux1_inval_mask_c3_sel1
  wire :mux2_inval_mask_c3_dout, width: 8
  wire :mux2_inval_mask_c3_in1, width: 8
  wire :mux2_inval_mask_c3_sel1
  wire :mux1_ic_inval_mask_c3_dout, width: 8
  wire :mux1_ic_inval_mask_c3_in1, width: 8
  wire :mux1_ic_inval_mask_c3_sel1
  wire :ff_dc_inval_c3_si
  wire :ff_ic_inval_c3_si
  wire :ff_dc_inval_vld_c4_si
  wire :ff_dc_inval_vld_c5_si
  wire :ff_dc_inval_vld_c6_si
  wire :ff_dc_inval_vld_c7_si
  wire :ff_ic_inval_vld_c4_si
  wire :ff_ic_inval_vld_c5_si
  wire :ff_ic_inval_vld_c6_si
  wire :ff_ic_inval_vld_c7_si
  wire :ff_arbctl_dir_wr_en_c4_si
  wire :ff_dir_addr_cnt_q, width: 11
  wire :ff_dir_addr_cnt_si, width: 11
  wire :ff_dir_addr_cnt_c4_q, width: 11
  wire :ff_dir_addr_cnt_c4_si, width: 11
  wire :ff_dir_addr_cnt_c5_q, width: 11
  wire :ff_dir_addr_cnt_c5_si, width: 11
  wire :ff_dir_addr_cnt_c6_q, width: 11
  wire :ff_dir_addr_cnt_c6_si, width: 11
  wire :ff_dir_addr_cnt_c7_q, width: 11
  wire :ff_dir_addr_cnt_c7_si, width: 11
  wire :ff_dir_addr_c8_q, width: 11
  wire :ff_dir_addr_c8_si, width: 11
  wire :ff_dir_addr_c9_q, width: 11
  wire :ff_dir_addr_c9_si, width: 11
  wire :mux_inval_dir_entry_c3_dout, width: 5
  wire :mux_dir_entry_c3_dout, width: 5
  wire :mux_dir_entry_c3_in0, width: 5
  wire :mux_dir_entry_c3_sel1
  wire :ff_dc_wr_panel_c4_q, width: 5
  wire :ff_dc_wr_panel_c4_si, width: 5
  wire :ff_dc_wr_panel_c5_q, width: 5
  wire :ff_dc_wr_panel_c5_si, width: 5
  wire :ff_dc_wr_panel_c6_q, width: 5
  wire :ff_dc_wr_panel_c6_si, width: 5
  wire :mux_inval_dc_panel_c3_dout, width: 5
  wire :mux_dc_dir_panel_c3_dout, width: 5
  wire :mux_dc_dir_panel_c3_in0, width: 5
  wire :mux_dc_dir_panel_c3_sel1
  wire :ff_ic_wr_panel_c4_q, width: 5
  wire :ff_ic_wr_panel_c4_si, width: 5
  wire :ff_ic_wr_panel_c5_q, width: 5
  wire :ff_ic_wr_panel_c5_si, width: 5
  wire :ff_ic_wr_panel_c6_q, width: 5
  wire :ff_ic_wr_panel_c6_si, width: 5
  wire :mux_inval_ic_panel_c3_dout, width: 5
  wire :mux_ic_dir_panel_c3_dout, width: 5
  wire :mux_ic_dir_panel_c3_in0, width: 5
  wire :mux_ic_dir_panel_c3_sel1
  wire :ff_wr64_inst_c3_si
  wire :ff_waysel_gate_c2_si
  wire :ff_parerr_gate_c1_si
  wire :ff_arbctl_stall_c1_si
  wire :ff_arbctl_inst_vld_c1_rst
  wire :ff_arbctl_inst_vld_c1_en
  wire :ff_arbctl_inst_vld_c1_si
  wire :ff_arbctl_inst_vld_c1_1_si
  wire :ff_arbctl_inst_vld_c2_si
  wire :ff_arbctl_inst_vld_c2_1_si
  wire :ff_arbctl_inst_vld_c2_2_si
  wire :ff_arbctl_inst_vld_c2_3_si
  wire :ff_arbctl_inst_vld_c2_4_si
  wire :ff_arbctl_inst_vld_c2_5_si
  wire :ff_arbctl_inst_vld_c2_6_si
  wire :ff_arbctl_inst_vld_c2_7_si
  wire :ff_arbctl_inst_vld_c2_8_si
  wire :ff_arbctl_inst_vld_c2_9_si
  wire :ff_arbctl_inst_vld_c2_10_si
  wire :ff_arbctl_inst_vld_c3_si
  wire :ff_arbctl_inst_vld_c3_1_si
  wire :ff_arbctl_inst_vld_c3_2_si
  wire :ff_dec_evict_c2_si
  wire :ff_dec_evict_tecc_c2_si
  wire :ff_decdp_st_inst_c2_si
  wire :ff_decdp_st_inst_c2_1_si
  wire :ff_decdp_st_inst_c3_si
  wire :ff_decdp_st_inst_c3_1_si
  wire :ff_decdp_st_inst_c3_2_si
  wire :ff_arbdp_inst_bufid1_c2_si
  wire :ff_decdp_bis_inst_c2_si
  wire :ff_decdp_rmo_st_c2_si
  wire :ff_decdp_strst_inst_c2_si
  wire :ff_decdp_strst_inst_c2_1_si
  wire :ff_decdp_wr8_inst_c2_si
  wire :ff_decdp_wr64_inst_c2_si
  wire :ff_decdp_wr64_inst_c2_1_si
  wire :ff_decdp_ld64_inst_c1_si
  wire :ff_decdp_inst_int_c2_si
  wire :ff_decdp_pst_inst_c2_si
  wire :ff_decdp_pst_inst_c3_si
  wire :ff_decdp_pst_inst_c4_si
  wire :ff_decdp_pst_inst_c5_si
  wire :ff_decdp_pst_inst_c6_si
  wire :ff_decdp_pst_inst_c7_si
  wire :ff_st_no_ctrue_c1_si
  wire :ff_arbdp_pst_no_ctrue_c2_1_si
  wire :ff_arbdp_pst_with_ctrue_c2_si
  wire :ff_arbdp_tagctl_pst_no_ctrue_c2_si
  wire :ff_arbdp_mbctl_pst_no_ctrue_c2_si
  wire :ff_arbdp_vuadctl_pst_no_ctrue_c2_si
  wire :ff_decdp_cas1_inst_c2_si
  wire :ff_decdp_cas1_inst_c2_1_si
  wire :ff_decdp_cas2_inst_c2_si
  wire :ff_decdp_cas2_from_mb_c2_si
  wire :ff_decdp_cas2_from_mb_ctrue_c2_si
  wire :ff_store_err_c3_si
  wire :ff_store_err_c4_si
  wire :ff_store_err_c5_si
  wire :ff_store_err_c6_si
  wire :ff_store_err_c7_si
  wire :ff_store_err_c8_si
  wire :ff_decdp_fwd_req_c2_si
  wire :ff_decdp_swap_inst_c2_si
  wire :ff_decdp_imiss_inst_c2_si
  wire :ff_decdp_camld_inst_c2_si
  wire :ff_decdp_ld_inst_c2_si
  wire :ff_decdp_pf_inst_c2_si
  wire :ff_decdp_pf_inst_c3_si
  wire :ff_decdp_pf_inst_c4_si
  wire :ff_decdp_pf_inst_c5_si
  wire :ff_arbdp_dword_st_c2_si
  wire :ff_decdp_dc_inval_c2_si
  wire :ff_decdp_ic_inval_c2_si
  wire :ff_pst_no_ctrue_c3_si
  wire :ff_pst_no_ctrue_c4_si
  wire :ff_pst_no_ctrue_c5_si
  wire :ff_pst_no_ctrue_c6_si
  wire :ff_pst_no_ctrue_c7_si
  wire :ff_pst_no_ctrue_c8_si
  wire :ff_decdp_cas1_inst_c3_si
  wire :ff_decdp_cas1_inst_c4_si
  wire :ff_decdp_cas1_inst_c5_si
  wire :ff_decdp_cas1_inst_c6_si
  wire :ff_decdp_cas1_inst_c7_si
  wire :ff_decdp_cas1_inst_c8_si
  wire :ff_decdp_strpst_inst_c2_si
  wire :ff_decdp_rdmapst_inst_c2_si
  wire :ff_sp_pst_inst_c3_si
  wire :ff_sp_pst_inst_c4_si
  wire :ff_sp_pst_inst_c5_si
  wire :ff_sp_pst_inst_c6_si
  wire :ff_sp_pst_inst_c7_si
  wire :ff_atomic_req_c3_si
  wire :ff_write_req_c2_si
  wire :ff_arbdp_evict_c2_si
  wire :ff_arbdp_evict_c3_si
  wire :ff_arbdp_tecc_inst_mb_c4_si
  wire :ff_arbdp_tecc_inst_mb_c5_si
  wire :ff_arbdp_tecc_inst_mb_c6_si
  wire :ff_arbdp_tecc_inst_mb_c7_si
  wire :ff_arbdp_tecc_inst_mb_c8_si
  wire :dec_lo_way_sel_c1_0_0
  wire :dec_lo_way_sel_c1_1_1
  wire :dec_lo_way_sel_c1_2_2
  wire :dec_lo_way_sel_c1_3_3
  wire :dec_hi_way_sel_c1_0_0
  wire :dec_hi_way_sel_c1_1_1
  wire :dec_hi_way_sel_c1_2_2
  wire :arbctl_tag_way_px2_0_0
  wire :arbctl_tag_way_px2_1_1
  wire :arbctl_tag_way_px2_2_2
  wire :arbctl_tag_way_px2_3_3
  wire :arbctl_tag_way_px2_4_4
  wire :arbctl_tag_way_px2_5_5
  wire :arbctl_tag_way_px2_6_6
  wire :arbctl_tag_way_px2_7_7
  wire :arbctl_tag_way_px2_8_8
  wire :arbctl_tag_way_px2_9_9
  wire :arbctl_tag_way_px2_10_10
  wire :arbctl_tag_way_px2_11_11
  wire :inst_size_c7_0_0
  wire :inst_size_c7_1_1
  wire :inst_size_c7_2_2
  wire :dec_start_addr_0_0
  wire :dec_start_addr_1_1
  wire :dec_start_addr_2_2
  wire :dec_start_addr_3_3
  wire :dec_start_addr_4_4
  wire :dec_start_addr_5_5
  wire :dec_start_addr_6_6
  wire :dec_start_addr_7_7
  wire :dec_end_addr_0_0
  wire :dec_end_addr_1_1
  wire :dec_end_addr_2_2
  wire :dec_end_addr_3_3
  wire :dec_end_addr_4_4
  wire :dec_end_addr_5_5
  wire :dec_end_addr_6_6
  wire :dec_end_addr_7_7
  wire :cum_or_start_addr_c7_0_0
  wire :cum_or_start_addr_c7_1_1
  wire :cum_or_start_addr_c7_2_2
  wire :cum_or_start_addr_c7_3_3
  wire :cum_or_start_addr_c7_4_4
  wire :cum_or_start_addr_c7_5_5
  wire :cum_or_start_addr_c7_6_6
  wire :cum_or_start_addr_c7_7_7
  wire :cum_or_end_addr_c7_0_0
  wire :cum_or_end_addr_c7_1_1
  wire :cum_or_end_addr_c7_2_2
  wire :cum_or_end_addr_c7_3_3
  wire :cum_or_end_addr_c7_4_4
  wire :cum_or_end_addr_c7_5_5
  wire :cum_or_end_addr_c7_6_6
  wire :cum_or_end_addr_c7_7_7
  wire :dc_cam_addr_c3_0_0
  wire :dc_cam_addr_c3_1_1
  wire :dc_cam_addr_c3_2_2
  wire :dc_cam_addr_c3_3_3
  wire :arbctl_lkup_bank_ena_dcd_c3_0_0
  wire :arbctl_lkup_bank_ena_dcd_c3_1_1
  wire :arbctl_lkup_bank_ena_dcd_c3_2_2
  wire :arbctl_lkup_bank_ena_dcd_c3_3_3
  wire :ic_cam_addr_c3_0_0
  wire :ic_cam_addr_c3_1_1
  wire :ic_cam_addr_c3_2_2
  wire :ic_cam_addr_c3_3_3
  wire :arbctl_lkup_bank_ena_icd_c3_0_0
  wire :arbctl_lkup_bank_ena_icd_c3_1_1
  wire :arbctl_lkup_bank_ena_icd_c3_2_2
  wire :arbctl_lkup_bank_ena_icd_c3_3_3
  wire :self_inval_mask_c3_0_0
  wire :self_inval_mask_c3_1_1
  wire :self_inval_mask_c3_2_2
  wire :self_inval_mask_c3_3_3
  wire :self_inval_mask_c3_4_4
  wire :self_inval_mask_c3_5_5
  wire :self_inval_mask_c3_6_6
  wire :self_inval_mask_c3_7_7
  wire :wr_dir_entry_c3_1_0, width: 2
  wire :wr_dir_entry_c3_4_2, width: 3

  instance :reset_flop, DffrlAsync, SIZE: 1
  port :grst_l => [:reset_flop, :din]
  port :rclk => [:reset_flop, :clk]
  port :arst_l => [:reset_flop, :rst_l]
  port [:reset_flop, :q] => :dbb_rst_l
  port :se => [:reset_flop, :se]
  port :reset_flop_si => [:reset_flop, :si]

  instance :ff_gate_off_prim_req_c1, DffS0, SIZE: 1
  port :set_gate_off_prim_req_px2 => [:ff_gate_off_prim_req_c1, :din]
  port :rclk => [:ff_gate_off_prim_req_c1, :clk]
  port [:ff_gate_off_prim_req_c1, :q] => :gate_off_prim_req_c1
  port :se => [:ff_gate_off_prim_req_c1, :se]
  port :ff_gate_off_prim_req_c1_si => [:ff_gate_off_prim_req_c1, :si]

  instance :ff_gate_off_prim_req_state, DffrlS, SIZE: 1
  port :gate_off_prim_req_state_in => [:ff_gate_off_prim_req_state, :din]
  port :rclk => [:ff_gate_off_prim_req_state, :clk]
  port :dbb_rst_l => [:ff_gate_off_prim_req_state, :rst_l]
  port [:ff_gate_off_prim_req_state, :q] => :gate_off_prim_req_state
  port :se => [:ff_gate_off_prim_req_state, :se]
  port :ff_gate_off_prim_req_state_si => [:ff_gate_off_prim_req_state, :si]

  instance :ff_l2_bypass_mode_on_d1, DffS0, SIZE: 1
  port :l2_bypass_mode_on => [:ff_l2_bypass_mode_on_d1, :din]
  port :rclk => [:ff_l2_bypass_mode_on_d1, :clk]
  port [:ff_l2_bypass_mode_on_d1, :q] => :l2_bypass_mode_on_d1
  port :se => [:ff_l2_bypass_mode_on_d1, :se]
  port :ff_l2_bypass_mode_on_d1_si => [:ff_l2_bypass_mode_on_d1, :si]

  instance :ff_mbf_valid_px2, DffS0, SIZE: 1
  port :mbf_valid_px1 => [:ff_mbf_valid_px2, :din]
  port :rclk => [:ff_mbf_valid_px2, :clk]
  port [:ff_mbf_valid_px2, :q] => :mbf_valid_px2
  port :se => [:ff_mbf_valid_px2, :se]
  port :ff_mbf_valid_px2_si => [:ff_mbf_valid_px2, :si]

  instance :ff_mbf_valid_px2_1, DffS0, SIZE: 1
  port :mbf_valid_px1 => [:ff_mbf_valid_px2_1, :din]
  port :rclk => [:ff_mbf_valid_px2_1, :clk]
  port [:ff_mbf_valid_px2_1, :q] => :mbf_valid_px2_1
  port :se => [:ff_mbf_valid_px2_1, :se]
  port :ff_mbf_valid_px2_1_si => [:ff_mbf_valid_px2_1, :si]

  instance :ff_fbf_valid_px2_1, DffS0, SIZE: 1
  port :fbf_valid_px1 => [:ff_fbf_valid_px2_1, :din]
  port :rclk => [:ff_fbf_valid_px2_1, :clk]
  port [:ff_fbf_valid_px2_1, :q] => :fbf_valid_px2_1
  port :se => [:ff_fbf_valid_px2_1, :se]
  port :ff_fbf_valid_px2_1_si => [:ff_fbf_valid_px2_1, :si]

  instance :ff_snp_valid_px2, DffS0, SIZE: 1
  port :snp_valid_px1 => [:ff_snp_valid_px2, :din]
  port :rclk => [:ff_snp_valid_px2, :clk]
  port [:ff_snp_valid_px2, :q] => :snp_valid_px2
  port :se => [:ff_snp_valid_px2, :se]
  port :ff_snp_valid_px2_si => [:ff_snp_valid_px2, :si]

  instance :ff_snp_valid_px2_1, DffS0, SIZE: 1
  port :snp_valid_px1 => [:ff_snp_valid_px2_1, :din]
  port :rclk => [:ff_snp_valid_px2_1, :clk]
  port [:ff_snp_valid_px2_1, :q] => :snp_valid_px2_1
  port :se => [:ff_snp_valid_px2_1, :se]
  port :ff_snp_valid_px2_1_si => [:ff_snp_valid_px2_1, :si]

  instance :ff_mux3_bufsel_px2, DffS0, SIZE: 1
  port :mux3_bufsel_px1 => [:ff_mux3_bufsel_px2, :din]
  port :rclk => [:ff_mux3_bufsel_px2, :clk]
  port [:ff_mux3_bufsel_px2, :q] => :mux3_bufsel_px2
  port :se => [:ff_mux3_bufsel_px2, :se]
  port :ff_mux3_bufsel_px2_si => [:ff_mux3_bufsel_px2, :si]

  instance :ff_atm_instr_c1, DffS0, SIZE: 1
  port :atm_instr_px2 => [:ff_atm_instr_c1, :din]
  port :rclk => [:ff_atm_instr_c1, :clk]
  port [:ff_atm_instr_c1, :q] => :atm_instr_c1
  port :se => [:ff_atm_instr_c1, :se]
  port :ff_atm_instr_c1_si => [:ff_atm_instr_c1, :si]

  instance :ff_tecc_c2, DffS0, SIZE: 1
  port :arbdp_tecc_c1 => [:ff_tecc_c2, :din]
  port :rclk => [:ff_tecc_c2, :clk]
  port [:ff_tecc_c2, :q] => :tecc_c2
  port :se => [:ff_tecc_c2, :se]
  port :ff_tecc_c2_si => [:ff_tecc_c2, :si]

  instance :ff_arbctl_tecc_c2, DffS0, SIZE: 1
  port :arbdp_tecc_c1 => [:ff_arbctl_tecc_c2, :din]
  port :rclk => [:ff_arbctl_tecc_c2, :clk]
  port [:ff_arbctl_tecc_c2, :q] => :arbctl_tecc_c2
  port :se => [:ff_arbctl_tecc_c2, :se]
  port :ff_arbctl_tecc_c2_si => [:ff_arbctl_tecc_c2, :si]

  instance :ff_data_ecc_active_c4, DffS0, SIZE: 1
  port :data_ecc_active_c3 => [:ff_data_ecc_active_c4, :din]
  port :rclk => [:ff_data_ecc_active_c4, :clk]
  port [:ff_data_ecc_active_c4, :q] => :data_ecc_active_c4
  port :se => [:ff_data_ecc_active_c4, :se]
  port :ff_data_ecc_active_c4_si => [:ff_data_ecc_active_c4, :si]

  instance :ff_bist_vuad_rd_en_px1, DffS0, SIZE: 1
  port :bist_vuad_rd_en_px1 => [:ff_bist_vuad_rd_en_px1, :din]
  port :rclk => [:ff_bist_vuad_rd_en_px1, :clk]
  port [:ff_bist_vuad_rd_en_px1, :q] => :bist_vuad_rd_en_px2
  port :se => [:ff_bist_vuad_rd_en_px1, :se]
  port :ff_bist_vuad_rd_en_px1_si => [:ff_bist_vuad_rd_en_px1, :si]

  instance :ff_bist_enable_c1, DffS0, SIZE: 1
  port :bist_vuad_rd_en_px2 => [:ff_bist_enable_c1, :din]
  port :rclk => [:ff_bist_enable_c1, :clk]
  port [:ff_bist_enable_c1, :q] => :bist_enable_c1
  port :se => [:ff_bist_enable_c1, :se]
  port :ff_bist_enable_c1_si => [:ff_bist_enable_c1, :si]

  instance :ff_bist_enable_c2, DffS0, SIZE: 1
  port :bist_enable_c1 => [:ff_bist_enable_c2, :din]
  port :rclk => [:ff_bist_enable_c2, :clk]
  port [:ff_bist_enable_c2, :q] => :bist_enable_c2
  port :se => [:ff_bist_enable_c2, :se]
  port :ff_bist_enable_c2_si => [:ff_bist_enable_c2, :si]

  instance :ff_bist_acc_vd_px2, DffS0, SIZE: 1
  port :bist_acc_vd_px1 => [:ff_bist_acc_vd_px2, :din]
  port :rclk => [:ff_bist_acc_vd_px2, :clk]
  port [:ff_bist_acc_vd_px2, :q] => :bist_acc_vd_px2
  port :se => [:ff_bist_acc_vd_px2, :se]
  port :ff_bist_acc_vd_px2_si => [:ff_bist_acc_vd_px2, :si]

  instance :ff_bist_acc_vd_c1, DffS0, SIZE: 1
  port :bist_acc_vd_px2 => [:ff_bist_acc_vd_c1, :din]
  port :rclk => [:ff_bist_acc_vd_c1, :clk]
  port [:ff_bist_acc_vd_c1, :q] => :bist_acc_vd_c1
  port :se => [:ff_bist_acc_vd_c1, :se]
  port :ff_bist_acc_vd_c1_si => [:ff_bist_acc_vd_c1, :si]

  instance :ff_bist_acc_vd_c2, DffS0, SIZE: 1
  port :bist_acc_vd_c1 => [:ff_bist_acc_vd_c2, :din]
  port :rclk => [:ff_bist_acc_vd_c2, :clk]
  port [:ff_bist_acc_vd_c2, :q] => :bist_acc_vd_c2
  port :se => [:ff_bist_acc_vd_c2, :se]
  port :ff_bist_acc_vd_c2_si => [:ff_bist_acc_vd_c2, :si]

  instance :ff_arbctl_tag_acc_c1, DffS0, SIZE: 1
  port :arbctl_tag_acc_px2 => [:ff_arbctl_tag_acc_c1, :din]
  port :rclk => [:ff_arbctl_tag_acc_c1, :clk]
  port [:ff_arbctl_tag_acc_c1, :q] => :arbctl_tag_acc_c1
  port :se => [:ff_arbctl_tag_acc_c1, :se]
  port :ff_arbctl_tag_acc_c1_si => [:ff_arbctl_tag_acc_c1, :si]

  instance :ff_sp_tag_access_c1, DffS0, SIZE: 1
  port :sp_tag_access_px2 => [:ff_sp_tag_access_c1, :din]
  port :rclk => [:ff_sp_tag_access_c1, :clk]
  port [:ff_sp_tag_access_c1, :q] => :sp_tag_access_c1
  port :se => [:ff_sp_tag_access_c1, :se]
  port :ff_sp_tag_access_c1_si => [:ff_sp_tag_access_c1, :si]

  instance :ff_normal_tagacc_c2, DffS0, SIZE: 1
  port :normal_tagacc_c1 => [:ff_normal_tagacc_c2, :din]
  port :rclk => [:ff_normal_tagacc_c2, :clk]
  port [:ff_normal_tagacc_c2, :q] => :normal_tagacc_c2
  port :se => [:ff_normal_tagacc_c2, :se]
  port :ff_normal_tagacc_c2_si => [:ff_normal_tagacc_c2, :si]

  instance :ff_mbfull_px2, DffS0, SIZE: 1
  port :mbctl_arbctl_cnt12_px2_prev => [:ff_mbfull_px2, :din]
  port :rclk => [:ff_mbfull_px2, :clk]
  port [:ff_mbfull_px2, :q] => :mbfull_px2
  port :se => [:ff_mbfull_px2, :se]
  port :ff_mbfull_px2_si => [:ff_mbfull_px2, :si]

  instance :ff_mbsel_c1, DffS0, SIZE: 1
  port :mbsel_px2 => [:ff_mbsel_c1, :din]
  port :rclk => [:ff_mbsel_c1, :clk]
  port [:ff_mbsel_c1, :q] => :mbsel_c1
  port :se => [:ff_mbsel_c1, :se]
  port :ff_mbsel_c1_si => [:ff_mbsel_c1, :si]

  instance :ff_fbsel_c1, DffS0, SIZE: 1
  port :fbsel_px2 => [:ff_fbsel_c1, :din]
  port :rclk => [:ff_fbsel_c1, :clk]
  port [:ff_fbsel_c1, :q] => :fbsel_c1
  port :se => [:ff_fbsel_c1, :se]
  port :ff_fbsel_c1_si => [:ff_fbsel_c1, :si]

  instance :ff_snpsel_c1, DffS0, SIZE: 1
  port :snpsel_px2 => [:ff_snpsel_c1, :din]
  port :rclk => [:ff_snpsel_c1, :clk]
  port [:ff_snpsel_c1, :q] => :snpsel_c1
  port :se => [:ff_snpsel_c1, :se]
  port :ff_snpsel_c1_si => [:ff_snpsel_c1, :si]

  instance :ff_snpsel_c2, DffS0, SIZE: 1
  port :snpsel_c1 => [:ff_snpsel_c2, :din]
  port :rclk => [:ff_snpsel_c2, :clk]
  port [:ff_snpsel_c2, :q] => :snpsel_c2
  port :se => [:ff_snpsel_c2, :se]
  port :ff_snpsel_c2_si => [:ff_snpsel_c2, :si]

  instance :ff_snpsel_c3, DffS0, SIZE: 1
  port :snpsel_c2 => [:ff_snpsel_c3, :din]
  port :rclk => [:ff_snpsel_c3, :clk]
  port [:ff_snpsel_c3, :q] => :snpsel_c3
  port :se => [:ff_snpsel_c3, :se]
  port :ff_snpsel_c3_si => [:ff_snpsel_c3, :si]

  instance :ff_arbctl_evict_c3, DffS0, SIZE: 1
  port :arbctl_evict_vld_c2 => [:ff_arbctl_evict_c3, :din]
  port :rclk => [:ff_arbctl_evict_c3, :clk]
  port [:ff_arbctl_evict_c3, :q] => :arbctl_evict_unqual_c3
  port :se => [:ff_arbctl_evict_c3, :se]
  port :ff_arbctl_evict_c3_si => [:ff_arbctl_evict_c3, :si]

  instance :ff_arbctl_evict_c4, DffS0, SIZE: 1
  port :arbctl_evict_c3 => [:ff_arbctl_evict_c4, :din]
  port :rclk => [:ff_arbctl_evict_c4, :clk]
  port [:ff_arbctl_evict_c4, :q] => :arbctl_evict_c4
  port :se => [:ff_arbctl_evict_c4, :se]
  port :ff_arbctl_evict_c4_si => [:ff_arbctl_evict_c4, :si]

  instance :ff_arbctl_evict_c5, DffS0, SIZE: 1
  port :arbctl_evict_c4 => [:ff_arbctl_evict_c5, :din]
  port :rclk => [:ff_arbctl_evict_c5, :clk]
  port [:ff_arbctl_evict_c5, :q] => :arbctl_evict_c5
  port :se => [:ff_arbctl_evict_c5, :se]
  port :ff_arbctl_evict_c5_si => [:ff_arbctl_evict_c5, :si]

  instance :ff_imiss_inst_c3, DffS0, SIZE: 1
  port :decdp_imiss_inst_c2 => [:ff_imiss_inst_c3, :din]
  port :rclk => [:ff_imiss_inst_c3, :clk]
  port [:ff_imiss_inst_c3, :q] => :imiss_inst_c3
  port :se => [:ff_imiss_inst_c3, :se]
  port :ff_imiss_inst_c3_si => [:ff_imiss_inst_c3, :si]

  instance :ff_arbctl_imiss_hit_c4, DffS0, SIZE: 1
  port :imiss_hit_c3 => [:ff_arbctl_imiss_hit_c4, :din]
  port :rclk => [:ff_arbctl_imiss_hit_c4, :clk]
  port [:ff_arbctl_imiss_hit_c4, :q] => :arbctl_imiss_hit_c4
  port :se => [:ff_arbctl_imiss_hit_c4, :se]
  port :ff_arbctl_imiss_hit_c4_si => [:ff_arbctl_imiss_hit_c4, :si]

  instance :ff_arbctl_imiss_hit_c5, DffS0, SIZE: 1
  port :arbctl_imiss_hit_c4 => [:ff_arbctl_imiss_hit_c5, :din]
  port :rclk => [:ff_arbctl_imiss_hit_c5, :clk]
  port [:ff_arbctl_imiss_hit_c5, :q] => :arbctl_imiss_hit_c5
  port :se => [:ff_arbctl_imiss_hit_c5, :se]
  port :ff_arbctl_imiss_hit_c5_si => [:ff_arbctl_imiss_hit_c5, :si]

  instance :ff_arbctl_imiss_hit_c6, DffS0, SIZE: 1
  port :arbctl_imiss_hit_c5 => [:ff_arbctl_imiss_hit_c6, :din]
  port :rclk => [:ff_arbctl_imiss_hit_c6, :clk]
  port [:ff_arbctl_imiss_hit_c6, :q] => :arbctl_imiss_hit_c6
  port :se => [:ff_arbctl_imiss_hit_c6, :se]
  port :ff_arbctl_imiss_hit_c6_si => [:ff_arbctl_imiss_hit_c6, :si]

  instance :ff_arbctl_imiss_hit_c7, DffS0, SIZE: 1
  port :arbctl_imiss_hit_c6 => [:ff_arbctl_imiss_hit_c7, :din]
  port :rclk => [:ff_arbctl_imiss_hit_c7, :clk]
  port [:ff_arbctl_imiss_hit_c7, :q] => :arbctl_imiss_hit_c7
  port :se => [:ff_arbctl_imiss_hit_c7, :se]
  port :ff_arbctl_imiss_hit_c7_si => [:ff_arbctl_imiss_hit_c7, :si]

  instance :ff_arbctl_imiss_hit_c8, DffS0, SIZE: 1
  port :arbctl_imiss_hit_c7 => [:ff_arbctl_imiss_hit_c8, :din]
  port :rclk => [:ff_arbctl_imiss_hit_c8, :clk]
  port [:ff_arbctl_imiss_hit_c8, :q] => :arbctl_imiss_hit_c8
  port :se => [:ff_arbctl_imiss_hit_c8, :se]
  port :ff_arbctl_imiss_hit_c8_si => [:ff_arbctl_imiss_hit_c8, :si]

  instance :ff_arbctl_imiss_hit_c9, DffS0, SIZE: 1
  port :arbctl_imiss_hit_c8 => [:ff_arbctl_imiss_hit_c9, :din]
  port :rclk => [:ff_arbctl_imiss_hit_c9, :clk]
  port [:ff_arbctl_imiss_hit_c9, :q] => :arbctl_imiss_hit_c9
  port :se => [:ff_arbctl_imiss_hit_c9, :se]
  port :ff_arbctl_imiss_hit_c9_si => [:ff_arbctl_imiss_hit_c9, :si]

  instance :ff_arbctl_imiss_hit_c10, DffS0, SIZE: 1
  port :arbctl_imiss_hit_c9 => [:ff_arbctl_imiss_hit_c10, :din]
  port :rclk => [:ff_arbctl_imiss_hit_c10, :clk]
  port [:ff_arbctl_imiss_hit_c10, :q] => :arbctl_imiss_hit_c10
  port :se => [:ff_arbctl_imiss_hit_c10, :se]
  port :ff_arbctl_imiss_hit_c10_si => [:ff_arbctl_imiss_hit_c10, :si]

  instance :ff_arbctl_inst_diag_c2, DffS0, SIZE: 1
  port :arbctl_inst_diag_c1 => [:ff_arbctl_inst_diag_c2, :din]
  port :rclk => [:ff_arbctl_inst_diag_c2, :clk]
  port [:ff_arbctl_inst_diag_c2, :q] => :arbctl_inst_diag_c2
  port :se => [:ff_arbctl_inst_diag_c2, :se]
  port :ff_arbctl_inst_diag_c2_si => [:ff_arbctl_inst_diag_c2, :si]

  instance :ff_arbctl_inst_csr_c1, DffS0, SIZE: 1
  port :arbctl_inst_csr_c1 => [:ff_arbctl_inst_csr_c1, :din]
  port :rclk => [:ff_arbctl_inst_csr_c1, :clk]
  port [:ff_arbctl_inst_csr_c1, :q] => :arbctl_inst_csr_c2
  port :se => [:ff_arbctl_inst_csr_c1, :se]
  port :ff_arbctl_inst_csr_c1_si => [:ff_arbctl_inst_csr_c1, :si]

  instance :ff_arbctl_inst_l2data_c2, DffS0, SIZE: 1
  port :arbctl_inst_l2data_c1 => [:ff_arbctl_inst_l2data_c2, :din]
  port :rclk => [:ff_arbctl_inst_l2data_c2, :clk]
  port [:ff_arbctl_inst_l2data_c2, :q] => :arbctl_inst_l2data_c2
  port :se => [:ff_arbctl_inst_l2data_c2, :se]
  port :ff_arbctl_inst_l2data_c2_si => [:ff_arbctl_inst_l2data_c2, :si]

  instance :ff_inst_l2data_vld_c3, DffS0, SIZE: 1
  port :inst_l2data_vld_c2 => [:ff_inst_l2data_vld_c3, :din]
  port :rclk => [:ff_inst_l2data_vld_c3, :clk]
  port [:ff_inst_l2data_vld_c3, :q] => :inst_l2data_vld_c3
  port :se => [:ff_inst_l2data_vld_c3, :se]
  port :ff_inst_l2data_vld_c3_si => [:ff_inst_l2data_vld_c3, :si]

  instance :ff_inst_l2data_vld_c4, DffS0, SIZE: 1
  port :inst_l2data_vld_c3 => [:ff_inst_l2data_vld_c4, :din]
  port :rclk => [:ff_inst_l2data_vld_c4, :clk]
  port [:ff_inst_l2data_vld_c4, :q] => :inst_l2data_vld_c4
  port :se => [:ff_inst_l2data_vld_c4, :se]
  port :ff_inst_l2data_vld_c4_si => [:ff_inst_l2data_vld_c4, :si]

  instance :ff_inst_l2data_vld_c5, DffS0, SIZE: 1
  port :inst_l2data_vld_c4 => [:ff_inst_l2data_vld_c5, :din]
  port :rclk => [:ff_inst_l2data_vld_c5, :clk]
  port [:ff_inst_l2data_vld_c5, :q] => :inst_l2data_vld_c5
  port :se => [:ff_inst_l2data_vld_c5, :se]
  port :ff_inst_l2data_vld_c5_si => [:ff_inst_l2data_vld_c5, :si]

  instance :ff_inst_l2data_vld_c6, DffS0, SIZE: 1
  port :inst_l2data_vld_c5 => [:ff_inst_l2data_vld_c6, :din]
  port :rclk => [:ff_inst_l2data_vld_c6, :clk]
  port [:ff_inst_l2data_vld_c6, :q] => :inst_l2data_vld_c6
  port :se => [:ff_inst_l2data_vld_c6, :se]
  port :ff_inst_l2data_vld_c6_si => [:ff_inst_l2data_vld_c6, :si]

  instance :ff_arbctl_csr_wr_en_c3, DffS0, SIZE: 1
  port :arbctl_csr_wr_en_c2 => [:ff_arbctl_csr_wr_en_c3, :din]
  port :rclk => [:ff_arbctl_csr_wr_en_c3, :clk]
  port [:ff_arbctl_csr_wr_en_c3, :q] => :arbctl_csr_wr_en_c3
  port :se => [:ff_arbctl_csr_wr_en_c3, :se]
  port :ff_arbctl_csr_wr_en_c3_si => [:ff_arbctl_csr_wr_en_c3, :si]

  instance :ff_arbctl_csr_wr_en_c3_1, DffS0, SIZE: 1
  port :arbctl_csr_wr_en_c2 => [:ff_arbctl_csr_wr_en_c3_1, :din]
  port :rclk => [:ff_arbctl_csr_wr_en_c3_1, :clk]
  port [:ff_arbctl_csr_wr_en_c3_1, :q] => :arbctl_csr_wr_en_c3_1
  port :se => [:ff_arbctl_csr_wr_en_c3_1, :se]
  port :ff_arbctl_csr_wr_en_c3_1_si => [:ff_arbctl_csr_wr_en_c3_1, :si]

  instance :ff_arbctl_csr_wr_en_c4, DffS0, SIZE: 1
  port :arbctl_csr_wr_en_c3_1 => [:ff_arbctl_csr_wr_en_c4, :din]
  port :rclk => [:ff_arbctl_csr_wr_en_c4, :clk]
  port [:ff_arbctl_csr_wr_en_c4, :q] => :arbctl_csr_wr_en_c4
  port :se => [:ff_arbctl_csr_wr_en_c4, :se]
  port :ff_arbctl_csr_wr_en_c4_si => [:ff_arbctl_csr_wr_en_c4, :si]

  instance :ff_arbctl_csr_wr_en_c5, DffS0, SIZE: 1
  port :arbctl_csr_wr_en_c4 => [:ff_arbctl_csr_wr_en_c5, :din]
  port :rclk => [:ff_arbctl_csr_wr_en_c5, :clk]
  port [:ff_arbctl_csr_wr_en_c5, :q] => :arbctl_csr_wr_en_c5
  port :se => [:ff_arbctl_csr_wr_en_c5, :se]
  port :ff_arbctl_csr_wr_en_c5_si => [:ff_arbctl_csr_wr_en_c5, :si]

  instance :ff_arbctl_csr_wr_en_c6, DffS0, SIZE: 1
  port :arbctl_csr_wr_en_c5 => [:ff_arbctl_csr_wr_en_c6, :din]
  port :rclk => [:ff_arbctl_csr_wr_en_c6, :clk]
  port [:ff_arbctl_csr_wr_en_c6, :q] => :arbctl_csr_wr_en_c6
  port :se => [:ff_arbctl_csr_wr_en_c6, :se]
  port :ff_arbctl_csr_wr_en_c6_si => [:ff_arbctl_csr_wr_en_c6, :si]

  instance :ff_arbctl_csr_wr_en_c7, DffS0, SIZE: 1
  port :arbctl_csr_wr_en_c6 => [:ff_arbctl_csr_wr_en_c7, :din]
  port :rclk => [:ff_arbctl_csr_wr_en_c7, :clk]
  port [:ff_arbctl_csr_wr_en_c7, :q] => :arbctl_csr_wr_en_c7
  port :se => [:ff_arbctl_csr_wr_en_c7, :se]
  port :ff_arbctl_csr_wr_en_c7_si => [:ff_arbctl_csr_wr_en_c7, :si]

  instance :ff_arbctl_csr_wr_en_c8, DffS0, SIZE: 1
  port :arbctl_csr_wr_en_c7 => [:ff_arbctl_csr_wr_en_c8, :din]
  port :rclk => [:ff_arbctl_csr_wr_en_c8, :clk]
  port [:ff_arbctl_csr_wr_en_c8, :q] => :arbctl_csr_wr_en_c8
  port :se => [:ff_arbctl_csr_wr_en_c8, :se]
  port :ff_arbctl_csr_wr_en_c8_si => [:ff_arbctl_csr_wr_en_c8, :si]

  instance :ff_arbctl_csr_rd_en_c3, DffS0, SIZE: 1
  port :arbctl_csr_rd_en_c2 => [:ff_arbctl_csr_rd_en_c3, :din]
  port :rclk => [:ff_arbctl_csr_rd_en_c3, :clk]
  port [:ff_arbctl_csr_rd_en_c3, :q] => :arbctl_csr_rd_en_c3
  port :se => [:ff_arbctl_csr_rd_en_c3, :se]
  port :ff_arbctl_csr_rd_en_c3_si => [:ff_arbctl_csr_rd_en_c3, :si]

  instance :ff_arbctl_csr_rd_en_c4, DffS0, SIZE: 1
  port :arbctl_csr_rd_en_c3 => [:ff_arbctl_csr_rd_en_c4, :din]
  port :rclk => [:ff_arbctl_csr_rd_en_c4, :clk]
  port [:ff_arbctl_csr_rd_en_c4, :q] => :arbctl_csr_rd_en_c4
  port :se => [:ff_arbctl_csr_rd_en_c4, :se]
  port :ff_arbctl_csr_rd_en_c4_si => [:ff_arbctl_csr_rd_en_c4, :si]

  instance :ff_arbctl_csr_rd_en_c5, DffS0, SIZE: 1
  port :arbctl_csr_rd_en_c4 => [:ff_arbctl_csr_rd_en_c5, :din]
  port :rclk => [:ff_arbctl_csr_rd_en_c5, :clk]
  port [:ff_arbctl_csr_rd_en_c5, :q] => :arbctl_csr_rd_en_c5
  port :se => [:ff_arbctl_csr_rd_en_c5, :se]
  port :ff_arbctl_csr_rd_en_c5_si => [:ff_arbctl_csr_rd_en_c5, :si]

  instance :ff_arbctl_csr_rd_en_c6, DffS0, SIZE: 1
  port :arbctl_csr_rd_en_c5 => [:ff_arbctl_csr_rd_en_c6, :din]
  port :rclk => [:ff_arbctl_csr_rd_en_c6, :clk]
  port [:ff_arbctl_csr_rd_en_c6, :q] => :arbctl_csr_rd_en_c6
  port :se => [:ff_arbctl_csr_rd_en_c6, :se]
  port :ff_arbctl_csr_rd_en_c6_si => [:ff_arbctl_csr_rd_en_c6, :si]

  instance :ff_arbctl_csr_rd_en_c7, DffS0, SIZE: 1
  port :arbctl_csr_rd_en_c6 => [:ff_arbctl_csr_rd_en_c7, :din]
  port :rclk => [:ff_arbctl_csr_rd_en_c7, :clk]
  port [:ff_arbctl_csr_rd_en_c7, :q] => :arbctl_csr_rd_en_c7
  port :se => [:ff_arbctl_csr_rd_en_c7, :se]
  port :ff_arbctl_csr_rd_en_c7_si => [:ff_arbctl_csr_rd_en_c7, :si]

  instance :ff_arbctl_inst_l2tag_c2, DffS0, SIZE: 1
  port :arbctl_inst_l2tag_c1 => [:ff_arbctl_inst_l2tag_c2, :din]
  port :rclk => [:ff_arbctl_inst_l2tag_c2, :clk]
  port [:ff_arbctl_inst_l2tag_c2, :q] => :arbctl_inst_l2tag_c2
  port :se => [:ff_arbctl_inst_l2tag_c2, :se]
  port :ff_arbctl_inst_l2tag_c2_si => [:ff_arbctl_inst_l2tag_c2, :si]

  instance :ff_arbctl_inst_l2tag_c2_1, DffS0, SIZE: 1
  port :arbctl_inst_l2tag_c1 => [:ff_arbctl_inst_l2tag_c2_1, :din]
  port :rclk => [:ff_arbctl_inst_l2tag_c2_1, :clk]
  port [:ff_arbctl_inst_l2tag_c2_1, :q] => :arbctl_inst_l2tag_c2_1
  port :se => [:ff_arbctl_inst_l2tag_c2_1, :se]
  port :ff_arbctl_inst_l2tag_c2_1_si => [:ff_arbctl_inst_l2tag_c2_1, :si]

  instance :ff_inst_l2tag_vld_c3, DffS0, SIZE: 1
  port :inst_l2tag_vld_c2 => [:ff_inst_l2tag_vld_c3, :din]
  port :rclk => [:ff_inst_l2tag_vld_c3, :clk]
  port [:ff_inst_l2tag_vld_c3, :q] => :inst_l2tag_vld_c3
  port :se => [:ff_inst_l2tag_vld_c3, :se]
  port :ff_inst_l2tag_vld_c3_si => [:ff_inst_l2tag_vld_c3, :si]

  instance :ff_inst_l2tag_vld_c4, DffS0, SIZE: 1
  port :inst_l2tag_vld_c3 => [:ff_inst_l2tag_vld_c4, :din]
  port :rclk => [:ff_inst_l2tag_vld_c4, :clk]
  port [:ff_inst_l2tag_vld_c4, :q] => :inst_l2tag_vld_c4
  port :se => [:ff_inst_l2tag_vld_c4, :se]
  port :ff_inst_l2tag_vld_c4_si => [:ff_inst_l2tag_vld_c4, :si]

  instance :ff_inst_l2tag_vld_c5, DffS0, SIZE: 1
  port :inst_l2tag_vld_c4 => [:ff_inst_l2tag_vld_c5, :din]
  port :rclk => [:ff_inst_l2tag_vld_c5, :clk]
  port [:ff_inst_l2tag_vld_c5, :q] => :inst_l2tag_vld_c5
  port :se => [:ff_inst_l2tag_vld_c5, :se]
  port :ff_inst_l2tag_vld_c5_si => [:ff_inst_l2tag_vld_c5, :si]

  instance :ff_inst_l2tag_vld_c6, DffS0, SIZE: 1
  port :inst_l2tag_vld_c5 => [:ff_inst_l2tag_vld_c6, :din]
  port :rclk => [:ff_inst_l2tag_vld_c6, :clk]
  port [:ff_inst_l2tag_vld_c6, :q] => :inst_l2tag_vld_c6
  port :se => [:ff_inst_l2tag_vld_c6, :se]
  port :ff_inst_l2tag_vld_c6_si => [:ff_inst_l2tag_vld_c6, :si]

  instance :ff_arbctl_inst_l2vuad_c2, DffS0, SIZE: 1
  port :arbctl_inst_l2vuad_c1 => [:ff_arbctl_inst_l2vuad_c2, :din]
  port :rclk => [:ff_arbctl_inst_l2vuad_c2, :clk]
  port [:ff_arbctl_inst_l2vuad_c2, :q] => :arbctl_inst_l2vuad_c2
  port :se => [:ff_arbctl_inst_l2vuad_c2, :se]
  port :ff_arbctl_inst_l2vuad_c2_si => [:ff_arbctl_inst_l2vuad_c2, :si]

  instance :ff_inst_l2vuad_vld_c3, DffS0, SIZE: 1
  port :inst_l2vuad_vld_c2 => [:ff_inst_l2vuad_vld_c3, :din]
  port :rclk => [:ff_inst_l2vuad_vld_c3, :clk]
  port [:ff_inst_l2vuad_vld_c3, :q] => :inst_l2vuad_vld_c3
  port :se => [:ff_inst_l2vuad_vld_c3, :se]
  port :ff_inst_l2vuad_vld_c3_si => [:ff_inst_l2vuad_vld_c3, :si]

  instance :ff_inst_l2vuad_vld_c4, DffS0, SIZE: 1
  port :inst_l2vuad_vld_c3 => [:ff_inst_l2vuad_vld_c4, :din]
  port :rclk => [:ff_inst_l2vuad_vld_c4, :clk]
  port [:ff_inst_l2vuad_vld_c4, :q] => :inst_l2vuad_vld_c4
  port :se => [:ff_inst_l2vuad_vld_c4, :se]
  port :ff_inst_l2vuad_vld_c4_si => [:ff_inst_l2vuad_vld_c4, :si]

  instance :ff_inst_l2vuad_vld_c5, DffS0, SIZE: 1
  port :inst_l2vuad_vld_c4 => [:ff_inst_l2vuad_vld_c5, :din]
  port :rclk => [:ff_inst_l2vuad_vld_c5, :clk]
  port [:ff_inst_l2vuad_vld_c5, :q] => :inst_l2vuad_vld_c5
  port :se => [:ff_inst_l2vuad_vld_c5, :se]
  port :ff_inst_l2vuad_vld_c5_si => [:ff_inst_l2vuad_vld_c5, :si]

  instance :ff_inst_l2vuad_vld_c6, DffS0, SIZE: 1
  port :inst_l2vuad_vld_c5 => [:ff_inst_l2vuad_vld_c6, :din]
  port :rclk => [:ff_inst_l2vuad_vld_c6, :clk]
  port [:ff_inst_l2vuad_vld_c6, :q] => :inst_l2vuad_vld_c6
  port :se => [:ff_inst_l2vuad_vld_c6, :se]
  port :ff_inst_l2vuad_vld_c6_si => [:ff_inst_l2vuad_vld_c6, :si]

  instance :ff_decc_data_sel_c9, DffS0, SIZE: 1
  port :tagctl_decc_data_sel_c8 => [:ff_decc_data_sel_c9, :din]
  port :rclk => [:ff_decc_data_sel_c9, :clk]
  port [:ff_decc_data_sel_c9, :q] => :arbctl_decc_data_sel_c9
  port :se => [:ff_decc_data_sel_c9, :se]
  port :ff_decc_data_sel_c9_si => [:ff_decc_data_sel_c9, :si]

  instance :ff_lower_cas_c9, DffS0, SIZE: 1
  port :lower_cas_c8 => [:ff_lower_cas_c9, :din]
  port :rclk => [:ff_lower_cas_c9, :clk]
  port [:ff_lower_cas_c9, :q] => :lower_cas_c9
  port :se => [:ff_lower_cas_c9, :se]
  port :ff_lower_cas_c9_si => [:ff_lower_cas_c9, :si]

  instance :ff_upper_cas_c9, DffS0, SIZE: 1
  port :upper_cas_c8 => [:ff_upper_cas_c9, :din]
  port :rclk => [:ff_upper_cas_c9, :clk]
  port [:ff_upper_cas_c9, :q] => :upper_cas_c9
  port :se => [:ff_upper_cas_c9, :se]
  port :ff_upper_cas_c9_si => [:ff_upper_cas_c9, :si]

  instance :ff_word_lower_cmp_c9, DffS0, SIZE: 1
  port :word_lower_cmp_c8 => [:ff_word_lower_cmp_c9, :din]
  port :rclk => [:ff_word_lower_cmp_c9, :clk]
  port [:ff_word_lower_cmp_c9, :q] => :word_lower_cmp_c9
  port :se => [:ff_word_lower_cmp_c9, :se]
  port :ff_word_lower_cmp_c9_si => [:ff_word_lower_cmp_c9, :si]

  instance :ff_word_upper_cmp_c9, DffS0, SIZE: 1
  port :word_upper_cmp_c8 => [:ff_word_upper_cmp_c9, :din]
  port :rclk => [:ff_word_upper_cmp_c9, :clk]
  port [:ff_word_upper_cmp_c9, :q] => :word_upper_cmp_c9
  port :se => [:ff_word_upper_cmp_c9, :se]
  port :ff_word_upper_cmp_c9_si => [:ff_word_upper_cmp_c9, :si]

  instance :ff_tecc_inst_c2, DffS0, SIZE: 1
  port :arbdp_tecc_inst_c1 => [:ff_tecc_inst_c2, :din]
  port :rclk => [:ff_tecc_inst_c2, :clk]
  port [:ff_tecc_inst_c2, :q] => :tecc_inst_c2
  port :se => [:ff_tecc_inst_c2, :se]
  port :ff_tecc_inst_c2_si => [:ff_tecc_inst_c2, :si]

  instance :ff_inc_tag_ecc_cnt_c3, DffS0, SIZE: 1
  port :inc_tag_ecc_cnt_c2 => [:ff_inc_tag_ecc_cnt_c3, :din]
  port :rclk => [:ff_inc_tag_ecc_cnt_c3, :clk]
  port [:ff_inc_tag_ecc_cnt_c3, :q] => :inc_tag_ecc_cnt_c3
  port :se => [:ff_inc_tag_ecc_cnt_c3, :se]
  port :ff_inc_tag_ecc_cnt_c3_si => [:ff_inc_tag_ecc_cnt_c3, :si]

  instance :ff_tag_ecc_fsm_count, DffreS106, SIZE: 7
  port :tecc_st_cnt_plus1 => [:ff_tag_ecc_fsm_count, :din]
  port :tecc_st_cnt_reset => [:ff_tag_ecc_fsm_count, :rst]
  port :inc_tag_ecc_cnt_c2 => [:ff_tag_ecc_fsm_count, :en]
  port :rclk => [:ff_tag_ecc_fsm_count, :clk]
  port [:ff_tag_ecc_fsm_count, :q] => :ff_tag_ecc_fsm_count_q
  port :se => [:ff_tag_ecc_fsm_count, :se]
  port :ff_tag_ecc_fsm_count_si => [:ff_tag_ecc_fsm_count, :si]

  instance :ff_scrub_fsm_count_eq_6_px2, DffS0, SIZE: 1
  port :scrub_fsm_count_eq_5_px1 => [:ff_scrub_fsm_count_eq_6_px2, :din]
  port :rclk => [:ff_scrub_fsm_count_eq_6_px2, :clk]
  port [:ff_scrub_fsm_count_eq_6_px2, :q] => :scrub_fsm_count_eq_6_px2
  port :se => [:ff_scrub_fsm_count_eq_6_px2, :se]
  port :ff_scrub_fsm_count_eq_6_px2_si => [:ff_scrub_fsm_count_eq_6_px2, :si]

  instance :ff_scrub_fsm_count_eq_1_px2, DffS0, SIZE: 1
  port :scrub_fsm_count_eq_0_px1 => [:ff_scrub_fsm_count_eq_1_px2, :din]
  port :rclk => [:ff_scrub_fsm_count_eq_1_px2, :clk]
  port [:ff_scrub_fsm_count_eq_1_px2, :q] => :scrub_fsm_count_eq_1_px2
  port :se => [:ff_scrub_fsm_count_eq_1_px2, :se]
  port :ff_scrub_fsm_count_eq_1_px2_si => [:ff_scrub_fsm_count_eq_1_px2, :si]

  instance :ff_tecc_tag_acc_en_px2, DffS0, SIZE: 1
  port :tecc_tag_acc_en_px1 => [:ff_tecc_tag_acc_en_px2, :din]
  port :rclk => [:ff_tecc_tag_acc_en_px2, :clk]
  port [:ff_tecc_tag_acc_en_px2, :q] => :tecc_tag_acc_en_px2
  port :se => [:ff_tecc_tag_acc_en_px2, :se]
  port :ff_tecc_tag_acc_en_px2_si => [:ff_tecc_tag_acc_en_px2, :si]

  instance :ff_arbctl_tagdp_tecc_c2, DffS0, SIZE: 1
  port :arbctl_tagdp_tecc_c1 => [:ff_arbctl_tagdp_tecc_c2, :din]
  port :rclk => [:ff_arbctl_tagdp_tecc_c2, :clk]
  port [:ff_arbctl_tagdp_tecc_c2, :q] => :arbctl_tagdp_tecc_c2
  port :se => [:ff_arbctl_tagdp_tecc_c2, :se]
  port :ff_arbctl_tagdp_tecc_c2_si => [:ff_arbctl_tagdp_tecc_c2, :si]

  instance :ff_diag_or_tecc_acc_c1, DffS0, SIZE: 1
  port :diag_or_tecc_acc_px2 => [:ff_diag_or_tecc_acc_c1, :din]
  port :rclk => [:ff_diag_or_tecc_acc_c1, :clk]
  port [:ff_diag_or_tecc_acc_c1, :q] => :diag_or_tecc_acc_c1
  port :se => [:ff_diag_or_tecc_acc_c1, :se]
  port :ff_diag_or_tecc_acc_c1_si => [:ff_diag_or_tecc_acc_c1, :si]

  instance :mux1_tag_way_px, Mux2ds94, SIZE: 4
  port [:mux1_tag_way_px, :dout] => :mux1_tag_way_px_dout
  port :mux1_tag_way_px_in0 => [:mux1_tag_way_px, :in0]
  port :arbdp_diag_wr_way_c2 => [:mux1_tag_way_px, :in1]
  port :inc_tag_ecc_cnt_c3 => [:mux1_tag_way_px, :sel0]
  port :mux1_tag_way_px_sel1 => [:mux1_tag_way_px, :sel1]

  instance :mux2_tag_way_px, Mux2ds94, SIZE: 4
  port [:mux2_tag_way_px, :dout] => :mux2_tag_way_px_dout
  port :tag_diag_or_tecc_way_c2 => [:mux2_tag_way_px, :in0]
  port :arbdp_inst_way_c1 => [:mux2_tag_way_px, :in1]
  port :diag_or_scr_way_sel => [:mux2_tag_way_px, :sel0]
  port :mux2_tag_way_px_sel1 => [:mux2_tag_way_px, :sel1]

  instance :mux3_tag_way_px, Mux2ds94, SIZE: 4
  port [:mux3_tag_way_px, :dout] => :mux3_tag_way_px_dout
  port :stalled_tag => [:mux3_tag_way_px, :in0]
  port :fbctl_arbdp_way_px2 => [:mux3_tag_way_px, :in1]
  port :mux3_tag_way_px_sel0 => [:mux3_tag_way_px, :sel0]
  port :sel_way_px2 => [:mux3_tag_way_px, :sel1]

  instance :ff_hit_l2orfb_c4, DffS0, SIZE: 1
  port :tagctl_hit_l2orfb_c3 => [:ff_hit_l2orfb_c4, :din]
  port :rclk => [:ff_hit_l2orfb_c4, :clk]
  port [:ff_hit_l2orfb_c4, :q] => :hit_l2orfb_c4
  port :se => [:ff_hit_l2orfb_c4, :se]
  port :ff_hit_l2orfb_c4_si => [:ff_hit_l2orfb_c4, :si]

  instance :ff_hit_l2orfb_c5, DffS0, SIZE: 1
  port :hit_l2orfb_c4 => [:ff_hit_l2orfb_c5, :din]
  port :rclk => [:ff_hit_l2orfb_c5, :clk]
  port [:ff_hit_l2orfb_c5, :q] => :hit_l2orfb_c5
  port :se => [:ff_hit_l2orfb_c5, :se]
  port :ff_hit_l2orfb_c5_si => [:ff_hit_l2orfb_c5, :si]

  instance :ff_hit_l2orfb_c6, DffS0, SIZE: 1
  port :hit_l2orfb_c5 => [:ff_hit_l2orfb_c6, :din]
  port :rclk => [:ff_hit_l2orfb_c6, :clk]
  port [:ff_hit_l2orfb_c6, :q] => :hit_l2orfb_c6
  port :se => [:ff_hit_l2orfb_c6, :se]
  port :ff_hit_l2orfb_c6_si => [:ff_hit_l2orfb_c6, :si]

  instance :ff_hit_l2orfb_c7, DffS0, SIZE: 1
  port :hit_l2orfb_c6 => [:ff_hit_l2orfb_c7, :din]
  port :rclk => [:ff_hit_l2orfb_c7, :clk]
  port [:ff_hit_l2orfb_c7, :q] => :hit_l2orfb_c7
  port :se => [:ff_hit_l2orfb_c7, :se]
  port :ff_hit_l2orfb_c7_si => [:ff_hit_l2orfb_c7, :si]

  instance :ff_hit_l2orfb_c8, DffS0, SIZE: 1
  port :hit_l2orfb_c7 => [:ff_hit_l2orfb_c8, :din]
  port :rclk => [:ff_hit_l2orfb_c8, :clk]
  port [:ff_hit_l2orfb_c8, :q] => :hit_l2orfb_c8
  port :se => [:ff_hit_l2orfb_c8, :se]
  port :ff_hit_l2orfb_c8_si => [:ff_hit_l2orfb_c8, :si]

  instance :ff_dword_mask_c8, DffS99, SIZE: 8
  port :dword_mask_c7 => [:ff_dword_mask_c8, :din]
  port :rclk => [:ff_dword_mask_c8, :clk]
  port [:ff_dword_mask_c8, :q] => :ff_dword_mask_c8_q
  port :se => [:ff_dword_mask_c8, :se]
  port :ff_dword_mask_c8_si => [:ff_dword_mask_c8, :si]

  instance :ff_fbrd_c3, DffS0, SIZE: 1
  port :arbctl_fill_vld_c2 => [:ff_fbrd_c3, :din]
  port :rclk => [:ff_fbrd_c3, :clk]
  port [:ff_fbrd_c3, :q] => :arbctl_fill_vld_c3
  port :se => [:ff_fbrd_c3, :se]
  port :ff_fbrd_c3_si => [:ff_fbrd_c3, :si]

  instance :ff_st_cam_en_c3, DffS0, SIZE: 1
  port :st_cam_en_c2 => [:ff_st_cam_en_c3, :din]
  port :rclk => [:ff_st_cam_en_c3, :clk]
  port [:ff_st_cam_en_c3, :q] => :st_cam_en_c3
  port :se => [:ff_st_cam_en_c3, :se]
  port :ff_st_cam_en_c3_si => [:ff_st_cam_en_c3, :si]

  instance :ff_sp_cam_en_c3, DffS0, SIZE: 1
  port :sp_cam_en_c2 => [:ff_sp_cam_en_c3, :din]
  port :rclk => [:ff_sp_cam_en_c3, :clk]
  port [:ff_sp_cam_en_c3, :q] => :sp_cam_en_c3
  port :se => [:ff_sp_cam_en_c3, :se]
  port :ff_sp_cam_en_c3_si => [:ff_sp_cam_en_c3, :si]

  instance :ff_enc_cam_addr_c4, DffS0, SIZE: 1
  port :ff_enc_cam_addr_c4_din => [:ff_enc_cam_addr_c4, :din]
  port :rclk => [:ff_enc_cam_addr_c4, :clk]
  port [:ff_enc_cam_addr_c4, :q] => :enc_cam_addr_c4
  port :se => [:ff_enc_cam_addr_c4, :se]
  port :ff_enc_cam_addr_c4_si => [:ff_enc_cam_addr_c4, :si]

  instance :ff_arbctl_inst_nc_c2, DffS0, SIZE: 1
  port :arbdp_inst_nc_c1 => [:ff_arbctl_inst_nc_c2, :din]
  port :rclk => [:ff_arbctl_inst_nc_c2, :clk]
  port [:ff_arbctl_inst_nc_c2, :q] => :arbctl_inst_nc_c2
  port :se => [:ff_arbctl_inst_nc_c2, :se]
  port :ff_arbctl_inst_nc_c2_si => [:ff_arbctl_inst_nc_c2, :si]

  instance :ff_ic_hitqual_cam_en_c3, DffS0, SIZE: 1
  port :ic_hitqual_cam_en_c2 => [:ff_ic_hitqual_cam_en_c3, :din]
  port :rclk => [:ff_ic_hitqual_cam_en_c3, :clk]
  port [:ff_ic_hitqual_cam_en_c3, :q] => :ic_hitqual_cam_en_c3
  port :se => [:ff_ic_hitqual_cam_en_c3, :se]
  port :ff_ic_hitqual_cam_en_c3_si => [:ff_ic_hitqual_cam_en_c3, :si]

  instance :mux_cpuid_c3, Mux2ds91, SIZE: 3
  port [:mux_cpuid_c3, :dout] => :mux_cpuid_c3_dout
  port :arbdp_cpuid_c4 => [:mux_cpuid_c3, :in0]
  port :arbdp_cpuid_c3 => [:mux_cpuid_c3, :in1]
  port :arbctl_imiss_hit_c4 => [:mux_cpuid_c3, :sel0]
  port :mux_cpuid_c3_sel1 => [:mux_cpuid_c3, :sel1]

  instance :ff_ld_inst_c3, DffS0, SIZE: 1
  port :decdp_camld_inst_c2 => [:ff_ld_inst_c3, :din]
  port :rclk => [:ff_ld_inst_c3, :clk]
  port [:ff_ld_inst_c3, :q] => :ld_inst_c3
  port :se => [:ff_ld_inst_c3, :se]
  port :ff_ld_inst_c3_si => [:ff_ld_inst_c3, :si]

  instance :mux1_inval_mask_c3, Mux2ds121, SIZE: 8
  port [:mux1_inval_mask_c3, :dout] => :mux1_inval_mask_c3_dout
  port :others_inval_mask_c3 => [:mux1_inval_mask_c3, :in0]
  port :self_inval_mask_c3 => [:mux1_inval_mask_c3, :in1]
  port :store_inst_vld_c3_1 => [:mux1_inval_mask_c3, :sel0]
  port :mux1_inval_mask_c3_sel1 => [:mux1_inval_mask_c3, :sel1]

  instance :mux2_inval_mask_c3, Mux2ds121, SIZE: 8
  port [:mux2_inval_mask_c3, :dout] => :mux2_inval_mask_c3_dout
  port :tmp_inval_mask_c3 => [:mux2_inval_mask_c3, :in0]
  port :mux2_inval_mask_c3_in1 => [:mux2_inval_mask_c3, :in1]
  port :sel_stld_mask => [:mux2_inval_mask_c3, :sel0]
  port :mux2_inval_mask_c3_sel1 => [:mux2_inval_mask_c3, :sel1]

  instance :mux1_ic_inval_mask_c3, Mux2ds121, SIZE: 8
  port [:mux1_ic_inval_mask_c3, :dout] => :mux1_ic_inval_mask_c3_dout
  port :self_inval_mask_c3 => [:mux1_ic_inval_mask_c3, :in0]
  port :mux1_ic_inval_mask_c3_in1 => [:mux1_ic_inval_mask_c3, :in1]
  port :ld_hit_c3 => [:mux1_ic_inval_mask_c3, :sel0]
  port :mux1_ic_inval_mask_c3_sel1 => [:mux1_ic_inval_mask_c3, :sel1]

  instance :ff_dc_inval_c3, DffS0, SIZE: 1
  port :decdp_dc_inval_c2 => [:ff_dc_inval_c3, :din]
  port :rclk => [:ff_dc_inval_c3, :clk]
  port [:ff_dc_inval_c3, :q] => :dc_inval_c3
  port :se => [:ff_dc_inval_c3, :se]
  port :ff_dc_inval_c3_si => [:ff_dc_inval_c3, :si]

  instance :ff_ic_inval_c3, DffS0, SIZE: 1
  port :decdp_ic_inval_c2 => [:ff_ic_inval_c3, :din]
  port :rclk => [:ff_ic_inval_c3, :clk]
  port [:ff_ic_inval_c3, :q] => :ic_inval_c3
  port :se => [:ff_ic_inval_c3, :se]
  port :ff_ic_inval_c3_si => [:ff_ic_inval_c3, :si]

  instance :ff_dc_inval_vld_c4, DffS0, SIZE: 1
  port :dc_inval_vld_c3 => [:ff_dc_inval_vld_c4, :din]
  port :rclk => [:ff_dc_inval_vld_c4, :clk]
  port [:ff_dc_inval_vld_c4, :q] => :dc_inval_vld_c4
  port :se => [:ff_dc_inval_vld_c4, :se]
  port :ff_dc_inval_vld_c4_si => [:ff_dc_inval_vld_c4, :si]

  instance :ff_dc_inval_vld_c5, DffS0, SIZE: 1
  port :dc_inval_vld_c4 => [:ff_dc_inval_vld_c5, :din]
  port :rclk => [:ff_dc_inval_vld_c5, :clk]
  port [:ff_dc_inval_vld_c5, :q] => :dc_inval_vld_c5
  port :se => [:ff_dc_inval_vld_c5, :se]
  port :ff_dc_inval_vld_c5_si => [:ff_dc_inval_vld_c5, :si]

  instance :ff_dc_inval_vld_c6, DffS0, SIZE: 1
  port :dc_inval_vld_c5 => [:ff_dc_inval_vld_c6, :din]
  port :rclk => [:ff_dc_inval_vld_c6, :clk]
  port [:ff_dc_inval_vld_c6, :q] => :dc_inval_vld_c6
  port :se => [:ff_dc_inval_vld_c6, :se]
  port :ff_dc_inval_vld_c6_si => [:ff_dc_inval_vld_c6, :si]

  instance :ff_dc_inval_vld_c7, DffS0, SIZE: 1
  port :dc_inval_vld_c6 => [:ff_dc_inval_vld_c7, :din]
  port :rclk => [:ff_dc_inval_vld_c7, :clk]
  port [:ff_dc_inval_vld_c7, :q] => :dc_inval_vld_c7
  port :se => [:ff_dc_inval_vld_c7, :se]
  port :ff_dc_inval_vld_c7_si => [:ff_dc_inval_vld_c7, :si]

  instance :ff_ic_inval_vld_c4, DffS0, SIZE: 1
  port :ic_inval_vld_c3 => [:ff_ic_inval_vld_c4, :din]
  port :rclk => [:ff_ic_inval_vld_c4, :clk]
  port [:ff_ic_inval_vld_c4, :q] => :ic_inval_vld_c4
  port :se => [:ff_ic_inval_vld_c4, :se]
  port :ff_ic_inval_vld_c4_si => [:ff_ic_inval_vld_c4, :si]

  instance :ff_ic_inval_vld_c5, DffS0, SIZE: 1
  port :ic_inval_vld_c4 => [:ff_ic_inval_vld_c5, :din]
  port :rclk => [:ff_ic_inval_vld_c5, :clk]
  port [:ff_ic_inval_vld_c5, :q] => :ic_inval_vld_c5
  port :se => [:ff_ic_inval_vld_c5, :se]
  port :ff_ic_inval_vld_c5_si => [:ff_ic_inval_vld_c5, :si]

  instance :ff_ic_inval_vld_c6, DffS0, SIZE: 1
  port :ic_inval_vld_c5 => [:ff_ic_inval_vld_c6, :din]
  port :rclk => [:ff_ic_inval_vld_c6, :clk]
  port [:ff_ic_inval_vld_c6, :q] => :ic_inval_vld_c6
  port :se => [:ff_ic_inval_vld_c6, :se]
  port :ff_ic_inval_vld_c6_si => [:ff_ic_inval_vld_c6, :si]

  instance :ff_ic_inval_vld_c7, DffS0, SIZE: 1
  port :ic_inval_vld_c6 => [:ff_ic_inval_vld_c7, :din]
  port :rclk => [:ff_ic_inval_vld_c7, :clk]
  port [:ff_ic_inval_vld_c7, :q] => :ic_inval_vld_c7
  port :se => [:ff_ic_inval_vld_c7, :se]
  port :ff_ic_inval_vld_c7_si => [:ff_ic_inval_vld_c7, :si]

  instance :ff_arbctl_dir_wr_en_c4, DffS0, SIZE: 1
  port :arbctl_dir_wr_en_c3 => [:ff_arbctl_dir_wr_en_c4, :din]
  port :rclk => [:ff_arbctl_dir_wr_en_c4, :clk]
  port [:ff_arbctl_dir_wr_en_c4, :q] => :arbctl_dir_wr_en_c4
  port :se => [:ff_arbctl_dir_wr_en_c4, :se]
  port :ff_arbctl_dir_wr_en_c4_si => [:ff_arbctl_dir_wr_en_c4, :si]

  instance :ff_dir_addr_cnt, DffreS128, SIZE: 11
  port :dir_addr_cnt_plus1 => [:ff_dir_addr_cnt, :din]
  port :data_ecc_idx_reset => [:ff_dir_addr_cnt, :rst]
  port :store_inst_vld_c3 => [:ff_dir_addr_cnt, :en]
  port :rclk => [:ff_dir_addr_cnt, :clk]
  port [:ff_dir_addr_cnt, :q] => :ff_dir_addr_cnt_q
  port :se => [:ff_dir_addr_cnt, :se]
  port :ff_dir_addr_cnt_si => [:ff_dir_addr_cnt, :si]

  instance :ff_dir_addr_cnt_c4, DffS103, SIZE: 11
  port :dir_addr_cnt_c3 => [:ff_dir_addr_cnt_c4, :din]
  port :rclk => [:ff_dir_addr_cnt_c4, :clk]
  port [:ff_dir_addr_cnt_c4, :q] => :ff_dir_addr_cnt_c4_q
  port :se => [:ff_dir_addr_cnt_c4, :se]
  port :ff_dir_addr_cnt_c4_si => [:ff_dir_addr_cnt_c4, :si]

  instance :ff_dir_addr_cnt_c5, DffS103, SIZE: 11
  port :dir_addr_cnt_c4 => [:ff_dir_addr_cnt_c5, :din]
  port :rclk => [:ff_dir_addr_cnt_c5, :clk]
  port [:ff_dir_addr_cnt_c5, :q] => :ff_dir_addr_cnt_c5_q
  port :se => [:ff_dir_addr_cnt_c5, :se]
  port :ff_dir_addr_cnt_c5_si => [:ff_dir_addr_cnt_c5, :si]

  instance :ff_dir_addr_cnt_c6, DffS103, SIZE: 11
  port :dir_addr_cnt_c5 => [:ff_dir_addr_cnt_c6, :din]
  port :rclk => [:ff_dir_addr_cnt_c6, :clk]
  port [:ff_dir_addr_cnt_c6, :q] => :ff_dir_addr_cnt_c6_q
  port :se => [:ff_dir_addr_cnt_c6, :se]
  port :ff_dir_addr_cnt_c6_si => [:ff_dir_addr_cnt_c6, :si]

  instance :ff_dir_addr_cnt_c7, DffS103, SIZE: 11
  port :dir_addr_cnt_c6 => [:ff_dir_addr_cnt_c7, :din]
  port :rclk => [:ff_dir_addr_cnt_c7, :clk]
  port [:ff_dir_addr_cnt_c7, :q] => :ff_dir_addr_cnt_c7_q
  port :se => [:ff_dir_addr_cnt_c7, :se]
  port :ff_dir_addr_cnt_c7_si => [:ff_dir_addr_cnt_c7, :si]

  instance :ff_dir_addr_c8, DffS103, SIZE: 11
  port :dir_addr_cnt_c7 => [:ff_dir_addr_c8, :din]
  port :rclk => [:ff_dir_addr_c8, :clk]
  port [:ff_dir_addr_c8, :q] => :ff_dir_addr_c8_q
  port :se => [:ff_dir_addr_c8, :se]
  port :ff_dir_addr_c8_si => [:ff_dir_addr_c8, :si]

  instance :ff_dir_addr_c9, DffS103, SIZE: 11
  port :dir_addr_cnt_c8 => [:ff_dir_addr_c9, :din]
  port :rclk => [:ff_dir_addr_c9, :clk]
  port [:ff_dir_addr_c9, :q] => :ff_dir_addr_c9_q
  port :se => [:ff_dir_addr_c9, :se]
  port :ff_dir_addr_c9_si => [:ff_dir_addr_c9, :si]

  instance :mux_inval_dir_entry_c3, Mux4ds129, SIZE: 5
  port [:mux_inval_dir_entry_c3, :dout] => :mux_inval_dir_entry_c3_dout
  port :dir_entry_c3 => [:mux_inval_dir_entry_c3, :in0]
  port :dir_entry_c4 => [:mux_inval_dir_entry_c3, :in1]
  port :dir_entry_c5 => [:mux_inval_dir_entry_c3, :in2]
  port :dir_entry_c6 => [:mux_inval_dir_entry_c3, :in3]
  port :def_inval_entry => [:mux_inval_dir_entry_c3, :sel0]
  port :inval_inst_vld_c4 => [:mux_inval_dir_entry_c3, :sel1]
  port :inval_inst_vld_c5 => [:mux_inval_dir_entry_c3, :sel2]
  port :inval_inst_vld_c6 => [:mux_inval_dir_entry_c3, :sel3]

  instance :mux_dir_entry_c3, Mux2ds109, SIZE: 5
  port [:mux_dir_entry_c3, :dout] => :mux_dir_entry_c3_dout
  port :mux_dir_entry_c3_in0 => [:mux_dir_entry_c3, :in0]
  port :wr_dir_entry_c3 => [:mux_dir_entry_c3, :in1]
  port :store_inst_vld_c3_1 => [:mux_dir_entry_c3, :sel0]
  port :mux_dir_entry_c3_sel1 => [:mux_dir_entry_c3, :sel1]

  instance :ff_dc_wr_panel_c4, DffS101, SIZE: 5
  port :dc_wr_panel_c3 => [:ff_dc_wr_panel_c4, :din]
  port :rclk => [:ff_dc_wr_panel_c4, :clk]
  port [:ff_dc_wr_panel_c4, :q] => :ff_dc_wr_panel_c4_q
  port :se => [:ff_dc_wr_panel_c4, :se]
  port :ff_dc_wr_panel_c4_si => [:ff_dc_wr_panel_c4, :si]

  instance :ff_dc_wr_panel_c5, DffS101, SIZE: 5
  port :dc_wr_panel_c4 => [:ff_dc_wr_panel_c5, :din]
  port :rclk => [:ff_dc_wr_panel_c5, :clk]
  port [:ff_dc_wr_panel_c5, :q] => :ff_dc_wr_panel_c5_q
  port :se => [:ff_dc_wr_panel_c5, :se]
  port :ff_dc_wr_panel_c5_si => [:ff_dc_wr_panel_c5, :si]

  instance :ff_dc_wr_panel_c6, DffS101, SIZE: 5
  port :dc_wr_panel_c5 => [:ff_dc_wr_panel_c6, :din]
  port :rclk => [:ff_dc_wr_panel_c6, :clk]
  port [:ff_dc_wr_panel_c6, :q] => :ff_dc_wr_panel_c6_q
  port :se => [:ff_dc_wr_panel_c6, :se]
  port :ff_dc_wr_panel_c6_si => [:ff_dc_wr_panel_c6, :si]

  instance :mux_inval_dc_panel_c3, Mux4ds129, SIZE: 5
  port [:mux_inval_dc_panel_c3, :dout] => :mux_inval_dc_panel_c3_dout
  port :dc_wr_panel_c3 => [:mux_inval_dc_panel_c3, :in0]
  port :dc_wr_panel_c4 => [:mux_inval_dc_panel_c3, :in1]
  port :dc_wr_panel_c5 => [:mux_inval_dc_panel_c3, :in2]
  port :dc_wr_panel_c6 => [:mux_inval_dc_panel_c3, :in3]
  port :def_inval_entry => [:mux_inval_dc_panel_c3, :sel0]
  port :inval_inst_vld_c4 => [:mux_inval_dc_panel_c3, :sel1]
  port :inval_inst_vld_c5 => [:mux_inval_dc_panel_c3, :sel2]
  port :inval_inst_vld_c6 => [:mux_inval_dc_panel_c3, :sel3]

  instance :mux_dc_dir_panel_c3, Mux2ds109, SIZE: 5
  port [:mux_dc_dir_panel_c3, :dout] => :mux_dc_dir_panel_c3_dout
  port :mux_dc_dir_panel_c3_in0 => [:mux_dc_dir_panel_c3, :in0]
  port :tmp_dc_wr_panel_c3 => [:mux_dc_dir_panel_c3, :in1]
  port :store_inst_vld_c3_2 => [:mux_dc_dir_panel_c3, :sel0]
  port :mux_dc_dir_panel_c3_sel1 => [:mux_dc_dir_panel_c3, :sel1]

  instance :ff_ic_wr_panel_c4, DffS101, SIZE: 5
  port :ic_wr_panel_c3 => [:ff_ic_wr_panel_c4, :din]
  port :rclk => [:ff_ic_wr_panel_c4, :clk]
  port [:ff_ic_wr_panel_c4, :q] => :ff_ic_wr_panel_c4_q
  port :se => [:ff_ic_wr_panel_c4, :se]
  port :ff_ic_wr_panel_c4_si => [:ff_ic_wr_panel_c4, :si]

  instance :ff_ic_wr_panel_c5, DffS101, SIZE: 5
  port :ic_wr_panel_c4 => [:ff_ic_wr_panel_c5, :din]
  port :rclk => [:ff_ic_wr_panel_c5, :clk]
  port [:ff_ic_wr_panel_c5, :q] => :ff_ic_wr_panel_c5_q
  port :se => [:ff_ic_wr_panel_c5, :se]
  port :ff_ic_wr_panel_c5_si => [:ff_ic_wr_panel_c5, :si]

  instance :ff_ic_wr_panel_c6, DffS101, SIZE: 5
  port :ic_wr_panel_c5 => [:ff_ic_wr_panel_c6, :din]
  port :rclk => [:ff_ic_wr_panel_c6, :clk]
  port [:ff_ic_wr_panel_c6, :q] => :ff_ic_wr_panel_c6_q
  port :se => [:ff_ic_wr_panel_c6, :se]
  port :ff_ic_wr_panel_c6_si => [:ff_ic_wr_panel_c6, :si]

  instance :mux_inval_ic_panel_c3, Mux4ds129, SIZE: 5
  port [:mux_inval_ic_panel_c3, :dout] => :mux_inval_ic_panel_c3_dout
  port :ic_wr_panel_c3 => [:mux_inval_ic_panel_c3, :in0]
  port :ic_wr_panel_c4 => [:mux_inval_ic_panel_c3, :in1]
  port :ic_wr_panel_c5 => [:mux_inval_ic_panel_c3, :in2]
  port :ic_wr_panel_c6 => [:mux_inval_ic_panel_c3, :in3]
  port :def_inval_entry => [:mux_inval_ic_panel_c3, :sel0]
  port :inval_inst_vld_c4 => [:mux_inval_ic_panel_c3, :sel1]
  port :inval_inst_vld_c5 => [:mux_inval_ic_panel_c3, :sel2]
  port :inval_inst_vld_c6 => [:mux_inval_ic_panel_c3, :sel3]

  instance :mux_ic_dir_panel_c3, Mux2ds109, SIZE: 5
  port [:mux_ic_dir_panel_c3, :dout] => :mux_ic_dir_panel_c3_dout
  port :mux_ic_dir_panel_c3_in0 => [:mux_ic_dir_panel_c3, :in0]
  port :tmp_ic_wr_panel_c3 => [:mux_ic_dir_panel_c3, :in1]
  port :store_inst_vld_c3_2 => [:mux_ic_dir_panel_c3, :sel0]
  port :mux_ic_dir_panel_c3_sel1 => [:mux_ic_dir_panel_c3, :sel1]

  instance :ff_wr64_inst_c3, DffS0, SIZE: 1
  port :decdp_wr64_inst_c2_1 => [:ff_wr64_inst_c3, :din]
  port :rclk => [:ff_wr64_inst_c3, :clk]
  port [:ff_wr64_inst_c3, :q] => :wr64_inst_c3
  port :se => [:ff_wr64_inst_c3, :se]
  port :ff_wr64_inst_c3_si => [:ff_wr64_inst_c3, :si]

  instance :ff_waysel_gate_c2, DffS0, SIZE: 1
  port :waysel_gate_c1 => [:ff_waysel_gate_c2, :din]
  port :rclk => [:ff_waysel_gate_c2, :clk]
  port [:ff_waysel_gate_c2, :q] => :arbctl_waysel_gate_c2
  port :se => [:ff_waysel_gate_c2, :se]
  port :ff_waysel_gate_c2_si => [:ff_waysel_gate_c2, :si]

  instance :ff_parerr_gate_c1, DffS0, SIZE: 1
  port :parerr_gate_c1 => [:ff_parerr_gate_c1, :din]
  port :rclk => [:ff_parerr_gate_c1, :clk]
  port [:ff_parerr_gate_c1, :q] => :parerr_gate_c2
  port :se => [:ff_parerr_gate_c1, :se]
  port :ff_parerr_gate_c1_si => [:ff_parerr_gate_c1, :si]

  instance :ff_arbctl_stall_c1, DffS0, SIZE: 1
  port :arbctl_stall_c1 => [:ff_arbctl_stall_c1, :din]
  port :rclk => [:ff_arbctl_stall_c1, :clk]
  port [:ff_arbctl_stall_c1, :q] => :arbctl_stall_unqual_c2
  port :se => [:ff_arbctl_stall_c1, :se]
  port :ff_arbctl_stall_c1_si => [:ff_arbctl_stall_c1, :si]

  instance :ff_arbctl_inst_vld_c1, DffreS107, SIZE: 1
  port :arbctl_inst_vld_px2 => [:ff_arbctl_inst_vld_c1, :din]
  port :ff_arbctl_inst_vld_c1_rst => [:ff_arbctl_inst_vld_c1, :rst]
  port :ff_arbctl_inst_vld_c1_en => [:ff_arbctl_inst_vld_c1, :en]
  port :rclk => [:ff_arbctl_inst_vld_c1, :clk]
  port [:ff_arbctl_inst_vld_c1, :q] => :arbctl_inst_vld_c1
  port :se => [:ff_arbctl_inst_vld_c1, :se]
  port :ff_arbctl_inst_vld_c1_si => [:ff_arbctl_inst_vld_c1, :si]

  instance :ff_arbctl_inst_vld_c1_1, DffrlS, SIZE: 1
  port :arbctl_inst_vld_px2 => [:ff_arbctl_inst_vld_c1_1, :din]
  port :rclk => [:ff_arbctl_inst_vld_c1_1, :clk]
  port :dbb_rst_l => [:ff_arbctl_inst_vld_c1_1, :rst_l]
  port [:ff_arbctl_inst_vld_c1_1, :q] => :arbctl_inst_vld_c1_1
  port :se => [:ff_arbctl_inst_vld_c1_1, :se]
  port :ff_arbctl_inst_vld_c1_1_si => [:ff_arbctl_inst_vld_c1_1, :si]

  instance :ff_arbctl_inst_vld_c2, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2, :clk]
  port [:ff_arbctl_inst_vld_c2, :q] => :arbctl_inst_vld_c2
  port :se => [:ff_arbctl_inst_vld_c2, :se]
  port :ff_arbctl_inst_vld_c2_si => [:ff_arbctl_inst_vld_c2, :si]

  instance :ff_arbctl_inst_vld_c2_1, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_1, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_1, :clk]
  port [:ff_arbctl_inst_vld_c2_1, :q] => :arbctl_inst_vld_c2_1
  port :se => [:ff_arbctl_inst_vld_c2_1, :se]
  port :ff_arbctl_inst_vld_c2_1_si => [:ff_arbctl_inst_vld_c2_1, :si]

  instance :ff_arbctl_inst_vld_c2_2, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_2, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_2, :clk]
  port [:ff_arbctl_inst_vld_c2_2, :q] => :arbctl_inst_vld_c2_2
  port :se => [:ff_arbctl_inst_vld_c2_2, :se]
  port :ff_arbctl_inst_vld_c2_2_si => [:ff_arbctl_inst_vld_c2_2, :si]

  instance :ff_arbctl_inst_vld_c2_3, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_3, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_3, :clk]
  port [:ff_arbctl_inst_vld_c2_3, :q] => :arbctl_inst_vld_c2_3
  port :se => [:ff_arbctl_inst_vld_c2_3, :se]
  port :ff_arbctl_inst_vld_c2_3_si => [:ff_arbctl_inst_vld_c2_3, :si]

  instance :ff_arbctl_inst_vld_c2_4, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_4, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_4, :clk]
  port [:ff_arbctl_inst_vld_c2_4, :q] => :arbctl_inst_vld_c2_4
  port :se => [:ff_arbctl_inst_vld_c2_4, :se]
  port :ff_arbctl_inst_vld_c2_4_si => [:ff_arbctl_inst_vld_c2_4, :si]

  instance :ff_arbctl_inst_vld_c2_5, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_5, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_5, :clk]
  port [:ff_arbctl_inst_vld_c2_5, :q] => :arbctl_inst_vld_c2_5
  port :se => [:ff_arbctl_inst_vld_c2_5, :se]
  port :ff_arbctl_inst_vld_c2_5_si => [:ff_arbctl_inst_vld_c2_5, :si]

  instance :ff_arbctl_inst_vld_c2_6, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_6, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_6, :clk]
  port [:ff_arbctl_inst_vld_c2_6, :q] => :arbctl_inst_vld_c2_6
  port :se => [:ff_arbctl_inst_vld_c2_6, :se]
  port :ff_arbctl_inst_vld_c2_6_si => [:ff_arbctl_inst_vld_c2_6, :si]

  instance :ff_arbctl_inst_vld_c2_7, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_7, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_7, :clk]
  port [:ff_arbctl_inst_vld_c2_7, :q] => :arbctl_inst_vld_c2_7
  port :se => [:ff_arbctl_inst_vld_c2_7, :se]
  port :ff_arbctl_inst_vld_c2_7_si => [:ff_arbctl_inst_vld_c2_7, :si]

  instance :ff_arbctl_inst_vld_c2_8, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_8, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_8, :clk]
  port [:ff_arbctl_inst_vld_c2_8, :q] => :arbctl_inst_vld_c2_8
  port :se => [:ff_arbctl_inst_vld_c2_8, :se]
  port :ff_arbctl_inst_vld_c2_8_si => [:ff_arbctl_inst_vld_c2_8, :si]

  instance :ff_arbctl_inst_vld_c2_9, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_9, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_9, :clk]
  port [:ff_arbctl_inst_vld_c2_9, :q] => :arbctl_inst_vld_c2_9
  port :se => [:ff_arbctl_inst_vld_c2_9, :se]
  port :ff_arbctl_inst_vld_c2_9_si => [:ff_arbctl_inst_vld_c2_9, :si]

  instance :ff_arbctl_inst_vld_c2_10, DffS0, SIZE: 1
  port :inst_vld_c2_prev => [:ff_arbctl_inst_vld_c2_10, :din]
  port :rclk => [:ff_arbctl_inst_vld_c2_10, :clk]
  port [:ff_arbctl_inst_vld_c2_10, :q] => :arbctl_inst_vld_c2_10
  port :se => [:ff_arbctl_inst_vld_c2_10, :se]
  port :ff_arbctl_inst_vld_c2_10_si => [:ff_arbctl_inst_vld_c2_10, :si]

  instance :ff_arbctl_inst_vld_c3, DffS0, SIZE: 1
  port :arbctl_inst_vld_c2 => [:ff_arbctl_inst_vld_c3, :din]
  port :rclk => [:ff_arbctl_inst_vld_c3, :clk]
  port [:ff_arbctl_inst_vld_c3, :q] => :arbctl_inst_vld_c3
  port :se => [:ff_arbctl_inst_vld_c3, :se]
  port :ff_arbctl_inst_vld_c3_si => [:ff_arbctl_inst_vld_c3, :si]

  instance :ff_arbctl_inst_vld_c3_1, DffS0, SIZE: 1
  port :arbctl_inst_vld_c2_1 => [:ff_arbctl_inst_vld_c3_1, :din]
  port :rclk => [:ff_arbctl_inst_vld_c3_1, :clk]
  port [:ff_arbctl_inst_vld_c3_1, :q] => :arbctl_inst_vld_c3_1
  port :se => [:ff_arbctl_inst_vld_c3_1, :se]
  port :ff_arbctl_inst_vld_c3_1_si => [:ff_arbctl_inst_vld_c3_1, :si]

  instance :ff_arbctl_inst_vld_c3_2, DffS0, SIZE: 1
  port :arbctl_inst_vld_c2_1 => [:ff_arbctl_inst_vld_c3_2, :din]
  port :rclk => [:ff_arbctl_inst_vld_c3_2, :clk]
  port [:ff_arbctl_inst_vld_c3_2, :q] => :arbctl_inst_vld_c3_2
  port :se => [:ff_arbctl_inst_vld_c3_2, :se]
  port :ff_arbctl_inst_vld_c3_2_si => [:ff_arbctl_inst_vld_c3_2, :si]

  instance :ff_dec_evict_c2, DffS0, SIZE: 1
  port :dec_evict_c1 => [:ff_dec_evict_c2, :din]
  port :rclk => [:ff_dec_evict_c2, :clk]
  port [:ff_dec_evict_c2, :q] => :dec_evict_c2
  port :se => [:ff_dec_evict_c2, :se]
  port :ff_dec_evict_c2_si => [:ff_dec_evict_c2, :si]

  instance :ff_dec_evict_tecc_c2, DffS0, SIZE: 1
  port :dec_evict_tecc_c1 => [:ff_dec_evict_tecc_c2, :din]
  port :rclk => [:ff_dec_evict_tecc_c2, :clk]
  port [:ff_dec_evict_tecc_c2, :q] => :dec_evict_tecc_c2
  port :se => [:ff_dec_evict_tecc_c2, :se]
  port :ff_dec_evict_tecc_c2_si => [:ff_dec_evict_tecc_c2, :si]

  instance :ff_decdp_st_inst_c2, DffS0, SIZE: 1
  port :decdp_st_inst_c1 => [:ff_decdp_st_inst_c2, :din]
  port :rclk => [:ff_decdp_st_inst_c2, :clk]
  port [:ff_decdp_st_inst_c2, :q] => :decdp_st_inst_c2
  port :se => [:ff_decdp_st_inst_c2, :se]
  port :ff_decdp_st_inst_c2_si => [:ff_decdp_st_inst_c2, :si]

  instance :ff_decdp_st_inst_c2_1, DffS0, SIZE: 1
  port :decdp_st_inst_c1 => [:ff_decdp_st_inst_c2_1, :din]
  port :rclk => [:ff_decdp_st_inst_c2_1, :clk]
  port [:ff_decdp_st_inst_c2_1, :q] => :decdp_st_inst_c2_1
  port :se => [:ff_decdp_st_inst_c2_1, :se]
  port :ff_decdp_st_inst_c2_1_si => [:ff_decdp_st_inst_c2_1, :si]

  instance :ff_decdp_st_inst_c3, DffS0, SIZE: 1
  port :decdp_st_inst_c2_1 => [:ff_decdp_st_inst_c3, :din]
  port :rclk => [:ff_decdp_st_inst_c3, :clk]
  port [:ff_decdp_st_inst_c3, :q] => :decdp_st_inst_c3
  port :se => [:ff_decdp_st_inst_c3, :se]
  port :ff_decdp_st_inst_c3_si => [:ff_decdp_st_inst_c3, :si]

  instance :ff_decdp_st_inst_c3_1, DffS0, SIZE: 1
  port :decdp_st_inst_c2_1 => [:ff_decdp_st_inst_c3_1, :din]
  port :rclk => [:ff_decdp_st_inst_c3_1, :clk]
  port [:ff_decdp_st_inst_c3_1, :q] => :decdp_st_inst_c3_1
  port :se => [:ff_decdp_st_inst_c3_1, :se]
  port :ff_decdp_st_inst_c3_1_si => [:ff_decdp_st_inst_c3_1, :si]

  instance :ff_decdp_st_inst_c3_2, DffS0, SIZE: 1
  port :decdp_st_inst_c2_1 => [:ff_decdp_st_inst_c3_2, :din]
  port :rclk => [:ff_decdp_st_inst_c3_2, :clk]
  port [:ff_decdp_st_inst_c3_2, :q] => :decdp_st_inst_c3_2
  port :se => [:ff_decdp_st_inst_c3_2, :se]
  port :ff_decdp_st_inst_c3_2_si => [:ff_decdp_st_inst_c3_2, :si]

  instance :ff_arbdp_inst_bufid1_c2, DffS0, SIZE: 1
  port :arbdp_inst_bufid1_c1 => [:ff_arbdp_inst_bufid1_c2, :din]
  port :rclk => [:ff_arbdp_inst_bufid1_c2, :clk]
  port [:ff_arbdp_inst_bufid1_c2, :q] => :inst_bufid1_c2
  port :se => [:ff_arbdp_inst_bufid1_c2, :se]
  port :ff_arbdp_inst_bufid1_c2_si => [:ff_arbdp_inst_bufid1_c2, :si]

  instance :ff_decdp_bis_inst_c2, DffS0, SIZE: 1
  port :decdp_bis_inst_c2 => [:ff_decdp_bis_inst_c2, :din]
  port :rclk => [:ff_decdp_bis_inst_c2, :clk]
  port [:ff_decdp_bis_inst_c2, :q] => :decdp_bis_inst_c3
  port :se => [:ff_decdp_bis_inst_c2, :se]
  port :ff_decdp_bis_inst_c2_si => [:ff_decdp_bis_inst_c2, :si]

  instance :ff_decdp_rmo_st_c2, DffS0, SIZE: 1
  port :decdp_rmo_st_c2 => [:ff_decdp_rmo_st_c2, :din]
  port :rclk => [:ff_decdp_rmo_st_c2, :clk]
  port [:ff_decdp_rmo_st_c2, :q] => :decdp_rmo_st_c3
  port :se => [:ff_decdp_rmo_st_c2, :se]
  port :ff_decdp_rmo_st_c2_si => [:ff_decdp_rmo_st_c2, :si]

  instance :ff_decdp_strst_inst_c2, DffS0, SIZE: 1
  port :decdp_strst_inst_c1 => [:ff_decdp_strst_inst_c2, :din]
  port :rclk => [:ff_decdp_strst_inst_c2, :clk]
  port [:ff_decdp_strst_inst_c2, :q] => :decdp_strst_inst_c2
  port :se => [:ff_decdp_strst_inst_c2, :se]
  port :ff_decdp_strst_inst_c2_si => [:ff_decdp_strst_inst_c2, :si]

  instance :ff_decdp_strst_inst_c2_1, DffS0, SIZE: 1
  port :decdp_strst_inst_c1 => [:ff_decdp_strst_inst_c2_1, :din]
  port :rclk => [:ff_decdp_strst_inst_c2_1, :clk]
  port [:ff_decdp_strst_inst_c2_1, :q] => :decdp_strst_inst_c2_1
  port :se => [:ff_decdp_strst_inst_c2_1, :se]
  port :ff_decdp_strst_inst_c2_1_si => [:ff_decdp_strst_inst_c2_1, :si]

  instance :ff_decdp_wr8_inst_c2, DffS0, SIZE: 1
  port :decdp_wr8_inst_c1 => [:ff_decdp_wr8_inst_c2, :din]
  port :rclk => [:ff_decdp_wr8_inst_c2, :clk]
  port [:ff_decdp_wr8_inst_c2, :q] => :decdp_wr8_inst_c2
  port :se => [:ff_decdp_wr8_inst_c2, :se]
  port :ff_decdp_wr8_inst_c2_si => [:ff_decdp_wr8_inst_c2, :si]

  instance :ff_decdp_wr64_inst_c2, DffS0, SIZE: 1
  port :decdp_wr64_inst_c1 => [:ff_decdp_wr64_inst_c2, :din]
  port :rclk => [:ff_decdp_wr64_inst_c2, :clk]
  port [:ff_decdp_wr64_inst_c2, :q] => :decdp_wr64_inst_c2
  port :se => [:ff_decdp_wr64_inst_c2, :se]
  port :ff_decdp_wr64_inst_c2_si => [:ff_decdp_wr64_inst_c2, :si]

  instance :ff_decdp_wr64_inst_c2_1, DffS0, SIZE: 1
  port :decdp_wr64_inst_c1 => [:ff_decdp_wr64_inst_c2_1, :din]
  port :rclk => [:ff_decdp_wr64_inst_c2_1, :clk]
  port [:ff_decdp_wr64_inst_c2_1, :q] => :decdp_wr64_inst_c2_1
  port :se => [:ff_decdp_wr64_inst_c2_1, :se]
  port :ff_decdp_wr64_inst_c2_1_si => [:ff_decdp_wr64_inst_c2_1, :si]

  instance :ff_decdp_ld64_inst_c1, DffS0, SIZE: 1
  port :decdp_ld64_inst_c1 => [:ff_decdp_ld64_inst_c1, :din]
  port :rclk => [:ff_decdp_ld64_inst_c1, :clk]
  port [:ff_decdp_ld64_inst_c1, :q] => :decdp_ld64_inst_c2
  port :se => [:ff_decdp_ld64_inst_c1, :se]
  port :ff_decdp_ld64_inst_c1_si => [:ff_decdp_ld64_inst_c1, :si]

  instance :ff_decdp_inst_int_c2, DffS0, SIZE: 1
  port :decdp_inst_int_c1 => [:ff_decdp_inst_int_c2, :din]
  port :rclk => [:ff_decdp_inst_int_c2, :clk]
  port [:ff_decdp_inst_int_c2, :q] => :decdp_inst_int_c2
  port :se => [:ff_decdp_inst_int_c2, :se]
  port :ff_decdp_inst_int_c2_si => [:ff_decdp_inst_int_c2, :si]

  instance :ff_decdp_pst_inst_c2, DffS0, SIZE: 1
  port :decdp_pst_inst_c1 => [:ff_decdp_pst_inst_c2, :din]
  port :rclk => [:ff_decdp_pst_inst_c2, :clk]
  port [:ff_decdp_pst_inst_c2, :q] => :decdp_pst_inst_c2
  port :se => [:ff_decdp_pst_inst_c2, :se]
  port :ff_decdp_pst_inst_c2_si => [:ff_decdp_pst_inst_c2, :si]

  instance :ff_decdp_pst_inst_c3, DffS0, SIZE: 1
  port :decdp_pst_inst_c2 => [:ff_decdp_pst_inst_c3, :din]
  port :rclk => [:ff_decdp_pst_inst_c3, :clk]
  port [:ff_decdp_pst_inst_c3, :q] => :decdp_pst_inst_c3
  port :se => [:ff_decdp_pst_inst_c3, :se]
  port :ff_decdp_pst_inst_c3_si => [:ff_decdp_pst_inst_c3, :si]

  instance :ff_decdp_pst_inst_c4, DffS0, SIZE: 1
  port :decdp_pst_inst_c3 => [:ff_decdp_pst_inst_c4, :din]
  port :rclk => [:ff_decdp_pst_inst_c4, :clk]
  port [:ff_decdp_pst_inst_c4, :q] => :decdp_pst_inst_c4
  port :se => [:ff_decdp_pst_inst_c4, :se]
  port :ff_decdp_pst_inst_c4_si => [:ff_decdp_pst_inst_c4, :si]

  instance :ff_decdp_pst_inst_c5, DffS0, SIZE: 1
  port :decdp_pst_inst_c4 => [:ff_decdp_pst_inst_c5, :din]
  port :rclk => [:ff_decdp_pst_inst_c5, :clk]
  port [:ff_decdp_pst_inst_c5, :q] => :decdp_pst_inst_c5
  port :se => [:ff_decdp_pst_inst_c5, :se]
  port :ff_decdp_pst_inst_c5_si => [:ff_decdp_pst_inst_c5, :si]

  instance :ff_decdp_pst_inst_c6, DffS0, SIZE: 1
  port :decdp_pst_inst_c5 => [:ff_decdp_pst_inst_c6, :din]
  port :rclk => [:ff_decdp_pst_inst_c6, :clk]
  port [:ff_decdp_pst_inst_c6, :q] => :decdp_pst_inst_c6
  port :se => [:ff_decdp_pst_inst_c6, :se]
  port :ff_decdp_pst_inst_c6_si => [:ff_decdp_pst_inst_c6, :si]

  instance :ff_decdp_pst_inst_c7, DffS0, SIZE: 1
  port :decdp_pst_inst_c6 => [:ff_decdp_pst_inst_c7, :din]
  port :rclk => [:ff_decdp_pst_inst_c7, :clk]
  port [:ff_decdp_pst_inst_c7, :q] => :decdp_pst_inst_c7
  port :se => [:ff_decdp_pst_inst_c7, :se]
  port :ff_decdp_pst_inst_c7_si => [:ff_decdp_pst_inst_c7, :si]

  instance :ff_st_no_ctrue_c1, DffS0, SIZE: 1
  port :st_with_ctrue_c1 => [:ff_st_no_ctrue_c1, :din]
  port :rclk => [:ff_st_no_ctrue_c1, :clk]
  port [:ff_st_no_ctrue_c1, :q] => :decdp_st_with_ctrue_c2
  port :se => [:ff_st_no_ctrue_c1, :se]
  port :ff_st_no_ctrue_c1_si => [:ff_st_no_ctrue_c1, :si]

  instance :ff_arbdp_pst_no_ctrue_c2_1, DffS0, SIZE: 1
  port :pst_no_ctrue_c1 => [:ff_arbdp_pst_no_ctrue_c2_1, :din]
  port :rclk => [:ff_arbdp_pst_no_ctrue_c2_1, :clk]
  port [:ff_arbdp_pst_no_ctrue_c2_1, :q] => :arbdp_pst_no_ctrue_c2_1
  port :se => [:ff_arbdp_pst_no_ctrue_c2_1, :se]
  port :ff_arbdp_pst_no_ctrue_c2_1_si => [:ff_arbdp_pst_no_ctrue_c2_1, :si]

  instance :ff_arbdp_pst_with_ctrue_c2, DffS0, SIZE: 1
  port :pst_with_ctrue_c1 => [:ff_arbdp_pst_with_ctrue_c2, :din]
  port :rclk => [:ff_arbdp_pst_with_ctrue_c2, :clk]
  port [:ff_arbdp_pst_with_ctrue_c2, :q] => :arbdp_pst_with_ctrue_c2
  port :se => [:ff_arbdp_pst_with_ctrue_c2, :se]
  port :ff_arbdp_pst_with_ctrue_c2_si => [:ff_arbdp_pst_with_ctrue_c2, :si]

  instance :ff_arbdp_tagctl_pst_no_ctrue_c2, DffS0, SIZE: 1
  port :pst_no_ctrue_c1 => [:ff_arbdp_tagctl_pst_no_ctrue_c2, :din]
  port :rclk => [:ff_arbdp_tagctl_pst_no_ctrue_c2, :clk]
  port [:ff_arbdp_tagctl_pst_no_ctrue_c2, :q] => :arbdp_tagctl_pst_no_ctrue_c2
  port :se => [:ff_arbdp_tagctl_pst_no_ctrue_c2, :se]
  port :ff_arbdp_tagctl_pst_no_ctrue_c2_si => [:ff_arbdp_tagctl_pst_no_ctrue_c2, :si]

  instance :ff_arbdp_mbctl_pst_no_ctrue_c2, DffS0, SIZE: 1
  port :pst_no_ctrue_c1 => [:ff_arbdp_mbctl_pst_no_ctrue_c2, :din]
  port :rclk => [:ff_arbdp_mbctl_pst_no_ctrue_c2, :clk]
  port [:ff_arbdp_mbctl_pst_no_ctrue_c2, :q] => :arbdp_mbctl_pst_no_ctrue_c2
  port :se => [:ff_arbdp_mbctl_pst_no_ctrue_c2, :se]
  port :ff_arbdp_mbctl_pst_no_ctrue_c2_si => [:ff_arbdp_mbctl_pst_no_ctrue_c2, :si]

  instance :ff_arbdp_vuadctl_pst_no_ctrue_c2, DffS0, SIZE: 1
  port :pst_no_ctrue_c1 => [:ff_arbdp_vuadctl_pst_no_ctrue_c2, :din]
  port :rclk => [:ff_arbdp_vuadctl_pst_no_ctrue_c2, :clk]
  port [:ff_arbdp_vuadctl_pst_no_ctrue_c2, :q] => :arbdp_vuadctl_pst_no_ctrue_c2
  port :se => [:ff_arbdp_vuadctl_pst_no_ctrue_c2, :se]
  port :ff_arbdp_vuadctl_pst_no_ctrue_c2_si => [:ff_arbdp_vuadctl_pst_no_ctrue_c2, :si]

  instance :ff_decdp_cas1_inst_c2, DffS0, SIZE: 1
  port :decdp_cas1_inst_c1 => [:ff_decdp_cas1_inst_c2, :din]
  port :rclk => [:ff_decdp_cas1_inst_c2, :clk]
  port [:ff_decdp_cas1_inst_c2, :q] => :decdp_cas1_inst_c2
  port :se => [:ff_decdp_cas1_inst_c2, :se]
  port :ff_decdp_cas1_inst_c2_si => [:ff_decdp_cas1_inst_c2, :si]

  instance :ff_decdp_cas1_inst_c2_1, DffS0, SIZE: 1
  port :decdp_cas1_inst_c1_1 => [:ff_decdp_cas1_inst_c2_1, :din]
  port :rclk => [:ff_decdp_cas1_inst_c2_1, :clk]
  port [:ff_decdp_cas1_inst_c2_1, :q] => :decdp_cas1_inst_c2_1
  port :se => [:ff_decdp_cas1_inst_c2_1, :se]
  port :ff_decdp_cas1_inst_c2_1_si => [:ff_decdp_cas1_inst_c2_1, :si]

  instance :ff_decdp_cas2_inst_c2, DffS0, SIZE: 1
  port :decdp_cas2_inst_c1 => [:ff_decdp_cas2_inst_c2, :din]
  port :rclk => [:ff_decdp_cas2_inst_c2, :clk]
  port [:ff_decdp_cas2_inst_c2, :q] => :decdp_cas2_inst_c2
  port :se => [:ff_decdp_cas2_inst_c2, :se]
  port :ff_decdp_cas2_inst_c2_si => [:ff_decdp_cas2_inst_c2, :si]

  instance :ff_decdp_cas2_from_mb_c2, DffS0, SIZE: 1
  port :decdp_cas2_from_mb_c1 => [:ff_decdp_cas2_from_mb_c2, :din]
  port :rclk => [:ff_decdp_cas2_from_mb_c2, :clk]
  port [:ff_decdp_cas2_from_mb_c2, :q] => :decdp_cas2_from_mb_c2
  port :se => [:ff_decdp_cas2_from_mb_c2, :se]
  port :ff_decdp_cas2_from_mb_c2_si => [:ff_decdp_cas2_from_mb_c2, :si]

  instance :ff_decdp_cas2_from_mb_ctrue_c2, DffS0, SIZE: 1
  port :decdp_cas2_from_mb_ctrue_c1 => [:ff_decdp_cas2_from_mb_ctrue_c2, :din]
  port :rclk => [:ff_decdp_cas2_from_mb_ctrue_c2, :clk]
  port [:ff_decdp_cas2_from_mb_ctrue_c2, :q] => :decdp_cas2_from_mb_ctrue_c2
  port :se => [:ff_decdp_cas2_from_mb_ctrue_c2, :se]
  port :ff_decdp_cas2_from_mb_ctrue_c2_si => [:ff_decdp_cas2_from_mb_ctrue_c2, :si]

  instance :ff_store_err_c3, DffS0, SIZE: 1
  port :store_err_c2 => [:ff_store_err_c3, :din]
  port :rclk => [:ff_store_err_c3, :clk]
  port [:ff_store_err_c3, :q] => :store_err_c3
  port :se => [:ff_store_err_c3, :se]
  port :ff_store_err_c3_si => [:ff_store_err_c3, :si]

  instance :ff_store_err_c4, DffS0, SIZE: 1
  port :store_err_c3 => [:ff_store_err_c4, :din]
  port :rclk => [:ff_store_err_c4, :clk]
  port [:ff_store_err_c4, :q] => :store_err_c4
  port :se => [:ff_store_err_c4, :se]
  port :ff_store_err_c4_si => [:ff_store_err_c4, :si]

  instance :ff_store_err_c5, DffS0, SIZE: 1
  port :store_err_c4 => [:ff_store_err_c5, :din]
  port :rclk => [:ff_store_err_c5, :clk]
  port [:ff_store_err_c5, :q] => :store_err_c5
  port :se => [:ff_store_err_c5, :se]
  port :ff_store_err_c5_si => [:ff_store_err_c5, :si]

  instance :ff_store_err_c6, DffS0, SIZE: 1
  port :store_err_c5 => [:ff_store_err_c6, :din]
  port :rclk => [:ff_store_err_c6, :clk]
  port [:ff_store_err_c6, :q] => :store_err_c6
  port :se => [:ff_store_err_c6, :se]
  port :ff_store_err_c6_si => [:ff_store_err_c6, :si]

  instance :ff_store_err_c7, DffS0, SIZE: 1
  port :store_err_c6 => [:ff_store_err_c7, :din]
  port :rclk => [:ff_store_err_c7, :clk]
  port [:ff_store_err_c7, :q] => :store_err_c7
  port :se => [:ff_store_err_c7, :se]
  port :ff_store_err_c7_si => [:ff_store_err_c7, :si]

  instance :ff_store_err_c8, DffS0, SIZE: 1
  port :store_err_c7 => [:ff_store_err_c8, :din]
  port :rclk => [:ff_store_err_c8, :clk]
  port [:ff_store_err_c8, :q] => :store_err_c8
  port :se => [:ff_store_err_c8, :se]
  port :ff_store_err_c8_si => [:ff_store_err_c8, :si]

  instance :ff_decdp_fwd_req_c2, DffS0, SIZE: 1
  port :decdp_fwd_req_c1 => [:ff_decdp_fwd_req_c2, :din]
  port :rclk => [:ff_decdp_fwd_req_c2, :clk]
  port [:ff_decdp_fwd_req_c2, :q] => :decdp_fwd_req_c2
  port :se => [:ff_decdp_fwd_req_c2, :se]
  port :ff_decdp_fwd_req_c2_si => [:ff_decdp_fwd_req_c2, :si]

  instance :ff_decdp_swap_inst_c2, DffS0, SIZE: 1
  port :decdp_swap_inst_c1 => [:ff_decdp_swap_inst_c2, :din]
  port :rclk => [:ff_decdp_swap_inst_c2, :clk]
  port [:ff_decdp_swap_inst_c2, :q] => :decdp_swap_inst_c2
  port :se => [:ff_decdp_swap_inst_c2, :se]
  port :ff_decdp_swap_inst_c2_si => [:ff_decdp_swap_inst_c2, :si]

  instance :ff_decdp_imiss_inst_c2, DffS0, SIZE: 1
  port :decdp_imiss_inst_c1 => [:ff_decdp_imiss_inst_c2, :din]
  port :rclk => [:ff_decdp_imiss_inst_c2, :clk]
  port [:ff_decdp_imiss_inst_c2, :q] => :decdp_imiss_inst_c2
  port :se => [:ff_decdp_imiss_inst_c2, :se]
  port :ff_decdp_imiss_inst_c2_si => [:ff_decdp_imiss_inst_c2, :si]

  instance :ff_decdp_camld_inst_c2, DffS0, SIZE: 1
  port :decdp_camld_inst_c1 => [:ff_decdp_camld_inst_c2, :din]
  port :rclk => [:ff_decdp_camld_inst_c2, :clk]
  port [:ff_decdp_camld_inst_c2, :q] => :decdp_camld_inst_c2
  port :se => [:ff_decdp_camld_inst_c2, :se]
  port :ff_decdp_camld_inst_c2_si => [:ff_decdp_camld_inst_c2, :si]

  instance :ff_decdp_ld_inst_c2, DffS0, SIZE: 1
  port :decdp_ld_inst_c1 => [:ff_decdp_ld_inst_c2, :din]
  port :rclk => [:ff_decdp_ld_inst_c2, :clk]
  port [:ff_decdp_ld_inst_c2, :q] => :decdp_ld_inst_c2
  port :se => [:ff_decdp_ld_inst_c2, :se]
  port :ff_decdp_ld_inst_c2_si => [:ff_decdp_ld_inst_c2, :si]

  instance :ff_decdp_pf_inst_c2, DffS0, SIZE: 1
  port :decdp_pf_inst_c1 => [:ff_decdp_pf_inst_c2, :din]
  port :rclk => [:ff_decdp_pf_inst_c2, :clk]
  port [:ff_decdp_pf_inst_c2, :q] => :decdp_pf_inst_c2
  port :se => [:ff_decdp_pf_inst_c2, :se]
  port :ff_decdp_pf_inst_c2_si => [:ff_decdp_pf_inst_c2, :si]

  instance :ff_decdp_pf_inst_c3, DffS0, SIZE: 1
  port :decdp_pf_inst_c2 => [:ff_decdp_pf_inst_c3, :din]
  port :rclk => [:ff_decdp_pf_inst_c3, :clk]
  port [:ff_decdp_pf_inst_c3, :q] => :decdp_pf_inst_c3
  port :se => [:ff_decdp_pf_inst_c3, :se]
  port :ff_decdp_pf_inst_c3_si => [:ff_decdp_pf_inst_c3, :si]

  instance :ff_decdp_pf_inst_c4, DffS0, SIZE: 1
  port :decdp_pf_inst_c3 => [:ff_decdp_pf_inst_c4, :din]
  port :rclk => [:ff_decdp_pf_inst_c4, :clk]
  port [:ff_decdp_pf_inst_c4, :q] => :decdp_pf_inst_c4
  port :se => [:ff_decdp_pf_inst_c4, :se]
  port :ff_decdp_pf_inst_c4_si => [:ff_decdp_pf_inst_c4, :si]

  instance :ff_decdp_pf_inst_c5, DffS0, SIZE: 1
  port :decdp_pf_inst_c4 => [:ff_decdp_pf_inst_c5, :din]
  port :rclk => [:ff_decdp_pf_inst_c5, :clk]
  port [:ff_decdp_pf_inst_c5, :q] => :decdp_pf_inst_c5
  port :se => [:ff_decdp_pf_inst_c5, :se]
  port :ff_decdp_pf_inst_c5_si => [:ff_decdp_pf_inst_c5, :si]

  instance :ff_arbdp_dword_st_c2, DffS0, SIZE: 1
  port :dword_st_c1 => [:ff_arbdp_dword_st_c2, :din]
  port :rclk => [:ff_arbdp_dword_st_c2, :clk]
  port [:ff_arbdp_dword_st_c2, :q] => :arbdp_dword_st_c2
  port :se => [:ff_arbdp_dword_st_c2, :se]
  port :ff_arbdp_dword_st_c2_si => [:ff_arbdp_dword_st_c2, :si]

  instance :ff_decdp_dc_inval_c2, DffS0, SIZE: 1
  port :decdp_dc_inval_c1 => [:ff_decdp_dc_inval_c2, :din]
  port :rclk => [:ff_decdp_dc_inval_c2, :clk]
  port [:ff_decdp_dc_inval_c2, :q] => :decdp_dc_inval_c2
  port :se => [:ff_decdp_dc_inval_c2, :se]
  port :ff_decdp_dc_inval_c2_si => [:ff_decdp_dc_inval_c2, :si]

  instance :ff_decdp_ic_inval_c2, DffS0, SIZE: 1
  port :decdp_ic_inval_c1 => [:ff_decdp_ic_inval_c2, :din]
  port :rclk => [:ff_decdp_ic_inval_c2, :clk]
  port [:ff_decdp_ic_inval_c2, :q] => :decdp_ic_inval_c2
  port :se => [:ff_decdp_ic_inval_c2, :se]
  port :ff_decdp_ic_inval_c2_si => [:ff_decdp_ic_inval_c2, :si]

  instance :ff_pst_no_ctrue_c3, DffS0, SIZE: 1
  port :arbdp_pst_no_ctrue_c2_1 => [:ff_pst_no_ctrue_c3, :din]
  port :rclk => [:ff_pst_no_ctrue_c3, :clk]
  port [:ff_pst_no_ctrue_c3, :q] => :pst_no_ctrue_c3
  port :se => [:ff_pst_no_ctrue_c3, :se]
  port :ff_pst_no_ctrue_c3_si => [:ff_pst_no_ctrue_c3, :si]

  instance :ff_pst_no_ctrue_c4, DffS0, SIZE: 1
  port :pst_no_ctrue_c3 => [:ff_pst_no_ctrue_c4, :din]
  port :rclk => [:ff_pst_no_ctrue_c4, :clk]
  port [:ff_pst_no_ctrue_c4, :q] => :pst_no_ctrue_c4
  port :se => [:ff_pst_no_ctrue_c4, :se]
  port :ff_pst_no_ctrue_c4_si => [:ff_pst_no_ctrue_c4, :si]

  instance :ff_pst_no_ctrue_c5, DffS0, SIZE: 1
  port :pst_no_ctrue_c4 => [:ff_pst_no_ctrue_c5, :din]
  port :rclk => [:ff_pst_no_ctrue_c5, :clk]
  port [:ff_pst_no_ctrue_c5, :q] => :pst_no_ctrue_c5
  port :se => [:ff_pst_no_ctrue_c5, :se]
  port :ff_pst_no_ctrue_c5_si => [:ff_pst_no_ctrue_c5, :si]

  instance :ff_pst_no_ctrue_c6, DffS0, SIZE: 1
  port :pst_no_ctrue_c5 => [:ff_pst_no_ctrue_c6, :din]
  port :rclk => [:ff_pst_no_ctrue_c6, :clk]
  port [:ff_pst_no_ctrue_c6, :q] => :pst_no_ctrue_c6
  port :se => [:ff_pst_no_ctrue_c6, :se]
  port :ff_pst_no_ctrue_c6_si => [:ff_pst_no_ctrue_c6, :si]

  instance :ff_pst_no_ctrue_c7, DffS0, SIZE: 1
  port :pst_no_ctrue_c6 => [:ff_pst_no_ctrue_c7, :din]
  port :rclk => [:ff_pst_no_ctrue_c7, :clk]
  port [:ff_pst_no_ctrue_c7, :q] => :pst_no_ctrue_c7
  port :se => [:ff_pst_no_ctrue_c7, :se]
  port :ff_pst_no_ctrue_c7_si => [:ff_pst_no_ctrue_c7, :si]

  instance :ff_pst_no_ctrue_c8, DffS0, SIZE: 1
  port :pst_no_ctrue_c7 => [:ff_pst_no_ctrue_c8, :din]
  port :rclk => [:ff_pst_no_ctrue_c8, :clk]
  port [:ff_pst_no_ctrue_c8, :q] => :arbdp_pst_no_ctrue_c8
  port :se => [:ff_pst_no_ctrue_c8, :se]
  port :ff_pst_no_ctrue_c8_si => [:ff_pst_no_ctrue_c8, :si]

  instance :ff_decdp_cas1_inst_c3, DffS0, SIZE: 1
  port :decdp_cas1_inst_c2_1 => [:ff_decdp_cas1_inst_c3, :din]
  port :rclk => [:ff_decdp_cas1_inst_c3, :clk]
  port [:ff_decdp_cas1_inst_c3, :q] => :decdp_cas1_inst_c3
  port :se => [:ff_decdp_cas1_inst_c3, :se]
  port :ff_decdp_cas1_inst_c3_si => [:ff_decdp_cas1_inst_c3, :si]

  instance :ff_decdp_cas1_inst_c4, DffS0, SIZE: 1
  port :decdp_cas1_inst_c3 => [:ff_decdp_cas1_inst_c4, :din]
  port :rclk => [:ff_decdp_cas1_inst_c4, :clk]
  port [:ff_decdp_cas1_inst_c4, :q] => :decdp_cas1_inst_c4
  port :se => [:ff_decdp_cas1_inst_c4, :se]
  port :ff_decdp_cas1_inst_c4_si => [:ff_decdp_cas1_inst_c4, :si]

  instance :ff_decdp_cas1_inst_c5, DffS0, SIZE: 1
  port :decdp_cas1_inst_c4 => [:ff_decdp_cas1_inst_c5, :din]
  port :rclk => [:ff_decdp_cas1_inst_c5, :clk]
  port [:ff_decdp_cas1_inst_c5, :q] => :decdp_cas1_inst_c5
  port :se => [:ff_decdp_cas1_inst_c5, :se]
  port :ff_decdp_cas1_inst_c5_si => [:ff_decdp_cas1_inst_c5, :si]

  instance :ff_decdp_cas1_inst_c6, DffS0, SIZE: 1
  port :decdp_cas1_inst_c5 => [:ff_decdp_cas1_inst_c6, :din]
  port :rclk => [:ff_decdp_cas1_inst_c6, :clk]
  port [:ff_decdp_cas1_inst_c6, :q] => :decdp_cas1_inst_c6
  port :se => [:ff_decdp_cas1_inst_c6, :se]
  port :ff_decdp_cas1_inst_c6_si => [:ff_decdp_cas1_inst_c6, :si]

  instance :ff_decdp_cas1_inst_c7, DffS0, SIZE: 1
  port :decdp_cas1_inst_c6 => [:ff_decdp_cas1_inst_c7, :din]
  port :rclk => [:ff_decdp_cas1_inst_c7, :clk]
  port [:ff_decdp_cas1_inst_c7, :q] => :decdp_cas1_inst_c7
  port :se => [:ff_decdp_cas1_inst_c7, :se]
  port :ff_decdp_cas1_inst_c7_si => [:ff_decdp_cas1_inst_c7, :si]

  instance :ff_decdp_cas1_inst_c8, DffS0, SIZE: 1
  port :decdp_cas1_inst_c7 => [:ff_decdp_cas1_inst_c8, :din]
  port :rclk => [:ff_decdp_cas1_inst_c8, :clk]
  port [:ff_decdp_cas1_inst_c8, :q] => :decdp_cas1_inst_c8
  port :se => [:ff_decdp_cas1_inst_c8, :se]
  port :ff_decdp_cas1_inst_c8_si => [:ff_decdp_cas1_inst_c8, :si]

  instance :ff_decdp_strpst_inst_c2, DffS0, SIZE: 1
  port :decdp_strpst_inst_c1 => [:ff_decdp_strpst_inst_c2, :din]
  port :rclk => [:ff_decdp_strpst_inst_c2, :clk]
  port [:ff_decdp_strpst_inst_c2, :q] => :decdp_strpst_inst_c2
  port :se => [:ff_decdp_strpst_inst_c2, :se]
  port :ff_decdp_strpst_inst_c2_si => [:ff_decdp_strpst_inst_c2, :si]

  instance :ff_decdp_rdmapst_inst_c2, DffS0, SIZE: 1
  port :decdp_rdmapst_inst_c1 => [:ff_decdp_rdmapst_inst_c2, :din]
  port :rclk => [:ff_decdp_rdmapst_inst_c2, :clk]
  port [:ff_decdp_rdmapst_inst_c2, :q] => :decdp_rdmapst_inst_c2
  port :se => [:ff_decdp_rdmapst_inst_c2, :se]
  port :ff_decdp_rdmapst_inst_c2_si => [:ff_decdp_rdmapst_inst_c2, :si]

  instance :ff_sp_pst_inst_c3, DffS0, SIZE: 1
  port :sp_pst_inst_c2 => [:ff_sp_pst_inst_c3, :din]
  port :rclk => [:ff_sp_pst_inst_c3, :clk]
  port [:ff_sp_pst_inst_c3, :q] => :sp_pst_inst_c3
  port :se => [:ff_sp_pst_inst_c3, :se]
  port :ff_sp_pst_inst_c3_si => [:ff_sp_pst_inst_c3, :si]

  instance :ff_sp_pst_inst_c4, DffS0, SIZE: 1
  port :sp_pst_inst_c3 => [:ff_sp_pst_inst_c4, :din]
  port :rclk => [:ff_sp_pst_inst_c4, :clk]
  port [:ff_sp_pst_inst_c4, :q] => :sp_pst_inst_c4
  port :se => [:ff_sp_pst_inst_c4, :se]
  port :ff_sp_pst_inst_c4_si => [:ff_sp_pst_inst_c4, :si]

  instance :ff_sp_pst_inst_c5, DffS0, SIZE: 1
  port :sp_pst_inst_c4 => [:ff_sp_pst_inst_c5, :din]
  port :rclk => [:ff_sp_pst_inst_c5, :clk]
  port [:ff_sp_pst_inst_c5, :q] => :sp_pst_inst_c5
  port :se => [:ff_sp_pst_inst_c5, :se]
  port :ff_sp_pst_inst_c5_si => [:ff_sp_pst_inst_c5, :si]

  instance :ff_sp_pst_inst_c6, DffS0, SIZE: 1
  port :sp_pst_inst_c5 => [:ff_sp_pst_inst_c6, :din]
  port :rclk => [:ff_sp_pst_inst_c6, :clk]
  port [:ff_sp_pst_inst_c6, :q] => :sp_pst_inst_c6
  port :se => [:ff_sp_pst_inst_c6, :se]
  port :ff_sp_pst_inst_c6_si => [:ff_sp_pst_inst_c6, :si]

  instance :ff_sp_pst_inst_c7, DffS0, SIZE: 1
  port :sp_pst_inst_c6 => [:ff_sp_pst_inst_c7, :din]
  port :rclk => [:ff_sp_pst_inst_c7, :clk]
  port [:ff_sp_pst_inst_c7, :q] => :sp_pst_inst_c7
  port :se => [:ff_sp_pst_inst_c7, :se]
  port :ff_sp_pst_inst_c7_si => [:ff_sp_pst_inst_c7, :si]

  instance :ff_atomic_req_c3, DffS0, SIZE: 1
  port :atomic_req_c2 => [:ff_atomic_req_c3, :din]
  port :rclk => [:ff_atomic_req_c3, :clk]
  port [:ff_atomic_req_c3, :q] => :atomic_req_c3
  port :se => [:ff_atomic_req_c3, :se]
  port :ff_atomic_req_c3_si => [:ff_atomic_req_c3, :si]

  instance :ff_write_req_c2, DffS0, SIZE: 1
  port :write_req_c2 => [:ff_write_req_c2, :din]
  port :rclk => [:ff_write_req_c2, :clk]
  port [:ff_write_req_c2, :q] => :write_req_c3
  port :se => [:ff_write_req_c2, :se]
  port :ff_write_req_c2_si => [:ff_write_req_c2, :si]

  instance :ff_arbdp_evict_c2, DffS0, SIZE: 1
  port :arbdp_evict_c1 => [:ff_arbdp_evict_c2, :din]
  port :rclk => [:ff_arbdp_evict_c2, :clk]
  port [:ff_arbdp_evict_c2, :q] => :arbdp_evict_c2
  port :se => [:ff_arbdp_evict_c2, :se]
  port :ff_arbdp_evict_c2_si => [:ff_arbdp_evict_c2, :si]

  instance :ff_arbdp_evict_c3, DffS0, SIZE: 1
  port :arbdp_evict_c2 => [:ff_arbdp_evict_c3, :din]
  port :rclk => [:ff_arbdp_evict_c3, :clk]
  port [:ff_arbdp_evict_c3, :q] => :arbdp_evict_c3
  port :se => [:ff_arbdp_evict_c3, :se]
  port :ff_arbdp_evict_c3_si => [:ff_arbdp_evict_c3, :si]

  instance :ff_arbdp_tecc_inst_mb_c4, DffS0, SIZE: 1
  port :arbdp_tecc_inst_mb_c3 => [:ff_arbdp_tecc_inst_mb_c4, :din]
  port :rclk => [:ff_arbdp_tecc_inst_mb_c4, :clk]
  port [:ff_arbdp_tecc_inst_mb_c4, :q] => :arbdp_tecc_inst_mb_c4
  port :se => [:ff_arbdp_tecc_inst_mb_c4, :se]
  port :ff_arbdp_tecc_inst_mb_c4_si => [:ff_arbdp_tecc_inst_mb_c4, :si]

  instance :ff_arbdp_tecc_inst_mb_c5, DffS0, SIZE: 1
  port :arbdp_tecc_inst_mb_c4 => [:ff_arbdp_tecc_inst_mb_c5, :din]
  port :rclk => [:ff_arbdp_tecc_inst_mb_c5, :clk]
  port [:ff_arbdp_tecc_inst_mb_c5, :q] => :arbdp_tecc_inst_mb_c5
  port :se => [:ff_arbdp_tecc_inst_mb_c5, :se]
  port :ff_arbdp_tecc_inst_mb_c5_si => [:ff_arbdp_tecc_inst_mb_c5, :si]

  instance :ff_arbdp_tecc_inst_mb_c6, DffS0, SIZE: 1
  port :arbdp_tecc_inst_mb_c5 => [:ff_arbdp_tecc_inst_mb_c6, :din]
  port :rclk => [:ff_arbdp_tecc_inst_mb_c6, :clk]
  port [:ff_arbdp_tecc_inst_mb_c6, :q] => :arbdp_tecc_inst_mb_c6
  port :se => [:ff_arbdp_tecc_inst_mb_c6, :se]
  port :ff_arbdp_tecc_inst_mb_c6_si => [:ff_arbdp_tecc_inst_mb_c6, :si]

  instance :ff_arbdp_tecc_inst_mb_c7, DffS0, SIZE: 1
  port :arbdp_tecc_inst_mb_c6 => [:ff_arbdp_tecc_inst_mb_c7, :din]
  port :rclk => [:ff_arbdp_tecc_inst_mb_c7, :clk]
  port [:ff_arbdp_tecc_inst_mb_c7, :q] => :arbdp_tecc_inst_mb_c7
  port :se => [:ff_arbdp_tecc_inst_mb_c7, :se]
  port :ff_arbdp_tecc_inst_mb_c7_si => [:ff_arbdp_tecc_inst_mb_c7, :si]

  instance :ff_arbdp_tecc_inst_mb_c8, DffS0, SIZE: 1
  port :arbdp_tecc_inst_mb_c7 => [:ff_arbdp_tecc_inst_mb_c8, :din]
  port :rclk => [:ff_arbdp_tecc_inst_mb_c8, :clk]
  port [:ff_arbdp_tecc_inst_mb_c8, :q] => :arbdp_tecc_inst_mb_c8
  port :se => [:ff_arbdp_tecc_inst_mb_c8, :se]
  port :ff_arbdp_tecc_inst_mb_c8_si => [:ff_arbdp_tecc_inst_mb_c8, :si]

  behavior do
    arbdp_inst_fb_c1_qual <= (arbdp_inst_fb_c1 & arbctl_inst_vld_c1_1)
    set_gate_off_prim_req_px2 <= (((iq_arbctl_csr_px2 & iq_arbctl_st_px2) & iq_arbctl_vbit_px2) & iqsel_px2)
    gate_off_prim_req_state_in <= ((gate_off_prim_req_state | gate_off_prim_req_c1) & (~arbctl_csr_wr_en_c8))
    mbf_valid_px1 <= (((mbctl_arbctl_vld_px1 & (~mbsel_px2)) & (~mbsel_c1)) & (~wbctl_arbctl_full_px1))
    _snp_muxsel_px1_1 = (((((snpq_arbctl_vld_px1 & (~snpsel_px2)) & (~snpsel_c1)) & (~snpsel_c2)) & (~snpsel_c3)) & (~mbctl_arbctl_snp_cnt8_px1))
    snp_muxsel_px1 <= (((_snp_muxsel_px1_1 & (~tagctl_rdma_vld_px1)) & (~gate_off_prim_req_state)) & (~gate_off_prim_req_c1))
    fbf_valid_px1 <= (((fbctl_arbctl_vld_px1 & (~fbsel_px2)) & (~fbsel_c1)) & (~(wbctl_arbctl_full_px1 & l2_bypass_mode_on_d1)))
    mux1_mbsel_px1 <= mbf_valid_px1
    snp_valid_px1 <= (snp_muxsel_px1 & (~mbctl_arbctl_cnt12_px2_prev))
    mux3_bufsel_px1 <= (((mbf_valid_px1 | fbf_valid_px1) | snp_valid_px1) & (~atm_instr_px2))
    mux1_mbsel_px2 <= mbf_valid_px2
    mux2_snpsel_px2 <= snp_valid_px2
    atm_instr_px2 <= ((iq_arbctl_atm_px2 & iqsel_px2) | (atm_instr_c1 & arbctl_stall_c2))
    mux4_c1sel_px2 <= (arbctl_stall_c2 & dbb_rst_l)
    sel_tecc_addr_px2 <= inc_tag_ecc_cnt_c3
    sel_decc_addr_px2 <= ((~inc_tag_ecc_cnt_c3) & data_ecc_active_c4)
    sel_diag_addr_px2 <= ((~inc_tag_ecc_cnt_c3) & (~data_ecc_active_c4))
    inc_tag_ecc_cnt_c3_n <= (~inc_tag_ecc_cnt_c3)
    data_ecc_idx_en <= (arbctl_fill_vld_c2 & tecc_c2)
    data_ecc_idx_reset <= ((~dbb_rst_l) | (~dbginit_l))
    sel_c2_stall_idx_c1 <= (arbctl_stall_unqual_c2 & (~data_ecc_active_c4))
    sel_vuad_bist_px2 <= bist_vuad_rd_en_px2
    sel_decc_or_bist_idx <= (data_ecc_active_c4 | bist_vuad_rd_en_px2)
    vuadctl_no_bypass_px2 <= (data_ecc_active_c4 | bist_vuad_rd_en_px2)
    arbctl_vuad_idx2_sel_px2_n <= (~((arbctl_stall_c2 | bist_vuad_rd_en_px2) | data_ecc_active_c4))
    arbctl_acc_vd_c2 <= ((arbaddr_addr22_c2 & inst_l2vuad_vld_c2) | (bist_acc_vd_c2 & bist_enable_c2))
    arbctl_acc_ua_c2 <= (((~arbaddr_addr22_c2) & inst_l2vuad_vld_c2) | ((~bist_acc_vd_c2) & bist_enable_c2))
    bist_or_diag_acc_c1 <= (inst_l2data_vld_c2 | mbist_arb_l2d_en)
    _arbctl_tag_acc_px2_2 = ((((arbctl_stall_c2 | tecc_tag_acc_en_px2) | inst_l2tag_vld_c2) | decc_tag_acc_en_px2) | mbf_valid_px2_1)
    arbctl_tag_acc_px2 <= (((_arbctl_tag_acc_px2_2 | fbf_valid_px2_1) | snp_valid_px2_1) | iq_arbctl_vld_px2)
    sp_tag_access_px2 <= ((tecc_tag_acc_en_px2 | inst_l2tag_vld_c2) | decc_tag_acc_en_px2)
    normal_tagacc_c1 <= (arbctl_tag_acc_c1 & (~sp_tag_access_c1))
    arbctl_normal_tagacc_c2 <= (normal_tagacc_c2 & (~arbctl_fill_vld_c2))
    _arbctl_vuad_acc_px2_3 = ((((arbctl_stall_c2 | decc_tag_acc_en_px2) | tecc_tag_acc_en_px2) | mbf_valid_px2_1) | fbf_valid_px2_1)
    arbctl_vuad_acc_px2 <= (((_arbctl_vuad_acc_px2_3 | snp_valid_px2_1) | iq_arbctl_vld_px2) | bist_vuad_rd_en_px2)
    arbctl_mb_camen_px2 <= ((iq_arbctl_vld_px2 | snp_valid_px2_1) | arbctl_stall_c2)
    gate_off_buf_req_px2 <= ((((iq_arbctl_vld_px2 & atm_instr_c1) | gate_off_prim_req_c1) | oqctl_arbctl_full_px2) | arbctl_stall_c2)
    mbsel_px2 <= (((mbf_valid_px2_1 & (~snp_valid_px2_1)) & dbb_rst_l) & (~gate_off_buf_req_px2))
    fbsel_px2 <= ((((fbf_valid_px2_1 & (~mbf_valid_px2_1)) & (~snp_valid_px2_1)) & dbb_rst_l) & (~gate_off_buf_req_px2))
    snpsel_px2 <= ((snp_valid_px2_1 & dbb_rst_l) & (~gate_off_buf_req_px2))
    _iqsel_px2_4 = (((~((mbf_valid_px2_1 | fbf_valid_px2_1) | snp_valid_px2_1)) & (~mbfull_px2)) & (~gate_off_prim_req_c1))
    _iqsel_px2_5 = ((iq_arbctl_vld_px2 & dbb_rst_l) & (((_iqsel_px2_4 & (~gate_off_prim_req_state)) & (~oqctl_arbctl_full_px2)) | atm_instr_c1))
    iqsel_px2 <= (_iqsel_px2_5 & (~arbctl_stall_c2))
    arbctl_iqsel_px2 <= iqsel_px2
    arbctl_mbctl_mbsel_c1 <= mbsel_c1
    arbctl_fbctl_fbsel_c1 <= fbsel_c1
    arbctl_snpsel_c1 <= snpsel_c1
    arbctl_evict_vld_c2 <= (dec_evict_c2 & arbctl_inst_vld_c2_6)
    arbctl_evict_c3 <= (arbctl_evict_unqual_c3 & (~tagdp_arbctl_par_err_c3))
    arbctl_imiss_vld_c2 <= (decdp_imiss_inst_c2 & arbctl_inst_vld_c2_6)
    imiss_hit_c3 <= (imiss_inst_c3 & tagctl_hit_l2orfb_c3)
    arbctl_inst_diag_c1 <= ((arbctl_inst_vld_c1_1 & (~(arbdp_inst_rqtyp_c1 == lit(9, width: 5)))) & (arbdp_ioaddr_c1_39to37 == lit(5, width: 3)))
    arbctl_inst_csr_c1 <= (arbctl_inst_diag_c1 & arbdp_ioaddr_c1_35to33[2])
    arbctl_inst_l2data_c1 <= ((arbctl_inst_diag_c1 & (~arbdp_ioaddr_c1_35to33[2])) & (~arbdp_ioaddr_c1_35to33[1]))
    inst_l2data_vld_c2 <= (arbctl_inst_l2data_c2 & arbctl_inst_vld_c2_6)
    arbctl_inst_l2data_vld_c6 <= inst_l2data_vld_c6
    arbctl_csr_st_c2 <= (arbctl_inst_csr_c2 & decdp_st_inst_c2_1)
    arbctl_csr_wr_en_c2 <= ((arbctl_csr_st_c2 & arbdp_inst_mb_c2) & arbctl_inst_vld_c2_6)
    arbctl_csr_rd_en_c2 <= ((arbctl_inst_csr_c2 & decdp_ld_inst_c2) & arbctl_inst_vld_c2_6)
    arbctl_data_diag_st_c2 <= (inst_l2data_vld_c2 & decdp_st_inst_c2_1)
    arbctl_inst_l2tag_c1 <= (((arbctl_inst_diag_c1 & (~arbdp_ioaddr_c1_35to33[2])) & arbdp_ioaddr_c1_35to33[1]) & (~arbdp_ioaddr_c1_35to33[0]))
    inst_l2tag_vld_c2 <= (arbctl_inst_l2tag_c2 & arbctl_inst_vld_c2_6)
    inst_l2tag_vld_c2_1 <= (arbctl_inst_l2tag_c2_1 & arbctl_inst_vld_c2_6)
    arbctl_l2tag_vld_c4 <= inst_l2tag_vld_c4
    arbctl_inst_l2tag_vld_c6 <= inst_l2tag_vld_c6
    arbctl_inst_l2vuad_c1 <= (((arbctl_inst_diag_c1 & (~arbdp_ioaddr_c1_35to33[2])) & arbdp_ioaddr_c1_35to33[1]) & arbdp_ioaddr_c1_35to33[0])
    inst_l2vuad_vld_c2 <= (arbctl_inst_l2vuad_c2 & arbctl_inst_vld_c2_7)
    arbctl_inst_l2vuad_vld_c3 <= inst_l2vuad_vld_c3
    arbctl_inst_l2vuad_vld_c6 <= inst_l2vuad_vld_c6
    arbctl_diag_complete_c3 <= ((inst_l2vuad_vld_c3 | inst_l2tag_vld_c3) | inst_l2data_vld_c3)
    lower_cas_c8 <= ((size_field_c8[1] & (~size_field_c8[0])) & arbaddrdp_addr2_c8)
    upper_cas_c8 <= ((size_field_c8[1] & (~size_field_c8[0])) & (~arbaddrdp_addr2_c8))
    cmp_lower_c9 <= (word_lower_cmp_c9 & lower_cas_c9)
    cmp_upper_c9 <= (word_upper_cmp_c9 & upper_cas_c9)
    cmp_dword_c9 <= (word_lower_cmp_c9 & word_upper_cmp_c9)
    arbctl_mbctl_ctrue_c9 <= ((cmp_dword_c9 | cmp_lower_c9) | cmp_upper_c9)
    arbctl_mbctl_cas1_hit_c8 <= (decdp_cas1_inst_c8 & hit_l2orfb_c8)
    inc_tag_ecc_cnt_c2 <= ((tecc_inst_c2 & arbctl_inst_vld_c2_7) | reduce_or(tecc_st_cnt))
    tecc_st_cnt_plus1 <= (tecc_st_cnt + lit(1, width: 7)).resize(7)
    tecc_st_cnt_reset <= (((~dbb_rst_l) | (~dbginit_l)) | (tecc_st_cnt == lit(95, width: 7)))
    arbctl_tecc_way_c2 <= tecc_st_cnt[6..3]
    scrub_fsm_count_eq_5_px1 <= (tecc_st_cnt[2..0] == lit(5, width: 3))
    scrub_fsm_count_eq_0_px1 <= ((tecc_st_cnt[2..0] == lit(0, width: 3)) & inc_tag_ecc_cnt_c2)
    tecc_tag_acc_en_px1 <= (((tecc_st_cnt[2..0] == lit(0, width: 3)) & inc_tag_ecc_cnt_c2) | (tecc_st_cnt[2..0] == lit(5, width: 3)))
    arbctl_tagdp_tecc_c1 <= (tecc_st_cnt[2..0] == lit(2, width: 3))
    diag_or_tecc_write_px2 <= ((decdp_st_inst_c2_1 & inst_l2tag_vld_c2_1) | scrub_fsm_count_eq_6_px2)
    diag_or_scr_way_sel <= (inst_l2tag_vld_c2_1 | scrub_fsm_count_eq_6_px2)
    diag_or_tecc_acc_px2 <= (((inst_l2tag_vld_c2_1 | scrub_fsm_count_eq_6_px2) | scrub_fsm_count_eq_1_px2) | data_ecc_active_c4)
    sel_diag_tag_addr_px2 <= diag_or_tecc_acc_px2
    sel_lkup_stalled_tag_px2 <= (arbctl_stall_c2 | diag_or_tecc_acc_px2)
    sel_fill_wr_px2 <= ((fbsel_px2 & (~diag_or_tecc_acc_px2)) & (~l2_bypass_mode_on_d1))
    sel_delayed_fill_wr_c1 <= (((arbdp_inst_fb_c1_qual & diag_or_tecc_acc_c1) & (~diag_or_tecc_acc_px2)) & (~l2_bypass_mode_on_d1))
    arbctl_tag_wr_px2 <= ((sel_fill_wr_px2 | diag_or_tecc_write_px2) | sel_delayed_fill_wr_c1)
    arbctl_tag_rd_px2 <= (((~arbctl_tag_wr_px2) & arbctl_tag_acc_px2) & (~mbist_arbctl_l2t_write))
    sel_way_px2 <= ((~sel_delayed_fill_wr_c1) & (~diag_or_tecc_acc_px2))
    end_addr_2to0 <= ((arbdp_inst_byte_addr_c7 + inst_size_c7).resize(3) - lit(1, width: 3))
    dword_mask_c7 <= ((cum_or_start_addr_c7 & cum_or_end_addr_c7) | ((~decdp_pst_inst_c7) | (~hit_l2orfb_c7)).replicate(8))
    arbctl_pst_ctrue_en_c8 <= (arbdp_pst_no_ctrue_c8 & hit_l2orfb_c8)
    arbctl_fill_vld_c2 <= (arbdp_inst_fb_c2 & arbctl_inst_vld_c2_7)
    scdata_fbrd_c3 <= arbctl_fill_vld_c3
    st_cam_en_c2 <= (((decdp_st_inst_c2_1 | decdp_strst_inst_c2_1) & (~(decdp_fwd_req_c2 | arbctl_inst_diag_c2))) & ((~arbdp_inst_mb_c2) | arbdp_inst_dep_c2))
    _sp_cam_en_c2_6 = (((~arbdp_pst_no_ctrue_c2_1) & decdp_swap_inst_c2) | ((~arbdp_pst_no_ctrue_c2_1) & decdp_wr8_inst_c2))
    sp_cam_en_c2 <= (_sp_cam_en_c2_6 | decdp_cas2_from_mb_ctrue_c2)
    store_inst_en_c3 <= (tagctl_hit_l2orfb_c3 | ((mbctl_nondep_fbhit_c3 & (~tagdp_arbctl_par_err_c3)) & arbctl_inst_vld_c3_2))
    dc_hitqual_cam_en0_c3 <= (((st_cam_en_c3 & store_inst_en_c3) | (tagctl_hit_l2orfb_c3 & sp_cam_en_c3)) | imiss_hit_c3)
    dc_hitqual_cam_en1_c3 <= ((st_cam_en_c3 & store_inst_en_c3) | (sp_cam_en_c3 & tagctl_hit_l2orfb_c3))
    ic_hitqual_cam_en_c2 <= ((_sp_cam_en_c2_6 | decdp_cas2_from_mb_c2) | (decdp_camld_inst_c2 & (~arbctl_inst_nc_c2)))
    tmp_bank_icd_c3 <= ((st_cam_en_c3 & store_inst_en_c3) | (ic_hitqual_cam_en_c3 & tagctl_hit_l2orfb_c3))
    others_inval_mask_c3 <= (~self_inval_mask_c3)
    store_inst_vld_c3 <= (decdp_st_inst_c3 & arbctl_inst_vld_c3)
    store_inst_vld_c3_1 <= (decdp_st_inst_c3_1 & arbctl_inst_vld_c3_1)
    store_inst_vld_c3_2 <= (decdp_st_inst_c3_2 & arbctl_inst_vld_c3_2)
    ld_hit_c3 <= (ld_inst_c3 & tagctl_hit_l2orfb_c3)
    _sel_stld_mask_7 = ((((store_inst_vld_c3_2 & (~decdp_rmo_st_c3)) & (~arbctl_evict_unqual_c3)) | imiss_hit_c3) | arbctl_imiss_hit_c4)
    sel_stld_mask <= (_sel_stld_mask_7 | ld_hit_c3)
    inval_inst_vld_c2 <= ((decdp_dc_inval_c2 | decdp_ic_inval_c2) & arbctl_inst_vld_c2_7)
    arbctl_inval_inst_c2 <= inval_inst_vld_c2
    arbctl_mbctl_inval_inst_c2 <= (decdp_dc_inval_c2 | decdp_ic_inval_c2)
    dc_inval_vld_c3 <= ((dc_inval_c3 & arbctl_inst_vld_c3) & (~mbctl_arbctl_hit_c3))
    ic_inval_vld_c3 <= ((ic_inval_c3 & arbctl_inst_vld_c3) & (~mbctl_arbctl_hit_c3))
    inval_inst_vld_c3 <= (dc_inval_vld_c3 | ic_inval_vld_c3)
    inval_inst_vld_c4 <= (dc_inval_vld_c4 | ic_inval_vld_c4)
    inval_inst_vld_c5 <= (dc_inval_vld_c5 | ic_inval_vld_c5)
    inval_inst_vld_c6 <= (dc_inval_vld_c6 | ic_inval_vld_c6)
    _arbctl_dc_wr_en_c3_8 = ((((ld_hit_c3 & (~arbdp_inst_nc_c3)) & (~l2_bypass_mode_on_d1)) | dc_inval_vld_c3) | dc_inval_vld_c4)
    arbctl_dc_wr_en_c3 <= ((_arbctl_dc_wr_en_c3_8 | dc_inval_vld_c5) | dc_inval_vld_c6)
    _arbctl_ic_wr_en_c3_9 = ((((imiss_hit_c3 & (~arbdp_inst_nc_c3)) & (~l2_bypass_mode_on_d1)) | ic_inval_vld_c3) | ic_inval_vld_c4)
    arbctl_ic_wr_en_c3 <= ((_arbctl_ic_wr_en_c3_9 | ic_inval_vld_c5) | ic_inval_vld_c6)
    arbctl_dir_wr_en_c3 <= (arbctl_dc_wr_en_c3 | arbctl_ic_wr_en_c3)
    dir_addr_cnt_plus1 <= (dir_addr_cnt_c3 + lit(1, width: 11)).resize(11)
    arbctl_dc_rd_en_c3 <= ((~dir_addr_cnt_c3[0]) & store_inst_vld_c3_1)
    arbctl_ic_rd_en_c3 <= (dir_addr_cnt_c3[0] & store_inst_vld_c3_1)
    dir_entry_c3 <= cat(arbdp_cpuid_c3, arbdp_l1way_c3)
    dir_entry_c4 <= cat(arbdp_cpuid_c4, lit(1, width: 2))
    dir_entry_c5 <= cat(arbdp_cpuid_c5, lit(2, width: 2))
    dir_entry_c6 <= cat(arbdp_cpuid_c6, lit(3, width: 2))
    def_inval_entry <= (~((inval_inst_vld_c4 | inval_inst_vld_c5) | inval_inst_vld_c6))
    arbctl_wr_ic_dir_entry_c3 <= arbctl_wr_dc_dir_entry_c3
    dc_wr_panel_c3 <= cat(arbdp_addr11to8_c3[2..0], arbdp_addr5to4_c3)
    ic_wr_panel_c3 <= cat(arbdp_addr11to8_c3[2..0], arbdp_addr5to4_c3[1], arbdp_addr11to8_c3[3])
    arbctl_dir_vld_c3_l <= (~(((inval_inst_vld_c3 | inval_inst_vld_c4) | inval_inst_vld_c5) | inval_inst_vld_c6))
    rdma_64B_stall <= ((decdp_wr64_inst_c2_1 | decdp_ld64_inst_c2) & arbctl_inst_vld_c2_7)
    _waysel_gate_c1_10 = (((decdp_inst_int_or_inval_c1 | arbdp_inst_fb_c1_qual) | arbctl_inst_diag_c1) | decdp_cas2_from_xbar_c1)
    waysel_gate_c1 <= (~((_waysel_gate_c1_10 | dec_evict_c1) | arbdp_tecc_c1))
    parerr_gate_c1 <= (~(((decdp_inst_int_or_inval_c1 | arbdp_inst_fb_c1_qual) | arbctl_inst_diag_c1) | arbdp_tecc_c1))
    arbctl_tagdp_perr_vld_c2 <= ((arbctl_inst_vld_c2 & (~l2_bypass_mode_on_d1)) & parerr_gate_c2)
    arbctl_multi_cyc_c1 <= (((multi_cyc_op_c1 | arbctl_inst_diag_c1) & (~arbctl_stall_c2)) & arbctl_inst_vld_c1_1)
    imiss_stall_op_c1inc1 <= (((cat(arbdp_addr5to4_c2, lit(1, width: 1)) == arbdp_addr5to4_c1) & arbctl_stall_c2) & arbctl_imiss_vld_c2)
    _same_col_stall_c1_11 = ((arbctl_inst_vld_c1_1 & (~(arbdp_addr5to4_c1[1] ^ arbdp_new_addr5to4_px2[1]))) & (~(arbdp_addr5to4_c1[0] ^ arbdp_new_addr5to4_px2[0])))
    _same_col_stall_c1_12 = ((arbctl_imiss_vld_c2 & (~(arbdp_addr5to4_c2 ^ arbdp_new_addr5to4_px2[1]))) & arbdp_new_addr5to4_px2[0])
    same_col_stall_c1 <= ((~arbctl_stall_c2) & (_same_col_stall_c1_11 | _same_col_stall_c1_12))
    _arbctl_prev_stall_c1_13 = (((arbctl_evict_vld_c2 | (arbctl_fill_vld_c2 | arbctl_fill_vld_c3)) | rdma_64B_stall) | ((inval_inst_vld_c2 | inval_inst_vld_c3) | inval_inst_vld_c4))
    _arbctl_prev_stall_c1_14 = (((_arbctl_prev_stall_c1_13 | inst_l2data_vld_c2) | (inst_l2tag_vld_c2 | inst_l2tag_vld_c3)) | ((inst_l2vuad_vld_c2 | inst_l2vuad_vld_c3) | inst_l2vuad_vld_c4))
    arbctl_prev_stall_c1 <= ((_arbctl_prev_stall_c1_14 | (inc_tag_ecc_cnt_c2 | inc_tag_ecc_cnt_c3)) | data_ecc_active_c4)
    arbctl_stall_tmp_c1 <= ((imiss_stall_op_c1inc1 | arbctl_multi_cyc_c1) | arbctl_prev_stall_c1)
    arbctl_stall_c1 <= (arbctl_stall_tmp_c1 | same_col_stall_c1)
    arbctl_stall_c2 <= (arbctl_stall_unqual_c2 & arbctl_inst_vld_c1_1)
    arbctl_inst_vld_px2 <= ((((arbctl_stall_c2 | mbsel_px2) | fbsel_px2) | snpsel_px2) | (iqsel_px2 & iq_arbctl_vbit_px2))
    inst_vld_c2_prev <= (arbctl_inst_vld_c1_1 & (~arbctl_stall_unqual_c2))
    arbctl_tagctl_inst_vld_c2 <= arbctl_inst_vld_c2_2
    arbctl_waysel_inst_vld_c2 <= arbctl_inst_vld_c2_8
    arbctl_coloff_inst_vld_c2 <= arbctl_inst_vld_c2_9
    arbctl_rdwr_inst_vld_c2 <= arbctl_inst_vld_c2_10
    arbctl_mbctl_inst_vld_c2 <= arbctl_inst_vld_c2_3
    arbctl_fbctl_inst_vld_c2 <= arbctl_inst_vld_c2_4
    arbctl_wbctl_inst_vld_c2 <= arbctl_inst_vld_c2_5
    arbctl_dbgdp_inst_vld_c3 <= arbctl_inst_vld_c3
    arbctl_mbctl_hit_off_c1 <= ((((~arbctl_inst_vld_c1_1) | decdp_inst_int_c1) | arbdp_inst_mb_or_fb_c1) | arbctl_inst_diag_c1)
    _arbctl_fbctl_hit_off_c1_15 = ((((~arbctl_inst_vld_c1_1) | decdp_inst_int_or_inval_c1) | arbdp_inst_fb_c1_qual) | arbctl_inst_diag_c1)
    arbctl_fbctl_hit_off_c1 <= ((_arbctl_fbctl_hit_off_c1_15 | arbdp_tecc_c1) | dec_evict_c1)
    arbctl_wbctl_hit_off_c1 <= (_arbctl_fbctl_hit_off_c1_15 | arbdp_tecc_c1)
    dec_evict_c1 <= (arbdp_evict_c1 & (~arbdp_tecc_c1))
    dec_evict_tecc_c1 <= (arbdp_evict_c1 & arbdp_tecc_c1)
    arbctl_evict_tecc_vld_c2 <= (dec_evict_tecc_c2 & arbctl_inst_vld_c2_6)
    _decdp_st_inst_c1_16 = ((arbdp_inst_rqtyp_c1 == lit(1, width: 5)) | ((arbdp_inst_rqtyp_c1 == lit(13, width: 5)) & (~arbdp_inst_nc_c1)))
    decdp_st_inst_c1 <= ((~arbdp_inst_rsvd_c1) & _decdp_st_inst_c1_16)
    _decdp_bis_inst_c2_17 = (((arbdp_addr_start_c2 & (~arbdp_rdma_inst_c2)) & (~inst_bufid1_c2)) & (arbdp_inst_rqtyp_c2 == lit(1, width: 5)))
    decdp_bis_inst_c2 <= (_decdp_bis_inst_c2_17 & arbdp_inst_bufidlo_c2)
    decdp_rmo_st_c2 <= (((~arbdp_rdma_inst_c2) & (arbdp_inst_rqtyp_c2 == lit(1, width: 5))) & arbdp_inst_bufidlo_c2)
    decdp_strst_inst_c1 <= ((~arbdp_inst_rsvd_c1) & (arbdp_inst_rqtyp_c1 == lit(5, width: 5)))
    decdp_wr8_inst_c1 <= (arbdp_inst_rsvd_c1 & arbdp_inst_rqtyp_c1[1])
    decdp_wr64_inst_c1 <= (arbdp_inst_rsvd_c1 & arbdp_inst_rqtyp_c1[2])
    decdp_ld64_inst_c1 <= (arbdp_inst_rsvd_c1 & arbdp_inst_rqtyp_c1[0])
    decdp_inst_int_c1 <= (((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & (arbdp_inst_rqtyp_c1 == lit(9, width: 5)))
    decdp_inst_int_or_inval_c1 <= (decdp_inst_int_c1 | ((arbdp_inst_bufidhi_c1 & (~arbdp_inst_fb_c1_qual)) & (~arbdp_inst_rsvd_c1)))
    arbdp_inst_mb_or_fb_c1 <= (arbdp_inst_mb_c1 | arbdp_inst_fb_c1_qual)
    decdp_strpst_inst_c1 <= ((((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & (arbdp_inst_rqtyp_c1 == lit(5, width: 5))) & ((arbdp_word_addr_c1 != lit(0, width: 2)) | (arbdp_inst_size_c1[1..0] != lit(0, width: 2))))
    wr8_inst_pst_c1 <= (((~arbdp_evict_c1) & arbdp_inst_rqtyp_c1[1]) & ((arbdp_word_addr_c1 != lit(0, width: 2)) | (arbdp_inst_size_c1[1..0] != lit(0, width: 2))))
    decdp_rdmapst_inst_c1 <= (arbdp_inst_rsvd_c1 & wr8_inst_pst_c1)
    wr8_inst_no_ctrue_c1 <= (wr8_inst_pst_c1 & (~arbdp_inst_ctrue_c1))
    _decdp_pst_inst_c1_18 = (((~arbdp_inst_size_c1[1]) & (arbdp_inst_rqtyp_c1 == lit(1, width: 5))) | (arbdp_inst_rqtyp_c1 == lit(6, width: 5)))
    _decdp_pst_inst_c1_19 = ((((~arbdp_inst_rsvd_c1) & (~(arbdp_ioaddr_c1_39to37 == lit(5, width: 3)))) & (~arbdp_evict_c1)) & _decdp_pst_inst_c1_18)
    decdp_pst_inst_c1 <= ((_decdp_pst_inst_c1_19 | decdp_strpst_inst_c1) | decdp_rdmapst_inst_c1)
    decdp_pst_st_c1 <= (((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & ((~arbdp_inst_size_c1[1]) & (arbdp_inst_rqtyp_c1 == lit(1, width: 5))))
    pst_no_ctrue_c1 <= (decdp_pst_inst_c1 & (~arbdp_inst_ctrue_c1))
    st_with_ctrue_c1 <= (((decdp_pst_st_c1 | decdp_strpst_inst_c1) | decdp_rdmapst_inst_c1) & arbdp_inst_ctrue_c1)
    decdp_cas1_inst_c1 <= (((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & (arbdp_inst_rqtyp_c1 == lit(2, width: 5)))
    decdp_cas1_inst_c1_1 <= decdp_cas1_inst_c1
    decdp_cas2_inst_c1 <= (((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & (arbdp_inst_rqtyp_c1 == lit(3, width: 5)))
    decdp_cas2_from_mb_c1 <= (decdp_cas2_inst_c1 & arbdp_inst_mb_c1)
    decdp_cas2_from_mb_ctrue_c1 <= (decdp_cas2_from_mb_c1 & arbdp_inst_ctrue_c1)
    decdp_cas2_from_xbar_c1 <= (decdp_cas2_inst_c1 & (~arbdp_inst_mb_c1))
    arbdp_tecc_inst_c1 <= (arbdp_tecc_c1 & arbdp_inst_mb_c1)
    pst_with_ctrue_c1 <= (arbdp_inst_mb_c1 & arbdp_inst_ctrue_c1)
    arbctl_tagctl_pst_with_ctrue_c1 <= pst_with_ctrue_c1
    store_err_c2 <= ((decdp_pst_inst_c2 | decdp_cas1_inst_c2_1) & arbctl_inst_vld_c2_5)
    decdp_tagctl_wr_c1 <= (((decdp_strst_inst_c1 | decdp_st_inst_c1) | decdp_wr8_inst_c1) & (~decdp_pst_inst_c1))
    decdp_fwd_req_c1 <= (((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & (arbdp_inst_rqtyp_c1 == lit(13, width: 5)))
    decdp_swap_inst_c1 <= (((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & (arbdp_inst_rqtyp_c1 == lit(6, width: 5)))
    decdp_imiss_inst_c1 <= ((((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & (~arbdp_inst_bufidhi_c1)) & (arbdp_inst_rqtyp_c1 == lit(16, width: 5)))
    decdp_camld_inst_c1 <= ((((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & (~arbdp_inst_bufidhi_c1)) & (arbdp_inst_rqtyp_c1 == lit(0, width: 5)))
    _decdp_ld_inst_c1_20 = (((arbdp_inst_rqtyp_c1 == lit(0, width: 5)) | (arbdp_inst_rqtyp_c1 == lit(4, width: 5))) | ((arbdp_inst_rqtyp_c1 == lit(13, width: 5)) & arbdp_inst_nc_c1))
    decdp_ld_inst_c1 <= ((((~arbdp_inst_rsvd_c1) & (~arbdp_evict_c1)) & (~arbdp_inst_bufidhi_c1)) & _decdp_ld_inst_c1_20)
    decdp_pf_inst_c1 <= (((~arbdp_inst_rsvd_c1) & arbdp_inst_bufid1_c1) & (arbdp_inst_rqtyp_c1 == lit(0, width: 5)))
    decdp_strld_inst_c6 <= (arbdp_inst_rqtyp_c6 == lit(4, width: 5))
    decdp_atm_inst_c6 <= (((arbdp_inst_rqtyp_c6 == lit(6, width: 5)) | (arbdp_inst_rqtyp_c6 == lit(2, width: 5))) | (arbdp_inst_rqtyp_c6 == lit(3, width: 5)))
    _dword_st_c1_21 = (((decdp_strst_inst_c1 | decdp_wr8_inst_c1) & (arbdp_inst_size_c1 == lit(0, width: 3))) | ((decdp_st_inst_c1 | decdp_cas2_from_mb_c1) & (arbdp_inst_size_c1[1..0] == lit(3, width: 2))))
    dword_st_c1 <= (_dword_st_c1_21 | (decdp_pst_inst_c1 & arbdp_inst_ctrue_c1))
    decdp_dc_inval_c1 <= ((arbdp_inst_bufidhi_c1 & (arbdp_inst_rqtyp_c1 == lit(0, width: 5))) & (~arbdp_inst_rsvd_c1))
    decdp_ic_inval_c1 <= ((arbdp_inst_bufidhi_c1 & (arbdp_inst_rqtyp_c1 == lit(16, width: 5))) & (~arbdp_inst_rsvd_c1))
    _multi_cyc_op_c1_22 = ((((arbdp_evict_c1 | arbdp_inst_fb_c1_qual) | decdp_imiss_inst_c1) | decdp_ic_inval_c1) | decdp_dc_inval_c1)
    multi_cyc_op_c1 <= ((_multi_cyc_op_c1_22 | arbdp_tecc_c1) | arbdp_inst_rsvd_c1)
    sp_pst_inst_c2 <= (decdp_strpst_inst_c2 | decdp_rdmapst_inst_c2)
    prim_req_c3 <= (~(arbdp_inst_fb_c3 | arbdp_inst_mb_c3))
    write_req_c2 <= (((decdp_strst_inst_c2_1 | decdp_st_inst_c2_1) | decdp_wr8_inst_c2) | decdp_wr64_inst_c2_1)
    atomic_req_c2 <= ((decdp_swap_inst_c2 | decdp_cas1_inst_c2_1) | decdp_cas2_inst_c2)
    arbdp_tecc_inst_mb_c3 <= ((arbdp_inst_tecc_c3 & arbdp_inst_mb_c3) & (~arbdp_evict_c3))
    reset_flop_si <= lit(0, width: 1)
    ff_gate_off_prim_req_c1_si <= lit(0, width: 1)
    ff_gate_off_prim_req_state_si <= lit(0, width: 1)
    ff_l2_bypass_mode_on_d1_si <= lit(0, width: 1)
    ff_mbf_valid_px2_si <= lit(0, width: 1)
    ff_mbf_valid_px2_1_si <= lit(0, width: 1)
    ff_fbf_valid_px2_1_si <= lit(0, width: 1)
    ff_snp_valid_px2_si <= lit(0, width: 1)
    ff_snp_valid_px2_1_si <= lit(0, width: 1)
    ff_mux3_bufsel_px2_si <= lit(0, width: 1)
    ff_atm_instr_c1_si <= lit(0, width: 1)
    ff_tecc_c2_si <= lit(0, width: 1)
    ff_arbctl_tecc_c2_si <= lit(0, width: 1)
    ff_data_ecc_active_c4_si <= lit(0, width: 1)
    ff_bist_vuad_rd_en_px1_si <= lit(0, width: 1)
    ff_bist_enable_c1_si <= lit(0, width: 1)
    ff_bist_enable_c2_si <= lit(0, width: 1)
    ff_bist_acc_vd_px2_si <= lit(0, width: 1)
    ff_bist_acc_vd_c1_si <= lit(0, width: 1)
    ff_bist_acc_vd_c2_si <= lit(0, width: 1)
    ff_arbctl_tag_acc_c1_si <= lit(0, width: 1)
    ff_sp_tag_access_c1_si <= lit(0, width: 1)
    ff_normal_tagacc_c2_si <= lit(0, width: 1)
    ff_mbfull_px2_si <= lit(0, width: 1)
    ff_mbsel_c1_si <= lit(0, width: 1)
    ff_fbsel_c1_si <= lit(0, width: 1)
    ff_snpsel_c1_si <= lit(0, width: 1)
    ff_snpsel_c2_si <= lit(0, width: 1)
    ff_snpsel_c3_si <= lit(0, width: 1)
    ff_arbctl_evict_c3_si <= lit(0, width: 1)
    ff_arbctl_evict_c4_si <= lit(0, width: 1)
    ff_arbctl_evict_c5_si <= lit(0, width: 1)
    ff_imiss_inst_c3_si <= lit(0, width: 1)
    ff_arbctl_imiss_hit_c4_si <= lit(0, width: 1)
    ff_arbctl_imiss_hit_c5_si <= lit(0, width: 1)
    ff_arbctl_imiss_hit_c6_si <= lit(0, width: 1)
    ff_arbctl_imiss_hit_c7_si <= lit(0, width: 1)
    ff_arbctl_imiss_hit_c8_si <= lit(0, width: 1)
    ff_arbctl_imiss_hit_c9_si <= lit(0, width: 1)
    ff_arbctl_imiss_hit_c10_si <= lit(0, width: 1)
    ff_arbctl_inst_diag_c2_si <= lit(0, width: 1)
    ff_arbctl_inst_csr_c1_si <= lit(0, width: 1)
    ff_arbctl_inst_l2data_c2_si <= lit(0, width: 1)
    ff_inst_l2data_vld_c3_si <= lit(0, width: 1)
    ff_inst_l2data_vld_c4_si <= lit(0, width: 1)
    ff_inst_l2data_vld_c5_si <= lit(0, width: 1)
    ff_inst_l2data_vld_c6_si <= lit(0, width: 1)
    ff_arbctl_csr_wr_en_c3_si <= lit(0, width: 1)
    ff_arbctl_csr_wr_en_c3_1_si <= lit(0, width: 1)
    ff_arbctl_csr_wr_en_c4_si <= lit(0, width: 1)
    ff_arbctl_csr_wr_en_c5_si <= lit(0, width: 1)
    ff_arbctl_csr_wr_en_c6_si <= lit(0, width: 1)
    ff_arbctl_csr_wr_en_c7_si <= lit(0, width: 1)
    ff_arbctl_csr_wr_en_c8_si <= lit(0, width: 1)
    ff_arbctl_csr_rd_en_c3_si <= lit(0, width: 1)
    ff_arbctl_csr_rd_en_c4_si <= lit(0, width: 1)
    ff_arbctl_csr_rd_en_c5_si <= lit(0, width: 1)
    ff_arbctl_csr_rd_en_c6_si <= lit(0, width: 1)
    ff_arbctl_csr_rd_en_c7_si <= lit(0, width: 1)
    ff_arbctl_inst_l2tag_c2_si <= lit(0, width: 1)
    ff_arbctl_inst_l2tag_c2_1_si <= lit(0, width: 1)
    ff_inst_l2tag_vld_c3_si <= lit(0, width: 1)
    ff_inst_l2tag_vld_c4_si <= lit(0, width: 1)
    ff_inst_l2tag_vld_c5_si <= lit(0, width: 1)
    ff_inst_l2tag_vld_c6_si <= lit(0, width: 1)
    ff_arbctl_inst_l2vuad_c2_si <= lit(0, width: 1)
    ff_inst_l2vuad_vld_c3_si <= lit(0, width: 1)
    ff_inst_l2vuad_vld_c4_si <= lit(0, width: 1)
    ff_inst_l2vuad_vld_c5_si <= lit(0, width: 1)
    ff_inst_l2vuad_vld_c6_si <= lit(0, width: 1)
    ff_decc_data_sel_c9_si <= lit(0, width: 1)
    ff_lower_cas_c9_si <= lit(0, width: 1)
    ff_upper_cas_c9_si <= lit(0, width: 1)
    ff_word_lower_cmp_c9_si <= lit(0, width: 1)
    ff_word_upper_cmp_c9_si <= lit(0, width: 1)
    ff_tecc_inst_c2_si <= lit(0, width: 1)
    ff_inc_tag_ecc_cnt_c3_si <= lit(0, width: 1)
    tecc_st_cnt <= ff_tag_ecc_fsm_count_q
    ff_tag_ecc_fsm_count_si <= lit(0, width: 7)
    ff_scrub_fsm_count_eq_6_px2_si <= lit(0, width: 1)
    ff_scrub_fsm_count_eq_1_px2_si <= lit(0, width: 1)
    ff_tecc_tag_acc_en_px2_si <= lit(0, width: 1)
    ff_arbctl_tagdp_tecc_c2_si <= lit(0, width: 1)
    ff_diag_or_tecc_acc_c1_si <= lit(0, width: 1)
    tag_diag_or_tecc_way_c2 <= mux1_tag_way_px_dout
    mux1_tag_way_px_in0 <= tecc_st_cnt[6..3]
    mux1_tag_way_px_sel1 <= (~inc_tag_ecc_cnt_c3)
    stalled_tag <= mux2_tag_way_px_dout
    mux2_tag_way_px_sel1 <= (~diag_or_scr_way_sel)
    enc_tag_way_px2 <= mux3_tag_way_px_dout
    mux3_tag_way_px_sel0 <= (~sel_way_px2)
    ff_hit_l2orfb_c4_si <= lit(0, width: 1)
    ff_hit_l2orfb_c5_si <= lit(0, width: 1)
    ff_hit_l2orfb_c6_si <= lit(0, width: 1)
    ff_hit_l2orfb_c7_si <= lit(0, width: 1)
    ff_hit_l2orfb_c8_si <= lit(0, width: 1)
    dword_mask_c8 <= ff_dword_mask_c8_q
    ff_dword_mask_c8_si <= lit(0, width: 8)
    ff_fbrd_c3_si <= lit(0, width: 1)
    ff_st_cam_en_c3_si <= lit(0, width: 1)
    ff_sp_cam_en_c3_si <= lit(0, width: 1)
    ff_enc_cam_addr_c4_din <= arbdp_addr5to4_c3[1]
    ff_enc_cam_addr_c4_si <= lit(0, width: 1)
    ff_arbctl_inst_nc_c2_si <= lit(0, width: 1)
    ff_ic_hitqual_cam_en_c3_si <= lit(0, width: 1)
    cpuid_c3 <= mux_cpuid_c3_dout
    mux_cpuid_c3_sel1 <= (~arbctl_imiss_hit_c4)
    ff_ld_inst_c3_si <= lit(0, width: 1)
    tmp_inval_mask_c3 <= mux1_inval_mask_c3_dout
    mux1_inval_mask_c3_sel1 <= (~store_inst_vld_c3_1)
    arbctl_inval_mask_dcd_c3 <= mux2_inval_mask_c3_dout
    mux2_inval_mask_c3_in1 <= lit(255, width: 8)
    mux2_inval_mask_c3_sel1 <= (~sel_stld_mask)
    arbctl_inval_mask_icd_c3 <= mux1_ic_inval_mask_c3_dout
    mux1_ic_inval_mask_c3_in1 <= lit(255, width: 8)
    mux1_ic_inval_mask_c3_sel1 <= (~ld_hit_c3)
    ff_dc_inval_c3_si <= lit(0, width: 1)
    ff_ic_inval_c3_si <= lit(0, width: 1)
    ff_dc_inval_vld_c4_si <= lit(0, width: 1)
    ff_dc_inval_vld_c5_si <= lit(0, width: 1)
    ff_dc_inval_vld_c6_si <= lit(0, width: 1)
    ff_dc_inval_vld_c7_si <= lit(0, width: 1)
    ff_ic_inval_vld_c4_si <= lit(0, width: 1)
    ff_ic_inval_vld_c5_si <= lit(0, width: 1)
    ff_ic_inval_vld_c6_si <= lit(0, width: 1)
    ff_ic_inval_vld_c7_si <= lit(0, width: 1)
    ff_arbctl_dir_wr_en_c4_si <= lit(0, width: 1)
    dir_addr_cnt_c3 <= ff_dir_addr_cnt_q
    ff_dir_addr_cnt_si <= lit(0, width: 11)
    dir_addr_cnt_c4 <= ff_dir_addr_cnt_c4_q
    ff_dir_addr_cnt_c4_si <= lit(0, width: 11)
    dir_addr_cnt_c5 <= ff_dir_addr_cnt_c5_q
    ff_dir_addr_cnt_c5_si <= lit(0, width: 11)
    dir_addr_cnt_c6 <= ff_dir_addr_cnt_c6_q
    ff_dir_addr_cnt_c6_si <= lit(0, width: 11)
    dir_addr_cnt_c7 <= ff_dir_addr_cnt_c7_q
    ff_dir_addr_cnt_c7_si <= lit(0, width: 11)
    dir_addr_cnt_c8 <= ff_dir_addr_c8_q
    ff_dir_addr_c8_si <= lit(0, width: 11)
    dir_addr_c9 <= ff_dir_addr_c9_q
    ff_dir_addr_c9_si <= lit(0, width: 11)
    tmp_wr_dir_entry_c3 <= mux_inval_dir_entry_c3_dout
    arbctl_wr_dc_dir_entry_c3 <= mux_dir_entry_c3_dout
    mux_dir_entry_c3_in0 <= dir_addr_cnt_c3[5..1]
    mux_dir_entry_c3_sel1 <= (~store_inst_vld_c3_1)
    dc_wr_panel_c4 <= ff_dc_wr_panel_c4_q
    ff_dc_wr_panel_c4_si <= lit(0, width: 5)
    dc_wr_panel_c5 <= ff_dc_wr_panel_c5_q
    ff_dc_wr_panel_c5_si <= lit(0, width: 5)
    dc_wr_panel_c6 <= ff_dc_wr_panel_c6_q
    ff_dc_wr_panel_c6_si <= lit(0, width: 5)
    tmp_dc_wr_panel_c3 <= mux_inval_dc_panel_c3_dout
    arbctl_dir_panel_dcd_c3 <= mux_dc_dir_panel_c3_dout
    mux_dc_dir_panel_c3_in0 <= dir_addr_cnt_c3[10..6]
    mux_dc_dir_panel_c3_sel1 <= (~store_inst_vld_c3_2)
    ic_wr_panel_c4 <= ff_ic_wr_panel_c4_q
    ff_ic_wr_panel_c4_si <= lit(0, width: 5)
    ic_wr_panel_c5 <= ff_ic_wr_panel_c5_q
    ff_ic_wr_panel_c5_si <= lit(0, width: 5)
    ic_wr_panel_c6 <= ff_ic_wr_panel_c6_q
    ff_ic_wr_panel_c6_si <= lit(0, width: 5)
    tmp_ic_wr_panel_c3 <= mux_inval_ic_panel_c3_dout
    arbctl_dir_panel_icd_c3 <= mux_ic_dir_panel_c3_dout
    mux_ic_dir_panel_c3_in0 <= dir_addr_cnt_c3[10..6]
    mux_ic_dir_panel_c3_sel1 <= (~store_inst_vld_c3_2)
    ff_wr64_inst_c3_si <= lit(0, width: 1)
    ff_waysel_gate_c2_si <= lit(0, width: 1)
    ff_parerr_gate_c1_si <= lit(0, width: 1)
    ff_arbctl_stall_c1_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c1_rst <= (~dbb_rst_l)
    ff_arbctl_inst_vld_c1_en <= (~sehold)
    ff_arbctl_inst_vld_c1_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c1_1_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_1_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_2_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_3_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_4_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_5_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_6_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_7_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_8_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_9_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c2_10_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c3_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c3_1_si <= lit(0, width: 1)
    ff_arbctl_inst_vld_c3_2_si <= lit(0, width: 1)
    ff_dec_evict_c2_si <= lit(0, width: 1)
    ff_dec_evict_tecc_c2_si <= lit(0, width: 1)
    ff_decdp_st_inst_c2_si <= lit(0, width: 1)
    ff_decdp_st_inst_c2_1_si <= lit(0, width: 1)
    ff_decdp_st_inst_c3_si <= lit(0, width: 1)
    ff_decdp_st_inst_c3_1_si <= lit(0, width: 1)
    ff_decdp_st_inst_c3_2_si <= lit(0, width: 1)
    ff_arbdp_inst_bufid1_c2_si <= lit(0, width: 1)
    ff_decdp_bis_inst_c2_si <= lit(0, width: 1)
    ff_decdp_rmo_st_c2_si <= lit(0, width: 1)
    ff_decdp_strst_inst_c2_si <= lit(0, width: 1)
    ff_decdp_strst_inst_c2_1_si <= lit(0, width: 1)
    ff_decdp_wr8_inst_c2_si <= lit(0, width: 1)
    ff_decdp_wr64_inst_c2_si <= lit(0, width: 1)
    ff_decdp_wr64_inst_c2_1_si <= lit(0, width: 1)
    ff_decdp_ld64_inst_c1_si <= lit(0, width: 1)
    ff_decdp_inst_int_c2_si <= lit(0, width: 1)
    ff_decdp_pst_inst_c2_si <= lit(0, width: 1)
    ff_decdp_pst_inst_c3_si <= lit(0, width: 1)
    ff_decdp_pst_inst_c4_si <= lit(0, width: 1)
    ff_decdp_pst_inst_c5_si <= lit(0, width: 1)
    ff_decdp_pst_inst_c6_si <= lit(0, width: 1)
    ff_decdp_pst_inst_c7_si <= lit(0, width: 1)
    ff_st_no_ctrue_c1_si <= lit(0, width: 1)
    ff_arbdp_pst_no_ctrue_c2_1_si <= lit(0, width: 1)
    ff_arbdp_pst_with_ctrue_c2_si <= lit(0, width: 1)
    ff_arbdp_tagctl_pst_no_ctrue_c2_si <= lit(0, width: 1)
    ff_arbdp_mbctl_pst_no_ctrue_c2_si <= lit(0, width: 1)
    ff_arbdp_vuadctl_pst_no_ctrue_c2_si <= lit(0, width: 1)
    ff_decdp_cas1_inst_c2_si <= lit(0, width: 1)
    ff_decdp_cas1_inst_c2_1_si <= lit(0, width: 1)
    ff_decdp_cas2_inst_c2_si <= lit(0, width: 1)
    ff_decdp_cas2_from_mb_c2_si <= lit(0, width: 1)
    ff_decdp_cas2_from_mb_ctrue_c2_si <= lit(0, width: 1)
    ff_store_err_c3_si <= lit(0, width: 1)
    ff_store_err_c4_si <= lit(0, width: 1)
    ff_store_err_c5_si <= lit(0, width: 1)
    ff_store_err_c6_si <= lit(0, width: 1)
    ff_store_err_c7_si <= lit(0, width: 1)
    ff_store_err_c8_si <= lit(0, width: 1)
    ff_decdp_fwd_req_c2_si <= lit(0, width: 1)
    ff_decdp_swap_inst_c2_si <= lit(0, width: 1)
    ff_decdp_imiss_inst_c2_si <= lit(0, width: 1)
    ff_decdp_camld_inst_c2_si <= lit(0, width: 1)
    ff_decdp_ld_inst_c2_si <= lit(0, width: 1)
    ff_decdp_pf_inst_c2_si <= lit(0, width: 1)
    ff_decdp_pf_inst_c3_si <= lit(0, width: 1)
    ff_decdp_pf_inst_c4_si <= lit(0, width: 1)
    ff_decdp_pf_inst_c5_si <= lit(0, width: 1)
    ff_arbdp_dword_st_c2_si <= lit(0, width: 1)
    ff_decdp_dc_inval_c2_si <= lit(0, width: 1)
    ff_decdp_ic_inval_c2_si <= lit(0, width: 1)
    ff_pst_no_ctrue_c3_si <= lit(0, width: 1)
    ff_pst_no_ctrue_c4_si <= lit(0, width: 1)
    ff_pst_no_ctrue_c5_si <= lit(0, width: 1)
    ff_pst_no_ctrue_c6_si <= lit(0, width: 1)
    ff_pst_no_ctrue_c7_si <= lit(0, width: 1)
    ff_pst_no_ctrue_c8_si <= lit(0, width: 1)
    ff_decdp_cas1_inst_c3_si <= lit(0, width: 1)
    ff_decdp_cas1_inst_c4_si <= lit(0, width: 1)
    ff_decdp_cas1_inst_c5_si <= lit(0, width: 1)
    ff_decdp_cas1_inst_c6_si <= lit(0, width: 1)
    ff_decdp_cas1_inst_c7_si <= lit(0, width: 1)
    ff_decdp_cas1_inst_c8_si <= lit(0, width: 1)
    ff_decdp_strpst_inst_c2_si <= lit(0, width: 1)
    ff_decdp_rdmapst_inst_c2_si <= lit(0, width: 1)
    ff_sp_pst_inst_c3_si <= lit(0, width: 1)
    ff_sp_pst_inst_c4_si <= lit(0, width: 1)
    ff_sp_pst_inst_c5_si <= lit(0, width: 1)
    ff_sp_pst_inst_c6_si <= lit(0, width: 1)
    ff_sp_pst_inst_c7_si <= lit(0, width: 1)
    ff_atomic_req_c3_si <= lit(0, width: 1)
    ff_write_req_c2_si <= lit(0, width: 1)
    ff_arbdp_evict_c2_si <= lit(0, width: 1)
    ff_arbdp_evict_c3_si <= lit(0, width: 1)
    ff_arbdp_tecc_inst_mb_c4_si <= lit(0, width: 1)
    ff_arbdp_tecc_inst_mb_c5_si <= lit(0, width: 1)
    ff_arbdp_tecc_inst_mb_c6_si <= lit(0, width: 1)
    ff_arbdp_tecc_inst_mb_c7_si <= lit(0, width: 1)
    ff_arbdp_tecc_inst_mb_c8_si <= lit(0, width: 1)
    dec_lo_way_sel_c1_0_0 <= (enc_tag_way_px2[1..0] == lit(0, width: 2))
    dec_lo_way_sel_c1_1_1 <= (enc_tag_way_px2[1..0] == lit(1, width: 2))
    dec_lo_way_sel_c1_2_2 <= (enc_tag_way_px2[1..0] == lit(2, width: 2))
    dec_lo_way_sel_c1_3_3 <= (enc_tag_way_px2[1..0] == lit(3, width: 2))
    dec_lo_way_sel_c1 <= cat(dec_lo_way_sel_c1_3_3, dec_lo_way_sel_c1_2_2, dec_lo_way_sel_c1_1_1, dec_lo_way_sel_c1_0_0)
    dec_hi_way_sel_c1_0_0 <= (enc_tag_way_px2[3..2] == lit(0, width: 2))
    dec_hi_way_sel_c1_1_1 <= (enc_tag_way_px2[3..2] == lit(1, width: 2))
    dec_hi_way_sel_c1_2_2 <= (enc_tag_way_px2[3..2] == lit(2, width: 2))
    dec_hi_way_sel_c1 <= cat(dec_hi_way_sel_c1_2_2, dec_hi_way_sel_c1_1_1, dec_hi_way_sel_c1_0_0)
    arbctl_tag_way_px2_0_0 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_0_0)
    arbctl_tag_way_px2_1_1 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_1_1)
    arbctl_tag_way_px2_2_2 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_2_2)
    arbctl_tag_way_px2_3_3 <= (dec_hi_way_sel_c1_0_0 & dec_lo_way_sel_c1_3_3)
    arbctl_tag_way_px2_4_4 <= (dec_hi_way_sel_c1_1_1 & dec_lo_way_sel_c1_0_0)
    arbctl_tag_way_px2_5_5 <= (dec_hi_way_sel_c1_1_1 & dec_lo_way_sel_c1_1_1)
    arbctl_tag_way_px2_6_6 <= (dec_hi_way_sel_c1_1_1 & dec_lo_way_sel_c1_2_2)
    arbctl_tag_way_px2_7_7 <= (dec_hi_way_sel_c1_1_1 & dec_lo_way_sel_c1_3_3)
    arbctl_tag_way_px2_8_8 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_0_0)
    arbctl_tag_way_px2_9_9 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_1_1)
    arbctl_tag_way_px2_10_10 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_2_2)
    arbctl_tag_way_px2_11_11 <= (dec_hi_way_sel_c1_2_2 & dec_lo_way_sel_c1_3_3)
    arbctl_tag_way_px2 <= cat(
      arbctl_tag_way_px2_11_11, arbctl_tag_way_px2_10_10, arbctl_tag_way_px2_9_9,
      arbctl_tag_way_px2_8_8, arbctl_tag_way_px2_7_7, arbctl_tag_way_px2_6_6, arbctl_tag_way_px2_5_5,
      arbctl_tag_way_px2_4_4, arbctl_tag_way_px2_3_3, arbctl_tag_way_px2_2_2, arbctl_tag_way_px2_1_1,
      arbctl_tag_way_px2_0_0
    )
    inst_size_c7_0_0 <= ((((~arbdp_inst_size_c7[0]) & (~arbdp_inst_size_c7[1])) & (~sp_pst_inst_c7)) | (arbdp_inst_size_c7[0] & sp_pst_inst_c7))
    inst_size_c7_1_1 <= (((arbdp_inst_size_c7[0] & (~arbdp_inst_size_c7[1])) & (~sp_pst_inst_c7)) | (arbdp_inst_size_c7[1] & sp_pst_inst_c7))
    inst_size_c7_2_2 <= ((((~arbdp_inst_size_c7[0]) & arbdp_inst_size_c7[1]) & (~sp_pst_inst_c7)) | (arbdp_inst_size_c7[2] & sp_pst_inst_c7))
    inst_size_c7 <= cat(inst_size_c7_2_2, inst_size_c7_1_1, inst_size_c7_0_0)
    dec_start_addr_0_0 <= (arbdp_inst_byte_addr_c7 == lit(0, width: 3))
    dec_start_addr_1_1 <= (arbdp_inst_byte_addr_c7 == lit(1, width: 3))
    dec_start_addr_2_2 <= (arbdp_inst_byte_addr_c7 == lit(2, width: 3))
    dec_start_addr_3_3 <= (arbdp_inst_byte_addr_c7 == lit(3, width: 3))
    dec_start_addr_4_4 <= (arbdp_inst_byte_addr_c7 == lit(4, width: 3))
    dec_start_addr_5_5 <= (arbdp_inst_byte_addr_c7 == lit(5, width: 3))
    dec_start_addr_6_6 <= (arbdp_inst_byte_addr_c7 == lit(6, width: 3))
    dec_start_addr_7_7 <= (arbdp_inst_byte_addr_c7 == lit(7, width: 3))
    dec_start_addr <= cat(
      dec_start_addr_7_7, dec_start_addr_6_6, dec_start_addr_5_5, dec_start_addr_4_4,
      dec_start_addr_3_3, dec_start_addr_2_2, dec_start_addr_1_1, dec_start_addr_0_0
    )
    dec_end_addr_0_0 <= (end_addr_2to0 == lit(0, width: 3))
    dec_end_addr_1_1 <= (end_addr_2to0 == lit(1, width: 3))
    dec_end_addr_2_2 <= (end_addr_2to0 == lit(2, width: 3))
    dec_end_addr_3_3 <= (end_addr_2to0 == lit(3, width: 3))
    dec_end_addr_4_4 <= (end_addr_2to0 == lit(4, width: 3))
    dec_end_addr_5_5 <= (end_addr_2to0 == lit(5, width: 3))
    dec_end_addr_6_6 <= (end_addr_2to0 == lit(6, width: 3))
    dec_end_addr_7_7 <= (end_addr_2to0 == lit(7, width: 3))
    dec_end_addr <= cat(
      dec_end_addr_7_7, dec_end_addr_6_6, dec_end_addr_5_5, dec_end_addr_4_4, dec_end_addr_3_3,
      dec_end_addr_2_2, dec_end_addr_1_1, dec_end_addr_0_0
    )
    cum_or_start_addr_c7_0_0 <= dec_start_addr_0_0
    cum_or_start_addr_c7_1_1 <= reduce_or(cat(dec_start_addr_1_1, dec_start_addr_0_0))
    cum_or_start_addr_c7_2_2 <= reduce_or(cat(dec_start_addr_2_2, dec_start_addr_1_1, dec_start_addr_0_0))
    cum_or_start_addr_c7_3_3 <= reduce_or(cat(dec_start_addr_3_3, dec_start_addr_2_2, dec_start_addr_1_1, dec_start_addr_0_0))
    _cum_or_start_addr_c7_4_4_23 = cat(
      dec_start_addr_4_4, dec_start_addr_3_3, dec_start_addr_2_2, dec_start_addr_1_1,
      dec_start_addr_0_0
    )
    cum_or_start_addr_c7_4_4 <= reduce_or(_cum_or_start_addr_c7_4_4_23)
    _cum_or_start_addr_c7_5_5_24 = cat(
      dec_start_addr_5_5, dec_start_addr_4_4, dec_start_addr_3_3, dec_start_addr_2_2,
      dec_start_addr_1_1, dec_start_addr_0_0
    )
    cum_or_start_addr_c7_5_5 <= reduce_or(_cum_or_start_addr_c7_5_5_24)
    _cum_or_start_addr_c7_6_6_25 = cat(
      dec_start_addr_6_6, dec_start_addr_5_5, dec_start_addr_4_4, dec_start_addr_3_3,
      dec_start_addr_2_2, dec_start_addr_1_1, dec_start_addr_0_0
    )
    cum_or_start_addr_c7_6_6 <= reduce_or(_cum_or_start_addr_c7_6_6_25)
    cum_or_start_addr_c7_7_7 <= reduce_or(dec_start_addr)
    cum_or_start_addr_c7 <= cat(
      cum_or_start_addr_c7_7_7, cum_or_start_addr_c7_6_6, cum_or_start_addr_c7_5_5,
      cum_or_start_addr_c7_4_4, cum_or_start_addr_c7_3_3, cum_or_start_addr_c7_2_2,
      cum_or_start_addr_c7_1_1, cum_or_start_addr_c7_0_0
    )
    cum_or_end_addr_c7_0_0 <= reduce_or(dec_end_addr)
    _cum_or_end_addr_c7_1_1_26 = cat(
      dec_end_addr_7_7, dec_end_addr_6_6, dec_end_addr_5_5, dec_end_addr_4_4, dec_end_addr_3_3,
      dec_end_addr_2_2, dec_end_addr_1_1
    )
    cum_or_end_addr_c7_1_1 <= reduce_or(_cum_or_end_addr_c7_1_1_26)
    _cum_or_end_addr_c7_2_2_27 = cat(
      dec_end_addr_7_7, dec_end_addr_6_6, dec_end_addr_5_5, dec_end_addr_4_4, dec_end_addr_3_3,
      dec_end_addr_2_2
    )
    cum_or_end_addr_c7_2_2 <= reduce_or(_cum_or_end_addr_c7_2_2_27)
    cum_or_end_addr_c7_3_3 <= reduce_or(cat(dec_end_addr_7_7, dec_end_addr_6_6, dec_end_addr_5_5, dec_end_addr_4_4, dec_end_addr_3_3))
    cum_or_end_addr_c7_4_4 <= reduce_or(cat(dec_end_addr_7_7, dec_end_addr_6_6, dec_end_addr_5_5, dec_end_addr_4_4))
    cum_or_end_addr_c7_5_5 <= reduce_or(cat(dec_end_addr_7_7, dec_end_addr_6_6, dec_end_addr_5_5))
    cum_or_end_addr_c7_6_6 <= reduce_or(cat(dec_end_addr_7_7, dec_end_addr_6_6))
    cum_or_end_addr_c7_7_7 <= dec_end_addr_7_7
    cum_or_end_addr_c7 <= cat(
      cum_or_end_addr_c7_7_7, cum_or_end_addr_c7_6_6, cum_or_end_addr_c7_5_5, cum_or_end_addr_c7_4_4,
      cum_or_end_addr_c7_3_3, cum_or_end_addr_c7_2_2, cum_or_end_addr_c7_1_1, cum_or_end_addr_c7_0_0
    )
    dc_cam_addr_c3_0_0 <= (arbdp_addr5to4_c3 == lit(0, width: 2))
    dc_cam_addr_c3_1_1 <= (arbdp_addr5to4_c3 == lit(1, width: 2))
    dc_cam_addr_c3_2_2 <= (arbdp_addr5to4_c3 == lit(2, width: 2))
    dc_cam_addr_c3_3_3 <= (arbdp_addr5to4_c3 == lit(3, width: 2))
    dc_cam_addr_c3 <= cat(dc_cam_addr_c3_3_3, dc_cam_addr_c3_2_2, dc_cam_addr_c3_1_1, dc_cam_addr_c3_0_0)
    arbctl_lkup_bank_ena_dcd_c3_0_0 <= (((dc_cam_addr_c3_0_0 & dc_hitqual_cam_en0_c3) | (arbctl_evict_c3 & (~invalid_evict_c3))) | (wr64_inst_c3 & tagctl_hit_l2orfb_c3))
    _arbctl_lkup_bank_ena_dcd_c3_1_1_28 = (((dc_cam_addr_c3_1_1 & dc_hitqual_cam_en1_c3) | (arbctl_evict_c3 & (~invalid_evict_c3))) | ((~enc_cam_addr_c4) & arbctl_imiss_hit_c4))
    arbctl_lkup_bank_ena_dcd_c3_1_1 <= (_arbctl_lkup_bank_ena_dcd_c3_1_1_28 | (wr64_inst_c3 & tagctl_hit_l2orfb_c3))
    arbctl_lkup_bank_ena_dcd_c3_2_2 <= (((dc_cam_addr_c3_2_2 & dc_hitqual_cam_en0_c3) | (arbctl_evict_c3 & (~invalid_evict_c3))) | (wr64_inst_c3 & tagctl_hit_l2orfb_c3))
    _arbctl_lkup_bank_ena_dcd_c3_3_3_29 = (((dc_cam_addr_c3_3_3 & dc_hitqual_cam_en1_c3) | (arbctl_evict_c3 & (~invalid_evict_c3))) | (enc_cam_addr_c4 & arbctl_imiss_hit_c4))
    arbctl_lkup_bank_ena_dcd_c3_3_3 <= (_arbctl_lkup_bank_ena_dcd_c3_3_3_29 | (wr64_inst_c3 & tagctl_hit_l2orfb_c3))
    arbctl_lkup_bank_ena_dcd_c3 <= cat(
      arbctl_lkup_bank_ena_dcd_c3_3_3, arbctl_lkup_bank_ena_dcd_c3_2_2,
      arbctl_lkup_bank_ena_dcd_c3_1_1, arbctl_lkup_bank_ena_dcd_c3_0_0
    )
    ic_cam_addr_c3_0_0 <= (cat(arbdp_addr5to4_c3[1], arbdp_addr11to8_c3[3]) == lit(0, width: 2))
    ic_cam_addr_c3_1_1 <= (cat(arbdp_addr5to4_c3[1], arbdp_addr11to8_c3[3]) == lit(1, width: 2))
    ic_cam_addr_c3_2_2 <= (cat(arbdp_addr5to4_c3[1], arbdp_addr11to8_c3[3]) == lit(2, width: 2))
    ic_cam_addr_c3_3_3 <= (cat(arbdp_addr5to4_c3[1], arbdp_addr11to8_c3[3]) == lit(3, width: 2))
    ic_cam_addr_c3 <= cat(ic_cam_addr_c3_3_3, ic_cam_addr_c3_2_2, ic_cam_addr_c3_1_1, ic_cam_addr_c3_0_0)
    _arbctl_lkup_bank_ena_icd_c3_0_0_30 = (((arbctl_evict_c3 & (~invalid_evict_c3)) | (wr64_inst_c3 & tagctl_hit_l2orfb_c3)) & (~arbdp_addr11to8_c3[3]))
    arbctl_lkup_bank_ena_icd_c3_0_0 <= ((tmp_bank_icd_c3 & ic_cam_addr_c3_0_0) | _arbctl_lkup_bank_ena_icd_c3_0_0_30)
    _arbctl_lkup_bank_ena_icd_c3_1_1_31 = (((arbctl_evict_c3 & (~invalid_evict_c3)) | (wr64_inst_c3 & tagctl_hit_l2orfb_c3)) & arbdp_addr11to8_c3[3])
    arbctl_lkup_bank_ena_icd_c3_1_1 <= ((tmp_bank_icd_c3 & ic_cam_addr_c3_1_1) | _arbctl_lkup_bank_ena_icd_c3_1_1_31)
    arbctl_lkup_bank_ena_icd_c3_2_2 <= ((tmp_bank_icd_c3 & ic_cam_addr_c3_2_2) | _arbctl_lkup_bank_ena_icd_c3_0_0_30)
    arbctl_lkup_bank_ena_icd_c3_3_3 <= ((tmp_bank_icd_c3 & ic_cam_addr_c3_3_3) | _arbctl_lkup_bank_ena_icd_c3_1_1_31)
    arbctl_lkup_bank_ena_icd_c3 <= cat(
      arbctl_lkup_bank_ena_icd_c3_3_3, arbctl_lkup_bank_ena_icd_c3_2_2,
      arbctl_lkup_bank_ena_icd_c3_1_1, arbctl_lkup_bank_ena_icd_c3_0_0
    )
    self_inval_mask_c3_0_0 <= (cpuid_c3 == lit(0, width: 3))
    self_inval_mask_c3_1_1 <= (cpuid_c3 == lit(1, width: 3))
    self_inval_mask_c3_2_2 <= (cpuid_c3 == lit(2, width: 3))
    self_inval_mask_c3_3_3 <= (cpuid_c3 == lit(3, width: 3))
    self_inval_mask_c3_4_4 <= (cpuid_c3 == lit(4, width: 3))
    self_inval_mask_c3_5_5 <= (cpuid_c3 == lit(5, width: 3))
    self_inval_mask_c3_6_6 <= (cpuid_c3 == lit(6, width: 3))
    self_inval_mask_c3_7_7 <= (cpuid_c3 == lit(7, width: 3))
    self_inval_mask_c3 <= cat(
      self_inval_mask_c3_7_7, self_inval_mask_c3_6_6, self_inval_mask_c3_5_5, self_inval_mask_c3_4_4,
      self_inval_mask_c3_3_3, self_inval_mask_c3_2_2, self_inval_mask_c3_1_1, self_inval_mask_c3_0_0
    )
    wr_dir_entry_c3_1_0 <= (tmp_wr_dir_entry_c3[1..0] & (~inval_inst_vld_c3.replicate(2)))
    wr_dir_entry_c3_4_2 <= tmp_wr_dir_entry_c3[4..2]
    wr_dir_entry_c3 <= cat(wr_dir_entry_c3_4_2, wr_dir_entry_c3_1_0)
    so <= lit(0, width: 1)
  end
end
